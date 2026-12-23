# Referee's runs on the M4 (`~/claude/w2-p6bref/ab/`): verification of Part A

Started 2026-12-23 21:05:54 UTC (`date -u` in the same call); busy count read in its own call just before: 1.
Both `nice -n 19`, `nohup`, reading the author's files in `~/claude/w2-p6b/` without changing them
(sizes at start: 1,179,376 and 6,285,512 bytes). Kill only by these PIDs.

| PID | command | log | expected |
|---|---|---|---|
| 34034 | `python3 -I verify_a.py 810 1321 ~/claude/w2-p6b/cert_810_3201_a.txt` | `verA_a.log` | ≈ 25–40 min (1,863 classes, every τ_t rebuilt) |
| 34035 | `python3 -I verify_a.py 1322 3201 ~/claude/w2-p6b/cert_810_3201_b.txt` | `verA_b.log` | ≈ 5–15 min (7,589 classes, Φ check; tau=proved needs only K ≥ 264) |

**End marker:** the last line of each log begins with `SUMMARY range …`; `ps -p 34034,34035` shows nothing.
**A pass looks like:** `verA_a.log`: `SUMMARY range 810-1321 bases 307 classes_expected 1863 present 1863 checked 1863
tau_rebuilt 1863 verified 1863 failures 0 missing 0 extra 0 duplicates 0 …`; `verA_b.log`: `SUMMARY range 1322-3201
bases 1128 classes_expected 7589 present 7589 checked 7589 … verified 7589 failures 0 missing 0 extra 0 duplicates 0 …`
and no `FAIL` or `MISSING` lines. (Whether every line of file b is `tau=proved` shows in `tau_rebuilt`: 0 if so.)
Expected end of both: about 21:45 UTC.
