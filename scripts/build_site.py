#!/usr/bin/env python3
"""Write site/statutes.js, site/nhi.js, and site/data.js from data/constitution.json, data/timeline.json (made by `lake exe export`),
and the statements in TaiwanLaw/Statements/*.lean.

Run from the repository root after `lake build`:
  lake exe export > data/timeline.json && python3 scripts/build_site.py
"""
import json
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
FILES = ["Procedures", "Interpretations", "Timeline", "NationalAssembly", "President", "Yuan", "Other"]
TOPICS = {"Procedures": "Procedures: every day, every vote", "Interpretations": "Interpretations of the Grand Justices", "Timeline": "Which text is in force", "NationalAssembly": "National Assembly",
          "President": "President", "Yuan": "The five Yuan", "Other": "Rights, local government, policy, amendment"}


# Procedure statements name no article in their Lean text; link them to the 1947 article they concern.
PROC_ARTICLES = {"acting_": [49], "unable_and": [49], "vacant_and": [49], "by_election": [49, 51],
                 "vp_vacancy": [49], "amendment_": [174], "na_amend": [174], "ly_amend": [174],
                 "referendum": [174], "impeach": [100], "ly_impeach": [100], "recall": [27],
                 "justice": [79], "premier_consent": [55], "control_not": [91]}


def date_names():
    """d1994 -> 1994-08-01, from TaiwanLaw/Timeline.lean."""
    out = {}
    src = "".join((ROOT / f"TaiwanLaw/{f}.lean").read_text(encoding="utf-8") for f in ["Timeline", "Rules", "Interpretations"])
    for m in re.finditer(r"def (d\w+) : Date := ⟨(\d+), (\d+), (\d+)⟩", src):
        out[m.group(1)] = f"{int(m.group(2)):04d}-{int(m.group(3)):02d}-{int(m.group(4)):02d}"
    return out


def statements():
    dates = date_names()
    out = []
    for f in FILES:
        path = ROOT / f"TaiwanLaw/Statements/{f}.lean"
        lines = path.read_text(encoding="utf-8").split("\n")
        section, doc, i = "", "", 0
        while i < len(lines):
            line = lines[i]
            if m := re.match(r"/-! ## (.*) -/", line):
                section = m.group(1)
            elif line.startswith("/--"):
                buf = [line]
                while "-/" not in buf[-1]:
                    i += 1
                    buf.append(lines[i])
                doc = re.sub(r"\s+", " ", " ".join(buf)[3:-2]).strip()
            elif line.startswith("theorem "):
                start = i
                buf = [line]
                while ":=" not in buf[-1]:
                    i += 1
                    buf.append(lines[i])
                src = "\n".join(buf)
                name = line.split()[1]
                body = re.sub(r"\s+", " ", src.split(":", 1)[1].rsplit(":=", 1)[0]).strip()
                articles = {int(n) for n in re.findall(r"(?:originalSays|statusOn (?:⟨[^⟩]*⟩|[^\s⟨]\S*)) (\d+)", body)}
                if "fun n => statusOn" in body:  # a statement about a list of articles
                    for a, k in re.findall(r"List\.range' (\d+) (\d+)", body):
                        if (a, k) != ("1", "175"):  # the whole constitution is not one subject
                            articles |= set(range(int(a), int(a) + int(k)))
                    for lst in re.findall(r"\[(\d+(?:, \d+)*)\]", body):
                        articles |= {int(n) for n in lst.split(", ")}
                for prefix, arts in PROC_ARTICLES.items():
                    if f == "Procedures" and name.startswith(prefix):
                        articles |= set(arts)
                articles = sorted(articles)
                ds = [dates[d] for d in re.findall(r"\b(d\w+)\b", body) if d in dates]
                ds += [f"{int(y):04d}-{int(m):02d}-{int(d):02d}" for y, m, d in re.findall(r"⟨(\d+), (\d+), (\d+)⟩", body)]
                out.append({"name": name, "topic": TOPICS[f], "section": section, "doc": doc,
                            "lean": body, "file": f"TaiwanLaw/Statements/{f}.lean", "line": start + 1,
                            "articles": articles, "dates": sorted(set(ds))})
                doc = ""
            i += 1
    return out


def main():
    data = json.loads((ROOT / "data/constitution.json").read_text(encoding="utf-8"))
    data["timeline"] = json.loads((ROOT / "data/timeline.json").read_text(encoding="utf-8"))
    data["statements"] = statements()
    zh = json.loads((ROOT / "data/statements.zh.json").read_text(encoding="utf-8"))
    missing = [s["name"] for s in data["statements"] if s["name"] not in zh["docs"]]
    missing += [s["section"] for s in data["statements"] if s["section"] not in zh["sections"]]
    assert not missing, f"data/statements.zh.json lacks: {sorted(set(missing))}"
    for s in data["statements"]:
        s["doc_zh"] = zh["docs"][s["name"]]
        s["topic_zh"] = zh["topics"][s["topic"]]
        s["section_zh"] = zh["sections"][s["section"]]
    (ROOT / "site/data.js").write_text("window.DATA = " + json.dumps(data, ensure_ascii=False) + ";\n",
                                       encoding="utf-8")
    print(f'{len(data["statements"])} statements, {len(data["timeline"])} timeline entries')
    statutes()
    nhi()


def nhi():
    """site/nhi.js from data/nhi/ (scripts/nhi.py) and the theorems in TaiwanLaw/NhiFaults.lean."""
    d = ROOT / "data/nhi"
    rows = json.loads((d / "candidates.json").read_text(encoding="utf-8"))
    summary = json.loads((d / "summary.json").read_text(encoding="utf-8"))
    lean = {m.group(1): m.group(2) for m in re.finditer(r"^theorem (\w+) : (.*) := by decide \+kernel$",
            (ROOT / "TaiwanLaw/NhiFaults.lean").read_text(encoding="utf-8"), re.M)}
    for r in rows:
        assert not r.get("lean") or r["lean"] in lean, r["id"]
        r["stmt"] = lean.get(r.get("lean"))
    for c in summary["lean"]["citations"]:
        c["stmt"] = lean[c["theorem"]]
    out = {"summary": {k: summary[k] for k in ("lean", "verdicts", "total")},
           "updated": summary["drug"]["updated"], "items": summary["service"]["items"], "faults": rows}
    (ROOT / "site/nhi.js").write_text("window.NHI = " + json.dumps(out, ensure_ascii=False) + ";\n",
                                      encoding="utf-8")
    print(f"{len(rows)} health insurance candidates, {sum(bool(r.get('lean')) for r in rows)} proved in Lean, "
          f"{sum(r['verdict'] == 'confirmed' for r in rows)} confirmed by reading")


def statutes():
    """site/statutes.js from data/statutes/ (scripts/statutes.py, statutes_review.py) and the
    theorems in TaiwanLaw/StatuteFaults/."""
    d = ROOT / "data/statutes"
    faults = json.loads((d / "faults.json").read_text(encoding="utf-8"))
    reviews = json.loads((d / "reviews.json").read_text(encoding="utf-8"))
    summary = json.loads((d / "summary.json").read_text(encoding="utf-8"))
    lean = {m.group(1): m.group(2) for m in re.finditer(r"^theorem (\w+) : (.*) := by decide \+kernel$",
            "".join(p.read_text(encoding="utf-8") for p in sorted((ROOT / "TaiwanLaw/StatuteFaults").glob("Part*.lean"))), re.M)}
    rows = []
    for f in faults:
        r = reviews.get(f["id"], {})
        assert not f.get("lean") or f["lean"] in lean, f["id"]
        rows.append({"id": f["id"], "law": f["law"], "level": f["level"], "pcode": f["pcode"], "art": f.get("art"),
                     "kind": f["kind"], "detail": f["detail"], "quote": f.get("quote", ""), "token": f.get("token"),
                     "lean": f.get("lean"), "stmt": lean.get(f.get("lean")),
                     "verdict": r.get("verdict"), "reason": r.get("reason", "")})
    out = {"summary": summary, "faults": rows}
    (ROOT / "site/statutes.js").write_text("window.STATUTES = " + json.dumps(out, ensure_ascii=False) + ";\n",
                                           encoding="utf-8")
    print(f"{len(rows)} statute faults, {sum(r['lean'] is not None for r in rows)} proved in Lean, "
          f"{sum(r['verdict'] == 'confirmed' for r in rows)} confirmed by reading")


if __name__ == "__main__":
    main()
