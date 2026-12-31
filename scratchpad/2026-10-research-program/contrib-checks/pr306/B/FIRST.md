# PR 306, referee B: FIRST.md (written before reading the contributed proofs and the compile report)

Sources read so far: the brief, the assignments (2026-12-31b and the parts in force), C4.37 = TRANSFER.md §§1-4,
the entries C4.85 (and the printouts of C4.80, C4.81, C4.84, C4.85 in the earlier compile reports), issue 305.
Of 302/304 only the definitions and statements quoted in the assignment.

## 1. What the first paragraph of §3 states

G(t): any complex test, |G| ≤ 1, depending only on the first r digits of t², t³ (r = i − m). φ: a function on the
torus [0,1)² (it is evaluated at z(t) = R_*P(t) mod 1), |φ| ≤ 1, constant on the half-open squares
Q_v = [v₁/B, (v₁+1)/B) × [v₂/B, (v₂+1)/B), B = b^m, v ∈ {0..B−1}². Parent squares: side b^(1−m), i.e. P = b^(m−1)
parents per axis, the parent of v is u = ⌊v/b⌋ (componentwise), its children v = b·u + a, a ∈ {0..b−1}².
Πφ(z) = area average of φ over the parent containing z = P²·∫_parent φ. f = φ − Πφ. Claim (5):
|E_t G(t) f(z(t))| ≪ b^(−γi/2), the constant depending on c, γ only, for b large (the record's "b sufficiently
large"), uniformly in ξ, N, G, φ.

Conventions to keep: half-open squares (the lower and left edges belong to the square); the parent of a point is
(⌊Pz₁⌋, ⌊Pz₂⌋); "mean zero on each parent" (fifth paragraph) = ∫_parent f = 0, an integral statement.

## 2. What must hold (derived from the definitions; each tested below)

(i) Address. For z ∈ [0,1)²: fine address v = ⌊Bz⌋ ∈ {0..B−1}², parent address ⌊Pz⌋ = ⌊⌊Bz⌋/b⌋ (floor of a
floor, B = Pb). Outside [0,1)² negative floors arise; a natural-number cast would map them to 0 (only matters if f
is evaluated outside; the record's z(t) is reduced mod 1, so never).
(ii) Area average = corner mean. φ constant on each half-open child, each child of area B^(−2), the parent of area
P^(−2): P²·Σ_a B^(−2)·φ(corner_a) = b^(−2)Σ_a φ(corner_a), corner_a = (b·u + a)/B (the lower corner lies IN its
half-open child). TRUE for every φ of §3. The upper corner lies in a neighbour (mutant: differs); the centre lies
in the child (same function). The identity is needed only to say the Lean f equals the record's f; no estimate on
samples needs it.
(iii) |f| ≤ |φ| + |Πφ| ≤ 2, equality possible only at points where φ = −Πφ with |·| = 1 (e.g. b = 2? no: |Πφ| = 1
forces all children equal, then f = 0; so sup |f| < 2 strictly for b ≥ 2: the bound 2 has room, actual
sup ≤ 2 − 2/b² ... to be measured). f is constant on the same fine squares (Flat B).
(iv) Mesh q = B·r. Node j/q, j ∈ {0..q−1}²: ⌊B·j/q⌋ = ⌊j/r⌋, so node j = r·(b·u + a) + s (s ∈ {0..r−1}²) lies in
child a of parent u; each child gets exactly r² nodes. Parent sum: Σ_{a,s}(v_a − M_u) = r²(Σ_a v_a − b²M_u) = 0.
So the sum over the (br)² nodes of every parent vanishes: this is `Centered P (b·r) f` (mesh P·(b·r)).
(v) Unaligned mesh q, B ∤ q: the count of nodes of axis-cell a is ⌈(a+1)q/B⌉ − ⌈aq/B⌉, not constant; the parent
sum Σ_a n_a(v_a − M) ≠ 0 in general. Notes' case b = 2, P = 1, φ = 1 on x < 1/2, −1 else, q = 3: mean 1/3.
A mesh that is a multiple of P but not of B also fails. Excluded only by the form of the mesh (q = P·b·r).
(vi) Variance (complex): Σ_a |v_a − M|² = Σ_a |v_a|² − b²|M|² (cross terms −2Re(conj M·Σv_a) = −2b²|M|²). Mesh
mean square of f = B^(−2) Σ_cells |f|² = P^(−2) Σ_u (b^(−2)Σ_a|v_a|² − |M_u|²) ≤ 1, equality iff |φ| = 1 on every
cell AND M_u = 0 on every parent. Must not lose a factor of the mesh (each cell has the same r² nodes).
(vii) Smoothed coefficients (302: coeff = tent(k₁)tent(k₂)·s_q(k), s_q(k) = q^(−2)Σ_nodes f·conj e(k·node)):
s_q(0) = mesh mean of f = Σ over parents of zero = 0, so coeff(0,0) = 0 (needs only the aligned mesh; tent(0) = 1
for D ≥ 1). Total Σ_{|k|∞≤D}|coeff|² ≤ mesh mean square ≤ 1 (302 `energy`, 0 < D ≤ q). Low sum
Σ_{|k|∞≤T}|coeff|² ≤ (4πT/P)²·input (304 `low_energy`, Centered, D ≤ P·L) ≤ 16π²T²/P²; T = ⌊b^(m/3)⌋,
P = b^(m−1): ≤ 16π²·b^(2m/3 − 2m + 2) = 16π²·b^(2 − 4m/3). The individual bound: subtracting the corner character
gives |s_q(k)| ≤ mean|f|·sup|e(k·(x − x_u)) − 1| ≤ 2π|k|₁/P·mean|f|; summing the squares of individual bounds over
the ~4T² low modes gives only b^(2−2m/3) (the record's total), Bessel on the parent grid saves the mode count.
CANNOT be bounded: the record's f̂(k) (integral coefficients) by these: s_q(k) is an aliased sum, a different
number; nothing for |k|∞ > T beyond the total; the low bound has no content unless 16π²b^(2−4m/3) < 1 (m ≥ 3 for
large b, m ≥ ... for b = 2).
(viii) split_gap: γi ≥ 100 (i ≥ ⌈100/γ⌉), c > 100γ so ci > 100γi ≥ 10⁴, m = ⌊ci⌋ ≥ 1, m > ci − 1 > 100γi − 1,
2 − 4m/3 < 10/3 − (400/3)γi ≤ −10γi iff (370/3)γi ≥ 10/3, true with huge room (best from the hypotheses:
about −(400/3)γi + 10/3, i.e. ≈ −133γi).
(ix) Against §3: for the FINITE F = poly D coeff, the coefficients F̂ in (6) are exactly `coeff` (F is a
trigonometric polynomial), so a low bound on `coeff` is a bound on the F̂(k) that (6) uses, provided the
Riemann-sum mean is identified with the integral (on paper). §3 needs of the low modes, after (6): total low
contribution ≪ b^(−γi) (so √ ≪ b^(−γi/2)); b^(−10γi) is ample.

## 3. What a finite statement must contain to do the same work, and where it could fall short

- f must be built from φ with |φ| ≤ 1, Flat(b^m), and Πφ the parent mean; the mesh must be exactly
  q = (2D+1)·b^m = b^(m−1)·((2D+1)·b) with Centered at P = b^(m−1), L = (2D+1)b (not only global mean zero).
- Expect shortfalls at: the floor/address cast (natural floor of P·z) at points on the unit square's edges;
  Flat stated only on [0,1)² while corners or nodes are evaluated (all nodes j/q with j < q lie in [0,1)²: fine);
  the case m = 0 (P = b^(0−1) = 1 in naturals, P·b ≠ b^m); D = 0 (tent and division by zero); equality "Lean f
  = record f" is on paper only; G is any multiplier (wider than the record); `prepared_test` is NOT (5): it has no
  translation, no Taylor step, no (6), no high modes, and its low sum is over the sampled-coefficient F of C4.85.
