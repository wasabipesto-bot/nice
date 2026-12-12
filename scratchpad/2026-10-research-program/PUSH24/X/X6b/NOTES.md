# X6b: cell excision against the middle-out chunk order: notes (2026-12-12, 03:05–03:55 UTC)

Labels: **[P]** proved / plain computation, **[M]** measured here (exact), **[J]** judged.
Decides X6 (`../X6/NOTES.md`). **Verdict: fails** (best kept-word ratio ×1.125 at digit resolution, ×1.136 at
piece resolution, against the ×1.15 kill line).

## What was built

- Source exported read-only (`git archive 20f2a8c2` → `~/x6b-build`, own target dir); one module added as a child of
  `midout::cpu` (copy in `src/x6b_module.rs`) and a driver example (`src/x6b_example.rs`). Nothing in the repository
  or its worktrees was touched.
- It reuses the code's own `SliceSetup::new` (parents, tops, key, class buckets), `child_mask`, the probe rule and the
  64-child chunking, so (i) is the code's join, not a reimplementation. **Check [M]:** on every one of the 25 base-64
  slices, children, chunks, flat, tops and `kept` equal `slice_join_threads`'s counts exactly (e.g. slice 712012851:
  kept 123,163,397, the number in `G2/BUILD-NOTES.md`).
- Per certified top (`analyze_top`): the breaks j₂ − 1, j₃ − 1 (first differing position from the top down, the same
  rule as `top_cert_split`); every n² cell boundary at j₂ − 1 and n³ boundary at j₃ − 1 inside the top found exactly
  (U384, binary search on n); pieces; a piece is dead iff its new n² digit or new n³ digit is in the top's mask or the
  two are equal (only for a power with a break above k; at base 64 always, j₂ ≈ 17, j₃ ≈ 30 > k = 10). Dead runs
  (merged), and **dead3**: a value e of digit 3 of n (= f0 − 1) is dead iff its whole sub-interval [e·64³, (e+1)·64³)
  lies in dead runs (**digit resolution**). **Piece resolution**: a chunk is dead for a top iff every child's m lies
  in a dead run (exact).
- Unit of measurement: a whole **slice** (shape (f0, k) = (4, 10), coordinate (4, 8, 5), range [2^75, 2^76)): its
  64 units, all ≈ 2.39·10⁵ certified tops (every lead of the base's range), all 63 × 64 class buckets. **25 slices**
  at spread pip values (712012851 and 24 at random offsets in each 24th of [0, 2^30), `pips_main.txt`); ≈ 6.0·10⁶
  tops, 6.26·10⁹ probes. One slice ≈ 56 s on 3 threads, 0.28 GB.

## What a "word" is in the kernel

The kernel's unit is right: one **kept probe** = one (top, 64-child chunk) pair that passes the common-mask skip, on
which the kernel ORs the top's digits' bit-slices to get the 64-pair word (`cpu.rs` `Counts::kept`; the main kernel
is ≈ 5.4 of 7.7 ms per slice on the 3080, `G2/BUILD-NOTES.md` §9.4). So the measure is `kept`. The chunk *is* the
word (64 children); there is no coarser skip unit.

## Results (exact, 25 slices; full table `table_main.md`, raw `out_main.txt`)

Ratio = (i) today's kept / variant's kept. Spread = min–max over the 25 slices.

| order of each class bucket | kept, common skip only | kept with excision, digit res. | ratio | kept, piece res. | ratio |
|---|---|---|---|---|---|
| **(i) today: key** (ties by r = by m) | 3.077·10⁹ | 2.858·10⁹ | 1.077 (1.075–1.078) | 2.849·10⁹ | 1.080 (1.079–1.082) |
| **(ii) (digit 3, key)** | 6.258·10⁹ | 3.851·10⁹ | **0.799** (0.797–0.800) | 3.827·10⁹ | 0.804 |
| (iii) m itself | 6.258·10⁹ | 3.851·10⁹ | 0.799 | 3.569·10⁹ | **0.862** (0.860–0.864) |
| (digit 3 div 4, key) | 5.351·10⁹ | 3.808·10⁹ | 0.808 | 3.787·10⁹ | 0.813 |
| (digit 3 div 16, key) | 3.957·10⁹ | 3.347·10⁹ | 0.920 | 3.333·10⁹ | 0.923 |
| (iv) (top 2 key bits, digit, key) | 4.619·10⁹ | 3.034·10⁹ | 1.014 | 3.006·10⁹ | 1.024 |
| (iv) (top 3 key bits, digit, key) | 4.048·10⁹ | 2.781·10⁹ | 1.107 | 2.753·10⁹ | 1.118 |
| **(iv) (top 4 key bits, digit, key)** | 3.711·10⁹ | 2.735·10⁹ | **1.125** (1.123–1.127) | 2.708·10⁹ | **1.136** (1.134–1.139) |
| (iv) (top 5 key bits, digit, key) | 3.439·10⁹ | 2.734·10⁹ | 1.125 (1.123–1.127) | 2.711·10⁹ | 1.135 |
| (iv) (top 6 key bits, digit, key) | 3.248·10⁹ | 2.768·10⁹ | 1.112 | 2.750·10⁹ | 1.119 |
| (iv) (top 7 key bits, digit, key) | 3.132·10⁹ | 2.810·10⁹ | 1.095 | 2.797·10⁹ | 1.100 |
| (iv) (top 3/4/5 key bits, digit div 4, key) | – | – | 1.025 / 1.062 / 1.089 | – | 1.032 / 1.070 / 1.097 |

Per slice the numbers barely move (every ratio's spread over 25 slices is ±0.002): the slice's structure is the
same everywhere in the range [M].

1. **[M] The common-mask skip and the m order are incompatible.** Today's key order keeps 0.492 of the probes; any
   digit-major order keeps 0.99–1.0 of them (the chunk's common mask is empty when its 64 children come from all 256
   keys). Excision then removes 38 % of those probes, but from a base twice as large: (ii) is **×0.80, worse than
   today**; (iii) at exact piece resolution ×0.86.
2. **[M] The best compromise is (top 4–5 key bits, digit 3, key)**: ×1.125 at digit resolution, ×1.136 at piece
   resolution. Fewer key bits lose the skip, more lose the contiguity; the optimum is flat at 4–5 bits.
3. **[M] With no reordering at all** (today's key order, a 64-bit digit set per chunk, one extra AND per probe), the
   dead-chunk skip gives ×1.077 (×1.080 at piece resolution): ties inside a key are already in m order.
4. **[M] What excision is worth in principle**: 45.2 % of the n of a top lie in dead pieces (G = 1.83 at n level,
   as X6's model predicted, 1.89); 26.0 of 64 digit values per top are wholly dead (40.6 %). A layout that kept
   both the skip and contiguity would reach ×1.68 (digit) to ×1.82; the measured orders reach 1.13.
5. **[M] Per top** (3 slices, `out_check.txt`): kept probes today p10/p50/p90 = 309/519/748 (mean 515.7). Ratio
   today / (ii) per top: p10 0.42, p50 0.76, p90 2.31; today / (4 key bits, digit): 0.72 / 1.06 / 2.63. A per-top
   choice between today's layout and the (4-bit, digit) layout, with an oracle and both layouts in memory, would
   give at most ×1.246 (sum of per-top minima: 98.84·10⁶ against 123.16·10⁶ on slice 712012851).

## Extra cost per top

[M] 20.6 pieces per top, 19.6 cell boundaries inside the top, of which 5.86 are dead/live transitions (the only
boundaries an implementation must evaluate: a cell's digit value is known from the two ends' values, which the
certificate already computes). Against 515.5 kept probes per top: 1.1 % of the probe count (3.8 % if every boundary
is evaluated). Per slice: 1.40·10⁶ transition evaluations against 123·10⁶ kept probes and 2.1·10⁶ certificates.
[J] By the affine form (c·b^q − P²)/(2P) per boundary, widened by one for soundness, a boundary costs about one
certificate's worth of arithmetic; the tops stage (2.1·10⁶ certificates) is 0.36 ms of a 7.7 ms slice, so the
transitions would add ≈ 0.25 ms ≈ 3 % of a slice: under 5 %, but not by much. The cost is not what decides it.

## Exactness

- **[M] Small bases, exhaustive (every n of the range; `out_small.txt`, `out_small2.txt`)**: bases 18 (shapes (1,3),
  (1,4)), 20 ((2,4), (1,4)), 22 ((2,4)): for every n under a certified top, "n lies in a dead run" equals the
  independent per-n test `dead_direct` (full digits of n², n³ and the top's certificate) in both directions (0
  mismatches of 9,459 / 101,055 / 422,139 n); dead digit ⇒ `dead_direct` (0 violations); **no dead n has all its
  digits distinct** (0 of 2,901 / 22,133 / 29,613 / 96,065 dead n), so no excised n is nice or passes the full
  digit test. The join's survivors (order (digit, key)) equal brute force `q_shape` as sets, and with excision equal
  exactly {q_shape(n) ∧ n's digit not dead} as sets; every removed n is `dead_direct`.
- **[M] Base 64, three slices** (712012851, 437108657, 1044016266; `out_check.txt`): today's survivors (count and sum
  of n) equal the code's `slice_join` (11,768,560 etc.); under the (digit, key) order the same survivors are produced
  (count and sum equal: order independence); with excision 4.62·10⁶ (39 %) are removed at word level and 4.83·10⁶
  (41 %) at bit level, **every removed n checked dead by `dead_direct`** (0 failures). No nice n. At base 64 the set
  comparison is by construction (same words, same tops) plus count/sum and a per-n check of every removed n; literal
  set equality was done at the small bases.
- [P] Soundness: a dead n has a digit of n² (or n³) at a position outside the top's certificate equal to a certified
  digit or to the other power's new digit, so it is not nice.

## Verdict (rule fixed in advance): **fails**

(i)/(ii) = **×0.80** as specified; the best order found, (top 4 key bits, digit 3, key), gives **×1.125** at digit
resolution and ×1.136 at exact piece resolution, spread ±0.002 over 25 slices; all below ×1.15. Extra cost ≈ 1 %
of probes (≈ 3 % of a slice [J]) would have passed. What would move it: a skip that does not need the key order
(nothing found), or two layouts with a per-top choice (≤ ×1.25 with an oracle, at twice the child-list memory).

**Side result, not part of the verdict [M]:** with no change of layout, a per-chunk digit set and a per-top dead
digit mask skip 7.7 % of today's kept probes, and bit-level excision at digit resolution removes 41 % of survivors
before the expansion and prefilter (the expansion is ≈ 1.1 of 7.7 ms per slice). Together worth perhaps 5–10 % of a
slice [J], for ≈ 3 % in the tops stage [J]; a small optimisation, not a structural gain.

## For the dead-ends file (X6's draft, completed)

*Top certificates on square/cube-root cells instead of digit prefixes (PUSH24 X6, X6b): splitting each top at the cell
boundaries of its first uncertified n² and n³ digit drops ×1.2–2.1 of the pairs at bases 18–22 and 45 % of the n of a
base-64 top (as much as one more digit of top depth) for ≈ 6 boundary evaluations per top, but the dropped n are
contiguous only in the low part m of n, so the saving survives only in a layout sorted by m, where it failed against
the common-mask chunk skip's key order: exact on 25 base-64 slices, (digit of m, key) order keeps ×1.25 more words
than today and the best hybrid (4 key bits, digit, key) saves only ×1.125–1.136 (kill line ×1.15); without reordering
it skips 7.7 % of words and 41 % of survivors.*
