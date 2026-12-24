# Level-5 gap batch on eventeo (running)

Started 2026-12-23 18:45:16 UTC (`date -u` in the same call). Host `ssh claude@eventeo`, directory
`~/research/p1t-gap/`, hold file `~/research/keep-up.p1t-gap` (created before the start; remove it only when both
workers have written their done marker and the outputs are collected).

Program: `tree5.c` (copy of `W2/p1t5-ref/tree5.c`, the level-5 referee's counter; one program, two modes; this batch uses
mode F only), compiled there with `nice -n 19 cc -O2 -w -o tree5 tree5.c`. Driver `run_gap.sh` (copy in this folder).

| worker | PID | command | primes q (b = 2q) | estimated wall (eventeo ≈ 2.5 × M4 time) |
|---|---|---|---|---|
| A | 36783 (driver; its parent subshell 36781) | `nohup bash ./run_gap.sh A 41 47 59 67 > runA.log 2>&1 < /dev/null &` | 41, 47, 59, 67 | ≈ 11 h (67 is ≈ 7 h of it) |
| B | 36784 (driver; its parent subshell 36782) | `nohup bash ./run_gap.sh B 43 53 61 > runB.log 2>&1 < /dev/null &` | 43, 53, 61 | ≈ 6 h |

Expected end: B around 01:00 UTC, A around 06:00 UTC on 2026-12-24 (estimates from `estimate_out.txt`; the eventeo
factor 2.5 is from one timing, b = 26: 0.52 s against 0.29 s on ivory).

**Collect:** `ssh claude@eventeo 'cd ~/research/p1t-gap && cat progress_A.txt progress_B.txt; ls done.* out_*.txt'`
then `scp 'claude@eventeo:research/p1t-gap/out_*.txt' 'claude@eventeo:research/p1t-gap/progress_*.txt' .` into
`W2/p1t-even/gap/`. Each `out_<q>.txt` holds the tree5 line (T1..T6, exc5 = (b − 10)T5 − T6, the level-5 family
checks) and a final `DONE rc=… wall_s=…` line; `progress_<A|B>.txt` has one line per finished q; `done.A`, `done.B`
mark the end of each worker. Level 5 holds at q iff exc5 > 0. A crashed or interrupted worker is resumed by the same
command (finished q are skipped; a partial `out_<q>.txt.part` is redone). When both `done.*` exist: collect, then
`rm ~/research/keep-up.p1t-gap`. To stop early: `kill 36783 36784` (the drivers), then the running `tree5` children (at 18:55 UTC: 36788 for q = 41,
36789 for q = 43; later ones: `ps -o pid,ppid,cmd -u claude | grep tree5`, kill only those whose parent is 36783 or
36784). Checked 18:55:11 UTC: both drivers and their tree5 (b = 82, 86) running.

Not started (above the ≈ 15 core-hour budget): the 15 primes 71 ≤ q ≤ 139, ≈ 1200 M4 core-hours by the same estimate
(q = 139 alone ≈ 270 M4 core-hours).

## After the power interruption of 2026-12-24 02:14–02:15 UTC (written by the director, 2026-12-24 02:42:24 UTC)

Both eventeo and the M4 rebooted in the same minute (eventeo's previous boot ends 02:14:22 UTC, the M4's
`kern.boottime` is 02:15:32 UTC): a power interruption. State of this batch at the cut: worker B finished (`done.B`;
q = 43, 53, 61); worker A had finished q = 41, 47, 59 and was 3 h 12 min into q = 67 (started 23:02:41 UTC), which is
lost (`out_67.txt.part` on eventeo is empty and stays there). **Collected** by the director at 02:41 UTC into
`W2/p1t-even/gap/`: `out_41.txt`, `out_43.txt`, `out_47.txt`, `out_53.txt`, `out_59.txt`, `out_61.txt`,
`progress_A.txt`, `progress_B.txt` (sha256 of the six outputs equal on both sides; each ends with `DONE rc=0`).
All six have exc5 > 0 (level 5 holds at q = 41, 43, 47, 53, 59, 61: computed by one program, one run each).
Nothing of this batch runs on eventeo any more; `~/research/keep-up.p1t-gap` removed at 02:42 UTC.

**q = 67 ran on the M4 (ended, see the last paragraph)** (`~/claude/p1t-gap/`; same `tree5.c`, sha256 `bdfa7dff…`, compiled there with
`nice -n 19 cc -O2 -w -o tree5 tree5.c`; driver `run_gap_m4.sh` = `run_gap.sh` with the directory changed, copy in
this folder): `nohup bash ./run_gap_m4.sh M 67 > runM.log 2>&1 < /dev/null &`, driver PID **1400**, started
2026-12-24 02:41:28 UTC (`date -u` in the same call; busy count 0 read in its own call at 02:40 UTC). Expected end
about 05:30 UTC (≈ 7 h on eventeo ÷ 2.5). **End marker:** `~/claude/p1t-gap/done.M`; result in `out_67.txt`
(last line `DONE rc=0 …`) and `progress_M.txt`. Collect: `scp '<M4>:claude/p1t-gap/out_67.txt'
'<M4>:claude/p1t-gap/progress_M.txt' W2/p1t-even/gap/`. To stop: `kill 1400`, then its `tree5` child
(`ps -o pid,ppid,command | grep tree5`, only the one whose parent is 1400).

**q = 67 ended** (written by the director, 2026-12-24 05:33 UTC): the M4 run finished at 04:50:52 UTC
(`done.M`; `out_67.txt` ends with `DONE rc=0 wall_s=7764`). Collected at 05:15 UTC into `W2/p1t-even/gap/`
(`out_67.txt` sha256 `7cb2ddb9…`, `progress_M.txt` `44580caa…`, equal on both sides). Result: exc5 = 304950671155 > 0,
failviol = 0, twocapviol = 0, failclassfam = 184342: level 5 holds at q = 67 (one program, one run). Nothing of
this batch runs anywhere. Not started: the 15 primes 71 ≤ q ≤ 139.
