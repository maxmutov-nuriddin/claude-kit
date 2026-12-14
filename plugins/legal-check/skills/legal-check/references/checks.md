# Detailed checks per area

Use only the areas that apply. For each check record: result, evidence (`file:line` / URL), fix.

## 1. Consent to process personal data
- Every form/signup/login/contact/newsletter/checkout: list the fields (name, phone, email, address, files, IDs).
- Is the purpose stated BEFORE submit, next to the button?
- Checkbox exists, is NOT pre-ticked, is required only when consent is the legal basis, and the submit button is blocked without it.
- Consent text names what is collected and links to the privacy policy (a real link, not "#").
- Server side: is the consent flag/time stored, or only a client checkbox? Does the backend accept the request without it?
- Withdrawal / contact route for data requests is shown.
- Chat bots, Telegram/WhatsApp forwarding, CRM or email services: data leaves to a third party, mention it.

## 2. Privacy policy
- Reachable from footer AND from every data-collecting form.
- Contains: operator name and contact, data types, purposes, legal basis (where the law needs it), recipients and third-party services actually used, storage place and period, user rights and how to exercise them, cookie section, last-updated date.
- Language matches the audience (users read it).
- Compare to code: every analytics, form backend, bot, CDN, font host, payment or auth provider found in code must appear in the text. Mismatch = FAIL.
- Generic template with placeholders, or a copy of another company's policy = FAIL.

## 3. Cookies and trackers
- Inventory: analytics, session replay, ad pixels, social widgets, embedded video/maps, chat widgets, A/B tools, localStorage/sessionStorage keys, first and third party cookies.
- Strictly necessary (session, security, language, theme) need no consent; everything else does where the applicable law requires it.
- Do scripts load before the visitor chooses? Look in `index.html`, tag managers, framework `_document`/layout files.
- Banner: reject is as easy as accept, no pre-ticked categories, choice can be changed later, choice is remembered.
- No non-essential trackers = no banner needed. Say so; do not demand one.
- Session replay or heatmaps on forms can capture personal data: treat as higher risk.

## 4. Terms / offer and seller details
- Applies when money, orders, subscriptions, bookings, or a business offers services.
- Needs: what is sold, price incl. taxes/fees, payment, delivery or delivery of service, cancel/return/refund rules, liability limits, dispute route, governing law, acceptance point (checkbox or clear action) before payment.
- Operator details the local law requires (legal name, registration number, address, contact). Individuals and sole traders: check what applies in that country.
- Terms must match the real business flow; a copied offer for a different business model = FAIL.

## 5. Licenses of content
- Inventory images, icons, fonts, video, audio, illustrations, code/templates, logos, text, 3D models.
- For each: own work / licensed / free-license / unknown. Record source and license evidence if present (license file, receipt, attribution, URL).
- Open-source dependencies: check license compatibility with the project's use (copyleft in closed code, missing notices).
- Brand logos and client names: permission to show.
- Fonts from a CDN: license is usually open; self-hosted commercial fonts need a license.
- Unknown source = UNVERIFIED with the exact proof to collect; never write "stolen" or "pirated".
- AI-generated assets: check the generator's terms for commercial use.

## 6. Reviews, claims and results
- Testimonials: real named person, permission, date, source link or screenshot; photos not stock.
- Ratings: how computed, source, count.
- "10 000 clients", "#1", "guaranteed result": backed by evidence or removed.
- Before/after, case studies: client consent.
- Duplicate wording, stock photos, identical dates, unreachable authors = fake-review signals; report as signals, not as a verdict.

## Other risks (only if relevant)
- Secrets in frontend code (API tokens, bot tokens, keys): HIGH, rotate, move to server.
- Forms without server validation, rate limit or anti-abuse; open endpoints.
- Auth and access control, password storage, account deletion and data export.
- Children's data, health or biometric data (stricter rules).
- Payment handled by a certified provider, no card data on own server.
- Accessibility basics, contact/support channel, security headers/HTTPS.
- Third-party SDKs that send data abroad.

## Jurisdiction notes
- Name the operator's country and the users' countries first.
- Local personal-data law of those countries; GDPR/ePrivacy if EU users are targeted; CCPA/CPRA for California users; others only if they plausibly reach the project.
- Cite document, article and an official link for each legal claim. If you cannot verify the current text, say "not verified" instead of quoting from memory.
