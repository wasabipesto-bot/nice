# PR 52 referee B: before reading the proof (written 2026-12-15, after reading only the claim line and §1's first paragraph)

## Statement in my words

For every integer j ≥ 14, with m = 4·3^j and b = m + 1: there are no digits a ∈ [1, m], c ∈ [0, m], a ≠ c, and no
u, v ≥ 1 such that n = [a]^u[c]^v (u copies of a above v copies of c in base b) is nice, i.e. the base-b digits of
n² followed by those of n³ are a permutation of {0, …, m}. Split: j ≥ 19 written (analytic + finite local table),
j = 14 … 18 by computation.

Necessary facts (from [C12] / XII2 §0, which I take as cited and already refereed): the total digit count forces
L = u + v = ⌈b/5⌉, so max(u, v) ≥ ⌈L/2⌉ > m/10.

## What refutes it

A single pair (a, c) and split (u, v) with n² ∥ n³ a permutation. For the computed part: a digit x whose end can be
long (≥ ⌈L/2⌉ minus the other end's maximum) and that the enumeration fails to dispose of.

## My own derivation of what the computed part must enumerate

Low end (positions 0 … v − 1): n·m ≡ −c (mod b^v), so the low v digits of n² and n³ are those of the b-adic numbers
c²/m² and −c³/m³ exactly (no carries from above). With b ≡ 1 (mod m), b^(−K) ≡ (1 + m)^(−K) mod m^e, the digit at
position K − 1 (K − 1 ≥ e) is ⌊(m + 1)λ_K/m^e⌋ with λ_K = −A·b^(−K) mod m^e (A = c², e = 2; A = −c³, e = 3).
Hence a nice word has v ≤ J(c) := (first K at which the 2K low digits repeat) − 1.

High end: n·m = a·b^L − δ, |δ| < b^(v+1). Then n² = a²b^(2L)/m² − ε₂, |ε₂| < b^(L+v+1), and
n³ = a³b^(3L)/m³ − ε₃, |ε₃| < b^(2L+v+1). So the top u − 2 digits of n² (resp. n³) are the fractional base-b digits
e_i of a²/m² (resp. f_i of a³/m³), e_i = ⌊(m + 1)μ_i/m^e⌋, μ_i = a^e b^(i−1) mod m^e, up to a ±1 carry entering at
the bottom of the window (which can only climb through digits all equal to m, or all 0), with leading zeros not
being digits. A repeat at index k is certified for every u ≥ k' + 2, where k' is the first index > k carrying a digit
∉ {0, m} in both expansions. So u ≤ K(a) := max(k'_2, k'_3) + 1.

Certified exclusion of a base: max_a K(a) + max_c J(c) < L (or a finer pairing). Digits 0, m by hand.

## Small exact cases

- Conclusion: exact search at j = 1 … 4 (pr50/B/search.py did this; rerun or cite).
- The digit formulas: against big-integer digits of real n² and n³ at small j, random a, c, u, v.
- End lengths at small j (5 … 10): where do long ends occur, which digits; does the end enumeration alone already
  exclude the base, and from which j?
- The intermediate claims of the analytic part at j = 19 … (reflection identities, residue relations) on real bases.

## Where I expect a proof of this shape to be weakest

- Lowering 29 → 19 means a factor 3^10 ≈ 59,000 gained in the binding inequality 7.1·d·D²·|t|·q ≤ m: either |t| is
  bounded far better (a "relation on the first pass"), or D is reduced. Any uniformity claimed over the subgroup
  structure (gcd of the square step with m varying with x) is suspect; Lemma 9's hypothesis on that gcd must hold for
  every digit, not a typical one.
- "Second pass uses the longer run regardless of the digit there": the digit of the longer run may be even or a
  multiple of 3; the window forms (η, W integral) depend on which d divides which Y_f.
- The computed part: the high-end carry, leading zeros, positions near the boundary, and whether "end enumeration"
  bounds each end separately or pairs them.
