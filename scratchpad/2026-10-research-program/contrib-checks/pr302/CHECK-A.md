# Pull request 302 (`smoother-spectrum`, claim 301): check by referee A

Written 2026-12-31, finished 12:02 UTC (`date -u`). Method A: the notes and the five Lean sources read line by
line, every step re-derived by hand, constants and small cases recomputed exactly (own program, cyclotomic
arithmetic in Q(zeta_N), comparisons reduced modulo Phi_N). **Lean not compiled by me.** `FIRST.md` was written
from the recorded text before the contributed proofs were read. Files: `A/FIRST.md`, `A/exact302.py` with
`A/exact302.out` (run on the M4, niced, about a minute), `A/alias_factor.py` with `A/alias_factor.out` (ivory,
under a second, double precision).

## Verdict

**PROVED AS STATED** (all 25 theorems, by reading; the compile report gives exit 0, no warning, the three standard
axioms for all 25). No error, no gap, no counterexample, no hypothesis that nothing satisfies. The difference from
the recorded text is the one the pull request itself names: **the function is the finite node sum F of C4.85, not
the record's convolution, and its coefficients are c(k) = tent·tent·s_q(k) with s_q the SAMPLED coefficients of
the node values of f, not f^(k).** This is a different bookkeeping, not a defect for §3, provided the low-mode
bound of §3 is proved for s_q (not here). Nothing should stop the recording.

| Statement | Verdict | Exact content (as printed in `logs/Check302.log`, read by me in the sources) |
|---|---|---|
| `multiplicity` | proved as stated | #{(a,a') in [0,D)^2 : a - a' = n} = D - abs(n), natural subtraction (0 for abs(n) >= D) |
| `block_line` | proved as stated | abs(B_D(x))^2 = sum over abs(n) <= D of (D - abs(n))·e(nx); terms n = +-D are 0 |
| `kernel_line` | proved as stated | kernel D x = sum over abs(n) <= D of tent(n)·e(nx); D = 0: both sides 0 (0/0 = 0) |
| `complex_weight` | proved as stated | weight q D x j = (sum tent(n)·e(n(x - j/q)))/q; q = 0: both 0 |
| `tensor_expand` | proved as stated | tensor(z,j) = q^-2 sum over box(D+1) of multiplier(k)·e(k.z)·conj e(k.j/q) |
| `as_poly` | proved as stated | smooth q D f = poly D (coeff q D f) as functions on R^2; no hypothesis |
| `contracts` | proved as stated | abs(coeff(k)) <= abs(sampled(k)); no hypothesis |
| `vanishes` | proved as stated | coeff(k) = 0 if abs(k1) >= D or abs(k2) >= D |
| `dc` | proved as stated | 0 < D: coeff(0,0) = quadrature q f (node mean) |
| `mean` | proved as stated | 0 < D: torusMean(smooth) = quadrature q f |
| `recovery` | proved as stated | 2D < r, k in box(D+1): sampled r (smooth) k = coeff(k) |
| `column` | proved as stated | 0 < D, 2D < r: mean over the r-grid of tensor(., j) = 1/q^2 |
| `averaged_square` | proved as stated | 0 < D <= q: abs(F(z))^2 <= sum_j tensor(z,j)·abs(f_j)^2 |
| `energy` | proved as stated | 0 < D <= q: sum over box(D+1) of abs(coeff)^2 <= q^-2 sum_j abs(f(j/q))^2 |
| `energy_four` | proved as stated | 0 < D <= q, Small f: the same sum <= 4 |

Also read and sound: `box_eq` (box(D+1) = line D x line D, i.e. abs(k)_inf <= D), `delta_mem`, `tent_bounds`,
`tent_dc`, `tent_end`, `block_pairs`, `split_phase`, `multiplier_bounds`, `multiplier_dc`, `multiplier_edge`.
Count: 25 theorems, 6 definitions (`line`, `delta`, `tent`, `multiplier`, `sampled`, `coeff`), as the assignment.
Rule-5 scan over the five files: no hit (no `sorry`, `axiom`, `native_decide`, `IO`, `macro`, … ).

## 1. Each statement re-derived (point (b), (c), (d), (e))

- **Pair count** (`multiplicity`). For a - a' = n the map p -> min(p) lands in [0, D - abs(n)); inverse
  a -> (a + max(n,0), a + max(-n,0)): difference n, both coordinates < D iff a < D - abs(n), minimum a; injective
  because (min, difference) determine the pair. For abs(n) >= D both sides empty/0 (the natural subtraction is
  exactly right). D = 0: both 0. D = 1: only n = 0, count 1. Exact enumeration D = 0..12, n = -15..15: count,
  bijection and inverse, 0 failures.
- **Line** (`block_pairs`, `block_line`). abs(B)^2 = B·conj(B) = sum_{a,a'} e(ax)conj e(a'x) = sum e((a-a')x) by
  `cross` of C4.74 (e(x)conj e(y) = e(x - y)); grouped by the fibres of delta, which maps [0,D)^2 into [-D, D]
  (`delta_mem`); each fibre contributes (D - abs(n))·e(nx). Dividing by D gives `kernel_line`
  (tent = (D - abs(n))_+/D), and by q with x - j/q gives `complex_weight`.
- **Box** (`split_phase`, `tensor_expand`). e(k1(z1 - u1))e(k2(z2 - u2)) = e(k.z)·conj e(k.u): **positive
  character at z, conjugate at the node** (u = point q j). The two factors 1/q give 1/q^2; the product of two sums
  over line D is the sum over line D x line D = box(D+1) with multiplier = tent(k1)tent(k2).
- **Formula** (`as_poly`). Sum tensor(z,j)f_j over the q^2 nodes, exchange the two finite sums: the coefficient of
  e(k.z) is multiplier(k)·q^-2 sum_j f_j conj e(k.j/q) = coeff(k). Pure algebra on finite sums: every real z
  (outside the unit square and negative coordinates included), every q, D, f; for q = 0 both sides are 0; for
  D = 0 both are 0. **For q < D** it still holds: F is then the same polynomial, but the weights no longer have
  mass one (C4.84: mass 1 + 2/D at x = 0 for q = D - 1), so sup and energy bounds are lost, not the formula.
  Exact: as a Laurent identity in X_nu = e(z_nu) (hence at every real z) for D = 1..4, q in {1, 2, 3, D, D+1,
  2D, 2D+1} (q < D included), five data sets (constant, e(x), e(qx), Gaussian rationals, half-cell complex):
  5,065 coefficient comparisons, 0 failures; and at 30 rational points straight from B·conj(B) (z = (-37/5,
  101/3), (1/2, -1/3), (-2/5, 7/6), (0,0)), 0 failures.
- **`contracts`, `vanishes`**: 0 <= tent <= 1 and tent = 0 at abs(n) >= D. Together with `as_poly`: F has
  coordinate degree <= D - 1 (the box of `poly D` is abs(k)_inf <= D, with zeros on its edge).
- **`dc`, `mean`**: tent(0) = 1 for D > 0, character at 0 is 1, so coeff(0) = q^-2 sum f_j = quadrature; `mean`
  is `mean_poly` of C4.81 (no hypothesis) applied to `as_poly`. D = 0 is rightly excluded (coeff = 0 then).
- **`recovery`**: `recover` of C4.81 with L = D needs 2D < r and k in box(D+1); then divide by r^2 (r > 0).
  **The alias**: at r = 2D the statement is NOT false for this F: a frequency k' = k + r·m with abs(k'_nu) <= D - 1
  and abs(k_nu) <= D forces m = 0 (abs(k_nu) <= D - 1) or no k' at all (k_nu = +-D). Exact, D = 1..4: r = 2D
  holds for every k of the box; r = 2D - 1 fails (8/9, 16/25, 24/49, 32/81 modes), r = 2D - 2 fails. The
  assignment's "a case that fails" holds for a general polynomial of degree D, not for this one. Hypothesis
  stronger than needed: r >= 2D suffices.
- **`column`**: tensor(., j) = poly D a with a(k) = multiplier(k)conj e(k.j/q)/q^2; `exact_mean` gives the grid
  mean a(0) = 1/q^2. Exact (all nodes j): holds for every r >= D, fails for r < D (D = 1..4, q = D and 2D + 1).
  Stronger than needed: r >= D suffices (the weight has degree <= D - 1, so any grid of order > D - 1 is exact).
  No relation between q and D is needed here (true, as printed).
- **`averaged_square`**: `weighted_cs` of C4.81 (weights >= 0 with sum one) with `positive` (no hypothesis) and
  `mass` (0 < D <= q) of C4.85. The hypothesis D <= q is needed: at q = D - 1, f = 1, z = 0 the weights sum to
  (D + 2)/D and abs(F)^2 = ((D+2)/D)^4 > ((D+2)/D)^2 (exact, D = 2..6).
- **`energy`**: with r = 2D + 1, `parseval` of C4.81 (2D < r) gives sum abs(c)^2 = r^-2 sum_u abs(F(u/r))^2;
  `averaged_square` at each output node; exchange; `column` gives r^-2 sum_u tensor(u/r, j) = 1/q^2: the right side
  is q^-2 sum_j abs(f_j)^2. **Equality** holds for data constant on the nodes (energy = abs(c0)^2 = mean square);
  largest ratio seen for non-constant node data 0.625 (D = q = 4, f = e(x): 9/16 + 1/16), 75 cases, all below
  (float values of exact elements, error < 1e-12). **D <= q is needed**: q = D - 1, f = 1: energy
  (sum_{n = 0 mod q} tent(n)^2)^2 = 9/4, 121/81, 81/64, 729/625, 361/324 > 1 for D = 2..6 (exact).
- **Why not Parseval on the input grid**: for q <= 2D - 2 two frequencies of the support differ by q and
  s_q(k) = s_q(k - q); the q-grid does not separate them. The notes' example, exact: q = D = 3, f = e(x):
  s_q = 1 at the six box modes (1,0), (1,+-3), (-2,0), (-2,+-3) (sum of squares 6 against input mean square 1);
  the output coefficients are c(1,0) = 2/3, c(-2,0) = 1/3, all others 0; energy 5/9 <= 1. (A per-class argument
  also works: for D <= q each residue class meets the support of tent at most twice with tent sum
  (2D - q)/D <= 1, so sum of tent^2 per class <= 1; the output-grid route avoids it.)
- **`energy_four`**: abs(f)^2 <= 4 at the q^2 nodes, divided by q^2 (q >= D >= 1). The same bound also follows
  from `sup_bound` of C4.85 and `energy_le` of C4.81 (scaled by 2); `energy` is the stronger statement.
- **Hypotheses stronger than needed**: `recovery` (r >= 2D suffices); `column` (r >= D); 0 < D in
  `averaged_square`, `energy`, `energy_four` (at D = 0 F = 0 and coeff = 0: all three hold trivially). Needed:
  0 < D in `dc`, `mean`, `column`; D <= q in `averaged_square`, `energy`, `energy_four`.

## 2. Point (a): against §3 (the hinge)

| Sentence of §3 | Lean beside it | Same work for the finite F? |
|---|---|---|
| "a polynomial test in z of degree at most 2D and norm at most four" (abs(A)^2) | `as_poly` + `vanishes` (+ `sup_bound` of C4.85) | **Yes, for F**: F = poly D c on all of R^2 (so F is 1-periodic and its translate by h·beta·P'(t) is a polynomial with c(k)e(k.v)), degree <= D - 1, abs(F) <= 2. That A and abs(A)^2 are polynomial tests of degree <= 2D with norm <= 4 is NOT proved here (claimed in 308). |
| (6), with coefficients F^(k) | `as_poly` (the coefficients of the Lean F are exactly c(k); `recovery` on grids, the integral form on paper) | **Yes as bookkeeping**: (6) holds for this F with F^(k) = c(k), and the torus mean of a polynomial is its constant term (C4.81). The identity (6) itself is not here. |
| "Smoothing does not increase any coefficient" (the record: abs(F^(k)) <= abs(f^(k))) | `contracts`: abs(c(k)) <= abs(s_q(k)) | **Narrower / different object**: the comparison is with the sampled coefficient, not with f^(k). abs(c(k)) <= abs(f^(k)) is false in general: f = e(qx) has f^(0) = 0 and c(0) = 1 (the notes' own example; exact). |
| "Use sum abs(F^)^2 <= 4" | `energy_four` | **Yes**, same constant 4, for 1 <= D <= q and abs(f) <= 2; covers the mesh q = (2D+1)b^m of C4.85. |

**Is the sampled bookkeeping a defect for §3?** Not in itself. Once F is the finite node sum, the chain of §3
needs of F only: its polynomial form, its coefficients in (6), a bound for its low coefficients, and the energy
bound; f^(k) never has to appear, provided "the coefficient is bounded by O(abs(k)_inf b^(1-m))" is proved for
s_q(k) directly (parent cancellation of the NODE values, then the corner character node by node). That step is
NOT in this pull request (claimed by 304/306). Remark of mine (paper, not Lean; double-precision check to 6e-16 in
`A/alias_factor.out`): for f constant on the half-open cells of side 1/B with B dividing q (the case of C4.85's
mesh, B = b^m), s_q(k) = f^(k)·rho(k1)rho(k2) with rho(0) = 1, abs(rho(n)) = (pi n/q)/sin(pi n/q) in [1, pi/2] for
0 < abs(n) <= q/2; so on the box (abs(k) <= D < q/2) abs(c(k)) <= (pi^2/4)·abs(f^(k)): the record's sentence holds
for this F up to the factor pi^2/4, and the sampled and integral coefficients differ by a factor tending to one at
low frequencies. This is offered as a remark, not as part of the verdict.

**What §3 still needs and is NOT here**: any bound for an individual coefficient (the low-mode bound
O(abs(k) b^(1-m)) for s_q or c); the parent cancellation of the samples; the translation average A, its square as
a test of degree <= 2D and norm <= 4, the freezing of t and the application of (4); the identity (6); the
high-mode t-integral bound O(b^(-gamma i)); the Taylor step and the end loss; (5); (1); every threshold; the
identification of torusMean with the normalised integral. Conjecture 4 stays OPEN.

## 3. The nine common questions

1. **Proved as stated**: all 25 (above). Error, gap, counterexample: none.
2. **The record's object?** The phase e(k.z) = exp(2 pi i k.z) is the record's and C4.81's; the box is the
   closed abs(k)_inf <= D (`box (D+1)` = line D x line D, `box_eq`); the sign is positive at z, conjugate at the
   node; `sampled` has the normalisation q^-2 (a node mean), matching the torus mean of C4.81. **Not the record's
   F** (C4.85's finite node sum), and the coefficients are of the node values, not f^(k); the constant coefficient
   is the node mean of f, not the integral of f.
3. **Hypotheses** (as printed): none for `multiplicity`, `block_line`, `kernel_line`, `complex_weight`,
   `tensor_expand`, `as_poly`, `contracts`; `vanishes`: D <= abs(k1) or D <= abs(k2); `dc`, `mean`: 0 < D;
   `recovery`: 2D < r, k in box(D+1); `column`: 0 < D, 2D < r; `averaged_square`, `energy`: 0 < D, D <= q;
   `energy_four`: 0 < D, D <= q, Small f (abs(f) <= 2 everywhere). They hold together (e.g. D = q = 1, r = 3).
   The record's choice: D = ceil(b^(m+gamma i)) >= 1 and q = (2D+1)b^m > 2D (C4.84 `compatible`, C4.85
   `product_smoothing`), so 0 < D <= q holds; f = phi - Pi phi is bounded by 2 (written, not in Lean).
4. **Constants re-derived**: the count D - abs(n); 1/D (kernel), 1/q per weight, 1/q^2 per product and per
   column mean; constant one in `contracts` and `energy`; 4 = 2^2 in `energy_four`; r = 2D + 1 in `energy`.
5. **Rules of claim 301** (read with `gh issue view 301`, read only), one by one: (i) the very function of #300
   at arbitrary real points in the C4.81 convention: **met** (`smooth` of C4.85 literally, `poly`, every real z).
   (ii) coefficient formula via sampled coefficients and two Fejér multipliers: **met**. (iii) coordinate degree
   at most D: **met** (box abs(k) <= D; in fact D - 1 by `vanishes`). (iv) constant coefficient preserved: **met**
   (`dc`, `mean`; it is the node mean). (v) coefficient-wise contraction: **met** (with respect to s_q). (vi) total
   squared coefficient norm <= 4 for data bounded by two: **met**. (vii) prior feedback tracked: **met** (the
   "must not be read as" of C4.84/C4.85 on sampled coefficients is answered by naming them). (viii) kill-rule
   coverage in the controls (signed axes and corners, zero mode, D = 1, cutoff modes, nonreal data, q = D and a
   digit-compatible grid (2D+1)·2, off-node evaluation, independent direct smoothing, a sign error, an aliasing
   grid): **met** (read in `check.py`). (ix) exact normalisation, no factor in q or D in the bounds: **met**.
   (x) no loss, no node-aligned restriction, no mismatch with #300: **met**. (xi) parent cancellation, shifts,
   (5), (1) kept separate: **met** (notes lines 56–58).
6. **Contributed controls** (`check.py`, read, not run; double precision): counts reproduced by hand: 4 values of
   D x 3 grids x 4 data = 48 cases; evaluations sum over D of 4·sum_q (q^2 + 3) = 4·(50 + 129 + 250 + 413) = 3,368;
   recovery 12·(9 + 25 + 49 + 81) = 1,968. The sign control: F = (2/3)e(z1) for q = 7, D = 3, f = e(x) (exact:
   the alias class of 1 mod 7 meets abs(n) <= 2 only at 1); the reversed sign is off by (4/3)sin(2 pi/7) = 1.0424
   > 0.9. e(qx) samples as 1 and F = 1 (my section B, exact). q = D = 3: 2/3 and 1/3 (exact). Residual 4e-15:
   not reproduced (replaced by exact checks).
7. **Differences from the recorded text**: different object (finite F, not the convolution; no error);
   "narrower": `contracts` compares with s_q, not f^; the constant term is the node mean; "wider": the formula for
   every q, D, every complex f, every real z; "explicit constant": energy <= node mean square, hence 4 (the record's
   4 by Parseval and sup norm).
8. **The record may state** (one sentence): *In Lean, for every q, D and every complex f, the finite node sum F
   of C4.85 equals, at every real point, the trigonometric polynomial sum_{abs(k)_inf <= D} c(k)e(k.z) with
   c(k) = ((D - abs(k1))_+/D)((D - abs(k2))_+/D)·s_q(k), s_q(k) = q^-2 sum over the q^2 nodes of
   f(j/q)e(-k.j/q) the sampled coefficient of the node values; c(k) = 0 when abs(k1) >= D or abs(k2) >= D,
   abs(c(k)) <= abs(s_q(k)), c(0) = the node mean of f = torusMean F for D >= 1, sampling F on a grid of order
   r > 2D recovers c, and for 1 <= D <= q, sum abs(c(k))^2 <= q^-2 sum abs(f(j/q))^2, hence <= 4 when abs(f) <= 2.*
   **Must not state**: that F^(k) <= f^(k) (false: f = e(qx)), any bound for an individual coefficient, the
   low-mode bound of §3, the translation average, abs(A)^2 as a test, (6), (5), (1), the record's convolution in
   Lean, anything about conjecture 4 beyond "open".
9. **Stop**: nothing.

## 4. Dependence and size (point (f))

Used, with hypotheses: **C4.85** definitions `tensor`, `smooth`, `Small`; theorems `positive` (none) and `mass`
(0 < D <= q), in `averaged_square` only. **C4.84** the definition `Smoothing.weight` (in `complex_weight`); its
`mass_one` only through C4.85's `mass`. **C4.81** definitions `character`, `nodes`, `point`, `poly`,
`quadrature`, `torusMean`; theorems `char_zero`, `mean_poly` (none), `recover` (2L < q, k in box(L+1); at L = D,
q = r), `exact_mean` (2L < q; at L = D, q = r), `parseval` (2L < q; at L = D, q = 2D + 1), `weighted_cs` (weights
>= 0, sum one). **C4.78** the definition `ShellEnergy.box`. **C4.74** `block`, `kernel`, theorem `cross`. **C4.72**
`wave`, `wave_add`. Nothing of C4.73, C4.75 to C4.77, C4.79, C4.80, C4.82, C4.83 beyond the import chain.
Without C4.85's or C4.84's theorems: `averaged_square`, `energy`, `energy_four` fall; the rest stands. Without
C4.81's theorems: `dc`, `mean`, `recovery`, `column`, `averaged_square`, `energy`, `energy_four` fall;
`multiplicity` to `tensor_expand`, `as_poly`, `contracts`, `vanishes` stand.

**Size**: no record parameter occurs; nothing here needs b >= 500,010 or i >= 50,001. The formula statements hold
for every q, D >= 0; `dc`, `mean` from D = 1; `recovery` for r > 2D (true from r = 2D); `column` for D >= 1,
r > 2D (true from r = D); `energy`, `energy_four` for 1 <= D <= q (D <= q necessary). `energy_four` is below the
trivial bound 4·#(nonzero modes) = 4(2D-1)^2 from D = 2 (at D = 1 only c(0) survives and 4 is trivial).

## 5. Compile report (`compile-2026-12-31b/REPORT.md`, present when my reading was done)

Looked for once after my reading: present. Its section on 302 (exit 0, 0 warnings for the five modules; 25
theorems; the three standard axioms; `logs/Check302.log` ends `rc 0`, 25 axiom lines, all standard) and the
printouts of `multiplicity`, `block_line`, `kernel_line`, `complex_weight`, `dc`, `recovery`, `column`,
`averaged_square`, `tent`, `multiplier`, `sampled`, `coeff`, `tensor_expand`, `as_poly`, `contracts`, `vanishes`,
`mean`, `energy`, `energy_four` agree with my reading of the sources in every hypothesis, index range, natural
subtraction and normalisation. One addition to its account: 0 < D in `averaged_square`, `energy`, `energy_four`
is not needed (§1).

## 6. Own conduct

Nothing written outside `contrib-checks/pr302/A/` and this report. No contributed script run. One foreground run
on the M4 (busy count 0, then 1 before the second run), in its folder only, nothing left running there or on
ivory; no error file left. The B folder and the other pull requests' check folders were not read. No action
was declined.
