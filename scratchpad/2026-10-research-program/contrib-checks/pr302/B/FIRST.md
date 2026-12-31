# PR 302 (smoother-spectrum), referee B: before reading the contributed argument

Written 2026-12-31 from TRANSFER.md §§1 to 4, the entry C4.37, the assignment's statement list and the
definition of the smoother of C4.85 only.

## 1. What §3 uses of F as a polynomial (quantifiers, constants)

Setting: T ≤ i ≤ d, m = ⌊ci⌋, D = ⌈b^(m+γi)⌉, "b sufficiently large", constants depending on c, γ only.
F = f * (F_D ⊗ F_D), F_D(x) = D^(-1)|Σ_{a<D} e(ax)|² (the §2.2 normalisation), f = φ − Πφ, |f| ≤ 2.
- (S1) "‖F‖∞ ≤ 2" (C4.85 has the finite form).
- (S2) "|A(t,·)|² is a polynomial test in z of degree at most 2D and norm at most four": needs F to be a
  trigonometric polynomial with frequencies in |k|∞ ≤ D (then A too, and |A|² in |k|∞ ≤ 2D), for every t.
- (S3) display (6): ∫|A(t,z)|²dz = Σ_k |F̂(k)|²·|H^(-1)Σ_h e(hβ k·P′(t))|²: needs the coefficients F̂(k) of F
  as a polynomial and orthogonality of characters; no constant.
- (S4) "At |k|∞ ≤ b^(m/3), |F̂(k)| ≪ |k|∞ b^(1−m)": absolute constant, all such k, uniform in b, i, φ.
- (S5) "Smoothing does not increase any coefficient": |F̂(k)| ≤ |f̂(k)| for every k (f̂ = integral coefficient).
- (S6) "Σ|F̂|² ≤ 4": from S5, Parseval for f and |f| ≤ 2. No constant hidden.
A Lean statement about the FINITE F of C4.85 must, to do the same work: give F = Σ_{|k|∞≤D} a(k)e(k·z) at every
real z with explicit a (S2, S3); bound Σ|a|² by 4 for |f| ≤ 2 (S6); and give the bookkeeping on which a bound of
type S4 can be proved (S4 itself and S5 in the record's form are NOT what such a statement gives: see §5).

## 2. My derivation of the Fourier form of the finite F

|B_D(x)|² = Σ_{a,a'<D} e((a−a')x) = Σ_{|n|<D} (D−|n|) e(nx) (the terms |n| = D vanish).
w_j(x) = |B_D(x − j/q)|²/(Dq) = q^(-1) Σ_{|n|<D} τ(n) e(nx) e(−nj/q), τ(n) = (D−|n|)/D for |n| < D, 0 beyond.
F(z) = Σ_{|n|∞<D} τ(n₁)τ(n₂) s_q(n) e(n·z), s_q(n) = q^(-2) Σ_{j ∈ {0..q-1}²} f(j/q) · conj e(n·j/q).
Sign: positive character at z, conjugate at the node. Normalisation 1/q². Every real z (no periodicity used;
outside the unit square and negative coordinates included). Every q ≥ 1, D ≥ 1, no relation between them;
for q < D, s_q is q-periodic so several n of the box carry the same sampled value: still exact.
Degenerate: D = 1: τ = δ₀, F ≡ s_q(0) = the node mean (constant). Lean's x/0 = 0: D = 0 gives weight 0 and
τ ≡ 0, both sides 0; q = 0: no nodes, s_0 = 0, both sides 0. Input e(qx): its samples are all 1, so s_q(0) = 1
while its integral constant coefficient is 0; F = that of the constant 1 (for q ≥ D, F ≡ 1).

## 3. Coefficients and recovery on a second grid; mean

Mean over the r-grid of e(n·z) is 1 iff r | n₁ and r | n₂. a(n) ≠ 0 only for |n|∞ ≤ D − 1; for k with
|k|∞ ≤ D, |n_i − k_i| ≤ 2D − 1. So s_r(F)(k) = a(k) for r ≥ 2D on the whole box |k|∞ ≤ D: **I expect r = 2D to
hold (room against the hypothesis r > 2D)**; r = 2D − 1 holds for |k|∞ ≤ D − 1 and fails at an edge k = (±D, ·)
(it picks up a(∓(D−1), ·) = s_q/D-multiples); r ≤ 2D − 2 fails inside. D = 1, r = 1: s_1(F)(k) = s_q(0) ≠ 0 =
a(k) for k ≠ 0. Mean: torusMean F = a(0) = s_q(0) = quadrature mean of f, for D ≥ 1 (D = 0: 0, fails).

## 4. My bound for Σ|a|² (energy)

Group n in the box by residue ρ mod q: Σ_n |a(n)|² = Σ_ρ |s_q(ρ)|² M(ρ), M(ρ) = m(ρ₁)m(ρ₂),
m(ρ) = Σ_{|n|<D, n≡ρ (q)} τ(n)². For q ≥ D a residue has at most two representatives n, n − q, with
τ(n) + τ(n−q) = (2D − q)/D ≤ 1, so m(ρ) ≤ 1, hence Σ|a|² ≤ Σ_ρ |s_q(ρ)|² = q^(-2)Σ_j |f_j|² (Parseval of the
DFT on the q-grid). **Hypothesis: q ≥ D ≥ 1; constant 1; equality for constant data.** Without q ≥ D it fails:
f ≡ 1, q = D − 1 (D ≥ 2): m(0) = 1 + 2/D², energy (1 + 2/D²)² > 1. Aliasing for D ≤ q < 2D − 1: the input grid
Parseval alone bounds Σ_ρ|s_q|², but the box contains up to two representatives per residue per axis, so
Σ_box |s_q|² (no multiplier) can be up to 9 times the input mean square at q = D (constant data, k ∈ {−D,0,D}²);
the multiplier is what saves the bound. Largest ratio for mean-zero data: max_{ρ≠0} M(ρ), = ((D−1)² + 1)/D² at
q = D (ρ = (1,0)), = (1 − 1/D)² for q ≥ D + 1; for general non-constant data the supremum is 1, not attained.
Check: q = D = 3, f = e(x): s(1,0) = s(−2,0) = 1, a = 2/3 and 1/3, energy 5/9.
Second route (the assignment's): Parseval for F on a grid r ≥ 2D − 1, |F(z)|² ≤ Σ_j W_j(z)|f_j|² (weights ≥ 0,
sum one: needs D ≤ q, mass one of C4.84), mean over the r-grid of one node's weight = 1/q² (needs r ≥ D).
Energy_four: |f| ≤ 2 on the nodes gives ≤ 4; with bound 3 only 9.

## 5. Against §3, expected

S2, S3, S6: the same work for the finite F, with a = τ⊗τ·s_q instead of τ⊗τ·f̂. S5 does NOT transfer as stated:
for f = e(qx) on the nodes, a(0) = 1 > f̂(0) = 0. What transfers is |a| ≤ |s_q| (contraction against the
sampled coefficients). So S4 must be proved for s_q (cancellation of the SAMPLES on each parent), not for f̂ —
for the record's piecewise-constant f on an aligned mesh these sample sums are exact parent averages
(306's subject). Different bookkeeping, not by itself a defect, as long as every later bound is stated for
s_q. NOT expected here: any individual-coefficient bound (S4), the translation average, (6), (5).

## 6. Where I expect weakness

The hypothesis set of `energy` (0 < D ≤ q) is necessary in the q-direction; `recovery`'s r > 2D stronger than
needed (r ≥ 2D); `mean` needs D > 0; `as_poly` should need nothing. Box conventions (box (D+1) = |k|∞ ≤ D) and
natural subtraction in `tent` are where a printed statement may differ from the notes.
