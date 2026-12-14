# XII-6 prime-m run: every base b = m + 1 with m prime, 1,000,000 < m < 6,880,923 (started 2026-12-14 09:48:29 UTC)

Conjecture 12 for the primes not covered elsewhere: below 10⁶ by `../run1e6/` (`MERGE.txt` VERIFIED), from 6,880,923
by the written theorem (and from 2²⁴ by Lean). This run decides each base of the gap completely with the unmodified
exact program `../bridge.c` (scheme, exactness, output format: `../NOTES.md`).

**Bases: 390,565**, from b = 1,000,004 (m = 1,000,003) to b = 6,880,892 (m = 6,880,891); Σ b = 1,516,868,425,206;
400 blocks of equal Σ b (3,699 bases in the first block, 551 in the last). The list is made by `mkbases.py`
(bytearray sieve) and checked by `merge.py` against a different (odd-only) sieve; both agree (390,565 bases).

## Where it runs

eventeo (`ssh claude@eventeo`), directory `~/research/xii6prime/`:

| what | path |
|---|---|
| program | `bridge.c` sha256 `20209ec8…9473671` (= `../bridge.c`), `bridge` built there with `cc -O2 -Wall -o bridge bridge.c` (gcc 14.2.0), sha256 `dc58c2ff…95277fe5ef` (= `~/research/bridge6/bridge`, the binary of the 10⁶ run); `SHA256SUMS` |
| scripts | `mkbases.py`, `worker.sh`, `start.sh`, `stop.sh`, `progress.py`, `merge.py` (copies here) |
| run directory | `run/`: `bases.txt`, `blocks.txt` (`idx nbases first last sum_b`), `blocks/NNNN.txt`, `range.txt` (`1000000 6880923`) |
| outputs | `run/done/blk_NNNN.out.gz` (complete blocks only), `run/out/blk_NNNN.out.tmp` (block in progress) |
| claims | `run/claims/NNNN/owner` (atomic `mkdir`) |
| logs | `run/logs/worker.I.log` (block done/FAIL lines), `run/logs/times.I.txt` (`b wall-seconds` per base), `run/logs/nohup.I.log`, `run/logs/start.txt` |
| PIDs | `~/research/xii6prime/PIDS` (every worker ever started, with run directory and time; the validation runs' workers are there too, all finished) |
| hold file | `~/research/keep-up.w51` (the director's; must stay while the run is going) |

**Workers (first start): PIDs 109467, 109479, 109493, 109512, 109530** (workers 0–4, `nice -n 19`, `setsid nohup`).

Per base, a worker runs `bridge run b b+1` (`b ≢ 1 mod 5` always holds: m prime ≠ 5) and appends its complete output
to the block's `.tmp`; the base counts only with exit 0 and last line `DONE b b+1`. A block whose every base is there
is gzipped to `done/blk_NNNN.out.gz.tmp` and renamed. A failed base stops its block (`FAIL` in the worker log, the
partial file kept as `out/*.failed`, the claim kept until a restart); the worker goes on to the next block.

Output kept: everything the program prints for each base (for prime m, so far always one `S` line plus `DONE`;
`E`/`P`/`W` lines would appear for digits with an end ≥ ⌈L/2⌉, pairs, words). Measured 150 bytes per base, 25 bytes
gzipped: **≈ 59 MB raw, ≈ 10 MB compressed** in all.

## Progress (one command, from ivory)

    ssh claude@eventeo 'python3 -I ~/research/xii6prime/progress.py ~/research/xii6prime/run'

It rewrites and prints `run/progress.txt`: blocks and bases done, bases finished inside running blocks, the cost
fraction done (by Σ b), and the completion time at the mean rate since the last (re)start. The last line is
`all done` exactly when all 400 blocks are complete. Workers also rewrite it after every block. Alive?

    ssh claude@eventeo 'cd ~/research/xii6prime; tail -5 PIDS; for p in $(tail -5 PIDS | cut -d" " -f1); do ps -o pid=,ni=,etimes=,cmd= -p $p; done; grep -h FAIL run/logs/worker.*.log'

## Stop and resume (by PID only)

    ssh claude@eventeo 'cd ~/research/xii6prime && ./stop.sh'           # kills each live worker listed in PIDS
    ssh claude@eventeo 'cd ~/research/xii6prime && ./start.sh run 5'     # resume

`stop.sh` sends SIGTERM to each PID in `PIDS` whose command line is `worker.sh`; the worker kills the `bridge` it is
waiting for and exits. `start.sh` refuses while any worker in `PIDS` is alive; otherwise it clears the claims of
incomplete blocks, deletes their `.tmp`, moves `*.failed` to `logs/failed/`, records the new start in `logs/start.txt`
and appends the new PIDs to `PIDS`. Complete blocks are never re-run; an interrupted block re-runs from its first base
(≤ 48 minutes lost per worker). After a power loss: wake eventeo (`~/.local/bin/wake-eventeo` on ivory), check that
`keep-up.w51` (or a hold of your own) exists, then `start.sh run 5`.

## Merge and verify (when `progress.txt` ends with `all done`)

    ssh claude@eventeo 'cd ~/research/xii6prime && python3 -I merge.py run > run/MERGE.txt; echo exit=$?; tail -20 run/MERGE.txt'

(about 400 gzip files, 59 MB of text: run it on eventeo, or copy `run/` here and run it under the ivory rules.)
`merge.py` checks: the base list is exactly {p + 1 : p prime, 10⁶ < p < 6,880,923} by its own sieve and is
partitioned by the blocks in order; every block file exists and holds, for each of its bases in order, output ending
with `DONE b b+1`; each base has exactly one `S` line, no line other than E/P/W/S/DONE (an error line), the FNV-1a
checksum recomputes, the counts pairs/cong/nice agree, `bad=0`, no `SELFCHECK-FAIL`. It prints totals (bases, pass-2
bases, E lines, end-passing pairs, words enumerated, words through the congruence, error lines), pairs and
congruence words by class (g, τ) of (a, c) (CLS4 convention, as `../pairs_classes.py`), every NICE word in full
(base, digits a, c and run lengths u, v), `NICE two-run words found: N`, and `VERIFIED` (exit 0) or `FAILED`.
Expected: `bases verified 390565 of 390565`, `NICE two-run words found: 0`, `VERIFIED`. With the argument `partial`
it verifies the blocks present and only counts the missing ones.

## Validation (2026-12-14 09:45–09:48 UTC, eventeo; outputs in `val/`)

- (a) 12 bases b = m + 1, m prime, spread over (10⁵, 10⁶) (`val/pick_a.py`; 100,004 … 925,020): the run's output
  (`val/a_out.txt`, through `worker.sh`) is **byte-identical** to the 10⁶ run's lines for those bases
  (`val/a_ref.txt`, from `../run1e6/`). Every prime-m base below 10⁶ in that run (68,906) has only its `S` line: no
  E, P or W line, no pass 2; so the comparison is of the S lines (counts, cuts, checksums).
- (b) 6 bases spread over the new range (1,000,004; 2,176,034; 3,352,004; 4,528,010; 5,704,004; 6,880,808): complete,
  `bad=0`, merge VERIFIED (`val/eventeo/b/`). CPU time alone (`val/eventeo/b_cpu/times.txt`, user s):
  0.466, 1.018, 1.567, 2.106, 2.680, 3.233: **k = 4.68·10⁻⁷ s per unit of b** (each base within 1 % of it); a
  second, separate run gave byte-identical output. Lower than the 6.0·10⁻⁷ of `../../XII9/NOTES.md`, which was a mix
  with composite m and pass-2 bases; here every base has one survivor per side and no pass 2.
- Machinery: stop by PID mid-block and resume (`val/eventeo/c/`: the interrupted block re-ran, merge VERIFIED);
  `merge.py` FAILED as it should on a flipped checksum digit, an inserted error line, a missing block, and a base
  list that no longer matches the blocks; on three composite bases with E/P/W lines (`val/d_*`) the output is
  byte-identical to `../run1e6/` and the class tables print (FAILED there only because m is not prime).

## Rate and expected completion

Under the real load (five workers at nice 19 plus two other agents' processes at nice 10 on the six cores), first
8 minutes: 2,854 bases, **7.54·10⁻⁷ wall-s per unit of b per worker** (1.61× the single-process CPU constant: the
FX-6300's paired cores share front end and FPU, the same factor as the 10⁶ run). Total 1.517·10¹² × 7.54·10⁻⁷ / 5
≈ 63.5 h: **expected completion ≈ 2026-12-17 01:30 UTC** (±6 h: other agents at higher priority make it later, an
idle box earlier). One block ≈ 48 minutes; the first five blocks are due ≈ 10:35 UTC on 12-14.

Afterwards: merge as above; record the totals; then the hold (`keep-up.w51`) is the director's to release.
