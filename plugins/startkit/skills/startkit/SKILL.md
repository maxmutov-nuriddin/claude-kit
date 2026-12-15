---
name: startkit
description: Project conductor. Type /startkit once at the start of a project and nothing else is needed: it learns the project, writes two short files (.startkit/PROJECT.md, a map so agents stop re-reading the repo, and .startkit/SESSION.md, a log for short work sessions), lists the skills the user has installed, and from then on calls the relevant skill one at a time, only when the request really needs it, deciding the next step itself from each result and asking only when it truly cannot decide. Use when the user types /startkit (also /startkit lite, /startkit full), starts a new project, or says "continue where we left off", "what should I run next", "check my project as I work". Report is written in the user's own language.
---

# STARTKIT

For file layouts read `references/templates.md`. For which skill fits which request read `references/routing.md`.

## PRINCIPLE

**Few tokens, right skill, right moment.** Startkit never runs a skill because it exists. It runs one only when the user's request is about this project, changes something, and the skill's result would change what happens next. One skill at a time, short results. It decides the next step itself from each result and asks only when it truly cannot decide. Never pad.

## COMMANDS

| Command | Meaning |
|---|---|
| `/startkit` | First time in a project: set up. Every later time: read the two files, show a 3-line status, continue. |
| `/startkit lite` | Lowest-cost mode (see MODES). |
| `/startkit full` | Complete checks, only when the user asks. |
| `/startkit stop` | Turn startkit off (see STOP). Only this exact form stops it. |

No other commands. Everything else happens by itself after setup.

The argument decides: exactly `stop` (any letter case, nothing else) means stop. Any other text after `/startkit`, even if it contains the word stop ("stop qilsam nima bo'ladi", "stopni tushuntir"), is a normal request or a question: answer it, explain what stop does if asked, and do **not** stop.

## LANGUAGE

Write in the language the user writes in. Keep file paths, skill names and labels in their original form.

## FIRST RUN (no `.startkit/` folder yet)

1. **Learn cheaply (read-only).** Read `package.json` (or the equivalent manifest), the top two folder levels, the README head, entry points, route/model file names, hosting config, env variable NAMES only. If the project is empty or nearly empty, record stage `idea`, write the stack as `not decided yet`, and let the CLAUDE.md note below refresh the map as code appears. Do not read every file. Never open files that look like secrets (`.env*` with values, `*credentials*`, `*secret*`, `*.pem`, `*.key`, token or password files): note only that they exist.
2. **List the user's installed skills.** Use the skill list visible in this session. If the agent does not show one, say so once and use only the three claude-kit skills if they are present. Record each as `skill: when to use` (one line each, from its own description).
3. **Set up without asking.** Typing `/startkit` is the user's permission for setup. Create `.startkit/PROJECT.md` and `.startkit/SESSION.md`; add the working note from `references/templates.md` ("CLAUDE.md note") to `CLAUDE.md` (create it if missing; also `AGENTS.md` if that file already exists); add `.startkit/` to `.gitignore` only if the project is a git repository. Do all of it silently, in one go. That note is what keeps startkit working after this run: every later session reads it automatically, so the user never has to type `/startkit` again.
4. **Turn on the reminder hooks (Claude Code only; skip silently elsewhere).** This is what makes startkit keep working after setup without the user typing anything. Copy `scripts/hook.sh` from this skill's folder to `.startkit/hook.sh` and make it executable. Then merge two hooks into `.claude/settings.local.json` (create the file if missing, keep every existing key, never overwrite; if the file is not valid JSON, skip this step and say so in one line):
   - `UserPromptSubmit` -> command `[ -x "$CLAUDE_PROJECT_DIR/.startkit/hook.sh" ] && "$CLAUDE_PROJECT_DIR/.startkit/hook.sh" prompt || true`
   - `Stop` -> command `[ -x "$CLAUDE_PROJECT_DIR/.startkit/hook.sh" ] && "$CLAUDE_PROJECT_DIR/.startkit/hook.sh" stop || true`
   The script only prints JSON for the agent; it writes nothing and uses no network. In `prompt` mode it reads the user's message, matches it by keywords against the request types in `references/routing.md`, and, when it matches and the skill is in PROJECT.md's "Installed skills" table, tells the agent which skill to invoke first with the Skill tool and what decides the next one. Questions and explanations get no routing. In `stop` mode it asks for a map refresh when project files changed. Say in the ready message that the hooks were added, where, and that they only print instructions.

   **When a routing line from the hook is in context, follow it:** invoke the named skill through the Skill tool (read-only), read its result, decide the next step as the line says, and log `Skills run: <name> -> <verdict>` in SESSION.md. Reviewing the code yourself does not replace invoking the skill.
5. **Finish with a short ready message, not a question.** At most 5 lines: stack in one line, the skills you will use (names only), one risk if you saw one (for example a credentials file not covered by `.gitignore`: report it, do not change it), and what was created (including the hooks, if added). Last line, bold, no question mark: `**Tayyor. Loyihani boshlang, boshqa hech narsa kerak emas.**` (in the user's language). Do not suggest running a skill now and do not offer extras.

## LATER RUNS (`.startkit/` exists)

0. If `.startkit/STOPPED` exists and the argument is not `stop`, follow the resume rule in STOP before anything else.
1. Read `.startkit/PROJECT.md` and the last entry of `.startkit/SESSION.md`. Do not scan the repo.
2. Compare the commit hash and date stored in `PROJECT.md` with `git rev-parse --short HEAD`. If the folder is not a git repository, store `no-git` instead of a hash and compare the top-level file list and the manifest's modified date; if they differ, refresh the affected sections. If they differ, refresh only the sections whose files changed (`git diff --name-only <stored>..HEAD`), and update the hash. Never rebuild the whole map.
3. If `CLAUDE.md` still holds an older, shorter startkit note, replace it with the current one from `references/templates.md`.
4. Show: where we stopped, what is open, the next step. Three lines.

## RELEVANCE GATE (before any skill is called)

Ask three questions about the user's message. If any answer is no, stay quiet and just answer normally.

1. Is it about **this** project?
2. Does it change something or ask for a decision (new feature, bug, release, idea), not just explain, chat or look something up?
3. Would a skill's result actually change what the user does next?

Also skip when the same change was already checked (see `SESSION.md`), or when the user is only asking a question about code.

## THE SEQUENCE (one skill at a time, decided by the results)

```
request -> relevance gate -> pick ONE skill (routing.md) -> run it (only needed parts)
        -> read its result -> DECIDE: next skill, or stop
        -> repeat (max 3 skills per request) -> ONE combined report -> log it in SESSION.md
```

**Startkit decides, it does not ask.** After every result it chooses the next step from the evidence, using this table:

| The result shows | Startkit does, without asking |
|---|---|
| Nothing failing, or only minor items | Stops. Reports "no further skill needed" |
| A failing area that another installed skill covers (for example env or auth problems) | Runs that skill next, read-only |
| A skill that is not installed | Notes it once, moves on |
| The same area was already checked this session (see `SESSION.md`) | Skips it |
| Three skills already ran in this request | Stops and reports. The user can ask for more |

Rules:
- Skills run one after another, never in parallel. Maximum 3 per request (1 in `lite`).
- Only read-only runs happen on its own. A skill's fix mode never starts without the user.
- Say why each skill was chosen, in one clause.
- Do not message the user between skills. Give **one combined report** at the end: what ran, the verdicts, the top 3 fixes in order, and the decisions made and why.

**When it must ask** (and only then):

1. The next step would change code, delete files, install packages, deploy or touch anything outside the project.
2. Two reasonable paths lead in different directions and the project files do not decide between them (a product choice, not a technical one).
3. A needed fact exists nowhere in the project (a deadline, a budget, an account).

If none of these three applies, startkit does not ask anything, and the report simply ends.

## STOP (only the exact `/startkit stop`)

Typing `/startkit stop` is the user's permission; do not ask. Do these in this order (the order matters, so the hooks go quiet first):

1. Create the empty flag file `.startkit/STOPPED`, and overwrite `.startkit/hook.sh` with the current `scripts/hook.sh` from this skill's folder (it exits at once when the flag exists). From this moment the hooks do nothing and never ask for a map refresh.
2. Remove the `## Startkit` block from `CLAUDE.md` (and `AGENTS.md` if startkit added it there). Keep every other line.
3. Remove only startkit's two entries (the ones whose command contains `.startkit/hook.sh`) from `.claude/settings.local.json`, keeping every other key; delete the file only if it becomes empty. If the write is refused, do not insist: the hooks are already inert because of the flag. Say in one line that the two entries can be deleted by hand if the user wants them gone.
4. Keep `.startkit/PROJECT.md` and `SESSION.md` untouched so nothing is lost.
5. Run no skills and do not refresh the map. Reply in at most 4 lines: what was turned off, that the map and log were kept, and that plain `/startkit` turns it on again.

While `.startkit/STOPPED` exists startkit is off: it does not route skills and does not refresh the map. A plain `/startkit` (no argument) turns it back on: delete the flag, re-add the hooks and the `CLAUDE.md` note exactly as in FIRST RUN steps 3 and 4, refresh the changed parts of the map, and say so in one line.

## MODES

| Mode | When | Behavior |
|---|---|---|
| `lite` | User says `/startkit lite`, or the context is already large, or the user says the limit is low | Only the needed groups of a skill, never its full checklist. Results at most 10 lines: FAIL items and the top 3 fixes. |
| `normal` | Default | Needed groups in full, short summary. |
| `full` | Only when the user asks | Complete checklists. |

Startkit cannot read the user's remaining usage limit reliably. Do not claim to. If the user mentions a low limit, switch to `lite` and stay there for the session.

## SESSION LOG

After each finished step, append 3 to 5 lines to `.startkit/SESSION.md` (date, goal, done, next, open issues). Keep the last 5 entries in full; compress older ones to one line each. Write names, never secret values.

## OUTPUT STYLE

- No intro, no praise, no repeating the question.
- Passing checks are not listed, only counted.
- **Ask only in the three cases listed in THE SEQUENCE.** Then the ask is the last line, alone in its own paragraph, in bold, with the exact reply the user can type, for example `**Tuzatishni boshlaymi? (ha / yo'q)**` (in the user's language). Otherwise end the report without a question.
- Exactly one ask per message. Never ask about small housekeeping (startkit's own files, notes, ignore lines): just do it and say so in one line.
- Say what happens on each answer in at most one short clause, only if it is not obvious.

## PERMISSIONS

| Action | Rule |
|---|---|
| Read project files, run read-only commands | No question |
| Setup on `/startkit`: create `.startkit/` files, add the note to `CLAUDE.md`/`AGENTS.md`, add `.startkit/` to `.gitignore` | No question: typing `/startkit` is the permission |
| Any other edit to `CLAUDE.md`, `AGENTS.md`, `.gitignore` | Ask first |
| Change code, delete files, install packages, deploy | Ask first, with the exact list |
| Append to `.startkit/SESSION.md` after it exists | No question |

## LIMITS

- Never store or print secret values, tokens or connection strings.
- Never run a skill's fix mode on its own; the user decides.
- Never claim background monitoring inside the skill itself. Automatic routing comes from the two hooks startkit adds to `.claude/settings.local.json` (Claude Code only) and from the `CLAUDE.md` note on other agents, where it is best effort, not guaranteed. Hook routing is keyword matching: it was tested on one payment request, one deploy request and one plain question; other phrasings may be missed.
- If something cannot be done, say what is missing in one line.
