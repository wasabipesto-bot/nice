# P4T2 runs on the M4 (`~/claude/w2-p4t2/`)

| run | script | PID | started (date -u) | end marker | outputs |
|---|---|---|---|---|---|
| 1 | `run.sh`: `topk.py b 1000000 1` for b = 1002, 1003, 2003, 2004 in sequence | 43359 | 2026-12-24 00:55:37 UTC | file `DONE` | `out_topk_<b>.txt` |

Busy count read in its own call before the start: 1 (an earlier reading, before two < 1 s timing runs: 2).
One process, `nice -n 19`, `nohup`. Expected duration ≈ 6–10 min (timing: 0.09 s per 10³ samples at b = 2003).
Collection: `scp` the four outputs into `W2/p4t2/`.

- Run 1 finished 2026-12-24 00:59:02 UTC (`DONE`); outputs collected 01:00 UTC.
- Run 2: `params_u3.py` (arithmetic for Theorem U3, full grid over R′ and k₀; moved off ivory because the full grid
  takes minutes), PID 43903, started 2026-12-24 01:01:36 UTC, end marker `DONE2`, output `params_u3_out.txt`.
  Busy count read in its own call before the start: 2.
- Run 2 finished 2026-12-24 01:01:50 UTC (`DONE2`); output collected 01:05 UTC. Nothing of P4T2 runs (checked 01:06 UTC).
