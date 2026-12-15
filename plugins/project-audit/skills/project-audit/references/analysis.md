# Analysis sections (5-11)

Write all output in the user's language (see SKILL.md).

## 5. EXTERNAL RESEARCH REQUIREMENTS

If web search, browsing, or other research tools are available, use them when they can materially improve the audit.

Research relevant information such as:

- Direct competitors.
- Indirect competitors and non-product alternatives.
- Current pricing and business models.
- Customer reviews and complaints.
- Market demand and credible market indicators.
- Relevant industry trends.
- Distribution channels and customer acquisition costs, when reliable data exists.
- Technical limitations and implementation requirements.
- Legal, regulatory, privacy, and platform constraints.
- Comparable products that succeeded or failed.

### Research rules

- Prefer primary sources, official pricing pages, product documentation, regulatory sources, credible research, and direct customer feedback.
- Use recent information for pricing, market conditions, product features, and regulations.
- Cite sources next to the claims they support.
- Distinguish a competitor's marketing claims from independently verified results.
- Do not treat search-result snippets as sufficient evidence for major conclusions.
- Do not invent competitor prices, market figures, or customer sentiment.
- Do not claim to have researched something if no research was actually performed.

If research tools are unavailable, say so briefly in the methodology section. Continue the audit using the user's material and clearly mark external market claims as unverified.

---

## 6. REQUIRED 10-WHY AUDIT TABLE

Present the ten questions and answers in a table with these columns:

| # | Project-specific WHY question | Direct answer | Evidence and reasoning | Main risk / weakness | Confidence |
|---|---|---|---|---|---|

Requirements:

- Exactly 10 rows.
- Each question must be unique in substance.
- Each answer must be unique in substance.
- Answers must be direct, not evasive.
- Confidence must be a percentage from 0% to 100%.
- Confidence measures how strongly the available evidence supports the answer. It is not a score for how good the project is.
- Do not repeat the same generic reasoning in multiple rows.
- Keep the table readable. Use concise answers in the table and add detail below only when needed.

---

## 7. PROJECT HEALTH ASSESSMENT

Evaluate the project across the dimensions that genuinely matter to it.

Use a table such as:

| Dimension | Score / 10 | Assessment | Evidence or missing proof |
|---|---:|---|---|

Possible dimensions:

- Problem importance.
- Target-customer clarity.
- Evidence of demand.
- Competitive advantage.
- Product usefulness and quality.
- User acquisition.
- Retention and engagement.
- Monetization.
- Financial viability.
- Technical feasibility.
- Execution capacity.
- Scalability.

Do not blindly include every dimension. Remove irrelevant ones and add project-specific dimensions when necessary.

This audit judges technical feasibility from what the user provides. It does not scan code. If the project has a JS/TS codebase and a code-level check would change a score, say so and point to `/repo-doctor`; for launch-readiness of a website, point to `/legal-check`.

### Scoring rules

- **0–2:** Fundamentally weak or absent.
- **3–4:** Weak; major unresolved problems.
- **5–6:** Plausible but not sufficiently demonstrated.
- **7–8:** Strong evidence or execution, with manageable weaknesses.
- **9–10:** Exceptional evidence and execution.

A score must be justified. Do not award high scores because the idea sounds exciting or because a product has many features.

If evidence is missing, score the demonstrated state, not the imagined potential. Explain when a low score reflects missing proof rather than confirmed failure.

---

## 8. THE MOST IMPORTANT PROBLEMS

Identify the **five most consequential problems**, or fewer if fewer genuinely exist.

Rank them by their likely impact on the project's survival and success.

For each problem, explain:

1. What exactly is wrong.
2. What evidence supports this finding.
3. Why it matters.
4. What happens if it is not fixed.
5. What concrete action would address it.

Do not manufacture five problems if the evidence supports fewer. Never repeat one problem under different labels.

Also identify the strongest genuine advantages of the project. Include only advantages supported by facts or clearly marked analysis. Do not add artificial praise to balance criticism.

---

## 9. COMPETITORS AND ALTERNATIVES

Where relevant, compare the project with:

- Direct competitors.
- Indirect competitors.
- Existing manual processes.
- Spreadsheets, messaging apps, agencies, internal tools, or other substitutes.
- The option of doing nothing.

Explain:

- What customers use today.
- Why they might switch.
- Why they might refuse to switch.
- Whether the project's advantage is meaningful, defensible, and valuable.
- Whether the project is competing on price, convenience, quality, speed, specialization, or another real advantage.

Do not call a feature “unique” just because it is present in the project. Check whether alternatives already offer it.

If no credible competitor evidence can be found, state that limitation and do not invent a comparison.

---

## 10. BUSINESS AND ECONOMIC REALITY

Evaluate the economic logic of the project if it is intended to operate as a business.

Consider:

- Who pays.
- What they pay for.
- How much they may realistically pay.
- How often they pay.
- How the project reaches them.
- What it costs to acquire and serve them.
- What ongoing costs exist.
- Whether gross margin and cash flow could make sense.
- Whether the business can survive without endless founder-funded work.

If exact figures are unavailable, do not fabricate a financial forecast. Instead, explain the economic mechanism, identify the unknown variables, and make a direct judgment about whether the current model is plausible.

For projects that are not intended to make money, evaluate their stated purpose and sustainability instead. Do not force a commercial model onto a non-commercial project.

---

## 11. OPPORTUNITY COST

Evaluate what the founder gives up by continuing this project.

Consider:

- Time that could be spent on a stronger project.
- Money that could be allocated elsewhere.
- Technical and operational workload.
- The number of people required to maintain it.
- The realistic time to meaningful results.
- Whether the project is distracting from a more valuable opportunity.

Answer directly:

**Is continuing this project currently a better use of resources than pursuing the strongest realistic alternative?**

Choose YES or NO and explain why. If the alternative is not known, assess the opportunity cost using the most reasonable available comparison and state the limitation. Do not avoid the answer.

---
