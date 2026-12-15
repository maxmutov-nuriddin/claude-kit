# Install instructions for AI agents

This file is for an AI coding agent that was given the link to this repository and asked to install a skill. If you are a human, see [README.md](README.md).

## Available skills

| Skill | Folder to copy | Command |
|---|---|---|
| `project-audit` | `plugins/project-audit/skills/project-audit` | `/project-audit` |
| `legal-check` | `plugins/legal-check/skills/legal-check` | `/legal-check` |
| `repo-doctor` | `plugins/repo-doctor/skills/repo-doctor` | `/repo-doctor` |
| `startkit` | `plugins/startkit/skills/startkit` | `/startkit` |

Install the skill(s) the user asked for. If they did not name one, install all of them.

## Install steps (for each requested skill)

1. Clone the repository to a temporary location:
   `git clone --depth 1 https://github.com/maxmutov-nuriddin/claude-kit <temp-dir>`
2. Copy the skill folder from the table above into **your own user-level skills directory**, so the result is `<skills-dir>/<skill>/SKILL.md`. If that skill is already installed, delete only that skill's old folder first, then copy, so files removed upstream do not linger.
   - Claude Code: `~/.claude/skills/`
   - Other agents: find the skills directory in your own documentation. Do not guess.
3. Delete only the temporary clone you created.
4. Tell the user to restart the agent, then confirm that each installed skill is available (in Claude Code: `/project-audit`, `/legal-check`, `/repo-doctor`, `/startkit`).

## Rules

- Copy the whole folder, including `references/`.
- Do not modify any other files in the user's skills directory.
- If you cannot write to a skills directory (for example, you are a chat-only assistant), tell the user to install it from a terminal with the command in README.md.
