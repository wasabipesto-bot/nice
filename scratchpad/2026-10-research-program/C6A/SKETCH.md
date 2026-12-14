# C6A sketch: the root, the lemmas, and the kill tests (rules fixed before the kill runs)

Written 2026-12-14 16:03 UTC, before `kill1.py` / `killtests.py` were run at k = 18, 21, 26, 27 and before any
computation at k = 33. Earlier runs (exploration, not kill tests): `kill1.py` at k = 11, 13, 14, 15, 17 (all
identities exact) and `scan.py` 20…31 with the provisional windows 8/10 (`scan_20_33.out`).

## The root n_k

b = 2ᵏ, p = b − 1, L = ⌊(b+3)/5⌋, k ≥ 9, 4 ∤ k.

1. (μ, γ) = (5, 9) for odd k, (15, 3) for even k. 𝒥(k) = {j ∈ [1, k) : 5 | p − γ2^{k−j}} (one residue class mod 4).
2. For j ∈ 𝒥(k): m = μ2ʲ, F = (p − γ2^{k−j})/5, s = ⌊F/m⌋ (need s ≥ 2), E = sm, V = F − E ∈ [0, m).
   J = 1 (even k); J ∈ {1, 2} with Jp ≡ m (mod 3) (odd k). D* = (Jp − m)/3.
3. δ_min = max(6V − 66, −30); v₀ = least integer with 12v₀ − p − s − 6V ≥ δ_min, raised to a multiple of 3 for
   even k; δ = 12v₀ − p − s − 6V; v₂ = v₀ − V.
4. h, z ∈ [0, p): 3h ≡ v₀, 3z ≡ −(v₂ + m) (mod p) (even k: h = v₀/3, z = (p − v₂ − m)/3);
   κ₀ = (3h − v₀)/p, κ₂ = (v₂ + m + 3z)/p, β = m(m−1)/2.
5. Phases a = nint(αp/360), c = nint(γ′p/360) (even k: raised by < 3 so that a ≡ κ₀, c ≡ 1 − s − κ₂ mod 3).
6. T₀ = (a − κ₀ − 3h²)/3, T_s = (1 − s − κ₂ − mv₂ − β − c + 3z²)/3, and for 1 ≤ ι ≤ s − 1
   T_ι = (−2 − mv₀ − β − J − 6hD* − 3(ι − 1)D*²)/3, all in ℤ/p (even k: exact division of the least residue).
7. H = (h, D*, …, D*, z), c* = ⌊b^t⌋ with t = 1/5, 3/5, 2/5 for k ≡ 1, 2, 3 (mod 4), and
   **n = c*p²b^{L−3} + (b^E − 1)/p + Σ_{i=0}^{s} (H_i + pT_i) b^{E−im}.**

**Canonical member:** j = the element of 𝒥(k) with b/216 ≤ m³ < 512b/27 (exists and is unique: consecutive
elements of 𝒥(k) differ by a factor 16 in m), (α, γ′) = (16, 28) (i.e. a ≈ 8p/180, c ≈ 14p/180).

**Selection (the algorithm):** n_k = the member of 𝓕_k = {j ∈ 𝒥(k) with s ≥ 2} × {(α, γ′) : 0 ≤ α < 60,
0 ≤ γ′ < 30} ∪ {canonical} maximising the proved count G (below), ties to the smallest (j, α, γ′). G is
computable in poly(b) bit operations and G ≤ D, so D(n_k) ≥ G(n_k) ≥ G(canonical). For k where the canonical
member already has G ≥ 3b/4 only the canonical member is evaluated (that is enough for the bound).

## The proved count G

Windows: w₂ = 6 (square), w₃ = 9 (cube). Used rows: every row r of a block except the rows within w of a site
(grid, and the head cross-term sites at offsets ρ = (L − 3 − E) mod m, 2ρ mod m; uniform over blocks), and in the
lower square half the (at most three) positions whose base-p digit X₁ is 0. G = |S ∪ C| with S, C the sets of
square and cube digit values given by the formulas of Lemma 2 on used positions. `union.py` computes it from the
column structure; `gap_union_slow` position by position.

## Lemmas (planned order) and their kill tests

| # | lemma | kill test (exact data) |
|---|---|---|
| 1 | arithmetic: mF ≡ −9 (odd) / mF/3 ≡ −3 (even), V ∈ [0, m), 3 \| m, F, V (even k), J, v₂ > 0, n ∈ I_b | asserted in `setup`; I_b by big integers |
| 2 | digit formula: on used positions the cube digit is g_θ((w_{a,0} + φ_a(r) + λ_a i) mod p), the square digit X₁ + carry | K2: equality with real digits on every used position |
| 3 | reset: W_{a,i} = U_a + p²w_{a,i}, slopes (−2, 1, 1), a + c + d ≡ V²/3 − 3s − 1 | K1: prefixes from an independent Kronecker cube mod p³, all t |
| 4 | columns/lanes: in each third the Y-columns are pairwise disjoint (δ ≥ δ_min) | K3: |Y_a| = s·#rows exactly |
| 5 | carries: |digit set of third a| ≥ |Y_a| − (θ_max − θ_min) | K3 |
| 6 | square: \|S\| = number of used square positions | K3 |
| 7 | union: G computed from columns = G computed position by position = gap union from real digits; G ≤ D | K4 |
| 8 | the asymptotic bound (k ≥ K_a) | evaluate at k = 31, 33 |

**Kill criterion (fixed now):** any mismatch in K1–K4 at k = 18, 21, 26 or 27; or the proved G/b (canonical
member) below 0.75 at k = 31 or 33. Report at once if it triggers.

K2 at 26, 27 uses real digits from `bigdec.py` (libmpdec NTT multiplication, independent of the formulas;
validated against Python integers at k = 15, 18).
