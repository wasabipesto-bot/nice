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

# Part B verification (started 2026-12-24)

Busy count read in its own call before each start (0, then 1). Both runs `nohup nice -n 19 sh -c "python3 -I
verify_b.py exact LO HI <the three files> > LOG; date -u > DONE"`, reading the author's files in `~/claude/w2-p6b/`
without changing them (sizes at start: `cert_101_809_a.txt` 3,031,246, `cert_101_809_b.txt` 2,604,854,
`nocert_fix_1.txt` 41,782 bytes). Mode exact: every stored determinant recomputed exactly (CRT past the Hadamard bound).
Kill only by these PIDs (the sh parent; its python child is the next PID).

| PID (sh / python) | start (UTC, `date -u`) | range | log | end marker | expected |
|---|---|---|---|---|---|
| 40017 / 40018 | 00:43:23 (first call 00:42:..; start confirmed 00:43:29 at 6 s elapsed) | 705–809 (63 bases, 316 classes) | `verB_705_809.log` | `verB_705_809.done` | ≈ 4 h |
| 40063 / 40064 | 00:43:38 | 101–704 (362 bases, 1,829 classes) | `verB_101_704.log` | `verB_101_704.done` | ≈ 4 h |

Expected end of both: about 04:45 UTC (estimate from the snapshot run, 761 s for 101–393, scaled by m⁴; uncertain
by a factor of about 1.5). **A pass:** last log line `SUMMARY mode exact range … verified N failures 0 missing 0 extra 0
duplicates 0 …` with N = 1,829 and 316; no `FAIL` line. Completeness was already printed at the start of both logs:
classes expected 1,829 + 316 = 2,145, present 2,145, missing 0, extra 0, duplicates 0 (the NOCERT line of (364, 264)
is resolved by the CERTP line of `nocert_fix_1.txt`).

# Part B verification, second start (after the reboot of 02:15 UTC)

The first runs (PIDs 40018, 40064) died with the M4's reboot at 02:15:32 UTC. Their logs are kept unchanged as
`verB_101_704.log.cut1` (39,463 bytes, last line `CLASS 593 407 ok …`) and `verB_705_809.log.cut1` (4,817 bytes, last
line `CLASS 757 441 ok …`); copies in `W2/p6b-ref/ab/`.

**What is skipped and on what evidence.** `split_b.py 4 rerun_ verB_101_704.log.cut1 verB_705_809.log.cut1` (ivory,
wrapper, output `split_b_out.txt`):
- the expected classes come from my own enumeration (2,145);
- a class counts as done only if a cut log has a complete, newline-terminated line `CLASS b r ok s=… …s` (1,645
  classes, listed with their log in `rerun_done_cut1.txt`);
- the remaining 500 classes are split into four lists by base, of equal estimated weight (m⁴ per class):
  `rerun_1.spec` … `rerun_4.spec`.

The verifier is unchanged: it is told the lists through its existing `--sample` option. Completeness (missing, extra,
duplicate) is still checked over the whole base range of each run.

Busy count read in its own call before each start: 1, 2, 3, 4 (the other line's PID 1400 counts as one). Each run:
`nohup nice -n 19 sh -c "python3 -I verify_b.py exact LO HI <three files> --sample rerun_i.spec > LOG; date -u > DONE"`.

| sh / python PID | start (UTC) | bases | classes to check | log | end marker |
|---|---|---|---|---|---|
| 1470 / 1471 | 02:42:33 | 594–652 | 194 | `verB2_g1.log` | `verB2_g1.done` |
| 1498 / 1499 | 02:42:40 | 653–697 | 144 | `verB2_g2.log` | `verB2_g2.done` |
| 1529 / 1530 | 02:42:48 | 698–785 (all classes of 698–704 and 758–785; 757 r > 441 too) | 88 | `verB2_g3.log` | `verB2_g3.done` |
| 1561 / 1562 | 02:42:57 | 788–809 | 74 | `verB2_g4.log` | `verB2_g4.done` |

**Expected end:** about 03:45–04:00 UTC. From the first runs' speed, about 4 core-hours of work remained before the
reboot, split four ways.

**Pass lines** (the last line of each log):
- `SUMMARY mode exact range 594-652 … checked 194 verified 194 failures 0 missing 0 extra 0 duplicates 0 …`
- `SUMMARY mode exact range 653-697 … checked 144 verified 144 failures 0 …`
- `SUMMARY mode exact range 698-785 … checked 88 verified 88 failures 0 …`
- `SUMMARY mode exact range 788-809 … checked 74 verified 74 failures 0 …`

No `FAIL` line in any of them. The final tally names, per class, which log carries its `ok` line:
1,645 + 194 + 144 + 88 + 74 = 2,145.
