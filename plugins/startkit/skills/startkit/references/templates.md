# File templates

Keep both files short. They exist so an agent can skip re-reading the repo.

## .startkit/PROJECT.md (target: 100 to 150 lines)

```markdown
# PROJECT MAP
Updated: <date> | commit: <short hash> | written by startkit

## What it is
One or two lines: purpose, users, stage (idea / building / launched).

## Stack and hosting
Languages, frameworks, database, hosting, Node/runtime version.

## Structure
| Folder | Role | Entry point |
|---|---|---|

## Key facts
- Routes / pages (names only), models (names + key refs), scheduled jobs, external services.
- Env variable NAMES (never values).
- Conventions and decisions already made (naming, error shape, why X was chosen).

## Installed skills
| Skill | Use it when |
|---|---|
(one line each, taken from the skill's own description)

## Open risks
Short list from earlier checks (link to SESSION.md entries).
```

## .startkit/SESSION.md (last 5 entries in full)

```markdown
# SESSION LOG

## <date> (session N)
- Goal:
- Done:
- Next:
- Open:
- Skills run: <name> -> <verdict>, top items

## Older
- <date>: one line each
```

## CLAUDE.md note (exact text, add once; replace older versions)

```markdown
## Startkit (mandatory workflow)
1. FIRST: read `.startkit/PROJECT.md` and the last entry of `.startkit/SESSION.md`. Do not re-read the whole project.
2. If the request changes this project (feature, bug, release, new dependency, idea): pick the fitting skill from "Installed skills" in PROJECT.md (or the one a "Startkit routing" line names), invoke it with the Skill tool read-only, and decide the next step from its result. Max 3 skills, one at a time. Skip skills for chat and plain questions. Ask the user only before changing code, deleting files, installing packages or deploying, or when a choice is theirs.
3. LAST, before your final answer, whenever this task created or changed files, a manifest, routes, models, env names or dependencies: update the affected section of `.startkit/PROJECT.md` (and its "Updated" line) and append 3 lines to `.startkit/SESSION.md`. Never skip this step; a stale map is worse than none.
```
