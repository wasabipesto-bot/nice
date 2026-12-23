# Runs of assignment P6B (parts A and B) on the M4, `~/claude/w2-p6b/`

All runs: `nice -n 19`, detached with `nohup`, at most two of mine at a time. Kill only by these PIDs.

| run | PID | start (UTC, `date -u`) | command | outputs | finished when | expected |
|---|---|---|---|---|---|---|
| Part A test (522 bases) | 92311 | 2026-12-23 17:56:14 | `parta.py test 20261225 1 $(cat ref_failing_bases.txt)` | `parta_test_522.txt` | last line `SUMMARY classes=522 passed=…` | about 20 min |
| Part B full | 94372 (`runB.sh`) | 2026-12-23 17:57:13 | `partb.py 101 600 cert_101_809_a.txt`, then `partb.py 601 809 cert_101_809_b.txt` | `cert_101_809_{a,b}.txt` and `.summary`, `runB.log` | file `runB.finished` exists; both `.summary` files written | 4 to 8 h |
| Part A full | RUNA_PID (`runA.sh`) | RUNA_START | `parta.py run 810 1321 20261226 200 cert_810_3201_a.txt`, then `parta.py run 1322 3201 20261227 200 cert_810_3201_b.txt` | `cert_810_3201_{a,b}.txt` and `.summary`, `runA.log` | file `runA.finished` exists; both `.summary` files written | about 2 to 3 h |

Collect: copy the certificate files, `.summary` files and logs to `W2/p6b/`, fill the counts into
`W2/P6-TEMPLATES.md` §7b/§7c (placeholders PARTA_RUN, PARTB_RUN), check `ps -p <PID>` shows nothing.
