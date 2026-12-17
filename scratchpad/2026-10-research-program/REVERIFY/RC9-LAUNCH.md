# RC9: full independent recount of conjecture 9 on the M4, launched 2026-12-16 18:43:57 UTC

Brief: `BRIEF-RC9.md`. Written by the RC9 engineer, 2026-12-16 18:49 UTC.

**What runs.** Every published chunk of the conjecture-9 count (bases 27, 28, 30: 183 + 6,696 + 12,900 =
19,779 chunks, `c89/queue.txt` order, base 27 last), each recounted by the verifier's `c89/cube.c` (sha256
`b5b32285…`), full build (all four levels: exact, rep0, repmax, repother, and every hit/near-miss as an X
line). Run directory `~/claude/runs/rc9-1216/` on the M4 (`justin@mayalaran`); nothing else there touched.

**Build** (`build.sh`, record in `build.txt`): Apple clang 17.0.0 (clang-1700.0.13.5),
`cc -O2 -march=native -DB=<b> -o bin/cube<b> cube.c` (production); validation also built
`cc -O3 -march=native -DB=<b> -DHITONLY` (as eventeo's continuation) and `-DDIAG`.

**Validation (all before launch, all clean).**
- 31 chunks eventeo already recounted, output lines identical apart from the CPU field of the S line:
  10 base-27 + 2 base-28 full-build chunks (`run_cu27.log`, `run_cu28.log`) and 9 base-28 + 10 base-30
  chunks with the hit-only build (`run_h28.log`, `run_h30.log`): IDENTICAL, 0 differing.
- The full build on 30 chunks (10 per base, including those 19 hit-only chunks): levels equal to the
  published per-chunk values and X lines equal, number and code, to the published hit lists.
- The verifier's DIAG windows for the cube binaries (`diag.sh` cube part: 12 windows of 200,000 candidates
  around first/last hits and near misses, plus 4 range-end windows; exact path on every candidate): all 60
  output lines identical to eventeo's `diag.out`/`diag_ends.out`, checksums included, no MISMATCH.
- `ref.py` has no P₃ check usable here (`cube.c` needs b ≥ 25; ref's brute force is for small bases); the
  DIAG windows are the check the earlier verifier ran instead.

**Rate.** One process: 16.6 s per 2³⁰-candidate chunk (eventeo: 54 s). Six processes: 3.73 s per chunk
wall (≈ 21 s CPU per chunk; 30 chunks in 112 s); production measured 72 chunks in the first 271 s = 3.76 s.
Full set: ≈ 20.7 h, well inside the 4-day bound, so **all 19,779 chunks were launched**.
**Expected finish: about 2026-12-17 15:30 UTC.** First check at 18:48 UTC: 72 chunks done, six workers,
no error, all 72 equal to the published per-chunk values and lists.

**Driver** `driver.py` (`nohup nice -n 19 python3 -I driver.py queue.txt . bin/cube 6`): six workers;
a chunk is done when `<b>/<n0>.txt` exists (renamed from `.tmp` only after exit 0 with the chunk's S line
last); restart with the same command skips done chunks; one line per chunk in `progress.txt`, last line
`all done`; failures in `errors.txt`; log `driver.log`.

**Progress:**
`ssh justin@mayalaran 'cd ~/claude/runs/rc9-1216; wc -l < progress.txt; tail -1 progress.txt; cat errors.txt 2>/dev/null; python3 -I compare_rc9.py queue.txt pub_all.txt . . --partial | tail -5'`
(19,779 chunk lines plus `all done` at the end.)

**PIDs:** `~/claude/runs/rc9-1216/pids_at_launch.txt` (driver 10008, first workers 10010–10015);
`workers_now.txt` holds the driver and the current workers. To stop: kill the driver PID, then the PIDs in
`workers_now.txt`; restart as above.

**Collect:** from ivory, `bash REVERIFY/c89/collect_rc9.sh` (refuses unless `all done` and nothing of the
run alive; one tar stream to `c89/rc9/collected/`; sha256 of every file against the M4's; deletes
nothing; prints the eventeo commands that run `compare_rc9.py`, last line `EQUAL` or `DIFFERENT`).
`compare_rc9.py` compares every chunk with `c89/rc9/pub_all.txt` (the per-chunk levels of all 19,779 chunks,
taken from the published runs' C lines by `c89/rc9/make_pub.py`, which checks them against `queue.txt` and
`pub_cu*.txt`; its totals are 97, 1,743, 509) and with the published hit lists.

Files on ivory: `c89/rc9/` (driver, build, validation scripts and queues, `pub_all.txt`, `compare_rc9.py`,
`valcmp.py`), `c89/collect_rc9.sh`.
