# Pull request 354 (`contrib/lumen/moving-thresholds/`, claim 353): referee A

**Verdict: PROVED AS STATED** (by reading every line of the six Lean modules and following the notes; Lean
not compiled by me). No error, no gap, no counterexample, no hypothesis that nothing satisfies. Every end
statement is a statement about an ARBITRARY monotone slope sequence and a raw count; it is not the long-cell
count of C4.38 §2.1, not the integral of §2.2, and it has no content below b ≈ 5·10^34 (K ≥ 65).

Files: `A/FIRST.md` (written before the proofs), `A/check_a.py` (own code, exact rationals and exact root
comparisons), outputs `A/out_1367.txt`, `A/out_2.txt`, `A/out_4.txt`, `A/out_85.txt` (runs on the M4, a few
seconds each). Imported statements taken as given (pull request 352, C4.110), exactly as their source states
them: `first_level` (FLCount), `population`, `Window`, `sample` (FLMode), `large_scale` (FLScale), `Arc`
(PhaseIntervals, PIEndpoints), `point` (KL, KLMean: point r h j = r + j·h).

## The end statements in ordinary mathematics (point 2)

Definitions (MTCuts, MTBands, MTTest). cut c t y = 1 if {y} < t or (c and {y} = t), else 0. Fixed n x E:
for all naturals u ≤ v ≤ n, both c, all real t ∈ [0, 1]: |Σ_{u≤i<v} (cut c t (x_i) − t)| ≤ E. Trend n f: f
monotone or antitone on {0, …, n−1} (weak). bin K y = ⌊yK⌋₊ (natural floor, 0 for y < 0). depth t =
(3/10)(1 + 1/t) + 1/100; left t = 1 − t·depth t; right t = 1 − t(1 − depth t); rate t = 2/5 + (19/50)t;
accept z t y = 1 if {y} ≤ left t + z or right t − z ≤ {y}, else 0 (weak at both ends). Slopes n a: 2/3 ≤ a_i ≤ 1
for i < n. Window A b n (352): 1 ≤ b, b/8 ≤ A, A + (n − 1 in ℕ) ≤ b. sample q A b j = b((A + j)/b)^q (rpow).

- `unshifted` (MTRobust): Window A b n, q ∈ {3/2, 2/3}, Slopes, Trend n a, K ∈ ℕ, 0 < K,
  (700(K²)⁴)² ≤ b ⟹ |Σ_{i<n} [{x_i} ≤ 1 − a_i·depth(a_i) or 1 − a_i(1 − depth(a_i)) ≤ {x_i}] −
  Σ_{i<n} (2/5 + (19/50)a_i)| ≤ 50b/K, x_i = sample q A b i.
- `first_count` (MTCount): same hypotheses plus |z| ≤ 1/10 ⟹ |Σ accept z a_i x_i − Σ (rate a_i + 2z)| ≤ 50b/K.
- `stable` (MTRobust): same plus any f : ℕ → ℝ with accept(−z) a_i x_i ≤ f_i ≤ accept z a_i x_i for i < n
  ⟹ |Σ f_i − Σ rate a_i| ≤ 50b/K + 2zn. Notes: 0 ≤ z ≤ 1/10; Lean: |z| ≤ 1/10 (wider; for z < 0 the
  hypothesis forces no sample in the two strips, and the statement stays true).
- `moving` (MTBound): Fixed n x E, Trend n θ, θ_i ∈ [0, 1] for i < n, 0 < K, either c ⟹
  |Σ_{i<n}(cut c θ_i x_i − θ_i)| ≤ (K + 1)E + n/K. Generic: x arbitrary reals, E arbitrary.
- `two_cuts` (MTCount): Fixed n x E, Slopes, Trend n a, |z| ≤ 1/10, 0 < K ⟹
  |Σ accept z a_i x_i − Σ(rate a_i + 2z)| ≤ 2((K + 1)E + n/K).
- `fixed_grid` (MTCuts): Window A b n, q, 0 < T, (700T⁴)² ≤ b ⟹ Fixed n (sample q A b) (12b/T).
- Inner: `consecutive` (Trend ⟹ each fibre {i < n : bin K θ_i = k} is some [u, v) with u ≤ v ≤ n; empty fibre
  as [0, 0)), `sandwich` (0 < K, 0 ≤ t ≤ 1, bin K t = k ⟹ k/K ≤ t ≤ min(1, k/K + 1/K)), `bin_range`
  (t ≤ 1 ⟹ bin K t ≤ K), `bin_mono`, `increasing` (cut monotone in t), `arc_cut` (Arc 0 t (cut c t)),
  `band_error` (per fibre: ≤ E + |F|/K), `formulas` (t ≥ 2/3 ⟹ left t = 7/10 − 31t/100, right t =
  13/10 − 69t/100), `separated` (t ∈ [2/3, 1], |z| ≤ 1/10 ⟹ 0 ≤ left + z < right − z ≤ 1),
  `shifted_trend`, `split_test` (accept − (rate + 2z) = (cut true L − L) − (cut false R − R)).

Count: 17 theorems (Bands 4, Cuts 3, Test 4, Bound 2, Count 2, Robust 2), 10 definitions, 321 lines: as the
assignments file says. Namespace `Lumen.Moving`: as it says.

## Question 1: is each end statement proved as stated?

Yes. Step by step: `fixed_grid`: for u = v the sum is empty and 0 ≤ 12b/T; for u < v ≤ n, Window (A + u) b
(v − u) holds (size as given; b/8 ≤ A ≤ A + u; (A + u) + (v − u − 1) ≤ A + (n − 1) ≤ b since u + (v − u − 1) ≤
n − 1 in ℕ when u < v ≤ n); `sum_Ico_eq_sum_range` re-indexes i = u + j and sample q (A + u) b j = sample q A b
(u + j); `first_level` with a = 0, l = t, f = cut c t (Arc: bounds; {y} > t ⟹ 0; 0 < {y} < t ⟹ 1; both at
t = 0 and t = 1 checked) gives exactly |Σ cut − t(v − u)| ≤ 12b/T. `band_error`: on fibre k with p = k/K,
r = min(1, p + 1/K), cut c θ_i ≥ cut c p and θ_i ≤ p + 1/K give the lower side from Fixed at t = p; cut c θ_i ≤
cut c r and θ_i ≥ p ≥ r − 1/K the upper side from Fixed at t = r ≤ 1; the fibre is an interval by
`consecutive`. `moving`: fibres over k ≤ K (`bin_range`, needs θ_i ≤ 1), K + 1 of them: (K + 1)E + n/K.
`two_cuts`: `split_test` pointwise (I verified the three cases: {y} ≤ L; L < {y}, {y} ≥ R; L < {y} < R; it
uses L < R from `separated`), then `moving` twice (θ = L_i with c = true, θ = R_i with c = false, both in
[0, 1] and monotone by `shifted_trend`, which reverses the direction). `first_count`: T = K², E = 12b/K²,
n ≤ b from `population` (needs b ≥ 8, from `large_scale`), K + 1 ≤ 2K: 2(2K·12b/K² + b/K) = 50b/K exactly.
`stable`, `unshifted`: immediate (z = 0 by `simpa`, the `if` unfolds to the notes' display with weak signs).

## Question 2: is the object the record's object?

Phases: the record's {b·g(k/b)} at fast left endpoints, g = S∘F⁻¹: g(u) = u^(3/2) on the left piece (F = t²,
S = t³), u^(2/3) on the right (F = t³, S = t²); Lean's {b((A + i)/b)^q}, k = A + i, q = 3/2 or 2/3: the same.
Thresholds d(a), p_a: identical formulas; p_a = 1 + a − 2a·d(a) checked exactly. The test u ≤ 1 − ad or
u ≥ 1 − a(1 − d): identical, weak at both ends (the record says "≤", "≥"). NOT the record's object: (i) the
slope is an arbitrary monotone sequence, not a = g′ evaluated at a cell's left endpoint t_J; (ii) the count is
of fast units passing the phase test, not of long cells (the comparison is claim 355); (iii) raw counts against
Σ p(a_i), not (count)/b against ∫F′p_a dt; (iv) windows [A, A + n − 1] ⊂ [b/8, b], no split at 2/3, no outer
cells dropped; (v) no alphabet. No 2π convention enters (fractional parts only).

## Question 3: hypotheses, consistency, the record's parameters

As read in the source (the compile report `contrib-checks/compile-2027-01-02/REPORT.md` did not exist at
06:05 UTC on 2027-01-02, its `logs/` folder was empty; no comparison possible): Window A b n; q = 3/2 ∨ q = 2/3;
Slopes n a; Trend n a; |z| ≤ 1/10 (first_count, stable); 0 < K; (700·((K:ℝ)²)⁴)² ≤ b. They hold together:
K = 1, b = 490000, A = b/8, any n ≤ 428751, constant a = 1 (instances run in part 5). For the record (fixed K,
b → ∞): the window holds on each piece (F ranges over [1/4, 4/9] and [8/27, (199/200)³ ≈ 0.985], inside
[1/8, 1]); the slope a(k) = q(k/b)^(q−1) is increasing for q = 3/2 and decreasing for q = 2/3, in [3/4, 1]
and [2/3, 1] there; so Slopes and Trend hold for the true slope at fast left endpoints. The Lean statement
does not need that identification (it takes any sequence).

## Question 4: constants

All recomputed exactly (`A/out_1367.txt`): left + z ∈ [29/100, 89/150], right − z ∈ [51/100, 47/50], least gap
1/50 at a = 1, z = 1/10 (the notes' "at least 1/50": exact); a·d(a) ∈ [38/75, 61/100], p ∈ [49/75, 39/50]
(the record's 1/2 < ad ≤ d < 1, p > 13/20: confirmed); 2((K + 1)·12/K² + 1/K) ≤ 50/K for every K ≥ 1,
equality at K = 1; T = K² gives (700T⁴)² = (700K⁸)².

**Thresholds (point 3).** Holds from b = 490000 (K = 1); K = 2 needs b ≥ 32,112,640,000. Since count and
Σp lie in [0, n] with p ≤ 39/50, |difference| ≤ (39/50)n ≤ (39/50)b trivially; 50b/K is below that only for
K ≥ 65, i.e. b ≥ (700·65⁸)² = 49,751,913,223,229,693,922,424,316,406,250,000 ≈ 4.98·10^34, and then only for
n > (2500/39)·b/K. (50b/K < b first at K = 51, b ≈ 1.03·10^33.) At b = 10^40 the best K is 139 (error 0.36b),
at 10^60 it is 2479 (0.020b). No content at any reachable size; the inner statements were tested instead.

## Question 5 and point 8: the rules of the claim (issue 353, quoted)

- "a level band need not be consecutive": MET. `consecutive` for both directions of Trend, empty fibre [0, 0);
  my tests: 34,320 exhaustive cases + 400 random, both directions, plateaus, θ on the bin edges k/K (part 2).
- "the two tests overlap": MET. `separated` on all of [2/3, 1] and |z| ≤ 1/10, gap ≥ 1/50; `split_test` exact.
- "a strict/weak boundary or an endpoint plateau is lost": MET. accept is weak at both cutoffs; Fixed covers
  both conventions; the right test enters as whole minus the STRICT count (cut false), which keeps the tie
  {y} = R; ties realised on actual sample phases (part 8: 158 windows for q = 3/2, b = 700², and 41 for
  q = 2/3, b = (1000/7)³, with u_0 exactly on a cutoff: all hits); the plateau θ = 1 lies in fibre K with
  upper cutoff min(1, ·); slopes a = 2/3 and a = 1 allowed (weak).
- "only one monotonicity direction works": MET. Trend = monotone ∨ antitone; `shifted_trend` handles both.
- "optimizing the finite mesh still costs order b": NARROWED. In Lean the bound is 50b/K at each admissible
  K, which is order b at fixed K. The notes meet the rule on paper only: taking K = ⌊(b/700²)^(1/16)⌋ (which
  satisfies the hypothesis) gives 50b/K ≤ 100·490000^(1/16)·b^(15/16) < 227·b^(15/16) for b ≥ 490000 (my
  constant; the notes write O(b^(15/16))). No Lean statement is phrased in b alone; a one-line corollary.
- Checks requested by the issue ("constant slopes, both endpoints, empty and repeated bands, exact threshold
  ties and a nonmonotone control"): all present in the Lean statements or the notes' control, and in my tests.

## Question 6 and point 6: the controls of `check.py` (read, not run)

Reproduced with my own code (part 6): the mesh count 2,772 = 6·Σ_{n≤6} C(n + 4, 4) (the count; the meshes'
assertions I checked on my own larger family, part 2, not on theirs); the 60 two-cut cases = 4 slopes × 3
shifts × 5 points (my part 3 has 175 such cases, ties included); the negative control x_i = (25i mod 64)/64,
θ_i = x_i, i < 1024: E = 273/16, bound (K + 1)E + n/K = 4505/16 at K = 8, inclusive moving error 520 (strict
−504), θ not monotone: all as the notes say. My computation of the Fixed constant uses the same reduction as
theirs (the supremum over t is attained at 0, 1 or a phase value with one of the two conventions): I argued it
on paper (piecewise affine in t, convex absolute value, one-sided limits are the two conventions) and
cross-checked it against a grid of 241 cutoffs on 30 random sets.

## Question 7: differences from the recorded text

- Arbitrary monotone slope sequence instead of the curve's slope at cell endpoints: WIDER (a lemma), and the
  identification is left to claim 355 (notes, lines 38 to 40: said plainly).
- Σ p(a_i) instead of the integral ∫F′p_a; raw count instead of /b; fast units instead of long cells:
  NARROWER (notes line 45: "The rate sum has not yet been replaced by the integral").
- The mesh: the record's "fixed small intervals, then the mesh to zero" becomes bins of width 1/K in the
  CUTOFF value with loss n/K per test, K fixed in the statement: EXPLICIT CONSTANT (50b/K from b ≥ (700K⁸)²).
- `stable` with |z| ≤ 1/10 where the notes say 0 ≤ z ≤ 1/10: WIDER (harmless).
- The coordinator's line "`moving` ((K+1)E + n/K from bands of consecutive indices and `first_level` with
  T = K², E = 12b/K²)": `moving` itself is generic in x and E and does not use `first_level`; T = K² enters in
  `first_count` through `fixed_grid`. A wording difference of the assignments file, not of the contribution.
  Every other item of the coordinator's paragraph matches the Lean text (K positive integer, b ≥ (700K⁸)²,
  b/8 ≤ A, A + max(n − 1, 0) ≤ b, q, u_i, d, p, any monotone 2/3 ≤ a_i ≤ 1, 50b/K, Σ(p + 2z), |z| ≤ 1/10).

## Question 8 and point 9: what the record may state, and its limits

In Lean (`Lumen.Moving`, given C4.110 as stated): for natural K ≥ 1, real b ≥ (700K⁸)², real A ≥ b/8, natural n
with A + (n − 1) ≤ b, q = 3/2 or 2/3, and ANY sequence 2/3 ≤ a_i ≤ 1 monotone in either direction (weak), the
number of i < n with {b((A+i)/b)^q} ≤ 1 − a_i d(a_i) + z or ≥ 1 − a_i(1 − d(a_i)) − z (weak at both ends),
|z| ≤ 1/10, differs from Σ_{i<n}(2/5 + 19a_i/50 + 2z) by at most 50b/K; a sandwich form (`stable`); and the
generic lemma (K + 1)E + n/K for monotone cutoffs in [0, 1] under a fixed-cutoff bound E on every interval.
Limits: no content below b ≈ 5·10^34; o(b) only by choosing K ~ b^(1/16), on paper; not the long-cell count
(no comparison with cells, no curve slope), not the integral, no forbidden digits, no same-pair repeat, no
§2.3 or §2.4; the positive start stays written only. It must not be said to prove §2.1 or §2.2 of C4.38, nor
anything about conjecture 4, which is open.

## Question 9: anything that should stop the recording

Nothing. Lean scan of the six modules (brief rule 5 list, plus `decide`, `set_option`, `attribute`, `instance`,
`notation`, `#`): no hit. `reproduce.sh` builds and audits Lean and runs `check.py`; `check.py` only computes;
nothing out of place. The `first_level` imported is not empty (it has the instances above; not re-refereed).

## Point 1: derive first

`A/FIRST.md` (before the proofs): one closed arc [c2, 1 + c1] of length p per index, bins of width 1/(3K) in
the slope, one application of `first_level` per side per band: about (K + 1)·12b/K² + n/(3K) ≤ 25b/K. The
contribution splits the arc into two one-sided cuts and bins the cutoff value (width 1/K), so it pays E and
n/K twice: 50b/K. Same threshold (T = K²). Mine is sharper by a factor 2, not a difference in kind; the places
I expected weakness (band consecutiveness at ties, plateaus, n = 0, the shifted lengths) are all handled.

## Point 4: tests with own code

Part 2: `consecutive`, `sandwich`, `band_error`, `moving` on 34,320 exhaustive cases (n ≤ 6, θ on sixths,
K ∈ {1, 2, 3, 6, 7}, both orders, two phase sets with ties) and 400 random ones: no failure; largest
error/bound 0.28. Part 3: `split_test`, 175 cases incl. u = L, u = R, u = 0. Part 4: `two_cuts` with the
ACTUAL Fixed constant of the sample phases (q = 3/2 and 2/3; b = 1000, 2000; A = 125, 1000/7, 250; full
windows; slopes = the true slope rounded down to 10⁻⁶, monotone; K = 1, 4, 16; z = −1/10, 0, 1/10): E ≈ 29 to
46, actual errors 0.6 to 19, all within 2((K + 1)E + n/K). Part 5: the end statement at its smallest
admissible size (K = 1, b = 490000; A = b/8, A = b − 19999, A = 489999; n = 20000, 20000, 2; both q; three z):
errors between −65 and +67 against the bound 24,500,000. The full window n = 428,751 was NOT run: the M4
busy count was 5, 6 and 5 on three looks (not started; the cut size above was run instead). Part 8: exact
ties on actual sample phases. Every decision at a tie is exact (roots compared by integer powers).

## Point 5: changes that must fail

- M1 drop Trend in `moving`: FAILS, instance = the notes' control (520 > 4505/16), reproduced.
- M2 make the second test strict (u > right − z): the identity `split_test` FAILS at u = right(1) = 61/100
  (mutated 0, Lean 1); the tie is lost.
- M3 widen the shift to |z| ≤ 11/100: `separated` FAILS at a = 1, z = 11/100 (left + z = right − z = 1/2).
- M4 widen the slope range: `separated` holds WITH ROOM on [40/69, 20/19] (gap zero at a = 20/19, z = 1/10;
  right − z ≤ 1 needs a ≥ 40/69 at z = −1/10).
- M5 loss n/K halved, M6 (K + 1)E replaced by KE in `moving`: NOT DECIDED (no instance in 3000 random trials each).
- 50 → 49: the proof gives exactly 50 at K = 1; the statement with 49 is not decided (actual errors are tiny).

## Point 7: against C4.38 §2, sentence by sentence

§2.1 "a = S′/F′ …, d(a) = …, p_a = 1 + a − 2ad(a) = 2/5 + 19a/50": formalised as definitions and identities
(`depth`, `rate`, `formulas`). "On 2/3 ≤ a ≤ 1 we have 1/2 < ad(a) ≤ d(a) < 1 and p_a > 13/20": not stated in
Lean (checked by me). "a portion of length at least d fits in one slow unit exactly when u ≤ 1 − ad or
u ≥ 1 − a(1 − d). The total length of this set of phases is p_a": the test and its length are formalised
(`accept`, `split_test`, `separated`); the geometric "exactly when" is NOT (claim 355). The slow-unit
conditions (v ≤ 1 − d or v ≥ 1 + d − 1/a), the curved-grid enlargement, long-cell diameters: NOT.
§2.2 "phases {bg(k/b)} asymptotically uniform, also on each fixed subinterval": C4.110 (imported).
"Subdivide into fixed small intervals and then take the mesh to zero, using continuity of the thresholds":
formalised in discrete form (this pull request's core: monotone cutoffs, explicit mesh). "the number of long
cells divided by b tends to ∫F′p_a dt … > 0.608", the forbidden set, the same-pair repeat, "0.007b long clean
cells": NOT. Fast/slow orders, windows, alphabet: as in question 2.

## What I could not check

Lean not compiled by me; the compile report did not exist when these verdicts were written. `first_level` and
the other imported statements are taken as given, not re-read. The full-window run at b = 490000 was not
started (busy count). M5, M6 and the constant 49 not decided. Rule breach of my own: one one-line arithmetic
evaluation in python3 on the reading machine (a sixteenth root) without `timeout 20 -I`, and one text edit of
this report by python3 (under `timeout 20 -I`), both without a load reading in a call of their own just before
(load 0.21 read minutes earlier); each under a second. Nothing of mine is left running on either machine.
