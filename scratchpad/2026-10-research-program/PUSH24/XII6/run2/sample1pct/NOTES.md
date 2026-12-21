# C12 second program on a 1 % random sample of the first run's bases (M4, started 2026-12-21)

The first cluster run (program `bridge.c`) covered the 12,000,000 bases b in [1,000,001, 16,000,000] with
b mod 5 ≠ 1. Its results are on eventeo: `~/research/xii6anvil/results/run/` (`blocks.txt` + `done/blk_NNNNN.out.gz`,
20,400 blocks). The second program, `../c12x.c`, will not run over the full range on the cluster. This directory runs
it on a stratified random 1 % of the bases, plus the top-stratum bases where the first run wrote a P or W line, on the
M4. The aim is to find a defect in the first run.

Places:
- **ivory:** this directory. Scripts, lists, the first run's extracted lines, logs. Nothing else on ivory was changed.
- **M4:** `ssh justin@mayalaran`, `~/claude/c12-sample/` (the run).
- **eventeo:** `~/research/c12-sample/` (read-only use of the first run's results: the scan and the extraction only).

## 1. The sample

`sample_bases.py` (Python 3, standard library; run on the M4) uses SplitMix64, written out in the script, with
seed 20261221.
- **Strata:** 100 of equal width 150,000. Stratum s is (1,000,000 + 150,000 s, 1,000,000 + 150,000 (s + 1)], with
  120,000 admissible bases each.
- **Draw:** 1,200 bases per stratum, without replacement, by a partial Fisher–Yates shuffle (unbiased draws by
  rejection).
- **Streams:** each stratum has its own stream (seed 20261221·256 + s), so the first 600 or 300 draws of a stratum
  do not depend on how many are drawn. The 60,000- and 30,000-base samples are therefore subsets of the
  120,000-base sample (checked: 0 elements outside).

        python3 -I sample_bases.py sample > sample_bases.txt          # 120,000 bases, ascending
        python3 -I sample_bases.py sample 600 > s600.txt              # 60,000 (subset);  300 -> 30,000 (subset)

| list | bases | sha256 |
|---|---|---|
| `sample_bases.txt` (1,200 per stratum) | 120,000 | `a0fbbe4e269370e281a8dad5cbf7661f4011c96cc49a79893b5d3ef3d797ca70` |
| (600 per stratum, not used) | 60,000 | `e365bf6aed23dbebc77faea919dae5695936c0e36e47c65b06574dab71e54c88` |
| (300 per stratum, not used) | 30,000 | `bb29fef37c110f99346682bd03e186b66e9a828a7c28c0a2b6b85a990d57848e` |
| `extra_bases.txt` | 1,730 | `40c04406d39710b04f5fb90652fb2e6d6bf543fc34b78d40c3d87450e57e04db` |
| `work_order.txt` (the union, shuffled) | 121,712 | `399afc89145e9a8e81066414ede2f43d71b4c583faf282601280465dd4717f20` |

The checks inside the script (distinct, admissible, in their stratum) passed. Per stratum: 1,200 exactly in all 100.
Residues mod 5: 30,223 at 0, 29,980 at 2, 29,835 at 3, 29,962 at 4.

**Extra list.** `extra_bases.txt` holds every base of the top stratum (15,850,000, 16,000,000] at which the first run
wrote a P line (end-passing pair) or a W line (word through the congruence): **1,730 bases**, all of them (under the
cap of 2,000). I read the brief's "in the top stratum" as applying to both kinds of line.
- Made by `extract_run1.py top` on eventeo (0.6 s); `top_PW.txt` gives `b nP nW` per base.
- Content: 3,052 P lines and 65 W lines; 55 bases have a W line.
- Residues: 457 at b ≡ 0, 426 at ≡ 2, 407 at ≡ 3, 440 at ≡ 4.
- 18 of these bases are also in the random sample, so the run has 121,712 distinct bases.

The run takes the bases in the order of `work_order.txt`: the sorted union, shuffled with seed 20261221·256 + 255
(`sample_bases.py order sample_bases.txt extra_bases.txt`). The driver deals that order out round-robin to its
workers. The bases finished at any moment are therefore a random part of the list, so an early stop still leaves a
random sample.

## 2. Build and selftest (M4, 2026-12-21 06:03 UTC)

    cd ~/claude/c12-sample && shasum -a 256 c12x.c      # c8bb3af4e0a403f7b5dbbc15ae545b6a499a452e64b4f10a9c4012be14f22326 (frozen v4)
    nice -n 19 cc -O2 -Wall -Wextra -o c12x c12x.c      # no warnings (logs/build.log empty)
    nice -n 19 ./c12x selftest                          # selftest 22 bases + run 101..3000 + length controls: PASSED (24.3 s)

- Binary sha256 `1ecbfbedc025c4672f813fd8b241ec946538c86436c946e9804c394e46408406`.
- Compiler: Apple clang 17.0.0 (clang-1700.0.13.5), target arm64-apple-darwin27.2.0.
- Machine: Apple M4 (4 performance + 6 efficiency cores, 16 GB), macOS 27.2 (26B123). `logs/machine.txt` has the
  details and `logs/selftest.log` the output.

## 3. Timing and estimate

- **Timed bases:** the first 2 draws of every stratum (`sample_bases.py sample 2`, 200 bases), one process, through
  the driver (`~/claude/c12-sample/timing/`, 06:05:33–06:08:52 UTC).
  - Every exit was 0.
  - Total 198.4 s, mean 0.99 s per base, slowest 3.25 s (`logs/timing200_times.txt`, wall seconds per base).
- **Timed extra bases:** 10 of them (`timing_x/`, `logs/timing_extra10_times.txt`; 4 W lines):
  - at b ≡ 0: 6.4–7.1 s (mean 6.75 s, 7 bases);
  - otherwise: 1.7–1.8 s (3 bases).
  - (The 10 were picked by a fixed stride from the W-bearing and P-only bases, so they over-represent b ≡ 0.)
- **Estimate** (`estimate.sh`): each timed base stands for 600 sample bases.
  - Random sample: 600 × 198.4 s = 33.1 process-hours.
  - Extra bases: 1,712 not already in the sample. Weighted by class (457 × 6.75 s + 1,255 × 1.76 s): about 1.5 h.
    The script's unweighted 5.26 s mean gives 2.5 h.
  - Total: **34.6–35.6 process-hours, so about 7.1 h with five processes if they scaled perfectly**. This is under
    14 hours, so the sample was **not reduced** (120,000 + 1,712 bases).
- **Measured in the real run:** five workers do not scale perfectly (the M4 has 4 performance cores, and everything
  runs at nice 19). See the rate and the expected finish under 4.

## 4. The run (M4, `~/claude/c12-sample/run/`)

**Driver:** `driver.py` (Python 3, standard library). It is one process that holds at most five `c12x` children.
- **Shares:** worker w takes the lines i ≡ w (mod 5) of `work_order.txt`.
- **One call per base:** each base runs as `c12x run b b`. Its output (J/A/W lines, the S line and the base's
  `DONE b b` marker) goes to `tmp/wW.cur`.
- **Success:** on exit 0 with the last line `DONE b b`, the output is appended to `out/wW.txt` and fsynced, and the
  wall time goes to `out/tW.txt`.
- **Failure:** on anything else, the line `b exit=CODE` goes to `FAILURES`, the output and stderr are kept as
  `failed/b.out` and `failed/b.err`, and the worker goes on with its next base.
  - The exit-code meanings are in the `c12x.c` header: 3 closed-form self-check, 4 write error, 5 allocation,
    6 word self-check, 7 impossible.
  - A negative CODE means the program was killed by that signal. `badtail` means exit 0 without the DONE line.
- **Progress:** `progress.txt` (count and UTC time stamp) is rewritten after every base. `FINISHED` is written when
  no base is left.
- **PIDs:** `DRIVER.pid` (the driver). `CHILDREN.pid` holds the running `c12x` PIDs and is rewritten at every start
  and end.

**Started** 2026-12-21 06:10:10 UTC (`date -u` in the same call), with everything at nice 19:

    ssh justin@mayalaran 'cd ~/claude/c12-sample/run && (nohup nice -n 19 python3 -I ../driver.py . 5 > driver.log 2>&1 &)'

- Driver PID **68613**. Its first children were 68616, 68629, 68635, 68636, 68638. The children change with every
  base; `CHILDREN.pid` always holds the current ones.

**Progress in one command:**

    ssh justin@mayalaran 'cat ~/claude/c12-sample/run/progress.txt; date -u'

The output looks like `done N failed F total 121712 at <UTC>`. When finished, the line ends in `FINISHED`.

**Finished when:**
- `~/claude/c12-sample/run/FINISHED` exists;
- the progress line ends in `FINISHED`, with done + failed = 121712;
- the driver is gone: `ps -p $(cat ~/claude/c12-sample/run/DRIVER.pid)` prints no process.

`cat ~/claude/c12-sample/run/FAILURES 2>/dev/null` must print nothing.

**Rate and expected finish.** At 06:12:17 UTC (`date -u` in the same call), 487 bases were done in 127 s:
- 3.8–3.9 bases per second;
- mean wall time 1.28 s per base under five workers, against 0.99 s alone, a slowdown of 1.29.
- Projection: 121,712 × 1.28 s / 5 = 31,200 s, about **8.7 h**.
- **Expected finish about 14:50 UTC on 2026-12-21.** Allow 14:00–16:00: the bases come in random order, so the rate
  should hold, unless the M4 gets other load.
- This is inside the 14-hour bound.

**To stop:**

    ssh justin@mayalaran 'kill $(cat ~/claude/c12-sample/run/DRIVER.pid)'

This sends SIGTERM to the driver. The driver kills its running children by their PIDs, deletes their partial
outputs and exits. Never use `pkill` or `pgrep -f`.

**To resume** (after a stop, a reboot or a crash): first make sure the driver is not running. The command must print
no process line:

    ssh justin@mayalaran 'ps -p $(cat ~/claude/c12-sample/run/DRIVER.pid)'

Then start the same driver again, appending to the log:

    ssh justin@mayalaran 'cd ~/claude/c12-sample/run && (nohup nice -n 19 python3 -I ../driver.py . 5 >> driver.log 2>&1 &)'

On resume, the driver:
- cuts each `out/wW.txt` back to the end of its last complete `DONE` line (a half-written tail is dropped and logged);
- skips every base with a `DONE b b` line or a `FAILURES` line;
- logs how many bases are already done.

Failed bases are not retried. To retry one, remove its line from `FAILURES` first. The driver was tested in this form
on `timing/` and `timing_x/` (start to `FINISHED`); the resume path with a cut tail was not tested.

## 5. The comparison

**First run's lines of the sampled bases.** Made on eventeo in 61 s (one process, nice 15):

    python3 -I extract_run1.py extract ~/research/xii6anvil/results/run run1_lines.txt.gz sample_bases.txt extra_bases.txt

- Result: 121,712 bases wanted, 121,712 found, 0 missing, 141,619 lines.
- For each listed base, the file holds the lines before its S line since the previous S line, plus the S line. This
  is compare12's grouping. DONE lines are dropped.
- `run1_lines.txt.gz`, sha256 `17806a02c4fde80f5d66e4a2d8532551b61a964303c8f3db22388c7ba9b78f00`: here, on
  eventeo (`~/research/c12-sample/`) and on the M4 (`~/claude/c12-sample/`). The same hash is in all three places.

**`compare_sample.py`** (Python 3.6+, standard library) applies `anvil2/compare12.py`'s rules to the sample.
- **Copied unchanged from compare12.py:** `sign_sparse`, `word_lengths` (the exact length rule), `per_base` (line
  parsing for both programs), `class Diff`, and the body of `compare()`'s per-base loop (now `compare_base`).
  Checked by a text diff against compare12.py: all five are identical.
- **Rules:**
  - nice = 0 in both runs and no NICE word;
  - the first run's bad = 0;
  - L = (b + 3)//5 in both runs;
  - the set of run-2 `J b c J` lines equals the set of run-1 `E b c J J` lines, with J capped at L − 1;
  - every run-2 W word is in run 1 with the same verdict;
  - a run-1 word missing from run 2 is accepted only if len(n²) + len(n³) ≠ b, computed exactly;
  - the A-line diagnostic is printed but not required.
- **What is new:**
  - both runs are read into a dict by base, because the run-2 outputs are per-worker files in random order;
  - each of these is a difference: a base twice in run 2, a listed base missing from either run, a run-2 base not
    in the lists, a `DONE` line that is not `DONE b b` right after base b's S line, and every line of `FAILURES`;
  - `--partial` compares only the bases run so far.

Run on the M4 when the run has finished (reads about 15 MB):

    ssh justin@mayalaran 'cd ~/claude/c12-sample && nice -n 19 python3 -I compare_sample.py run1_lines.txt.gz run sample_bases.txt extra_bases.txt > compare_full.txt; echo exit $?; tail -12 compare_full.txt'

It ends with `RUNS AGREE` (exit 0) or `RUNS DIFFER` (exit 1). Before the end, add `--partial` to compare what is done.

**Test on the timed bases** (`test_compare.sh`; logs `logs/test_compare.log`, `logs/test_compare_x.log`):
- **The 200 timed bases as run:** RUNS AGREE (200 bases, 6 = 6 low-end lines identical, no words, exit 0).
- **A copy with three injected differences:**
  - the first J value + 1, reported as `LOW END ONLY IN RUN 1` and `LOW END ONLY IN RUN 2` at b = 1,965,989;
  - an invented W line, reported as `WORD ONLY IN RUN 2` at b = 8,413,420;
  - `nice=1` on an S line, reported as `NICE IN RUN 2` at b = 12,233,350.
  - Result: each reported, RUNS DIFFER, exit 1. The same holds in `--partial` mode against the full lists.
- **The 10 timed extra bases:** RUNS AGREE.
  - Low ends: 15 = 15.
  - Words: 5 in run 1 and 4 in run 2. All 4 have the same verdict; the 5th is accepted because len(n²) + len(n³) ≠ b.
  - A diagnostic: 10 of 11 with K − P ∈ {2, 3}; 1 with P + 3 < h.

## 6. Reading the result

Zero differences over the 121,712 bases means the following. Any defect of the first run that changes the output at
a random fraction f of the bases would have shown up with probability 1 − (1 − f)^120,000. With none seen,
f < 3/120,000 = 2.5·10⁻⁵ (95 %), that is, fewer than about 300 of the 12,000,000 bases. The extra bases cover the top
stratum's P/W bases completely. Such bases are where a missed pair or word would matter, and where the first run's
sieve works hardest.

For each reported difference, settle it at that base by an exact computation from the definition: big-integer digits
of n² and n³, or the exact end of the digit in question. Then:

**Defect of the first run** (the exact computation sides with c12x):
- `LOW END ONLY IN RUN 2`, or a J value where run 1's is wrong: a digit whose low end run 1 missed or misstated;
- `WORD ONLY IN RUN 2`: a word through the congruence that run 1 never checked;
- `VERDICT DIFFERS` with run 2 right;
- `NICE IN RUN 1`, or `bad != 0` in run 1;
- `BASE NOT IN RUN 1`: a missing base in the first run's merged results; check the extraction first.

The first two are the dangerous direction: the first run's claim "no nice number" rests on not missing them.

**Defect of the second program** (the exact computation sides with bridge.c):
- `LOW END ONLY IN RUN 1`, or a J value where run 2's is wrong;
- `WORD ONLY IN RUN 1 (lengths sum to b)`: c12x dropped a word that its own length rule should have kept;
- `VERDICT DIFFERS` with run 1 right;
- `NICE IN RUN 2` that big integers refute;
- any `RUN 2 FAILURE`: a non-zero exit is a self-check or resource failure of c12x or the machine, not evidence
  about run 1. Re-run that base alone: `./c12x run b b; echo $?`.
- `STRAY LINE`, `LENGTH`, `BAD DONE LINE`, `BASE TWICE IN RUN 2` and `BASE NOT IN RUN 2` are bookkeeping
  defects of whichever side carries them.

A `NICE` that big integers confirm, in either run, would be a counterexample to conjecture 12: check it at once.

## Rules kept, and one to note

- **ivory:** files written only in this directory. No computation on ivory beyond `sha256sum`, `awk` and `diff` on
  small files. Nothing under `/tmp` or `/dev/shm`.
- **eventeo:** two single-process reads under nice 15, in `~/research/c12-sample/`. `keep-up.*` was not touched.
- **M4:** everything inside `~/claude/c12-sample/`, at nice 19 (macOS `ps` shows NI 20). No services.
- **Process count, to note:** the run has five `c12x` processes plus the idle driver (a Python process waiting in
  `os.wait`). That is six processes of mine, one more than "at most five" if the driver counts.
- Nothing was pushed, sent or submitted.
