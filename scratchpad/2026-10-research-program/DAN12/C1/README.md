# C1: pair-balanced level counts Q_j(32) for (n, n^2), base 32, on the Apple M4 (set up 2026-12-10)

Purpose and rules: `SKETCH.md`; brief: `BRIEF-B32.md`; audit: `NOTES.md`.

## Built
`src/pairs.c` = C8's counter with the base guard widened (12..32), the 16-field mask made explicit and the short-limb
padding generalised (needed only for bases 12/14). Helpers: `src/logtot.py`, `src/valwin.sh`, `src/windows32.txt`,
`src/run_m4_32.sh` (launcher), `src/collect32.sh` (collector, not run), `model/compare32.py`. `src/slow.py` counts the
low limb's true digits (differs from C8 for b = 12, 14 only).

Bounds (`runs/bounds32.txt`): n from 1,125,899,906,842,624 to 6,369,051,672,525,772 (11 + 21 digits), residues
mod 31 = {0, 30}, candidates **338,267,855,850,524**.

## Audit in three lines
1. Fields on the counted path are <= 12 (stage 0) or <= 14 (stages 1, 2, entered only with every field <= 2): no carry, no loss at bit 64, no borrow from the padding subtraction. This still holds with sixteen fields in one u64.
2. The side argument "total < 2^64 since b*16^14 < 2^62" does not hold for 16 fields; it is not relied on (exact path re-derives every counted verdict).
3. Constants: R = 2^60, B^21 = 2^105 < R^2, table 256 KB; nothing else needed changing.

## Validation (all before the count; sources equal by sha256 c45da3d2...a87b on ivory and the M4)
| check | result |
|---|---|
| b = 12, 14, 18, 20 in full, DIAG build (every candidate exact) vs Python reference (cand, s0, s1, pb, csum, level vector, maxp) | all equal (`runs/small_bases_C_vs_python.txt`) |
| b = 16 | no candidates (`bounds.py 16`: no length split), cannot be run |
| b = 24 in full, production build, 7,617,937,806 candidates | all chunk and root lines identical to C8's `b24.log` (`runs/b24_C1.txt`) |
| b = 32, 5 DIAG windows of 2.7e8 candidates (start, 10% region with 28 pair-balanced, 50%, 86%, end; both residue classes) | no MISMATCH; ivory == M4 on every field incl. checksum, histograms (`runs/valwin_ivory.txt`, `runs/valwin_m4.txt`) |
| production build, window w1, ivory vs M4 | identical totals (`runs/prod_w1_*.txt`) |
| b = 32 window [1650215620485924, 1650215653035924], 2.1e6 candidates, 3 pair-balanced (levels 3, 4, 6), vs `slow.py` | equal (`runs/python_window_b32.txt`) |

Not exercised at base 32: a level-0/1 root (none in any window); that path is the same code as bases 24-30.

## Frozen prediction
`model/pred_v3_b32.txt` = `edge_model2.py 32 3` (the run behind C8's `pred_v3_b30.txt`; C8's `edge_model3.py` was
written after the base-30 count; `edge_model3.py 32 3 3` is run as an equivalence check, `model/check_model3_b32.txt`).
Also v1 and v2. sha256 and time: `model/pred_done_b32.txt`, **2026-12-10T06:17:20Z**, i.e. before launch (06:17:55Z).
Model run time: 23 s (v1), 23 s (v2), ~11 min (v3), on ivory. v3: Q0 = 1594.03, Q1 = 96475.39, R_edge = 0.9914.

## Launch (M4, `justin@mayalaran`)
* Directory `~/claude/runs/pairs32-1210/` (src/, bin/, logs/). 720 pieces (`logs/pieces.txt`), `xargs -P 6`, each
  `nice -n 19 ../bin/pairs32 A Z ../logs/b32_p<i>.log 1 30`, under `caffeinate -i`. Progress: `logs/progress.txt`.
* Launched **2026-12-10T06:17:55Z**. Wrapper PID 79743 (`logs/run_m4.pid`, `logs/caffeinate.pid`), caffeinate 79745,
  xargs 79748, first counters 79791-79796 (`logs/pids_at_launch.txt`; later pieces get new PIDs). Validation PIDs
  79425-79429 (finished) in `logs/val_pids.txt`.
* After 10 min (06:28:11Z): 455 chunks, 4.886e11 candidates, **7.93e8 candidates/s** (7.6 ns per candidate per process),
  no error line. Expected finish: 338,267,855,850,524 / 7.93e8 = 4.94 days, **about 2026-12-15 05:00 UTC** (load
  elsewhere on the M4 will move it).
* Restart after an interruption: `cd ~/claude/runs/pairs32-1210/src && nohup caffeinate -i ./run_m4_32.sh > ../logs/launcher.out 2>&1 < /dev/null &`
  (finished pieces skipped by their rc=0 line; chunks done are skipped by the program). Stop only by recorded PID.

## Collect (when `progress.txt` ends with `all done`)
`bash /home/claude/projects/nice/scratchpad/2026-10-research-program/DAN12/C1/src/collect32.sh`
Writes `runs/sum_b32.txt`, `runs/roots_b32.txt`, `runs/compare_b32.out`. Deletes nothing on the M4.
