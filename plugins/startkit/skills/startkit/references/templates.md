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
