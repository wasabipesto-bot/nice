# P4T runs on the M4 (`~/claude/w2-p4t/`)

| run | script | PID | started (date -u) | end marker | outputs |
|---|---|---|---|---|---|
| 1 | `run1.sh` (A at b = 30; B at 200, 199, 3·10⁸ samples each) | 36166 | 2026-12-23 22:10:54 UTC | file `DONE1` | `out_A_30.txt`, `out_B_200.txt`, `out_B_199.txt` |
| 2 | `run2.sh` (A at b = 17..29; B at 128, 102, 3·10⁸; model controls 10⁸ at 102, 128, 199, 200) | 36196 | 2026-12-23 22:11:03 UTC | file `DONE2` | `out_A_<b>.txt`, `out_B_<b>.txt`, `out_M_<b>.txt` |

Busy count read in its own call before each start: 1 (before run 1), 2 (before run 2). Both under `nice -n 19`, `nohup`.
Collection: `scp` the `out_*` files into `W2/p4t/`, then `analyze.py` on ivory (seconds).
Expected end: run 1 ≈ 20–30 min, run 2 ≈ 20–30 min (estimates from 10⁵-sample timing: 1.7 µs per sample at b = 200).

Status notes (each from `date -u` in the same call as the look):
- run 2 finished 2026-12-23 22:27:00 UTC (`DONE2`); outputs collected into `data/`.
- run 1: run A (b = 30) and run B b = 200 finished by 22:23 UTC; b = 199 still running at 22:30:08 UTC.
- 22:32:28 UTC: run 1's child `tba_samp 199` (PID 36655, child of 36166) at 9 min elapsed, 100 % CPU.
- run 1 finished 2026-12-23 22:32 UTC (`DONE1`); `out_B_199.txt` collected 22:33 UTC; `analysis_final.txt` regenerated.
- 22:33 UTC: neither PID 36166 nor 36655 exists on the M4; nothing of P4T runs anywhere.
