# Taiwan Constitution Lean Formalisation Project

The Constitution of the Republic of China (Taiwan) in Lean 4: the 1947 text, all 5 versions of the
Temporary Provisions (1948–1972), and all 7 versions of the Additional Articles (1991–2005), with
**270 statements** about the text that the Lean kernel checks. A website shows which articles
apply, change, or stop applying on any date.

It also checks every law and regulation in force in Taiwan for references that point at nothing:
868 faults confirmed by a second reading, 600 of them proved in Lean.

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
- [TaiwanLaw/Statements/](TaiwanLaw/Statements): the statements, by topic. 247 of the 270 are proved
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

What Lean checks: the text in force and the references written in it. What it does not check:
what courts say the text means. Constitutional Court interpretations are not modelled, except
No. 499. The Chinese text is authoritative; English is the official translation where one exists.

## Faults in ordinary statutes

[scripts/statutes.py](scripts/statutes.py) reads every law and regulation in force in the Laws &
Regulations Database (`scripts/fetch_statutes.sh` downloads it) and checks about 254,000
references such as 第十五條之一第二項第三款. It lists every reading a reference allows, and a
reference is a candidate only when every reading points at nothing: a repealed law, a missing or
deleted article, or a paragraph, item or sub-item the article does not have. It also finds
misnumbered items and chapters, mentions of repealed laws, and terms defined by each other.

- [TaiwanLaw/Statutes.lean](TaiwanLaw/Statutes.lean): the structure of a law and `fault`, the same
  check as `check_loc` in the script.
- [TaiwanLaw/StatuteFaults.lean](TaiwanLaw/StatuteFaults.lean): generated. The structure of each
  cited law and one theorem per structural candidate (911), proved by `decide +kernel`.
- [scripts/statutes_review.py](scripts/statutes_review.py): writes dossiers for a second reading
  and merges the verdicts into `data/statutes/reviews.json`.

The database prints the newest text of each law, including amendments not yet in force; the script
reads `LawEffectiveNote` and skips those articles, and laws not yet in force at all.

Of 1,546 candidates, the second reading (by an AI model, not a lawyer) confirmed 868; Lean also
proves 600 of these. Of the 600, 364 use the structure of the cited article, 204 use only the fact
that the cited law is repealed, and 32 use only numbers in the citing text (前項 in paragraph 1, a
skipped item number). The same script parses the data Lean reads, so Lean cannot catch a parsing
error. A Lean proof holds for the readings the script gives it: 311 rejected
candidates are proved too, because the script chose the wrong law or the database split an item
into two lines.

## Sources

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
scripts/build.sh                       # extract, prove, export statuses, write site/data.js
python3 -m http.server -d site 8000    # open http://localhost:8000
```

The website reads `data/timeline.json`, which `lake exe export` writes, so its statuses are the
ones Lean computes.
