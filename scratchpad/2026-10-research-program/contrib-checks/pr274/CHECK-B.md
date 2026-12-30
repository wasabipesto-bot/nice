# Check B of pull request 274 (`contrib/lumen/first-derivative/`, claim 273; the first estimate of C4.37 §2.1)

Referee B (method: from the foundations; own programs). Written 2026-12-30, 12:11 UTC (`date -u`). Lean not
compiled by me. Files: `B/FIRST.md` (written before the proofs were read), `B/kl_check.py` + `B/kl_check.out`,
`B/count_grids.py` + `B/count_grids.out`. Conjecture 4 is OPEN; nothing here decides it.

## Verdict

**PROVED AS STATED** (given the clean compile, which the compile report `compile-2026-12-30b/REPORT.md` records:
exit 0, no warning, all 37 theorems on `propext`, `Classical.choice`, `Quot.sound`). No error, no gap, no
counterexample, no hypothesis that nothing satisfies, and no difference between a Lean statement and the recorded
first paragraph of §2.1 that makes the record's sentence false. The Lean statements are STRONGER than the record's
(explicit constant, weaker hypotheses: see "Differences"). On every case I computed the bound holds, the identity
holds term by term, the equality family attains the bound, and every mutant fails where it must.

| Item | Verdict | Where / sizes / precision |
|---|---|---|
| 2B + q(δ) = q(δ/2) ≤ 2/(πδ) | confirmed by hand and on every case | `bound_half`, `explicit` (KLStrip 79–101); 9,336 grid + 15,120 discrete + 50 equality + 15,080 vertex-run evaluations agree to < 1e-60 |
| summation by parts | confirmed | `telescope` (KLTelescope 13–24), length parameter n − 2, last summand −(w_{n−2} − 1)z_{n−1}; identity error ≤ 1.3e-66 at n ≤ 200 |
| `first_difference` | confirmed | KLDiscrete 41–53; n = 0 … 200, δ from 1/101 to 1/2, a ∈ {−3, 0, 7}, three starting phases |
| `sharp` | confirmed | KLEquality 64–98; m = 1 … 50, | |S| − q(δ/2) | ≤ 1.6e-67 at 70 digits |
| `first_derivative` | confirmed (read; tested through the grid) | KLMean 42–72 |
| `shifted_grid` | confirmed | KLGrid 61–77; 9,336 grids + 7,540 vertex splits, negative k, N ∈ {7/2, 19, 100/3, 301/3}, ξ ∈ {0, 1/3, −5/7} |

## 1. The record's first estimate (from `FIRST.md`) and the Lean statements beside it

Record (C4.37, `TRANSFER.md` §2.1, first paragraph; notation of §1): a real phase φ on an interval of the
summation variable j ∈ Z, with φ′ monotone and a + δ ≤ φ′ ≤ a + 1 − δ, a ∈ Z, 0 < δ ≤ 1/2: |Σ_j e(φ(j))| = O(1/δ),
e(x) = exp(2πix). On the grid t = (j + ξ)/N (N > 0 real, 0 ≤ ξ < 1), with frequency (u, v) ∈ Z², R_* = b^r,
β = R_*/N, the phase is e(k·z(t)) = e(R_*(ut² + vt³)) exactly (integral frequency, so the "mod 1" of z is harmless),
φ′(j) = β(2ut + 3vt²), φ″(j) = (β/N)(2u + 6vt), vertex t₀ = −u/(3v), vertex value of φ′ = −βu²/(3v) (checked).

Lean (read in full; the compile report prints the same statements, and my reading agrees with its
ordinary-mathematics lines, including n − 1 as natural subtraction and the empty span for n ≤ 1):
- `first_difference`: f : ℕ → ℝ, a : ℤ, 0 < δ ≤ 1/2; for j + 1 < n: a + δ ≤ f(j+1) − f(j) ≤ a + 1 − δ; for
  j + 2 < n: the differences non-decreasing, or for j + 2 < n non-increasing. Then |Σ_{j<n} e(f_j)| ≤ q(δ/2) and
  q(δ/2) ≤ 2/(πδ), q(x) = cos(πx)/sin(πx). Index ranges: the strip covers exactly the n − 1 existing differences,
  monotonicity exactly the n − 2 consecutive pairs (j, j+1) with j + 1 ≤ n − 2: every consecutive pair is covered,
  nothing beyond the last sample is asked (f is arbitrary there). The bound depends on δ only (not on n, a, f_0).
- `first_derivative`: f_j = F(r + jh), h > 0, F continuous on [r, r + (n−1)h], HasDerivAt F (g t) t on the OPEN
  span, h·g(t) in the strip and g monotone (either direction) on the open span. The strip is on h·g, the increment
  scale. `sample_slope` puts the mean value point of increment j strictly inside (r + jh, r + (j+1)h) ⊆ open span
  (closed interval [r + jh, r + (j+1)h] ⊆ [r, r + (n−1)h] for j + 1 < n); the points of increments j and j + 1 lie in
  disjoint open units, so t < u strictly and monotonicity of g passes to the increments. No derivative at an end
  point, no sample beyond the last. n ≤ 1: the span is empty, the hypotheses are vacuous, the conclusion comes from
  the n = 0, 1 cases of `discrete`.
- `shifted_grid`: R ≥ 0, N > 0 real, ξ real, k, u, v ∈ Z, t_j = (k + j + ξ)/N, F(t) = R(ut² + vt³); on
  `spanGrid` = the open interval between the first and the last sample: (R/N)(2ut + 3vt²) ∈ [a + δ, a + 1 − δ] and
  2u + 6vt ≥ 0 throughout or ≤ 0 throughout. Then |Σ_{j<n} e(F(t_j))| ≤ 2/(πδ). It is `first_derivative` with
  r = (k + ξ)/N, h = 1/N (`on_grid`), so h·F′ = (R/N)(2ut + 3vt²): **the strip is on the derivative in the INDEX
  variable, β(2ut + 3vt²) with R = R_*, as the record's.** Monotonicity from `speed_diff`:
  speed(y) − speed(x) = R(y − x)(2u + 6v(x + y)/2), with (x + y)/2 in the open span; R ≥ 0 is needed there.
- `sharp`: m ≥ 1, (2m + 1)δ = 1: increments δ (m times) then 1 − δ (m times), 2m + 1 terms, a = 0; |Σ| = q(δ/2)
  exactly. `admissible` gives the hypotheses of `first_difference` for this sequence (every j, every m, δ ≤ 1/2).

## 2. The discrete inequality, re-derived by hand (point b)

With x_j = f_{j+1} − f_j − a ∈ [δ, 1 − δ] and w_j = (1 + i·q(x_j))/2: 1 − e(x) = −2i·sin(πx)·e(x/2), so
1/(1 − e(x)) = i·e(−x/2)/(2 sin πx) = (1 + i cot πx)/2 = w; hence w_j(1 − e(x_j)) = 1, i.e. w_j z_{j+1} =
(w_j − 1) z_j since z_{j+1} = e(x_j)·z_j (integer a drops: `wave_int`). Lean's `half_turn` has the same two
closed forms (w = i·e(−x/2)/(2 sin πx), w − 1 = i·e(x/2)/(2 sin πx)). Summing z_j = w_j z_j − w_j z_{j+1}
by parts gives, for n ≥ 2, exactly the identity of `telescope` with its parameter n − 2:
Σ_{j<n} z_j = w_0 z_0 + Σ_{j=0}^{n−3}(w_{j+1} − w_j) z_{j+1} − (w_{n−2} − 1) z_{n−1} (I checked n = 2 by hand:
w_0 z_0 − (w_0 − 1) z_1 = z_0 + z_1). |w_0| = |w_{n−2} − 1| = 1/(2 sin πx) ≤ B = 1/(2 sin πδ) because
sin πx ≥ sin πδ on [δ, 1 − δ] (`sine_floor`). |w_{j+1} − w_j| = |q(x_{j+1}) − q(x_j)|/2; q is decreasing on
(0, 1), so for monotone x the sum telescopes to |q(x_0) − q(x_{n−2})|/2 ≤ (q(δ) − q(1 − δ))/2 = q(δ). Total
2B + q(δ) = (1 + cos πδ)/sin πδ = cot(πδ/2) = q(δ/2); and q(δ/2) ≤ 2/(πδ) from tan y ≥ y at y = πδ/2 ≤ π/4.
Lean's B is `edge δ`, the total is `bound δ`; `at_least_one` (bound ≥ 1) covers n = 0, 1.
n = 0: S = 0. n = 1: S = 1 ≤ q(δ/2), with EQUALITY at δ = 1/2 (q(1/4) = 1). n = 2: |S| = 2|cos πx_0| ≤ 2 cos πδ
< q(δ/2) (largest ratio seen 0.60). Equality also holds at δ = 1/2 for every odd n with constant increments 1/2
(|S| = 1): the bound is attained outside the `sharp` family too. Both strip boundaries, both directions: tested.

## 3. My programs (point h): what was computed, with errors

`kl_check.py` (standard library only; run on the M4 at nice 19, 42 s, 114,051 fresh evaluations of e(x)):
hypotheses in exact rationals (`fractions`); e(x) and cot by my own Machin π and cos/sin series at 70 significant
digits after an exact quarter-turn reduction. Error: each e(x) < 1e-64, each sum of n ≤ 256 terms < 1e-61; I
report |difference| ≤ 1e-50 as equality. Checks: π to 60 digits; q(1/6) − √3 = 4e-69; q(1/4) − 1 = 2e-69.

**Discrete, 15,120 sequences** (δ ∈ {1/2, 1/3, 3/10, 2/7, 1/4, 1/5, 1/7, 1/10, 1/50, 1/101}, a ∈ {−3, 0, 7}, start
∈ {0, −5/7, 13/4}, n ∈ {0, 1, 2, 3, 4, 5, 7, 10, 20, 50, 100, 200}, increments: constant at a + δ, a + 1 − δ,
a + 1/2; two-level (lo then hi, split at 1/2 and 1/3); random rationals with both boundary values; random inner;
each in both directions). For every n ≥ 2: the relation w_j z_{j+1} = (w_j − 1)z_j for every j, the identity,
|w_0| ≤ B, |w_{n−2} − 1| ≤ B, variation ≤ q(δ), 2B + q(δ) = q(δ/2). Results: 0 violations; identity error at most
1.9e-67; variation/q(δ) reaches 1.000 (random sequences with both boundary increments: the variation step is sharp
too); |S|/q(δ/2) reaches 1 exactly (n = 1 and odd n at δ = 1/2; n = 3 at δ = 1/3 two-level), margin 2e-69.
**Equality family, m = 1 … 50**: |S| = q(δ/2) to 1.6e-67 (m = 1: √3 = 1.7320508075688772935…, m = 50:
64.2934127792352189034…). The notes' remark z_m = −e(−δ/2) (`wave_at_turn`) holds: 2πmδ = π − πδ.
**Near-extremal search** (two-level sequences, n ≤ 60): max |S|/q(δ/2) = 1 at δ ∈ {1/2, 1/3, 1/5, 1/7}; < 1 at the
other δ tried (δ = 1/4: 0.926; 2/5: 0.965; 1/6: 0.966; 1/50: 0.9995). So the constant is attained for
δ = 1/(2m + 1) (and δ = 1/2) as claimed; I make no claim of optimality at other δ, and the notes make none.

**Grids, `shifted_grid`**: k ∈ {−40, −7, 0, 5, 23}, ξ ∈ {0, 1/3, −5/7}, N ∈ {7/2, 19, 100/3}, R ∈ {1, 7, 50, 1000},
u, v ∈ −3 … 3, n ∈ {0, 1, 2, 3, 5, 10, 30}. Hypotheses exact: the sign of 2u + 6vt at both end samples (linear, so
that decides the open span; a zero at an end is allowed), then the index speed (R/N)(2ut + 3vt²) is monotone and
its range on the open span lies between its two end values; a = ⌊min⌋, δ = min(lo − a, a + 1 − hi) > 0 (≤ 1/2
automatically). 9,336 grids meet them (4,668 each sign), 17,640 cases with n ≤ 1 (|S| ≤ 1, no hypothesis). All
satisfy |S| ≤ q(δ/2) ≤ 2/(πδ) with the identity to 1.3e-66; **smallest margin 0.0401 (ratio 0.9615) at k = −40,
ξ = −5/7, N = 100/3, R = 7, u = ±1, v = 0, n = 3**.
**Both sides of a vertex** (the record's §2.3 use): v ∈ ±{1, 2, 3}, u ∈ −9 … 9, N ∈ {7/2, 19, 100/3, 301/3},
ξ ∈ {0, 1/3, −5/7}, R ∈ {1, 3, 20, 400}, n ∈ {5, 12, 40}, k chosen so the samples straddle t₀ (negative k
included); one common strip computed exactly over the samples and t₀; split into the run t ≤ t₀ and the run
t > t₀, each checked against `first_difference`'s hypotheses exactly (strip and monotone increments: always met) and
bounded: 7,540 splits, 0 violations; |S_J| ≤ 2q(δ/2) with smallest margin 1.079; smallest one-side margin 0.0373
(ratio 0.9639, u = −7, v = −1, N = 100/3, ξ = 0, R = 1, n = 5, k = −80). In this set the unsplit sum never exceeded
the single bound q(δ/2) (no evidence that the split is needed numerically; it is needed for the proof).

## 4. Mutants (all must fail; all fail)

| Mutant | Result |
|---|---|
| bound q(δ) in place of q(δ/2) | fails on all 50 equality cases (and on 5,252 discrete and 1,440 grid cases) |
| bound 1/(πδ) | fails on all 50 equality cases (q(δ/2) > 1/(πδ) whenever the cotangent is attained) |
| strip crossing an integer (increments (2j + 1)/4, monotone) | |S|² = 2m² exactly for m = 1 … 50 and 128; exceeds q(1/8)² = 3 + 2√2 = 5.8284 from m = 2 on; no single integer a gives a strip for m ≥ 2 |
| monotonicity dropped (increments 1/4, 3/4 alternating, one strip a = 0) | |S|² = 2m², same; exceeds from m = 2 on |
| last term dropped from the identity | off by |w_{n−2} − 1| ≥ 1/2 on every case with n ≥ 2 (smallest 0.5000) |
| strip put on the t-derivative R(2ut + 3vt²) instead of the index derivative (my own) | the bound fails on 528 of 2,156 admissible grids (excess up to 6.56) |

At m = 1 the two failing families have 2 terms and meet the hypotheses (one difference): they cannot fail there;
the notes use m = 2, 8, 128. Both families: 2m terms, values 1, i, 1, i, …, unbounded at fixed δ = 1/4 (point f).

## 5. Differences from the record's first estimate (C4.37 §2.1) and from each use in §§2.2, 2.3

1. Constant: the record has O(1/δ); Lean has q(δ/2) = cot(πδ/2) ≤ 2/(πδ), attained at δ = 1/(2m + 1). Stronger.
2. Hypotheses: the record asks φ′ monotone in the strip "on an interval"; Lean asks it only on the OPEN span between
   the first and last sample, plus continuity on the closed span. Weaker, so the record's form follows (h = 1, any
   integer start). Sums are unnormalised in Lean; the record's S_J(k) is an average (divide by #J = Nw + O(1)).
3. The record's proof charges "the one unpaired summand" O(1) separately; Lean puts it in the telescope (both
   endpoint coefficients ≤ B). A different, sharper bookkeeping; no conflict.
4. Notation: Lean's `k` is the integer start index; the record's k = (u, v) is the frequency. Lean's R is real
   ≥ 0; the record's R_* = b^r is a positive integer (covered). The record's 0 ≤ ξ < 1 is covered by any real ξ.
5. §2.3, "Apply the first estimate of §2.1 elsewhere": on a piece with φ″ of one sign and φ′ at distance ≥
   δ′ = √(Λa)/N from Z, inside one unit (variation O(βKw) = o(1)): `shifted_grid` applies with a = ⌊φ′⌋ on the
   piece and δ = δ′, provided δ′ ≤ 1/2 (true for large b, √Λ/N = o(1) and a ≤ 1). It needs the strip only on the
   open span of the grid points of the piece, which lies inside the piece: met. Gives 2N/(π√(Λa)).
6. §2.3, "Off (3) the first estimate of §2.1, split at the vertex": the two runs t ≤ t₀ and t > t₀ each have
   2u + 6vt of one sign on their open span (if t₀ is a sample it may go to either side; zero at an end is
   allowed); with φ′ within o(δ) of the vertex value at distance > 2δ from Z, the strip of width δ holds on J for
   large b. Two applications give ≤ 4/(πδ), i.e. |S_J(k)| ≤ 4/(πNwδ)·(1 + o(1)) after normalising: the record's
   1/(Nwδ) with an explicit constant. Here δ = min(β, K^(−1/3)) ≤ 1/2 for large b.
7. What is NOT in Lean and stays written: the derivation of the strip and sign hypotheses from the record's
   parameter bounds (variation O(βKw), the distance off (3), δ′ ≤ 1/2, "large b"), the second estimate of §2.1,
   §2.2, the piece bound and the sum over intervals of §2.3. §2.2 itself does not apply the first estimate (it
   counts frequencies); nothing in it is affected.

## 6. The claim's rules (issue 273, assignment point g), one by one

0 < δ ≤ 1/2: met (`hd`, `hd'`). Equality at both strip boundaries: met (closed strip; tested at a + δ and
a + 1 − δ). Both monotonicities: met (a disjunction in every end statement; tested both). Empty and singleton sums:
met (`discrete`, cases n = 0, 1; tested 2,520 cases). Constant increments: met (tested at lo, hi, mid). Arbitrary
starting phase: met (f arbitrary; three starts). Integer translates: met (a ∈ Z arbitrary, `wave_int`; tested at
a = −3, 0, 7). The last unpaired term: met (in the identity; dropped-term mutant fails). The 2π convention:
met (`wave x = exp(2πx·i)`). Total variation uniform in the length: met (bound free of n; n to 200). One common
integer strip, tested by dropping it and by dropping monotonicity: met (both families fail from m = 2). Direct sums
against the telescoping identity: met (term by term, error ≤ 1.9e-67). Derivative passage on the exact interval of
evaluation with both outer grid points: met (continuity on [r, r + (n−1)h], derivative on the open span; for the
grid the span between the first and last sample). No branch choice of a phase: met (only exp of a real multiple
of i; no log, no arg). No claim of the second-derivative estimate, (5) or a conjecture result: met (`NOTES.md`
"End statements", last paragraph).

## 7. The contributed `check.py` and `reproduce.sh` (read, not run; point i)

Nothing in either does more than build and compute: `reproduce.sh` compiles the seven modules into a temporary
folder, writes an audit file of `#check`/`#print axioms`, runs `check.py`; it offers `lake exe cache get` under
`GET_CACHE=1` (not to be used here). The Lean scan of brief rule 5 (`#eval`, `run_cmd`, `IO`, `unsafe`,
`initialize`, `implemented_by`, `extern`, `elab`, `macro`, `syntax`, `native_decide`, `sorry`, `admit`, `axiom`,
`opaque`): no hit in the seven files.
`check.py` counts, re-derived by me: ordered sequences 17,280 = 9 × (2 × 956 + 8): at δ = 1/2 the four-letter
alphabet collapses to one letter (8 constant sequences per (a, start), all trivial: sums ±1 or 0); at δ = 1/4, 1/50
four letters, 494 multisets of size 1 … 8, 32 of them constant (their reverse is themselves). Grids: my own count
(`count_grids.py`) of its parameter set gives exactly 1,864 grids meeting the hypotheses, 932 of each sign; **978 of
them have n = 2**, where monotonicity is vacuous and the sum has two terms; 342 have v = 0. The 27 empty and 27
singleton tests are 3 δ × 9 (a, start). Comparisons are in double precision with tolerance 1e-9, so its equality
cases (m to 511) confirm equality only to that tolerance; its failing families are exact in quarter turns. What is
vacuous: the δ = 1/2 sequences, the n = 2 grids, and every "variation ≤ q(δ)" check with fewer than three terms.

## 8. Compile report (`compile-2026-12-30b/REPORT.md`, read after my verdicts above were written)

Its section on 274 prints `first_difference`, `first_derivative`, `shifted_grid`, `sharp` and the definitions as I
read them from the sources; its ordinary-mathematics lines agree with mine, including the natural subtraction in
`spanGrid` and `between`. It reports exit 0, no warning, and the three standard axioms for all 37 theorems. One
slip outside this pull request: its header line still carries the placeholder "@@TIME@@" for the recording time.

## 9. The sentence the record may state

"The first estimate of C4.37 §2.1 is proved in Lean (pull request 274, namespace `Lumen.KL`, on Mathlib only,
compiled here) with the explicit constant cot(πδ/2) ≤ 2/(πδ), for 0 < δ ≤ 1/2 and an integer a: (discrete,
`first_difference`) for real f_0, …, f_{n−1}, n ≥ 0, whose differences lie in one closed strip [a + δ, a + 1 − δ] and
are monotone in one direction, |Σ e(f_j)| ≤ cot(πδ/2); (derivative form, `first_derivative`) the same for
f_j = F(r + jh), h > 0, F continuous on [r, r + (n−1)h] with a monotone derivative g on the open span and h·g in the
strip there; (shifted grid, `shifted_grid`) for R ≥ 0, N > 0, real ξ, integers k, u, v and t_j = (k + j + ξ)/N, if
2u + 6vt has one sign and (R/N)(2ut + 3vt²) lies in the strip on the open span of the samples, then
|Σ_{j<n} e(R(ut_j² + vt_j³))| ≤ 2/(πδ). The constant is attained in the discrete form (`sharp`: 2m + 1 terms,
δ = 1/(2m + 1)). Sums are unnormalised. The hypotheses of each application in §2.3 (the strip, the sign, δ ≤ 1/2,
for large b) are derived in writing, not in Lean."
It must not state: the second estimate of §2.1, the resonance count of §2.2, the piece bound or the sum over
intervals of §2.3, (2), (5) or (1) of C4.37, the transfer estimate, any threshold, the chain as a whole, or
anything on conjecture 4 beyond "open". Target B: claim 273 met; left in §2 of C4.37: the second estimate and the
piece bound (pull request 276, under check), the Fourier step of §2.2 (issue 277), the sum over intervals.

## 10. Anything that should stop the recording

Nothing. No suspicious content in the contribution (no instruction to a reader, no script beyond computation, no
foreign path or address).

## Rule breaches of my own

None that I know of. All computation on the M4 in my folder at nice 19 (busy count 0 before each start, one process
at a time; the main run detached with a marker, one look); on ivory only file edits by `python3 -I -B` under
`timeout 20` and `nice -n 19`, each under a second. Nothing of mine is left running on the M4 or on ivory.
