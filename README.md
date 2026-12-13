# claude-kit

A growing kit of practical skills for [Claude](https://claude.com/claude-code). Each skill is a separate plugin: install only what you need.

## Skills

| Skill | What it does |
|---|---|
| [`ten-whys`](plugins/ten-whys) | Skeptical, evidence-led audit of any project or idea. Generates 10 project-specific WHY questions, answers them, scores project health, and ends with one decisive verdict: **CONTINUE / CHANGE DIRECTION / PROCEED WITH CONDITIONS / STOP**. The report comes out **in your language**. |

## Install (Claude Code)

```
/plugin marketplace add maxmutov-nuriddin/claude-kit
/plugin install ten-whys@claude-kit
```

Then just ask, in any language:

- "Audit my project: ..."
- "Should I continue this startup idea?"
- "Loyihamni tekshirib ber: ..." / "Проверь мой проект: ..."

See a real output: [examples/sample-report-ru.md](examples/sample-report-ru.md) (Russian input, Russian report).

## Install manually (Claude.ai or other)

Zip the folder `plugins/ten-whys/skills/ten-whys` and upload it as a skill, or copy it to `~/.claude/skills/ten-whys/`.

## Why ten-whys?

Most AI feedback is encouraging by default. This skill is the opposite: it must answer every question directly (no "it depends" or "validate first"), separates FACT / ANALYSIS / ASSUMPTION / UNKNOWN, refuses to invent data, and has to pick exactly one verdict.

## Author

[Nuriddin Maxmutov](https://github.com/maxmutov-nuriddin) ([mvnuriddin.uz](https://mvnuriddin.uz)). MIT license.

## Adding more skills

Each new skill lives in `plugins/<name>/` and is listed in `.claude-plugin/marketplace.json`.

---

# O'zbekcha qisqacha

`claude-kit`: Claude uchun amaliy skill'lar to'plami. Birinchi skill **`ten-whys`**: loyiha yoki g'oyani 10 ta WHY savol orqali ayamay tekshiradi va bitta aniq qaror beradi (CONTINUE / CHANGE DIRECTION / PROCEED WITH CONDITIONS / STOP). Hisobot siz yozgan tilda chiqadi.

O'rnatish:
```
/plugin marketplace add maxmutov-nuriddin/claude-kit
/plugin install ten-whys@claude-kit
```

Muallif: [Nuriddin Maxmutov](https://github.com/maxmutov-nuriddin). MIT litsenziya.
