# C6A, referee C: findings written before reading CHECK.md / CHECK-B.md / F6A

## Part 1 (before reading the proof body; written after reading §0 and the correction note only)

**Statement in my words.** b = 2^k, k >= 27, 4 does not divide k. A specific integer n_k (defined in §1 by explicit
arithmetic from k: block length m = mu*2^j, block count s, offsets, prefix residues T, etc.) satisfies
(i) l(n^2) + l(n^3) = b, where l = number of base-b digits (so n has L = floor((b+3)/5) digits), and
(ii) 4*D(n) >= 3b, where D(n) = |{digit values of n^2} U {digit values of n^3}| (all positions below each length).
(iii) n_k computable in poly(b) bit ops. No other quantifier: "for every k >= 27, 4 !| k", one explicit n per k.

**What would refute it.** One k >= 27 (4 !| k) where n_k is outside I_b, or D(n_k) < 3b/4; or the definition of
n_k being ill-posed (J(k) empty, s < 2, a non-divisible numerator when k even).

**Small exact cases.** k = 27 itself (b = 1.3e8: n has ~2.7e7 base-b digits, n^2/n^3 ~ 1e9 bits; big-int multiply
is feasible with gmpy/Python only slowly; Python int mult of ~1e9 bit numbers: too slow on ivory; maybe on eventeo
with care). Smaller k (9..26) where the construction exists but the claim is not made: exact D computable for
k <= ~21 cheaply; these test the digit formulas and the lemmas (not the threshold). Parameters (J(k), s, divisibility,
I_b membership via exact length formulas) can be checked for every k up to large bounds cheaply by integer arithmetic.

**Where a proof of this shape is weakest.** (a) The digit formulas: carries between blocks / columns; a claim that a
carry never propagates, proved for "generic" positions but not at block boundaries or the top/bottom ends.
(b) Counting distinct values: disjointness/injectivity claims across lanes ("lanes of one third disjoint"), the
union bound being an inclusion-exclusion that overcounts. (c) The passage from finite computation (29..41) to the
analytic regime (k >= 42): whether the analytic error bound is really valid at k = 42 (constants), and whether the
computed L(k) is the same quantity the lemmas prove D >= L for (same hypotheses checked). (d) Uniformity in k of
side conditions only checked numerically to k = 2000 (note item (1) says so).
