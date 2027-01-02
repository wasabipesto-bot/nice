# Pull request 366 (`contrib/lumen/fast-children/`, claim 365): referee A

**Verdict: PROVED AS STATED** (all three end statements, `allowed_lower`, `lower`, `joint`, and every
intermediate statement of the six modules), by reading every line of the Lean statements and proofs and
following the notes, taking as given the imported statements of 364, 356, 354 and C4.109 exactly as their
sources state them (list in Q3). No error, no gap. Lean not compiled by me. The compile report
`contrib-checks/compile-2027-01-02/REPORT.md` did not exist when these verdicts were written; its
`logs/Check366.log` did (the six modules exit 0 with warnings as errors; all fourteen theorems on `propext`,
`Classical.choice`, `Quot.sound` only): every statement and definition it prints agrees with my reading below,
hypothesis by hypothesis. My files: `pr366/A/FIRST.md` (written before the
proofs), `margins.py`/`margins.out`, `curves.py`/`curves.out`, `mutants.py`/`mutants.out`.

**The statement that may be recorded.** For naturals b, T, n, reals A, B with 0 < b ≤ B, B/8 ≤ A, A + 1 ≤ B,
A + n ≤ B, q = 3/2 or 2/3, T ≥ 1, (32T⁴)⁵ ≤ b, and a finite set D of naturals fixed first, there is
E ⊆ {0, …, n−1} with 4T²·#E ≤ B such that for every j < n outside E, every cut u ≤ v ≤ b on which every closed
unit has slope in [2/3, 1] (`Block`), every z ∈ [(A+j)/B, (A+j+1)/B] with a = q·z^(q−1) ∈ [2/3, 1]:
#{u ≤ r < v : r ∉ D and 356's `Long` holds on the unit b(A+j) + r} ≥ p_a(v − u − #D) − 12b/T − 64
(`allowed_lower`; `lower` is the weighted form for one parent under C4.109's `Regular`). Given a second row
(power p, origin C, length N, same b, B, D) and T ≥ 60000, #D ≤ 3b/10: two sets E, F with
2T²(#E + #F) ≤ B such that for all j ∉ E, k ∉ F, fast cuts as above with v − u ≥ b·d(a) − 2, every slow cut
l ≤ r ≤ b, every y in the slow parent with p·y^(p−1) = 1/a: #kept − #bad ≥ 0.006b (`joint`). A comparison of
two cardinalities only; no content below b = (32·60000⁴)⁵ ≈ 1.2268·10^103 (104 digits).

## Q1. Proved as stated? (by reading every line and following the notes)

Yes, for every theorem. Step by step (ε = 16/B throughout):
- `freeze`: each field of 356's `Model` is discharged: `cont` from 356's `derivative` (domain via 364's `within`,
  `sample_mem`); `grows` = 364's `increasing_graph`; `span` Y1 ≤ Y0 + 1 from 364's `chord` at x = 1 and speed ≤ 1
  (`InBand`); `slopes` = `InBand`; `ref` = hypothesis; `drift` = 364's `drift_bound` with slope z = a; `affine`:
  Y t − Y 0 − a t = (speed s − a)·t by `chord`, so |·| ≤ ε·t ≤ ε (t = 0 separately). Correct.
- `in_gap`, `accept_eq`: for 0 ≤ lo < hi ≤ 1, `miss lo hi y` = 1 iff lo < fract y < hi (open), so
  1 − miss = `accept (−2ε) a y` = [fract y ≤ left a − 2ε or right a + 2ε ≤ fract y] with both ties accepted.
  Checked by hand: in the gap, fract(y − lo) = fract y − lo ∈ (0, hi − lo); at or outside the edges 364's `at_edge`
  gives 0. `arc_bounds` is 354's `separated` at z = −2ε, |z| ≤ 1/50 ≤ 1/10. Correct.
- `arc_length`: 1 − (hi − lo) = 1 − (right − left) − 4ε = 2/5 + 19a/50 − 4ε = p_a − 4ε with 354's `formulas`
  (left = 7/10 − 31a/100, right = 13/10 − 69a/100). Exact (margins.out, 3005 points, and by hand).
- `minorant`: 356's `comparison` (hypotheses: `Model`, ε ≤ 1/20; here ε ≤ 1/100) gives accept(−2ε) ≤ hit;
  364's `at_origin` identifies Y 0 with C4.109's `value`. Correct.
- `weighted_lower`: C4.109's regularity (364's `Regular`) applied to the arc `miss lo hi` (an `Arc lo (hi − lo)`
  by 364's `miss_arc`; 0 ≤ hi − lo ≤ 1 by `arc_bounds`): Σw·miss ≤ (hi − lo)W + 12b/T; with w ≥ 0 and the pointwise
  `minorant`: gains ≥ W − Σw·miss ≥ (p_a − 4ε)W − 12b/T. Correct.
- `lower`: ε ≤ 1/100 from 364's `small_drift`; 4εW ≤ 64 from W ≤ b ≤ B (364's `weight_bound`). Correct; 64 is
  attained by the proof's bound at W = b = B.
- `permit_weight`: W(1_{∉D}) + W(1_D) = v − u (cast of v − u is `Nat.cast_sub` with u ≤ v) and W(1_D) ≤ #D
  (364's `mask_weight`). `as_kept`: Σ 1_{∉D}(r)·hit(r) = #kept. `allowed_lower`: Grid built from `Row` + A + n ≤ B
  + 0 ≤ 1_{∉D} ≤ 1; E from 364's `good_rows` (i.e. C4.109's `all_arcs`) for this one mask; p_a ≥ 0. Correct.
- `cancellation`, `surplus`, `joint`: see Q4. Correct.
Scan of the six files for `#eval`, `run_cmd`, `IO`, `unsafe`, `initialize`, `implemented_by`, `extern`, `elab`,
`macro`, `syntax`, `native_decide`, `sorry`, `admit`, `axiom`, `opaque`, `set_option`: no hit.

## Q2. Is the object the record's object?

- `Long` is 356's `Lumen.CurvedUnits.Long`, unchanged (∃ r ∈ [0,1], r = 0 or Y r integral, r + d(F r) ≤ 1, floor
  of Y constant on the half-open [r, r + d(F r))), with d = 354's `depth` = (3/10)(1 + 1/t) + 1/100 =
  31/100 + 3/(10t), the notes' d(a). `kept` filters `Ico u v`: each offset counted once.
- The phases are C4.109's `value q A B b j r` = m((b(A+j) + r)/m)^q, m = bB, the same points as Y(0) of the unit.
- The fast curve is the record's g = S∘F⁻¹ (u^(3/2) or u^(2/3)) in fast units, slope a ∈ [2/3, 1]; the slow row
  of 364 has slope 1/a ∈ [1, 3/2] (g⁻¹). Same D for both digits (the record's one alphabet).
- The parent: Lean's parent is the fast level-j unit P = A + j (A real: "digit" r only when P is an integer, as
  the notes say), the cut [u, v) the part of it in the cell; the reference a = slope at ANY z of the parent
  (the record's "slope at any point of the parent", with the explicit tolerance 16/B).
- The phase test is the record's §2.1 condition u ≤ 1 − ad or u ≥ 1 − a(1 − d) shrunk by 2ε on each side, ties
  included; its set has length p_a − 4ε (record: p_a).

## Q3. Hypotheses as the Lean text states them; can they hold together; the record's parameters

`allowed_lower (D) (p : Row q A B b) (hn : A+n ≤ B) (ht : 0 < T) (hb : (32*T^4)^5 ≤ b)`; `Row` = `power q`
(q = 3/2 ∨ q = 2/3), `0 < b`, `(b:ℝ) ≤ B`, `B/8 ≤ A`, `A+1 ≤ B`; inner: `j ∈ range n, j ∉ E`, `u ≤ v`, `v ≤ b`,
`Block q (A+j) B b u v` (every r ∈ Ico u v: speed ∈ [2/3, 1] on the closed unit), `z ∈ segment (A+j) B`
(= Icc ((A+j)/B) ((A+j+1)/B)), `a ∈ Icc (2/3) 1`, `slope q z = a`. `lower`: `Grid q A B n b w`, `0 < T`, hb,
`j ∈ range n`, `Regular b T w (value q A B b j)`, the same cut, `Block`, z, a. `joint {C p} {N} (D)
(fast : Row q A B b) (hf : A+n ≤ B) (slow : Row p C B b) (hs : C+N ≤ B) (ht : 60000 ≤ T) hb
(hd : #D ≤ 3/10*b)`; inner: j ∉ E, k ∉ F, u ≤ v ≤ b, `Block`, `l ≤ r`, `r ≤ b`, z ∈ segment (A+j) B,
y ∈ segment (C+k) B, a ∈ [2/3, 1], `slope q z = a`, `slope p y = 1/a`, `b*depth a − 2 ≤ v − u`.
They hold together: q = 3/2 needs z ∈ [16/81, 4/9], q = 2/3 needs z ∈ [8/27, 1], both inside Row's [1/8, 1];
p·y^(p−1) = 1/a ∈ [1, 3/2] is reachable for both powers; `Block` holds on parents inside those ranges
(0 failures over 5,301 + 64,000 units tested, curves.out, mutants.out). Natural subtraction: none (v − u is a
real difference; `Nat.cast_sub` only under u ≤ v). Lean's division by zero: T > 0 is required wherever 12b/T
matters; B > 0 follows from Row. The record's parameters meet them for large b except `Block` near the split
t = 2/3 and at the ends of I, which a later link must discharge (the record's "dropping O(1) cells").
**Imported statements used** (as their sources state them): C4.109 `all_arcs` (through 364's `good_rows`),
`Grid`, `value`, `Arc`; 364: `Row`, `segment`, `origin`, `of_grid`, `scale_pos`, `within`, `sample_mem`,
`drift_bound`, `increasing_graph`, `chord`, `miss`, `miss_arc`, `at_edge`, `Regular`, `good_rows`, `weight`,
`at_origin`, `small_drift`, `weight_bound`, `mask`, `mask_weight`, `bad` (with `Supports`), `forbidden`; 356:
`unit`, `Model`, `Long`, `hit`, `end_mem`, `comparison`, `power`, `slope`, `graph`, `speed`, `derivative`; 354:
`depth`, `left`, `right`, `rate`, `accept`, `formulas`, `separated`; C4.107's `domain` = [1/8, 1]. Each hypothesis
is discharged where used (listed in Q1). `forbidden` in `joint`: Row p C B b, C + N ≤ B, 0 < T, hb; inner k ∉ F,
l ≤ r ≤ b, y ∈ segment, a ∈ [2/3, 1], slope p y = 1/a: all supplied. **No imported statement found false or empty.**

## Q4. Constants re-derived (exact; margins.out)

- p_a − 4ε and 4εW ≤ 64 (Q1). 12b/T from C4.109 unchanged.
- `cancellation`: p_a(x·d(a) − 2 − 3x/10) − (p_a/a)(3x/10) = p_a x/100 − 2p_a, since d(a) − (3/10)(1 + 1/a) = 1/100
  (exact at 903 points and by hand).
- `surplus`: f − s ≥ p_a b/100 − 2p_a − 24b/T − 64 − 128/5; p_a ∈ [49/75, 39/50] is increasing in a and the
  bound is increasing in p_a for b > 200, so **the worst a is 2/3**, and the extreme cases are v − u = b·d(a) − 2,
  #D = 3b/10 (coefficients +p_a and −p_a(1 + 1/a)). At a = 2/3, T = 60000: (49/7500 − 1/2500)b = (23/3750)b
  = 0.0061333b; minus 0.006b leaves **b/7500**; the margin is ≥ 0 from b ≥ 681,800 (687,000 with −2p_a ≤ −2 as
  in the Lean proof, which uses b ≥ 10⁶ from 32⁵ = 33,554,432). 12b/T ≤ b/5000 at T ≥ 60000: as the notes say.

## Q5. Rules of the claim (quoted in the assignments file)

- *A missed endpoint*: met. Arc ties accepted on both sides (`miss` open, `accept` with ≤); exact ties on actual
  curves tested for both powers at both ends (12 instances, all Long by exact certificate, curves.out); cut
  `Ico u v` with v ≤ b so r < b; z on the closed segment; `Long` on the half-open [r, r + d).
- *The long predicate changed*: met (356's, unchanged; Q2).
- *An exceptional set per slope or cut*: met. In `allowed_lower` E is chosen after D and before j, u, v, z, a;
  in `joint` E (fast mask 1_{∉D}) and F (slow mask 1_D) after D and before everything else.
- *Independence needed*: met; `joint` is a subtraction of two separately proved bounds, no joint law.
- *0.006b not left*: met, with b/7500 to spare at the worst point (Q4).

## Q6. The controls of `check.py` (read, not run), with my own code

- 909 exact margins (101 values a = i/300 × 3 values of v − u × 3 of #D at T = 60000, b = (32·60000⁴)⁵):
  reproduced, all ≥ 0.006b, smallest margin b/7500 at a = 2/3, v − u = ⌈b d⌉ − 2, #D = ⌊3b/10⌋.
- "Full slow charge leaves b/1875": reproduced exactly ((49/75)(0.76 − 0.3) − 0.3 = 1/1875).
- At b = B = 10⁴, offsets 0, 17, … (589 per reference, 9 references): 5,301 offsets, 2,314 first-branch and 1,455
  second-branch acceptances, 1,532 unclassified, 144 mask/cut checks: all reproduced (curves.out). Beyond
  check.py: each accepted unit certified `Long` by 356's definition with the actual slope F (not d(a) + ε), by
  exact rational brackets of the roots (0 not certified); `Block` checked per unit (0 failures); 31 rejected
  units are `Long` (allowed: the test is only sufficient).

## Q7. Differences from the recorded text (C4.38 §2)

- §2.1 phase condition and length p_a: same, minus 4ε (explicit constant). Slope at any point of the parent with
  tolerance: 16/B (explicit constant).
- §2.4 "the number of long children is bℓp_a + o(b); those with a forbidden fast digit ≤ (3b/10)p_a + o(b)":
  here one lower bound for long children with allowed fast digit, p_a(v − u − #D) − 12b/T − 64 (narrower: lower
  bound only; explicit constant; exceptional parents B/(4T²), of order B at fixed T, inherited from C4.109, not
  o(b^j)).
- "Counting from the slow side ≤ (3b/10)p_a/a + o(b)": 364's `forbidden`, used as given.
- "Subtraction leaves ≥ b p_a/100 + o(b)": `joint`, 0.006b (explicit constant), but **only as a difference of two
  cardinalities**: that S bounds the long fast children with allowed fast digit and forbidden slow digit (the
  matching), partial units, repeats, exceptional parents and the induction are not here (narrower; the notes say
  so). Parents: fast unit P with a cut, not the cell J; the "ℓ ≥ d(a)" becomes v − u ≥ b d(a) − 2 (hypothesis).
- `Block` is an extra hypothesis not in the record's sentences (narrower).

## Q8. What the record may state, and what it must not

May state: the statement above (given 364, 356, 354 and C4.109 as their sources state them). Must not state: that
the surplus counts actual children with both digits allowed, any matching, §2.4 in full, content at a reachable
size, an exceptional set of size o(B) at fixed T, the positive start, or anything about conjecture 4 beyond
"open".

## Q9. Anything that should stop the recording

Nothing in 366 itself. It stands or falls with 364's `forbidden`, `good_rows`, `drift_bound`, `chord` and 356's
`comparison` (not yet recorded; checked by other referees now); if 364's `forbidden` were withdrawn, `joint`
falls and `allowed_lower`/`lower` stand (they use only 364's geometric lemmas, `Regular`/`good_rows`,
`mask_weight`, and 356's `comparison`). The compile logs show a clean compile; the compile report itself is to
be read when written.

## Points for every pull request

1. **Derive first**: `FIRST.md` derived F − S ≥ p_a b/100 − 2p_a − 24b/T − 448/5 and the arc length p_a − 4ε
   before the proofs; identical to the Lean route. My sufficient threshold (681,800) is slightly lower than the
   proof's (687,000, then 10⁶); no other difference.
2. **End statements in ordinary mathematics**: as in the recordable statement and Q3. Index ranges: j < n
   (`range n`), r ∈ [u, v) half-open, u ≤ v ≤ b; z, y on closed segments; a ∈ [2/3, 1] closed; `Block` on the
   closed unit [0, 1]; T ≥ 60000 weak; 6/1000·b ≤ … weak; exceptional bound 4T²#E ≤ B weak. Differences from the
   notes: none of substance. From the assignments file's reading: (i) `lower` is a one-parent statement under
   the hypothesis `Regular` (no exceptional set inside it), not "outside an exceptional set"; (ii) the reading
   omits `Block` and the reference point z (any point of the parent) and the second row's own power p; (iii) the
   joint's threshold is a hypothesis of the imported bounds; the subtraction itself needs only b ≥ 681,800.
3. **Constants and thresholds**: Q4. `allowed_lower` holds from b ≥ (32T⁴)⁵ and says more than the trivial bound
   (a positive count) only when 12b/T + 64 < p_a(v − u − #D) ≤ (39/50)b, i.e. from T = 16, b ≥ 2¹⁰⁵ ≈ 4.06·10^31;
   `joint` from b ≥ (32·60000⁴)⁵ ≈ 1.2268·10^103. No content at any reachable size; the inner pointwise
   statements (`freeze`, `accept_eq`, `minorant`) hold from B ≥ 1600 and were tested there.
4. **Tests**: both powers; a at both ends (a = 2/3 in margins; references with a from 0.6734 to 0.975 in curves,
   from 0.70 to 0.75 in mutants); ties at lo and hi on actual curves (12, exact); the smallest B allowed by
   `minorant` (16/B = 1/100, b = B = 1600, full rows of 1600 units, reference at the far end of the parent:
   mutants.out); cuts (0, 0), (n − 1, n), (1, n − 1), (0, n) with four masks.
5. **Changes that must fail** (exact; margins.out, mutants.out): see the section below.
6. **Controls of `check.py`**: Q6.
7. **Against C4.38 §2**: Q7. Formalised: the §2.1 sentence on the phase set (sufficient direction) and its curved
   version with slope at any point of the parent; of §2.4 the fast count with the forbidden fast digits (lower
   bound) and the subtraction, as a numerical comparison. Not delivered: matching of children across the two
   lists, multiplicities, partial slow ends, same-pair repeats, the exceptional parents' accounting, `Block` at
   the split and the ends of I, §2.4's induction, any threshold of reachable size.
8. **Rules of the claim**: Q5, all met.
9. **What the record may state**: Q8.

## Changes that must fail

- T ≥ 45000 in place of 60000: the b-coefficient of the margin at a = 2/3 is exactly 0, so the derived bound
  falls short by a constant for every b: **fails exactly**. T ≥ 45001: coefficient 1/84,376,875 > 0 (room).
- #D ≤ (3/10 + δ)b: the derived bound holds for large b iff δ < 1/12250; at δ = 1/100 the coefficient is −81/5000:
  **fails exactly**.
- 0.006 → 0.0062: coefficient −1/15000 at a = 2/3: **fails exactly** for every b.
- v − u ≥ b d(a) − cb: holds iff c < 1/4900; c = 1/4000 **fails exactly** (coefficient −3/100000).
- The phase test with the margin of the other sign (accept(+2ε), the necessary test, used as a minorant):
  accepted units certified NOT `Long` exactly: 1,293 (q = 3/2) and 1,324 (q = 2/3) of 32,000 each at
  b = B = 1600: **fails exactly**.
- The phase test without margin (ε = 0): on check.py's grid (b = B = 10⁴) no failure (room: the true drift is
  far below 16/B); at b = B = 1600 with the reference at the far end of the parent: 16 (q = 3/2) and 1 (q = 2/3)
  accepted units certified NOT `Long`, e.g. q = 3/2, a = 14011/20000, P = 348, r = 341: **fails exactly**.
  The correct test accepted 20,215 and 20,354 units there, every one certified `Long`.
(The first four are failures of the derivation from the two imported bounds, not counterexamples to a true count.)

## What I could not check

The compile (not mine; report absent at writing); the imported statements of 364, 356, 354 themselves (taken as
given, as assigned); C4.109's regularity at any testable size (no content below 6.4·10^29); `Supports` and
`forbidden` of 364 beyond their statements.

## Rule breaches of my own

One small Python edit of my own script on the shared reading machine was run without a fresh load reading in a
call of its own immediately before it (the load had been read two calls earlier at 0.17; the edit took well
under a second). Nothing else; nothing of mine is left running on the shared machine or the M4.
