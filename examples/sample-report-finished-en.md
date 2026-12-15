# Project audit: personal finance tracker for freelancers

**Stage: Finished / launched.** The product has been live for 3 months, so I'm judging results, not potential.

## 1. Project summary

**FACT** (from you):
- A web app for freelancers to track personal finances.
- It took 8 months to build, and you work alone.
- After 3 months: 1,200 signups, 90 weekly active users (WAU), 11 paying customers at $9/month, and $600 total ad spend.

**ANALYSIS** (derived from those numbers):

| Metric | Value |
|---|---|
| Signup → weekly active | 7.5% |
| Signup → paid | 0.92% |
| Weekly active → paid | about 12% |
| MRR | about $99 (about $1,190 a year) |
| Ad spend vs. MRR | $600 is about 6 months of current MRR |
| Worst-case CAC (if every payer came from ads) | about $55 |
| Payback on that CAC, before payment fees and churn | about 6 months |

## 2. Methodology and evidence limits

- I reviewed only the numbers you gave me. I didn't see the product, code, landing page, pricing page, or user feedback.
- I did no web research. Everything I say about competitors comes from my general knowledge and is **unverified**. Check current pricing yourself.
- **UNKNOWN:**
  - Channel attribution: which signups came from ads and which came from organic traffic.
  - Churn and cohort retention.
  - Your definition of "active" and "paying".
  - Hosting, tooling, and payment-fee costs.
  - What "finance tracker" covers: personal budgeting, invoicing, or taxes.
  - Whether you did any customer research before building.

## 3. The 10 WHY audit table

| # | WHY question | Direct answer | Evidence and reasoning | Main risk | Conf. |
|---|---|---|---|---|---|
| 1 | Why would a freelancer pay $9/month when a spreadsheet is free and good enough? | Only a minority will. | 11 of 1,200 signups paid (0.92%). The pull is real but narrow. | Most freelancers' "do nothing or use a sheet" habit is strong. | 70% |
| 2 | Why do 92.5% of signups not return weekly? | The product isn't giving most people a reason to come back. **ANALYSIS:** this is an activation and retention failure. | 90 WAU out of 1,200. Finance tracking needs repeated data entry, which is a chore. | Some signups may be low-intent ad traffic, so the real rate may be better. | 65% |
| 3 | Why do 11 of the 90 active users pay, and what do they have in common? | They have a stronger pain than the rest, and that group is your real market. | About 12% of active users convert. That's a decent rate for a small base. | 11 is too few to see a pattern, and you haven't studied them. | 60% |
| 4 | Why would someone choose you over QuickBooks Self-Employed, FreshBooks, Wave, Bonsai, or bank apps? | You have no demonstrated reason to be chosen. | "Finance tracker for freelancers" is a crowded, generic position, and your advantage hasn't been shown. (Competitor details are unverified.) | A specific feature or niche may exist that you didn't mention. | 70% |
| 5 | Why did $600 in ads produce so little verified return? | Ads are not yet a proven channel for you. | Attribution is unknown. At most about $55 per paying customer against $9/month. | Ad spend may have been too small or poorly targeted to judge. | 55% |
| 6 | Why is $9/month the right price? | It's probably too low for the effort to acquire and serve a customer. | At about $99 MRR you would need roughly 300+ customers to match a modest income. Low price demands high volume. | Freelancers are price-sensitive and the price may be right for the segment. | 55% |
| 7 | Why can one person sustain this? | Maintenance is sustainable. Growth probably isn't. | One person has to build, support, market, and sell. Marketing is your weakest evidenced skill. | Time is the scarcest resource, and an 8-month build left no time for distribution. | 60% |
| 8 | Why spend more time on features instead of distribution? | You shouldn't. | You have 90 WAU and 11 paying users, so the constraint is demand and retention, not features. | Missing features may be the cause of poor retention. | 60% |
| 9 | Why will the product keep customers beyond month 3? | Unproven, and I'd guess churn is meaningful. | There is no cohort data. Finance tools are often abandoned when data entry feels like work. | The 11 payers may be loyal, and you haven't measured it. | 50% |
| 10 | Why is this the best use of your next 6 months? | Only if you narrow it. As it stands, probably not. | You have a positive signal (paying users) but a thin business ($99 MRR). A niche could change that. | I don't know your alternatives or financial runway. | 55% |

## 4. Project health assessment

| Dimension | Score /10 | Assessment |
|---|---:|---|
| Problem importance | 5 | Money matters, but the pain is mild and the free alternative is easy. |
| Customer clarity | 4 | "Freelancers" is broad and no niche is shown. |
| Evidence of demand | 5 | 11 payers show something real, but it's tiny. |
| Competitive advantage | 3 | None demonstrated. |
| Product execution | 6 | You shipped and people use it, but quality is **UNKNOWN**. |
| Acquisition | 3 | 1,200 signups with unclear sources and an unproven paid channel. |
| Retention | 3 | 7.5% WAU is weak. |
| Monetization | 5 | Payers exist, but the price is low and the scale is small. |
| Financial viability | 2 | $99 MRR against $600 ad spend and 8 months of work. |
| Execution capacity | 5 | You can build and ship, but distribution is unproven. |

Low scores in retention and acquisition partly reflect missing data, not confirmed failure.

## 5. Most important problems

1. **No differentiated position.**
   - "Tracker for freelancers" competes with established tools and spreadsheets.
   - If it stays generic, you can't charge more or stand out.
   - **Action:** interview the 11 payers and pick one niche, such as freelancers in one profession or country, or one job like quarterly tax set-aside.
2. **Weak activation and retention.**
   - Only 7.5% of signups are weekly active.
   - You pay to acquire users who leave, which wastes ad money.
   - **Action:** define one "activated" action, such as 20 transactions imported, and measure it per cohort. Remove the manual entry burden with bank import or CSV upload.
3. **Unproven acquisition.**
   - You don't know where the payers came from.
   - Without that, more spending is guessing.
   - **Action:** add a "how did you hear about us" question at signup and tag every channel.
4. **Economics don't work yet.**
   - $99 MRR is a side-project level.
   - Rising ad costs will quickly exceed revenue.
   - **Action:** test a higher price or an annual plan, and avoid paid ads until payback is under 3 months.
5. **Solo capacity.**
   - You can't build, support, and market well at once.
   - Further feature building without demand wastes time.
   - **Action:** freeze new features and spend most of your time on talking to users and distribution.

**Genuine strengths (FACT or ANALYSIS):**
- You finished and shipped, which many founders never do.
- You have real paying users.
- About 12% of active users pay.
- You spent only $600 on ads, so the cost of learning was low.

## 6. Competitors and alternatives (unverified, from general knowledge)

- **Direct:** QuickBooks Self-Employed (now Solopreneur), FreshBooks, Wave, Bonsai, Xolo, and similar freelancer finance and accounting tools.
- **Indirect:** budgeting apps (YNAB, Monarch) and bank apps.
- **Substitutes:** spreadsheets, notebooks, and doing nothing. Spreadsheets are your most likely competitor.
- **Why people might switch:** simplicity, or a specific freelancer workflow that bigger tools handle poorly.
- **Why they refuse:** a free alternative exists and switching costs time.
- **Competing on:** nothing demonstrated yet. Pick convenience in one niche, not generic breadth.

## 7. Business and economic reality

- **Who pays:** individual freelancers, at $9/month.
- **Revenue:** about $99/month, minus payment fees.
- **Acquisition cost:** unknown, but at most about $55 per payer.
- **Payback:** about 6 months before churn, which is too slow for a low-priced product.
- **Verdict:** the current model is **not viable** as a full-time income. It's plausible as a side project, and could become viable with a niche, a higher price, and a cheaper acquisition channel.
- **Break-even logic:** at $9/month you need roughly 330 customers for about $3,000/month, which is about 30× today's base. It's a long way, and it isn't impossible.

## 8. Opportunity cost

**Is continuing the project as it stands a better use of your resources than the strongest realistic alternative? NO.** At the current trajectory the return is too small. A time-boxed, narrowed test is cheap and worth running, because you've already paid the main cost of building the product. The alternative (a new project) would start from zero. I don't know your runway or your alternatives, so confidence is moderate.

## 9. Final decision

**PROCEED WITH CONDITIONS** (continue, but only on measurable terms)

**Three strongest reasons:**
1. 11 customers paid for something real, and 12% of active users convert.
2. The ad budget was tiny, so the channel and message haven't been properly tested.
3. The sunk cost is already spent, so a 90-day test costs little.

**Strongest evidence against:** $99 MRR after 3 months with 8 months of work, no differentiation, and 7.5% weekly activity.

**Key assumptions:**
- The 11 payers share a common need.
- Retention can be improved.
- You'll stop building features during the test.

**Confidence:** 60%.

**What would change the decision:**
- Conditions met → **CONTINUE**.
- The payers have no common pattern and nobody wants a niche version → **STOP**.

## 10. YES / NO reality check

1. **Invest my time from zero today?** NO. The market is crowded and the return is small.
2. **Invest my money?** NO. There's no proven channel for money to scale.
3. **Important enough problem?** NO. It's real, but mild and easy to solve with free tools.
4. **Realistic group of users?** YES. 90 active users and 11 payers exist.
5. **Credible reason to choose it over alternatives?** NO. None demonstrated.
6. **Realistic path to acquiring customers?** NO. No channel is proven yet.
7. **Plausible path to sustainable revenue?** YES, but only as a niche or side business.
8. **Worth developing further?** YES, but only on conditions.
9. **Better use of resources than the best alternative?** NO (see section 8).
10. **Recommend an independent founder start this today?** NO. The space is crowded and the economics are thin.

## 11. Action plan (PROCEED WITH CONDITIONS)

**Window: 2026-12-14 to 2027-03-13 (90 days).** Freeze new features during this period, except those needed for retention.

**Mandatory conditions:**
1. **By 2027-01-13, talk to at least 10 of the 11 payers and 15 inactive signups.** Pass: you can state in one sentence who the payers are and what job they hire the product for.
2. **By 2027-01-13, add channel attribution** to every signup and measure the source of each payer.
3. **By 2027-02-13, define and measure one "activation" action.** Pass: at least 30% of new signups perform it within 7 days.
4. **By 2027-03-13, reach 30 paying customers (about $270 MRR)** with monthly paid churn under 8%.
5. **Keep total ad spend for the window at or under $300**, and only after you've seen at least one organic or niche channel work.

**Practical steps:**
- Rewrite the landing page for one niche, using the payers' own words.
- Test a $15 monthly price or an annual plan for new signups.
- Go where the niche gathers, such as communities and forums, and ask for feedback, not signups.
- Keep a weekly dashboard: signups, activation, WAU, paid, churn, and cost.

**If the conditions are not met:** move the app to maintenance mode with a cap of about 2 hours a week, stop ad spend, and either keep the 11 customers or sell it to a micro-acquirer. Reuse the code, the audience, and what you learned for the next project.

## 12. Today's move

- **Today (under 2 hours):** Pull the list of your 11 paying customers and send each a short personal message asking for a 15-minute call about why they pay.
- **Next 7 days:**
  1. By 2026-12-16: book at least 5 of those calls.
  2. By 2026-12-18: add a "How did you hear about us?" question to the signup form.
  3. By 2026-12-21: write one sentence on who the payers are and what job they hire the product for.
- **Proof metric:** 10 of the 11 payers interviewed by 2027-01-13.
- **If the number is missed:** Stop new development and move the app to maintenance mode (about 2 hours a week).

## 13. Final verdict

- **FINAL DECISION:** PROCEED WITH CONDITIONS
- **INVEST MY TIME:** NO (starting from zero; continuing is justified only by the 11 existing payers and the cheap 90-day test)
- **INVEST MY MONEY:** NO
- **SOLVES AN IMPORTANT PROBLEM:** NO
- **REALISTIC CUSTOMER DEMAND:** YES
- **REALISTIC REVENUE PATH:** YES (as a niche or side business only)
- **PROJECT'S BIGGEST PROBLEM:** No differentiated niche, so signups don't turn into retained, paying users at a price that justifies acquisition cost.
- **STRONGEST REASON TO CONTINUE:** 11 people pay, which is about 12% of weekly active users.
- **CONFIDENCE:** 60%
- **ONE-SENTENCE VERDICT:** Stop building and stop paying for ads, spend 90 days interviewing your 11 payers to pick one niche, and either reach 30 paying customers by 2027-03-13 or move the product to maintenance mode.
