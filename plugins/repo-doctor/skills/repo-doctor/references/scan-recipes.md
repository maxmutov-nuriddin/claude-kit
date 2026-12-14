# Scan recipes (read-only ways to collect evidence)

Prefer the project's own tools if they are already present (knip, depcheck, madge, ts-prune, an existing lint config). **Never install packages or run `npx` downloads without asking the user first.** If no tool is available, use the greps below and say in the report that dead-code results are by manual tracing (so C2-C6 are `PARTIAL` at most unless entry points and dynamic imports are fully traced).

Scan one app at a time (frontend, backend, admin, ...). Skip `node_modules`, `dist`, `build`, `.next`, `coverage`. Prefer `rg`; fall back to `grep -rn`.

## Learn the project
- Folders with their own `package.json`: each is an app. Read `scripts`, `engines`, `main`, `type`, dependencies.
- Hosting hints: `render.yaml`, `netlify.toml`, `vercel.json`, `Dockerfile`, `Procfile`, `.github/workflows`.
- Entry points: backend `main`/`start` script file, `server.js`/`app.js`/`index.js`; frontend `index.html` + `src/main.*`; router files mounted via `app.use(`.

## A. Environment
- Reads: `rg -n "process\.env\.[A-Z0-9_]+|import\.meta\.env\.[A-Z0-9_]+"` (also `process.env[` for dynamic access: report as NOT fully inventoried).
- Declared: read `.env.example`, `.env.sample`, `.env.template` by NAME only. For a real `.env` list names only (`cut -d= -f1`); never print values.
- Public prefix: Vite `VITE_`, CRA `REACT_APP_`, Next `NEXT_PUBLIC_`. A frontend read of any other name = A5 FAIL.
- Hardcoded URLs: `rg -n "localhost|127\.0\.0\.1|:\d{4}\b"` in non-test source; ignore comments and dev-only branches.
- Git: `git ls-files | rg "(^|/)\.env"` must be empty except `.env.example`; `git check-ignore -v .env`.
- Startup validation: look for a config module, zod/envalid/joi schema, or `if (!process.env.X) throw`.

## B. MongoDB / Mongoose
- Models: `rg -n "mongoose\.(model|Schema)|new Schema\("`; read each schema (types, refs, index, unique, required, enum, timestamps).
- Indexes: `rg -n "\.index\(|index: true|unique: true"`.
- Queries: `rg -n "\.(find|findOne|findById|countDocuments|aggregate|populate|sort)\("`; map each to its filter/sort fields and compare with indexes.
- N+1: queries inside `for`, `forEach`, `map`, `reduce` (`await` in a loop).
- Pagination: list handlers using `.find(` without `.limit(`.
- Lean: `rg -n "\.lean\(\)"` vs list queries.
- Unbounded arrays: schema fields typed as arrays of subdocuments or `$push` without `$slice`.
- Connection: single `mongoose.connect(` at startup; `connect(` inside a handler = FAIL.
- Delete: `deleteOne|findByIdAndDelete|remove(` and whether referencing models are touched.
- Deprecated: `useNewUrlParser`, `useUnifiedTopology`, `useCreateIndex`, `findOneAndUpdate` without options in Mongoose 6+, `.remove()`, `strictQuery` warnings.
- Migrations: folders named `migrations`, `scripts`, `seed`.

## C. Dead code
- With knip/depcheck/madge present: run them in read-only mode and quote the output.
- Manual: build the import graph from the entry points (`import ... from`, `require(`, `import(`); a file with no inbound edge and not an entry is a candidate.
- Before listing anything as removable, rule out: dynamic imports, string-built requires, lazy routes (`React.lazy`, `loadable`), framework conventions (Next `pages/`, `app/`), scripts run from `package.json`, config files, tests, storybook.
- Exports: `export const|function|default` names that appear nowhere else (`rg -n "\bName\b"`).
- Routes/pages: compare route table (react-router `path=`) with page files; compare `app.use(` mounts with router files.
- Assets: list `public/` and `src/assets`, then search each file name in source, CSS and HTML.
- Commented-out blocks: runs of 10+ consecutive lines starting with `//` or inside `/* */` containing code tokens (`;`, `{`, `=>`).
- Duplicates: look for several `utils/`, `helpers/`, `api/` files with similar names (`formatDate`, `request`, `http`).

## D. Dependencies
- Unused: every name in `dependencies`/`devDependencies` searched in source, configs and scripts (build tools used only by config are not unused).
- Missing: every bare import specifier in source not found in `package.json`.
- Duplicates: look for known pairs (moment/dayjs/date-fns, axios/node-fetch/got/ky, redux/zustand/mobx, MUI/antd/chakra, lodash/underscore).
- Deprecated/old: read `package.json` versions and lockfile metadata (`deprecated` fields appear in `package-lock.json`); report only.
- Lockfiles: exactly one of `package-lock.json`, `yarn.lock`, `pnpm-lock.yaml`, `bun.lockb` per app; compare dependency names in lockfile root with `package.json`.
- Node: `engines.node`, `.nvmrc`, hosting config `NODE_VERSION`.
- Scripts: `start` must not be `nodemon`; `dist`, `build` in `.gitignore`.

## E. Frontend <-> backend
- Frontend calls: `rg -n "(fetch|axios(\.\w+)?|api\.\w+)\(" ` plus wrappers; collect method + path (resolve the base URL constant).
- Backend routes: `rg -n "(router|app)\.(get|post|put|patch|delete|use)\("`; resolve mount prefixes from `app.use('/api/...', router)`.
- Compare the two sets (method + normalized path). Mismatch in method, prefix or param name = E1 FAIL.
- Base URL: one constant or env (`VITE_API_URL`); several literals = E3 FAIL.
- CORS: `rg -n "cors\("` and the origin option; compare with the hosting/domain hints found in the repo.
- Error shape: look at the error middleware and the frontend `catch`/interceptor.

## F. Runtime hygiene
- 404/error handlers: last `app.use` with 4 args `(err, req, res, next)`; a catch-all `app.use((req,res)=>404)`.
- Async errors: `async (req, res` handlers without try/catch, without `asyncHandler`/`express-async-errors`, and Express < 5.
- Health: `rg -n "/health|/healthz|/ping"`.
- Leftovers: `rg -c "console\.(log|debug)|debugger"` per file (count, top 5 files); test-like data: `test@`, `example.com`, `12345`, `lorem`.
- TODO: `rg -n "TODO|FIXME|HACK|XXX"`.
- Heavy files: `find . -type f -size +500k -not -path "*/node_modules/*" -not -path "*/.git/*"`; tracked ones: `git ls-files -z | xargs -0 du -k | sort -rn | head`.
- Upload/temp: `uploads/`, `tmp/` in `.gitignore`; `express.static` pointing at a repo folder.
