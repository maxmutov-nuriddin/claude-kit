# Audit: Email-summarizing browser extension for busy managers

## 1. Project summary

- **FACT:** It is a browser extension that summarizes long emails for busy managers.
- **FACT:** It has 40 installs and no paying users.
- **FACT:** One person works on it, on weekends.
- **UNKNOWN:** Which email clients it supports, how it's built, what LLM or backend it uses, the pricing plan, active users, retention, user feedback, and how the 40 people found it.
- **Stage (ANALYSIS):** It is a live MVP with almost no demand evidence.

## 2. Methodology and evidence limits

- I had only your two sentences. `/private/tmp` has no project code (only unrelated files, which I didn't open).
- I had no web search or browsing tool in this session, so **no external research was done**. Competitor and market statements below come from my background knowledge. They are **unverified** and may be out of date. Check them before relying on them.
- Missing data lowers my confidence figures. It doesn't stop me from reaching a verdict.

## 3. The 10 WHY audit

| # | WHY question | Direct answer | Evidence and reasoning | Main risk | Conf. |
|---|---|---|---|---|---|
| 1 | Why would a manager pay for summaries when Gmail and Outlook ship them built-in? | They mostly won't for generic summaries. | ASSUMPTION: Google (Gemini in Gmail), Microsoft (Copilot in Outlook) and Apple already offer summarization, often bundled with plans managers already pay for. Generic summarization is commoditized. | I haven't verified current free-tier limits. Built-in tools may be gated behind expensive add-ons. | 70% |
| 2 | Why is "busy manager" a real, reachable buyer rather than a broad label? | It isn't yet. The segment is too wide to target. | ANALYSIS: Managers differ widely by company size, email volume and tools. Managers at larger companies often can't install extensions or can't send email to third parties. UNKNOWN: who your 40 users are. | Your 40 users may all be one niche that works well. | 65% |
| 3 | Why is long email painful enough to pay to fix? | It's an annoyance, not an acute pain. | ANALYSIS: Managers skim, delegate or ignore. Their pain is volume and prioritization more than reading length. Summarizing one email doesn't fix triage. | Long threads (20+ replies) may be a sharper pain than long single emails. | 60% |
| 4 | Why would anyone trust an extension with confidential email? | Many won't, and this caps the market. | ANALYSIS: Managers handle HR, legal and financial mail. Sending it to a solo developer's backend or an LLM API is a security-review problem for any company with an IT team. UNKNOWN: your data handling and retention. | A local or on-device mode could turn this into an advantage. | 70% |
| 5 | Why have only 40 people installed, and why is that figure uninformative? | The figure shows no demand yet, but it doesn't show failure. | FACT: 40 installs. UNKNOWN: whether they're organic, friends or followers, and how many are still active. Installs aren't usage, and usage isn't willingness to pay. | If 15+ of the 40 use it weekly, that's a real signal I can't see. | 80% |
| 6 | Why would users keep using it after the novelty fades? | Unproven. I judge retention likely weak. | ANALYSIS: A tool that saves seconds per email needs a habit trigger. A summary button the user has to click is easy to forget. UNKNOWN: any usage data. | Auto-summary on open or in a daily digest could build the habit. | 55% |
| 7 | Why would this make money, and at what price? | The path is thin: roughly $5–10/month per seat, consumer-style. | ASSUMPTION: Individual users pay small amounts and churn. Team sales need security reviews and sales effort a weekend solo developer can't supply. Per-summary LLM costs also cut into a low price. | Cheap, fast models make inference costs small. | 60% |
| 8 | Why can one person on weekends build and defend this? | They can build it. They can't defend it. | ANALYSIS: A thin wrapper over an LLM API is easy to copy and has no moat. Weekend cadence means slow iteration against funded competitors. The upside is very low cost and no pressure. | Speed is not the problem. Direction is. | 75% |
| 9 | Why would users switch from their current method (skimming, forwarding, or built-in AI)? | They have no strong reason today. | ANALYSIS: Doing nothing costs them nothing, and built-in tools need no install. Your edge would have to be something native tools don't do. UNKNOWN: whether you have one. | A distinctive output, such as action items, decisions and deadlines for a specific role, could justify switching. | 65% |
| 10 | Why is this a better use of your weekends than the alternatives? | At the current direction, probably not. | ANALYSIS: Months of weekends with no revenue signal is the real cost. But the cost is bounded, and a time-boxed experiment is cheap. | I don't know your alternatives or your goals (learning, income, portfolio). | 55% |

## 4. Project health

| Dimension | Score /10 | Assessment |
|---|---:|---|
| Problem importance | 4 | Real but mild, and being absorbed by platforms |
| Target-customer clarity | 3 | "Busy managers" is not a segment |
| Evidence of demand | 2 | 40 installs, no retention or payment data. This is missing proof, not confirmed failure. |
| Competitive advantage | 2 | No stated differentiator |
| Product quality | 5 | UNKNOWN. Scored as plausible but unshown |
| User acquisition | 2 | No known repeatable channel |
| Retention | 3 | Unmeasured and structurally hard |
| Monetization | 2 | No paying users, no pricing test |
| Technical feasibility | 8 | Easy to build, which is also the weakness |
| Execution capacity | 4 | Solo and part-time. Fine for an experiment, thin for a business |

## 5. Most important problems

1. **No differentiation against free built-in AI.**
   - **Why it matters:** Generic summaries are a feature of Gmail and Outlook, not a product.
   - **If unfixed:** Users have no reason to install it or to pay.
   - **Action:** Pick one output that built-ins don't do well. Examples are "what do I need to decide or do, by when" extraction, or long-thread digests. Then write down in one sentence why a user would pick yours.
2. **No demand or retention data.**
   - **Why it matters:** You can't tell a product problem from a distribution problem.
   - **If unfixed:** You will keep building on a guess.
   - **Action:** Add privacy-respecting counts of weekly active users and summaries per user. Email the 40 installers and ask five of them for 15-minute calls.
3. **Privacy and trust.**
   - **Why it matters:** Managers' email is the most sensitive data they have. IT policies and Chrome Web Store data rules can block adoption.
   - **If unfixed:** The best buyers can't use it.
   - **Action:** Write a plain-language data policy. Process in the browser or don't store anything. Say so in the listing.
4. **Unclear customer and price.**
   - **Why it matters:** Without them you can't pick a channel or test willingness to pay.
   - **Action:** Choose one niche (for example, founders, agency account managers, or recruiters). Put a visible paid tier in front of them.
5. **Thin moat and a solo weekend schedule.**
   - **Why it matters:** Anything you build in a weekend can be copied in a weekend.
   - **Action:** Only move toward what compounds, such as a specific workflow, a user base, or trust. Don't add commodity features.

**Genuine advantages (ANALYSIS):** costs almost nothing to run and test, there's no burn rate, and you already have 40 real users to talk to. These are not evidence of a business.

## 6. Competitors and alternatives (UNVERIFIED, from background knowledge, not researched)

- **Platform-native AI:** Gmail's Gemini summaries, Outlook Copilot, and Apple Intelligence summaries. These are the main threat.
- **AI-first mail clients:** Superhuman, Shortwave and similar tools.
- **Generic AI browser extensions:** many summarize any page, including email.
- **Non-product alternatives:** skimming, asking an assistant, or doing nothing.
- **Why users might refuse to switch:** the alternatives are already installed, trusted by IT, and often paid for.
- **Verdict (ANALYSIS):** you compete on convenience today, which is the weakest basis. Verify current pricing and features before acting on this.

## 7. Business and economic reality

- **Who pays (ASSUMPTION):** an individual or a small team, with no budget process.
- **Likely price:** low, consumer-level.
- **Costs:** per-summary API fees plus your time. Both are small.
- **Acquisition:** Chrome Web Store search, communities, and content. Reliable CAC data is UNKNOWN.
- **Direct judgment:** at current scale this is a hobby, and a revenue path exists only if you pick a niche and prove people pay. It can't survive as a paid business on generic summaries.

## 8. Opportunity cost

**Is continuing the current product a better use of your weekends than the strongest realistic alternative? NO.** The current direction has no edge and no data. The alternative I'd measure it against is the same project narrowed to one niche and tested for 6–8 weekends. That would cost nearly the same time and teach you far more. Limitation: I don't know your other options or your goals.

## 9. Final decision: PROCEED WITH CONDITIONS (translation: continue only if specific, measurable conditions are met)

**Three strongest reasons:**
1. The cost of testing is very low (weekends, no spend), and you already have 40 users to learn from.
2. The pain, though mild, is real, and long-thread digests or action extraction are less commoditized than plain summaries.
3. You haven't yet tested a niche, a price or retention, so the verdict could still be wrong either way.

**Strongest evidence against:** 40 installs and no revenue, in a space where Google and Microsoft give away the core feature.

**Key assumptions:** built-in tools are good enough for most users, you have no unique edge today, and your 40 installs are not already heavy users.

**Confidence:** 55%.

**What would change the decision:**
- Toward CONTINUE: 10+ weekly active users and 3+ people who say they'd pay.
- Toward STOP: fewer than 5 weekly active users after 8 weekends.

## 10. YES / NO reality check

1. **Invest my own time from zero? NO.** The generic idea is too exposed to platform features.
2. **Invest my own money? NO.** There is no demand evidence to justify spend.
3. **Important problem? NO.** It's a mild annoyance that platforms are absorbing.
4. **Realistic group of users who need it? YES.** Long-thread email overload exists. The group is only loosely defined.
5. **Credible reason to choose it over alternatives? NO.** None is stated.
6. **Realistic path to acquiring users? NO.** No repeatable channel has been shown.
7. **Plausible sustainable revenue? NO.** Not for generic summaries as a solo weekend project.
8. **Is the current product worth developing further? NO.** Develop a narrowed version instead.
9. **Better use of resources than the strongest alternative? NO.** See section 8.
10. **Recommend a solo founder start this today? NO.**

Seven of the ten answers are NO, and I still chose PROCEED WITH CONDITIONS. The reason is that the test is cheap and bounded, and the NOs are about the *current generic form*. They don't show that a narrowed product can't work.

## 11. Action plan (conditions, 8 weekends)

1. **Weeks 1–2:** Email all 40 installers and book 5+ calls. Ask what they use it for, what they'd lose without it, and who else they'd tell. Add anonymous usage counts.
   *Pass: you can name one concrete use case that 3+ users share.*
2. **Weeks 2–4:** Narrow to that one use case and one niche. Ship the single output built-ins don't give (for example, decisions and deadlines from a long thread). Don't build new features beyond that.
3. **Weeks 4–6:** Publish a clear data and privacy policy and say it in the store listing.
4. **Weeks 5–8:** Add a paid tier at a real price, with a visible upgrade prompt.
   *Pass: 3+ paying users, or 10+ weekly active users with 3+ saying they'd pay.*
5. **Week 8 review.**
   - If the pass thresholds aren't met, **STOP** this product.
   - Keep the code and what you learned about LLM extensions and Chrome Web Store distribution. Apply them to a different problem.

**Do not build yet:** other browsers, team or admin features, multiple languages, or a mobile app.

## 12. Final verdict

- **FINAL DECISION:** PROCEED WITH CONDITIONS
- **INVEST MY TIME:** NO
- **INVEST MY MONEY:** NO
- **SOLVES AN IMPORTANT PROBLEM:** NO
- **REALISTIC CUSTOMER DEMAND:** YES (loosely, and unproven)
- **REALISTIC REVENUE PATH:** NO
- **PROJECT'S BIGGEST PROBLEM:** Generic email summarization has no differentiator against the free AI that Gmail and Outlook already provide.
- **STRONGEST REASON TO CONTINUE:** The test is nearly free and you already have 40 real users to learn from.
- **CONFIDENCE:** 55%
- **ONE-SENTENCE VERDICT:** Spend the next 8 weekends talking to your 40 users, narrow to one niche and one output that built-in tools lack, and put a price on it, and if you don't have paying users or real weekly usage by then, stop.
