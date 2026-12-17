# claude-kit

[![License: MIT](https://img.shields.io/badge/license-MIT-green.svg)](LICENSE)
[![Agent Skills](https://img.shields.io/badge/format-Agent%20Skills-blue.svg)](https://agentskills.io)
[![Claude Code plugin](https://img.shields.io/badge/Claude%20Code-plugin-orange.svg)](https://claude.com/claude-code)

A growing kit of practical, open-source skills for AI coding agents. Each skill is a standalone plugin built on the open [Agent Skills](https://agentskills.io) format: install only what you need.

**Four free skills: three questions every builder faces, and one conductor.**

- **Is this idea or project worth my time?** `project-audit` audits an idea, a project in progress, or a finished product with 10 skeptical WHY questions, then gives one decisive verdict. No flattery: it checks evidence, market demand, risks, and the next concrete step.
- **Is my website safe to launch?** `legal-check` runs a numbered 75-check list on a site or web product (consent, privacy policy, cookies, terms and seller details, licenses, reviews), marks every check HAS or MISSING with evidence, and gives one verdict plus the first 3 fixes.
- **Is my code clean and ready to deploy?** `repo-doctor` scans a JS/TS project with 50 numbered checks (env and config, MongoDB/Mongoose, dead code, dependencies, frontend-backend contract, leftovers), shows `file:line` evidence, and gives one verdict plus the first 3 fixes.

- **Who runs them for me?** `startkit` is the conductor. Type `/startkit` once at the start of a project: it writes a short project map and a session log, then calls the other skills one at a time, only when your request really needs them.

All of them work in Claude Code and in other AI coding agents that read the Agent Skills format, and all reply in your language.

Keywords: AI project workflow, Claude Code orchestrator, project map, token saving, repo doctor, code health check, dead code finder, .env audit, Mongoose audit, unused dependencies, legal check, website compliance audit, privacy policy check, cookie consent check, GDPR website audit, project audit, startup idea validation, idea validation with AI, Claude Code skill, Claude skills, Agent Skills, SKILL.md, product audit, 10 WHY method, go/no-go decision, indie hacker, side project.

## Skills

<table>
  <thead>
    <tr>
      <th width="170">Skill</th>
      <th width="190">Command</th>
      <th>What it does</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td><a href="plugins/project-audit"><b>project-audit</b></a></td>
      <td><code>/project-audit</code></td>
      <td>Honest 10-WHY audit of any idea, project, or finished product. Ends with one verdict: CONTINUE, CHANGE DIRECTION, PROCEED WITH CONDITIONS, or STOP. Replies in your language.</td>
    </tr>
    <tr>
      <td><a href="plugins/legal-check"><b>legal-check</b></a></td>
      <td><code>/legal-check</code></td>
      <td>Evidence-based legal and trust checklist for a website or web product: consent, privacy policy, cookies, terms and seller details, licenses, reviews. 75 numbered checks, each marked HAS / MISSING / PARTIAL / N/A, then one verdict: READY, READY WITH FIXES, or NOT READY. Replies in your language. Technical audit, not legal advice.</td>
    </tr>
    <tr>
      <td><a href="plugins/repo-doctor"><b>repo-doctor</b></a></td>
      <td><code>/repo-doctor</code></td>
      <td>Read-only health scan of a JS/TS project: env and config, MongoDB/Mongoose, dead code, dependencies, frontend-backend contract, runtime leftovers. 50 numbered checks with <code>file:line</code> evidence, then one verdict: HEALTHY, NEEDS CLEANUP, or AT RISK. Replies in your language.</td>
    </tr>
    <tr>
      <td><a href="plugins/startkit"><b>startkit</b></a></td>
      <td><code>/startkit</code></td>
      <td>The conductor. Type it once at the start of a project: it learns the project, writes <code>.startkit/PROJECT.md</code> (a short map so agents stop re-reading the repo) and <code>.startkit/SESSION.md</code> (a log for short sessions), then calls your other skills one at a time, only when relevant, deciding the next step from each result and asking only when it truly cannot decide.</td>
    </tr>
  </tbody>
</table>

### Which one when

| Your situation | Run |
|---|---|
| "I have an idea. Should I build it?" or "Should I keep going?" | `/project-audit` |
| "My code is written. What breaks at deploy, what is unused?" | `/repo-doctor` |
| "The site is ready. Can I launch it legally?" | `/legal-check` |

Or type `/startkit` once and let it choose, one skill at a time, each based on the previous result. A typical order for a finished web project: `/repo-doctor` (fix the code), then `/legal-check` (fix the paperwork), then `/project-audit` (decide what to do next). Each one works fully on its own.

More skills will be added over time. See [Adding a skill](#adding-a-skill).

## Install

### Claude Code: clean slash commands (recommended)

Install one skill, or all of them, with one command:

```bash
git clone --depth 1 https://github.com/maxmutov-nuriddin/claude-kit /tmp/claude-kit \
  && mkdir -p ~/.claude/skills \
  && rm -rf ~/.claude/skills/project-audit ~/.claude/skills/legal-check ~/.claude/skills/repo-doctor \
  && cp -R /tmp/claude-kit/plugins/project-audit/skills/project-audit \
           /tmp/claude-kit/plugins/legal-check/skills/legal-check \
           /tmp/claude-kit/plugins/repo-doctor/skills/repo-doctor \
           /tmp/claude-kit/plugins/startkit/skills/startkit \
           ~/.claude/skills/ \
  && rm -rf /tmp/claude-kit
```

(Only want some? Keep just those folders in the `cp` line.)

Restart Claude Code, then run:

```
/project-audit I have an idea: a Telegram bot that reminds freelancers to invoice clients.
/legal-check https://your-site.com
/repo-doctor
/startkit
```

or just describe what you need in any language, and Claude will pick the skill automatically:

- "Audit my project: ..."
- "I have a startup idea, is it worth building?"
- "I finished my app. Is it worth continuing or launching?"
- "Is my website legal to launch? Check privacy, cookies and consent."
- "What does my site miss: privacy policy, offer, licenses?"
- "Scan my project for problems. What is unused? Is my .env.example complete?"
- "Why does it work locally but not on Render?"

To update, run the same command again. It removes the old copy of these three skills first, so files deleted upstream do not linger. (Only want some? Remove the matching names from the `rm` line too.)

### Claude Code: plugin marketplace (auto-updates)

```
/plugin marketplace add maxmutov-nuriddin/claude-kit
/plugin install project-audit@claude-kit
/plugin install legal-check@claude-kit
/plugin install repo-doctor@claude-kit
/plugin install startkit@claude-kit
```

Plugin skills carry a namespace (`repo-doctor:repo-doctor`). For short commands like `/repo-doctor`, use the copy install above.

### Let your AI agent install it

Paste this into any agent that can run shell commands and write files:

> Install the Agent Skill from https://github.com/maxmutov-nuriddin/claude-kit by following INSTALL.md in that repository.

Chat-only assistants cannot write to your computer; use the manual steps below.

### Other agents (manual)

Skills in this repo follow the open Agent Skills format: a folder with a `SKILL.md` file plus optional `references/`. For any compatible agent, copy `plugins/<skill>/skills/<skill>` (for example `plugins/legal-check/skills/legal-check`) into that agent's skills directory (see its documentation for the exact location).

## Compatible agents

The Agent Skills format was created by Anthropic and released as an open standard. The agents below are listed as supporting it in the [official Client Showcase](https://agentskills.io/clients).

| Category | Agents |
|---|---|
| **Anthropic** | [Claude Code](https://claude.ai/code), [Claude](https://claude.ai/) |
| **OpenAI** | [ChatGPT & Codex](https://chatgpt.com/codex/) |
| **Google** | [Gemini CLI](https://geminicli.com), [Google AI Edge Gallery](https://github.com/google-ai-edge/gallery) |
| **GitHub / Microsoft** | [GitHub Copilot](https://github.com/), [VS Code](https://code.visualstudio.com/) |
| **IDEs and editors** | [Cursor](https://cursor.com/), [Junie (JetBrains)](https://junie.jetbrains.com/), [Kiro](https://kiro.dev/), [TRAE](https://trae.ai/), [Roo Code](https://roocode.com), [Tabnine](https://www.tabnine.com/), [Qodo](https://www.qodo.ai/) |
| **CLI and terminal agents** | [OpenCode](https://opencode.ai/), [Goose](https://block.github.io/goose/), [Amp](https://ampcode.com/), [Mistral AI Vibe](https://github.com/mistralai/mistral-vibe), [Autohand Code CLI](https://autohand.ai/), [Command Code](https://commandcode.ai/), [VT Code](https://github.com/vinhnx/vtcode), [Factory](https://factory.ai/) |
| **Agent platforms** | [OpenHands](https://openhands.dev/), [Letta](https://www.letta.com/), [Hermes Agent](https://hermes-agent.nousresearch.com/), [OpenClaw](https://openclaw.ai/), [fast-agent](https://fast-agent.ai/), [Spring AI](https://docs.spring.io/spring-ai/reference), [Ona](https://ona.com), [Emdash](https://emdash.sh) |
| **Data and enterprise** | [Databricks Genie Code](https://databricks.com/), [Snowflake Cortex Code](https://docs.snowflake.com/en/user-guide/cortex-code/cortex-code), [Pulumi Neo](https://www.pulumi.com/product/neo/) |
| **More** | [Firebender](https://firebender.com/), [Mux](https://mux.coder.com/), [Piebald](https://piebald.ai), [Laravel Boost](https://github.com/laravel/boost), [Workshop](https://workshop.ai/), [Superconductor](https://superconductor.com/), [Deep Code](https://deepcode.vegamo.cn/en), and others |

> **Note:** the install commands above are tested on Claude Code only. On other agents, copy the skill folder manually. The full, current list of supported agents is in the [Client Showcase](https://agentskills.io/clients).

## Language

Every skill writes its report in the language you write in (Uzbek, English, Russian, and so on). Labels such as verdicts and evidence tags stay in English with a translation on first use, so reports stay comparable across languages.

## project-audit

*Is this idea or project worth my time?*

**How it works**

1. Detects the stage (raw idea, in progress, finished product) and adjusts what it checks.
2. Writes 10 WHY questions specific to your project, never a generic checklist.
3. Answers each one directly with evidence, risk and confidence. "It depends" is not allowed.
4. Labels every claim FACT, ANALYSIS, ASSUMPTION or UNKNOWN. It never invents users, revenue or market data.
5. Researches competitors when web search is available, then delivers one verdict.

**What you get**

| Part | Contents |
|---|---|
| 10-WHY table | Question, direct answer, evidence, risk, confidence |
| Health scores and top problems | Scored dimensions, ranked fixes |
| Business reality | Competitors, who pays, cost to reach them, opportunity cost |
| Final decision | `CONTINUE` / `CHANGE DIRECTION` / `PROCEED WITH CONDITIONS` / `STOP` |
| Action plan | Specific next steps, plus a 10-question YES/NO reality check |

**Try it:** `/project-audit I have an idea: a Telegram bot that reminds freelancers to invoice clients.`
Examples: [idea, English](examples/sample-report-en.md), [idea, Russian](examples/sample-report-ru.md), [finished product](examples/sample-report-finished-en.md).

**Why it is different:** most AI feedback is encouraging by default. This one must commit to answers, refuse to hide behind missing data, and choose exactly one verdict.

## legal-check

*Is my website safe to launch?*

**How it works**

1. Learns the project first: forms, routes, scripts, policies, styles. It states what it could and could not reach and never judges a site from one page.
2. Picks what applies. A site with no forms and no trackers gets no consent-banner demand; skipped checks are listed as `N/A` with the reason.
3. Runs a numbered master list of 75 checks (A1 to I5). Every check gets its own row and one result: `HAS`, `MISSING`, `PARTIAL`, `N/A` or `NOT SEEN`, with evidence (`file:line` or URL) and the exact fix.
4. Compares documents to code: a policy that names services the code does not use, or omits ones it does, is reported.
5. Delivers one verdict. It is read-only, never prints secrets, and is a technical audit, not legal advice.

**What you get**

| Part | Contents |
|---|---|
| Full checklist | 75 rows in 9 groups: consent, privacy policy, cookies, terms and seller details, licenses, reviews and claims, other risks, accessibility, dark patterns |
| Tally | "75 checks: 16 HAS, 7 MISSING, 18 PARTIAL..." with every MISSING and PARTIAL ID listed |
| Findings and fix plan | Problem, evidence, why it matters, fix, how to confirm, ordered now / next / later |
| Final decision | `READY` / `READY WITH FIXES` / `NOT READY`, the first 3 fixes, a YES/NO on launching |

**Try it:** `/legal-check https://your-site.com` (or run `/legal-check` inside a project folder to read its code).

**Why it is different:** it is not a generic compliance checklist. It decides which checks apply to your project, tests documents against real code, and answers every check with a clear call instead of "consult a lawyer".

## repo-doctor

*Is my code clean and ready to deploy?*

**How it works**

1. Learns the project first: apps, stack, entry points, hosting. It states what it scanned and scans one app at a time.
2. Picks what applies. No MongoDB means the database group is `N/A`; no frontend means the contract group is `N/A`. Every skipped check says why.
3. Runs a numbered master list of 50 checks (A1 to F7). Every check gets its own row and one result: `PASS`, `FAIL`, `PARTIAL`, `N/A` or `NOT SEEN`, with `file:line` evidence and the exact fix.
4. Uses the project's own tools (knip, depcheck, madge) if present. It never installs or downloads anything without asking.
5. Delivers one verdict. It is read-only; fixes happen only on request, and removals only after you confirm the exact list. It never prints secret values.

**What you get**

| Part | Contents |
|---|---|
| Full checklist | 50 rows in 6 groups: env and config, MongoDB/Mongoose, dead code, dependencies and build, frontend-backend contract, runtime hygiene |
| Tally | "50 checks: 12 PASS, 24 FAIL, 14 PARTIAL..." with every FAIL and PARTIAL ID listed |
| Hosting variable table | Names of the variables to set on Render, Netlify or Vercel (never values) |
| Safe cleanup list | Files, exports and packages to remove, each with how to double-check first |
| Final decision | `HEALTHY` / `NEEDS CLEANUP` / `AT RISK`, the first 3 fixes, and "will it deploy as is?" |

**Try it:** `/repo-doctor` inside your project folder. Example: [sample report](examples/sample-report-repo-doctor-en.md) (fictional MERN app).

**Why it is different:** it does not lint or audit packages for CVEs. It finds the problems you meet at deploy time: a missing env name, an unindexed query, a route the frontend calls with the wrong method, code nobody uses. Security and legal risks go to `/legal-check`.

## startkit

*Who runs the other skills, and when?*

**How it works**

1. Type `/startkit` once at the start of a project. It learns the project cheaply (manifest, top folders, entry points, env variable names only) and lists the skills you have installed.
2. Without further questions (typing `/startkit` is your permission), it creates two short files: `.startkit/PROJECT.md` (a map: stack, structure, routes, models, decisions) and `.startkit/SESSION.md` (what was done and what is next, per work session). Agents read these instead of re-scanning the repo, which saves tokens.
3. It adds a short note to `CLAUDE.md` / `AGENTS.md` and `.startkit/` to `.gitignore`. In Claude Code it also turns on two small hooks in `.claude/settings.local.json`. They only print text for the agent; they write nothing and use no network. The prompt hook reads your message, matches it by keywords (payment/auth/secrets, deploy/host names, idea, new feature) and, if it matches and the skill is in the map's "Installed skills" table, tells the agent which skill to invoke first. The stop hook asks for a map refresh after files changed. That is what makes it automatic: you install the skill like any other, type `/startkit` once, and never again. On other agents only the note is added, which works but is not guaranteed.
4. From then on, plain questions and explanations ("Express nima?") are not routed: the agent just answers. Requests that change something or ask for a release decision are routed.
5. If yes, it runs **one** skill, reads the result, and decides the next step itself (up to 3 read-only skills per request, one after another). You get one combined report. It asks only when the next step changes code, when a choice is yours (not the project's), or when a fact is missing.

**Commands:** `/startkit` is the only one you need. `/startkit lite` (lowest token use) and `/startkit full` (complete checks) are optional. `/startkit stop` turns it off: only that exact form stops it, and anything else after `/startkit` (even a question that contains the word stop) is treated as a normal request. Stopping removes the hooks and the `CLAUDE.md` note and keeps your map and log; a plain `/startkit` turns it back on.

**What was tested (Claude Code, `claude -p`, one run each):** "I added a payment route that takes card data, check it" invoked `security-review`; "I want to deploy to Render.com, is it ready?" invoked `repo-doctor`, then `deploy-checklist-web`; "Express nima?" invoked no skill. With the older reminder-only hook the same two requests invoked no skill. Not tested: other phrasings, other languages beyond Uzbek, other agents. Keyword routing can miss a request worded differently or route a borderline one; the agent can still pick a skill on its own from the `CLAUDE.md` note.

**What it never does:** run skills in parallel, change code or delete files without asking, start a fix on its own, store secret values, or claim to watch your project in the background by itself. Automatic reminders come from the two hooks it adds in Claude Code, or from the `CLAUDE.md` note on other agents (best effort).

**Why it is different:** it spends tokens only where a skill changes the outcome, keeps results short, and remembers the project between short sessions.

## Repository structure

```
claude-kit/
├── .claude-plugin/marketplace.json   # Marketplace listing for all skills
├── plugins/
│   ├── project-audit/
│   │   ├── .claude-plugin/plugin.json
│   │   └── skills/project-audit/
│   │       ├── SKILL.md              # Core instructions
│   │       └── references/           # Analysis and decision rules
│   ├── legal-check/
│   │   ├── .claude-plugin/plugin.json
│   │   └── skills/legal-check/
│   │       ├── SKILL.md              # Core instructions
│   │       └── references/checks.md  # The 75-check master list
│   ├── repo-doctor/
│   │   ├── .claude-plugin/plugin.json
│   │   └── skills/repo-doctor/
│   │       ├── SKILL.md              # Core instructions
│   │       └── references/           # checks.md (50 checks), scan-recipes.md
│   └── startkit/
│       ├── .claude-plugin/plugin.json
│       └── skills/startkit/
│           ├── SKILL.md              # Core instructions
│           └── references/           # templates.md (the two files), routing.md
├── examples/                         # Sample reports
├── evals/scenarios.md                # Test scenarios and pass criteria for each skill
├── CHANGELOG.md
├── LICENSE
└── README.md
```

## Adding a skill

1. Create `plugins/<skill-name>/` with a `.claude-plugin/plugin.json` and `skills/<skill-name>/SKILL.md`.
2. Add it to the `plugins` array in `.claude-plugin/marketplace.json`.
3. Add a row to the Skills table above, a section below, and the skill to the table in `INSTALL.md`.

## Contributing

Issues and pull requests are welcome. For a new skill or a major change, please open an issue first to discuss it.

## Author

Built by [Nuriddin Maxmutov](https://github.com/maxmutov-nuriddin), Full-Stack Developer based in Tashkent. Website: [mvnuriddin.uz](https://mvnuriddin.uz).

## License

[MIT](LICENSE)
