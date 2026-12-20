# PR 122 referee B: before reading the proof (written 2026-12-20 ~14:20 UTC)

## Statement in my words

For every K ≥ 1 and 0 ≤ δ < 1/20 there are b0, C such that for every integer base b ≥ b0 with b ≢ 1 (mod 5), every
nonempty union U of residue classes mod b − 1 of the interval I_b = {n : len_b(n²) + len_b(n³) = b}, and every
partition of {0..b−1} into parts P_i (|P_i| = m_i, P_i a union of J_i intervals, J_i·b/m_i ≤ K·b^δ): with n uniform
on U, E = {#digits of n²n³ (both words, leading digits included) in P_i = m_i for every i}, D = number of distinct
digits, Pr(E) > 0 and sup_z |Pr((D − ab)/√(vb) ≤ z | E) − Φ(z)| ≤ C·b^(−1/4+δ/2)(log b)^(3/4)(log log b)^(−1/4).

## My derivation in the model (independent uniform digits on b positions)

Conditioning iid uniform labels on the part totals N_i = m_i: given the totals, the positions of each part are a
uniform arrangement and, within part i, the m_i labels are iid uniform on P_i (WITH replacement: the conditioning is on
counts per part, not per label; "without replacement" enters only the joint law of parts across positions). So
D | E = Σ_i Occ(m_i draws, m_i boxes), independent over parts.

Occ(m, m): mean m(1 − (1 − 1/m)^m) = (1 − e⁻¹)m + 1/(2e) + O(1/m); variance
m(m−1)(1−2/m)^m + m(1−1/m)^m − m²(1−1/m)^(2m) = (e⁻¹ − 2e⁻²)m + O(1).
Hence E(D|E) = ab + r/(2e) + O(Σ 1/m_i), Var(D|E) = vb + O(r) for r parts, for any part sizes: the load per part is
exactly 1, so a and v are unchanged at leading order. (Reason: unconditionally Var D = E Var(D|N) + Var E(D|N), and the
gradient of E(D|N) in the totals is e⁻¹ in every part while Σ N_i = b is fixed, so the linear part vanishes.)
With r ≤ K b^δ, the shifts are O(b^(δ−1/2)) in sd units, below the claimed rate since δ < 1/2.

A moment method that matches p moments (with sub-Gaussian moment bounds) gives Kolmogorov error ≍ p^(−1/2) via
Esseen at cutoff ≍ √p. So the claimed rate must come from p ≍ b^(1/2−δ)·(log factors), i.e. from how many forbidden
labels / exceptional positions the comparison (C10.6) tolerates.

## What would refute it / where it is weakest

- C10.6 (#120) was checked only with U ≤ b^(2/5) (k up to b^.39). A rate b^(−1/4) needs p ≈ b^(1/2), i.e. k, U far
  beyond that range: the comparison must be re-proved there (the interior contraction vs U²·log b).
- The rare event E: relative accuracy, uniform in edge records; dividing by Pr(E).
- Inclusion–exclusion at order k ≍ p log b/log log b: summing absolute errors over C(b,k) subsets.
- Edges: leading digits not uniform, d omitted positions, d/√b must be below the rate.
- Small cases: exact identity B_y/P_* (multinomial), Occ mean/variance expansions, hit-sum ≤ p, conditional law of D
  given E in the iid model = convolution of occupancies (brute force at tiny b), and real roots b ≤ ~33.
