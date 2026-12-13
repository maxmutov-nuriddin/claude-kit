# claude-kit

A growing kit of practical skills for [Claude](https://claude.com/claude-code). Each skill is a separate plugin: install only what you need.

## Skills

### [project-audit](plugins/project-audit)

Skeptical, evidence-led audit of any project or idea at any stage (raw idea, work in progress, or finished product), using the 10-WHY method. Generates 10 project-specific WHY questions, answers them, scores project health, and ends with one decisive verdict: **CONTINUE / CHANGE DIRECTION / PROCEED WITH CONDITIONS / STOP**. The report comes out **in your language**.

## Install (Claude Code)

```
/plugin marketplace add maxmutov-nuriddin/claude-kit
/plugin install project-audit@claude-kit
```

Run it with `/project-audit` (or `/project-audit:project-audit`), or just ask in any language:

- "Audit my project: ..."
- "I have a startup idea, is it worth building?"
- "I finished my app. Review it before I launch."
- "Should I continue this project?"
- "Loyihamni tekshirib ber: ..." / "Проверь мой проект: ..."

See real outputs: [English](examples/sample-report-en.md) and [Russian](examples/sample-report-ru.md) (same skill, the report follows your language).

## Install manually (Claude.ai or other)

Zip the folder `plugins/project-audit/skills/project-audit` and upload it as a skill, or copy it to `~/.claude/skills/project-audit/`.

## Why project-audit?

Most AI feedback is encouraging by default. This skill is the opposite: it must answer every question directly (no "it depends" or "validate first"), separates FACT / ANALYSIS / ASSUMPTION / UNKNOWN, refuses to invent data, and has to pick exactly one verdict.

## Author

[Nuriddin Maxmutov](https://github.com/maxmutov-nuriddin) ([mvnuriddin.uz](https://mvnuriddin.uz)). MIT license.

## Adding more skills

Each new skill lives in `plugins/<name>/` and is listed in `.claude-plugin/marketplace.json`.
