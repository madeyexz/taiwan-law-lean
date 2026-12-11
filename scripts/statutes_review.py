#!/usr/bin/env python3
"""Second reading of the candidates in data/statutes/faults.json.

  python3 scripts/statutes_review.py batches DIR   write DIR/batch_NN.md, one dossier per candidate
  python3 scripts/statutes_review.py merge DIR     merge DIR/verdict_NN.json into data/statutes/reviews.json

A reader marks each candidate confirmed or rejected, with a reason. Verdicts are kept by candidate
id, so a rerun of scripts/statutes.py keeps the verdicts of candidates that did not change.
"""
import json
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import statutes as S  # noqa: E402

ROOT = S.ROOT
FAULTS = ROOT / "data/statutes/faults.json"
REVIEWS = ROOT / "data/statutes/reviews.json"
BATCH = 120


def article_text(law, label, limit=700):
    for a in law["articles"]:
        if S.art_label(a["key"]) == label:
            t = a["raw"].replace("\r\n", "\n")
            return t if len(t) <= limit else t[:limit] + "……（以下略）"
    return "（無此條）"


def cut(t, n):
    return t if len(t) <= n else t[:n] + "……"


def excerpt(law, f):
    """The paragraph and item that hold the candidate; the whole article, short, if neither is known."""
    for a in law["articles"]:
        if S.art_label(a["key"]) != f["art"]:
            continue
        if not f.get("para") or f["para"] > len(a["paras"]):
            return cut(a["raw"].replace("\r\n", "\n"), 600)
        p = a["paras"][f["para"] - 1]
        out = f"（第 {f['para']} 項，本條共 {len(a['paras'])} 項）" + cut(p["text"], 350)
        if f.get("item") and f["item"] <= len(p["items"]):
            out += "\n（第 " + str(f["item"]) + " 款）" + cut(p["items"][f["item"] - 1]["text"], 250)
        elif p["items"] and f["kind"] in ("item-numbering", "no-previous"):
            out += "\n" + "\n".join(cut(it["text"], 30) for it in p["items"][:25])
        return out
    return ""


def dossier(f, laws_by_pcode):
    src = laws_by_pcode[f["pcode"]]
    lines = [f"### {f['id']}  [{f['kind']}]",
             f"來源：《{f['law']}》{f.get('art') or ''}" + (f" 第 {f['para']} 項" if f.get("para") else "")
             + (f" 第 {f['item']} 款" if f.get("item") else ""),
             f"檢查結果：{f['detail']}"]
    if f.get("quote"):
        lines.append(f"引文：…{f['quote']}…")
    if f.get("art"):
        lines.append("來源：\n" + excerpt(src, f))
    if f.get("target_pcode") and f.get("tart"):
        t = laws_by_pcode[f["target_pcode"]]
        lines.append(f"目標：《{t['name']}》{'（已廢止）' if t['repealed'] else ''} {f['tart']} 現行全文：\n"
                     + article_text(t, f["tart"], 450))
    elif f.get("target_pcode"):
        t = laws_by_pcode[f["target_pcode"]]
        lines.append(f"目標：《{t['name']}》{'已廢止' if t['repealed'] else '現行有效'}")
    return "\n".join(lines)


def main():
    cmd, out = sys.argv[1], Path(sys.argv[2])
    if cmd == "batches":
        laws, _ = S.load()
        by = {l["pcode"]: l for l in laws}
        faults = json.loads(FAULTS.read_text(encoding="utf-8"))
        done = json.loads(REVIEWS.read_text(encoding="utf-8")) if REVIEWS.exists() else {}
        todo = [f for f in faults if f["id"] not in done]
        todo.sort(key=lambda f: (f["kind"], f["pcode"]))
        out.mkdir(parents=True, exist_ok=True)
        for k in range(0, len(todo), BATCH):
            (out / f"batch_{k // BATCH:02d}.md").write_text(
                "\n\n".join(dossier(f, by) for f in todo[k:k + BATCH]) + "\n", encoding="utf-8")
        print(f"{len(todo)} candidates in {(len(todo) + BATCH - 1) // BATCH} batches")
    elif cmd == "merge":
        done = json.loads(REVIEWS.read_text(encoding="utf-8")) if REVIEWS.exists() else {}
        for p in sorted(out.glob("verdict_*.json")):
            for v in json.loads(p.read_text(encoding="utf-8")):
                done[v["id"]] = {"verdict": v["verdict"], "reason": v["reason"]}
        current = {f["id"] for f in json.loads(FAULTS.read_text(encoding="utf-8"))}
        done = {k: v for k, v in done.items() if k in current}  # candidates a later run no longer finds
        REVIEWS.write_text(json.dumps(done, ensure_ascii=False, indent=0, sort_keys=True), encoding="utf-8")
        print(f"{len(done)} verdicts")


if __name__ == "__main__":
    main()
