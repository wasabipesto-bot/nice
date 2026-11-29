# Brute force at bases 64 and 65: does the join's CPU reference keep every n it must? (2026-11-29)

*Independent checker, ivory only, CPU only. Brief: `AUD2/BRIEF-BRUTE.md`. Code audited: `dev/mo-mode` at `23823929`
(`common/src/midout/cpu.rs` unchanged). Scripts and raw outputs: `AUD2/brute/`. Harness: branch
`aud/mo-brute-real` (commit `ffb8fad9` on the fork, one new file `common/examples/mo_brute_ref.rs`).*

## Answer

**No n that must be kept is missing.** Over 16 intervals (1.80·10^10 n in all; base 64 and base 65, the first and last
interval of each range, seeded draws, and the survivor-bearing intervals nearest each end), every n of the
independent must-contain set is in the CPU reference's survivor set and every n of its prefiltered version is in the
reference's prefiltered list: **B_{10,10} ⊆ S and B_{12,10} ⊆ P everywhere.** Stronger: the reference's survivors
and prefiltered n are *exactly* the sets my independent re-derivation of the shape's predicate gives
(**B\* = S and P\* = P, n for n**), 14,575 survivors and 408 prefiltered n compared, no difference in either
direction. The first and last intervals of both bases are empty on both sides, and provably so (§5).

## 1. Definitions used (and why they bound what the join certifies)

All by my own code: `AUD2/brute/brute.c` (C, base-b schoolbook multiplication on digit arrays, exact; n kept as its
digits and incremented with carry) and `AUD2/brute/bf.py` (Python integers, `digits(n*n)`, `digits(n**3)` directly).
Neither reads anything from the repository; the only shared thing is the definition.

- **Range** (`bf.py range`): the n with len(n²) + len(n³) = b, found by search on that definition. Base 64
  [2^75, 2^76); base 65 [91953694755747944887348, 65^13) = [⌈65^(38/3)⌉, 65^13). Both equal the reference's
  `Base::start/end` (printed in each `.ref` header).
- **A(I)**: n ∈ I with n²(n + 1) ≡ b(b − 1)/2 (mod b − 1). 8 residues of 63 at base 64, 1 of 64 at base 65.
- **B_{L,J}(I)** (the brief's set, `.fix` outputs): n ∈ A whose lowest L digits of n², lowest L of n³, highest J of
  n² and highest J of n³ are 2L + 2J distinct digits. Run with **L = 10, J = 10** (vs S) and **L' = 12, J = 10**
  (vs P).
- **B\*(I), P\*(I)** (a tighter set, `.exa` outputs, added because B_{10,10} is small): as B_{10,·} / B_{12,·} but
  with the high digits replaced by each block's *exact certificate*, computed by me (`bf.py blocks`): for the block
  of b^4 consecutive n with the same n div b^4, clipped to the range, [a, c], the digits of n² (and of n³) at
  positions ≥ 10 that are equal in a^e and c^e from the top down (none if the length of n^e differs between a and
  c). Equal at both ends from the top down means floor(n^e / b^p) is equal at a and c, hence constant over [a, c]
  because n^e is monotone: these are true digits of every n of the block. B\* is the shape's predicate re-derived
  from the definitions (expected to *equal* S, not only be contained in it); P\* = B\* with 12 low digits.

**Why L = 10, J = 10 and L' = 12 bound what the reference certifies** (file:line at `23823929`):

- Bottom: `bot_children` (`cpu.rs:355`) / `child_mask` (`cpu.rs:536`) certify exactly digits 0..k−1 = 0..9 of r²,
  r³ with r = n mod b^10, which are digits 0..9 of n², n³ (L = 10).
- Top: `unit_tops` (`cpu.rs:457`) calls `top_cert_split(base, a, c, k, k + 2)` (`cpu.rs:471`, body `cpu.rs:181`):
  digits at positions ≥ k = 10, compared from the top down while equal at both ends (`cpu.rs:200`), none for
  a power whose length changes (`cpu.rs:196`). So a top certifies the highest j2 digits of n² and highest j3 of n³,
  contiguous from the top. Measured with my `bf.py blocks` over every block of every interval below: j2 ≤ 9,
  j3 ≤ 8 at base 64 (total ≤ 17, matching `MAXPOP` and its argument at `gpu.rs:140–147`), j2 ≤ 9, j3 ≤ 9 at base 65
  (total ≤ 18; the wide path's own digit cap, `maxpop` in `gpu_wide.rs`, takes up to 20 and is not this test's
  concern). Bound on paper: a block is b^4 − 1 wide, so
  n² moves by > 2·n·(b^4 − 1) ≥ b^16 over it and digit 16 cannot be certified; n² has 26 digits, so j2 ≤ 9; likewise
  n³ moves by > b^28 (base 64: > 64^29) and has ≤ 39 digits, so j3 ≤ 10 (base 64: ≤ 38 − 30 = 8). J = 10 bounds
  both. The clipped first block of base 65 is 3,937,652 n wide (≈ 65^3.64), and the same bounds still hold for it
  (2n·w ≥ 65^16, 3n²·w ≥ 65^28). The high 10 positions (16–25 of n², 28–37 or 29–38 of n³) never overlap the low 12 (`brute.c` checks it).
- Prefilter: `prefilter` (`cpu.rs:232`), applied at `cpu.rs:858` with the top's `mhi` (certified digits at positions
  ≥ 12): digits 0..11 of n², n³ (24) distinct, and digits 10, 11 miss `mhi`. All certified positions are ≥ 17, so
  `mhi` is the whole certificate and L' = 12 bounds it.
- A survivor must also lie in its top's interval (`cpu.rs:856`); every I below lies inside the range, so this only
  removes n outside I.

Hence soundness requires B_{10,10} ⊆ S and B_{12,10} ⊆ P; and, if the reference implements its own predicate,
B\* = S and P\* = P.

## 2. Intervals

`AUD2/brute/intervals.txt`. Base 64: 2^30 n each, aligned (digits 0–4 free; 64 slices each). Base 65: 65^5 n, aligned
(65 slices), except the first, which runs from the range start to the end of the next whole 65^5 block (76 slices,
the first block clipped by the range start).

- First and last interval of each base.
- Seeded: `python3 bf.py select <b> 20261129 <want> <span>` (`select64.log`, `select65.log`): `random.Random(20261129)`
  draws aligned intervals; kept are the first draws with at least half of their blocks' certificates free of a
  repeat. Without that rule most draws are vacuous (a block whose certificate repeats a digit has no survivor and no
  B\* member, and the 64 blocks of an interval share their high digits): draws 1, 2, 4 had 0/64 valid blocks. Draw 1
  (`b64-draw1`) is run anyway as a control.
- Near the ends (`nearend.py`, `nearend.log`): the survivor-bearing intervals nearest each end that a scan found,
  because the first and last intervals themselves hold nothing (below).

## 3. Results

| interval | n | |A| | |B10,10| | |B12,10| | |B*| | |P*| | |S| | |P| | B10⊆S | B12⊆P | B*=S | P*=P | |B10|/|S| (uniform) | Python recheck |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| b64-first | 1073741824 | 136348168 | 0 | 0 | 0 | 0 | 0 | 0 | ok | ok | ok | ok | – | 0 n, 0 disagree |
| b64-last | 1073741824 | 136348168 | 0 | 0 | 0 | 0 | 0 | 0 | ok | ok | ok | ok | – | 0 n, 0 disagree |
| b64-draw1 | 1073741824 | 136348168 | 0 | 0 | 0 | 0 | 0 | 0 | ok | ok | ok | ok | – | 0 n, 0 disagree |
| b64-draw3 | 1073741824 | 136348168 | 112 | 2 | 2543 | 72 | 2543 | 72 | ok | ok | ok | ok | 0.044 (0.048) | 2543 n, 0 disagree |
| b64-draw5 | 1073741824 | 136348169 | 60 | 1 | 1374 | 40 | 1374 | 40 | ok | ok | ok | ok | 0.044 (0.042) | 1374 n, 0 disagree |
| b64-draw12 | 1073741824 | 136348168 | 72 | 1 | 1959 | 49 | 1959 | 49 | ok | ok | ok | ok | 0.037 (0.036) | 1959 n, 0 disagree |
| b64-draw13 | 1073741824 | 136348168 | 125 | 2 | 2751 | 77 | 2751 | 77 | ok | ok | ok | ok | 0.045 (0.042) | 2751 n, 0 disagree |
| b65-first | 1342734527 | 20980227 | 0 | 0 | 0 | 0 | 0 | 0 | ok | ok | ok | ok | – | 0 n, 0 disagree |
| b65-last | 1160290625 | 18129541 | 0 | 0 | 0 | 0 | 0 | 0 | ok | ok | ok | ok | – | 0 n, 0 disagree |
| b65-draw1 | 1160290625 | 18129541 | 22 | 0 | 587 | 20 | 587 | 20 | ok | ok | ok | ok | 0.037 (0.030) | 587 n, 0 disagree |
| b65-draw9 | 1160290625 | 18129541 | 14 | 0 | 312 | 7 | 312 | 7 | ok | ok | ok | ok | 0.045 (0.055) | 312 n, 0 disagree |
| b65-draw16 | 1160290625 | 18129541 | 23 | 0 | 339 | 9 | 339 | 9 | ok | ok | ok | ok | 0.068 (0.065) | 339 n, 0 disagree |
| b64-nearlow | 1073741824 | 136348168 | 40 | 1 | 996 | 34 | 996 | 34 | ok | ok | ok | ok | 0.040 (0.047) | 996 n, 0 disagree |
| b64-nearhigh | 1073741824 | 136348168 | 99 | 2 | 2761 | 69 | 2761 | 69 | ok | ok | ok | ok | 0.036 (0.035) | 2761 n, 0 disagree |
| b65-nearlow | 1160290625 | 18129541 | 30 | 1 | 336 | 9 | 336 | 9 | ok | ok | ok | ok | 0.089 (0.073) | 336 n, 0 disagree |
| b65-nearhigh | 1160290625 | 18129541 | 19 | 1 | 617 | 22 | 617 | 22 | ok | ok | ok | ok | 0.031 (0.030) | 617 n, 0 disagree |

Columns: |B10,10| = |B_{10,10}|, |B12,10| = |B_{12,10}|; S = the reference's survivors in I, P = those passing its
prefilter. "Python recheck": every n that `brute.c` put in B_{10,10} or B\* re-classified by `bf.py` (Python
integers). The uniform prediction of |B_{10,10}| / |S|: for each n of S, the chance that the 20 − j2 − j3 high digits
its block does not certify are distinct from the 20 + j2 + j3 already distinct and from each other.

**The brute force checked against itself** (`val.sh`, `val/val1.log`, `val/val2.log`): `brute.c` against `bf.py`
(Python integers, definitions only) on whole windows, every n of the window: identical |A|, low-digit count and all
four sets on b64-draw3 +0 (2^22 n, |B\*| 3), b64-draw13 +2^29 (2^25 n, |B\*| 121, |P\*| 4, |B_{10,10}| 7),
b64-nearhigh +2^29, b64-nearlow +10^8 (2^25 each), b65-first +0 (2^24 n, including the clipped block),
b65-draw1 +0 (2^25, |B\*| 21), b65-nearhigh +0 (2^25, |B\*| 14, |B_{10,10}| 2), b65-draw16 +2^29 (2^25, |B\*| 9).
And every n `brute.c` put in B_{10,10} or B\* anywhere was re-classified in Python (last column above): no
disagreement. |A| is 8/63 (base 64) and 1/64 (base 65) of the interval, as the residue count predicts.
|B_{10,10}| / |S| is 0.031–0.089 per interval against 0.030–0.073 predicted by uniform digits, so B is neither empty nor
everything; the prefilter's B_{12,10} is small (0–2 per interval, 11 in all), so the second inclusion is weak on its own and
P\* = P (7–77 per interval) carries that half of the test.

## 4. Commands

```
# harness (worktree ~/projects/nice/.worktrees/mo-brute, branch aud/mo-brute-real, own target dir)
CARGO_TARGET_DIR=.../mo-brute/target-brute nice -n 19 cargo build --release -j 2 -p nice_common --example mo_brute_ref
cd AUD2/brute
gcc -O2 -Wall -o brute brute.c
./all.sh bf      # per interval: bf.py blocks -> runs/<name>.tab; brute (J=10) -> .fix; brute (exact table) -> .exa
./all.sh ref     # per interval: mo_brute_ref <b> <lo> <hi> 3 runs/<name>.ref (nice 19, 3 threads)
./q.sh <threads> <names...>   # the same for the near-end intervals (1 or 4 threads; the result does not depend on it)
python3 compare.py <name>    # the inclusions n for n; prints offending n with their digits
./val.sh <name> <offset> <len>   # brute.c against bf.py on a window
python3 summary.py           # the table above
```

## 5. What this test does not cover

- **The device paths.** Only the CPU reference (`cpu.rs`) was run; that the device equals it is the other tests'
  claim, not this one's.
- **The range ends hold no survivors, so the clipping code was run but never produced a kept n.** At base 64 the
  range is aligned to tops (2^75 and 2^76 are multiples of 64^4): no top is clipped. At base 65 only the first
  top block is clipped (3,937,652 n from the range start; the end 65^13 is aligned). Its certificate, and that of
  every block for a long way, has n³'s top digits 1 0 0 0 0 0 0 0 0 (n³ just above 65^38), a repeat, so nothing in it
  can be nice and both sides keep nothing (`clipped` = 0 in every slice log). Likewise base 64 starts with n² digits
  1 0 0 … and ends with 3 63 63 …, base 65 ends with 64 64 …. So "the clipped ends of the range" are tested only in
  the sense that the reference keeps nothing where the definition allows nothing; the nearest survivor-bearing
  intervals found (`nearend.log`: 0.2 % above the base-64 start, 0.6 % below either end, 11 % above the base-65
  start) were tested instead and agree exactly. A clipped top that certifies a valid mask does not occur at these
  two bases.
- **Sampling.** 16 intervals of ~2^30 n; the bases hold 3.8·10^22 and 2.8·10^23 n. The seeded intervals were drawn
  under a rule that keeps only intervals where survivors exist (§2); draws with repeated certificates are vacuous by
  construction.
- **The full check and the nice numbers.** No nice n exists in these intervals; `unique_digits` was not exercised.
- **Shared definitions.** My sets use the same definitions as the reference (the digit-sum residue, the low digits,
  the top certificate as "digits constant over the top's interval"). B_{10,10} depends only on J = 10 bounding the
  certificate (a bound checked on paper and by measurement); B\* additionally depends on my own reading of the
  certificate's definition, independently coded. A defect in the definition itself (e.g. the shape being unsound
  as designed) is outside this test; the definition's soundness argument is DESIGN.md's.
- **Base 40 control: not run.** The harness takes the base's field coordinate (`Coord::for_base`), which only bases
  64, 65 and 68–70 have, and `brute.c`/`bf.py` hard-code the shape's 10 bottom digits; a small-base control would have
  needed another shape and was not worth the CPU time against the base-65 intervals. The whole-small-base tests in
  `cpu.rs` remain the evidence there.
