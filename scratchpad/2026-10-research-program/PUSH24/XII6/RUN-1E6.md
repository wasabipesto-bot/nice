# XII-6 bridge run 100,001…1,000,000 on eventeo (started 2026-12-13 14:45:25 UTC)

Runs `bridge.c` (this directory, sha256 `20209ec8…9473671`, identical on both hosts) for every base
b ∈ [100,001, 1,000,001), b ≢ 1 mod 5, as 360 pieces on six worker processes. Scheme, exactness and validation:
`NOTES.md`. Nothing on eventeo is pushed anywhere.

## Where everything is (eventeo, `ssh claude@eventeo`)

| what | path |
|---|---|
| working directory | `~/research/bridge6/` |
| binary | `bridge` (`cc -O2 -Wall -o bridge bridge.c`, gcc 14.2, no `-march`) |
| piece list | `pieces.txt` (360 lines `lo hi`, cost-balanced: boundaries √(lo² + i(hi² − lo²)/360); 12,916 bases at the bottom, 1,376 at the top) |
| worker | `piece.sh lo hi`: skips a piece whose `out/b_<lo>_<hi>.out` ends with `DONE lo hi`; else runs `nice -n 10 ./bridge run lo hi` into `.tmp`, renames it only when rc = 0 and the `DONE` line is there |
| driver | `driver.sh`: `xargs -P 6 -L 1 ./piece.sh < pieces.txt`, then appends `all done` |
| driver PID | `driver.pid` (first start: **1933**; xargs 1937) |
| progress file | `progress.txt`: `start driver pid=…`, then one line per piece `UTC lo hi rc=N secs=S` (or `skip`), finally `… all done` |
| outputs | `out/b_00100001_00112917.out` … `out/b_00998625_01000001.out` (expected ≈ 75 MB in all) |
| hold file | `~/research/keep-up.bridge6` (keeps `off_if_idle.sh` from powering the box off) |
| validation on eventeo | `val/ev_101_3001.out`, `val/ev_100000.out` (100,000–101,999), `val/ev_1000000.out` (1,000,000–1,000,249): byte-identical to ivory's `val/run_101_20001.out` (bases < 3,001), `val/blk_100000.out`, `val/blk_1000000.out` |

## Timing and expected finish

Measured on eventeo (FX-6300, 3 modules / 6 integer cores, no AVX2), `date -u` times:

| measurement | eventeo | ivory (`NOTES.md`) | ratio |
|---|---|---|---|
| block 100,000–101,999, one process alone | 77.0 s user (48 ms/base) | 45.6 s (28.5 ms/base) | 1.69× |
| block 1,000,000–1,000,249, one process alone | 99.8 s user (0.50 s/base) | 57.5 s (0.287 s/base) | 1.74× |
| first six pieces, six workers at once (equal cost by design) | 878–885 s each (piece 1: 0.085 s/base at b ≈ 106,000) | — | ≈ 1.6× more under full load (shared module front ends) |

First six pieces finished 15:00:03–15:00:10 UTC, all rc = 0; `merge_check.py` on them: VERIFIED (100,001–144,914:
35,931 bases, 1,847 pass-2 bases, 1,353 end-passing pairs, 42 words through the congruence, NICE 0).
All 360 pieces have the same predicted cost, so 60 rounds × ≈ 883 s ≈ 14.7 h ≈ 88 eventeo core-hours (≈ 31 on ivory).
**Expected finish: 2026-12-14 ≈ 05:30 UTC** (±1 h; later if anything else runs on the box).

## Collector's commands

All from ivory. If eventeo does not answer `ssh`, wake it first: `~/.local/bin/wake-eventeo` (≈ 45 s). If it does not
come up, it lost power (WoL does not work after a power cut): the user has to switch it on by hand; then restart.

**Progress:**

    ssh claude@eventeo 'cd ~/research/bridge6; grep -c "rc=0" progress.txt; grep -v "rc=0" progress.txt; tail -3 progress.txt'
    ssh claude@eventeo 'ps -o pid,etimes,ni,cmd -u claude | grep -E "driver|xargs|piece|bridge run" | grep -v grep'

Done when `grep -c "rc=0"` (plus any `skip` lines) reaches 360 and the last line ends in `all done`. Any line with
`rc=` other than 0 is a failed piece (its `.tmp` is kept; a restart re-runs it).

**Restart** (after a power loss or reboot, or after a failed piece; completed pieces are skipped). First make sure
no driver is running: `ps -o pid,etimes,cmd -u claude` must show no `driver.sh`, `xargs` or `bridge run`
(if one is, and you mean to restart, kill the PIDs listed there, driver first, by number; never `pkill`). Then:

    ssh claude@eventeo 'touch ~/research/keep-up.bridge6; cd ~/research/bridge6 && rm -f out/*.tmp && (setsid nohup ./driver.sh </dev/null >>driver.log 2>&1 &) ; sleep 2; cat driver.pid; tail -2 progress.txt'

**Copy the outputs to ivory and verify:**

    P=~/projects/nice/scratchpad/2026-10-research-program
    mkdir -p $P/PUSH24/XII6/run1e6
    rsync -a claude@eventeo:research/bridge6/out/ claude@eventeo:research/bridge6/progress.txt $P/PUSH24/XII6/run1e6/
    cd $P/PUSH24/XII6 && ls run1e6/b_*.out | wc -l          # must print 360
    ls run1e6/*.tmp 2>/dev/null                              # must print nothing
    python3 -I merge_check.py 100001 1000001 run1e6/b_*.out | tee run1e6/MERGE.txt; echo exit=$?

**What "complete, no nice two-run word, checksums agree" looks like:** exit status 0, and `MERGE.txt` ends with

    bases 720000, pass-2 bases …, end-passing pairs …, words through the congruence …
    NICE words: 0
    VERIFIED

`bases` must be exactly **720,000** (the bases of [100,001, 1,000,001) with b mod 5 ≠ 1). `merge_check.py` prints
`VERIFIED` only if every file ends with its `DONE` line, every such base has exactly one `S` line, every `S` checksum
(FNV-1a over that base's E/P/W lines and counts) recomputes, the counts agree, and no `bad=1` or `SELFCHECK-FAIL`
occurs; any `NOT DONE`, `MISSING`, `DUPLICATE`, `CHECK FAIL` or `FAILED` means not complete. A `NICE` word would be a
nice two-run root (a counterexample to conjecture 12): check it at once with `wordcheck.py` and big integers.

**End-passing pairs for the record.** Line formats: `P b a c K(a) J(c)` (high-end digit a, low-end digit c),
`W b a c u v not|NICE` (word [a]^u [c]^v through the congruence). Lists, then the classes in the CLS4 convention
(`XII2/cls4.py`: g = gcd(x², m), τ = x³ mod m centred, m = b − 1; F: g = 4, τ ∈ ±{8, 16}, 4 | P; G3: g = 3, τ = ±9;
G4′: g = 4, τ ∈ ±8…±32 not F; G9: g = 9, τ = ±27; G8: g = 8, τ = ±64):

    cd $P/PUSH24/XII6 && grep -h '^P ' run1e6/b_*.out | sort -n -k2 > run1e6/pairs.txt; wc -l run1e6/pairs.txt
    grep -h '^W ' run1e6/b_*.out | sort -n -k2 > run1e6/words.txt; wc -l run1e6/words.txt   # all must end in "not"
    grep -h '^S ' run1e6/b_*.out | awk '$6!="cut2=0,0"' | wc -l                            # pass-2 bases
    python3 -I pairs_classes.py run1e6/pairs.txt > run1e6/pairs_classes.txt; grep '^#' run1e6/pairs_classes.txt

The `#` table is the count of end-passing pairs per (class of a, class of c). A class with q ≠ 1 in q·x³ ≡ τ shows a
large τ (e.g. b = 99,532, the g = 9, 2x³ ≡ −27 pair, prints τ = 49,752 = (m − 27)/2): look at 2τ, 3τ mod m for those.
Tested on `val/run_83001_100001.out` (591 pairs).
Record the totals (bases, pass-2 bases, pairs, words, NICE = 0, the class table) in `NOTES.md` as an addendum like the
20,001–100,000 one, and in the PLAN state log.

**Afterwards (always):**

    ssh claude@eventeo 'rm -f ~/research/keep-up.bridge6; bash -l ~/research/scripts/off_if_idle.sh'

(it powers the box off unless another `keep-up.*` hold exists, the owner is logged in, or something else runs).
