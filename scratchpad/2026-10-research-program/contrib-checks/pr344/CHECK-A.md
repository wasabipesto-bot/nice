# Pull request 344 (`grid-start`, claim 343), referee A

**Verdict: PROVED AS STATED** (all 20 theorems, by reading every line of the seven modules against the notes, with
my own derivation written first in `A/FIRST.md`). No error, no gap, no counterexample. Lean not compiled by me.
`discrepancy`, `proportions`, `start` are unconditional finite statements with content at small sizes;
`ample` is a size inequality from s >= 160,002; `continuous_input` is CONDITIONAL (the continuous start and the
increments are hypotheses and open) and, like C4.105, says nothing below b > 2^12800. Conjecture 4 is OPEN and
nothing here bears on it.

**Recordable statement.** In Lean, for every natural b >= 1, T >= 0, finite Z of naturals, real xi and real N > 0,
with E = {t in [1/2, 199/200) : C4.97's `event b T Z t`}: E is Lebesgue measurable and
|#good - N vol(E)| <= 2b^T - 1; for N >= 5, |#good/#wide - vol(E)/(99/200)| <= 8b^T/N; hence if Z is a subset of
range b, 2T <= #Z, 2 alpha <= vol(E)/(99/200) and 8b^T <= alpha N, then alpha <= (#good/#wide)/p_T; and C4.105's
`prefix_rows` holds with its start hypothesis replaced by the continuous bound 2 alpha <= fraction at depth
`depth delta` for every Z in range b with 7s letters (and 2 depth <= s, implied there by `startBase <= b`).

## Q1. Proved as stated?
Yes, each of the 20. Read step by step:
- `upper`/`lower` (GDPoints): indices with sample in [a, c] lie in Icc ceil(Na - xi) .. floor(Nc - xi) (card <=
  N(c - a) + 1, with the empty case); Ioo floor(Na - xi) .. ceil(Nc - xi) lies in J when every sample in (a, c) does
  (card >= N(c - a) - 1). Both correct for real N > 0, any real xi, a <= c.
- `interval_error` (GDInterval): an order-connected S in the band lies between Ioo(inf, sup) and Icc(inf, sup),
  both of measure sup - inf, so volume.real S = sup - inf, and |#J - N vol S| <= 1. Empty S handled. Correct; no
  side convention is needed (the real pieces are [a, c) by right-continuity, but the proof never uses it).
- `index_lt`, `ordered`, `connected` (GDRank): `full b T t` = (floor(b^T t^2), floor(b^T t^3)) as naturals;
  both < b^T on the band (C4.88's `address_mem`), so index < 2b^T - 1; both nondecreasing; equal index at x <= y
  forces both coordinates constant between, and C4.97's `event_iff` (event depends on `full` only, t >= 0) makes
  the event constant. So each `piece k` (clean points with index k) is order-connected. Correct.
- `pieces`, `measurable`, `total_volume`, `mem_points`, `total_count` (GDPartition): clean = union over
  k < 2b^T - 1 of the pieces; pieces measurable (order-connected), disjoint, finite measure; the grid count splits
  by the same index (fibres). Correct.
- `discrepancy` (GDCount): sum over 2b^T - 1 pieces of errors <= 1, empty pieces contributing 0. Correct.
  `fraction_bounds`, `band_error` (|#wide - 99N/200| <= 1 from `interval_error` on the band) correct.
- `proportions` (GDStart): N/4 <= W from `band_error` (needs N >= 200/49; N >= 5 given); |H - Wf| <=
  |H - N vol| + |(W - 99N/200) f| <= 2D; divided by W >= N/4. Correct, and 8 is exactly what this gives.
- `start`: normalizer = (#Z)_{2T}/b^{2T} in (0, 1] (positivity from 2T <= #Z, <= 1 from #Z <= b); H/W >=
  fraction - 8D/N >= 2 alpha - alpha. Correct.
- `ample`, `continuous_input` (GDRecord): see (d), (e). Correct.

## Q2. The record's object?
Yes. The event is C4.97's `event` verbatim (floor letters, first T fractional digits of t^2 and t^3, all 2T
pairwise distinct and in Z), on the half-open band [1/2, 199/200); the grid is C4.103's `wide`/`good` with
C4.76's `sample` (j + xi)/N, j over all integers; the measure is Lebesgue (`volume.real`), normalised by
|I| = 99/200, which is the record's uniform probability on I (C4.38 §2). `normalizer b #Z T` is the record's
p_T = (z)_{2T}/b^{2T} (C4.83). No phase or frequency objects occur (those items of Q2 do not apply).

## Q3. Hypotheses as printed (from the sources; the compile log is not yet written)
- `discrepancy (hb : 0 < b) (hn : 0 < N) (T) (Z) (xi)`: |(#(good b T Z N xi):R) - N * volume.real (clean b T Z)|
  <= 2*(b:R)^T - 1.
- `proportions (hb : 0 < b) (hn : 5 <= N) T Z xi`: |#good/#(wide N xi) - fraction b T Z| <= 8*(b:R)^T/N.
- `start (hb : 0 < b) (hn : 5 <= N) (hz : Z ⊆ range b) (ht : 2*T <= #Z) (ha : 0 < alpha) (hs : 2*alpha <=
  fraction b T Z) (hg : 8*(b:R)^T <= alpha*N) (xi)`: alpha <= (#good/#wide)/normalizer b #Z T.
- `ample (hb : b = p*Q) (hb' : b = 10*s) (hδ : 0 < δ) (hq : p^(7+δ) <= Q) (hα : 0 < α) (hs : minimum δ α <= s)
  (ht : 2*depth δ <= s)`: 8*b^(depth δ) <= α * grid b p s.
- `continuous_input`: hb, hb', hδ, hq, hα, hs, ht, (hM : 0 < M), (hg : startBase (rate δ) <= b),
  (he : threshold M α <= b), S, (hc : ∀ Z ⊆ range b, 7*s <= #Z → 2*α <= fraction b (depth δ) Z), (hi : ∀ Z ⊆ range
  b, 7*s <= #Z → ∀ xi, 0 <= xi → xi < 1 → increments b #Z (depth δ) s (rate δ) M (share b Z (grid b p s) xi));
  conclusion: with L := rows α (grid b p s) s: 0 < L ∧ α*grid/(16*4^s) <= L ∧ Cube.prefixCount p Q b s L S.
They hold together: the first three at small sizes (2,653 instances of `start` with content in `A/gridcheck.out`);
the arithmetic hypotheses of the last two for large b (C4.105's `sizes`); hc and hi are the open inputs. The record's
choices meet them for large b: C4.38 §2 (written only) is the sentence that would give hc (see Q7, (e)); C4.41 §5 (2)
the increments; C4.41 §5 (3) and C4.105 the sizes.

## Q4. Constants re-derived
2b^T - 1: the index takes values in [0, 2b^T - 2]; re-derived, with room: on the band the index actually lies in
[floor(D/4) + floor(D/8), 2D - 2] (t^2 >= 1/4, t^3 >= 1/8), so at most 2D - 1 - floor(D/4) - floor(D/8) nonempty
pieces (asserted on all 24 cases of (g)); and adjacent good pieces telescope, so |H - N vol E| < R, the number of
maximal intervals of E, R <= ceil(K/2) <= D (asserted, error < R, on 30,576 comparisons). 8: re-derived (2D/W with
W >= N/4). 8 in `ample`: 8 <= alpha b from ceil(8/alpha) <= s <= b, and b^(T+1) <= b^((3/4+gap)s) <= grid from
4(T + 1) <= 3s (2T <= s and s >= 64 from `depth_cost`) and C4.105's `scales`. Observed worst cases: |H - N vol|/D at
most 0.93 (T = 0), 0.46 (T = 1), 0.074 (T = 2); |H/W - fraction|·N/D at most 0.93 for N >= 5, against 8.

## Q5. Rules of claim 343 (issue text, read with the GitHub CLI, read only)
- Not quadratic in b^T: met (linear, 2b^T - 1 pieces by the sum index).
- Event and half-open convention unchanged: met (C4.97's `event`, C4.103's `wide`, band `Set.Ico`).
- No regularity of the alphabet, no generic shift: met (any finite Z, any real xi).
- No sampled measure for Lebesgue measure: met (`volume.real`, measurability proved).
- No unspecified endpoint loss: met (`interval_error` exact for any order-connected set; `band_error` for W).
- T = 0, simultaneous jumps, sparse and full alphabets, exact endpoints, controls: met (statement includes T = 0;
  check.py covers the rest; reproduced in (g)).

## Q6. Contributed controls, reproduced with own code (`A/gridcheck.py`, exact; outputs `A/gridcheck.out`)
1,634 cells and 6 simultaneous internal cuts: reproduced exactly (cuts compared by t^6, lengths enclosed by integer
sixth roots at 10^-40, letters by the Lean floor definition, counts by exact ceilings). 3,000 count and 2,400 fraction
comparisons: their grid (5 alphabets x N in {1, 5, 27, 200, 45/7} x 5 shifts x 24 cases; 4 of 5 N are >= 5) is a
subset of mine: 30,576 count and 21,658 fraction comparisons, all pass, with more alphabets (letters >= b, random),
non-integral N down to 3/10, shifts -1000/3 to 3. Endpoints at N = 200, xi = 0, T = 0: 99 half-open, 98 open, 100
closed (reproduced). Left-limit control: at t = 2/3, b = 27, T = 1 the letters are 12 and 8 (event for {8, 12}); just
left of it 11 and 7 (no event): reproduced.

## Q7. Differences from the recorded text
- C4.38 §3 ("replacing continuous measure in §2 by that grid costs O(b^T/N) uniformly, by counting on the O(b^T)
  intervals cut by the powers") and C4.41 §5 (1): explicit constant (2b^T - 1 in the count, 8b^T/N in the fraction);
  wider (every b >= 1, T, finite Z, real xi, real N; the record uses xi in [0, 1) and Z in range b).
- `proportions` needs N >= 5: narrower than necessary, room (see mutants): the bound holds for every N > 0.
- `start` loses a factor 2 (2 alpha continuous gives alpha normalised) and needs 8b^T <= alpha N: explicit.
- The record's "A_T/p_T bounded above and away from zero": only the lower bound is delivered; the recorded links
  (C4.104 `wide_lower`, C4.105 `prefix_rows`) use only the lower bound, so nothing is missing for them: narrower,
  harmless.
- `continuous_input`: the continuous bound is a hypothesis (narrower than C4.38 §3, which cites §2 as proved in writing).

## Q8. What the record may state / must not state
May: the recordable statement above, "proved in Lean, contributed; given C4.103 (`wide`, `good`, `mem_wide`), C4.97
(`event`, `event_iff`), C4.88 (`address_mem`), C4.83 (`normalizer`), and for the last two theorems C4.105 and through
it C4.104; the continuous start and the increments remain hypotheses and open; `continuous_input` says nothing below
b > 2^12800; not composed with the rectangle". Must not: that the start (continuous or on the grid) holds at any size,
that the prefix count or any rectangle follows unconditionally, anything on conjecture 4 beyond "open".

## Q9. Anything that should stop the recording
Nothing. Scan of the seven modules for the brief's rule-5 tokens: no hit. `reproduce.sh` reads the vendored audit under
`F6FULL/` of the same repository and offers `lake exe cache get` under a variable, as the scripts of 338 and 342 did;
nothing suspicious; not run. `check.py`: rational arithmetic only; not run.

## (a) `discrepancy`, as printed
Derived on paper first (`A/FIRST.md`): pieces cut by the jumps of floor(Dt^2), floor(Dt^3), each [a, c); the sum of the
two prefix addresses takes at most 2D - 1 - floor(D/4) - floor(D/8) values on I (ranges [floor(D/4), D - 1] and
[floor(D/8), D - 1]), so 2b^T - 1 holds with room (Q4). The Lean proof counts all 2b^T - 1 index values (empty pieces
allowed). Degenerate cases: N real non-integral, any real xi (not only [0, 1)), any finite Z (letters >= b never
occur, since every letter is in [0, b - 1] for t >= 0): all allowed and true. T = 0: E = I (the event over Fin 0 is
true), the statement is |W - 99N/200| <= 1. b = 1: every letter is 0, E is empty for T >= 1 (both sides 0), E = I for
T = 0. Volume: `MeasureTheory.volume.real` (the real value of Lebesgue measure; finite because E lies in the band);
measurability PROVED (`measurable`), not assumed. Simultaneous jumps (t = 2/3, b = 27: 27·4/9 = 12, 27·8/27 = 8): the
index jumps by 2, the skipped value is an empty piece; nothing special is needed.

## (b) `proportions`, `band_error`, `fraction`, `fraction_bounds`
|W - 99N/200| <= 1 (in fact < 1); W > 0 from N >= 5 (any N > 200/99 suffices); N/4 <= W needs N >= 200/49, given by
N >= 5. Constant 8 recomputed (Q1, Q4). At N < 5 the theorem as printed says nothing; the inequality itself holds for
every N > 0 (both H/W, with Lean's H/0 = 0, and fraction lie in [0, 1], so the bound is trivial for N <= 8b^T, and
N > 8b^T >= 8 gives N >= 5). `fraction b T Z` = vol(E)/(99/200) is the record's §2 probability: uniform continuous
measure on I, first T digits of both powers, floors at the boundaries (a null set in any case).

## (c) `start`
`normalizer b #Z T` is p_T = (z)_{2T}/b^{2T} (C4.83, `EPFactor.lean`). Used: only 0 < p_T (from 2T <= #Z) and p_T <= 1
(from #Z <= b). The conclusion is a lower bound for the normalised proportion, exactly the start hypothesis of
`prefix_rows` as printed in the compile report of 2027-01-01c: `α <= f (depth δ) / normalizer b Z.card (depth δ)` with
f = `share b Z (grid b p s) xi` = #good/#wide, the same normalisation, the same depth, for every Z subset of range b with
7s <= #Z and every xi in [0, 1) (`start` gives every real xi). The same holds for `wide_lower` (C4.104) at depth T. No
upper bound at depth T is needed by either link, and none is given.

## (d) `ample`
Recomputed: from s >= ceil(8/alpha), 8 <= alpha s <= alpha b; from 2·depth <= s and s >= 64 (`depth_cost`),
4(depth + 1) <= 3s <= 4(3/4 + gap)s, so b^(depth+1) <= b^((3/4+gap)s) <= grid (C4.105's `scales`, which is its
`density_bound` in the case used); then 8b^depth <= alpha b^(depth+1) <= alpha·grid. Correct. The hypothesis
2·depth <= s is NEEDED for `ample` alone (mutant below: false without it). In `continuous_input` it is implied by
hg and hb': gamma = rate delta < 1/800, b = 10s >= 16^(4/gamma) = 2^(16/gamma), so s >= 2^(16/gamma)/10, far above
2·ceil(100/gamma) <= 200/gamma + 2. So at the record's sizes it costs nothing; without hg it would raise the least s
from depth to 2·depth (from 80,001 to 160,002 at best: depth = 80,000 + ceil(640,000/delta) >= 80,001).

## (e) `continuous_input`, as printed
Its hypotheses are those of `prefix_rows` less the start, plus hc (no shift in it) and 2·depth <= s, and nothing more:
hi is word for word the increments half of `prefix_rows`' hypothesis (same Z, same xi in [0, 1), same `share`, `grid`,
`depth δ`, `rate δ`, M). Conclusions: those of `prefix_rows` verbatim; L is C4.105's floor `rows α (grid b p s) s` =
floor(alpha N/(8·4^s)), not free. The composition with `rectangle` of C4.103 is not made anywhere. hc is what C4.38 §2
would deliver in form: an absolute (not normalised) lower bound for the continuous probability, for every alphabet
omitting at most 3b/10 of the b = 10s letters, at the fixed depth T = depth delta, for b large (C4.38 gives a constant
c_T > 0 for b >= b_0(T); take 2 alpha = c_T). It asks no more than that, and C4.38 §2 is written only.

## (f) What the continuous bound asks at small sizes (`A/minfrac.py`, `A/minfrac.out`; exhaustive, certified)
Least fraction over all Z of range b with #Z = 7s (the least over #Z >= 7s, by monotonicity), exhaustive over all
subsets, cell lengths enclosed at 10^-40 (the enclosure of the minimum is narrower than 10^-35):
b = 10, T = 1: 0.192443778907 (Z = {0,1,4,5,7,8,9}); b = 10, T = 2: 0.030593144966 (Z = {0,1,3,4,7,8,9});
b = 20, T = 1: 0.153872414541; b = 20, T = 2: 0.052400733830 (alphabets in the output file).
Beside them H/W at N = 100, 1000, 10^4, 12345/7 and xi = 0, 1/3, 0.77 (e.g. b = 20, T = 2: 0.0800, 0.0200, 0.0816 at
N = 100; 0.0521, 0.0519, 0.0523 at N = 10^4). This is information about the hypothesis only: at the depth the record
needs (T = depth delta >= 80,001, s >= 160,002, b > 2^12800) nothing is within reach.

## (g) The notes' controls
All reproduced with own exact code: 1,634 cells, 6 simultaneous internal cuts, the 3,000 and 2,400 comparisons as a
subset of mine (Q6), the two endpoint changes at N = 200 (98 and 100 against 99), the left-limit control at t = 2/3.

## (h) Rules of claim 343: see Q5, all met.

## Points (i) to (iv) of the assignment
(i) `discrepancy` and `proportions` formalise C4.38 §3's sentence quoted in Q7 and C4.41 §5 (1) ("cut out by O(b^T)
intervals ... costs O(1) points, uniformly in xi ... error O(b^T/N) in the fraction"): the error absolute in the count,
absolute in the fraction (not relative to the mass), uniform in Z, xi, N; real N, integer j over all of Z. They do NOT
give the continuous start (C4.38 §2), the upper bound at depth T, or anything about the increments. §2.3's route
(mean square over the slope) does not concern this pull request.
(ii) Content beyond the trivial bound: `discrepancy` (trivial: < 99N/200 + 1) has content from N > 200(2b^T - 2)/99,
e.g. N > 400 at b = 10, T = 1; `proportions` (trivial: 1) from N > 8b^T (N > 80 at b = 10, T = 1); `start` has content
whenever its hypotheses hold, e.g. b = 10, T = 1, Z = range 10, alpha = fraction/2, N >= 16b^T/fraction. **The
coordinator's expectation ("nowhere within reach") is wrong for these three**; it is right for `ample` (from s >= 160,002)
and `continuous_input` (b > 2^12800).
(iii) The three finite statements tested themselves, in exact arithmetic (Q6); `ample`/`continuous_input` not testable
at size; (f) tests only the hypothesis hc's quantity at small b and T.
(iv) The hypotheses can hold together (Q3); none is vacuous; 2·depth <= s is redundant in `continuous_input` (implied
by hg), needed in `ample`; N >= 5 is removable from `proportions`.

## Mutants
- 2b^T - 2 in `discrepancy`: FAILS at T = 0 (any b): N = 1, xi = 0 gives W = 0 against N·vol = 99/200 > 0.
- b^T in `discrepancy`: ROOM, cannot fail: |H - N vol E| < R <= ceil(K/2) <= D (strict), K the number of pieces.
- N >= 4 in `proportions`: ROOM (the bound holds for every N > 0, (b); asserted in my runs at N = 3/10, 1, 4, 41/10).
- 4 in place of 8: ROOM: |diff| < (R + 1)/W with W > 99N/200 - 1, and (R + 1)N <= 4D(99N/200 - 1) for N > 4D in every
  case (D = 1: diff = 0; D = 2: R <= 1; D = 3: R <= 3, N > 12 > 6.2; D >= 4: 1.98D - R - 1 >= 1); largest observed
  ratio to 4D/N: 0.42.
- `ample` without 2·depth <= s: FAILS: delta = 8 (gap 1/16, rate 1/1600, depth 160,000), s = 160,000, b = 1,600,000,
  p = 1, Q = b, alpha = 1: all other hypotheses hold, and 8b^s <= b^s/(b - 1) is false.
(The band closed on the right and alpha for 2 alpha are referee B's.)

## What I could not check
Lean not compiled by me; `contrib-checks/compile-2027-01-01d/REPORT.md` did not exist when these verdicts were written
(its `logs/` was empty), so no comparison with printed statements. The proofs and statements of C4.103 to C4.105 taken
as recorded, not refereed. Nothing at the record's sizes.

## Rule breaches of my own
One: the relaunch of `minfrac.py` on the M4 read the busy count (0) in the same call as the start, not in a call of its
own. No Python ran on the shared reading machine; nothing of mine runs there or on the M4 (both runs ended, marker files present).
