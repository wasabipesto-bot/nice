# Q3: the model problem, Lemma Q for squares

Repairs of the referee's report (`EX/REFEREE-Q3.md`) applied 2026-12-23 15:34 UTC.

Written 2026-12-23 15:12 UTC by an agent of this program, alone (assignment Q3 of brief 2 of line EX (not published)). Folder `EX/q3/`.
Repaired after the referee's report (`EX/REFEREE-Q3.md`); the changes are listed in §9.
Labels: **proved here**, **verified by computation**, **read**, **a source's claim (unchecked)**, **my judgement** [J].

## Verdict

1. **Lemma Q₂ (squares, both sides free) is not proved here.** What is proved are its two one-sided halves. Each has
   the full model saving and every constant explicit in b, for n over a progression in any subinterval
   J ⊂ [b^(L−1), b^L), and so for A_b ⊂ I_b (§2, §3, Corollary I):
   - **Theorem A (free factors above).** Arbitrary bounded factors at every position ≥ p of n² (and optionally below a
     level k₀ with p ≥ L + k₀ + κ), S anywhere in [p, 2L), p = L + O(b/log b):
     |E| ≤ (b^L/|J|)(4b(√b + 1)γ^|S| + 4b^(p+1−2L)) + 2q₀b^(L−p) + 6q₀/|J|. Here γ bounds the moduli of the means of the
     flat factors.
   - **Theorem B (free factors below).** Arbitrary bounded factors at every position < P, factor 1 at positions ≥ P,
     S ⊂ [⌈P/2⌉, P): |E| ≤ 6b(P/2 + 1)γ^|S| + (b^L/|J|)·2q₀(1 + P ln b)·b^((P+⌈P/2⌉)/2 − L), useful for P < 4L/3.
     A sparse form (B2) reaches S anywhere below (2 − ε)L when the factors are free on [0, (1 + ε/2)L − |S| − o(L)) and
     equal to 1 on the remaining positions.
   - Both use only the moduli of the means of the flat factors. For e(cd²/b) with c a unit, that modulus is exactly
     b^(−1/2) for an odd prime power b and √(2/b) for b = 2^e, e ≥ 2.
   - Each theorem gives e^(−Kb) once |S| ≥ (2K + o(1))·b/ln b, far fewer than τL. The base must then be large:
     ln b ≥ 10K + o(1) on route A, and ln b ≥ 20K/(1 − 3x) on route B1 when S reaches up to position (1 + x)L (§2, §3).
2. **What stops is the two-sided coupling, as far as our tools go** [J]. Each argument here localises one side: the top
   archimedeanly (⌊n²/b^p⌋ is non-decreasing with steps 0/1) or the bottom b-adically (n ≡ r mod b^k makes the
   digits below P affine in the quotient). It pays √b of Fourier ℓ¹ per arbitrary digit on the other side. Our
   combinations of A and B need a band of about 2L/3 positions without free factors (§4).
3. **Route 1 of the literature report** (the Mauduit–Rivat double van der Corput) was examined (§5). It removes both
   sides at once. Its window always contains [L − σ, L + ρ], so reaching S near L + x needs ρ ≳ x. The off-diagonal
   terms are where my attempt stops. The open lemma is stated in §5, repaired: diagonal slices excluded, and ρ allowed
   up to L − ω(b/ln b).
4. **For cubes** (§6) the monotone trick of Theorem A needs 3n² < b^p, so p ≥ 2L + 1, above the middle band (proved).
   The rest of §6 is judgement.
5. **Computation** (§7): exact adversarial optimisation at b = 7, 11, 13 finds no resonance. The optimum over free
   factors (both sides, top only, bottom only) is within a factor 1.07 of the noise control and close to the model
   b^(−|S|/2). The table has 27 squares configurations and 27 noise configurations.

## 1. The statement

- d_j(m) = ⌊m/b^j⌋ mod b, and n² has positions 0 … 2L − 1. A position that does not exist (on parts of I_b, n² has only
  2L − 1 digits) carries the digit 0, so its factor is a constant.
- **Range of n.** n ranges over 𝒩 = {n ∈ J : n ≡ a mod q₀}, where J = [X₀, X₁) ⊂ [b^(L−1), b^L) is an interval of
  integers and q₀ ≥ 1.
- **The interval I_b** (read: `EX/CONDITIONAL.md` §0: the digit lengths of n² and n³ sum to b). Write b = 5L − r. It
  depends on r as follows (I derived this from the definition and checked it numerically, a one-line scan of
  ⌊2x⌋ + ⌊3x⌋ + 2 = b over x = log_b n):

  | r | I_b |
  |---|---|
  | 0 | [b^(L−1/3), b^L) |
  | 1 | [b^(L−1/2), b^(L−1/3)) |
  | 2 | [b^(L−2/3), b^(L−1/2)) |
  | 3 | [b^(L−1), b^(L−2/3)) |
  | 4 | not admissible |

  So b^L/|I_b| ≤ b^(2/3)/(1 − b^(−1/3)) ≤ 2b^(2/3) for b ≥ 8 (proved: the worst case is r = 3; the other ratios are
  b^(1/2)/(1 − b^(−1/6)), b^(1/3)/(1 − b^(−1/6)), 1/(1 − b^(−1/3)), each ≤ 2b^(2/3) for b ≥ 64). Numerically,
  b^L/|I_b| = 8.0, 21.9, 1.25, 20.4 at b = 64, 67, 125, 128, against 2b^(2/3) = 32, 33, 50, 51.
- **The set A_b.** A_b is the union of the classes mod q₀ = b − 1 (coprime to b) inside I_b that satisfy
  n²(n+1) ≡ b(b−1)/2 mod b − 1. An average over A_b is a convex combination of class averages.

**Lemma Q₂.** Fix τ, K > 0 and ε ∈ (0, 1/2). There is b₀ such that for every prime (or admissible prime power) b ≥ b₀,
with L = ⌈b/5⌉ and n uniform on I_b or on A_b: for every S of at least τL positions in [L + εL, 2L − εL), every set of
units c_i, and every set of f_j with |f_j| ≤ 1 at the positions j ∉ S,

  |E_n ∏_(i∈S) e(c_i d_i(n²)²/b) · ∏_(j∉S) f_j(d_j(n²))| ≤ e^(−Kb).

Range chosen [J]: positions j < L depend only on n mod b^(j+1); positions ≥ L depend on all of n; the top εL
positions depend essentially only on the leading digits of n. The band mirrors H1's cube band.

**Reductions (proved here).**
- (R0) |f_j| ≤ 1 may be replaced by |f_j| = 1. The expression is affine in each single value f_j(d), so its modulus is
  maximised on the circle. Theorems A and B use only |g_j| ≤ 1 and do not need R0.
- (R1) **Flat means.** For c a unit, |Σ_(d mod b) e(cd²/b)| = b^(1/2) when b is an odd prime power. It is (2b)^(1/2)
  when b = 2^e with e ≥ 2. So the mean modulus is exactly b^(−1/2), resp. √(2/b). Let γ be any common bound of
  μ_j := |mean_d g_j(d)| over j ∈ S. Theorems A and B use nothing else about the flat factors. Their side conditions
  γ ≥ b^(−1/2) and bγ > 1 hold in both cases.
- (R2) e^(−Kb) = N^(−5K/ln b)·e^(O(K)) with N = b^L.

## 2. Theorem A: free factors above (proved here)

**Theorem A.** Assume:
- b ≥ 3 and L ≥ 4 (for L = 3 the hypothesis on p cannot hold, and the theorem is vacuous);
- J = [X₀, X₁) ⊂ [b^(L−1), b^L), q₀ ≥ 1 with q₀ ≤ |J|/2, and 𝒩 = {n ∈ J : n ≡ a mod q₀} with T = |𝒩|;
- p is an integer with 2q₀b^L ≤ b^p ≤ b^(2L−3);
- g_j (p ≤ j < 2L) satisfy |g_j| ≤ 1, and μ_j ≤ γ for j ∈ S ⊂ [p, 2L), with γ ≥ b^(−1/2) and bγ > 1.

Then

  |T^(−1) Σ_(n∈𝒩) ∏_(p≤j<2L) g_j(d_j(n²))| ≤ (b^L/|J|)·(4b(√b + 1)γ^|S| + 4b^(p+1−2L)) + 2q₀b^(L−p) + 6q₀/|J|.

*Proof.*
- **Step 1: the top part moves by 0 or 1.** Write 𝒩 = {n_t = n₀ + q₀t : 0 ≤ t < T}, B = b^p, m_t = ⌊n_t²/B⌋. For
  t < T − 1 we have n_(t+1) ≤ X₁ − 1 ≤ b^L − 1, so n_t ≤ b^L − 1 − q₀. Hence n_(t+1)² − n_t² = 2q₀n_t + q₀² < 2q₀b^L ≤ B,
  and m_(t+1) − m_t ∈ {0, 1}. Every integer in [m₀, m_(T−1)] occurs.
- **Step 2: rewrite as a weighted sum over m.** The digits of n_t² at positions j ≥ p are the digits j − p of m_t. Let
  D = 2L − p and Φ(m) = ∏_(i<D) g_(p+i)(d_i(m)). The sum is Σ_m w(m)Φ(m) with w(m) = #{t : m_t = m} ≥ 1.
  - For interior m (m₀ < m < m_(T−1)): w(m) = ω(m) + ψ(m+1) − ψ(m), where ω(m) = (√((m+1)B) − √(mB))/q₀ and
    ψ(m) = ⌈y_m⌉ − y_m ∈ [0, 1) with y_m = (√(mB) − n₀)/q₀. So |w − ω| < 1.
  - The two end values of m have w ≤ ω + 1.
- **Step 3: the size of ω.** ω is decreasing. For m ≥ m₀, mB > n₀² − B. Since n₀ ≥ X₀ ≥ b^(L−1), we have
  B ≤ b^(2L−3) ≤ n₀²/b, so mB ≥ (2/3)n₀². Hence ω(m) ≤ B/(2q₀√(mB)) ≤ B/(q₀n₀) ≤ b^(p−L+1)/q₀ =: ω*.
- **Step 4: Abel's inequality.** For decreasing nonnegative weights,
  |Σ_(interior) ωΦ| ≤ ω*·max_X|Σ_(m=m₀+1)^X Φ(m)| ≤ 2ω*·max_(Y≤b^D)|Σ_(m<Y)Φ(m)|.
- **Step 5: interval sums of Φ.** Write Y = Σ y_j b^j. Split [0, Y) by the highest digit j where m differs from Y
  (digit j below y_j, lower digits free). Then |Σ_(m<Y)Φ| ≤ Σ_j y_j·∏_(i<j)|Σ_(e<b) g_(p+i)(e)|
  ≤ (b − 1)Σ_(j<D)Π_j, where Π_j = b^j∏_(i<j)μ_(p+i).
- **Step 6: use S.** S ⊂ [p, p + D) gives |S ∩ [p, p+j)| ≥ |S| − (D − j). With γ ≤ 1 this gives
  Π_j ≤ b^Dγ^|S|(bγ)^(−(D−j)), so Σ_(j<D)Π_j ≤ b^Dγ^|S|/(bγ − 1) ≤ b^Dγ^|S|/(√b − 1).
- **Step 7: total before normalising.** m_(T−1) − m₀ ≤ (n_(T−1)² − n₀²)/B + 1 ≤ 2q₀(T−1)b^L/B + 1. So
  |Σ| ≤ 2ω*(b − 1)b^Dγ^|S|/(√b − 1) + 2q₀Tb^(L−p) + 1 + 2(ω* + 1).
- **Step 8: divide by T.** q₀ ≤ |J|/2 gives T ≥ |J|/q₀ − 1 ≥ |J|/(2q₀). Using (b − 1)/(√b − 1) = √b + 1:
  - main term: 2(b^(p−L+1)/q₀)(√b + 1)b^(2L−p)γ^|S|·2q₀/|J| = (b^L/|J|)·4b(√b + 1)γ^|S|;
  - rounding: 2q₀b^(L−p) + 2q₀/|J|;
  - end values: (2ω* + 2)·2q₀/|J| ≤ (b^L/|J|)·4b^(p+1−2L) + 4q₀/|J|.
  Adding these gives the claim. ∎

**Corollary A′ (adds free factors far below; proved here).** Assume:
- k₀ ≥ 0, 2q₀b^(L+k₀) ≤ b^p ≤ b^(2L−3), and q₀b^(k₀) ≤ |J|/2, with gcd(q₀, b) = 1 when k₀ > 0;
- the g_j are arbitrary with |g_j| ≤ 1 for j < k₀ and j ≥ p, equal to 1 on [k₀, p), and S ⊂ [p, 2L).

Then

  |E_(n∈𝒩)| ≤ (b^L/|J|)·(4b(√b + 1)γ^|S| + 4b^(p+1−2L)) + 2q₀b^(L+k₀−p) + 6q₀b^(k₀)/|J|.

*Proof.* The digits of n² below k₀ depend only on n mod b^(k₀). On each class mod q₀b^(k₀) inside 𝒩 (CRT), their
product is a constant of modulus ≤ 1. Apply Theorem A to each class, with q₀b^(k₀) in place of q₀; its hypotheses hold
by the assumptions. The average over 𝒩 is a convex combination of the class averages. ∎

**For Lemma Q₂ on route A (proved here).** Take b ≥ 64, J = I_b and q₀ = b − 1, and use Corollary I below (the class
condition needs p ≥ L + 2). Put p = L + κ with κ = ⌈(Kb + ln(8b))/ln b⌉ + 2 = O(b/log b). Then:
- every S ⊂ [L + κ, 2L) with |S| ≥ (Kb + (13/6)ln b + 5)/ln(1/γ), together with arbitrary factors at all other
  positions ≥ L + κ and none below, gives |E| ≤ e^(−Kb)/2 + 2(b−1)b^(−κ) + 8b^(2/3)b^(κ+1−L) + 12b^(5/3−L). Here
  2(b−1)b^(−κ) ≤ e^(−Kb)/(4b²);
- the last two terms are ≤ e^(−Kb) only when (L − κ − 3)ln b ≥ Kb, i.e. **ln b ≥ 10K + o(1)**, so b₀ ≥ e^((10+o(1))K).
  The rounding term 2q₀b^(L−p) is about 2/b at p = L + 1; it comes from the fractional part of √(mB), which is where
  the bottom digits enter.

## 3. Theorem B: free factors below (proved here)

**Notation.** For φ : [b] → ℂ let φ̂(x) := b^(−1)Σ_(d<b)φ(d)e(−dx) (x real), and Λ(φ) := sup_θ Σ_(a<b)|φ̂((a+θ)/b)|.
For |φ| ≤ 1, Λ(φ) ≤ √b: apply Cauchy–Schwarz, then Parseval for φ(d)e(−dθ/b). For φ ≡ 1, Λ ≤ 3 + ln b, since
|φ̂(x)| ≤ min(1, 1/(2b‖x‖)) and the points (a+θ)/b are 1/b-spaced.

**Theorem B.** Assume:
- b is a prime power ≥ 3, and k, P are integers with P/2 ≤ k ≤ L − 1 and k < P ≤ 2L;
- J = [X₀, X₁) ⊂ [0, b^L) is an interval, gcd(q₀, b) = 1, and 𝒩 = {n ∈ J : n ≡ a mod q₀};
- g_j (0 ≤ j < P) satisfy |g_j| ≤ 1.

Then

  |Σ_(n∈𝒩) ∏_(j<P) g_j(d_j(n²))| ≤ (|J|/q₀ + b^k)·2b·Σ_(v=0)^(P−k) b^(v−(P−k)) ∏_(P−v≤j<P)μ_j ∏_(k≤j<P−v)Λ(g_j)
                                     + b^k(1 + (P−k)ln b)·∏_(k≤j<P)Λ(g_j).

*Proof.*
- **Step 1: write n = r + b^k s.** Here 0 ≤ r < b^k and n² = r² + b^k(2rs + b^k s²).
  - Digits j < k of n² are those of r², giving a constant c(r) with |c(r)| ≤ 1.
  - Let Q = b^(P−k). Since Q | b^k, the digits j ∈ [k, P) of n² are those of y = (u_r + 2rs) mod Q, where
    u_r = ⌊r²/b^k⌋.
- **Step 2: Fourier expansion in s.** Let G(y) = ∏_(i<P−k)g_(k+i)(d_i(y)) on ℤ/Q, with Ĝ(h) = Q^(−1)Σ_y G(y)e(−hy/Q).
  - For each r, the s with r + b^k s ∈ 𝒩 form one class mod q₀ inside an interval of length |J|/b^k. So they form a
    progression with difference q₀ and length ≤ M′ := ⌈|J|/(q₀b^k)⌉.
  - With the geometric-sum bound: |Σ| ≤ Σ_h|Ĝ(h)|Σ_(r<b^k) min(M′, 1/(2‖2hq₀r/Q‖)).
- **Step 3: the sum over r.** Let Q_h = Q/gcd(2h, Q). Since Q_h | b^k, the map r ↦ 2hq₀r mod Q covers each class mod Q_h
  exactly b^k/Q_h times. So the inner sum is ≤ (b^k/Q_h)(M′ + Q_h(1 + ln Q)).
- **Step 4: group h by its b-adic part.** Let b = p^e, gcd(h, Q) = p^t and v = ⌊t/e⌋. Then b^v | h and
  1/Q_h ≤ 2p^t/Q < 2b^(v+1)/Q. Moreover Σ_(b^v|h)|Ĝ(h)| = ∏_(top v digits)μ·ℓ¹(Ĝ_low): such h see only the low P−k−v
  digits, and summing over the top v digits gives their means.
- **Step 5: bound the low part.** Ĝ(h) = ∏_i ĝ_i(h/b^(m−i)). Summing over the digits of h from the top down gives
  ℓ¹(Ĝ_low) ≤ ∏_(low)Λ(g_j), and likewise ℓ¹(Ĝ) ≤ ∏Λ for the second term.
- **Step 6: insert.** Use b^kM′ ≤ |J|/q₀ + b^k. ∎

**Corollary B1 (dense; proved here).** Assume, in addition to Theorem B:
- J ⊂ [b^(L−1), b^L), q₀ ≤ |J|/2 and q₀b^k ≤ |J|/2;
- S ⊂ [k, P) with μ_j ≤ γ on S and γ ≥ b^(−1/2).

Use Λ ≤ √b. With u = P − k − v, the v-th term is b^(−u/2)γ^|S∩[k+u,P)| ≤ γ^|S|, since b^(−u/2) ≤ γ^u. Also
T ≥ |J|/(2q₀) and (|J|/q₀ + b^k)/T ≤ 3. Hence

  |E_(n∈𝒩)| ≤ 6b(P − k + 1)γ^|S| + (b^L/|J|)·2q₀(1 + (P−k)ln b)·b^((P+k)/2 − L).

- With k = ⌈P/2⌉ the error is (b^L/|J|)·b^(3P/4 − L + O(1)). So: all factors below P free, S ⊂ [P/2, P), and
  P ≤ 4L/3 − o(L) gives e^(−Kb) once |S| ≥ (2K + o(1))b/ln b. In the band this reaches S ⊂ [L + εL, 4L/3 − o(L)).
- **Size of b₀ (proved here).** If S reaches up to P = (1 + x)L, the error is ≤ e^(−Kb) only when
  (1 − 3x)(L/4)ln b ≥ Kb + O(ln b), i.e. **ln b ≥ 20K/(1 − 3x) + o(1)**.

**Corollary B2 (sparse; proved here).** Same hypotheses as B1. Let 𝒥 ⊂ [k, P) be the positions with a non-constant
factor (free or flat); the others in [k, P) are 1. Then the first term is as in B1, and the second is

  (b^L/|J|)·2q₀(1 + (P−k)ln b)·b^(k−L)·b^(|𝒥|/2)(3 + ln b)^(P−k−|𝒥|).

Example: all positions < F free, S ⊂ [k, P), k = ⌈P/2⌉. This is admissible when
F + k + |S| + 2(P − F)log_b(3 + ln b) < 2L − 2λ, with error ≤ (b^L/|J|)·b^(−λ+O(1))·poly(L).
- With P = (2 − ε)L it reaches S anywhere in [(1 − ε/2)L, (2 − ε)L), with free factors on [0, (1 + ε/2)L − |S| − o(L)).
- Positions of [F, P) \ S, and all positions ≥ P, carry the factor 1.

**Corollary I (A_b; proved here).** Let b ≥ 64 be an admissible prime power and take J = I_b, so b^L/|I_b| ≤ 2b^(2/3)
(§1). Each class of A_b is a progression with q₀ = b − 1 ≤ |I_b|/2. The average over A_b is a convex combination of
class averages, so the bounds below hold for A_b.
- **Theorem A on I_b**, for any p with b^(L+2) ≤ b^p ≤ b^(2L−3) (this gives 2(b−1)b^L ≤ b^p):

    |E| ≤ 2b^(2/3)(4b(√b+1)γ^|S| + 4b^(p+1−2L)) + 2(b−1)b^(L−p) + 12(b−1)b^(2/3−L).

- **A′ on I_b**, with b^(L+k₀+2) ≤ b^p and (b−1)b^(k₀) ≤ |I_b|/2: replace b^(L−p) by b^(L+k₀−p) and the last term by
  12(b−1)b^(k₀+2/3−L).
- **B1 on I_b**, with (b−1)b^k ≤ |I_b|/2 (true for k ≤ L − 2):

    |E| ≤ 6b(P−k+1)γ^|S| + 4b^(2/3)(b−1)(1 + (P−k)ln b)·b^((P+k)/2−L).

- **B2 on I_b**: the second term of B2 with b^L/|J| ≤ 2b^(2/3) and q₀ = b − 1.

**Checks (verified by computation).**
- `EX/q3/check_lemmas.py` exhaustively checks Step 1 of A (steps 0/1; b ∈ {3,5,7,8,9,11}, L ≤ 4, q₀ ∈ {1, 2, b−1}) and
  Step 1 of B (the digit identity, every P, k = ⌈P/2⌉).
- `EX/q3/check_fourier.py` checks the coset factorisation of Step 4 and ℓ¹(Ĝ) ≤ √Q (b ∈ {3,5,7}, m ≤ 3, random
  unimodular factors).
- Command: `nice -n 19 ionice -c3 bash -c 'ulimit -v 1500000; timeout 120 python3 -I <script>'`. Both print
  "all checks passed".
- The referee independently tested both theorems at small bases (`EX/REFEREE-Q3.md` §8, read). Theorem B's final bound
  is trivial at every computable size; only its steps can be tested there.

## 4. What stops the two-sided case

- **Under which hypotheses A′ and B work (proved here).**
  - A′: the 0/1 step on classes mod q₀b^(k₀) holds when p ≥ L + k₀ + log_b(2q₀), and fails for p ≤ L + k₀ − 1 near the
    top of the range. The further κ = O(b/log b) is needed only for the rounding term 2q₀b^(L+k₀−p).
  - B: the digits below P are affine in s when 2k ≥ P, and s has only b^(L−k) values.
  - This shows where the two theorems apply. It does not prove that no other argument works.
- **Why their combination fails [J].** Between the two controlled regions, digits vary inside every cell. An
  arbitrary product there can have Fourier ℓ¹ mass √b per digit, and so can a flat factor (a quadratic phase has
  ℓ¹ = √b exactly: Gauss sums, proved). That is the full per-digit saving available from summing a cell. It is a
  judgement that ℓ¹ bounds cannot help.
- **The band [J], sketched, not proved.** A cell argument with bottom free on [0, F), S on the Fourier side and top free
  above P_T needs P_T ≥ L + (F + k + |S|)/2 + o(L) with k ≥ F/2. So the band without free factors has length
  ≥ L − F/4 ≥ 2L/3 for F ≤ 4L/3. With S on the top side (A′), the band [k₀, p) has length ≥ L + κ (A′'s hypothesis).
- **The twisted test [J].** The two-sided problem is a digit product of m = ⌊n²/b^(L+1)⌋ against functions of the digits
  of the defect ⌈√(mB)⌉² − mB, that is, of the fractional part of √(mB). I found no tool for it.

**Paragraph for `DEAD-ENDS.md` (§3b).**
> One-sided localisation for Lemma Q on squares (`EX/Q-SQUARES.md`, Theorems A, B; refereed, `EX/REFEREE-Q3.md`).
> Proved with free factors on one side only. Above position L + O(b/log b), because ⌊n²/b^p⌋ is monotone with steps
> 0/1. Below 4L/3, because n ≡ r mod b^(P/2) makes the low digits affine. Each gives saving b^(−|S|/2)·poly(b), using
> only the means of the flat factors; this extends to A_b ⊂ I_b. Our combinations of the two need a band of about 2L/3
> positions without free factors between the controlled regions, because in our arguments a digit varying inside a
> cell costs √b of Fourier ℓ¹, the whole per-digit budget. Lemma Q₂ with factors free on both sides is not reached by
> these routes.

## 5. Route 1 (double van der Corput), examined

Read: `Q-LITERATURE.md` §§3, 4, 6. I did not read Mauduit–Rivat 2018 or the arXiv paper's §§7–8 myself.

**Proved here.**
- (V1) **Top truncation.** For r < b^ρ and n < b^L, (n+r)² − n² ≤ b^(L+ρ+1) (b ≥ 3, ρ ≤ L). Digits ≥ λ := L + ρ + 1 + κ
  of n² and (n+r)² differ only if ⌊n²/b^(L+ρ+1)⌋ ≡ −1 mod b^κ.
  - Among n ∈ [b^(L−1), b^L) the number of such n is ≤ (b^(2L−λ) + 1)(b^(ρ+2)/2 + 1), a fraction
    ≤ b^(1−κ)/2 + O(b^(ρ+2−L)).
  - **This is o(1) only when L − ρ − κ → ∞.** At, say, ρ = κ = L/2 the second term is not small. That case is
    excluded from every use below; the repaired lemma assumes L − ρ − κ ≥ ω(b/ln b).
  - Unimodular factors above λ cancel in f((n+r)²)·conj f(n²) for the other n.
- (V2) **Bottom cancellation.** A second shift s·b^μ leaves the digits below μ of both squares unchanged, so the
  factors there cancel exactly. With b^σ shifts, the condition μ + σ ≤ L keeps van der Corput's loss a factor 2.
- (V3) **Exact box identity.** Let X = ⌊n²/b^μ⌋, Y = ⌊(n+r)²/b^μ⌋ − X, Z = 2sn + s²b^μ, all mod b^w with w = λ − μ.
  The four window arguments are exactly X, X + Y, X + Z, X + Y + Z + 2rs. Moreover
  |F̂(h)| ≤ ∏_(j∈S∩W)F(g_j) ≤ ((3 + ln b)/√b)^|S∩W|.
- (V4) **The window does not move up in this two-shift scheme.** With n = c + b^a m the top end becomes L + a + ρ + 1 + κ,
  but the bottom stays at a + μ′ ≤ L − σ. So the window contains [L − σ, L + ρ], and containing L + x needs
  ρ ≥ x − κ − 1. For other differencing schemes this is not proved.

**The idealised model [J].** Suppose X and Z were uniform mod b^w and independent of Y. Then the four-fold average is
E_(r,s,Y) A(Y)·conj A(Y + 2rs), with A the autocorrelation of F. Y lives in [0, b^(L+log_b r+1−μ)), and the average is
bounded by the energy of F̂ in cyclic frequency intervals of length b^κ. That energy is small exactly when S has many
positions below L + log_b r.

**Where my attempt stops (all three claims [J]: not written out, not checked by the referee).**
- (i) The diagonal classes (h₁ = h₃, h₂ = h₄) seem to contribute ≤ b^(t−w)·∏_(flat among the top t window digits)F²
  ≤ b^(−(1−o(1))|S∩W|).
- (ii) For the classes with a = h₁ − h₂ − h₃ + h₄ ≠ 0, the available Weyl saving seems to be about b^(−(L−ρ−κ)/2).
  That is weaker than (ℓ¹)⁴ ≈ b^(2w) once w ≳ L/5.
- (iii) Cauchy–Schwarz in a seems to give only max|F̂|²·b^(w/2), which needs |S ∩ W| ≳ w/2.

**The open lemma (route 1's first lemma), repaired.**
- **Notation.** For w ≥ 1 and F : ℤ/b^w → ℂ, F̂(h) := b^(−w)Σ_(y mod b^w)F(y)e(−hy/b^w). A cyclic interval of length H in
  ℤ/b^w is {h₀, h₀ + 1, …, h₀ + H − 1} mod b^w.
- **Statement (open).** There are absolute constants C, c > 0 and a function ω(b) → ∞ such that the following holds.
  Take any prime b ≥ 3 and any L with b/6 ≤ L ≤ b/4. Take integers ρ, σ, κ ≥ 1 with σ ≤ L − 1 and
  L − ρ − κ ≥ ω(b)·b/ln b (so ρ may be as large as L − ω(b)·b/ln b − κ). Put μ = L − σ, λ = L + ρ + 1 + κ, w = λ − μ.
  Let F(y) = ∏_(i<w) g_i(d_i(y)) on ℤ/b^w with every |g_i| = 1, and X, Y, Z as in V3. Then

    |Σ_(1≤r<b^ρ) Σ_(1≤|s|<b^σ) (1 − r/b^ρ)(1 − |s|/b^σ) E_(n∈[b^(L−1), b^L)) F(X)·conj F(X+Y)·conj F(X+Z)·F(X+Y+Z+2rs)|
        / Σ_(1≤r<b^ρ) Σ_(1≤|s|<b^σ) (1 − r/b^ρ)(1 − |s|/b^σ)
      ≤ b^C·max_(J cyclic, |J| = b^κ) Σ_(h∈J)|F̂(h)|² + b^(−cL).

- **What changed and why.**
  - The slices r = 0 and s = 0 are excluded. On them every term is exactly |F|⁴ = 1, so they cannot be bounded by the
    right side. The referee's probe (`EX/q3-ref/openlemma.py`, read; output `out_openlemma.txt`, read) shows that the
    rest does not cancel them: at b = 5, L = 5, ρ = κ = σ = 1 the r = 0 part is 0.2000 and the rest is 0.0099. In the
    application these slices cost b^(−ρ) + b^(−σ), which is harmless since ρ, σ ≫ Kb/ln b. The weights are van der
    Corput's Fejér weights, so the lemma is stated in the form the two steps produce. I did not rerun the probe.
  - ρ now ranges up to L − ω(b)·b/ln b − κ, not L/2, and L − ρ − κ → ∞ keeps V1's error o(1).
- **What the repaired lemma would reach [J].** The right side saves only through flat positions in the lower part
  [μ, λ − κ) = [L − σ, L + ρ + 1) of the window. The referee proved this for an all-flat window: by Parseval over the
  low κ digits of h, the max_J energy is ≤ 2((3 + ln b)²/b)^(w−κ).
  - With ρ = L − C′b/ln b, that part contains [L, 2L − C′b/ln b), so every S in the band [L + εL, 2L − εL) lies in it for
    b large.
  - The version with ρ ≤ L/2 would not reach S ⊂ [1.5L + 2, 2L − εL), possible when τ < 1/2 − ε.
  - The class-restricted windows of V4 would be a different lemma and are not proposed here.
- **"If it holds, Lemma Q₂ follows" remains my judgement.** The implication needs two van der Corput steps (V1–V3), the
  errors b^(1−κ)/2 + O(b^(ρ+2−L)) + b^(−ρ) + b^(−σ), and a bound of the max_J energy by
  ((3 + ln b)²/b)^((1−o(1))|S ∩ [L − σ, L + ρ + 1)|) for a mixed window (flat and free). The last bound is proved only
  for all-flat windows. None of this is written out.

## 6. What changes for cubes

- **Proved arithmetic.**
  - (n + 1)³ − n³ = 3n² + 3n + 1. So the monotone 0/1 trick for ⌊n³/b^p⌋ along unit steps needs b^p > 3n²: p ≥ 2L + 1
    on [b^(L−1), b^L). Every middle cube position L + i (i < L) lies below that.
  - n³ mod b^P = r³ + 3r²s·b^k when 2k ≥ P: affine in s with step 3r².
  - The four-fold cube defect is 6rsn + const(r, s), not constant (Q-LITERATURE P5b, re-derived here and by the
    referee).
- **Judgements [J].**
  - Theorem A has no analogue in the cube's middle band. Only the monotone trick is proved to be excluded.
  - Top-side control by cells and Weyl sums reaches only positions above about 5L/3. Sketch: in a cell of length H,
    3n₀t² must stay below position L + i, so H < b^(i/2); the varying top digits have ℓ¹ ≈ b^((L−i+log_b H)/2),
    which H must pay for, forcing i > 2L/3.
  - Theorem B carries over with about half the exponent, b^(−|S|/4), for P < 4L/3. Sketch: the r-average is now over a
    quadratic, and the classes r ≡ 0 mod b^j kill 2j digits of the step.
  - Route 1 breaks for cubes because the defect varies with n. A further differencing might absorb it.
  - The cube band [4L/3, 5L/3] is reached by none of these tools. This rests on the two sketches above.
- The squares band is reached one-sidedly in full by A (proved, §2).

## 7. Computation (verified by computation)

**Code.** `EX/q3/sq_adv.c` computes, by exact coordinate ascent, max |E_n ∏ g_j(d_j(n²))| over n ∈ [b^(L−1), b^L).
- The flat factors are g_j = e(d²/b) on S. The free factors are unimodular, at the positions of a mode:
  - mode 1: all non-S positions;
  - mode 2: positions ≥ L + 1 (top only);
  - mode 3: positions ≤ L (bottom only).
- Restart 0 starts from the trivial point (all free factors 1); 5 restarts are random.
- The noise control is the same optimisation on i.i.d. uniform digits of the same shape.
- **Validation.**
  - The final value is recomputed from the factors by brute force ("best" = "incr" in every line).
  - The no-free-factor value (`sq_adv … 0 0 1 1 c`, S = {c}) matches the Python brute force `check_mode0.py` at the
    same position c = L + ⌊L/2⌋: 0.418000 at b = 5, L = 3, c = 4. At b = 7, L = 4, c = 6 the brute force gives 0.392837.
  - The value 0.375141 quoted earlier was at position 5 = L + ⌊L/2⌋ − 1. The C program and the brute force both give it
    (it was run as `sq_adv 7 4 0 0 1 1 5`).
  - The referee reproduced the b = 7 rows to six digits with an independent program.
- **The sets S** (as `EX/q3/run.sh` sets them). With c = L + ⌊L/2⌋:

  | \|S\| | S | b = 7, L = 6 | b = 11, 13, L = 5 |
  |---|---|---|---|
  | 1 | {c} | {9} | {7} |
  | 2 | {c−1, c} | {8, 9} | {6, 7} |
  | 3 | {c−1, c, c+1} | {8, 9, 10} | {6, 7, 8} |

- **Commands** (M4, `~/claude/exq-q3/`): `nice -n 19 ./run.sh b L data 6`. Outputs: `EX/q3/out_b{7,11,13}_{sq,noise}.txt`.
- **Verdict rule** (fixed before the b = 11, 13 runs): resonance if the squares optimum is ≥ 1.5 × max(model, noise
  optimum) in some configuration, or if the squares/noise ratio grows with |S|.

| b, L (N) | \|S\| | model b^(−\|S\|/2) | both sides free | top only | bottom only | noise (both / top / bottom) |
|---|---|---|---|---|---|---|
| 7, 6 (100842) | 1 | .3780 | .3764 | .3761 | .3764 | .3785 / .3782 / .3784 |
| 7, 6 | 2 | .1429 | .1428 | .1420 | .1428 | .1446 / .1437 / .1442 |
| 7, 6 | 3 | .0540 | .0582 | .0565 | .0578 | .0545 / .0524 / .0539 |
| 11, 5 (146410) | 1 | .3015 | .3017 | .3009 | .3017 | .3033 / .3030 / .3031 |
| 11, 5 | 2 | .0909 | .0918 | .0906 | .0918 | .0928 / .0917 / .0925 |
| 11, 5 | 3 | .0274 | .0310 | .0279 | .0308 | .0327 / .0284 / .0321 |
| 13, 5 (342732) | 1 | .2774 | .2788 | .2785 | .2788 | .2774 / .2771 / .2772 |
| 13, 5 | 2 | .0769 | .0780 | .0773 | .0779 | .0785 / .0778 / .0784 |
| 13, 5 | 3 | .0213 | .0233 | .0211 | .0231 | .0247 / .0221 / .0239 |

**Reading.** There are 27 squares configurations and 27 noise configurations. No resonance by the rule: the largest
ratio of squares optimum to noise optimum is 1.07 (b = 7, |S| = 3, both sides free), and it does not grow.
- The random restarts end at the overfitting floor (≈ 0.03 at b = 7). The best values come from the trivial start.
- The bases are tiny (L/b far above 1/5) and |S| ≤ 3, so this tests only for gross resonance.
- A run at b = 17, 19 was planned but not started, because the corrected M4 busy count read 5.

## 8. Rules

- **Not followed.** The first M4 runs (b = 7, 11, 13) used the count command from my prompt, which always printed 0. So I
  do not know whether five or more niced jobs were running then. With the corrected command the count was 5, and I
  started nothing more.
- **Mistaken run.** One malformed loop (zsh word splitting) ran briefly with wrong arguments. Its four output files were
  deleted on both machines.
- **Repair session.** The only computation was one brute-force value (b = 7, L = 4, c = 6) and a ratio check, a few
  seconds on ivory with the load at 0.45.
- **Final state.** Nothing of mine runs on ivory or on the M4. Nothing was written under /tmp. No subagents were started.

## 9. Changes after the referee's report, and author's reply

I checked each point before applying it.
1. **Subinterval repair.** Applied. I checked I_b from `CONDITIONAL.md` §0 myself, including the case r = 0 (b = 5^e),
   which the referee's list omits. b^L/|I_b| ≤ 2b^(2/3) is confirmed for b ≥ 8. Theorems A, A′, B, B1 and B2 are
   restated for J with q₀ ≤ |J|/2 (and q₀b^k ≤ |J|/2, q₀b^(k₀) ≤ |J|/2). Their proofs are adjusted step by step
   (Steps 1, 3, 7, 8 of A; Step 2 and the corollaries of B). Corollary I gives the constants for I_b and A_b, and
   route A needs p ≥ L + 2 there.
2. **b₀, flat means, L = 3.** Applied. I re-derived ln b ≥ 10K + o(1) (route A) and ln b ≥ 20K/(1 − 3x) (route B1).
   The exact means are b^(−1/2) for odd prime powers and √(2/b) for 2^e. Theorem A now assumes L ≥ 4.
3. **§§4–5 wording.** Applied:
   - V1 states that it needs L − ρ − κ → ∞;
   - the three claims of "Where my attempt stops" are labelled [J];
   - the §4 bullet now says which hypotheses are proved, not necessity;
   - the DEAD-ENDS paragraph says "our combinations".
4. **Open lemma.** Applied. I read the probe: each term on the r = 0 or s = 0 slice is exactly 1, and I agree with the
   referee's reading. I chose to exclude those slices, with van der Corput's weights. The lemma now has all
   quantifiers, the normalisation of F̂ and cyclic J, and ρ up to L − ω(b)b/ln b − κ. The implication stays [J]; what
   it would reach and what the old range missed are stated.
5. **Cubes.** The three judgements are labelled [J].
6. **Computation.** S is described as `run.sh` sets it. The validation values are given with their positions, and the
   same-position value 0.392837 has been added. The 54 configurations are split into 27 squares and 27 noise.

Not applied: none.
