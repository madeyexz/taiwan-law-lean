# Taiwan Constitution Lean Formalisation Project

[![Listed in Awesome Proofs](https://ukituki.github.io/awesome-proofs/listed.svg)](https://ukituki.github.io/awesome-proofs/p/taiwans-constitution/)

The Constitution of the Republic of China (Taiwan) in Lean 4: the 1947 text, all 5 versions of the
Temporary Provisions (1948–1972), all 7 versions of the Additional Articles (1991–2005), and the
holdings of all 813 interpretations of the Grand Justices (1949–2021), with **297 statements**
that the Lean kernel checks. A website shows which articles apply, change, or stop applying on
any date.

It also has a Lean model of how the articles of ordinary laws are divided and cited. Lean reads
the text of the Laws & Regulations Database with its own parser and proves 1,531 candidate faults
from that text. An AI model read each candidate again and confirmed 868 of them.

The separate [Taiwan Tax Lab](https://taiwan-tax-law-lean.ian-xiao.workers.dev/) scans 1,237 central
instruments and models selected rules from 24 tax and customs acts. Run `bash scripts/build_tax.sh`
with elan, Python 3 and gzip to rebuild the data and source archive in `tax-site/` from the frozen
December 4, 2026 snapshot. Serve that directory over HTTP. Lean checks the supplied text and models,
not the legal interpretation. See [the audit prompt](data/tax/audit.md) for the research questions.

Open `#results` to search all cases by topic, `#stale` to compare stale citations, or `#method`
to see what Lean proves and how to reproduce the checks.
`TaxScan.lean` reads 41,385 articles. It checks 6,247 direct references and tries 9,489 more
using declared aliases or provisional local targets. In `tax-site/tax-scan.jsonl`, `lint` contains
additional structure and content flags, `patterns` finds rate or connective wording, and
`revisions` tracks matching 12-character fragments in 33 selected comparison editions. Only 22
editions preserve paragraph structure. These lists overlap and contain false positives.
`scripts/tax_history.py` refreshes the historical texts from the linked MOJ pages. The normal
build uses the frozen copies. The kernel checks the selected witnesses, not the HTML extraction,
the choice of editions or the completeness of the search.

## U.S. Federal Regulation Lab

The [English and Traditional Chinese explorer](https://us-federal-law-lean.ian-xiao.workers.dev/)
covers the [eCFR](https://www.ecfr.gov/) on
December 10, 2026. All 49 populated titles contribute to the index. Title 35 is reserved.
The scan covers **227,356 section entries** (including reserved sections and grouped ranges),
not 227,356 formal models. [The 20 cases](data/federal/cases.txt) compare selected rules
and show source paragraphs and Lean proofs. For example, 14 CFR 107.160 still cites
§ 107.5(a). A comparison with January 1, 2024 shows that the target now says `[Reserved]`.
This does not establish that the conduct is permitted.

```sh
lake build Federal                            # check only the Lean library
bash scripts/build_federal.sh                 # elan, Python 3.11+, gzip
python3 -m http.server --directory federal-site 8000
```

The build uses [frozen extracts](data/federal) and generates the site data, `flags.jsonl`
and a standalone source archive. To repeat the extraction, run `python3 scripts/federal_snapshot.py`
with curl installed. This downloads the dated XML to `sources/ecfr/` and replaces the extracts.
Compare the new SHA-256 hashes in [sources.json](data/federal/sources.json) with Git. Later editorial
corrections can change dated XML. The Python extractor reads direct `P` and `EXTRACT/P` children
of section entries, normalizes whitespace and keeps selected citation and length windows.
It does not cover all tables, lists, appendices or citation formats.

- [FederalScan](FederalScan.lean) checks 190,741 explicit CFR or same-part § references against
  the exact title and section index, once per source entry and target. It finds 267 references to
  reserved sections and 3,678 unmatched references. The latter are search leads only. These can include
  historical citations, shorthand and numbers inside ranges. The scan ignores paragraph suffixes.
- [Scan](Federal/Scan.lean) compares 8,626 printed metric and customary length pairs with exact
  integer arithmetic. The larger value exceeds 110% of the smaller in 73 pairs. Approximation,
  extraction errors and rules specifying which unit controls can explain discrepancies.
- [Witnesses](Federal/Witnesses.lean) checks the 267 citation and heading fragments and the 73
  numeric comparisons with `decide +kernel`. [Rules](Federal/Rules.lean) proves 24 additional
  theorems. [FederalExport](FederalExport.lean) calculates the chart for both trip types.
  Lean checks the supplied text and assumptions. It does not check extraction, decide legal
  meaning or establish a violation. No lawyer reviewed this study.

## What each tool does

| Part | Finds the problem | Decides if it is real | What Lean does |
| --- | --- | --- | --- |
| Constitution and its 12 later versions, 270 statements | A Lean model and rules that I wrote from the text | The record (interpretations, news) | 21 statements are proved for every date or every vote count. 2 are proved for every state of one office holder. 247 are computed by the kernel from the stored text, which is a lookup. |
| Interpretations No. 1 to 813, 27 statements | Lean reads the articles that each holding names (`cites`) | The holdings | Every citation is checked against the text model. Five interpretations (No. 85, 419, 470, 499, 541) are rules that quote their holdings. 8 statements are proved for every date or every size of assembly. The other 808 are text and citations only: their meaning is not modelled. |
| Statutes, structural faults (600 confirmed) | Python script | Second reading by an AI model | Lean has the text of the cited articles and reads paragraphs, items and sub-items with its own parser. Each fault is proved from that text. The script still decides what the citing sentence points at. |
| Statutes, circular definitions (9), mentions of repealed laws (244), missing words (15) | Python script | Second reading by an AI model | Each one is a theorem about the text of the citing article. |
| Health insurance rule books (39 confirmed) | Python script | Second reading by an AI model | The kernel recomputes each fault from the lists that the script writes. The sources are PDF, and Lean does not read them. |
| Two kinds of reference | Definitions that I wrote | Secondary sources | 6 theorems about the definitions. The classifications are data. |

Limits that stay:

- A Python script can compute everything that `decide` proves. What Lean adds is theorems for
  every case (every date, every vote count, every law, every location), a second parser that is
  proved to agree with the script on 750 articles, and a small kernel that checks all of it.
- Lean does not decide that a fault is real. The second reading does, and it is an AI model.
- Judgments of the Constitutional Court (from 2022) and decisions of other courts are not in the
  model. The reasons (理由書) of the interpretations are not stored.
- Precedents (判例) are not in the model. The precedent system ended on 4 July 2019 (Court
  Organization Act, Article 57-1): precedents with no full judgment text stopped applying, and
  the others have the same effect as ordinary judgments.
- The model is about text, structure and procedure. It does not model what most laws mean.
- No lawyer reviewed the results.

**Website:** https://taiwan-law-lean.ian-xiao.workers.dev/

## How the model works

Taiwan does not rewrite the 1947 text. Later instruments say which of its articles stop applying
(停止適用) or apply only in part (不適用…之規定, 不受…之限制). Each version of an instrument replaces
the version before it in full.

- [TaiwanLaw/Basic.lean](TaiwanLaw/Basic.lean): dates, articles, instruments, references.
- [TaiwanLaw/Data.lean](TaiwanLaw/Data.lean): the texts, generated from `sources/`. Do not edit.
- [TaiwanLaw/Timeline.lean](TaiwanLaw/Timeline.lean): which version is in force on a date, and the
  status of each 1947 article (as written, modified, suspended). Judicial Yuan Interpretation
  No. 499 voids the 1999 amendment on 24 March 2000, and the 1997 text applies again.
- [TaiwanLaw/Statements/](TaiwanLaw/Statements): the statements, by topic. 265 of the 297 are proved
  by `decide +kernel`, so the kernel evaluates them against the data and no compiled code is
  trusted; the rest use tactics such as `simp` and `omega`, or lemmas already proved.
  Text is stored as Unicode code points (`zh!"總統"`) because the kernel is slow on UTF-8 strings.

- [TaiwanLaw/Rules.lean](TaiwanLaw/Rules.lean): five procedures as rules, one set per version
  of the constitution (`Regime`): amendment, who acts for the president, impeachment, recall, and
  confirmation of nominees. Each rule cites its text (`Source`). Versions are split where their
  own text delays provisions (1992 text from 1 February 1993, 2000 text from 2003).
- [TaiwanLaw/Statements/Procedures.lean](TaiwanLaw/Statements/Procedures.lean): statements over
  every date, every vote count, and every combination of vacancies. Two of them tie the rules to
  the data: every quote is in the text in force, and every paragraph of the Additional Articles
  about these procedures is cited by some rule. The others find gaps in the text, for example no
  one named to act when the president cannot act and the vice presidency is vacant, and no body
  that can confirm a justice from 1997 to 2003 on a literal reading.

- [TaiwanLaw/Interpretations.lean](TaiwanLaw/Interpretations.lean): the interpretations of the
  Grand Justices. `cites` reads the articles of the constitution that a holding names. Four
  interpretations are rules here: No. 85 (the total of the National Assembly), No. 419 (the vice
  president as premier), No. 470 and No. 541 (who confirms a justice before 2003). No. 499 is in
  `Timeline.lean`.
- [TaiwanLaw/InterpretationData.lean](TaiwanLaw/InterpretationData.lean): generated by
  [scripts/interpretations.py](scripts/interpretations.py) from the pages of the Ministry of
  Justice (`scripts/fetch_interpretations.sh sources/jy`). It has the 813 holdings, and a theorem
  that Lean and the script read the same 754 citations from them.
- [TaiwanLaw/Statements/Interpretations.lean](TaiwanLaw/Statements/Interpretations.lean): every
  citation names an article that exists; one holding (No. 589) cites an article that was
  suspended on that day; with No. 470 and No. 541, the days from 1997 to 2003 on which no body
  can confirm a justice are exactly two periods, and the second one exists because the body that
  No. 470 names could no longer meet after the amendment of 2000.

What Lean checks: the text in force, the references written in it, and the rules above. What it
does not check: whether a quote means what a rule says. Of the 813 interpretations, five are
rules; the others are text and citations. The Chinese text is authoritative; English is the
official translation where one exists.

## Faults in ordinary statutes

[scripts/statutes.py](scripts/statutes.py) reads every law and regulation in force in the Laws &
Regulations Database (`scripts/fetch_statutes.sh` downloads it) and checks about 254,000
references such as 第十五條之一第二項第三款. It lists every reading a reference allows, and a
reference is a candidate only when every reading points at nothing: a repealed law, a missing or
deleted article, or a paragraph, item or sub-item the article does not have. It also finds
misnumbered items and chapters, mentions of repealed laws, and terms defined by each other.

- [TaiwanLaw/StatuteText.lean](TaiwanLaw/StatuteText.lean): Lean reads the text. Chinese numerals,
  the paragraphs, items and sub-items of an article, lists of definitions, clauses, and chains of
  locators such as 第二十三條第二項. It is written separately from the script.
- [TaiwanLaw/StatuteNumerals.lean](TaiwanLaw/StatuteNumerals.lean): reading a numeral gives back
  the number, for every number below 10,000.
- [TaiwanLaw/Statutes.lean](TaiwanLaw/Statutes.lean): a law, the locations a reference can point
  at, and `fault`. `proved_sound`, `fault_art_none_iff` and `fault_para_iff` say what a proved
  fault means for every law and every location.
- [TaiwanLaw/StatuteFaults/](TaiwanLaw/StatuteFaults): generated. `Data.lean` has the text of 750
  articles as the database prints them (218,175 characters). `Part1.lean` to `Part4.lean` have
  560 theorems that Lean and the script read the same structure from each law, and one theorem
  for each of 1,531 candidates, all proved by `decide +kernel`.
- [scripts/statutes_review.py](scripts/statutes_review.py): writes dossiers for a second reading
  and merges the verdicts into `data/statutes/reviews.json`.

The database prints the newest text of each law, including amendments not yet in force; the script
reads `LawEffectiveNote` and skips those articles, and laws not yet in force at all.

Of 1,546 candidates, the second reading (by an AI model, not a lawyer) confirmed 868, and Lean
proves each of the 868 from the text. Of the 600 structural faults, 364 use the structure of the
cited article, 204 use only the fact that the cited law is repealed, and 32 use only the citing
article (前項 in paragraph 1, a skipped item number).

What a theorem says, by kind:

- Structure: every reading of the reference fails on the text of the cited law, and the first
  reading fails in the stated way. The readings come from the script; Lean does not read the
  citing sentence.
- Circular definition: Lean reads the list of definitions of the law, and each of two terms is in
  the words that define the other. `circular_no_order` proves, for every list of definitions,
  that such terms cannot be put in an order in which each is defined by earlier terms only.
- Mention of a repealed law: the database marks the law as repealed, and a clause of the article
  has its name and no transitional word (修正前, 仍適用, 自…施行). Lean does not check that the
  name is not part of a longer name.
- Missing word: the text in the article is not a chain of locators, and it becomes one when one
  character is put in or changed.

A proof holds for the readings and the words it is given: 663 rejected candidates are proved too,
because the script chose the wrong law, the database split an item into two lines, or the words
are true and not a fault (terms that use each other without harm, a repealed law named on
purpose). The 15 candidates with no theorem are circular definitions that are not in a list.
As a test, I gave Lean 12 false statements of these kinds (a paragraph that exists, a wrong kind
of fault, a wrong structure for a text, a term that is not defined), and it rejected each one.

## Faults in the rule books of the National Health Insurance

[scripts/nhi.py](scripts/nhi.py) reads three documents that cite each other by code and number:
藥品給付規定 and 特殊材料給付規定 (附件六 and 附件七 of 全民健康保險藥物給付項目及支付標準, which
exist only as PDF), and 醫療服務給付項目及支付標準 (the fee schedule, open data of the insurer).

- [TaiwanLaw/Nhi.lean](TaiwanLaw/Nhi.lean): codes, sections, dates, and the functions that find
  citations that point at nothing.
- [TaiwanLaw/NhiFaults.lean](TaiwanLaw/NhiFaults.lean): generated. The lists that the script read,
  8 theorems that each give every failed citation of one kind, and one theorem for each
  structural candidate (40).

The script found 78 candidates. Of the 40 structural candidates, a second reading (by
an AI model, not a specialist) confirmed 39; 35 of them
are codes that the notes of the fee schedule cite and that the fee schedule in force does not
have. The other 38 candidates are differences between two records of one date; 37 are not yet
reviewed. Lean recomputes the results from the lists. It cannot catch an error that the script
makes when it reads the PDF text, and 3 pages of the 附表 are scanned images with no text.

## Two kinds of reference

[TaiwanLaw/ReferenceKinds.lean](TaiwanLaw/ReferenceKinds.lean) defines 構成要件準用
(Rechtsgrundverweisung) and 法律效果準用 (Rechtsfolgenverweisung), proves when the two readings
of a reference give different results, and records four provisions of 民法 with the same words,
「依關於不當得利之規定」, that the Supreme Court and writers put in different kinds. One theorem
says that no rule that reads only the words can give these classifications. The checkers in this
repository read only words and structure, so they do not classify references.

## Sources

- `sources/nhi/`: not in the repository. The two rule books are PDF files from nhi.gov.tw
  (`drug-full/drug-rules-full.pdf`, `device-full/device-rules-all.pdf`); the fee schedule is
  `service-items/service-items.csv`, the open data set A21030000I-D20021-001 of info.nhi.gov.tw,
  which accepts connections only from Taiwan.

- `sources/moj/`: the 1947 Constitution and the current Additional Articles, Chinese and English,
  from the Laws & Regulations Database (law.moj.gov.tw).
- `sources/wikisource/`: earlier versions of the Additional Articles and the Temporary Provisions,
  from zh.wikisource.org.

Laws are not protected by copyright in Taiwan (Copyright Act, Article 9).

`scripts/extract.py` reads the references to the 1947 text with patterns and one hand-checked
correction (`CORRECTIONS`). A wrong reference shows up as a wrong status, so the statements that
check statuses also check the extraction.

## Build

Needs Lean (via [elan](https://github.com/leanprover/elan)) and Python 3.

```sh
scripts/build.sh                       # extract, prove, export statuses, write site/*.js
python3 -m http.server -d site 8000    # open http://localhost:8000
```

The website reads `data/timeline.json`, which `lake exe export` writes, so its statuses are the
ones Lean computes.

## License

The Lean code, the Python scripts, the website, and the generated data are in the public domain
([The Unlicense](LICENSE)). Anyone can copy, change, sell, or use them for any purpose, with no
conditions.

The source materials are not part of this dedication. The legal texts in `sources/` are laws, and
laws are not protected by copyright in Taiwan (Copyright Act, Article 9). The NHI rule books and
the fee schedule are not in the repository; their terms are the ones that nhi.gov.tw and
info.nhi.gov.tw publish.
