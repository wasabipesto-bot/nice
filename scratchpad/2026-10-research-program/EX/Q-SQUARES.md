# Q3: the model problem, Lemma Q for squares

Written 2026-12-23 15:12 UTC by an agent of this program, alone (assignment Q3 of `EX/BRIEF-2.md`). Folder `EX/q3/`.
Labels: **proved here**, **verified by computation**, **read**, **a source's claim (unchecked)**, **my judgement**.

## Verdict

1. **Lemma Q₂ (squares, both sides free) is not proved here.** What is proved are its two one-sided halves, each with
   the full model saving and with every constant explicit in b:
   - **Theorem A (free factors above):** arbitrary bounded factors at every position ≥ p of n², no factors below p
     (or factors only below a level k₀ with p ≥ L + k₀ + κ), S anywhere in [p, 2L) with p = L + O(b/log b):
     |E| ≤ 4b(√b + 1)·γ^|S| + 2q₀b^(L−p) + 6q₀b^(−L) + 4b^(p+1−2L), where γ bounds the means of the flat factors.
   - **Theorem B (free factors below):** arbitrary bounded factors at every position < P, nothing at positions ≥ P,
     S ⊂ [⌈P/2⌉, P): |E| ≤ 6b(P/2 + 1)·γ^|S| + 2q₀(1 + P ln b)·b^((P+⌈P/2⌉)/2 − L). This is useful for P < 4L/3. A
     sparse form (B2) reaches S anywhere below 2L − εL when the factors are free on [0, (1 + ε/2)L − |S| − o(L)).
   Both need only the *means* of the flat factors (|mean e(cd²/b)| = b^(−1/2) for an odd prime b). With
   γ = b^(−1/2), each gives e^(−Kb) as soon as |S| ≥ (2K + o(1))·b/ln b. That is far fewer than τL.
2. **What stops is the two-sided coupling, and only that.** Every argument here localises one side: the top
   archimedeanly (floor(n²/b^p) is a non-decreasing sequence with steps 0/1) or the bottom b-adically (n ≡ r mod b^k
   makes the digits below P affine in the quotient). It pays √b per arbitrary digit on the other side. In every
   configuration these tools reach, a band of about 2L/3 consecutive positions must carry no free factor (my
   judgement, §4).
3. **Route 1 of the literature report** (the Mauduit–Rivat double van der Corput) was examined here (§5). It removes
   both sides at once, which is the right shape. But its window always contains [L − σ, L + ρ], so reaching S near
   L + x needs a window of length ≥ x ≥ εL. The off-diagonal terms are then where my attempt stops. The exact open lemma
   is stated in §5.
4. **For cubes** (§6) Theorem A has no analogue in the middle band: the monotone trick needs 3n² < b^p, so p ≥ 2L + 1.
   Theorem B carries over only in a weaker, unproved form (my sketch).
5. **Computation** (§7): exact adversarial optimisation at b = 7, 11, 13 finds no resonance. The optimum over free
   factors on both sides, one side, or none equals the model b^(−|S|/2) within the noise control in all 54
   configurations.

## 1. The statement

n ranges over I = [b^(L−1), b^L), or over a progression {n ∈ I : n ≡ a mod q₀} with gcd(q₀, b) = 1 (A_b is a union of
classes mod b − 1, so it is covered). d_j(m) = ⌊m/b^j⌋ mod b, and n² has positions 0 … 2L − 1.

**Lemma Q₂.** Fix τ, K > 0 and ε ∈ (0, 1/2). There is b₀ such that for every prime (or admissible prime power) b ≥ b₀,
with L = ⌈b/5⌉: for every S of at least τL positions in [L + εL, 2L − εL), every set of units c_i, and every set of f_j
with |f_j| ≤ 1 at the positions j ∉ S,

  |E_n ∏_(i∈S) e(c_i d_i(n²)²/b) · ∏_(j∉S) f_j(d_j(n²))| ≤ e^(−Kb).

Range chosen (my judgement): positions j < L depend only on n mod b^(j+1). Positions ≥ L depend on all of n. The top
εL positions depend essentially only on the leading digits of n. The band mirrors H1's cube band. The statement is
the same as `Q-LITERATURE.md` §4.

**Reductions (proved here).**
- (R0) |f_j| ≤ 1 may be replaced by |f_j| = 1. The expression is affine in each value f_j(d), so its modulus is
  maximised at an extreme point of the disc.
- (R1) Flat means. For b an odd prime and c a unit, |mean_(d<b) e(cd²/b)| = b^(−1/2), the Gauss sum. For b = 2^e
  (e ≥ 2) and c odd it is ≤ √(2/b). Write γ for any common bound of the means μ_j := |mean_d g_j(d)| over j ∈ S.
  Theorems A and B use nothing else about the flat factors.
- (R2) Regime: e^(−Kb) = N^(−5K/ln b)·b^(O(1)) with N = b^L. A saving γ^(|S|)·b^(O(1)) with γ = b^(−1/2) is below
  e^(−Kb) once |S| ≥ (2Kb + O(log b))/ln b.

## 2. Theorem A: free factors above (proved here)

**Theorem A.** Let b ≥ 3, L ≥ 3, q₀ ≥ 1, and 𝒩 = {n ∈ [b^(L−1), b^L) : n ≡ a mod q₀} with T = |𝒩| and q₀ ≤ b^L/6.
Let p be an integer with 2q₀b^L ≤ b^p ≤ b^(2L−3). Let g_j (p ≤ j < 2L) satisfy |g_j| = 1 and μ_j ≤ γ for j ∈ S ⊂ [p, 2L),
with bγ > 1 and γ ≥ b^(−1/2). Then

  |T^(−1) Σ_(n∈𝒩) ∏_(p≤j<2L) g_j(d_j(n²))| ≤ 4b(√b + 1)γ^|S| + 2q₀b^(L−p) + 6q₀b^(−L) + 4b^(p+1−2L).

*Proof.*
- **Step 1: the top part moves by 0 or 1.** Let 𝒩 = {n₀ + q₀t : 0 ≤ t < T}, B = b^p, m_t = ⌊n_t²/B⌋. For
  t < T − 1 we have n_t ≤ b^L − 1 − q₀. So n_(t+1)² − n_t² = 2q₀n_t + q₀² < 2q₀b^L ≤ B, hence m_(t+1) − m_t ∈ {0, 1}.
  Every integer in [m₀, m_(T−1)] occurs.
- **Step 2: rewrite as a weighted sum over m.** The digits of n_t² at positions j ≥ p are the digits j − p of m_t.
  With D = 2L − p and Φ(m) = ∏_(i<D) g_(p+i)(d_i(m)), the sum is Σ_m w(m)Φ(m), where w(m) = #{t : m_t = m} ≥ 1.
  For interior m (m₀ < m < m_(T−1)) the run is {t : √(mB) ≤ n₀ + q₀t < √((m+1)B)}, so
  w(m) = ω(m) + ψ(m+1) − ψ(m). Here ω(m) = (√((m+1)B) − √(mB))/q₀, and ψ(m) = ⌈y_m⌉ − y_m ∈ [0,1) with
  y_m = (√(mB) − n₀)/q₀. Thus |w − ω| < 1. The two end values of m have w ≤ ω + 1.
- **Step 3: the size of ω.** ω is decreasing. For m ≥ m₀ we have mB > n₀² − B ≥ (2/3)n₀², using B ≤ b^(2L−3) ≤ n₀²/b.
  Hence ω(m) ≤ B/(2q₀√(mB)) ≤ B/(q₀n₀) ≤ b^(p−L+1)/q₀ =: ω*.
- **Step 4: Abel summation.** For decreasing nonnegative ω, Abel's inequality gives
  |Σ_(interior) ωΦ| ≤ ω*·max_X |Σ_(m=m₀+1)^X Φ(m)| ≤ 2ω*·max_(Y≤b^D) |Σ_(m<Y) Φ(m)|.
- **Step 5: interval sums of Φ.** Write Y = Σ y_j b^j. Then [0, Y) is the disjoint union over j of the sets on which
  the digits above j equal those of Y, digit j is < y_j, and the digits below j are free. The sum over such a set has
  modulus ≤ y_j·∏_(i<j) |Σ_(e<b) g_(p+i)(e)| = y_j·b^j·∏_(i<j) μ_(p+i). So
  |Σ_(m<Y)Φ| ≤ (b − 1)Σ_(j<D) Π_j, with Π_j = b^j ∏_(i<j) μ_(p+i).
- **Step 6: use S.** Since S ⊂ [p, p + D), we have |S ∩ [p, p+j)| ≥ |S| − (D − j). Hence
  Π_j ≤ b^D γ^|S| (bγ)^(−(D−j)) and Σ_(j<D) Π_j ≤ b^Dγ^|S|/(bγ − 1) ≤ b^Dγ^|S|/(√b − 1).
- **Step 7: collect the terms.** The rounding errors give Σ_(interior)|w − ω| ≤ m_(T−1) − m₀ ≤ 2q₀(T−1)b^L/B + 1.
  The two end values contribute ≤ 2(ω* + 1). So
  |Σ| ≤ 2ω*(b − 1)b^Dγ^|S|/(√b − 1) + 2q₀Tb^(L−p) + 2ω* + 3.
- **Step 8: divide by T.** We have q₀T ≥ |I| − q₀ ≥ (2/3)b^L − q₀ ≥ b^L/2, and (b − 1)/(√b − 1) = √b + 1. The first
  term becomes ≤ 4b(√b + 1)γ^|S|, and the rest gives the remaining three terms. ∎

**Corollary A′ (adds free factors far below; proved here).** Let k₀ ≥ 0, and let the g_j for j < k₀ be arbitrary
unimodular, the g_j for k₀ ≤ j < p be ≡ 1, and S ⊂ [p, 2L). Assume 2q₀b^(L+k₀) ≤ b^p ≤ b^(2L−3). Then
|E| ≤ 4b(√b + 1)γ^|S| + 2q₀b^(L+k₀−p) + 6q₀b^(k₀−L) + 4b^(p+1−2L).

*Proof.* The digits of n² below k₀ depend only on n mod b^(k₀). So the factor at those positions is a constant of
modulus 1 on each class mod q₀b^(k₀) (CRT, since gcd(q₀, b) = 1). Apply Theorem A to each of the b^(k₀) classes
with q₀b^(k₀) in place of q₀, bound each class sum in absolute value, and add. ∎

**For Lemma Q₂ (proved here).** Take p = L + κ with κ = ⌈(Kb + ln(8q₀))/ln b⌉ + 1 = O(b/log b), and b prime. Then
every S ⊂ [L + κ, 2L − 3) with |S| ≥ (2Kb + 3 ln b + 6)/ln b, together with arbitrary factors at all other positions
≥ L + κ and none below, gives |E| ≤ e^(−Kb)·(1 + o(1)). Note the rounding term 2q₀b^(L−p): with p = L + 1 it is
about 2/b, not small. It comes from the fractional part of √(mB), which is exactly where the bottom digits enter.

## 3. Theorem B: free factors below (proved here)

**Notation.** For φ : [b] → ℂ, let φ̂(x) := b^(−1)Σ_(d<b) φ(d)e(−dx) for real x. Define
Λ(φ) := sup_θ Σ_(a<b) |φ̂((a+θ)/b)|. For |φ| ≤ 1, Λ(φ) ≤ √b: apply Cauchy–Schwarz, then Parseval for the twisted
function φ(d)e(−dθ/b). For φ ≡ 1, Λ ≤ 3 + ln b, because |φ̂(x)| ≤ min(1, 1/(2b‖x‖)) and the points (a+θ)/b are
1/b-spaced.

**Theorem B.** Let b be a prime power ≥ 3, and let k, P be integers with P/2 ≤ k ≤ L − 1 and k < P ≤ 2L. Let 𝒩 be as in
Theorem A with gcd(q₀, b) = 1, and let g_j (0 ≤ j < P) satisfy |g_j| ≤ 1. Then

  |Σ_(n∈𝒩) ∏_(j<P) g_j(d_j(n²))| ≤ (|I|/q₀ + b^k)·2b·Σ_(v=0)^(P−k) b^(v−(P−k)) ∏_(P−v≤j<P) μ_j ∏_(k≤j<P−v) Λ(g_j)
                                     + b^k(1 + (P−k)ln b)·∏_(k≤j<P) Λ(g_j).

*Proof.*
- **Step 1: write n = r + b^k s.** Here 0 ≤ r < b^k. Then n² = r² + b^k(2rs + b^k s²). Digits j < k of n² are those
  of r², so they give a constant c(r) with |c(r)| ≤ 1. Put Q = b^(P−k). Since b^k ≡ 0 mod Q (because P − k ≤ k), the
  digits j ∈ [k, P) of n² are the digits of y = (u_r + 2rs) mod Q, where u_r = ⌊r²/b^k⌋.
- **Step 2: Fourier expansion.** Let G(y) = ∏_(i<P−k) g_(k+i)(d_i(y)) on ℤ/Q. For each r, the admissible s form a
  progression J_r with difference q₀ and length ≤ M' := ⌈|I|/(q₀b^k)⌉. Expanding G and using the geometric-sum bound
  gives |Σ| ≤ Σ_h |Ĝ(h)| Σ_(r<b^k) min(M', 1/(2‖2hq₀r/Q‖)).
- **Step 3: the sum over r.** Let Q_h = Q/gcd(2h, Q). Since Q_h | b^k, the map r ↦ 2hq₀r mod Q runs over each class
  mod Q_h exactly b^k/Q_h times. So the inner sum is ≤ (b^k/Q_h)(M' + Q_h(1 + ln Q)).
- **Step 4: group h by its b-adic part.** If p^t = gcd(h, Q) (b = p^e) and v = ⌊t/e⌋, then b^v | h and
  1/Q_h ≤ 2p^t/Q < 2b^(v+1)/Q. Moreover Σ_(b^v | h)|Ĝ(h)| = ∏_(top v digits) μ · ℓ¹(Ĝ_low). The reason: the frequency
  h = b^v h' sees only the low P − k − v digits, and averaging over the top v digits gives their means.
- **Step 5: bound the low part.** The DFT of a digit product on ℤ/b^m factorises as Ĝ(h) = ∏_i ĝ_i(h/b^(m−i)).
  Summing over the digits of h from the top down gives ℓ¹(Ĝ_low) ≤ ∏_(low) Λ(g_j). The same bound with all P − k
  positions gives ℓ¹(Ĝ) ≤ ∏ Λ, which yields the second term. ∎

**Corollary B1 (dense; proved here).** Use Λ ≤ √b everywhere, and take S ⊂ [k, P) with μ ≤ γ on S and γ ≥ b^(−1/2).
Put u = P − k − v. The v-th term is b^(−u/2)γ^|S ∩ [k+u, P)| ≤ γ^|S|. Hence, for I = [b^(L−1), b^L) and q₀b^k ≤ b^L/3,

  |E| ≤ 6b(P − k + 1)γ^|S| + 2q₀(1 + P ln b)·b^((P+k)/2 − L).

With k = ⌈P/2⌉ the error term is b^(3P/4 − L + O(1)). So: **all factors below P are free, S ⊂ [P/2, P), and P ≤ 4L/3
− o(L)** gives e^(−Kb) once |S| ≥ (2K + o(1))b/ln b. In the band this reaches S ⊂ [L + εL, 4L/3 − o(L)).

**Corollary B2 (sparse; proved here).** Let J ⊂ [k, P) be the positions carrying a non-constant factor (free or flat);
the others in [k, P) are ≡ 1. The first term is as in B1. The second is
2q₀(1 + P ln b)b^(k−L)·b^(|J|/2)(3 + ln b)^(P−k−|J|).

Example: all positions < F are free, S ⊂ [k, P) lies above F, and k = ⌈P/2⌉. This is admissible when
F + k + |S| + 2(P − F)log_b(3 + ln b) < 2L − 2λ, with error ≤ b^(−λ+O(1))·poly(L).
- With P = (2 − ε)L it reaches S anywhere in [(1 − ε/2)L, (2 − ε)L) with free factors on [0, (1 + ε/2)L − |S| − o(L)).
- Positions in [F, P) \ S, and all positions ≥ P, must be ≡ 1.

**Checks (verified by computation).** `EX/q3/check_lemmas.py` checks Step 1 of A (steps 0/1, for b ∈ {3,5,7,8,9,11},
L ≤ 4, q₀ ∈ {1, 2, b − 1}) and Step 1 of B (the digit identity, every P, k = ⌈P/2⌉) exhaustively.
`EX/q3/check_fourier.py` checks the coset factorisation of Step 4 and ℓ¹(Ĝ) ≤ √Q (b ∈ {3,5,7}, m ≤ 3, random
unimodular factors). Command: `nice -n 19 ionice -c3 bash -c 'ulimit -v 1500000; timeout 120 python3 -I <script>'`.
Output: "all checks passed" for both.

## 4. What stops the two-sided case (my judgement, with the proved pieces marked)

- **The two localisations are incompatible (proved here as arithmetic).**
  - **Top side.** It needs the top digits to be constant (A′) or monotone with steps 0/1 along the summation
    variable. On a class mod b^(k₀) this holds only above position L + k₀ + κ.
  - **Bottom side.** It needs n ≡ r mod b^k with 2k ≥ P, so that the digits below P are affine in the quotient s. The
    quotient has only b^(L−k) values.
  - **Middle.** The digits between these regions vary inside every cell. An arbitrary product there has Fourier
    ℓ¹ mass up to √b per digit, which equals the full saving available per digit from summing a cell. Flat factors
    have ℓ¹ = √b too (Q-LITERATURE P3), so ℓ¹ bounds cannot help.
- **The size of the band.** A cell argument with bottom free on [0, F), S on the Fourier side and top free above P_T
  needs P_T ≥ L + (F + k + |S|)/2 + o(L) with k ≥ F/2. So the factor-free band has length ≥ L − F/4 ≥ 2L/3 for
  F ≤ 4L/3. This is my judgement: the required bound is sketched, not proved. With S on the top side (A′) the band
  has length ≥ L + κ (proved: A′'s condition).
- **The twisted test is open.** Even the single bottom factor e(a·d₀(n²)²/b) against arbitrary top factors is easy
  only when the top factors start above L + 1 + κ (A′ with k₀ = 1). The general coupling Σ_m T(m)·β(m) is a sum of
  a digit product of m against β(m) = Σ_(n∈run(m)) Bot(n² mod b^(L+1)). Here β depends on the fractional part of
  √(m·b^(L+1)). The two-sided problem is exactly this: a digit product of m against functions of the digits of the
  defect ⌈√(mB)⌉² − mB. I found no tool for it.

**Paragraph for `DEAD-ENDS.md` (§3b).**
> One-sided localisation for Lemma Q on squares: proved for free factors on one side only. Above position L + O(b/log b)
> (floor(n²/b^p) is monotone with steps 0/1) and below 4L/3 (n ≡ r mod b^(P/2) makes the low digits affine), each with
> saving b^(−|S|/2)·poly(b), using only the means of the flat factors (`EX/Q-SQUARES.md`, Theorems A, B). Combining them
> needs a factor-free band of about 2L/3 positions between the two controlled regions, because any digit varying inside
> a cell costs √b of Fourier ℓ¹, the whole per-digit budget. Lemma Q₂ with factors free on both sides is not reached.

## 5. Route 1 (double van der Corput), examined

Read: `Q-LITERATURE.md` §§3, 4, 6, as directed. I did not read Mauduit–Rivat 2018 or the arXiv paper's §§7–8 myself.

**Proved here.**
- (V1) **Top truncation.** For r < b^ρ and n < b^L, (n+r)² − n² < b^(L+ρ+1). Digits ≥ λ := L + ρ + 1 + κ of n² and
  (n+r)² differ only if ⌊n²/b^(L+ρ+1)⌋ ≡ −1 mod b^κ. For n ≥ b^(L−1) that happens for a fraction ≤ b^(1−κ)·(1 + o(1)):
  successive squares advance by < b^(L+1) ≤ b^(λ−κ−ρ), so each pass through the bad residue range meets
  ≤ b^(λ−κ)/(2n) + 1 values. Unimodular factors above λ cancel in f((n+r)²)·conj f(n²).
- (V2) **Bottom cancellation.** A second shift by s·b^μ leaves every digit below μ of both squares unchanged. Those
  factors cancel exactly; no carry is involved. The bound n + sb^μ < b^L forces μ ≤ L − 1.
- (V3) **Exact box identity.** With X = ⌊n²/b^μ⌋, Y = ⌊(n+r)²/b^μ⌋ − X and Z = 2sn + s²b^μ, all mod b^w with
  w = λ − μ, the four window arguments are exactly X, X + Y, X + Z, X + Y + Z + 2rs. The window function F on ℤ/b^w
  satisfies |F̂(h)| ≤ ∏_(j∈S∩W) F(g_j) ≤ ((3 + ln b)/√b)^|S∩W| for every h, the product over the flat positions of
  the window W (Q-LITERATURE P2, P4, re-derived).
- (V4) **The window cannot be moved up from below.** Working on n = c + b^a m changes the top end to L + a + ρ, but the
  bottom stays at a + μ ≤ L − σ. So the window always contains [L − σ, L + ρ]. To contain a flat position L + x it
  must have length ≥ x + 2. With S ⊂ [L + εL, 2L − εL), that means w ≥ εL.

**My judgement (computed in an idealised model, not proved).** Suppose X and Z were uniform mod b^w and independent of
Y. Then the four-fold average is E_(r,s,Y) A(Y)·conj A(Y + 2rs), with A the autocorrelation of F. Y lives in
[0, b^(L+log_b r+1−μ)), so A(Y) feels only the window positions below L + log_b r + 1. By Cauchy–Schwarz the average
is bounded by the energy of F̂ in frequency intervals of length b^κ. That energy is small exactly when S has many
positions below L + log_b r. So the model works with ρ ≥ x + C and gives a saving per flat digit.

**Where my attempt stops.** The real joint law of (X, Y, Z) is far from the model (Y is supported on
[0, b^(w−κ))), and it cannot be equidistributed on b^(3w) cells by b^L values once w > L/3. I could control the
diagonal classes (h₁ = h₃, h₂ = h₄) with ℓ² and sup norms. Those terms are b^(t−w)·∏_(flat among the top t window
digits) F² ≤ b^(−(1−o(1))|S∩W|), so the "thin S / nested sub-window" worry is answered for this class by the factor
b^(t−w) from the s-average. The classes with non-zero quadratic coefficient a = h₁ − h₂ − h₃ + h₄ are different:
- The Weyl saving b^(−(L−ρ−κ)/2) is weaker than the ℓ¹ mass (ℓ¹)⁴ ≈ b^(2w) when w ≳ L/5.
- Cauchy–Schwarz in a gives max|F̂|²·b^(w/2), which needs |S ∩ W| ≳ w/2.

So route 1 as I can carry it gives nothing for S in the band.

**The exact open lemma (route 1's first lemma).** For b prime, L ≍ b, μ = L − σ, λ = L + ρ + 1 + κ with
ρ, σ, κ ≤ L/2, and F a unimodular digit product on the window W = [μ, λ):

  |E_(r<b^ρ, |s|<b^σ, n∈I) F(X) conj F(X+Y) conj F(X+Z) F(X+Y+Z+2rs)| ≤ b^(O(1))·max_(J interval, |J|=b^κ) Σ_(h∈J)|F̂(h)|² + b^(−cL).

If this holds uniformly in b, then Lemma Q₂ follows by (V1)–(V3) and pigeonhole on S (my judgement). If it fails for
some window word, route 1 is dead for the band.

## 6. What changes for cubes

- **Theorem A has no analogue in the cube's middle (proved here as arithmetic).** It needs (n + 1)³ − n³ = 3n² + 3n + 1
  < b^p, so p ≥ 2L + 1. Every middle cube position L + i (i < L) lies below that. Top-side control then needs short
  cells and Weyl sums. In a cell of length H, 3n₀t² must stay below position L + i, so H < b^(i/2). The varying top
  digits [L + i, 2L + log_b H) have ℓ¹ ≈ b^((L−i+log H)/2), and H must pay for it. This forces i > 2L/3, i.e. only
  positions above 5L/3 (my judgement, sketch).
- **Theorem B carries over with half the exponent (my judgement, sketch, not proved).** n³ mod b^P is affine in s
  when 2k ≥ P, with step 3r². The r-average is now over a quadratic in r. The classes r ≡ 0 mod b^j make the step
  vanish on 2j digits; they have density b^(−j). Balancing gives a saving of about b^(−|S|/4) for P < 4L/3.
- **Further differences.**
  - In H1 the free factors sit on the digits of both n² and n³. This only adds affine steps 2r and 3r², i.e. two
    progressions.
  - Route 1 breaks for cubes already at (V3): the defect is 6rs′n + const, not constant (Q-LITERATURE P5b, read and
    re-derived).
- **Result for cubes.** Even one-sidedly, the cube band [4L/3, 5L/3] is reached by none of these tools. The squares
  band is reached one-sidedly in full by A.

## 7. Computation (verified by computation)

**Code.** `EX/q3/sq_adv.c` computes, by exact coordinate ascent, max |E_n ∏ g_j(d_j(n²))| over n ∈ [b^(L−1), b^L).
- The flat factors are g_j = e(d²/b) on S.
- The free factors are unimodular, at the positions of a mode: all non-S positions (mode 1), positions ≥ L + 1
  (mode 2), or positions ≤ L (mode 3).
- Restart 0 starts from the trivial point; 5 restarts are random.
- The noise control is the same optimisation on i.i.d. uniform digits of the same shape.
- Validation: the final value is recomputed from the factors by brute force ("best" = "incr" in every line). The
  no-free-factor value matches a Python brute force (`check_mode0.py`): 0.418000 at b = 5, L = 3; 0.375141 at b = 7,
  L = 4.

**Commands** (on the M4, `~/claude/exq-q3/`): `nice -n 19 ./run.sh b L data 6`, with S = {L + ⌊L/2⌋ − 1, …} of size 1,
2, 3. Outputs: `EX/q3/out_b{7,11,13}_{sq,noise}.txt`. Each base took under 2 minutes.

**Verdict rule** (fixed before the b = 11, 13 runs): resonance if the squares optimum is ≥ 1.5 × max(model, noise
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

**Reading.** No resonance by the rule: the largest ratio of squares optimum to noise optimum is 1.07 (b = 7, |S| = 3,
both sides free), and it does not grow with b.
- The random restarts end at the overfitting floor (≈ 0.03 at b = 7) below the trivial point. The best values all
  come from ascent started at the trivial point.
- The bases are tiny (L/b far above 1/5) and |S| ≤ 3. This tests only for gross resonance, not the regime.
- A run at b = 17, 19 was planned and not started: the corrected M4 count read 5 when I looked.

## 8. Rules

- **Not followed.** The first M4 runs (b = 7, 11, 13) used the count command from my prompt, which always printed 0
  (the coordinator's correction arrived later). So I do not know whether five or more niced jobs were running then.
  With the corrected command the count was 5, and I started nothing more.
- **Mistaken run.** One malformed loop (zsh word splitting) ran briefly with wrong arguments. Its four output files
  were deleted on both machines.
- **Final state.** Nothing of mine runs on ivory or on the M4 (`ps` checked at 15:12 UTC). Nothing was written under
  /tmp.
- **Report sources.** Q-LITERATURE.md was read only after the coordinator lifted the restriction. The cubes report was
  not read, and no subagents were started.
