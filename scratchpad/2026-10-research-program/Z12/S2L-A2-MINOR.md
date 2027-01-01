# S2L-A2: the minor arcs (Lemma 16) and the assembly of the bound (20) at b = 2ℓ

Author leg of brief `Z12/BRIEF-S2L-A2.md` (2027-01-01). One author, alone. Programs and outputs: `Z12/s2l-a2/`. Labels:
**[V]** proved here in full, or verified by an exact computation (named); **[R]** read and agreed, not checked line by
line (here: the items of `Z12/S2L-A1-MAJOR.md` that the referee `Z12/S2L-A1-REFEREE.md` proved, used as repaired);
**[S]** standard or cited, with the exact statement; **[J]** judgement. Nothing here is a theorem of the program before
an independent referee has read it. Nothing about the existence of nice numbers is claimed. Notation is that of
`Z12/S2L-A1-MAJOR.md` (called A1 below; its lemmas are "A1 Lemma n"), as repaired in Part 0.

## Verdict

- **No kill criterion fired.** K5: the passage from Theorem A (the inverse theorem for the top coefficient, cited from
  `DAN12/C10U/PROOF.md`) to the pair (t₂, t₃) is written in full (Lemma W) and puts every frequency with a large
  class sum into a box of A1 Lemma 2 with B = b^(G/1000), at τ = b^(G/(2·10⁵)). K6: the ℓ¹ masses are at most
  (4 + ln b)^b·b^|T| (test) and H⁴ times that (model) (Lemmas P, Q), and the saving τ^(−1) pays for both at every
  ρ < 0.59η/(2·10⁵). K7: every rational pair of lcd ≤ B is a box centre (A1 Lemma 2), the offsets land within B, the
  class mod b − 1 is handled class by class, and the band has no end effect: A_b lies in ONE interval J with
  n_max ≤ 2|J| (Lemma B). K8: the four pieces partition the frequency set exactly (§2.2), and the complete list
  (b1)–(b12) is jointly satisfiable for all large b at C₀ = 100000001 and every tested 0 < η ≤ 1/20 (§2.4,
  `t4.out`, exact logarithmic arithmetic).
- **Proved here [V], on top of A1 as refereed and repaired [R], and Theorem A [S]:**
  **Theorem M (Lemma 16).** Under (b1), (b9)–(b11), for every test F ∈ 𝒞*(ρ) the minor part of D(F) is at most
  4b·H⁴(4 + ln b)^b·b^(ρb)·b^(−G/(2·10⁵)) ≤ e^(−101b).
  **Theorem 20′ (the assembly).** Let C₀ ≥ 10⁸, 0 < η ≤ 1/20, 0 < κ < 5/32, κ′ = (κ + 5/32)/2,
  ε = min(5/32 − κ′, 1/10) and 0 < ρ ≤ min(2·10⁻⁶·η, εη/8). For every b ∈ F₂ satisfying (b1)–(b12) (all large b),
  and every F ∈ 𝒞*(ρ): **|D(F)| ≤ 2^(|T|/2)·2^(−κG) + e^(−100b).** With κ ∈ [1/10, 5/32) this is (20) of A1, at
  a ρ-range (ρ ≤ 2·10⁻⁶η) that contains A1's ρ ≤ η/(3.2·10⁷).
- **It is the statement the consumer needs (§2.5):** for every η ∈ (0, 1/20] some ρ > 0 in the range satisfies the
  entropy condition of `Z12/S2L-R1-CONSUMER.md`; at η = 1/20, κ = 1/8, the largest ρ of the theorem (10⁻⁷) does.
- **Part 0 done:** A1 repaired exactly as the referee states (C1–C4); the unrepaired file is
  `Z12/s2l-a1/S2L-A1-MAJOR.before-repairs.md`; A1 ends with the list of changes by line.
- **Cited, not proved here:** Theorem A at d = 2, 3 [S]; A1 Lemmas 1, 2, 12, Theorem 3, Corollary 3A and Lemma 4
  [R: refereed, used as repaired]. The threshold b₀ is explicit and not evaluated finely: at C₀ = 100000001,
  η = 1/20 the list holds jointly from ln b = 8.9·10¹⁵ on (the balance (b11) binds; §2.4). The constant C of
  Theorem 3 is bounded here: ln C < 5·10¹³ (§2.3).
- **Tests (Part 3):** partition identity exact to 4·10⁻¹² (24 tests, four configurations, box cover multiplicity 1);
  ℓ¹ masses at most 0.022 of the bounds (36 words); Weyl shape consistent (every sum ≥ 0.75M within box scale 18
  of a rational pair, at every M from 24 to 64). No failure.

## Part 0. Repairs to A1 (done)

`Z12/S2L-A1-MAJOR.md` was copied unchanged to `Z12/s2l-a1/S2L-A1-MAJOR.before-repairs.md`, then changed exactly as the
referee's C1–C4 state, and nothing else: (b6) second half ≤ b³, Step 6's b-power b^3.85 ≤ b⁴ (and in Corollary 3A);
Corollary 3A's odd denominators up to B with the referee's two lines on (b5); (b7) 300H⁷B³4^G ≤ b^(G/4) for Lemma 4 and
D_min > 2B⁵b^(2w) in Lemma 2 (placed in (b1)); 59 for 58; the Part 1 indices y₂, y₃. Theorem 3's statement is unchanged.
The verdict names (b1)–(b7). The last section of A1, "Repairs after the referee (2027-01-01)", lists every change by line.

## Part 1. Lemma 16, in full

### 1.0 The band (Lemma B) [V]

**Lemma B.** Let b ∈ F₂, b ≥ 729. (i) A_b ⊂ J := {n ≥ 1 : u₀ ≤ log_b n < u₁} for ONE interval [u₀, u₁) with
u₁ − u₀ ∈ {1/6, 1/3}, on which L₂ = len n² and L₃ = len n³ are constant; so there is exactly one band.
(ii) L₂ ∈ {2L − 1, 2L}; hence b^(L−1) ≤ n < b^L on J. (iii) n_max ≤ 2|J| (n_max := max J). (iv) A_b = {n ∈ J :
n²(n + 1) ≡ 0 mod (b − 1)} contains every n ∈ J with (b − 1) | n, so |A_b| ≥ |J|/(b − 1) − 1.
*Proof.* (i) For n ≥ 1, len n^j = ⌊j·u⌋ + 1 with u = log_b n, so the length condition is f(u) := ⌊2u⌋ + ⌊3u⌋ = b − 2.
On [k, k + 1) (k ∈ ℤ≥0), f equals 5k, 5k + 1, 5k + 2, 5k + 3 on [k, k + 1/3), [k + 1/3, k + 1/2), [k + 1/2, k + 2/3),
[k + 2/3, k + 1), and 5k + 5 at k + 1. f is non-decreasing and every jump changes a floor, so {f = b − 2} is empty
if b ≡ 1 mod 5 and otherwise exactly one of these intervals (lengths 1/3, 1/6, 1/6, 1/3), on which both floors are
constant. b = 2ℓ ≡ 1 mod 5 iff ℓ ≡ 3 mod 5, which F₂ excludes. (This sharpens the record's "at most two bands".)
(ii) The four cases are b = 5k + 2, 5k + 3, 5k + 4, 5k + 5, with L = ⌊(b + 3)/5⌋ = k + 1 and L₂ = ⌊2u⌋ + 1 = 2k + 1,
2k + 1, 2k + 2, 2k + 2. So n < b^(L₂/2) ≤ b^L and n ≥ b^((L₂−1)/2) ≥ b^(L−1).
(iii) n_min ≤ b^(u₀) + 1 ≤ b^(u₁)b^(−1/6) + 1 ≤ (n_max + 1)/3 + 1, as b^(u₁) ≤ n_max + 1 and b^(1/6) ≥ 3. So
|J| = n_max − n_min + 1 ≥ (2n_max − 1)/3 ≥ n_max/2 (n_max ≥ 2).
(iv) The class condition of A_b is n² + n³ ≡ b(b − 1)/2 = ℓ(b − 1) ≡ 0 mod (b − 1) [R: A1 Part 1, refereed]. ∎
Under (b10) below, |J| ≥ b^(L−1)/2 ≥ 2(b − 1), so |J|/|A_b| ≤ 2(b − 1); this is what the present report uses. A1's
Step 4 still uses the cited |A_b| ≥ b^(L−2)/2, and it follows from Lemma B: the classes 0 and −1 are both admissible
(n ≡ −1 gives n + 1 ≡ 0), so |A_b| ≥ 2(|J|/(b − 1) − 1) ≥ b^(L−1)/(b − 1) − 2 ≥ b^(L−2)/2 under (b10). Every admissible class c mod b − 1 meets J in M_c consecutive terms of the progression, with
(b − 1)(M_c − 1) < |J| ≤ (b − 1)(M_c + 1); under (b10), M_c ≥ |J|/(b − 1) − 1 ≥ b^(L−2)/4 ≥ 4B.

### 1(a) The statement

Fix b ∈ F₂ and the band J. The frequency set is 𝒦 = ℤ/D₂ × ℤ/D₃; A1 Lemma 1 gives, exactly,
  D(F)·|A_b| = Σ_(k∈𝒦) Ĉ(k)·N(k),  N(k) = Σ_(n∈A_b) e(t₂n² + t₃n³) = Σ_(c admissible) S_c(k),  t_j = k_j/D_j,
  S_c(k) := Σ_(n∈J, n≡c mod b−1) e(t₂n² + t₃n³),  Ĉ(k) = Φ̂₂(k₂)Φ̂₃(k₃) − Ψ̂₂(k₂)Ψ̂₃(k₃).
A **box** is A1 Lemma 2's set {k : |k_j − D_jr_j| ≤ B (mod D_j), j = 2, 3} for a centre r = θ + (l + a2^(−d))b^(−w)
(θ of lcd q ≤ B coprime to b, l mod b^w, 0 ≤ d ≤ log₂B, a jointly primitive mod 2^d, a = 0 if d = 0).
**The minor set** is 𝔐 := 𝒦 ∖ ⋃(boxes). It does not depend on the class: the class enters only through S_c.
**The minor part** is D_𝔐(F) := |A_b|^(−1)·Σ_(k∈𝔐) Ĉ(k)N(k).
**Theorem M (Lemma 16) [V].** Let τ := b^(G/(2·10⁵)). Assume (b1), (b9), (b10). Then for every k ∈ 𝔐 and every
admissible c, |S_c(k)| ≤ |J|/(bτ); hence |N(k)| < |J|/τ. If also (b11), then for every test F whose masks off a set T,
|T| ≤ ρb, are phased characters (𝒞*(ρ)): |D_𝔐(F)| ≤ 4b·H⁴·(4 + ln b)^b·b^(ρb)·τ^(−1) ≤ e^(−101b).

### 1(b) The Weyl step

**Cited [S] (Theorem A of `DAN12/C10U/PROOF.md`, §0.2, proved in its §1).** Let d ≥ 1, P(m) = γ_dm^d + … + γ₀ real,
M ≥ 1 an integer, 0 < δ ≤ 1. If |Σ_(0≤m<M) e(P(m))| ≥ δM, then some integer 1 ≤ Q ≤ 2^(a_d)δ^(−e_d) has
‖Qγ_d‖ ≤ 2^(c_d)δ^(−f_d)M^(−d); (a, e, c, f) = (6, 2, 16, 6) at d = 2 and (31, 10, 74, 26) at d = 3.

**Lemma W [V].** Let b satisfy (b1) and (b10), let τ ≥ 1 with **2^919·b⁴·τ^182 ≤ B** (this is (b9) at
τ = b^(G/(2·10⁵))), let k ∈ 𝒦 and c an admissible class. If |S_c(k)| > |J|/(bτ), then k lies in a box.
*Proof.* **W0 (set-up).** Write n = X₀ + (b − 1)m, 0 ≤ m < M := M_c, X₀ the least element of J in the class. Then
P(m) := t₂n² + t₃n³ = γ₃m³ + γ₂m² + γ₁m + γ₀ with
  γ₃ = (b − 1)³t₃,  γ₂ = (b − 1)²(t₂ + 3X₀t₃).
Put δ := |S_c(k)|/M ∈ (0, 1]. Since |J| > (b − 1)(M − 1) and M ≥ 2: δ > |J|/(bτM) ≥ (b−1)(M−1)/(bMτ) ≥ 1/(4τ).
Also X₀ ≤ n_max ≤ 2|J| ≤ 2(b − 1)(M + 1) ≤ 4(b − 1)M (Lemma B(iii)), and D_j ≤ b·n_max^j (as n_max^j ≥ b^(L_j−1)), so
  D₂ ≤ 16b³M²,  D₃ ≤ 64b⁴M³.                                                                           (W0)
**W1 (the cubic coefficient).** Theorem A (d = 3) gives 1 ≤ Q₃ ≤ 2^31δ^(−10) and, with a the integer nearest to Q₃γ₃
and ε₃ := Q₃γ₃ − a, |ε₃| ≤ 2^74δ^(−26)M^(−3). Note Q₃ ≤ 2^31(4τ)^10 ≤ B ≤ M (by (b9), (b10)).
**W2 (classes mod Q₃).** S_c = Σ_(0≤s<Q₃) S_s, S_s := Σ_(0≤m″<K_s) e(P(s + Q₃m″)), K_s = ⌈(M − s)/Q₃⌉ ≤ 2M/Q₃; some s
has |S_s| ≥ δM/Q₃. For integers m″: (a/Q₃)(s + Q₃m″)³ ≡ as³/Q₃ (mod 1), since (s + Q₃m″)³ − s³ ∈ Q₃ℤ. Hence
  P(s + Q₃m″) ≡ as³/Q₃ + ψ(m″) + P₂(m″),  ψ(m″) := (ε₃/Q₃)(s + Q₃m″)³,  P₂(m″) := γ₂(s + Q₃m″)² + γ₁(s + Q₃m″) + γ₀,
and P₂ is a quadratic polynomial in m″ with top coefficient Q₃²γ₂.
**W3 (partial summation).** ψ is monotone on 0 ≤ m″ < K_s (0 ≤ s + Q₃m″ < M) and varies by at most |ε₃|M³/Q₃ there,
so g := e(ψ) has Σ_(m″)|g(m″+1) − g(m″)| ≤ 2π|ε₃|M³/Q₃ ≤ 2π·2^74δ^(−26). Abel summation with Z_k := Σ_(m″<k) e(P₂(m″))
gives |S_s| ≤ (1 + 2π·2^74δ^(−26))·max_(1≤k≤K_s)|Z_k|. As 1 + 2π·2^74δ^(−26) ≤ 2^78δ^(−26), some 1 ≤ k ≤ K_s has
  |Z_k| ≥ Y := 2^(−78)δ^27·M/Q₃.
**W4 (the quadratic coefficient).** Theorem A (d = 2) for Z_k (length k, δ′ := |Z_k|/k ≥ Y/K_s ≥ 2^(−79)δ^27) gives
1 ≤ Q₂ ≤ 2^6δ′^(−2) ≤ 2^164δ^(−54) and, using k ≤ K_s ≤ 2M/Q₃, |Z_k| ≥ Y and Q₃ ≤ 2^31δ^(−10):
  ‖Q₂Q₃²γ₂‖ ≤ 2^16δ′^(−6)k^(−2) = 2^16k⁴|Z_k|^(−6) ≤ 2^16K_s⁴Y^(−6) ≤ 2^488·Q₃²·δ^(−162)·M^(−2) ≤ 2^550·δ^(−182)·M^(−2).
**W5 (the pair).** Put q := Q₂Q₃²(b − 1)³ ≤ 2^226·δ^(−74)·(b − 1)³. Multiplying γ₂ = (b−1)²(t₂ + 3X₀t₃) by (b−1)Q₂Q₃²
and using Q₃(b − 1)³t₃ = Q₃γ₃ = a + ε₃:
  (b − 1)·Q₂Q₃²γ₂ = q·t₂ + 3X₀Q₂Q₃·(a + ε₃),   q·t₃ = Q₂Q₃·(a + ε₃).
As 3X₀Q₂Q₃a ∈ ℤ and ‖mx‖ ≤ |m|·‖x‖:
  ‖q t₂‖ ≤ (b − 1)·2^550δ^(−182)M^(−2) + 12(b − 1)M·2^(164+31+74)δ^(−90)M^(−3) ≤ 2^551·(b − 1)·δ^(−182)·M^(−2),
  ‖q t₃‖ ≤ Q₂Q₃|ε₃| ≤ 2^269·δ^(−90)·M^(−3).
**W6 (into a box).** Let u_j be the integer nearest to q·t_j and r_j := u_j/q, so ‖t_j − r_j‖ ≤ ‖q t_j‖/q. The pair
(r₂, r₃) has lcd dividing q ≤ 2^226(4τ)^74 b³ = 2^374 b³τ^74 ≤ B. By (W0) and δ ≥ 1/(4τ):
  D₂‖t₂ − r₂‖ ≤ 16b³M²·2^551bδ^(−182)M^(−2) = 2^555 b⁴δ^(−182) ≤ 2^919 b⁴τ^182 ≤ B,
  D₃‖t₃ − r₃‖ ≤ 64b⁴M³·2^269δ^(−90)M^(−3) ≤ 2^455 b⁴τ^90 ≤ B.
By A1 Lemma 2 (cover: every rational pair of lcd ≤ B is a centre; it needs ℓ^w > B, in (b1)) (r₂, r₃) is a box
centre, and |k_j − D_jr_j| ≤ B (mod D_j): k lies in its box. ∎
*Remarks.* (1) Nothing is lost at the class: the (b − 1)³ in q is ≤ b³ and lies inside the allowed lcd ≤ B, and the
denominators of the centres need not be coprime to b − 1. (2) The order is: Theorem A on the full class sum (d = 3),
then the pigeonhole over s and Abel summation (no absolute value inside Z_k), then Theorem A on the partial sum (d = 2);
the monotonicity in W4 (k⁴|Z_k|^(−6) increasing in k and decreasing in |Z_k|) is what lets the partial sum be short.
(3) τ and B: the step needs B ≥ 2^919 b⁴τ^182; with B = b^(G/1000) fixed by Theorem 3 and Lemma 4, any
τ ≤ (b^(G/1000)/(2^919b⁴))^(1/182) works; τ = b^(G/(2·10⁵)) leaves the margin b^(9G/10⁵) ≥ 2^919 b⁴ ((b9)).
*Proof of the first claim of Theorem M.* If k ∈ 𝔐, Lemma W gives |S_c(k)| ≤ |J|/(bτ) for every admissible c; at most
b − 1 classes are admissible, so |N(k)| ≤ (b − 1)|J|/(bτ) < |J|/τ. ∎

### 1(c) The ℓ¹ masses

**What is summed.** The minor part is Σ_(k∈𝔐) Ĉ(k)N(k) with Ĉ the difference coefficient of A1 Lemma 1. It is bounded
by |Σ_(k∈𝔐)Ĉ(k)N(k)| ≤ max_(𝔐)|N|·Σ_(k∈𝔐)|Ĉ(k)|, and for each k, |Ĉ(k)| ≤ |Φ̂₂(k₂)Φ̂₃(k₃)| + |Ψ̂₂(k₂)Ψ̂₃(k₃)|. The two
parts of one coefficient are bounded separately (no cancellation between test and model is used), each k ∈ 𝔐 occurs
once, and enlarging the index set from 𝔐 to 𝒦 adds only non-negative terms:
  Σ_(k∈𝔐)|Ĉ(k)| ≤ ‖Φ̂₂‖₁‖Φ̂₃‖₁ + ‖Ψ̂₂‖₁‖Ψ̂₃‖₁,  ‖f̂‖₁ := Σ_(k mod D_j)|f̂(k)|.
Nothing is counted twice and nothing is left out.

**Lemma P (the test) [V, from A1 Lemmas 1 and 12, R].** For any masks, ‖Φ̂₂‖₁‖Φ̂₃‖₁ ≤ ∏_(p<b) σ(f_p), σ(f) :=
Σ_(c<b) sup_(x∈[c/b,(c+1)/b)) |φ_f(x)|; for F ∈ 𝒞*(ρ) this is ≤ (4 + ln b)^(b−|T|)·b^|T|.
*Proof.* By A1 Lemma 1, Φ̂_j(k) = ∏_(i<L_j) φ_(f_(j,i))(b^i k/D_j) exactly. A1 Lemma 12 with m = L_j digits: for
x = k/D_j ∈ [k/b^m, (k+1)/b^m), Σ_(k<b^m) ∏_i |φ_(g_i)(b^i x)| ≤ Σ_k sup_(cell k) ∏_i|φ_(g_i)(b^i ·)| ≤ ∏_i σ(g_i). The two
words have L₂ + L₃ = b positions; σ ≤ b always and σ ≤ 4 + ln b for a phased mask (A1 Lemma 12). ∎

**Lemma Q (the model) [V].** ‖Ψ̂₂‖₁‖Ψ̂₃‖₁ ≤ |Θ|²·∏_(p guard)σ(f_p)·(4 + ln b)^(W₂+W₃) ≤ H⁴·(4 + ln b)^(b−|T|)·b^|T|.
*Proof.* Ψ_j(X) = Lo_j(X)·(P_ΘM_j)(core X)·Hi_j(X) and P_ΘM_j(y) = Σ_(θ∈Θ) M̃_j(θ)e(θy). For 0 ≤ y = Σ_(i<W_j) z_ib^i <
b^(W_j), e(θy) = ∏_i e(θb^i z_i), and z ↦ e(θb^iz) is a phased character (ξ = 1, β = θb^i). So
Ψ_j = Σ_θ M̃_j(θ)·Π_(j,θ), where Π_(j,θ) is the digit product with the guard masks of F and these phased core masks.
By linearity of the transform and the triangle inequality, ‖Ψ̂_j‖₁ ≤ Σ_θ |M̃_j(θ)|·‖Π̂_(j,θ)‖₁ ≤ |Θ|·∏_(guard of j)σ·
(4 + ln b)^(W_j) (Lemma P for Π_(j,θ); |M̃_j| ≤ 1 as |M_j| ≤ 1). |Θ| ≤ Σ_(q≤H) q ≤ H². Finally σ ≤ b on the r_g ≤ |T|
guard positions in T, σ ≤ 4 + ln b elsewhere, and 4 + ln b ≤ b, so the product is ≤ (4 + ln b)^(b−|T|)b^|T|. ∎
(This is A1's "H⁴ times the same", now proved. The core positions of T cost nothing in the model: the projection
replaces their masks.)

### 1(d) The balance

*Proof of the second claim of Theorem M.* By 1(b), 1(c) and Lemma B(iv) (|J|/|A_b| ≤ 2(b − 1) under (b10)):
  |D_𝔐(F)| ≤ |A_b|^(−1)·(|J|/τ)·(1 + H⁴)(4 + ln b)^(b−|T|)b^|T| ≤ 4b·H⁴·(4 + ln b)^b·b^(ρb)·τ^(−1),
and with H ≤ e^(C₀b) this is ≤ e^(−101b) whenever (b11) holds:
  **(b11)** ln(4b) + 4C₀b + b·ln(4 + ln b) + ρb·ln b + 101b ≤ (G/(2·10⁵))·ln b. ∎
**The ρ-range.** With G ≥ 0.59ηb ((b1)), (b11) holds for all large b whenever ρ < 0.59η/(2·10⁵) = 2.95·10⁻⁶η (the
left side is ρb ln b + O(b ln ln b), the right side ≥ 2.95·10⁻⁶ηb ln b); it fails for every b when ρ > G/(2·10⁵b),
i.e. the method's limit is ρ < (3 + o(1))·10⁻⁶η at this τ (at most 3.3·10⁻⁶η for any τ allowed by (b9)). The theorem
is stated for **ρ ≤ 2·10⁻⁶η**, which contains A1's ρ ≤ η/(3.2·10⁷) (the sketch's R/G ≤ 1/(19.2·10⁶)).
**The conditions added:** (b9) 2^919b⁴τ^182 ≤ B (Lemma W); (b10) b^(1/6) ≥ 3 and b^(L−2) ≥ 16B (Lemma B: n_max ≤ 2|J|,
|J| ≥ 2(b − 1), M_c ≥ 4B); (b11) the balance. (b9) reads (9G/10⁵ − 4)·ln b ≥ 919·ln 2; (b10) is weak.

## Part 2. The assembly

### 2.1 The theorem

**Theorem 20′ [V, given Theorem A [S] and A1 as refereed and repaired [R]].** Let C₀ ≥ 10⁸, 0 < η ≤ 1/20, 0 < κ < 5/32,
κ′ := (κ + 5/32)/2, ε := min(5/32 − κ′, 1/10), 0 < ρ ≤ min(2·10⁻⁶η, εη/8). For every b ∈ F₂ that satisfies (b1)–(b12)
of §2.3 — which hold for all b ≥ b₀(C₀, η, κ, ρ) — and every test F ∈ 𝒞*(ρ):
  |D(F)| ≤ 2^(|T|/2)·2^(−κG) + e^(−100b).
In particular (κ = 1/8 or any κ ∈ [1/10, 5/32)) the bound (20) of A1 holds for 0 < ρ ≤ 2·10⁻⁶η. The rate: since
G ≥ 0.6η(b − 1) − 1, |D(F)| ≤ e^(−c₁b) for F ∈ 𝒞(ρ) ⊂ 𝒞*(ρ) and large b, for every c₁ < (0.6κη − ρ/2)·ln 2; the best
exponent available is κ → 5/32, i.e. c₁ → (3η/32 − ρ/2)·ln 2 ≈ 0.065η.

### 2.2 The pieces are all of D's expansion and are disjoint [V]

By A1 Lemma 1 (exact), D(F)|A_b| = Σ_(k∈𝒦)Ĉ(k)N(k) over the single band (Lemma B(i)). By A1 Lemma 2 under (b1) the
boxes are pairwise disjoint and each box has unique parameters (θ, l, d, a); its case is decided by (q, d) alone:
**cleared** (q ≤ H, d ≤ G − w), **Case A** (q > H), **Case B** (q ≤ H, d > G − w) — three conditions that partition the
parameter set. 𝔐 is the complement of the union of the boxes. Hence 𝒦 = 𝒦_cl ⊔ 𝒦_A ⊔ 𝒦_B ⊔ 𝔐 and
  D(F) = D_cl + D_A + D_B + D_𝔐,  D_• := |A_b|^(−1)Σ_(k∈𝒦_•)Ĉ(k)N(k).
The errors of Steps 3 and 4 of A1 are not further pieces of D: they are terms of the estimates of D_B (Theorem 3) and of
D_A (Corollary 3A); nothing is counted twice. In Case B they are ≤ 3·2^(−G), inside Theorem 3's bound. In Case A they
are NOT inside e^(−100b) through (b5) (which gives only 2^(−G)): they are ≤ 2e^(−101b) after normalisation by (b5′) of
§2.3, which (b11) implies. Bounds: |D_cl| ≤ b^(−G/2) (A1 Lemma 4, under (b2), (b7)); |D_A| ≤ e^(−100b) + 2e^(−101b)
(Corollary 3A: main term ≤ e^(−100b) by C₀ ≥ 10⁸ and (b8), under (b1)–(b7); Steps 3–4 errors ≤ 2e^(−101b) by (b5′));
|D_B| ≤ C·b⁴·2^(|T|/2)·2^(−κ′G) (Theorem 3 at κ′, whose hypothesis is ρ ≤ εη/8, under (b1)–(b6)); |D_𝔐| ≤ e^(−101b)
(Theorem M). Hence
  |D(F)| ≤ e^(−100b) + 2^(|T|/2)·[C b⁴2^(−κ′G) + b^(−G/2) + 3e^(−101b)] ≤ e^(−100b) + 2^(|T|/2)·2^(−κG):
the first two terms are ≤ 2^(−κG)/3 each by (b12), and the third needs 9e^(−101b) ≤ 2^(−κG), which holds for every
b ≥ 1 since κG·ln 2 ≤ (5/32)·0.6η(b + 3)·ln 2 ≤ 0.0033(b + 3) < 101b − ln 9. ∎
Test (i) (Part 3) checks the partition and the identity numerically, with the actual boxes.

### 2.3 The complete list of conditions

Parameters: C₀ ≥ 10⁸; 0 < η ≤ 1/20; κ, κ′, ε, ρ as in Theorem 20′. b ∈ F₂; G = ⌊3ηL⌋, L = ⌊(b+3)/5⌋, w = ⌊G/8⌋,
v = ⌊G/2⌋, B = b^(G/1000), H = ⌊e^(C₀b)⌋, τ = b^(G/(2·10⁵)), ε_b = 2 ln(4 + ln b)/ln b, D_min = b^(L₂) ≥ b^(2L−1).
- (b1) ℓ^w > B; D_min > 2B⁵b^(2w); w ≥ 1; G ≥ 0.59ηb (and W_j = L_j − 2G ≥ G). [A1 §3.0, C3]
- (b2) H⁴ ≤ b^G/5.  (b3) ⌈log_b(8B³)⌉ ≤ (G − w)/2.  (b4) ε_b ≤ ε/2.  [A1 §3.0]
- (b5) 10⁴H⁵B⁸b^(−v) ≤ 2^(−G) and 10⁴H⁴B¹⁰b^(w+6−L) ≤ 2^(−G).  [A1 §3.0; covers Case A by C2]
- (b6) 2B + 2 ≤ b^v and (3 + ln(2B+2))² ≤ b³.  [A1 §3.0 as corrected, C1]
- (b7) 300H⁷B³4^G ≤ b^(G/4).  [C3, Lemma 4]
- (b8) C·b⁴·2^(ρb/2)·59·(H/2)^(−1/40)·2^(2εw)·(2w + 20) ≤ e^(−100b).  [Corollary 3A's last step, "b large" in A1,
  written out here with the referee's 59 and H/2 of C2; it covers the MAIN term of Case A only]
- (b9) 2^919·b⁴·τ^182 ≤ B.  (b10) b^(1/6) ≥ 3 and b^(L−2) ≥ 16B.  (b11) the balance of 1(d).  [new, Lemma 16]
- (b12) 3C·b⁴·2^(−κ′G) ≤ 2^(−κG), 3b^(−G/2) ≤ 2^(−κG), 3e^(−101b) ≤ 2^(−κG).  [new, the assembly]
- (b5′) 10⁴H⁵B⁸b^(−v) ≤ e^(−101b) and 10⁴H⁴B¹⁰b^(w+6−L) ≤ e^(−101b).  [for the Case-A errors of Steps 3–4; implied by
  (b11), so not a new entry of the list] With the Case-A counts of the A1 referee's C2 (Step 3 ≤ 10⁴H⁵B⁸b^(−v)|𝔟|,
  Step 4 ≤ 5·10³H⁴B¹⁰b^(w+4) ≤ 10⁴H⁴B¹⁰b^(w+6−L)·|A_b| as |A_b| ≥ b^(L−2)/2), (b5′) makes them ≤ e^(−101b)(|𝔟| + |A_b|),
  i.e. ≤ 2e^(−101b) after normalisation (one band: |𝔟| = |A_b|).
  *(b11) ⟹ (b5′) [V].* (b11) gives (G/(2·10⁵))·ln b ≥ (4C₀ + 101)b + b·ln(4 + ln b) ≥ (4C₀ + 101)b + ln 10⁴ (b ≥ 7),
  and also G ≥ 2·10⁵·101b/ln b ≥ 2·10⁷. Use ln H ≤ C₀b, ln B = (G/1000) ln b and the worst corners v ≥ G/2 − 1,
  w ≤ G/8, G = ⌊3ηL⌋ ≤ 0.15L. First half: it reads (v − 8G/1000)·ln b ≥ 5C₀b + 101b + ln 10⁴; the left side is
  ≥ (0.492G − 1) ln b ≥ 0.49G ln b = 98 000·(G/(2·10⁵)) ln b ≥ 98 000·((4C₀ + 101)b + ln 10⁴), more than enough.
  Second half: it reads (L − w − 6 − G/100)·ln b ≥ 4C₀b + 101b + ln 10⁴; the factor is ≥ L − 0.135G − 6 ≥
  0.9797L − 6 ≥ 0.15L/(2·10⁵) ≥ G/(2·10⁵) for L ≥ 7, so the left side is ≥ (G/(2·10⁵)) ln b, which suffices. ∎
**The constant C** of Theorem 3 and Corollary 3A. A1 uses 2.2^(ω(q)) ≤ C₁q^(1/40). The least such C₁ is
C₁ = ∏_(p < 2.2^40) 2.2·p^(−1/40) (for q = ∏p^(a_p), 2.2^(ω(q))q^(−1/40) ≤ ∏_(p|q) max(1, 2.2p^(−1/40))), so
ln C₁ ≤ π(2.2^40)·ln 2.2 < 2.2^40·ln 2.2 < 4·10¹³ [V]. The other factors of C named in A1 Step 6 (3, 2.2, 59, 11,
8^(ε′), e^(0.09), the factor 3 of the errors) multiply to less than 10⁵ [R]. So ln C < 5·10¹³, the value used below.

### 2.4 Joint satisfiability at the consumer's constants [V, exact logarithmic arithmetic, `t4_thresholds.py` → `t4.out`]

Every condition was evaluated at b = e^x in 60-digit decimal arithmetic (b itself represented), at every corner of
the ranges of the integer parameters (G ∈ [0.6η(b−1) − 1, 0.6η(b+3)], w ∈ [G/8 − 1, G/8], v ∈ [G/2 − 1, G/2],
L ∈ [(b−1)/5, (b+3)/5], ln H ∈ [C₀b − ln 2, C₀b]; each condition is affine or monotone in each of these for fixed x, so the
corners suffice), with κ = 1/8, κ′ = 9/64, ε = 1/64, ρ = 2·10⁻⁶η (the largest ρ; a smaller ρ only helps), ln C = 5·10¹³,
on the grid x = ln b = 10^(i/20), 10 ≤ x ≤ 1.78·10¹⁸. Result (T4 below):

| C₀ | η | ρ | (b2) | (b5) | (b7) | (b11) | joint, from ln b = |
|---|---|---|---|---|---|---|---|
| 100000001 | 1/20 | 10⁻⁷ | 1.41·10¹⁰ | 3.55·10¹⁰ | 1.00·10¹¹ | 8.91·10¹⁵ | 8.91·10¹⁵: all hold up to 1.78·10¹⁸ |
| 100000001 | 1/100 | 2·10⁻⁸ | 7.08·10¹⁰ | 1.78·10¹¹ | 5.01·10¹¹ | 4.47·10¹⁶ | 4.47·10¹⁶: all hold up to 1.78·10¹⁸ |
| 100000001 | 1/1000 | 2·10⁻⁹ | 7.08·10¹¹ | 1.78·10¹² | 5.01·10¹² | 4.47·10¹⁷ | 4.47·10¹⁷: all hold up to 1.78·10¹⁸ |

(C₀ = 10⁸ gives the same thresholds to three digits.) All other conditions hold from ln b ≤ 2.3·10⁹ ((b5) second
half), ≤ 2.0·10³ ((b4)) and ≤ 45 (the rest, (b12a) included with ln C = 5·10¹³). Thresholds are grid points (ratio
10^(1/20)); the balance (b11) fails at the grid point below the joint threshold, so b₀ is of order e^(9·10¹⁵) at
η = 1/20. (b5′) is not on the grid of `t4_thresholds.py`; it follows from (b11) (§2.3), so it holds from the joint
threshold on.

Every condition has the form "α·b·ln b − β·b − O(ln b) ≥ 0" (or weaker) with α > 0 once divided suitably, so its slack
increases beyond its root and "holds from the threshold on the grid" means "holds for all larger b" [J, by inspection
of each line of `t4_thresholds.py`]. The binding conditions are the balance (b11) and (b2)/(b7) (ln b ≳ C₀/η); the A1
list was not jointly satisfiable (C1), the corrected list is. For smaller η the thresholds scale like 1/η.

### 2.5 Is it the statement the consumer needs? [V for the implication; the consumer's need R, `Z12/S2L-R1-CONSUMER.md`]

The consumer needs, for each p with C₀ = 100000001 and 0 < η ≤ 1/20, some ρ > 0 and c₁ > H(ρ/2) + (ρ/2)·ln 2 (natural
entropy, the Lean split) with |D(F)| ≤ e^(−c₁b) for every F ∈ 𝒞(ρ) and all large b ∈ F₂. Theorem 20′ at κ gives every
c₁ < (0.6κη − ρ/2)·ln 2 for F ∈ 𝒞(ρ) ⊂ 𝒞*(ρ) (the class, the normalisation and D are the consumer's: A1 Part 1,
refereed). So it suffices that H(ρ/2) + (ρ/2)ln 2 < (0.6κη − ρ/2)ln 2 for some ρ ≤ min(2·10⁻⁶η, εη/8); for fixed η the
left side tends to 0 with ρ and the right side to 0.6κη·ln 2 > 0, so such ρ exists for every η. Numbers (`t4.out`,
computed with the safer 0.59 in place of 0.6): at η = 1/20, 1/100, 10⁻³, 10⁻⁶ and κ = 0.1, 0.125, 0.15 the
condition holds at the largest ρ of the theorem (η = 1/20, κ = 1/8, ρ = 10⁻⁷: 9.3·10⁻⁷ against 2.6·10⁻³), hence at
every smaller ρ (the left side increases and the right side decreases with ρ); in general the whole range
ρ ≤ 2·10⁻⁶η works whenever ln(1/η) < 4·10⁴ (the ratio of the sides is about 2.4·10⁻⁵·(ln(10⁶/η) + 1.7)·(0.1/κ)),
and a smaller ρ otherwise. **Yes: as proved (on paper, given the cited items), the
theorem is the statement the consumer needs, at a rate c₁ ≈ 0.6κη ln 2 (up to ≈ 0.065η) and a ρ it can use**; the
restatements of `near_bound` and its callers with a budget parameter, named in S2L-R1, are still needed and are not
written in Lean. What follows for existence is not addressed here.

## Part 3. Tests (own programs; `Z12/s2l-a2/`; run on the compute machine at nice 19, one process at a time, about
two minutes in all; stderr of every run empty)

**(i) The partition identity** `t1_partition.c` → `t1_b10_H1.out`, `t1_b10_H4.out`, `t1_b14_H1.out`, `t1_b14_H3.out`.
*Exercises:* A1 Lemma 1 (exact factorisation), A1 Lemma 2 (boxes disjoint, unique parameters) and §2.2 (the four pieces
sum to D), and the inequality chain of 1(c). *Set-up:* toy band n ∈ [n₀, n₀ + 450) with n²(n+1) ≡ 0 mod (b − 1),
words X_j = n^j mod b^(L_j); b = 10 (L₂, L₃) = (3, 4) and b = 14 (3, 3); G = w = 1, B = 4, H ∈ {1, 4} resp. {1, 3}
(H = 1: the q = 3 boxes are Case A; H ≥ 3: Case A empty); six tests in 𝒞*: common phased χ with T = ∅; two random
unimodular positions; the worst-cell χ (β = 1/(2b)) with three chirp positions e(z²/2b); χ = 1 with every core position
an arbitrary bounded mask; per-position phased with one mask (1 + i(−1)^z)/√2; all guard positions random unimodular.
The transforms are computed by brute-force DFT on ℤ/D_j (independent of Lemma 1), all 10⁷ resp. 7.5·10⁶ frequencies
are classified by enumerating every box, and Ĉ(k)N(k) is summed per piece. *Failure would be:* |Σ pieces − D_direct|
above rounding, a frequency in two boxes, or |D_𝔐| > Σ_𝔐|Ĉ||N| > max_𝔐|N|·(mass_Φ + mass_Ψ).
*Outcome:* Lemma 1's product formula agrees with the DFT to 5.2·10⁻¹³; the box cover has multiplicity exactly 1 in all
four configurations (14 400 resp. 28 224 centres); |Σ pieces − D_direct| ≤ 4.3·10⁻¹² for all 24 tests (D_direct of
size 1 to 30); the chain holds in every test. All four pieces are non-trivial (e.g. b = 10, H = 1, test 1: cleared
0.002, Case A 6.4, Case B 0.26, minor 21). At these sizes the minor piece dominates (the toy has no saving). **Pass.**

**(ii) The ℓ¹ masses** `t2_mass.c` → `t2.out`. *Exercises:* Lemmas P and Q. Words of L = 6 digits at b = 10
(G = 1, H = 7 and G = 2, H = 9), L = 5 at b = 14 and L = 4 at b = 22 (G = 1, H = 5); nine families each, chosen to make
the mass large: χ = 1; the worst β (found by scanning σ(β): β = 1/(2b)); random β; per-position random phased; two chirp
guard positions; two (1 + i(−1)^z)/√2 core positions; all guard positions random unimodular; every position a chirp
(non-phased, r = L). Exact sums over all D = b^L frequencies (product formula, checked against DFT in (i)); the model's
transform from M̃(θ) and the closed-form kernel. *Failure would be:* a ratio above 1. *Outcome:* largest ratio to the
test bound 0.022 (b = 22, β = 1/(2b)), to the model bound with Σ_θ|M̃(θ)| 0.0077, to the H²-form bound 0.0004; the
grid sup of σ is 3.33, 3.57, 3.88 against 4 + ln b = 6.30, 6.64, 7.09. **Pass** (the bounds are far from sharp at
these sizes, as expected: σ ≈ 2 + ln(b)/2 in practice).

**(iii) The Weyl step's shape** `t3_weyl.c` → `t3.out`. *Exercises:* Lemma W in its m-scale form (a_j = (b−1)^j t_j up
to the class shift): large sums lie near rational pairs of small denominator with small offsets. Full grid
a₂ = j₂/M², a₃ = j₃/M³ (a₃ ≤ 1/2 by symmetry), M = 24, 32, 48, 64 (linear coefficient 0, and 1/7 at M = 48);
box scale β(a) = min_(q≤2048) max(q, M²‖a₂ − u₂/q‖, M³‖a₃ − u₃/q‖), exactly from the integers. *Failure would be:* a
point with |S| ≥ δM, δ above the extreme-value level of the grid, with no rational pair (β > 2048), or a max β at
fixed such δ growing with M (Theorem A makes it bounded in M). *Outcome:* at δ = 0.9 max β = 2 (6 with a₁ = 1/7);
at δ = 0.75, max β = 18 for every M; at δ = 0.6, max β ∈ [60, 85] for every M; below δ ≈ 0.55 the max β grows
with M (64 → 358), as expected from the extreme values of ~M⁵/2 sums that behave like independent ones (heuristic
level √(ln(M⁵/2)/M) = 0.80, 0.72, 0.62, 0.56 for M = 24, 32, 48, 64), not from structure. With a₁ = 0 the largest
sum off the boxes (β > B) is 0.83–0.84·M for 2 ≤ B ≤ 16 (a₁ = 1/7: 0.97·M for B ≤ 4, 0.82·M for 6 ≤ B ≤ 16),
0.67–0.69·M at B = 32 and 0.59–0.64·M at B = 64, the same at every M, and then drops to the noise level. The proved
constants (2^919 b⁴(4τ)^182) are vacuous at toy sizes. **Pass** (shape only; the asymptotic constants are not tested).

## What a referee should attack first

1. **Lemma W, steps W2–W5**: the passage from the top coefficient to the pair; the identity of W5 with the term
   3X₀t₃ (X₀ up to 4(b − 1)M), the monotone ψ and Abel summation in W3, and Theorem A applied to a possibly short partial
   sum Z_k in W4 (the bound 2^16k⁴|Z_k|^(−6) ≤ 2^16K_s⁴Y^(−6)); every exponent (2^919, τ^182, 2^374 b³τ^74).
2. **Lemma B**: one band of u-length ≥ 1/6 (uses ℓ ≢ 3 mod 5), n_max ≤ 2|J|, D_j ≤ b·n_max^j, and |A_b| ≥ |J|/(b−1) − 1
   from the class 0 (it needs A_b's class condition exactly as A1 Part 1 reads it from the Lean).
3. **Lemma Q**: the model as a Θ-sum of digit products with phased core masks, and the use of A1 Lemma 12 for them.
4. **§2.2**: that every k is in exactly one piece (A1 Lemma 2's disjointness under (b1)) and that the Steps 3–4 errors
   are inside the Case-A/B bounds; the use of Theorem 3 at κ′ with its own ε.
5. **§2.3–2.4**: the bound ln C < 5·10¹³ (C₁ from the prime product; the rest [R]) and the corner arithmetic.

## What was read; machines; slips

- **Read:** the brief; `TOOLS/IVORY-RULES.md`; A1 and the referee's report in full; `Z12/S2L-R1-CONSUMER.md`;
  `DAN12/C10U/PROOF.md` §0.1–§1 and Appendix A; `Z12/N9-SPARSE-COMPARISON.md` §0–§2.1; `Z12/N10-ASSEMBLY.md` §4; the
  headings of the EXPERIMENTS entries Z12.12–Z12.15; the referee's threshold script and output; the outside sketch's
  §3 (boxes) and §6 (minor arcs) and its §7, as a lead only (its route, Dirichlet plus the cubic Weyl inequality, is
  replaced here by Theorem A, whose exponents are explicit; its exponents τ^11, τ^134 are not used).
  **Not read:** `Z12/READING-MATH.md` §1 (not needed: η's range is taken from the consumer), the liaison's log, the
  Lean text (no definition beyond A1 Part 1 was needed), A1's and the referee's programs (not run).
- **Machines.** Programs written here; compiled and run only on the compute machine (busy count 0 before each start;
  one detached sequential script, then the threshold script, each at nice 19 with a marker checked by `ls`; about
  three minutes of compute in all; nothing left running there). On this machine only file edits: one instantaneous
  sed, and two short Python string edits under `nice -n 19 timeout 20`; nothing under /tmp or /dev/shm; no Lean, lake, cargo, npm.
- **Slips.** The first start of the threshold script failed at once (the decimal exponent limit is MAX_EMAX, not 10¹⁸);
  fixed and rerun. In `t1` the printed mass bound uses the total toy word length in place of b (correct for the toy).

## Repairs after the referees (2027-01-01)

The text before these repairs is kept in `Z12/s2l-a2/S2L-A2-MINOR.before-repairs.md`. No statement of a lemma or a
theorem changes; Theorem 20′, its ρ-range and the list (b1)–(b12) are unchanged. Line numbers are those of this file.
- Lines 66–68 (after Lemma B): Lemma B no longer said to "replace" the cited |A_b| ≥ b^(L−2)/2; that bound, still used
  by A1's Step 4, is derived from Lemma B with the classes 0 and −1 (referee B, note N2; referee A §3 gives the same).
- Lines 190–198 (§2.2): the Case-A errors of Steps 3–4 are bounded by (b5′) at ≤ 2e^(−101b), not by (b5); |D_A| ≤
  e^(−100b) + 2e^(−101b); the assembly line carries 3e^(−101b), with 9e^(−101b) ≤ 2^(−κG) for every b (referee B, C1).
- Line 211 (§2.3, (b8)): (b8) covers the main term of Case A only (referee B, C1).
- Lines 214–223 (§2.3): (b5′) stated, with the Case-A counts and the derivation (b11) ⟹ (b5′) (referee B, C1).
- Lines 246–247 (§2.4): (b5′) is not on the threshold grid and follows from (b11) (referee B, C1).
The programs' empty stderr captures and the empty run log were deleted from `Z12/s2l-a2/` (the report says stderr was
empty). In A1 only Corollary 3A changed (second round of its repair list).
