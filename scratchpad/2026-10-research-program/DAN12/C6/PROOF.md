# Conjecture 6, weak form: a proof

Written 2026-12-02; second version of the same day, after an outside referee's reading (seven cosmetic points,
none touching the argument; the first version is kept as `PROOF-v1.md`). Machine checks: `check.py` (output
`check_out.txt`). Changes from `SKETCH.md` and the weak points: `NOTES.md`.

## 0. Statement, the Lean target, notation, parameters

**Theorem.** Let θ = 0.635 (> 1 − 1/e = 0.63212…). There is an integer B such that for every base b ≥ B with
b mod 5 ≠ 1 there is a natural number n with ℓ_b(n²) + ℓ_b(n³) = b whose base-b digits of n² and of n³ together
take at least θ·b distinct values. B is effective (it is the least b from which on the finitely many explicit
inequalities (B1)–(B6) of §7.5 hold); it is astronomically large and is not computed here.

**The theorem implies `conj6`** (`Statements.lean` l.141–147, definitions in `Basic.lean`). `conj6` asks for
θ with 1 − exp(−1) < θ and B such that every b ≥ B with `Admissible b` has some n ∈ `I b` with
θ·b ≤ `distinctLetters b n`. (i) `Admissible b` is `b % 5 ≠ 1 ∧ b % 4 ≠ 3`; we use only the first conjunct, so
our hypothesis is weaker. (ii) `I b = lengthRoots b 2 3` is `(Finset.range (b ^ rootBound b 2 3)).filter (fun n =>
len b (n^2) + len b (n^3) = b)` with `rootBound b 2 3 = (b − 2)/5 + 1` (natural division) `= ⌊(b+3)/5⌋ = L`.
Our n satisfies the length equation, and Lemma 1.1 shows every such n is < b^L, so n lies in the range: n ∈ `I b`.
(iii) `len b x = (Nat.digits b x).length` is ℓ_b(x), the number of base-b digits (b ≥ 2), and `Nat.digits` lists
the digits ⌊x/bⁱ⌋ mod b, i = 0,…,ℓ_b(x) − 1, without leading zeros. `distinctLetters b n` is the cardinality of
the `toFinset` of `digits(n²) ++ digits(n³)`, i.e. the number of distinct values among the digits of n² and n³ at
positions below their lengths. We only ever count digits at positions i < ℓ_b(n^e) (checked in §7.1), so our
count is a lower bound for `distinctLetters b n`. (iv) θ = 0.635 is a real with 1 − e^{−1} < θ, and θ·b ≤ D for
our count D. Hence the theorem gives `conj6` with the same θ and B.

**Notation.** b ≥ 2 is the base; digit_i(m) = ⌊m/bⁱ⌋ mod b. e(t) = exp(2πit). ‖t‖ is the distance from t to the
nearest integer. For a rational β, den(β) ≥ 1 is its reduced denominator; den(β) = 1 iff β ∈ ℤ. We use freely:
den(β) | q·den(qβ) for integers q ≥ 1, hence den(qβ) ≥ den(β)/q; den(β + γ) ≤ den(β)den(γ); and if β = F/b^k
with F ∈ ℤ, k ≥ 0, then den(β) = b^k/gcd(F, b^k) ≥ b^k/gcd(F, b^∞), where gcd(F, b^∞) = ∏_{p|b} p^{v_p(F)}
(for F ≠ 0). ω(b) is the number of prime factors of b; ω(b) ≤ log₂ b. τ(m) is the number of divisors of m.
#A is the size of a finite set.

**Parameters.** All are functions of b alone except T₀, which also depends on the low part a (§5).

| symbol | definition |
|---|---|
| δ | 10⁻³ (fixed) |
| ε | δ/16 (divisor-bound exponent, §3) |
| L | ⌊(b+3)/5⌋, the number of digits of every root; t := b − (5L − 3) ∈ {0,1,2,3} (t = 4 iff b ≡ 1 mod 5) |
| D₀,…,D₄ | D₀ = 1, D_{i+1} = ⌈(16D_i + 24)·log₂ b⌉ + 1 |
| H_i | b^{16D_i + 24} (i = 0,…,3); H* := H₃ |
| 𝒩 | 8·(6L)⁴·(2H* + 1)⁴ |
| η₀ | 4δ |
| λ | ⌈Λ/ln b⌉ with Λ := (b/10)·ln(1/η₀) + ln(12·b·H*·𝒩) + (log₂ b)·ln(2b²) |
| s | ⌊((1 − 10δ)(L − 2) − λ)/(2 − 10δ)⌋, the number of controlled low digits of n |
| a | the low part of n, a < b^s, chosen in §5 |
| X, T₀ | X = #{x : x·b^s + a ∈ I_b}, T₀ := log_b X |
| t_lo, t₂hi, t₃hi | s + ⌈λ + 5δT₀⌉ + 1, ⌊2s + (2 − 4δ)T₀⌋ − 1, ⌊3s + (3 − δ)T₀⌋ − 1 |

Asymptotically D_i = O((log b)^i), H* = b^{O((log b)³)}, log_b 𝒩 = O((log b)³), Λ = (b/10)ln(1/η₀) + O((log b)⁴),
λ = O(b/ln b), s = (σ* + o(1))b with σ* = (1 − 10δ)/(10 − 50δ) = 0.0994975…

**Plan.** n = x·b^s + a. The low part a is chosen once (§5): its square and cube have 2s distinct digits at
positions 0,…,s−1 (greedy, §2), and it avoids finitely many "resonances" (§5). Then x runs over the X values with
n ∈ I_b, and we show (§4, §6) that the digits of n², n³ at a set 𝒢 of "good" positions — all positions except
o(b) + 15δT₀ of them above the controlled block — are jointly equidistributed in every set of ≤ 4 positions, with
relative error o(1). Order-4 Bonferroni (§7) turns that into an expected number of distinct values ≥ 0.6378b − o(b).

---

## 1. The set I_b

**Lemma 1.1.** Let b ≥ 2, b mod 5 ≠ 1, L and t as above. Put β₀ = b^{L−1}, β₁ = b^{L−2/3}, β₂ = b^{L−1/2},
β₃ = b^{L−1/3}, β₄ = b^L. Then I_b := {n ≥ 1 : ℓ(n²) + ℓ(n³) = b} = {n ∈ ℤ : β_t ≤ n < β_{t+1}}. In particular
I_b ⊂ [b^{L−1}, b^L), and for b ≥ 64 the interval contains at least b^{L−1} − 1 integers.

*Proof.* ℓ(m) ≥ k iff m ≥ b^{k−1}. If n < b^{L−1} then ℓ(n²) ≤ 2L − 2, ℓ(n³) ≤ 3L − 3, total ≤ 5L − 5 < 5L − 3 ≤ b.
If n ≥ b^L the total is ≥ (2L+1) + (3L+1) = 5L + 2 > 5L ≥ b. For b^{L−1} ≤ n < b^L:
ℓ(n²) = 2L − 1 + [n ≥ β₂] and ℓ(n³) = 3L − 2 + [n ≥ β₁] + [n ≥ β₃] (comparisons of the integer n with the
reals β_i, since n² ≥ b^{2L−1} ⟺ n ≥ b^{L−1/2}, etc.). As β₀ < β₁ < β₂ < β₃ < β₄, the total is 5L − 3 + #{i ∈
{1,2,3} : n ≥ β_i}, which equals b = 5L − 3 + t exactly when β_t ≤ n < β_{t+1}. Length: β_{t+1}/β_t ∈ {b^{1/3}, b^{1/6}} ≥ b^{1/6} ≥ 2 for b ≥ 64, so β_{t+1} − β_t ≥ β_t ≥ b^{L−1}, and a
half-open real interval of length ℓ contains ≥ ℓ − 1 integers. ∎

(`check.py` §1.1 verifies the description with exact integer roots for all 203 admissible b in 7…259 and the
length bound for b ≥ 64.)

**Corollary 1.2.** For a < b^s, the set {x ∈ ℤ : x·b^s + a ∈ I_b} is an interval of X integers with
(b^{L−1} − 1)/b^s − 1 ≤ X ≤ b^{L−s}. If b^{L−1−s} ≥ 3 (true under (B3)) then X ≥ b^{L−2−s}, i.e.
L − 2 − s ≤ T₀ ≤ L − s.

*Proof.* The image of an interval of n under n ↦ (n − a)/b^s restricted to n ≡ a mod b^s is an interval of x;
an interval of N consecutive integers contains ≥ ⌊N/b^s⌋ ≥ N/b^s − 1 and ≤ ⌈N/b^s⌉ ≤ b^{L−s} members of a residue
class mod b^s (N ≤ b^L). With N ≥ b^{L−1} − 1 and y := b^{L−1−s} ≥ 3 (and b ≥ 3):
(b^{L−1} − 1)/b^s − 1 ≥ y − 2 ≥ y/3 ≥ y/b = b^{L−2−s}. ∎

## 2. The controlled low digits

**Lemma 2.1 (digit recursion).** Let k ≥ 1, a′ < b^k, d ∈ {0,…,b−1}, m ≡ a′ + d·b^k (mod b^{k+1}), a₀ = a′ mod b.
Then digit_k(m²) = (c₂ + 2a₀d) mod b and digit_k(m³) = (c₃ + 3a₀²d) mod b with c₂ = ⌊a′²/b^k⌋, c₃ = ⌊a′³/b^k⌋.

*Proof.* digit_k(m^e) depends only on m^e mod b^{k+1}, hence only on m mod b^{k+1}. (a′ + db^k)² = a′² + 2a′d·b^k
+ d²b^{2k} and 2k ≥ k + 1, so (a′+db^k)² ≡ a′² + 2a′d·b^k (mod b^{k+1}) and ⌊(a′² + 2a′db^k)/b^k⌋ = c₂ + 2a′d ≡
c₂ + 2a₀d (mod b). Likewise (a′+db^k)³ ≡ a′³ + 3a′²d·b^k (mod b^{k+1}) and 3a′²d ≡ 3a₀²d (mod b). ∎

**Lemma 2.2 (greedy step).** Let b ≥ 7, a₀ = b − 1, k ≥ 1, and a′ < b^k with a′ ≡ −1 (mod b) such that the 2k
digits digit_i(a′²), digit_i(a′³), 0 ≤ i < k, are pairwise distinct; let U be their set (#U = 2k). Then the number
of d ∈ {0,…,b−1} for which, with m = a′ + d·b^k, the two digits digit_k(m²), digit_k(m³) are distinct and both
outside U, is at least b − (g₂ + g₃)·2k − g₅ ≥ b − 10k − 5, where g_r = gcd(r, b).

*Proof.* By Lemma 2.1 with a₀ ≡ −1: digit_k(m²) = (c₂ − 2d) mod b, digit_k(m³) = (c₃ + 3d) mod b. For a fixed
u ∈ U, the congruence c₂ − 2d ≡ u (mod b) has 0 or g₂ solutions d mod b, and c₃ + 3d ≡ u has 0 or g₃. Equality
of the two digits means 5d ≡ c₂ − c₃ (mod b): 0 or g₅ solutions. Removing these leaves ≥ b − (g₂+g₃)#U − g₅
values; g₂ + g₃ ≤ 5, g₅ ≤ 5. ∎

For k = 0: a′ = b − 1 gives digit₀(a′²) = 1 and digit₀(a′³) = b − 1, distinct for b ≥ 3. So the base case of
Lemma 2.2 (k = 1, U = {1, b−1}) holds.

**Definition 2.3.** 𝒯 is the set of a < b^s with a ≡ −1 (mod b) such that the 2s digits digit_i(a²), digit_i(a³),
0 ≤ i < s, are pairwise distinct. For a ∈ 𝒯 and every x, n = x·b^s + a has n ≡ a (mod b^s), so the digits of n²
and n³ at positions 0,…,s−1 are those of a² and a³: **2s distinct values, independent of x.** Call this set S_a.

**Lemma 2.4.** If 10(s − 1) + 5 ≤ (1 − η₀)b then #𝒯 ≥ (η₀ b)^{s−1}.

*Proof.* Membership of a in 𝒯 depends, for the positions < k + 1, only on a mod b^{k+1}. Build a digit by digit:
digit 0 is b − 1; at step k = 1,…,s−1, Lemma 2.2 gives ≥ b − 10k − 5 ≥ b − 10(s−1) − 5 ≥ η₀b admissible digits,
and every admissible choice keeps the distinctness of positions 0,…,k. Distinct digit sequences give distinct a. ∎

The hypothesis holds for every b (this is (B6) of §7.5): s ≤ (1 − 10δ)(L − 2)/(2 − 10δ) ≤ b(1 − 10δ)/(10 − 50δ) ≤ (1 − 5δ)b/10
(since (1 − 10δ) ≤ (1 − 5δ)², i.e. 0 ≤ 25δ²), so 10(s−1) + 5 ≤ (1 − 5δ)b − 5 ≤ (1 − η₀)b.

(`check.py` §2.1 checks Lemma 2.1 on 2,840 random cases; §2.2 runs the greedy for every b in 7…130 and
150, 180, 210, 240, 300 — all residues mod 2, 3, 5, 6, 30 occur — up to k = ⌊(b−5)/10⌋, and checks at every step
that the actual number of admissible d is ≥ b − (g₂+g₃)·2k − g₅ ≥ b − 10k − 5. The minimum slack is 0, so the
count is attained.)

---

## 3. Exponential sums with an exact rational leading coefficient

Throughout, "an interval" is a set of consecutive integers, and |I| its size. All bounds are explicit.

**Lemma 3.1.** Let β = r/q with gcd(r, q) = 1, q ≥ 1, let Y ≥ 1 and let h run over an interval of Z integers.
Then Σ_h min(Y, 1/(2‖βh‖)) ≤ (Z/q + 1)(Y + q(1 + ln q)) (the term is Y when ‖βh‖ = 0).

*Proof.* Split the h-interval into ≤ ⌈Z/q⌉ ≤ Z/q + 1 blocks of ≤ q consecutive integers. In a block, βh mod 1
takes each value i/q (0 ≤ i < q) at most once, because r is invertible mod q. The value 0 contributes ≤ Y; the
others contribute ≤ Σ_{i=1}^{q−1} 1/(2‖i/q‖) ≤ 2 Σ_{1≤i≤q/2} q/(2i) ≤ q(1 + ln q). ∎

**Lemma 3.2 (divisor bound).** For 0 < ε ≤ 1 and m ≥ 1: τ(m) ≤ C_ε m^ε with C_ε = (1/(ε ln 2))^{π(2^{1/ε})}.

*Proof.* τ(m)/m^ε = ∏_{p^k ∥ m} (k+1)p^{−kε}. If p ≥ 2^{1/ε} then p^{kε} ≥ 2^k ≥ k + 1, factor ≤ 1. If p < 2^{1/ε},
(k+1)p^{−kε} ≤ (k+1)e^{−ck} with c = ε ln 2 ≤ 1; the function (y+1)e^{−cy} on y ≥ 0 has maximum ≤ max(1, (1/c)e^{c−1})
≤ 1/c. There are ≤ π(2^{1/ε}) such primes. ∎

**Lemma 3.3 (van der Corput / Weyl differencing).** For any real function f on an interval I of size Y,
|Σ_{y∈I} e(f(y))|² ≤ Y + 2 Σ_{h=1}^{Y−1} |Σ_{y∈I_h} e(f(y+h) − f(y))|, with I_h = I ∩ (I − h), |I_h| = Y − h.

*Proof.* |Σ|² = Σ_{y,y′∈I} e(f(y′) − f(y)); group by h = y′ − y; the terms h and −h are complex conjugates. ∎

**Lemma 3.4 (quadratic).** Let f(y) = αy² + βy + γ with α ∈ ℚ, β, γ ∈ ℝ, and let q′ = den(2α). For an interval I
of size Y ≥ 1, S = Σ_{y∈I} e(f(y)) satisfies
  |S|²/Y² ≤ 1/Y + 2(1/q′ + 1/Y)(1 + q′(1 + ln q′)/Y).

*Proof.* f(y+h) − f(y) = 2αh·y + (αh² + βh). For an interval J and real c, |Σ_{y∈J} e(cy)| = |sin(πc|J|)/sin(πc)|
≤ min(|J|, 1/(2‖c‖)) since |sin πc| ≥ 2‖c‖. By Lemma 3.3, |S|² ≤ Y + 2Σ_{h=1}^{Y−1} min(Y, 1/(2‖2αh‖)), and
Lemma 3.1 (with 2α = r/q′ reduced, Z = Y − 1) bounds the sum by (Y/q′ + 1)(Y + q′(1 + ln q′)). Divide by Y². ∎

**Lemma 3.5 (cubic).** Let f(y) = αy³ + (lower-degree real polynomial) with α ∈ ℚ, q″ = den(6α), I an interval
of size Y ≥ 1, τ* = max_{m ≤ Y²} τ(m). Then S = Σ_{y∈I} e(f(y)) satisfies
  |S|⁴/Y⁴ ≤ 2/Y² + 8/Y + 16τ*(1/q″ + 1/Y²)(1 + q″(1 + ln q″)/Y).

*Proof.* Lemma 3.3: |S|² ≤ Y + 2Σ_{h=1}^{Y−1}|S_h|, S_h = Σ_{y∈I_h} e(Δ_h f(y)), Δ_h f(y) = f(y+h) − f(y) =
3αh·y² + (linear in y). Then |S|⁴ ≤ 2Y² + 8(Σ_h|S_h|)² ≤ 2Y² + 8(Y−1)Σ_h|S_h|² (Cauchy–Schwarz). Applying the
argument of Lemma 3.4 to S_h (an interval of size ≤ Y; leading coefficient 3αh, so the second difference has
linear coefficient 6αhk): |S_h|² ≤ Y + 2Σ_{k=1}^{Y−1} min(Y, 1/(2‖6αhk‖)) (extending k to Y − 1 and replacing
|I_h| by Y only adds non-negative terms or increases them). So |S|⁴ ≤ 2Y² + 8Y³ + 16Y·Σ_{h,k=1}^{Y−1}
min(Y, 1/(2‖6α·hk‖)). Grouping by m = hk ≤ Y², each m occurring ≤ τ(m) ≤ τ* times, and applying Lemma 3.1 to
6α = r/q″ over m = 1,…,Y²: the double sum is ≤ τ*(Y²/q″ + 1)(Y + q″(1 + ln q″)). Divide by Y⁴. ∎

**Lemma 3.6 (linear).** If β ∈ ℚ with den(β) = q₁ ≥ 2 then |Σ_{z∈I} e(βz + c)| ≤ q₁/2 for every interval I and
real c.

*Proof.* ≤ 1/(2‖β‖) as in Lemma 3.4, and ‖β‖ ≥ 1/q₁. ∎

**Corollary 3.7 (the three bounds used in §6).** Let X ≥ X₀ := b^{b/11} (true for the X of Corollary 1.2 under
(B3)), and assume (B4) of §7.5.
 (a) If f is a cubic polynomial in x with rational leading coefficient α₃ and X^δ ≤ den(α₃) ≤ X^{3−δ}, then
     |Σ_{x∈I} e(f(x))| ≤ X^{1−δ/8} for every interval I of size X.
 (b) If Y ≥ X^{1−δ}/2, f(y) = αy² + βy + γ with α ∈ ℚ and X^{2δ} ≤ den(α) ≤ X^{2−4δ}, then
     |Σ_{y∈I} e(f(y))| ≤ Y·X^{−δ/2} for every interval I of size Y.
*Proof.* (a) q″ = den(6α₃) ∈ [X^δ/6, X^{3−δ}] and τ* ≤ C_ε X^{2ε} = C_ε X^{δ/8} (Lemma 3.2 with m ≤ X²). In Lemma 3.5,
(1/q″ + 1/X²)(1 + q″(1+ln q″)/X) = 1/q″ + (1 + ln q″)/X + 1/X² + q″(1 + ln q″)/X³ ≤ 6X^{−δ} + (1 + 3ln X)X^{−1} +
X^{−2} + (1 + 3 ln X)X^{−δ} ≤ 9(1 + 3 ln X)X^{−δ}. So |S|⁴/X⁴ ≤ 10/X + 144·C_ε(1 + 3 ln X)X^{δ/8−δ} ≤ X^{−δ/2}
by (B4a); take fourth roots. (b) q′ = den(2α) ∈ [X^{2δ}/2, X^{2−4δ}], ln q′ ≤ 2 ln X, X^{1−δ}/2 ≤ Y. In Lemma 3.4:
1/Y ≤ 2X^{δ−1}; 2/q′ ≤ 4X^{−2δ}; 2(1 + ln q′)/Y ≤ 4(1 + 2 ln X)X^{δ−1}; 2/Y ≤ 4X^{δ−1};
2q′(1 + ln q′)/Y² ≤ 8(1 + 2 ln X)X^{2−4δ}/X^{2−2δ}. As X^{δ−1} ≤ X^{−2δ}, the total is ≤ 20(1 + 2 ln X)X^{−2δ} ≤
X^{−δ} by (B4b); take square roots. ∎

(`check.py` §3 tests Lemmas 3.1, 3.4, 3.5 (exact τ*) on random rationals and intervals, and Lemma 3.2 for
ε = 1/2, 1/3, 1/4 and m ≤ 60,000.)

---

## 4. From exponential sums to digit probabilities

Fix a < b^s and the interval 𝒳 of the X values of x (Corollary 1.2); n = n(x) = x·b^s + a. "P" and "E" denote
probability and expectation for x uniform on 𝒳.

**Lemma 4.1 (phase).** For rationals E₂, E₃: E₂n² + E₃n³ = α₃x³ + α₂x² + α₁x + α₀ with
α₃ = b^{3s}E₃, α₂ = b^{2s}(E₂ + 3aE₃), α₁ = b^s(2aE₂ + 3a²E₃), α₀ = a²E₂ + a³E₃.

*Proof.* Expand n² = x²b^{2s} + 2axb^s + a², n³ = x³b^{3s} + 3ax²b^{2s} + 3a²xb^s + a³. (`check.py` §4.1.) ∎

**4.2 Configurations and windows.** A *configuration* is a set J of j ≤ 4 distinct pairs (e, t), e ∈ {2, 3} (the
power), t ≥ 0 (the position). For each power, sort the positions of J of that power; the *gaps* are the differences
of consecutive ones. There are at most 3 gaps in total (Σ_e max(j_e − 1, 0) ≤ 3, with j_e the number of positions of
power e; a power that does not occur contributes none). Let i = i(J) be the least index in {0, 1, 2, 3} such that no gap lies in [D_i, D_{i+1}); it exists
because the four intervals [D_i, D_{i+1}), i = 0..3, are disjoint and there are at most three gaps. The *windows*
of J are the maximal runs of same-power positions whose consecutive gaps are < D_i. A window W has a power e_W, a
top position t_W, a set P_W ⊂ [t_W − w_W, t_W] of positions of J, with width w_W ≤ 3(D_i − 1). For two windows
W, W′ of the same power with t_W < t_{W′}, every position of W′ exceeds every position of W by ≥ D_{i+1}; in
particular t_{W′} − t_W ≥ D_{i+1}. There are d ≤ 4 windows. (For i = 0 every window is a single position, since
gaps are ≥ 1 = D₀.)

The window coordinate is u_W(x) = {n^{e_W}/b^{t_W+1}} ∈ [0, 1) ({·} = fractional part), and u(x) = (u_W(x))_W ∈
[0,1)^d. For h = (h_W) ∈ ℤ^d, h·u(x) ≡ E₂n² + E₃n³ (mod 1) with E_e = Σ_{W: e_W = e} h_W/b^{t_W+1}.

**Lemma 4.2 (top coefficient).** Let J, i, the windows be as above, and h ∈ ℤ^d with every |h_W| < H_i. If some
window of power e has h_W ≠ 0, let W_e be the one among them with the largest t_W, μ_e := t_{W_e} + 1, and
N_e := Σ_{W: e_W = e} h_W·b^{μ_e − 1 − t_W} (only windows with t_W ≤ t_{W_e} have h_W ≠ 0, so N_e is an integer).
Then E_e = N_e/b^{μ_e}, N_e ≠ 0 and gcd(N_e, b^∞) = gcd(h_{W_e}, b^∞) ≤ |h_{W_e}| < H_i.
If no window of power e has h_W ≠ 0, E_e = 0; we then put N_e = 0.

*Proof.* N_e = h_{W_e} + Σ′ h_W b^{μ_e−1−t_W}, where Σ′ runs over the other windows of power e with h_W ≠ 0, all with
μ_e − 1 − t_W ≥ D_{i+1}. For a prime p | b, v_p(b^{D_{i+1}}) ≥ D_{i+1} > log₂ H_i > log₂|h_{W_e}| ≥ v_p(h_{W_e})
(by the definition of D_{i+1}). Hence N_e ≡ h_{W_e} ≢ 0 (mod p^{v_p(h_{W_e})+1}) and v_p(N_e) = v_p(h_{W_e}).
(`check.py` §4.2 tests this on 3,000 random cases including b = 6, 10, 12, 30, 210.) ∎

**4.3 Digit events as boxes.** For a window W and digits c_t (t ∈ P_W), the event "digit_t(n^{e_W}) = c_t for all
t ∈ P_W" holds iff u_W ∈ A_W, where A_W is the union of the b^{w_W+1−#P_W} disjoint intervals
[k/b^{w_W+1}, (k+1)/b^{w_W+1}) over the k < b^{w_W+1} whose base-b digits (k has w_W + 1 digits, padded) at the
places t − (t_W − w_W), t ∈ P_W, are the c_t. Indeed digit_t(m) for t_W − w_W ≤ t ≤ t_W are the digits of
⌊{m/b^{t_W+1}}·b^{w_W+1}⌋. So "digit_t(n^e) = c for all (e, t) ∈ J" is the event u(x) ∈ A := ∏_W A_W, a disjoint
union of K ≤ ∏_W b^{w_W+1} ≤ b^{12D_i} boxes ∏_W [k_W/b^{w_W+1}, (k_W+1)/b^{w_W+1}), each side of length ≥
b^{−3D_i}, and vol(A) = ∏_W b^{−#P_W} = b^{−j}.

**Lemma 4.4 (Fejér kernel).** For an integer H ≥ 1 let F_H(t) = Σ_{|k|<H}(1 − |k|/H)e(kt) = sin²(πHt)/(H sin²(πt))
on ℝ/ℤ. Then F_H ≥ 0, ∫F_H = 1, and for 0 < ρ < 1/2, ∫_{ρ≤|t|≤1/2} F_H(t)dt ≤ 1/(2Hρ).

*Proof.* The identity is the classical Fejér formula (|Σ_{k<H} e(kt)|² = Σ_{|k|<H}(H − |k|)e(kt)). |sin πt| ≥ 2|t|
on |t| ≤ 1/2, so F_H(t) ≤ 1/(4Ht²) and the tail is ≤ 2∫_ρ^∞ dt/(4Ht²) = 1/(2Hρ). (`check.py` §4.4 numerically.) ∎

**Proposition 4.5.** Let J be a configuration with 1 ≤ j ≤ 4 elements, i = i(J), d ≤ 4 windows, and suppose that
Ψ := max_{0 < ‖h‖_∞ < H_i} |X^{−1}Σ_{x∈𝒳} e(h·u(x))| ≤ X^{−δ/8}. Then for all digits c_{(e,t)},
|P(digit_t(n^e) = c_{(e,t)} ∀(e,t) ∈ J) − b^{−j}| ≤ ε_b·b^{−j}, ε_b := 11b^{−10} + 2b^{12D₃+4}(3 + 2 ln H*)⁴X^{−δ/8}.

*Proof.* Let H = H_i, ρ = b^{−3D_i−10}, κ(t) = ∏_W F_H(t_W) on 𝕋^d, τ₀ := 1/(2Hρ) = b^{−13D_i−14}/2. For a box
B = ∏ I_W (arcs of length ℓ_W ≥ b^{−3D_i} ≥ b^{10}ρ) let B^± = ∏ I_W^± where I_W^+ (I_W^−) is the arc with the same
centre and length ℓ_W + 2ρ (ℓ_W − 2ρ).
*Upper:* if u ∈ B, then u − t ∈ B⁺ whenever ‖t_W‖ ≤ ρ for all W, so (1_{B⁺} ∗ κ)(u) ≥ (1 − τ₀)^d ≥ 1 − 4τ₀.
*Lower:* (1_{B⁻} ∗ κ)(u) ≤ 1 always, and if u ∉ B then some u_W ∉ I_W, so u − t ∈ B⁻ forces ‖t_W‖ > ρ and
(1_{B⁻} ∗ κ)(u) ≤ τ₀. Hence 1_{B⁻} ∗ κ − τ₀ ≤ 1_B ≤ (1_{B⁺} ∗ κ)/(1 − 4τ₀).
*Fourier:* for a box B′, (1_{B′} ∗ κ)(u) = Σ_{h∈ℤ^d} \hat{1}_{B′}(h)\hat κ(h)e(h·u), with \hat κ(h) = ∏(1 − |h_W|/H)⁺ ∈
[0, 1], zero unless ‖h‖_∞ < H, and |\hat 1_{B′}(h)| = ∏_W |\hat 1_{I′_W}(h_W)| ≤ ∏_W 1/max(1, |h_W|) (an arc of length
≤ 1 has |\hat 1(0)| ≤ 1 and |\hat 1(k)| ≤ 1/(π|k|) for k ≠ 0). The h = 0 term is vol(B′). Averaging over x:
|E(1_{B′} ∗ κ)(u(x)) − vol(B′)| ≤ Ψ·Σ_{0<‖h‖_∞<H} ∏ 1/max(1,|h_W|) ≤ Ψ(1 + 2Σ_{k=1}^{H} 1/k)^d ≤ (3 + 2 ln H)⁴Ψ =: E_*.
*Sum over the K boxes of A:* vol(B⁺) ≤ vol(B)(1 + 2b^{−10})⁴ and vol(B⁻) ≥ vol(B)(1 − 2b^{−10})⁴ ≥ vol(B)(1 − 8b^{−10}).
P ≤ [b^{−j}(1 + 2b^{−10})⁴ + K E_*]/(1 − 4τ₀) ≤ b^{−j}(1 + 10b^{−10}) + 2K E_* (using τ₀ ≤ b^{−14}), and
P ≥ b^{−j}(1 − 8b^{−10}) − K E_* − Kτ₀ with Kτ₀ ≤ b^{12D_i − 13D_i − 14} ≤ b^{−j}b^{−10}. Finally
2K E_* ≤ 2b^{12D₃}(3 + 2 ln H*)⁴X^{−δ/8} ≤ b^{−j}·2b^{12D₃+4}(3 + 2 ln H*)⁴X^{−δ/8} (j ≤ 4). ∎

Note that ε_b depends on a only through X ≥ X₀, and ε_b ≤ 11b^{−10} + 2b^{12D₃+4}(3 + 2 ln H*)⁴X₀^{−δ/8} =: ε̄_b
→ 0 (D₃ = O((log b)³), X₀ = b^{b/11}).

---

## 5. The genericity conditions on the low part a

**5.1 The list 𝓛.** For every configuration J with all positions in [0, 3L) (both powers allowed), with its level
i = i(J) and windows (§4.2), every h ∈ ℤ^d with ‖h‖_∞ < H_i such that **both** N₂ ≠ 0 and N₃ ≠ 0 (Lemma 4.2), and
c ∈ {1, 2}, put μ = max(μ₂, μ₃) and
  (A, B) = (c·N₂·b^{μ−μ₂}, 3N₃·b^{μ−μ₃}).
𝓛 is the set of all these pairs. It does not depend on a. Its size is ≤ Σ_{j≤4}(6L)^j·(2H* + 1)⁴·2 ≤ 𝒩.
By Lemma 4.2: if μ = μ₂ then gcd(A, b^∞) = gcd(cN₂, b^∞) ≤ 2H*, and if μ = μ₃ then gcd(B, b^∞) ≤ 3H*. So
(∗) min(gcd(A, b^∞), gcd(B, b^∞)) ≤ 3H* for every (A, B) ∈ 𝓛.

The genericity conditions are: **gcd(A + aB, b^∞) ≤ b^λ for all (A, B) ∈ 𝓛** (for A + aB = 0 the left side is
read as +∞, so the condition includes A + aB ≠ 0). These are the only conditions on a besides a ∈ 𝒯.

**Lemma 5.2.** Let d | b^∞ (i.e. every prime factor of d divides b) and A, B integers satisfying (∗). The number
of a ∈ ℤ/dℤ with d | A + aB is 0 or gcd(B, d), and in the second case gcd(B, d) ≤ 3H*.

*Proof.* aB ≡ −A (mod d) is solvable iff g := gcd(B, d) divides A, and then has exactly g solutions mod d. Then
g | gcd(A, B) and every prime factor of g divides b, so g ≤ gcd(A, b^∞) and g ≤ gcd(B, b^∞); by (∗) g ≤ 3H*.
(`check.py` §5.1.) ∎

**Lemma 5.3 (a generic greedy a exists).** Assume (B1), (B2). There is a ∈ 𝒯 satisfying all the genericity
conditions.

*Proof.* Let G = b^λ. If F := A + aB is 0 or has gcd(F, b^∞) > G, there is d | b^∞ with d | F and G < d ≤ G·b:
if F = 0 take d = p^k for a prime p | b, the least power of p exceeding G; otherwise multiply the prime factors of
gcd(F, b^∞) (with multiplicity) one at a time and stop at the first partial product exceeding G (each factor is
≤ b). The number of d | b^∞ with d ≤ Gb is ≤ ∏_{p|b}(log₂(Gb) + 1) ≤ ((λ+1)log₂ b + 1)^{ω(b)} ≤ (2b²)^{log₂ b}
(as λ ≤ b). For each such d, by Lemma 5.2 the a < b^s with d | A + aB lie in ≤ 3H* residue classes mod d, each
containing ≤ b^s/d + 1 ≤ b^{s−λ} + 1 ≤ 2b^{s−λ} integers in [0, b^s) (λ ≤ s). Hence the number of a < b^s that
violate some condition is ≤ 𝒩·(2b²)^{log₂ b}·6H*·b^{s−λ}. By Lemma 2.4, #𝒯 ≥ (η₀b)^{s−1} = b^s·η₀^{s−1}/b. The
violators are fewer than #𝒯 as soon as λ ln b > ln(6bH*𝒩) + (log₂ b)ln(2b²) + (s − 1)ln(1/η₀), which holds by the
definition of λ (λ ln b ≥ Λ) and s − 1 ≤ b/10 (§2). ∎

**Fix a ∈ 𝒯 given by Lemma 5.3 from now on.** a ≡ −1 (mod b), so gcd(a, b^∞) = 1.

**Corollary 5.4.** For every configuration J ⊂ {2,3} × [0, 3L), every h with 0 < ‖h‖_∞ < H_{i(J)}, and c ∈ {1, 2},
with N₂, N₃, μ_e from Lemma 4.2 and μ := max of the μ_e that are defined, the integer
F_c := c·N₂·b^{μ−μ₂} + 3a·N₃·b^{μ−μ₃} (a term is omitted when its N_e = 0) is non-zero and satisfies
gcd(F_c, b^∞) ≤ b^λ.

*Proof.* If both N_e ≠ 0, this is the genericity condition for (cN₂b^{μ−μ₂}, 3N₃b^{μ−μ₃}) ∈ 𝓛. If only N₂ ≠ 0,
F_c = cN₂ and gcd ≤ 2H* ≤ b^λ. If only N₃ ≠ 0, F_c = 3aN₃ and gcd(3aN₃, b^∞) = gcd(3N₃, b^∞) ≤ 3H* ≤ b^λ (Lemma 4.2,
gcd(a, b^∞) = 1; b^λ ≥ e^Λ ≥ 12bH*). ∎

---

## 6. The exponential sums are small for every relevant frequency

**Lemma 6.1 (parameters).** s + λ ≤ (1 − 10δ)T₀; in particular s ≤ T₀.

*Proof.* By the definition of s, (2 − 10δ)s ≤ (1 − 10δ)(L − 2) − λ, i.e. s + λ ≤ (1 − 10δ)(L − 2 − s) ≤ (1 − 10δ)T₀
(Corollary 1.2). ∎

**The good positions.** 𝒢 := {(2, t) : t_lo ≤ t ≤ t₂hi} ∪ {(3, t) : t_lo ≤ t ≤ t₃hi}.

**Proposition 6.2.** For every configuration J ⊂ 𝒢 and every h ∈ ℤ^d with 0 < ‖h‖_∞ < H_{i(J)}:
|Σ_{x∈𝒳} e(h·u(x))| ≤ X^{1−δ/8}. Consequently (Proposition 4.5) every joint digit event on J has probability
b^{−j}(1 + ϑε_b) with |ϑ| ≤ 1.

*Proof.* h·u(x) ≡ E₂n² + E₃n³ (mod 1) with E_e = N_e/b^{μ_e} (Lemma 4.2), so by Lemma 4.1 the sum is
Σ_x e(α₃x³ + α₂x² + α₁x + α₀). With μ, F₁, F₂ as in Corollary 5.4 (F₂ = F_{c=1}, F₁ = F_{c=2}):
  α₃ = N₃/b^{μ₃−3s} (α₃ = 0 if N₃ = 0),  α₂ = F₂/b^{μ−2s},  α₁ = a·F₁/b^{μ−s}.
(Indeed α₂ = b^{2s}(N₂b^{−μ₂} + 3aN₃b^{−μ₃}) = b^{2s−μ}F₂, and α₁ = ab^s(2N₂b^{−μ₂} + 3aN₃b^{−μ₃}) = ab^{s−μ}F₁.)
Facts used below:
 (i) μ ≥ t_lo + 1 ≥ s + λ + 5δT₀ + 2, since μ − 1 is a position of J ⊂ 𝒢.
 (ii) μ₂ ≤ t₂hi + 1 ≤ 2s + (2 − 4δ)T₀ and μ₃ ≤ t₃hi + 1 ≤ 3s + (3 − δ)T₀.
 (iii) If N₃ ≠ 0: den(α₃) ≤ b^{max(0, μ₃−3s)}, and if μ₃ > 3s then den(α₃) ≥ b^{μ₃−3s}/gcd(N₃, b^∞) ≥ b^{μ₃−3s}/H*.
 (iv) den(α₂) ≤ b^{max(0, μ−2s)}; if μ ≥ 2s then den(α₂) ≥ b^{μ−2s}/gcd(F₂, b^∞) ≥ b^{μ−2s−λ} (Cor. 5.4).
 (v) μ > s by (i); den(α₁) ≤ b^{μ−s} and den(α₁) ≥ b^{μ−s}/gcd(aF₁, b^∞) ≥ b^{μ−s−λ} (Cor. 5.4, gcd(a, b^∞) = 1).
The three cases below are exhaustive.

*Case 1: den(α₃) ≥ X^δ.* Then N₃ ≠ 0 and μ₃ > 3s, and by (ii)–(iii) den(α₃) ≤ b^{μ₃−3s} ≤ b^{(3−δ)T₀} = X^{3−δ}.
Corollary 3.7(a) gives |Σ| ≤ X^{1−δ/8}.

*Case 2: den(α₃) < X^δ and den(α₂) ≥ X^{4δ}.* Let q₃ = den(α₃). For each r mod q₃, the x ≡ r (mod q₃) in 𝒳 are
x = q₃y + r with y in an interval of size Y_r ≥ X/q₃ − 1 ≥ X^{1−δ} − 1 ≥ X^{1−δ}/2. Since α₃q₃ ∈ ℤ, every
y-coefficient of α₃(q₃y + r)³ is an integer, so modulo 1 the phase equals α₂q₃²·y² + β_r y + γ_r with real β_r, γ_r.
The leading coefficient α := α₂q₃² has den(α) ≥ den(α₂)/q₃² ≥ X^{4δ}/X^{2δ} = X^{2δ} and den(α) ≤ den(α₂) ≤
b^{max(0,μ−2s)}. If μ = μ₂ then μ − 2s ≤ (2 − 4δ)T₀ by (ii). Otherwise μ = μ₃ and N₃ ≠ 0; either μ₃ ≤ 3s, so
μ − 2s ≤ s, or μ₃ > 3s and (iii) gives b^{μ₃−3s}/H* < X^δ, so μ − 2s < s + δT₀ + log_b H*; by (B3) and s ≤ T₀,
both are ≤ (2 − 4δ)T₀. Hence den(α) ≤ X^{2−4δ}, Corollary 3.7(b) applies to every class, and
|Σ| ≤ Σ_r Y_r·X^{−δ/2} = X^{1−δ/2} ≤ X^{1−δ/8}.

*Case 3: den(α₃) < X^δ and den(α₂) < X^{4δ}.* By (iv), μ < 2s + 4δT₀ + λ (if μ ≥ 2s then b^{μ−2s−λ} ≤ den(α₂) <
b^{4δT₀}; if μ < 2s it is trivial). Let Q = lcm(den α₃, den α₂) < X^{5δ}. Write x = Qz + ρ (ρ mod Q, z in an
interval). As α₃Q, α₂Q ∈ ℤ, all z-coefficients of α₃(Qz+ρ)³ and α₂(Qz+ρ)² are integers, so the phase is
≡ α₁Q·z + c_ρ (mod 1). Let q₁ = den(α₁Q). By (v) and (i), q₁ ≥ den(α₁)/Q > b^{μ−s−λ−5δT₀} ≥ b², and
q₁ ≤ den(α₁) ≤ b^{μ−s} < b^{s+4δT₀+λ}. Lemma 3.6 on each class: |Σ| ≤ Q·q₁/2 < b^{5δT₀}·b^{s+λ+4δT₀}/2 ≤
b^{(1−δ)T₀}/2 < X^{1−δ/8}, using s + λ ≤ (1 − 10δ)T₀ (Lemma 6.1). ∎

**Remark (why conditions of this kind are needed).** For a configuration with one window in each power, both with
the same top position in [s, 2s) (so μ₂ = μ₃ = μ), α₃, α₂ ∈ ℤ and α₁ = a(2N₂ + 3aN₃)/b^{μ−s}. If b^{μ−s} divided 2N₂ + 3aN₃ (a special a, determined
modulo b^{μ−s}/gcd(3N₃, ·)), α₁ would be an integer, the sum would be X, and the two digit strings would be
correlated (the sketch's "a ≡ 2/3" phenomenon: modulo b^{2s}, n² ≡ a² + 2a·xb^s and n³ ≡ a³ + 3a²·xb^s). The
conditions of §5 exclude every such a (they are sufficient, not necessary), with a b^λ = b^{O(b/log b)}
tolerance that costs only O(λ) positions.

---

## 7. Counting distinct values

**7.1 Good positions are real digit positions.** For n ∈ I_b, n ≥ b^{L−1}, so ℓ(n²) ≥ 2L − 1 and ℓ(n³) ≥ 3L − 2.
By T₀ ≤ L − s: t₂hi ≤ 2s + (2 − 4δ)T₀ − 1 ≤ 2L − 1 − 4δT₀ ≤ 2L − 2 and t₃hi ≤ 3L − 1 − δT₀ ≤ 3L − 3 (δT₀ ≥ 2 by
(B3)). So every (e, t) ∈ 𝒢 is a position of an actual digit of n^e, listed by `Nat.digits`. The controlled
positions 0,…,s−1 are also actual positions (s < 2L − 1).

**7.2 Size of 𝒢.** g := #𝒢 = (t₂hi − t_lo + 1) + (t₃hi − t_lo + 1). With t₂hi ≥ 2s + (2 − 4δ)T₀ − 2,
t₃hi ≥ 3s + (3 − δ)T₀ − 2, t_lo ≤ s + λ + 5δT₀ + 2:
g ≥ 3s + (5 − 15δ)T₀ − 2λ − 6 ≥ 3s + (5 − 15δ)(L − 2 − s) − 2λ − 6 ≥ 5L − 2s − 15δ(L − s) − 2λ − 16
≥ b − 2s − 15δ(L − s) − 2λ − 16, using T₀ ≥ L − 2 − s and 5L = b + 3 − t ≥ b. Also g ≤ 5L ≤ b + 3.
The discarded positions are: square positions s,…,t_lo − 1 and t₂hi + 1,…,ℓ(n²) − 1; cube positions s,…,t_lo − 1
and t₃hi + 1,…,ℓ(n³) − 1; in total ≤ 15δ(L − s) + 2λ + 19 ≤ 0.00151b + o(b) positions
(15δ(0.2 − σ*) = 0.0015075…).

**7.3 Bonferroni.** Let D(x) be the number of distinct values among the digits of n² and n³ (= `distinctLetters b n`).
S_a (§2) has 2s values. For v ∉ S_a let c_v(x) = #{(e, t) ∈ 𝒢 : digit_t(n^e) = v}. Then
D(x) ≥ 2s + Σ_{v∉S_a} 1[c_v ≥ 1] ≥ 2s + Σ_{v∉S_a} Σ_{j=1}^{4} (−1)^{j+1} C(c_v, j),
the second step by Σ_{j=1}^{4}(−1)^{j+1}C(c, j) = 1[c ≥ 1] − C(c − 1, 4)·1[c ≥ 1] ≤ 1[c ≥ 1] (standard identity
Σ_{j=0}^{m}(−1)^j C(c, j) = (−1)^m C(c−1, m) for c ≥ 1; `check.py` §6.1). Now E C(c_v, j) = Σ_{J ⊂ 𝒢, #J = j}
P(digit_t(n^e) = v ∀(e, t) ∈ J) ∈ [1 − ε_b, 1 + ε_b]·C(g, j)b^{−j} by Proposition 6.2. Hence
E D ≥ 2s + (b − 2s)·[Σ_{j=1}^{4}(−1)^{j+1}C(g, j)b^{−j} − ε_b Σ_{j=1}^{4}C(g, j)b^{−j}].
With γ := g/b ≤ 1 + 3/b: Σ_j C(g, j)b^{−j} ≤ (1 + 1/b)^g ≤ e^{1+3/b} ≤ 3; C(g, 1)/b = γ, C(g, 2)/b² ≤ γ²/2,
C(g, 3)/b³ ≥ (g³ − 3g²)/(6b³) = γ³/6 − γ²/(2b), C(g, 4)/b⁴ ≤ γ⁴/24. So the bracket is ≥ P₄(γ) − 1/b − 3ε_b with
P₄(γ) := γ − γ²/2 + γ³/6 − γ⁴/24, which is increasing on [0, 1.5] (P₄′(γ) = 1 − γ + γ²/2 − γ³/6 > 0 there).

**7.4 The numbers.** Let σ* = (1 − 10δ)/(10 − 50δ) = 0.0994975… Using b/5 ≤ L ≤ (b + 3)/5 and the definition of s:
σ_lo := σ* − (λ/b)/(2 − 10δ) − 3/b ≤ s/b ≤ σ* + 1/b =: σ_hi, and
γ ≥ γ_lo := 1 − 2σ_hi − 15δ(0.2 + 0.6/b − σ_lo) − 2λ/b − 16/b.
The function f(σ, γ) := 2σ + (1 − 2σ)(P₄(γ) − 1/b − 3ε_b) is increasing in σ (its σ-derivative is 2 − 2(P₄ − …) ≥ 0
since P₄ ≤ 1 on [0, 1.5]) and in γ; so E D/b ≥ f(σ_lo, γ_lo). Under (B2), (B5) (λ/b ≤ 10⁻⁴, 1/b ≤ 10⁻⁶,
ε_b ≤ ε̄_b ≤ 10⁻⁶) this gives (`check.py` §7, which evaluates f(σ_lo, γ_lo) at the worst admissible values):

  **E D ≥ 0.6378·b > 0.635·b = θ·b > 0.63213·b > (1 − 1/e)·b.**

(As b → ∞ the bound tends to 2σ* + (1 − 2σ*)P₄(1 − 2σ* − 15δ(0.2 − σ*)) = 0.637984…; the sketch's 0.638613 is the
δ → 0 limit.)

**7.5 Conditions defining B.** Each of the following holds for all sufficiently large b, and B is the least b₀
such that all hold for every b ≥ b₀ with b mod 5 ≠ 1:
- (B1) b ≥ 64 (Lemma 1.1).
- (B2) λ ≤ 10⁻⁴·b and λ ≤ s. [λ = Λ/ln b + O(1) with Λ = (b/10)ln 250 + O((log b)⁴), so λ/b ~ (ln 250)/(10 ln b) ≈ 0.552/ln b → 0.]
- (B3) L − 2 − s ≥ b/11 (so X ≥ X₀ = b^{b/11}, b^{L−1−s} ≥ 3, X^{1−δ} ≥ 2, δT₀ ≥ 2), and
  log_b H* = 16D₃ + 24 ≤ (1 − 5δ)·b/11 (so s + δT₀ + log_b H* ≤ (2 − 4δ)T₀, given s ≤ T₀ and T₀ ≥ b/11).
  [L − 2 − s ≥ b(0.2 − σ*) − 3 ≈ 0.1005b; D₃ = O((log b)³).]
- (B4) For all X ≥ X₀: (a) 10/X + 144·C_ε(1 + 3 ln X)X^{δ/8−δ} ≤ X^{−δ/2}; (b) 20(1 + 2 ln X)X^{−2δ} ≤ X^{−δ}.
  [Both left/right ratios are decreasing in X once X is large and tend to 0.]
- (B5) 1/b ≤ 10⁻⁶ and ε̄_b = 11b^{−10} + 2b^{12D₃+4}(3 + 2 ln H*)⁴X₀^{−δ/8} ≤ 10⁻⁶.
  [log_b of the second term is 12D₃ + 4 + O(log log b) − δb/88 → −∞.]
- (B6) the hypothesis of Lemma 2.4, 10(s − 1) + 5 ≤ (1 − η₀)b: automatic (§2).
All are effective. The binding one is (B4a), through C_ε = (16000/ln 2)^{π(2^{16000})}: it needs roughly
(3δ/8)·ln X₀ ≥ ln C_ε, i.e. b·ln b ≳ c·2^{16000} with c of the order of 30 (a scale estimate with π(M) ≈ M/ln M, not a certified
cutoff); so B is of the order of 2^{16000} (estimate, not verified). (This size is an artefact of
the crude divisor bound; nothing here tries to make B small.)

**7.6 Conclusion.** For b ≥ B with b mod 5 ≠ 1, take a from Lemma 5.3. By 7.3–7.4, E D ≥ θb for x uniform on 𝒳,
so some x ∈ 𝒳 has D(x) ≥ θb. Then n = x·b^s + a ∈ I_b (Corollary 1.2), i.e. ℓ_b(n²) + ℓ_b(n³) = b, n < b^L (Lemma
1.1), and the digits of n², n³ take ≥ θb distinct values. This proves the theorem with θ = 0.635, hence `conj6`
(§0). ∎

---

## Appendix: what is cited

Nothing. Every inequality used is proved above: Weyl differencing (Lemma 3.3), the reciprocal-sum lemma (3.1), the
divisor bound (3.2), the Fejér kernel (4.4, whose closed form is the elementary identity quoted there), linear
congruences (5.2), and Bonferroni (7.3). In particular no major-arc form of Weyl's inequality and no
Erdős–Turán–Koksma inequality is used: the leading coefficients are exact rationals whose denominators are read off
from b-adic valuations, and the smoothing is done by hand.
