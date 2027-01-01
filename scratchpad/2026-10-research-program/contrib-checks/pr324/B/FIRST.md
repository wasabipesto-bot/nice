# FIRST.md (referee B, pull request 324), written before reading the contributed argument

Sources read for this page: `TRANSFER.md` §1 and §4 (working copy), entry C4.37, entries C4.83 and C4.96 of
`EXPERIMENTS.md`, the printed statements of `Lumen.CleanStep.step`, `prob`, `passAt`, `full`, `choices`, `factor`,
`Lumen.Redraw.cost` (compile report of 2027-01-01) and of `Lumen.Endpoint.stable`, `chance`, `normalizer`,
`normalizer_lower`, `normalized_loss` (compile report of 2026-12-31), `NearVertex.window`, `sample` (source).
Of 324 only the statements as the assignment quotes them.

## 1. The record, word for word

§1: "Take integer base b, I=[1/2,3/4) and a uniform point t=(j+ξ)/N∈I for integer j, arbitrary 0≤ξ<1 and real N>0.
Let A_i be the probability that the first i fractional digits of each of t²,t³ are jointly distinct and in
Z⊆[0,b)∩ℤ. Use floors at terminating expansions. Write z_*=|Z|, p_i=(z_*)_{2i}/b^{2i} with falling factorials."
"Transfer. Fix 0<c<1/4 and γ>0 such that 100γ<min(c,1−4c). There is a fixed integer T such that for b sufficiently
large, z_*≥3b/4, T≤d≤b/10 and N≥b^{(1−c+6γ)d}, we have uniformly in all other parameters |A_d/p_d − A_T/p_T| = o(1).
(1) It is also valid on replacing A_d on the left by the probability with the extra requirement that both d-digit
strings be unchanged for all t'∈[t,t+b^{−s}], where s≥2d. No regularity of Z is assumed. Constants may depend on
c,γ. Take for example T=⌈100/γ⌉."
§4: "Hence (5) gives |A_i−(p_i/p_{i−1})A_{i−1}| ≪ 4^i b^{−γi/2}. Throughout the range p_i≥4^{−i}. Divide by p_i and
sum the geometric errors ≪ 16^i b^{−γi/2} for T<i≤d. This proves (1)." and the stability paragraph (probability
O(b^{−γd/2}), "still o(1) after division by p_d").

## 2. In my symbols

- Sample W = {j ∈ ℤ : (j+ξ)/N ∈ [1/2, 3/4)} (half-open); t_j = (j+ξ)/N. E_W = mean over W.
- For x ∈ [0,1): digit_k(x) = ⌊b^k x⌋ − b⌊b^{k−1}x⌋, k ≥ 1 (floors, so a terminating x reads trailing zeros).
  Word_i(t) = (digit_1..i of t², digit_1..i of t³), 2i letters, leading zeros kept (a zero digit is the letter 0).
- Clean_i(t): the 2i letters are pairwise distinct and all in Z. A_i = E_W[Clean_i]. A_0 = 1 (empty word).
- p_i = z(z−1)…(z−2i+1)/b^{2i}, z = #Z; p_i > 0 iff z ≥ 2i.
- Ratio r_i = A_i/p_i. Display (1): |r_d − r_T| = o(1) as b → ∞, uniformly in d ∈ [T, b/10], N ≥ b^{(1−c+6γ)d},
  ξ, Z with z ≥ 3b/4; T = ⌈100/γ⌉ is the record's example, the record only asserts SOME fixed T.
- Stable: A_d^{(s)} = E_W[Clean_d(t) ∧ ∀u ∈ [t, t+b^{−s}] (CLOSED): ⌊b^d u²⌋ = ⌊b^d t²⌋ and ⌊b^d u³⌋ = ⌊b^d t³⌋],
  s ≥ 2d (the record does not say integer s). (Both strings, the whole interval including the right end.)
  For t < 3/4 and s ≥ 2d ≥ 2, u ≤ 3/4 + 1/4 < 1 ... u < 1 holds since b^{−s} ≤ 1/4 (b ≥ 2, s ≥ 2), so u², u³ ∈ [0,1)
  and "first d digits agree" ⟺ equal floors ⌊b^d ·⌋.

## 3. What an explicit finite form of (1) must say

Explicit T (here ⌈100/γ⌉), explicit base threshold B₀(γ[, c]) and explicit ε(b) → 0 with: for all integers
b ≥ B₀, all d with T ≤ d ≤ ⌊b/10⌋, all real N ≥ b^{(1−c+6γ)d}, all real ξ, all Z ⊆ {0..b−1} with 4z ≥ 3b:
|r_d − r_T| ≤ ε(b), and the same with A_d^{(s)} for every real s ≥ 2d. Nothing else may be assumed (no N-vs-b^d
relation, no regularity of Z). Division by p_i must be by a positive quantity (Lean's x/0 = 0 would otherwise make
r_i = 0 silently): p_i > 0 for i ≤ d must follow from the hypotheses (it does: z ≥ 3b/4 > b/5 ≥ 2d).

## 4. From the absolute one-step error to an increment of r_i

C4.96 (as printed): for T ≤ i ≤ d and the record's hypotheses, |A_i − f_i A_{i−1}| ≤ E_i := 4^i·C₀·b^{−γi/2},
f_i = choices(z, 2(i−1))/b² = (z−2i+2)(z−2i+1)/b² in natural subtraction, C₀ = 96 + 40π + 72π² + √(16π²+1024π+837)
(= `Redraw.cost` coefficient 64+36π² + 32+40π+36π² + √…). When z ≥ 2i − 2, p_{i−1} > 0 and f_i = p_i/p_{i−1}
exactly (p_i = p_{i−1}(z−2i+2)(z−2i+1)/b², natural subtraction then agrees with the integer one, and at
z ∈ {2i−2, 2i−1} both are 0). Then r_i − r_{i−1} = (A_i − f_i A_{i−1})/p_i, so |r_i − r_{i−1}| ≤ E_i/p_i.
With p_i ≥ 4^{−i}: |r_i − r_{i−1}| ≤ C₀·(16·b^{−γ/2})^i = C₀ q^i, q := 16/b^{γ/2}.

**p_i ≥ 4^{−i} (my derivation).** p_i = Π_{k=0}^{2i−1} (z−k)/b. Each factor ≥ (z−2i+1)/b. If z − 2i + 1 ≥ b/2 every
factor is ≥ 1/2 and p_i ≥ 2^{−2i} = 4^{−i}. From 4z ≥ 3b and 10i ≤ b: z − 2i + 1 ≥ 3b/4 − b/5 + 1 = 11b/20 + 1 > b/2.
So the two hypotheses are used only through z − 2i + 1 ≥ b/2; there is slack 1/20·b. Where it fails: the per-factor
argument fails once 2i − 1 > z − b/2; at z = 3b/4 that is i > b/8 + 1/2, at z = b/2 + o(b) already at i of order 1.
The inequality itself (not the per-factor proof) fails later; exact failure points to be computed (program).
The hypotheses i ≤ b/10 and z ≥ 3b/4 are therefore sufficient with room; the mutant z = ⌈3b/4⌉ − 1 cannot make
p_i ≥ 4^{−i} fail in the range i ≤ b/10 (expected: room, not a pass), it can only fail a Lean HYPOTHESIS 3b ≤ 4z.

## 5. The geometric sum

For T < i ≤ d: Σ_{i=T+1}^{d} C₀ q^i = C₀ q^{T+1}(1 − q^{d−T})/(1 − q) ≤ C₀ q^{T+1}/(1−q) ≤ 2 C₀ q^{T+1} if q ≤ 1/2.
Sharper invariant: |r_d − r_T| + 2C₀q^{d+1} ≤ 2C₀q^{T+1} (induction: adding C₀q^{d+1} and replacing 2C₀q^{d+1} by
2C₀q^{d+2} needs C₀q^{d+1} + 2C₀q^{d+2} ≤ 2C₀q^{d+1}, i.e. q ≤ 1/2). Empty range d = T: 2C₀q^{T+1} ≤ 2C₀q^{T+1}.
- q ≤ 1/2 ⟺ b^{γ/2} ≥ 32 ⟺ b ≥ 32^{2/γ} = 2^{10/γ} (> 2^{5000} since γ < 1/500).
- The notes' route: b ≥ 16^{4/γ} = 2^{16/γ} ⟹ b^{γ/4} ≥ 16 ⟹ q = 16 b^{−γ/2} ≤ b^{−γ/4} ≤ 1/16; then with γ(T+1) > γT ≥ 100:
  q^{T+1} ≤ b^{−γ(T+1)/4} ≤ b^{−25}. So |r_d − r_T| ≤ 2C₀ b^{−25}.
- Stable: |A_d^{(s)}/p_d − r_T| ≤ |r_d − r_T| + |A_d − A_d^{(s)}|/p_d ≤ 2C₀ q^{T+1} + 9π²(4/b^{γ/2})^d (C4.83,
  with n = z and A = Clean_d), and 4/b^{γ/2} ≤ q ≤ b^{−γ/4}, γd ≥ 100 ⟹ ≤ 9π² b^{−25}. Total K/b^{25}, K = 2C₀ + 9π²;
  K ∈ about [2083.17, 2083.18] (bracket to be computed).
- Smallest base for "sum ≤ K/b^25" without the b^{γ/4} ≥ 16 route: need 2C₀(16 b^{−γ/2})^{T+1} ≤ 2C₀ b^{−25} i.e.
  b^{γ(T+1)/2 − 25} ≥ 16^{T+1}; with γT ≥ 100 the exponent γ(T+1)/2 − 25 ≥ γ(T+1)/4 so b ≥ 2^{16/γ} suffices but
  the exact least base is smaller (≈ 2^{4(T+1)/(γ(T+1)/2 − 25)}); to be computed at sample γ.
- ε-form: K/b^{25} < η once b^{25} ≥ 2K/η (K/b^{25} ≤ η/2 < η); threshold max(2, B₀, ⌈(2K/η)^{1/25}⌉).

## 6. Joint satisfiability

γ admissible ⟺ 0 < γ < 1/500 (max over c of min(c, 1−4c) is 1/5 at c = 1/5). Tuple: γ = 1/1000, c = 1/5 (min = 1/5 >
1/10), T = 100000, B₀ = 2^{16000} exactly, b = 2^{16000}, d = T (≤ ⌊b/10⌋), Z = all digits, N = b^{(0.806)·d} (a real;
or the integer b^{80600}), ξ = 0. Nonempty sample (N/4 points up to ±1). Nothing ties N to b^d: fine.

## 7. Degenerate cases to test

d = T (empty sum; bound trivial), i = T + 1 (first increment; uses step at i ≥ T + 1 ≥ ⌈100/γ⌉), z = ⌈3b/4⌉
(p_i ≥ 4^{−i} with slack), z = b, exhausted alphabet z < 2i (excluded by hypotheses; in Lean f_i and p_i are 0 and
r_i = 0/0 = 0: must not be used silently), s = 2d (C4.83 allows 2d ≤ s), real non-integer s, t at which t² or t³
terminates at depth d (floors), u = t + b^{−s} the right end, empty sample (prob = 0/0 = 0 in Lean; excluded at size).

## 8. Where I expect a formal statement to fall short

(a) `A`/`stableA` not literally `CleanStep.prob` / not on the same window (then the glue to `step` would need an
identity). (b) `stableA` with a half-open interval or an integer s, or only one of the two strings. (c) p_i with
natural subtraction vs descFactorial; division by p_i when p_i = 0. (d) an off-by-one in `accumulate` (T vs T + 1,
the step used at i = T, where C4.96 needs ⌈100/γ⌉ ≤ i: at i = T the step would be at T with A_{T−1}, allowed, but
the sum T < i ≤ d only needs i ≥ T + 1). (e) q = 16/b^{γ/2} vs C4.83's 4/b^{γ/2}: the latter must be enlarged, a
monotonicity in d (q^d ≤ q^{T}?) needs q ≤ 1. (f) B₀ with a Nat ceiling of a real rpow and the comparison
b ≥ B₀ ⟹ b^{γ/4} ≥ 16 (needs (16^{4/γ})^{γ/4} = 16 exactly, rpow of positive base: fine). (g) `uniform` strictness.
(h) Size: every statement has content only at b ≥ 2^{16/γ} > 2^{8000}; below that it is vacuous.
