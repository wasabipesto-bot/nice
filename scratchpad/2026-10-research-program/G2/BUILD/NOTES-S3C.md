# S3c notes: smoke test on the RTX 3060 at the final head `02b1916a` (2026-12-02)

Brief: `G2/BUILD/BRIEF-S3C.md`. One engineer, alone, 08:57–09:29 UTC (`date -u`). Code under test: fork
`dev/mo-server` **`02b1916a`**, worktree `projects/nice/.worktrees/smoke` on eventeo (detached, 0 changes). The
morning's scripts (`e2e-cards/eventeo/scripts`) were reused with paths changed (`$R/smoke`, `bin/smoke`,
container `smoke-pg`, port 55433, `NICE_BUILD_SHA=02b1916a`). Four small helpers were added beside them:
`stop_after.sh`, `craft.py`, `restart.sh`, `jobs.sh`, `csv.sh`. Everything (logs, runs, scripts, CSV) is in
`G2/BUILD/e2e-cards/smoke-02b1916a/`. Everything ran on 127.0.0.1. The production API was never contacted, and
every client got `--api-base http://127.0.0.1:18700|18701|18702`. No code was changed and nothing was pushed.

**Verdict: the client and server work together at `02b1916a`. Every count equals the morning's. One new finding:
the Vulkan client exits with status 139 (SIGSEGV) after a clean stop (item 4).**

## 1. Builds, fresh database, base 64

- **Builds** (`logs/build_rc.txt`, md5 in `logs/bins.txt`), into the morning's target dirs:
  - `nice_api` + `nice_jobs`: 122 s, rc 0.
  - The insertion script as a cargo package (the head's script, the head's `Cargo.lock`): 37 s, rc 0.
  - `nice_client --features gpu` (CUDA): 393 s, rc 0.
  - `--features cubecl-spirv` (Vulkan): 359 s, rc 0.
  - The bench examples were not built: item 6 compares against the morning's real-path numbers.
- **Database:** a new rootless podman container **`smoke-pg`** (`postgres:17`, 1 GB, `max_connections=60`) on
  `127.0.0.1:55433`. Database `nice_smoke` was loaded from the head's `schema/schema.sql` alone (load rc 0,
  `logs/schema.log`). `midout_job_state.last_reported_submission_id` is present (`bigint not null default 0`).
  - The load printed **no** role error: the container is new, so `web_anon` did not exist yet. There were only
    "does not exist, skipping" NOTICEs.
- **Base 64:** 100 chunks and 262,144 fields, inserted in 18.5 s (`logs/insert.log`). Field ids and `v_start` equal
  the morning's: field 1 = `37778931862957161709568`, and field 77778 is the same.
- **API:** `127.0.0.1:18700`, `DATABASE_POOL_SIZE=20`.
  - A first start with the arguments in the wrong order (database "18700") exited by itself within 5 s. Its log is
    `runs/api_wrongargs.log`.

**Method for the checks (as the morning).** At 09:01:44 I asked the API for 5 claims (bank A: fields 1–5, kept for
the Vulkan client) and aged the claimed fields by 61 min in SQL. I then asked for 1 more claim (bank C: field 1
again, kept for the crafted check) and aged them again (`logs/banks.log`). The CUDA client then got fields 1–5 as
ordinary claims.

## 2. CUDA on the RTX 3060: fields 1–5 under `--repeat`

`client.sh i2_cuda3060 nice_client_cuda cuda 1 18701 smoke-cuda3060 --repeat` ran through the pass-through relay
18701 from 09:13:34 to 09:18:54.

- **5 fields (ids 1–5, t 0–4). Every one was accepted as `canon`, with `slices` 4096.**
- `compare.py` (`runs/compare_i2_cuda.txt`) joins the client log to the stored rows: **5 fields, 0 problems.**

Against the morning's rows (`e2e-cards/eventeo/csv/nice_e2e_midout_submissions.csv`, submissions 1–5):

| field | morning (`ad3dbac6`) survivors / checked / slices | now (`02b1916a`), stored row | equal |
|---|---|---|---|
| 1 | 47,956,803,400 / 1,376,600,006 / 4096 | 47,956,803,400 / 1,376,600,006 / 4096 | yes |
| 2 | 48,153,982,105 / 1,382,847,834 / 4096 | 48,153,982,105 / 1,382,847,834 / 4096 | yes |
| 3 | 48,176,098,778 / 1,383,710,398 / 4096 | 48,176,098,778 / 1,383,710,398 / 4096 | yes |
| 4 | 48,161,175,168 / 1,383,171,241 / 4096 | 48,161,175,168 / 1,383,171,241 / 4096 | yes |
| 5 | 48,196,596,582 / 1,384,112,659 / 4096 | 48,196,596,582 / 1,384,112,659 / 4096 | yes |

Shape `4,10` both times. No nice numbers.

## 3. Vulkan checks, and one crafted disagreeing check

**Vulkan.** `client.sh i3_vk3060 nice_client_spv vk 1 18702 smoke-vk3060 --repeat` ran on the RTX 3060
(`wgpu<spirv>`, `DiscreteGpu(1)`) through relay 18702, which answered the first claims from bank A. It ran
09:19:17–09:24:23.

- The 5 fields came back as **submissions 6–10, each `recorded as a check`, `matches_canon = true`**. Fields 1–5
  are now at level 2.
- They match the canon counter for counter (`runs/compare_i3_vk.txt`: 5 fields, 0 problems).
- The counts are also equal to the morning's Vulkan rows 23–26 and 28.

**Crafted check** (`scripts/craft.py`, `runs/craft.txt`), 09:24:47. Claim `1000000000000005` (bank C, field 1) was
POSTed directly to `127.0.0.1:18700/submit/midout`. It carried the canon's counters with survivors + 1
(47,956,803,401), as user `smoke-crafted`. The API answered `200 {"submission_id":11,"status":"check"}`, the row
has `matches_canon = f`, and field 1 keeps level 2. The API logged (ANSI stripped):

```
ERROR nice_api::midout: middle-out check disagrees with its canon: base 64, field 1, claim 1000000000000005; check submission 11 (survivors 47956803401, checked 1376600006, slices 4096, 0 nice numbers); canon submission 1 (survivors 47956803400, checked 1376600006, slices 4096, 0 nice numbers). The canon is kept and the field keeps its level. search_mode="midout" user="smoke-crafted" client="3.4.9-dev" shape="4,10" nice_numbers="[]" nice_numbers_count="0" canon_user="smoke-cuda3060" canon_client="3.4.9-dev" canon_shape="4,10" canon_nice_numbers="[]" canon_nice_numbers_count="0"
```

**The jobs** (`runs/jobs.txt`):
- The next run (incremental, 09:24:54) reported it:
```
Middle-out totals: 1 fields whose check disagrees with the canon; 0 submissions with nice numbers; 0 searched fields whose canon row is missing.
ERROR: Middle-out, new since the last report (submissions 1 through 11): 1 checks disagree with their canon [submission 11 (base 64, field 1, canon 1)].
Middle-out findings reported through submission 11.
```
- The run after (incremental, 09:27:35, two more submissions in between) **did not report it again**. It printed
  only the standing totals and the cursor:
```
Middle-out totals: 1 fields whose check disagrees with the canon; 0 submissions with nice numbers; 0 searched fields whose canon row is missing.
Middle-out findings reported through submission 13.
```
- `--full` did not report it either. `last_reported_submission_id` went 0 → 11 → 13.

## 4. Stop by signal; API restart

**Signal just after a recorded submission (the fix `ffcf859c`).**
- `stop_after.sh` watched relay 18701. It saw the 5th `POST /submit/midout 200` at 09:18:54.279 and sent
  `kill -TERM 95984` (the recorded PID) at 09:18:54.347.
- The log now shows the reply before the stop:
```
[09:18:54Z INFO ] middle-out: claim 1000000000000010 recorded (submission 5, canon)
[09:18:54Z WARN ] middle-out: stop signal 15; finishing the submission in flight, then exiting
[09:18:54Z INFO ] middle-out: no submission in flight; exiting
END i2_cuda3060 rc=143
```
- The Vulkan client was stopped the same way after its 5th check (09:24:22.707). Its log shows `recorded as a
  check … (submission 10)` before the stop line too. **The fix works on both runtimes.**

**Finding (captured, not fixed): the Vulkan client exits with status 139, not 143.**
- The Vulkan client printed both stop lines and then ended with **rc=139 (SIGSEGV)** (`runs/rc.txt`). The CUDA
  client ends with 143 = 128 + 15, which is what `std::process::exit(128 + sig)` intends.
- Likely cause: `process::exit` runs the C library's exit handlers while the GPU thread is still in a Vulkan
  dispatch, and the NVIDIA Vulkan driver's teardown crashes.
- It was seen once and not repeated. The morning's Vulkan stop was a SIGKILL, so it could not show this.
- Nothing is lost (the submission was recorded and logged). But a supervisor that reads the exit status would
  see a crash. No core dump or dmesg access is available (no sudo).

**API restart mid-field** (`restart.sh`, `runs/restart.txt`). The CUDA client ran **directly** on 18700
(`i4_cuda3060`, `--repeat`).
- Its first submission (12, field 10) was recorded at 09:26:07.
- 40 s into the next field, the API (PID 76234) got `kill -TERM` at 09:26:47.06 and was gone at 09:26:47.17.
- It was restarted at 09:27:18.18 (new PID 139959).
- The field ended at 09:27:07, during the outage. Submission and claim both retried 1, 2, 4, 8 s:
  `network error (connection) … retrying in 8 s (attempt 4)`.
- Submission 13 (field 11, canon, counts equal, `runs/compare_i4_cuda.txt`) was recorded at 09:27:22.926, and the
  claim ahead (field 13) was issued at 09:27:22.910.
- The client was then stopped by its PID, rc 143.

## 5. Jobs: incremental and `--full`

Run 2 (incremental) and run 3 (`--full`) at 09:27:35–36, over 13 submissions (7 canons, 5 agreeing checks, 1
disagreeing check):

```
Middle-out submissions 1 through 13: 1 chunks recomputed, 1 updated, 1 bases updated.            (incremental)
Every middle-out chunk: 100 chunks recomputed, 0 updated, 0 bases updated.                         (--full)
```

- **The rows are the same after both.** The md5 of every chunk's (id, checked_niceonly, checked_twice, minimum_cl)
  is `531754882a8df159…` before and after `--full`.
- Chunk 1 and `bases` 64: `checked_niceonly` 1,008,806,316,530,991,104 = 7 × 2^57 (fields at level ≥ 1).
  `checked_twice` 720,575,940,379,279,360 = 5 × 2^57. `minimum_cl` 0.
- Same formula as the morning. The disagreeing check changes nothing: field 1 stays level 2 through its agreeing
  Vulkan check.
- Credit is as in the morning: credit cursor 0, no `midout` rows in `cache_search_daily_totals` (the 10,000 margin).
- Both runs exit 0 in ≤ 0.4 s.
- The line format is new since this morning: every run prints a standing-totals line and a "findings reported
  through" line (the `--full` run prints only the totals).

## 6. Seconds per field (client's "searched in", sampled CPU check on)

| backend, RTX 3060 | now: n, median (min–max) | morning |
|---|---|---|
| CUDA | 7, **61.40 s** (60.74–74.23; the two firsts, 74.23 and 67.56, include the kernel compile); steady state 5, 61.20 s | 60.00 s |
| Vulkan/SPIR-V | 5, **59.59 s** (59.44–65.59; the first includes the compile) | 58.39 s |

- **Both are about 2 % slower than the morning.** The likely reason is the machine, not the code: another agent's
  cargo build and test (`.worktrees/prs`, `research/t/prs`, hold file `keep-up.prs`) ran at load ≈ 10–11 on 6
  cores throughout, and the sampled CPU check shares those cores. In the morning the machine was quiet.
- Not separated further (no bench run).
- Claim and submit at the relay: 4–29 ms, with one outlier of 72/104 ms under that load (`runs/relay_*.log`).

## Left

- eventeo **on**, not powered off; `off_if_idle.sh --dry-run`: "stays up" (`keep-up.director`, `keep-up.prs`,
  cargo running).
- `keep-up.smoke` removed. No process of mine is running: the API and both relays were stopped by recorded PID,
  and the clients ended.
- Container **`smoke-pg`** is stopped, not removed (database `nice_smoke`). `e2e-pg` was untouched.
- Worktree `.worktrees/smoke`, binaries `research/bin/smoke`, and run dir `research/smoke` are all safe to delete.
  The rebuild went into the morning's `research/t/e2e-{srv,cuda,spv}`. One line was added to `~/SYSTEM_STATE.md`.
- Unclaimed leftovers in the database: claims on fields 6–9, 12 and 13, from the stopped clients.
