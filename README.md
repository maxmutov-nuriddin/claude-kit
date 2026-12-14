# claude-kit

[![License: MIT](https://img.shields.io/badge/license-MIT-green.svg)](LICENSE)
[![Agent Skills](https://img.shields.io/badge/format-Agent%20Skills-blue.svg)](https://agentskills.io)
[![Claude Code plugin](https://img.shields.io/badge/Claude%20Code-plugin-orange.svg)](https://claude.com/claude-code)

A growing kit of practical, open-source skills for AI coding agents. Each skill is a standalone plugin built on the open [Agent Skills](https://agentskills.io) format: install only what you need.

**Does your startup idea or side project deserve more of your time?** `project-audit` is a free, open-source skill for Claude Code (and other AI coding agents that read the Agent Skills format) that audits an idea, a project in progress, or a finished product with 10 skeptical WHY questions, then gives one decisive verdict. No flattery: it checks evidence, market demand, risks, and the next concrete step.

Keywords: project audit, startup idea validation, idea validation with AI, Claude Code skill, Claude skills, Agent Skills, SKILL.md, product audit, 10 WHY method, go/no-go decision, indie hacker, side project.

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
  </tbody>
</table>

More skills will be added over time. See [Adding a skill](#adding-a-skill).

## Install

### Claude Code: clean `/project-audit` command (recommended)

```bash
git clone --depth 1 https://github.com/maxmutov-nuriddin/claude-kit /tmp/claude-kit \
  && mkdir -p ~/.claude/skills \
  && cp -R /tmp/claude-kit/plugins/project-audit/skills/project-audit ~/.claude/skills/ \
  && rm -rf /tmp/claude-kit
```

Restart Claude Code, then run:

```
/project-audit I have an idea: a Telegram bot that reminds freelancers to invoice clients.
```

or just describe what you need in any language, and Claude will pick the skill automatically:

- "Audit my project: ..."
- "I have a startup idea, is it worth building?"
- "I finished my app. Review it before I launch."
- "Should I continue this project or stop?"

To update, run the same command again.

### Claude Code: plugin marketplace (auto-updates)

```
/plugin marketplace add maxmutov-nuriddin/claude-kit
/plugin install project-audit@claude-kit
```

Claude Code shows plugin skills with a namespace (`project-audit:project-audit`). Typing `/project-audit` still works.

### Claude.ai

Zip the folder `plugins/project-audit/skills/project-audit` and upload it as a custom skill in your Claude settings.

### Let your AI agent install it

Paste this into any agent that can run shell commands and write files:

> Install the Agent Skill from https://github.com/maxmutov-nuriddin/claude-kit by following INSTALL.md in that repository.

Chat-only assistants cannot write to your computer; use the manual steps below.

### Other agents (manual)

Skills in this repo follow the open Agent Skills format: a folder with a `SKILL.md` file plus optional `references/`. For any compatible agent, copy `plugins/project-audit/skills/project-audit` into that agent's skills directory (see its documentation for the exact location).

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

## project-audit

### How it works

1. **Detects the stage**: raw idea, in progress, or finished product, and adjusts what it checks.
2. **Writes 10 WHY questions** specific to your project (never a generic checklist), each covering a different risk.
3. **Answers every question directly**, with reasoning, evidence, risk, and a confidence percentage. "It depends" and "validate first" are not allowed.
4. **Separates evidence**: every claim is labeled FACT, ANALYSIS, ASSUMPTION, or UNKNOWN. It never invents users, revenue, or market data.
5. **Researches** competitors and market facts when web search is available, and cites sources.
6. **Delivers one verdict** from a fixed set of four, with a reality check and a concrete action plan.

### What you get

| Section | Contents |
|---|---|
| Project summary | What it is, who it is for, what stage it is at |
| Methodology | What was reviewed and what remains unverified |
| 10-WHY table | Question, direct answer, evidence, risk, confidence |
| Health scores | Scored dimensions, each justified |
| Top problems | Ranked, with the fix for each |
| Competitors | Real alternatives, including doing nothing |
| Business reality | Who pays, how much, and what it costs to reach them |
| Opportunity cost | Is this the best use of your time and money? |
| Final decision | `CONTINUE` / `CHANGE DIRECTION` / `PROCEED WITH CONDITIONS` / `STOP` |
| Reality check | 10 YES/NO questions with short reasons |
| Action plan | Specific next steps based on the decision |

### Language

The report is written in the language you write in (Uzbek, English, Russian, and so on). Decision labels and the evidence tags stay in English, with a translation on first use, so reports remain comparable across languages.

### Example outputs

- [Idea stage, English](examples/sample-report-en.md)
- [Idea stage, Russian](examples/sample-report-ru.md)
- [Finished product, English](examples/sample-report-finished-en.md)

### Why it is different

Most AI feedback is encouraging by default. This skill is built to be the opposite: it must commit to answers, refuse to hide behind missing data, and choose exactly one verdict. If the evidence is weak, the report says so plainly.

## Repository structure

```
claude-kit/
├── .claude-plugin/marketplace.json   # Marketplace listing for all skills
├── plugins/
│   └── project-audit/
│       ├── .claude-plugin/plugin.json
│       └── skills/project-audit/
│           ├── SKILL.md              # Core instructions
│           └── references/           # Analysis and decision rules
├── examples/                         # Sample reports
├── LICENSE
└── README.md
```

## Adding a skill

1. Create `plugins/<skill-name>/` with a `.claude-plugin/plugin.json` and `skills/<skill-name>/SKILL.md`.
2. Add it to the `plugins` array in `.claude-plugin/marketplace.json`.
3. Add a row to the Skills table above.

## Contributing

Issues and pull requests are welcome. For a new skill or a major change, please open an issue first to discuss it.

## Author

Built by [Nuriddin Maxmutov](https://github.com/maxmutov-nuriddin), Full-Stack Developer based in Tashkent. Website: [mvnuriddin.uz](https://mvnuriddin.uz).

## License

[MIT](LICENSE)
