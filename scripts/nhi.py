#!/usr/bin/env python3
"""Find structural faults in the two rule books of the National Health Insurance:
藥品給付規定 (附件六) and 特殊材料給付規定 (附件七) of 全民健康保險藥物給付項目及支付標準.

The rule books exist only as PDF. This script reads the text that pypdf extracts, so a fault
can come from the PDF text layer and not from the rule. Each candidate needs a second reading.

Input:  sources/nhi/drug-full/drug-rules-full.pdf     (藥品給付規定, full text)
        sources/nhi/device-full/device-rules-all.pdf  (特材給付規定: all versions, current, new)
        sources/nhi/service-items/service-items.csv   (醫療服務給付項目及支付標準, open data;
                                                       optional, see service_items)
        data/nhi/reviews.json                         (verdicts of the second reading)
Output: data/nhi/candidates.json, data/nhi/summary.json, and the data that Lean checks
        (TaiwanLaw/NhiFaults.lean, checked by TaiwanLaw/Nhi; only with the open data)

Run from the repository root: python3 -I scripts/nhi.py
"""
import hashlib
import json
import re
import unicodedata
from collections import Counter, defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SRC = ROOT / "sources/nhi"
OUT = ROOT / "data/nhi"
DRUG = SRC / "drug-full/drug-rules-full.pdf"
DEVICE = SRC / "device-full/device-rules-all.pdf"
REVIEWS = OUT / "reviews.json"
LEAN = ROOT / "TaiwanLaw/NhiFaults.lean"

CJK = "一二三四五六七八九十"
ROMAN = "ⅠⅡⅢⅣⅤⅥⅦⅧⅨⅩⅪⅫ"
LROMAN = "ⅰⅱⅲⅳⅴⅵⅶⅷⅸⅹⅺⅻ"
ASCII_ROMAN = ["I", "II", "III", "IV", "V", "VI", "VII", "VIII", "IX", "X", "XI", "XII"]
CIRCLED = "①②③④⑤⑥⑦⑧⑨⑩⑪⑫⑬⑭⑮⑯⑰⑱⑲⑳"


def pdf_text(pdf):
    """Text of a PDF, one form feed between pages. The text is cached next to the PDF."""
    txt = pdf.with_suffix(".txt")
    if not txt.exists():
        import pypdf
        txt.write_text("\f".join(p.extract_text() or "" for p in pypdf.PdfReader(pdf).pages))
    return txt.read_text()


def norm(s):
    """Full-width forms and Kangxi radicals to ordinary characters; Roman numeral signs stay."""
    s = s.replace("㇐", "一").replace("㇠", "乙")
    return "".join(unicodedata.normalize("NFKC", c)
                   if "\u2e80" <= c <= "\u2fdf" or "\uff01" <= c <= "\uff5e" else c for c in s)


def cjk_num(s):
    """一 -> 1, 十二 -> 12, 二十四 -> 24."""
    if "十" not in s:
        return CJK.index(s) + 1 if len(s) == 1 else None
    tens, _, ones = s.partition("十")
    return (CJK.index(tens) + 1 if tens else 1) * 10 + (CJK.index(ones) + 1 if ones else 0)


def roc(s):
    """'113/12/1' -> (113, 12, 1)."""
    return tuple(int(x) for x in re.split(r"[/.]", s))


# These kinds are differences between two records of one fact. The rule itself is not unclear.
RECORD = {"history-incomplete", "history-out-of-order", "start-date-differs"}


def fault(out, doc, where, kind, detail, quote, **more):
    key = "|".join([doc, where, kind, detail])
    out.append({"id": hashlib.sha1(key.encode()).hexdigest()[:10], "doc": doc, "where": where,
                "kind": kind, "tier": "record" if kind in RECORD else "structure",
                "detail": detail, "quote": quote.strip(), **more})


# ---------------------------------------------------------------- list markers

MARKERS = [
    ("一、", re.compile(rf"^([{CJK}]{{1,3}})、")),
    ("(一)", re.compile(rf"^\(([{CJK}]{{1,3}})\)")),
    ("1.", re.compile(r"^(\d{1,2})\.(?![\d.])")),
    ("(1)", re.compile(r"^\((\d{1,2})\)")),
    ("Ⅰ.", re.compile(rf"^([{ROMAN}]|[IVX]{{1,4}})\s?[.、:]")),
    ("ⅰ.", re.compile(rf"^([{LROMAN}]|[ivx]{{1,4}})\s?[.、]")),
    ("A.", re.compile(r"^([A-H])[.、](?![A-Za-z]\.)")),
    ("a.", re.compile(r"^([a-h])[.、](?![A-Za-z]\.)")),
    ("①", re.compile(rf"^([{CIRCLED}])")),
]
# A wrapped line that starts with "(2)或(3)…" or "1.及2.…" continues a sentence; it is no item.
NOT_ITEM = re.compile(r"^\s*(?:[、，。；至~～\-]|[或及和與之]\s*[\d(第上前]|項|點|款|者|所列|規定|條件|情[形況]|\))")
FACTOR = re.compile(r"^(?:VII|VIII|IX|XI|XIII):")  # 凝血因子 VIII:C is no list item
DECIMAL = re.compile(r"\d+\s*(?:mg|g\b|mL|ml|L\b|倍|%|公|毫|IU|U\b|mm|cm|mcg|μ|ng|mEq|kg|[~\-/x×*])")


def marker(line):
    """(type, ordinal, rest) when the line starts a list item."""
    s = line.lstrip()
    for kind, rx in MARKERS:
        m = rx.match(s)
        if not m or FACTOR.match(s):
            continue
        g, rest = m.group(1), s[m.end():]
        if kind in ("一、", "(一)"):
            n = cjk_num(g)
        elif kind in ("1.", "(1)"):
            n = int(g)
        elif kind == "Ⅰ.":
            n = ROMAN.index(g) + 1 if g in ROMAN else (
                ASCII_ROMAN.index(g) + 1 if g in ASCII_ROMAN else None)
        elif kind == "ⅰ.":
            n = LROMAN.index(g) + 1 if g in LROMAN else (
                ASCII_ROMAN.index(g.upper()) + 1 if g.upper() in ASCII_ROMAN else None)
        elif kind in ("A.", "a."):
            n = ord(g.upper()) - 64
        else:
            n = CIRCLED.index(g) + 1
        if n is None or n == 0 or NOT_ITEM.match(rest) or not rest.strip():
            continue
        return kind, n, rest, False
    # "3.6歲以上…" is item 3 that starts with a number; "2.5 mg" on a wrapped line is not.
    m = re.match(r"^(\d{1,2})\.(?=\d{1,3}(?![\d.]))", s)
    if m and not DECIMAL.match(s[m.end():]):
        return "1.", int(m.group(1)), s[m.end():], True
    return None


def to_cjk(n):
    tens, ones = divmod(n, 10)
    return (CJK[tens - 1] if tens > 1 else "") + ("十" if tens else "") + (CJK[ones - 1] if ones else "")


def label(kind, n):
    """Pattern that finds the label of item n when it is inside a line."""
    if n > 12 and kind in ("Ⅰ.", "ⅰ."):
        return re.compile(r"(?!)")
    return re.compile({
        "一、": lambda: re.escape(to_cjk(n)) + "、",
        "(一)": lambda: rf"\({to_cjk(n)}\)",
        "1.": lambda: rf"(?<![\d.]){n}\.",
        "(1)": lambda: rf"\({n}\)",
        "Ⅰ.": lambda: rf"{ROMAN[n - 1]}|(?<![A-Za-z]){ASCII_ROMAN[n - 1]}(?![A-Za-z])",
        "ⅰ.": lambda: rf"{LROMAN[n - 1]}|(?<![A-Za-z]){ASCII_ROMAN[n - 1].lower()}(?![A-Za-z])",
        "A.": lambda: rf"(?<![A-Za-z]){chr(64 + n)}[.、]",
        "a.": lambda: rf"(?<![A-Za-z]){chr(96 + n)}[.、]",
        "①": lambda: CIRCLED[n - 1] if n <= 20 else "(?!)",
    }[kind]())


def sequence_faults(lines):
    """Walk the list items of one rule and report duplicate and skipped numbers.

    Lists nest in any order of marker types. The stack holds one entry for each open list. An
    item continues the innermost open list of its type whose next number it is. Number 1 opens
    a new list. Any other number is a duplicate, a gap or a step back in the innermost list of
    its type. A step back is not reported: it is usually a reference at the start of a wrapped
    line. A gap is not reported when the labels that it skips are inside the lines between.

    Returns (faults, items); items are the (type, ordinal) pairs of the list items."""
    # entries: [type, last ordinal, line index of last item, labels of the list so far]
    stack, found, items = [], [], set()
    for i, line in enumerate(lines):
        mk = marker(line)
        if not mk:
            continue
        kind, n, _, weak = mk
        same = [k for k in range(len(stack) - 1, -1, -1) if stack[k][0] == kind]
        hit = next((k for k in same if stack[k][1] + 1 == n), None)
        if hit is not None:
            del stack[hit + 1:]
            stack[hit][1:3] = [n, i]
            stack[hit][3].append(n)
        elif weak:
            continue
        elif n == 1:
            stack.append([kind, 1, i, [1]])
        elif same:
            k = same[0]
            last, at = stack[k][1], stack[k][2]
            if n == last:
                found.append(("duplicate-number", kind, n, at, i, stack[k][3] + [n]))
            elif n > last + 1:
                between = "\n".join(lines[at:i])
                if all(label(kind, x).search(between) for x in range(last + 1, n)):
                    found.append(("inline-number", kind, (last, n), at, i, None))
                    items.update((kind, x) for x in range(last + 1, n))
                    stack[k][3].extend(range(last + 1, n + 1))
                else:
                    found.append(("skipped-number", kind, (last, n), at, i, stack[k][3] + [n]))
                    stack[k][3].append(n)
                del stack[k + 1:]
                stack[k][1:3] = [n, i]
            else:
                continue
        else:
            continue
        items.add((kind, n))
    return found, items


# ---------------------------------------------------------------- 藥品給付規定

DATE = re.compile(r"(?<![\d/.])(\d{2,3})/(\d{1,2})/(\d{1,2})(?![\d/])")
# "9.100.Name", "3.3.23. 4%…", "7.1 .Name", and with no last dot "2.1.1.6 Clopidogrel".
HEADING = re.compile(r"^(\d{1,2}(?:\.\d{1,3}){1,5})(?:\s?\.\s*(?=[^\d\s.])|\.\s+(?=\d+%)"
                     r"|(?<=\.\d{1}\.\d{1})\s+(?=[A-Z][a-z])|(?<=\.\d{1}\.\d{2})\s+(?=[A-Z][a-z]))")
CHAPTER = re.compile(r"^第\s*(\d{1,2})\s*節\s*(.*)")
UPDATED = re.compile(r"^\((\d{3})\.(\d{1,2})\.(\d{1,2})更新\)\s*$")
TABLE_NO = rf"附表[{CJK}]+(?:之[{CJK}]+)?(?:-[A-Z])?"
APPENDIX = re.compile(rf"^({TABLE_NO})\s*[:\-]?\s*(.*)")
SENTENCE_END = re.compile(r"[。)\]:;]\s*$")


def drug_sections(text):
    """Split the drug rules into 通則, numbered sections and 附表.

    Returns (updated, sections, appendices). A section is {no, title, page, lines}; lines are
    (page, text). A line is a heading only when its number is in the current 節. A line that
    starts with a number already used, after a line that does not end a sentence, is a wrapped
    reference and not a heading. The 附表 start at the first page whose first line is a 附表
    label; appendices maps a label to {title, pages, deleted}. textless lists the pages among
    the 附表 that have no text layer."""
    updated, sections, cur, chapter = None, [], None, None
    appendices, table, textless = {}, None, []
    seen, prev = set(), ""
    for pno, page in enumerate(text.split("\f"), 1):
        content = []
        for k, line in enumerate(page.split("\n")):
            s = line.strip()
            m = UPDATED.match(s)
            if k < 3 and m:
                updated = tuple(int(x) for x in m.groups())
            elif s and not (k < 3 and re.fullmatch(r"\d{1,3}", s)):  # not the page number
                content.append(s)
        m = APPENDIX.match(content[0]) if content else None
        if m:
            table = appendices.setdefault(m.group(1), {
                "title": m.group(2), "pages": [], "deleted": "刪除" in content[0]})
        if table is not None:
            if content:
                table["pages"].append(pno)
            else:
                textless.append(pno)  # a scanned page; its 附表 label cannot be read
            continue
        for s in content:
            m = CHAPTER.match(s)
            if m and (chapter is None or int(m.group(1)) == chapter + 1):
                chapter = int(m.group(1))
                cur = {"no": f"第{chapter}節", "title": m.group(2).strip(), "page": pno, "lines": []}
                sections.append(cur)
                prev = s
                continue
            m = HEADING.match(s)
            if (m and chapter is not None and int(m.group(1).split(".")[0]) == chapter
                    and not re.match(r"[之暨及或、至]", s[m.end():])
                    and not (m.group(1) in seen and not SENTENCE_END.search(prev))):
                seen.add(m.group(1))
                cur = {"no": m.group(1), "title": s[m.end():], "page": pno, "lines": []}
                sections.append(cur)
                prev = s
                continue
            if cur is None:
                cur = {"no": "通則", "title": "藥品給付規定通則", "page": pno, "lines": []}
                sections.append(cur)
            cur["lines"].append((pno, s))
            prev = s
    return updated, sections, appendices, textless


def heading_dates(sec):
    """Dates in the amendment list of a heading. The list can run over the next lines."""
    head, used = sec["title"], 0
    for _, s in sec["lines"]:
        if head.count("(") <= head.count(")") and not re.search(r"[;、及]\s*$", head):
            break
        head += s
        used += 1
    return [roc(m.group(0)) for m in DATE.finditer(head)], used


def table_key(ref):
    """附表二十六之三 -> (26, 3, 0); 附表二-D -> (2, 0, 4)."""
    m = re.fullmatch(rf"附表([{CJK}]+)(?:之([{CJK}]+))?(?:-([A-Z]))?", ref)
    return (cjk_num(m.group(1)), cjk_num(m.group(2)) if m.group(2) else 0,
            ord(m.group(3)) - 64 if m.group(3) else 0)


def section_number(no):
    """'9.85.1' -> 9085001, as sectionNumber in TaiwanLaw/Nhi.lean."""
    n = 0
    for part in no.split("."):
        assert 1 <= int(part) <= 999, no
        n = n * 1000 + int(part)
    return n


def scanned(ref, appendices, textless):
    """True when a page with no text layer is at the place where this 附表 must be."""
    key = table_key(ref)
    before = max((v["pages"][-1] for a, v in appendices.items() if table_key(a) < key), default=0)
    after = min((v["pages"][0] for a, v in appendices.items() if table_key(a) > key), default=10**6)
    return any(before < p < after for p in textless)


def context(lines, i, before=1, after=1):
    return "\n".join(s for _, s in lines[max(0, i - before): i + after + 1])


def check_drug(out, proof):
    updated, sections, appendices, textless = drug_sections(norm(pdf_text(DRUG)))
    numbers = [s["no"] for s in sections]
    known = set(numbers)
    proof["sections"] = sorted({n for n in numbers if "." in n}, key=section_number)
    proof["tables"] = [table_key(a) for a, v in appendices.items() if not v["deleted"]]
    proof["table_refs"], proof["general_refs"] = [], []
    stats = Counter(sections=len(sections), rule_pages=sections[-1]["lines"][-1][0],
                    appendices=len(appendices))
    general = {cjk_num(m.group(1)) for _, s in sections[0]["lines"]
               for m in [re.match(rf"^([{CJK}]{{1,3}})、", s)] if m}
    proof["general"] = sorted(general)

    # 1. Section numbers: duplicates, and numbers that skip one or more places.
    for no, c in Counter(numbers).items():
        if c > 1:
            pages = [s["page"] for s in sections if s["no"] == no]
            fault(out, "drug", no, "duplicate-section", f"節次 {no} 出現 {c} 次",
                  "\n".join(f"{no}.{s['title']}" for s in sections if s["no"] == no), pages=pages)
    children = defaultdict(list)
    for s in sections:
        if "." in s["no"]:
            parent, _, last = s["no"].rpartition(".")
            children[parent].append((int(last), s))
    gaps = []
    for parent, kids in children.items():
        if "." in parent and parent not in known:
            fault(out, "drug", kids[0][1]["no"], "missing-parent-section",
                  f"有 {kids[0][1]['no']}，但是沒有上一層 {parent}",
                  f"{kids[0][1]['no']}.{kids[0][1]['title']}", pages=[kids[0][1]["page"]],
                  claim=f'listed sections (sec! "{parent}") = false')
        seen = sorted({k for k, _ in kids})
        gaps += [f"{parent}.{k}" for k in range(1, seen[-1]) if k not in seen]
        order = [k for k, _ in kids]
        for a, b in zip(kids, kids[1:]):
            if b[0] < a[0]:
                fault(out, "drug", b[1]["no"], "section-out-of-order",
                      f"{b[1]['no']} 排在 {a[1]['no']} 之後",
                      f"{a[1]['no']}.{a[1]['title']}\n…\n{b[1]['no']}.{b[1]['title']}",
                      pages=[a[1]["page"], b[1]["page"]])
    stats["section_numbers_not_used"] = len(gaps)

    limit = (updated[0] + 1, 12, 31) if updated else (999, 12, 31)
    for sec in sections:
        lines, where = sec["lines"], sec["no"]
        texts = [s for _, s in lines]

        # 2. Item numbers inside one rule.
        seq, items = sequence_faults(texts)
        for kind, mk, n, at, i, labels in seq:
            if kind == "inline-number":
                stats["item_labels_inside_lines"] += 1
                continue
            detail = (f"項次 {mk} 的第 {n} 項出現兩次" if kind == "duplicate-number"
                      else f"項次 {mk} 從 {n[0]} 跳到 {n[1]}")
            fault(out, "drug", where, kind, detail,
                  f"{texts[at]}\n…\n{context(lines, i, 1, 0)}" if i - at > 2 else context(lines, i, i - at, 0),
                  pages=sorted({lines[at][0], lines[i][0]}), title=sec["title"][:60],
                  claim=f"ordered {labels} = false")
            stats[kind] += 1

        # 3. Dates: not a calendar date, earlier than the insurance (84/3/1), or after the
        #    year that follows the update.
        head, used = heading_dates(sec)
        body = []
        notes = next((i for i, s in enumerate(texts) if s.startswith("◎")), len(texts))
        for i, (pno, s) in enumerate(lines):
            for m in DATE.finditer(s):
                d = roc(m.group(0))
                if re.match(r"\.\d|\s*(?:mcg|mg|μg)", s[m.end():]) or not (d[1] <= 12 and d[2] <= 31):
                    continue  # a dose such as 92/55/22 mcg
                if used <= i < notes:  # the lines from the first ◎ on are titles of 附表
                    body.append((d, i))
                bad = not (1 <= d[1] <= 12 and 1 <= d[2] <= 31)
                if bad or d < (84, 3, 1) or d > limit:
                    if re.search(r"[A-Za-z%]\s*$", s[:m.start()]) or re.match(r"\s*[A-Za-z%]", s[m.end():]):
                        continue  # a ratio or a dose such as 20/12.5/5 mg
                    fault(out, "drug", where, "impossible-date", f"日期 {m.group(0)} 不合理",
                          context(lines, i, 0, 0), pages=[pno], title=sec["title"][:60])
        for _, s in [(0, sec["title"])]:
            for m in DATE.finditer(s):
                d = roc(m.group(0))
                if not (1 <= d[1] <= 12 and 1 <= d[2] <= 31) or d < (84, 3, 1) or d > limit:
                    fault(out, "drug", where, "impossible-date", f"日期 {m.group(0)} 不合理",
                          f"{where}.{s}", pages=[sec["page"]], title=sec["title"][:60])
        stats["dates"] += len(head) + len(body)

        # 4. The amendment lists of the heading: the order inside each list, and dates of the
        #    items that no list has. A heading for two drugs has two lists.
        whole = f"{where}.{sec['title']}" + "".join(texts[:used])
        for group in re.findall(r"\(([^()]*)\)", whole):
            ds = [roc(m.group(0)) for m in DATE.finditer(group)]
            for a, b in zip(ds, ds[1:]):
                if b < a:
                    fault(out, "drug", where, "history-out-of-order",
                          f"修訂日期 {'/'.join(map(str, b))} 排在 {'/'.join(map(str, a))} 之後",
                          whole, pages=[sec["page"]])
        if head:
            stats["sections_with_history"] += 1
            missing = sorted({d for d, _ in body} - set(head))
            if missing:
                i = next(i for x, i in body if x == missing[0])
                fault(out, "drug", where, "history-incomplete",
                      "規定內有 " + "、".join("/".join(map(str, d)) for d in missing)
                      + f"，但是標題的修訂日期沒有（共 {len(missing)} 個日期）",
                      whole + "\n…\n" + context(lines, i, 0, 0), pages=[sec["page"]],
                      dates=len(missing))

        # 5. References inside the rule book.
        joined = "\n".join(texts)
        have = defaultdict(set)
        for kind, n in items:
            have[kind].add(n)
        for m in re.finditer(r"第\s*(\d{1,2})\s*[點項]|[上前]述\s*(?:第\s*)?(\d{1,2})(?![\d.]*\s*[A-Za-z%個種項類次週年月日歲倍])"
                             r"|[上前]述\s*\((\d{1,2})\)", joined):
            n = int(m.group(1) or m.group(2) or m.group(3))
            kind = "(1)" if m.group(3) else "1."
            stats["item_references"] += 1
            if n not in have[kind]:
                a = joined.rfind("\n", 0, m.start()) + 1
                b = joined.find("\n", m.end())
                fault(out, "drug", where, "item-reference", f"引用「{m.group(0)}」，但是本規定沒有項次 {kind} 的第 {n} 項",
                      joined[max(0, a - 80): b if b > 0 else None], title=sec["title"][:60],
                      pages=[sec["page"]])
        # CJK text wraps inside a word, so 附表 and 通則 numbers are read from the joined lines.
        flat = "".join(texts)
        for m in re.finditer(rf"通則\s*第?\s*([{CJK}]{{1,3}})(?![{CJK}])", flat):
            stats["general_references"] += 1
            proof["general_refs"].append(cjk_num(m.group(1)))
            if cjk_num(m.group(1)) not in general:
                fault(out, "drug", where, "general-rule-reference",
                      f"引用「{m.group(0)}」，但是通則只有 {len(general)} 點",
                      flat[max(0, m.start() - 60): m.end() + 30], pages=[sec["page"]],
                      title=sec["title"][:60])
        for m in re.finditer(TABLE_NO, flat):
            ref = m.group(0)
            stats["appendix_references"] += 1
            hit = appendices.get(ref)
            if "刪除" in flat[m.end(): m.end() + 6]:  # ◎附表十六之二:(刪除)
                continue
            proof["table_refs"].append(table_key(ref))
            if hit is None and scanned(ref, appendices, textless):
                stats["appendix_references_on_scanned_pages"] += 1
            elif hit is None and not any(a.startswith(ref + "之") or a.startswith(ref + "-")
                                         for a in appendices):
                base = re.sub(r"(之[^之]+|-[A-Z])$", "", ref)
                near = "、".join(a for a in appendices if a == base or a.startswith(base + "之")
                                or a.startswith(base + "-"))
                fault(out, "drug", where, "appendix-reference",
                      f"引用{ref}，但是沒有這個附表" + (f"（有 {near}）" if near else ""),
                      flat[max(0, m.start() - 70): m.end() + 40], pages=[sec["page"]],
                      title=sec["title"][:60])
            elif hit and hit["deleted"]:
                fault(out, "drug", where, "appendix-reference", f"引用{ref}，但是這個附表已刪除",
                      flat[max(0, m.start() - 70): m.end() + 40], pages=[sec["page"]],
                      title=sec["title"][:60])
        for m in re.finditer(r"(?<![\d.A-Za-z/])(\d{1,2}(?:\.\d{1,3}){1,5})\.?(?![\d%週])", joined):
            ref = m.group(1)
            a = joined.rfind("\n", 0, m.start()) + 1
            before, after = joined[max(a, m.start() - 12): m.start()], joined[m.end(): m.end() + 14]
            cited = (ref.count(".") >= 2 and joined[a: m.start()].strip()) or re.search(
                r"(給付規定|規定第?|節|同|依|參[照考]|詳見?|符合)\s*$", before) and not re.match(
                r"\s*(mg|mL|ml|g|倍|公|%|歲|個|mm|cm|μ|ng|IU|U|次|kg|分|以|至|~|-|x|X|/)", after)
            if not cited:
                continue
            stats["section_references"] += 1
            proof["section_refs"].append(ref)
            if ref not in known:
                b = joined.find("\n", m.end())
                fault(out, "drug", where, "section-reference", f"引用節次 {ref}，但是沒有這個節次",
                      joined[max(0, a - 60): b if b > 0 else None], title=sec["title"][:60],
                      pages=[sec["page"]])
    cited = set(re.findall(TABLE_NO, "".join(s for sec in sections for _, s in sec["lines"])))
    never = [a for a, v in appendices.items() if not v["deleted"] and a not in cited
             and re.sub(r"(之[^之]+|-[A-Z])$", "", a) not in cited]
    return {"updated": "/".join(map(str, updated)) if updated else None, **stats,
            "unused_section_numbers": gaps, "appendices_never_cited": never,
            "pages_without_text": textless,
            "appendix_labels": list(appendices)}


# ---------------------------------------------------------------- 特材給付規定

CODE = r"[A-Z]\d{3}[-.]\d{1,2}[A-Z]?"
SPAN = re.compile(r"(\d{3}/\d{2}/\d{2})\s+(\d{3}/\d{2}/\d{2})[ \t]*")
SIZE = r"[A-Z](?:-?[A-Z])*-?"
CLASS_REF = re.compile(r"(?<![A-Za-z\d])([A-Z]\d{3}-\d{1,2})(?![\d.])")
SERVICE = re.compile(r"(?<![A-Za-z\d])(\d{5})([A-Z])(?![A-Za-z\d])")
PART = re.compile(r"全民健康保險特殊材料給付規定\(([^\n]*)\)\n給付規定分類碼[^\n]*\n")
PARTS = ["all", "current", "new"]
SERVICE_ITEMS = SRC / "service-items/service-items.csv"


def device_rows(text):
    """Rows of the three tables of the device PDF: every version, the current version, and the
    versions made in the current year. A row is {part, code, size, name, start, end, text}.

    The text layer does not keep the cells of the table. A row is found by its two dates
    (起日 迄日). Its class code is the last code before the dates that starts a line; some
    rows start in the middle of a line, and then it is the code that a size code follows."""
    rows, heads = [], list(PART.finditer(text))
    for part, h in zip(PARTS, heads):
        end = next((x.start() for x in heads if x.start() > h.start()), len(text))
        seg, base = text[h.end():end], h.end()
        prev, found = 0, []
        for m in SPAN.finditer(seg):
            window = seg[max(prev, m.start() - 220): m.start()]
            off = max(prev, m.start() - 220)
            cands = list(re.finditer(rf"(?<![A-Za-z\d])({CODE})(?=\s)", window))
            pick = ([c for c in cands if c.start() == 0 and off == prev or window[c.start() - 1: c.start()] in ("\n", "\f")]
                    or [c for c in cands if re.match(rf"\s+{SIZE}\s", window[c.end():])] or cands)
            if not pick:
                continue
            c = pick[-1]
            found.append((off + c.start(), c.group(1), window[c.end():], m))
            prev = m.end()
        for k, (at, code, head, m) in enumerate(found):
            stop = found[k + 1][0] if k + 1 < len(found) else len(seg)
            head = head.replace("\n", "").replace("\f", "").strip()
            size, _, name = head.partition(" ")
            if not re.fullmatch(SIZE, size):
                size, name = "", head
            rows.append({"part": part, "code": code, "page": text.count("\f", 0, base + at) + 1,
                         "size": size, "name": name.strip(), "start": roc(m.group(1)),
                         "end": roc(m.group(2)),
                         "text": seg[m.end():stop].replace("\f", "\n").strip()})
    return rows


def fmt(d):
    return f"{d[0]:03d}/{d[1]:02d}/{d[2]:02d}"


LEAD_DATE = re.compile(
    r"(?<!\d)(\d{2,3})\s*[./年]\s*(\d{1,2})\s*[./月]\s*(\d{1,2})\s*日?|(?<!\d)(\d{2,3})(\d{2})(\d{2})(?!\d)")


def check_device(out, proof):
    rows = device_rows(norm(pdf_text(DEVICE)))
    allv = [r for r in rows if r["part"] == "all"]
    stats = Counter(rows_all=len(allv), rows_current=sum(r["part"] == "current" for r in rows),
                    rows_new=sum(r["part"] == "new" for r in rows))
    by_code = defaultdict(list)
    for r in allv:
        by_code[r["code"]].append(r)
    stats["class_codes"] = len(by_code)
    current = {c: [r for r in v if r["end"][0] == 999] for c, v in by_code.items()}
    stats["class_codes_current"] = sum(bool(v) for v in current.values())

    # 1. Versions of one class code: an end before the start, two versions on one day, and
    #    days with no version between two versions.
    for code, v in by_code.items():
        v = sorted(v, key=lambda r: r["start"])
        for r in v:
            if r["end"] < r["start"]:
                fault(out, "device", code, "end-before-start",
                      f"迄日 {fmt(r['end'])} 早於起日 {fmt(r['start'])}", r["text"][:160],
                      pages=[r["page"]],
                      claim=f"(backwards versions).contains {lean_version(r)} = true")
        for a, b in zip(v, v[1:]):
            if b["start"] <= a["end"]:
                fault(out, "device", code, "versions-overlap",
                      f"{fmt(a['start'])}–{fmt(a['end'])} 和 {fmt(b['start'])}–{fmt(b['end'])} 兩個版本重疊",
                      f"{a['name']}｜{a['text'][:100]}\n{b['name']}｜{b['text'][:100]}",
                      pages=[a["page"], b["page"]])
        if len(current[code]) > 1:
            stats["codes_with_two_current"] += 1

    # 2. The table of current versions against the table of all versions.
    cur_tab = defaultdict(list)
    for r in rows:
        if r["part"] == "current" and r["start"]:
            cur_tab[r["code"]].append(r)
    squash = lambda s: re.sub(r"\s+", "", s)
    # A deleted rule stays in 全部檔案 as an open row with the text 本項刪除.
    deleted = {c for c, v in current.items()
               if v and all("刪除" in r["text"] and len(squash(r["text"])) < 40 for r in v)}
    stats["class_codes_deleted"] = len(deleted)
    for code in sorted((set(cur_tab) | {c for c, v in current.items() if v}) - deleted):
        a = sorted((fmt(r["start"]), squash(r["text"])) for r in current.get(code, []))
        b = sorted((fmt(r["start"]), squash(r["text"])) for r in cur_tab.get(code, []))
        if a == b:
            continue
        if not a or not b:
            fault(out, "device", code, "current-table-differs",
                  "「全部檔案」有現行版本，但是「最新一筆給付中檔案」沒有" if a
                  else "「最新一筆給付中檔案」有這個分類碼，但是「全部檔案」沒有現行版本",
                  (current.get(code) or cur_tab.get(code))[0]["text"][:160],
                  pages=[(current.get(code) or cur_tab.get(code))[0]["page"]])
        elif [x[0] for x in a] != [x[0] for x in b]:
            fault(out, "device", code, "current-table-differs",
                  f"現行版本的起日不同：全部檔案 {[x[0] for x in a]}，最新一筆檔案 {[x[0] for x in b]}",
                  cur_tab[code][0]["text"][:160], pages=[cur_tab[code][0]["page"]])
        else:
            fault(out, "device", code, "current-table-differs", "兩個表的現行規定文字不同",
                  cur_tab[code][0]["text"][:160], pages=[cur_tab[code][0]["page"]])

    for r in rows:
        if r["part"] == "new" and not any(
                x["start"] == r["start"] and squash(x["text"]) == squash(r["text"])
                for x in by_code.get(r["code"], [])):
            fault(out, "device", r["code"], "new-table-differs",
                  f"「新增(修訂)規定」的 {fmt(r['start'])} 版本和「全部檔案」不同", r["text"][:160],
                  pages=[r["page"]])

    live = [r for c, v in current.items() if c not in deleted for r in v]
    proof["versions"] = allv
    proof["classes"] = sorted({r["code"] for r in live})
    proof["class_refs"], proof["device_refs"] = [], []
    items = service_items()
    if items is not None:
        items = {r[0] for r in items}
        stats["service_items"] = len(items)
    suffix = defaultdict(lambda: defaultdict(list))
    for r in live:
        where, text = r["code"], r["text"]
        lines = text.split("\n")

        # 3. The date at the top of the text against the start date of the row.
        m = LEAD_DATE.search(lines[0][:40]) if re.search(r"生效|起|修訂", lines[0][:48]) else None
        if m:
            g = [int(x) for x in m.groups() if x]
            stats["lead_dates"] += 1
            if tuple(g) != r["start"] and 80 <= g[0] <= 130:
                fault(out, "device", where, "start-date-differs",
                      f"規定文字寫 {m.group(0).strip()}，表格的起日是 {fmt(r['start'])}",
                      f"{r['name']}｜{lines[0]}", pages=[r["page"]])

        # 4. Item numbers.
        for kind, mk, n, at, i, labels in sequence_faults(lines)[0]:
            if kind == "inline-number":
                stats["item_labels_inside_lines"] += 1
                continue
            detail = (f"項次 {mk} 的第 {n} 項出現兩次" if kind == "duplicate-number"
                      else f"項次 {mk} 從 {n[0]} 跳到 {n[1]}")
            fault(out, "device", where, kind, detail,
                  "\n".join(lines[at:i + 1]) if i - at <= 3 else f"{lines[at]}\n…\n{lines[i - 1]}\n{lines[i]}",
                  pages=[r["page"]], name=r["name"], claim=f"ordered {labels} = false")

        # 5. Class codes that the text cites.
        for m in CLASS_REF.finditer(text):
            ref = m.group(1)
            if ref == where:
                continue
            stats["class_references"] += 1
            proof["class_refs"].append(ref)
            if ref not in by_code or not current[ref] or ref in deleted:
                ends = sorted(x["end"] for x in by_code.get(ref, []))
                detail = (f"引用分類碼 {ref}，但是沒有這個分類碼" if ref not in by_code
                          else f"引用分類碼 {ref}，但是它的規定已刪除" if ref in deleted
                          else f"引用分類碼 {ref}，但是它的規定已在 {fmt(ends[-1])} 停止")
                fault(out, "device", where, "class-reference", detail,
                      text[max(0, m.start() - 60): m.end() + 40], pages=[r["page"]], name=r["name"],
                      claim=f'listed classes (c! "{ref}") = false')

        for m in SERVICE.finditer(text):
            suffix[m.group(1)][m.group(2)].append((where, text[max(0, m.start() - 30): m.end() + 30]))
            stats["service_code_mentions"] += 1

    # 6. 診療項目 codes that are not in 醫療服務給付項目及支付標準 (the open data has only the
    #    items in force), and one number with two different letters.
    stats["service_codes"] = sum(len(v) for v in suffix.values())
    for num, letters in sorted(suffix.items()):
        for x, v in sorted(letters.items()):
            proof["device_refs"].append(num + x)
            if items is not None and num + x not in items:
                other = sorted(c for c in items if c[:5] == num)
                fault(out, "device", "、".join(sorted({w for w, _ in v})), "service-code-missing",
                      f"引用診療項目 {num}{x}，但是現行支付標準沒有這個代碼"
                      + (f"（有 {'、'.join(other)}）" if other else ""),
                      "\n".join(f"{w}：{q}".replace("\n", " ") for w, q in v[:3]),
                      claim=f'listed items (c! "{num}{x}") = false')
    for num, letters in sorted(suffix.items()):
        if len(letters) > 1:
            fault(out, "device", "、".join(sorted({w for v in letters.values() for w, _ in v})),
                  "service-code-suffix",
                  "診療項目 " + "、".join(f"{num}{x}（{len(v)} 次）" for x, v in sorted(letters.items()))
                  + " 的字尾不同",
                  "\n".join(f"{w}：{q}".replace("\n", " ") for v in letters.values() for w, q in v[:2]))
    services = sorted(num + x for num, v in suffix.items() for x in v)
    return {**stats, "service_codes_cited": services}


# ---------------------------------------------------------------- 醫療服務給付項目及支付標準

ITEM_CODE = re.compile(r"(?<![A-Za-z\d.])(\d{5}[A-Z]|[A-Z]\d{4}[A-Z])(?![A-Za-z\d])")
DRUG_REF = re.compile(r"(?<![\d.])(\d{1,2}(?:\.\d{1,3}){1,4})\.?\s*([A-Za-z][A-Za-z\-]+|[一-鿿]{2,6})?")


def service_items():
    """Rows of the open data of the fee schedule, or None when the file is absent. The file
    has only the items in force. info.nhi.gov.tw refuses connections from outside Taiwan."""
    if not SERVICE_ITEMS.exists():
        return None
    import csv
    with open(SERVICE_ITEMS, encoding="utf-8-sig", newline="") as f:
        return [[norm(c).strip() for c in r] for r in list(csv.reader(f))[1:]]


def check_service(out, sections, proof):
    """Codes and 藥品給付規定 sections that the notes of the fee schedule cite."""
    rows = service_items()
    if rows is None:
        return None
    codes = {r[0] for r in rows}
    proof["items"], proof["fee_refs"] = sorted(codes), set()
    same = defaultdict(list)
    for c in sorted(codes):
        same[c[:5]].append(c)
    titles = {s["no"]: s["title"] for s in sections}
    stats = Counter(items=len(codes))
    for code, _, start, end, _, name, note in rows:
        text = f"{name}\n{note}"
        for m in ITEM_CODE.finditer(text):
            ref = m.group(1)
            stats["code_references"] += 1
            if re.search(r"原\s*$", text[:m.start()]):  # 原33094B移列至28036B
                continue
            proof["fee_refs"].add(ref)
            if ref in codes:
                continue
            other = same.get(ref[:5])
            fault(out, "service", code, "code-suffix-differs" if other else "code-not-in-force",
                  f"引用 {ref}，但是現行支付標準沒有這個代碼" + (f"（有 {'、'.join(other)}）" if other else ""),
                  text[max(0, m.start() - 70): m.end() + 40].replace("\n", " "), name=name[:40],
                  claim=f'listed items (c! "{ref}") = false')
        for seg in re.finditer(r"藥品給付規定[^。;；]{0,90}", note):
            for m in DRUG_REF.finditer(seg.group(0)):
                no, word = m.groups()
                stats["drug_rule_references"] += 1
                proof["section_refs"].append(no)
                if no not in titles:
                    fault(out, "service", code, "drug-rule-reference",
                          f"引用藥品給付規定 {no}，但是沒有這個節次", seg.group(0), name=name[:40])
                elif word and not re.match(r"[之暨及或]", word) and (
                        word if word.isascii() else word[:3]).lower() not in titles[no].lower():
                    fault(out, "service", code, "drug-rule-reference",
                          f"引用藥品給付規定 {no}「{word}」，但是 {no} 的標題是「{titles[no][:40]}」",
                          seg.group(0), name=name[:40])
    return dict(stats)


# ---------------------------------------------------------------- Lean

def code_number(code):
    """A code as a number in base 39, as encode in TaiwanLaw/Nhi.lean."""
    n = 0
    for ch in code:
        assert re.fullmatch(r"[0-9A-Z.\-]", ch), code
        n = n * 39 + (ord(ch) - 47 if ch.isdigit() else ord(ch) - 54 if ch.isalpha()
                      else 37 if ch == "-" else 38)
    return n


def lean_code(code):
    return f'c! "{code}"'


def lean_section(no):
    return f'sec! "{no}"'


def lean_version(r):
    return f"({lean_code(r['code'])}, {r['start']}, {r['end']})"


def lean_rows(xs, per):
    return ",\n".join("  " + ", ".join(xs[k:k + per]) for k in range(0, len(xs), per))


def lean_parts(name, kind, xs, doc, per=10, size=100):
    """A long list as parts of `size`; Lean reads a long list literal slowly."""
    names, out = [], []
    for k in range(0, len(xs), size):
        names.append(f"{name}{k // size}")
        out += [f"def {names[-1]} : List {kind} := [", lean_rows(xs[k:k + size], per) + "]", ""]
    return out + [f"/-- {doc} -/", f"def {name} : List (List {kind}) := [{', '.join(names)}]", ""]


def lean_chunks(name, xs, number, show, doc, size=100):
    """A list of codes or sections as chunks in the order of their numbers, with bounds."""
    xs = sorted(xs, key=number)
    assert len({number(x) for x in xs}) == len(xs)
    names, out = [], []
    for k in range(0, len(xs), size):
        part = xs[k:k + size]
        names.append(f"{name}{k // size}")
        out += [f"def {names[-1]} : Chunk := ⟨{show(part[0])}, {show(part[-1])}, [",
                lean_rows([show(x) for x in part], 10) + "]⟩", ""]
    return out + [f"/-- {doc} -/", f"def {name} : List Chunk := [{', '.join(names)}]", "",
                  f"theorem {name}_ok : {name}.all Chunk.ok = true := by decide +kernel", ""]


def lean_list(xs):
    return "[" + ", ".join(xs) + "]"


def finds(tables, ref):
    """The same function as finds in TaiwanLaw/Nhi.lean."""
    return any(t == ref or (ref[2] == 0 and t[0] == ref[0] and (ref[1] == 0 or t[1] == ref[1]))
               for t in tables)


def write_lean(out, proof):
    """TaiwanLaw/NhiFaults.lean: what the script read, a theorem for each kind of citation that
    lists every citation that fails, and a theorem for each structural candidate.

    The expected value of each theorem comes from the checks of this script. Lean computes the
    value again from the lists, so the build fails when the two disagree."""
    items, sections = set(proof["items"]), set(proof["sections"])
    fee = sorted(proof["fee_refs"], key=code_number)
    device = sorted(set(proof["device_refs"]), key=code_number)
    classes = sorted(set(proof["class_refs"]), key=code_number)
    refs = sorted(set(proof["section_refs"]), key=section_number)
    table_refs = sorted(set(proof["table_refs"]))
    orphans = [s for s in proof["sections"] if s.count(".") >= 2 and s.rpartition(".")[0] not in sections]
    back = [r for r in proof["versions"] if r["end"] < r["start"]]
    o = ["-- Written by scripts/nhi.py from the rule books of the National Health Insurance.",
         "-- Do not edit.", "import TaiwanLaw.Nhi", "", "namespace TaiwanLaw.Nhi", "",
         "/-! ## 醫療服務給付項目及支付標準 -/", ""]
    o += lean_chunks("items", proof["items"], code_number, lean_code,
                     f"The {len(items)} codes of the fee schedule in force (open data).")
    o += lean_parts("feeCited", "Nat", [lean_code(x) for x in fee],
                    f"The {len(fee)} different codes that the notes of the fee schedule cite.")
    o += ["/-- The notes of the fee schedule cite these codes, which the fee schedule does not have."
          " Every other cited code is one of its codes. -/",
          f"theorem fee_missing : missing items feeCited = "
          f"{lean_list([lean_code(x) for x in fee if x not in items])} := by decide +kernel", "",
          "/-! ## 特殊材料給付規定 -/", ""]
    o += lean_parts("deviceCited", "Nat", [lean_code(x) for x in device],
                    f"The {len(device)} different 診療項目 codes that the device rules in force cite.")
    o += ["/-- The device rules cite these 診療項目 codes, which the fee schedule does not have. -/",
          f"theorem device_missing : missing items deviceCited = "
          f"{lean_list([lean_code(x) for x in device if x not in items])} := by decide +kernel", ""]
    o += lean_chunks("classes", proof["classes"], code_number, lean_code,
                     f"The {len(proof['classes'])} class codes that have a rule in force.")
    o += lean_parts("classCited", "Nat", [lean_code(x) for x in classes],
                    "The class codes that the device rules in force cite.")
    o += ["/-- Each class code that a device rule cites has a rule in force. -/",
          f"theorem class_missing : missing classes classCited = "
          f"{lean_list([lean_code(x) for x in classes if x not in proof['classes']])} := by decide +kernel", ""]
    o += lean_parts("versions", "Version", [lean_version(r) for r in proof["versions"]],
                    f"The {len(proof['versions'])} rows of the table of all versions: class code, first day, last day.",
                    per=3)
    o += ["/-- The versions whose last day is before their first day. -/",
          f"theorem backwards_versions : backwards versions = "
          f"{lean_list([lean_version(r) for r in back])} := by decide +kernel", "",
          "/-! ## 藥品給付規定 -/", ""]
    o += lean_chunks("sections", proof["sections"], section_number, lean_section,
                     f"The {len(sections)} numbered sections of the drug rules.")
    o += ["/-- The sections whose parent section is absent. -/",
          f"theorem orphan_sections : orphans sections = "
          f"{lean_list([lean_section(x) for x in orphans])} := by decide +kernel", ""]
    o += lean_parts("sectionCited", "Nat", [lean_section(x) for x in refs],
                    "The sections of the drug rules that the drug rules and the fee schedule cite.")
    o += ["/-- Each section of the drug rules that is cited is one of its sections. -/",
          f"theorem section_missing : missing sections sectionCited = "
          f"{lean_list([lean_section(x) for x in refs if x not in sections])} := by decide +kernel", "",
          f"/-- The {len(proof['tables'])} 附表 of the drug rules whose label the text layer has. -/",
          f"def tables : List Table := {lean_list([str(t) for t in proof['tables']])}", "",
          "/-- The 附表 that the drug rules cite. -/",
          f"def tableCited : List Table := {lean_list([str(t) for t in table_refs])}", "",
          "/-- The cited 附表 that are not among the labels. The script accepts one of these when a"
          " page with no text layer is at the place of that 附表; Lean cannot read that page"
          " either. -/",
          f"theorem table_lost : lost tables tableCited = "
          f"{lean_list([str(t) for t in table_refs if not finds(proof['tables'], t)])} := by decide +kernel", "",
          "/-- Each 通則 that the drug rules cite is one of the 通則. -/",
          f"theorem general_found : ({sorted(set(proof['general_refs']))}.all "
          f"{proof['general']}.contains) = true := by decide +kernel", "",
          "/-! ## The candidates -/", ""]
    ids = Counter(f["id"] for f in out)
    for f in out:
        claim = f.pop("claim", None)
        if claim and ids[f["id"]] == 1:
            f["lean"] = "f_" + f["id"]
            o += [f"/-- {f['where']}：{f['detail']} -/",
                  f"theorem {f['lean']} : {claim} := by decide +kernel", ""]
    o.append("end TaiwanLaw.Nhi")
    LEAN.write_text("\n".join(o) + "\n", encoding="utf-8")
    name = lambda t: (f"附表{to_cjk(t[0])}" + (f"之{to_cjk(t[1])}" if t[1] else "")
                      + (f"-{chr(64 + t[2])}" if t[2] else ""))
    # One entry for each theorem about every citation of one kind: how many different things
    # the theorem checks, and the ones that fail.
    citations = [
        ("fee_missing", len(fee), [x for x in fee if x not in items]),
        ("device_missing", len(device), [x for x in device if x not in items]),
        ("class_missing", len(classes), [x for x in classes if x not in proof["classes"]]),
        ("section_missing", len(refs), [x for x in refs if x not in sections]),
        ("table_lost", len(table_refs), [name(t) for t in table_refs if not finds(proof["tables"], t)]),
        ("general_found", len(set(proof["general_refs"])), []),
        ("orphan_sections", len(sections), orphans),
        ("backwards_versions", len(proof["versions"]), [r["code"] for r in back]),
    ]
    return {"theorems": sum("lean" in f for f in out),
            "citations": [{"theorem": t, "checked": n, "failed": bad} for t, n, bad in citations]}


def main():
    out, proof = [], {"section_refs": []}
    summary = {"drug": check_drug(out, proof), "device": check_device(out, proof)}
    summary["service"] = check_service(out, drug_sections(norm(pdf_text(DRUG)))[1], proof)
    # Lean needs the codes of the fee schedule; without the open data the committed file stays.
    if summary["service"] is not None:
        summary["lean"] = write_lean(out, proof)
    for f in out:
        f.pop("claim", None)
    # data/nhi/reviews.json holds the second reading: {id: {verdict, note}}.
    reviews = json.loads(REVIEWS.read_text()) if REVIEWS.exists() else {}
    for f in out:
        f.update(reviews.get(f["id"], {"verdict": "unreviewed"}))
    summary["candidates"] = dict(Counter(f"{f['doc']}:{f['kind']}" for f in out))
    summary["verdicts"] = {t: dict(Counter(f["verdict"] for f in out if f["tier"] == t))
                           for t in ("structure", "record")}
    summary["total"] = len(out)
    OUT.mkdir(parents=True, exist_ok=True)
    (OUT / "candidates.json").write_text(json.dumps(out, ensure_ascii=False, indent=1) + "\n")
    (OUT / "summary.json").write_text(json.dumps(summary, ensure_ascii=False, indent=1) + "\n")
    for k, v in sorted(summary["candidates"].items()):
        print(f"{v:5d}  {k}")
    print(f"{len(out):5d}  total")


if __name__ == "__main__":
    main()
