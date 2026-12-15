# Changelog

## 1.1.0 (2026-12-15)

- project-audit: added a LIMITS section (read-only, no secrets, no unread sources) and a final claim re-check. Added a consistency rule for INVEST MY TIME / INVEST MY MONEY versus the final decision. Pointed technical and launch-readiness questions to repo-doctor and legal-check.
- project-audit samples: all three now include the required "Today's move" block, and the verdict lines no longer contradict the decision.
- legal-check: added an Uzbekistan jurisdiction section (verify on lex.uz, no quoting from memory), a final verification step, and clarified that every G ID is listed (N/A when it does not fit). Removed stray Uzbek words from the English checklist.
- repo-doctor: added a final verification step (re-open cited lines, recompute the tally).
- Install: the copy command now removes the old copy of each skill first, so files deleted upstream do not linger.
- Added evals/scenarios.md with test scenarios and pass criteria.

## 1.0.0

- Initial release: project-audit, legal-check (60 checks), repo-doctor (50 checks).
