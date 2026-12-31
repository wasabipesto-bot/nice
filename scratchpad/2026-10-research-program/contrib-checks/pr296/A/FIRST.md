# Pull request 296, referee A: FIRST.md (written from the recorded text alone, before any contributed proof; 05:59 UTC 2026-12-31)

## What the record states (C4.37, `paired-heads/TRANSFER.md`)

Setting (§1): integer base b; I = [1/2, 3/4); t = (j + ξ)/N in I, j an integer, 0 ≤ ξ < 1, real N > 0; the
probability is the share of the grid points of I. "The first i fractional digits" of x ∈ [0, 1): digit k (k = 1..i)
is ⌊b^k x⌋ − b⌊b^(k−1) x⌋ ("floors at terminating expansions"). A_i = Pr(the 2i digits of t², t³ (first i of each)
are jointly distinct and in Z), Z ⊆ {0..b−1}, z_* = |Z|, p_i = (z_*)_(2i)/b^(2i). Hypotheses of (1): 0 < c < 1/4,
γ > 0, 100γ < min(c, 1 − 4c); T fixed (e.g. ⌈100/γ⌉); b sufficiently large (depending on c, γ); z_* ≥ 3b/4;
T ≤ d ≤ b/10; N ≥ b^((1−c+6γ)d); "uniformly in all other parameters" (ξ, N, d, Z, and s); "constants may depend
on c, γ".

**The stability clause (§1).** (1) "is also valid on replacing A_d on the left by the probability with the extra
requirement that both d-digit strings be unchanged for all t′ ∈ [t, t + b^(−s)], where s ≥ 2d". Write
A_d^st = Pr(A_d(t) and St(t)), St(t): for every t′ in the CLOSED interval [t, t + b^(−s)], the first d digits of
t′² equal those of t², and the first d digits of t′³ equal those of t³. Claim: |A_d^st/p_d − A_T/p_T| = o(1),
same hypotheses, s ≥ 2d any (real) value.

**Its proof (§4, last paragraph).** At i = d (so m = ⌊cd⌋, R_* = b^(d−m), ρ = b^(−m−γd/2)): St can fail only
if some coordinate of z(t) = R_*·(t², t³) mod 1 is within 4R_*b^(−s) ≤ ρ of b^(−m)ℤ, since |u^q − t^q| ≤ 4b^(−s)
(q = 2, 3). By §2.4 (the fine strip) this has probability O(b^(−γd/2)); since p_d ≥ 4^(−d) ("Throughout the
range"), the cost (A_d − A_d^st)/p_d ≤ Pr(not St)/p_d = O((4/b^(γ/2))^d), which is o(1) as b → ∞ uniformly in
d ≥ T only because b^(γ/2) > 4 eventually; the O is absolute once §2.4 is (or depends on c, γ). Combined with
(1) by the triangle inequality this gives the stable form. Note the record only needs the one-sided
0 ≤ A_d − A_d^st ≤ Pr(not St), and only for the event A_d; an arbitrary event is a widening (harmless).

## What a Lean statement must contain to be this clause

1. The digit function = the record's first d fractional digits (k = 1..d), floor convention, for every value that
   occurs (t² ∈ [1/4, 9/16), t³ ∈ [1/8, 27/64), u ≤ 3/4 + b^(−s) < 1, so no value reaches 1).
2. Both powers, all d positions (not only the d-th), the closed window including t + b^(−s), every u in it.
3. The same sample (the record's grid of I with any shift, real N), the same denominator for both
   probabilities, A_d (or any event on t) on the left.
4. The normaliser p_d with z_* = |Z| ≥ 3b/4, d ≤ b/10 (natural or real division: say which).
5. The bound at i = d with the strip of §2.4 at that step (R_* = b^(d−m), B = b^m, δ = ρ); the hypotheses of the
   strip estimate (here: those of `fine` of 294 at i = d, i.e. C4.80's range with i = d) met by the clause's.
6. The "o(1)": an explicit bound tending to 0 as b → ∞ uniformly in d, N, ξ, s, A, with a threshold depending
   only on c, γ (or γ alone) and the tolerance.

## Where a formal statement could fall short

- Off-by-one in the letter index (k < d against digits 1..d), or a letter function that misbehaves at x ≥ 1 or at
  exact b-adic rationals; a half-open window; one power only.
- Wrap-around: a carry that makes the fractional part of b^(d−m)x jump from near 1 to near 0 must be counted
  (a = B in `closeTo`).
- The strict/weak inequality of the carry (a ≤ b^d y vs a < b^d y): a difference at u with b^d u an integer.
- 4b^(−s) via s ≥ 2d: 4R_*b^(−s) ≤ ρ needs b^(d−m)·4·b^(−2d) ≤ b^(−m−γd/2), i.e. 4 ≤ b^(d(1−γ/2)): true for
  γd ≥ 100 small γ; check.
- The normaliser: p_d ≥ 4^(−d) needs each factor (z_* − j)/b ≥ 1/2 for j < 2d; z_* − 2d + 1 ≥ 3b/4 − b/5 + 1.
- Size: (4/b^(γ/2))^d < 1 needs b > 16^(1/γ) > 16^500 = 10^602 at γ < 1/500; the record's range already begins at
  b ≥ 500,010 (C4.80); the "o(1)" must not be vacuous: an explicit threshold that is finite but astronomically large
  is still the record's sentence (the record's thresholds are not effective), but it must be stated.
- The stable form of (1) itself is not obtainable without (1) in Lean: the statement can only compare the two
  left sides.
