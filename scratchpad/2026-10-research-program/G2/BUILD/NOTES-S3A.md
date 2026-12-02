# S3a notes: end to end without a card (2026-12-02)

Brief: `G2/BUILD/BRIEF-S3A.md`. Spec: `G2/PROPOSAL-B.md`. Worktree `~/projects/nice/.worktrees/mo-server`, branch
**`dev/mo-server`** on `fork` only (no PR, no force-push). Times from `date -u`: started 05:20:51, push 05:56:31,
notes finished 06:31 UTC. Every address used: 127.0.0.1 (PostgreSQL `midout-dev-pg` on 55432, APIs on 18510–18521,
proxies 18530/18531, PostgREST 18540–18544, the site on 18541). Every client run was given `--api-base
http://127.0.0.1:…` explicitly; the site's page had its data address rewritten to a local PostgREST and every
request to a `nicenumbers.net` host was set to be aborted and listed (none was made).

Scripts, outputs and screenshots: `G2/BUILD/s3a/` (refusals, the old-path comparison, the site's data and shots) and
`G2/BUILD/site/` (screenshots, `report.json`).

## 1. Head and commits

**Head `dbddf87c`** on `fork/dev/mo-server` (one commit on S2's `ad3dbac6`):

| commit | what |
|---|---|
| `dbddf87c` | client: `client/src/midout_route/tests/local_api.rs` (new, 3 tests) and its `mod` line in `tests.rs`. No shipped code changed. |

No changelog line: the commit adds tests only. `just lint` exit 0 on the pushed tree (05:53).

## 2. The seam, and why it is the smallest

The mode's loop is already generic over the search (`FieldSearcher`, `run_loop`) and over the API (`Api`, the real
one being `HttpApi`); `submission()` builds the body. So the smallest seam is **a searcher, not a change to the
loop**: `CpuReference` (test code), whose `accept` takes a claim only when `field_of` refuses it (no device path
searches that coordinate) and its base is at most 32, checks it with the shipped `field_in`, and whose `search` runs
the exact CPU reference join `midout::cpu::search_field` under `Shape::for_coord`. Everything else that runs is the
shipped code: `run_loop` (claim ahead, at most one submission in flight, the stop rule), `HttpApi` (with
`claim_midout_async`/`submit_midout_async` and their retry ladder) and `submission()`. A wrapper `Recording` around
`HttpApi` only notes the claims and bodies it passes on.

Why not in the binary: the binary makes a device context before the first claim (`run_blocking`), and a build
without `CubeCL` refuses the mode outright, so letting `nice_client midout` itself search a small base would mean
deferring the device and changing what a release does with a claim it cannot search on a card. That is a change of
shipped behaviour the brief did not ask for (and no new flag or mode was allowed). The client crate has no library
target, so the "integration test" is a test module of the crate (`midout_route::tests::local_api`), skipped unless
`NICE_TEST_MIDOUT_DB` and `NICE_TEST_MIDOUT_API` (item 1) or `NICE_TEST_MIDOUT_API_BIN`/`_PORT` (item 3) name a stack
on this machine (it asserts that they do: loopback API, database host 127.0.0.1/localhost). **Consequence for the
definition of done, item 3 (a):** the run is the mode's loop and HTTP code with the CPU reference, not the
`nice_client` binary process; the binary still refuses every base but 64 and 65.

## 3. Item 1: every field of bases 10, 12, 13 through the local API

Stack: database `nice_s3a` (a copy of S2's `nice_small`: bases 10 `midout:0,1,0`, 12 and 13 `midout:1,2,1`, 35 fields,
35 chunks, inserted by `scripts/insert_midout_fields.rs`), API = `target/debug/nice_api` at the head on
127.0.0.1:18510, jobs = `target/debug/nice_jobs` at the head.

```
NICE_TEST_MIDOUT_DB=postgres://nice:nice@127.0.0.1:55432/nice_s3a NICE_TEST_MIDOUT_API=http://127.0.0.1:18510 \
NICE_TEST_MIDOUT_JOBS=$PWD/target/debug/nice_jobs CARGO_TARGET_DIR=$PWD/target nice -n 19 \
cargo test -j 2 -p nice_client -- --test-threads 1 --nocapture every_field_of_three
```

The test (`every_field_of_three_small_bases_through_the_local_api`): resets the three bases (no claim, submission
or credit; triggers of the restart test dropped); computes a **brute force in plain `u128`** written in the test
(digits by repeated division; for every n of each base's range: the field by the coordinate's formula `v = start +
key·H·b^k0 + (h − h0)·b^k0 + low`, then root class mod `b − 1`, top certificate of the prefix interval, bottom
certificate, disjoint masks → survivor; the prefilter at positions k, k+1 → checked; nice by digits of n² and n³;
slices = `b^(q0−f0)·b^(k−1−k1)` per quantum), which shares no function with the join; runs `run_loop` (repeat on,
stop on 204) with `CpuReference` and `HttpApi`; then the jobs incremental and `--full`. Asserts:

- 35 fields searched, 35 replies `canon`, handed out in field-id order (base 10, then 12, then 13);
- every submission's `survivors`, `checked`, `slices`, `nice_numbers`, `range_size` = the brute force's;
- in the database: every field at level 1, its `canon_submission_id` a submission of that field with
  `matches_canon` NULL, the stored counters and numbers = the brute force; one canon per field; one accepted
  submission per claim; 35 claims;
- **69:** exactly one submission has nice numbers, base 10's field of last digit 9 (`v_start` 101), body
  `["69"]`, stored `numbers = ["69"]`, and the query by which the proposal reads found numbers
  (`midout_submissions WHERE numbers <> '[]'`, §4 "Nice numbers") returns exactly that row; also read through
  PostgREST: `GET /midout_submissions?numbers=neq.[]` → `[{"id":324,"field_id":10,"numbers":["69"],…}]`;
- **base 12 finds nothing** (and the brute force has no nice number there); the brute force's only nice number in
  the three bases is (10, 69);
- after the jobs (both runs), §4: each chunk's `checked_niceonly` / `checked_twice` / `minimum_cl` = `SUM(n_count)` at
  level ≥ 1 / ≥ 2 / `MIN(level)` of its fields (= its `range_size`, 0, 1); each base's `checked_niceonly` = the sum
  of its chunks' = its `range_size` (53, 186, 212), `minimum_cl` 1, `checked_detailed` 0, `numbers` `[]`
  (middle-out results do not feed the n-range notable numbers); credit: none, the cursor 0 (35 submissions are inside
  the 10,000-id margin, as written);
- a run without `--repeat` afterwards: nothing claimable, ends with success.

Output (trimmed):
```
--- nice_jobs:
Skipped middle-out bases: [10, 12, 13]
Middle-out submissions 1 through 35: 35 chunks recomputed, 35 updated, 3 bases updated.
--- nice_jobs --full:
Every middle-out chunk: 35 chunks recomputed, 0 updated, 0 bases updated.
35 fields, 3 survivors, 3 checked; base 10's 69 recorded
test …every_field_of_three_small_bases_through_the_local_api ... ok
```

The three bases have only 3 survivors (10's field 9; 13's fields 28, 29), so a third test checks that the brute force
itself is the join's definition where counts are not mostly zero: `the_brute_force_equals_the_cpu_reference_on_bases_20_and_24`
(no stack): every field of base 20 (`2,3,2`, 584 survivors in all 20 fields) and 24 (`1,3,2`, 519 in all 24) — brute
force = `cpu::search_field` for survivors, checked, slices, nice numbers and `n_count`. Pass.

**Verdict: pass.** (Final run 05:53–05:54 UTC, at the code as pushed.)

## 4. Item 2: every answer of §3's submit table over real HTTP

`G2/BUILD/s3a/refusals.py` (stdlib Python; `urllib` to 127.0.0.1, `psql` for the tables), against the head's API
on 127.0.0.1:18512 over `nice_s3a_http` (a copy of `nice_small`, reset by the script). Every refusal is also checked
to leave `midout_submissions`, the field rows, the claim count and `submissions` exactly as they were. Output:
`G2/BUILD/s3a/refusals.out`, **68 of 68 as expected**, exit 0.

| row | cases (status, message) |
|---|---|
| 1 parse / size / telemetry | not JSON, empty body, `claim_id` a string, fractional, negative, `field` missing, `v_start` a JSON number, a nice number not a string, a counter a string, telemetry a list → **400** `bad_request`; telemetry of 16,411 B → **413** "telemetry of 16411 bytes: at most 16384" (refused, not dropped); a body over 1 MiB → **413** |
| 2 unknown claim | an unknown midout id, an n-range-sized id (302505123), 2^64+5 → **404** "unknown claim …" |
| 3 another field | another field's `v_start`, another base, coordinate, `v_size`, and `range_size` = `v_size` instead of `n_count` → **422** "the submission describes another field: …" |
| 4 numbers | 69 in field 1 (not its field), 7 (below the range), not ascending, repeated, 50 (in the field, not nice) → **422** |
| 5 counters | `survivors` missing, `slices` missing, `slices` 2, `slices` 0, `checked` > `survivors`, shape `0;2`, shapes `1,2` and `0,3` that cannot search the field → **422** |
| 7 level 0 → canon | 200 `canon`, field 1 at level 1 with that canon |
| 6 the same claim again | identical → 200 `already_recorded` with the first id; identical with other telemetry and without telemetry → 200 `already_recorded`; other counters, other username → **409** "claim … was submitted before with another result (submission 1)"; another field under the same claim → 422 (row 3 is checked before row 6) |
| a midout id on the old `/submit` | nice-only body and detailed body → **400** "Invalid claim_id 1000000000000001: Record not found"; no table changed |
| aged claim re-issued, (a) | A claims field 3, A's claim aged 2 h (by SQL: `claim_time` and `last_claim_time` − 2 h), B is handed field 3; **A submits late → 200 `canon`**; B → 200 `check`; field at level 2, canon A's, B's `matches_canon` true |
| (b) and §7 item 3 (a) | B submits first → `canon`; **A late with a different result (survivors 3) → 200 `check`, recorded, `matches_canon` false, level stays 1**; the partial index lists exactly that field |
| (c) the first holder never submits | B → `canon`; A's claim stays without a submission; the field is not handed out again (the next claim is field 6) |
| (d) | a searched field whose claim aged is not re-issued (the claim takes level 0 only) |
| (f) both holders at once | ten base-12 fields, each claimed, aged, re-issued, then both submissions sent at the same moment from two threads: **every time one `canon` and one `check`** |
| consistency afterwards | every field at level ≥ 1 has a canon of its own with `matches_canon` NULL; one canon per field; no submission on a level-0 field; level 2 ⇔ an agreeing check; each submission's field is its claim's; `claims`/`submissions` untouched |

Also, outside the table: with the database cut off under a running API (`ALTER DATABASE … ALLOW_CONNECTIONS false`
and its sessions terminated), `GET /claim/midout` and `POST /submit/midout` → **503** "Database connection
unavailable: …" (after the pool's 5 s checkout timeout); connections allowed again → the same body → 200 `canon`, the
next claim 200. (An API started with an unreachable database exits at once: the pool is built eagerly, as before.)

**Verdict: pass.**

## 5. Item 3: interruptions

`the_api_killed_and_restarted_mid_run` (same test module): the test starts the API binary itself
(`NICE_TEST_MIDOUT_API_BIN`, port 18511, `DATABASE_POOL_SIZE=10`, logs its PID), runs the loop under `--repeat` with
`CpuReference` pausing 0.3 s per field, and **kills the API with SIGKILL by its recorded PID** at 2.5 s, restarts it
5 s later, kills it again 4 s after that, restarts it 3 s later. A deferred constraint trigger (`pg_sleep(1)` at
commit) on `midout_claims` and `midout_submissions` makes every commit last a second, so a kill lands inside one:
PostgreSQL finishes that commit after the API is gone and the reply is lost (without it, five runs never hit that
window: a kill before `COMMIT` only rolls back). After the loop: fields still at level 0 with a claim time are those
whose claim was recorded but whose reply was lost; they are aged 2 h by SQL and a second loop searches them.

```
05:54:54.785 UTC: API started, PID 2262210 … 05:54:57.455 UTC: API killed (SIGKILL), PID 2262210
05:55:02.456 UTC: API started, PID 2262271 … 05:55:06.662 UTC: API killed (SIGKILL), PID 2262271
05:55:09.663 UTC: API started, PID 2262354
WARN middle-out: submission of claim …: network error (request/DNS) …; retrying in 1 s (attempt 1)
WARN middle-out: the claim: network error (connection) …; retrying in 1 s / 2 s / 4 s (attempts 1–3)
first run: 33 searched, replies [AlreadyRecorded, Canon, AlreadyRecorded, Canon × 30]
after the first run: fields held by a lost claim [3, 6], never claimed 0
claims without a submission (replies lost to the kills): [(…426, field 3), (…429, field 6)]
(second run after aging: 2 searched, both canon)  test … ok
```

Shown: the claim and the submission in flight at each kill are retried on the ladder 1, 2, 4 s (`retry_midout`,
the other modes' `2^(attempt−1)` s ladder, capped at 256 s); **a submission whose commit finished after the kill comes
back `already_recorded`** (twice); **a claim whose commit finished after the kill leaves its field held** until the
claim ages, then the field is handed out again and searched (fields 3 and 6); at the end every field has exactly one
canon equal to the brute force (`check_searched`), no claim was submitted twice by the loop, every claim the client
was answered was searched and submitted, and the only claims without a submission are the two whose replies were
lost. Passed at 05:54–05:55 at the pushed code; earlier runs: 6 without the trigger (all canon, no window hit), 1 with
an in-transaction trigger (rolled back, all canon), 2 with the commit-time trigger (same outcome as above). One run
failed on "too many clients" when another API (pool 30) and three PostgREST containers shared the container's 60
connections; rerun alone, it passed (environment, not code).

The aged-claim race with both outcomes (first client late; first client never) is item 2's (a)–(c) and (f), over HTTP.
**Verdict: pass.**

## 6. Item 4: the old paths are untouched

`G2/BUILD/s3a/oldpaths.sh TEMPLATE TAG`: clones the template into `TAG_main` and `TAG_head`; starts origin/main's
API (`4c4432fa`, built in a detached worktree `.worktrees/s3a-main`, own target dir, debug, 2 min 38 s) and the head's,
each behind a recording proxy (`proxy.py`); runs **origin/main's client** on the CPU (`-t 1`, `--api-max-retries 3`,
explicit `--api-base`) the same sequence against each: detailed ×3, niceonly ×3, detailed, niceonly, every claim aged
2 h by SQL, detailed, niceonly, detailed; then crafted requests (`/ping`, `/`, an unknown path, `/claim/validate`,
`/submit` with bad JSON, an unknown claim id, a resubmission with a number, a plain resubmission); then each build's
jobs (incremental, `--full`) on its own side, and **both builds' jobs on two clones of one post-run database** (the
head side's); dumps every old table with ids and without times (`bases`, `chunks`, `fields`, `claims`,
`submissions`, the four cache tables, `job_state`), and diffs.

Templates: pre-change `schema.sql` (origin/main's) + the migration; **base 17 inserted by the existing script**
`scripts/insert_new_fields.rs` (origin/main's, `--field-size 5e2`: 16 fields, 16 chunks). `old_tmpl2` adds base 18
(same script, `1e3`: 10 fields) and 10,050 simulated nice-only submissions on it, so that the cache tables get rows
past the jobs' 10,000-id margin. `old_tmpl3` adds midout rows: bases 10, 12, 13 with 35 fields, 37 claims and 35
submissions (copied from `nice_s3a` after item 3).

| phase | HTTP answers | each side's own database | jobs on one input (main's vs head's) | per field |
|---|---|---|---|---|
| p1 (base 17 only) | identical except `GET /` and the 404 text | **identical** before and after both jobs runs | **identical** (incremental, `--full`) | 7 fields, identical bodies |
| p2 (+ base 18, cache rows) | identical except `/`, 404, and which base-18 field three detailed claims got | differ only in those fields | **identical**, cache rows included (`synthetic-0/1/2`, 18,918 / 19,918 / 17,918) | 10 fields on both, all identical |
| p3 (+ midout rows) | identical except `/`, 404, two detailed claims' fields | differ in those fields, and the midout bases' rows (below) | identical **except the three midout bases' `bases` rows** | 10 on both, all identical |

- **The detailed field choice is random in the old API itself** (5 % thin-chunk draws a random field of the frontier
  chunk; the pre-claimed queues follow the draw). Control: main's API against main's API, twice (`old-ctl1`,
  `old-ctl2`): the same kind of difference in the detailed claims, nothing else. So the comparison of detailed is per
  field (every field searched on both sides got the identical submission) and the jobs are compared on one input.
- **`GET /` and every 404** now list `/claim/midout` and `/submit/midout` (S1's deliberate change, `NOTES-S1.md` §5
  item 11): the only answer of an old path whose text changed.
- **With midout rows present**, origin/main's jobs treat bases 10, 12, 13 as n-range bases: incremental leaves their
  rows at 0/0, `--full` writes `checked_niceonly` 0 and `minimum_cl` **255** (the defect §4 names); the head's jobs
  skip them and write 53/186/212 and 1. Every n-range row (bases 17, 18, their chunks, fields, claims, submissions,
  cache rows, `job_state`) is identical.

**Verdict: pass** (with the two stated differences). Outputs: `G2/BUILD/s3a/old-p1`, `old-p2`, `old-p3`, `old-ctl1`,
`old-ctl2` (transcripts `*-http.jsonl`, normalized, dumps, diffs, client and jobs logs).

## 7. Item 5: the site in a browser

Data: `site_base` = pre-change schema + migration, bases 35 (45 fields) and 40 (4,638 fields) inserted by the existing
script, 22,045 simulated n-range claims and submissions (`s3a/site_data.py`: base 35 all detailed; base 40, 4,000
fields × 5 nice-only and 2,000 detailed, with five near-miss numbers), then the head's jobs `--full`. `site_mo` =
that + base 64 from `nice_full` (262,144 fields, 100 chunks) + 110,000 simulated canons (four users, 2026-11-20 →) and
12,000 agreeing checks (two users), then the jobs: 42 chunks recomputed (37 at level 1, 4 at level 2), base 64
`checked_niceonly` 15,852,670,688,344,145,920,000, `midout` credit for submissions ≤ 112,000. `site_plain` = a copy of
`site_base`; `site_premig` = a copy with the six midout tables dropped (as before the migration).

PostgREST v12.2.3 in containers `midout-dev-postgrest-{mo,plain,premig}` (host network, bound to 127.0.0.1:18540,
18542, 18543 by `PGRST_SERVER_HOST`, 1 GB each, anon role `web_anon`); the page served by `python3 -m http.server
--bind 127.0.0.1 18541` from staged copies of `web/index.html` (head's and origin/main's) with `BASE` rewritten to the
local PostgREST and the vendor files (`~/projects/nice/web/vendor`, the checksums of `scripts/vendor-fetch.sh`);
Chromium in `mcr.microsoft.com/playwright:v1.62.0-noble` (pulled again, `--memory 1g`, `--network host`), script
`s3a/shoot_site.cjs`: requests to any host other than 127.0.0.1 and `cdn.jsdelivr.net` (Bulma) aborted and listed,
any `nicenumbers.net` host listed as a failure.

Screenshots `G2/BUILD/site/`:
- `head-mo-completion.png`, `head-mo-page.png`: **the completion chart with base 64** below 35 and 40 (4 chunks
  double-checked, 37 searched, 59 unsearched) and the caption "Base 64 is searched middle-out, by slices of the
  middle digits, not in n order.";
- `head-mo-rate-niceonly.png`, `head-mo-leaderboard-niceonly.png`: **the nice-only charts with midout credit**
  (users with both modes summed; the n-range nice-only credit, ~10^12, is invisible beside midout's ~10^21, as §7 item
  4 (i) implies);
- `head-plain-*.png`, `head-premig-*.png` against `main-plain-*.png`: **the page with no midout rows (and with no midout
  tables) is byte-identical to origin/main's page** on the same data (SHA-256 of all six screenshots each equal);
- `main-mo-*.png`: today's page on the database with midout rows: unchanged, midout invisible.

**Console errors** (`site/report.json`): none on `head-mo`, `head-plain`, `main-*`; no page error anywhere; no request
to a production host; nothing aborted. On `head-premig` one: "Failed to load resource: the server responded with a
status of 404" — the browser's own line for the `midout_chunks` fetch when the table does not exist; the page
catches it and draws the chart as today (the screenshot is identical). It would appear only if the site were deployed
before the migration (§5 orders the migration first).

Seen, not caused by this branch (the same on origin/main's page): the rate and leaderboard axes use `tickFormat: ".0s"`,
which repeats labels (`0T 0T 1T 1T`; with midout credit `0Z 0Z 1Z 1Z 2Z 2Z`).

**Verdict: pass.**

## 8. Item 6: defects, suite, lint, CI

**Defects found in `dev/mo-server`: none.** Nothing to fix; no commit beyond the tests.

Found outside it, not fixed (outside this branch's scope; listed for the director):
1. `scripts/insert_new_fields.rs` (origin/main) panics "attempt to subtract with overflow" at line 102 when a base
   has 6–9 chunks (`chunks.len() - 10` under `chunks.len() > 5`); a release build would wrap and print a huge
   count. Seen with base 17 at `--field-size 1e3`.
2. The site's `.0s` tick format repeats axis labels (above).
3. Old paths, as on origin/main and unchanged: `/submit` records a nice-only body without checking its numbers (a
   resubmission of claim 1 with `{"number": 5000, "num_uniques": 17}` → 200 `"OK"`) and records repeated submissions of
   one claim (§1 of the proposal notes the first); a fresh base's first detailed claims answer 503 "every candidate is
   held by another client" while the API's queues hold its fields.

Whole workspace at `dbddf87c`: `CARGO_INCREMENTAL=0 NICE_TEST_DATABASE_URL=postgres://nice:nice@127.0.0.1:55432/nice
cargo test -j 2 --workspace --no-fail-fast` (no card; `NICE_TEST_MIDOUT_*` unset, so the two stack tests of §3 and §5
print SKIPPED and count as passed), 05:56–06:28 UTC: **358 passed, 0 failed, 52 ignored** (the GPU tiers), exit 0
(S2: 355; the 3 new tests).

`just lint` at `dbddf87c`: exit 0 (05:53 UTC; the only output a pre-existing "unused dependency `web-sys`" warning of
the wasm client's manifest).

Fork workflows dispatched at 05:56 UTC on `dev/mo-server` (`dbddf87c`): **GPU Device Parity run 46820838515**, **Rust
Cross-Platform Build, Test, and Release run 46820841893**.

State at 06:29 UTC, 32 minutes after dispatch (not waited for further):
- Cross-Platform: every job **success** (native Linux test workspace, GPU host code, format and clippy, every build)
  except **Build Linux-armv7** and **Build Linux-arm-musl, still running**.
- GPU Device Parity: **cubecl on lavapipe (Linux) still running**; **cubecl (Metal) on macOS cancelled** at 06:27,
  30 minutes into its step "Run device parity tests (CubeCL direct MSL compiler)" — the same as the 04:22 run on
  `23a032d8` (run 46809335638: Metal cancelled at 30 min, lavapipe success). This commit changes only client test
  code, which that job does not run.

## 9. What the definition of done's items 3 and 4 still lack

- **3 (a):** shown through the mode's own loop, HTTP code and submission body with the CPU reference, against the
  real API binary, database, jobs and insertion script; **not through the `nice_client` binary process**, which
  refuses bases other than 64 and 65 and needs a device context before its first claim (§2 above). Base 10's 69 is
  in the database.
- **3 (c):** every refusal provoked by crafted requests (item 2); through the real client loop only 422 for slices,
  409 and the 404 of a server without the endpoint, and those against the development coordinator (MODE-NOTES §4),
  not against the API binary.
- **3 (d):** shown (late, duplicate, two simultaneous, API restart mid-run, aged claims re-issued). Aging was done by
  moving claim times back two hours by SQL, not by waiting an hour.
- **3 (b), (e):** not this stage's (cards: S3b; base 64 at full size: S2 §6).
- **4:** shown, with two stated differences: the `/` and 404 texts, and origin/main's jobs zeroing midout bases' rows
  (the reason for the skip). The detailed claim's random field choice makes a byte-for-byte transcript impossible for
  that path even between two runs of origin/main; it was compared per field and the jobs on one input.

## 10. State left

- **Running:** `midout-dev-pg` only (S1's container; unchanged). Stopped by PID: every API started here (2238194,
  2241235, 2258610 (exited by itself), 2259060, 2260975, and the restart test's own children), the web server
  (2257028), the proxies (by the script). Removed: the PostgREST containers (`midout-dev-postgrest-*`); the Playwright
  container ran with `--rm`. The Playwright image was removed again after the shots (2.5 GB); `/` had 9.8 GB free at
  the end (the suite's build grew the worktree's `target`; lowest seen 9.5 GB). The worktree `.worktrees/s3a-main` (detached at `4c4432fa`, unmodified) is **left** with only origin/main's
  three debug binaries in its `target/debug` (~450 MB), for reruns of item 4; it can be removed with `git worktree
  remove`. The background `gh` poll of the two runs was stopped at its time limit; nothing else of mine runs.
- **Databases in `midout-dev-pg`:** `nice_s3a` (the restart test's end state: bases 10/12/13 all searched;
  `local_api` tests reset it), `nice_s3a_http` (item 2's end state), `site_base`, `site_plain`, `site_mo`,
  `site_premig` (item 5), `old_tmpl`, `old_tmpl2`, `old_tmpl3` (item 4 templates). Dropped: the comparison clones (`p1_*`, `p2_*`, `p3_*`, `ctl1_*`, `ctl2_*`) and
  `nice_s3a_503`. `nice_small`, `nice_full`,
  `nice`, `nice_schema` untouched (except `nice` by the suite's database tests, which truncate it).
- **To rerun:** item 1/3 — the commands in §3 and §5 (start an API on `nice_s3a` for item 1; stop it before item 3, which
  starts its own, or the container runs out of connections); item 2 — `python3 -I G2/BUILD/s3a/refusals.py
  http://127.0.0.1:PORT postgres://nice:nice@127.0.0.1:55432/DB` with an API on a copy of `nice_small`; item 4 —
  `G2/BUILD/s3a/oldpaths.sh old_tmplN TAG` needs origin/main's binaries at `.worktrees/s3a-main/target/debug`
  (rebuild: `git worktree add --detach .worktrees/s3a-main 4c4432fa`, `cargo build -p nice_api -p nice_client -p
  nice_jobs` with its own target dir); item 5 — the three PostgREST containers, the staged pages and
  `s3a/shoot_site.cjs` as in §7.
