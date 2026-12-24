# Referee report on W3/TL-2Q.md (id tl2q-ref)

*Independent referee, working alone. Started 07:05:48 UTC 2026-12-24 (`date -u`). Working files `W3/tl2q-ref/`.
Labels: [P] proved (every step checked here), [C] computed (program and range named), [J] judgement, [L] taken from
elsewhere unchecked. "S3" = Section 3 of the outside paper (read in `2026-11-external/zeolite-nice3-1223/paper/
Conjecture_3.md` l. 127–183), steps numbered as in `Z3/REFEREE-P2.md` §2.1.*

## State and next step

(Written 07:16:01 UTC 2026-12-24, `date -u` in the call that confirmed nothing runs.) **Complete.** Nothing of mine
runs anywhere. One M4 run: `run1.sh` in `~/claude/w3-tl2q-ref/`, PID 8837, started 07:12:25 UTC (`date -u` in the
same call; busy count 1 read in the call before), finished before 07:14:22 UTC (`run1.done`); `ps -p 8837` empty at
07:16:01 UTC. eventeo not used. Outputs copied to `W3/tl2q-ref/`.

## Verdict table

| statement | verdict |
|---|---|
| Proposition A (i)–(iii) (§3.1) | **correct as stated** [P]; one unstated fact (r₀ ≢ 0 mod q at every node, needed for "r₀ invertible mod q") holds because digit 0 already excludes r ≡ 0 mod q. Also brute-force checked [C]. |
| Corollary A (§3.1) | **correct as stated** [P]. Exact decomposition reproduced at b = 10, 14, 22 (j ≤ 10), 26 (j ≤ 5), 34 (j ≤ 4) [C]. |
| Lemma F (§3.2) | **correct after a small repair**: the first two sentences are right [P]; the last clause "survival fraction at least 2^(−m), not ≤ b^(−k/2)" is false at b = 10, 14 (2^(−m) < b^(−⌈m/2⌉/2) when b ≤ 16); true for b ≥ 22. Repair: restrict that clause to q ≥ 11 or drop it (ξ₀ alone refutes S3 step 6). |
| paragraph after Lemma F ("failure of substance") | **the chain-failure part is right, the evidence cited is the wrong quantity** [J]: see D3. |
| Theorem R step (1) (Fourier side of Π*) | **correct** [P]. |
| step (2) (survivors mod q^β, ≤ 2q^(β/2)) | **correct**, every case [P]. |
| step (3) (TV estimate, S3 steps 2–5) | **correct reading**: none of S3 steps 2–5 uses that b is a prime power [P for each fact listed below; the TV estimate itself is L, refereed in `Z3/REFEREE-P2.md` for prime powers]. |
| step (4) (main term) | **correct** [P]; j ≥ n is not used in Theorem R (only in §3.4). |
| Theorem R as a whole | **correct as stated, given L** (S3 steps 2–5) [P otherwise]. |
| Corollary R, first display q_d/p_d = (q_j/p_j)(1 + η) + E_d | **correct** [P]; the remark "q^(−(k+1)/2) ≤ 2^(k/2)·b^(−(k+1)/2)" is off by √2 (it is = 2^((k+1)/2)·b^(−(k+1)/2)); constants only. |
| Corollary R, recursion display T_d/M_d = (T_T/M_T)∏(1 + η) + O(b^(−T/300)) | **correct after a named repair** (D1): needs the partial products ∏(1 + η) bounded; unconditionally 1 + η can be as large as 1/ḡ. Step count "≤ 13 ln(d/T) + 2" is false at T = 12 (D5). |
| Corollary R, "(PE) ⇒ tail law" | **wrong as stated for form (a)** (D2): η = o(1/log b) gives T_d/M_d = 1 + o(1), not 1 + O(1/b); form (a) needs Σ_steps |η| = O(1/b) and T ≥ 300. The fixed-depth estimate the author leaves [J] is supplied here [P] (Lemma Z, §2). |
| Corollary R, "tail law ⇒ (PE)" and "equivalent" | the converse is **correct** and gives more (η = O(1/b) per pair); **"equivalent" is the wrong word** (D2): strong tail law ⇒ (PE) ⇒ weak tail law. Equivalence holds for the product form ∏(1 + η) = 1 + o(1) (resp. 1 + O(1/b)) along the chains. |
| the identity η_{j,1}·m_j·T_j = Par_j (§3.4) | **correct as stated** [P]; reproduced exactly at b = 10, 14, 22, 26, 34 [C]. |
| twin recursion (i), (ii), (iii) (§3.4) | **correct as stated** [P]; Lemma V (a), (b), (d) used exactly as stated there (j ≥ 2 respected). Identity (iii) checked node by node by my own program: 0 violations in 4,381 (b = 14, depths 2–5), 26,194 (b = 22, 2–4), 67,844 (b = 26, 2–4), 12,070 (b = 34, 2–3) unit nodes [C]. |
| consequence (a) | **correct** [P]. |
| consequence (b) | **the two averages are correct** [P]; the reduction "(PE) at (j, n) reduces to (j − 1, n + 1) … a hierarchy" that follows is a heuristic and should carry [J] (§3.4 is headed [P, C]). |
| §3.5 "route stops" | **fair** [J]; the line statement is right [P]. |
| §3.6 "lower bounds: what exists" | **incomplete** (D4): the Bonferroni bound the author leaves unwritten is a few lines; with it T_k/M_k = 1 + O(k²/b) for every k [P, Lemma Z]. |
| data §1.2–§1.4 | every value I recounted agrees, except two last-digit rounding slips (D7); one observation contradicts its own table (D6). |

## 1. What Theorem R rests on that is not proved in this program

- **[L] S3 steps 2–5** (offset comparison, torus coding, energy bound, Fejér smoothing): the total-variation bound
  TV(L(a, C(x)), Unif((ℤ/B)³)) ≤ C·b^(−m/16+o(m)). Refereed in `Z3/REFEREE-P2.md` §2.1 items 2–5 for prime powers; I
  read each step in the paper (l. 142–158) for the facts about b it uses (list in §3 (c) below) and found none that is
  prime-power specific, but I did not re-derive the estimate.
- Everything else in Theorem R (steps 1, 2, 4, the sign identity of S3 step 7, the Cauchy–Schwarz) I checked [P].
- **(PE) itself** is not proved (the author says so).

## 2. Lemma Z (supplied by the referee) [P]: the fixed depth at b = 2q

**Lemma Z.** Let b = 2q, q ≥ 5 prime, k ≥ 1. For N uniform mod b^k, each pair of the 2k letters (digits 0..k−1 of
N², N³) coincides with probability < 6/b. Hence T_k/b^k ≥ 1 − 6k(2k − 1)/b, and, since 1 ≥ p_k ≥ 1 − k(2k − 1)/b,

  1 − 12k²/b ≤ T_k/M_k ≤ (1 − 2k²/b)^(−1)   (2k² < b).

*Proof.* Write u = N mod b and t_i for digit i of N; the t_i are independent and uniform. For i ≥ 1, with R = N mod b^i,
digit i of N² is (⌊R²/b^i⌋ + 2ut_i) mod b and digit i of N³ is (⌊R³/b^i⌋ + 3u²t_i) mod b (binomial expansion; 2Rt ≡ 2ut,
3R²t ≡ 3u²t mod b; the higher terms carry a factor b^i). A letter at position i ≥ 1 against any letter at a lower
position (a function of N mod b^i): for fixed N mod b^i the number of t_i hitting a given value is ≤ gcd(2u, b), resp.
≤ gcd(3u², b). Over u: gcd(2u, 2q) = 2 except u ∈ {0, q} (= b), so the mean is (2(b − 2) + 2b)/b < 4; gcd(3u², 2q) ≤ 2
except u ∈ {0, q} (≤ b), mean < 4. Square against cube at the same position i ≥ 1: their difference is
const + u(2 − 3u)t_i; u(2 − 3u) is odd for odd u and even for even u, so gcd(u(2 − 3u), 2q) ≤ 2 unless q | u(2 − 3u),
i.e. u ∈ {0, q} or u ≡ 2·3^(−1) (mod q) (four residues, q ≥ 5), where it is ≤ b: mean < 2 + 4 = 6. Position 0: four
residues (r ≡ 0, 1 mod q), probability 4/b. Union bound over the k(2k − 1) pairs. ∎

This is exactly the "fixed-depth estimate T_T/M_T = 1 + O_T(1/b)" that Corollary R needs and leaves as [J] (TL-2Q
l. 328–330), and the Bonferroni bound that §3.6 says is "not written here". With it, the [J] in Corollary R's first
implication disappears; what remains there is D2.

## 3. Item 1: Theorem R and Corollary R, step by step

**(a) Step (1)** [P]. ℤ/B ≅ ℤ/2^m × ℤ/q^m; W mod 2^m q^k = (W mod 2^m, W mod q^k). A character e(ξ·W), ξ = (u, v)/B,
factors through W mod 2^m q^k iff ξ ∈ ((1/(2^m q^k))ℤ)², i.e. q^(m−k) | u and q^(m−k) | v. If not both hold,
min(v_q(u), v_q(v)) < m − k and the reduced denominator has v_q ≥ k + 1. |F*| ≤ 1 since φ_σ, Π*φ_σ ∈ [0, 1]; Σ|F̂*|² ≤ 1.
Π* refines Π_k (W mod b^k is a function of W mod 2^m q^k), as needed.

**(b) Step (2)** [P]. The z-mean over a complete system mod B is 1[ξ·(2a, 3a²) ∈ ℤ]. With ξ = (u′, v′)/Q primitive and
q^β ‖ Q, survival implies q^β | a(2u′ + 3v′a), and (u′, v′) ≢ (0, 0) mod q. Case q | v′: q ∤ u′, 2u′ + 3v′a ≡ 2u′ is a
unit (q odd), only a ≡ 0 mod q^β. Case q ∤ v′: 3v′ is a unit (q ≥ 5), condition q^β | a(a − a*). Solutions with
v_q(a) ≥ ⌈β/2⌉: at most q^(⌊β/2⌋) residues. Solutions with e = v_q(a) < β/2: v_q(a − a*) ≥ β − e > e forces
v_q(a*) = e (a single e) and a ≡ a* mod q^(β−e), q^e ≤ q^(⌈β/2⌉−1) residues (this also covers a* ≡ 0 mod q^β, where only
the first kind exists). Total ≤ q^(⌊β/2⌋) + q^(⌈β/2⌉−1) ≤ 2q^(β/2) for both parities of β. a mod q^β is uniform since
q^β | B. The claim holds in every case.

**(c) Step (3)**: which facts about b S3's steps use, and whether they hold at b = 2q [P for each fact]:

| S3 step | facts about b used | at b = 2q |
|---|---|---|
| 1 step identity | B \| P | yes |
| 2 wrapping | B⁴/P ≤ b^(−m) (r ≥ 5m), B \| P | yes |
| 3 torus coding | none | yes |
| 4 energy | complete mean mod P of a quadratic phase: \|mean\|² ≤ gcd(6lv, P)/P (any modulus); gcd(6lv, P) ≤ 6 gcd(l, P) gcd(v, P) (any P); Σ_{t≤X} gcd(t, P) ≤ X τ(P) (any P); l = 0 terms vanish since 2HY < P (r ≥ 5m) | yes |
| 5 smoothing | τ(P) = b^(o(m)) uniformly in m | τ((2q)^r) = (r + 1)², and 2 ln(5m + 6)/(m ln b) → 0 uniformly: yes |
| 6 centered estimate | Q ∤ b^k ⇒ Q > b^k (prime power) | **fails** (Lemma F); replaced by step (2) |
| 7 sign identity, projection | none (exact identity on labels) | yes; main term changes (step (4)) |
| 8 normalisation | p_d ≥ e^(−2d) for 2d ≤ b | yes |
| 9 fixed depth | prime-power root count of digit 0 and fibres | redone at 2q by Lemma Z |

So "nothing prime-power-specific in steps 2–5" is right. Also Cauchy–Schwarz against |S⁺_σ| ≤ 1 and the replacement of
(a, C) by the product law (|E_z F*|² ∈ [0, 1] is a function of (a mod B, C)) are base-free [P].

**(d) Step (4)** [P]. Given W mod b^k = L, W = L + b^k·U with U ∈ [0, b^(m−k)); W mod 2^m fixes q^k·U mod 2^(m−k), hence
U mod 2^(m−k) (q odd), and leaves U mod q^(m−k) free: the upper part is uniform on the q^n integers of [0, b^n) in one
class mod 2^n, independently in the two coordinates. Averaging the signs (Fubini over U′, then the exact label identity)
gives 4^d·E_σ[S⁺_σ·Π*φ_σ] = 1[N mod b^j ∈ N_j]·g_n(U(N mod b^j); class). The class is
(⌊N²/b^j⌋ mod 2^n, ⌊N³/b^j⌋ mod 2^n) = cl_n(v, s), N = v + b^j s, d = j + n. ⌊N²/b^j⌋ = ⌊R²/b^j⌋ + 2Rs + b^j s² and
⌊N³/b^j⌋ = ⌊R³/b^j⌋ + 3R²s + 3Rb^j s² + b^(2j)s³: both mod 2^n depend on s mod 2^n only, **with or without j ≥ n**; s is
uniform mod b^n, hence mod 2^n. Averaging gives q_j·Γ_{j,n}. ḡ_{j,n} = (b − 2j)_(2n)/b^(2n) = p_{j+n}/p_j: right. The
condition j ≥ n plays no role in Theorem R; it is used only for the line structure of §3.4 (and holds along the
recursion anyway, j ≥ 5m ≥ n).

**(e) Corollary R.**
- First display: q_jΓ/p_d = (q_j/p_j)(Γ/ḡ) since p_d = p_j·ḡ_{j,n}. Correct. Error arithmetic: 2q^(−(k+1)/2) =
  2·2^((k+1)/2)·b^(−(k+1)/2) (the report writes 2^(k/2), a √2 slip) is ≪ b^(−m/16) for large b, so the step error is S3's
  b^(−m/32+o(m)). "≤ b^(−d/300) once ln b exceeds an absolute constant": true, but the threshold is not the ≈ 3,000 of
  `Z3/REFEREE-P2.md` §3 near d = T = 12: that arithmetic assumed m ≥ d/7 (d ≥ 42); at d = 17, m = 2 one needs
  (2/32 − 17/300)·ln b ≥ 17·ln(4e²), i.e. ln b ≳ 9,900 [P, arithmetic]. Constants only.
- **D1 (recursion display).** Telescoping a_i = a_{i+1}(1 + η_i) + E_i gives
  a_0 = a_N∏_i(1 + η_i) + Σ_i E_i∏_{l<i}(1 + η_l). The display drops the partial products. Unconditionally only
  0 ≤ 1 + η_{j,n} ≤ 1/ḡ_{j,n} is known (g_n ≤ 1), which is exponentially large in n near 2d ≈ b. Repair: state the display
  "provided max_i ∏_{l<i}(1 + η_l) = O(1)", which holds under (PE) and under the tail law, or keep the sum explicitly.
  (S3 does not meet this because its η is 0.)
- **D2 ("equivalent", and what (PE) gives).** Under (PE) with |η| ≤ η* on every pair, number of steps N_s = O(log b)
  (T fixed): T_d/M_d = (T_T/M_T)(1 + O(η* log b)) + O(b^(−T/300)). With η* = o(1/log b) and Lemma Z this is
  T_d/M_d = 1 + o(1) (the weak tail law, enough for the existence of tail-nice residues), **not** form (a)
  1 + O(1/b): for form (a) one needs Σ_steps |η| = O(1/b) (e.g. η* = O(1/(b log b))) **and** T ≥ 300 (so that
  b^(−T/300) ≤ 1/b; the report fixes T ≥ 12). Conversely, the tail law in form (a) gives, step by step,
  1 + η = (q_d/p_d − E_d)/(q_j/p_j) = 1 + O(1/b), i.e. η = O(1/b) on every pair — stronger than (PE); the weak tail law
  gives only η = o(1). So: tail law (a) ⇒ η = O(1/b) ⇒ (PE) ⇒ weak tail law; neither arrow reverses with the same
  quantifier. "Equivalent" is right only for the product form (∏ over each chain of (1 + η) = 1 + o(1), resp. 1 + O(1/b)),
  which is a restatement of Corollary R. Repair: replace "equivalent" by the chain above, or define (PE) in product form.
- **(PE) list** (l. 333): the pairs (j, n) also include, at the last step of each chain, (T, d_last − T) where k was
  enlarged to T − r. Add them.
- **D5 (step count).** "at most 13·ln(d/T) + 2 steps from d down to T ≥ 12" is false at T = 12: d = 59 needs 24 steps
  against 22.7 [C, `steps.py`, all T < d ≤ 5000]; it holds for T = 20, 50, 300 in that range. Only N_s = O(log b) is used;
  write N_s ≤ 12·ln(d) + C_T, or take T ≥ 20.

## 4. Item 2: Lemma F and the paragraph after it

- Lemma F [P]: ξ₀ = (0, 2^(−(k+1))) lies in ((1/B)ℤ/ℤ)² (2^(k+1) | 2^m since m > k), is outside the range of Π_k
  (2^(k+1) ∤ b^k), and survives iff v₂(a) ≥ ⌈(k+1)/2⌉, fraction 2^(−⌈(k+1)/2⌉). Correct. "Every frequency with
  2-power denominator Q ≤ 2^m survives for a ≡ 0 mod Q": correct. **But** "at least 2^(−m), not ≤ b^(−k/2)": for
  ξ = (2^(−m), 0) the fraction is exactly 2^(1−m) (a ≡ 0 mod 2^(m−1)), and 2^(1−m) < b^(−⌈m/2⌉/2) for large m when b ≤ 16
  (b = 10: m = 12 gives 4.9·10⁻⁴ < 10⁻³). The clause holds for q ≥ 11 only (D8, minor).
- "So the inequality of step 6 is false at b = 2q": S3's root count √(12/Q) itself still holds at ξ₀ (2^(−⌈(k+1)/2⌉) ≤
  √12·2^(−(k+1)/2)); what fails is "Q > b^k", hence the bound √12·b^(−k/2); concretely 2^(−⌈(k+1)/2⌉) > √12·b^(−k/2) for
  k ≥ 3 at b = 10 and for all k ≥ 2 once b ≥ 14 [P]. Wording only.
- **D3 ("the failure is one of substance").** What is [P]: S3's chain bounds the F-term by 4^d·(TV + Σ|F̂_σ|²·survival)^(1/2)
  σ by σ; at b = 2q the 2-power frequencies contribute with survival ≥ 2^(−⌈(k+1)/2⌉), and 4^d·2^(−(k+1)/4) ≥ 1, so the chain
  closes only if the per-σ 2-adic Fourier mass of F_σ is below about 16^(−d)e^(−4d). What is [J]: that this mass is not
  that small. I agree [J] (for a σ whose negative set is unbalanced in parity, conditioning on parities moves the mean of
  φ_σ by a constant factor, and mean(φ_σ)² is about 16^(−m) ≫ 16^(−d)), but **the evidence cited (§1.3–1.4) measures a
  different quantity**: Par_j and η_{j,n} are averages over σ, x and the nodes, and by Theorem R the averaged S3 F-term is
  exactly q_j·ḡ·η_{j,n} + (F*-term). In the data η is 10⁻³–10⁻⁴ from j = 3 on, i.e. the averaged F-term is *small*
  there, and S3's conclusion (q_d/p_d ≈ q_j/p_j, the flat ratio) holds numerically. Correct statement: S3's *proof* fails
  at b = 2q for a reason of substance (the Cauchy–Schwarz chain cannot absorb the 2-adic mass); S3's *conclusion* is not
  contradicted, and whether it holds is exactly (PE). §0's bullet labels this whole paragraph [P] and adds "which it
  does not in the data": relabel [P] for Lemma F and the chain arithmetic, [J] for the mass, and drop the data clause.

## 5. Item 3: Proposition A, Corollary A, Par identity, twin recursion

- Prop. A (i) [P]: d₂(t) = c + 2(r₀t mod q) as residues mod 2q; r₀ invertible mod q because a node has r₀ ≢ 0 mod q
  (digit 0 excludes r ≡ 0, 1 mod q) — **unstated in the report, true**. Each value of E_{Π₂} taken twice; d₃″ uniform; avoid
  2j + 1 values. (ii): r₀ = 2σ ≢ 0 mod q likewise; d₃″ uniform on E_{Π₃}; avoids U ∪ {d₂} with probability
  (f_{Π₃} − [Π₂ = Π₃])/q. (iii): both identities exact. Brute force [C, `propA.py`]: the average over c″ (all of ℤ/b, resp.
  E_{Π₃}) of the actual child count equals A(v) at all 3,281 nodes of depth 1–4 at b = 14 and 320 nodes of depth 1–2 at
  b = 22.
- Corollary A [P]: telescoping; T_1 = b − 4 (r²(r − 1) even always, ≡ 0 mod q iff r ≡ 0, 1), M_1 = b − 1.
- Par identity [P]: at n = 1, unit v: cl_1(v, s) = (Π₂, Π₃ + s) mod 2 (j ≥ 1), lifted average f_{Π₂}(b − 2j − 1)/(2q²) =
  A(v)/b; even v: R even, so both parities fixed, g_1 = f_{Π₂}(f_{Π₃} − [Π₂ = Π₃])/q² = A(v)/b; ḡ_{j,1} = m_j/b. Hence
  η_{j,1}·m_j·T_j = Par_j, and the displayed expansion of Par_j (f_{Π₂} − (f₀ + f₁)/2 = (−1)^(Π₂)(f₀ − f₁)/2) is right.
- Twin recursion [P]: (i) A-child adds two letters of parity π: Δ changes by −2(−1)^π; B-child one of each. (ii) uses
  Lemma V (a) (cube letter has parity π iff t ≡ c + c′ = s mod 2, "type A") and Lemma V (d) (j ≥ 2; Π₂(child) = 0 iff
  d₂(t) ≡ a + 2t mod 4, a = (c + 2c₁) mod 4) exactly as stated in `W3/P1T-SMALL-PRIMES.md` §3.1 (refereed proved as
  stated); κ = (a + 2s) mod 4 is the κ of its Lemma W4. χ is well defined (ℓ ≡ κ ≡ π mod 2). (iii) is (i)·(ii) summed.
  Consequence (a): the twins share ℓ (Lemma V (b)); the pair gives χ(ℓ)(Δ_P − 2(−1)^π) − χ(ℓ)Δ_P. Consequence (b): with c′
  uniform in its parity class (s, κ, Δ_P fixed), the A-twin of ℓ is a child with probability (f_π − 1)/q, the B-twin with
  f_{π′}/q: E X_A = (g − h)(f_π − 1)/q, E X_B = (g − h)f_{π′}/q. Correct. The paragraph after (b) (n = 2 statement at
  depth j, a hierarchy down to the root) is a heuristic: label [J] (D9).

## 6. Item 4: §3.5 and §3.6

- §3.5 [J, agree]: the line statement is right [P] (odd a: z ↦ (2az, 3a²z) mod 2^(m′+n) is injective, 3a² odd). The
  route-stops judgement is fair: for odd a a primitive 2-power frequency survives only for a few classes of a (the
  count of step (2) with p = 2), so the obstacle is quantitative — any 2-adic saving is at most 2^(−(m′+n)/2), against the
  4^j loss of the sign trick that any S3-type treatment of Σ_{v∈N_j} incurs. I see nothing provable there that the author
  missed.
- §3.6 **(D4)**: "Bonferroni … only after a pair-collision count … not written here [J]" — the count is Lemma Z above, a
  few lines; it gives T_k/M_k = 1 + O(k²/b) for every k, so the tail law holds unconditionally in the weak form for
  k = o(√b), and gives the fixed depth for Corollary R. The section should state this [P].

## 7. Item 5: the recount [C]

**My counter** `W3/tl2q-ref/rc.c` (C, written here; shares nothing with `W3/tl2q/`, `W3/pt2/`, `W3/pt2-ref/` but the
definition of a node; I did not open `tl.c`, `tlbig.c`, `tlpe.c`, `ptree.c`, `tally.c`, `rref.c`). It does a DFS on
residues R mod b^j and takes every digit straight from N², N³ mod b^(j+1) (128-bit), with no slope formula; per depth
it prints T, U, E, the integer sums Σ f_{Π₂}(b − 2j − 1) (unit), Σ 2f_{Π₂}(f_{Π₃} − [Π₂ = Π₃]) (even), and the child
counts; it also checks identity (iii) of §3.4 per unit node, with Π₂(child) read from the child's own square.
`rana.py` forms M_k, Par_j = ΣA − m_jT_j, Off_j = T_{j+1} − ΣA and η_{j,1} = Par_j/(m_jT_j) as exact fractions and checks
T_{j+1} = m_jT_j + Par_j + Off_j exactly (true at every j). Runs: b = 10 (K = 5), 14 (K = 7) on ivory (instant);
b = 22 (K = 11, full), 26 (K = 6), 34 (K = 5) on the M4 (run1, under two minutes). Outputs `rc_<b>_<K>.txt`,
`rana_out.txt`.

**Reproduced exactly** (T_k, U_k, E_k as integers; ratios to the printed digits):
- §1.2 row b = 10 (all five depths), b = 14 (all seven), b = 22 (all eleven, T/M, unit and even rows of the full-tree
  table), b = 26 k ≤ 6 (T/M, unit, even), b = 34 k ≤ 4 (T/M); θ_b and ε_b·b at b = 10, 14, 22, 26. My T_k at b = 26,
  k ≤ 6, equal the record's `W3/pt2/tree_26.txt` (22, 477, 8,501, 124,182, 1,460,388, 13,485,392). From the record's tree
  (not recounted) the b = 26 ratios for 7 ≤ k ≤ 13, T_13 = 146,416,039, M_13 = 162,541,964.05, ratio 0.90079 and
  T_1P_13/M_13 = 2.66·10⁵ are as reported (`rec26.py`). New: b = 34, k = 5: T_5 = 9,662,240, T_5/M_5 = 0.92260.
- §1.3: every b = 22 row (j = 1, 2, 3, 5, 7) and every b = 26 row with j ≤ 4, all six numbers each.
- §1.4 η_{j,1}: b = 22 j = 1, 2, 4, 5; b = 26 j = 1–5; b = 34 j = 1–4; the unit/even split at b = 26 j = 2 and b = 14 j = 5.
- twin_check node counts (1,621; 2,341; 4,574; 12,070) and 0 violations, extended (above).
- C = 0.74 from b = 14 on (attained at b = 22, k = 4: 0.735); 0.56 at b = 26 (k = 3: 0.555); b = 10 needs 1.67 at k = 3.

**Not reproduced (rounding slips, D7):** §1.4 b = 22, j = 3: η_{3,1} = −1226/500520 = −0.002449, printed −0.0025 (the
author's own `tlpe_22_7.txt` gives −0.00245); §1.2 full-tree table b = 26 unit, k = 6: U_6 = 6,873,932 (the author's
count too), U_6/(M_6/2) = 0.918046, printed 0.9181.

**Not tested:** b ≥ 38 (except 34), η_{j,2} and ρ_{j,n}, the per-residue ratios at b = 26 (`agg26.py`), §1.3 b = 46,
the record's d4 files, run3.

## 8. Item 6: wording of §0 and §2

- **D6.** §1.2: "ε_b > 0 at every q ≡ 1 (mod 4)" — the table's own row b = 10 (q = 5) has ε_b·b = −0.91. Restrict to
  b ≥ 26 or say "except b = 10". The sign rule is an observation [C], correctly not claimed more.
- §0 first bullet: "for every b = 2q with an exact tree (full depth at b = 10, 14, …) the ratio is flat in k from depth
  2–3 on" — false at b = 10 (0.83 at k = 3, 0.61 at k = 5); §1.2 itself calls b = 10, 14 noisy. Exclude them in §0.
- §0 fourth bullet labelled [P] with "which it does not in the data": see D3.
- §0 fifth bullet and §3.3: "equivalent (up to S3's error terms)" with o(1/log b): see D2. "(PE) is not proved": stated.
- §2: "Conjecture TL2Q [C in the ranges of §1.2, J beyond]": a statement with "there is an absolute C, every q" is [J]; the
  observed constants are [C]. "What the data exclude … form (b)": data at b ≤ 194 cannot exclude an asymptotic form;
  "do not support" is the right verb. "(S3's prime-power error b^(−1/2) is attained only for even exponents,
  `Z3/REFEREE-P2.md` §6)": the source says it is attained for e even; for odd e, T_1 = b − 1 − p^((e−1)/2) still gives a
  deviation √(b/p)/b = Θ(b^(−1/2)) for fixed p, so "only" is wrong (D10, outside the 2q claims).
- §2 "Range" and the product-bound formula [P]: checked; e^(0.0468b) at k = b/5 and the b = 26 number reproduced.
- §0 "Proved [P] (§3.1)" and "(§3.4) a twin cancellation": correctly labelled.

## 9. Defects (place, repair)

| # | place | defect | repair |
|---|---|---|---|
| D1 | §3.3 Cor. R, recursion display | partial products ∏(1 + η) dropped; not bounded unconditionally | add "if the partial products are O(1)" (true under (PE) and under the tail law), or keep Σ_i E_i∏_{l<i}(1 + η_l) |
| D2 | §0 bullet 5, §3.3 Cor. R | (PE) [o(1/log b)] gives 1 + o(1), not form (a); tail law gives η = O(1/b); "equivalent" wrong; T ≥ 12 too small for O(1/b) | write: tail law (a) ⇒ η = O(1/b) ⇒ (PE) ⇒ weak tail law; form (a) from Σ|η| = O(1/b) with T ≥ 300 |
| D3 | §3.2 last paragraph, §0 bullet 4 | data cited measure the averaged η (small), not the per-σ Fourier mass; the whole bullet labelled [P] | relabel ([P] Lemma F + arithmetic, [J] the mass), drop "which it does not in the data", say S3's conclusion is not contradicted |
| D4 | §3.6, Cor. R l. 328 | fixed-depth estimate and Bonferroni bound left [J]/unwritten | insert Lemma Z (§2 here) [P] |
| D5 | §3.3 l. 322 | "≤ 13 ln(d/T) + 2 steps, T ≥ 12" false at T = 12 (d = 59: 24 > 22.7) | N_s ≤ 12 ln d + C_T, or T ≥ 20 |
| D6 | §1.2 l. 104 | sign observation contradicted at b = 10 | "from b = 26 on" |
| D7 | §1.4 table, §1.2 table | two last-digit rounding slips (−0.0025 → −0.0024; 0.9181 → 0.9180) | correct the digits |
| D8 | Lemma F last clause | false at b = 10, 14 | restrict to q ≥ 11 or delete |
| D9 | §3.4 after (b) | heuristic reduction under a [P, C] heading | label [J] |
| D10 | §2 l. 192 | "attained only for even exponents" stronger than the source and false | "attained for even exponents" |
| D11 | Cor. R l. 321 | 2^(k/2) should be 2^((k+1)/2); "absolute constant" ≈ 10⁴ near d = 17, not 3·10³ | correct; constants only |
| D12 | §3.3 (PE) list | landing pairs (T, d − T) missing | add them |
| — | Prop. A proof | "r₀ invertible mod q" unjustified (true: r₀ ≢ 0 mod q at every node) | one clause |

None of these touches Proposition A, Corollary A, the Par identity, the twin recursion, or Theorem R's inequality itself.

## 10. Not covered

§4 (what it would give: the paper's §§4–17 readings) — not refereed. The [L] TV estimate of S3 steps 2–5 — not
re-derived (only its use of b). η_{j,2}, ρ_{j,n} and `tlpe.c`'s lifted sums for n = 2 — not recomputed. Bases b ≥ 38 and
the run3 extension — not recounted. The per-residue claim at b = 26 (§1.2) — not tested.

## 11. Hygiene

ivory: one small compile (`cc -O2 rc.c`, `TMPDIR` = `W3/tl2q-ref/tmpcc`, folder removed), Python checks of a few seconds
under `nice -n 19 ionice -c3`, `ulimit -v 1500000`, `timeout`, one at a time; load read at 07:12 (0.42) and 07:15 (0.65).
M4: busy count 1 read in a call of its own, then run1 (PID 8837, 07:12:25 UTC, `nice -n 19`, `nohup`, one process,
inside `~/claude/w3-tl2q-ref/`), finished by 07:14:22 UTC; read once after it had ended. Nothing under /tmp or /dev/shm.
**Slips:** (i) three short Python calls on ivory (`steps.py`, `rec26.py`, and the `rana.py` call for b = 22, 26, 34)
were not preceded by a load reading in the same or the previous call; (ii) one sub-second `python3 -I -c` arithmetic check
(three fractions) ran on ivory without `nice`/`ionice`/`ulimit`/`timeout`. Nothing of mine runs.
