# S3b notes: the real client against the real server on the cards, base 64 (2026-12-02)

Brief: `G2/BUILD/BRIEF-S3B.md`. One engineer, alone, 05:20–07:55 UTC (times from `date -u`). Code under test: fork
`dev/mo-server` **`ad3dbac6`**, built on eventeo in worktree `projects/nice/.worktrees/e2e`. Fixes: new fork branch
**`dev/mo-e2e`** (from `ad3dbac6`): `ffcf859c`, `b7a06c72` (below). All logs, scripts and the database rows as CSV:
`G2/BUILD/e2e-cards/` (`eventeo/{runs,logs,csv,scripts}`, `m4/`, `ivory/`).

## 0. The stack (all on 127.0.0.1; the production API was never contacted)

- **PostgreSQL:** rootless podman container **`e2e-pg`** on eventeo (`postgres:17`, 1 GB, `max_connections=60`),
  `127.0.0.1:55432`. Databases `nice_e2e` and `nice_known`, each loaded from the pre-change `schema.sql`
  (`c8f77cea~1`) plus `schema/migrations/2026-12-02_midout.sql` (no error). Base 64 inserted into both with
  `scripts/insert_midout_fields.rs` (compiled as a cargo package around the script, `e2e/ins`): 100 chunks, 262,144
  fields, 16.8 s / 17.2 s (`logs/insert.log`). **Left stopped, not removed.**
- **Builds on eventeo at `ad3dbac6`** (`logs/build_rc.txt`, md5s in `logs/bins.txt`): `nice_api` + `nice_jobs`
  (266 s), the insertion script (120 s), `nice_client --features gpu` (CUDA, 412 s), `nice_client --features
  cubecl-spirv` (Vulkan/SPIR-V, 430 s), `midout_bench`/`midout_fields` for both runtimes.
- **API:** `nice_api` on `127.0.0.1:18600` (`nice_e2e`) and, for item 3, `127.0.0.1:18610` (`nice_known`).
- **M4:** client built from a git bundle in `~/claude/src/e2e` (`--features cubecl`: Metal through wgpu/WGSL,
  138 s). Reached the API through two ssh forwards opened **from ivory** (eventeo cannot ssh to mayalaran: host key
  unknown): `ivory:127.0.0.1:18624 → eventeo:127.0.0.1:18604` (`-L`) and `mayalaran:127.0.0.1:18604 →
  ivory:127.0.0.1:18624` (`-R`). Every end is loopback. Open 05:41:29–06:41:24.
- **Loopback relay** (`scripts/relay.py`, Python): forwards each request unchanged to the API and logs its
  method, path, status and upstream time. It is how the claim and submit times were measured. It is also how the
  checks in item 2 were made (next point).
- **Clients always got `--api-base http://127.0.0.1:PORT`** (the API or a relay). Usernames: `e2e-cuda3060`,
  `e2e-vk3060`, `e2e-cuda1060`, `e2e-m4-metal`, `e2e-known-cuda3060`. The sampled CPU check was on in every run
  (the route's default; every telemetry has `sampled_check.equal: true`).

**How second submissions were made (item 2).** The server hands out only level-0 fields. A check therefore exists
only when a second claim on a field is issued before its canon is submitted, i.e. after the first claim has aged.
No reset was used. At 05:34 I asked the API for 21 + 5 + 5 claims (`relay.py bank`; the genuine replies are stored
verbatim in `runs/bank_{A,B,C}.jsonl`). After each round I aged the claimed fields' `last_claim_time` by 61 minutes in
SQL (`logs/banks.log`): the hour's expiry, shortened by hand. The CUDA client then got fields 1–22 as ordinary
claims and submitted them first (canon). Later, the Vulkan, GTX 1060 and M4 clients were each pointed at a relay
that answered their first `GET /claim/midout` calls with the banked claim replies (fields 1–21, 1–5, 1–5). After the
bank ran out, the relay forwarded to the API. Their submissions went to the API unchanged and arrived late:
proposal §3 rows 7/8. So the claims of the checks were issued early, by me, on the clients' behalf. Everything
after that (search, body, submit, server checks) is the real path.

## 1. Real fields through the real path: CUDA, RTX 3060, `--repeat`

`client.sh i1_cuda3060 … --gpu-backend cubecl-cuda --gpu-device 1 --repeat`, through the pass-through relay
`18601`, 05:55:46–06:18:01, stopped by SIGTERM to its recorded PID after the 21st reply.

- **22 consecutive fields (ids 1–22, t 0–21), every one accepted as `canon`, `slices` 4096 = the field's slice
  count** (shape `4,10`). For every field the server's (survivors, checked, slices) equals the client's own log line.
  Verdict from `scripts/compare.py`, which reads the client log and joins `midout_submissions` by claim id: **22
  fields, 0 problems** (`runs/compare_i1.txt`). Field 1: 47,956,803,400 / 1,376,600,006; …; field 22:
  48,215,718,590 / 1,384,665,969. No nice numbers.
- The stop left two claims (fields 23 and 24: the one being searched and the one held ahead). They aged; see item 4.
- **Defect found (fixed, `ffcf859c`):** the 22nd field's submission was recorded (submission 22) before the stop,
  but the client never logged its reply. The loop logs a reply only when it waits for it before the next submit;
  the stop handler then exits and says "no submission in flight". The same happened on the M4 (field 5) and on
  every SIGTERM in this run. Fix: the API call logs the reply as it arrives; `finish` only keeps it. Not
  device-tested (the binaries under test are `ad3dbac6`); checked by `cargo fmt --check`, clippy `-D warnings`
  (client, default and `cubecl`), and `cargo test -p nice_client` (46 passed), on ivory.

## 2. Second backends as checks

| backend | card | fields | replies | server | log ↔ row |
|---|---|---|---|---|---|
| Vulkan/SPIR-V (`wgpu<spirv>`, `DiscreteGpu(1)`) | RTX 3060 | 1–21 (bank), then 26, 28 canon | 21 × `check` | **21 checks, `matches_canon = true`, fields → level 2** | equal, 23/23 (`compare_i2a.txt`) |
| Metal (`Apple M4 (Metal, wgpu<wgsl>)`, macOS 27.2) | M4 | 1–5 (bank) | 4 logged + 1 recorded unlogged (the defect above) | **5 checks, all `true`** | equal, 5/5 |
| CUDA | GTX 1060 3GB | 1–5 (bank), then 16 real fields | 5 × `check` | **5 checks, all `true`** | equal, 21/21 (`compare_i2b_i4.txt`) |

Every check agreed with its canon **counter for counter**, in survivors, checked and slices, under the same shape.
`compare.py` checks the client's counters against the stored row and against the canon's row. **No disagreement
on any backend.** Final tally: 134 submissions, 103 canons, 31 agreeing checks (fields 1–5 have three each), 0
disagreeing (`midout_submissions_disagree` empty). Fields 1–21 are at level 2, 82 more at level 1.

## 3. The known field 77777

The coordinate is the one the earlier runs used. `coord_digits(64) = (4, 8, 5)` both at `ed701d6d` (the AUD2 fixes)
and at `ad3dbac6`. The earlier bench logs print `coordinate midout:4,8,5` and `FIELD t 77777 v
[48987778845933003866112, …)`. In the database it is field id 77778 with that `v_start` and `n_count` 2^57. To reach
it through the claim, the database `nice_known` holds base 64 with every other field deleted (the base row, chunks
and coordinate stay). Through its own API (18610) and relay (18611), `nice_client` CUDA on the RTX 3060, one field:

```
claim 1000000000000000 base 64 fields t [77777, 77778) v [48987778845933003866112, +144115188075855872)
claim 1000000000000000 searched in 70.15 s: survivors 48216914309 checked 1384731444 slices 4096 nice []
claim 1000000000000000 recorded (submission 1, canon)
```

**48,216,914,309 / 1,384,731,444: equal to `G2/WINDOW4-PLAN.md` step 3**, and the stored row is equal too. (70 s:
the builds were still running beside it.) No second backend went through the real path on this field: once the
canon is in, it is level 1 and is never handed out again (see "not done"). The same-head bench gives the same counts
through **CUDA and Vulkan** (item 6).

## 4. Interruptions

| what | how | seen |
|---|---|---|
| **kill mid-field** | Vulkan client `kill -KILL 41652` (recorded PID) at 06:41:34, 24 s into field 29 (claim …059); its claim ahead on field 30 (…060) also left. Also: the M4 stopped by SIGTERM mid-field 25 at 06:41:04 (claims …055 on 25, …057 on 27), and the CUDA stop of item 1 (fields 23, 24). | No row for the killed claims. **Each of the six fields was handed out again one hour after its claim, to the running clients, and recorded as canon:** 23 at 07:17:10 (claim 06:16:52), 24 at 07:18:11, 25 at 07:35:22, 27 at 07:39:15 (to the GTX 1060), 29 at 07:40:25, 30 at 07:41:26 (`claims_summary.txt`). Real one-hour expiry, not aged by hand. |
| **API restart mid-field under `--repeat`** | API PID 27176 stopped 06:43:30.5, 40 s into a field of the CUDA 3060 client (direct to 18600); restarted 06:44:00.6 (`restart.txt`) | The 3060 client's submission of claim …062 and its claim ahead got "network error (connection)" and retried 1, 2, 4, 8 s. It was then recorded (submission 53, canon) with no gap in the loop. The GTX 1060's submission through its relay got 502 three times and was recorded at 06:44:01. |
| **503 on claim** | `podman stop e2e-pg` 06:46:42.8, `podman start` 06:47:23.7 (`dbstop.txt`), the API left running | The API answered **503 after 5.0 s** (pool checkout timeout `DATABASE_POOL_TIMEOUT_SECS` = 5) to 3 claims and 7 submissions (API log). The GTX 1060, behind a relay with a 120 s timeout, received the 503 bodies and retried. The direct 3060 client has a 5 s request timeout (`CLIENT_REQUEST_TIMEOUT_SECS`), so it gave up on each request just as the 503 was written ("client disconnect before response started") and logged **timeouts, not 503**. Both retried and recorded everything after the restart. The pool reconnected by itself; the first submission after took 4.2 s. |
| **two cards at once** | CUDA RTX 3060 (direct) and CUDA GTX 1060 (relay, after its bank) on real claims together 06:56–07:45; the Vulkan client and the M4 on real claims together 06:38–06:41 | **No field was ever claimed twice except the bank's fields 1–21 (by design) and the six fields re-issued after expiry above**; no field got two submissions outside 1–21 (`claims_summary.txt`). 144 claims, 134 submissions; the 10 without one are the 6 expired claims above and 4 claims held by the two clients when they were stopped at 07:45 (fields 102, 105–107, level 0, expiring 08:42–08:45). |

## 5. The jobs after the fields (`runs/jobs.txt`)

`nice_jobs` (incremental) then `nice_jobs --full`, 07:46, on `nice_e2e` (134 submissions, max id 134):

```
Skipped middle-out bases: [64]
Middle-out submissions 1 through 134: 1 chunks recomputed, 1 updated, 1 bases updated.   (incremental)
Every middle-out chunk: 100 chunks recomputed, 0 updated, 0 bases updated.                  (--full)
```

- **Chunk 1** (fields 1–2,621): `checked_niceonly` 14,843,864,371,813,154,816 = Σ `n_count` at level ≥ 1
  (82 fields at level 1 + 21 at level 2, × 2^57); `checked_twice` 3,026,418,949,592,973,312 = 21 × 2^57; `minimum_cl`
  0. The other 99 chunks are 0.
- **`bases` 64:** `checked_niceonly` = chunk 1's sum, `minimum_cl` 0, `checked_detailed` 0; **unchanged by `--full`**
  (the skip works).
- **Credit: none, as the proposal defines it.** The cursor stays at 0 and there are no `midout` rows in
  `cache_search_daily_totals`, before and after `--full`. Credit counts only submissions up to max id − 10,000, and
  134 − 10,000 < 0. **What the margin hides at this scale:** all of it. On a single machine at 60 s a field, the
  first credit would appear after about 10,000 submissions (≈ 7 days on one 3060). After that it would always lag by
  10,000 submissions (≈ 7 days on one card, ≈ 17 min at 150 cards). Whether credit is computed correctly per user
  and day could therefore **not** be seen here. S2's `jobs/tests/midout_pass.rs` covers it with 13,000 synthetic
  submissions. Progress (chunks, base row) is current at once.

## 6. Numbers

**Seconds per field, through the real path** (client's "searched in", sampled CPU check on) **against the bench at
`ad3dbac6`** (`midout_bench --fields 0,1,77777 --group 128`, check on, RTX 3060 alone, 07:46–07:52):

| backend | real path: n, median (min–max) | bench t 0 / t 1 / t 77777 |
|---|---|---|
| CUDA, RTX 3060, alone (item 1) | 22, **60.00 s** (59.45–65.48; the first includes the kernel compile) | 66.18 / 60.63 / 60.89 s |
| CUDA, RTX 3060, with the GTX 1060 also running (item 4) | 63, 60.65 s (60.26–65.35) | |
| Vulkan/SPIR-V, RTX 3060 | 23, **58.39 s** (58.27–62.07) | 62.68 / 59.32 / 59.18 s |
| CUDA, GTX 1060 3GB | 21, **184.45 s** (182.23–185.00) | — |
| Metal (wgpu/WGSL), M4 | 5, **234.24 s** (233.75–242.27) | — |

The real path is as fast as the bench, or ~1 % faster in steady state. It overlaps the next claim and the previous
submit with the search, and its HTTP adds nothing visible (≈ 0.02 % of a field). The bench's counts equal the real
path's for t 0 and t 1 (fields 1 and 2) and the known counts for t 77777, on both runtimes.

**Bytes per submission row** (real client telemetry, 134 rows, `sizes.txt`): `pg_column_size` of the row avg
**1,103 B** (1,088–1,122); telemetry 968 B in the row (≈ 801 chars of JSON). Request body 1,067–1,088 B. On disk:
heap 176 kB for 134 rows (≈ 1.3 kB/row with page overhead), 272 kB with indexes (the indexes do not amortise at
134 rows). **Against §4's 1.7 kB: about two thirds.** That is ≈ 0.29–0.34 GB per base at one submission per field
(§4: 0.45 GB). `midout_fields` 55 MB as in S2.

**Claim and submit times** (upstream time at the loopback relay, one hop from the client; for the direct client,
the API's own `elapsed_ms`):

| | n | median | p90 | max |
|---|---|---|---|---|
| claim, at the relay (CUDA 3060 run) | 24 | 10.7 ms | 20.1 | 29.2 |
| submit, at the relay (CUDA 3060 run) | 22 | 11.0 ms | 21.6 | 31.1 |
| claim / submit, Vulkan relay | 4 / 23 | 10.8 / 10.1 ms | 14.3 / 19.8 | 20.5 / 23.3 |
| claim / submit, M4 relay (tunnel latency not included) | 2 / 5 | 7.9 / 8.2 ms | | 9.0 / 8.9 |
| claim, API log, all 200s | 144 | 5 ms | 11 | 24 |
| submit, API log, all 200s | 134 | 8 ms | 16 | 4,236 (the first after the DB restart) |

The relay's own cost (a new upstream connection per request, Python) is about 5 ms of the medians.

## Defects and findings

1. **Fixed, `ffcf859c`** (client): a submission recorded before a stop signal was never logged; the log then said
   "no submission in flight" (item 1). Reply now logged on arrival.
2. **Fixed, `b7a06c72`** (examples): `midout_bench`/`midout_wide_bench --help` said "default 16, the client's"; the
   client's route uses 128 (`route.rs` `GROUP`). Help text only.
3. **Not a code defect, worth a decision:** with the database down, the API answers 503 only after the pool's 5 s
   checkout timeout, which equals the client's 5 s request timeout. Clients therefore see timeouts, not 503
   (retried either way). A pool timeout of a few seconds less than the client's, or a longer client timeout, would
   let the 503 through.
4. **Setup note:** two API instances with the default pool (30 each) exhaust a 60-connection PostgreSQL
   ("too many clients", seen at 06:12 when I tried `psql` with both up). The second instance was stopped, and later
   instances get `DATABASE_POOL_SIZE` from `api.sh`'s `POOL`. Production has one API.
5. No disagreement, no refused submission, no 4xx in any run. The killed and stopped claims all came back after the
   hour.

Push: `dev/mo-e2e` pushed once to `fork` (new branch, `ad3dbac6..b7a06c72`), after fmt, clippy and the client
tests passed on ivory. No force-push, no pull request, nothing else pushed. Commit trailer: Claude Opus 5.5.

## Not done, and why

- **Vulkan, Metal and the 1060 on field 77777 through the real path:** a field searched once is never handed out
  again (§7.3 (a): checks only arrive on their own). A second submission there would have needed a reset, which the
  brief rules out, or a claim banked before the canon, which I did not think of until the canon was in. Vulkan's
  counts for 77777 come from the same-head bench only.
- **Credit (item 5):** hidden entirely by the 10,000-submission margin at 134 submissions (above).
- **Device test of the fix `ffcf859c`:** the e2e binaries are `ad3dbac6`; the fix changes only where a log line is
  written, and it is unit-tested and linted only.
- The checks' claims were issued in advance and aged in SQL (the "how" in §0), not by waiting three real hours. The
  interruption expiries in item 4 were real.

## Left running or stored

- eventeo: **on** (not powered off). No process of mine is running: API and relays stopped by PID, all clients
  ended. Container `e2e-pg` is **stopped, not removed** (databases `nice_e2e`, `nice_known`). Worktree
  `.worktrees/e2e`, target dirs `research/t/e2e-{srv,cuda,spv}`, binaries `research/bin/e2e`, everything in
  `research/e2e`. One changelog line in `~/SYSTEM_STATE.md`. `keep-up.e2e` removed. **`off_if_idle.sh --dry-run`
  says "eventeo would power off now", not "stays up":** by 07:53 no hold file was left (the Lean job's
  `keep-up.lean7` was gone and no `leanchecker` was running). I did not power it off.
- M4: only the built client is left, `~/claude/bin/e2e/nice_client` (sha256 `29f4043e…5c`, `ad3dbac6`, features
  `cubecl`). The worktree, branch `e2e-head`, target dir, bundle, scripts and logs are removed (logs copied first).
  Crates the build fetched remain in the shared `~/claude/cargo-home` cache. The tunnel is closed.
- ivory: worktree `~/projects/nice/.worktrees/mo-e2e` (branch `dev/mo-e2e`, 2.4 GB `target/`, safe to delete).
