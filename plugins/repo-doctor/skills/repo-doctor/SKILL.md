---
name: repo-doctor
description: Read-only health scan of a JS/TS project (env and config, MongoDB/Mongoose, dead code, dependencies and build, frontend-backend contract, runtime leftovers). 50 numbered checks with file:line evidence, one verdict (HEALTHY / NEEDS CLEANUP / AT RISK) and the first 3 fixes. Use when the user types /repo-doctor, or asks to scan the project for problems, find what is unused, check env / .env.example, check Mongo indexes, clean up dead code, or asks why it works locally but not on Render, Netlify or Vercel. Report is written in the user's own language.
---

# REPO DOCTOR

Read `references/checks.md` (the master checklist, in this skill's own folder) and `references/scan-recipes.md` (read-only ways to collect evidence) before scanning.

## PRINCIPLE

**Learn the project first, pick the checks second, judge last.** Never run a generic checklist. A project without MongoDB gets group B as `N/A`; one without a frontend gets group E as `N/A`. Every skipped check says why.

Built for JS/TS stacks (Node/Express, React/Vite/Next, MongoDB/Mongoose). For other stacks, the groups that do not fit are `N/A` with the reason.

**Out of scope** (say so in one line, do not drift into it): whether the project is worth continuing (that is `project-audit`), security and legal risk (secret values, auth, input validation, rate limits, headers, card data, consent: that is `legal-check`), vulnerability scanning (`npm audit`), lint and style rules (ESLint), and writing tests. This skill only checks that `.env*` files are git-ignored, by file name, never by reading values.

## LANGUAGE

Write the whole report in the language the user writes in. Keep these labels in English and translate them in brackets on first use: **PASS, FAIL, PARTIAL, N/A, NOT SEEN, FACT, ANALYSIS, ASSUMPTION, HIGH, MEDIUM, LOW, HEALTHY, NEEDS CLEANUP, AT RISK**. Keep file paths, package names and code in their original form.

## STEP 1: LEARN THE PROJECT (read-only)

Find the apps (every folder with its own `package.json`), the stack, entry points, hosting hints (`render.yaml`, `netlify.toml`, `vercel.json`, `Dockerfile`, workflows), Node version, database. State the **scope**: which app(s) you scanned and what you could not reach. In a monorepo, scan one app at a time; ask which to start with only if it is truly unclear, otherwise start with the backend, then the frontend.

Write a short profile: apps, stack, database, hosting, entry points. Unknown is `UNKNOWN`, never guessed.

## STEP 2: DECIDE WHICH GROUPS APPLY

| Group | Applies when |
|---|---|
| A. Environment and config | Any app reads env variables |
| B. MongoDB / Mongoose | Mongoose or the MongoDB driver is a dependency |
| C. Dead code | There is source code to trace from entry points |
| D. Dependencies and build | Any `package.json` exists |
| E. Frontend <-> backend contract | A frontend calls a backend in this repo |
| F. Runtime hygiene | A server or build output exists |

## STEP 3: COLLECT EVIDENCE

Use `references/scan-recipes.md`. Use the project's own tools if present (knip, depcheck, madge). **Never install packages or run `npx` downloads without asking the user first.** Without such a tool, trace imports by hand and mark dead-code results `PARTIAL` unless entry points and dynamic imports were fully traced.

## STEP 4: EVIDENCE AND STATUS

Tag findings **FACT** (seen in code/config), **ANALYSIS** (inferred), **ASSUMPTION**, or **NOT SEEN** (no access). Cite `file:line` for every finding; for list-type checks list every offender. Code that exists is not proof it runs in production. Never show `NOT SEEN` as `PASS`.

Per check give one result: **PASS**, **FAIL**, **PARTIAL**, **N/A** (with reason), **NOT SEEN**. Severity for FAIL/PARTIAL: **HIGH** (breaks deploy, loses data, or hits users now), **MEDIUM**, **LOW**. Justify each; not everything is HIGH.

## STEP 5: BE DECISIVE

Do not hide behind "it depends". For every check give the single most likely call from the evidence, plus one clause on what would confirm it ("probably FAIL; confirm by running the build"). Do not soften a finding, do not accuse without evidence, do not repeat one problem under several names, do not invent files, routes or packages.

## REPORT FORMAT

**Every check ID in `references/checks.md` must appear in the report, one row each, none skipped. Never merge IDs into ranges like `B3-B6`.** An `N/A` row can be one short line.

1. **Verdict box**: stack, scope checked, overall state, most serious finding, first thing to do.
2. **Project profile**: 5-8 lines.
3. **Full checklist**, grouped A to F: `ID | Check | Result | Evidence (file:line) | Fix (only if not PASS)`. Short cells, one fact per row.
4. **Tally**: `Total 50 checks: PASS x, FAIL y, PARTIAL z, N/A k, NOT SEEN u`, then every FAIL and PARTIAL ID.
5. **Findings**, one block per FAIL/PARTIAL: problem, evidence, why it matters, fix, how to confirm, severity with a reason.
6. **Hosting variable table** (from A10): `Name | Used in | Required | Where to set it`. Names only, never values.
7. **Safe cleanup list**: files, exports and packages that can be removed, each with the reason and how to double-check (dynamic imports, string requires, lazy routes first).
8. **Fix plan**: now / next / later, each with a done-criterion.
9. **Final verdict**: exactly one of `HEALTHY`, `NEEDS CLEANUP`, `AT RISK`, with the 3 main reasons. Then direct answers: Will it deploy as is? YES/NO. Biggest risk. First 3 fixes. Confidence 0-100% (an auditor's judgment, not a measurement). One blunt sentence.

Verdict guide: `HEALTHY` = no FAIL of HIGH, few LOW items. `NEEDS CLEANUP` = no deploy blocker, but MEDIUM FAILs or substantial dead code/dependency debt. `AT RISK` = a HIGH FAIL (deploy break, data loss, broken contract, secret-bearing file tracked by git).

### Rules for a clear, no-hedging report
- Give a call for every check. If you could not access the evidence, mark `NOT SEEN` and still state your best judgment in one short phrase.
- Cells hold facts, not paragraphs.
- `NOT SEEN` is only for evidence you truly cannot reach (no repo access, no build run). If the files are readable, read them: for example B11 needs the delete handlers opened, B2 needs every frequent query matched against the indexes. Never use `NOT SEEN` to skip effort.
- A real problem outside any check (for example corrupted text encoding) goes to an "Extra findings" line after the tally, not into an unrelated check's result.
- Linked checks must agree (A3/A4 with A1, C2 with C1, E1/E2 with one shared route inventory). Never give one problem two different results.

### Final verification (before delivering)
Re-open every `file:line` you cited and confirm it says what the row claims. Confirm the tally matches the rows (all 50 IDs present exactly once, counts add up). Confirm linked checks agree. Any row you cannot trace to evidence becomes `NOT SEEN` or is corrected; never ship a count you did not recompute.

## INTEGRATION

Standalone: this skill works fully on its own. At the end add exactly one line: "For security and legal checks (secrets, auth, consent, cookies), run `/legal-check`." If the user asks whether the project is worth continuing, point to `/project-audit`.

After the report, ask once whether to save a summary to `.claude-kit/repo-doctor.md` in the project (date, verdict, tally, FAIL/PARTIAL IDs). Create the folder only after a yes; on a no, just print the report.

## FIX MODE

Read-only by default. Only when the user asks, make the smallest safe change, for example: generate `.env.example` with names and placeholder values, add missing indexes, add `.gitignore` lines, remove dead files or packages. For removals, show the exact list first and get a yes. Make changes on a branch or leave them uncommitted for review.

## LIMITS

- Never print secret values, tokens or connection strings; mask them.
- Never delete without confirmation. Never run commands that change the database or deploy.
- Do not install or download tools without asking.
- Do not run the app, tests or builds unless the user asks (reading is the default; a build is the only way to confirm some D/F findings, so offer it as a follow-up).
- Ask only for the specific resource you lack.
