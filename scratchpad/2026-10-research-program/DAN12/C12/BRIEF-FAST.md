# Brief: a rigorous fast check of conjecture 12 (two-run roots) for every base up to 10⁵

You are an engineer (C, exact integer arithmetic). Work alone: spawn no subagents. Write only inside
`/home/claude/projects/nice/scratchpad/2026-10-research-program/DAN12/C12/` on this host (ivory, 4 cores, shared:
at most 3 threads, always `nice -n 19`) and, for the long run only, inside `~/claude/c12/` on the Apple M4
(`ssh justin@mayalaran`; write nowhere else there, start no service, source `~/claude/env.sh` first if it exists,
`nice -n 19`, at most 8 threads, `nohup` so that it survives your ssh session; record PIDs and kill only by PID).
Touch no git repository, push nothing, contact no API. Record times with `date -u` at the moment of writing.

## Read first (same directory)

`SKETCH.md` (the statement, the reduction with its proof, the probe's results) and `probe.py` (the slow exact
version; its low-end sequences and filters are the reference).

## What to build: `halfblock.c` (+ `Makefile` or a one-line build in `run.sh`)

For one base b (skip b ≡ 1 mod 5), m = b − 1, L = ⌈b/5⌉:

1. **J(c) for every c in 0…b−1**, exactly as `SKETCH.md` defines it: digits j = 0, 1, … of the two carry
   sequences with coefficients c²(j+1) and c³·C(j+2, 2) (use `unsigned __int128` where 64 bits do not suffice;
   prove to yourself, in a comment, that nothing overflows for b ≤ 10⁶); J(c) = the largest v ≤ L − 1 such that
   the first v digits of both sequences are 2v distinct values. Keep, per c, nothing but J(c) (a bit set per
   thread for the running digits).
2. **K(a) for every a in 1…b−1**, exactly as the sketch's forced-digit statement allows and no more: the base-b
   expansion of (a/m)² by exact remainders modulo m² and of (a/m)³ modulo m³; for a run length u ≥ 8 the forced
   digits are square digits z₂+1 … u−3 and cube digits z₃+1 … u−4 (z₂, z₃ = the numbers of leading zero digits of
   the two expansions); K(a) = the largest u ≤ L − 1 for which they are distinct, and K(a) = 7 if they already
   repeat at u = 8. For a = m set K = 2 (the sketch says why). If L − 1 < 8 the high end kills nothing: K(a) =
   L − 1.
3. If max J + max K < L the base is done. Otherwise list every (a, c, u) with a ≠ c, 1 ≤ u ≤ min(K(a), L−1),
   v = L − u ≤ J(c); apply the digit-sum congruence n²(n+1) ≡ b(b−1)/2 (mod m) with n ≡ u·a + v·c; print the
   rest as lines `CAND b a c u v` for an exact check.
4. One summary line per base: `b L maxJ argmaxJ maxK argmaxK pairs_listed cands seconds`.

`exact.py` (Python, `python3 -I`): reads the `CAND` lines, builds n, checks niceness with big integers, prints
every nice root.

## Validation before the long run (required; say what each would have shown if the program were wrong)

- J(c) for every c equals the probe's J(c) (import `run` from `probe.py`; its second return value) at every
  base ≤ 400.
- The final answer agrees with the probe at every base ≤ 400: after `exact.py` the only nice root is (b, a, c, u,
  v) = (10, 6, 9, 1, 1). The probe's top filter is stronger than yours (it uses the exact interval), so your
  candidate lists must be supersets of the probe's survivors at each base: check that inclusion explicitly on
  ten bases between 10 and 150 (run the probe with `-v`).
- An independent re-derivation of the forced digits on real words: for 200 random (b, a, c, u) with
  50 ≤ b ≤ 400 and u ≥ 8, build n with big integers and confirm that its square's and cube's leading digits are
  the ones your program calls forced.

## The long run

Every base from 2 to 100,000 (in chunks, a checkpoint file per chunk, restartable; smaller bases first). Measure
the rate on the first chunks and decide where it runs; if 10⁵ would take more than about six hours on the M4,
stop at the largest B that fits and say so. Copy the outputs back to this directory when done.

## Deliver

`NOTES.md` here (at most 350 words plus one table): what was built, the validation results with numbers, the
coverage reached ("every base ≤ B: no nice two-run root except 69"), the last base with any `CAND` line, a table
by decade of b of max J/L, max K/L and max (J + K)/L, the ten c with the largest J/√b and the ten a with the
largest K/√b at b ≥ 10⁴ together with c/m and a/m as fractions if they are within 1/m of a fraction with
denominator ≤ 30, the run time and where it ran, and everything you could not verify. Then hand back a summary
of at most 200 words. If something in `SKETCH.md` is wrong (the forced-digit bound, the low-end claim), stop and
say so first: that matters more than the run.
