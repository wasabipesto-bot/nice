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
