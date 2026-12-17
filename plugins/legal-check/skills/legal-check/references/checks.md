# The master checklist (every ID must appear in the report)

Every check is worded so that HAS = the good state. If the check says "X exists" and X exists, it is HAS; if it is a risk that does not exist, word it as the safe state.
A check that depends on something absent is `N/A`, never `NOT SEEN` (example: stock images when the site has none). Decide what applies from what the project really does (no emails sent: A11 is N/A; no money: D2-D10 and I4-I5 are N/A; no screen: H is N/A), and always give the reason.

Each check gets exactly one result: **HAS** / **MISSING** / **PARTIAL** / **N/A** (project does not need it, give the reason) / **NOT SEEN** (no access; give your best judgment in the verdict anyway).
Evidence for each: `file:line`, URL, or the exact text/element seen.

## A. Personal-data consent
- A1 Project collects personal data (list every form/field: name, phone, email, address, files, voice, IDs)
- A2 Purpose is stated before submit, next to the button
- A3 Consent is an explicit action (checkbox/button), not just a sentence under the button
- A4 Checkbox is NOT pre-ticked and submit is blocked without it
- A5 Consent text links to a real privacy policy
- A6 Server stores proof of consent (flag + time), backend rejects requests without it
- A7 Way to withdraw consent / contact for data requests is shown
- A8 Minors: age or parent/guardian consent step exists (only if minors can use it)
- A9 Third-party recipients of the data (bots, CRM, email, AI APIs) are named at collection
- A10 Data minimization: every collected field is needed for the stated purpose (name each field that is not; example: asking birth date or home address for a newsletter)
- A11 Marketing email/SMS/push: separate opt-in (not bundled into an order or sign-up), every message has a working unsubscribe link, and an unsubscribe is honored (N/A if the project sends none)
- A12 Deletion on request: a route to ask for deletion exists AND the code can really delete the record, including copies in third-party tools (CRM, bot chat, analytics). A form that only sends an email nobody acts on is PARTIAL

## B. Privacy policy
- B1 Policy page exists and opens (no 404, no empty page)
- B2 Linked from footer AND from every data form
- B3 Operator name and contact are filled in (no blank/placeholder fields)
- B4 Lists data types collected
- B5 States purposes (and legal basis where the law needs it)
- B6 Names every third-party recipient actually used in code (analytics, AI, payments, fonts, bots)
- B7 States storage place and retention period
- B8 States user rights and how to use them (and response time)
- B9 Has a children section (if minors use it)
- B10 Cross-border transfer is disclosed (if data leaves the country)
- B11 Text matches real behavior in code (list every mismatch)
- B12 Available in the language(s) of the audience
- B13 Has an effective/updated date

## C. Cookies and trackers
- C1 Inventory of cookies, localStorage/sessionStorage keys, analytics, pixels, session replay, ad/social SDKs, embeds
- C2 Project is free of non-essential trackers, or they are all declared and consented (if there are none, C3-C6 are N/A and no banner is needed)
- C3 Nothing non-essential fires before the visitor chooses
- C4 Banner/settings exist; reject is as easy as accept
- C5 Choice is stored and can be changed later
- C6 Cookie/tracker section of the policy matches reality

## D. Terms / offer / seller details
- D1 Money, orders, subscriptions or a business offer exist (if no: D2–D9 are N/A)
- D2 Terms/offer page exists and opens
- D3 Seller/operator identity: legal name, registration number, address, phone, email (each one)
- D4 Price, taxes/fees and what is included are clear
- D5 Payment method and when service starts are stated
- D6 Cancel / refund / return rules are stated
- D7 Liability limits and dispute route stated
- D8 Acceptance point exists before payment (checkbox or clear action) and is recorded
- D9 Text matches the real business flow (no copied foreign offer)
- D10 Total price is shown before payment: no fee, tax, delivery or service charge appears only at the last step, and no recurring charge is hidden (N/A if no money is taken)

## E. Licenses of content
- E1 Own images/illustrations/logos: ownership known
- E2 Third-party images/stock/icons: license or source recorded
- E3 Fonts: self-owned, open license, or licensed
- E4 Video/audio/music/voice: source and commercial-use right
- E5 AI-generated assets: generator terms allow commercial use
- E6 Open-source dependencies: licenses compatible, notices kept
- E7 Third-party brand names/logos shown with permission

## F. Reviews and claims
- F1 Testimonials/ratings/client logos shown (if no: F2–F6 are N/A)
- F2 Each testimonial is a real, named, permitted person with a source
- F3 Ratings: computation and source shown
- F4 No fake-review signals (stock photos, duplicate wording, same dates)
- F5 Numeric claims (users, results, rankings) are backed by evidence
- F6 Case studies/client names have client permission
- F7 Non-numeric claims ("best", "#1", "guaranteed", "100% safe", "cures", "risk-free", "official") are backed by evidence or softened (list each claim and its support)

## G. Other risks (every ID is still listed; those that do not fit this project are `N/A` with the reason)
- G1 Secrets (API keys, bot tokens, passwords) not in frontend code or public repo
- G2 Forms have server-side validation and rate limiting / anti-abuse
- G3 Passwords hashed, auth and access control correct, no open admin endpoints
- G4 Account deletion and data export available
- G5 Payments go through a certified provider; no card data on own server
- G6 Security headers (HSTS, CSP, nosniff, referrer) and HTTPS
- G7 Contact/support channel visible
- G8 Accessibility basics (summary of H1-H4: HAS only if all four are HAS, MISSING if any is MISSING, otherwise PARTIAL; N/A only if H is N/A)
- G9 Third-party SDK/API data transfer abroad is known and disclosed
- G10 Children's or sensitive data handled with stricter care (its result must equal A8/B9 when minors are involved: same problem, same result)
- G11 Operator/company details are visible on the site itself (footer or about/contact page: legal name, address or registration, contact), not only inside the policy (linked to B3/D3: same missing field, same result)

## H. Accessibility (N/A only if the project has no user-facing screen, for example API-only)
- H1 Informative images have meaningful alt text and decorative ones have empty alt
- H2 Text contrast is at least 4.5:1 (3:1 for large text). Compute it from the CSS colors you find for body text, links, buttons and placeholder text; give the ratio. If colors cannot be read, NOT SEEN
- H3 Everything works from the keyboard: logical tab order, visible focus, no keyboard trap, real buttons/links instead of clickable divs
- H4 Every form input has a label, and errors are explained in text (not by color alone)

## I. Dark patterns and honest design (N/A items are allowed: a site with no checkout has no I4)
- I1 No pre-selected extras (add-ons, insurance, newsletter, donation, tracking)
- I2 Decline, close and cancel options are as visible and as easy as accept; no guilt wording ("No, I don't like saving money") and no hidden or tiny close button
- I3 No fake urgency or scarcity: countdown timers that reset, hardcoded "only 3 left", invented "12 people are viewing this"
- I4 Cancelling a subscription or deleting an account is as easy as signing up (N/A if there is neither)
- I5 Crossed-out "old prices" and discount badges are real and were actually charged before (N/A if no prices are shown)

## Jurisdiction notes
- Name the operator's country and the users' countries first.
- Apply the local personal-data law of those countries; GDPR/ePrivacy only if EU users are targeted; CCPA/CPRA for California users.
- Cite document, article and official link for each legal claim; if the current text is not verified, say so instead of quoting from memory.

### Uzbekistan (apply when the operator or the users are in Uzbekistan)
Do not quote article numbers from memory. Open the current text on the official legal portal (lex.uz) and cite the document and date you actually read. If you cannot open it, write "not verified" next to the point.
- **Personal data law** (the Law "On Personal Data" and its later amendments): check consent and purpose rules, the rights of the data subject, and any requirement to store the personal data of Uzbekistan citizens on servers located in Uzbekistan and any registration or notification duty for databases. This localization point is separate from B10 and G9: B10 asks whether a transfer abroad is disclosed, this asks whether the storage location itself is allowed. Report it under B7/B10 and say which one you applied.
- **Electronic commerce and consumer protection** (the laws on electronic commerce and on protection of consumer rights): relevant for D2-D9 when the site sells to individuals. Check seller identification, price and return information, and the right to cancel.
- **Language:** a site aimed at Uzbek users should offer its policy in Uzbek or a language the audience reads (B12). Do not require a specific language by law unless you verified it.
- Treat all of the above as a technical checklist of what to verify, not as a legal conclusion.
