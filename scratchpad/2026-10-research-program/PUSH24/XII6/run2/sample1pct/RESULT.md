# Result: c12x v4 on a 1 % stratified sample of the first run's bases (M4, 2026-12-21)

**Outcome: RUNS AGREE.** Every one of the 121,712 sampled bases was run by the second program and compared with the
first run's lines. There was no difference, and no failed base.

## What was run

- **Program:** `c12x.c` v4 (sha256 `c8bb3af4…2326`), built with `cc -O2` (Apple clang 17) on the M4. `selftest` PASSED.
- **Bases: 121,712.**
  - 120,000 random sample bases: 1,200 from each of 100 equal strata of [1,000,001, 16,000,000], b mod 5 ≠ 1, seed
    20261221. `sample_bases.txt`, sha256 `a0fbbe4e…d797ca70`.
  - 1,730 extra bases: every base in (15,850,000, 16,000,000] where the first run wrote a P or W line
    (`extra_bases.txt`).
  - 18 bases are in both lists.
- **How:** one `c12x run b b` per base, five workers at nice 19, driver `driver.py`. Details in `NOTES.md`.
- **Comparison:** `compare_sample.py`, which applies `anvil2/compare12.py`'s rules (its functions copied unchanged),
  against the first run's lines in `run1_lines.txt.gz` (sha256 `17806a02…b78f00`).

## Final comparison (`compare_final.txt`, full mode)

| item | count |
|---|---|
| bases compared | 121,712 of 121,712 listed |
| bases in agreement | 121,712 |
| run-2 failures (`FAILURES`) | 0 (no file) |
| low-end lines, run 1 E..J / run 2 J / identical | 6,770 / 6,770 / 6,770 (no duplicates, no capping) |
| words through the congruence, run 1 / run 2 | 135 / 68 |
| words in both runs, same verdict | 68 |
| run-1 words missing from run 2, excluded by the length rule (len(n²) + len(n³) ≠ b, exact) | 67 |
| nice ≠ 0 or a NICE word, either run | 0 |
| A diagnostic (not required) at b ≡ 0 | 2,216 A lines: K − P ∈ {2, 3} 1,758; other 0; P + 3 < h 458; no E..K although P + 3 ≥ h 0 |

**Differences: none.**

The partial comparison before the resume (`compare_partial.txt`) covered 112,911 bases: RUNS AGREE, with 6,288 = 6,288
low-end lines, and words 127 / 63 (63 same verdict, 64 excluded by length).

**Reading.** A defect of the first run that changed the output at a random fraction f of bases would have been seen
with probability 1 − (1 − f)^120,000. Since none was seen, f < 2.5·10⁻⁵ (95 %), that is, fewer than about 300 of
the 12,000,000 bases. The top stratum's P/W bases were checked completely.

## The stall and its cause

- **When:** the run started 06:10:10 UTC. Progress stopped at 112,911 bases at 15:17:43 UTC.
- **Cause:** the **M4 rebooted**. `kern.boottime` and `last reboot` give 10:18:54 EST = 15:18:54 UTC.
  - The driver and its five workers were gone, and the five in-flight `tmp/*.cur` files were empty.
  - `pmset -g log` shows no sleep, shutdown or restart entry before the new `powerd` start.
  - There is no panic report and no software update that day.
  - Probably a power loss or a forced restart. The exact cause cannot be read without privileges.
- **Other causes ruled out:** the disk was not full (60 GB free), and none of the finished outputs had a broken tail.

## Resume

- **Test first** (`logs/resume_test/`, two bases, one worker): one finished base was given, plus 40 bytes of the
  second base's output.
  - The driver cut the 40 bytes ("cut 40 bytes") and reported "already done 1".
  - It ran only the second base.
  - The result was byte-identical to the two bases' original outputs.
- **Then the main run:** driver PID 1211, from 16:06:49 UTC (`logs/driver_run.log`). It found 112,911 done and 8,801
  to do, and reached FINISHED at 16:48:41 UTC (`progress_final.txt`).
  - Every base has exactly one DONE marker; no duplicates.

## Raw outputs

The raw outputs stay on the M4 in `~/claude/c12-sample/run/out/`:
- `w0.txt` … `w4.txt`: about 17.9 MB together; sha256 in `logs/run_outputs.sha256`.
- `t0.txt` … `t4.txt`: wall times per base.
- The directory is 22 MB in all.

Nothing of this run is still running.
