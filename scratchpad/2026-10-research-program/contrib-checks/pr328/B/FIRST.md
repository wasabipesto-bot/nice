# pr328, referee B: FIRST (written 2027-01-01 before reading any proof of the contribution)

Read so far: TRANSFER.md §1, §2 (display (2), (4)) and §3 whole; EXPERIMENTS C4.37, C4.89, C4.90; the Lean sources
of `frozen` (TSFrozen), `power_change`, `diagonal_change` (STLocal), `scaled_cost`, `total_cost` (STScale),
`on_sample`, `bounded_test`, `reduction` (STRecord), with `weight`, `start` (far-intervals), `target`
(polynomial-tests), `Scale`, `width`, `cutoff`, `cells`, `level` (finite-saving), `window`, `sample`
(near-vertex), the printouts in compile-2026-12-31c; of 328 only the statement lines (no proof bodies).

## 1. What the record does between "Apply (4)" and (6) (TRANSFER.md §3, fourth paragraph)

Objects: I = [1/2, 3/4), sample t_j = (j + ξ)/N ∈ I, n = #sample; partition of I into M half-open cells J_s of
length w (Lean: M = ⌈b^(m+3γi)/4⌉, w = 1/(4M), so Mw = 1/4 exactly); Pr(J_s) = n_s/n with n_s the sample count in
J_s; E(t) := Σ_k |a_k|²|p_k(t)|² (the spatial mean of |A(t, ·)|², C4.89 `grid_mean`/`torus_mean`).
Steps: (a) freeze: replace A(t_j, z(t_j)) by A(τ_s, z(t_j)) for t_j ∈ J_s, cost O(DHβw) per point by the gradient
bound; (b) apply (4) to the family |A(τ_s, ·)|²/4: E_j|A(τ_s(j), z_j)|² ≈ Σ_s Pr(J_s)·E(τ_s), error 4·b^(−5γi)
(this is `frozen`, with any τ_s); (c) unfreeze: E(τ_s) → w^(−1)∫_(J_s) E(t) dt, cost sup over J_s of
|E(t) − E(τ_s)| = O(DHβw); (d) replace Pr(J_s) by w/|I| = 4w: cost Σ_s|Pr(J_s) − 4w|·sup|E| = O(1/(Nw));
(e) Σ_s 4w·w^(−1)∫_(J_s) E = 4∫_I E(t) dt = (1/|I|)∫_I E, which is (6)'s right side after exchanging Σ_k and ∫
(finite sum of continuous functions). Normalisation: (1/|I|) = 4; F̂(k) = a_k; p_k(t) = H^(−1)Σ_(h<H) e(hβk·P′(t)),
k·P′(t) = 2k₁t + 3k₂t². (c) and (d) may be done in either order.

What must be shown, finitely: |E_j|A(t_j, z_j)|² − 4∫_I E| ≤ [freeze] + [frozen] + [weights] + [unfreeze], each
explicit; a Lean statement must (i) use in `frozen` the SAME M, w, N, ξ, R = level, D = cutoff and τ_s tied to the
cell of each point; (ii) bound |E| (E ≤ Σ|a_k|² = spatial mean of |F|² ≤ 4 from |F| ≤ 2); (iii) define the integral
(measure, interval, factor 4) and prove integrability/continuity of E and of each |p_k|².

## 2. My count bound (derived)

x_s := N(1/2 + sw) − ξ; the sample in J_s is {j : ⌈x_s⌉ ≤ j < ⌈x_(s+1)⌉} (t_j ∈ J_s ⇔ x_s ≤ j < x_(s+1)), so
n_s = ⌈x_(s+1)⌉ − ⌈x_s⌉ with x_(s+1) − x_s = Nw: two roundings, |n_s − Nw| < 1 (strict; n_s ∈ {⌊Nw⌋, ⌈Nw⌉}), for
every s (also s ≥ M, and whether N is integral or not, for every real shift ξ; a boundary hit x_s ∈ ℤ puts that
point in J_s, consistently with half-open cells). Likewise n = ⌈x_M⌉ − ⌈x_0⌉, |n − N/4| < 1 (the first and the
last cell telescope, nothing is lost at the ends since Mw = 1/4). Then
  n_s − 4wn = (n_s − Nw) − 4w(n − N/4), so |n_s − 4wn| < 1 + 4w ≤ 2 (4w = 1/M ≤ 1),
  n > N/4 − 1 ≥ N/8 as soon as N ≥ 8, which follows from Nw ≥ 2 and w ≤ 1/4;
  hence |Pr(J_s) − 4w| < (1 + 4w)/n ≤ 16/N; Σ_(s<M) ≤ 16M/N = 4/(Nw) (using 4Mw = 1); sharper: (M + 1)/n.
A weighted sum Σ_s (Pr(J_s) − 4w)·v_s with |v_s| ≤ V costs ≤ 4V/(Nw); with V = 4 (|E| ≤ 4): 16/(Nw).
Needed hypotheses: N > 0, w > 0, Mw = 1/4, Nw ≥ 2 (the fields of `Grid`; R plays no role here). At the record's
parameters Grid comes from `record_grid` (C4.81), i.e. from N ≥ b^((1−c+6γ)d) and the scales.
Few points per cell: Nw ≥ 2 gives n_s ≥ ⌊Nw⌋ ≥ 2; if Nw < 2 were allowed, a cell may be empty (no harm to the
count bound itself, but N ≥ 8 could fail: N = 4, w = 1/4, M = 1 gives n ≥ 0 only).

## 3. My quadrature bound (derived)

For f continuous on [1/2, 3/4] with |f(t) − f(u)| ≤ B whenever t, u ∈ [0, 1], |t − u| ≤ w/2, and centres
c_s = 1/2 + (s + 1/2)w: every t ∈ [1/2 + sw, 1/2 + (s+1)w] has |t − c_s| ≤ w/2 and both lie in [1/2, 3/4] ⊂ [0, 1],
so |∫_(J_s) f − w f(c_s)| ≤ wB, summed over M cells ≤ MwB = B/4, times 4: |Σ_s 4w f(c_s) − 4∫_I f| ≤ B.
With the left endpoint in place of the centre, the distance is up to w and B must be the modulus at w.
The modulus of C4.90: B(r) = cost(D, H, β, r) = 256πDH|β|r (from `power_change` / `diagonal_change`, both need
0 < H, Small, Regular, t, u ∈ [0, 1]). Freezing at the centres: the sample point t_j ∈ [start, start + w) is within
w/2 of c_s: cost B(w/2); unfreezing: B(w/2). Together B(w/2) + B(w/2) = B(w) (B linear). C4.90 (left endpoints,
no unfreezing) paid 2B(w).

## 4. Total and constant (derived)

|E_j|A|² − 4∫_I E| ≤ B(w) + 4Y^(−5) + 16/(Nw), Y = b^(γi). With C4.90's `scaled_cost` (Scale X Y R D M,
H|β| ≤ Y^(−1)): B(w) ≤ 512πY^(−3). Counts: 16/(Nw) = 64M/N, M ≤ XY³/4 + 1 ≤ XY³/2, N ≥ R ≥ X³Y^36 (Scale and
R ≤ N: N ≥ b^((1−c+6γ)d) ≥ b^((1−c)i + 6γi) > b^(i − ⌊ci⌋) = R since 6γi ≥ 600 > 1), so 64M/N ≤ 32/(X²Y^28) ≤ Y^(−5).
Then 4Y^(−5) + Y^(−5) = 5Y^(−5) ≤ Y^(−3) iff Y² ≥ 5 (Y ≥ 16 from `Scale`). Total (512π + 1)·Y^(−3)
≈ 1609.4954·Y^(−3) (exact rational bounds in `constant.out`). Against C4.90's (1024π + 4): halved freezing cost
(centre), the unfreezing costing the other half, and 4Y^(−5) absorbed with the counts into one Y^(−3) rather than
bounded by 4Y^(−3).

## 5. Degenerate cases

H = 1 or β = 0: p_k ≡ 1, A = F, E ≡ Σ|a_k|², B = 0 for β = 0; the statement becomes |E_j|F(z_j)|² − Σ|a_k|²| ≤
4Y^(−5) + 16/(Nw), true via `frozen` alone (the weights enter only through constants, Σ_s 4w = 1). H = 0 is
excluded (0 < H); Lean's A would be 0. A cell with very few points: excluded by Nw ≥ 2 in Grid. An empty sample:
impossible under Grid (n > N/4 − 1 ≥ 1).

## 6. Where I expect weakness

(i) `cell_error` stated for every j ∈ ℕ (fine by §2, but check); (ii) whether `time_mean` feeds `frozen` with
τ = center and the same M = cells, w = width(cells), R = level as the observed side; (iii) the tag of a sample point
in `observed` is `cell w t` (natural floor): points on a cell's left boundary go to that cell (centre distance
exactly w/2 at the left end, < w/2 at the right end); (iv) the integral: `uniform f` = 4∫ over Ico(1/2, 3/4) with
Lebesgue measure; `adjacent` needs continuity (interval integrals agree with the set integral); (v) `exchange`
needs integrability of each |p_k|² (continuous); (vi) `absorb` needs R ≤ N: is it derived, at the record's
parameters, from N ≥ b^((1−c+6γ)d) (it does not need d ≤ b/10); (vii) mutants: equal weights 1/M in place of 4w
(4w = 1/M: IDENTICAL, so "equal weights" can only differ from the ACTUAL weights n_s/n, not from 4w: a mutant to
construct with care); factor four dropped (must fail by a factor ~4 against S); left endpoint (constant becomes
1024π + 1 in my bookkeeping, the statement with 512π + 1 may still hold numerically: room, not a pass); Nw just below
2 (Grid fails; does any conclusion fail? N ≥ 8 may fail); H|β| just above b^(−γi) (scaled_cost's hypothesis fails;
at the record's sizes untestable, test on the finite `combined`).
