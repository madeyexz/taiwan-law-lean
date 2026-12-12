#!/usr/bin/env python3
"""Parse every law (法律) and regulation (命令) in the Laws & Regulations Database and find
structural faults: references to articles, paragraphs or items that do not exist, are deleted
or belong to a repealed law; list counts that disagree with the list; misnumbered items,
articles and chapters; mentions of repealed laws and abolished agencies.

Input:  sources/moj-statutes/ChLaw.json and ChOrder.json (scripts/fetch_statutes.sh)
Output: data/statutes/faults.json, data/statutes/summary.json, and the data that Lean checks
        (TaiwanLaw/StatuteFaults.lean, checked by TaiwanLaw/Statutes).

Run from the repository root: python3 scripts/statutes.py
"""
import hashlib
import json
import re
import sys
from collections import Counter, defaultdict
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from extract import cn_num, lean_str  # noqa: E402

ROOT = Path(__file__).resolve().parent.parent
SRC = ROOT / "sources/moj-statutes"
OUT = ROOT / "data/statutes"

NUM = "[〇零一二三四五六七八九十百千兩]+"
LAWLIKE = ("法", "條例", "通則", "細則", "辦法", "規則", "準則", "標準", "規程", "綱要", "要點",
           "公約", "協定", "條約", "議定書", "憲章", "章程", "須知", "律")
SELF_ORDER = ("細則", "辦法", "規則", "準則", "標準", "規程", "綱要", "要點", "須知", "章程", "規約",
              "方案", "計畫", "作業程序", "程序", "原則", "條款", "實施方案")
TABLE = re.compile(r"[┌┬┐├┼┤└┴┘│─━┃]")
HISTORIC = re.compile(r"(修正前|修正施行前|施行前|廢止前|原|舊|改制前|修正公布前)[^，。；：]{0,12}$")


def art_key(no):
    """第 15-1 條 -> (15, 1); a bare number (a point of guidelines) -> (n, 0)."""
    m = re.match(r"第\s*(\d+)(?:-(\d+))?\s*條", no) or re.match(r"(\d+)(?:-(\d+))?$", no.strip())
    return (int(m.group(1)), int(m.group(2) or 0)) if m else None


def art_label(k):
    return f"第 {k[0]}{'-' + str(k[1]) if k[1] else ''} 條"


# ---------------------------------------------------------------- structure

ITEM = re.compile(rf"^({NUM})(?:、[\u3000 ]*|[\u3000 ]+)(?=\S)")
CLASS = re.compile(rf"^第({NUM})類[：:]")  # 所得稅法第十四條 第一類：營利所得 is part of its paragraph
LEVELS = re.compile(rf"^({NUM})、({NUM})級")  # 二、三級防制區 starts a paragraph, not item 二
SUB = re.compile(rf"^[（(]({NUM})[）)]")
DEEP = re.compile(r"^(?:\d+|[０-９]+)[\.．、)）]|^[（(](?:\d+|[０-９]+)[）)]")


def parse_article(text, points):
    """Split an article into paragraphs (項), items (款) and sub-items (目).

    Each line of the database is one paragraph, item or sub-item; lines that start with spaces
    continue the line before, and table rows are skipped. In guidelines whose articles are
    numbered points, the first line starts with the point's own label, which is removed."""
    paras, table = [], False
    lines = text.replace("\r\n", "\n").split("\n")
    for i, raw in enumerate(lines):
        line = raw.rstrip()
        if not line.strip():
            continue
        if TABLE.search(line):
            table = True
            continue
        if CLASS.match(line.strip()):
            table = True  # 第一類：… groups items inside a paragraph; the numbering is not checkable
        indented = line[0] in " 　\t"
        line = re.sub(rf"^({NUM})[ \u3000]+(?=[〇零一二三四五六七八九十百]+、)", r"\1", line.strip())  # 三  十、
        # A continuation: an indented line that is not a numbered item, or a deeper level of
        # numbering (1. 2. or (1) (2)), which belongs to the item or sub-item before it.
        if paras and ((indented and not ITEM.match(line) and not SUB.match(line)) or DEEP.match(line) or CLASS.match(line)
                      or (SUB.match(line) and not paras[-1]["items"])):
            node = paras[-1]
            node = node["items"][-1] if node["items"] else node
            node["text"] += line
            continue
        if i == 0 and points:
            line = ITEM.sub("", line, count=1)
        lv = LEVELS.match(line)
        if lv and paras and not paras[-1]["items"] and cn_num(lv.group(2)) == cn_num(lv.group(1)) + 1:
            paras.append({"text": line, "items": []})
        elif (m := ITEM.match(line)) and paras:
            label = cn_num(m.group(1).replace("兩", "二"))
            # 十五、 after unnumbered lines inside item 十四: the list goes on, and the lines
            # between belong to item 十四.
            back = len(paras) - 1
            while back > 0 and not paras[back]["items"]:
                back -= 1
            if (not paras[-1]["items"] and label > 1 and back < len(paras) - 1 and paras[back]["items"]
                    and paras[back]["items"][-1]["label"] == label - 1):
                for stray in paras[back + 1:]:
                    paras[back]["items"][-1]["text"] += stray["text"]
                del paras[back + 1:]
            paras[-1]["items"].append({"label": label, "text": line, "subs": []})
        elif (m := SUB.match(line)) and paras and paras[-1]["items"]:
            paras[-1]["items"][-1]["subs"].append(cn_num(m.group(1)))
            paras[-1]["items"][-1]["text"] += line
        else:
            paras.append({"text": line, "items": []})
    return paras, table


ROC_DATE = re.compile(rf"({NUM})年({NUM})月({NUM})日")
NOTE_ARTS = re.compile(r"第([\d\-～~、，,及至]+)條")
AFTER = re.compile(rf"(?:公布|發布)(?:日)?後?({NUM})(個月|年)後?施行")
FISCAL = re.compile(rf"自({NUM})會計年度")


def roc(y, m, d):
    return f"{cn_num(y) + 1911:04d}{cn_num(m):02d}{cn_num(d):02d}"


def note_keys(text):
    """Article keys named in an effective-date note: 第 1-1、12、22～26 條 -> (1,1), (12,0), (22,0) …"""
    keys = set()
    for span in NOTE_ARTS.findall(text):
        for x in re.split(r"[、，,及]", span):
            ends = [tuple(int(v) for v in (e.split("-") + ["0"])[:2]) for e in re.split(r"[～~至]", x) if e]
            if len(ends) == 1:
                keys.add(ends[0])
            elif len(ends) == 2 and ends[0][0] == ends[1][0]:
                keys.update((ends[0][0], k) for k in range(ends[0][1], ends[1][1] + 1))
            elif len(ends) == 2:
                keys.update((n_, 0) for n_ in range(ends[0][0], ends[1][0] + 1))
    return keys


def pending(l, today):
    """The parts of a law whose newest text is not in force on `today` (yyyymmdd), as (whole law,
    set of article keys). The database prints the newest text, including amendments whose
    effective date is not yet set (施行日期，由行政院定之) or is later; LawEffectiveNote names them."""
    if not l["LawEffectiveDate"] or l["LawEffectiveDate"] <= today:
        return False, set()
    note = re.sub(r"\s", "", l["LawEffectiveNote"])

    def later(part, issued):
        """Whether the words of a note put a part's effective date after `today`."""
        dates = [roc(*d) for d in re.findall(rf"自({NUM})年({NUM})月({NUM})日", part)]
        if dates and all(d <= today for d in dates) and not AFTER.search(part):
            return False  # 自一百零二年一月一日施行: in force; a 定之 here is about an excepted part
        out = bool(re.search(r"定之|另定|機關定|命令定|施行之日施行", part))
        for k, unit in AFTER.findall(part):  # 自公布後二年施行, 發布後六個月施行
            mo = int(issued[4:6]) + cn_num(k) * (12 if unit == "年" else 1)
            out |= f"{int(issued[:4]) + (mo - 1) // 12:04d}{(mo - 1) % 12 + 1:02d}{issued[6:]}" > today
        out |= any(f"{cn_num(y) + 1911}0101" > today for y in FISCAL.findall(part))
        out |= any(d > today for d in dates)
        return out or ("後施行" in part and not AFTER.search(part))

    whole, keys, any_found = False, set(), False
    for entry in re.split(r"(?<![\d\-～、])\d+\.(?=[〇零一二三四五六七八九十百]+年)", note):
        if not entry:
            continue
        issued = roc(*ROC_DATE.search(entry).groups()) if ROC_DATE.search(entry) else today
        # One clause for each effective date: 第35條…定自一百十五年十二月三十一日施行；第21條…定自…施行.
        # A clause that names no date (修正第1條…；刪除第27條條文，施行日期，由行政院定之) joins the next.
        clauses, buf = [], ""
        for c in re.split(r"[；。]", entry):
            buf += c + "；"
            if re.search(r"施行|生效|定之", c):
                clauses.append(buf)
                buf = ""
        if buf.strip("；"):
            clauses.append(buf)
        for clause in clauses:
            m = re.search(r"除(.+?)(?:外|(?=，其餘))", clause)
            head, excepted, tail = (clause[:m.start()], m.group(1), clause[m.end():]) if m else (clause, "", clause)
            # 除第5條…自一百十六年七月一日施行外; 除第2條第6款…外由行政院以命令定之，自一百零二年…施行;
            # 除第12條第2項施行日期由交通部另定、第17條自一百十四年十二月一日施行，其餘…: each part its date
            parts, buf = [], ""
            for x in excepted.split("、") if excepted else []:  # a part with no date takes the next one's
                buf += x + "、"
                if re.search(r"施行|定", x):
                    parts.append(buf)
                    buf = ""
            parts += [buf] if buf else []
            for ex in parts:
                if later(ex, issued) or ("定之" in tail and not later(tail, issued)):
                    # 除第1項第3款…外 names no article: the entry's articles; 除另定施行日期者外: unknown
                    if not (k := note_keys(ex) or note_keys(entry)):
                        whole = True
                    keys |= k
                    any_found = True
            if later(tail, issued):
                # 其餘條文施行日期，由行政院定之: the articles the entry names; none named: the whole law
                k = note_keys(head) or note_keys(entry)
                if "全文" in head or not k:
                    whole = True
                keys |= k
                any_found = True
    # The database says part of the law is not in force but no entry says which: check none of it.
    return whole or not any_found, keys


def load():
    laws = []
    for fname, level in [("ChLaw.json", "law"), ("ChOrder.json", "order")]:
        data = json.loads((SRC / fname).read_text(encoding="utf-8-sig"))
        today = "".join(f"{int(x):02d}" for x in data["UpdateDate"].split()[0].split("/"))
        for l in data["Laws"]:
            whole, later = pending(l, today)
            arts, chapters = [], []
            points = all(re.match(r"\d+$", a["ArticleNo"].strip()) for a in l["LawArticles"] if a["ArticleType"] == "A")
            for a in l["LawArticles"]:
                if a["ArticleType"] == "C":
                    chapters.append(re.sub(r"\s+", " ", a["ArticleContent"]).strip())
                    continue
                k = art_key(a["ArticleNo"])
                if not k:
                    continue
                text = a["ArticleContent"]
                paras, table = parse_article(text, points)
                deleted = re.sub(r"\s", "", text) in ("（刪除）", "(刪除)", "刪除", "（刪除)", "(刪除）")
                arts.append({"key": k, "paras": paras, "table": table, "deleted": deleted, "raw": text})
            pcode = re.search(r"pcode=(\w+)", l["LawURL"]).group(1)
            laws.append({"pcode": pcode, "name": l["LawName"].strip(), "level": level,
                         "repealed": bool(l["LawAbandonNote"]), "category": l["LawCategory"],
                         "modified": l["LawModifiedDate"], "articles": arts, "chapters": chapters,
                         "points": points, "url": l["LawURL"], "pending": whole, "later": later})
        stamp = data["UpdateDate"]
    return laws, stamp


# ---------------------------------------------------------------- names

class Names:
    """Find the names of laws and regulations in text, longest name first. A name that belongs
    to a law in force wins over a repealed one with the same name."""

    def __init__(self, laws):
        self.index = {}
        for i, l in enumerate(laws):
            plain = re.sub(r"[（(][^（）()]*[）)]$", "", l["name"])  # 總統副總統選舉罷免法（新 84.08.09 制定）
            for n in {l["name"], plain, re.sub(r"^中華民國", "", plain)}:
                if len(n) < 2:
                    continue
                j = self.index.get(n)
                if j is None or (laws[j]["repealed"] and not l["repealed"]) or \
                        (n == l["name"] and laws[j]["name"] != n and laws[j]["repealed"] == l["repealed"]):
                    self.index[n] = i
        # Parts of the Civil Code are cited by their own names, as in 民法總則第四十五條.
        civil = self.index.get("民法")
        for part in ("民法總則", "民法債編", "民法物權編", "民法親屬編", "民法繼承編", "民法債編各論"):
            self.index.setdefault(part, civil)
        self.ends = {n[-1] for n in self.index}
        self.lens = sorted({len(n) for n in self.index}, reverse=True)

    def suffix(self, text):
        """The law whose name ends text, as (index, name), or None."""
        for k in self.lens:
            if k <= len(text) and text[-k:] in self.index:
                return self.index[text[-k:]], text[-k:]
        return None

    def mentions(self, text):
        """Every name in text, as (start, end, index); a name inside a longer one is dropped."""
        found = []
        for e in range(1, len(text) + 1):
            if text[e - 1] not in self.ends:
                continue
            if hit := self.suffix(text[max(0, e - self.lens[0]):e]):
                found.append((e - len(hit[1]), e, hit[0]))
        out = []
        for s, e, i in sorted(found, key=lambda x: (x[0], -x[1])):
            if out and s < out[-1][1]:
                continue
            out.append((s, e, i))
        return out


# ---------------------------------------------------------------- references

TOKEN = re.compile(rf"第({NUM})條(?:之({NUM})(?![〇零一二三四五六七八九十百千兩億萬元%％次個]))?|第({NUM})(項|款|目)|前({NUM})?(條|項|款)|本條|同條")
GAPS = {"", "、", "或", "及", "與", "至", "暨", "以及", "、或", "、及", "或其", "及其"}
# Words between two locators of one list, as in 第五條第一項但書、第二項: the list goes on.
MODIFIER = re.compile(r"但書|前段|中段|後段|本文|規定|之罪|及其未遂犯|未遂犯|所定|所列|各款|之一|情形|者|之")
CLAUSE = re.compile(r"[，。；：！？]")


def continues(gap):
    return not CLAUSE.search(gap) and MODIFIER.sub("", gap) in GAPS
SAME = re.compile(r"(同|該|前開|上開|前揭|前述|上述)(法|條例|通則|細則|辦法|規則|準則|標準|規程)$")
SELF_LAW = re.compile(r"(?<![基根資日])本(法|條例|通則|律)$")
SELF_ORD = re.compile(r"本(" + "|".join(SELF_ORDER) + r")$")
OWN_RULES = re.compile(r"本(法|條例|通則)施行細則$")
ALIAS = re.compile(r"([^，。；：、（）()]{2,40})[（(]以下簡稱(本(?:法|條例|通則))[）)]")
# The four parts of 建築技術規則 cite each other as 本編, 同編, 施工編 or 本規則總則編.
PART = re.compile(r"(總則|建築設計施工|設計施工|施工|建築構造|構造|建築設備|設備|本|同)編")
PARTS = {"總則": "總則編", "建築設計施工": "建築設計施工編", "設計施工": "建築設計施工編", "施工": "建築設計施工編",
         "建築構造": "建築構造編", "構造": "建築構造編", "建築設備": "建築設備編", "設備": "建築設備編"}


def building_part(i, laws, names, before, line):
    """The part of 建築技術規則 that 第N條 belongs to when the words before it name one."""
    if not laws[i]["name"].startswith("建築技術規則") or not (m := re.search(PART.pattern + "$", before)):
        return None
    part = m.group(1)
    if part == "同":
        named = [x.group(1) for x in PART.finditer(line) if x.group(1) in PARTS]
        part = named[-1] if named else "本"
    return i if part == "本" else names.index.get("建築技術規則" + PARTS[part])


def n(s):
    """一一三 (written digit by digit) is 113; 一百十三 is read by cn_num; 第四兩款 is item 4."""
    s = s[:-1] if len(s) > 1 and s.endswith("兩") else s
    if len(s) > 1 and not re.search("[十百千]", s):
        return int("".join(str(cn_num(c)) for c in s.replace("〇", "零").replace("兩", "二")))
    return cn_num(s)


def parent_of(i, laws, names):
    """The law that a regulation calls 本法: the law it implements."""
    l = laws[i]
    if l["level"] == "law":
        return i
    m = re.match(r"(.+)施行細則$", l["name"])
    if m and (j := names.index.get(m.group(1))) is not None and laws[j]["level"] == "law":
        return j
    for a in l["articles"]:
        for m in ALIAS.finditer(a["raw"]):
            if (hit := names.suffix(m.group(1))) and laws[hit[0]]["level"] == "law":
                return hit[0]
    for a in l["articles"][:2]:
        first = a["raw"].split("。")[0]
        if "依" in first and ("訂定" in first or "制定" in first):
            for s, e, j in names.mentions(first):
                if laws[j]["level"] == "law":
                    return j
    return None


def extract_refs(i, laws, names):
    """Yield one reference per locator in the law's articles, resolved to (law, article,
    paragraph, item, sub-item) where the text allows, with the quoted words."""
    l = laws[i]
    keys = [a["key"] for a in l["articles"]]
    parent = None if l["level"] == "law" else parent_of(i, laws, names)
    m = re.match(r"(.+?)(施行法|施行條例)$", l["name"])
    main_law = names.index.get(m.group(1)) if m else None
    alias = {}  # 本法 in 依海岸管理法（以下簡稱本法）
    for a in l["articles"]:
        for m in ALIAS.finditer(a["raw"]):
            if hit := names.suffix(m.group(1)):
                alias.setdefault(m.group(2), hit[0])
    for ai, a in enumerate(l["articles"]):
        last_law, last_art = None, None
        lines_para = [p["text"] for p in a["paras"]]
        para_arts = {}
        lines = []
        for pi, p in enumerate(a["paras"]):
            lines.append((pi, None, p["text"]))
            for ii, it in enumerate(p["items"]):
                lines.append((pi, ii, it["text"]))
        for pi, ii, text in lines:
            line_mentions = [(e, j) for s, e, j in names.mentions(text) if j != i]
            run = None  # dict(law, art, para, item, end)
            clause_law, clause_end = None, 0  # the law of the last article cited in this clause
            # (law, article) cited earlier in this sentence; an item continues its paragraph's
            sentence_arts = list(para_arts.get(pi, [])) if ii is not None else []
            for m in TOKEN.finditer(text):
                for e, j in line_mentions:
                    if e <= m.start():
                        last_law = j
                if re.search("[。；]", text[clause_end:m.start()]):
                    sentence_arts = []
                if CLAUSE.search(text[clause_end:m.start()]):
                    clause_law = None
                gap = text[run["end"]:m.start()] if run else None
                # A new list starts at a break in the text, and at an article after a list that
                # began with a bare paragraph or item (第一項、刑法第十條 is two lists).
                if run is None or not continues(gap) or (m.group(1) and not run.get("anchored")):
                    before = text[max(0, m.start() - 60):m.start()]
                    if am := re.search(r"[（(]以下簡稱(本\w{1,3})[）)]$", before):
                        before = before[:am.start()]
                    before = before.rstrip("「」《》〈〉『』")
                    if HISTORIC.search(before):
                        run = {"law": "skip", "art": None, "para": None, "item": None, "end": m.end()}
                        continue
                    run = {"law": None, "art": None, "para": None, "item": None, "end": m.end(),
                           "start": m.start(), "before": before,
                           "anchored": bool(m.group(1)) or m.group(0) in ("本條", "同條")}
                    if m.group(1):
                        if (part := building_part(i, laws, names, before, text[:m.start()])) is not None:
                            run["law"] = part
                        elif OWN_RULES.search(before):
                            base = laws[parent if parent is not None else i]["name"]
                            run["law"] = names.index.get(base + "施行細則", "unknown")
                        elif hit := names.suffix(before):  # before 本法, which also ends 基本法
                            run["law"] = hit[0]
                        elif (sm := SELF_LAW.search(before)) and sm.group(0) in alias:
                            run["law"] = alias[sm.group(0)]
                        elif SELF_LAW.search(before):
                            run["law"] = i if l["level"] == "law" else (parent if parent is not None else "unknown")
                        elif SELF_ORD.search(before):
                            run["law"] = i
                        elif SAME.search(before):
                            run["law"] = last_law if last_law is not None else "unknown"
                        elif before.endswith(LAWLIKE) or before.endswith(("表", "附件", "附錄")):
                            run["law"] = "unknown"
                        else:
                            # No law named just before: any law named earlier in the paragraph,
                            # the law this one implements, or this law itself.
                            cands = [clause_law] if isinstance(clause_law, int) else []
                            context = (lines_para[pi] if ii is not None else "") + text[:m.start()]
                            cands += [j for s, e, j in reversed(names.mentions(context)) if j != i]
                            cands += [x for x in (main_law, parent, i) if x is not None]
                            cands = list(dict.fromkeys(cands))
                            key = (n(m.group(1)), n(m.group(2)) if m.group(2) else 0)
                            found = [j for j in cands if (a2 := find_article(laws[j], key)) and not a2["deleted"]]
                            found = found or [j for j in cands if find_article(laws[j], key)]
                            run["law"] = found[0] if found else cands[-1]
                            run["cands"] = cands
                    else:
                        run["law"] = i
                run["end"] = clause_end = m.end()
                if m.group(1) and run["law"] != "skip":
                    clause_law = run["law"]
                if run["law"] == "skip":
                    continue
                ref = {"law": l["name"], "src": i, "art": art_label(a["key"]), "ai": ai, "para": pi + 1,
                       "cands": run.get("cands"),
                       "alts": None if run.get("anchored") else list(sentence_arts),
                       "after": text[m.end():m.end() + 2],
                       "range": text[m.end():m.end() + 1] == "至" or text[max(0, m.start() - 1):m.start()] == "至",
                       "merged": "。" in text[:m.start()],
                       "context": re.split(r"[。；]", text[:m.start()])[-1] + re.split(r"[。；]", text[m.end():])[0],
                       "item": None if ii is None else ii + 1, "quote": text[max(0, m.start() - 12):m.end() + 6],
                       "token": m.group(0)}
                if m.group(1):  # 第X條(之Y)
                    run.update(art=(n(m.group(1)), n(m.group(2)) if m.group(2) else 0), para=None, item=None)
                    if run["law"] != i or run["art"] != a["key"]:
                        last_art = (run["law"], run["art"], run.get("cands"))
                    if isinstance(run["law"], int):
                        sentence_arts.append((run["law"], run["art"]))
                        if ii is None:
                            para_arts.setdefault(pi, []).append((run["law"], run["art"]))
                    if run["law"] != i and run["law"] != "unknown":
                        last_law = run["law"]
                    yield dict(ref, kind="article", target=run["law"], tart=run["art"])
                elif m.group(3):  # 第X項/款/目
                    num, unit = n(m.group(3)), m.group(4)
                    tlaw, tart = (run["law"], run["art"]) if run["art"] else (i, a["key"])
                    if unit == "項":
                        run.update(para=num, item=None)
                        if run["art"] is None:
                            run["art"] = a["key"]
                        yield dict(ref, kind="paragraph", target=tlaw, tart=tart, tpara=num)
                    elif unit == "款":
                        para = run["para"]
                        if para is None:
                            if run["art"] is not None and run["art"] != a["key"]:
                                para = 1  # resolved below: an article with one paragraph
                                ref["para_guess"] = True
                            elif ii is not None or a["paras"][pi]["items"]:
                                para = pi + 1
                            else:
                                with_items = [k + 1 for k, p in enumerate(a["paras"]) if p["items"]]
                                para = with_items[0] if len(with_items) == 1 else None
                            if run["art"] is None:
                                run["art"] = a["key"]
                        if para is None:
                            continue
                        run.update(para=para, item=num)
                        yield dict(ref, kind="item", target=tlaw, tart=tart, tpara=para, titem=num)
                    else:  # 目
                        if run["item"] is None or run["para"] is None:
                            continue
                        yield dict(ref, kind="subitem", target=tlaw, tart=tart, tpara=run["para"],
                                   titem=run["item"], tsub=num)
                elif m.group(0) == "本條":
                    run.update(law=i, art=a["key"], para=None, item=None)
                elif m.group(0) == "同條":
                    if last_art is None:
                        run["law"] = "skip"
                        continue
                    run.update(law=last_art[0], art=last_art[1], cands=last_art[2], para=None, item=None)
                else:  # 前(N)?(條|項|款)
                    k = n(m.group(5)) if m.group(5) else 1
                    unit = m.group(6)
                    if unit == "條":
                        run.update(law=i, art=keys[ai - k] if ai - k >= 0 else None, para=None, item=None)
                        if ai - k >= 0:
                            sentence_arts.append((i, keys[ai - k]))
                            if ii is None:
                                para_arts.setdefault(pi, []).append((i, keys[ai - k]))
                        yield dict(ref, kind="previous-article", target=i, back=k,
                                   tart=keys[ai - k] if ai - k >= 0 else None)
                    elif unit == "項":
                        run.update(law=i, art=a["key"], para=pi + 1 - k if pi - k >= 0 else None, item=None)
                        yield dict(ref, kind="previous-paragraph", target=i, back=k, tart=a["key"],
                                   tpara=pi + 1 - k if pi - k >= 0 else None)
                    elif ii is not None:  # 前款 in an item
                        run.update(law=i, art=a["key"], para=pi + 1, item=ii + 1 - k if ii - k >= 0 else None)
                        yield dict(ref, kind="previous-item", target=i, back=k, tart=a["key"], tpara=pi + 1,
                                   titem=ii + 1 - k if ii - k >= 0 else None)
                    else:
                        run["law"] = "skip"


# ---------------------------------------------------------------- checks

def find_article(law, key):
    for a in law["articles"]:
        if a["key"] == key:
            return a
    return None


def alternatives(ref, laws):
    """The places a reference may point at, as (law index, location), or None when it cannot
    fail: a clause about an earlier text, or an alternative the structure cannot settle (a
    table, guidelines numbered by points, an item whose paragraph is unclear).

    A location is ("a", n, k, range) for 第 n-k 條 (a range end may be deleted), ("p", n, k, p),
    ("i", n, k, p, i) or ("s", n, k, p, i, s). Lean checks the same locations (`fault` in TaiwanLaw/Statutes)."""
    if TRANSITIONAL.search(ref["context"]):
        return None
    tries = [ref] + [dict(ref, target=j) for j in ref.get("cands") or [] if j != ref["target"]]
    for law, art in ref.get("alts") or []:  # a bare 第二項 may belong to an article cited before it
        tries.append(dict(ref, target=law, tart=art, para_guess=ref["kind"] == "item"))
    out = []
    for t in tries:
        if not isinstance(t["target"], int) or laws[t["target"]]["points"] or not_in_force(laws[t["target"]], t["tart"]):
            return None
        law, (n, k) = laws[t["target"]], t["tart"]
        a = find_article(law, t["tart"])
        if t["kind"] == "article":
            out.append((t["target"], ("a", n, k, bool(ref.get("range")))))
            continue
        if a and not a["deleted"] and not law["repealed"] and a["table"]:
            return None
        para = t["tpara"]
        if t.get("para_guess") and a:
            with_items = [x + 1 for x, p in enumerate(a["paras"]) if p["items"]]
            para = with_items[0] if len(with_items) == 1 else (1 if len(a["paras"]) == 1 else None)
            if para is None:
                return None
        loc = {"paragraph": ("p", n, k, para), "item": ("i", n, k, para, t.get("titem")),
               "subitem": ("s", n, k, para, t.get("titem"), t.get("tsub"))}[t["kind"]]
        out.append((t["target"], loc))
    if ref.get("alts") is not None and ref["kind"] == "item" and isinstance(ref["target"], int):
        a = find_article(laws[ref["target"]], ref["tart"])  # a bare 第五款 of any paragraph
        for x in range(len(a["paras"]) if a else 0):
            out.append((ref["target"], ("i", ref["tart"][0], ref["tart"][1], x + 1, ref["titem"])))
    return out


def check_loc(law, loc):
    """The fault at a location, or None: the same function as `fault` in TaiwanLaw/Statutes.lean."""
    if law["repealed"]:
        return "repealed-law"
    a = find_article(law, (loc[1], loc[2]))
    if a is None:
        return "no-article"
    if a["deleted"]:
        return None if loc[0] == "a" and loc[3] else "deleted-article"
    if loc[0] == "a":
        return None
    if not 1 <= loc[3] <= len(a["paras"]):
        return "no-paragraph"
    if loc[0] == "p":
        return None
    items = a["paras"][loc[3] - 1]["items"]
    if not 1 <= loc[4] <= len(items):
        return "no-item"
    if loc[0] == "i":
        return None
    return None if 1 <= loc[5] <= len(items[loc[4] - 1]["subs"]) else "no-subitem"


def resolve(ref, laws):
    """Return (fault kind, detail) when every place the reference may point at fails, None when
    one of them exists and is in force, or "skip" when the reference names no checkable law."""
    first = resolve_one(ref, laws)
    if first in (None, "skip") or ref["kind"].startswith("previous-"):
        return first
    alts = alternatives(ref, laws)
    if alts is None or any(check_loc(laws[j], loc) is None for j, loc in alts):
        return None
    assert check_loc(laws[alts[0][0]], alts[0][1]) == first[0], (ref, first)
    return first


def not_in_force(law, key):
    """The database prints a text of this article that is not yet in force (see pending)."""
    return law["pending"] or key in law["later"]


def resolve_one(ref, laws):
    """Return (fault kind, detail) for a reference, or None when it names something that exists
    and is in force, or "skip" when the target cannot be checked."""
    t = ref["target"]
    if t in (None, "unknown", "skip"):
        return "skip"
    if ref.get("tart") is not None and not_in_force(laws[t], ref["tart"]):
        return "skip"
    if ref["kind"].startswith("previous-"):
        what = {"previous-article": "條", "previous-paragraph": "項", "previous-item": "款"}[ref["kind"]]
        if ref.get("tart") is None or (ref["kind"] != "previous-article" and
                                      ref.get("tpara" if what == "項" else "titem") is None):
            if ref["kind"] != "previous-article" and ref.get("merged"):
                return "skip"  # 前項 after 。 inside one line: the database joined two paragraphs
            return ("no-previous", f"前{'' if ref['back'] == 1 else ref['back']}{what}，但前面沒有")
        if ref["kind"] == "previous-article":
            a = find_article(laws[t], ref["tart"])
            if a["deleted"]:
                return ("deleted-article", f"前條是已刪除的{art_label(ref['tart'])}")
        return None
    law = laws[t]
    if law["points"]:
        return "skip"
    if law["repealed"] and not laws[ref["src"]]["repealed"]:
        return ("repealed-law", f"《{law['name']}》已廢止")
    a = find_article(law, ref["tart"])
    if a is None:
        return ("no-article", f"《{law['name']}》沒有{art_label(ref['tart'])}")
    if a["deleted"]:
        return ("deleted-article", f"《{law['name']}》{art_label(ref['tart'])}已刪除")
    if ref["kind"] == "article":
        return None
    if a["table"]:
        return "skip"
    para = ref["tpara"]
    if ref.get("para_guess"):
        with_items = [k + 1 for k, p in enumerate(a["paras"]) if p["items"]]
        para = with_items[0] if len(with_items) == 1 else (1 if len(a["paras"]) == 1 else None)
        if para is None:
            return "skip"
    if para > len(a["paras"]):
        return ("no-paragraph", f"《{law['name']}》{art_label(ref['tart'])}只有 {len(a['paras'])} 項，沒有第 {para} 項")
    if ref["kind"] == "paragraph":
        return None
    items = a["paras"][para - 1]["items"]
    if ref["titem"] > len(items):
        where = f"{art_label(ref['tart'])}第 {para} 項" if len(a["paras"]) > 1 else art_label(ref["tart"])
        return ("no-item", f"《{law['name']}》{where}" + (f"只有 {len(items)} 款" if items else "沒有分款") +
                f"，沒有第 {ref['titem']} 款")
    if ref["kind"] == "item":
        return None
    subs = items[ref["titem"] - 1]["subs"]
    if ref["tsub"] > len(subs):
        return ("no-subitem", f"《{law['name']}》{art_label(ref['tart'])}第 {para} 項第 {ref['titem']} 款"
                + (f"只有 {len(subs)} 目" if subs else "沒有分目") + f"，沒有第 {ref['tsub']} 目")
    return None


CLAIM = re.compile(rf"[下左]列({NUM})(款|目)(?![或至])")


def count_faults(i, l):
    """「下列三款」 followed by a list of a different length."""
    for a in l["articles"]:
        if a["table"]:
            continue
        for pi, p in enumerate(a["paras"]):
            claims = [m for m in CLAIM.finditer(p["text"]) if m.group(2) == "款"]
            if len(claims) == 1 and p["items"] and cn_num(claims[0].group(1)) != len(p["items"]):
                yield {"src": i, "art": art_label(a["key"]), "para": pi + 1, "item": None,
                       "kind": "count-mismatch", "claimed": cn_num(claims[0].group(1)), "actual": len(p["items"]),
                       "quote": p["text"][max(0, claims[0].start() - 12):claims[0].end() + 6],
                       "detail": f"寫「{claims[0].group(0)}」，實際列了 {len(p['items'])} 款"}
            for ii, it in enumerate(p["items"]):
                claims = [m for m in CLAIM.finditer(it["text"]) if m.group(2) == "目"]
                if len(claims) == 1 and it["subs"] and cn_num(claims[0].group(1)) != len(it["subs"]):
                    yield {"src": i, "art": art_label(a["key"]), "para": pi + 1, "item": ii + 1,
                           "kind": "count-mismatch", "claimed": cn_num(claims[0].group(1)), "actual": len(it["subs"]),
                           "quote": it["text"][max(0, claims[0].start() - 12):claims[0].end() + 6],
                           "detail": f"寫「{claims[0].group(0)}」，實際列了 {len(it['subs'])} 目"}


MISSING = re.compile(rf"第({NUM})(?:之({NUM}))?第({NUM})(項|款)|笫({NUM})(條|項|款)")


def wording_faults(i, l):
    """A locator with a missing character, as in 本法第三十六第三項."""
    for a in l["articles"]:
        for m in MISSING.finditer(a["raw"]):
            yield {"src": i, "art": art_label(a["key"]), "para": None, "item": None, "kind": "missing-word",
                   "quote": a["raw"][max(0, m.start() - 12):m.end() + 6], "bad": m.group(0),
                   "detail": f"「{m.group(0)}」把「第」寫成「笫」" if m.group(0).startswith("笫")
                   else f"「{m.group(0)}」少了「條」字"}


def zh_num(x):
    """12 -> 十二, the way item labels are written."""
    d = "〇一二三四五六七八九"
    t, u = divmod(x, 10)
    return (d[t] if t > 1 else "") + ("十" if t else "") + (d[u] if u or not t else "") if x < 100 else str(x)


def numbering_faults(i, l):
    """Items, sub-items, articles and chapters must be numbered 1, 2, 3 … in order."""
    for a in l["articles"]:
        if a["table"]:
            continue
        for pi, p in enumerate(a["paras"]):
            labels = [it["label"] for it in p["items"]]
            joined = [k for k, it in enumerate(p["items"][:-1]) if p["items"][k + 1]["label"] > it["label"] + 1
                      and all(re.search(rf"[。）)；]{zh_num(x)}、", it["text"])
                              for x in range(it["label"] + 1, p["items"][k + 1]["label"]))]
            if labels and labels != list(range(1, len(labels) + 1)) and not joined:
                yield {"src": i, "art": art_label(a["key"]), "para": pi + 1, "item": None, "kind": "item-numbering",
                       "labels": labels, "detail": "款的編號是 " + "、".join(map(str, labels)),
                       "readings": [(i, ("ilabels", *a["key"], pi + 1))]}
            for ii, it in enumerate(p["items"]):
                if it["subs"] and it["subs"] != list(range(1, len(it["subs"]) + 1)):
                    yield {"src": i, "art": art_label(a["key"]), "para": pi + 1, "item": ii + 1,
                           "kind": "item-numbering", "labels": it["subs"],
                           "detail": "目的編號是 " + "、".join(map(str, it["subs"])),
                           "readings": [(i, ("slabels", *a["key"], pi + 1, ii + 1))]}
    keys = [a["key"] for a in l["articles"]]
    for k, c in Counter(keys).items():
        if c > 1:
            yield {"src": i, "art": art_label(k), "para": None, "item": None, "kind": "duplicate-article",
                   "detail": f"{art_label(k)}出現 {c} 次"}
    for x, y in zip(keys, keys[1:]):
        if y <= x:
            yield {"src": i, "art": art_label(y), "para": None, "item": None, "kind": "article-order",
                   "detail": f"{art_label(y)}排在{art_label(x)}之後"}
        elif y[1] == 0 and y[0] != x[0] + 1:
            yield {"src": i, "art": art_label(y), "para": None, "item": None, "kind": "article-gap",
                   "detail": f"{art_label(x)}之後直接是{art_label(y)}"}
    if keys and keys[0] != (1, 0) and not l["points"]:
        yield {"src": i, "art": art_label(keys[0]), "para": None, "item": None, "kind": "article-gap",
               "detail": f"第一條是{art_label(keys[0])}"}
    levels = ["編", "章", "節"]
    last = {u: 0 for u in levels}
    chain = []  # (level, number, 之一) of each heading so far, for Lean
    for c in l["chapters"]:
        m = re.match(rf"第\s*({NUM})\s*(編|章|節)\s*(之\s*({NUM}))?", c)
        if not m:
            continue
        k, unit = cn_num(m.group(1)), m.group(2)
        heading = (levels.index(unit), k, bool(m.group(3)))
        ok = k == last[unit] if m.group(3) else k == last[unit] + 1
        if not ok:
            prev = f"第 {last[unit]} {unit}" if last[unit] else f"開頭"
            yield {"src": i, "art": None, "para": None, "item": None, "kind": "chapter-numbering",
                   "detail": f"{prev}之後是「{c}」", "readings": [(None, ("chapter", list(chain), heading))]}
        chain.append(heading)
        last[unit] = k
        for lower in levels[levels.index(unit) + 1:]:
            last[lower] = 0


# A clause about an earlier text of the law: transitional rules, effective dates (…日修正之第四條至
# 第七條，自公布日施行), and the law at the time of an act (行為時第六十六條之二).
TRANSITIONAL = re.compile(r"不再適用|停止適用|修正前|修正施行前|施行前|廢止前|刪除前|原規定|改制前|繼續適用|仍適用|"
                          r"仍依|廢止|日修正|日增訂|修正之|增訂之|刪除|現行條文|行為時|施行期間|自[^，。；]{0,20}(施行|生效)")
TRANSITION = TRANSITIONAL


def repealed_mentions(i, l, laws, names):
    """Mentions of a repealed law, by name, outside a transitional clause."""
    for a in l["articles"]:
        for p in a["paras"]:
            for text in [p["text"]] + [it["text"] for it in p["items"]]:
                for s, e, j in names.mentions(text):
                    if not laws[j]["repealed"] or j == i:
                        continue
                    clause = re.split(r"[。；]", text[:s])[-1] + text[s:e] + re.split(r"[。；]", text[e:])[0]
                    if TRANSITION.search(clause):
                        continue
                    yield {"src": i, "art": art_label(a["key"]), "para": None, "item": None,
                           "kind": "mentions-repealed-law", "target": j, "written": text[s:e],
                           "quote": text[max(0, s - 12):e + 8], "detail": f"《{laws[j]['name']}》已廢止"}


# ---------------------------------------------------------------- main

def main():
    laws, stamp = load()
    names = Names(laws)
    faults, nrefs, checked = [], Counter(), Counter()
    for i, l in enumerate(laws):
        if l["repealed"] or l["pending"]:
            continue
        start = len(faults)
        for ref in extract_refs(i, laws, names):
            r = resolve(ref, laws)
            nrefs[ref["kind"]] += 1
            if (ref["kind"] == "article" and ref["target"] == i and ref["tart"] == l["articles"][ref["ai"]]["key"]
                    and not ref["after"].startswith(("第", "至")) and not ref["range"]
                    and not TRANSITIONAL.search(ref["context"])):
                faults.append(dict(ref, kind="self-reference", detail=f"{ref['art']}以條號引用自己（{ref['token']}）"))
            if r == "skip":
                continue
            checked[ref["kind"]] += 1
            if r:
                faults.append(dict(ref, kind=r[0], detail=r[1], kind_ref=ref["kind"], readings=readings(ref, r[0], laws)))
        faults += list(count_faults(i, l))
        faults += list(numbering_faults(i, l))
        faults += list(wording_faults(i, l))
        faults += list(logic_candidates(i, l))
        faults += list(repealed_mentions(i, l, laws, names))
        # Text not yet in force says nothing about the law today. A reference with a missing word
        # (第一百四十三之四第三項) is reported once, as missing-word, not as the place it misses.
        faults[start:] = [f for f in faults[start:]
                          if not (f.get("art") and art_key(f["art"]) in l["later"])
                          and not (f["kind"] == "chapter-numbering" and l["later"])
                          and not (f.get("kind_ref") and MISSING.search(f.get("quote", "")))]
    seen = Counter()
    for f in faults:
        l = laws[f["src"]]
        f.update(law=l["name"], level=l["level"], pcode=l["pcode"])
        if isinstance(f.get("target"), int):
            f["target_name"] = laws[f["target"]]["name"]
            f["target_pcode"] = laws[f["target"]]["pcode"]
        if f.get("tart"):
            f["tart"] = art_label(f["tart"])
        key = "|".join(str(f.get(k)) for k in ("pcode", "art", "para", "item", "kind", "token", "quote", "detail"))
        f["id"] = hashlib.sha1(key.encode()).hexdigest()[:10]
        seen[f["id"]] += 1
        if seen[f["id"]] > 1:
            f["id"] += f"-{seen[f['id']]}"
    OUT.mkdir(parents=True, exist_ok=True)
    lean = write_lean(faults, laws)
    keep = ("id", "law", "level", "pcode", "art", "para", "item", "kind", "detail", "quote", "token", "target_name",
            "target_pcode", "tart", "tpara", "titem", "tsub", "kind_ref", "claimed", "actual", "labels", "term", "lean")
    rows = [{k: f[k] for k in keep if f.get(k) is not None} for f in faults]
    (OUT / "faults.json").write_text(json.dumps(rows, ensure_ascii=False, indent=0), encoding="utf-8")
    inforce = [l for l in laws if not l["repealed"] and not l["pending"]]
    summary = {"database": stamp, "laws": sum(l["level"] == "law" for l in inforce),
               "regulations": sum(l["level"] == "order" for l in inforce),
               "articles": sum(len(l["articles"]) for l in inforce),
               "references": dict(nrefs), "references_checked": dict(checked),
               "faults": dict(Counter(f["kind"] for f in rows)), "lean": lean,
               "faults_by_level": {lv: dict(Counter(f["kind"] for f in rows if f["level"] == lv)) for lv in ("law", "order")}}
    (OUT / "summary.json").write_text(json.dumps(summary, ensure_ascii=False, indent=1), encoding="utf-8")
    print(json.dumps(summary, ensure_ascii=False, indent=1))



# ---------------------------------------------------------------- Lean

LEAN = ROOT / "TaiwanLaw/StatuteFaults"
LEAN_PARTS = 4  # the theorems are in this many files, which Lean checks at the same time
KINDS = {"repealed-law": "repealedLaw", "no-article": "noArticle", "deleted-article": "deletedArticle",
         "no-paragraph": "noParagraph", "no-item": "noItem", "no-subitem": "noSubitem",
         "no-previous": "noPrevious", "item-numbering": "itemNumbering", "chapter-numbering": "chapterNumbering"}


def readings(ref, kind, laws):
    """Every place a faulty reference may point at, as (law index or None, location)."""
    if ref["kind"] == "previous-article" and kind == "deleted-article":
        return [(ref["src"], ("a", *ref["tart"], False))]
    if ref["kind"].startswith("previous-"):
        pos = {"previous-article": ref["ai"] + 1, "previous-paragraph": ref["para"],
               "previous-item": ref["item"]}[ref["kind"]]
        return [(None, ("prev", ref["back"], pos))]
    alts = alternatives(ref, laws)
    assert alts and all(check_loc(laws[j], loc) for j, loc in alts), ref
    return alts


def lean_loc(loc):
    b = lambda x: "true" if x else "false"
    tup = lambda h: f"({h[0]}, {h[1]}, {b(h[2])})"
    tag, *v = loc
    if tag == "a":
        return f".art {v[0]} {v[1]} {b(v[2])}"
    if tag in ("p", "i", "s", "ilabels", "slabels"):
        return {"p": ".para", "i": ".item", "s": ".sub", "ilabels": ".itemLabels", "slabels": ".subLabels"}[tag] \
            + "".join(f" {x}" for x in v)
    if tag == "prev":
        return f".prev {v[0]} {v[1]}"
    return f".chapter [{', '.join(map(tup, v[0]))}] {tup(v[1])}"


LINE_MACRO = "zt!"


def zh(text, macro="zh!"):
    """A Lean `Text` literal. Control characters are written as escapes. `zt!` is the packed
    form for the lines of an article."""
    out = text.replace("\\", "\\\\").replace('"', '\\"')
    return macro + '"' + "".join(c if ord(c) >= 32 else f"\\x{ord(c):02x}" for c in out) + '"'


def raw_lines(a):
    """The lines of an article as the database prints them, without blank lines at the end."""
    lines = a["raw"].replace("\r\n", "\n").split("\n")
    while lines and not lines[-1].strip():
        lines.pop()
    return lines


def good_locator(bad):
    """第二十三第二項 -> 第二十三條第二項; 笫三條 -> 第三條."""
    if bad.startswith("笫"):
        return "第" + bad[1:]
    m = re.match(rf"第{NUM}", bad)
    return bad[:m.end()] + "條" + bad[m.end():]


def write_lean(faults, laws):
    """TaiwanLaw/StatuteFaults/: the text of the articles that the proofs read (Data.lean), a
    theorem that Lean reads the same structure from each as this script, and one theorem for each
    fault (Part1.lean to Part4.lean)."""
    proved = [f for f in faults if f["kind"] in KINDS]
    circular = [f for f in faults if f["kind"] == "circular-definition" and f.get("def_arts")]
    mentions = [f for f in faults if f["kind"] == "mentions-repealed-law"]
    wording = [f for f in faults if f["kind"] == "missing-word"]
    need = defaultdict(set)  # law index -> the articles whose text a proof reads
    for f in proved:
        for j, loc in f["readings"]:
            if j is not None:
                need[j]
                if loc[0] in ("a", "p", "i", "s", "ilabels", "slabels"):
                    need[j].add((loc[1], loc[2]))
    for f in circular:
        need[f["src"]].update(f["def_arts"])
    for f in mentions:
        need[f["src"]].add(art_key(f["art"]))
        need[f["target"]]
    for f in wording:
        need[f["src"]].add(art_key(f["art"]))
    name = {j: f"law_{laws[j]['pcode']}" for j in need}
    assert len(set(name.values())) == len(name)
    note = "-- Written by scripts/statutes.py from the Laws & Regulations Database. Do not edit."
    out = [note, "import TaiwanLaw.Statutes", "", "set_option maxRecDepth 100000", "",
           "namespace TaiwanLaw.Statutes", ""]
    thms = []  # each theorem, as lines
    pairs = lambda ks: "[" + ", ".join(f"({a}, {b})" for a, b in ks) + "]"
    read = Counter()
    for j in sorted(need, key=name.get):
        l = laws[j]
        out.append(f"/-- 《{l['name']}》 -/")
        if l["repealed"]:
            out += [f"noncomputable def {name[j]} : Law := {{ name := {zh(l['name'])}, repealed := true }}", ""]
            continue
        keys = sorted({a["key"] for a in l["articles"]})
        base = [n_ for n_, k in keys if k == 0]
        runs = []
        for x in base:
            if runs and runs[-1][1] == x - 1:
                runs[-1][1] = x
            else:
                runs.append([x, x])
        texts, shapes = [], []
        for key in sorted(need[j]):
            a = find_article(l, key)
            if a:
                lines = raw_lines(a)
                texts.append(f"    (({key[0]}, {key[1]}), [" + ",\n      ".join(zh(x, LINE_MACRO) for x in lines) + "])")
                shape = "[" + ", ".join("[" + ", ".join(str(len(it["subs"])) for it in p["items"]) + "]"
                                        for p in a["paras"]) + "]"
                shapes.append(f"(({key[0]}, {key[1]}), {'true' if a['table'] else 'false'}, {shape})")
                read["articles"] += 1
                read["characters"] += sum(map(len, lines))
        out += [f"noncomputable def {name[j]} : Law where",
                f"  name := {zh(l['name'])}",
                f"  runs := {pairs(runs)}",
                f"  inserted := {pairs([k for k in keys if k[1]])}",
                "  texts := [" + (",\n".join(texts).lstrip() if texts else "") + "]", ""]
        if shapes:
            # Lean reads the same paragraphs, items and sub-items from the text as parse_article.
            thms.append([f"/-- Lean reads the same paragraphs, items and sub-items from 《{l['name']}》 as the script. -/",
                         f"theorem parse_{l['pcode']} : {name[j]}.texts.map (fun (k, ls) => (k, (parse ls).table, (parse ls).shape)) =",
                         f"    [{', '.join(shapes)}] := by decide +kernel", ""])
            read["laws"] += 1
    for f in proved:
        f["lean"] = "f_" + f["id"].replace("-", "_")
        where = f["law"] + (f" {f['art']}" if f.get("art") else "")
        reads = ", ".join(f"({name[j] if j is not None else '{}'}, {lean_loc(loc)})" for j, loc in f["readings"])
        thms.append([f"/-- {where}：{f['detail']} -/",
                     f"theorem {f['lean']} : proved .{KINDS[f['kind']]} [{reads}] = true := by decide +kernel", ""])
    for f in circular:
        f["lean"] = "c_" + f["id"].replace("-", "_")
        t, u = f["pair"]
        thms.append([f"/-- {f['law']} {f['art']}：{f['detail']} -/",
                     f"theorem {f['lean']} : circular ({name[f['src']]}.defs {pairs(f['def_arts'])}) {zh(t)} {zh(u)} = true := by decide +kernel", ""])
    for f in mentions:
        f["lean"] = "m_" + f["id"].replace("-", "_")
        k = art_key(f["art"])
        thms.append([f"/-- {f['law']} {f['art']}：{f['detail']} -/",
                     f"theorem {f['lean']} : namesRepealed {name[f['target']]} {zh(f['written'])} ({name[f['src']]}.nodes ({k[0]}, {k[1]})) = true := by decide +kernel", ""])
    for f in wording:
        f["lean"] = "w_" + f["id"].replace("-", "_")
        k = art_key(f["art"])
        thms.append([f"/-- {f['law']} {f['art']}：{f['detail']} -/",
                     f"theorem {f['lean']} : hasMissingWord ({name[f['src']]}.lines ({k[0]}, {k[1]})) {zh(f['bad'])} {zh(good_locator(f['bad']))} = true := by decide +kernel", ""])
    out.append("end TaiwanLaw.Statutes")
    LEAN.mkdir(exist_ok=True)
    (LEAN / "Data.lean").write_text("\n".join(out) + "\n", encoding="utf-8")
    for part in range(LEAN_PARTS):
        lines = [note, "import TaiwanLaw.StatuteFaults.Data", "", "set_option maxRecDepth 100000", "",
                 "namespace TaiwanLaw.Statutes", ""]
        for t in thms[part::LEAN_PARTS]:
            lines += t
        (LEAN / f"Part{part + 1}.lean").write_text("\n".join(lines) + "end TaiwanLaw.Statutes\n", encoding="utf-8")
    LEAN.with_suffix(".lean").write_text("\n".join(
        [note, "import TaiwanLaw.StatuteFaults.Data"] + [f"import TaiwanLaw.StatuteFaults.Part{k + 1}" for k in range(LEAN_PARTS)]) + "\n",
        encoding="utf-8")
    return dict(read, theorems=len(proved) + len(circular) + len(mentions) + len(wording),
                by_kind={"structure": len(proved), "circular-definition": len(circular),
                         "mentions-repealed-law": len(mentions), "missing-word": len(wording)})


# ---------------------------------------------------------------- definitions

SCOPE = r"本(?:法|條例|通則|細則|辦法|規則|準則|標準|要點)"
DEF_ONE = re.compile(SCOPE + r"(?:所稱|用詞)之?「?([^，。；：「」、及與或]{1,24}?)」?，(?:係)?(?:指|謂)(.+?)(?:。|；|$)")
DEF_LIST = re.compile(SCOPE + r"(?:用詞|所用名詞|所稱用詞)[^。：]{0,8}(?:定義|意義|釋義)如下")
DEF_ITEM = re.compile(rf"^{NUM}、「?([^：:，。「」]{{1,24}}?)」?[：:](?:係)?(?:指|謂)?(.+)$")
DEF_CALL = re.compile(r"(?:^|[。；])稱([^，。；者]{1,20})者，(?:係)?謂(.+?)(?:。|；|$)")


def definitions(l):
    """Every term the law defines for itself as a whole: (term, article, text, in a list).
    Lean reads the definitions that are items of a list (`Parsed.defs` in TaiwanLaw/StatuteText.lean)."""
    out = []
    for a in l["articles"]:
        for p in a["paras"]:
            for m in DEF_ONE.finditer(p["text"]):
                out.append((m.group(1), a["key"], m.group(2), False))
            for m in DEF_CALL.finditer(p["text"]):
                out.append((m.group(1), a["key"], m.group(2), False))
            if DEF_LIST.search(p["text"]):
                for it in p["items"]:
                    if m := DEF_ITEM.match(it["text"]):
                        out.append((m.group(1), a["key"], m.group(2), True))
    return out


def logic_candidates(i, l):
    """Candidates for a reading: a term defined twice with different words, and definitions that
    lead back to themselves."""
    defs = definitions(l)
    by = defaultdict(list)
    for t, k, d, listed in defs:
        by[t].append((k, d, listed))
    for t, ds in by.items():
        texts = {re.sub(r"\W", "", d) for k, d, _ in ds}
        if len(ds) > 1 and len(texts) > 1:
            yield {"src": i, "art": art_label(ds[1][0]), "kind": "conflicting-definition", "term": t,
                   "detail": f"「{t}」在{'、'.join(art_label(k) for k, d, _ in ds)}各有定義",
                   "quote": " ／ ".join(d[:80] for k, d, _ in ds)}
    terms = [t for t in by if len(t) >= 2]
    first = {t: by[t][0] for t in terms}
    for t in terms:
        k, d, listed = first[t]
        for u in terms:
            if u != t and u in d and t in first[u][1] and t not in u and u not in t and t < u:
                # Lean proves the pair when both definitions are the first items of lists.
                both = listed and first[u][2] and all(x[0] != y for x in defs if not x[3] for y in (t, u))
                yield {"src": i, "art": art_label(k), "kind": "circular-definition", "term": t,
                       "pair": (t, u), "def_arts": sorted({k, first[u][0]}) if both else None,
                       "detail": f"「{t}」的定義用到「{u}」，「{u}」的定義又用到「{t}」",
                       "quote": f"{t}：{d[:80]} ／ {u}：{first[u][1][:80]}"}


if __name__ == "__main__":
    main()
