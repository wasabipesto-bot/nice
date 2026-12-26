# The one detached run on the M4 (referee B, PR 186)

- Folder `~/claude/contrib-check-pr186-b/` on the M4; programs copied there: rect.c, lemmas.c, scales.py, ranks.py,
  cube.py, run.sh (all mine, from this folder). Busy count 0 before each start.
- Started 21:31:59 UTC (date -u in the same call), `nohup nice -n 19 bash run.sh > run.out`, PID 89700 in `run.pid`,
  marker `DONE` written at the end. Every program call inside is bounded (`timeout 300`, two mutant runs 600).
- Due: 21:50 UTC (estimate from a calibration of the heaviest rect case, 20 s). ONE look then.
- ONE look at 21:52:42 UTC (date -u in the same call): marker DONE present; run 21:31:58 to 21:37:25 UTC; PID 89700
  gone at 21:53 UTC. Output copied to `B/run.out` (30 KB). Nothing of mine runs on the M4 or ivory.
