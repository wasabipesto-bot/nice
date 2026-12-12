# BLUEPRINT-T: the digit-sum theorem with a low base threshold (`digitsum-low`)

Written 2026-12-12 02:15–02:55 UTC by the blueprint runner of line T (PUSH24). The mathematics it changes is
`DAN12/C10U/PROOF.md` (cited "PROOF §x"); the Lean it builds on is `LEANC/weyl-top`, `LEANC/digitsum-crude`
(`DigitSumCore`, `DigitSumCrude`), `LEANC/digitsum-exact` (cited by declaration name; all names below were
`#check`ed on eventeo, Lean 4 v4.36.0, Mathlib rev fc4f59e5). Checks: `PUSH24/T/blueprintT_check.py`, output
`blueprintT_check_out.txt` (9 s; cited [tc §n]; evidence only). Scratch package:
`claude@eventeo:~/research/leanc/scratch-t/`, file `ScratchT/Defs.lean`: every definition and statement of §3
compiles (17 `sorry`, no error; log `logs/defs1.log`). What was tried: `NOTES.md`. Difficulty marks as in
`LEANC/BLUEPRINT.md`: ★ routine, ★★ needs care, ★★★ long or risky.

**Status of the mathematics.** §1.3–§1.6 and §2.2 are new proofs written by one author (me) in one sitting and
checked numerically, not by a second reader. By the rule of the plan they need an independent paper check (or
the Lean proof) before anything is claimed.

## 0. Verdict

**The kill criterion is not met: ln B₀ drops by a factor 2.5 to 9.6, depending on how much is built.** Three
stages, each ending in a theorem; the conclusion is that of Theorem C in every stage (same window
0 ≤ C ≤ 0.33√(ln w), same main term, error 25(C + 1)D/√w + 0.45·w^(−1/3)); what is traded is the size of D (so
the range of w starts later) and a free integer parameter k ≥ 2.

| stage | what is new | threshold condition on b | ln B₀ for d = 2, 3, 4 at k = 4 | limit k → ∞ |
|---|---|---|---|---|
| written (exact package) | | (ln b + 4)^(3g) ≤ b, g = 10, 46, 218 | 151.38, 946.23, 5650.73 | |
| written (crude package) | | b ≥ 2^(2g(2⌈log₂g⌉+3)) | 2^220, 2^1380, 2^8284 (ln: 152.5, 956.5, 5742.0) | |
| **S1** | parameters only (κ = 1 − 1/k), core unchanged | (ln b + 4)^(kg) ≤ b^(k−1), g = 10, 46, 218 | 54.18, 362.03, 2243.20 | 37.18, 255.75, 1610.29 |
| **S2** | + Theorem A′ (`WeylLow`), core unchanged | same with g′ = 8, 34, 134 | **40.48, 251.25, 1278.66** | 27.63, 176.69, 914.20 |
| **S3** | + dyadic arcs (small-frequency half of `Compare` redone) | same with g″ = 6, 24, 92 | **27.63, 163.96, 824.23** | 18.75, 114.62, 587.15 |

In base 2 the k = 4 rows are 2^78.2, 2^522.3, 2^3236.3 (S1); 2^58.4, 2^362.5, 2^1844.7 (S2);
2^39.9, 2^236.5, 2^1189.1 (S3) [tc §1]. Example: **b = 2^64 and squares** is covered by S1 with k = 8, by S2 with
k = 4, by S3 with k = 3 [tc §5]. Gains in ln B₀ against 151.38, 946.23, 5650.73: S1 2.8, 2.6, 2.5; S2 3.7, 3.8, 4.4;
S3 5.5, 5.8, 6.9 (k = 4), and up to 8.1, 8.3, 9.6 in the limit.

What each lever contributed (d = 2, limit k → ∞, in ln B₀): κ → 1: 151.4 → 37.2; Theorem A′ (g: 10 → 8):
→ 27.6; dyadic arcs (8 → 6): → 18.8. Levers found but not designed (§1.9) would give g = 5 or 4 for squares
(ln B₀ → 14.6 or 10.8). **The method itself stops near ln b ≈ 7.8 for squares and 14.5 for cubes** (§1.8): it
bounds Σ_h |F̂(h)|·|Z(h)| by absolute values, and that needs (L¹ norm of one digit's kernel)^(2d) < b.

## 1. The levers, with the mathematics

### 1.1 The one inequality that sets the threshold

In PROOF Prop. 7.5 ("small sums") the frequencies h with 1/T_{j+1} ≤ |Z(h)| < 1/T_j lie in the arc set
𝒜(w, Q_T, V_T), T = T_{j+1}, whose envelope mass is ≤ 2G^(p_T+s_T) (G = ln b + 4, p_T = ⌈log_b 2Q_T²⌉,
s_T = ⌈log_b(2V_T + 1)⌉, Q_T = 2^a b^a′ T^e, V_T = 2^(c+1) b^κ₀ T^f). So p_T + s_T ≤ c₀ + g·log_b T with
g = 2e + f, c₀ = 2a′ + κ₀ + 3, and

  Σ_{h in shell j} |Δ_θ(h)Z(h)| ≤ (1/T_j)·2b·G^c₀·T_{j+1}^κ,  **κ := g·ln G/ln b.**

The sum over j converges iff **κ < 1**. Nothing else in the proof needs b large: the comparison core needs
b ≥ 10, the local limit lemma b ≥ 64, and 2^(2a+c+4) ≤ b only saves digits (§1.7). The written proof takes
κ ≤ 1/3 (condition (K)). Hence two kinds of lever: **κ closer to 1** (§1.2), and **a smaller exponent g of T in
the mass of the large-value set** {h : |Z(h)| ≥ 1/T} (§1.3–§1.6).

### 1.2 Lever (a): κ = 1 − 1/k for an integer k ≥ 2

Assume **(K_k): G^(kg) ≤ b^(k−1)**. Levels: T_j := (b^m·2^j)^k (natural numbers; T₀ = b^(km)). For T = X^k and
n := max(0, p_T + s_T − c₀): b^n < T^g (the proof of `G_pow_le`, needs 2^(2a+c+4) ≤ b), so
((G^n)^k)^g = (G^(kg))^n ≤ b^((k−1)n) < T^(g(k−1)), i.e. (G^n)^k < T^(k−1) = (X^(k−1))^k, i.e. **G^n < X^(k−1)**.
Shell j: X = b^m 2^(j+1), and

  2b·G^(p_T+s_T)/T_j ≤ 2b·G^c₀·(b^m 2^(j+1))^(k−1)/(b^m 2^j)^k = 2^k·b·G^c₀/(b^m·2^j),

so Σ_j ≤ **E_small := 2^(k+1)·b·G^c₀/b^m**: natural powers and a finite geometric sum, as in the crude package
(which is the case k = 2 with G replaced by ⌊log₂b⌋ + 5). The price: T₀ = b^(km), so K₁ ≈ e·k·m and
K₂ ≈ f·k·m: D grows linearly in k (§2). The threshold of (K_k) is e^x with x the larger root of
x = (k/(k−1))·g·ln(x + 4); the function x − c·ln(x + 4) increases for x ≥ c − 4, so (K_k) holds for every b
above it. k = 3/2 is the written (K). Table: §0, [tc §1].

### 1.3 Lemma V′ (a sharper Vinogradov-type lemma; replaces PROOF Lemma 1.2 in the step d − 1 → d, d ≥ 3)

**Lemma V′.** Let β ∈ ℝ, H ≥ 1 an integer, 0 < η ≤ 1, 0 ≤ ε ≤ η/16, **ηH ≥ 2**. If at least ηH integers
h ∈ [1, H] satisfy ‖hβ‖ ≤ ε, then some integer 1 ≤ q ≤ 8/η has **‖qβ‖ ≤ 4ε/(ηH)**.

(Lemma 1.2 has ‖qβ‖ ≤ 8qε/(ηH) ≤ 64ε/(η²H) and needs H ≥ 64/η². The gain is the factor q ≤ 8/η and the range.)

*Proof.* Q₁ := ⌊8/η⌋ ≥ 8. Lemma 1.1 gives 1 ≤ q₀ ≤ Q₁ with ‖q₀β‖ ≤ 1/(Q₁ + 1) < η/8. Let z₀ be an integer
nearest to q₀β, g₀ := gcd(z₀, q₀) ≥ 1 (gcd(0, q₀) = q₀), q := q₀/g₀, z := z₀/g₀. Then gcd(z, q) = 1, 1 ≤ q ≤ 8/η,
and ν := qβ − z = (q₀β − z₀)/g₀ has |ν| < η/8; ‖qβ‖ ≤ |ν|. If ν = 0 we are done. Replacing (β, z) by (−β, −z)
(‖hβ‖ is unchanged) we may assume ν > 0. Note qε ≤ (8/η)(η/16) = 1/2.

Let h ∈ [1, H] be good (‖hβ‖ ≤ ε), n_h an integer with |hβ − n_h| ≤ ε, and m_h := q·n_h − h·z ∈ ℤ. Since
qhβ = hz + hν: **|hν − m_h| ≤ qε ≤ 1/2**. So m_h ≥ hν − 1/2 > −1/2, i.e. m_h ≥ 0, and m_h ≤ Hν + 1/2.
- *m_h = 0.* Then q | hz, so q | h (gcd(z, q) = 1), and hν ≤ qε. These h are multiples of q in [1, qε/ν]: at
  most ε/ν of them.
- *m_h = m ≥ 1* (at most Hν + 1/2 values of m). If h, h′ both have m_h = m_h′ = m, then
  (h − h′)z = q(n_h − n_h′), so q | h − h′; and |(h − h′)ν| ≤ 2qε. So these h lie in an arithmetic progression
  of difference q inside an interval of length 2qε/ν: at most 2ε/ν + 1 of them.

Total: #good ≤ ε/ν + (Hν + 1/2)(2ε/ν + 1) = 2ε/ν + 2εH + Hν + 1/2 < 2ε/ν + ηH/8 + ηH/8 + ηH/4, using
2ε ≤ η/8, ν < η/8, 1/2 ≤ ηH/4. With #good ≥ ηH: ηH/2 < 2ε/ν, i.e. ν < 4ε/(ηH). ∎
[tc §3: 1,459 admissible random (β, H, ε): worst ratio 0.25; the counting inequality in 3,000 cases.]

### 1.4 Theorem A′ for d = 2 (the classical route, with a square root instead of a logarithm)

**Theorem A′₂.** `InvTop 2 3 2 13 4`: if |Σ_{m<M} e(γ₂m² + γ₁m + γ₀)| ≥ δM (M ≥ 1, 0 < δ ≤ 1), some integer
1 ≤ Q ≤ 2³δ⁻² has ‖Qγ₂‖ ≤ 2¹³δ⁻⁴M⁻². (Written: (6, 2, 16, 6).) Moreover, **if M ≥ 2⁸δ⁻³, then Q·‖Qγ₂‖ ≤
2⁶δ⁻⁴M⁻²** (the joint form; not used by S1–S3, see §1.9).

*Proof.* *Small M* (M < 2⁸δ⁻³): M² < 2¹⁶δ⁻⁶ = 2^(3+13)δ^(−(2+4)), and `WeylTop.small_case 2 3 2 13 4` (Dirichlet)
gives the claim. *Main case* M ≥ 2⁸δ⁻³. Put β := 2γ₂. By Lemma 1.3 and the geometric sum (Δ_hP(m) is linear in
m with slope βh; `linear_sum_bound`),

  δ²M² ≤ M + 2Σ_{h=1}^{M−1} w_h,  w_h := |S_h| ≤ min(M, 1/(2‖βh‖)).                                    (1)

Lemma 1.1 with N = 4M and reduction to lowest terms (as in §1.3) give coprime z, q with 1 ≤ q ≤ 4M and
ξ := β − z/q, |ξ| ≤ 1/(q(4M + 1)). For 1 ≤ h ≤ M − 1: hβ = hz/q + hξ and |hξ| < 1/(4q).

(i) *q ∤ h.* Then ρ := hz mod q ∈ {1, …, q − 1}, ‖hz/q‖ = min(ρ, q − ρ)/q ≥ 1/q, so ‖hβ‖ ≥ ‖hz/q‖ − 1/(4q) ≥
(3/4)·min(ρ, q − ρ)/q and w_h ≤ (2q/3)/min(ρ, q − ρ). Each residue class of h mod q has at most M/q + 1 members
in [1, M − 1], and h ↦ ρ is a bijection of the non-zero classes, so

  Σ_{q∤h} w_h ≤ (M/q + 1)·(2q/3)·Σ_{ρ=1}^{q−1} 1/min(ρ, q − ρ) ≤ (M/q + 1)(2q/3)·2H_{⌊q/2⌋} ≤ (4/3)(M + q)(1 + ln 2M)
            ≤ (20/3)·M·(1 + ln 2M)       (H_n ≤ 1 + ln n, ⌊q/2⌋ ≤ 2M, q ≤ 4M; empty for q = 1).

(ii) *Claim R:* M + (40/3)M(1 + ln 2M) ≤ δ²M²/2 for M ≥ 2⁸δ⁻³. With u := 1/δ ≥ 1 and M = 256u³t, t ≥ 1:
δ²M = 256ut, and 2 + (80/3)(1 + ln 512 + 3 ln u + ln t) ≤ 195.1 + 80(u − 1) + (80/3)(t − 1) ≤ 88.5 + 80u + 26.7t
≤ 195.2·ut ≤ 256ut (ln x ≤ x − 1; (80/3)(1 + ln 512) = 193.02). So by (1): **δ²M²/2 ≤ 2Σ_{q|h} w_h**.

(iii) *q | h*, h = qj, 1 ≤ j ≤ J := ⌊(M − 1)/q⌋ ≤ M/q: ‖hβ‖ = ‖qjξ‖ = qj|ξ| (it is < 1/4).
First, w_h ≤ M: δ²M²/2 ≤ 2JM ≤ 2M²/q, so **q ≤ 4δ⁻²**. Second, if ξ ≠ 0, min(x, y) ≤ √(xy) gives
w_h ≤ √(M/(2qj|ξ|)), and Σ_{j≤J} j^(−1/2) ≤ 2√J ≤ 2√(M/q):

  δ²M²/2 ≤ 2·√(M/(2q|ξ|))·2√(M/q) = 2√2·M/(q√|ξ|),  hence  **q²|ξ| ≤ 32δ⁻⁴M⁻²**.

(iv) Q := 2q ≤ 2³δ⁻²; Qγ₂ = qβ = z + qξ, so ‖Qγ₂‖ ≤ q|ξ| and Q·‖Qγ₂‖ ≤ 2q²|ξ| ≤ 2⁶δ⁻⁴M⁻². ∎
[tc §4: the joint bound on 67 sums with M ≥ 2⁸δ⁻³ (worst ratio 0.04); Claim R on a grid and at u = t = 1
(195.02 ≤ 256); (i) exactly in 300 cases; the two elementary sums.]

Why f = 4 and not the "true" 2: with one differencing the information is Σ_h min(M, 1/(2‖βh‖)); it is
useless for M ≪ δ⁻² ln(1/δ), and the unrestricted shape of `InvTop` then forces e + f ≥ 2·x when the main case
starts at M ≈ δ^(−x). Here x = 3 (Claim R has room only for a logarithm), so e + f ≥ 6.

### 1.5 Theorem A′ for d ≥ 3 (the written induction with Lemma V′)

Define (a′_d, e′_d, c′_d, f′_d): (0, 0, 0, 1) at d = 1, **(3, 2, 13, 4) at d = 2**, and for d ≥ 3 from
(a, e, c, f) := the values at d − 1:

  e′_d := 4e + 2,   a′_d := 2a + 6e + 5 + ⌈log₂ d⌉,
  f′_d := max(**2f + 2e + 2**, d(2e + 2) − e′_d, ⌈d(2f + 2e + 2)/(d − 1)⌉ − e′_d),
  c′_d := max(a + 3e + 3f + c + 5, d(a + 3e + 4) − a′_d, ⌈d(a + 3e + c + 3f + 6)/(d − 1)⌉ − a′_d).

**Theorem A′.** For d ≥ 1, `InvTop d a′_d e′_d c′_d f′_d`. Values [tc §2]:

| d | (a′, e′, c′, f′) | g′ = 2e′ + f′ | g″ = e′ + f′ | 2a′ + c′ + 4 | written (a, e, c, f), g |
|---|---|---|---|---|---|
| 2 | (3, 2, 13, 4) | 8 | 6 | 23 | (6, 2, 16, 6), 10 |
| 3 | (25, 10, 39, 14) | 34 | 24 | 93 | (31, 10, 74, 26), 46 |
| 4 | (117, 42, 141, 50) | 134 | 92 | 379 | (129, 42, 403, 134), 218 |
| 5 | (494, 170, 741, 260) | 600 | 430 | 1733 | g = 1030 |
| 6 | (2016, 682, 4032, 1370) | 2734 | 2052 | 8068 | g = 4786 |

Also, for d ≥ 2: g′ ≥ 5, f′_d ≥ d, e′_d ≤ f′_d, a′_d ≤ c′_d + 1 (`lowExpo_props`; from the first entries of the
maxima by induction).

*Proof of the step* (d ≥ 3; PROOF §1.1 with three changes). Let |S| ≥ δM and (a, e, c, f) the exponents at
d − 1, f ≥ d − 1. Q₀ := 2^(a+3e)δ^(−2e), η := δ²/(4Q₀) = 2^(−(a+3e+2))δ^(2e+2), ε := 2^(c+3f)δ^(−2f)M^(−(d−1)).
*Main case:* **M ≥ X₁′ := 4/η = 2^(a+3e+4)δ^(−(2e+2))** and M^(d−1) ≥ X₂^(d−1) := 2^(a+3e+c+3f+6)δ^(−(2e+2f+2)).
Then M ≥ 16δ⁻² (so δ²M ≥ 4, M − 1 ≥ M/2). Steps 1, 2 are word for word PROOF §1.1 (they use only δ²M ≥ 4 and
M_h ≤ M): at least ηM integers h ∈ [1, M − 1] have ‖hβ‖ ≤ ε, β := d·q₀·γ_d, q₀ ≤ Q₀. Step 3: Lemma V′ with
H := M − 1: ε ≤ η/16 is M^(d−1) ≥ X₂^(d−1); ηH ≥ η·M/2 ≥ 2. So q₁ ≤ 8/η and
‖q₁β‖ ≤ 4ε/(ηH) ≤ 8ε/(ηM) = 2³·2^(c+3f)δ^(−2f)·2^(a+3e+2)δ^(−(2e+2))·M^(−d) = 2^(a+3e+3f+c+5)δ^(−(2f+2e+2))M^(−d).
Q := d·q₀·q₁ ≤ 2^(2a+6e+5+⌈log₂d⌉)δ^(−(4e+2)) as written. *Small M:* if M < X₁′ then
M^d < 2^(d(a+3e+4))δ^(−d(2e+2)) ≤ 2^(a′_d+c′_d)δ^(−(e′_d+f′_d)) (second entries); if M^(d−1) < X₂^(d−1), as written
(third entries); `small_case`. ∎ [tc §2: every exponent identity and inequality, d = 3, …, 6.]

Changes against PROOF §1.1: the main-case exponent of δ in ‖Qγ_d‖ is 2f + 2e + 2 (written 2f + 4e + 4); the
first threshold is δ^(−(2e+2)) (written δ^(−(4e+4))); the constants. e_d is unchanged: the loss Q₀² in
Q = d·q₀·q₁ comes from the pigeonhole on q_h (density δ²/(4Q₀)) followed by q₁ ≤ 8/η, and I found no way
around it (§1.9, item 4).

### 1.6 Lever: dyadic arcs (stage 3; g″ = e + f instead of 2e + f)

Lemma 5.1 gives more than is used: |α − r| = ‖Qℓα‖/(Qℓ), with the same Q that bounds the denominator. So a
rational with a large denominator has a short arc.

**Lemma 5.1′ (`transfer_dy`).** Under the hypotheses of Lemma 5.1, if |Z(h)| ≥ 1/T (T ≥ 1 a natural number),
there are an integer i with 0 ≤ i ≤ I_T := ⌊log₂(2^a T^e)⌋ and a rational r with

  den(r) ≤ Q_i := 2^(i+1)·b^a′   and   |α − r| ≤ V_{T,i}·b^(−w),  V_{T,i} := ⌊V_T/2^i⌋ + 1.

*Proof.* Theorem A gives a natural Q ≤ 2^a T^e with ‖Qℓα‖ ≤ 2^c T^f M^(−d). Let i := ⌊log₂ Q⌋, so
2^i ≤ Q < 2^(i+1) and i ≤ I_T. With r := z/(Qℓ) as in Lemma 5.1: den(r) ≤ Qℓ ≤ 2^(i+1)b^a′, and
|α − r| ≤ 2^c T^f/(Q·ℓM^d) ≤ V_T/(Q·b^w) ≤ (V_T/2^i)/b^w. ∎

**Mass of a level (`level_mass_dy`).** By Lemma 4.1 (b) (`arc_mass_full`) for each class and each of the b
envelope products: Σ_{|Z(h)| ≥ 1/T} |Δ_θ(h)| ≤ Σ_{i ≤ I_T} 2b·G^(p_i+s_i), p_i := ⌈log_b 2Q_i²⌉,
s_i := ⌈log_b(2V_{T,i} + 1)⌉.

**The exponent.** Assume a ≤ c + 1, e ≤ f (true for both exponent tables) and **5·2^(a+c+4) ≤ b**. Then
2^i ≤ 2^a T^e ≤ V_T, so x := ⌊V_T/2^i⌋ ≥ 1 and 2V_{T,i} + 1 = 2x + 3 ≤ 5x. Hence
b^(p_i−1)·b^(s_i−1) < 2^(2i+3)b^(2a′)·5x ≤ 5·2^(i+3)·b^(2a′)·V_T ≤ 5·2^(a+c+4)·b^(2a′+κ₀)·T^(e+f) ≤ b^(2a′+κ₀+1)·T^(e+f),
i.e. with n_i := max(0, p_i + s_i − c₀): **b^(n_i) < T^(e+f)** for every class [tc §6: 16,380 triples (b, T, i)].
With **(K″_k): G^(k(e+f)) ≤ b^(k−1)** and T = X^k this gives G^(n_i) < X^(k−1) exactly as in §1.2, so the level
mass is ≤ (I_T + 1)·2b·G^c₀·X^(k−1).

**The shells.** For T = T_{j+1} = (b^m 2^(j+1))^k and b < 2^(L+1) (L := ⌊log₂ b⌋):
I_T + 1 ≤ N_j := a + 1 + e·k·(m(L + 1) + j + 1). So
Σ_j N_j·2b·G^c₀·(b^m 2^(j+1))^(k−1)/(b^m 2^j)^k = 2^k·b·G^c₀·b^(−m)·Σ_j N_j 2^(−j) ≤
**E_small″ := 2^(k+1)·b·G^c₀·N/b^m, N := a + 1 + e·k·(m(L + 1) + 2)** (Σ_{j<J}(A₀ + B₀j)2^(−j) ≤ 2A₀ + 2B₀ [tc §6]).

**Why the big half must be copied.** E_big is unchanged (level T₀, ordinary arcs). But `big_sum`, `mid_bound`,
`mid_*` take a `CoreHyp`, and its field `hsmall` (the ordinary shell sums are bounded) is *false* for every
choice of levels when (2e + f)·ln G ≥ ln b, which stage 3 allows. `hsmall`, `hTmono`, `hT` are used only in
`shells` (checked by `grep`), so the big half is valid under the other fields; Lean needs it restated for a
structure without `hsmall` (`CoreHypD`, §3.4): a copy of `Core/Compare` lines 278–700 with one name changed.

### 1.7 Lever (c): the other conditions on b

- **2^(2a+c+4) ≤ b** is used for Q_{T₀} ≤ b^K₁, V_{T₀} ≤ b^K₂, p₀ ≤ 2K₁ − 1, s₀ ≤ K₂ and b^n < T^g. With the
  exponents of Theorem A′ it reads b ≥ 2^23, 2^93, 2^379 (d = 2, 3, 4), far below the (K_k) thresholds
  2^39.9, 2^254.9, 2^1318.9 (S2, limit) and 2^27.0, 2^165.4, 2^847.1 (S3, limit; there the condition is
  5·2^(2a+c+4) ≤ b: 2^25.3, 2^95.3, 2^381.3). So **(K_k) is the only binding condition in every stage**; the
  Lean theorems keep 2^(2a+c+4) ≤ b as a hypothesis (as `crude_C` does). It could be removed altogether by adding
  ⌈(2a + c + 4)/L⌉ to K₁, K₂ and c₀; not designed, since it never binds for d ≤ 4.
- **e^40** was a convenience of the written numerics (b ≥ 128, 12 ≤ b^(1/2), …); nothing here needs it.
- **b ≥ 64** (Lemma 8.1, `U_gaussian`) and b ≥ 1000 (the generic §9.3, §9.4) follow from (K_k) with g ≥ 5:
  b^(k−1) ≥ G^(kg) ≥ 4^(5k) > 1024^(k−1) [tc §5].
- b ≥ 10 (ρ = 24/25 and (τ) in the core): implied.

### 1.8 Lever (d): what in the method prevents small bases

1. **Convergence of the shells:** κ = g_eff·ln(ln b + 4)/ln b < 1, where T^(g_eff) bounds the envelope mass of
   {h : |Z(h)| ≥ 1/T}. It fails for ln b < 37.2 (g = 10), 27.6 (g = 8), 18.8 (g = 6) for squares; at κ = 1 the
   bound for Σ_h |Δ_θ(h)Z(h)| diverges logarithmically in the number of shells, and for κ > 1 like T^(κ−1).
2. **The true size of the large-value set.** For degree d the frequencies with |Z(h)| ≥ 1/T are those near
   a/q with q(1 + M^d|α − a/q|) ≲ T^d: about Σ_{q ≤ T^d} φ(q)·T^d/q ≈ T^(2d) of them. No inverse theorem can
   give g_eff < 2d: for squares 4 (stage 3 has 6), for cubes 6 (stage 3 has 24).
3. **The envelope.** One digit of h costs the factor G in mass against b in number; G cannot be smaller than
   the L¹ norm of the kernel, Σ_a max_cell |φ₁| ≈ (2/π) ln b + O(1) (the proof has ln b + 4 because it uses
   |sin πt| ≥ 2‖t‖). With both ideal inputs the condition is ((2/π) ln b + 2)^(2d) < b: **ln b > 7.8, 14.5, 22.3
   for d = 2, 3, 4** [tc §1]. Below that the sum of absolute values Σ_h |F̂_θ(h)|·|Z(h)| over the large-value
   set is itself too large, whatever is proved about Z: bases 2 and 10 are out of reach of this method. A proof
   for small b must use cancellation in h (as Mauduit–Rivat's carry lemma and L¹ estimates with an exponent
   below 1/2 do for d = 2), not a better Theorem A.
4. The comparison (Prop. 7.5 "no J*") needs b ≥ 10 for ρ = 24/25 and (τ); irrelevant next to 1–3.

### 1.9 Levers seen and not designed (with the reason)

1. **f′₂ = 3** (g′₂ = 7, g″₂ = 5; ln B₀ → 23.1 / 14.6 in the limit). In §1.4 (iii) use min(x, y) ≤ x^(1/3)y^(2/3) and
   Σ_{j≤J} j^(−2/3) ≤ 3J^(1/3): q|ξ| ≤ 21δ⁻³M⁻²/√q; start the main case at M² ≥ 2¹⁶δ⁻⁵ (Claim R then needs
   84·M^(1/5) ≥ 2 + (80/3)(1 + ln 2M), true for M ≥ 256), so e + f = 5. Sound as far as I checked, but it puts
   fractional powers into the least comfortable Lean file; a follow-up leg once `quad_main` exists.
2. **g = 4 for squares** (ln B₀ → 10.8): use the joint bound q²|ξ| ≲ δ⁻⁴M⁻² of Theorem A′₂ (prefix mass Q′²,
   suffix T⁴/Q′²: T⁴ in every dyadic class) *and* replace the Dirichlet fallback for M < 2⁸δ⁻³ by the trivial
   bound G^w for the levels T with M < 2⁸T³ (w ≈ 2 log_b M), which needs the main case from M ≈ δ⁻² ln(1/δ) on.
   A new `level_mass` with a case split on T against M; one more redesign of the small half.
3. **The envelope constant** (2/π instead of 1; about 15 % in ln B₀): needs a new `env` and `sum_env_le`, i.e.
   a new `Core/Envelope` and every lemma of `Compare` that mentions `env`.
4. **e_d below 4e + 2.** A bilinear Vinogradov lemma (for many h some q_h ≤ Q₀ has ‖q_h·h·β‖ ≤ ε) would give
   e_d ≈ 2e + 2 (6 at d = 3) if it held with q ≲ Q₀/η; counting the distinct products q_h·h by second moments
   gives only density η²/Q₀², worse than the pigeonhole. It would need an induction hypothesis that controls
   Σ_h 1/q_h, not max q_h. Open.
5. **A restricted-range Theorem A** (M ≥ X(δ) only, trivial bound below): same g as §1.4–§1.5 at d ≤ 4, and it
   changes `level_mass`. Rejected.
6. From `LEANC/IDEAS.md`: W_low four times smaller (ρ⁴ ≤ 1/2), arc constant 1, Lemma 10.1 from
   m ≥ max(2H + 1, H(d − 1)²): none moves the threshold; the first two are inside the finished core. Not used.

## 2. The improved theorem

### 2.1 Statement

Let d ≥ 2 and (a, e, c, f) exponents for which Theorem A holds in degree d, with g := 2e + f ≥ 5 and f ≥ d:
the written (a_d, e_d, c_d, f_d) (stage 1) or (a′_d, e′_d, c′_d, f′_d) of Theorem A′ (stage 2). For integers
k ≥ 2, b ≥ 2, a′ ≥ 0, κ₀ ≥ 0, A ≥ 1 put L := ⌊log₂ b⌋ and

  k₂ := ⌊(k + 1)/L⌋ + 1,   **m := a′ + κ₀ + 2A + 3 + k₂**,   K₁ := e·k·m + a′ + 1,   K₂ := f·k·m + κ₀ + 1,
  Y := (k − 1)m + a′ + κ₀ + 2A + 4,   **D := ⌈λ_b K₁⌉ + 2K₁ + K₂ + A + Y + 2**,   W := 2D + 17(K₁ + 2)·Y·(L + 1).

**Theorem T.** Let k ≥ 2 and b be integers with

  **(K_k) (ln b + 4)^(k·g) ≤ b^(k−1)**   and   2^(2a+c+4) ≤ b.

Let P ∈ ℤ[X] have degree d, leading coefficient ℓ ≥ 1, P(n) ≥ 0 for n ≥ 0, ℓ ≤ b^a′, H := max(1, |γ_i|, i < d),
m* ≥ (dH)² an integer, w := the number of base-b digits of P(m*), A := max(1, ⌈log_b w⌉), and D, W the
parameters with κ₀ = 1. Let 0 ≤ C ≤ 0.33√(ln w), s an integer with |s − w(b − 1)/2| ≤ C·b·√w, and assume
**w ≥ W and (C + 1)D/√w ≤ 10⁻³**. Then, for I = {0, …, m* − 1} and for I = {1, …, m*}:
(b − 1)ν_I(s) = R_P(s)(1 + η), |η| ≤ (b − 1)/m*; #{n ∈ I : s_b(P(n)) = s} = 0 if R_P(s) = 0; and otherwise

  **#{n ∈ I : s_b(P(n)) = s} = m*·(b − 1)·ν_I(s)·U_w(s)·(1 + ϑ),   |ϑ| ≤ 25(C + 1)D/√w + 0.45·w^(−1/3).**

Stage 3 is the same statement with g replaced by g″ = e′_d + f′_d in (K_k), 5·2^(2a′_d+c′_d+4) ≤ b, and
m := 2(a′ + κ₀ + 2A + 2k₂ + 7), Y := 2(k − 1)m + a′ + κ₀ + 2A + 4 (§2.3). An interval version (Theorem B, any
κ₀) is `low_B`.

**Thresholds** (ln B₀ = the larger root of x = (k/(k−1))·g·ln(x + 4); [tc §1]):

| | g (d = 2, 3, 4) | k = 2 | k = 4 | k = 16 | k → ∞ (not attained) |
|---|---|---|---|---|---|
| written Theorem C | 10, 46, 218 (κ = 1/3) | | 151.38, 946.23, 5650.73 | | |
| crude Theorem C | (κ = 1/2, G = ⌊log₂b⌋ + 5) | 152.5, 956.5, 5742.0 (2^220, 2^1380, 2^8284) | | | |
| S1 | 10, 46, 218 | 91.10, 587.15, 3566.71 | 54.18, 362.03, 2243.20 | 40.48, 276.58, 1734.94 | 37.18, 255.75, 1610.29 |
| S2 | 8, 34, 134 | 68.55, 409.71, 2043.31 | 40.48, 251.25, 1278.66 | 30.12, 191.29, 985.90 | 27.63, 176.69, 914.20 |
| S3 | 6, 24, 92 | 47.24, 269.31, 1323.10 | 27.63, 163.96, 824.23 | 20.46, 124.26, 633.74 | 18.75, 114.62, 587.15 |

**What is traded.** (1) D: at a′ = 0, A = 1, prime-power b, k = 4: D = 316, 1268, 4964 (S2; d = 2, 3, 4)
against the written D(1) = 60, 228, 1068, so the range condition w ≥ 10⁶D²(C + 1)² starts 28, 31, 22 times
later (10^11.0, 10^12.2, 10^13.4); D is proportional to k (k = 16: 1240, 5048, 19832) [tc §5]. (2) The range
is stated as two explicit hypotheses (w ≥ W, λ ≤ 10⁻³), as in the crude theorem; there is no case "w ≥ b
suffices" (it is true for k not too large, not designed). (3) A is an integer (⌈log_b w⌉), E_add is
2b^(−(2A+1)) instead of 2b^(−1.2A−3/2); the last error term 1.48·b^(−1/2)w^(−0.0465) becomes ≤ 0.02·w^(−1/3) and
is merged (0.45 for 0.43). (4) No hypothesis a′ ≤ log₂ b. The window and the main term are unchanged.

### 2.2 Proof of Theorem T from the core (the changed part: PROOF Lemma 7.4 and the end of Prop. 7.5)

G := ln b + 4. From (K_k): G^g ≤ b (as (G^g)^k ≤ b^(k−1) ≤ b^k), G ≥ 4, and b > 1024. c₀ := 2a′ + κ₀ + 3 ≤
g(a′ + κ₀ + 1) (g ≥ 3), so **G^c₀ ≤ b^(a′+κ₀+1)**. 2^(k+1) ≤ 2^(L·k₂) ≤ **b^k₂** (k + 1 < L·k₂; 2^L ≤ b). Levels
T_j = (b^m 2^j)^k, T₀ = b^(km). The fields of `CoreHyp b w D a e c f a′ κ₀ K₁ K₂ ⌈λ_bK₁⌉ T₀ G T E_small`:

- `hQ`: Q_{T₀} = 2^a b^(a′+ekm) ≤ b^K₁ (2^a ≤ b). `hV`: V_{T₀} = 2^(c+1)b^(κ₀+fkm) ≤ b^K₂.
- `hp`: 2Q_{T₀}² = 2^(2a+1)b^(2a′+2ekm) ≤ b^(2K₁−1), so p₀ ≤ 2K₁ − 1 ≤ D. `hs`: 2V_{T₀} + 1 ≤ 4V_{T₀} =
  2^(c+3)b^(κ₀+fkm) ≤ b^K₂, so s₀ ≤ K₂ ≤ D.
- `hD`: K₁ + K₂ + 2 ≤ D. `hLam`: `stabIndex_lam`. `hLamD`, `hw` (2D ≤ W ≤ w), `hG`, `hT0`, `hTmono`, `hT`: clear.
- `hsmall` with E_small = 2^(k+1)·b·G^c₀/b^m: §1.2.

**E_small ≤ b^(−(2A+1))**: E_small ≤ b^(k₂+1+(a′+κ₀+1)−m) and m = a′ + κ₀ + 2A + 3 + k₂.
**E_big ≤ b^(−(2A+2))** when W ≤ w ≤ b^A: p₀ + s₀ ≤ 2K₁ − 1 + K₂ = g·k·m + c₀ − 1, so
G^(p₀+s₀) ≤ G^c₀·(G^(kg))^m ≤ b^(a′+κ₀+1+(k−1)m). Each term of the bracket of `Ebig` is ≤ b^(−Y):
(i) 2πN′·b^K₂/b^D ≤ 8·b^A·b^(K₂−D) ≤ b^(A+1+K₂−D) ≤ b^(−Y) (D ≥ K₂ + A + Y + 1);
(ii) N′ = w − 2D ≥ 17(K₁ + 2)Y(L + 1), so (24/25)^⌊N′/(K₁+2)⌋ ≤ ((24/25)^17)^(Y(L+1)) ≤ 2^(−(L+1)Y) ≤ b^(−Y);
(iii) N′ ≥ K₁ + 2 + Y. So E_big ≤ 2·b^(a′+κ₀+1+(k−1)m)·3b^(−Y) ≤ b^(a′+κ₀+2+(k−1)m−Y) = b^(−(2A+2)) (6 ≤ b).
Hence **E_small + E_big ≤ 2b^(−(2A+1))**. [tc §5: all of this in exact integers at 4,608 parameter sets
(d = 2, 3, 4, both exponent tables, k up to 64, b from the least power of 2 allowed to its 40th power,
a′ ≤ 40, κ₀ ∈ {1, 3}, A ≤ 300); the shell sums with the true p_T, s_T: at most 0.003·E_small.]

**The rest is the written §9 with D any integer** (`epsB_le_gen`, `main_lower_gen`): under λ ≤ 10⁻³, D ≥ 4,
b ≥ 1000, N′ ≥ 64: ε(b, w, s) ≤ 25λ + 0.43w^(−1/3) and (b − 1)ν_I(s)U_w(s) ≥ 1.36·b⁻¹w^(−1.1535) =: m_low (it needs
M ≥ b², from w ≥ a′ + 2d + κ₀ + 2, true as W ≥ 2K₂ + 2Y ≥ 4fm + 2(a′ + κ₀ + 6) and f ≥ d). Then `core_rel`:
|ϑ| ≤ 25λ + 0.43w^(−1/3) + E_add/m_low, and E_add/m_low = (2/1.36)·b^(−2A)·w^(1.1535) ≤ 1.48·w^(−2)·w^(4/3) =
1.48·w^(−2/3) ≤ 0.0148·w^(−1/3) (w ≤ b^A; w^(−1/3) ≤ 1/100 for w ≥ 10⁶). Total ≤ 25λ + 0.45w^(−1/3). Theorem C's
reduction (`polyData_C`, `count_eq`, `nu_bracket`, `RP_zero`) is unchanged, with A := max(1, `Nat.clog b w`). ∎

### 2.3 Stage 3: the parameters

m := 2(a′ + κ₀ + 2A + 2k₂ + 7), Y := 2(k − 1)m + a′ + κ₀ + 2A + 4, the rest as in §2.1. Two changes in §2.2.
(1) E_small″ = 2^(k+1)·b·G^c₀·N/b^m with N = a + 1 + ek(m(L + 1) + 2) (§1.6). N ≤ b^(k₂+4+⌊m/L⌋): a + 1 ≤ 2^a ≤ b;
e ≤ 2^e ≤ b (from (K″_k): 4^(e+f) ≤ b); k ≤ 2^k ≤ b^k₂; m(L + 1) + 2 ≤ 2^m·b ≤ b^(⌊m/L⌋+2). With L ≥ 8:
k₂ + (k₂ + 4 + ⌊m/8⌋) + 1 + (a′ + κ₀ + 1) ≤ m − (2A + 1), so E_small″ ≤ b^(−(2A+1)). (2) Only G^(k(e+f)) ≤ b^(k−1)
is known, so G^(p₀+s₀) ≤ G^c₀·(G^(k(e+f)))^m·G^(ekm) ≤ b^(a′+κ₀+1+2(k−1)m), whence the 2(k − 1)m in Y.
[tc §6: 2,304 parameter sets.] D is about 3.5 times the stage-2 D (k = 4, d = 2: 1119).

## 3. The Lean package `digitsum-low`

### 3.1 Architecture

Lake package `digitsum-low` (directory `LEANC/digitsum-low`; `lakefile.toml`, manifest and toolchain as
`scratch-t`: mathlib v4.36.0; `WeylTop`, `digitsumCrude`, `digitsumExact` by path; `.lake/packages` a symbolic
link to `../../digitsum-crude/.lake/packages`). Two libraries, namespaces `WeylLow` and `DigitSum`. Nothing in
the finished packages changes.

| library / module | contents | lines (est.) | imports | stage |
|---|---|---|---|---|
| `WeylLow/Vinogradov2` | Lemma V′ (`vinogradov2`) | 220 | `WeylTop.Vinogradov` | S2 |
| `WeylLow/Quadratic` | `quad_main`, `invTop_two` (§1.4) | 380 | `WeylTop.Main` | S2 |
| `WeylLow/Expo2` | `lowExpo`, `lowA … lowF`, table, step inequalities, `lowExpo_props` | 170 | Mathlib | S2 |
| `WeylLow/Main` | `main_case2`, `invTopLow_step`, `invTopLow` | 300 | the three above | S2 |
| `DigitSumLow/Params` | `LowParams`, `lowParams`, `lowT`, `bn_lt`, `low_coreHyp`, `low_Eadd` (§2.2) | 380 | `DigitSumCore.Generic`, `DigitSumExact.Lambda` | S1 |
| `DigitSumLow/Flat` | `epsB_le_gen`, `main_lower_gen` | 230 | `DigitSumExact.Edge`, `.TheoremB` | S1 |
| `DigitSumLow/Main` | `low_B`, `low_C_gen`, `low_C_written`; `gL`, `low_C` | 330 | Params, Flat, `Core.PolySize`, `WeylLow.Main` | S1, S2 |
| `DigitSumLow/Dyadic/Level` | `QD`, `VD`, `massD`, `transfer_dy`, `level_mass_dy`, `massD_le` | 330 | `DigitSumCore.Compare` | S3 |
| `DigitSumLow/Dyadic/Big` | `CoreHypD`; copies of `mid_nonsmooth`, `mid_smooth`, `mid_none`, `mid_bound`, `big_sum`, `chi_sub`, private helpers | 470 | `DigitSumCore.Compare` | S3 |
| `DigitSumLow/Dyadic/Generic` | `shells_dy`, `compare_dy`, `core_main_dy`, `core_B_dy`, `core_rel_dy` | 300 | Level, Big | S3 |
| `DigitSumLow/Dyadic/Main` | `lowParamsD`, `low_coreHypD`, `low_EaddD`, `gD`, `low_C_dy` | 420 | the above, Flat | S3 |
| `Check` | `#print axioms` of `invTopLow`, `low_C_written`, `low_C`, `low_C_dy` | 15 | | |

≈ 940 lines (S1), 1,070 (S2), 1,520 (S3). Dependency: `Params` ∥ `Flat` → `Main`; the whole `WeylLow` chain is
independent of `DigitSumLow` until `low_C` (one line: `low_C_gen` applied to `invTopLow`, compiled in
scratch); `Dyadic/*` needs only `Flat` and `lowExpo_props`.

### 3.2 Reuse, decided lemma by lemma

| ingredient | existing Lean | verdict |
|---|---|---|
| comparison + inversion + relative form | `core_rel` (`Core/Generic`) | **as is** (S1, S2): `CoreHyp` needs no new field |
| `CoreHyp` instance | `crude_coreHyp`, `exact_coreHyp` | new (`low_coreHyp`); pattern of `Crude/Params` (natural powers) |
| b^n < T^g | inside the proof of `G_pow_le`, not exported | re-prove as `bn_lt` (copy of lines 729–760 of `Core/Compare`, ℕ only) |
| stabilisation index | `stabIndex_lam`, `lam` (`Exact/Lambda`, `Exact/Defs`) | as is |
| flatness pair, (Hi − Lo)/Lo = ε(b, w, s) | `edge_pair` (generic in D, needs 64 ≤ b) | as is |
| §9.3 | `epsB_le` (stated under `HypB`, `params`) | **copy with hypotheses** (`epsB_le_gen`): its proof uses `HypB` only for b ≥ 1000, D ≥ 4, 2D ≤ w, N′ ≥ 64; the helpers `u_le`, `rpow_third_le`, `exp_le_mul_third`, `nuP_bound`, `nuX_bound`, `quot_bound`, `epsU_le` are public and generic |
| §9.4 | `main_lower` (under `HypB`) | copy with hypotheses (`main_lower_gen`); helpers `S_le`, `w_ge_sq`, `M_ge_sq`, `U_gaussian`, `nu_bracket` generic |
| Theorem C's reduction | `polyData_C`, `count_eq`, `RP_zero`, `nu_bracket`, `height`, `height_spec` | as is (pattern: `theoremC_core`, `crude_C`) |
| Theorem A, d − 1 → d | `main_case`, `invTop_step` (`WeylTop/Main`) | adapted copy (`main_case2`: `vinogradov2` for `vinogradov`, new constants); `small_case`, `many_good_shifts`, `shift_bounds`, `van_der_corput`, `differencing`, `dirichlet`, `linear_sum_bound` as is |
| Lemma 5.1 | `transfer` | as is (S1, S2); adapted copy `transfer_dy` (S3: keeps Q) |
| arc mass | `arc_mass_full`, `arc_mass` | as is (per dyadic class in S3) |
| level mass, shells | `level_mass`, `shells` | S3: new (`level_mass_dy`, `shells_dy`; `shell_point` and `gJ`, `prod_gJ` are private in the core: copy) |
| big frequencies | `big_sum` etc. | S1, S2 as is (through `core_rel`); S3: verbatim copy for `CoreHypD` (§1.6) |

### 3.3 The lemmas, module by module (statements compiled in `ScratchT/Defs.lean` unless marked †)

**`WeylLow/Vinogradov2`** ★★★
```lean
theorem vinogradov2 (β : ℝ) (H : ℕ) (η ε : ℝ) (hη : 0 < η) (hη1 : η ≤ 1) (hε0 : 0 ≤ ε)
    (hε : ε ≤ η / 16) (hH : 2 ≤ η * H)
    (hgood : η * H ≤ (((Icc 1 H).filter (fun h : ℕ => distInt (h * β) ≤ ε)).card : ℝ)) :
    ∃ q : ℕ, 1 ≤ q ∧ (q : ℝ) ≤ 8 / η ∧ distInt (q * β) ≤ 4 * ε / (η * H)
```
Sub-lemmas †: `coprime_approx (β) (N) : ∃ q z, 1 ≤ q ∧ q ≤ N ∧ Int.gcd z q = 1 ∧ |q*β - z| ≤ 1/(N+1)` (from
`dirichlet`, `Int.gcd_div_gcd_div_gcd`; also used by `quad_main`); `good_class_card`: for coprime (z, q), ν ≠ 0,
qε ≤ 1/2, a set S ⊆ [1, H] on which m_h is constant has ≤ 2ε/|ν| + 1 elements (injection h ↦ (h − h₀)/q into
`range ⌊2ε/|ν|⌋₊.succ`); `good_card_le`: #good ≤ 2ε/|ν| + 2εH + H|ν| + 1/2 (`Finset.card_eq_sum_card_fiberwise`
over m ∈ `Icc 0 ⌊H|ν| + 1/2⌋`). The sign reduction: prove for ν > 0, apply to −β (`distInt_neg`).

**`WeylLow/Quadratic`** ★★★
```lean
theorem quad_main (γ : ℕ → ℝ) (M : ℕ) (hM : 1 ≤ M) (δ : ℝ) (hδ : 0 < δ) (hδ1 : δ ≤ 1)
    (hS : δ * M ≤ ‖weyl 2 γ M‖) (hX : 2 ^ 8 * δ⁻¹ ^ 3 ≤ (M : ℝ)) :
    ∃ Q : ℕ, 1 ≤ Q ∧ (Q : ℝ) ≤ 2 ^ 3 * δ⁻¹ ^ 2 ∧
      (Q : ℝ) * distInt (Q * γ 2) ≤ 2 ^ 6 * δ⁻¹ ^ 4 * ((M : ℝ)⁻¹) ^ 2
theorem invTop_two : InvTop 2 3 2 13 4
```
Sub-lemmas † (§1.4): `quad_vdc`: (1) (`van_der_corput`, `differencing 1`, `linear_sum_bound`);
`off_class_le`: (i), with `harmonic_le_one_add_log` and a fibre sum over `h % q` (`Nat.count_modEq_card` or
`Finset.sum_fiberwise`); `claim_R`: (ii) (`Real.log_le_sub_one_of_pos`, `Real.log_mul`, `Real.log_pow`,
`Real.log_two_lt_d9`; 512 = 2⁹); `sum_inv_sqrt_le`: Σ_{j=1}^{J} 1/√j ≤ 2√J (induction;
`Real.sqrt_le_sqrt`, 1/√(J+1) ≤ 2(√(J+1) − √J)); `on_class_le`: (iii). `invTop_two`: by cases on `hX`
(`small_case 2 3 2 13 4` else), 20 lines.

**`WeylLow/Expo2`** ★ (pattern of `WeylTop/Expo`): `lowExpo` (§1.5; in scratch), `lowExpo_table` (by `decide`,
compiled for d ≤ 4), `lstep_f1`, `lstep_c1`, `lstep_ef1`, `lstep_ac1`, `lstep_ef2`, `lstep_ac2` (the six
inequalities of the step, by `omega` and `le_smul_ceilDiv`), `le_lowF : 2 ≤ d → d ≤ lowF d`, `lowExpo_props`.

**`WeylLow/Main`** ★★
```lean
theorem main_case2 (k a e c f : ℕ) (hf : k + 1 ≤ f) (ih : InvTop (k + 1) a e c f) (γ : ℕ → ℝ) (M : ℕ)
    (hM : 1 ≤ M) (δ : ℝ) (hδ : 0 < δ) (hδ1 : δ ≤ 1) (hS : δ * M ≤ ‖weyl (k + 2) γ M‖)
    (hX1 : 2 ^ (a + 3 * e + 4) * δ⁻¹ ^ (2 * e + 2) ≤ (M : ℝ))
    (hX2 : 2 ^ (a + 3 * e + c + 3 * f + 6) * δ⁻¹ ^ (2 * e + 2 * f + 2) ≤ (M : ℝ) ^ (k + 1)) :
    ∃ Q : ℕ, 1 ≤ Q ∧ (Q : ℝ) ≤ (k + 2) * (2 ^ (2 * a + 6 * e + 5) * δ⁻¹ ^ (4 * e + 2)) ∧
      distInt (Q * γ (k + 2)) ≤
        2 ^ (a + 3 * e + 3 * f + c + 5) * δ⁻¹ ^ (2 * f + 2 * e + 2) * ((M : ℝ)⁻¹) ^ (k + 2)
theorem invTopLow (d : ℕ) (hd : 1 ≤ d) : InvTop d (lowA d) (lowE d) (lowC d) (lowF d)
```
`main_case2` is `WeylTop.main_case` with: `hM2` replaced by 2/η ≤ M/2 (from `hX1`), the call `vinogradov`
replaced by `vinogradov2`, and the last two `calc` blocks recomputed. `invTopLow`: `invTop_one`, `invTop_two`,
then the step for d ≥ 3 as `invTop_step` (`Nat.le_induction` from 2).

**`DigitSumLow/Params`** ★★ (statements `low_coreHyp`, `low_Eadd` verbatim in scratch; proofs §2.2).
Sub-lemmas †: `G_le` (G^g ≤ b from `hK`: `pow_le_pow_iff_left₀`), `b_ge` (1024 < b), `G_c0_le`, `two_pow_le`
(2^(k+1) ≤ b^k₂: `Nat.pow_log_le_self`, `Nat.lt_mul_div_succ`), `bn_lt` (b^n < T^g in ℕ), `G_pow_low`
(G^(pT + sT) ≤ G^c₀·X^(k−1) for T = X^k), `low_term` (one shell), `geom` (Σ_{j<J} 1/2^j ≤ 2, as
`Crude/Params.crude_term`), the three bracket bounds `low_br1`, `low_br2` (`rho_pow`, `Nat.lt_pow_succ_log_self`),
`low_br3`.

**`DigitSumLow/Flat`** ★★: `epsB_le_gen`, `main_lower_gen` (in scratch): the proofs of `epsB_le`
(`Exact/Edge` lines 225–321) and `main_lower` (`Exact/TheoremB` lines 166–268) with `h : HypB …` replaced by the
listed hypotheses; in `main_lower_gen`, b^2 ≤ M comes from `M_ge_sq` and `hwd`.

**`DigitSumLow/Main`** ★★: `low_B` (pattern of `theoremB_iii`: `RP_zero`; `epsB_le_gen`, `edge_pair`,
`main_lower_gen`, `core_rel … (low_coreHyp …) … (low_Eadd …)`, then the arithmetic of the last error term:
`Real.rpow_le_rpow_of_exponent_le`, `rpow_third_le`); `low_C_gen` (pattern of `theoremC_core` case (β):
`polyData_C` with `height_spec`, `count_eq`, `nu_bracket`, `Nat.le_pow_clog`); `low_C_written`, `low_C`
(one-line instances, compiled in scratch).

**`DigitSumLow/Dyadic/*`** (S3; statements of `transfer_dy`, `level_mass_dy`, `CoreHypD`, `compare_dy`,
`core_rel_dy`, `lowParamsD`, `low_C_dy` verbatim in scratch). † `massD_le`: for T = X^k,
`massD … T ≤ (Nat.log 2 (2^a * T^e) + 1) * (2 * b * G^c₀ * X^(k−1))` under (K″_k), a ≤ c + 1, e ≤ f,
5·2^(a+c+4) ≤ b (§1.6: `Nat.pow_pred_clog_lt_self`, `Nat.div_mul_le_self`, `Nat.pow_log_le_self`);
† `sum_lin_geom`: Σ_{j<J} (A₀ + B₀·j)/2^j ≤ 2A₀ + 2B₀; `shells_dy` = `shells` with `level_mass_dy` and
`H.hsmall` of `CoreHypD`; `core_B_dy`, `core_rel_dy`: the proofs of `core_B`, `core_rel` after their first line.

### 3.4 `CoreHyp` is not changed; `CoreHypD` (stage 3 only)

Stages 1 and 2 instantiate `CoreHyp` as it is. Stage 3 needs a structure with the same fields except: `hG` and
the parameter G are dropped (G is `Real.log b + 4` everywhere), and **`hsmall` is replaced by**
`∀ J, ∑ j ∈ range J, massD b a e c f a' κ₀ (T (j + 1)) / (T j : ℝ) ≤ Esmall`. Reason: §1.6 (the ordinary
`hsmall` cannot be satisfied in the range of b that stage 3 is for, and `big_sum` asks for a `CoreHyp`).

## 4. The check script

`blueprintT_check.py` (standard library; 9 s): §1 thresholds and the ideal limit; §2 the exponents of Theorem
A′ and every inequality of the step; §3 Lemma V′ by brute force; §4 Theorem A′₂ (sums of up to 20,000 terms),
Claim R, the elementary sums; §5 all `CoreHyp` fields and both error bounds in exact integers at 4,608
parameter sets, the true shell sums, the table of D; §6 stage 3 (class exponents, the sum over classes, 2,304
parameter sets). Output `blueprintT_check_out.txt`: 0 failures.

## 5. Milestones

| id | content | depends | risk | size |
|---|---|---|---|---|
| T0 | package skeleton from `ScratchT/Defs.lean` split into the modules of §3.1; every statement with `sorry`; builds | | low | ½ leg |
| T1 | `Params` | T0 | medium (long natural-power arithmetic; pattern exists) | ½ leg |
| T2 | `Flat` | T0 | low (copies) | ¼ leg |
| T3 | `Main` up to `low_C_written`: **stage 1 complete** (no `sorry` on its path; `#print axioms`) | T1, T2 | low | ½ leg |
| W1 | `Vinogradov2` | T0 | **high** (new counting argument) | ½ leg |
| W2 | `Quadratic` | T0 (uses `coprime_approx` of W1; state it first) | **highest** (residue classes, logarithm, square root) | 1 leg |
| W3 | `Expo2`, `WeylLow/Main`; `low_C`: **stage 2 complete** | W1, W2 | low | ½ leg |
| D1 | `Dyadic/Level` | T0 | medium | ½ leg |
| D2 | `Dyadic/Big` (copy), `Dyadic/Generic` | T0 | low, tedious | ½ leg |
| D3 | `Dyadic/Main`: `low_C_dy`: **stage 3 complete** | D1, D2, T2, W3 | medium | ¾ leg |
| TA | independent rebuild and audit of the statements against §2.1, §1.5 and `LEANC/BLUEPRINT.md` §2 | each stage | | |

Order with two builders: T0 alone; then {T1, T2, T3} ∥ {W1, W2}; then W3; then D1 ∥ D2; then D3. Before W1/W2
start, an independent paper check of §1.3–§1.5 (one checker, an hour) is worth more than a leg. Total ≈ 3¾
legs for stages 1–2 (1¾ + 2), ≈ 1¾ more for stage 3.

## 6. Risks and open choices

**Risks, most serious first.**
1. **The new paper proofs have one reader.** §1.3 (the count by m_h), §1.4 (the class sum (i), Claim R, the
   square-root step) and §1.6 (the class exponent) were checked numerically only. A flaw in §1.4 would cost
   g′₂ = 8 (fallback: d = 2 by the step with V′, exponents (·, 2, ·, 6), g = 10 at d = 2 and 38, 142 at d = 3, 4).
2. **`quad_main` in Lean**: sums over h < M split by h mod q, a bijection of residues, harmonic numbers,
   `Real.sqrt`, and a logarithm inequality with explicit constants. Nothing of it was compiled.
3. **Stage 3 duplicates ≈ 470 lines of the core** and its statement depends on the copied half being used only
   through fields that `CoreHypD` has; the m-doubling of §2.3 makes D 3.5 times larger. If the director prefers
   no duplication, the alternative is to split `CoreHyp` in a new version of the core (then both old packages
   would be re-proved against it: not allowed by this brief).
4. Statement drift: `lowParams` uses natural division (`(k + 1) / Nat.log 2 b`), `Nat.clog b w` at small w,
   `k - 1` in ℕ; the audit should recompute one row of the D table from the Lean definitions (`decide` on
   `lowParams` is impossible because of `lam`; use prime powers and `lam_prime_pow`).
5. `hb2` (2^(2a+c+4) ≤ b) is a separate hypothesis; for d ≤ 4 it follows from (K_k) but that is not proved.

**Open choices.** O1: stop after stage 1 (cheapest, already a factor 2.5–2.8), after stage 2, or go to stage 3.
O2: state the theorem for all k (designed) or fix k = 4 for a headline (`b ≥ 2^59, 2^363, 2^1845`; a corollary
by `norm_num` on (ln b + 4)^(4g′) ≤ b³ needs a numerical bound for ln b: `Real.log_two_lt_d9` and monotonicity).
O3: D with ⌈λ_bK₁⌉ (designed; small for prime powers) or with the crude index K₁(L + 1) (then `Exact/Lambda` is
not needed). O4: whether to take lever §1.9.1 (f′₂ = 3) as a fourth stage.

**Not settled.** Whether e_d can be reduced (§1.9.4); the lowest g for d ≥ 3 by any elementary argument;
whether "w ≥ b implies the range conditions" holds for the new parameters (it depends on k); timings of
`decide` for `lowExpo_table` beyond d = 4.

## Appendix A. The final statements, verbatim from the compiled `ScratchT/Defs.lean`

(Inside `namespace DigitSum`, `open Finset WeylTop Polynomial`; `lam`, `cen`, `height`, `nu`, `RP`, `U` are the
finished packages'. `low_C_written` is the same statement with `gE d`, `expA d`, `expC d`, `expE d`, `expF d`;
`low_C_dy` the same with `gD d := lowE d + lowF d`, `lowParamsD`, and `hb3 : 5 * 2 ^ (2 * lowA d + lowC d + 4) ≤ b`.)

```lean
structure LowParams where
  (k₂ m K₁ K₂ Y D W : ℕ)

noncomputable def lowParams (e f k b a' κ₀ A : ℕ) : LowParams :=
  let k₂ := (k + 1) / Nat.log 2 b + 1
  let m := a' + κ₀ + 2 * A + 3 + k₂
  let K₁ := e * k * m + a' + 1
  let K₂ := f * k * m + κ₀ + 1
  let Y := (k - 1) * m + a' + κ₀ + 2 * A + 4
  let D := ⌈lam b * K₁⌉₊ + 2 * K₁ + K₂ + A + Y + 2
  { k₂ := k₂, m := m, K₁ := K₁, K₂ := K₂, Y := Y, D := D,
    W := 2 * D + 17 * (K₁ + 2) * Y * (Nat.log 2 b + 1) }

def gL (d : ℕ) : ℕ := 2 * WeylLow.lowE d + WeylLow.lowF d

theorem low_C (d : ℕ) (hd : 2 ≤ d) (k : ℕ) (hk : 2 ≤ k) (b : ℕ)
    (hK : (Real.log b + 4) ^ (k * gL d) ≤ (b : ℝ) ^ (k - 1))
    (hb2 : 2 ^ (2 * WeylLow.lowA d + WeylLow.lowC d + 4) ≤ b)
    (P : ℤ[X]) (hdeg : P.natDegree = d) (hlead : 0 < P.leadingCoeff)
    (hpos : ∀ n : ℕ, 0 ≤ P.eval (n : ℤ))
    (a' : ℕ) (ha' : P.leadingCoeff ≤ (b : ℤ) ^ a')
    (m : ℕ) (hm : (d * height P) ^ 2 ≤ m) (m₁ : ℕ) (hm₁ : m₁ ≤ 1)
    (w : ℕ) (hw : w = (Nat.digits b (P.eval (m : ℤ)).toNat).length)
    (A : ℕ) (hAdef : A = max 1 (Nat.clog b w))
    (D : ℕ) (hD : D = (lowParams (WeylLow.lowE d) (WeylLow.lowF d) k b a' 1 A).D)
    (hW : (lowParams (WeylLow.lowE d) (WeylLow.lowF d) k b a' 1 A).W ≤ w)
    (C : ℝ) (hC0 : 0 ≤ C) (hC : C ≤ 0.33 * Real.sqrt (Real.log w))
    (s : ℤ) (hs : |s - cen b w| ≤ C * b * Real.sqrt w)
    (hlam : (C + 1) * D / Real.sqrt w ≤ 1 / 1000) :
    let count := ((Ico m₁ (m₁ + m)).filter fun n : ℕ =>
      ((Nat.digits b (P.eval (n : ℤ)).toNat).sum : ℤ) = s).card
    (∃ η : ℝ, |η| ≤ ((b : ℝ) - 1) / m ∧
        ((b : ℝ) - 1) * nu b P m₁ m s = RP b P s * (1 + η)) ∧
    (RP b P s = 0 → count = 0) ∧
    (RP b P s ≠ 0 → ∃ ϑ : ℝ,
        |ϑ| ≤ 25 * (C + 1) * D / Real.sqrt w + 0.45 * (w : ℝ) ^ (-(1 / 3 : ℝ)) ∧
        (count : ℝ) = m * ((b : ℝ) - 1) * nu b P m₁ m s * U b w s * (1 + ϑ))
```

Notes for the audit: `(Real.log b + 4) ^ (k * gL d) ≤ (b : ℝ) ^ (k - 1)` is (K_k) with natural exponents
(`k - 1` is a natural subtraction, harmless as `2 ≤ k`); `gL 2 = 8`, `gL 3 = 34`, `gL 4 = 134` by
`lowExpo_table`; `A` is ⌈log_b w⌉ for w ≥ 2; `count`, `w`, `nu`, `RP`, `U`, `cen`, `height` are as in `theoremC`.

## Appendix B. Names

Checked with `#check` on eventeo (`ScratchT/Probe.lean`, `ScratchT/Names.lean`), all exist: `Int.gcd_div_gcd_div_gcd`,
`Nat.count_modEq_card`, `Nat.lt_mul_div_succ`, `Real.log_two_lt_d9`, `Finset.card_eq_sum_card_fiberwise`,
`Finset.sum_fiberwise`, `Nat.pow_log_le_self`, `Nat.lt_pow_succ_log_self`, `Nat.div_mul_le_self`,
`Nat.log_mono_right`, `harmonic_le_one_add_log`, `Real.log_le_sub_one_of_pos`, `Real.log_mul`, `Real.log_pow`,
`Real.sqrt_le_sqrt`, `Real.le_sqrt`, `pow_le_pow_iff_left₀`, `Nat.le_induction`, `le_smul_ceilDiv`,
`Nat.pow_pred_clog_lt_self`, `Real.rpow_le_rpow_of_exponent_le`; of the finished packages: `distInt_neg`,
`rho_pow`, `crude_term`, `lam_prime_pow`, `height_spec`, `theoremC_core`, and the 31 names of `Probe.lean`
(`polyData_C`, `count_eq` are in `DigitSumCore.PolySize`; `M_ge_sq`, `w_ge_sq`, `S_le` in
`DigitSumExact.TheoremB`). Private in the core, hence to be copied where needed: `shell_point`, `gJ`,
`prod_gJ`, `range_split`, `disj_split`, `prod_le_pow_of_blocks` (`Core/Compare`), `avg_mul_left` (`Core/Generic`).
