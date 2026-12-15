# PR 24, referee B: FIRST.md (written after the theorem statement only, before the proof)

## Statement in my words
For every integer b with m = b − 1 ≥ 10^72,000, for every a ∈ [1, m], c ∈ [0, m], u, v ≥ 1 with u + v = L = ⌈b/5⌉
(any factorisation of m; a = c, c = 0, c = m, a = m, u or v = 1 all allowed), the number of distinct digit values
among the (unpadded) base-b digits of n² and n³ together, n = [a]^u[c]^v, is at most (1 − 10^−12,000)·b.
Corollary: no nice number in such b has a root with ≤ 2 runs (length of a nice root is forced to ⌈b/5⌉).

## What refutes it
A single (b, a, c, u) with m ≥ 10^72,000 and D > (1−δ)b. Not testable directly. Refutation in practice = a step
whose constant does not hold at m = 10^72,000, or a step that is not uniform in m / gcd structure.

## Small exact tests possible
Model (1) (inherited from CD, already tested by pr12 referees); any new algebraic identity on X's of new intervals;
any new exponential-sum bound with explicit length dependence (test on small m with large gcds); the exponent ledger
(exact script).

## Foundations (before reading the proof)
- Effective (c12-revisions/effective): ℓ¹ Fourier norm W ≤ 100 L₀² of linear blocks (log loss), H = T^10000 in 5.2,
  binding m ≥ H^850 (really 8H^824 < b) ⇒ log10 m ≈ 10⁹ (as written; ≈ 6.3·10⁸ usable).
- Density (c12-density, PROOF.md): uniform ℓ^{1.01} norm C* = 2·10⁶ (Young); bin isolation by spacing requires
  A ≤ m^{1/12}; §4 cutoff H^−24 and A = H^24.2 at S-modes, so the binding inequality is A^12 ≤ m, i.e. H^290.4 ≤ m
  (pr12 C). H = T^2564, T = 10^10, comes from §5.2: the multiplier/remainder chain compounds heights
  (forcing A = T^27 → remainders T^133 → G = T^799 → T^881 → |D| ≤ T^2562 → H = T^2564). Product
  10·2564·290.4 ≈ 7.45·10⁶ (declared 7.692·10⁶ from H^300; text states 8·10⁶).
- Gain needed: factor ≈ 103 (binding) to 111 (declared). Possible sources: (a) collapse the height chain
  T^2564 → ~T^25 (factor 100) by keeping multipliers separate; (b) cut the §4 exponent 290 (cutoff 24, isolation
  loss 12); (c) smaller T. A proof claiming (a) must still bound the number of linear blocks after splitting
  cube intervals by a multiplier of height |D| — the ℓ^{p*} norm of f grows with block count, and H must
  dominate that norm. "Keeping multipliers separate" must therefore avoid ‖f̂‖ ≤ (#blocks)·C* or else H ≥ |D|.
- Weakest expected places: (i) a length-dependent inverse estimate (the ℓ^p/Weyl bound scaled by block length:
  short blocks of density ε give weaker forcing — can the losses be ε-uniform?); (ii) the "terminal coefficient"
  argument replacing (6) |z_{h0}| ≥ H^−4 — must give a lower bound on the lift that does not depend on the number
  of split blocks; (iii) whether the at-most-one-bin spacing survives when A is no longer ≤ m^{1/12}-type small
  relative to heights; (iv) the δ: 10^−12,000 vs H^−25/3 needed in CD.
