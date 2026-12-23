# Referee report on EX/Q-SQUARES.md (assignment Q3)

Written 2026-12-23 15:28 UTC by a referee agent of this program, alone. Folder `EX/q3-ref/`. Report under review:
`EX/Q-SQUARES.md` as of 15:14 UTC, with `EX/q3/`. I changed nothing in either.
Labels: **proved here**, **verified by computation**, **read**, **a source's claim (unchecked)**, **my judgement**.

## Summary of verdicts

| Item | Verdict |
|---|---|
| 1. Statement, reduction R0, flat means R1 | Proved as stated. R1 extends to odd prime powers (b^(−1/2)); 2^e gives √(2/b). |
| 2. Theorem A, Corollary A′ | Proved as stated, for n in [b^(L−1), b^L). Coverage of A_b needs a repair (the interval I_b). |
| 3. Theorem B, B1, B2 | Proved as stated. The same repair is needed for A_b. |
| 4. e^(−Kb) once \|S\| ≥ (2K+o(1))b/ln b | Arithmetic correct. b₀ is at least about e^(10K) (route A) or e^(20K/(1−3x)) (route B). |
| 5. §§4–5 | V2, V3 proved; V1 proved, with its o(1) needing L − ρ − κ → ∞; V4 proved for the stated scheme. Open lemma: gap in its statement (diagonal terms missing), and the claimed implication does not cover the upper band. |
| 6. §6 cubes | Arithmetic correct. Three judgements are worded as facts. |
| 7. Computation | Reproduced exactly (6 digits) by my own program, once S is read from `run.sh`. The report's description of S is wrong for \|S\| = 1 and 3. |
| 8. Explicit small-base tests | Theorem A holds in 10 non-trivial configurations. Theorem B's final bound is above the trivial bound at every computable size. Its Steps 2, 4, 5 hold in 9 configurations. |

## 1. The statement and the reductions

**Lemma Q₂ as chosen (read, §1).** S of ≥ τL positions in [L + εL, 2L − εL); units c_i; |f_j| ≤ 1 elsewhere; n over
I = [b^(L−1), b^L) or a progression in I. It is a faithful squares analogue of Lemma Q, and it is exactly enough
stated to be attacked.

**R0 (proved here, agrees).** Fix all values but one value z = f_j(d). The sum is then α + βz, because each n contributes
f_j(d) at most once. |α + βz| is convex in z, so its maximum on the closed disc is on the circle. Replace values one
at a time; the modulus never decreases. So a bound for unimodular factors implies the bound for bounded factors.
Remark: the proofs of A and B only use |g_j| ≤ 1, so R0 is not even needed for them.

**R1 (proved here, extended; verified by computation).** For p odd, e ≥ 1 and p ∤ c, |Σ_(d mod p^e) e(cd²/p^e)| = p^(e/2).
So the mean is exactly b^(−1/2) for every odd prime power, not only for primes. For b = 2^e, e ≥ 2 and c odd, the
modulus is √(2b), so the mean is exactly √(2/b). For b ≡ 2 mod 4 the sum is 0.
Computation: the means over all units c, times √b, are 1.000000 for b = 9, 25, 27, 49; 1.414214 for b = 4, 8, …, 64;
and 0 for b = 6, 10. (Command in my session log: a ten-line `python3 -I -c` loop.)
Theorem A's side conditions γ ≥ b^(−1/2) and bγ > 1 hold in all admissible cases. In the 2^e case the saving
(2/b)^(|S|/2) changes only the o(1) in §4 below.

**R2 (proved here).** N^(−5K/ln b) = e^(−5KL) and 0 ≤ L − b/5 < 1. So e^(−Kb) = N^(−5K/ln b)·e^(O(K)). Correct.

## 2. Theorem A and Corollary A′

I re-derived every step.

- **Step 1 (proved here, agrees).** Let n_t = n₀ + q₀t, t < T − 1. Then n_(t+1) ≤ b^L − 1, so the step
  2q₀n_t + q₀² ≤ 2q₀b^L − 2q₀ − q₀² < 2q₀b^L ≤ B. Hence ⌊n²/b^p⌋ moves by 0 or 1.
  - Exactly which p: every p with b^p ≥ 2q₀b^L suffices. For q₀ = 1 that is p ≥ L + 1. It holds on the whole range
    n < b^L.
  - The condition is close to necessary: for p ≤ L + k₀ − 1 on classes mod q₀b^(k₀), the step exceeds 2B near the top.
  - On I_b, where n < b^(L−1/3), b^p ≥ 2q₀b^(L−1/3) already suffices.
- **Step 2 (proved here, agrees).** For interior m, the run is {t : y_m ≤ t < y_(m+1)}. Its size is
  ⌈y_(m+1)⌉ − ⌈y_m⌉ = ω(m) + ψ(m+1) − ψ(m), so |w − ω| < 1. For t < 0 one has n_t < √(mB), so the formula counts no
  t outside [0, T). End values have w ≤ ⌊ω⌋ + 1.
- **Step 3 (proved here, agrees).** ω(m) = B/(q₀(√((m+1)B) + √(mB))). For m ≥ m₀ we have mB > n₀² − B ≥ (1 − 1/b)n₀².
  So ω ≤ B/(2q₀√(2/3)·n₀) ≤ B/(q₀n₀) ≤ b^(p−L+1)/q₀. The bound is a factor ≈ 2 generous (computed max ω/ω* = 0.50,
  below).
- **Step 4 (proved here, agrees).** This is Abel's inequality for decreasing nonnegative weights. Each partial sum
  from m₀ + 1 to X is a difference of two sums Σ_(m<Y), with Y ≤ m_(T−1) < b^D.
- **Step 5 (proved here, agrees).** Split [0, Y) by the first digit where m and Y differ. The block with digits
  above j equal to those of Y and digit j < y_j has modulus ≤ y_j·b^j·∏_(i<j)μ_(p+i). This uses only |g| ≤ 1.
- **Step 6 (proved here, agrees).** Π_j ≤ b^jγ^(max(0, |S|−(D−j))) ≤ b^Dγ^|S|(bγ)^(−(D−j)), because γ ≤ 1. Then the
  geometric sum is ≤ 1/(bγ − 1) ≤ 1/(√b − 1).
- **Step 7 (proved here, agrees).** m_(T−1) − m₀ ≤ q₀(T−1)(n_(T−1) + n₀)/B + 1 ≤ 2q₀(T−1)b^(L−p) + 1.
- **Step 8 (proved here, agrees).** q₀T ≥ |I| − q₀ ≥ (2/3 − 1/6)b^L = b^L/2. The four terms come out exactly as
  stated: 4b(√b+1)γ^|S|, 2q₀b^(L−p), 4b^(p+1−2L) and 6q₀b^(−L).

**Theorem A: proved as stated** (n over a progression in [b^(L−1), b^L), all hypotheses as written). L ≥ 4 is needed
for the hypothesis on p to be satisfiable; for L = 3 the theorem is vacuous.

**Corollary A′ (proved here, agrees).** Take classes mod q₀b^(k₀) (CRT). Theorem A's hypotheses with q₀b^(k₀) follow
from 2q₀b^(L+k₀) ≤ b^p ≤ b^(2L−3), which also gives q₀b^(k₀) ≤ b^(L−3)/2 ≤ b^L/6. The average over 𝒩 is a convex
combination of the class averages. Proved as stated.

**"For Lemma Q₂" paragraph (proved here, agrees).**
- With κ = ⌈(Kb + ln 8q₀)/ln b⌉ + 1 we get 2q₀b^(−κ) ≤ e^(−Kb)/(4b).
- 2·ln(4b(√b+1)) ≤ 3 ln b + 6, so |S| ≥ (2Kb + 3 ln b + 6)/ln b makes the first term ≤ e^(−Kb).
- The remaining terms are o(e^(−Kb)) for large b (see §4 below for how large).
- The restriction S ⊂ [L+κ, 2L−3) is harmless but unnecessary; [L+κ, 2L) is allowed.

**Gap in the coverage of A_b (repair given; proved here).** §1 says A_b "is covered" because it is a union of classes
mod b − 1. But A_b ⊂ I_b, and I_b is not [b^(L−1), b^L).
- By `EX/CONDITIONAL.md` §0 (read), I_b is where the digit lengths of n² and n³ sum to b.
- With b = 5L − r, my derivation from that definition: I_b = [b^(L−1/2), b^(L−1/3)) for r = 1,
  [b^(L−2/3), b^(L−1/2)) for r = 2, and [b^(L−1), b^(L−2/3)) for r = 3.
- So |I_b| is about b^(L−1/3) to b^(L−1/2), and for r = 2, 3 the square has only 2L − 1 digits. Theorems A and B as
  stated do not apply to A_b.
- Repair (proved here, by the same proofs). Let J = [X₀, X₁) ⊂ [b^(L−1), b^L), 𝒩 = {n ∈ J : n ≡ a mod q₀}, and
  q₀ ≤ |J|/2. Every step goes through with |J| in place of |I|; Step 3 still uses only X₀ ≥ b^(L−1). Theorem A
  becomes

    |E| ≤ (b^L/|J|)·(4b(√b+1)γ^|S| + 4b^(p+1−2L)) + 2q₀b^(L−p) + 6q₀/|J|.

- B1 becomes, with q₀b^k ≤ |J|/2,

    |E| ≤ 6b(P−k+1)γ^|S| + (b^L/|J|)·2q₀(1 + P ln b)·b^((P+k)/2−L).

- For J = I_b and b ≥ 64, b^L/|I_b| ≤ 2b^(2/3). Positions of n² that do not exist carry the digit 0, so their factor
  is a constant. A_b is then the union of the classes mod q₀ = b − 1 inside I_b (gcd(b−1, b) = 1), and Theorem A
  needs p ≥ L + 2.
- All asymptotic conclusions are unchanged.

## 3. Theorem B and its corollaries

- **Step 1 (proved here, agrees).** n² = r² + b^k(2rs + b^k s²), and Q = b^(P−k) divides b^k exactly when P ≤ 2k.
  So digits [k, P) are those of (⌊r²/b^k⌋ + 2rs) mod Q. The digits below k form a constant of modulus ≤ 1 for each r.
- **Step 2 (proved here, agrees).** gcd(q₀, b) = 1, so for each r the admissible s form one class mod q₀ inside a
  half-open interval of length |I|/b^k. That is at most ⌈|I|/(q₀b^k)⌉ terms. The geometric bound is
  |Σ_(t<M) e(xt)| ≤ 1/(2‖x‖).
- **Step 3 (proved here, agrees).** Let g = gcd(2h, Q). Then 2hq₀/g is a unit mod Q_h = Q/g, and Q_h | b^k. So r
  covers each class mod Q_h exactly b^k/Q_h times. Also Σ_(c mod Q_h) min(M′, 1/(2‖c/Q_h‖)) ≤ M′ + Q_h(1 + ln Q).
- **Step 4 (proved here, agrees).**
  - gcd(2h, Q) ≤ 2p^t, which covers p = 2, and p^t < b^(v+1). So 1/Q_h < 2b^(v+1)/Q, including h = 0 and h = Q/2.
  - The identity Σ_(b^v|h)|Ĝ(h)| = ∏_(j∈[P−v,P)) μ_j·ℓ¹(Ĝ_low) is exact: e(−b^v h′y/Q) sees only the low P−k−v
    digits of y, and summing over the top v digits gives their sums.
  - Grouping h by v(h) and bounding each group by the full sum over b^v | h is an upper bound.
- **Step 5 (proved here, agrees).**
  - Ĝ(h) = ∏_i ĝ_i(h/b^(m−i)) follows from e(−hy/b^m) = ∏_i e(−y_i h/b^(m−i)).
  - Sum over the digits of h from the top down. The top digit of h enters only the factor i = 0, at the argument
    (h_(m−1) + θ)/b, so it contributes ≤ Λ(g_0). Iterate.
  - Λ ≤ √b by Cauchy–Schwarz and Parseval applied to φ(d)e(−dθ/b). Λ(1) ≤ 3 + ln b. Note Λ = √b exactly for a
    quadratic phase (θ = 0), so the flat factors gain nothing in Λ.
- **Theorem B: proved as stated.**
- **B1 (proved here, agrees).**
  - The v-term is b^(−u/2)γ^|S∩[k+u,P)|, and b^(−u/2) ≤ γ^u ≤ γ^|S∩[k,k+u)| because γ ≥ b^(−1/2).
  - With q₀T ≥ b^L/2 and q₀b^k ≤ b^L/3: (|I| + q₀b^k)/(q₀T) ≤ 8/3, and 2b·8/3 ≤ 6b.
  - The second term is 2q₀(1 + (P−k)ln b)·b^((P+k)/2−L).
  - Range: with k = ⌈P/2⌉ the error is b^(3P/4−L+1/2)·poly. So the B1 statement "S ⊂ [P/2, P), P ≤ 4L/3 − o(L)" is
    correct, and it reaches S ⊂ [L+εL, 4L/3 − o(L)).
- **B2 (proved here, agrees).**
  - Second term with Λ(1) ≤ 3 + ln b off J: correct.
  - In the example, J = ([k, F) ∪ S), so |J| ≤ F − k + |S|. Writing 2(P−F)·log_b(3 + ln b) in place of
    2(P−F−|S|)·log_b(3 + ln b) only weakens the sufficient condition.
  - With P = (2−ε)L and k = ⌈P/2⌉ the range claimed is right. S may lie anywhere in [(1−ε/2)L, (2−ε)L); a flat position
    inside [k, F) is simply counted in J. The free factors live on [0, F) \ S with F ≤ (1+ε/2)L − |S| − o(L).
  - Every position ≥ P, and every position of [F, P) \ S, must carry the factor 1. This is correctly stated.

## 4. The consequence "e^(−Kb) once |S| ≥ (2K + o(1))b/ln b"

**Arithmetic (proved here, agrees).** 4b(√b+1)b^(−|S|/2) ≤ e^(−Kb) iff |S| ≥ 2Kb/ln b + 3 + O(1/ln b). With γ = √(2/b)
(b = 2^e) the threshold is 2Kb/(ln b − ln 2): still (2K+o(1))b/ln b. This is far below τL ≍ b.

**What b₀ depends on (proved here; the report does not say it).** b₀ depends on K, on q₀ only through ln q₀ ≤ ln b, and
on the route. Its size:
- **Route A** (S ⊂ [L+κ, 2L), κ ≈ Kb/ln b). The term 4b^(p+1−2L) = 4b^(κ+1−L) is ≤ e^(−Kb) only if
  (L − κ − 1)·ln b ≥ Kb. With L ≈ b/5 and κ·ln b ≈ Kb that is ln b ≥ 10K + O((ln b)/b). The term 6q₀b^(−L) needs
  ln b ≥ 5K. So **b₀ ≥ e^((10+o(1))K)**, about 10¹¹ for K = 2.53.
- **Route B1** (S reaching up to position (1+x)L). The error b^(3P/4−L) ≤ e^(−Kb) needs ln b ≥ 20K/(1 − 3x), i.e.
  **b₀ ≥ e^(20K/(1−3x))**. For S in the band (x ≥ ε) that is at least about 10²² for K = 2.53.

None of this is an error in the report: it claims only "b ≥ b₀". But the o(1) hides a threshold exponential in K, and
it should say so.

## 5. §§4–5: the two-sided problem and route 1

**§4.**
- The bullet "(proved here as arithmetic)" proves the hypotheses under which A′ and B work. It does not prove that
  they are necessary.
  - Precisely: the 0/1 property on classes mod q₀b^(k₀) holds for p ≥ L + k₀ + log_b(2q₀) and fails for
    p ≤ L + k₀ − 1 near the top.
  - The extra κ comes from the rounding error, not from monotonicity. The wording "holds only above position L + k₀ + κ"
    merges the two.
- "ℓ¹ bounds cannot help": the fact is that a quadratic phase has ℓ¹ = √b (Gauss sums, proved). The conclusion is a
  judgement, under a bullet labelled as proved.
- The band estimate is correctly labelled as a judgement.
- **The DEAD-ENDS paragraph words a judgement as a fact.** "Combining them needs a factor-free band of about 2L/3
  positions … because any digit varying inside a cell costs √b". The report itself (§4, "my judgement: the required
  bound is sketched, not proved") says this is not proved. Repair: "our combinations of A and B need …".

**(V1) top truncation (proved here, with one correction to the o(1)).**
- (n+r)² − n² ≤ 2b^(L+ρ) + b^(2ρ) ≤ b^(L+ρ+1) for b ≥ 3 and ρ ≤ L.
- A carry into position λ requires digits [L+ρ+1, λ) of n² to be all b − 1.
- The count of bad n is ≤ (b^(2L−λ) + 1)(b^(ρ+2)/2 + 1). Hence the fraction is ≤ b^(1−κ)/2 + O(b^(ρ+2−L)).
- The extra term is o(b^(1−κ)) only when L − ρ − κ → ∞. In the open lemma's range (ρ, κ ≤ L/2) that can fail, for
  example at ρ = κ = L/2. It is harmless in the application, where κ = O(b/log b).
- The b^(1−κ) bound itself is generous by a factor ≈ b; the true density is about b^(−κ).

**(V2) bottom cancellation (proved here, agrees).** (n + sb^μ)² ≡ n² and (n + r + sb^μ)² ≡ (n + r)² mod b^μ, so the
factors below μ cancel in pairs. The condition μ + σ ≤ L is the condition for van der Corput's inequality at step b^μ
with b^σ shifts to lose only a factor 2.

**(V3) exact box identity (proved here, agrees).**
- ⌊(n + sb^μ)²/b^μ⌋ = X + 2sn + s²b^μ, because the added term is a multiple of b^μ.
- ⌊(n + r + sb^μ)²/b^μ⌋ = ⌊(n+r)²/b^μ⌋ + 2s(n+r) + s²b^μ = X + Y + Z + 2rs.
- So the window values are exactly X, X+Y, X+Z, X+Y+Z+2rs.
- |F̂(h)| ≤ ∏_(S∩W) F(g_j): from the factorisation in §3, Step 5.
- F(e(cd²/b)) ≤ (3+ln b)/√b: expand e(βd) on [0, b) in characters mod b (ℓ¹ ≤ Λ(1) ≤ 3 + ln b), then use Gauss sums.

**(V4) (proved here for the stated scheme, agrees).** With n = c + b^a m, shifts rb^a and sb^(a+μ′), and
m + sb^(μ′) < b^(L−a):
- the bottom of the window is a + μ′ ≤ L − σ, and its top is L + a + ρ + 1 + κ;
- so the window contains [L − σ, L + ρ];
- to contain L + x it needs length ≥ x + 1.

This is proved for this two-shift scheme only. "Cannot be moved up" for other differencing schemes is a judgement.

**The paragraph "Where my attempt stops" contains unlabelled claims with no written proof.** These are: the bound for
the diagonal classes (b^(t−w)·∏F²), the Weyl saving b^(−(L−ρ−κ)/2), and "Cauchy–Schwarz in a gives max|F̂|²·b^(w/2)".
Rule 8 requires them to be labelled as judgements or written out. I did not check them.

**The open lemma: stated almost exactly enough, with two defects.**

- **(a) The diagonal terms are missing (gap in the statement; my judgement, supported by computation).**
  - The average includes r = 0 (weight b^(−ρ)) and s = 0 (weight ≈ b^(−σ)/2). On those slices every term equals 1
    exactly, since Y = 0 or Z = 0 makes the product |F|⁴ = 1. So the left side is b^(−ρ) + (≈b^(−σ)/2) + (rest).
  - For a product of quadratic phases at all window positions, max_J Σ_J|F̂|² ≤ 2((3+ln b)²/b)^(w−κ) (proved here):
    split a cyclic J into ≤ 2 aligned blocks, apply Parseval over the low κ digits of h, and bound the other w − κ
    factors by their sup.
  - Take ρ = 1 and σ growing. The right side is then b^(O(1)−(1−o(1))(σ+2)) + b^(−cL). The lemma would force the rest
    to cancel the diagonal almost exactly.
  - Probe at b = 5, 7, L = 5, ρ = κ = 1, σ ∈ {1, 2} (`EX/q3-ref/openlemma.py`, output `EX/q3-ref/out_openlemma.txt`):

    | b, σ | r = 0 part | s = 0 part | rest | max_J Σ\|F̂\|² |
    |---|---|---|---|---|
    | 5, 1 | 0.2000 | 0.0889 | 0.0099 | 0.118 |
    | 5, 2 | 0.2000 | 0.0163 | 0.0021 | 0.057 |
    | 7, 1 | 0.1429 | 0.0659 | 0.0012 | 0.053 |

    The rest does not cancel the diagonal. Tiny sizes cannot refute an inequality with an unspecified b^(O(1)). I record
    this as: the lemma is false as written unless the off-diagonal terms cancel the diagonal, which nothing suggests.
  - Repair: average over 1 ≤ r < b^ρ and 1 ≤ |s| < b^σ, or add b^(−ρ) + b^(−σ) to the right side. Either is harmless
    for the application, which takes ρ, σ ≫ Kb/ln b.
  - Also to fix: the quantifiers (∃ absolute C, c > 0 for all primes b, all L ≍ b and all ρ, σ, κ in range, for all
    unimodular digit products F); the normalisation F̂(h) = b^(−w)Σ_y F(y)e(−hy/b^w); and that J is a cyclic interval
    of ℤ/b^w.
- **(b) "If this holds, Lemma Q₂ follows" is labelled a judgement, correctly. As stated it does not cover the band.**
  - The saving on the right side comes only from flat positions in the lower part [μ, λ − κ) = [L − σ, L + ρ + 1) of
    the window (proved here, by the Parseval computation above).
  - With ρ ≤ L/2 that part ends at 1.5L + 1. An S of τL positions inside [1.5L + 2, 2L − εL) (possible when
    τ < 1/2 − ε) gets no saving.
  - Repair: state the lemma for ρ up to L − ω(b/ln b) (λ may exceed 2L; those digits are 0), or for the class-restricted
    windows of V4. The latter is a different lemma.
  - With either repair the remaining steps (two van der Corput steps, V1's error b^(1−κ), pigeonhole) are standard. But
    they are not written; it remains a judgement.

## 6. §6: what changes for cubes

- **Proved arithmetic (agrees).**
  - (n+1)³ − n³ = 3n² + 3n + 1, so a 0/1 step for ⌊n³/b^p⌋ along unit steps needs b^p > 3n²: p ≥ 2L + 1 on
    [b^(L−1), b^L), or p ≥ 2L on I_b for b > 27.
  - n³ mod b^P = r³ + 3r²s·b^k when 2k ≥ P: affine in s with step 3r².
  - The four-fold cube defect is 3s((n+r)² − n²) + 3rs²b^μ = 6rsn + const(r, s). I re-derived it; it agrees.
- **Judgements worded as facts.** The report labels the first bullet "proved here as arithmetic", but three of its
  sentences are judgements:
  - "Theorem A has no analogue in the cube's middle": only the specific monotone trick is excluded.
  - "Route 1 breaks for cubes already at (V3)": an n-dependent defect is proved; that the route breaks is not. A
    further differencing might absorb it.
  - "Result for cubes. Even one-sidedly, the cube band [4L/3, 5L/3] is reached by none of these tools": it rests on two
    sketches the report itself labels unproved.
- Correctly labelled as judgement or sketch: the cell/Weyl sketch (only positions above 5L/3), the B-for-cubes sketch
  (b^(−|S|/4)), and "two progressions".
- "The squares band is reached one-sidedly in full by A" is correct: proved, via the "For Lemma Q₂" paragraph.

## 7. The computations

**My program (verified by computation).**
- `EX/q3-ref/adv.c`, written before I read `EX/q3/`. It is exact coordinate ascent: given the others, the optimal
  g_j(d) is conj(C_j(d))/|C_j(d)|. The trivial start is followed by 3 random restarts, and the final value is
  recomputed from the factors.
- Validation of the no-free-factor value against an independent Python brute force: 0.375141 (b = 7, L = 4, position 5),
  0.149270 (|S| = 2), 0.468040 (b = 5, L = 3, position 3). Each agrees to 6 digits.
- Commands, on ivory: `nice -n 19 ionice -c3 bash -c 'ulimit -v 1500000; timeout 60 ./adv 7 6 s mode 3 7 noise [s0]'`.
  Each process ran in ≤ 3 s; the load was < 2.5. Outputs: `EX/q3-ref/out_b7_sq.txt`, `out_b7_sq_S9.txt`,
  `out_b7_noise.txt`.

**Comparison with §7's table (b = 7, L = 6), squares data:**

| \|S\|, S | no free factor | both sides | top only | bottom only | report (both/top/bottom) |
|---|---|---|---|---|---|
| 1, {8} | .377833 | .378378 | .377835 | .378376 | — |
| 1, {9} | .376026 | .376422 | .376095 | .376352 | .3764 / .3761 / .3764 |
| 2, {8,9} | .142008 | .142811 | .142039 | .142776 | .1428 / .1420 / .1428 |

My noise control (independent realisation): |S| = 1 gives .3789 / .3786 / .3788; |S| = 2 gives .1469 / .1460 / .1466.
The report has .3785 / .3782 / .3784 and .1446 / .1437 / .1442: the same level.

**Findings.**
- With the correct S, the report's numbers are reproduced to all six printed digits (`EX/q3/out_b7_sq.txt`). The noise
  rows agree in level.
- **The report misdescribes S.** §7 says S = {L + ⌊L/2⌋ − 1, …}. `EX/q3/run.sh` (read) uses c = L + ⌊L/2⌋ with
  S = {c} for |S| = 1, {c−1, c} for |S| = 2, and {c−1, c, c+1} for |S| = 3. With the report's description, the
  |S| = 1 row would be the {8} row above, which is not in the table.
- The two mode-0 validation values quoted in §7 use the position L + ⌊L/2⌋ at b = 5, L = 3 (0.418000, my position 4),
  but L + ⌊L/2⌋ − 1 at b = 7, L = 4 (0.375141). Harmless, but inconsistent.
- "54 configurations" counts the 27 noise runs as configurations.
- "Equals the model within the noise control" is loose. At b = 7, |S| = 3 the squares optimum is 1.07 × the noise
  optimum. The report's own rule (1.5×) is met, so its verdict "no resonance at this level" stands.
- I did not rerun b = 11, 13 or |S| = 3.

## 8. Theorems A and B as explicit inequalities at small bases

**Theorem A and A′ (verified by computation).**
- Program: `EX/q3-ref/thmA.c`. For each configuration it computes:
  - the adversarial optimum of |E| over the free factors (a lower bound for the sup, so exceeding the right side
    would refute);
  - the theorem's right side, with all hypotheses checked;
  - for k₀ = 0, Steps 1–3 (every m hit, max|w − ω| over interior m, max ω/ω*) and Step 5's ratio
    |Σ_(m<Y)Φ| / ((b−1)ΣΠ_j) at sampled Y.
- Output: `EX/q3-ref/out_thmA.txt`. The configurations were chosen so that the right side is below 1; at small b only
  p near L + 1 and |S| near 2L − p allow that.

| b, L, q₀, p, k₀, \|S\|, free | best \|E\| | RHS | Steps 2/3/5 |
|---|---|---|---|
| 3,10,1,11,0,9,none | .0118 | .901 | .992 / .500 / .458 |
| 3,12,1,13,0,10,{23} | .0050 | .802 | .997 / .500 / .661 |
| 3,12,1,13,0,9,{22,23} | .0070 | .900 | .997 / .500 / .850 |
| 3,12,1,14,0,7,{21,22,23} | .0212 | .923 | .993 / .500 / .946 |
| 3,12,1,14,0,8,{14,23} | .0146 | .627 | .993 / .500 / .659 |
| 3,12,1,15,0,7,{22,23} | .0204 | .776 | .983 / .500 / .857 |
| 3,12,1,15,1,8,{0,23} (A′) | .0146 | .628 | — |
| 3,12,1,16,2,8,{0,1} (A′) | .0178 | .629 | — |
| 3,12,2 (a=1),15,0,8,{23} | .0145 | .554 | .986 / .500 / .677 |
| 5,8,1,9,0,6,{15} | .0078 | .918 | .995 / .500 / .697 |
| 7,7,1,8,0,6,none | .0035 | .584 | .998 / .500 / .287 |

Every inequality holds. Every intermediate claim holds: every m in [m₀, m_(T−1)] is hit, |w − ω| < 1, ω ≤ ω*, and
Step 5's ratio is ≤ 1 (largest 0.946). The theorem is far from sharp at these sizes: the left side is near
b^(−|S|/2), and the right side is dominated by 2q₀b^(L−p) and the constant 4b(√b+1).

**Theorem B (verified by computation).**
- Program: `EX/q3-ref/testB.py`, output `EX/q3-ref/out_testB.txt`. Nine configurations: b ∈ {3, 4, 5, 7},
  q₀ ∈ {1, 2, 3, b−1}, P ≤ 2k, k ≤ L − 1. Free factors are random and then improved by coordinate ascent.
- What it checks:
  - the exact left side against the Step 2 bound Σ_h|Ĝ(h)|Σ_r min(M′, 1/(2‖2hq₀r/Q‖));
  - the Step 4 identity, for every v;
  - Step 5's ℓ¹(Ĝ_low) ≤ ∏Λ, with Λ on a 400-point θ grid. The grid can only underestimate Λ, so this tests a
    stronger inequality;
  - Theorem B's full right side.
- All hold. The Step 4 identity holds to ≤ 5·10⁻¹⁵.
- **Theorem B's final bound is above the trivial bound T in every configuration.** It cannot be refuted, or tested
  non-trivially, by exhaustive computation at bases where the sums are computable. At b = 3 a non-trivial instance
  needs L ≳ 20. The steps were tested instead.

**Which inequalities, and in which range they are claimed.**
- Theorem A and A′ are claimed for all b ≥ 3, L ≥ 3 (non-vacuous from L ≥ 4), q₀ ≤ b^L/6, and
  2q₀b^(L+k₀) ≤ b^p ≤ b^(2L−3). I tested 11 instances inside that range.
- Theorem B is claimed for all prime powers b ≥ 3, with P/2 ≤ k ≤ L − 1, k < P ≤ 2L, and gcd(q₀, b) = 1. I tested its
  Steps 2, 4 and 5 in 9 instances inside that range; the final inequality only trivially.

## What stands as proved after this reading

Notation: b ≥ 3; n runs over 𝒩 = {n ∈ J : n ≡ a mod q₀}, J = [X₀, X₁) ⊂ [b^(L−1), b^L), q₀ ≤ |J|/2; γ ≥ b^(−1/2) bounds
the mean moduli on S. For b odd prime power or 2^e, the quadratic phases e(cd²/b), c a unit, have γ = b^(−1/2),
resp. √(2/b).

- **(A)** Let k₀ ≥ 0 and 2q₀b^(L+k₀) ≤ b^p ≤ b^(2L−3). Take arbitrary |g_j| ≤ 1 at positions < k₀ and ≥ p, factor 1 on
  [k₀, p), and S ⊂ [p, 2L). Then

    |E| ≤ (b^L/|J|)(4b(√b+1)γ^|S| + 4b^(p+1−2L)) + 2q₀b^(L+k₀−p) + 6q₀b^(k₀)/|J|.

  For J = [b^(L−1), b^L) this is exactly the report's statement. The general J is my repair, needed for A_b ⊂ I_b.
- **(B)** For prime powers b, gcd(q₀, b) = 1, P/2 ≤ k ≤ L − 1, P ≤ 2L, arbitrary |g_j| ≤ 1 at positions < P, nothing
  at positions ≥ P: Theorem B as stated, with |J| in place of |I|. Corollary B1 then reads

    |E| ≤ 6b(P−k+1)γ^|S| + (b^L/|J|)·2q₀(1 + P ln b)·b^((P+k)/2−L),  for q₀b^k ≤ |J|/2.

  B2 is as stated, with the same factor b^L/|J| on its second term.
- **Consequences.**
  - Lemma Q₂ holds with free factors on one side only. With free factors above: S ⊂ [L + κ, 2L), κ = O(b/log b). With
    free factors below: S ⊂ [L + εL, 4L/3 − δL) for B1, or the B2 range. The threshold is |S| ≥ (2K + o(1))b/ln b.
  - This holds for A_b as well (route A needs p ≥ L + 2).
  - b₀ ≥ e^((10+o(1))K) on route A and ≥ e^(20K/(1−3x)) on route B1, where x is the relative top of S.
- **Not proved:** Lemma Q₂ with free factors on both sides, and every statement about cubes.

## What I did not check

- The b = 11, 13 runs and the |S| = 3 rows of §7.
- The literature claims cited from `Q-LITERATURE.md` (P2–P5b). I re-derived only those parts that §5 uses, as noted.
- The unlabelled claims of "Where my attempt stops", and the idealised-model computation of §5.
- The open lemma beyond the two defects above. I neither proved nor refuted it in its repaired form.
- `EX/q3/check_lemmas.py` and `check_fourier.py`: not rerun. My tests cover the same steps independently.

## Rules

- No subagents. Nothing written outside `EX/q3-ref/` and this report. Nothing changed in `EX/Q-SQUARES.md` or `EX/q3/`.
- **The M4 was not used for computation.** The count read 5 both times (about 15:16 and 15:20 UTC), so I started nothing
  there. I created and then removed the empty directory `~/claude/exq-q3ref`.
- **All computation ran on ivory.** The prompt asks for anything beyond a few seconds to run on the M4. Every process I
  ran took at most about 3 s, run one at a time, niced, under ionice, ulimit and timeout. The total CPU was under one
  minute.
  - The first load reading was 2.54, so I started nothing then. Every later run started with the load below 2.5.
  - One compile of two small C files (`cc -O2`).
- **/tmp.** Nothing of mine was written under /tmp. The harness itself writes a cwd file under /tmp on every shell
  call; I cannot prevent that.
- **Final state.** `ps -o pid,ni,etimes,cmd -u $USER` on ivory at 15:28 UTC: no process of mine runs. Nothing of mine
  is on the M4.
