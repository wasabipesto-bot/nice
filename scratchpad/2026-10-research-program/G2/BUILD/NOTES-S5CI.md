# Notes S5-CI: the macOS Metal parity job's 30-minute limit (2026-12-02)

Started 06:31:47 UTC; fix pushed 06:33:52 UTC.

## Cause

Not a hang, and not #278. The job runs the same tests on the same runner image as on 11-29, when it took
20 minutes; the macOS arm64 runners differ up to twofold in speed, and the slow ones now need about 31-33
minutes against a 30-minute limit set when the job took 9-16.

- `4c4432fa` is a dependabot Cargo.lock bump; #278 (`25c0a26a`, merged in `5cdb1746`) changed only the
  lavapipe job (the SPIR-V atomic comparison step). The `metal:` job is unchanged since #209 (`3fc89124`).
- Test counts: 52 (wgpu step) + 41 (MSL step) on every run since 11-29 (41 + 32 on 11-25; the middle-out
  tests added 11 + 9). Runner image `macos-26-arm64` 20261123.0526.1 on both the 20-minute and the
  cancelled runs.
- In every cancelled run the MSL step was still progressing through its last slow tests
  (`top_fd_matches_the_top_kernel`, `web_fd_matches_cpu_detailed`), the same order as the passing runs.

## Step times (build = step start to "running N tests"; tests = libtest "finished in")

| run (job) | head | wgpu build | wgpu tests (52) | MSL build | MSL tests (41) | result |
|---|---|---|---|---|---|---|
| 46267203179 | 90d58d81 | 4.6 | 6.7 | 3.3 | 5.4 | pass, 20.3 min |
| 46260095051 | ed701d6d | 6.3 | 8.6 (51) | 5.5 | 6.5 (40) | pass, 27.2 min |
| 46587384955 att 1 | 7f210a01 | 9.0 | 8.8 | 5.2 | >7.0 | cancelled at 30 |
| 46587384955 att 2 | 7f210a01 | 6.7 | 7.9 | 4.6 | 6.8 | pass, 26.3 min |
| 46809335638 | 23a032d8 | 8.4 | 8.9 | 6.0 | >6.8 | cancelled at 30 |
| 46820838515 | dbddf87c | 9.2 | 9.2 | 6.2 | >5.5 | cancelled at 30 |

Full history of the job (fork, 11-25..12-02): 16.4-29.4 min on success. Slowest runner estimate:
9.2 + 9.2 + 6.2 + ~8 (6.8 scaled by 9.2/7.9) + ~0.5 setup = ~33 min.

## Change

`eb4df1fc` on `dev/mo-server`: `timeout-minutes: 30` -> `45` on the Metal job (about 35 % over the slowest
measured demand; a real hang is still stopped at 45 instead of 6 h), comment updated with the measured
ranges. No test dropped. Not done: a cargo cache (the fork's 10 GB Actions cache is already full of the
Rust workflow's ~0.3-0.6 GB caches that churn hourly, a cold cache would not help a first run, and the two
builds are different feature sets (cubecl vs cubecl-metal), not repeated work).

## Runs

- 46825640284 (GPU Device Parity, dispatched 06:33:58 UTC on `eb4df1fc`): **success**, 07:07:07 UTC.
  lavapipe 25.7 min; Metal job queued 10 min for a runner, then 22.8 min (build 5.5 + tests 7.3 |
  build 4.0 + tests 5.8): a fast runner, so this run shows the change is harmless, not that 45 min covers
  the slowest runner (that rests on the table above). Dispatching it cancelled 46820838515 (concurrency
  group), which had already lost its Metal job at 30 min.
- Other workflow (Rust Cross-Platform Build, Test, and Release): 46820841893 on `dbddf87c` still
  in_progress at 07:07 UTC (1h10m); none on `eb4df1fc` yet. `eb4df1fc` changes only gpu-parity.yml, but
  if "green on the final head" means a run on that exact SHA, it needs its own dispatch (not done here).
  Previous: 46809339396 on `23a032d8` success.

Finished 07:07 UTC.
