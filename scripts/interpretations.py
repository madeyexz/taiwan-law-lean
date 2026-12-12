#!/usr/bin/env python3
"""Read J.Y. Interpretations No. 1 to 813 (司法院大法官解釋) and write their holdings for Lean.

Input:  sources/jy/<n>.html, the pages of the Ministry of Justice (scripts/fetch_interpretations.sh)
Output: data/interpretations.json (number, date, holding) and TaiwanLaw/InterpretationData.lean.

Lean reads the holdings itself: `cites` in TaiwanLaw/Interpretations.lean finds the articles of
the constitution that each holding names. `cites` below is the same reader, written separately;
the generated file has one theorem for each 40 holdings that says the two readers agree.

Run from the repository root: python3 -I scripts/interpretations.py
"""
import html
import json
import re
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from extract import cn_num  # noqa: E402

ROOT = Path(__file__).resolve().parent.parent
SRC = ROOT / "sources/jy"
LAST = 813
CHUNK = 40  # Lean reads a long list in pieces


def read(n):
    t = (SRC / f"{n}.html").read_text(encoding="utf-8")
    no = re.search(r"解釋字號：</th>\s*<td>\s*釋字第\s*(\d+)\s*號", t)
    date = re.search(r"解釋日期：</th>\s*<td>\s*民國\s*(\d+)\s*年\s*(\d+)\s*月\s*(\d+)\s*日", t)
    hold = re.search(r"解釋文：</th>\s*<td>\s*<pre[^>]*>(.*?)</pre>", t, re.S)
    assert no and int(no.group(1)) == n and date and hold, n
    y, m, d = map(int, date.groups())
    # The page breaks each line at a fixed width; Chinese text has no spaces between words.
    holding = re.sub(r"\s+", "", html.unescape(re.sub(r"<[^>]+>", "", hold.group(1))))
    assert holding, n
    return {"no": n, "date": f"{y + 1911:04d}-{m:02d}-{d:02d}", "holding": holding, "cites": cites(holding)}


NUM = "[〇零一二三四五六七八九十百千兩]+"
TOK = re.compile(rf"第({NUM})條(?:之{NUM})?|第{NUM}[項款目]")


def art_list(t):
    """第七條、第十五條第二項及第二十三條 at the start of t -> [7, 15, 23]."""
    out, i = [], 0
    while True:
        if m := TOK.match(t, i):
            if m.group(1):
                out.append(cn_num(m.group(1)))
            i = m.end()
        elif i < len(t) and t[i] in "、及與暨或" and TOK.match(t, i + 1):
            i += 1
        else:
            return out


def cites(t):
    """Every article that t names after 憲法 or 憲法增修條文, as ("original" | "additional", n)."""
    out = []
    for i in range(len(t)):
        if t.startswith("憲法增修條文", i):
            out += [("additional", n) for n in art_list(t[i + 6:])]
        elif t.startswith("憲法", i):
            out += [("original", n) for n in art_list(t[i + 2:])]
    return out


def zt(text):
    out = text.replace("\\", "\\\\").replace('"', '\\"')
    return 'zt!"' + "".join(c if ord(c) >= 32 else f"\\x{ord(c):02x}" for c in out) + '"'


def main():
    rows = [read(n) for n in range(1, LAST + 1)]
    (ROOT / "data/interpretations.json").write_text(json.dumps(rows, ensure_ascii=False, indent=0), encoding="utf-8")
    out = ["-- Written by scripts/interpretations.py from the pages of the Ministry of Justice. Do not edit.",
           "import TaiwanLaw.Interpretations", "", "set_option maxRecDepth 100000", "", "namespace TaiwanLaw", ""]
    chunks = [rows[k:k + CHUNK] for k in range(0, len(rows), CHUNK)]
    date = lambda r: "⟨{}, {}, {}⟩".format(*map(int, r["date"].split("-")))
    for k, chunk in enumerate(chunks):
        out.append(f"noncomputable def interpretations{k + 1} : List Interpretation := [")
        for r in chunk:
            out.append(f"  ⟨{r['no']}, {date(r)}, {zt(r['holding'])}⟩" + ("," if r is not chunk[-1] else "]"))
        out += ["", f"def citations{k + 1} : List Digest := ["]
        for r in chunk:
            cs = ", ".join(f".{kind} {n}" for kind, n in r["cites"])
            out.append(f"  ({r['no']}, {date(r)}, [{cs}])" + ("," if r is not chunk[-1] else "]"))
        out += ["", f"theorem citations{k + 1}_from_holdings : interpretations{k + 1}.map (·.digest) = citations{k + 1} := by",
                "  decide +kernel", ""]
    names = lambda stem: " ++ ".join(f"{stem}{k + 1}" for k in range(len(chunks)))
    out += ["/-- The holding (解釋文) of each J.Y. Interpretation, No. 1 to 813. -/",
            "noncomputable def interpretations : List Interpretation :=", "  " + names("interpretations"), "",
            "/-- The number, the date and the citations of each interpretation. -/",
            "def citations : List Digest :=", "  " + names("citations"), "",
            "/-- Lean reads from the 813 holdings the same citations as the script. -/",
            "theorem citations_from_holdings : interpretations.map (·.digest) = citations := by",
            "  simp only [interpretations, citations, List.map_append, "
            + ", ".join(f"citations{k + 1}_from_holdings" for k in range(len(chunks))) + "]", "", "end TaiwanLaw"]
    (ROOT / "TaiwanLaw/InterpretationData.lean").write_text("\n".join(out) + "\n", encoding="utf-8")
    print(f"{len(rows)} interpretations, {sum(len(r['holding']) for r in rows)} characters of holdings, "
          f"{sum(len(r['cites']) for r in rows)} citations of the constitution, {rows[0]['date']} to {rows[-1]['date']}")


if __name__ == "__main__":
    main()
