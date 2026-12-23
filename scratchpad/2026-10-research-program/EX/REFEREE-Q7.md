# Referee report on Q7 (`EX/Q-FOURFOLD.md`): Theorem W and Corollary Q

Written 2026-12-23 16:21 UTC (from `date -u`) by an agent of this program acting as independent referee, alone. Folder
`EX/q7-ref/`, M4 folder `~/claude/exq-q7ref/`. Labels: **[P]** proved here (or re-derived here line by line), **[V]**
verified by computation (script, command, output), **[R]** read (source, place), **[S]** a source's claim, unchecked,
**[J]** my judgement. Nothing in `Q-FOURFOLD.md` or `EX/q7/` was changed.

## 0. Verdict per item

1. **Statements.** Theorem W is fully quantified and every symbol is defined [P, by reading]. It is **not** the open
   lemma of `Q-SQUARES.md` §5 but a different statement that implies it on a restricted range: same Fejér weights, same
   excluded slices r = 0, s = 0, same normalisation of F̂ and of cyclic J; stronger in F (any |F| ≤ 1) and in n
   (subintervals I(r, s), always normalised by N′, not by |I(r, s)|); weaker in range (window bounded by the two linear
   inequalities, i.e. roughly ρ + σ + κ ≤ L/5, against ρ up to L − ω(b)b/ln b in the open lemma); different error term
   (explicit poly(L log b)·b^(−θ), θ a free parameter). Corollary W gives the open lemma's exact format (absolute C, c)
   only for ρ, σ, κ ≤ L/25 and b ≥ b₁ (absolute b₁; needed to absorb poly(L log b) into b^(−cL)); the report's "with L ≍ b
   this is the open lemma" should say this. Corollary Q: quantifiers clear; see §3 for what is free.
2. **Theorem W: proved as stated.** I re-derived every step, every constant and both linear inequalities (§2). No error
   found. One notation clash (κ is both the window parameter and the smoothing transform κ(H) in Step 2): cosmetic.
3. **Corollary Q: proved with two small repairs** (§3): (a) Step 4, "Cauchy–Schwarz over r", needs the remark that the
   van der Corput bracket N₀(r) + Σ_s w_s U(r, s) is real and ≥ 0 (it equals S⁻¹Σ_m|Σ_i y_(m+qi)|²); without it the
   r-sum gives Σ_r w_r|Σ_s w_s U(r, s)|, not W·N′·|𝓛|. (b) Step 6, "Λ_u ≤ b^1.1, so the bracket is ≤ b^4.6": from Λ_u ≤ b^1.1
   one only gets b^(4.9+o(1)); the claim is true because Λ_u = 3.5 + u ln b = (4K + o(1))b, giving b^(4.5+o(1)). The
   conclusion |𝓛| ≤ b^(5−u) holds either way. Reading of "Lemma Q₂ holds in full for τ > 4/5 − ε": correct only for
   **prime** b (Q₂ also asks admissible prime powers), with b₀ = b₀(K, ε, τ), ln b₀ ≈ 64K/(τ − 4/5 + ε); "in full"
   should go. The record's relevant density is tiny (H1: c* = 5·10⁻¹⁸), so the τ form is the least useful reading; the
   strip form (only (4K + o(1))b/ln b = o(L) flat positions, but in [L − u, 1.2L − O(Kb/ln b))) is the real content.
4. **Tests:** no step fails; worst ratios ≤ 0.97 (table in §4). Theorem W itself is vacuous at every computable size
   (its error terms drop below 1 only from L = 44, 36, 33 at b = 3, 5, 7) [V].
5. **Literature:** a known method (Mauduit–Rivat / Drmota–Mauduit–Rivat double van der Corput along squares: carry
   truncation, Fourier expansion of the window, Gauss sums off the diagonal, Fourier analysis on the diagonal) made
   explicit in the base, for arbitrary bounded F, with the diagonal bound packaged as short-interval ℓ² energy of F̂.
   Not new in substance as a method [J]; new in this program as a base-explicit statement, and Corollary Q is the first
   two-sided case **in this program's record** [R: `Q-SQUARES.md` verdict 1, `REFEREE-Q3.md` line 362].
6. **Wording:** five judgements written as facts (§6).
7. **Two sentences** (§7).

## 1. The statements (item 1)

**Theorem W as I read it.** b an odd prime; L, ρ, σ, κ, δ, η, k positive integers, σ ≤ L − 1; μ = L − σ,
λ = L + ρ + 1 + κ, w = ρ + σ + 1 + κ, Q = b^w, R = b^ρ, S = b^σ, N′ = b^L − b^(L−1), j = ⌈(2w + η)/k⌉, M₀ = b^(w+δ+j),
Λ_δ = 3.5 + δ ln b; hypothesis (V): μ ≥ w + ρ + δ + j + 2 and k ≤ b^δ. F : ℤ/Q → ℂ, |F| ≤ 1, F̂(h) = Q⁻¹Σ_y F(y)e(−hy/Q),
E_T(F) = max over cyclic J ⊂ ℤ/Q, |J| = T, of Σ_(h∈J)|F̂(h)|². G(m) = F(⌊m²/b^μ⌋ mod Q) for every integer m (negative
m allowed: only m² enters). Weights w_r = 1 − r/R (1 ≤ r < R), w_s = 1 − |s|/S (1 ≤ |s| < S), W = (R − 1)(S − 1)/2.
Intervals I(r, s) ⊂ [b^(L−1), b^L) arbitrary. 𝓛 = W⁻¹Σ w_r w_s N′⁻¹Σ_(n∈I(r,s)) G(n)Ḡ(n+r)Ḡ(n+sb^μ)G(n+r+sb^μ). The
bound is the five-term sum of `Q-FOURFOLD.md` §3.1. With I(r, s) = [b^(L−1), b^L), X = ⌊n²/b^μ⌋, Y = ⌊(n+r)²/b^μ⌋ − X,
Z = 2sn + s²b^μ (mod Q), V3 turns 𝓛 into the open lemma's left side [P, re-derived: (n + sb^μ)² = n² + b^μ(2sn + s²b^μ),
and the same with n + r; V [V]: 0 failures in 618,336 exact checks including s < 0, `out_steps.txt` T1c].

**Corollary W** (k = 2w + θ, δ = η = θ, b^θ ≥ 2w + θ, the two inequalities): its error is
b^(−θ)[16w + 8θ + 5.5Λ_θ³ + Λ_θ⁴(2.9 + 2(7.5 + 4.5λ ln b)^(1/2))] + 19(1 + μ ln b)b^(−3θ/2) and
C_W = σ(7 + 2(w + θ + 1)log₂ b)(1.125(1 + ρ ln b)b + 2) [P, recomputed, §2]. "ρ, σ, κ, θ ≤ L/25 is allowed" needs
L ≥ 14 and b^θ ≥ 2w + θ in addition. C_W ≤ 3.3·σ(w + θ + 1)ρ·b·(ln b)²·(1 + o(1)) = O(L³b log²b) [P].

**Corollary Q as I read it.** K > 0, ε ∈ (0, 1/5), b prime ≥ b₀(K, ε), L = ⌈b/5⌉. Range of n: (i) any interval
J ⊂ [b^(L−1), b^L) with b^L/|J| ≤ 2b^(2/3) (so I_b, which needs b admissible and b ≥ 8); (ii) any residue class mod
q₀ = b − 1 inside such a J (so A_b, a union of such classes, by convexity). Flat factors: e(c_i d_i(n²)²/b), c_i units
mod b, i ∈ S. **Free factors:** for every position j < 2L with j ∉ S, an arbitrary function f_j : {0, …, b − 1} → ℂ with
|f_j| ≤ 1, applied to the digit of **n²** at position j (digits of n and n³ do not enter). Free factors are allowed below,
inside and above the window, on both sides of S. Condition: |S ∩ [L + εL, L + ρ* + 1)| ≥ s_K. Prime b only: Step 1 of
Theorem W uses (G3) for b prime, and the flat bound P4 is proved for b prime.

## 2. Theorem W, line by line (item 2) [P unless marked]

- **Step 0.** g(m) = F(⌊m/b^μ⌋ mod Q) is well defined on ℤ/b^λ; ĝ(H) = F̂(H mod Q)·D(H) since b^(−λ) = b^(−w)b^(−μ).
  (F1): D(h + tQ) is b^(−μ) times the DFT in t (mod b^μ) of c ↦ e(−hc/b^λ); Parseval gives exactly 1. [V: T1a error
  1.2e−14; T3 (F1) error 4.1e−11.]
- **Step 1 (carries).** C = b^(μ−δ); g♯ = g unless m mod b^μ lies in the top interval 𝔇 of length k(C − 1) ≤ kC ≤ b^μ.
  Telescoping over the four factors: ≤ 2Σ1[bad]. For each shift c, n + c runs over N′ consecutive integers and b^μ | N′
  (μ ≤ L − 1), so the bad count is ≤ (N′/b^μ)·#{x mod b^μ : x² mod b^μ ∈ 𝔇}. Character count: t = 0 gives |𝔇|;
  t = b^v t′ gives |Γ| = b^((μ+v)/2) (G3, b prime, b ∤ t′), |1̂_𝔇| ≤ b^(−μ)/(2‖t′/b^(μ−v)‖) (G1), Σ_(t′) ≤ b^(−v)(1 + (μ − v)ln b)
  (G2, odd modulus). Sum over v: ≤ (1 + μ ln b)b^(μ/2)/(1 − 3^(−1/2)), 1/(1 − 3^(−1/2)) = 2.366 ≤ 2.37. Hence
  |𝓛 − 𝓛♯| ≤ 8ε; 8·2.37 = 18.96 ≤ 19. Exceptional set: paid in the (carries) term only. [V: T2, max over **all**
  intervals 𝔇 of ℤ/b^μ, b = 3 (μ ≤ 8), 5 (μ ≤ 5), 7 (μ ≤ 4): count/(|𝔇| + second term) ≤ 0.78.]
- **Step 2.** ĝ♯ = ĝκ^k (shift = character); |φ| ≤ 1, Σ_(H≡h)|φ|² ≤ 1. The lifts H ≡ h mod Q sit at spacing b^(−μ); the
  i-th on each side has ‖t‖ ∈ [i/b^μ, (i+1)/b^μ). (F2): 1 + (1 + δ ln b)/2 + 1/(2^(k+1)k) per side, total ≤ 3.5 + δ ln b.
  (F3): index ≥ b^(δ+j) > b^δ, Σ_(i≥i₀)i^(−k−1) ≤ (i₀ − 1)^(−k)/k, i₀ − 1 ≥ M₀/(2Q); two sides ≤ (b^δQ/M₀)^k = b^(−jk)
  ≤ b^(−(2w+η)). ‖ĝ♯‖₁ ≤ Λ_δQ^(1/2), tail ℓ¹ ≤ Q^(1/2)b^(−2w−η), Σ|ĝ♯|² ≤ 1, |ĝ♯| ≤ 1. 8M₀RQ ≤ b^λ ⇔
  w + δ + j + ρ + log_b 8 ≤ μ, implied by (V) as log_3 8 < 2. [V: T3, 10 settings, k up to b^δ: (F2) ≤ 0.45 of Λ_δ,
  (F3) ≤ 0.13 of b^(−jk).]
- **Step 3.** a = H₁ − H₂ − H₃ + H₄, β = 2((H₄ − H₂)r + (H₄ − H₃)t): correct expansion of the four squares. [V: T1b, the
  expansion G(n) = Σ_H ĝ(H)e(Hn²/b^λ), error 1.3e−13.]
- **Step 4 (tail).** 4·(tail ℓ¹)·(ℓ¹)³ = 4Λ_δ³b^(−η); n-sum ≤ N′. Unique integer representative in [−M₀, M₀] since
  2M₀ < b^λ.
- **Step 5 (off-diagonal).** |a| ≤ 4M₀ < b^λ, so a ≠ 0 as an integer; q = b^(λ−v) ≥ b^λ/(4M₀), q odd so 2a/b^λ is
  reduced. Weyl: |Σ|² ≤ N_I + 2(N_I/q + 1)(N_I + q(1 + ln q)). Dividing by N′² and N′ ≥ (2/3)b^L gives the three terms;
  times Σ|c| ≤ Λ_δ⁴Q²: exponents 2w + (w + δ + j − λ)/2 = (4w + δ + j − μ)/2, 2w − L/2, 2w + λ/2 − L = (5w + μ)/2 − L;
  constants √8, (1.5(5 + 2λ ln b))^(1/2) = (7.5 + 3λ ln b)^(1/2), 1.5·(2(1 + λ ln b))^(1/2) = (4.5(1 + λ ln b))^(1/2).
  Uniform in β, hence in (r, s). The ℓ¹ mass b^(2w) is paid here and only here, against (M₀/b^λ)^(1/2) and against the
  incomplete Gauss sum b^(λ/2)/N′. [V: T4, exhaustive over a ≠ 0, β, start and length ≤ 3b^λ, b^λ ∈ {9, 27, 81, 25,
  125, 49}: worst 0.48.]
- **Step 6 (diagonal).** a = 0 as integer, H₄ = H₁ + d + e, β/b^λ ≡ 2dr/b^λ + 2es/Q, |2dr/b^λ| ≤ 4M₀R/b^λ ≤ 1/(2Q).
  (6a): ‖β/b^λ‖ ≥ 1/Q − 1/(2Q); n-sum ≤ Q; Σ|c| ≤ max|ĝ♯|‖ĝ♯‖₁³; total ≤ 1.5Λ_δ³b^(5w/2−L). (6b): weights factor
  into ω(d)·m(e); ω(d) ≤ min(1, T*/|d|) with T* ≤ 1.125(1 + ρ ln b)b^(κ+1) (b^λ/((R − 1)N′) = b^(κ+2)/((1 − b^(−ρ))(b − 1))
  ≤ 2.25b^(κ+1) for b ≥ 3); s-mass of e with valuation w − τ is (b^(σ−τ) − 1)/(S − 1) ≤ b^(−τ) (0 if τ ≥ σ); extension to
  all residues adds non-negative terms (the map (H₁, H₂, H₃) ↦ (H₁ mod b^λ, d, e mod b^λ) is injective); Cauchy–Schwarz
  on each class mod b^(w−τ); A_c ≤ a_c by Σ_(H≡h)|φ|² ≤ 1; Σ_c a_c a_(c+d) = Σ_h|F̂(h)|²Σ_(i<b^τ)|F̂(h + d + ib^(w−τ))|²,
  so the b^τ translates cancel the slice weight b^(−τ): (6b) ≤ σΞ. Dyadic shells: centre ≤ 3E′_(T₁), each of
  ≤ log₂(4M₀) shells ≤ 2E′_(T₁); E′ (wrapping consecutive integers) is subadditive; ⌈T₁/b^κ⌉ ≤ 1.125(1 + ρ ln b)b + 2.
  [V: T5, exact ω(d), exact s-mass, exact ĝ♯ = F̂·D·κ^k, adversarial F (seven families plus hill climbing on |F| ≤ 1):
  ω/min(1, T*/|d|) ≤ 1.0000 (equality at small |d|, where both sides are 1), s-mass/Σ_τ ≤ 1.0000, the 6b sum/(σΞ) ≤ 0.89
  (reached by a character), the 6b sum/main ≤ 0.10.]
- **The two linear inequalities.** With w = ρ + σ + 1 + κ, μ = L − σ: the second inequality is exactly
  μ ≥ 4w + 3θ + 1 (4ρ + 4σ + 4 + 4κ + 3θ + 1 ≤ L − σ), which makes the first off-diagonal exponent
  (4w + θ + 1 − μ)/2 ≤ −θ (j = 1) and gives (V) (3w + 2θ ≥ ρ + 2) and 2w − L/2 ≤ −1.5θ. The first is exactly
  L + σ ≥ 5w + 2θ (5ρ + 5σ + 5 + 5κ + 2θ ≤ L + σ), which makes (5w + μ)/2 − L = (5w − L − σ)/2 ≤ −θ and 5w/2 − L ≤ −θ.
  Every coefficient re-derived; no slack lost or gained.
- **Where b large is used.** Nowhere in Theorem W: all constants are explicit for every odd prime b ≥ 3 (b ≥ 3 in
  log_b 8 < 2 and in 2.25; oddness in (G2) and the reduced denominator; primality in (G3)). The base enters only
  through (V), the two inequalities and C_W. In Corollary Q, b large is used for: b^u ≥ 2w + u; ρ* ≥ u; 16u ≤ L + 43;
  Λ_u and the bracket ≤ b^(4.6); C_W ≤ b⁵; τ_tr ≤ b^(1−u); β₀ ≤ b (b ≥ 8); the strip holding s_K positions (b₀).

## 3. Corollary Q, line by line (item 3) [P unless marked]

- **Step 1.** R0 (multi-affine in the values f_j(d); maximum modulus on the torus) is correct.
- **Step 2 (Lemma V).** Correct [P; V: T6a, 300 random cases, worst ratio 0.97].
- **Step 3.** (n + r)² − n² < 3b^(L+ρ) ≤ b^(L+ρ+1); off 𝔅 the digits ≥ λ agree and unimodular factors cancel. |𝔅|/N₀ ≤
  β₀τ_tr re-derived. [V: T6c/T6d: 0 failures of the top-digit agreement and of the U(r, s) identity (117,992 checks);
  |𝔅|/N₀ ≤ 0.38·β₀τ_tr.]
- **Step 4.** Free factors below μ cancel because (n + sb^μ)² ≡ n² mod b^μ (pairs n, n + sb^μ and n + r, n + r + sb^μ);
  free factors at and above λ cancel by Step 3; free and flat factors inside [μ, λ) go into F. So the free factors on
  both sides are removed exactly, not bounded. **Repair (a):** Lemma V's bracket B_r = N₀(r) + Σ_(1≤|s|<S)w_sU(r, s) equals
  S⁻¹Σ_m|Σ_(0≤i<S)y_(m+ib^μ)|² (with N₀(r) = |J(r)|), hence is real and ≥ 0; then Σ_r w_r|T′_r|² ≤ ((N₀ + b^L)/S)·
  Σ_r w_rB_r ≤ ((N₀ + b^L)/S)(N₀(R − 1)/2 + W·N′·|𝓛|). [V: T6b, minimum bracket 0.62 > 0.] With this, (4.1) follows:
  A² ≤ (1/R + 1/N₀)[1 + (R − 1)(1 + β₀)^(1/2)(1/S + β₀|𝓛|)^(1/2) + 2(R − 1)|𝔅|/N₀] and (R − 1)(1/R + 1/N₀) ≤ 2 for R ≤ N₀.
- **Step 5.** F̂ = ∏φ̂_i(h/b^(w−i)); the top κ positions see only h mod b^κ and Parseval on ℤ/b^κ gives ≤ 1 per aligned
  block; a cyclic interval of length b^κ meets ≤ 2 blocks (b^κ | Q). E_(b^κ)(F) ≤ 2γ^(2|S′|), S′ = S ∩ [L − σ, L + ρ + 1).
  [V: T7 ratio ≤ 0.42; T8 (P4) ratio ≤ 0.38 for primes b ≤ 47.]
- **Step 6.** Parameters σ = κ = θ = u, ρ = ρ*, k = 2w + u: both inequalities hold (5ρ* + 11u + 5 ≤ L − 12;
  4ρ* + 12u + 5 ≤ L iff 16u ≤ L + 43). E ≤ 2b^(−u−7) from the definition of s_K. **Repair (b)** as in §0 item 3.
  |𝓛| ≤ b^(5−u); (4.1) gives A² ≤ 5b^(3.5−u/2), A ≤ 2.3b^(1.75−u/4) ≤ 3b^(−3)e^(−Kb) since b^(−u/4) ≤ b^(−5)e^(−Kb).
- **Cost per flat position.** A ≈ (β₀|𝓛|)^(1/4) and |𝓛| ≈ E ≈ b^(−(1−o(1))|S′|): b^(−1/4) per position; hence
  (4K + o(1))b/ln b positions, twice what A and B need. Correct.
- **Step 7 (A_b).** The twist e(θn) multiplies T_r and T′_r by e(θr) and leaves U(r, s) unchanged, so (4.1) holds for every
  twist; class average ≤ 2q₀·max_θ A_θ ≤ 6b^(−2)e^(−Kb) (class size ≥ |J|/(2q₀)). This is the subinterval repair of
  `Q-SQUARES.md` applied correctly: J = I_b with β₀ ≤ 2b^(2/3), then classes mod b − 1.
- **Step 8 and the strip.** S′ ⊇ S ∩ [L + εL, L + ρ* + 1). Remark: the proof uses only S′ = S ∩ [L − u, L + ρ* + 1), so
  the strip may start at L − u; the restriction to [L + εL, …) only matches Q₂'s band.
- **b₀.** Strip length (1/5 − ε)L − (11/5)u − O(1) ≥ s_K ≈ u with u ≈ 4Kb/ln b, L ≈ b/5: ln b ≥ (320K + o(1))/(1 − 5ε).
  Re-derived. For the τ form: |S ∩ strip| ≥ (τ − 4/5 + ε)L − (11/5)u − O(1), so ln b ≥ (64K + o(1))/(τ − 4/5 + ε).
- **Comparison with A, B, B1, B2** [R, `Q-SQUARES.md` §§2–3]: each fixes factor 1 on a region of length ≥ L + κ or above
  P; Corollary Q is the first statement in our record with free factors on both sides. Correct.

## 4. Tests (item 4) [V]

Scripts `EX/q7-ref/steps.py` (pure Python) and `EX/q7-ref/stepsc.c` (C), run on the M4 in `~/claude/exq-q7ref/` by
`nice -n 19 sh ./run.sh` (one process at a time, sequential; M4 busy counts read before: 3, then 4). Outputs copied to
`EX/q7-ref/out_sq.txt`, `out_phi.txt`, `out_weyl.txt`, `out_diag.txt`, `out_steps.txt`. A ratio ≤ 1 means the step held.

| step | test | worst ratio |
|---|---|---|
| V3 box identity | exact, 5 parameter sets, s < 0 included | 0 failures / 618,336 |
| Step 0, (F1) | ĝ = F̂·D; Σ|D|² = 1 | errors 1.2e−14, 4.1e−11 |
| Step 3 expansion | G(n) = Σĝ(H)e(Hn²/b^λ) | error 1.3e−13 |
| Step 1 square count | all intervals 𝔇 ⊂ ℤ/b^μ, b = 3, 5, 7 | 0.78 |
| (F2) | Σ|φ| / Λ_δ, k ≤ b^δ | 0.45 |
| (F3) | tail / b^(−jk) | 0.13 |
| Step 5 Weyl | exhaustive a ≠ 0, β, intervals | 0.48 |
| Step 6b: ω(d) | ω / min(1, T*/|d|) | 1.0000 (equality at small d) |
| Step 6b: s-mass | m(e) / Σ_τ b^(−τ)1[…] | 1.0000 |
| Step 6b chain | 6b sum / (σΞ), adversarial F | 0.89 (character) |
| Step 6b to main | 6b sum / main term | 0.10 (quadratic phase) |
| Cor. Q Lemma V | random data | 0.97 |
| Cor. Q truncation | |𝔅|/N₀ / (β₀τ_tr) | 0.38 |
| Cor. Q U(r, s) identity | exact | 0 failures / 117,992 |
| Cor. Q Step 5 | E_(b^κ) / (2∏sup|φ̂|²) | 0.42 |
| P4 | flat bound, primes ≤ 47 | 0.38 |

The step I trusted least was 6b (slice weights against translates, then the shells). The hill climb maximised
6b/(σΞ) directly over |F| ≤ 1 at (b, ρ, σ, κ) = (3, 1, 2, 1), (3, 1, 1, 1), (5, 1, 1, 1); it never exceeded 0.89. The
test uses the real Fejér r-average and s-mass, not their bounds. Theorem W as a whole cannot be tested: with F = 0
(E = 0) its error terms drop below 1 only at L ≥ 44 (b = 3), 36 (b = 5), 33 (b = 7) (T9). I did not rerun the author's
`ol.c`.

## 5. Literature (item 5)

[R: `Q-LITERATURE.md` #4 and q1/txt/dmr_alongsquares.txt (downloaded papers or their text; not published) §7, lines ≈ 2280–2420 and 2898–3212.] Drmota–Mauduit–Rivat
(Thue–Morse along squares) do the same thing in base 2: two van der Corput steps (shifts r, then s·2^µ), a carry
truncation, Fourier expansion of the window, a split into terms with h₁ + h₂ ≠ 0 (bounded by summing the window
coefficients trivially against a Gauss sum 2^(λ/2)/√gcd, the term S′₄) and h₁ + h₂ = 0 (S₄, analysed through the Fourier
transform with three sub-ranges S41–S43). Theorem W's Steps 5 and 6 are the same split; its novelties are bookkeeping:
explicit constants in b, any |F| ≤ 1, the k-fold convolution smoothing in place of the carry lemma, and the diagonal
written as σ·(short-interval ℓ² energy of F̂) instead of a Fourier sup bound. Mauduit–Rivat 2009/2018 are not in
q1/ (downloaded papers or their text; not published) (I did not read them). **[J]: a known method made explicit in the base; not new in substance.** Corollary Q is,
by the same judgement, an application of that method with the flatness needed on one window only (as `Q-LITERATURE.md`
P2 already says the published Fourier property would require).

## 6. Labels and wording (item 6)

- Verdict 2 and §3 title: "**corrected** statement". Theorem W does not correct the open lemma (which is not refuted);
  it proves a restricted-range variant. Say "restricted-range version".
- "The right side … is the **correct** control" (verdict 2, §2.2 "Decision"): proved is only that it **suffices** in the
  short range; that it is necessary or the natural control is [J].
- "Windows longer than about L/5 are out of reach of this argument" / "limits the window to about L/5": [P] for this
  proof's bookkeeping only; "out of reach" of the method is [J] (a treatment of the off-diagonal using structure of F,
  e.g. digit products, is not excluded; §3.4's last bullet is correctly [J]).
- "Lemma Q₂ holds **in full** for τ > 4/5 − ε": add "for prime b, b ≥ b₀(K, ε, τ)"; drop "in full".
- §5 (cubes): "uses the constant defect at **exactly one place**" and "Steps 0–2 … carry over **verbatim**" are
  overclaims. Step 1 counts squares mod b^μ through the quadratic Gauss sum (G3); for cubes it needs complete cubic sums
  (a different bound), and Step 3's polynomial structure also changes. Both are [J] at best; the paragraph should say so.

## 7. Two sentences for the public record

For squares only, we proved (one independent referee, no publication) a base-explicit form of the Mauduit–Rivat double
van der Corput bound: for every bounded F on a window of the digits of n² of length at most about L/5 (n < b^L, b an
odd prime), the four-fold window average is at most C_W·max_J Σ_(h∈J)|F̂(h)|² + poly(L log b)·b^(−θ), with C_W of size
b^(1+o(1))L³. As a consequence, for large primes b, products of digit factors of n² over n in I_b or A_b are at most
e^(−Kb) whenever (4K + o(1))b/ln b positions carrying quadratic phases e(c·d²/b) lie in [L + εL, 1.2L − O(Kb/ln b)),
with arbitrary factors of modulus ≤ 1 at all other positions.

## 8. Not checked; rules; state

- **Not checked:** the author's numerics (`EX/q7/ol.c`, `out_*`) were not rerun; Mauduit–Rivat 2009 and 2018 not read
  (not in q1/ (downloaded papers or their text; not published)); DMR §7 read only for its structure (lines above), not line by line; P4 taken as proved in
  `Q-LITERATURE.md` (only re-tested numerically); the cube paragraph not analysed beyond §6.
- **Rules:** followed. No subagents. Nothing under /tmp or /dev/shm written by me (the tool harness writes its own
  working-directory file there on every shell call, as the author also notes). ivory: no computation (only `ls`, `grep`,
  `sed`, `date`, `ps`; load 1.66 when read). M4: two count reads (3, then 4, both < 5) before the single launch, one
  sequential `nice -n 19` job (PID 77512), only in `~/claude/exq-q7ref/`; finished in about one minute. No sleep, no
  waiting loop, no pkill/pgrep. Nothing pushed or sent.
- **State:** `ps` on the M4 (2026-12-23 16:21 UTC) shows nothing of mine; `ps -u $USER` on ivory lists only other
  sessions' processes.
