# S2L-A1: the sparse comparison for one common character at b = 2ℓ at a small rate; the statement, the architecture, and the primitive dyadic levels in full

Author leg of brief `Z12/BRIEF-S2L-A1.md` (2027-01-01). One author, alone. Programs and outputs: `Z12/s2l-a1/`. Labels:
**[V]** proved here in full (Part 3 and the lemmas marked so) or verified by an exact computation (named); **[R]** read and
agreed, not checked line by line; **[S]** standard, with a reference; **[J]** judgement. Nothing here is a theorem of the
program before an independent referee has read it. Nothing about the existence of nice numbers is claimed.

## Verdict

- **No kill criterion fired.** K1: the sketch's bound (20) is exactly the statement the consumer needs, at the consumer's
  rate (Part 1). K2: the factorisation (30) holds exactly with the model's core part, and the short-block envelope (24)
  with the dyadic multiplicities is proved (Lemmas 1, 13). K3: no toy test in the common class shows growth in G at fixed b;
  every exact chain inequality holds (Part 4). K4: no contradiction with Z12.13, Z12.14 or the earlier witness (Part 5).
- **Proved here [V] (Theorem 3):** for every large b ∈ F₂ and every test whose masks are phased characters off a set T
  with |T| ≤ ρb (ρ ≤ εη/8, ε the margin below 5/32), the contribution of the major boxes with odd-part denominator q ≤ H and excess dyadic depth
  d > G − w is at most **C·b⁴·2^(|T|/2)·2^(−κG)** for every **κ < 5/32 = 0.15625** (the sketch claimed 0.116; the gain is
  an exponent 1/4 in place of 1/5 in the complete cubic sums, Lemma 9). It holds even with a different phased character
  at each non-exceptional position. The threshold b₀ is given by explicit inequalities (§3.0: (b1)–(b7), with (b6)
  corrected and (b7) added after the referee) and is not evaluated.
- **By-products, proved here with the same lemmas [V, to be refereed with Part 3]:** the cleared boxes (q ≤ H,
  d ≤ G − w) contribute at most b^(−G/2) (Lemma 4, under (b7)); the boxes with q > H at most e^(−100b) + 2e^(−101b) (Corollary 3A); the
  replacement and completion errors are below 2^(−G) (Steps 3, 4).
- **Not checked:** the minor arcs, i.e. the bound (42) for the exponential sum off the boxes and its use against the
  full-word ℓ¹ mass (Lemma 16). Hence **(20) is NOT proved here**: it follows from this report's lemmas plus Lemma 16.
  Lemma 16 is of standard type (Weyl's inequality and the usual extraction of rational approximations) but its exact
  form, with the progression mod b − 1 and the sketch's cutoffs, is the next leg.
- **A small new fact (Part 5(a); identity [V], transfer of N9.1's argument [R]):** the per-position form also fails
  through the cube, at the larger size ≥ ½·2^(−(G+4)/3) (masks building e(−n³/2^F)), against ½·2^(−(G+1)/2) for
  Z12.13's square witness. Outside the
  common class; consistent with (20) and Theorem 3.

## Part 1. The statement, and that it is the consumer's

**Objects [V: the Lean definitions `functional`, `kernel`, `weight`, `fractions`, `core`, `splice`, `rewritten`,
`guard`, `height`, `A`, `word`, `Phased`, `wordProduct` read].** b = 2ℓ ∈ F₂ = {2ℓ : ℓ an odd prime, ℓ ≢ 3 mod 5}.
L = ⌊(b+3)/5⌋, G = ⌊3ηL⌋ (the guard), H = ⌊e^(C₀b)⌋ (the height), e(x) = e^(2πix), ‖x‖ the distance to ℤ.
Θ = {u/q : 0 ≤ u < q ≤ H, gcd(u, q) = 1, gcd(q, b) = 1} (0 ∈ Θ; Θ is symmetric mod 1).
A_b = {n : len n² + len n³ = b, n² + n³ ≡ b(b−1)/2 mod (b−1)}. A band 𝔟 ⊂ A_b: fixed L₂ = len n², L₃ = b − L₂; it is
an interval J intersected with the admissible classes mod b − 1. Widths W_j = L_j − 2G; the core of n^j is
y_j(n) = ⌊n^j/b^G⌋ mod b^(W_j). The word w(n) lists the digits of n² (least significant first), then those of n³.
A **test** is F = ∏_(p<b) f_p(w_p) with |f_p| ≤ 1; on a band it splits as F = O_F(n)·M₂(y₂)M₃(y₃) (guard positions,
core positions). For M on [0, b^W): M̃(x) = b^(−W) Σ_(z<b^W) M(z)e(−xz); P_Θ M(y) = Σ_(θ∈Θ) M̃(θ)e(θy).
**The functional** `functional p b (wordProduct F)` is
  D(F) = |A_b|^(−1) Σ_(n∈A_b) O_F(n)·[M₂(y₂)M₃(y₃) − (P_Θ M₂)(y₂)(P_Θ M₃)(y₃)].
*Proof that this is the Lean object [V].* The Lean model term is Σ_z weight(n, z)F(rewritten n z), with weight the
kernel Σ_(θ,θ'∈Θ) cos 2π(θ(y₂−z₂) + θ'(y₃−z₃))/b^(W₂+W₃), and `rewritten` keeps the G low and the high digits and puts
the W_j digits of z_j in the core. By the symmetry of Θ mod 1 the cosine sum equals Σ e(θ(y₂−z₂) + θ'(y₃−z₃)); summing
over z gives O_F(n)·Σ_(θ,θ') M̃₂(θ)M̃₃(θ')e(θy₂ + θ'y₃) = O_F(n)(P_ΘM₂)(y₂)(P_ΘM₃)(y₃). ∎
**The class 𝒞(ρ):** tests with f_p = χ for every p ∉ T, |T| ≤ ρb, χ(d) = ξe(βd), |ξ| = 1, β real (the Lean `Phased`,
with β' = 2πβ). 𝒞*(ρ): the same with a phased χ_p that may depend on p.

**Theorem (20) (the sketch's claim, made precise; NOT proved here).** Let C₀ > 0, 0 < η ≤ 1/20, 0 < ρ ≤ η/(3.2·10⁷).
There is b₀(C₀, η, ρ) such that for every b ∈ F₂, b ≥ b₀, and every F ∈ 𝒞*(ρ):
  |D(F)| ≤ 2^(|T|/2)·2^(−G/10) + e^(−100b).
(The ρ-range is the sketch's R/G ≤ 1/(19.2·10⁶), R = ⌊ρb⌋, G ≈ 0.6ηb.)

**It is CommonSparse at the consumer's rate [V for the implication; the consumer's need read from `Z12/S2L-R1-CONSUMER.md`
and `Z12/N9-SPARSE-COMPARISON.md` §0, §1, R].** The consumer needs, for every p with C₀ = 100000001 and 0 < η ≤ 1/20 (or
all small η), some ρ > 0 and c₁ > H(ρ/2) + (ρ/2)ln 2 (H the natural-log entropy; the Lean split σ = ρ/2) such that
|D(F)| ≤ e^(−c₁b) for all F ∈ 𝒞(ρ) and all large b ∈ F₂. Since G ≥ 3η(b−1)/5 − 1, (20) gives for F ∈ 𝒞(ρ) ⊂ 𝒞*(ρ)
  |D(F)| ≤ 2^(1/10 + 3η/50)·2^(−(0.06η − ρ/2)b) + e^(−100b) ≤ e^(−c₁b)  for b ≥ b₁(c₁), every c₁ < (0.06η − ρ/2)ln 2.
Such a c₁ above the consumer's threshold exists iff H(ρ/2) + (ρ/2)ln 2 < (0.06η − ρ/2)ln 2, which holds for every
small ρ (the left side → 0 as ρ → 0); at η = 1/20 for ρ ≤ 3.78·10⁻⁴, at ρ = η/(3.2·10⁷) the sides are 1.8·10⁻⁸ and
2.1·10⁻³ (the reading leg's arithmetic). Both ρ-constraints hold together. The class (one common χ off T, |T| ≤ ρb,
arbitrary bounded masks on T), the normalisation (1/|A_b| over both bands) and the model (P_Θ with the port's spectrum)
are identical. **No difference; K1 does not fire.**

## Part 2. The architecture

Parameters: R = ⌊ρb⌋, w = ⌊G/8⌋ (cut in the low guard), v = ⌊G/2⌋ (cut in the high guard), B = b^(G/1000) (box size).
In a band, D_j = b^(L_j). Atom: φ_f(x) = b^(−1)Σ_(z<b) f(z)e(−xz); for a phased f, |φ_f(x)| = |sin πb(β−x)|/(b|sin π(β−x)|).
c_p := 1 + √2/b if f_p is phased, √2 otherwise.

| # | Lemma (the sketch's label) | Status |
|---|---|---|
| 1 | Full-word expansion; exact factorisation of the difference coefficient (30) | PROVED HERE |
| 2 | Major boxes (27)–(28): unique parameters, disjoint, cover every rational pair of denominator ≤ B | PROVED HERE |
| 3 | Core bounds (31) (|Δ| ≤ 3) and (32); Lipschitz bounds; in Case B the model's share is ≤ H⁴Bb^(−W) | PROVED HERE |
| 4 | Clearing by the full guard (33); the cleared boxes total ≤ b^(−G/2) | PROVED HERE |
| 5 | Replacement of the non-top factors by their values at the centre (29) | PROVED HERE (Step 3) |
| 6 | Completion of the n-sum, CRT split (34) | PROVED HERE (Step 4) |
| 7 | Top digits and real offsets by the Dirichlet kernel (§4.2 of the sketch) | PROVED HERE (Step 5) |
| 8 | Bottom-digit orthogonality (35) | PROVED HERE (Step 2; [V by computation] T3) |
| 9 | Complete cubic sums (37): exponent 1/4, constant 2.2 per prime, with the vanishing alternative | PROVED HERE ([V] T1) |
| 10 | Conditional complete sums (36) → 2.2·2^(−(d−2w)₊/4); coprime part (38) → 2.2^(ω(q))b^(3/4)q^(−1/4) | PROVED HERE ([V] T2) |
| 11 | Dyadic-lift lemma (21) and lift sum (22) | PROVED HERE ([V] inside T3) |
| 12 | Grid envelope (25): Σ of cell suprema ≤ (4 + ln b)^(m−r)·b^r | PROVED HERE |
| 13 | Short-block envelope (24) with the dyadic multiplicities (corrected form) | PROVED HERE |
| 14 | Case B, (40) second case: Theorem 3, κ < 5/32 | PROVED HERE (Part 3) |
| 15 | Case A, (40) first case: ≤ e^(−100b) | PROVED HERE (Corollary 3A), same chain |
| 16 | Minor arcs: (42) off the boxes, the full-word ℓ¹ mass ≤ (4+ln b)^b b^R, the model's ℓ¹ ≤ H⁴·(same) | NOT CHECKED |
| 17 | Assembly (41) and (20) | conditional on 16 |

**Statements.**
1. For X mod D_j put Φ_j(X) = ∏_(i<L_j) f_(j,i)(dig_i X), Ψ_j(X) = Lo_j(X)·(P_ΘM_j)(core X)·Hi_j(X). Then
   D(F)|A_b| = Σ_𝔟 Σ_(k₂,k₃) Ĉ(k)N(k), N(k) = Σ_(n∈𝔟) e(t₂n² + t₃n³), t_j = k_j/D_j, and
   Ĉ(k) = Φ̂₂Φ̂₃ − Ψ̂₂Ψ̂₃ = [∏_(j) ∏_(i guard) φ_(f_(j,i))(b^i t_j)]·Δ(b^G t₂, b^G t₃),
   Δ(x₂, x₃) = M̃₂(x₂)M̃₃(x₃) − (P_ΘM₂)~(x₂)(P_ΘM₃)~(x₃). *Proof:* X = Σ z_i b^i; the DFT of a product over digit
   blocks is the product of the blocks' transforms, the core block of Ψ_j being P_ΘM_j; P_Θ(M₂⊗M₃) = P_ΘM₂ ⊗ P_ΘM₃
   because Θ² is a product set. Exact, no hypothesis. ∎ (K2's first half does not fire.)
2. A box: θ = (θ₂, θ₃) ∈ (ℚ/ℤ)² with denominators coprime to b and lcd q ≤ B; l_j mod b^w; 0 ≤ d ≤ log₂B; (a₂, a₃)
   mod 2^d not both even (zero if d = 0); centre r_j = θ_j + (l_j + a_j2^(−d))b^(−w); box = {k : |k_j − D_jr_j| ≤ B}.
   Needs ℓ^w > B and D_min > 2B⁵b^(2w) (both in (b1)). *Proof:* a rational splits uniquely into a part with denominator coprime to b and a b-smooth part
   (CRT); ℓ-part ≤ B < ℓ^w, so b^w·(smooth part) has a pure 2-power denominator 2^d ≤ B, giving l and a, with d the larger
   depth. Centres have denominators ≤ B²b^w, so distinct centres differ by ≥ B^(−4)b^(−2w) > 2B/D_j. ∎
   Cleared: q ≤ H, d ≤ G − w. Case A: q > H. Case B: q ≤ H, d > G − w. Minor: not in a box.
3. If H⁴ ≤ b^(W_j)/5: |(P_ΘM)~(x)| ≤ 1 + H⁴b^(−W) (the kernel κ(y) = b^(−W)Σ_(z<b^W) e(−yz) obeys |κ(y)| ≤
   min(1, 1/(2b^W‖y‖)); Θ has ≤ H² points with mutual distances ≥ 1/H², so at most one lies within 1/(2H²) of x);
   so |Δ| ≤ 1 + 1.2² < 3; if x₂, x₃ ∈ Θ then |Δ| ≤ 3H⁴b^(−W_min); if ‖x_j − θ‖ ≥ 1/(2H²B) for all θ ∈ Θ (Case B: for the j with a_j odd,
   x_j has a nonzero dyadic part of depth ≤ log₂B) then |(P_ΘM_j)~(x_j)| ≤ 2H⁴Bb^(−W_j): in Case B only the actual
   word counts. Lipschitz: |M̃(x) − M̃(x')| ≤ 2πb^W|x − x'|, |(P_ΘM)~(x) − (P_ΘM)~(x')| ≤ 2πH²b^W|x − x'|. ∎
4. If q ≤ H and d ≤ G − w then b^G r_j mod 1 = b^Gθ_j ∈ Θ: b^(G−w)l_j ∈ ℤ, b^(G−w)a_j2^(−d) = 2^(G−w−d)ℓ^(G−w)a_j ∈ ℤ,
   and b^Gθ_j has the denominator of θ_j. With Lemma 3 (shift b^Gλ_j/D_j ≤ Bb^(−G−W_j)) each cleared coefficient has
   |Δ| ≤ 3H⁴b^(−W) + 8πH²Bb^(−G); there are ≤ H³·2·4^(G−w)·b^(2w)·(2B+1)² cleared frequency pairs and |N| ≤ |𝔟|, so the
   cleared part of D is ≤ 300H⁷B³4^G b^(−3G/4) ≤ b^(−G/2) by (b7) (W_j ≥ G). ∎
9. **(Complete cubic sums.)** p prime, k ≥ 1, S = p^(−k)Σ_(m mod p^k) e((Am³ + Cm² + Em)/p^k). (i) If p ∤ A or p ∤ C,
   |S| ≤ 2.2·p^(−k/4). (ii) If p | A, p | C, p ∤ E, then S = 0. (iii) For every M ≥ 1,
   |E_(m mod M) e((Am³+Cm²+Em)/M)| ≤ 2.2^(ω(M))·(M/gcd(M, A, C))^(−1/4).
   *Proof.* (ii) m ↦ m + p^(k−1) fixes the cubic and quadratic parts mod p^k and multiplies by e(E/p) ≠ 1. (i) Weyl
   differencing: |S|² ≤ E_u |G_u|, G_u = E_m e((α m² + β m)/p^k), α = 3Au, β = 3Au² + 2Cu. Always |G_u|² =
   p^(−k)Σ_(s: p^k | 2αs) e((αs²+βs)/p^k) ≤ p^(min(0, v(2α)−k)); and G_u = 0 if v(β) < v(α) and v(β) < k (shift m by
   p^(k−v(α)), or orthogonality when v(α) ≥ k). If p ∤ A: v(2α) = v(6) + v(u), and summing over v(u) = s gives
   |S|² ≤ p^(v(6)−k) + p^(v(6)/2)(1 + p^(−1/2))p^(−k/2) (the u with v(u) ≥ k − v(6) have |G_u| ≤ 1 and weight
   p^(v(6)−k)): |S|p^(k/4) ≤ 1.85, 1.94, 1.57 for p = 2, 3, ≥ 5 (1.85, 1.94 are the values of this form at k = 2, its
   maximum over k ≥ 2; k = 1 is covered by |S| ≤ 1 ≤ 1.85·2^(−1/4), 1.94·3^(−1/4)). If p | A, p ∤ C,
   p odd: v(β) = v(u) < v(α), so only u ≡ 0 survives: |S|² ≤ p^(−k). If p = 2 | A, C odd: v(β) = 1 + v(u); when
   v(A) ≥ 2 this is < v(α), so |S|² ≤ 2^(1−k); when v(A) = 1, v(2α) = 2 + v(u) and |S|² ≤ 3.414·2^(−k/2) + 4·2^(−k) (the u with
   v(u) ≥ k − 2 weigh 2^(2−k)) ≤ (1 + 3.414)2^(−k/2) for k ≥ 4, so |S| ≤ 2.11·2^(−k/4); for k ≤ 4 the trivial bound
   |S| ≤ 1 ≤ 2.11·2^(−k/4) is used. (iii) By CRT the sum is a product over p^k ‖ M of sums of the same shape with unit multipliers. With
   σ = min(k, v_pA, v_pC): if v_p E < σ the factor vanishes by (ii) (after dividing by p^(v_pE)); else divide by p^σ and
   apply (i) at modulus p^(k−σ). ∎ (Hua's bound gives the exponent 1/3 − ε [S: L.-K. Hua, 1940; R. C. Vaughan, *The
   Hardy–Littlewood Method*, 2nd ed., Thm 7.1]; 1/4 with explicit constants suffices and is self-contained.)
10. (a) For n = t + b^w m, m mod 2^d: ⌊n²/b^w⌋ = ⌊t²/b^w⌋ + 2tm + b^w m², ⌊n³/b^w⌋ = ⌊t³/b^w⌋ + 3t²m + 3tb^w m² + b^(2w)m³,
   so the phase is (Am³ + Cm² + Em)/2^d + const with A = a₃b^(2w), C = (a₂ + 3a₃t)b^w, E = 2a₂t + 3a₃t². If a₃ is odd,
   v₂A = 2w; if a₃ is even then a₂ is odd and v₂C = w. By Lemma 9(iii): for every t, |E_m e(…)| ≤ 2.2·2^(−(d−2w)₊/4).
   (b) For θ = (U₂/q, U₃/q) (lcd q, gcd(U₂, U₃, q) = 1) and a class c mod b − 1: n = c + (b−1)m gives
   A = U₃(b−1)³, C = (b−1)²(U₂ + 3U₃c). For p | q: if p ∤ U₃, v_pA = 3v_p(b−1); if p | U₃ then p ∤ U₂, v_pC = 2v_p(b−1).
   So gcd(q, A, C) | (b−1)³ and |E_(m mod q) e(…)| ≤ 2.2^(ω(q))(b−1)^(3/4)q^(−1/4). ∎
11. For even b, |φ_f(x)| + |φ_f(x + ½)| ≤ √2 for |f| ≤ 1 (Bessel: e(−xz) and e(−(x+½)z) are orthogonal on {0,…,b−1}),
   and ≤ 1 + √2/b for f phased (one of β − x, β − x − ½ is ≥ ¼ from ℤ, where |sin π·| ≥ 1/√2). Lift sum: let X₀ =
   {u + a2^(−d) : a mod 2^d}, u fixed with odd denominator (u = b^wθ_j), and X_i = b^i X₀. For i < d, x ↦ bx maps X_i onto
   X_(i+1) two-to-one with fibres {x, x + ½}; for i ≥ d, X_i is a point. Hence for y ∈ X_j and any masks:
   Σ_(x∈X₀: b^j x = y) ∏_(i<j) |φ_(g_i)(b^i x)| ≤ ∏_(i<min(j,d)) c_(g_i) (induction over i). ∎ (Also for pairs: product.)
12. For an m-digit block, Σ_(k<b^m) sup_(x∈[k/b^m,(k+1)/b^m)) ∏_(i<m)|φ_(g_i)(b^i x)| ≤ ∏_i σ(g_i), σ = Σ_(c<b) sup_(x∈[c/b,(c+1)/b))|φ|:
   b^i x mod 1 lies in the interval of digit m−1−i of k. σ ≤ b always; for phased g, σ ≤ 3 + Σ_(k=1)^(b/2) 1/k ≤ 4 + ln b
   (intervals at distance ≥ k/b from β have sup ≤ 1/(2k)). ∎
13. **(Short block, corrected.)** Let Q ≥ 1, 0 ≤ d ≤ log₂B, m = ⌈log_b(8Q²2^d)⌉ ≤ (G − w)/2, and let r₀ be the number of
   non-phased positions in [w, G) of the two words. Then, over θ with lcd in [Q, 2Q) and all a₂, a₃ mod 2^d, with
   x_j = b^wθ_j + a_j2^(−d) and 𝓛(x) = ∏_j ∏_(w≤i<G) |φ_(f_(j,i))(b^(i−w)x_j)|:
     Σ_(θ,a) 𝓛(x) ≤ e^(2√2G/b)·2^(r₀/2)·(4 + ln b)^(2m)·b^(r*),  r* ≤ 16r₀m/(7G).
   *Proof.* Cut [w, G) into ⌊(G−w)/m⌋ ≥ 7G/(16m) blocks of m positions; take the block (start w + j₀) with the fewest
   non-phased positions (r*). Put y_j = b^(j₀)x_j. (a) Distinct pairs y ≠ y' differ in one coordinate by ≥ 1/(4Q²2^d)
   > b^(−m) (denominators divide q_j2^d, q_j < 2Q): each 2-D cell of side b^(−m) holds ≤ 1 pair. (b) y determines θ
   (multiplication by b is a bijection on fractions with denominator coprime to b), and the a with b^(j₀)x = y form
   one fibre of Lemma 11: the factors below the block sum to ≤ ∏ c ≤ e^(2√2G/b)2^(r₀/2). (c) The block factors summed
   over distinct y are ≤ the product of two envelopes (Lemma 12). Factors above the block are ≤ 1. ∎
   Writing ε_b = 2ln(4 + ln b)/ln b and δ = 16R/(7G): Σ 𝓛 ≤ e^(2√2G/b)·2^(r₀/2)·b^(ε_b+δ)·(8Q²2^d)^(ε_b+δ).
   *Corrections to the sketch's (24):* the factor is b^(O(1))·(Q2^d)^(ε_b+δ), not e^(O(1))(Q2^d)^(1/100); the
   pigeonhole gives 16Rm/(7G), not 2Rm/G (harmless); the bound holds for all Q, d (the two cases are not needed for it).
16. (NOT CHECKED.) Off the boxes, |Σ_(n∈J, n≡c mod b−1) e(t₂n² + t₃n³)| ≤ |J|/(b·τ), τ = b^(G/10⁶), and the minor part
   of D is ≤ e^(−101b). Needed: an inverse theorem for cubic Weyl sums with power saving N^(−c), c ≍ η·10⁻⁶, producing
   approximations of lcd ≤ τ^(134) < B and offsets ≤ B/D_j (the sketch's §6, read once; standard in type [S: Vaughan, op.
   cit., ch. 2 and 4], not checked in this form); the ℓ¹ mass Σ_k|Φ̂₂Φ̂₃| ≤ (4 + ln b)^b b^R (Lemma 12 over whole words,
   [V]) and the model's ℓ¹ ≤ H⁴ times that [R]; the balance requires R < G/10⁶, i.e. the sketch's ρ-range.
17. (20) = cleared (Lemma 4) + Case A (Cor. 3A) + Case B (Theorem 3) + minor (Lemma 16) + errors (Steps 3, 4). With
   Theorem 3 the rate of (20) improves to 2^(|T|/2)2^(−κG), κ < 5/32 (if Lemma 16 holds).

## Part 3. In full: the primitive dyadic levels (Case B)

**Theorem 3 [V].** Let C₀ ≥ 1, 0 < η ≤ 1/20, 0 < κ < 5/32, ε := min(5/32 − κ, 1/10), 0 ≤ ρ ≤ εη/8. There is b₀ such
that for every b ∈ F₂ with b ≥ b₀ and every test F = ∏ f_p (|f_p| ≤ 1) whose masks off T are phased characters
(possibly different), |T| ≤ ρb:
  |S_B(F)| ≤ C·b⁴·2^(|T|/2)·2^(−κG),  S_B(F) := |A_b|^(−1) Σ_𝔟 Σ_(k ∈ Case-B boxes of 𝔟) Ĉ(k)N(k),
with C an absolute constant.

**§3.0 The threshold b₀ (explicit, not evaluated; b₀ ≥ exp(c·C₀/η) at least).** (b1) ℓ^w > B, D_min > 2B⁵b^(2w), w ≥ 1, G ≥ 0.59ηb;
(b2) H⁴ ≤ b^G/5 (so Lemma 3 applies, W_j ≥ G); (b3) ⌈log_b(8B³)⌉ ≤ (G − w)/2; (b4) ε_b ≤ ε/2 (then ε_b + δ ≤ ε, as
δ ≤ 16ρb/(7·0.59ηb) ≤ 3.9ρ/η ≤ ε/2); (b5) 10⁴H⁵B⁸b^(−v) ≤ 2^(−G) and 10⁴H⁴B¹⁰b^(w+6−L) ≤ 2^(−G);
(b6) 2B + 2 ≤ b^v and (3 + ln(2B+2))² ≤ b³; (b7) 300H⁷B³4^G ≤ b^(G/4) (for Lemma 4).

**Step 0 (set-up).** Fix a band. Every k in a Case-B box is k_j = D_jr_j + λ_j with parameters (θ, l, d, a) (Lemma 2),
λ_j ∈ ℤ − D_jr_j, |λ_j| ≤ B. Split the positions of word j into bottom [0, w), mid [w, G), core, hg [G + W_j, L_j − v),
top [L_j − v, L_j). By Lemma 1, Ĉ(k) = Bot(t)·Mid(t)·Δ(b^Gt)·Hg(t)·Top(t) with Bot(t) = ∏_j β_j(t_j),
β_j(t) = b^(−w)Σ_(z<b^w) g_j(z)e(−tz) (g_j the product of the bottom masks), Mid and Hg products of atoms φ(b^i t_j),
Top(t) = ∏_j b^(−v)Σ_(z<b^v) h_j(z)e(−t_jb^(L_j−v)z) (h_j the product of the top masks).

**Step 1 (what depends on l, λ).** For i ≥ w, b^i t_j ≡ b^iθ_j + b^(i−w)a_j2^(−d) + b^iλ_j/D_j (b^(i−w)l_j ∈ ℤ): Mid, Δ-factor,
Hg, Top do not depend on l. At top positions also b^(i−w)a_j2^(−d) ∈ ℤ (i − w ≥ L_j − v − w ≥ log₂B), so
Top(t) = ∏_j b^(−v)Σ_z h_j(z)e(−r_jb^(L_j−v)z)e(−λ_jz/b^v). Put 𝔉(t) = Mid(t)Δ(b^Gt)Hg(t) and 𝔉₀ = 𝔉 at λ = 0.
Atoms are π(b−1)-Lipschitz and the shifts are b^iλ_j/D_j ≤ Bb^(i−L_j); with Lemma 3 (|Δ| ≤ 3, core shift ≤ Bb^(−G−W_j)):
  |𝔉(t) − 𝔉₀| ≤ 3·2·2πBb^(−v) + 2·2π·1.2·(1+H²)Bb^(−G) ≤ 70H²Bb^(−v).

**Step 2 (the sum over l, exact; Lemma 8).** Σ_(l mod b^w) e(l(n^j − z)/b^w) = b^w·1[z ≡ n^j mod b^w] gives, with z_j = n^j mod b^w,
  Σ_(l₂,l₃) Bot(t)e(t₂n² + t₃n³) = P(n)·∏_j e(λ_j(n^j − z_j)/D_j),
  P(n) = ∏_j g_j(z_j)e(−θ_jz_j)·e(θ_jn^j)·e(a_j⌊n^j/b^w⌋/2^d).
Since 𝔉 and Top do not depend on l, the Case-B part of the band sum is
  X_B = Σ_(θ,d,a) Σ_λ 𝔉(t)Top(t) Σ_(n∈𝔟) P(n)∏_j e(λ_j(n^j − z_j)/D_j).

**Step 3 (replacement).** Replacing 𝔉(t) by 𝔉₀ costs ≤ #(θ,d,a,λ)·70H²Bb^(−v)·|𝔟| ≤ H³·B²·log₂(2B)·(2B+1)²·70H²Bb^(−v)|𝔟|
≤ 10³H⁵B⁶b^(−v)|𝔟| ≤ 2^(−G)|𝔟| by (b5). (No factor b^(2w): the l-sum is exact.)

**Step 4 (completion; Lemma 6).** P(n) = P₁(n mod q)·P₂(n mod b^w2^d) with P₁(n) = e(θ₂n² + θ₃n³) and P₂ the rest
(⌊(n + b^w2^d)^j/b^w⌋ ≡ ⌊n^j/b^w⌋ mod 2^d). |e(−λ_jz_j/D_j) − 1| ≤ 2πBb^w/D_j. ψ_λ(n) = Σ_j λ_jn^j/D_j has total variation
≤ 2B on J (0 ≤ n^j < D_j). On each admissible class c mod b − 1, m ↦ P(c + (b−1)m) has period dividing p₀ = qb^w2^d, and
partial summation over blocks of p₀ terms gives Σ_(n∈J, n≡c) P(n)e(ψ_λ(n)) = E_c(P)·Σ_(n∈J,n≡c) e(ψ_λ(n)) + O(p₀(2 + 8πB)).
As gcd(lcm(q, b−1), b^w2^d) = 1, CRT gives E_c(P) = E_c^cop·E₂, E_c^cop = E_(m mod q) e(θ₂(c+(b−1)m)² + θ₃(c+(b−1)m)³),
E₂ = E_(n mod b^w2^d) P₂(n). The errors sum to ≤ 10H³B⁵·b·(HBb^w)(2 + 8πB) + |𝔟|·10H³B⁵·2πBb^w/D_min ≤ 2^(−G)|A_b|
by (b5), using |A_b| ≥ b^(L−2)/2 (N6.0, as cited in N9 §2.1(f)) and D_min ≥ b^(2L−1). Two factors are included in these
counts: the main term carries 𝔉₀·Top with |𝔉₀·Top| ≤ 3, and |∏_j e(−λ_jz_j/D_j) − 1| ≤ 2·2πBb^w/D_min (two
coordinates). With #(θ, d, a, λ) ≤ H³B²log₂(2B)(2B+1)² ≤ 4.5H³B⁴log₂(2B) (B ≥ 9): first term 3·4.5H³B⁴log₂(2B) ≤
10H³B⁵, second term 2·3·4.5H³B⁴log₂(2B) ≤ 10H³B⁵, since log₂(2B) ≤ 0.37B for B ≥ 16.

**Step 5 (top digits and offsets; Lemma 7).** The main term is Σ_(θ,d,a) 𝔉₀E₂ Σ_c E_c^cop Σ_(n∈J,n≡c) 𝒯(n) with
  𝒯(n) = Σ_λ Top(t_λ)e(ψ_λ(n)) = ∏_j b^(−v)Σ_(z<b^v) h_j(z)e(−r_jb^(L_j−v)z)·Σ_(λ_j) e(λ_j(n^j/D_j − z/b^v)).
The inner sum over a translate of ℤ ∩ [−B, B] has modulus ≤ min(2B + 1, 1/(2‖n^j/D_j − z/b^v‖)); averaging over the
b^v equally spaced z gives ≤ 3 + ln(2B + 2) by (b6). So |𝒯(n)| ≤ (3 + ln(2B+2))² for every n: the offsets cost a
logarithm because they are summed before any absolute value is taken.

**Step 6 (assembly).** By Steps 3–5, |X_B| ≤ |𝔟|·(3 + ln(2B+2))²·Σ_(θ,d,a) |𝔉₀|·|E₂|·max_c|E_c^cop| + 2^(−G)(|𝔟| + |A_b|).
Bounds: |𝔉₀| ≤ 3·𝓛(x) with x_j = b^wr_j = b^wθ_j + a_j2^(−d) (Lemma 3, |Hg| ≤ 1); |E₂| ≤ 2.2·2^(−(d−2w)₊/4) (Lemma 10a;
|E₂| ≤ E_t|E_m …| since g_j(z_j)e(−θ_jz_j) is constant in m); max_c|E_c^cop| ≤ 2.2^(ω(q))b^(3/4)q^(−1/4) ≤ C₁b^(3/4)q^(−9/40)
(Lemma 10b; 2.2^(ω(q)) ≤ d(q)^(1.14) ≤ C₁q^(1/40) [S: d(q) ≪_ε q^ε, Hardy–Wright, Thm 315]). Group θ by lcd q ∈ [Q, 2Q),
Q = 2^k ≤ H, and use Lemma 13 (valid by (b3); it is the cap q ≤ B of Lemma 2 that gives 8Q²2^d ≤ 8B³); with ε' := ε_b + δ ≤ ε ≤ 1/10 (b4):
  |X_B|/|𝔟| ≤ C₂·b^(3/4+ε')(3+ln(2B+2))²·e^(2√2G/b)2^(r₀/2)·Σ_Q Q^(−9/40+2ε')·Σ_(d>G−w) 2^(−(d−2w)/4+ε'd) + errors.
The Q-exponent is ≤ −9/40 + 1/5 = −1/40, so Σ_(k≥0) 2^(−k/40) ≤ 59. The d-sum, d ≥ G − w + 1, w ≤ G/8, 1/4 − ε' ≥ 3/20:
  Σ_(d>G−w) 2^(−(d−2w)/4 + ε'd) ≤ 2^(w/2)·2^(−(G−w+1)(1/4−ε'))/(1 − 2^(−3/20)) ≤ 11·2^(−G/4 + 3w/4 + ε'G) ≤ 11·2^(−(5/32 − ε')G) ≤ 11·2^(−κG).
The b-powers: b^(3/4+ε_b+δ)·(3 + ln(2B+2))² ≤ b^(3/4+1/10)·b³ = b^3.85 ≤ b⁴ by (b6) and ε' ≤ 1/10; e^(2√2G/b) ≤ e^(0.09). Summing the bands with
weights |𝔟|/|A_b| and adding the errors, ≤ 3·2^(−G) (there is one band at these bases, Lemma B of
`Z12/S2L-A2-MINOR.md`) ≤ b⁴2^(−κG) after normalisation: |S_B(F)| ≤ C·b⁴·2^(|T|/2)·2^(−κG). ∎

*Constants and dependences.* C is absolute (from 2.2, 3, 59, 11, C₁, 8^(ε')). κ enters through ε (the margin below 5/32);
ρ enters through δ ≤ 3.9ρ/η; C₀ and η enter only through b₀ (conditions (b1)–(b7)), which is explicit but huge (e.g. (b2)
needs G ln b ≥ 4C₀b + ln 5, i.e. ln b ≳ 7C₀/η). Nothing uses that the masks off T are one common character: 𝒞*(ρ) is
covered. The exceptional positions enter only through r₀ ≤ |T| (the guard positions in [w, G)).

**Where the sketch has a gap, and what was done.** (i) (24) as stated (e^(O(1)), exponent 1/100, proof "discard factors
after the block") is correct in substance; the multiplicity argument needed the fibre description of Lemma 11 and the
bound carries b^(ε_b+δ)(8Q²2^d)^(ε_b+δ) (filled). (ii) (37) needs the vanishing alternative for a non-reducible linear
coefficient (filled, Lemma 9(ii)–(iii)); the "O(1)^(ω(M))" is q^(o(1)), absorbed by q^(−1/4) (filled). (iii) The order of
summation (l and λ inside, absolute values after the n-completion) is essential and is made explicit (Steps 2–5).
(iv) In Case B the coprime saving q^(−1/4) is needed: without it Lemma 13's (Q²)^(ε_b+δ) with Q up to H = e^(C₀b)
would cost e^(2(ε_b+δ)C₀b) (the alternative is ρ ≲ η²/C₀ and ln b ≫ C₀ ln ln b/η). No gap remains in Case B [J].

**Corollary 3A (Case A) [V].** Under (b1)–(b7), the boxes with q > H contribute ≤ e^(−100b) + 2e^(−101b) when C₀ ≥ 10⁸ and b is large:
the main term is ≤ C b⁴2^(|T|/2)·H^(−1/40)·2^(2ε'w)(2w + 20) ≤ e^(−100b), by Steps 0–6 verbatim with Q > H/2 (Q-exponent ≤ −1/40), the d-sum now over
0 ≤ d ≤ log₂B with |E₂| ≤ 2.2 for d ≤ 2w; 2^(|T|/2) ≤ 2^(ρb/2) and H^(−1/40) = e^(−C₀b/40) absorb the rest. In Case A
the odd denominators run up to B (Lemma 2 caps q at B), not H, so #θ ≤ B³ in Step 3 and p₀ ≤ B²b^w in Step 4; (b5) as
printed covers the changed counts: Step 3's error is ≤ 630·H²B⁸log₂(2B)·b^(−v)|𝔟| ≤ 10⁴H⁵B⁸b^(−v)|𝔟| since log₂(2B) ≤ 16H³;
Step 4's error is ≲ 320·B¹⁰log₂(2B)·b^(w+1) ≤ 5·10³H⁴B¹⁰b^(w+4) ≤ 2^(−G)|A_b| since log₂(2B) ≤ 15H⁴b³. With the two
factors of Step 4 included (|𝔉₀·Top| ≤ 3; 2 coordinates) and #(θ, d, a, λ) ≤ 9B⁷log₂(2B), 2 + 8πB ≤ 27B, Step 4 in
Case A has two terms: partial summation ≤ 3·9·27·B¹⁰log₂(2B)b^(w+1) ≤ 1458·log₂(2B)B¹⁰b^(w+3−L)|A_b| (|A_b| ≥
b^(L−2)/2), and the dropped factors e(−λ_jz_j/D_j) ≤ 3·9B⁷log₂(2B)·4πBb^w|𝔟|/D_min ≤ 340·B⁸log₂(2B)b^(w+1−2L)|A_b|
(one band, D_min ≥ b^(2L−1)); their sum is ≤ 10⁴H⁴B¹⁰b^(w+6−L)|A_b| since log₂(2B) ≤ H⁴b³/2. Step 6's
b-power is b^3.85 ≤ b⁴ by (b6) as corrected. These two errors are only ≤ 2^(−G) by (b5), far above e^(−100b): they
are ≤ e^(−101b)(|𝔟| + |A_b|), i.e. ≤ 2e^(−101b) after normalisation, by the condition (b5′) 10⁴H⁵B⁸b^(−v) ≤ e^(−101b)
and 10⁴H⁴B¹⁰b^(w+6−L) ≤ e^(−101b), stated in `Z12/S2L-A2-MINOR.md` §2.3 and implied by its (b11).

## Part 4. Tests (exact integer phases, double precision; programs and outputs in `Z12/s2l-a1/`)

All runs on the M4 at nice 19, one process at a time, by `run_all.sh`. b = 10 is in F₂ as defined (ℓ = 5 ≢ 3 mod 5), so it
is used as an ordinary toy base, with 14, 22, 34, 38.

**T1 (Lemma 9) `t1_cubic.c` → `t1.out`.** Exhaustive over A, C, E mod p^k for 2^k ≤ 128, 3^k ≤ 81, 5^k ≤ 125, 7², 11².
Exercises Lemma 9(i)–(ii). Failure: |S|·p^(k/4) > 2.2 with p ∤ A or p ∤ C, or S ≠ 0 with p | A, C and p ∤ E.
Outcome: max |S|p^(k/4) = 1.554 (p = 2, k = 3, (A,C,E) = (2,1,6)); 1.509 (3³), 1.082 (5), 1.102 (7), 0.975 (11); it
falls with k at every p (0.841 at 2⁷, 0.669 at 5³, 0.603 at 11²). Case (ii): |S| ≤ 2.1·10⁻¹⁶. **Pass.**

**T2 (Lemma 10a, the sketch's (36)) `t2_cond.c` → `t2.out`.** max over jointly primitive (a₂, a₃) mod 2^d and all t of
|E_(m mod 2^d) e((a₂⌊n²/b^w⌋ + a₃⌊n³/b^w⌋)/2^d)|, n = t + b^w m: b = 10, 14, 22, 34, 38 with w = 1, d ≤ 7; b = 10, 14
with w = 2, d ≤ 7. For w = 1, d ≤ 6 the coefficient form was checked against the direct floors (difference ≤ 7·10⁻¹⁶).
Failure: ratio to 2.2·2^(−(d−2w)₊/4) above 1. Outcome: the maxima are the same for all five bases (1, 1, 1, .5, .694,
.5, .353 at d = 1…7, w = 1; the value 1 persists up to d = 2w + 1, as the valuation bound allows); largest ratio 0.541.
**Pass.**

**T3 (the primitive levels, Theorem 3's chain, K3) `t3_toy.c` → `t3w0.out` (w = 0), `t3w1.out` (w = 1).** Toy: n uniform
mod b^K, the K low digits of n² and n³, guard [0, G), core [G, K), K = G + W. It is exactly the θ = 0, λ = 0 slice of
Case B with a core of W digits and no high guard (the model's share of a Case-B coefficient is ≤ H⁴Bb^(−W) in the true
setting, Lemma 3, and is absent in the toy). C_B = Σ over pairs of 2-adic depth > G and ℓ-adic depth ≤ w of
Φ̂₂Φ̂₃·E_n e(t₂n² + t₃n³), computed exactly as E[Φ₂^(K)Φ₃^(K)] − E[Φ₂^(G)Φ₃^(G)] (Φ^(x) = conditional expectation of Φ
given X mod 2^xℓ^w, by a digit dynamic programme), split into levels C_d. For levels d ≤ 9 (w = 0) or 8 (w = 1) the
chain is computed independently from the atoms: S_d = Σ_a mid·core·E₂ (signed; must equal C_d: Step 2's identity),
abs_d = Σ_a |mid·core·E₂| (≥ |C_d|), lvl_d = 2.2·2^(−(d−2w)₊/4)·Σ_a|mid| (the Part-3 bound with |core| ≤ 1; ≥ abs_d),
and Σ_a|mid| against the lift bound of Lemma 11. Families, all in the common class except P, Q, R:
A: χ = e(βz), β ∈ {k/256} ∪ {j/(b−1)}, T = ∅. B: χ = 1, T = {G−2, G−1, G} of n² with masks e(cb^iz/2^(G+1)), all odd
c < 2^(G+1) (≤ 512): the earlier witness's shape. b: the same with T = {G−1, G}. C: χ = e(kz/32) with B's masks,
c ∈ {1, 3, 5, 7, −1}. D: 400 random tests: β random, 1 to 3 positions in [0, G] of either word with random unimodular
masks. P: per position, e(−n²/2^(G+2)) (Z12.13's witness). Q: per position, e(−n³/2^F), F = G+2, G+3. R: per position,
every guard atom equal to 1 at one primitive pair.
Ranges: w = 0: b ∈ {10, 14, 22, 34, 38}, G = 2…7, W = 6. w = 1: b ∈ {10, 14, 22}, G = 3…9, and b ∈ {34, 38}, G = 3…8, W = 4.
Failure: (i) |S_d − C_d| above 10⁻¹²; (ii) any of |C_d| ≤ abs_d ≤ lvl_d or Σ|mid| ≤ lift violated; (iii) **K3:** the
largest |C_B| over the common-class families growing with G at fixed b (the Part-3 bound itself is vacuous at these
sizes: C b⁴ ≫ 1; what it predicts is decay in G).
Outputs split by base after the run (`t3w0_b<b>.out`, `t3w1_b<b>.out`; stderr of every run empty).
**Outcome.** (i) 1670 chain lines; max |S_d − C_d| = 5.4·10⁻¹⁵: Step 2's identity and the level split hold exactly.
(ii) No inequality violated; max |C_d|/lvl_d = 0.38, max Σ|mid|/lift = 0.22. (iii) Largest |C_B| over the common-class
families A, B, b, C, D (argmax family B, except C at five points with w = 1; A and D are smaller by orders of magnitude):

| w = 0 | G = 2 | 3 | 4 | 5 | 6 | 7 |
|---|---|---|---|---|---|---|
| b = 10 | 5.0e−1 | 1.7e−1 | 1.0e−2 | 3.4e−3 | 2.0e−4 | 6.8e−5 |
| b = 14 | 5.0e−1 | 5.1e−2 | 5.1e−3 | 5.2e−4 | 5.2e−5 | 5.3e−6 |
| b = 22 | 5.0e−1 | 7.8e−2 | 2.1e−3 | 3.2e−4 | 8.5e−6 | 1.3e−6 |
| b = 34 | 5.0e−1 | 2.1e−2 | 8.7e−4 | 3.6e−5 | 1.5e−6 | 6.2e−8 |
| b = 38 | 5.0e−1 | 4.5e−2 | 6.9e−4 | 6.2e−5 | 9.6e−7 | 8.6e−8 |

| w = 1 | G = 3 | 4 | 5 | 6 | 7 | 8 | 9 |
|---|---|---|---|---|---|---|---|
| b = 10 | 2.4e−1 | 6.8e−2 | 4.9e−3 | 1.4e−3 | 9.9e−5 | 5.2e−5 | 4.7e−6 |
| b = 14 | 1.7e−1 | 1.8e−2 | 1.8e−3 | 1.8e−4 | 1.8e−5 | 5.8e−6 | 8.4e−7 |
| b = 22 | 1.4e−1 | 1.5e−2 | 5.9e−4 | 6.2e−5 | 2.4e−6 | 2.6e−7 | 1.0e−8 |
| b = 34 | 1.3e−1 | 5.3e−3 | 2.2e−4 | 9.2e−6 | 3.8e−7 | 1.6e−8 | – |
| b = 38 | 1.1e−1 | 8.6e−3 | 1.5e−4 | 1.2e−5 | 2.1e−7 | 1.7e−8 | – |

Strictly decreasing in G at every b, by a factor between about 1/70 and 1/2 per guard digit (b = 14: 1/10 per step), far
faster than the factor 2^(−5/32) ≈ 0.90 per digit that Theorem 3 guarantees. **K3 does not fire.** Per-position tests (outside the class) for
calibration: P gives exactly 2^(−(G+1)/2) and Q exactly |γ₃(F)| (Part 5) at every run; neither decays like the class.
*Limits of the toy:* θ = 0 only (no odd denominators, no offsets, no top digits, no model); G ≤ 9 and w ≤ 1, so Lemma
13's block is never shorter than the guard and the Part-3 bound is vacuous (it exceeds 1); the test exercises the
identities, the inequalities of the chain and the trend in G, not the asymptotic constant. [J] A refutation of the
mechanism at toy sizes would have shown as a violated chain line or a common-class |C_B| flat or growing in G.

## Part 5. Consistency with the record

**(a) Z12.13, the per-position refutation.** Its witness (masks e(−db^i/2^F) on the positions i < F of n², F = G + 2,
T = ∅) has |D| ≥ ½·2^(−(G+1)/2). It is outside 𝒞(ρ) (its phases are distinct, so a common χ needs ≥ G + 1 exceptions)
and inside 𝒞*(0). (20) in its per-position form allows 2^(−G/10) ≥ ½·2^(−(G+1)/2): no contradiction. Theorem 3: the
word e(−n²/2^F) is periodic mod 2^F, so its mass sits at θ = 0, depth F = w + d with d > G − w, i.e. in Case B, where
Theorem 3 allows C b⁴2^(−κG) with κ < 5/32 < 1/2: no contradiction [V]. Toy P: |C_B| = 2^(−(G+1)/2) exactly at every
(b, G, w) run.
*The cube gives a larger per-position witness [V for the identity; R for the transfer].* Let γ₃(F) = E_(n mod 2^F)
e(−n³/2^F). Cubing is a bijection of the odd residues mod 2^F, so the odd n contribute Σ_(u odd) e(−u/2^F) = 0 (F ≥ 2);
n = 2m gives γ₃(F) = ½γ₃(F − 3) (F ≥ 3), with γ₃(0) = 1, γ₃(1) = 0, γ₃(2) = ½. So |γ₃(F)| = 2^(−F/3) for F ≡ 0,
2^(−(F+1)/3) for F ≡ 2, and 0 for F ≡ 1 (mod 3). The proof of N9.1 ((b)–(g): b − 1 odd, the core frequency has a
2-power denominator 4 or 8, hence the model is ≤ H^C b^(−W)) transfers verbatim to the masks e(−db^i/2^F) on the
positions of n³, F ∈ {G+2, G+3} chosen ≢ 1 mod 3: |D| ≥ ½·2^(−(G+4)/3) for large b ∈ F₂. Toy Q: |C_B| = 0.25, 0.25,
0.25, 0.125, 0.125, 0.125 at G = 2…7 for every b (= |γ₃(F)| at the better F). Outside 𝒞(ρ); below 2^(−G/10) and below
Theorem 3's bound (1/3 > 5/32): consistent with the sketch's per-position claim, and a second reason the per-position
statement is false.

**(b) Z12.14, the blocked route.** Its open statement (Lemma S_avg: the L¹ sum over the 2-adic small frequencies of the
inner word's coefficient ≤ H^(−25), equivalent to a worst-case digit statement about c·ℓ^f) is neither implied nor
contradicted. Theorem 3 bounds no single atom product ∏K_b(β − cb^i/2^f); its ℓ¹ sum over the lifts (Lemma 13) is NOT
small (it is ≤ 2^(r₀/2)b^(O(1))(Q2^d)^(ε'), possibly ≥ 1); the saving comes from the complete sums 2^(−(d−2w)/4) at
depths d > G − w, which are reached only because the full guard clears every depth up to G − w exactly (Lemma 4). The
budgets differ by a factor e^(Θ(C₀b)) in the exponent (2^(−κG) against H^(−25)). Consistent [V for the logic].

**(c) The earlier witness (the first answer of the consultation).** If some odd c mod 2^(G+1) has cost(c) ≤ R − 3, there
is a test in 𝒞(ρ) with χ = 1 and |D| ≥ ½·2^(−G/2)e^(−R/(2e)) − b^(−Ω(b)) [R: read by the liaison, identities verified
there]. Against (20): ½·2^(−G/2)e^(−R/(2e)) ≤ 2^(−G/10) always. Against Theorem 3: the witness's word is
e(cn²/2^(G+1)) times a function of digits below G, so its non-cleared mass is at depth G + 1 (Case B); since the cleared
and Case-A parts are ≤ b^(−G/2) (Lemma 4, Cor. 3A), a Case-B bound with exponent κ > 1/2 would contradict the witness
whenever a bad c exists; κ < 5/32 does not. The rates: the reduction bites at budgets above 0.3η ln 2 + ρ/(2e); (20)'s rate
(0.06η − ρ/2)ln 2 and Theorem 3's (5/32)(0.6η)ln 2 ≈ 0.094η ln 2 are below it. Toy B (this witness's shape, J = ∅) gives
|C_B| ≤ 2^(−G/2) throughout, then decaying by a factor of about b^(−1/2) to b^(−1) per digit (the low phases are not
small for any c at toy sizes, as the cost predicts). Consistent.

**(d) Other facts on record.** Lead (i) of N9 §2.2 (T = {G}, mask (−1)^d): measured ≈ b^(−G/2), below both bounds. A test
whose masks at all positions ≥ G are constant has NO Case-B content [V: Φ_j is then periodic mod b^G, so its transform
lives at 2-adic depth ≤ G]; toy R (|C_B| ≤ 10⁻¹⁶) agrees. This is the exact form of the remark that exceptions confined
to the low guard are reproduced by the model. **K4 does not fire.**

## What a referee should attack first

1. Steps 2–5 of Part 3: that the sums over l (exactly, by orthogonality) and over λ (after completion, by the Dirichlet
   kernel) may be taken before any absolute value, with 𝔉 replaced by its value at the centre (Step 1's Lipschitz bound),
   and the CRT split of the complete average with the class condition mod b − 1 (Step 4).
2. Lemma 13: the fibre description (y determines θ; the a's form one fibre of Lemma 11 even though a ranges over all
   residues mod 2^d), the spacing 1/(4Q²2^d) with the common dyadic denominator, and the exponent bookkeeping
   (ε_b, δ, the factor b^(ε_b+δ) from the ceiling in m).
3. Lemma 9 at p = 2 (the cases v₂A = 1 and v₂A ≥ 2 with C odd) and the reduction (iii); T1 checks it only to 2⁷.
4. Whether the Case-B contribution is the right object: it is a sub-sum of the full-word expansion of D; (20) needs
   Lemma 16 (the minor arcs), which is the open part of the sketch and the next leg.
5. The threshold conditions (b1)–(b7): all are of the form "b large given C₀, η, ρ, κ"; b₀ is not evaluated and is
   astronomically large (ln b ≳ C₀/η).

## What was read; machines; slips

- **Read:** the brief; the consultation log, both answers, the prompt and the second message; `Z12/S2L-R1-CONSUMER.md`,
  `Z12/N9-SPARSE-COMPARISON.md` (whole); `Z12/READING-MATH.md` §1; `Z12/N10-ASSEMBLY.md` §4 (the family and the conditional
  statement); the EXPERIMENTS headings Z12.12–Z12.15; `PUBLIC/DEAD-ENDS.md` §3b (the lines on b = 2ℓ); the liaison's test
  programs and outputs; the Lean definitions named in Part 1 (single statements, nothing copied). **Not read in full:**
  `Z12/N9-REFEREE.md`, `Z12/N11-ODD-FAMILY.md` (used through N9's corrected text and the EXPERIMENTS entry Z12.14),
  DEAD-ENDS §1; the sketch's minor-arc section was read once, not checked.
- **Machines.** Programs written on ivory, compiled and run on the M4 only (cc -O2; one detached sequential script at
  nice 19, busy count 0 at start; about nine minutes in all; marker checked by `ls`; nothing left running there or here).
  On ivory only file edits and short text checks (awk, grep); nothing under /tmp or /dev/shm; no Lean, lake, cargo, npm.
- **Slips.** One Python string edit of `t3_toy.c` ran on ivory without `nice`/`timeout` (instantaneous); every later
  Python edit used `nice -n 19 timeout 20 python3 -I`. The first start of the run script failed (no execute bit after the
  copy) and was restarted with `sh`; no output was lost. The w = 2 lines of T2 and its d = 7 lines did not run the floor
  cross-check (printed as 0.0e+00 there by construction).

## Repairs after the referee (2027-01-01)

Applied exactly as `Z12/S2L-A1-REFEREE.md` §3 states them, and nothing else; the unrepaired text is kept in
`Z12/s2l-a1/S2L-A1-MAJOR.before-repairs.md`. Theorem 3's statement is unchanged. Line numbers are those of this file.
- Lines 18–19 (verdict): the threshold list is named as (b1)–(b7), with (b6) corrected and (b7) added (C1, C3).
- Line 21 (verdict): Lemma 4's bound is stated under (b7) (C3).
- Lines 41, 44, 46–48 (Part 1): the cores are indexed y₂, y₃ (and z₂, z₃), the first mask paired with the core of n²
  as in the Lean `weight`, in place of y₁, y₂ (C4, index slip).
- Line 103 (Lemma 2): the condition D_min > 2B⁵b^(2w) for disjointness is named, with ℓ^w > B, as part of (b1) (C3).
- Line 115 (Lemma 4): "for large b" replaced by "by (b7)" (C3).
- Line 173 (§3.0, (b1)): D_min > 2B⁵b^(2w) added (C3).
- Line 176 (§3.0): (b6) second half (3 + ln(2B+2))² ≤ b² replaced by ≤ b³ (C1); (b7) 300H⁷B³4^G ≤ b^(G/4) added (C3).
- Line 219 (Step 6): Σ_(k≥0) 2^(−k/40) ≤ 59 in place of 58 (C4; the sum is 58.21).
- Line 221 (Step 6): the b-power is b^(3/4+ε')·b³ ≤ b^3.85 ≤ b⁴ in place of ≤ b³ (C1); the final bound is unchanged.
- Lines 224–225 (constants): 59 for 58 (C4); (b1)–(b7) for (b1)–(b6).
- Lines 237–243 (Corollary 3A): under (b1)–(b7); the odd denominators run up to B; (b5) as printed covers the changed
  counts of Steps 3 and 4 (the referee's two lines, C2); the b-power b^3.85 ≤ b⁴ by the corrected (b6) (C1).
- Line 360 (what a referee should attack, item 5): (b1)–(b7) for (b1)–(b6).

**Second round, after the referees of the A2 report (2027-01-01).** The text before this round is kept in
`Z12/s2l-a1/S2L-A1-MAJOR.before-repairs-2.md`. Corollary 3A only (and the verdict line that quotes it), answering C1
of `Z12/S2L-A2-REFEREE-B.md`:
- Line 21 (verdict): the boxes with q > H contribute at most e^(−100b) + 2e^(−101b), in place of e^(−100b).
- Lines 237–238 (Corollary 3A): the bound is e^(−100b) + 2e^(−101b); the main term is ≤ e^(−100b) by the argument there.
- Lines 243–245 (Corollary 3A): the Steps 3–4 errors in Case A are ≤ 2e^(−101b) after normalisation by (b5′), a
  condition stated in the A2 report and implied by its (b11); (b5) alone gives only 2^(−G).

**Third round, after the second referee of A1 (2027-01-01;** `Z12/S2L-A1-REFEREE-2.md`**).** The text before this round is
kept in `Z12/s2l-a1/S2L-A1-MAJOR.before-repairs-3.md`. Corrected, in proofs only: Lemma 9(i)'s inequality for p ∤ A
(first term p^(v(6)−k); k = 1 trivial) and for p = 2, v(A) = 1 (extra term 4·2^(−k); k ≤ 4 trivial) (C-L9a, C-L9b); the
two missing factors of Step 4 in Cases B and A, shown absorbed (C-S4); the second Step-4 term of Corollary 3A named and
bounded, total 2e^(−101b) unchanged (G3); two parentheses at Lemma 13's use and at Step 6's "3·2^(−G)". No statement
and no condition changed.
