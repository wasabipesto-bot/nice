# Conjecture 7 (pandigital splits have no Fourier structure beyond the digit sum), v2

**Abstract.**
1. Theorem: for every b ≥ 3, every split s + c = b (s, c ≥ 1), every θ ∈ ℝ² and every δ > 0, |F(θ)| ≥ e^{−δb} implies that all but 87δb of the b phases lie in one closed arc of length 2/b. So the conjecture holds as stated, with (c₀, C) = (2, 87).
2. With c₀ = 1 the same holds with C = 87 for every b ≥ 4. It fails at b = 3, which is why c₀ = 2 is quoted.
3. The stated consequence about residues is false for unrestricted splits (X with s = o(b/ln b) digits). For linear splits min(s, c) ≥ αb it holds for ln M ≤ d√(b ln b), and with error e^{−Ω(b)} for M ≤ b^A. Exponential‑size M with exponentially small error is neither proved nor refuted.
4. Checked: check.py (exit 0), one outside reading.

v1 is kept as `PROOF-v1.md`. The v2 changes are listed in §8.

---------------------------------------------------------------------------------------

## 0. Setup and notation

* b ≥ 3, s, c ≥ 1, s + c = b, n := b − 1, D := {1, …, n}.
* Positions Π := {0, …, b−1}. Position k < s is the X‑digit of weight b^k. Position
  k = s + q (0 ≤ q < c) is the Y‑digit of weight b^q. The leading positions are
  ℓ_X = s − 1 and ℓ_Y = b − 1.
* 𝒫 is in bijection with the bijections σ : Π → {0, …, b−1} such that σ(ℓ_X) ≠ 0 and
  σ(ℓ_Y) ≠ 0.
* Phases: w_k := θ₁b^k for k < s, and w_{s+q} := θ₂b^q. Then θ₁X + θ₂Y = Σ_k σ(k)w_k.
  Only w_k mod 1 matters.
* e(t) = exp(2πit). ‖t‖ is the distance from t to ℤ.
* **K_{c₀}(θ)** := b − max_I #{k : w_k ∈ I}, the maximum taken over closed arcs I of length
  c₀/b. Every arc contains at least one phase, so K ≤ b − 1. K_{c₀} is non‑increasing in c₀.
* The conjecture says: |F| ≥ e^{−δb} ⇒ K_{c₀} ≤ Cδb. For a given θ, "this for all δ > 0"
  is equivalent to **|F(θ)| ≤ exp(−K_{c₀}(θ)/C)**. When K > 0, let δ ↑ K/(Cb): every
  smaller δ must have |F| < e^{−δb}. When K = 0 there is nothing to prove. This form is
  the one proved.
* A pair {k, l} is **c₀‑far** if ‖w_k − w_l‖ ≥ c₀/b. S_A(Δ) := Σ_{x∈A} e(xΔ).
* Constants, for c₀ ∈ (0,1], n ≥ 2 and η ∈ (0,1):
  * λ₁ := π/(2(π+1)) = 0.3792734965…
  * λ(c₀, n) := max(λ₁, sin(πnc₀/(n+1))/(n sin(πc₀/(n+1))))
  * ρ := min(1, (λ+η)/(1−η)), φ := √((1+ρ²)/2), m_cap := ⌊ηn/2⌋ + 1
  * κ_b := −ln φ − 2(φ⁻¹ − 1)/(b − 2)

  For c₀ = 1 and n ≥ 3, λ = λ₁.
  For (c₀, η) = (1, 1/6) (printed by check.py to 10 digits):
  * ρ = 0.6551281958, φ = 0.8453380841, −ln φ = 0.1680186321, φ⁻¹ − 1 = 0.1829586514
  * κ₄ = −0.01494 < 0, κ₅ = 0.0460461978, κ₁₀ = 0.1222789692

---------------------------------------------------------------------------------------

## 1. Statements

**Theorem 1.** Let b ≥ 3, s, c ≥ 1, s + c = b, θ ∈ ℝ², c₀ ∈ (0, 1] and η ∈ (0, 1).
Let 𝓜 be any set of m pairwise disjoint c₀‑far pairs of positions (leading positions are
allowed). Put m' := min(m, m_cap). Let 𝓜' ⊂ 𝓜 be any m' of the pairs, and let N be the
number of non‑leading positions they cover (N ≤ 2m'). Then

  |F(θ)| ≤ φ^{m'} (1 + (N/(b−2))(φ⁻¹ − 1)) ≤ φ^{m'} (1 + (2m'/(b−2))(φ⁻¹ − 1)).

If c₀/b ≤ 1/3, 𝓜 may be taken with m ≥ ⌈K_{c₀}(θ)/2⌉ (Lemma 6).

**Corollary 2 (b ≥ 5, c₀ = 1).** Take c₀ = 1 and η = 1/6, and let
C*_b := max_{1≤K≤b−1} K / (κ_b · min(⌈K/2⌉, m_cap)). Then for b ≥ 5 and all s, c, θ:

  |F(θ)| ≤ exp(−K₁(θ)/C*_b),  and C*_b ≤ 86.87 for every b ≥ 5.

- The maximum of C*_b over 5 ≤ b ≤ 10⁴ is 86.869…, attained at b = 5. Other values:
  C*₆ = 65.33, C*₁₀ = 73.61, C*₁₂ = 83.70.
- For b > 10⁴, C*_b < 12/κ₁₀₀₀₁ = 71.437.
- The cruder linear form C_b := 2b/(κ_b η (b−1)) of v1 is also valid. Its exact values
  are C₅ = 325.7598, C₁₀ = 109.0403, C_∞ = 71.4207. Rounded up, these are 325.8, 109.05
  and 71.43. v1's "109" was rounded down and is withdrawn.

**Proposition 2' (b = 4, c₀ = 1).** If K₁(θ) ≥ 1, then |F(θ)| ≤ (1 + φ₄)/2 = 0.954219….
Here φ₄ := φ for (c₀, n, η) = (1/2, 3, 1/1000), whose value is 0.9084365. Since K₁ ≤ 3, this
gives |F| ≤ exp(−K₁/64.02).

**Theorem A (the conjecture).**
(a) For all b ≥ 4, s, c, θ: |F(θ)| ≤ exp(−K₁(θ)/87).
(b) For all b ≥ 3, s, c, θ: |F(θ)| ≤ exp(−K₂(θ)/87).

Consequently (c₀, C) = (2, 87) satisfies the conjecture for every b ≥ 3, every split, every
θ and every δ > 0. With c₀ = 1 it is satisfied for every b ≥ 4.

**Remark (small c₀, proved).** Let 0 < c₀ ≤ 1/2, b ≥ 5 and D := 2(n−1)c₀²/(3(n+1)).
Then λ(c₀, n) ≤ 1 − D. With η := D/4 the linear constant satisfies C_b ≤ 7082/c₀⁴.
So for every c₀ ∈ (0, 1/2] the conjecture holds for b ≥ 5 with C = 7082·c₀⁻⁴. check.py
finds max C_b·c₀⁴ = 225 on its grid, so the constant 7082 is loose. No lower bound on the
necessary C(c₀) is claimed.

**Corollary 3 (characters mod M).** Let b ≥ 4, M ≥ 2 with gcd(M, b) = 1, a ∈ ℤ²,
θ = a/M, and L_M := min{L ≥ 1 : b^L > M/2}. Let B_{c₀}(m) denote the Theorem 1 bound,
with (c₀, η) = (1, 1/6) or (1/2, 1/20).
 (i) If θ₁ ≡ θ₂ ≡ j/(b−1) mod 1 for some integer j, then |F(θ)| = 1.
 (ii) If θ₁, θ₂ ∈ (b−1)⁻¹ℤ and θ₁ ≢ θ₂, then |F(θ)| ≤ B₁(min(s, c)).
 (iii) Otherwise put ℓ := s if θ₁ ∉ (b−1)⁻¹ℤ, and ℓ := c if not. Then
  |F(θ)| ≤ B_{1/2}(⌈⌊(ℓ−1)/L_M⌋/2⌉).

**Corollary 4 (residues).** Let g := gcd(M, b−1), T := b(b−1)/2,
H := {(x, y) ∈ (ℤ/M)² : x + y ≡ T mod g}, P_M the law of (X mod M, Y mod M), and U_H the
uniform law on H. Let β_M := max |F(a/M)| over the a not in case (i). Then P_M is
supported on H, and

  max_h |P_M(h) − U_H(h)| ≤ β_M,  β_M/2 ≤ TV(P_M, U_H) ≤ ½ √(|H| − 1) · β_M ≤ (M/2)β_M.

---------------------------------------------------------------------------------------

## 2. Proof of Theorem 1

### Lemma 1 (conditioning on the position of the digit 0)

|𝒫| = (b−2)(b−1)!, and

  F = (1/(b−2)) Σ_{i non‑leading} F_i,  F_i := (1/n!) Σ_τ e(Σ_{k≠i} τ(k)w_k),

where the inner sum runs over all bijections τ : Π∖{i} → D.

*Proof.* Send σ ∈ 𝒫 to (i, τ) with i := σ⁻¹(0) and τ := σ restricted to Π∖{i}. Because
σ(ℓ_X), σ(ℓ_Y) ≠ 0, the position i is non‑leading, and τ is a bijection onto D.
Conversely, a non‑leading i and any such τ define a σ ∈ 𝒫 (put σ(i) := 0). So this is a
bijection, and |𝒫| = (b−2)·n!. The term of σ equals e(Σ_{k≠i} τ(k)w_k) because
σ(i)w_i = 0. ∎

### Lemma 2 (swap identity)

Fix a non‑leading i, put Q := Π∖{i}, and let {p_j, q_j} ⊂ Q (j = 1..m) be disjoint
pairs. Define A_j := τ(p_j)w_{p_j} + τ(q_j)w_{q_j} and B_j := τ(q_j)w_{p_j} + τ(p_j)w_{q_j},
and let ρ_τ be the sum of τ(k)w_k over the k ∈ Q that lie in no pair. Then

  F_i = 𝔼_τ[e(ρ_τ) ∏_j (e(A_j)+e(B_j))/2],
  |F_i| ≤ 𝔼_τ ∏_j |cos(π(τ(p_j)−τ(q_j))(w_{p_j}−w_{q_j}))|.

*Proof.* For ε ∈ {0,1}^m let π_ε swap p_j and q_j exactly when ε_j = 1. The map
τ ↦ τ∘π_ε permutes the bijections Q → D, so F_i = 𝔼_τ 𝔼_ε e(Σ_k τ(π_ε(k))w_k) with ε
uniform. For fixed τ the exponent is ρ_τ + Σ_j (A_j or B_j), and the ε_j are independent
fair bits. So 𝔼_ε gives e(ρ_τ) ∏_j (e(A_j)+e(B_j))/2.

For the inequality: |(e(A)+e(B))/2| = |cos(π(A−B))|, and A_j − B_j =
(τ(p_j)−τ(q_j))(w_{p_j}−w_{q_j}). Then apply the triangle inequality. ∎

### Lemma 3 (revealing the pairs one at a time)

Let τ be uniform over the bijections Q → D (|Q| = n), with 2m ≤ n, and let
g_j : D² → [0,1]. Suppose that for every j and every R ⊂ D with |R| = n − 2(j−1), the
average of g_j over ordered distinct pairs of R is at most φ_j. Then
𝔼∏_j g_j(τ(p_j), τ(q_j)) ≤ ∏_j φ_j.

*Proof.* Induction on m. Condition on the values of τ at the first m−1 pairs, and let R
be the set of unused values, |R| ≥ 2. Each ordered distinct (x, y) ∈ R² is extended by
exactly (|R|−2)! bijections. So the conditional law of (τ(p_m), τ(q_m)) is uniform on the
ordered distinct pairs of R, and 𝔼[g_m | past] ≤ φ_m pointwise. The earlier factors are
non‑negative and measurable for the past, which completes the induction. ∎

### Lemma 4 (one pair against a dense set of unused values)

Let R ⊂ D with r := |R| ≥ 2. Then

  𝔼_{x≠y∈R} |cos(π(x−y)Δ)| ≤ √((1 + (|S_R(Δ)|/r)²)/2),  and |S_R| ≤ |S_D| + (n − r).

Hence, if |S_D(Δ)| ≤ λn and n − r ≤ ηn, the average is at most φ.

*Proof.*
1. Cauchy–Schwarz gives 𝔼|cos| ≤ √(𝔼 cos²).
2. cos²(πz) = (1 + cos 2πz)/2, and Σ_{x≠y∈R} cos(2π(x−y)Δ) = |S_R|² − r. So
   𝔼 cos² = ½(1 + (|S_R|²−r)/(r(r−1))).
3. (a−r)/(r(r−1)) ≤ a/r² is equivalent to a ≤ r², which holds for a = |S_R|² because
   |S_R| ≤ r. This gives the first bound.
4. The second bound is the triangle inequality: S_R = S_D − S_{D∖R} and |S_{D∖R}| ≤ n − r.
5. Finally, (λn + n − r)/r decreases in r, so its value at r ≥ (1−η)n is at most
   (λ+η)/(1−η). Together with |S_R|/r ≤ 1 this gives |S_R|/r ≤ ρ. ∎

The density hypothesis is necessary. For R = {2, 4, 6, 8} and Δ = 1/2, every factor
equals 1. The cap m_cap exists to keep R dense. Lemma 5 then makes the bound uniform in Δ,
including Δ close to a fraction a/q with small q.

### Lemma 5 (the Dirichlet kernel off the main lobe)

Let n ≥ 2, c₀ ∈ (0,1] and t := ‖Δ‖ ≥ c₀/(n+1). Then |S_D(Δ)| ≤ λ(c₀, n)·n.

*Proof.* |S_D(Δ)| = |sin(πnt)|/sin(πt), with t ∈ [c₀/(n+1), 1/2].

(a) *h(x) := sin(nx)/sin x is non‑increasing and non‑negative on (0, π/n].* Its derivative
is h' = (n cos(nx) sin x − sin(nx) cos x)/sin²x.
- If 0 < nx < π/2: the numerator equals cos(nx) cos x · (n tan x − tan(nx)). This is ≤ 0,
  because tan is convex on [0, π/2) with tan 0 = 0, so tan x ≤ (1/n) tan(nx).
- If π/2 ≤ nx ≤ π: then cos(nx) ≤ 0, sin x > 0, sin(nx) ≥ 0 and **cos x ≥ 0** (since
  x ≤ π/n ≤ π/2, with equality possible at n = 2). Both terms of the numerator are ≤ 0.

(b) For t ∈ [c₀/(n+1), 1/n], part (a) gives |S_D| ≤ h(πc₀/(n+1)) ≤ λn. This uses
c₀/(n+1) ≤ 1/n.

(c) For t ∈ [1/n, 1/2], put u := nt ≥ 1 and use sin(πt) ≥ 2t.
- If u ≤ 1 + 1/π: |sin(πu)| ≤ π(u−1), so |S_D|/n ≤ π(u−1)/(2u) ≤ λ₁, since the bound
  increases in u.
- If u ≥ 1 + 1/π: |S_D|/n ≤ 1/(2u) ≤ λ₁.

The two bounds meet at u = 1 + 1/π, where both equal λ₁. ∎

### Lemma 6 (matching)

Suppose c₀/b ≤ 1/3, and let 𝓜 be a maximal matching among the c₀‑far pairs. Then
K_{c₀} ≤ 2|𝓜|.

*Proof.* Let U be the set of unmatched positions and ε := c₀/b. Distinct u, v ∈ U satisfy
‖w_u − w_v‖ < ε, by maximality. Lift the phases of U to within ε of one fixed element,
and let α and γ be the smallest and largest lifts. Then γ − α < 2ε ≤ 2/3, and the
circular distance between the corresponding phases, min(γ−α, 1−(γ−α)), is < ε.

If γ − α ≥ ε, this forces 1 − (γ−α) < ε, i.e. γ − α > 1 − ε ≥ 2ε, a contradiction. So
U lies in the closed arc [α, α+ε], and K ≤ b − |U| = 2|𝓜|. ∎

(Only this direction is used: pairwise circular distances < ε place the set inside one
closed arc of length ε. The factor 2 in K ≤ 2|𝓜| is the only loss.)

### Proof of Theorem 1

- For each non‑leading i, let 𝓜_i be 𝓜' minus the pair containing i, if there is one.
- Lemma 2 applies to 𝓜_i ⊂ Q.
- Lemma 3 applies with φ_j = φ. At step j ≤ m_cap the unused set satisfies
  n − |R| = 2(j−1) ≤ 2⌊ηn/2⌋ ≤ ηn and |R| ≥ 2.
- The pair is c₀‑far, so ‖Δ_j‖ ≥ c₀/(n+1), and Lemmas 5 and 4 give 𝔼g_j ≤ φ.
- Hence |F_i| ≤ φ^{|𝓜_i|}, where |𝓜_i| = m' − 1 for exactly N values of i and
  |𝓜_i| = m' otherwise.
- Lemma 1 then gives |F| ≤ φ^{m'}(1 + (N/(b−2))(φ⁻¹−1)). ∎

---------------------------------------------------------------------------------------

## 3. Proofs of Corollary 2, Proposition 2', Theorem A and the Remark

**Corollary 2.** Let K := K₁(θ) ≥ 1; K = 0 is trivial.
- Lemma 6 applies because 1/b ≤ 1/3. So m ≥ ⌈K/2⌉ and m' ≥ min(⌈K/2⌉, m_cap) ≥ 1.
- Using 1 + x ≤ eˣ, |F| ≤ exp(−κ_b m').
- κ_b > 0 for b ≥ 5: κ_b increases in b because φ does not depend on b, and κ₅ > 0.
- Hence |F| ≤ exp(−K/C*_b), with C*_b as defined, since K ≤ b − 1.

Bound on C*_b for b > 10⁴:
- If K ≤ 2m_cap, then K/⌈K/2⌉ ≤ 2.
- If K > 2m_cap, then K/m_cap ≤ n/m_cap < 12, because m_cap > n/12.
- So C*_b < 12/κ_b, which is decreasing in b; at b = 10⁴+1 this is 71.437.
- check.py evaluates C*_b exactly for 5 ≤ b ≤ 10⁴; the maximum is 86.8693, at b = 5.

The linear form C_b ≥ C*_b follows as in v1, from m' ≥ ηnK/(2b).

**Proposition 2'.** Let b = 4 and K₁ ≥ 1. Lemma 6 applies (1/4 ≤ 1/3) and gives a 1‑far
pair {p, q}. There are exactly two non‑leading positions, u and v.
- If {p, q} ≠ {u, v}: the pair covers N ≤ 1 non‑leading positions, and it is also
  ½‑far.
- If {p, q} = {u, v}: take a leading position ℓ. Then
  ‖w_ℓ−w_u‖ + ‖w_ℓ−w_v‖ ≥ ‖w_u−w_v‖ ≥ 1/4, so one of {ℓ,u}, {ℓ,v} has distance at
  least 1/8 = (1/2)/b. That pair is ½‑far and covers N = 1.

In both cases apply Theorem 1 with c₀ = 1/2, η = 1/1000, m = m' = 1 (m_cap = 1) and N ≤ 1:
|F| ≤ φ₄(1 + ½(φ₄⁻¹ − 1)) = (1+φ₄)/2. Here λ(1/2, 3) = 0.8047378541 and φ₄ = 0.9084365324,
so the bound is 0.9542182662. Since K₁ ≤ 3, |F| ≤ exp(−K₁/C) as soon as
C ≥ 3/(−ln 0.95422) = 64.017. ∎

**Theorem A.**
(a) For b ≥ 5 use Corollary 2 (86.87 ≤ 87). For b = 4 use Proposition 2' (64.02 ≤ 87).
(b) Arcs of length 2/b contain arcs of length 1/b, so K₂ ≤ K₁ and (a) gives (b) for
b ≥ 4. For b = 3 the three phases cut the circle into three gaps of total length 1, so the
largest gap is ≥ 1/3. The complementary closed arc, of length ≤ 2/3 = 2/b, contains all
three phases. So K₂ = 0 and there is nothing to prove. ∎

This is "prove with c₀ = 1, then weaken". Lemma 5 is never run with c₀ > 1.

**The b = 3, c₀ = 1 example** (kept). Take s = 1, c = 2, so 𝒫 = {(1, 6), (2, 3)}, and
θ = (3/4, 1/4). Then both values of θ₁X + θ₂Y equal 9/4, so |F| = 1. The phases are
{3/4, 1/4, 3/4}, so K₁ = 1. This is a counterexample to c₀ = 1 at b = 3, not to the
conjecture, since K₂ = 0.

**Remark (small c₀).** Let 0 < c₀ ≤ 1/2 and n ≥ 4.

1. *Bound on λ(c₀, n).* Put t₀ := c₀/(n+1) ≤ 1/(2(n+1)) < 1/(2n). Write
   |S_D(t₀)|² = Σ_{d,d'} cos(2π(d−d')t₀) = n² − 2Σ_{d,d'} sin²(π(d−d')t₀).
   - Since |d−d'|t₀ < 1/2, the bound sin(πx) ≥ 2x on [0, 1/2] gives
     sin² ≥ 4(d−d')²t₀².
   - Σ_{d,d'}(d−d')² = n²(n²−1)/6.
   - So |S_D(t₀)|²/n² ≤ 1 − (4/3)t₀²(n²−1) = 1 − 2D, with D as above.
   - Then |S_D(t₀)|/n ≤ √(1−2D) ≤ 1 − D.

   For n ≥ 4, D ≤ 1/6 and 1 − D ≥ 5/6 > λ₁. With Lemma 5(a, c) this gives
   λ(c₀, n) ≤ 1 − D. (check.py: max of λ − (1−D) over its grid is −5.7·10⁻⁴.)

2. *Bound on φ.* Put η := D/4. Then
   - ρ ≤ (1 − 3D/4)/(1 − D/4) ≤ 1 − D/2, because (1 − D/2)(1 − D/4) ≥ 1 − 3D/4;
   - φ = √((1+ρ²)/2) ≤ √(1 − D/4) ≤ 1 − D/8;
   - φ ≥ 1/√2.

3. *Bound on κ_b.* From 2: φ⁻¹ − 1 ≤ √2(1−φ) and −ln φ ≥ 1 − φ. So for b ≥ 5,
   κ_b ≥ (1−φ)(1 − 2√2/(b−2)) ≥ (1 − 2√2/3)(1 − φ) ≥ 0.057191·D/8.

4. *Bound on C_b.* For n ≥ 4, D ≥ (4/9)c₀² and b/n ≤ 5/4. Therefore
   C_b = 2b/(κ_b η n) ≤ (5/4)·64/(0.057191·D²) ≤ (5/4)·64·81/(16·0.057191·c₀⁴) ≤ 7082/c₀⁴. ∎

---------------------------------------------------------------------------------------

## 4. Proofs of Corollaries 3 and 4

**Lemma 7 (b‑adic windows).** Let gcd(M, b) = 1 and x ∈ M⁻¹ℤ∖ℤ. Every window of L_M
consecutive exponents contains an i with ‖b^i x‖ > 1/(2b).

*Proof.* Let y := b^{p₀}x. Then y ∈ M⁻¹ℤ∖ℤ because gcd(M, b) = 1, so ‖y‖ ≥ 1/M.
Suppose ‖b^i y‖ ≤ 1/(2b) for every i < L_M. Then multiplying by b does not wrap around, so
‖b^i y‖ = b^i‖y‖ for every i < L_M. This gives 1/(2b) ≥ b^{L_M−1}/M, i.e.
b^{L_M} ≤ M/2, which contradicts the definition of L_M. ∎

**Corollary 3.**
(i) X + Y ≡ T mod (b−1), so e(θ₁X + θ₂Y) is constant on 𝒫.
(ii) All X‑phases equal θ₁ and all Y‑phases equal θ₂, and ‖θ₁−θ₂‖ ≥ 1/(b−1) > 1/b. Pairing
X‑positions with Y‑positions gives min(s, c) disjoint 1‑far pairs.
(iii) Take x := θ₁(b−1) ∈ M⁻¹ℤ∖ℤ. Then w_{p+1} − w_p = b^p x.
- Use the windows [kL, kL+L−1] for k < W := ⌊(ℓ−1)/L⌋, with L := L_M.
- Lemma 7 gives one ½‑far adjacent pair in each window.
- The pairs from even k are disjoint, so there are ⌈W/2⌉ of them.
- The Y side (ℓ = c) is identical. ∎

**Corollary 4.** P_M lives on H. The characters that are constant on the cosets of H are
exactly those of case (i). For them, P̂_M and Û_H agree; for every other a, P̂_M(a) = F(a/M)
and Û_H(a) = 0.
- *Pointwise:* Fourier inversion gives |P_M(h) − U_H(h)| ≤ M⁻²(M² − g)β_M ≤ β_M.
- *Lower bound:* for every a not in case (i), |F(a/M)| ≤ Σ_h|P_M − U_H| = 2TV.
- *Upper bound (refined):*
  - Both laws live on H, and |H| = M²/g.
  - Parseval gives Σ_{h∈H} |P_M − U_H|² = M⁻² Σ_{a not (i)} |F(a/M)|² ≤ (1 − g/M²)β_M².
    The number of characters not in case (i) is M² − g.
  - Cauchy–Schwarz over H gives 2TV ≤ √(|H|(1 − g/M²))·β_M = √(|H| − 1)·β_M.
  - check.py verifies this for b = 10, s = 4 and M ≤ 27. ∎

---------------------------------------------------------------------------------------

## 5. The stated consequence (residues mod M)

**(i) False as worded, but only for unrestricted splits.** The statement says: for every M
coprime to b up to e^{c₁b}, (X mod M, Y mod M) is equidistributed on the digit‑sum coset.
Here equidistributed means TV → 0, or pointwise ratio → 1.

This fails when s = o(b/ln b) (or c = o(b/ln b)):
- X takes at most b^s values, so P_M has at most b^s·M support points.
- Hence TV ≥ 1 − g b^s/M.
- Take M = b^{s+1} + 1. Then g = gcd(2, b−1), so TV ≥ 1 − 2/b, while
  ln M ≤ (s+2) ln b ≤ c₁b.
- check.py: b = 10, s = 1, M = 101 gives TV = 0.911; s = 2, M = 1001 gives TV = 0.920.

The author applies the statement to (n², n³), where s ≈ 0.4b and c ≈ 0.6b. This
counterexample says nothing about that case.

**(ii) What is proved for linear splits.** Fix α ∈ (0, 1/2] and suppose min(s, c) ≥ αb.
Take the ½‑scale parameters (c₀, η) = (1/2, 1/20), with κ_b := κ_b(1/2) and m_cap = ⌊n/40⌋ + 1.
Then κ_b > 0 for every b ≥ 5:
- For 5 ≤ b ≤ 2·10⁴, κ_b is computed directly. It increases with b, starting from
  κ₅ = 0.0212.
- For larger b, use sin(πnc₀/(n+1)) ≤ 1 and sin x ≥ x − x³/6. These give
  λ(1/2, n) ≤ (2(n+1)/(πn))/(1 − π²/(24(n+1)²)) < 0.64, hence κ_b > 0.13.

As b → ∞, κ_b → κ_∞ = −ln 0.87246 = 0.1364.
Put

  t := min{ m_cap, ⌈⌊(αb − 1)/L_M⌋/2⌉ }.

Corollary 3 (case (iii); case (ii) is stronger) and exp(−κ_b m') ≥ B gives:

- **Characters:** β_M ≤ exp(−κ_b t).
  - For M ≤ e^{c₁b}: L_M ≤ c₁b/ln b + 1, so β_M ≤ b^{−κ_∞α/(2c₁) + o(1)} → 0.
    This decay is only polynomial in b.
- **Pointwise discrepancy:** max_h |P_M(h) − U_H(h)| ≤ β_M, with the same bound.
- **Total variation:** 2TV ≤ √(|H|−1)·β_M ≤ (M/√g)·e^{−κ_b t}. So TV → 0 whenever
  κ_b t − ln(M/√g) → ∞. This is a sufficient condition, not an equivalence. In particular:
  - TV → 0 for ln M ≤ d√(b ln b), for any fixed d < √(κ_∞α/2). Indeed
    t ≈ (α/(2d))√(b ln b) ≪ m_cap, and κ_∞α/(2d) > d.
  - TV ≤ e^{−Ω_{α,A}(b)} for M ≤ b^A, because then L_M ≤ A + 1 and t = Ω(b/A).

**(iii) Open.** For linear splits, exponential‑size moduli (M up to e^{c₁b}) with
exponentially small error are neither proved nor refuted.

- Exponentially small TV at scale e^{c₁b} implies exponentially small character sums,
  since β_M ≤ 2TV.
- The converse costs a factor M, by Corollary 4. So it holds only after shrinking c₁,
  which is allowed if c₁ is existential.
- The theorem cannot supply exponentially small characters there. At M = b^j − 1 only
  about s/j phases are far, so t is only ≈ s/(2j).
- A small K gives no *lower* bound on |F|.

The exact data (check.py §6; s = round(2b/5); M = b^j − 1 with j = 2..6; b ≤ 40) show:
- At these moduli the nontrivial values |F(1/M,0)|, |F(0,1/M)|, |F(1/M,1/M)| lie between
  b^{−1.9} and b^{−6.8}.
- −ln|F|/ln b grows roughly with the number of far pairs, e.g. 5.35 at b = 40, j = 2
  (8 pairs) and 3.40 at j = 5 (3 pairs).
- So for b ≤ 40 these moduli have β_M ≥ b^{−7}, and TV ≥ β_M/2 is not exponentially small
  there. These M are at most 40⁶ ≈ e^{22}. The data say nothing about how β_M behaves along
  M ≈ e^{c₁b} as b → ∞.
- Once M > b^s, |F(1/M, 0)| ≈ 1. For b = 10, s = 4 and j = 5, 6 it is 0.987 and 0.9999.
  This is again the short‑X effect.

---------------------------------------------------------------------------------------

## 6. Relation to the conjecture as stated

* **Proved as stated:** (c₀, C) = (2, 87) for all b ≥ 3, all splits, all θ, and all δ > 0.
  With c₀ = 1 the statement holds for all b ≥ 4 and fails at b = 3.
* **What is not claimed:**
  * optimal constants (on check.py's grid, C = 1.39 already suffices);
  * how C must grow as c₀ → 0;
  * any lower bounds on |F|.
* **Typical sizes are far below e^{−K/C} (model heuristic only).** Take θ = (1/2, 1/2)
  with b even, which puts the two units positions at phase 1/2 and the rest at 0. Then F is
  the parity average of the two units digits.
  - In the model where those two digits form a uniform 2‑subset of {0, …, b−1} with no
    leading constraint, F = −1/(b−1).
  - With the constraint, check.py gets exactly −1/(b−1) at b = 6, 8 and 10.
  - The constraint changes the value. The referee's example is b = 5, s = 2, θ = (1/2, 0):
    both X‑phases are 1/2, and Lemma 1 gives F = (1/3)·0 + (2/3)(−1/3) = −2/9.
    check.py confirms this by enumeration.
  - The "2k half‑phases ≈ b^{−k}" scaling is a heuristic for the unconstrained model, not
    a theorem.
* **The author's sketch:**
  - *Swap averaging* becomes exact after Lemma 1.
  - *Pair by pair* is false for a sparse unused set. With the cap it holds deterministically
    (Lemma 4); no exceptional event is needed.
  - *Matching* works as sketched, with K ≤ 2|𝓜|.

---------------------------------------------------------------------------------------

## 7. Numerical evidence (check.py)

Run `nice -n 19 python3 check.py`, standard library only, about 15 minutes. Output goes to
`check_out.txt`, and the last line is **ALL PROVED INEQUALITIES HOLD NUMERICALLY** (exit 0).

* **§C — constants.** Every constant above is computed from the exact formulas and printed
  to 10 digits. Each quoted upper bound is asserted to be ≥ its exact value: 87, 86.9,
  64.1, 325.8, 109.05, 71.43 and 0.9543. The small‑c₀ Remark is checked on
  c₀ ∈ {1/2, …, 1/32} and n ≤ 10⁶.
* **§0–§3 (lemmas).**
  - Lemma 1 identity and Lemma 2 identity and inequality, exact at b = 6 and 8: 230 θ and
    2070 matchings.
  - Lemma 5 on a 4001‑point grid for every n ≤ 400.
  - Lemma 4 exhaustively over dense R, with adversarial and random Δ.
  - Lemma 6 on 3000 configurations; Lemma 7 on 1.85 M windows.
* **§4 — Theorem 1, Corollary 2, C = 87.** Checked against exact |F| for 494 (b, s, θ)
  at b = 6, 8, 10: digit‑sum characters, b‑adic and b^j − 1 frequencies, 1/2, 1/3,
  1/(b+1), archimedean shifts and random rationals.
* **§4b — b = 4, b = 3 and the parity example.**
  - b = 4, all three splits: the full 1/240 grid, structured frequencies and all a/M for
    12 moduli. Proposition 2' and exp(−K₁/87) hold everywhere.
  - b = 3: K₂ = 0 on a 120² grid for both splits.
  - b = 5, s = 2, θ = (1/2, 0): F = −2/9 exactly.
* **§5 — residues at b = 10, s = 4, M ≤ 27.** The support, pointwise, TV and
  √(|H|−1) bounds all hold. The short‑X counterexamples are printed.
* **§6 — the M = b^j − 1 table for b ≤ 40**, checked against Corollary 3.

---------------------------------------------------------------------------------------

## 8. Changes from v1

* **Corollary 2.** Constants are now computed exactly and rounded up. The sharper
  C*_b (using m' ≥ 1 and K ≤ b − 1) gives C = 87 for b ≥ 5. v1's "C = 109 for b ≥ 10"
  was rounded down and is replaced; the linear form is now quoted as 109.05.
* **Small bases.** Proposition 2' covers b = 4. The weakening to c₀ = 2 covers b = 3.
  The final theorem is for all b ≥ 3, and the b = 3 example is relabelled.
* **Corrections.**
  - Lemma 5(a): cos x ≥ 0.
  - §0: the limit is δ ↑ K/(Cb).
  - Lemma 6 afterword: reworded.
* **Small‑c₀ remark.** Replaced by a uniform proof with explicit inequalities, checked
  numerically.
* **§5 restructured.**
  - The counterexample is restricted to unrestricted splits.
  - The linear‑split theorem keeps the cap.
  - The Parseval refinement 2TV ≤ √(|H|−1)β_M is proved and checked.
  - "Probably fails" is removed in favour of what the data show.
* **Parity claim.** "|F| = 1/(b−1) exactly" was false in general. It is now qualified as
  a model heuristic, with the b = 5 example −2/9.
* **Referee points I disagree with.** None are wrong in substance. One clarification on the
  b = 4 repair: with the referee's η = 1/20 the bound is (1+φ)/2 = 0.97559, which needs
  C ≥ 121.4 at b = 4. I use η = 1/1000 (φ = 0.90844) to get C = 64.02 and keep the global
  C = 87.

## 9. What I am least sure of

1. **The interface between Lemma 1 and Lemma 3.** After conditioning on the position of
   0, the rest is a uniform unconstrained bijection, and each revealed pair is uniform on
   ordered distinct pairs of the unused set. These are counting statements, checked exactly
   at b = 6, 8. Every constant depends on them.
2. **Lemma 5(c)**, the side‑lobe constant λ₁. It is checked on a grid only, though the
   argument is elementary.
3. **The b = 4 case analysis** in Proposition 2', the one place where the choice of
   matching depends on where the leading positions are.
