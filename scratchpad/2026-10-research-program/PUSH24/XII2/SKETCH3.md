# XII-2 round 3: g = 3 (τ = ±9) and the g = 4 digits outside F(m) (written 2026-12-12 08:15 UTC, before the work)

## Families (exact)

**(i) G3(m).** Requires 3 ∥ m (since gcd(x², m) = 3 needs 3 | m and 9 ∤ m). Put M = m/3 (3 ∤ M).
G3(m) = {x = 3r : 0 < r < M, 3r³ ≡ t (mod M), t = ±1}.
- Then x³ = P·m + 9t with P = 3P′, P′ = (3r³ − t)/M, and gcd(x², m) = 3. This is "g = 3, τ = ±9".
- The condition 3 | P is automatic, the analogue of 4 | P.
- Unlike F(m), the digits need not be even, so Lemma 5 is unavailable unless both digits are even.

**(ii) G4′(m).** Requires 4 | m; put M = m/4.
G4′(m) = {x = 2r : gcd(x², m) = 4, x³ ≡ τ (mod m) with τ ∈ {±8, ±16, ±24, ±32}, x ∉ F(m)}.
This covers τ = ±24, ±32, and τ = ±8, ±16 with 4 ∤ P, where P = (x³ − τ)/m.

## What plays which role

- **Normal form.** F(k) ≡ τC(k,2) + Pk + (P + τk)/m + τ/m² (mod m), from Lemma N's derivation with general τ.
  - For G3: F ≡ 3q(k) + W(k), with q(k) = 3t·C(k,2) + P′k and W(k) = (P′ + 3tk)/M + t/M².
  - The cube digit is ≡ 3q + ⌊W + Y⌋ (mod m), and W moves by 3t/M per step (for F(m): 2t/M).
- **Walls (G3).** Here q(k₁) − q(k₂) = e·(3t(S − 1) + 2P′)/2 with S = k₁ + k₂ and e = k₁ − k₂. So the wall
  equation is X := 3t(S − 1) + 2P′ ≡ 0 (mod M/D), with a parity refinement: odd S needs X ≡ 0 (mod 2M/D).
  - M odd: walls are one class mod M, so runs ≤ M/2 + O(√M) = m/6 + O(√m).
  - M even: the D = 1 walls are one class mod 2M, so runs ≤ M + O(√M). D = 2 and 2^e walls should help.
  - **Expectation:** walls alone allow runs up to m/6, and u + v = m/5 is not contradicted. Walls give a
    Theorem-M-type exceptional set only through small odd factors (runs ≤ M/(2d)). The measured runs reach 0.13m,
    so some G3 bases must survive the walls.
- **Lattice / ring.** For F(m) the square slopes are r_x², r_a r_c with r³ ≡ ±1, i.e. cube roots of unity: the ring
  is ℤ[ω], and Lemma Cov gives covering error ≈ 1/√P. For G3, r = r₀·(cube root of 1) with 3r₀³ ≡ t, so the slopes
  are 9r₀²·(Eisenstein units/integers). The ratio of two slopes is Eisenstein, but the slopes themselves carry the
  factor λ = 9r₀² ≡ 3t/r₀, a "cube root of 1/3".
  - The natural ring is ℤ[ω, ∛3] (degree 6), not ℤ[ω].
  - Cov3's plane for two segments has normal (α, β, γ/λ) with γ/λ not small, so **the plane covering does not
    transfer** as stated. The (j, k) relation is still Eisenstein, but the Z coordinate (needed for the floor
    condition) is λ·(Eisenstein)·j.
  - Expected substitute: a 2-dimensional lattice {(j, z) : r₀z ≡ (unit)·j} whose shortest vector is
    ≥ (M/4)^(1/3), because a small relation forces M | 3j³ − t z³. That gives covering error ≈ M^(−1/3): effective
    but weak.
- **What should transfer unchanged.** Lemma Sq (square segments as lifted APs; it never used the family). The
  collision criterion. Lemma P / S / C, with constants 2 → 3, λ(e) = 3eb/(Mm). Lemma T: the second difference along
  a wall chain is again quadratic with leading coefficient 3t/(2M)·…, to be recomputed. The box bound (Gauss sums,
  M with an odd prime factor) in a modified form.
- **What will not transfer.** Lemma 5 (only 2-adic, digits even). The Eisenstein plane covering. The m − 2 special
  role (the analogue x with 3r³ ≡ ±1 and r ≡ const would be r = r₀ itself, not a "rational offset" unless 3 is a
  cube times something).

For **G4′** the normal form depends on P mod 4 and τ/8:
- If P ≡ 2 (mod 4), the cube digit is 4q + 2k + …: classes alternate with k, so the reflection-wall pairs need
  e even.
- For τ = ±24, the slope of W is 6/M per step.

I expect the wall lemma with "e even" to give runs ≤ M/2 + O(√M), and the cross-end part to need the same Eisenstein
machinery as M2 only where the cube roots are ℤ[ω]-related (τ = ±8, ±16, ±24 = 8·(±1, ±2, ±3): r³ ≡ ±1, ±2, ±3 mod …;
only ±1 gives roots of unity).

## Plan and kill criteria

1. **KILLTEST3 first.** Exact enumeration from the definitions (brute-force family, J and K from `xlib`): every base
   with 3 ∥ m up to b = 60,000 for G3; every base with 4 | m up to 30,000 for G4′ (further if time allows). Count
   end-passing ordered pairs and words, the shape of m, digit-sum survivors, any nice word. Also the mixed pairs
   (G3 or G4′ with F(m)).
   **Kill criterion (per family):** an end-passing word that passes the digit sum and escapes every adapted lemma
   kills the plan for that family. A nice word refutes the conjecture.
2. **Proofs.** Adapt in order: the wall lemma (effective run bounds); a Theorem-M-type exceptional set; then
   cross-end collisions. **Stop criterion:** if the cross-end step needs a covering estimate that is not available
   for the ring ℤ[ω, ∛3] (or the ring of G4′), say so exactly. The result is then "closed outside an explicit set,
   stops at lemma X because Y".
