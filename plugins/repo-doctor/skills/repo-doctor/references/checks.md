# The master checklist (50 checks, every ID must appear in the report)

Every check is worded so that PASS = the good state. Results: **PASS / FAIL / PARTIAL / N/A / NOT SEEN**.
A check that depends on something the project does not have is `N/A` with the reason (no MongoDB = group B is N/A; no frontend = E is N/A), never `NOT SEEN`.
Evidence for each: `file:line` (list every offender for list-type checks).

## A. Environment and config
- A1 Inventory of every env variable the code reads (process.env, import.meta.env, REACT_APP_*, VITE_*, NEXT_PUBLIC_*), with file:line
- A2 An .env.example (or equivalent) exists in each app folder
- A3 .env.example lists every variable the code reads (list each missing one)
- A4 No variable in .env.example or .env that the code never reads (list each)
- A5 Frontend reads only variables with the bundler's public prefix; no server-only name (DB URI, JWT secret) is referenced in frontend code
- A6 Required variables are validated at startup (fail fast) or have a safe default; no silent undefined
- A7 No hardcoded localhost / 127.0.0.1 URLs, ports or API base URLs in code that ships to production
- A8 Server port comes from process.env.PORT
- A9 .env* files are in .gitignore and not tracked by git (names only; leaked values are legal-check G1)
- A10 Dev/prod differences are explicit (NODE_ENV branches, URLs), and the report outputs a table of variable NAMES to set on the hosting platform, never values

## B. MongoDB / Mongoose
- B1 Inventory of models, key fields, refs, and where each model is queried
- B2 Every field used to filter or sort in a frequent query has an index (list query -> missing index)
- B3 Fields that must be unique (email, phone, slug) have a unique index, and duplicate-key error 11000 is handled
- B4 No queries inside loops (find/populate inside map/forEach/for: N+1)
- B5 List endpoints are paginated (limit + skip, or cursor); no unbounded find()
- B6 Read-only list queries use .lean() and select only the needed fields
- B7 No arrays that grow without limit inside one document (messages, logs, history)
- B8 One connection created at startup and reused; connection errors handled; no connect per request
- B9 Important fields have schema validation (required, enum, min/max, trim) and timestamps
- B10 Schema changes (renamed or new required fields) have a migration or backfill script
- B11 Deleting a document handles its references (no orphans: cascade, soft delete, or a check)
- B12 No deprecated Mongoose options or methods for the installed version

## C. Dead code
- C1 Entry points identified (server start file, frontend main, routers, scripts); the basis for C2-C6
- C2 No files unreachable from any entry point
- C3 No exports that are never imported anywhere
- C4 No React components, pages or routes that are never rendered or linked
- C5 No backend routers or controllers that are never mounted
- C6 No assets in public/ or src/assets that are never referenced (images, fonts, icons)
- C7 No large commented-out code blocks (about 10+ lines)
- C8 No duplicate helpers doing the same job (two date formatters, two API wrappers)

## D. Dependencies and build
- D1 No packages in package.json that are never imported (list each)
- D2 No packages imported but missing from package.json (relying on transitive installs)
- D3 dependencies vs devDependencies placed correctly
- D4 No libraries that duplicate each other (moment + dayjs, two UI kits, two state managers, axios + another HTTP client)
- D5 No deprecated or abandoned packages, and no major versions far behind (report only; no vulnerability scan)
- D6 Exactly one lockfile per app, committed and in sync with package.json
- D7 Node version pinned (engines or .nvmrc) and matching the hosting platform
- D8 Scripts dev, build and start exist; start runs node, not nodemon; build output folder is git-ignored

## E. Frontend <-> backend contract
- E1 Every frontend API call (fetch/axios) hits an existing backend route with the same method and path
- E2 Backend routes that no frontend code calls are listed (possibly dead or external-only)
- E3 The API base URL is defined in one place, from env
- E4 CORS origins match the real frontend domains (no * with credentials, no missing production domain)
- E5 Error responses have one shape, and the frontend handles non-2xx and network errors

## F. Runtime hygiene and leftovers
- F1 Express has a 404 handler and one central error handler
- F2 Async route handlers pass errors on (try/catch, a wrapper, or Express 5); no unhandled promise rejections
- F3 A health-check endpoint exists for the hosting platform
- F4 No leftover console.log / debugger / hardcoded test data in production code (count + top files)
- F5 TODO / FIXME / HACK comments collected (file:line, short text)
- F6 No heavy files in the repo (images over 500 KB, videos, build folders, node_modules, DB dumps)
- F7 Upload and temp folders are git-ignored and not served from the repo

## Notes
- E2 and F5 are listing checks: PASS means the list was produced (even if it has entries); entries go into the findings or cleanup list, not into FAIL.
- Linked checks must agree: A3/A4 with A1, C2 with C1, E1/E2 with the same route inventory.
