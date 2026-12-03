# S6 final: the end-to-end proof repeated at `dd8d9188` (2026-12-03)

Brief: `G2/BUILD/BRIEF-S6FINAL.md`. Times from `date -u` (ivory and eventeo agree): started 08:49:10, last run
09:01:05, hold file `~/research/keep-up.s6` created 08:49:20 and removed 09:01:49 UTC. **Nothing in the repository
changed**: no commit, no push, no edit, no worktree. All outputs are in `G2/BUILD/s6final/` (copied from
`eventeo:~/research/s6f/out`).

## Setup (eventeo, local only)

- **Source:** `git archive dd8d9188` (commit `dd8d91880100…`, 07:15:51 UTC) unpacked to `eventeo:~/research/s6f/src`.
  No worktree used or created. I did not use the `p3db` job's worktree, target, container or port (55436). The
  `p6s` worktree and `t/p6s` target (also at `dd8d9188`) were left alone too: I could not tell whether something
  was still using them.
- **Builds:** new target directory `~/research/t/s6f`, **debug** (as S3a), default features (CPU only, no CubeCL),
  `NICE_BUILD_SHA=dd8d9188`, `cargo build --locked -p nice_api -p nice_jobs -p nice_client` exited 0 at 08:54:01, and
  the client's tests built (`--no-run`) at 08:55:04. eventeo has no `rust-script`, so each of the two insertion
  scripts was built unchanged as `src/main.rs` of its own package, with a `Cargo.toml` that copies the script's
  dependency header and `dd8d9188`'s `Cargo.lock` (the way `~/research/prs/stack3.sh` does it), in target
  `~/research/t/s6f-ins`. Both builds exited 0.
- **Database:** a new rootless container **`s6f-pg`** (`postgres:17`) on **127.0.0.1:55437**. I loaded each database
  from `dd8d9188`'s `schema/schema.sql`. `s6f_small` loaded with 0 errors. Every later database printed one error
  line, `role "web_anon" already exists`, which is expected because roles are shared across the whole cluster. Into
  each database I inserted bases 10 (`midout:0,1,0`), 12 and 13 (`midout:1,2,1`) with
  `insert_midout_fields --any-coordinate` (rc 0 each), giving 10 + 12 + 13 = 35 fields and 35 chunks.
- **Processes:** APIs on 127.0.0.1:18710 (items 1 and 3), 18711 (the restart test's own), 18713 (refusals) and 18714
  (item 3, second pass), plus the recording proxies on 18712 and 18715. Each was stopped by its recorded PID. Every
  client was given `--api-base http://127.0.0.1:…` explicitly, and `env.sh` points the default at the closed port
  127.0.0.1:9. Nothing contacted production.

Scripts: `s6final/s6f.sh` (build, db, item1, refusals), `s6final/old.sh` and `s6final/old2.sh` (item 3).

## Table

| item | command | S6 result (dd8d9188) | S3a result (dbddf87c, plus S4-fix2 for refusals) |
|---|---|---|---|
| 1 client tests on a local stack | `NICE_TEST_MIDOUT_DB=postgres://nice:nice@127.0.0.1:55437/s6f_small NICE_TEST_MIDOUT_API=http://127.0.0.1:18710 NICE_TEST_MIDOUT_JOBS=…/t/s6f/debug/nice_jobs NICE_TEST_MIDOUT_API_BIN=…/t/s6f/debug/nice_api NICE_TEST_MIDOUT_API_PORT=18711 cargo test --locked -p nice_client -- --test-threads 1 --nocapture local_api` | **exit 0, 3 passed, 0 failed, 0 ignored, 46 filtered out, 0 SKIPPED lines**, 63.7 s (08:56:44–08:57:47) | pass (3 tests) |
| 1a every field of 10/12/13 | (the same run) `every_field_of_three_small_bases_through_the_local_api` | ok: 35 searched, 35 `canon`, "35 fields, 3 survivors, 3 checked; base 10's 69 recorded"; jobs: "35 chunks recomputed, 35 updated, 3 bases updated", WARN "submission 10 (base 10, field 10): ["69"]" | same counts and messages |
| 1b brute force = CPU reference | `the_brute_force_equals_the_cpu_reference_on_bases_20_and_24` | ok: base 20, 584 survivors in 20 fields; base 24, 519 in 24 | the same numbers |
| 4 restart test (item 1's) | `the_api_killed_and_restarted_mid_run` | ok: API PIDs 1482214, 1482241 and 1482264 started; SIGKILL at 08:56:48.370 and 08:56:57.574. Retries at 1/2/4 s. Claims …035 and …038 came back "already recorded … a reply had been lost". First run 33 searched; fields held by lost claims [3, 6]; second run 2 searched | ok: same shape (2× `already_recorded`, fields [3, 6], 33 + 2) |
| 1c the database read by me | psql, below | 69 at base 10 present, the canon; 35/35 fields searched; consistency queries all 0; jobs show the finding | 69 present (submission 324 in `nice_s3a`) |
| 2 refusals | `python3 -I refusals.py http://127.0.0.1:18713 postgres://nice:nice@127.0.0.1:55437/s6f_refusals` (script unchanged, md5 `04757ef4…`) | **exit 0, 79 of 79 as expected**, 08:58:40–08:58:58 | 79 of 79 (S4-fix2, `refusals-s4fix2.out`); 68 of 68 in the original S3a |
| 4 late / duplicate / aged claim re-issued | the cases inside `refusals.py` | all PASS. Row 6: an identical resubmission gets `already_recorded` with the same id, and other counters or username get 409. (a): the late first holder gets `canon` and the second gets `check`, level 2. (b): the late holder with a different result gets `check`, `matches_canon` false, level 1. (c): the never-submitting first holder leaves the field not re-issued. (d) passes. (f): 10 of 10 simultaneous pairs got one `canon` and one `check` | the same |
| 3 old modes, pass 1 | `old.sh`: base 17 (`insert_new_fields --field-size 5e2`, 16 fields) added to **item 1's `s6f_small`** while its API (started before base 17 existed) kept running; then `nice_client {detailed×3, niceonly×3, detailed, niceonly, [age all claims 2 h], detailed, niceonly, detailed} -u s6f -t 1 --api-max-retries 3 -n` through proxy 18712; crafted requests; jobs | 7 runs exit 0 (every detailed, the last niceonly), 4 exit 1. Every niceonly before the aging got **500 "Could not find any niceonly field!"** (see Differences); jobs rc 0 / `--full` rc 0 | (no equivalent: S3a's API always started after base 17 was inserted) |
| 3 old modes, pass 2 (as S3a) | `old2.sh` on a fresh `s6f_old` (schema, the 3 midout bases, base 17), **API 18714 started after insertion**; the same sequence through proxy 18715 | runs 1–3 and 7 (detailed) exit 1 with 503 "every candidate is held"; niceonly 1–4 and the later runs exit 0. **Normalized HTTP transcript (51 lines, 34 exchanges) identical to S3a's `old-p1/head-http-normalized.txt` apart from the username** (`s6f` vs `s3a`; diff rc 0 once that is mapped). `bases` row 17 after `--full` = S3a's (detailed 1000, niceonly 2500, cl 0, numbers []); jobs rc 0 / 0 | p1 head side: the same 503s, the same claims 1–7, the same bodies |
| 3 `GET /claim/niceonly` etc. shape | from the transcripts | `{"claim_id":1,"base":17,"range_start":4913,"range_end":5413,"range_size":500}`; `/ping` → `pong`; `/` and 404 list `/claim/midout` and `/submit/midout`; `/claim/validate` → 500 "Record not found"; bad JSON / unknown id → 400 | identical |
| 5 help texts | `nice_client --help`, `nice_client midout --help` (`t/s6f/debug`, `nice_client 3.4.9-dev`) | both exit 0, **byte-identical** (md5 `c0a35c6a…`), pasted below | not recorded in S3a |

Not run (not in this brief or not in S3a's item list): the site in a browser (S3a item 5), the full workspace suite,
`just lint`, CI, the 503 cut-off check S3a ran outside `refusals.py`, and the comparison against origin/main's
binaries. The brief asked for the old modes of the `dd8d9188` client against this API, so I compared against S3a's
record instead.

## The database rows (read by me, 08:58:28 and again at 09:01:05 UTC)

`postgres://nice:nice@127.0.0.1:55437/s6f_small`. The local_api tests ran in name order, so the restart test (which
resets the bases) ran after the whole-search test, and the 69 row now present is the restart test's:

```
 id |     claim_id     | field_id | base_id |  coordinate  | v_start | v_size | n_count | numbers | survivors | checked | slices | shape | matches_canon | is_canon | check_level
 43 | 1000000000000044 |       10 |      10 | midout:0,1,0 |     101 |      6 |       6 | ["69"]  |         1 |       1 |      1 | 0,2   |  (NULL)       | t        |           1
```

Only this one submission has nice numbers. Field 10 is base 10's field of last digit 9 (`v_start` 101), and this
submission is its canon (`canon_submission_id = 43`, `matches_canon` NULL).

- Per base, fields / searched / min level / max level / without a canon: **10: 10/10/1/1/0, 12: 12/12/1/1/0,
  13: 13/13/1/1/0**.
- Consistency queries, each 0: a field at level ≥ 1 whose canon is missing, belongs to another field or has
  `matches_canon` set; a field with more than one canon; a submission whose field is not its claim's field.
- 37 claims and 35 submissions, 3 survivors in all. The 2 claims without a submission are the restart test's lost
  replies (…037 on field 3, …040 on field 6).
- The restart test does not run the jobs, so the `bases` progress was 0 right after the tests. I then ran
  `nice_jobs` once on that state (rc 0, `s6final/jobs-after-item1.log`): "Middle-out submissions 1 through 70: 35
  chunks recomputed, 35 updated, 3 bases updated", "1 submissions with nice numbers", **WARN "… submission 43
  (base 10, field 10): ["69"]"**.
- After that: bases 10/12/13 `checked_niceonly` = 53/186/212 = `range_size`, `minimum_cl` 1, `checked_detailed` 0,
  `numbers` []; each chunk's `checked_niceonly` = its `range_size` (0 mismatches), `checked_twice` 0;
  `midout_job_state` `last_submission_id` 0 (the 10,000-id margin, as in S3a) and `last_reported_submission_id` 70.
- Item 3 then added base 17 (16 n-range fields, 7 claims and submissions from pass 1) and ran the jobs twice more.
  Base 17 ends at detailed 3000, niceonly 3000, cl 0. The midout rows above did not change.

## Differences from S3a, and why

1. **Pass 1 of item 3: niceonly got 500 until the claims were aged.** The API on 18710 started before base 17
   existed, so its startup prefill found no n-range fields (log: "Bulk claim returned no fields" for every queue at
   08:56:39). The first detailed request at 08:59:05 refilled the detailed queues, which bulk-claimed base 17's
   fields. Every niceonly request then found no claimable field ("Niceonly queue exhausted, falling back to direct
   database claim", then the 500 "Could not find any niceonly field!"; the same text is at
   `api/src/main.rs:216` in origin/main `4c4432fa`). Once the claims were aged, the later niceonly run succeeded.
   This is the queue-holding behaviour S3a already listed as found outside the branch (§8 item 3, "a fresh base's
   first detailed claims answer 503 while the API's queues hold its fields"), seen here from the other side
   because of the start order. The midout code does not cause it. I did not fix it. Pass 2, with the API started
   after the insertion as in S3a, reproduces S3a exactly.
2. The crafted `/submit` resubmissions of claim 1 answer **422 "Unique distribution must be present for detailed
   searches."** in pass 1, because claim 1 was a detailed claim there. In pass 2 and in S3a, claim 1 was niceonly
   and both answer 200 `"OK"`.
3. The 69 submission id is 43 (restart test) and not 10 (first test), because the restart test resets and searches
   again. S3a's `nice_s3a` had the same order.
4. The client used for item 3 is `dd8d9188`'s own build, as the brief asks. S3a used origin/main's client against
   both APIs. The transcripts match anyway.

**No failure of the branch was found.**

## Help texts (`~/research/t/s6f/debug/nice_client`, default features, 09:00:56 UTC)

`nice_client midout --help` prints exactly what `nice_client --help` prints (`cmp` reports no difference): `MODE` is
a positional value and not a subcommand, so `--help` after it prints the program's help. Both are below as one
block:

```
a client for distributed search of square-cube pandigitals

Usage: nice_client [OPTIONS] [MODE]

Arguments:
  [MODE]
          The checkout mode to use

          Possible values:
          - detailed: Get detailed stats on all numbers, important for long-term analytics
          - niceonly: Implements optimizations to speed up the search by many orders of magnitude. Does not keep statistics and cannot be quickly verified
          - midout:   Search middle-out fields (bases 64 and 65) on a GPU. Needs a server that offers middle-out fields and a build with a `CubeCL` backend

          [env: NICE_MODE=]
          [default: detailed]

Options:
      --api-base <API_BASE>
          The base API URL to connect to

          [env: NICE_API_BASE=http://127.0.0.1:9]
          [default: https://api.nicenumbers.net]

      --api-max-retries <API_MAX_RETRIES>
          If an API call encounters a retryable error, retry with exponential backoff this many times

          [env: NICE_API_MAX_RETRIES=]
          [default: 10]

  -u, --username <USERNAME>
          The username to send alongside your contribution

          [env: NICE_USERNAME=]
          [default: anonymous]

  -r, --repeat
          Run indefinitely with the current settings

          [env: NICE_REPEAT=]

  -n, --no-progress
          Hide the progress bar

          [env: NICE_NO_PROGRESS=]

  -t, --threads <THREADS>
          Run parallel with this many threads. 0 means every logical CPU the process can see

          [env: NICE_THREADS=]
          [default: 4]

      --prefetch-seconds <PREFETCH_SECONDS>
          Keep roughly this many seconds of work claimed ahead of the processor. Set to 0 to force the old single-field prefetch

          [env: NICE_PREFETCH_SECONDS=]
          [default: 2]

      --prefetch-max <PREFETCH_MAX>
          Never hold more than this many claimed fields at once

          [env: NICE_PREFETCH_MAX=]
          [default: 16]

      --prefetch-concurrency <PREFETCH_CONCURRENCY>
          Allow this many claim requests to be in flight at once

          [env: NICE_PREFETCH_CONCURRENCY=]
          [default: 4]

  -b, --benchmark
          Run an offline benchmark sweep and print a detailed report. Implied by the other --benchmark-* options

          [env: NICE_BENCHMARK=]

      --benchmark-secs <BENCHMARK_SECS>
          Approximate time budget for the benchmark sweep, in seconds

          [env: NICE_BENCHMARK_SECS=]
          [default: 10]

      --benchmark-upload
          Upload benchmark results without prompting

          [env: NICE_BENCHMARK_UPLOAD=]

      --benchmark-json
          Print the benchmark report as machine-readable JSON instead of the table; everything else (progress, upload chatter) moves to stderr so stdout is exactly one JSON document

          [env: NICE_BENCHMARK_JSON=]

      --telemetry
          Attach hardware/config telemetry to each submission

          [env: NICE_TELEMETRY=]

      --validate
          Validate results against the server before submitting

          [env: NICE_VALIDATE=]

      --gpu
          Use GPU acceleration (requires a build with the gpu feature). Implied by the other --gpu-* options

          [env: NICE_GPU=]

      --gpu-device <GPU_DEVICE>
          GPU device to use (0 for first GPU, 1 for second, etc.)

          [env: NICE_GPU_DEVICE=]
          [default: 0]

      --gpu-backend <GPU_BACKEND>
          Which GPU backend to use with --gpu

          Possible values:
          - auto:        Fastest measured order: `cubecl-cuda`, `cubecl`, then CUDA, in both modes
          - cuda:        NVIDIA only; requires the CUDA toolkit at runtime for NVRTC. In niceonly, fields the overlap join takes run on `CubeCL`'s CUDA runtime beside it (in builds with `cubecl-cuda`)
          - cubecl:      `CubeCL` over wgpu: kernels written in Rust, JIT-specialized per base
          - cubecl-cuda: `CubeCL` over its native CUDA runtime (needs the `cubecl-cuda` feature and, like `cuda`, the CUDA toolkit at runtime for NVRTC)
          - cubecl-hip:  `CubeCL` over its native HIP runtime (AMD; needs the `cubecl-hip` feature, which links against `ROCm` at build time). Never chosen by `auto`

          [env: NICE_GPU_BACKEND=]
          [default: auto]

      --gpu-wgpu-device <GPU_WGPU_DEVICE>
          Which wgpu adapter the `CubeCL` backend uses, in `CubeCL`'s device spelling: `DiscreteGpu(0)`, `IntegratedGpu(1)`, `Cpu`, ... Unset picks the best adapter. This exists because --gpu-device indexes a per-backend namespace (CUDA ordinals != wgpu adapters), so on a multi-GPU box no single number is right for every backend; the chosen adapter and its graphics API are always logged

          [env: NICE_GPU_WGPU_DEVICE=]

  -l, --log-level <LOG_LEVEL>
          Set the log level (overrides `RUST_LOG` environment variable)

          [env: NICE_LOG_LEVEL=]
          [possible values: off, error, warn, info, debug, trace]

  -h, --help
          Print help (see a summary with '-h')

  -V, --version
          Print version
```

(The `[env: NICE_API_BASE=http://127.0.0.1:9]` is eventeo's `env.sh` value showing through. clap prints the
current value of each variable.)

## State left

- **Running: container `s6f-pg` on eventeo, 127.0.0.1:55437.** The item 1 database, with the 69 row:
  **`postgres://nice:nice@127.0.0.1:55437/s6f_small`** (from ivory: `ssh claude@eventeo` and then `psql` from
  `~/research/prs/pgbin`). The same container also holds `s6f_refusals` (item 2's end state) and `s6f_old` (item 3
  pass 2).
- **Stopped, each by its PID:** APIs 1482037 (18710), 1482663 (18713) and 1483991 (18714), and both proxies. The
  restart test stopped its own APIs. Nothing of mine is still running.
- **Left on disk:** `eventeo:~/research/s6f` (source archive, scripts, outputs, the two insertion packages) and the
  targets `~/research/t/s6f` and `t/s6f-ins`. Free space on eventeo's `/` is 41 GB.
- The hold file `keep-up.s6` is removed. eventeo is still on (other hold files: `keep-up.director`, `keep-up.prs`).
