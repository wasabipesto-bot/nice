# REP.2, the counter: count distinct digits of n²‖n³ in two length classes, bases 12–36 (brief, 2026-11-30 05:50 UTC)

You are a careful systems programmer. Work alone (do not start subagents). **Hard stop 09:30 UTC**; hand back earlier
if done. Paths are under `~/projects/nice/scratchpad/2026-10-research-program/` unless they start with `~`.

**You must not read anything under `REP/model/`** (someone else is writing predictions there, blind to you), nor
`L8/`, `ADVISOR/` or the `REP.*` entries of `EXPERIMENTS.md`. You count; you do not interpret.

## The job

For a base b and an integer n, write n² and n³ in base b and concatenate the digit strings: T = total number of
digits, K = number of distinct digit values among them. For each base b from 12 to 36 and each of the two length
classes **T = b − 1** and **T = b + 1**: enumerate **every** n with len(n²) + len(n³) = T (one or more intervals
of n; some bases have none for a class) and produce the exact histogram of K.

Sizes: about 3.0·10¹¹ n in all, dominated by bases 34–36 (the largest class has 1.8·10¹¹ n); n³ stays below
2¹²⁸ for every case (check it and assert it). `REP/exposure.py` (you may read this one file) has `length_range(b, T)`,
which returns the intervals, and prints the sizes.

## Requirements

1. **Exactness over speed.** Write the counter in C (or Rust) with 128-bit integers; incremental tricks are fine if
   they are verified. Write a second, independent, slow implementation in Python integers, and compare the two
   **on every n** of every class at bases 12–20 (small) and on at least 10⁷ consecutive n at each of bases 24, 28, 32,
   36 for both classes, starting at a recorded random offset. Any disagreement stops the work.
2. **Self-check on a known class:** run your counter on T = b (the class that has been counted before) for bases
   12–24 and print the histograms of K to `REP/count/known_T_eq_b.csv`; I will compare them with the published
   counts myself. (At base 10, T = 10, your code must find exactly one n with K = 10: 69.)
3. **Output:** `REP/count/counts.csv` with columns `base,T,K,count` (every K that occurs), plus
   `REP/count/ranges.csv` (`base,T,n_lo,n_hi_exclusive,N`), the sum of counts per (base, T) equal to N.
   Also `REP/count/extreme.csv`: for each (base, T), every n in the two highest occupied values of K when those
   bins hold at most 2,000 numbers (columns `base,T,K,n`), so that they can be re-checked by hand.
4. **Where to run:** build and test on ivory under `nice -n 19` (4 slow cores). For the big bases use
   **mayalaran** (Apple M4, 10 fast cores; `ssh justin@mayalaran`; it is the owner's account: write only inside
   `~/claude`, read `~/claude/README.md` first, put this job under `~/claude/rep/`, start no services, use at most 8
   threads, remove `~/claude/rep/` build outputs when done and copy every result back to `REP/count/` on ivory).
   CPU only: no GPU anywhere. No network use beyond ssh to that machine. Never contact the project's API.
5. Record the commands, the compiler and flags, the wall time per base and the checksums of the result files.

If a tool or permission is denied, do not work around it: say so in the hand-back.

## Deliverable (by 09:30 UTC)

`REP/count/NOTES.md` (what you built, the cross-checks and their sizes, timings, anything odd), the three CSV files,
the sources. A final report to me of at most 10 lines. Do not comment on what the counts mean.
