# PR 324, referee A: what §§1 and 4 of C4.37 say about (1), and what must be shown (written before the argument)

Source: `contrib/lumen/paired-heads/TRANSFER.md` §1 (lines 11-49) and §4 (lines 276-307), entry C4.37.

**Objects (§1).** b an integer, I = [1/2, 3/4) half-open, t = (j + ξ)/N ∈ I, j an integer, 0 ≤ ξ < 1 (the record
restricts ξ), N > 0 real; "probability" = share of the grid points of I. A_i = share of those t at which the first i
fractional base-b digits of t² and of t³ (2i digits in all) are jointly distinct and all in Z ⊆ [0, b) ∩ ℤ; floors
at terminating expansions (so leading zeros count as digits, trailing zeros at exact hits). z_* = |Z|,
p_i = (z_*)_(2i)/b^(2i) (falling factorial).

**(1), quantifiers.** Fix 0 < c < 1/4, γ > 0, 100γ < min(c, 1 − 4c). There is a fixed integer T (example
T = ⌈100/γ⌉) such that for b sufficiently large (depending on c, γ only: "constants may depend on c, γ"),
z_* ≥ 3b/4, T ≤ d ≤ b/10, N ≥ b^((1−c+6γ)d): |A_d/p_d − A_T/p_T| = o(1) as b → ∞, uniformly in d, N, ξ, Z.
Stable form: the same with A_d replaced by A_d^(s), the share with, in addition, both d-digit strings unchanged for
all t' in the CLOSED [t, t + b^(−s)], s ≥ 2d (s real or integer: not said).

**Proof in §4.** (i) one step: |A_i − (p_i/p_(i−1))A_(i−1)| ≪ 4^i b^(−γi/2) for T ≤ i ≤ d (C4.96 in Lean, with the
factor `choices`/b²; the identity factor = p_i/p_(i−1) needs p_(i−1) ≠ 0). (ii) p_i ≥ 4^(−i) "throughout the range":
(z)_(2i)/b^(2i) ≥ ((z − 2i + 1)/b)^(2i) ≥ (3/4 − 1/5)^(2i) = 0.3025^i > 4^(−i) for z ≥ 3b/4, 2i ≤ b/5. (iii) divide
the step by p_i: |A_i/p_i − A_(i−1)/p_(i−1)| ≤ 4^i·C₀b^(−γi/2)/p_i ≤ C₀·(16 b^(−γ/2))^i = C₀q^i. (iv) telescoping
over T < i ≤ d (d − T terms; the step is used at i ≥ T + 1 ≥ ⌈100/γ⌉): |A_d/p_d − A_T/p_T| ≤ C₀Σ_(i=T+1..d) q^i ≤
C₀q^(T+1)/(1 − q), which is o(1) if q → 0, i.e. b^(γ/2)/16 → ∞; for q ≤ 1/2 it is ≤ 2C₀q^(T+1). (v) stable:
0 ≤ A_d − A_d^(s), so |A_d^(s)/p_d − A_T/p_T| ≤ |A_d/p_d − A_T/p_T| + (A_d − A_d^(s))/p_d, and C4.83 gives the
second ≤ 9π²(4/b^(γ/2))^d.

**An explicit form must show.** The definitions of A and the stable A against the above word for word (digit
order, leading zeros, floors, window half-open, closed stability interval, both strings, the sample). The
normaliser recursion in Lean with natural subtraction agreeing with p_(i+1)/p_i (and p_i > 0 on the range, else
division by zero is 0 in Lean and the ratio statement can be vacuous or wrong). The summation with the right first
index (T + 1, not T + 2) and its empty case d = T. The exponent: with q = 16 b^(−γ/2) and b ≥ 16^(4/γ):
b^(γ/4) ≥ 16, so q ≤ b^(−γ/4) ≤ 1/16, and q^(T+1) ≤ b^(−γ(T+1)/4) ≤ b^(−25) since γT ≥ 100; for the stable term
(4/b^(γ/2))^d ≤ q^d ≤ b^(−25). So one expects K = 2C₀ + 9π². Joint satisfiability: b ≥ B₀ with T ≤ b/10 and the
record's conditions (b ≥ 500,010 and far above); at γ near 1/500, B₀ ≈ 2^(16/γ) > 2^8000.

**Where I expect it to be weakest.** (a) The Lean event (digit order, whether "distinct and in Z" is a cardinality
test on a Finset of letters, whether ξ is free; the record has 0 ≤ ξ < 1). (b) A_T/p_T with T the ceiling but the
hypothesis ⌈100/γ⌉ ≤ i in C4.96 as a natural ceiling: the T used must be the same. (c) Natural subtraction in
`choices` and p_i, and the step's factor being `choices #Z (2(i−1))`/b², identified with p_i/p_(i−1). (d) The
strictness q ≤ 1/2 needed for 1/(1 − q) ≤ 2. (e) "o(1)" replaced by K/b^25 only above B₀: the statement says nothing
below B₀, and B₀ exceeds every computable size; the explicit form is a stronger (quantitative) statement than (1)
there, and gives nothing for "b sufficiently large" that the record did not already leave unspecified, except that
it is now explicit. (f) The stable event: closed interval, both strings, s real.
