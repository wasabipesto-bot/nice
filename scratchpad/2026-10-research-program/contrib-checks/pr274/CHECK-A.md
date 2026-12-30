# Pull request 274 (`contrib/lumen/first-derivative/`, claim 273): check A

Referee A, method A (line by line, every identity and constant recomputed). Lean not compiled by me. Working copy at
`3baa58a8`; contributed Lean files read in full (sha256 prefixes: KLStrip c4f79998, KLCoefficient 0dbd1022,
KLTelescope c4060b8e, KLDiscrete 51ca5cd9, KLEquality 11c49197, KLMean a0a0c319, KLGrid fba5320c). `FIRST.md`
written before any proof or the notes were read (`A/FIRST.md`). Own program `A/kl_check.py`, output
`A/kl_check.out` (run on the M4). Conjecture 4 is OPEN; nothing here bears on it.

## Verdict

**PROVED AS STATED (on reading; given a clean compile).** No error, no gap, no counterexample, no hypothesis that
nothing satisfies. One difference from the record, in the favourable direction only: the record states O(1/δ), the
Lean gives the explicit sharp constant cot(πδ/2) = q(δ/2) ≤ 2/(πδ), with hypotheses weaker than the record's (the
strip and the monotonicity are asked only on the OPEN span between the first and the last sample). `shifted_grid`
is the statement that §2.3 of `TRANSFER.md` applies on each side of a vertex and on each piece, with the strip on
the derivative in the index variable. Two one-line passages of the record stay outside Lean (listed under (e)):
e(k·z(t)) = e(R_*(ut² + vt³)) for integer k, and the choice of δ and a from the record's asymptotic inequalities.

| Statement | Verdict |
|---|---|
| strip lemmas (`anti`, `q_range`, `sine_floor`, `endpoints`), `bound_half` (2B + q(δ) = q(δ/2)), `explicit` (≤ 2/(πδ)), `at_least_one` | proved as stated |
| `half_turn`, `chord`, `lengths`, `distance`; `telescope`, `change_sum`, `estimate` (summation by parts) | proved as stated |
| `first_difference`; `sharp` (with `admissible`); `first_derivative`; `shifted_grid` | each proved as stated |

## (a) Statement audit: the record's sentence and the Lean statements

The record (`TRANSFER.md` §2.1, first paragraph): "If a real phase on an interval in the summation variable has
monotone derivative lying between a + δ and a + 1 − δ for an integer a and 0 < δ ≤ 1/2, its exponential sum over
integers is O(1/δ)", with the sketch (differences monotone in the same range; telescope with 1/(e(Δ) − 1); sup and
total variation O(1/δ) by the cotangent formula; the unpaired summand O(1)). Notation of §1: e(x) = exp(2πix),
grid t = (j + ξ)/N, j integer, 0 ≤ ξ < 1, real N > 0; at step i, R_* = b^r, β = R_*/N, z(t) = R_*(t², t³) mod 1;
for k = (u, v), the phase k·z(t) ≡ R_*(ut² + vt³) mod 1; its derivative in j is β(2ut + 3vt²), its second
(R_*/N²)(2u + 6vt).

Definitions (14), as I read them: `Inside δ x` ⟺ δ ≤ x ≤ 1 − δ (closed); `q x` = cos(πx)/sin(πx); `edge δ` =
1/(2 sin πδ) (= B); `bound δ` = 2·edge δ + q δ; `wave x` = exp(2πx·i) (the 2π convention, no branch); `coeff x` =
(1 + i·q x)/2; `step f a j` = f(j+1) − f(j) − a; `turn m δ j` = jδ for j ≤ m, mδ + (j − m)(1 − δ) after; `point r h
j` = r + jh; `between r h n` = open (r, r + (n − 1)h) with natural subtraction (empty for n ≤ 1); `phase R u v t` =
R(ut² + vt³); `speed` = R(2ut + 3vt²); `bend u v t` = 2u + 6vt; `spanGrid k ξ N n` = open ((k + ξ)/N,
(k + (n − 1) + ξ)/N).

End statements in ordinary mathematics (all sums unnormalised, over j = 0, …, n − 1; δ real with 0 < δ ≤ 1/2):

- `first_difference`: a ∈ ℤ, f : ℕ → ℝ; if a + δ ≤ f(j+1) − f(j) ≤ a + 1 − δ for every j with j + 1 < n, and the
  differences are non-decreasing for every j with j + 2 < n or non-increasing for every such j, then
  |Σ e(f_j)| ≤ q(δ/2) and q(δ/2) ≤ 2/(πδ). No dependence on n, a or f(0).
- `first_derivative`: h > 0, F continuous on [r, r + (n − 1)h], HasDerivAt F (g t) t on the open span, a + δ ≤
  h·g(t) ≤ a + 1 − δ there, g monotone (either direction) on the open span: |Σ e(F(r + jh))| ≤ q(δ/2) ≤ 2/(πδ).
  With h = 1 and r integer this is the record's sentence for the integers of [r, r + n − 1], with the explicit
  constant and the hypotheses needed only strictly between the first and the last integer.
- `shifted_grid`: R ≥ 0, N > 0, ξ real, k, u, v, a integers; if (R/N)(2ut + 3vt²) ∈ [a + δ, a + 1 − δ] and
  2u + 6vt has one weak sign for every t in the open span of t_j = (k + j + ξ)/N (j < n), then
  |Σ_{j<n} e(R(ut_j² + vt_j³))| ≤ 2/(πδ). Here k is the first grid index (any sign), not the record's frequency.
- `sharp` with `admissible`: m ≥ 1, (2m + 1)δ = 1: the sequence `turn m δ` has all increments in [δ, 1 − δ]
  (a = 0), monotone, and |Σ_{j<2m+1} e(turn m δ j)| = q(δ/2) exactly.

The other 33 theorems are the lemmas of the proof (below). Count: 11 + 7 + 3 + 3 + 5 + 3 + 5 = 37, as the notes
say; 14 definitions.

**Is `shifted_grid` what §§2.2–2.3 apply?** Yes, on both uses:

1. "Apply the first estimate of §2.1 elsewhere" (piece bound of §2.3). On a piece of a partition interval J where
   the second derivative in j has constant sign, after cutting the places where the derivative is within
   δ′ = √(Λa)/N of an integer, each remaining part is an interval on which the (continuous, monotone) derivative
   avoids the open δ′-neighbourhoods of the integers, hence lies in ONE [a′ + δ′, a′ + 1 − δ′]; its grid points are
   consecutive indices and their open span lies in the part. `shifted_grid` applies with R = R_*, δ = δ′, a = a′,
   k = the first index of the part, provided δ′ ≤ 1/2, which the record's "√Λ/N = o(1)" with a ≤ 1 gives. The sign
   hypothesis is the record's "constant sign". O(1) parts → O(N/√(Λa)), as written.
2. "Off (3) the first estimate of §2.1, split at the vertex, gives |S_J(k)| ≪ 1/(Nwδ)". On a vertex interval the
   derivative in j is within O(βKw²) = o(δ) of −βu²/(3v); off (3) that value is more than 2δ from every integer,
   so for b large the derivative lies in [a + δ, a + 1 − δ], a = ⌊−βu²/(3v)⌋, δ = min(β, K^(−1/3)) ≤ 1/2. 2u + 6vt
   vanishes only at t₀ = −u/(3v), so it has one weak sign on the samples with t ≤ t₀ and on those with t ≥ t₀ (a
   sample AT the vertex may go to either side: the weak sign allows it). Two applications give at most 4/(πδ),
   i.e. ≪ 1/(Nwδ) after dividing by #J = Nw + O(1). If t₀ lies outside J (dist < w), one application suffices.
   The case v = 0 (bend = 2u, constant) is covered.

In both uses the strip is on (R_*/N)(2ut + 3vt²) = β(2ut + 3vt²), the derivative in the INDEX variable, exactly
as the record writes it (my mutant G below: the strip on the derivative in t fails).

## (b) The discrete inequality, re-derived by hand

With Δ_j = f_(j+1) − f_j, x_j = Δ_j − a ∈ [δ, 1 − δ], z_j = e(f_j):
1/(1 − e(x)) = (1 + i cot πx)/2 = w(x) [since 1 − e(x) = −2i sin(πx)e(x/2)]. Equivalently (`half_turn`)
w = i e^(−iπx)/(2 sin πx) and w − 1 = i e^(iπx)/(2 sin πx): I checked both by expanding (i cos + sin)/(2 sin) =
1/2 + (i/2)cot and (i cos − sin)/(2 sin) = −1/2 + (i/2)cot. Then w·e(x) = i e^(iπx)/(2 sin πx) = w − 1 (`chord`),
and e(Δ_j) = e(x_j) by integer periodicity (`wave_add`, `wave_int`), so w_j z_(j+1) = (w_j − 1) z_j (`pair`).

Summation by parts (`telescope`, length parameter L = n − 2, points 0…L+1, increments 0…L): for every L ≥ 0,
Σ_(j≤L+1) z_j = w_0z_0 + Σ_(j<L)(w_(j+1) − w_j)z_(j+1) − (w_L − 1)z_(L+1).
Base L = 0: w_0z_0 − (w_0 − 1)z_1 = w_0z_0 − w_0z_1 + z_1 = w_0z_0 − (w_0 − 1)z_0 + z_1 = z_0 + z_1. Step: the right
side gains (w_(L+1) − w_L)z_(L+1) − (w_(L+1) − 1)z_(L+2) + (w_L − 1)z_(L+1) = (w_(L+1) − 1)z_(L+1) − (w_(L+1) − 1)
z_(L+2) = w_(L+1)z_(L+2) − (w_(L+1) − 1)z_(L+2) = z_(L+2). Both as in Lean. The last summand is not left over: it is
inside (1 − w_L)z_(L+1) ("the unpaired summand" of the record is absorbed, no extra +1).

Bounds: |w_0| = |w_L − 1| = 1/(2 sin πx) ≤ 1/(2 sin πδ) = B (`lengths`, `sine_floor`, `endpoints`: on [δ, 1 − δ]
sin πx ≥ sin πδ, by monotonicity of sin on [−π/2, π/2] and reflection x ↦ 1 − x above 1/2). |w_(j+1) − w_j| =
|q(x_(j+1)) − q(x_j)|/2 (`distance`). q decreases on (0, 1) (`anti`: q(y) ≤ q(x) ⟺ 0 ≤ sin(π(y − x)), valid as
0 ≤ π(y − x) < π); so for monotone x_j the sum telescopes to |q(x_L) − q(x_0)|/2 ≤ (q(δ) − q(1 − δ))/2 = q(δ)
(`reflected`: q(1 − x) = −q(x); `q_range`; `change_sum`, both directions). Total 2B + q(δ) (`estimate`).
Constant: 2B + q(δ) = (1 + cos πδ)/sin πδ = 2cos²(πδ/2)/(2 sin(πδ/2)cos(πδ/2)) = cot(πδ/2) = q(δ/2)
(`bound_half`; cos(πδ/2) > 0). q(δ/2) ≤ 2/(πδ) ⟺ πδ/2 ≤ tan(πδ/2), true on [0, π/2) (`explicit`, `Real.le_tan`;
πδ/2 ≤ π/4). `at_least_one`: q(δ) ≥ 0 and 1/sin πδ ≥ 1, so bound ≥ 1.

Index ranges: the n − 1 differences are those with j + 1 < n (all of them); the consecutive pairs of differences
are (d_j, d_(j+1)) with j + 1 ≤ n − 2, i.e. j + 2 < n: every consecutive pair is covered, nothing beyond f_(n−1) is
used (`discrete` instantiates `estimate` at L = n − 2: Inside for j ≤ L from j + 1 < n, monotone for j < L from
j + 2 < n). n = 0: |S| = 0 ≤ 1 ≤ bound. n = 1: |S| = 1 ≤ bound (equality at δ = 1/2, q(1/4) = 1). n = 2: L = 0,
|S| ≤ |w_0| + |w_0 − 1| ≤ 2B ≤ bound (the variation sum is empty and q(δ) ≥ 0 is used). Equality at both strip
boundaries allowed (closed `Inside`). The bound is independent of n, a and f(0).

## (c) Equality (`turn`, `increments`, `admissible`, `wave_at_turn`, `combine`, `sharp`)

m increments δ (j < m) then m increments 1 − δ (m ≤ j < 2m); 2m + 1 terms; a = 0; monotone non-decreasing. In the
identity only j = m − 1 has w_(j+1) ≠ w_j; z_0 = 1, z_(2m) = e(m) = 1, z_m = e(mδ) = e((1 − δ)/2) = −e^(−iπδ). With
c = w(δ) = iBe^(−iπδ) and w(1 − δ) = 1 − c (from q(1 − δ) = −q(δ)): S = c·1 + (1 − 2c)z_m − (1 − c − 1)·1 =
2c + (1 − 2c)z_m, and 1 − 2c = −iq(δ), so S = 2iBe^(−iπδ) + iq(δ)e^(−iπδ) = ie^(−iπδ)(2B + q(δ)), modulus q(δ/2)
exactly. By hand at m = 1 (δ = 1/3): S = 1 + e(1/3) + 1 = 3/2 + i√3/2, |S| = √3 = cot(π/6).
Numerically m = 1…50: see (h).

## (d) The derivative form (`point`, `between`, `gap`, `sample_slope`, `first_derivative`)

For j + 1 < n, the mean value theorem (`exists_hasDerivAt_eq_slope`, continuity on [p_j, p_(j+1)] ⊆ [r, p_(n−1)],
derivative on (p_j, p_(j+1)) ⊆ between) gives t_j ∈ (p_j, p_(j+1)) with F(p_(j+1)) − F(p_j) = h·g(t_j); t_j lies
in the open span, so the strip hypothesis applies to it. For adjacent increments t_j < p_(j+1) < t_(j+1) strictly,
so g monotone on the open span gives the monotone differences (times h > 0). No derivative at r or p_(n−1), no
sample beyond the last. n ≤ 1: the span is empty (natural subtraction: [r, r]), all hypotheses vacuous, conclusion
from the discrete n ≤ 1. The strip is on h·g, the increment scale.

## (e) The grid (`phase`, `speed`, `bend`, `phase_deriv`, `speed_diff`, `speed_order`, `spanGrid`, `on_grid`)

`phase_deriv`: d/dt R(ut² + vt³) = R(2ut + 3vt²). With h = 1/N and r = (k + ξ)/N, `on_grid` gives
point r h j = (k + j + ξ)/N, so `spanGrid` = `between`; h·speed = (R/N)(2ut + 3vt²), the derivative in the index.
`speed_diff`: speed(y) − speed(x) = R(y − x)(2u + 3v(x + y)) = R(y − x)·bend((x + y)/2) (checked by expansion); the
midpoint of two points of the open span lies in it, so R ≥ 0 and one weak sign of bend give MonotoneOn or
AntitoneOn (`speed_order`). F is a polynomial: continuity on the closed span is free.

Outside Lean, needed to use it as the record does (each one line, both true): (i) e(k·z(t)) = e(R_*(ut² + vt³)) for
k = (u, v) ∈ ℤ² because k·(R_*P(t) − z(t)) ∈ ℤ; (ii) the selection of δ and a from the record's o(·) inequalities
(δ′ ≤ 1/2; deviation o(δ) ≤ δ for b large) and the division by #J. These are the record's own steps; nothing in
them is changed by the formalisation.

## (f) Necessity of the hypotheses (the notes' two families at δ = 1/4)

Alternating 1/4, 3/4 (one strip [1/4, 3/4], not monotone) and increasing (2j + 1)/4, j = 0…2m − 2 (monotone, each
a quarter turn from ℤ, different strips): phases ≡ 0, 1/4, 0, 1/4, … mod 1, so S = m(1 + i), |S|² = 2m² >
cot²(π/8) = 3 + 2√2 ≈ 5.83 for m ≥ 2; both exact in quarter turns (h, part D). They meet every hypothesis but
the one dropped: checked.

## (g) The rules of claim 273, one by one (as the assignment writes them)

| Rule | Met? | Where |
|---|---|---|
| 0 < δ ≤ 1/2 | met | `hd`, `hd'` in every end statement |
| equality at both strip endpoints | met | `Inside` closed; my ramps and two-step sequences hit both |
| both monotonicities | met | `ho` is a disjunction in `first_difference`, `first_derivative`, `shifted_grid` |
| empty and singleton sums | met | `discrete` cases n = 0, 1; my lengths 0, 1 |
| constant increments | met | weak monotonicity; my const_lo, const_hi, const_mid |
| arbitrary starting phase | met | f(0) free; my starts 0, −5/7, 13/3, 2/9 |
| integer translates | met | a ∈ ℤ free; my a = −2, −1, 0, 3 |
| the last unpaired term | met | inside −(w_(n−2) − 1)z_(n−1) of `telescope`; my mutant B |
| the 2π convention | met | `wave x` = exp(2πx·i) |
| total variation uniform in the length | met | `change_sum`: ≤ q(δ) for every L |
| one common integer strip (dropped; monotonicity dropped) | met | both families fail (f), part D |
| direct sums against the telescoping identity | met | part A, every sequence with n ≥ 2 |
| derivative passage on the exact interval, both outer grid points | met | continuity on [r, p_(n−1)], derivative on the open span only |
| no branch choice of a phase | met | only `wave` of a real number; no log, no arg |
| no claim of the second estimate, (5) or a conjecture result | met | notes lines 50–53 |

## (i) The contributed `check.py` (read, not run)

Exact rationals for the hypotheses, Python floats for the sums, tolerance 10^(−9). Counts reproduced by my own
re-implementation of its enumeration (part F of my output): 17,280 sequences; 1,864 grids, 932 increasing and
932 decreasing. By hand: per (a, start) the alphabet
has one value at δ = 1/2 (a + δ = a + 1 − δ = a + 1/2 = a + 1/4 + δ/2), so the δ = 1/2 rows are only constant
increments (8 per (a, start), 72 in all); four values at δ = 1/4 and 1/50 give Σ_(n=1..8) C(n + 3, 3) = 494
multisets and 462 non-constant reversals, 956 each; (8 + 956 + 956)·9 = 17,280. With 8 equality cases and 1,864
grids: 19,152. What is tested: the bound, the telescoping formula (coefficients by 1/(1 − e(x)), independent of the
cotangent), the variation equal to |c_last − c_0| (monotone telescoping), q(δ) as variation bound. What is weak or
vacuous: the grid strip is checked at the two outer samples after an endpoint sign test of the affine bend (correct
by monotonicity, but it checks the discrete increments, not the derivative hypothesis of `shifted_grid` itself);
δ there is the tightest strip, so every grid is at its own strip boundary; at δ = 1/2 nothing but constants;
`failures` asserts the phase pattern 0, 1, 0, 1 (which implies |S|² = 2m²) rather than summing; floats with 10^(−9)
cannot separate q(δ/2) from a sum just above it at large m (511 is fine at that tolerance). Nothing in it is
suspicious; `reproduce.sh` compiles the seven modules, prints `#check`/`#print axioms` and runs `check.py`; it offers
`lake exe cache get` under `GET_CACHE=1`; its temporary folder comes from `mktemp -d`.

## (h) My own program (`A/kl_check.py`, output `A/kl_check.out`; M4, one run, exit 0)

Hypotheses in exact rationals; e(θ) from θ mod 1 reduced exactly, then decimal Taylor series at 64 digits on
|x| ≤ π (each cos/sin error below 10^(−56); sums of at most 400 terms below 10^(−50)); comparisons with margin
10^(−40). Results:

- Constant: |2B + q(δ) − q(δ/2)| ≤ 7·10^(−61) at ten δ from 10^(−6) to 1/2 (49/100 included); q(δ/2) ≤ 2/(πδ)
  and ≥ 1 at all (equality q(1/4) = 1 at δ = 1/2).
- Part A: 4,050 monotone sequences in one strip (δ ∈ {1/2, 1/3, 1/4, 1/7, 1/50, 1/101}, a ∈ {−2, 0, 3}, three
  starting phases, lengths 0, 1, 2, 3, 4, 5, 10, 37, 120, 200; constant at both boundaries and the middle, ramps
  boundary to boundary both ways, squares, random sorted both ways, two-step): every |S| ≤ q(δ/2); maximum ratio 1
  (attained in 324 cases within 10^(−30), all accounted for: 279 at δ = 1/2 with odd n, where every increment is 1/2
and |S| = 1 = q(1/4); 45 at δ = 1/3, n = 3, increments (1/3, 2/3) in either order, the m = 1 equality case). Term by term: the telescoping
  identity (residual ≤ 1.5·10^(−61)), the pair identity w_jz_(j+1) = (w_j − 1)z_j (≤ 4·10^(−62)), |w_0| =
  1/(2 sin πx_0) (≤ 10^(−62)), variation = |q(x_last) − q(x_0)|/2 (≤ 8·10^(−62)).
- Part A2: every length 0 to 200, ramps up and down, δ = 1/4 and 1/50, a = −1, start 2/9: 804 sequences, all
  within the bound (max ratio 0.926), identity residual below 10^(−40) for each.
- Part C: equality family m = 1…50: ||S| − q(δ/2)| ≤ 1.2·10^(−61); m = 1 gives √3 to 24 digits.
- Part D: the two families of (f), exact in quarter turns, m = 2, 3, 8, 50, 128: |S|² = 2m², the alternating one
  in one strip but not monotone, the increasing one monotone but not in one strip; both fail `first_difference`'s
  hypotheses as they must (m = 1 meets them trivially, |S|² = 2 < 3 + 2√2).
- Part F: 33,600 shifted grids (k ∈ {−40, −7, 0, 13}, ξ ∈ {0, 2/3, −5/4, 37/100}, N ∈ {19, 53/2, 1000/7},
  R ∈ {1, 8, 53, 1000}, |u| ≤ 3, |v| ≤ 2, n ∈ {1, 2, 3, 7, 30}); hypotheses of `shifted_grid` decided exactly (bend
  at both ends of the open span; derivative at the ends and at seven interior rational points): 12,336 admissible
  (6,414 with negative k), every one within q(δ/2) (max ratio 0.936) and 2/(πδ) (0.752). Part F2: 180 grids of 25
  samples straddling a vertex t₀ = −u/(3v), five (u, v) of both signs, N ∈ {200, 1001/3}, three R, three ξ,
  the vertex sample assigned to either side: each side admissible and within its bound; every unsplit grid
  excluded by the sign hypothesis (180 of 180), as it must be.
- Mutants, each fails as it must: q(δ) in place of q(δ/2) (violated in 1,299 sequences of part A and every m of
  part C); 1/(πδ) (1,173 and every m); a strip crossing an integer (monotone increments from 1/4 to 7/4: |S| = 3.90,
  3.46, 11.7, 17.7 at n = 10, 40, 160, 400 against q(1/8) = 2.414); monotonicity dropped and the common strip
  dropped (part D); the last term dropped from the identity (residual 0.707); the strip on F′(t) instead of on
  (R/N)F′(t) (n = 251, |S| = 244.4 against 8/π). Not checked by me: the compile.

## Lean files

Scan of the seven files for `#eval`, `run_cmd`, `IO`, `unsafe`, `initialize`, `implemented_by`, `extern`, `elab`,
`macro`, `syntax`, `native_decide`, `sorry`, `admit`, `axiom`, `opaque` (and `set_option`, `attribute`, `instance`,
`private`, `decide`, any `#`): no hit. Imports: Mathlib and the contributed modules only. Lean not compiled by me.
Each proof was read as an argument and agrees with my derivation step by step; whether each tactic closes its goal
is for the compile. Two places where elaboration matters and that I could not settle by reading: `shifted_grid`'s
`rw [between,on_grid,spanGrid]` (needs the cast of (n − 1 : ℕ) to match on both sides) and `combine`'s `ring` after
the rewrites. Compile report `contrib-checks/compile-2026-12-30b/REPORT.md`: not present when these verdicts were written
(12:04 UTC by `date -u`); not compared.

## (j) The sentence the record may state

Given a clean compile: **"The first estimate of C4.37 §2.1 (`TRANSFER.md`) is proved in Lean (pull request 274,
namespace `Lumen.KL`, Mathlib only), with the explicit constant q(δ/2) = cot(πδ/2) ≤ 2/(πδ), sharp: for every
integer a and 0 < δ ≤ 1/2, (discrete) if the differences f_(j+1) − f_j of real f_0, …, f_(n−1) are monotone and lie
in [a + δ, a + 1 − δ], then |Σ e(f_j)| ≤ cot(πδ/2) ≤ 2/(πδ), with equality for δ = 1/(2m + 1) and 2m + 1 terms;
(derivative form) the same for f_j = F(r + jh), h > 0, F continuous on [r, r + (n − 1)h] with monotone derivative g
on the open span and hg in the strip there; (grid) for R ≥ 0, N > 0, real ξ, integers k, u, v and t_j = (k + j + ξ)/N,
if 2u + 6vt has one weak sign and (R/N)(2ut + 3vt²) lies in [a + δ, a + 1 − δ] on the open span of the samples, then
|Σ_(j<n) e(R(ut_j² + vt_j³))| ≤ 2/(πδ). The grid form is the statement §2.3 applies on each piece and on each side of
a vertex, with R = R_* and the strip on the derivative in the index."** No threshold.

It must not state: the second estimate of §2.1, the resonance count of §2.2, the sum over the intervals of §2.3,
(2), (4), (5) or (1) of C4.37, the transfer, any threshold, the chain as a whole, anything on conjecture 4 beyond
"open". The record keeps the one-line identification e(k·z(t)) = e(R_*(ut² + vt³)) and the choice of δ, a from its
asymptotic inequalities as written steps. Nothing should stop the recording.

**Rule breaches of my own:** none known. FIRST.md came after the assignment's summary (which names q(δ/2)), before
the notes and the Lean files.
