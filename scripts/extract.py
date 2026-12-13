#!/usr/bin/env python3
"""Build data/constitution.json and TaiwanLaw/Data.lean from the files in sources/.

Sources:
  sources/moj/        the 1947 Constitution and the current Additional Articles
                      from the Laws & Regulations Database (law.moj.gov.tw), Chinese and English
  sources/wikisource/ every earlier version of the Additional Articles (1991-2000) and of the
                      Temporary Provisions (1948-1972), from zh.wikisource.org

Run from the repository root: python3 scripts/extract.py
"""
import html
import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SRC = ROOT / "sources"

DIGITS = {"〇": 0, "零": 0, "一": 1, "二": 2, "兩": 2, "三": 3, "四": 4, "五": 5,
          "六": 6, "七": 7, "八": 8, "九": 9}
UNITS = {"十": 10, "百": 100, "千": 1000}


def cn_num(s):
    """Convert a Chinese numeral such as 一百七十四 or 二十 to an int."""
    total, cur = 0, 0
    for ch in s:
        if ch in DIGITS:
            cur = DIGITS[ch]
        elif ch in UNITS:
            total += (cur or 1) * UNITS[ch]
            cur = 0
        else:
            raise ValueError(s)
    return total + cur


# ---------------------------------------------------------------- official database (MOJ)

def strip_tags(s):
    return html.unescape(re.sub(r"<[^>]+>", "", s)).strip()


def parse_moj(path):
    """Return (preamble, chapters, articles) from a LawAll.aspx page."""
    t = path.read_text(encoding="utf-8")
    body = t[t.index('class="law-reg-content"'):]
    body = body[:body.index("</div>\r\n            </div>") if "</div>\r\n            </div>" in body else len(body)]
    preamble, chapters, articles = "", [], []
    token = re.compile(r'<div class="h3[^"]*">(.*?)</div>|<div class="row">(.*?)</div></div>\s*(?=<div class="row">|<div class="h3|</div>)', re.S)
    for m in token.finditer(body):
        if m.group(1) is not None:
            title = re.sub(r"\s+", " ", strip_tags(m.group(1)))
            if re.match(r"第 \S+ 章|Chapter", title):
                chapters.append({"title": title, "first": None})
            continue
        row = m.group(2)
        no = re.search(r'class="col-no">(.*?)</div>', row, re.S)
        no_txt = strip_tags(no.group(1)) if no else ""
        data = row[row.index('class="col-data"'):] + "</div>"  # the row match stops before the last </div>
        paras = [strip_tags(p) for p in re.findall(r'<div class="line-[^"]*">(.*?)</div>', data, re.S)]
        if not paras:
            paras = [strip_tags(re.sub(r'^class="col-data">', "", data))]
            paras = [p for p in paras[0].split("\n") if p.strip()]
        n = re.search(r"(\d+)", no_txt)
        if not n:
            preamble = " ".join(paras)
            continue
        num = int(n.group(1))
        if chapters and chapters[-1]["first"] is None:
            chapters[-1]["first"] = num
        articles.append({"no": num, "paras": [p.strip() for p in paras if p.strip()]})
    return preamble, chapters, articles


# ---------------------------------------------------------------- Wikisource

def clean_wiki(s):
    s = re.sub(r"-\{(.*?)\}-", r"\1", s)
    s = re.sub(r"\[\[[^\]|]*\|([^\]]*)\]\]", r"\1", s)
    s = re.sub(r"\[\[([^\]]*)\]\]", r"\1", s)
    s = re.sub(r"<[^>]+>", "", s)
    s = s.replace("'''", "")
    return s.strip()


def wiki_body(path):
    t = path.read_text(encoding="utf-8")
    t = t[t.index("{{中華民國憲法}}") + len("{{中華民國憲法}}"):]
    t = re.split(r"\n\{\{中華民國|\n\[\[en:|\n==備註==", t)[0]
    return t


ART_HEAD = re.compile(r"^;?\s*(?:<b[^>]*>)?第([〇一二三四五六七八九十百]+)條(?:</b>)?\s*(?:[（(]([^)）]*)[)）])?\s*$")


def parse_wiki_articles(path):
    """Additional Articles and the 1972 Temporary Provisions: numbered articles."""
    preamble, arts = "", []
    for raw in wiki_body(path).split("\n"):
        line = raw.strip()
        if not line:
            continue
        m = ART_HEAD.match(line)
        if m:
            arts.append({"no": cn_num(m.group(1)), "title": m.group(2) or "", "paras": []})
            continue
        txt = clean_wiki(line.lstrip(":").strip("　 \t"))
        if not txt:
            continue
        if not arts:
            preamble = txt
        elif raw.lstrip(":").startswith("　　　　") and arts[-1]["paras"]:
            arts[-1]["paras"][-1] += txt  # continuation line of a sub-item
        else:
            arts[-1]["paras"].append(txt)
    return preamble, arts


ITEM = re.compile(r"^([一二三四五六七八九十]+)、")


def parse_wiki_provisions(path):
    """Temporary Provisions 1948-1966: unnumbered or 一、二、 numbered paragraphs."""
    paras = [clean_wiki(l.strip().lstrip(":").strip("　 \t")) for l in wiki_body(path).split("\n")]
    paras = [p for p in paras if p]
    preamble, rest = paras[0], paras[1:]
    arts = []
    for p in rest:
        if p.startswith("（") and arts:
            arts[-1]["paras"].append(p)
            continue
        arts.append({"no": len(arts) + 1, "title": "", "paras": [p]})
    return preamble, arts


# ---------------------------------------------------------------- references to the 1947 text

REF_NUM = "[〇零一二三四五六七八九十百]+"
CLAUSE_SPLIT = re.compile(r"[。；：]")

# Clauses that the patterns below classify wrongly, checked by hand against the text.
# (instrument, article) -> {constitution article: kind}
CORRECTIONS = {
    # 「憲法第九十一條至第九十三條、增修條文第三條，及第四條、第五條第三項有關監察委員之規定，停止適用」:
    # 「有關監察委員之規定」 limits only the Additional Articles cited; Articles 91-93 stop applying in full.
    ("AA1992", 15): {91: "suspend", 92: "suspend", 93: "suspend"},
}


def constitution_refs(text):
    """Find articles of the 1947 Constitution that a sentence suspends or overrides.

    kind "suspend":  the article stops applying in full (…第X條之規定，停止適用)
    kind "override": the provision applies notwithstanding the article, or replaces part of it
                     (不適用憲法第X條…, 不受憲法第X條之限制, 憲法第X條有關…停止適用,
                     or a suspension that names only a paragraph or item)
    """
    out = []
    for clause in CLAUSE_SPLIT.split(text):
        trigger = re.search(r"停止適用|不適用|不受.*限制", clause)
        if not trigger:
            continue
        # A citation before a forward trigger may only set the context.
        if "停止適用" not in clause:
            start = trigger.start()
            clause = re.sub(r"依[照據]?本?憲法第" + REF_NUM + r"條(?:第" + REF_NUM + r"[項款])*之?規定",
                            "", clause[:start]) + clause[start:]
        # A clause may also cite the Additional Articles themselves (增修條文第三條); drop those.
        scan = re.sub(r"增修條文(第" + REF_NUM + r"條(第" + REF_NUM + r"[項款])*[、，及]*)+", "", clause)
        if "憲法" not in scan:
            continue
        scan = scan[scan.index("憲法"):]
        scan = re.sub(r"([及、])(" + REF_NUM + r"條)", r"\1第\2", scan)  # 第二十九條及三十條
        full_stop = "停止適用" in scan and "有關" not in scan
        for m in re.finditer(r"第(" + REF_NUM + r")(?:條|(?=或第))(?:至第(" + REF_NUM + r")條)?((?:第" + REF_NUM + r"[項款](?:至第" + REF_NUM + r"[項款])?)*)", scan):
            a = cn_num(m.group(1))
            b = cn_num(m.group(2)) if m.group(2) else a
            partial = bool(m.group(3))
            for n in range(a, b + 1):
                out.append({"article": n, "kind": "suspend" if full_stop and not partial else "override"})
    # keep the strongest kind once per article
    best = {}
    for r in out:
        if best.get(r["article"]) != "suspend":
            best[r["article"]] = r["kind"]
    return [{"article": a, "kind": k} for a, k in sorted(best.items())]


# ---------------------------------------------------------------- instruments and events

INSTRUMENTS = [
    # id, kind, label, passed, promulgated, source, parser
    ("TP1948", "temporary", "Temporary Provisions (1948)", "1948-04-18", "1948-05-10", "tp-1948", "prov"),
    ("TP1960", "temporary", "Temporary Provisions, 1st revision (1960)", "1960-03-11", "1960-03-11", "tp-1960", "prov"),
    ("TP1966a", "temporary", "Temporary Provisions, 2nd revision (Feb 1966)", "1966-02-07", "1966-02-12", "tp-1966a", "prov"),
    ("TP1966b", "temporary", "Temporary Provisions, 3rd revision (Mar 1966)", "1966-03-19", "1966-03-22", "tp-1966b", "prov"),
    ("TP1972", "temporary", "Temporary Provisions, 4th revision (1972)", "1972-03-17", "1972-03-23", "tp-1972", "arts"),
    ("AA1991", "additional", "1st amendment: Additional Articles (1991)", "1991-04-22", "1991-05-01", "aa-1991", "arts"),
    ("AA1992", "additional", "2nd amendment (1992)", "1992-05-27", "1992-05-28", "aa-1992", "arts"),
    ("AA1994", "additional", "3rd amendment (1994)", "1994-07-28", "1994-08-01", "aa-1994", "arts"),
    ("AA1997", "additional", "4th amendment (1997)", "1997-07-18", "1997-07-21", "aa-1997", "arts"),
    ("AA1999", "additional", "5th amendment (1999), voided by J.Y. Interpretation No. 499", "1999-09-03", "1999-09-15", "aa-1999", "arts"),
    ("AA2000", "additional", "6th amendment (2000)", "2000-04-24", "2000-04-25", "aa-2000", "arts"),
    ("AA2005", "additional", "7th amendment (2005)", "2005-06-07", "2005-06-10", "aa-2005", "moj"),
]

EVENTS = [
    {"date": "1947-01-01", "kind": "promulgated", "label": "Constitution promulgated (175 articles)", "zh": "憲法公布（175 條）"},
    {"date": "1947-12-25", "kind": "in-force", "label": "Constitution takes effect", "zh": "憲法施行"},
    {"date": "1948-05-10", "kind": "instrument", "id": "TP1948", "label": "Temporary Provisions promulgated", "zh": "公布動員戡亂時期臨時條款"},
    {"date": "1954-03-11", "kind": "note", "label": "National Assembly resolves the Temporary Provisions stay in force (no text change)", "zh": "國民大會決議臨時條款繼續有效（文字未修改）"},
    {"date": "1960-03-11", "kind": "instrument", "id": "TP1960", "label": "Temporary Provisions revised: president may serve more than two terms", "zh": "修訂臨時條款：總統連任不受一次限制"},
    {"date": "1966-02-12", "kind": "instrument", "id": "TP1966a", "label": "Temporary Provisions revised: initiative and referendum powers for the National Assembly", "zh": "修訂臨時條款：國民大會得行使創制複決權"},
    {"date": "1966-03-22", "kind": "instrument", "id": "TP1966b", "label": "Temporary Provisions revised: mobilization organs, supplementary elections", "zh": "修訂臨時條款：設動員戡亂機構、增補選中央民意代表"},
    {"date": "1972-03-23", "kind": "instrument", "id": "TP1972", "label": "Temporary Provisions revised: more seats elected in the free area", "zh": "修訂臨時條款：自由地區增加中央民意代表名額"},
    {"date": "1991-05-01", "kind": "repeal", "id": "TP1972", "label": "Temporary Provisions abolished; period of mobilization ends", "zh": "廢止臨時條款，終止動員戡亂時期"},
    {"date": "1991-05-01", "kind": "instrument", "id": "AA1991", "label": "1st amendment: Additional Articles 1-10, election of the second National Assembly and Legislative Yuan", "zh": "第一次修憲：增修條文第 1–10 條，選出第二屆國大與立委"},
    {"date": "1992-05-28", "kind": "instrument", "id": "AA1992", "label": "2nd amendment: Articles 11-18 added, Control Yuan no longer elected", "zh": "第二次修憲：增訂第 11–18 條，監察委員改由提名"},
    {"date": "1994-08-01", "kind": "instrument", "id": "AA1994", "label": "3rd amendment: direct election of the president", "zh": "第三次修憲：總統直選"},
    {"date": "1997-07-21", "kind": "instrument", "id": "AA1997", "label": "4th amendment: premier appointed without consent, provincial government streamlined", "zh": "第四次修憲：行政院院長免經立法院同意、精省"},
    {"date": "1999-09-15", "kind": "instrument", "id": "AA1999", "label": "5th amendment: National Assembly extends its own term", "zh": "第五次修憲：國民大會延長自身任期"},
    {"date": "2000-03-24", "kind": "void", "id": "AA1999", "label": "J.Y. Interpretation No. 499 voids the 5th amendment; the 1997 text applies again", "zh": "釋字第 499 號使第五次修憲失效，恢復適用 1997 年條文"},
    {"date": "2000-04-25", "kind": "instrument", "id": "AA2000", "label": "6th amendment: National Assembly becomes an ad hoc body", "zh": "第六次修憲：國民大會改為任務型"},
    {"date": "2005-06-10", "kind": "instrument", "id": "AA2005", "label": "7th amendment: National Assembly abolished, referendum for amendments, 113 legislators", "zh": "第七次修憲：廢除國民大會、修憲公民複決、立委 113 席"},
]


def main():
    preamble, chapters, articles = parse_moj(SRC / "moj/constitution.zh.html")
    _, _, articles_en = parse_moj(SRC / "moj/constitution.en.html")
    en = {a["no"]: a["paras"] for a in articles_en}
    for a in articles:
        a["en"] = en.get(a["no"], [])
    assert [a["no"] for a in articles] == list(range(1, 176)), "expected Articles 1-175"
    assert len(chapters) == 14, chapters

    instruments = []
    for iid, kind, label, passed, prom, src, parser in INSTRUMENTS:
        if parser == "moj":
            pre, _, arts = parse_moj(SRC / "moj/additional-articles.zh.html")
            _, _, arts_en = parse_moj(SRC / "moj/additional-articles.en.html")
            en_aa = {a["no"]: a["paras"] for a in arts_en}
            _, ws_arts = parse_wiki_articles(SRC / f"wikisource/{src}.wiki")
            titles = {a["no"]: a["title"] for a in ws_arts}
            for a in arts:
                a["title"] = titles.get(a["no"], "")
                a["en"] = en_aa.get(a["no"], [])
        elif parser == "arts":
            pre, arts = parse_wiki_articles(SRC / f"wikisource/{src}.wiki")
        else:
            pre, arts = parse_wiki_provisions(SRC / f"wikisource/{src}.wiki")
        assert [a["no"] for a in arts] == list(range(1, len(arts) + 1)), (iid, [a["no"] for a in arts])
        for a in arts:
            assert a["paras"], (iid, a["no"])
            refs = {r["article"]: r["kind"] for r in constitution_refs("。".join(a["paras"]))}
            refs.update(CORRECTIONS.get((iid, a["no"]), {}))
            a["refs"] = [{"article": n, "kind": k} for n, k in sorted(refs.items())]
        instruments.append({"id": iid, "kind": kind, "label": label, "passed": passed,
                            "promulgated": prom, "source": src, "preamble": pre, "articles": arts})

    data = {"constitution": {"preamble": preamble, "chapters": chapters, "articles": articles},
            "instruments": instruments, "events": EVENTS}
    (ROOT / "data/constitution.json").write_text(json.dumps(data, ensure_ascii=False, indent=1), encoding="utf-8")
    write_lean(data)
    for i in instruments:
        print(f'{i["id"]:8} {len(i["articles"]):3} articles  refs: ' +
              " ".join(f'{r["article"]}{"" if r["kind"] == "suspend" else "*"}' for a in i["articles"] for r in a["refs"]))


# ---------------------------------------------------------------- Lean output

def lean_str(s):
    return '"' + s.replace("\\", "\\\\").replace('"', '\\"') + '"'


def lean_date(s):
    y, m, d = s.split("-")
    return f"⟨{int(y)}, {int(m)}, {int(d)}⟩"


def lean_article(a, indent):
    refs = ", ".join(f'⟨{r["article"]}, .{r["kind"]}⟩' for r in a.get("refs", []))
    paras = (",\n" + indent + "    ").join("zh!" + lean_str(p) for p in a["paras"])
    return (f'{indent}{{ no := {a["no"]}, title := {lean_str(a.get("title", ""))},\n'
            f'{indent}  paras := [{paras}],\n'
            f'{indent}  refs := [{refs}] }}')


def write_lean(data):
    out = ["-- Generated by scripts/extract.py from sources/. Do not edit by hand.",
           "import TaiwanLaw.Basic", "", "set_option maxRecDepth 20000", "",
           "namespace TaiwanLaw", ""]
    # One definition per article keeps each term small, and `decide` unfolds only what it reads.
    names = []
    for a in data["constitution"]["articles"]:
        names.append(f'C1947.a{a["no"]}')
        out += [f'def C1947.a{a["no"]} : Article :=', lean_article(a, "  "), ""]
    out += ["/-- The 1947 Constitution of the Republic of China, Articles 1-175. -/",
            "def constitution1947 : List Article := [" + ", ".join(names) + "]", ""]
    for i in data["instruments"]:
        names = []
        for a in i["articles"]:
            names.append(f'{i["id"]}.a{a["no"]}')
            out += [f'def {i["id"]}.a{a["no"]} : Article :=', lean_article(a, "  "), ""]
        out.append(f'def {i["id"]} : Instrument where')
        out.append(f'  id := {lean_str(i["id"])}')
        out.append(f'  kind := .{i["kind"]}')
        out.append(f'  passed := {lean_date(i["passed"])}')
        out.append(f'  promulgated := {lean_date(i["promulgated"])}')
        out.append("  articles := [" + ", ".join(names) + "]")
        out.append("")
    out += ["end TaiwanLaw", ""]
    (ROOT / "TaiwanLaw/Data.lean").write_text("\n".join(out), encoding="utf-8")


if __name__ == "__main__":
    sys.exit(main())
