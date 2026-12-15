# Routing: request type to skill (use only what is installed)

Pick ONE skill per step. Run only the parts the change touches, unless the mode is `full`.

| Request type | Skill | Parts to run (lite / normal) |
|---|---|---|
| New idea, "is it worth it", "keep going or stop" | `project-audit` | Whole skill (it is already a single verdict) |
| New feature, big change, refactor | `repo-doctor` | Groups that match the changed files: backend routes -> E, F; models -> B; env/config -> A; deps -> D; removed or moved files -> C |
| "Works locally, not on Render/Netlify/Vercel" | `repo-doctor` | A, F, D7/D8 |
| "Is it ready to deploy?" | `repo-doctor`, then `deploy-checklist-web` if installed (release checks repo-doctor does not cover), else `legal-check` | repo-doctor: A, D, E, F; then the checklist parts repo-doctor did not cover |
| New form, signup, payment, tracker, third-party service | `legal-check` | Groups A, B, C, D that the change touches |
| Security-flavored request (payment, card data, auth, passwords, tokens, secrets) | `security-review` if installed, else `legal-check` G1-G6 | Only the relevant checks |
| After launch, "what now" | `project-audit` | Whole skill |

In Claude Code, `scripts/hook.sh prompt` applies this table by keywords (security first, then deploy, idea, feature) and names the first skill in the agent's context. Keep the two in step when you change either.

## Do not call a skill when
- The message is a question, explanation, chat or lookup.
- The topic is unrelated to this project.
- The same change was already checked (see `SESSION.md`).
- The result would not change what the user does next.

## Other installed skills
If the user has other relevant skills (testing, review, deploy checklists, design), add them to `PROJECT.md` under "Installed skills" with a one-line "use it when", and route to them by that line. Show the reason each time.
