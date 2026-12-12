# X6 (own idea): top certificates on output-cell pieces: notes (2026-12-12, 02:51–03:05 UTC)

Labels: **[P]** proved or plain computation, **[M]** measured here (exact, every n of the field), **[J]** judged.
Files: `SKETCH.md`; `cells.py` → `out_small.txt`, `out_17_20.txt`, `out_v2_small.txt` (first pass: unit-cost totals);
`words.py` → `out_words_*.txt` (`out_words_v4.txt` is the final run: exchange rate, digit resolution, word layouts).
Run as `nice -n 19 timeout 300 python3 -I words.py 18 20 22`.

## The idea

A top entry today is a digit prefix of n: the interval I_P of width b^f0, certifying the output digits that are
constant on all of I_P (checked: neither main's `overlap_join.rs`/`cpu_join.rs` nor the midout branches split a
top at a square- or cube-root boundary). The first uncertified digit of n² (position j₂ − 1) is constant on the
**cells** between consecutive points √(c·b^(j₂−1)), which cut I_P into F pieces (F ≈ the number of cells the image
spans; same for n³). On each piece that digit is certified; a piece whose new digit repeats one of the top's own
digits is dead, and every n in it can be dropped **before pairing** [P: sound by construction; it is the top's own
repeat rule applied on a finer interval]. A piece is an interval of m = n mod b^f0, so if a top's bottoms are
ordered by m, a dead piece is a contiguous run of bottoms that is never touched. This is outside the view model
of BX.1 A3 / ROUND3, whose views are digit-fixed prefixes and residues: cells are intervals not aligned to digits
of n.

## What was measured (exact, bases 17–22, every shape with t, k ≤ L − 1, t + k ∈ {L+1, L+2})

| b | shape (t, k) | live tops | pairs/top | top's certified digits c | **G = pairs plain / pairs with cell pieces** | uniform model 1/((1−c/b)(1−(c+1)/b)) | G of plain deepening t+1 | dead runs per top Fd (pieces F) | G at digit resolution |
|---|---|---|---|---|---|---|---|---|---|
| 18 | 3, 3 | 409 | 0.5 | 3.43 | **1.661** | 1.626 | – | 1.69 (6.5) | 1.661 (f0 = 1) |
| 18 | 2, 3 | 30 | 8.2 | 1.63 | 1.303 | 1.278 | 1.283 | 1.53 (8.1) | 1.237 |
| 20 | 3, 2 | 3,647 | 1.2 | 3.95 | **1.805** | 1.655 | – | 1.18 (4.9) | 1.805 |
| 20 | 2, 3 | 236 | 14.4 | 1.97 | 1.316 | 1.300 | 1.295 | 0.86 (5.1) | 1.269 |
| 22 | 4, 3 | 9,950 | 1.6 | 5.10 | **2.056** | 1.797 | – | 1.83 (7.8) | 2.056 |
| 22 | 3, 3 | 649 | 36.1 | 3.13 | 1.459 | 1.434 | 1.434 | 1.50 (8.6) | 1.362 |
| 22 | 2, 4 | 35 | 387.5 | 1.31 | 1.211 | 1.186 | 1.176 | 1.20 (9.5) | 1.155 |
| 22 | 3, 4 | 649 | 17.8 | 3.13 | 1.455 | 1.434 | 1.430 | 1.50 (8.6) | 1.360 |

(Bases 17 and 14 in `out_words_v3.txt`/`out_v2_small.txt`: same picture, G = 1.27–2.07. Brute-force per-n check of
the plain pair count at bases ≤ 16: equal; 69 found at base 10.)

1. **[M] One level of cell refinement removes exactly what one more digit of top depth removes**: G(cell, t) =
   1.21–1.46 against G(plain, t+1) = 1.18–1.43 at every shape where both exist (slightly more, since narrow pieces
   certify a further digit), and G = 1.66–2.06 at the deep-top shapes whose certified fraction c/b ≈ 0.19–0.25 is
   closest to production's (≈ 17/64 = 0.27, from L34).
2. **[M] Its cost is not b children per top but ≈ 1–2 dead runs per top** (Fd = 0.86–1.83; the whole piece list
   is F = 5–10). Plain deepening costs ×17–23 the top list at these bases. Excising at the resolution of one digit
   of m (keep a digit value unless its whole sub-interval is dead) keeps 75–100 % of log G (1.16–1.36 vs 1.21–1.46
   where f0 > 1).
3. **[M] The uniform model predicts G to within 0–13 % (always low)**: G ≈ 1/((1 − c/b)(1 − (c+1)/b)). At base 64
   with c ≈ 17 it gives **1.89** [J: extrapolation of a model that held at b ≤ 22; real b64 tops not counted].
4. **[M] It dies in a top-transposed word layout.** If 64 tops share a word against one bottom (overlap join,
   L34), a word is saved only when all 64 tops are dead at that m, and they never align: chunk of 64 tops
   ×1.00–1.12 at every shape with ≥ 20 tops per key group. It needs the **bottom-major** layout (one top against
   a word of bottoms), which is what the middle-out kernel already is (G2: a top probes 64-chunks of transposed
   bottoms), with bottoms ordered by m inside each class bucket. Small bases cannot test words: buckets hold
   < 64 entries per top there (bottom-major W = 64 gives ×1.02–1.08 at the shapes with many pairs per top, purely
   from fragmentation). At base 64 a top makes ≈ 6.5·10⁴ pairs (1.6·10¹⁰ per slice over ≈ 2.5·10⁵ tops,
   `G2/AUDIT-MO.md`), ≈ 8·10³ per probed class bucket, so a dead run is hundreds of entries long and the word
   boundary loss is small [J].
5. **[J] Cost at base 64:** ≈ 2·Fd ≈ 10–15 root-boundary evaluations per top (isqrt/icbrt of a ~160-bit number,
   or the affine approximation (c·b^q − u²)/(2u) widened by one for soundness), against ≈ 10³ 64-bottom words per
   top of which ≈ 47 % would be skipped. Negligible next to the saving.

## The obstacle that decides it

The middle-out kernel orders each class bucket by a pooled 8-bit **mask key** so that its common-mask chunk skip
works (it keeps 0.45–0.58 of chunk incidences, G2). Cell excision needs the bucket ordered by **m** (at least by
the digit of n at position f0 − 1, then by key inside each of the 64 sub-buckets of ≈ 127 entries). The two orders
compete: sub-buckets of two words each give the key sort little to group, so the chunk skip may lose much of its
×1.7–2.2. The net on the pair term is G_cell(≈ 1.6–1.9 at digit resolution) × (skip retained) / (skip today); it
clears ×1.3 only if the chunk skip keeps most of its power under the (m-digit, key) order. Not measurable at small
bases.

## Verdict: **open**

The idea works as a pruning rule [P, sound] and as an exchange rate [M]: one level of top deepening for ≈ 1–2
boundary evaluations per top instead of b children, with a measured pair-touch reduction of ×1.21–2.06 at bases
18–22 and a model value of ×1.89 at base 64. It fails in the top-transposed layout [M]. **The one sub-question that
decides it:** on real base-64 middle-out units (the G2 prototype's super-unit inputs), count kept 64-bottom words
per top (i) as today (key order + common-mask skip) and (ii) with class buckets ordered by (digit f0 − 1 of m, key),
the common-mask skip recomputed on that order, and each top's dead digit values from its n² and n³ cells at
j₂ − 1, j₃ − 1 skipped. Works if (i)/(ii) ≥ ×1.3 with tops' extra cost under 5 % of a slice; fails if < ×1.15.
CPU, one agent-day, exact (survivor sets must be equal to today's, since excision only drops n with a certified
repeat).

**If it fails, for the dead-ends file:** *Top certificates on square/cube-root cells instead of digit prefixes
(PUSH24 X6): splitting each top at the cell boundaries of its first uncertified n² and n³ digit drops ×1.2–2.1 of
the pairs at bases 18–22 (as much as one more digit of top depth) for 1–2 boundary evaluations per top, but the
dropped n are contiguous only in the low part m of n, so the saving survives only in a bottom-major layout sorted
by m, where it [failed/succeeded] against the common-mask chunk skip's mask-key order (fill in from the test).*
