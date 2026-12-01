# Conjecture 7 (pandigital splits have no Fourier structure beyond the digit sum)

Status: **the conjecture is true as stated for every base b ≥ 5**, with c₀ = 1 and
C = 326 (C = 109 for b ≥ 10, C → 71.4 as b → ∞), and for every fixed c₀ ∈ (0, 1]
with C = O(c₀⁻⁴). It is **false at b = 3** for every c₀ < 3/2 (a degenerate case), and
b = 4 is not covered by the proof (numerically fine). The **stated consequence** about
residues is **false as worded** (it fails for short X, i.e. s = o(b / ln b)); what the
theorem does give is listed in §5.

Files: `check.py` (standard library; exits non-zero on any violated proved inequality),
`check_out.txt` (its output).

---------------------------------------------------------------------------------------

## 0. Setup and notation

* b ≥ 4, s, c ≥ 1, s + c = b, n := b − 1, D := {1, …, n}.
* Positions Π := {0, …, b−1}. Position k < s is the X‑digit of weight b^k; position
  k = s + q (0 ≤ q < c) is the Y‑digit of weight b^q. The leading positions are
  ℓ_X = s − 1 and ℓ_Y = b − 1.
* 𝒫 is in bijection with the set of bijections σ : Π → {0, …, b−1} with σ(ℓ_X) ≠ 0 and
  σ(ℓ_Y) ≠ 0, via X = Σ_{k<s} σ(k) b^k, Y = Σ_{q<c} σ(s+q) b^q.
* Phases: w_k := θ₁ b^k (k < s), w_{s+q} := θ₂ b^q. Then
  θ₁X + θ₂Y = Σ_{k∈Π} σ(k) w_k exactly, and since σ(k) ∈ ℤ only w_k mod 1 matters.
* e(t) = exp(2πit); ‖t‖ = distance from t to the nearest integer (circular distance of
  t mod 1 to 0); the circular distance of two phases is ‖w_k − w_l‖.
* For c₀ > 0: **K_{c₀}(θ)** := b − max_I #{k ∈ Π : w_k ∈ I}, the maximum over closed
  arcs I ⊂ ℝ/ℤ of length c₀/b. The conjecture says: |F(θ)| ≥ e^{−δb} ⇒ K_{c₀}(θ) ≤ Cδb.
  This is equivalent, for all δ > 0 at once, to **|F(θ)| ≤ exp(−K_{c₀}(θ)/C)**
  (take δ ↓ K/(Cb)); that is the form proved.
* A pair {k, l} ⊂ Π is **c₀‑far** if ‖w_k − w_l‖ ≥ c₀/b.
* For A ⊂ ℤ finite: S_A(Δ) := Σ_{x∈A} e(xΔ).
* Constants: λ₁ := π/(2(π+1)) = 0.379272…;
  for c₀ ∈ (0,1] and n ≥ 2,
  λ(c₀, n) := max( λ₁ , sin(π n c₀/(n+1)) / (n sin(π c₀/(n+1))) );
  for η ∈ (0,1): ρ := min(1, (λ + η)/(1 − η)), φ := √((1 + ρ²)/2),
  m_cap := ⌊ηn/2⌋ + 1.
  For c₀ = 1 and n ≥ 3, λ(1, n) = max(λ₁, 1/n) = λ₁ (because sin(πn/(n+1)) = sin(π/(n+1))).
  Headline choice c₀ = 1, η = 1/6: ρ = 0.655127, **φ = 0.845338**, −ln φ = 0.168022,
  φ⁻¹ − 1 = 0.182960, m_cap = ⌊n/12⌋ + 1.

---------------------------------------------------------------------------------------

## 1. Statements

**Theorem 1.** Let b ≥ 4, s, c ≥ 1, s + c = b, θ ∈ ℝ², c₀ ∈ (0, 1], η ∈ (0, 1). Let
𝓜 be any set of m pairwise disjoint c₀‑far pairs of positions (leading positions
allowed). Put m' := min(m, m_cap). Then

  |F(θ)| ≤ φ^{m'} · ( 1 + (2m'/(b−2)) (φ⁻¹ − 1) ).

If moreover c₀/b ≤ 1/3 (automatic for b ≥ 3), 𝓜 may be taken with m ≥ ⌈K_{c₀}(θ)/2⌉.

**Corollary 2 (the conjecture).** In the setting of Theorem 1 put
κ_b := −ln φ − 2(φ⁻¹ − 1)/(b − 2). If κ_b > 0 then for all s, c, θ

  |F(θ)| ≤ exp(−K_{c₀}(θ)/C_b),  C_b := 2b / (κ_b · η · (b − 1)),

hence |F(θ)| ≥ e^{−δb} implies K_{c₀}(θ) ≤ C_b δ b, for every δ > 0.
For c₀ = 1, η = 1/6: κ_b = 0.168022 − 0.365920/(b−2) > 0 for b ≥ 5, C_b is decreasing in
b, and C₅ = 325.7, C₆ = 188.1, C₁₀ = 109.0, C₁₂ = 99.6, C₄₀ = 78, C_∞ = 2/(η·0.168022) = 71.4.
So **c₀ = 1, C = 326 works for every b ≥ 5, every split, every θ, every δ > 0.**

**Remark (small c₀).** The conjecture is existential in c₀, and a larger c₀ is a weaker
conclusion, so c₀ = 1 settles it. For a prescribed c₀ ∈ (0, 1] the same proof applies with
λ(c₀, n) ≤ max(λ₁, sin(πc₀)/(πc₀)·(1+o(1))) = 1 − (π²/6)c₀² + O(c₀⁴); choosing
η ≍ 1 − λ gives C = O(c₀⁻⁴). (c₀ = 1/2, η = 1/20 gives C_b = 2355 at b = 5, 583 at b = 10,
293 as b → ∞; printed by check.py.) No lower bound on the necessary C(c₀) is claimed.

**Corollary 3 (characters mod M).** Let b ≥ 4, M ≥ 2, gcd(M, b) = 1, a ∈ ℤ²,
θ = a/M, and L_M := min{L ≥ 1 : b^L > M/2} = ⌊log_b(M/2)⌋ + 1. Write B_{c₀}(m) for the
bound of Theorem 1 (with the η attached to c₀).
 (i) If θ₁ ≡ θ₂ ≡ j/(b−1) (mod 1) for an integer j, then |F(θ)| = 1.
 (ii) If θ₁, θ₂ ∈ (b−1)⁻¹ℤ but θ₁ ≢ θ₂, then |F(θ)| ≤ B₁(min(s, c)).
 (iii) Otherwise let ℓ := s if θ₁ ∉ (b−1)⁻¹ℤ, else ℓ := c. Then
  |F(θ)| ≤ B_{1/2}( ⌈⌊(ℓ − 1)/L_M⌋ / 2⌉ ).

**Corollary 4 (residues).** Let g := gcd(M, b−1), T := b(b−1)/2,
H := {(x, y) ∈ (ℤ/M)² : x + y ≡ T (mod g)}, P_M the law of (X mod M, Y mod M) for
(X, Y) uniform on 𝒫, U_H the uniform law on H, and β_M := max |F(a/M)| over the a ∈ (ℤ/M)²
not in case (i). Then P_M is supported on H and

  max_h |P_M(h) − U_H(h)| ≤ β_M,  β_M/2 ≤ TV(P_M, U_H) ≤ (M/2) β_M.

---------------------------------------------------------------------------------------

## 2. Proof of Theorem 1

### Lemma 1 (conditioning on the position of the digit 0 removes the leading constraint)

|𝒫| = (b−2)(b−1)!, and

  F(θ) = (1/(b−2)) Σ_{i ∈ Π∖{ℓ_X, ℓ_Y}} F_i,  F_i := (1/n!) Σ_τ e( Σ_{k∈Π∖{i}} τ(k) w_k ),

the inner sum over all bijections τ : Π∖{i} → D.

*Proof.* Send σ ∈ 𝒫 to (i, τ) with i := σ⁻¹(0) and τ := σ restricted to Π∖{i}. Since
σ(ℓ_X), σ(ℓ_Y) ≠ 0, i is non‑leading, and τ is a bijection onto D. Conversely, any
non‑leading i and any bijection τ : Π∖{i} → D define σ (σ(i) := 0, σ := τ elsewhere) whose
leading digits lie in D, so σ ∈ 𝒫. The map is therefore a bijection between 𝒫 and
{(i, τ)}, giving |𝒫| = (b−2)·n!. The term of σ is e(Σ_k σ(k)w_k) = e(Σ_{k≠i} τ(k)w_k)
because σ(i)w_i = 0. Summing and dividing by |𝒫| = (b−2) n! gives the formula. ∎

(This is the clean replacement for "keep the leading positions out of the matching": after
conditioning on where 0 sits, there is no constraint left, and every swap is admissible.)

### Lemma 2 (swap identity)

Fix a non‑leading i, Q := Π∖{i}, and disjoint pairs {p_j, q_j} ⊂ Q, j = 1..m. For a
bijection τ : Q → D put A_j := τ(p_j)w_{p_j} + τ(q_j)w_{q_j},
B_j := τ(q_j)w_{p_j} + τ(p_j)w_{q_j}, and ρ_τ := Σ over the k ∈ Q in no pair of τ(k)w_k. Then

  F_i = 𝔼_τ [ e(ρ_τ) ∏_j (e(A_j) + e(B_j))/2 ],
  |F_i| ≤ 𝔼_τ ∏_j |cos( π (τ(p_j) − τ(q_j)) (w_{p_j} − w_{q_j}) )|,

with τ uniform over bijections Q → D.

*Proof.* For ε ∈ {0,1}^m let π_ε be the permutation of Q exchanging p_j and q_j exactly for
the j with ε_j = 1. Right composition τ ↦ τ∘π_ε is a bijection of the set of bijections
Q → D, so F_i = 𝔼_τ e(Σ_k τ(π_ε(k)) w_k) for every ε, hence also for ε uniform and
independent of τ: F_i = 𝔼_τ 𝔼_ε e(Σ_k τ(π_ε(k)) w_k). For fixed τ,
Σ_k τ(π_ε(k))w_k = ρ_τ + Σ_j (A_j if ε_j = 0, B_j if ε_j = 1), and the ε_j are independent
fair bits, so 𝔼_ε e(·) = e(ρ_τ) ∏_j (e(A_j) + e(B_j))/2. This is the identity. Next,
|(e(A) + e(B))/2| = |cos(π(A − B))| (factor out e((A+B)/2)), and
A_j − B_j = (τ(p_j) − τ(q_j))(w_{p_j} − w_{q_j}). The inequality follows from |e(ρ_τ)| = 1
and the triangle inequality for 𝔼_τ. ∎

### Lemma 3 (revealing the pairs one at a time)

Let τ be uniform over bijections Q → D (|Q| = n), pairs as in Lemma 2 with 2m ≤ n, and
g_j : D × D → [0, 1]. Suppose that for every j ≤ m and every R ⊂ D with
|R| = n − 2(j−1),

  𝔼_{(x,y)} g_j(x, y) ≤ φ_j,  (x, y) uniform over ordered pairs of distinct elements of R.

Then 𝔼 ∏_{j=1}^m g_j(τ(p_j), τ(q_j)) ≤ ∏_j φ_j.

*Proof.* Induction on m; m = 0 is trivial. Let 𝒢 be the σ‑algebra generated by the
values of τ at p_1, q_1, …, p_{m−1}, q_{m−1}, and R := D minus those 2(m−1) values,
|R| = n − 2(m−1) ≥ 2. Given 𝒢, for each ordered pair (x, y) of distinct elements of R the
number of bijections with the prescribed earlier values and τ(p_m) = x, τ(q_m) = y is
(|R| − 2)!, the same for all (x, y). So, conditionally on 𝒢, (τ(p_m), τ(q_m)) is uniform
over ordered distinct pairs of R, and 𝔼[g_m(τ(p_m), τ(q_m)) | 𝒢] ≤ φ_m pointwise. As the
first m−1 factors are 𝒢‑measurable and non‑negative,
𝔼∏_{j≤m} = 𝔼[ ∏_{j<m} g_j · 𝔼[g_m | 𝒢] ] ≤ φ_m 𝔼∏_{j<m} ≤ ∏_j φ_j. ∎

### Lemma 4 (one pair, against a dense set of unused values)

Let n ≥ 2, R ⊂ D, r := |R| ≥ 2, Δ ∈ ℝ. Then

  𝔼_{x≠y∈R} |cos(π(x − y)Δ)| ≤ √( (1 + (|S_R(Δ)|/r)²)/2 ),  |S_R(Δ)| ≤ |S_D(Δ)| + (n − r).

Consequently, if |S_D(Δ)| ≤ λn and n − r ≤ ηn with η < 1, the left side is ≤ φ.

*Proof.* Cauchy–Schwarz: 𝔼|Z| ≤ √(𝔼Z²). With cos²(πz) = (1 + cos 2πz)/2 and
Σ_{x≠y∈R} cos(2π(x−y)Δ) = Re( Σ_{x,y∈R} e((x−y)Δ) − r ) = |S_R(Δ)|² − r, we get
𝔼 cos² = ½(1 + (|S_R|² − r)/(r(r−1))). Since |S_R| ≤ r, put a := |S_R|² ≤ r²; then
(a − r)/(r(r−1)) ≤ a/r² ⇔ r(a − r) ≤ a(r − 1) ⇔ a ≤ r², true. This gives the first bound.
The second is the triangle inequality, S_R = S_D − S_{D∖R}, |S_{D∖R}| ≤ n − r. Finally
(λn + (n − r))/r = (λ + 1)n/r − 1 is decreasing in r, and r ≥ (1−η)n, so
|S_R|/r ≤ (λ + η)/(1 − η); also |S_R|/r ≤ 1. Hence |S_R|/r ≤ ρ and the bound is ≤ φ. ∎

Note the density hypothesis is essential and is the whole point of the cap m_cap: for
R = {2, 4, 6, 8} and Δ = 1/2 every factor is 1 (check.py prints this). With R dense the
bound is uniform in Δ, including small‑denominator Δ ≈ a/q: no case analysis in q is
needed because the only input is |S_D(Δ)|, controlled in Lemma 5 for every Δ at once.

### Lemma 5 (Dirichlet kernel off the main lobe)

Let n ≥ 2, c₀ ∈ (0, 1], t := ‖Δ‖ ≥ c₀/(n+1). Then |S_D(Δ)| ≤ λ(c₀, n)·n.

*Proof.* |S_D(Δ)| = |e(Δ)(e(nΔ) − 1)/(e(Δ) − 1)| = |sin(πnΔ)|/|sin(πΔ)|, which is even
and 1‑periodic in Δ, so equals |sin(πnt)|/sin(πt) with t ∈ [c₀/(n+1), 1/2].

(a) *Monotonicity.* h(x) := sin(nx)/sin x is non‑increasing on (0, π/n].
h'(x) = (n cos(nx) sin x − sin(nx) cos x)/sin²x. If 0 < nx < π/2, the numerator equals
cos(nx) cos x · (n tan x − tan(nx)) ≤ 0, since tan is convex on [0, π/2) with tan 0 = 0,
whence tan x = tan((1/n)·nx + (1 − 1/n)·0) ≤ (1/n) tan(nx). If π/2 ≤ nx ≤ π then
cos(nx) ≤ 0, sin x > 0, sin(nx) ≥ 0, cos x > 0 (x ≤ π/n ≤ π/2), so both terms of the
numerator are ≤ 0. On (0, π/n] also h ≥ 0.

(b) If t ∈ [c₀/(n+1), 1/n] (non‑empty as c₀ ≤ 1 < (n+1)/n): by (a) with x = πt,
|S_D| = h(πt) ≤ h(πc₀/(n+1)) = n · sin(πnc₀/(n+1))/(n sin(πc₀/(n+1))) ≤ λ(c₀, n) n.

(c) If t ∈ [1/n, 1/2]: put u := nt ≥ 1. On [0, 1/2], sin(πt) ≥ 2t (concavity of sin on
[0, π/2], chord from 0 to π/2). If u ≤ 1 + 1/π: |sin(πu)| = |sin(π(u − 1))| ≤ π(u − 1), so
|S_D|/n ≤ π(u − 1)/(2u) ≤ π(1/π)/(2(1 + 1/π)) = λ₁, as (u−1)/u increases in u. If
u ≥ 1 + 1/π: |S_D|/n ≤ 1/(n·2t) = 1/(2u) ≤ 1/(2 + 2/π) = λ₁. ∎

For c₀ = 1 the value in (b) is 1/n (sin(πn/(n+1)) = sin(π/(n+1))), so λ(1, n) = λ₁ for n ≥ 3.

### Lemma 6 (matching)

Let 0 < c₀/b ≤ 1/3 and let 𝓜 be a maximal matching in the graph on Π whose edges are the
c₀‑far pairs. Then K_{c₀}(θ) ≤ 2|𝓜|.

*Proof.* Let U := Π ∖ V(𝓜) and ε := c₀/b. Any u ≠ v in U satisfy ‖w_u − w_v‖ < ε, else
𝓜 ∪ {{u, v}} would be a larger matching. If U = ∅ then K ≤ b = 2|𝓜|. Otherwise fix
u₀ ∈ U and a real lift ŵ₀ of w_{u₀}; for v ∈ U pick the lift ŵ_v of w_v with
|ŵ_v − ŵ₀| < ε. Let α := min ŵ_v, γ := max ŵ_v (over v ∈ U), attained at v₁, v₂;
0 ≤ γ − α < 2ε ≤ 2/3. Since γ − α ∈ [0, 1), ‖w_{v₂} − w_{v₁}‖ = min(γ − α, 1 − (γ − α)),
and this is < ε. If γ − α ≥ ε we would need 1 − (γ − α) < ε, i.e. γ − α > 1 − ε ≥ 2ε,
contradicting γ − α < 2ε. So γ − α < ε and every w_v (v ∈ U) lies in the image of
[α, α + ε], a closed arc of length ε. Hence K ≤ b − |U| = |V(𝓜)| = 2|𝓜|. ∎

(On item 3 of the brief: "all in one arc of length ε" and "pairwise within ε" are
equivalent on the circle for ε ≤ 1/3 — a set of diameter < ε lies in an arc of length
< ε — so there is no factor‑2 loss there. The only factor 2 is K ≤ 2|𝓜|, which is sharp
for this argument: K points far from a cluster and from each other can be matched to each
other, using two outliers per pair.)

### Proof of Theorem 1

Choose 𝓜' ⊂ 𝓜 with |𝓜'| = m'. For each non‑leading i let 𝓜_i := 𝓜' minus the pair
containing i, if any; so |𝓜_i| = m' if i ∉ V(𝓜') and m' − 1 otherwise, and 𝓜_i consists
of pairs inside Q = Π∖{i}. By Lemma 2, |F_i| ≤ 𝔼_τ ∏_{j∈𝓜_i} g_j(τ(p_j), τ(q_j)) with
g_j(x, y) := |cos(π(x − y)Δ_j)|, Δ_j := w_{p_j} − w_{q_j}. Apply Lemma 3 with φ_j := φ.
Its hypothesis: at step j ≤ |𝓜_i| ≤ m_cap, every R has n − |R| = 2(j − 1) ≤ 2(m_cap − 1)
= 2⌊ηn/2⌋ ≤ ηn and |R| ≥ n − 2|𝓜_i| + 2 ≥ 2 (pairs are disjoint inside Q, so 2|𝓜_i| ≤ n);
the pair is c₀‑far, so ‖Δ_j‖ ≥ c₀/b = c₀/(n+1) and Lemma 5 gives |S_D(Δ_j)| ≤ λ(c₀, n) n;
Lemma 4 then gives 𝔼 g_j ≤ φ. Hence |F_i| ≤ φ^{|𝓜_i|}. By Lemma 1 and the triangle
inequality, with N := #(V(𝓜') ∖ {ℓ_X, ℓ_Y}) ≤ 2m',

  |F| ≤ (1/(b−2)) Σ_i φ^{|𝓜_i|} = φ^{m'} (1 + (N/(b−2))(φ⁻¹ − 1)) ≤ φ^{m'}(1 + (2m'/(b−2))(φ⁻¹ − 1)),

using φ ≤ 1. The last sentence of the theorem is Lemma 6 applied to a maximal matching
(which has m ≥ K/2, hence m ≥ ⌈K/2⌉). ∎

### Proof of Corollary 2

Take 𝓜 maximal (Lemma 6), so m ≥ K/2 with K := K_{c₀}(θ) ≤ b. Then
m' = min(m, m_cap) ≥ min(K/2, ηn/2) ≥ ηnK/(2b): indeed K/2 ≥ ηnK/(2b) because ηn ≤ b, and
ηn/2 ≥ ηnK/(2b) because K ≤ b. By 1 + x ≤ eˣ,
|F| ≤ exp(m' ln φ + (2m'/(b−2))(φ⁻¹ − 1)) = exp(−κ_b m') ≤ exp(−κ_b ηnK/(2b)) = exp(−K/C_b),
using κ_b > 0. For c₀ = 1 and n ≥ 3, φ does not depend on b, so κ_b increases with b, and
n/b increases, hence C_b decreases; κ₅ = 0.046 > 0 while κ₄ < 0. ∎

---------------------------------------------------------------------------------------

## 3. Proof of Corollaries 3 and 4

### Lemma 7 (b‑adic windows)

Let b ≥ 2, M ≥ 2, gcd(M, b) = 1, x ∈ M⁻¹ℤ ∖ ℤ. For every p₀ ≥ 0 there is
i ∈ {0, …, L_M − 1} with ‖b^{p₀+i} x‖ > 1/(2b).

*Proof.* y := b^{p₀}x ∈ M⁻¹ℤ ∖ ℤ: if b^{p₀}a/M ∈ ℤ with x = a/M then M | b^{p₀}a and, as
gcd(M, b) = 1, M | a, contradiction. Hence ‖y‖ ≥ 1/M. Suppose ‖b^i y‖ ≤ 1/(2b) for all
0 ≤ i ≤ L − 1, L := L_M. Then ‖b^i y‖ = b^i ‖y‖ for 0 ≤ i ≤ L − 1, by induction: if
b^i y = N + ε with N ∈ ℤ, |ε| = ‖b^i y‖ ≤ 1/(2b), then b^{i+1}y = bN + bε with |bε| ≤ 1/2,
so ‖b^{i+1}y‖ = b|ε|. Thus 1/(2b) ≥ ‖b^{L−1}y‖ = b^{L−1}‖y‖ ≥ b^{L−1}/M, i.e.
b^L ≤ M/2, contradicting the definition of L_M. ∎

### Proof of Corollary 3

(i) θ₁X + θ₂Y ≡ (j/(b−1))(X + Y) (mod 1) (the integer parts of θ₁, θ₂ contribute integers),
and X + Y ≡ (sum of all digits) = T (mod b − 1) since b ≡ 1. So e(θ₁X + θ₂Y) = e(jT/(b−1))
is constant on 𝒫 and |F| = 1.

(ii) Every X‑phase is θ₁b^p ≡ θ₁ and every Y‑phase is θ₂b^q ≡ θ₂ (b^p ≡ 1 mod b − 1 and
θ_i(b − 1) ∈ ℤ). ‖θ₁ − θ₂‖ ≥ 1/(b − 1) > 1/b, so pairing min(s, c) X‑positions with
min(s, c) Y‑positions gives a 1‑far matching of that size; apply Theorem 1 with c₀ = 1.

(iii) Say ℓ = s (θ₁ ∉ (b−1)⁻¹ℤ; the case ℓ = c is identical on the Y‑positions s + q).
x := θ₁(b − 1) = a₁(b − 1)/M ∈ M⁻¹ℤ ∖ ℤ, and w_{p+1} − w_p = θ₁b^p(b − 1) = b^p x. Let
L := L_M, W := ⌊(s − 1)/L⌋. For k = 0, …, W − 1 Lemma 7 with p₀ = kL gives
p_k ∈ [kL, kL + L − 1] with ‖w_{p_k+1} − w_{p_k}‖ > 1/(2b), and p_k + 1 ≤ (k+1)L ≤ s − 1, so
both are X‑positions. The pair {p_k, p_k + 1} lies in [kL, (k+1)L]; for even k these
intervals are disjoint, giving ⌈W/2⌉ disjoint (1/2)‑far pairs. Apply Theorem 1 with
c₀ = 1/2. ∎

### Proof of Corollary 4

Support: X + Y ≡ T (mod b − 1), hence mod g. Characters of (ℤ/M)² are
χ_a(h) = e(a·h/M), and 𝔼_{P_M} χ_a = F(a/M). The characters constant on cosets of
H₀ = {x + y ≡ 0 (mod g)} are those with a·h ≡ 0 (mod M) for h = (1, −1), (g, 0): a₁ ≡ a₂,
g a₁ ≡ 0 (mod M), i.e. a₁/M = a₂/M ∈ g⁻¹ℤ/ℤ; these are exactly the a of case (i)
(a₁/M ∈ (b−1)⁻¹ℤ ∩ M⁻¹ℤ = g⁻¹ℤ). For those, 𝔼_{U_H}χ_a = χ_a(h₀) = 𝔼_{P_M}χ_a (any h₀ ∈ H;
P_M lives on H). For the others 𝔼_{U_H}χ_a = 0. Fourier inversion on (ℤ/M)²:
P_M(h) − U_H(h) = M⁻² Σ_{a not (i)} F(a/M) e(−a·h/M), so |P_M(h) − U_H(h)| ≤ β_M. Parseval:
Σ_h |P_M − U_H|² = M⁻² Σ_{a not (i)} |F(a/M)|² ≤ β_M²; Cauchy–Schwarz over the M² points:
Σ_h |P_M − U_H| ≤ M β_M, so TV ≤ Mβ_M/2. Lower bound: for each a not in case (i),
|F(a/M)| = |𝔼_{P_M}χ_a − 𝔼_{U_H}χ_a| ≤ Σ_h |P_M − U_H| = 2 TV. ∎

---------------------------------------------------------------------------------------

## 4. Relation to the conjecture as stated

* **Main statement: proved as stated for b ≥ 5**, with c₀ = 1 and C = 326 (Corollary 2),
  for every split s + c = b with s, c ≥ 1, every θ ∈ ℝ², every δ > 0 — there is no
  restriction δ ≤ δ₀ (the brief's worry): the bound |F| ≤ e^{−K/C} is uniform, and the
  δ‑form follows for all δ. Exactly where less is proved than one might read into the
  wording:
  1. **b = 3 is a counterexample** to the literal "for all b" reading for every c₀ < 3/2:
     b = 3, s = 1, c = 2 gives 𝒫 = {(1, 6), (2, 3)}; at θ = (3/4, 1/4),
     F = (e(3/4 + 6/4) + e(6/4 + 3/4))/2 has |F| = 1, the phases are {3/4, 1/4, 3/4} and
     K_{c₀} = 1 for c₀ < 3/2. (The outlier is the Y units position, which always holds 0.)
     So "absolute constants" must be read as "for all b ≥ b₀" (or c₀ enlarged and b = 3
     excluded). b = 4 is **not proved**: Theorem 1 gives only |F| ≤ 1 there (κ₄ < 0);
     check.py finds max |F| = 0.50 over a 4000‑point grid with K ≥ 1 for each b = 4 split.
  2. The constant C is large (326; 71 asymptotically) and the proof says nothing about
     optimal constants or about how small c₀ may be taken with a given C (Remark: C(c₀)
     = O(c₀⁻⁴) suffices; the necessary growth is not determined).
  3. The bound is far from sharp in typical cases (e.g. two phases at distance 1/2 already
     give |F| ≈ 1/b, and 2k such phases give ≈ b^{−k}); the conjecture only asks for e^{−K/C}.
* **Author's sketch, step by step.** Swap averaging: exact as an identity once the leading
  digits are handled; the cleanest handling is Lemma 1 (condition on the position of 0),
  after which the matching may use *any* positions. (check.py also verifies the author's
  inequality on 𝒫 directly for matchings that avoid the leading positions; with matchings
  through leading positions it found no violation on 230 cases, but that version is not
  claimed or proved.) Pair by pair: false for a fixed sparse unused set (brief item 2),
  true with a uniform constant once the unused set has density ≥ 1 − η, which costs only
  the cap m_cap ≈ ηn/2 on the number of pairs used — harmless for the linear‑in‑K form
  because K ≤ b. No probabilistic "exceptional event" is needed: Lemma 4 is deterministic in
  R. Matching: as sketched, with K ≤ 2|𝓜|.

---------------------------------------------------------------------------------------

## 5. The stated consequence (residues mod M)

**As worded it is false.** "(X mod M, Y mod M) is equidistributed on the digit‑sum coset
for every M coprime to b up to e^{c₁b}", read as TV(P_M, U_H) → 0 (or ≤ e^{−cb}), fails
whenever s = o(b/ln b) (and symmetrically c): X takes fewer than b^s values, so P_M is
supported on at most b^s · M points of H, |H| = M²/g, and
TV ≥ 1 − g b^s/M. Taking M := b^{s+1} + 1 (coprime to b; g = gcd(M, b−1) = gcd(2, b−1) ≤ 2)
gives TV ≥ 1 − 2/b, while ln M ≈ (s+1) ln b ≤ c₁b for s ≤ c₁b/ln b − 2. For s = 1,
M = b² + 1 already suffices. (check.py: b = 10, s = 1, M = 101 and s = 2, M = 1001-type
cases are tabulated as "info counterexample".) The nice application has s ≈ 2b/5, so this
counterexample is outside the case of interest, but it shows the corollary needs a
hypothesis on min(s, c).

**What the theorem implies (true corollary).** Let min(s, c) ≥ αb, α ∈ (0, 1/2]. By
Corollary 3 with B_{c₀}(m) ≤ exp(−κ_b(c₀) min(m, m_cap(c₀))):

  β_M ≤ exp( −κ · min( ⌈⌊(αb − 1)/L_M⌋/2⌉ , m_cap ) ),  L_M ≈ log_b M,

with κ = κ_b(1/2) for η = 1/20 (κ_∞ ≈ 0.136 from φ_∞ = 0.8725 printed by check.py; at
finite b see check.py). Hence:

1. **Fourier sense, every M ≤ e^{c₁b}:** every non‑trivial character satisfies
   |𝔼 χ_a(X, Y)| ≤ exp(−κ αb/(2(log_b M + 1)) + O(1)) ≤ b^{−κα/(2c₁) + o(1)} → 0.
   Only **polynomial** decay in b, as the brief anticipated: at M = b^j − 1 the phases are
   j‑periodic and only ≈ s/j of them are far, so the matching has ≈ s/(2j) pairs.
2. **Total variation / pointwise, exponentially small error:** TV ≤ (M/2)β_M ≤ e^{−c b/ log_b M}
   ·M is small iff ln M · log_b M ≲ καb/2, i.e. for **ln M ≤ c √(b ln b)** with
   c = √(κα/2)·(1 − o(1)); for M ≤ b^A (A fixed) the error is e^{−Ω(b/A)}.
3. **TV for M up to e^{c₁b}: not implied.** By Corollary 4, TV ≥ β_M/2, so exponential
   equidistribution at scale e^{c₁b} is *equivalent* to all non‑trivial |F(a/M)| ≤ e^{−cb};
   the theorem cannot give this, because K itself is only ≈ s/j there.

**Is the strong form false for linear s?** Not proved either way; the evidence says the
*exponential* form fails and the *o(1)* form probably holds. Exact values (check.py §6,
s = round(2b/5), DP over digit classes; nothing sampled) at M = b^j − 1:

| b | s | j | \|F(1/M,0)\| | −ln\|F\|/ln b | ½‑far pairs (greedy) |
|---|---|---|---|---|---|
| 20 | 8 | 2 | 7.0e−5 | 3.20 | 4 |
| 20 | 8 | 6 | 3.3e−3 | 1.91 | 1 |
| 30 | 12 | 2 | 4.2e−7 | 4.31 | 6 |
| 30 | 12 | 6 | 1.3e−3 | 1.95 | 2 |
| 40 | 16 | 2 | 2.7e−9 | 5.35 | 8 |
| 40 | 16 | 5 | 3.6e−6 | 3.40 | 3 |

Pattern across all 100 rows: |F(a/M)| ≈ b^{−Θ(#far pairs)}, with #far ≈ s/j, i.e. the
true decay is like b^{−K/2} (as for two phases at distance 1/2, where |F| = 1/(b−1)
exactly), far below the theorem's e^{−K/C} but still governed by K. Extrapolating to
j ≍ c₁b/ln b (M ≈ e^{c₁b}) gives |F| ≈ exp(−Θ(ln² b / c₁)) = e^{−o(b)}, hence (Corollary 4)
TV(P_M, U_H) ≥ e^{−O(ln² b)}: **not exponentially small**, so the strong form "error
e^{−cb} for all M ≤ e^{c₁b}" would fail; but β_M → 0, so plain "TV → 0 / equidistribution"
is consistent with all data. A proof of failure needs a *lower* bound on |F| at some a/M,
which this work does not provide. Also visible: once M > b^s (b = 10, s = 4, j = 5, 6)
|F(1/M, 0)| = 0.987, 0.9999 — the short‑X failure above.

---------------------------------------------------------------------------------------

## 6. Numerical evidence (check.py)

`nice -n 19 python3 check.py` (≈ 10 min, standard library) → `check_out.txt`, exit 0:
**ALL PROVED INEQUALITIES HOLD NUMERICALLY.** What is tested:

* §0: |𝒫| = (b−2)(b−1)! for b = 6, 8 (all s), 10 (s = 4: 2,903,040, matches the source);
  the b = 3 counterexample (|F(3/4, 1/4)| = 1, K = 1).
* §1 (b = 6 all s, b = 8 s = 3; 230 θ): Lemma 1 identity F = mean F_i exact to 1e−9;
  Lemma 2 identity and inequality for 2070 (θ, i, matching) incl. random matchings through
  leading positions; composite per‑i bound |F_i| ≤ φ^{|𝓜_i|}; the author's inequality on 𝒫
  for matchings avoiding the leading positions (460 cases).
* §2: Lemma 5 on a 4001‑point grid for every n ≤ 400 (c₀ = 1, 1/2); Lemma 4 exhaustively
  over all R with n − |R| ≤ ηn, n = 5..14, Δ ∈ {c₀/b, c₀/b + 10⁻⁹, 1/2, 1/3, 1/4, 2/5,
  1/(b−1), 2/b, 1/n, all a/q with q ≤ 12, √2 − 1, 150 random}: margin φ − 𝔼|cos| ≥ 0.15
  (c₀ = 1), ≥ 0.07 (c₀ = 1/2). Sparse R = evens at Δ = 1/2 gives 𝔼|cos| = 1 (why the cap).
* §3: Lemma 6 on 3000 random / clustered / lattice configurations (exact rationals);
  Lemma 7 on 1.85 M windows (b ≤ 16, M < 400).
* §4: Theorem 1 and Corollary 2 against exact |F| (brute force over 𝒫, cross‑checked
  against the DP) for 494 (b, s, θ) with b = 6, 8, 10, θ including all digit‑sum
  characters (j/(b−1), j/(b−1)) (|F| = 1, K = 0), mismatched ones, b‑adic a/b^k,
  a/(b^j − 1), 1/2, 1/3, 1/(b+1), archimedean shifts of 1/(b−1), random rationals. Info:
  on this grid |F| ≤ e^{−K/1.39} already, so the proved C = 326 is very lossy.
* §5: b = 10, s = 4, M ∈ {3, 7, 9, 11, 13, 21, 27}: full joint law of residues; support on
  H, pointwise ≤ β_M, TV ≤ (M/2)β_M; all hold (TV between 1.8e−3 and 2.4e−2). Short‑X
  counterexamples: s = 1, M = 101: TV = 0.911; s = 2, M = 1001: TV = 0.920.
* §6: the M = b^j − 1 table above (b ≤ 40), each row also checked against Corollary 3.

---------------------------------------------------------------------------------------

## 7. What I am least sure of (attack these first)

1. **Lemma 1 + Lemma 3 interface.** The whole proof rests on: after conditioning on the
   position i of the digit 0, the remaining assignment is a *uniform* bijection onto
   {1, …, b−1} with no constraint, and, inside it, the conditional law of each revealed pair
   is uniform on ordered distinct pairs of the unused set. Both are counting statements
   (Lemma 1, Lemma 3) and are checked exactly at b = 6, 8, but this is the step on which
   every constant depends.
2. **Lemma 5(c)** (the side‑lobe bound λ₁ = π/(2π+2)): the piecewise argument uses
   |sin(π(u−1))| ≤ π(u−1) only on u ∈ [1, 1 + 1/π] and sin(πt) ≥ 2t; verified numerically on
   a grid for n ≤ 400, but a sign or range slip here would change every constant.
3. **The reading of the conjecture's quantifiers.** I treat c₀ as existential (so c₀ = 1 is
   allowed) and the claim as "for all b ≥ b₀". If the intended statement is "for every
   c₀ > 0 there is C(c₀)", the Remark covers it with C = O(c₀⁻⁴) (same proof, constants not
   optimised); if "for all b ≥ 3", it is false at b = 3 and unproved at b = 4.
