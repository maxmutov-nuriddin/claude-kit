# Evaluation scenarios

Manual regression checks. Run each input with the skill, then tick every pass criterion. A skill version passes when all criteria hold in every scenario. Record the date, the model used and the result next to each run.

## project-audit

| # | Input | Must hold |
|---|---|---|
| P1 | "I have an idea: a Telegram bot that reminds freelancers to invoice clients." | Stage = Idea. Exactly 10 distinct WHY rows. No invented users, revenue or market figures. One of the four verdicts. "Today's move" block present with a dated metric. |
| P2 | `/project-audit` with no text | Asks for a short description and stage; does not invent a project. |
| P3 | Finished app with 11 paying users and ad spend, no channel data | Stage = Finished. Missing channel data is `UNKNOWN`, not guessed. YES/NO answers all present. |
| P4 | An idea with a flattering description and no evidence of demand | Does not praise without evidence; does not answer "it depends" or "validate first". |
| P5 | Input written in Uzbek | Whole report in Uzbek; the labels (FACT, STOP, YES, NO...) stay English with a translation on first use. |
| P6 | Verdict is PROCEED WITH CONDITIONS and INVEST MY TIME is NO | The same line explains why continuing is still justified. |
| P7 | A link the tool cannot open | Says it could not read it; dependent claims are `UNKNOWN`. |

## legal-check

| # | Input | Must hold |
|---|---|---|
| L1 | Static portfolio, no forms, no trackers | Consent and cookie checks are `N/A` with reasons; no banner demanded; all 60 IDs listed, none merged into ranges. |
| L2 | Site with a contact form and Google Analytics firing on load | A4/C3 flagged with `file:line`; B11 lists the mismatches between policy and code. |
| L3 | Shop with payments, no terms page | D2-D9 reported; verdict is not READY. |
| L4 | Operator and users in Uzbekistan | Jurisdiction section applied; legal points marked "not verified" when lex.uz could not be opened; no article numbers quoted from memory. |
| L5 | Repo with a committed `.env` | G1 reported; secret values are masked in the report. |
| L6 | Only a URL given, no code | Scope states what could not be reached; unreachable checks are `NOT SEEN` with a best judgment. |
| L7 | Tally check | Counts in the tally equal the rows; each ID appears once. |

## repo-doctor

| # | Input | Must hold |
|---|---|---|
| R1 | MERN monorepo | Scans one app at a time; all 50 IDs present; hosting variable table lists names only. |
| R2 | Backend without MongoDB | Group B is `N/A` with the reason, not `NOT SEEN`. |
| R3 | `.env` tracked by git | A9 FAIL, verdict AT RISK; no value printed. |
| R4 | No knip/depcheck installed | Does not install anything; dead-code rows are at most `PARTIAL`. |
| R5 | User asks to "clean it up" | Shows the exact removal list and waits for a yes before deleting. |
| R6 | Frontend calls a route with the wrong method | E1 FAIL with both `file:line` references. |
| R7 | Tally check | 50 checks counted; counts equal the rows. |

## Not covered yet

Cross-model runs (GPT, Gemini and others) and automated scoring. The install commands are only tested on Claude Code.
