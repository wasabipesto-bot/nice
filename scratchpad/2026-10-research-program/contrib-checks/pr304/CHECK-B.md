# Pull request 304 (`parent-cancellation`, claim 303): check by referee B

Method B: objects rebuilt from the definitions; my own statement and derivation written first (`B/FIRST.md`,
before the contributed argument was read); then my own program `B/refb304.py` (standard library; output
`B/out.txt`), not derived from the contributed `check.py`, which was read and not run. **Lean not compiled by me.**
Exact arithmetic (fractions) for addresses, data, multipliers and the decomposition identity, which is checked as
an identity in the group ring Q(i)[ℤ/q] (stronger than in ℂ); every transform at 70 significant digits, with the
error of each reported value below 10^(−60) (at most 800² terms of modulus at most 2, each with error below
10^(−68)). Computation on the M4 (quick parts also on ivory, seconds).

## Verdict
**PROVED AS STATED** (`bessel`, `decompose`, `low_energy`, `individual`, `digit_low`, `digit_weighted` and the
lemmas under them), holding on every case computed. No error, no gap, no counterexample, no hypothesis that nothing
satisfies. Differences from the recorded text: "explicit constant" (8π, 16π², 64π²), "narrower" (the cancellation
is a HYPOTHESIS on the samples of each parent; the record's is an integral mean that it derives from f = φ − Πφ),
"wider" (any complex data, every k, every natural T, weights only ≤ 1) and one bound stronger than the record's
(total exponent 2 − 4m/3 against 2 − 2m/3: re-derived, RIGHT). Like C4.84 and C4.85 it concerns the finite smoother
(coefficients = triangular multiplier × SAMPLED coefficients, through 302), NOT the record's convolution: it
replaces no sentence of the record. Nothing that should stop the recording, given 302.

## The statements as I read them (sources read in full; compared with the compile printout, see the last section)
q = P·L; nodes {0..n−1}²; e(x) = exp(2πix); s(k) = q^(−2)Σ_v f(v/q)e(−k·v/q) (`sampled` of 302); c(k) =
(1 − |k₁|/D)₊(1 − |k₂|/D)₊·s(k) (`coeff` of 302); `box (T+1)` = {|k|∞ ≤ T}; `height k` = |k|∞; `Small f`: |f| ≤ 2
on ALL of ℝ² (C4.85); `Centered P L f`: for every u ∈ {0..P−1}², Σ_{j∈{0..L−1}²} f((Lu + j)/(PL)) = 0.
- `bessel`: 2T < P ⇒ for every g on the P² nodes, Σ_{|k|∞≤T} |ĝ(k)|² ≤ P^(−2)Σ_u |g(u)|², ĝ(k) = P^(−2)Σ_u g(u)e(−k·u/P).
- `decompose`: P, L > 0, `Centered` ⇒ for every k ∈ ℤ², s(k) = L^(−2)Σ_j ĝ_j(k)·conj(e(k·j/q) − 1), g_j(u) = f((Lu+j)/q).
- `low_energy`: P, L, D > 0, D ≤ PL, `Centered` ⇒ for every natural T, Σ_{|k|∞≤T}|c(k)|² ≤ (4πT/P)²·q^(−2)Σ_v|f(v/q)|².
- `individual`: the same and `Small` ⇒ |c(k)| ≤ 8π|k|∞/P for every k ∈ ℤ² (k = 0 included: c(0) = 0).
- `digit_low`: b ≥ 2, m, D > 0, `Centered (b^(m−1)) ((2D+1)b)`, `Small` ⇒ on q = (2D+1)b^m,
  Σ_{|k|∞≤⌊b^(m/3)⌋}|c(k)|² ≤ 64π²·b^(2−4m/3) (real powers).
- `digit_weighted`: the same and any real w with w(k) ≤ 1 on |k|∞ ≤ D ⇒ Σ over |k|∞ ≤ D with |k|∞ ≤ b^(m/3)
  (a real inequality) of |c(k)|²·w(k) ≤ 64π²·b^(2−4m/3).
Each step of the Lean proofs (read line by line as statements, not compiled) is the step of my own derivation in
`FIRST.md` §2: division with remainder; the character at the parent's first node u/P subtracted at no cost; Cauchy–
Schwarz over the L² offsets (`square_mean`); |e(θ) − 1| = 2|sin πθ| ≤ 2π|θ| with |k·j/q| ≤ 2T/P (they use
j_i ≤ L, I used j_i ≤ L − 1: same constant 4π); Bessel at each fixed offset; for 2T ≥ P the factor is ≥ 2π ≥ 1 and
302's `energy` is used, with `vanishes` for T > D. Rule-5 scan of the six files (my own grep): no hit.

## Q1 RESULTS (own program; `B/out.txt`; exact where stated, otherwise 70 digits, error < 10^(−60))
| Statement | Verdict | Cases, sizes, arithmetic |
|---|---|---|
| `group`, `split_point` | holds | 1,296 one-dimensional addresses, P, L ≤ 8; exact |
| `decompose` | holds | 540 cases (P, L) from (1, 2) to (4, 3) and (2, 5), every k with \|k\|∞ ≤ 3 and 5 others (k beyond q included); an exact identity in Q(i)[ℤ/q]; 10 of 10 uncentred controls break it |
| `bessel` | holds | P = 1..12, every T with 2T < P, 3 random arrays each; the largest left/right is 1 (equality when 2T + 1 = P); 70 digits |
| `low_energy` | holds | 379 cases: 268 with 2T < P, 57 with 2T ≥ P, the rest T = 0; q up to 400 (P up to 100, L up to 32), D from q/2 to q; random complex, real and unit data; structured and extremal data at corners and axes of both signs; no failure |
| `individual` | holds | every k of those boxes (k = 0 gives \|c\| < 10^(−60)), and my sharper bound \|c\| ≤ (4π\|k\|∞/P)·√input held too |
| `digit_low`, `digit_weighted` | holds | 13 meshes (b, m, D): (2,1,2), (3,1,2), (2,2,2), (3,2,2), (2,3,3), (3,3,4), (2,4,3), (2,5,4), (2,6,5), (4,3,5), (5,2,3), (7,2,4), (10,2,3), q from 10 to 704; perfect cubes b^m = 8, 27, 64 (two ways) and non-cubes; 3 digit data sets each (φ − Πφ with φ constant on the b^(−m) cells, complex and real); weights 1, random in [−5, 1], and −1 |

**Largest ratios seen.**
- low/((T/P)²·input) = **6.3847** against 16π² = 157.91 (room ×24.7). It occurs with the data "character (1, 1)
  minus its parent-corner average", at P = 40, L = 8, D = 320, T = 1. My prediction written in FIRST.md is
  sup = 2π²/3 = 6.5797, reached as L → ∞ and T/P → 0 at a corner, and the top six cases all lie at 6.16 to 6.38.
  With 2T ≥ P the largest ratio is 0.6246.
- |c(k)|·P/|k|∞ for |f| ≤ 2 = **4.1418** against 8π = 25.13 (room ×6.07). It occurs with the data
  2·(unit phase of the geometric-median deviation) at P = 24, L = 16, k = (1, 1). Predicted sup: 4π/3 = 4.1888.
- Digit meshes: the low sum reaches at most 2.1·10^(−4) of 64π²b^(2−4m/3), and these data are not adversarial;
  the adversarial ones are those above. The record's own count, about 9b^(2m/3)·(8πb^(m/3)/P)², is 14 to 194 times
  the Lean bound on these meshes.
- A double-precision ⌊b^(m/3)⌋ gives 3 at b^m = 64; the exact value is 4.

## MUTANTS (each that must fail fails; the others are room)
- **Global mean zero only**, P = 96, L = 2, D = 192, f = e(x₁): s(0) = 0, and |c(1, 0)| = 191/192 (exact to 10^(−60))
  against 8π/96 = 0.2618 and 4π/96 = 0.1309. Both `individual` and `low_energy` at T = 1 FAIL: 0.9896 against
  0.01714. A constant f (no cancellation) gives c(0) = 1 > 0: FAILS.
- **`bessel` at 2T = P**, g = (−1)^(u₁): the sum is 2 against 1 at P = 2, 4, 6. It FAILS, exactly; the roots of unity
  involved are ±1.
- **The constant 16π² lowered**: any constant below 6.3847 FAILS on the case above. 4π² (the centre in place of the
  corner) cannot fail on any case seen: room, not a pass.
- **The constant 8π lowered**: any constant below 4.1418 FAILS on the case above. 2π cannot fail: room.
- **Mesh not a multiple of P** (q = 5, 7, 9, 13, 17, 27, 33, 49, 50, 65 with P = 2 to 32; cells ⌊Pv/q⌋; sample sums
  zero in each cell; the data are the character minus its cell mean): `Centered` cannot be stated, because there
  are no fixed offsets, the cells hold unequal numbers of nodes, and `group` fails. The bounds themselves did not
  fail: the largest low ratio is 5.648 and the largest individual ratio is 2.205. The individual bound in fact
  survives by the record's own corner argument, since every node of a half-open cell lies within [u/P, (u + 1)/P).
  What fails first is the fixed-offset decomposition, not the estimate (room).
- **Corners and axes, k = 0, complex data**: covered above; no failure.
- **L = 1**: `Centered` forces f = 0 at every node; everything is trivial.
- **P = 1**: 16 cases, largest low ratio 0.349, no failure.
- **T = 12 > D = 3**: the terms with |k|∞ ≥ D are exactly zero, and low(12) = low(2).
- **Weights**: a single weight above one FAILS `digit_weighted` on every one of the 13 meshes (for example
  w(−2, −1) = 6.5·10^6 at b = 2, m = 6). Weights uniformly slightly above one cannot fail on the data seen: room.
  Negative weights never raise the sum.

## Q2 Is the object the record's object?
Not the record's F: the coefficient is that of the finite C4.85 smoother, c(k) = multiplier·s(k) with s the
SAMPLED coefficient of f on the q² nodes (302), where §3 has F̂(k) = f̂(k)·F̂_D(k₁)F̂_D(k₂). The phase and 2π
convention, the box |k|∞ ≤ T (closed), the triangular multiplier (zero at |k_i| ≥ D) and the parent squares of side
1/P with lower corner u/P (half-open: node v belongs to parent ⌊Pv/q⌋, checked exactly) are the record's. The
record's "mean zero on each parent" is an integral mean; `Centered` is a sum over the L² samples of each parent and
needs q to be a multiple of P. For f = φ − Πφ with φ constant on the b^(−m) squares and q a multiple of b^m the two
agree (every child is sampled equally often); that is NOT proved here (it is the subject of 306). The weights of (6)
are not defined here: `digit_weighted` takes any real w ≤ 1.

## Q3 Hypotheses as Lean prints them; can they hold together; does the record meet them
`low_energy`: 0 < P, 0 < L, 0 < D, D ≤ P*L, Centered P L f (T any natural). `individual`: the same and
ProductTest.Small f. `digit_low`/`digit_weighted`: 2 ≤ b, 0 < m, 0 < D, Centered (b^(m−1)) ((2*D+1)*b) f, Small f,
and ∀ k ∈ box (D+1), w k ≤ 1. `bessel`: 2*T < P. `decompose`: 0 < P, 0 < L, Centered. They hold together: every
data set of my runs (random, structured, extremal, digit) satisfies them, and f = 0 always does. The record's
choice: P = b^(m−1), q = (2D+1)b^m (C4.85's mesh), |f| ≤ 2 (from |φ| ≤ 1), weights in [0, 1] (averages of squared
normalised sums: §3 display (6)); `Centered` for its f is not given by any sentence of the record in this form (the
record's sentence is "f has mean zero on each parent", an integral). No record parameter occurs: every b ≥ 2,
m ≥ 1, D ≥ 1.
**Stronger than needed.** (i) `individual` needs neither 0 < D nor D ≤ PL: for 2|k|∞ < P `separated` holds for
every D, and for 2|k|∞ ≥ P one has |c(k)| ≤ |s(k)| ≤ 2 ≤ 4π ≤ 8π|k|∞/P directly; the Lean proof routes through
`full`, hence 302's `energy`. (ii) `Small` on all of ℝ²: only the q² node values enter. (iii) The proof of
`individual` through the low sum gives |c(k)| ≤ (4π|k|∞/P)·√input, i.e. 8π only through input ≤ 4. (iv) The
corner can be the parent's centre: |k·(j − c)/q| < |k|∞/P, constant 2π in place of 4π (16π² → 4π²); and the true
supremum of the low ratio is far lower still (RESULTS). None of these is an error.

## Q4 Constants tested with mutants (B): see MUTANTS (16π² and 8π: room, reported as room, not as passes)

## Q5 The rules of claim 303 (issue read, not edited)
| Rule | Met? |
|---|---|
| zero mode | yes: `individual` at k = 0 gives c(0) = 0; `check.py` asserts it; my runs: exact (Σf = 0 in fractions) |
| signed axes and corners | yes: every k ∈ ℤ² in Lean; my runs at corners and axes of both signs |
| complex data | yes: f : ℝ² → ℂ; complex, real and unit data in my runs |
| half-open edges | yes: `combine`/`group`; parents by ⌊Pv/q⌋ in `check.py` and in mine (exact) |
| m = 1 and larger m | yes: Lean m > 0; `check.py` m = 1, 2, 3, 5; mine m = 1 to 7 |
| exact and nonintegral cutoffs | yes: `mem_radius` (real power); `check.py` b^m = 8, 27 and 2, 3, 4, 32; mine cubes 8, 27, 64 and non-cubes |
| the C4.85 mesh | yes: `meshSize b m D` = (2D+1)b^m = b^(m−1)·((2D+1)b) |
| a noncancelling control | yes: global mean only (191/192) and a constant, both in `check.py` and mine |
| direct against regrouped | yes: `decompose` in Lean; mine exactly in the group ring |
| aliasing at the edge, separation explicit | yes: `bessel` carries 2T < P; the alias at 2T = P is in the notes and mine; `low_energy` drops it by a correct case split |
| stop if a mesh factor | none: no q or L in any bound |
| stop if a loss in the exponent from (6) | none: the exponent is better (2 − 4m/3) |
| stop if a change of smoother | none: 302's `coeff` of C4.85's smoother |
| stop if discrete averages equated to integrals | none: no such assertion |
| sampled cancellation distinguished from its derivation | yes: hypothesis `Centered`, the notes say its derivation is separate |
| at least O(b^(2−2m/3)) | yes, with b^(2−4m/3) |

## Q6 The contributed controls (`check.py`, read, not run)
Reproduced by my own enumeration of its loops: 38 cases (8 pairs (P, L) × T = 0..3, plus 6 digit meshes), 822
signed modes (8 × (1 + 9 + 25 + 49) = 672, plus 9 + 9 + 9 + 25 + 49 + 49 = 150), 14 cases with 2T ≥ P (10 + 4),
5 strict savings (4πT < P: P = 32 with T = 1, 2; P = 96 with T = 1, 2, 3). Its regrouping residual 6.56·10^(−16)
(double precision) is not reproduced as a number (it depends on its random data); my exact group-ring check
replaces it. Its alias (P = 2, T = 1: sum 2) and global-mean (P = 96, L = 2, D = 192) controls: reproduced, exact.
`check.py` imports only `cmath`, `fractions`, `itertools`, `math`, `random`; nothing beyond computation.
`reproduce.sh` (read): builds 86 modules with an optional `lake exe cache get` and an optional `git archive` of 302
into a temporary folder; nothing out of place for a mathematical contribution.

## Q7 Differences from the recorded text
- "f has mean zero on each parent" → `Centered` on the samples: **narrower** (a hypothesis; the record derives it).
- "the coefficient is bounded by O(|k|∞ b^(1−m))" → `individual`: **explicit constant** 8π, **wider** (every k,
  not only |k|∞ ≤ b^(m/3)); for the finite F.
- "subtract the character at one corner" → `on_parent`/`decompose`: the same corner (the parent's first node).
- "Smoothing does not increase any coefficient" → 302's `contracts` (|c| ≤ |s|, sampled), used in `separated`.
- "total contribution O(b^(2−2m/3))" → `digit_weighted`: **explicit constant** 64π², exponent 2 − 4m/3
  (**stronger**), weights only ≤ 1 (**wider**).
- No difference is marked "error".

## Point (a): against §3's fifth paragraph, sentence by sentence
1. "At |k|∞ ≤ b^(m/3), the coefficient is bounded by O(|k|∞ b^(1−m))." ↔ `individual` at P = b^(m−1): the
   coefficient of the Lean F (multiplier·sampled), for EVERY k, constant 8π. My own reading of the record's proof
   (FIRST.md §1) gives the same 8π for f̂: 2π·|k|₁·b^(1−m) ≤ 4π|k|∞b^(1−m) times ∫|f| ≤ 2. The hypothesis differs.
2. "Indeed f has mean zero on each parent" ↔ `Centered` (a sum over the L² samples of each parent; needs the mesh
   to be a multiple of P: in Lean this is built in, q = P·L; the record's integral mean is not used and not proved
   equal to it here: 306).
3. "and one can subtract the character at one corner of that parent" ↔ `on_parent`, `decompose`: the subtracted
   character is e(k·u/P), at the parent's lower-left corner, which is its first node.
4. "Smoothing does not increase any coefficient." ↔ 302's `contracts` (|coeff| ≤ |sampled|), used in `separated`.
   It compares with the SAMPLED coefficient, not with f̂.
5. "The total contribution of these modes is O(b^(2−2m/3))." ↔ `digit_weighted`, 64π²·b^(2−4m/3). Weights: the
   Lean assumes only w ≤ 1 on |k|∞ ≤ D; a negative weight makes each term ≤ 0 ≤ |c|² and so only weakens the left
   side (checked: random weights in [−5, 1] and w ≡ −1, never above the plain sum). A weight above one can make it
   false (MUTANTS).
**The exponent 2 − 4m/3 is right.** Re-derived (FIRST.md §2): with input ≤ 4, low ≤ (4πT/P)²·4 = 64π²T²/P² and
T = ⌊b^(m/3)⌋ ≤ b^(m/3), P = b^(m−1): 64π²·b^(2m/3 − 2m + 2) = 64π²b^(2−4m/3). The record's count multiplies the
uniform bound (8π b^(m/3)·b^(1−m))² by the number of modes, (2⌊b^(m/3)⌋ + 1)² ≤ 9b^(2m/3), which is exactly the
factor b^(2m/3) it loses: Bessel at each fixed offset bounds the energy of all modes together by the energy of the
data, instead of the worst coefficient times the count.

## Points (b) to (h)
- (b) `group`, `split_point`: exact on every 1-D address with P, L ≤ 8 (1,296 addresses): v = j + L·u, v/q = u/P +
  j/q, ⌊Pv/q⌋ = u (half-open parents, the first node of a parent included), j/q < 1/P.
- (c) `pairing`, `bessel`: re-derived (FIRST.md §2 and the notes' route: the pairing equals P²·Σ|ĝ|², C4.81's
  `parseval` needs 2T < P, 2|xy| ≤ |x|² + |y|²); tested in RESULTS; the alias at P = 2, T = 1 (two modes (±1, 0),
  sum 2 against 1) confirmed exactly, and the same at P = 4, T = 2 and P = 6, T = 3.
- (d) `decompose`, `diff_bound`, `slice_energy`, `square_mean`, `separated`: the identity exact in Q(i)[ℤ/q] on
  every case; the constant 4π re-derived; my sharper per-coefficient bound |c(k)| ≤ (4π|k|∞/P)·√input held on
  every case.
- (e) `full`, `low_energy`: the case split is complete (T natural; 2T < P or not); for 2T ≥ P, 4πT/P ≥ 2π > 1; for
  T > D the terms outside |k|∞ ≤ D vanish exactly (checked: T = 12, D = 3). No separation hypothesis remains.
- (f) `low_small`, `individual`: input ≤ 4; one term of the sum at T = |k|∞; k = 0 gives c(0) = 0 (exact).
- (g) `radius`, `mem_radius`, `radius_scale`, `digit_low`, `restricted`, `digit_weighted`: q = (2D+1)b^m =
  b^(m−1)·(2D+1)b; for an integer h ≥ 0, h ≤ b^(m/3) ⟺ h³ ≤ b^m ⟺ h ≤ ⌊b^(m/3)⌋ (exact, cubes and non-cubes).
  Lean's real power is exact; a double-precision code would get ⌊64^(1/3)⌋ = 3 (RESULTS), which the contributed
  `check.py` avoids by integer cubes. (8π·b^(m/3)/b^(m−1))² = 64π²b^(2−4m/3): re-derived.
- (h) Size: see SIZE.

## Dependence
On 302 (taken as given, not refereed): definitions `sampled`, `coeff` (and `multiplier`, `tent` through `coeff`);
theorems `contracts` (in `separated`), `energy` (in `full`) and `vanishes` (in `full`). `as_poly` is NOT used by
304 (it is used inside 302's `energy`); it is needed only to call c(k) "the coefficient of F". On C4.72 to C4.85:
`wave`, `wave_add` (C4.72); `Lumen.Fejer.chord_norm` (C4.74); `box`, `height`, `mem_box` (C4.78); `character`,
`nodes`, `point`, `poly`, `coords`, `parseval`, `weighted_cs` (C4.81); `meshSize`, `compatible` (C4.84); `Small`
(C4.85). No theorem of C4.73, C4.75 to C4.77, C4.79, C4.80, C4.82, C4.83. **Without 302**: `combine`, `group`,
`split_point`, `size`, `Centered`, `hat`, `pairing`, `bessel`, `square_mean`, `phase_split`, `on_parent`,
`slice`, `diff`, `coord_bound`, `diff_bound`, `slice_energy`, `input`, `mono_box`, `radius`, `radius_scale`,
`mem_radius` stand; `decompose` (states `sampled`, uses no theorem of 302), `separated` (`contracts`), `low`,
`full`, `low_energy`, `low_small`, `individual`, `restricted`, `digit_low`, `digit_weighted` fall with 302's
definitions (and `full` and what is built on it with `energy`).

## SIZE
No record parameter occurs. `bessel`, `decompose`, `low_energy`, `individual` hold for all P, L, D ≥ 1 with D ≤ PL
(and, for `individual`, beyond: Q3); the low bound is below the full energy bound (input) exactly when 4πT < P
(T ≥ 1), i.e. P ≥ 13 at T = 1; `individual` is below the trivial |c| ≤ 2 when 4π|k|∞ < P. `digit_low` and
`digit_weighted` hold for every b ≥ 2, m ≥ 1, D ≥ 1; 64π²·b^(2−4m/3) is below the bound 4 of 302's `energy_four`
exactly when b^(4m/3−2) > 16π², i.e. (computed at 70 digits) from m = 7 at b = 2, m = 5 at b = 3 and 4, m = 4 at
b = 5 to 10, m = 3 at b = 16 to 1000, m = 2 at b = 500,010. The sums are moreover empty beyond k = 0 unless
D ≥ 2 (the multiplier vanishes at |k_i| ≥ D). At the record's sizes (b ≥ 500,010 and m = ⌊ci⌋ ≥ 10,000, since
ci > 100γi ≥ 10⁴) the bound is below 10^(−75,972).

## Q8 What the record may state, and what it must not
**May state (given a clean compile and given 302):** in Lean, for the finite product smoother of C4.85 with
coefficients c(k) = (1 − |k₁|/D)₊(1 − |k₂|/D)₊·s_q(k) (s_q the sampled coefficients of f on the q² nodes, 302), on a
mesh q = P·L with 1 ≤ D ≤ q, and under the HYPOTHESIS that the samples of f sum to zero in each of the P² half-open
parent squares: Σ_{|k|∞≤T}|c(k)|² ≤ (4πT/P)²·(the mean of |f|² over the nodes) for every natural T; if moreover
|f| ≤ 2, |c(k)| ≤ 8π|k|∞/P for every k; and on C4.85's mesh (2D + 1)b^m with P = b^(m−1), for every weight w ≤ 1,
Σ over |k|∞ ≤ min(D, b^(m/3)) of |c(k)|²w(k) ≤ 64π²·b^(2−4m/3), every b ≥ 2, m ≥ 1, D ≥ 1: the low-frequency
estimate of the fifth paragraph of C4.37 §3 for the finite construction, with a total bound smaller than the
record's by the factor b^(−2m/3) (Bessel at each fixed offset in place of counting the modes).
**Must not state:** the record's sentence for the record's convolution F or for f̂; that the record's f = φ − Πφ
satisfies the hypothesis (306; the integral mean is not the sample sum in Lean); (6), the translation average, the
high modes, (5), (1) or anything on conjecture 4 beyond "open"; content at the record's sizes as a measured fact.

## Q9 Anything that should stop the recording
Nothing. Two remarks that do not stop it: it rests on 302's `energy` (for 2T ≥ P) and on 302's definitions, so it
is recordable only together with or after 302; and the hypothesis `Centered` is the load-bearing link to the
record's f, supplied by nothing in this pull request.

## The compile printout (one look at `compile-2026-12-31b/`, after `FIRST.md` and my reading of the Lean)
The report and `logs/Check304.log` were there. Six modules exit 0 with no warning; 23 axiom lines, each exactly
[propext, Classical.choice, Quot.sound]. The printed definitions (`combine`, `Centered`, `hat`, `slice`, `diff`,
`input`, `low`, `radius`) and statements (`bessel`, `decompose`, `low_energy`, `individual`, `mem_radius`,
`digit_low`, `digit_weighted`, `separated`, `full`, `restricted`, `radius_scale` and the rest) agree with my reading
above, hypothesis by hypothesis (the exponent in `radius_scale` and the digit statements is a real power, ↑b^(2 −
4·↑m/3); `restricted` holds for any q, D, T and any weights ≤ 1 on S). 23 public theorems by my count of the
sources (the assignment's list of 21 names omits `size` and `mono_box`).

## Rule breaches of my own
None that I know of. The quick parts of my program (the addresses, the group-ring identity and the size table)
ran once on ivory under `nice -n 19 ionice -c3 timeout 20`; they took a few seconds. Everything else ran on the M4.
My first detached run there stopped early on a type error of my own in the alias check (a Decimal minus a
Fraction). I read its error file with the home path masked and deleted it there. I fixed the line and reran the
parts in three foreground calls, each under 10 minutes, each after its own busy count (counts 0, 1 and 0). Nothing
of mine is left running on the M4.
