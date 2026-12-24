# Runs of assignment P6B (parts A and B) on the M4, `~/claude/w2-p6b/`

All runs: `nice -n 19`, detached with `nohup`, at most two of mine at a time. Kill only by these PIDs.

| run | PID | start (UTC, `date -u`) | command | outputs | finished when | expected |
|---|---|---|---|---|---|---|
| Part A test (522 bases) | 92311 | 2026-12-23 17:56:14 | `parta.py test 20261225 1 $(cat ref_failing_bases.txt)` | `parta_test_522.txt` | last line `SUMMARY classes=522 passed=…` | about 20 min |
| Part B full | 94372 (`runB.sh`) | 2026-12-23 17:57:13 | `partb.py 101 600 cert_101_809_a.txt`, then `partb.py 601 809 cert_101_809_b.txt` | `cert_101_809_{a,b}.txt` and `.summary`, `runB.log` | file `runB.finished` exists; both `.summary` files written | 4 to 8 h |
| Part A full | 8567 (`bash runA.sh`; its Python child 8569) | 2026-12-23 18:14:48 (started by the director after the test ended with `SUMMARY classes=522 passed=522`; busy count 3; a first start at 18:14:35 as `./runA.sh`, PID 8414, ended at once with "Permission denied": the script has no execute bit, so it is run through `bash`) | `parta.py run 810 1321 20261226 200 cert_810_3201_a.txt`, then `parta.py run 1322 3201 20261227 200 cert_810_3201_b.txt` | `cert_810_3201_{a,b}.txt` and `.summary`, `runA.log` | file `runA.finished` exists; both `.summary` files written | about 2 to 3 h |

Collect: copy the certificate files, `.summary` files and logs to `W2/p6b/`, fill the counts into
`W2/P6-TEMPLATES.md` §7b/§7c (placeholders PARTA_RUN, PARTB_RUN), check `ps -p <PID>` shows nothing.

Part A test (PID 92311): FINISHED, last line `SUMMARY classes=522 passed=522` (read by the director 2026-12-23 18:14 UTC; the process is gone).

| NOCERT step 1 | 15173 | 2026-12-23 18:28:21 | `partb_nocert.py 20261228 8 nocert_fix_1.txt nocert_snapshot_1.txt` (class (364, 264)) | `nocert_fix_1.txt` and `.summary` | summary written | FINISHED 3.9 s: CERTP, gcd = m |

At collection of Part B: `grep -h NOCERT cert_101_809_*.txt > nocert_final.txt`, drop (364, 264), run
`partb_nocert.py 20261228 8 nocert_fix_2.txt nocert_final.txt` (one process, busy count first).

Part A COLLECTED at 2026-12-23 21:06:19 UTC (`date -u`): both certificate files, summaries, `runA.log` (empty), `runA.started`, `runA.finished` copied to `W2/p6b/`; sha256 equal on both sides. Part B (PID 94372) still running, not touched.

Part B COLLECTED at 2026-12-24 00:42:13 UTC (`date -u`): `cert_101_809_{a,b}.txt`, both summaries, `runB.log` (empty), `runB.started`,
`runB.finished` copied to `W2/p6b/`. sha256 (equal on both sides):
5088c8c8babb2a356cfcc26908b9b074e1f8595c604d6e956cec7dca21e76756 cert_101_809_a.txt;
ad3c85cad406cf996e2a339b497f2ba4dbbc10544a20abf8e97018731926d0c0 cert_101_809_b.txt;
56bd75ae5d6c8a6be1f6515289b56625ad570e1a2a5a64a3ae1309dc1110a39c cert_101_809_a.txt.summary;
49f9aa10455bef3b09bb21ff319f537e0b821f2372da3a7dca3a61fbe851febb cert_101_809_b.txt.summary;
e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855 runB.log;
7be42424a29d3c1410a53bd5fe9b468ce32e5ccbf96ef479b44e50beb9e64a63 runB.finished.
Final NOCERT list = (364, 264) only, already settled (`nocert_fix_1.txt`); the NOCERT step at collection had nothing to
do and was not run. Nothing of mine runs on the M4; nothing in `~/claude/w2-p6b/` was moved or changed.
