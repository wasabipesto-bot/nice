# Conjecture 10: a proof

Written 2026-12-03 (06:00–06:31 UTC); second version of the same day after three independent readings (three
points repaired, none in the argument of §§1–8: integer lengths said in §4; a wrong remark on the order of E_tot in
§0; §9's monotonicity claim replaced by a direct proof; the first version is kept as `PROOF-v1.md`). Machine checks: `check.py` (run `nice -n 19 python3 -I -u check.py`, output
`check_out.txt`). Changes from the proposed route and the weak points: `NOTES.md`.

## 0. Statement, the Lean target, notation

**Theorem.** Let c = 0.79 (any c < √(2/π) = 0.79788… works with a larger B) and k₀ = 36369 (§9). For every
b = 2ᵏ with k ≥ k₀ and 4 ∤ k,

  #{n ∈ A_b : S(n) = b/2} ≥ c·|A_b|/√b,

where S(n) is the number of base-b digits of n² and of n³ (counted with multiplicity, leading digits included) that
are < b/2, I_b = {n : ℓ_b(n²) + ℓ_b(n³) = b} and A_b = {n ∈ I_b : n² + n³ ≡ b(b−1)/2 (mod b−1)}. In fact, for
k ≥ 720 with 4 ∤ k and (B2) of §9, |P_{n∈A_b}(S(n) = b/2) − P(S_mod = b/2)| ≤ E_tot = O((log b)^{28}b^{−2}) and
√(2/(π(b+1)))(1 − 16·705²/(b − 2820)) ≤ P(S_mod = b/2) ≤ √(2/(π(b − 2820))), so P(S = b/2) ~ √(2/(πb)) (§8).

**The theorem is exactly `conj10`** (`Statements.lean` l.224–233, definitions in `Basic.lean`).
(i) `powTwoFamily = {b | ∃ k, 3 ≤ k ∧ ¬ 4 ∣ k ∧ b = 2^k}`; we take B := 2^{k₀}. Since k ↦ 2ᵏ is increasing, b ∈
`powTwoFamily` with B ≤ b means b = 2ᵏ, 4 ∤ k, k ≥ k₀.
(ii) `A b = sieveRoots b 2 3 = (lengthRoots b 2 3).filter (DigitSumOK b 2 3)`, `lengthRoots b 2 3 =
(Finset.range (b ^ rootBound b 2 3)).filter (fun n => len b (n^2) + len b (n^3) = b)`, `rootBound b 2 3 =
(b − 2)/5 + 1` (natural division) = ⌊(b+3)/5⌋ = L. By Lemma 1.1 every n with ℓ(n²) + ℓ(n³) = b is < b^L, so the
range cut loses nothing: `I b` = I_b. `len b x = (Nat.digits b x).length` = ℓ_b(x).
(iii) `DigitSumOK b 2 3 n` is `n^2 + n^3 ≡ b*(b−1)/2 [MOD b−1]`. b(b−1) is even, so the natural division is exact,
and b(b−1)/2 = (b/2)(b−1) ≡ 0 (mod b−1) because b/2 is an integer. So A_b = {n ∈ I_b : (b−1) | n² + n³}.
(iv) `lowHalfCount b n = (word b 2 3 n).countP (· < b/2)` with `word b 2 3 n = Nat.digits b (n^2) ++ Nat.digits b (n^3)`:
the digits of n² and n³ at positions 0,…,ℓ−1, without leading zeros, i.e. exactly S(n). The natural division
b/2 = 2^{k−1} is exact. (v) `conj10` asks for real c > 0 and B with c·|A_b|/√b ≤ #{n ∈ A_b : lowHalfCount = b/2};
this is the displayed inequality. Hence the theorem implies `conj10` with c = 0.79, B = 2^{k₀}.

**Notation.** b = 2ᵏ, k ≥ 6, 4 ∤ k (so b ≥ 64 and b mod 5 ∈ {2, 3, 4}). e(x) = exp(2πix). ‖x‖ = distance from x to the
nearest integer; ‖mx‖ ≤ |m|·‖x‖ for m ∈ ℤ; ‖x + y‖ ≤ ‖x‖ + ‖y‖. digit_i(N) = ⌊N/bⁱ⌋ mod b. A rational's
*denominator* is its reduced denominator; it is *dyadic* if that is a power of 2. #X is the size of a finite set.
For a finite set X and a function f, E_{x∈X} f = (1/#X)Σ_{x∈X} f(x), P likewise.

---

## 1. I_b and A_b

**Lemma 1.1** (C6 `PROOF.md` Lemma 1.1, proof repeated). Let b ≥ 64, b mod 5 ≠ 1, L = ⌊(b+3)/5⌋, t = b − (5L − 3)
∈ {0,1,2,3}, β₀ = b^{L−1}, β₁ = b^{L−2/3}, β₂ = b^{L−1/2}, β₃ = b^{L−1/3}, β₄ = b^L. Then
I_b = {n ∈ ℤ : β_t ≤ n < β_{t+1}}; on I_b the lengths w₂ := ℓ(n²) = 2L − 1 + [β₂ ≤ β_t] and
w₃ := ℓ(n³) = 3L − 2 + [β₁ ≤ β_t] + [β₃ ≤ β_t] do not depend on n; and β_{t+1}/β_t ≥ b^{1/6} ≥ 2.
If b mod 5 = 1, I_b = ∅.

*Proof.* ℓ(m) ≥ j iff m ≥ b^{j−1}. If n < b^{L−1}, ℓ(n²) + ℓ(n³) ≤ 5L − 5 < 5L − 3 ≤ b; if n ≥ b^L the total is
≥ 5L + 2 > b (5L = b + 3 − t ≥ b). For b^{L−1} ≤ n < b^L,
ℓ(n²) = 2L − 1 + [n ≥ β₂], ℓ(n³) = 3L − 2 + [n ≥ β₁] + [n ≥ β₃], total 5L − 3 + #{i ∈ {1,2,3} : n ≥ β_i}, which
equals b = 5L − 3 + t iff β_t ≤ n < β_{t+1}; on that range the indicators are constant. The ratios β_{i+1}/β_i are
b^{1/3}, b^{1/6}, b^{1/6}, b^{1/3}. If b ≡ 1 (mod 5), L = (b − 1)/5, the totals on [b^{L−1}, b^L) are
5L − 3,…,5L = b − 4,…,b − 1, below b^{L−1} at most b − 6 and from b^L on at least b + 1: I_b = ∅. ∎

For b = 2ᵏ: 2ᵏ mod 5 = 2, 4, 3, 1 for k ≡ 1, 2, 3, 0 (mod 4), so **4 | k ⟺ b ≡ 1 (mod 5) ⟺ I_b = ∅**; these
are exactly the k that `conj10` excludes (for them A_b = ∅ and the inequality is 0 ≤ 0 anyway).
(`check.py` §0/§1: I_b by brute force at b = 8 and b = 16 (empty); for k = 5, 6, 7, 9, 10, 11 the endpoints of I_b
by exact integer sixth roots, constancy of w₂, w₃, and the Lean range.)

**Notation for the rest.** N₂ := ⌈β_{t+1}⌉, so max I_b = N₂ − 1 < β_{t+1}. R := {r ∈ ℤ/(b−1) : r²(r+1) ≡ 0};
A_b = ⋃_{r∈R} A_r with A_r := {n ∈ I_b : n ≡ r (mod b−1)}; 0 ∈ R. M_r := #A_r, and n₁(r) := min A_r.

**Lemma 1.2.** For b ≥ 64 and every r ∈ ℤ/(b−1): M_r ≥ β_{t+1}/(4b) (≥ 1); n₁(r) < 4b·M_r;
b^{w₂} ≤ 16b³M_r² and b^{w₃} ≤ 64b⁴M_r³. A_r = {n₁(r) + (b−1)m : 0 ≤ m < M_r}.

*Proof.* #I_b ≥ β_{t+1} − β_t − 1 ≥ β_{t+1}/2 − 1 (Lemma 1.1, β_t ≤ β_{t+1}/2). An interval of N consecutive
integers contains ≥ ⌊N/(b−1)⌋ ≥ N/(b−1) − 1 members of each class, so M_r ≥ (β_{t+1}/2 − 1)/(b−1) − 1 ≥
β_{t+1}/(2b) − 2 ≥ β_{t+1}/(4b), the last step because β_{t+1} ≥ b^{L−1} ≥ 8b (L ≥ 13 for b ≥ 64). Then
n₁ ≤ max I_b < β_{t+1} ≤ 4bM_r. For any n ∈ I_b, b^{w_e − 1} ≤ n^e < β_{t+1}^e, so b^{w₂} ≤ bβ_{t+1}² ≤ 16b³M_r²
and b^{w₃} ≤ bβ_{t+1}³ ≤ 64b⁴M_r³. The last statement is the definition of a residue class in an interval. ∎

(`check.py` §6 checks the three inequalities with exact integers for k = 6, 7, 9, 10, 11.)

So A_b ≠ ∅ and all probabilities below are over n uniform on A_b.

---

## 2. The exact Fourier expansion

**Lemma 2.1 (DFT of a digit-product function).** Let w ≥ 1, f₀,…,f_{w−1} : {0,…,b−1} → ℂ, and
F(N) := ∏_{i<w} f_i(digit_i N) for N ∈ {0,…,b^w − 1}. For h ∈ ℤ put α = h/b^w and
F̂(h) := b^{−w}Σ_N F(N)e(−hN/b^w). Then F̂(h) = ∏_{i<w} φ_i(bⁱα) with φ_i(t) := (1/b)Σ_{d<b} f_i(d)e(−dt), and
F(N) = Σ_{h=0}^{b^w−1} F̂(h)e(hN/b^w) for every N < b^w.

*Proof.* N ↔ (d₀,…,d_{w−1}) is a bijection, N = Σd_ibⁱ, and e(−hN/b^w) = ∏_i e(−d_i·bⁱα); the sum over N factorises.
The inversion formula is the finite Fourier inversion on ℤ/b^wℤ. ∎ (`check.py` §2: direct DFT against the product
for b = 4, 6, 8, w = 2, 3.)

φ_i is 1-periodic. Write α = h/b^w = Σ_{j=1}^w a_j b^{−j} (a_j = the digits of h, a₁ the most significant). Then
bⁱα ≡ Σ_{j>i} a_j b^{i−j} (mod 1) ∈ [a_{i+1}/b, (a_{i+1}+1)/b): **the factor at position i is governed by the
fractional digit a_{i+1} of α**: low positions of N ↔ leading digits of α; high positions ↔ trailing digits.

**2.2 The characteristic function.** Fix θ ∈ ℝ, f(d) := e(θ·[d < b/2]), μ := (1 + e(θ))/2 (|μ| ≤ 1), and
φ(t) := (1/b)Σ_{d<b} f(d)e(−dt), φ₁(t) := (1/b)Σ_{d<b}e(−dt). Note φ(0) = μ (b/2 digits are < b/2) and φ₁(0) = 1.
For e ∈ {2,3} let F_e(N) := ∏_{i<w_e} f(digit_i N). For n ∈ I_b, n^e < b^{w_e} and digit_i(n^e), i < w_e, are the
digits listed by `Nat.digits`, so e(θS(n)) = F₂(n²)F₃(n³). By Lemma 2.1,

  χ(θ) := E_{n∈A_b} e(θS(n)) = Σ_{h₂<b^{w₂}} Σ_{h₃<b^{w₃}} F̂₂(h₂)F̂₃(h₃)·Z(h),
  Z(h) := E_{n∈A_b} e(α₂n² + α₃n³), α_e := h_e/b^{w_e},  F̂_e(h_e) = ∏_{i<w_e} φ(bⁱα_e).

(The sum is finite and exact; no smoothing.)

**2.3 The model.** Fix an integer D (D = 705 from §7 on) with 4D < b and 2D ≤ w₂. For e ∈ {2,3} the *edge* positions
are 𝓔_e := [0, D) ∪ [w_e − D, w_e) and the *middle* positions 𝓜_e := [D, w_e − D); #𝓔₂ + #𝓔₃ = 4D and
#𝓜₂ + #𝓜₃ = w₂ + w₃ − 4D = b − 4D =: M′ (even). Let S_edge(n) := Σ_e Σ_{i∈𝓔_e}[digit_i(n^e) < b/2] ∈ [0, 4D]. On
the product space A_b × {0,1}^{M′} with the uniform measure let S_mod(n, ε) := S_edge(n) + Σ_l ε_l. Then
S_edge and Y := Σε_l ~ Bin(M′, 1/2) are independent and

  χ_mod(θ) := E e(θS_mod) = μ^{M′}·E_{n∈A_b} e(θS_edge(n)) = Σ_h F̂₂^m(h₂)F̂₃^m(h₃)Z(h),
  F̂_e^m(h_e) := ∏_{i∈𝓔_e} φ(bⁱα_e)·∏_{i∈𝓜_e} μφ₁(bⁱα_e),

the last identity by Lemma 2.1 applied to F_e^m(N) := ∏_{i∈𝓔_e} f(digit_i N)·∏_{i∈𝓜_e} μ (whose middle local
functions are the constant μ, with transform μφ₁), since μ^{M′}e(θS_edge(n)) = F₂^m(n²)F₃^m(n³).

**Goal of §§3–7:** sup_θ |χ(θ) − χ_mod(θ)| ≤ E_tot = O((log b)^{O(1)}b^{−2}) (Proposition 7.3).

---

## 3. Local factors

**Lemma 3.1 (envelope).** Let g(a) := min(1, 1/min(a, b−1−a)) for a ∈ {0,…,b−1} (1/0 := ∞) and
G := Σ_a g(a). If t ∈ [a/b, (a+1)/b) (mod 1) then |φ(t)| ≤ g(a) and |μφ₁(t)| ≤ g(a). Moreover
1 ≤ G ≤ 2 ln b + 4. Consequently |F̂_e(h)|, |F̂_e^m(h)| ≤ Γ_e(h) := ∏_{j=1}^{w_e} g(a_j(h)).

*Proof.* |φ| ≤ 1 and |φ₁| ≤ 1 trivially. φ(t) = (1/b)[e(θ)Σ_{d<b/2}e(−dt) + Σ_{b/2≤d<b}e(−dt)] and each geometric
sum of consecutive terms has modulus |sin(πt·b/2)/sin(πt)| ≤ 1/|sin πt| ≤ 1/(2‖t‖); so |φ(t)| ≤ 1/(b‖t‖);
|φ₁(t)| = |sin(πbt)|/(b|sin πt|) ≤ 1/(2b‖t‖). If a ≤ b/2 − 1 then t ∈ [a/b, 1/2) and ‖t‖ ≥ a/b; if a ≥ b/2 then
1 − t > (b−1−a)/b and ‖t‖ ≥ (b−1−a)/b. So ‖t‖ ≥ min(a, b−1−a)/b and both bounds give ≤ 1/min(a, b−1−a).
G = 2Σ_{j=0}^{b/2−1} min(1, 1/j) = 2(1 + H_{b/2−1}) ≤ 2(2 + ln(b/2)) ≤ 2 ln b + 4 (H_m ≤ 1 + ln m), and G ≥ g(0) = 1.
The last claim: by §2 the factor at position i has its argument in [a_{i+1}/b, (a_{i+1}+1)/b). ∎

**Lemma 3.2 (ρ).** Let b ≥ 64, ρ := 0.96. If ‖t‖ ≥ 1/(3b) then |φ(t)| ≤ ρ and |μφ₁(t)| ≤ ρ.

*Proof.* By the proof of 3.1, |φ(t)| ≤ ψ(t) := (2/b)|sin(πbt/2)|/|sin πt|, and |φ₁(t)| = ψ(t)|cos(πbt/2)| ≤ ψ(t)
(sin 2y = 2 sin y cos y). By symmetry and periodicity take t ∈ [1/(3b), 1/2], x := bt. If x ≥ 2: sin πt ≥ 2t on
[0, 1/2], so ψ ≤ (2/b)/(2t) = 1/x ≤ 1/2. If 1/3 ≤ x ≤ 2: t ≤ 2/b ≤ 1/32, sin(πt) ≥ πt(1 − (πt)²/6) ≥ 0.998πt, so
ψ ≤ (2/π)·sin(πx/2)/(0.998x). y ↦ sin(y)/y is decreasing on (0, π] (its derivative is cos y(y − tan y)/y² ≤ 0 on
(0, π/2) and (y cos y − sin y)/y² < 0 on [π/2, π]), so sin(πx/2)/x ≤ 3 sin(π/6) = 1.5 and ψ ≤ 3/(0.998π) ≤ 0.9569. ∎
(`check.py` §3: sup ψ on ‖t‖ ≥ 1/(3b) is 0.95497 at b = 64 and → 3/π = 0.95493.)

**Lemma 3.3 (Lipschitz).** For real t: |φ(t) − μ| ≤ πb|t| and |μφ₁(t) − μ| ≤ πb|t|. Hence
|φ(t) − μφ₁(t)| ≤ 2πb‖t‖ (apply it to the representative of t mod 1 in [−1/2, 1/2]).

*Proof.* φ(t) − φ(0) = (1/b)Σ_d f(d)(e(−dt) − 1), |e(−dt) − 1| ≤ 2πd|t|, Σ_{d<b} d < b²/2. Same for μφ₁. ∎

---

## 4. An inverse theorem for cubic Weyl sums (proved here, explicit constants)

All sums over "an interval [0, M)" are over the integers 0 ≤ m < M; M ≥ 1 is an integer throughout this section
(a number of terms), as it is wherever the section is applied.

**Lemma 4.1 (Vinogradov-type lemma).** Let β ∈ ℝ, H ≥ 1 an integer, 0 < η ≤ 1, 0 < ε ≤ η/16, H ≥ 64/η². If at
least ηH integers h ∈ [1, H] satisfy ‖hβ‖ ≤ ε, then some integer 1 ≤ q ≤ 8/η has ‖qβ‖ ≤ 8qε/(ηH) ≤ 64ε/(η²H).

*Proof.* Let Q₁ := ⌊8/η⌋ ≥ 8. Dirichlet: of the Q₁ + 2 numbers {jβ} (0 ≤ j ≤ Q₁) and 1 in [0, 1], two lie in one of
the Q₁ + 1 closed intervals [i/(Q₁+1), (i+1)/(Q₁+1)]; their difference gives 1 ≤ q ≤ Q₁ with ‖qβ‖ ≤ 1/(Q₁+1) < η/8
(Q₁ + 1 > 8/η). Write qβ = a + ν, a ∈ ℤ, |ν| = ‖qβ‖ < η/8. If ν = 0 we are done. Otherwise split [1, H] into the q residue classes mod q; in class j the
elements are h = j + qu with u in a set T_j of consecutive integers, Σ_j #T_j = H, and hβ ≡ jβ + uν (mod 1). The real
numbers c_j + uν (u ∈ T_j) lie in a real interval of length λ_j ≤ |ν|·#T_j. The integers m whose window
[m − ε, m + ε] meets that interval number ≤ λ_j + 2ε + 1 ≤ λ_j + 2, and for each such m at most 2ε/|ν| + 1 values u
have c_j + uν ∈ [m − ε, m + ε]. So the number of good h is ≤ Σ_j(λ_j + 2)(2ε/|ν| + 1) ≤ (|ν|H + 2q)(2ε/|ν| + 1)
= 2εH + |ν|H + 4qε/|ν| + 2q. Here 2ε ≤ η/8, |ν| < η/8 and 2q ≤ 16/η ≤ ηH/4. If 4qε/|ν| < ηH/2 the total would be
< ηH. Hence |ν| ≤ 8qε/(ηH), and q ≤ 8/η gives the second form. ∎

**Lemma 4.2 (van der Corput).** For real P and S = Σ_{0≤m<M} e(P(m)):
|S|² ≤ M + 2Σ_{h=1}^{M−1}|S_h|, S_h := Σ_{0≤m<M−h} e(P(m+h) − P(m)).

*Proof.* C6 `PROOF.md` Lemma 3.3: expand |S|², group by h = m′ − m; ±h are conjugate. ∎

**Lemma 4.3 (Abel summation).** For complex x₀,…,x_{n−1}, y₀,…,y_{n−1} with |y_{n−1}| ≤ 1:
|Σ x_u y_u| ≤ max_{1≤U≤n}|Σ_{u<U} x_u|·(1 + Σ_{u<n−1}|y_{u+1} − y_u|).

*Proof.* Σ_{u<n} x_u y_u = X_n y_{n−1} − Σ_{u=0}^{n−2} X_{u+1}(y_{u+1} − y_u), X_U := Σ_{u<U} x_u. ∎

**Proposition 4.4 (W2).** Let P(m) = γ₂m² + γ₁m + γ₀ (real), 0 < δ ≤ 1, |Σ_{0≤m<M} e(P(m))| ≥ δM. Then there is
an integer 1 ≤ q ≤ 64δ^{−2} with ‖qγ₂‖ ≤ 2²³δ^{−8}M^{−2} and ‖qγ₁‖ ≤ 2²³δ^{−8}M^{−1}.

*Proof.* If M < 1025δ^{−4}, q = 1 works: 2²³δ^{−8}M^{−2} > 2²³/1025² > 1/2 and 2²³δ^{−8}M^{−1} > 2²³/1025 > 1/2.
Let M ≥ 1025δ^{−4}. P(m+h) − P(m) = 2γ₂h·m + const, so |S_h| ≤ min(M − h, 1/(2‖2γ₂h‖)) (geometric sum,
|sin πx| ≥ 2‖x‖). Let 𝒢 := {1 ≤ h ≤ M − 1 : |S_h| ≥ δ²M/8}. Lemma 4.2: δ²M² ≤ M + 2(M−1)δ²M/8 + 2M·#𝒢, so
#𝒢 ≥ (3δ²M/4 − 1)/2 ≥ δ²M/4 (as δ²M ≥ 4). For h ∈ 𝒢, ‖2γ₂h‖ ≤ 4/(δ²M). Apply Lemma 4.1 with β = 2γ₂,
H = M − 1, η = δ²/4 (#𝒢 ≥ ηH), ε = 4δ^{−2}M^{−1}: ε ≤ η/16 ⟺ M ≥ 256δ^{−4}, and H ≥ 64/η² = 1024δ^{−4} hold.
So some q₁ ≤ 32δ^{−2} has ‖2q₁γ₂‖ ≤ 64ε/(η²H) = 4096δ^{−6}/(M(M−1)) ≤ 8192δ^{−6}M^{−2}. Put q := 2q₁ ≤ 64δ^{−2}.
For the linear coefficient write qγ₂ = a + ν, a ∈ ℤ, |ν| ≤ 8192δ^{−6}M^{−2}. For v ∈ [0, q) and m = qu + v,
γ₂(m² − v²) = γ₂·qu(qu + 2v) = (a + ν)u(qu + 2v) ≡ ν(m² − v²)/q (mod 1). So on the class v, P(m) ≡ c_v + γ₁m +
(ν/q)m² (mod 1). Lemma 4.3 with x_u = e(γ₁(qu + v)), y_u = e((ν/q)(qu+v)²), whose total variation is ≤
2π(|ν|/q)Σ_u((q(u+1)+v)² − (qu+v)²) ≤ 2π|ν|M²/q, and |Σ_{u<U} x_u| ≤ 1/(2‖qγ₁‖), gives
δM ≤ Σ_v (1 + 2π|ν|M²/q)/(2‖qγ₁‖) = (q + 2π|ν|M²)/(2‖qγ₁‖). Hence
‖qγ₁‖ ≤ (64δ^{−2} + 2π·8192δ^{−6})/(2δM) ≤ 25768δ^{−7}M^{−1} ≤ 2²³δ^{−8}M^{−1}; also 8192δ^{−6} ≤ 2²³δ^{−8}. ∎

**Proposition 4.5 (W3: inverse theorem, degree 3).** Let P(m) = γ₃m³ + γ₂m² + γ₁m + γ₀ (real), 0 < δ ≤ 1 and
|Σ_{0≤m<M} e(P(m))| ≥ δM. Then there is an integer 1 ≤ Q ≤ 2²⁴⁰δ^{−78} with

  ‖Qγ₃‖ ≤ 2⁷¹¹δ^{−232}M^{−3}  and  ‖Qγ₂‖ ≤ 2⁷¹¹δ^{−232}M^{−2}.

*Proof.* If M < 2³⁵δ^{−12}, Q = 1 works (2⁷¹¹δ^{−232}M^{−3} > 2⁷¹¹·2^{−105}δ^{−196} > 1/2, and likewise for M^{−2}).
Let M ≥ 2³⁵δ^{−12}; then M ≥ 4δ^{−2}, M² ≥ 2⁶⁵δ^{−22}, M − 1 ≥ 2³⁴δ^{−12} and M ≥ 2.

*Step 1 (differencing).* Δ_hP(m) := P(m+h) − P(m) = 3γ₃h·m² + (3γ₃h² + 2γ₂h)m + const. With S_h as in Lemma 4.2
and 𝒢 := {1 ≤ h ≤ M−1 : |S_h| ≥ δ²M/8}, as in 4.4, #𝒢 ≥ δ²M/4. For h ∈ 𝒢 put M_h := M − h ≥ |S_h| ≥ δ²M/8
and δ_h := |S_h|/M_h ∈ (0, 1]. Proposition 4.4 for Δ_hP on [0, M_h): some q_h ≤ 64δ_h^{−2} = 64M_h²/|S_h|² ≤
4096δ^{−4} has ‖q_h·3γ₃h‖ ≤ 2²³δ_h^{−8}M_h^{−2} = 2²³M_h⁶/|S_h|⁸ ≤ 2²³M⁶(8/(δ²M))⁸ = 2⁴⁷δ^{−16}M^{−2}.

*Step 2 (pigeonhole and Lemma 4.1).* Some value q₀ ≤ 4096δ^{−4} is taken by q_h for ≥ #𝒢/(4096δ^{−4}) ≥ δ⁶M/2¹⁴
values h ∈ 𝒢. Lemma 4.1 with β = 3q₀γ₃, H = M − 1, η = δ⁶/2¹⁴, ε = 2⁴⁷δ^{−16}M^{−2} (ε ≤ η/16 ⟺
M² ≥ 2⁶⁵δ^{−22}; H ≥ 64/η² = 2³⁴δ^{−12}): some q₁ ≤ 8/η = 2¹⁷δ^{−6} has ‖3q₀q₁γ₃‖ ≤ 64ε/(η²H) ≤
2⁶·2⁴⁷δ^{−16}M^{−2}·2²⁸δ^{−12}·2M^{−1} = 2⁸²δ^{−28}M^{−3}. Put q′ := 3q₀q₁ ≤ 3·2¹²·2¹⁷δ^{−10} < 2³¹δ^{−10}.

*Step 3 (removing the cubic term).* Write q′γ₃ = a + ν, a ∈ ℤ, |ν| ≤ 2⁸²δ^{−28}M^{−3}. For v ∈ [0, q′) and
m = q′u + v: γ₃(m³ − v³) = γ₃q′u(m² + mv + v²) = (a + ν)u(m² + mv + v²) ≡ ν(m³ − v³)/q′ (mod 1). So on the class v,
P(m) ≡ c_v + (ν/q′)m³ + p_v(u) with p_v(u) := γ₂(q′u + v)² + γ₁(q′u + v) = γ₂q′²u² + q′(2γ₂v + γ₁)u + γ₂v² + γ₁v.
Lemma 4.3 (y_u = e((ν/q′)m³), total variation ≤ 2π|ν|M³/q′) and summing over the q′ classes:
δM ≤ (q′ + 2π|ν|M³)·Π, Π := max_{v, 1≤U≤U_v}|Σ_{0≤u<U} e(p_v(u))| (U_v = size of class v ≤ M). As
q′ + 2π·2⁸²δ^{−28} ≤ 2⁸⁶δ^{−28}, Π ≥ 2^{−86}δ²⁹M. Fix v, U attaining Π.

*Step 4 (the quadratic coefficient).* Proposition 4.4 for p_v on [0, U) with δ₁ := Π/U: some q₂ ≤ 64δ₁^{−2} =
64U²/Π² ≤ 64M²/Π² ≤ 2¹⁷⁸δ^{−58} has ‖q₂q′²γ₂‖ ≤ 2²³δ₁^{−8}U^{−2} = 2²³U⁶/Π⁸ ≤ 2²³M⁶/Π⁸ ≤ 2²³·2⁶⁸⁸δ^{−232}M^{−2}.
Put Q := q₂q′² ≤ 2¹⁷⁸δ^{−58}·2⁶²δ^{−20} = 2²⁴⁰δ^{−78}. Then ‖Qγ₂‖ ≤ 2⁷¹¹δ^{−232}M^{−2} and
‖Qγ₃‖ ≤ q₂q′·‖q′γ₃‖ ≤ 2¹⁷⁸δ^{−58}·2³¹δ^{−10}·2⁸²δ^{−28}M^{−3} = 2²⁹¹δ^{−96}M^{−3} ≤ 2⁷¹¹δ^{−232}M^{−3}. ∎

(Remarks. This is the degree-3 case of the "quantitative Weyl" inverse theorem, cf. B. Green and T. Tao, *The
quantitative behaviour of polynomial orbits on nilmanifolds*, Ann. of Math. 175 (2012), Proposition 4.3, whose
constants are not explicit; it is **not** used — the proof above is complete. No divisor bound enters: Lemma 4.1
replaces the grouping by products h₁h₂ of the classical Weyl inequality, whose τ(m) ≤ M^ε loss would be fatal here.
`check.py` §4 tests Lemma 4.1 on random instances, Lemma 4.2, the main case of 4.4 with the intermediate constants
8192δ^{−6}, 25768δ^{−7} at M = 20000, the class identities of Steps 3/4.4 in exact rationals, Lemma 4.3, and the
exponent arithmetic of 4.5 (§9). The constants of 4.5 themselves cannot be tested at reachable M.)

---

## 5. Fourier mass on arcs

For w ≥ 1, Q ≥ 1, V ≥ 0 let 𝒜(w, Q, V) := {h ∈ [0, b^w) : ‖h/b^w − r‖ ≤ V b^{−w} for some rational r with
denominator ≤ Q}, p := ⌈log_b(2Q²)⌉, s := ⌈log_b(2V + 1)⌉. Digits a_j = a_j(h) as in §2.

**Lemma 5.1 (arc mass).** (a) If p + s ≤ w and ω ≥ 0 satisfies ω(h) ≤ ∏_{j=1}^{p} g(a_j)·∏_{j=w−s+1}^{w} g(a_j)
for all h, then Σ_{h∈𝒜} ω(h) ≤ 4G^{p+s}. (b) In all cases Σ_{h∈𝒜} Γ(h) ≤ 4G^{p+s}, Γ(h) := ∏_{j=1}^w g(a_j).

*Proof.* (a) Group h ∈ 𝒜 by the prefix π = (a₁,…,a_p). Then α = h/b^w lies in the arc C_π = [π/b^p, (π+1)/b^p) of
ℝ/ℤ (π read as an integer), and some rational r with denominator ≤ Q lies in the arc C_π⁺ obtained by widening C_π by
Vb^{−w} on both sides, of length b^{−p} + 2Vb^{−w} ≤ b^{−p} + b^{s−w} ≤ 2b^{−p} ≤ Q^{−2} (2V < b^s, p + s ≤ w,
b^p ≥ 2Q²). Distinct rationals with denominators ≤ Q are at circle distance ≥ 1/Q² (‖a/q − a′/q′‖ ≥ 1/(qq′) when
nonzero), so C_π⁺ contains at most 2 of them. For each such r the α with ‖α − r‖ ≤ Vb^{−w} form an arc of length
2Vb^{−w} < b^{s−w}, which meets at most 2 of the arcs [cb^{s−w}, (c+1)b^{s−w}); such an arc fixes (a₁,…,a_{w−s}).
So the h ∈ 𝒜 with prefix π have (a₁,…,a_{w−s}) among ≤ 4 strings, each beginning with π (w − s ≥ p), and
(a_{w−s+1},…,a_w) arbitrary. Hence Σ_{h∈𝒜, prefix π} ω(h) ≤ 4∏_{j≤p}g(π_j)·Σ_{a_{w−s+1},…,a_w}∏_{j>w−s} g(a_j)
= 4∏_{j≤p}g(π_j)G^s; summing over π gives 4G^pG^s.
(b) If p + s ≤ w, apply (a) to ω = Γ (g ≤ 1). Otherwise Σ_h Γ(h) = G^w ≤ G^{p+s} (G ≥ 1). ∎

(`check.py` §5: brute force over all h for 8 cases with b = 4, 8, 16, including the "≤ 4 strings per prefix" claim.)

---

## 6. From a large sum over A_b to arcs; dyadic and non-dyadic rationals

For T ≥ 1 put Q_T := 2²⁴⁰b³T⁷⁸ and V_T := 2⁷¹⁹b⁴T²³², and 𝒜_e(T) := 𝒜(w_e, Q_T, V_T).

**Lemma 6.1 (transfer).** Let b ≥ 64 and T ≥ 1. If |Z(h)| ≥ 1/T, then for e = 2, 3 there is a rational r_e with
denominator ≤ Q_T and ‖α_e − r_e‖ ≤ V_T b^{−w_e}. In particular h₂ ∈ 𝒜₂(T) and h₃ ∈ 𝒜₃(T).

*Proof.* |A_b|·|Z(h)| ≤ Σ_{r∈R}|Σ_{n∈A_r} e(α₂n² + α₃n³)|, so some r has |Σ_{n∈A_r}| ≥ M_r/T (else the total is
< |A_b|/T). By Lemma 1.2, n = n₁ + (b−1)m, 0 ≤ m < M := M_r, n₁ := n₁(r), and α₂n² + α₃n³ = P(m) with
γ₃ = (b−1)³α₃, γ₂ = (b−1)²(α₂ + 3n₁α₃). Proposition 4.5 with δ = 1/T: some 1 ≤ Q ≤ 2²⁴⁰T⁷⁸ has ‖Qγ_j‖ ≤ EM^{−j}
(j = 2, 3), E := 2⁷¹¹T²³². Put Q′ := Q(b−1)³ ≤ Q_T. Then ‖Q′α₃‖ = ‖Qγ₃‖ ≤ EM^{−3}, and from
Q′α₂ = (b−1)·Qγ₂ − 3n₁·Qγ₃: ‖Q′α₂‖ ≤ (b−1)EM^{−2} + 3n₁EM^{−3} ≤ bEM^{−2} + 12bEM^{−2} = 13bEM^{−2}
(n₁ < 4bM). Let a_e be the integer nearest Q′α_e and r_e := a_e/Q′ (denominator | Q′). Then ‖α_e − r_e‖ ≤
|α_e − r_e| = ‖Q′α_e‖/Q′, so ‖α₃ − r₃‖ ≤ EM^{−3} ≤ 64b⁴E·b^{−w₃} and ‖α₂ − r₂‖ ≤ 13bE·M^{−2} ≤ 208b⁴E·b^{−w₂}
(Lemma 1.2). 208b⁴E ≤ 2⁸b⁴·2⁷¹¹T²³² = V_T. ∎

**Lemma 6.2 (dyadic / non-dyadic).** Let b = 2ᵏ, K ≥ 1, r rational with denominator q ≤ b^K.
(a) If q is a power of 2, then bⁱr ∈ ℤ for all i ≥ K.
(b) Otherwise ‖bⁱr‖ ≥ b^{−K} for all i ≥ K, and among any K + 1 consecutive integers i ≥ K there is one with
‖bⁱr‖ ≥ 1/(2b).

*Proof.* (a) q = 2^v ≤ 2^{kK} divides b^K. (b) q = 2^v q₀ with q₀ ≥ 3 odd and v ≤ kK. For i ≥ K, 2^v | bⁱ and
bⁱr = a′/q₀ with gcd(a′, q₀) = 1 (bⁱ/2^v is a power of 2, prime to q₀), so ‖bⁱr‖ ≥ 1/q₀ ≥ b^{−K}. If
‖bⁱr‖ < 1/(2b), say bⁱr = m + y with |y| < 1/(2b), then b^{i+1}r = bm + by with |by| < 1/2, so
‖b^{i+1}r‖ = b‖bⁱr‖. If i, …, i + K all had ‖·‖ < 1/(2b), then ‖b^{i+K}r‖ = b^K‖bⁱr‖ ≥ 1, impossible. ∎
(`check.py` §6: all non-dyadic r with denominator ≤ b^K for (b, K) = (4,1), (4,2), (8,1), (8,2), (16,1), (16,2), and
a sample for (64, 1).)

---

## 7. The comparison χ − χ_mod

From now on **k ≥ 720** (so b ≥ 2⁷²⁰), D := 705, K₁ := 238, K₂ := 701. Then:
- Q_{b³} = 2²⁴⁰b²³⁷ ≤ b²³⁸ = b^{K₁} and V_{b³} = 2⁷¹⁹b⁷⁰⁰ ≤ b⁷⁰¹ = b^{K₂};
- for T = b³: p = ⌈log_b(2Q²)⌉ ≤ 477 ≤ D and s = ⌈log_b(2V + 1)⌉ ≤ 702 ≤ D;
- for every T ≥ 1: p_T + s_T ≤ log_b(2Q_T²) + log_b(2V_T + 1) + 2 ≤ log_b(2⁴⁸¹b⁶T¹⁵⁶) + log_b(2⁷²¹b⁴T²³²) + 2
  = 12 + 1202/k + 388·log_b T ≤ 14 + 388·log_b T (2V + 1 ≤ 3V as V ≥ 1);
- w₂ ≥ 2L − 1 ≥ (2b − 7)/5 ≥ 2D + 477 + 702, so 2D ≤ w_e and p + s ≤ w_e − 2D for T = b³.

Write Δ(h) := F̂₂(h₂)F̂₃(h₃) − F̂₂^m(h₂)F̂₃^m(h₃), so χ − χ_mod = Σ_h Δ(h)Z(h). By Lemma 3.1, |Δ(h)| ≤ 2Γ₂(h₂)Γ₃(h₃).

**7.1 Small sums.** Let T_j := b³2^j and 𝓗_j := {h : 1/T_{j+1} ≤ |Z(h)| < 1/T_j}, j ≥ 0. Every h with
0 < |Z(h)| < b^{−3} lies in exactly one 𝓗_j. By Lemma 6.1 (T = T_{j+1}) 𝓗_j ⊂ 𝒜₂(T_{j+1}) × 𝒜₃(T_{j+1}), so by
Lemma 5.1(b)

  Σ_{h∈𝓗_j}|Δ(h)Z(h)| ≤ (2/T_j)·(4G^{p+s})² ≤ 32G^{28}·G^{776 log_b T_{j+1}}/T_j = 32G^{28}T_{j+1}^{κ}/T_j,
  κ := 776 ln G/ln b.

(*Range of T.* Proposition 4.5, hence Lemma 6.1, holds for every T ≥ 1. When T is so large that the arcs are no longer
informative, i.e. p_T + s_T > w_e (roughly T > b^{w_e/388}), Lemma 5.1(b) falls back on the total L¹ bound
Σ_h Γ_e = G^{w_e} ≤ G^{p_T+s_T}; the displayed bound covers both regimes, so no separate treatment is needed.)

**(B2)** κ ≤ 1/3. Then the term is ≤ 32G²⁸·2^{1/3}T_j^{−2/3} ≤ 64G²⁸b^{−2}2^{−2j/3}, and
Σ_j ≤ 64G²⁸b^{−2}/(1 − 2^{−2/3}) ≤ 174G²⁸b^{−2} =: E_small.

**7.2 Large sums.** Let 𝓗_big := {h : |Z(h)| ≥ b^{−3}}. For h ∈ 𝓗_big Lemma 6.1 (T = b³) gives, for each e, a rational
r_e with denominator ≤ b^{K₁} and ‖α_e − r_e‖ ≤ b^{K₂−w_e}. Fix e and drop it from the notation (α, w, r, 𝓔, 𝓜).
Both F̂ and F̂^m equal ∏_{i∈𝓔}φ(bⁱα) times a middle product, ∏_{i∈𝓜}φ(bⁱα) resp. ∏_{i∈𝓜}μφ₁(bⁱα), all factors of
modulus ≤ 1; with Γ^edge(h) := ∏_{i∈𝓔} g(a_{i+1}(h)), Lemma 3.1 gives |F̂|, |F̂^m| ≤ Γ^edge. We show
|F̂ − F̂^m| ≤ η·Γ^edge with η := max(2πb^{−3}, 2ρ^{N_ρ}), N_ρ := ⌊(2L − 1 − 2D)/(K₁ + 1)⌋, ρ = 0.96.

*Dyadic r.* For i ∈ 𝓜, i ≥ D ≥ K₁, so bⁱr ∈ ℤ (Lemma 6.2(a)) and ‖bⁱα‖ = ‖bⁱ(α − r)‖ ≤ bⁱ‖α − r‖ ≤
b^{i+K₂−w} ≤ b^{K₂−D−1} = b^{−5} (i ≤ w − D − 1). By Lemma 3.3 |φ(bⁱα) − μφ₁(bⁱα)| ≤ 2πb^{−4}. For complex numbers
of modulus ≤ 1, |∏x_i − ∏y_i| ≤ Σ|x_i − y_i| (telescoping), so the two middle products differ by ≤ #𝓜·2πb^{−4}
≤ 2πb^{−3}.

*Non-dyadic r.* By Lemma 6.2(b) with K = K₁, every K₁ + 1 consecutive indices of 𝓜 (all ≥ K₁) contain an i with
‖bⁱr‖ ≥ 1/(2b); for it ‖bⁱα‖ ≥ 1/(2b) − b^{−5} ≥ 1/(3b), so both middle factors at i have modulus ≤ ρ (Lemma 3.2).
𝓜 contains ⌊#𝓜/(K₁+1)⌋ ≥ N_ρ disjoint such blocks, so each middle product has modulus ≤ ρ^{N_ρ} and they differ by
≤ 2ρ^{N_ρ}.

Hence, as |F̂₂F̂₃ − F̂₂^mF̂₃^m| ≤ |F̂₂ − F̂₂^m||F̂₃| + |F̂₂^m||F̂₃ − F̂₃^m|, |Δ(h)| ≤ 2ηΓ₂^edge(h₂)Γ₃^edge(h₃) for
h ∈ 𝓗_big, and 𝓗_big ⊂ 𝒜₂(b³) × 𝒜₃(b³). For T = b³ the edge envelope satisfies the hypothesis of Lemma 5.1(a)
(p ≤ D, s ≤ D, p + s ≤ w_e, g ≤ 1: the prefix digits a₁..a_p belong to positions 0..p−1 ⊂ [0, D) and the suffix digits
to positions ⊂ [w − D, w)). With |Z| ≤ 1:

  Σ_{h∈𝓗_big}|Δ(h)Z(h)| ≤ 2η(4G^{477+702})² = 32ηG^{2358} =: E_big.

**Proposition 7.3.** For k ≥ 720 with 4 ∤ k and (B2): sup_θ|χ(θ) − χ_mod(θ)| ≤ E_tot := E_small + E_big, with
G ≤ 2 ln b + 4. (Every h with Z(h) ≠ 0 is in 𝓗_big or in one 𝓗_j; h with Z(h) = 0 contribute nothing.) ∎

---

## 8. Fourier inversion and the binomial

**Lemma 8.1 (Wallis).** c_m := C(2m, m)4^{−m} > 1/√(π(m + 1/2)) for m ≥ 1.

*Proof.* c_m = ∏_{n≤m}(2n−1)/(2n), so u_m := c_m²(2m+1) = 1/W_m with W_m := ∏_{n≤m}(2n)²/((2n−1)(2n+1)) (use
∏_{n≤m}(2n−1)(2n+1) = (∏_{n≤m}(2n−1))²(2m+1)). Every factor of W_m exceeds 1, and W_m → π/2 (Wallis' product,
J. Wallis, *Arithmetica infinitorum* (1656); e.g. Whittaker–Watson, *A Course of Modern Analysis*, §12.42). So
W_m < π/2 and c_m² > 2/(π(2m+1)). ∎

**Lemma 8.2.** For even M′ = 2m and an integer x with 2|x| ≤ m: C(M′, m + x) ≥ C(M′, m)(1 − 4x²/M′).

*Proof.* By symmetry x ≥ 0. C(2m, m+x)/C(2m, m) = ∏_{i=1}^{x}(m − i + 1)/(m + i) ≥ ((m − x)/(m + x))^x ≥
(1 − 2x/m)^x ≥ 1 − 2x²/m (Bernoulli, 2x/m ≤ 1). ∎ (`check.py` §7.2/§8 checks 8.1 for m ≤ 20000 and 8.2 for
M′ ≤ 4000, |x| ≤ 12, and the telescoping inequality of §7.2.)

**Proof of the theorem.** S and S_mod are integer-valued, so P(S = b/2) = ∫₀¹χ(θ)e(−θb/2)dθ and
P(S_mod = b/2) = ∫₀¹χ_mod(θ)e(−θb/2)dθ; hence |P(S = b/2) − P(S_mod = b/2)| ≤ E_tot (Proposition 7.3). By the
independence in 2.3, P(S_mod = b/2) = Σ_{j=0}^{4D} P(S_edge = j)·P(Y = M′/2 + (2D − j)) with |2D − j| ≤ 2D ≤ M′/4, so
by Lemmas 8.1–8.2

  P(S_mod = b/2) ≥ c_{M′/2}(1 − 16D²/M′) ≥ √(2/(π(b+1)))·(1 − 16D²/(b − 4D)).

(The joint law of the 4D edge digits on A_b is arbitrary; it only moves the binomial target by ≤ 2D.) Therefore

  P_{n∈A_b}(S(n) = b/2) ≥ √(2/(π(b+1)))·(1 − 16D²/(b − 4D)) − E_small − E_big.

**(B3)** The right side is ≥ c/√b with c = 0.79. Under (B1) k ≥ 720, (B2), (B3) the theorem follows:
#{n ∈ A_b : S(n) = b/2} = |A_b|·P(S = b/2) ≥ c|A_b|/√b. ∎

*Remark (matching upper bound, not needed).* v_m := c_m²·m is increasing (v_{m+1}/v_m = (2m+1)²/(4m(m+1)) > 1) with
limit 1/π (Wallis), so c_m < 1/√(πm) and every P(Y = j) ≤ c_{M′/2} < √(2/(πM′)); hence
P(S = b/2) ≤ √(2/(π(b − 4D))) + E_tot and P(S = b/2)·√(πb/2) → 1.

---

## 9. The constants and B

Conditions, all explicit in k (b = 2ᵏ, G ≤ G_b := 2k ln 2 + 4, D = 705, K₁ = 238, ρ = 0.96, L ≥ (b−1)/5):
- (B1) k ≥ 720, 4 ∤ k (gives b ≥ 64, Lemma 1.2's β_{t+1} ≥ 8b, and the bookkeeping at the head of §7);
- (B2) κ = 776 ln G_b/(k ln 2) ≤ 1/3;
- (B3) √(2/(π(b+1)))(1 − 16D²/(b − 4D)) − 174G_b²⁸b^{−2} − 32G_b²³⁵⁸·max(2πb^{−3}, 2ρ^{N_ρ}) ≥ 0.79/√b,
  N_ρ ≥ ((2b − 7)/5 − 2D)/239 − 1.

**(B2) holds for every k ≥ 36369.** (B2) reads Φ(k) := k ln 2 − 2328·ln(2k ln 2 + 4) ≥ 0. Its derivative is
ln 2 − 2328·2 ln 2/(2k ln 2 + 4) ≥ ln 2 − 2328/k > 0 for k ≥ 3359, so Φ increases there, and Φ(36369) = 1.05 > 0
(k ln 2 = 25209.07, G_b = 50422.14, ln G_b = 10.82819, 2328 ln G_b = 25208.02). (Φ(36367) = −0.20, and 36368 is a
multiple of 4: 36369 is the least admissible k for this argument.)

**(B3) follows from (B1) and (B2).** By (B2), G_b ≤ b^{1/2328}. For b ≥ 2⁷²⁰, N_ρ ≥ ((2b − 7)/5 − 1410)/239 − 1 ≥
b/1000, so ρ^{N_ρ} ≤ exp(−0.04·b/1000) ≤ b^{−3} (−ln 0.96 > 0.04), and η = 2πb^{−3}. Then
√b·E_small = 174·G_b²⁸·b^{−3/2} ≤ 174·b^{−3/2+28/2328} and √b·E_big = 64π·G_b²³⁵⁸·b^{−5/2} ≤ 64π·b^{−5/2+2358/2328};
both exponents are below −1.48, so the two together are below 400·b^{−1.48} < 10^{−300}. And
√b·√(2/(π(b+1)))·(1 − 16D²/(b − 4D)) ≥ √(2/π)·(1 − 1/(2b))·(1 − 2²⁴/b) > 0.7978 (16D² = 7,952,400 < 2²³,
b − 4D ≥ b/2, √(2/π) = 0.79788…). So the left side of (B3) times √b exceeds 0.7978 − 10^{−300} > 0.79.

Hence the theorem holds for every k ≥ 36369 with 4 ∤ k: **B = 2^{36369}, effective, astronomically large** (nothing
here tries to make it small: the exponents 78 and 232 of Proposition 4.5 drive it through (B2)). `check.py` §9
evaluates the three conditions in floating-point logarithms for every k ≤ 400000 and at a few larger k, in
agreement. As c ↑ √(2/π) only the last comparison changes (0.7978 against c), so every c < √(2/π) is admissible
with a larger effective B.

**Smallest cases.** Nothing is proved for k < k₀. `check.py` §10 (sampling n uniform on A_b) gives
P(S = b/2)/√(2/(πb)) = 0.94–1.00 for b = 32, 64, 128, 512, and agreement with the model S_edge + Bin(b − 8, 1/2)
(D = 2) within sampling error; conj10's B is free, so these do not matter for the statement.

## Appendix: what is cited

Only (1) Wallis' product W_m → π/2 (Lemma 8.1), classical; (2) Dirichlet's pigeonhole and finite Fourier inversion,
proved in place. The inverse theorem (Proposition 4.5) is proved in §4; Green–Tao is mentioned for orientation only.
Lemmas 1.1 and 4.2 are reproved from C6. No divisor bound, no Erdős–Turán, no smoothing, no Lean.
