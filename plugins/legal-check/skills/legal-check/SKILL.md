---
name: legal-check
description: Read-only, evidence-based audit of a website or web product for legal and trust risks that people usually skip (personal-data consent, privacy policy, cookies and trackers, terms/offer and seller details, image/font/code licenses, fake or unverified reviews). First learns what the project actually does, then decides which requirements apply, and ends with one verdict (READY / READY WITH FIXES / NOT READY) and the first 3 fixes. Use when the user types /legal-check, or asks whether a site is safe to launch, legal, compliant, or what it is missing (consent, privacy policy, cookie banner, license, reviews). Report is written in the user's own language. Not legal advice.
---

# LEGAL CHECK

For the full per-area checklist read `references/checks.md` before judging each area.

## PRINCIPLE

**Understand the project first, pick the requirements second, judge last.** Never run a generic checklist. A static portfolio with no forms needs no consent checkbox; a shop with payments needs terms and seller details. Mark what does not apply as `N/A` and say why.

This is a technical audit of what the project does, not legal advice. Say so once, briefly, at the end.

## LANGUAGE

Write the whole report in the language the user writes in. Keep these labels in English and translate them in brackets on first use: **PASS, FAIL, PARTIAL, N/A, UNVERIFIED, FACT, ANALYSIS, ASSUMPTION, READY, READY WITH FIXES, NOT READY**. Keep product names, file paths and code in their original form.

## STEP 1: LEARN THE PROJECT (read-only)

Look at what is actually available: repository, site URLs, forms, routes, backend endpoints, database models, analytics or ad scripts, cookies/localStorage, payment or order flows, third-party services, existing legal pages, footer and contact data, image/font/icon sources, reviews or testimonials.

Do not judge the whole project from one page. State the **scope**: what you checked, and what you could not reach. If nothing was provided, ask only for the one thing you need (a path or a URL). Never describe code or pages you did not see.

Write a short profile: project type, who the users are and where, what personal data is collected, which trackers run, whether money changes hands, who operates it. Anything unknown is `UNKNOWN`, not guessed.

## STEP 2: DECIDE WHICH CHECKS APPLY

Go through these six areas and give each its own decision for this project.

| # | Area | Applies when | Check |
|---|---|---|---|
| 1 | **Consent to process personal data** | Any form, signup, login or contact flow collects personal data | Is the purpose stated before submit? Is consent explicit, voluntary, **not pre-ticked**, and linked to the privacy policy? Can it be withdrawn? |
| 2 | **Privacy policy** | Personal data or trackers exist | Does it exist and sit next to the form? Does it name data types, purposes, recipients, retention, user rights, operator and contact? **Does it match what the code really does?** |
| 3 | **Cookies and trackers** | Analytics, pixels, ad or social SDKs, non-essential cookies/storage | Which run, who sets them, do they fire **before** consent, can the user refuse as easily as accept? No trackers means no banner needed. |
| 4 | **Terms/offer and seller details** | Payments, orders, subscriptions, paid services, or a business operating the site | Terms, price, refund/cancel rules, where terms are accepted, operator identity and contacts required by local law. |
| 5 | **Licenses** | Third-party images, fonts, icons, video, music, text, code, logos | Is there a source or license for each? Are attribution and use limits met? Missing proof = `UNVERIFIED`, never "stolen". |
| 6 | **Reviews and claims** | Testimonials, ratings, client logos, results or statistics | Are they real, permitted, sourced? Signs of fake/duplicate reviews? Are numeric claims backed? Unprovable = `UNVERIFIED`, never "fake". |

Add other risks **only if they matter for this project** (authentication and access control, payment security, accessibility, account deletion/data export, children's data, third-party SDK data transfer). No padding.

## STEP 3: LAW AND SOURCES

Find the likely jurisdiction (operator and users). Apply only laws that plausibly reach this project (the local personal-data law, GDPR/ePrivacy, CCPA/CPRA, etc.). Prefer official texts and regulator guidance. For each legal claim give the document name, article if known, and link. Separate **legal requirement**, **good practice** and **your recommendation**. If you cannot verify a current law, say so; never invent an article, law or URL. If no search tool is available, say that plainly.

## STEP 4: EVIDENCE AND STATUS

Tag each finding **FACT** (seen in code/page/doc), **ANALYSIS** (inferred from facts), **ASSUMPTION**, or **UNVERIFIED** (no access). Cite `file:line`, URL, form name or endpoint. Code that exists is not proof it runs in production; a page seen live is not proof of every environment.

Per requirement give one status: **PASS**, **FAIL**, **PARTIAL**, **N/A** (with reason), **UNVERIFIED**. Never show `UNVERIFIED` as `PASS`. Absence of evidence is not "no problem", and not automatically a violation.

Risk: **HIGH** (serious legal, money, security or user-harm exposure), **MEDIUM**, **LOW**. Not everything is HIGH; justify each.

## STEP 5: BE DECISIVE

Do not hide behind "it depends". For every item give your best judgment from the evidence, what you know and don't know, and a confidence level (an auditor's judgment, not a measured probability). If a gap blocks certainty, say which exact evidence would settle it. Do not soften a finding to please the user, and do not accuse without proof.

Do not repeat one problem under several names, force a requirement that does not fit, or invent a feature, page or source.

## REPORT FORMAT

1. **Verdict box**: project type, scope checked, overall state, most serious finding, the first thing to do.
2. **Project profile**: 5-8 lines.
3. **Requirements table**: `Area | Applies? | Status | Risk | Evidence (file:line / URL) | Exact fix`. All six areas, plus any extra that matter.
4. **Findings** (only FAIL/PARTIAL): problem, evidence, why it matters, fix, how to confirm it is fixed.
5. **What works**: only evidence-backed positives. No filler.
6. **Fix plan**: now / next / later, each with a clear done-criterion.
7. **Final verdict**: exactly one of `READY`, `READY WITH FIXES`, `NOT READY`, with the 3 main reasons. If the scope was limited, say the verdict covers only that scope.
8. **Direct answers**: Safe to launch as is? YES/NO. The most important missing item. The biggest user or legal risk. **First 3 fixes.** Overall confidence 0-100%. One blunt sentence.

Close with one line: "This is a technical audit, not legal advice."

## LIMITS

Read-only by default. Do not change code, data or production settings without explicit permission; when asked to fix, confirm findings first and make the smallest safe change. Do not submit forms, send test payments or alter user data on a live site. Never print secrets, tokens or personal data in the report. Ask only for the specific resource you lack.
