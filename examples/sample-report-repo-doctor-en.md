# repo-doctor sample report (fictional MERN app)

> A sample for illustration. The app, files and numbers are invented. Produced by `/repo-doctor` on a made-up project called "ShopLite" (Express + Mongoose backend, React + Vite frontend, hosted on Render and Netlify).

## 1. Verdict box

| | |
|---|---|
| Stack | Node 18, Express 4, Mongoose 5, React 18 + Vite |
| Scope checked | `server/` and `client/` (read-only; build not run) |
| Overall state | **AT RISK** |
| Most serious finding | CORS `*` with credentials and a frontend call whose method does not exist on the backend (E4, E1) |
| First thing to do | Fix the `PATCH` vs `PUT` mismatch for order status, then restrict CORS |

## 2. Project profile

- Two apps: `server/` (Express API, Mongoose) and `client/` (Vite SPA).
- Database: MongoDB Atlas, 4 models (User, Product, Order, Review).
- Hosting: backend on Render, frontend on Netlify (from `render.yaml`, `netlify.toml`).
- Entry points: `server/server.js`, `client/src/main.jsx`, 6 routers.
- 11 environment variables read in code; `.env.example` exists for the server only.

## 3. Full checklist

### A. Environment and config

| ID | Check | Result | Evidence | Fix |
|---|---|---|---|---|
| A1 | Env variable inventory | PASS | 11 vars: `server/config/env.js:3-14`, `client/src/api.js:2` | n/a |
| A2 | `.env.example` in each app | PARTIAL | `server/.env.example` exists, `client/` has none | Add `client/.env.example` |
| A3 | `.env.example` lists every variable read | FAIL | Missing: `JWT_EXPIRES`, `CLIENT_URL` (`server/config/env.js:9,12`) | Add both names |
| A4 | No unused declared variables | FAIL | `SENDGRID_KEY`, `OLD_DB_URI` never read | Remove both lines |
| A5 | Frontend reads only public-prefix variables | PASS | Only `VITE_API_URL` (`client/src/api.js:2`) | n/a |
| A6 | Required vars validated at startup | FAIL | `MONGO_URI` used without check (`server/db.js:4`), silent `undefined` | Throw on missing `MONGO_URI`, `JWT_SECRET` |
| A7 | No hardcoded localhost URLs | FAIL | `client/src/pages/Orders.jsx:18`, `server/utils/mailer.js:6` | Read from env |
| A8 | Port from `process.env.PORT` | PASS | `server/server.js:12` | n/a |
| A9 | `.env*` ignored and untracked | PASS | `.gitignore:2`, `git ls-files` shows only `.env.example` | n/a |
| A10 | Dev/prod differences explicit; hosting table | PARTIAL | `NODE_ENV` branch only in `server/app.js:21`; table in section 6 | Add `NODE_ENV` handling in CORS |

### B. MongoDB / Mongoose

| ID | Check | Result | Evidence | Fix |
|---|---|---|---|---|
| B1 | Models inventory | PASS | User, Product, Order, Review (`server/models/*.js`) | n/a |
| B2 | Filter/sort fields indexed | FAIL | `Order.find({user})` sorted by `createdAt`, no index (`orderController.js:31`) | `orderSchema.index({user:1, createdAt:-1})` |
| B3 | Unique fields indexed, 11000 handled | PARTIAL | `User.email` unique; error 11000 not handled (`authController.js:22`) | Catch code 11000, return 409 |
| B4 | No queries in loops | FAIL | `Product.findById` inside `map` (`cartController.js:44`) | One `find({_id:{$in:ids}})` |
| B5 | List endpoints paginated | FAIL | `Product.find()` without `limit` (`productController.js:9`) | Add `limit/skip` |
| B6 | `.lean()` and selected fields on read lists | PARTIAL | `.lean()` only in 1 of 6 list queries | Add to the other 5 |
| B7 | No unbounded arrays in a document | PASS | No growing arrays; `Order.items` is bounded by cart size | n/a |
| B8 | One reused connection, errors handled | PASS | `server/db.js:4-12`, single connect at startup, `on('error')` set | n/a |
| B9 | Validation and timestamps | PARTIAL | `Product.price` has no `min`; timestamps on 3 of 4 models | Add `min: 0`; timestamps on `Review` |
| B10 | Migration for schema changes | FAIL | `User.phone` made required in `0f3a1c`, no backfill | Add a backfill script |
| B11 | Delete handles references | FAIL | `deleteProduct` leaves `Review` orphans (`productController.js:71`) | Delete reviews or soft delete |
| B12 | No deprecated Mongoose usage | FAIL | `useNewUrlParser`, `useUnifiedTopology` (`db.js:5`), `.remove()` (`userController.js:58`) | Remove options, use `deleteOne()` |

### C. Dead code

| ID | Check | Result | Evidence | Fix |
|---|---|---|---|---|
| C1 | Entry points identified | PASS | `server/server.js`, `client/src/main.jsx`, 6 routers | n/a |
| C2 | No unreachable files | FAIL | `server/utils/oldMailer.js`, `client/src/lib/format2.js` | Remove after double-check |
| C3 | No never-imported exports | PARTIAL | 5 candidates, 2 confirmed (`formatDate2`, `slugify`) | Remove confirmed ones |
| C4 | No never-rendered components | FAIL | `Banner.jsx`, `OldFooter.jsx` | Remove |
| C5 | No unmounted routers | PASS | All 6 routers mounted in `app.js:30-36` | n/a |
| C6 | No unreferenced assets | FAIL | 4 images in `public/img/` never referenced (1.8 MB) | Remove |
| C7 | No large commented-out blocks | FAIL | `cartController.js:80-104` (25 lines) | Delete; git keeps history |
| C8 | No duplicate helpers | PARTIAL | `utils/date.js` and `lib/format2.js` both format dates | Keep one |

### D. Dependencies and build

| ID | Check | Result | Evidence | Fix |
|---|---|---|---|---|
| D1 | No unused packages | FAIL | `lodash`, `bcryptjs` (server uses `bcrypt`), `react-icons` | Remove 3 |
| D2 | No missing packages | PASS | All bare imports are declared | n/a |
| D3 | dependencies vs devDependencies | PARTIAL | `nodemon` in `dependencies` (`server/package.json:18`) | Move to dev |
| D4 | No duplicate libraries | FAIL | `moment` and `dayjs`; `axios` and `fetch` wrappers | Keep `dayjs` and one HTTP client |
| D5 | No deprecated or far-behind packages | PARTIAL | `request` deprecated; `mongoose` 5.x while 8 is current | Plan upgrade |
| D6 | One lockfile, in sync | PARTIAL | `client/` has both `package-lock.json` and `yarn.lock` | Delete one |
| D7 | Node version pinned | FAIL | No `engines`, no `.nvmrc` | Add `engines.node` |
| D8 | Scripts and build ignore | PARTIAL | `start` is `nodemon server.js` (`server/package.json:7`) | `start` = `node server.js` |

### E. Frontend <-> backend contract

| ID | Check | Result | Evidence | Fix |
|---|---|---|---|---|
| E1 | Every frontend call hits a real route | FAIL | `PATCH /api/orders/:id/status` called (`Orders.jsx:52`), backend has `PUT` | Align method |
| E2 | Uncalled backend routes listed | PASS | List produced: `GET /api/products/featured`, `DELETE /api/reviews/:id` | n/a |
| E3 | API base URL in one place from env | FAIL | `VITE_API_URL` plus 3 literal URLs | Use the single constant |
| E4 | CORS matches real domains | FAIL | `origin: '*'` with `credentials: true` (`app.js:15`) | List the production domain |
| E5 | One error shape, frontend handles it | PARTIAL | Backend returns `{message}` and `{error}`; no network-error handling | Unify; add interceptor |

### F. Runtime hygiene and leftovers

| ID | Check | Result | Evidence | Fix |
|---|---|---|---|---|
| F1 | 404 and central error handler | PARTIAL | Error handler exists (`app.js:48`), no 404 handler | Add 404 |
| F2 | Async errors passed on | FAIL | 14 async handlers without try/catch, Express 4 | Add `asyncHandler` |
| F3 | Health-check endpoint | FAIL | None | Add `GET /health` |
| F4 | No leftover console.log/debugger | FAIL | 38 `console.log`, top: `orderController.js` (9), `Cart.jsx` (7) | Remove |
| F5 | TODO/FIXME list produced | PASS | 6 items: `cartController.js:12`, `Checkout.jsx:77`, ... | n/a |
| F6 | No heavy files in repo | FAIL | `public/hero.png` 2.4 MB, `dump.json` 6 MB | Compress; remove dump |
| F7 | Uploads/temp ignored | PARTIAL | `uploads/` ignored, `tmp/` is not | Add `tmp/` |

## 4. Tally

**Total 50 checks: PASS 12, FAIL 24, PARTIAL 14, N/A 0, NOT SEEN 0**

- **FAIL:** A3, A4, A6, A7, B2, B4, B5, B10, B11, B12, C2, C4, C6, C7, D1, D4, D7, E1, E3, E4, F2, F3, F4, F6
- **PARTIAL:** A2, A10, B3, B6, B9, C3, C8, D3, D5, D6, D8, E5, F1, F7

## 5. Findings (top items)

**1. Frontend calls a route with the wrong method (E1). HIGH, FACT.**
- Evidence: `client/src/pages/Orders.jsx:52` sends `PATCH /api/orders/:id/status`; `server/routes/orders.js:19` defines `PUT`.
- Why it matters: changing an order status returns 404 for every user.
- Fix: use one method on both sides. Confirm: change a status from the UI and see a 200.

**2. CORS allows every origin with credentials (E4). HIGH, FACT.**
- Evidence: `server/app.js:15` `origin: '*'` with `credentials: true`.
- Why it matters: browsers reject this combination, and a wildcard is wrong for a production API.
- Fix: list the Netlify domain from env. Confirm: a request from another origin is blocked.

**3. Unvalidated required env and missing example entries (A3, A6). MEDIUM, FACT.**
- Evidence: `server/db.js:4` uses `MONGO_URI` without a check; `JWT_EXPIRES`, `CLIENT_URL` are missing from `.env.example`.
- Why it matters: a missing variable on Render shows up as a confusing runtime error, not a clear startup failure.
- Fix: validate at startup, complete the example. Confirm: starting without `MONGO_URI` stops with a clear message.

**4. Orders query has no index and list endpoints are unpaginated (B2, B5). MEDIUM, FACT.**
- Evidence: `orderController.js:31`, `productController.js:9`.
- Why it matters: slow and heavy as data grows.
- Fix: compound index, `limit/skip`. Confirm: `explain()` shows an index scan.

**5. Dead code and unused packages (C2, C4, C6, D1). LOW, ANALYSIS.**
- Evidence: see the cleanup list. Why it matters: bigger bundle, confusion. Fix: remove after the double-check.

## 6. Hosting variable table (from A10)

| Name | Used in | Required | Where to set it |
|---|---|---|---|
| `MONGO_URI` | `server/db.js:4` | Yes | Render > Environment |
| `JWT_SECRET` | `server/config/env.js:8` | Yes | Render > Environment |
| `JWT_EXPIRES` | `server/config/env.js:9` | No (default `7d`) | Render > Environment |
| `CLIENT_URL` | `server/config/env.js:12` | Yes | Render > Environment |
| `PORT` | `server/server.js:12` | Set by Render | Render (automatic) |
| `NODE_ENV` | `server/app.js:21` | Yes | Render > Environment |
| `VITE_API_URL` | `client/src/api.js:2` | Yes | Netlify > Site settings > Environment |

## 7. Safe cleanup list

| Item | Reason | Double-check first |
|---|---|---|
| `server/utils/oldMailer.js` | No importers | Search for string `require`/dynamic import |
| `client/src/components/Banner.jsx`, `OldFooter.jsx` | Never rendered | Search for `React.lazy` and route config |
| 4 images in `client/public/img/` | Never referenced | Search CSS and HTML for the file names |
| Packages `lodash`, `bcryptjs`, `react-icons` | Never imported | Search configs and scripts |
| `cartController.js:80-104` | Commented-out code | Git history keeps it |

## 8. Fix plan

| When | Task | Done when |
|---|---|---|
| Now | Align order-status method (E1) | Status change returns 200 |
| Now | Restrict CORS (E4) | Foreign origin blocked |
| Now | Validate env at startup, complete `.env.example` (A3, A6) | Missing var stops startup with a clear message |
| Next | Index, pagination, N+1 fix (B2, B4, B5) | `explain()` shows index scan; list returns pages |
| Next | `start` = `node`, pin Node, health endpoint (D7, D8, F3) | Render deploy passes the health check |
| Later | Dead code and duplicate libraries (C, D1, D4) | Cleanup list applied, build passes |

## 9. Final verdict: AT RISK

1. A real contract break (E1) and unsafe CORS (E4): both are HIGH and hit users in production.
2. Several MongoDB patterns will degrade as data grows (B2, B4, B5).
3. Env, dependency and dead-code debt makes deploys fragile (A3, A6, D1, C2).

- Will it deploy as is? **YES, but the order-status feature will fail.**
- Biggest risk: E1 plus E4.
- First 3 fixes: E1, E4, A6.
- Confidence: 80% (build was not run).
- One sentence: it deploys, but the order flow is broken and the API accepts every origin until E1 and E4 are fixed.

For security and legal checks (secrets, auth, consent, cookies), run `/legal-check`.
