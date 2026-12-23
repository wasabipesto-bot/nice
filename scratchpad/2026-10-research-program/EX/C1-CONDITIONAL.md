# C1H: what H1 gives for conjecture 1, and what conjecture 1 needs

Written 2026-12-23 14:58 UTC by agent C1H of brief 2, alone. Labels as in the brief's rule 8: **proved here**,
**verified by computation**, **read**, **a source's claim (unchecked)**, **my judgement**. "Paper" = the read-only clone, a local clone of `github.com/zeolite311/Nice3-proof`, `paper/Conjecture_3.md` (zeolite311/Nice3-proof @ 389b0ab), cited by section and line.
"CT" = our `EX/CONDITIONAL.md` (the conditional theorem), its hypotheses H1, H2, H3 exactly as in its §2; "REF" = its referee
report `EX/REFEREE-CONDITIONAL.md`.

*2026-12-23 15:11 UTC: the referee's repairs R1 to R6 (`EX/REFEREE-C1H.md`) were applied.*

## Answers in brief

1. **(1) No: H1 with H2, H3 gives the lower bound for Q₀, but conjecture 1 also needs an upper bound for Q₁, and the machinery
   gives that only for the level-one roots whose exterior digits are distinct, which are about 13 % of Q₁ in the model.**
   Proved here, conditionally: (a) with one additional exterior statement, H4 (large deviations of the unused alphabet;
   §3), Q₀ ~ (b − 1)·b!/b^b·|A_b| (both sides), and the level-one roots with distinct exterior number at most
   (4/25 + o(1))·M₁, where M₁ is the model value of Q₁; (b) conjecture 1 follows for all large b ∈ ℬ from H1, H2, H3, H4 together
   with EXT, a statement about exteriors with one or two repeated labels (§3, Theorem C), if EXT's constant is below 25/6.
   None of the paper's comparisons counts such exteriors. All of its statements are about the event X that the exterior
   digits are distinct. Missing statements: H4 and EXT (EXT-a, EXT-b, EXT-c).
2. **(2) Proved here: conjecture 1 gives no information at a base where Q₁(b) = 0 (b = 32 is such a base in ℬ); a derivation of existence from it needs, in addition, Q₁(b) > 0 for all large b ∈ ℬ, which is an open existence statement of its own; no implication from existence to conjecture 1 is known.** Its Lean form Q₁ ≤ m(m − 1)·Q₀ holds trivially whenever Q₁ = 0; **verified by computation**,
   b = 32 has Q₀ = Q₁ = 0 (pair-balanced roots at levels 3, 3, 4, 4, 4, 6). At b = 8,
   Q₁ = 1 > 0 = Q₀ (verified by computation), so the inequality fails at b = 8 and the "large b" qualifier is needed.
3. **(3) A relaxed form is provable now (Proposition R, proved here by re-running the paper's §17 argument, given its §8 (1),
   (3a), §9 typicality, §10 (2e), (3e), §15's dense estimate and §16 (1)).** On typical alphabets, an exterior-distinct root whose middle uses the unused alphabet D everywhere but one
   position is completed at asymptotically the fair rate: Pr(X ∩ Y ∩ {D ∈ 𝒟}) / Pr(X ∩ Y₁ ∩ {D ∈ 𝒟}) = (1 + o(1))·p/(L(1 − p)).
   **Not provable now (my judgement, with the reason in §4): any upper bound for Q₁ at the model rate up to a constant.**
   Even for Q₀ ≤ C·M₀, the routes and statements available give nothing below |A_b|·e^(−(0.478+o(1))b), against a model value
   of about e^(−b)·|A_b|.

## 0. The statement and the definitions

**Read**, a local clone of `github.com/danstoyell/nice_numbers_research`, `conjectures/lean/NicenessConjectures/Statements.lean` lines 15–20 (the pinned Lean
statement; identical in the 2026-11-30 clone `dan-1130`, checked by `diff`; repository head 2c578d2):

    /-- For all sufficiently large `b ∈ ℬ`, with `m = b/2`: `Q₀(b) ≥ Q₁(b)/(m(m-1))`,
    written without division as `Q₁ ≤ m(m-1)·Q₀`. -/
    def conj1 : Prop :=
      ∃ B : ℕ, ∀ b ∈ powTwoFamily, B ≤ b → Q b 2 3 1 ≤ (b / 2) * (b / 2 - 1) * Q b 2 3 0

Page wording (**read**, `conjectures.tex` lines 95–104): "Conjecture 1 (Recover the last two labels). For all sufficiently
large b ∈ ℬ, Q₀(b) ≥ Q₁(b)/(m(m−1)). The fair-label ratio is Q₀/Q₁ = 4/(m(m−1)), so this allows a fourfold arithmetic
penalty for completing a near miss. Together with Q₁(b) > 0 it yields a nice number in base b."

Definitions (**read**, `Basic.lean`), restated exactly:
- ℬ = powTwoFamily = {2^k : k ≥ 3, 4 ∤ k}. These are exactly the admissible powers of two (b mod 5 ≠ 1, b mod 4 ≠ 3) that are
  at least 8 (2^k mod 5 = 1 iff 4 | k; 2^k ≡ 0 mod 4 for k ≥ 2; b = 2, 4 are admissible but not in ℬ), so CT and the paper
  apply to them.
- word(n) = the base-b digits of n² followed by those of n³ (Mathlib `Nat.digits`, no leading zeros).
  A_b = sieveRoots b 2 3 = {n < b^((b−2)/5+1) : len(n²) + len(n³) = b, n² + n³ ≡ b(b − 1)/2 (mod b − 1)}. This is the
  paper's A_b: for b = 5L − j, j ∈ {0, …, 3}, (b − 2)/5 + 1 = L, so the cut n < b^L loses no root of length L;
  n²(n + 1) = n² + n³; and Lean's L = ⌊(b + 3)/5⌋ equals ⌈b/5⌉ for every b ≢ 1 mod 5.
- m = b/2. Label pairs {2i, 2i + 1}, i < m. A word w is **pair-balanced** if count(2i) + count(2i + 1) = 2 for every i.
  AtLevel j means pair-balanced with exactly j pairs using their even label twice and exactly j pairs using their odd label
  twice.
- **Q_j(b) = #{n ∈ A_b : word(n) is pair-balanced at level j}**. Q₀ = the nice numbers. A level-one word is
  T_(a,c) := [b] + {2a, 2c + 1} − {2a + 1, 2c} (as multisets) for some pairs a ≠ c: labels 2a and 2c + 1 appear twice, and
  2a + 1 and 2c are missing.
- Model values (definitions used below): M₀ := (b − 1)·(b!/b^b)·|A_b| and M₁ := (m(m − 1)/4)·M₀.

**F1 (proved here).** Every word at level j has digit sum exactly b(b − 1)/2. Pair i contributes 4i + 1 when balanced,
4i when it doubles its even label, and 4i + 2 when it doubles its odd label, and j of each kind cancel. So the digit-sum sieve
removes no level-j root. That is why both counts carry the same factor b − 1.

**F2 (proved here).** Among the b^b words of length b, the level-0 words number b! and the level-1 words number
m(m − 1)·b!/4: (a, c) ordered with a ≠ c, and b!/(2!·2!) arrangements of T_(a,c). Hence M₁/M₀ = m(m − 1)/4, and
**conjecture 1 at b says exactly Q₁/Q₀ ≤ 4·(M₁/M₀)** (for Q₀ > 0), i.e. at most a fourfold penalty against the model.

**Proposition A (proved here).** If there are ε(b) → 0 and κ < 4 with Q₀(b) ≥ (1 − ε(b))·M₀(b) and
Q₁(b) ≤ (κ + ε(b))·M₁(b) for all large b ∈ ℬ, then conj1 holds. *Proof.* Q₁ ≤ (κ + ε)(m(m − 1)/4)·M₀ ≤
((κ + ε)/(4(1 − ε)))·m(m − 1)·Q₀ ≤ m(m − 1)·Q₀ once (κ + ε)/(4(1 − ε)) ≤ 1. □ CT gives the first hypothesis (given H1, H2, H3;
b ∈ ℬ are admissible prime powers). **Everything else in conjecture 1 is the upper bound for Q₁.**

## 1. Question (2): Q₁ = 0, and existence

**Proved here.** Conjecture 1 gives no information at a base where Q₁(b) = 0 (b = 32 is such a base in ℬ); a derivation of existence from it needs, in addition, Q₁(b) > 0 for all large b ∈ ℬ, which is an open existence statement of its own; no implication from existence to conjecture 1 is known. If Q₁(b) = 0, the Lean inequality 0 ≤ m(m − 1)·Q₀(b) holds whatever Q₀(b) is.
Conj1 together with "Q₁(b) > 0 for all large b ∈ ℬ" gives Q₀(b) ≥ Q₁(b)/(m(m − 1)) > 0, which is existence; that is the
page's own wording ("together with Q₁(b) > 0"). Conjecture 1 is "not easier than existence" only in the sense of my
judgement below, not as an implication.

**Verified by computation.** Q₁ = 0 occurs in ℬ. Counted from the Lean definitions with `EX/c1h/qcount.c` (the band is
found by binary search, then the residue filter, the length check, and the pair and level counts; 128-bit arithmetic):
- b = 32 (on the M4, `./qcount 32`, 51 s, output `EX/c1h/b32.out`): |A_32| = 150,656,514, and the pair-balanced roots are
  n = 2162580180 and 2219325525 (level 3), 2218910900, 2262143935 and 3194400270 (level 4), and 3207705221 (level 6). So
  **Q₀(32) = Q₁(32) = 0**, which agrees with the page's levels "3, 3, 4, 4, 4, 6" (`conjectures.tex` line 108, a source's
  claim, now checked).
- b = 8: |A_8| = 2, and **Q₁(8) = 1, Q₀(8) = 0** (n = 21 = 25₈, n² = 671₈, n³ = 22055₈; label 2 twice, label 5 twice,
  labels 3 and 4 missing). The Lean inequality fails at b = 8, so its threshold B is at least 9.
- Validation: `EX/c1h/smallq.py`, an independent Python transcription of `Basic.lean`, agrees with the C program at
  b = 8, 10, 12. Both give |A_10| = 24, Q₀(10) = 1 (n = 69) and Q₁(10) = 1 (`EX/c1h/small_bases.txt`; also b = 14, 18, 20 by C:
  Q₃(20) = 2, nothing else).

**My judgement.** For large b ∈ ℬ, proving Q₁(b) > 0 is an existence statement about words with b − 2 distinct labels in
an exact pattern, and it meets the same obstruction as existence (exact multiset control of the 0.2b middle digits).
I expect that under H1, H2, H3 a lower-bound version of §3 (CT's route: typical D, the congruence, real parts of Ξ for
multisets) gives Q₁(b) > 0 for the exterior-distinct part (not written out). That would be moot, since CT then gives Q₀ > 0
directly. Neither the descent reading of the page nor the rigidity result C1.2 (`DAN12/README.md`
conjecture-1 record, read: no relabelling within pairs at fixed positions maps one root to another) supplies Q₁ > 0.

## 2. What CT's machinery is: two-sided except in two places

**Read** (CT §§1–6, REF §1, paper §17 lines 1575–1611). CT proves #nice/|A_b| = Σ_D E[1_(X_D)·1_bij^D] by:
(step 1) a torus identity; (steps 2–4) a comparison E[1_(X_D)·1_bij^D] = E[1_(X_D)·Π_y 1_bij^D] + ε_D, where |ε_D| ≤ η_tot
uniformly in D (both directions, absolute error); (step 5) the explicit projection Π_y 1_bij^D = (m′!/b^(m′))·Ξ, H2 giving
|Ξ − (b − 1)| ≤ δ(b) on typical alphabets; (step 6) §10 (2e) to average the ends, and §8 (1) for Pr(X). (Here m′ = L − 2G is
CT's "m", the length of the y-block; I write m′ to keep m = b/2 for the conjecture.) Every step is an equality up to an
absolute error **except**:
- (i) **atypical alphabets**: CT drops D ∉ 𝒟 because their terms are ≥ 0, which is allowed only for a lower bound. The
  paper says the same of its own Theorem 1 (§17 line 1481: "need not control the contribution of atypical alphabets from
  above"). Pr(D ∉ 𝒟 | X) = O(b^(−A₀)) by §8 (3a). On those D the only pointwise bound is |Ξ| ≤ Λ_b = 1.1·b^ℓ/ℓ!,
  log Λ_b = Θ(b·log log b/log b) (CT step 5). A polynomially small mass times a factor e^(Θ(b log log b/log b)) is not small.
- (ii) **the exterior event**: everything is on X (distinct exterior). The paper's §8 (1) (two-sided), §8 (1a), §8 (3a),
  §10 (2e) and §10 (3e) are all stated on X (**read**: §8 lines 610–727, §10 lines 1007–1022; grep for "repeat", "collision":
  the only coincidence counts are §3's fixed-depth collisions, line 178).

Q₀ needs neither (i) nor (ii) for the lower bound. Q₁'s upper bound needs both: (i) for the exterior-distinct part, and (ii)
because in the model a level-one root has its two doubled labels each with both copies in the exterior with probability
q² each, where q = (b − L)/b → 4/5. The exact model split by the number r of doubled labels with both copies in the exterior
is f₂ = (n_e)₄/(b)₄ → 0.4096, f₁ = 2[(n_e)₂/(b)₂ − f₂] → 0.4608 and f₀ = 1 − f₁ − f₂ → 0.1296, with n_e = b − L
(**proved here**: the positions of the copies are a uniform arrangement; numerical values at b = 2^10, 2^20 in §6).

## 3. Question (1): the conditional upper bounds

### Lemma M (H2 for arrangements of multisets; proved here from H2)

Fix C = 10⁸ and μ₁ = 1/40, and let ε₁ = ε₀(C, μ₁) and δ(b) be as in H2 (CT §2) for (C, μ₁). Let Z′ be a multiset of size
m′ ≥ 0.18b on [b] with every multiplicity ≤ 2 and at most two labels of multiplicity 2. Let U be its labels of multiplicity 1,
σ a uniformly random word with multiset Z′, and S_σ = Σ_(j<m′) b^j σ(j). Write bias(E) = max_(1≤h<b) |mean_(d∈E) e(hd/b)|,
Θ_off = {θ ∈ Θ : (b − 1)θ ∉ ℤ}. Then, for b ≥ b₂:
(i) Σ_(θ∈Θ) |E e(θS_σ)| ≤ Λ_b for every such Z′;
(ii) if bias(U) ≤ ε₁/2, then Σ_(θ∈Θ_off) |E e(θS_σ)| ≤ δ(b) + 4bΛ_b·e^(−ε₁²b/480) =: δ₁(b) → 0.

*Proof.* Let P be the set of the 2k ≤ 4 positions that carry the doubled labels, recorded with which label sits where.
Given P, the other m′ − 2k positions carry a uniformly random bijection onto U, because all words with multiset Z′ are
equally likely. [0, m′) ∖ P is a union of at most 5 maximal runs with total length m′ − 2k. Let R = [s, s + M) be the longest
(ties to the lowest s). Then M ≥ (m′ − 4)/5 ≥ b/30 ≥ μ₁b, and M ≥ 2ℓ for large b (ℓ = O(b/log b)). Given P, the label set U_R
on R is a uniformly random M-subset of U. Given P, U_R and all labels off R, the word on R is a uniformly random bijection
τ: [0, M) → U_R. With S_out the part of S_σ off R, S_σ = S_out + b^s·S_τ. Hence
E e(θS_σ) = E[e(θS_out)·φ_(U_R)(b^sθ)], where φ_E(θ) := E_τ e(θ Σ_j b^j τ(j)), and |E e(θS_σ)| ≤ E|φ_(U_R)(b^sθ)|.
Multiplication by b^s permutes Θ: for θ = a/q reduced with gcd(q, b) = 1, b^s·a/q is reduced with the same q, and
a ↦ b^s·a permutes (ℤ/q)^×. It also preserves Θ_off, since q | b − 1 is unchanged. So for Θ′ ∈ {Θ, Θ_off},
Σ_(θ∈Θ′) |E e(θS_σ)| ≤ E[Σ_(θ∈Θ′) |φ_(U_R)(θ)|].
(i) For every set E with |E| ≥ 2ℓ, Σ_(θ∈Θ) |φ_E(θ)| ≤ Λ_b. This is CT step 5's atypical-alphabet bound (two reserved
ℓ-blocks, the large sieve, Cauchy–Schwarz; REF §1, step 5 row, verified there).
(ii) Fix h. Since |mean_U e(h·/b)| ≤ ε₁/2, the event |mean_(U_R) e(h·/b)| > ε₁ forces the real or the imaginary part of the
sample mean to deviate from the population mean by more than ε₁/(2√2). By Hoeffding's inequality for sampling without
replacement (Hoeffding 1963, Thm 4, with the Chernoff bound for range 2) this has probability ≤ 4·exp(−Mε₁²/16) ≤
4·exp(−ε₁²b/480). The union over h < b bounds Pr(bias(U_R) > ε₁) ≤ 4b·e^(−ε₁²b/480). When bias(U_R) ≤ ε₁ and
|U_R| = M ≥ μ₁b, H2 gives Σ_(Θ_off) |φ_(U_R)| ≤ δ(b). Otherwise use (i). □

### Theorem B (proved here, conditional on H1, H2, H3, H4)

**H4 (needed, not proved; an exterior statement).** For every fixed ε > 0, Λ_b·Pr(bias(D) > ε | X) → 0 as b → ∞ through
admissible prime powers. Since log Λ_b = O(b log log b/log b), the natural form Pr(bias(D) > ε | X) ≤ e^(−c(ε)b) implies it.
In the uniform model (D a uniform L-subset) that form holds by Hoeffding (proved here, same computation as in Lemma M (ii)).
**What the paper gives (my judgement from reading §8 lines 711–727):** (3a) controls only bias > C√(log b/b), with
probability O(b^(−A₀)). Its exponential-moment argument rests on (1a), which is limited to inclusions of u ≤ b^(1−δ) labels.
Run at a fixed ε it would give about exp(−b^(1−δ)), which does not beat Λ_b = e^(Θ(b log log b/log b)). An alternative to H4
that would also do (my judgement): H2⁺, a polynomial bound b^(O(1)) on Σ_(Θ_off) |E e(θS_σ)| for every alphabet of size ≥ μb
with no bias condition, combined with (3a) at a large A₀.

**Theorem B.** Assume H1, H2, H3 (CT §2, with K > 1 + 2.2 ln 2) and H4. As b → ∞ through admissible prime powers:
(i) Q₀(b) ≤ (1 + o(1))·M₀(b). With CT, **Q₀(b) = (1 + o(1))·M₀(b)**.
(ii) For even b, the number Q₁^(0)(b) of level-one roots n ∈ A_b with distinct exterior (event X) satisfies
Q₁^(0)(b) ≤ (1 + o(1))·(L²/(m(m − 1)))·M₁(b), and L²/(m(m − 1)) → 4/25.

*Proof.* Notation as in CT §0, with m′ = L − 2G the length of y, e the 2G end digits, and W the end word for §10 (2e) at
w = G. For a multiset Z of size L on [b] with multiplicities ≤ 2 and at most two doubled labels, put 1_Z(z) = 1[the multiset
of (z₀,…,z_(L−1)) is Z] and D̃ = supp Z. #arr(Z) = L!/2^(k(Z)) is the number of words with multiset Z, where k(Z) is the
number of doubled labels.

*Decomposition.* Every root counted in (ii) lies in X_D for exactly one D. It has a unique pair (a, c) (a doubles its even
label, c its odd label). The missing labels 2a + 1 and 2c are absent from the whole word, so they lie in D, and the middle
multiset is Z_(D,a,c) := D + {2a, 2c + 1} − {2a + 1, 2c} (the exterior is [b] ∖ D, each label once). Conversely, every root
in X_D with middle multiset Z_(D,a,c) is at level one. Hence

    Q₁^(0)/|A_b| = Σ_(a≠c) Σ_(D ∋ 2a+1, 2c) E[1_(X_D)·1_(Z_(D,a,c))(z)],     Q₀/|A_b| = Σ_D E[1_(X_D)·1_D(z)].        (B.1)

*Step 1′ (torus).* For ψ ∈ T^(D̃) put v_ψ(d) = 1_(D̃)(d)·e(ψ_d). Then ∏_i v_ψ(z_i) = 1[z ∈ D̃^L]·e(Σ_a N_a ψ_a), and
∫ e(−Σ_(a∈D̃) Z_a ψ_a)·∏_i v_ψ(z_i) dψ = 1[z ∈ D̃^L, N_a = Z_a ∀ a ∈ D̃] = 1_Z(z), because Σ_a Z_a = L. Defining err(ψ) by CT
(1.2) with this v_ψ and integrating against e(−Σ Z_a ψ_a) (Π_y is a finite linear operator acting on y alone, so it
commutes with ∫dψ and fixes the factors off y) gives

    E[1_(X_D)·1_Z] = E[1_(X_D)·Π_y 1_Z] + ε_(D,Z),     |ε_(D,Z)| ≤ sup_ψ |err(ψ)|.                                (B.2)

*Steps 2′–4′.* CT steps 2–4 bound sup_ψ |err(ψ)| ≤ η_tot = 2^L(2^(τL)e^(−100b) + 3·2^b e^(−Kb) + 2^L Q²(2η_b)^(τL/2)),
uniformly in D. They use only |v_ψ| ≤ 1 (Lemma B then gives s, r with |s| ≤ 1, |r| ≤ 2, W(s) ≤ b^(σ/4), F(r/2) ≤ η_b
uniformly), the inclusion–exclusion for 1_(X_D), H1, §17 (3), (5), (6), and §17 (2) = §10 (3e) with the test 1[D = D₀]·Φ. None
of these depends on the support of v_ψ, and none needs D ∈ 𝒟 (REF §1 rows for steps 3 and 4: "only uniform properties of s, r
are used"; H1 and §10 (3e) do not involve D except through a test). So the same η_tot bounds |ε_(D,Z)| for every D and every
such Z.

*Step 5′ (projection).* The y′ < b^(m′) with 1_Z(e, y′) = 1 exist only if e ⊆ Z (as multisets). They are then exactly the
integers S_σ for the #arr(Z − e) words σ with multiset Z′ := Z − e, and distinct words give distinct y′. Hence
Π_y 1_Z(e, y) = 1[e ⊆ Z]·(#arr(Z′)/b^(m′))·Ξ(Z′, y), with Ξ(Z′, y) = Σ_(θ∈Θ) e(θy)·E_σ e(−θS_σ). Since Θ = −Θ, the b − 1
fractions a/(b − 1) all lie in Θ, and Lemma M applies:
B(Z′) := sup_y |Ξ(Z′, y)| ≤ b − 1 + Λ_b always, and B(Z′) ≤ b − 1 + δ₁(b) when bias(U(Z′)) ≤ ε₁/2.

*Step 6′ (ends, upper bound).* Fix (a, c) and write Z = Z_(D,a,c). E[1_(X_D)·1_Z] is real and nonnegative, so by (B.2)
and step 5′,
E[1_(X_D)·1_Z] ≤ b^(−m′)·E[1_(X_D)·1[e ⊆ Z]·#arr(Z − e)·B(Z − e)] + η_tot. Summing over D ∋ 2a+1, 2c, the first term is
(m′!(b + Λ_b)/b^(m′))·E[1_X·Ψ(D, W)], where Ψ(D, W) := 1[2a+1, 2c ∈ D]·1[W ⊆ Z]·#arr(Z − W)·B(Z − W)/(m′!(b + Λ_b)) ∈ [0, 1]
is a test of (D, W). Split Ψ by 1[bias(D) ≤ ε₁/8] and apply §10 (2e) (H3) to each part:
E[1_X Ψ(D, W)] = E[1_X Ψ(D, W*)] + e^(−ω(b)), with W* = 2G independent uniform digits. Words with multiset Z biject with pairs
(end word e ⊆ Z, word on y with multiset Z − e). So for every function g,
b^(−m′)·E_(W*)[1[W* ⊆ Z]·#arr(Z − W*)·g(Z − W*)] = (#arr(Z)/b^L)·E_π[g(Z − π_ends)], where π is a uniformly random word with
multiset Z and π_ends its 2G end letters. Under π, Z − π_ends is a sample without replacement of m′ of the L letter copies of Z.
- If bias(D) ≤ ε₁/8: |mean_Z e(h·/b) − mean_D e(h·/b)| ≤ 4/L (two letters removed, two added). By Hoeffding as in
  Lemma M, the y-sample has |mean − mean_Z| ≤ ε₁/8 at every h except with probability ≤ 4b·e^(−m′ε₁²/256). Removing the ≤ 4
  copies of doubled labels moves the mean by ≤ 8/(m′ − 4). So bias(U(Z − π_ends)) ≤ ε₁/2 except with probability
  ≤ 4b·e^(−m′ε₁²/256), and E_π[B] ≤ (b − 1)(1 + o(1)) + (b + Λ_b)·4b·e^(−0.18ε₁²b/256) = (b − 1)(1 + o(1)).
- Otherwise E_π[B] ≤ b + Λ_b.
Using #arr(Z) ≤ L! and Σ_(a≠c) 1[2a + 1 ∈ D, 2c ∈ D] ≤ #odd(D)·#even(D) ≤ (L/2)² (AM–GM, since #odd + #even = |D| = L),
the sum over (a, c) and D gives

    Q₁^(0)/|A_b| ≤ (L!/b^L)·Pr(X)·(L²/4)·[(b − 1)(1 + o(1)) + (b + Λ_b)·Pr(bias(D) > ε₁/8 | X)]
                   + 2m²·(m′!(b + Λ_b)/b^(m′))·e^(−ω(b)) + m²·2^b·η_tot.                                          (B.3)

*Ledger* (against M₁/|A_b| = (b − 1)(m(m − 1)/4)·b!/b^b ≥ e^(−b) for large b). H4 makes the second bracket term o(1)
relative to b − 1. §8 (1) (H3) gives (L!/b^L)·Pr(X) = (1 + O(b^(−1/9)))·b!/b^b (CT §1). Then m′!(b + Λ_b)/b^(m′)·e^(−ω(b)) =
e^(−ω(b)), since Λ_b = e^(o(b)). Finally m²·2^b·η_tot ≤ m²·[2^(b+(1+τ)L)e^(−100b) + 3·2^(2b+L)e^(−Kb) + 2^(b+2L)Q²(2η_b)^(τL/2)]
= o(e^(−b)) for K > 1 + 2.2 ln 2, exactly as in CT's ledger (the extra factor m² is polynomial). So
Q₁^(0) ≤ (1 + o(1))·(b − 1)·(b!/b^b)·(L²/4)·|A_b| = (1 + o(1))·(L²/(m(m − 1)))·M₁, which is (ii). Part (i) is the same
computation with Z = D, no (a, c) sum and the factor L²/4 replaced by 1. □

The bound 4/25 exceeds the exact model share f₀ → 0.1296 because the weights 2^(−k(Z)) were dropped. That loss is harmless.

### Theorem C (proved here, conditional on H1, H2, H3, H4 and EXT): conjecture 1

For R ⊆ [b] with |R| = r ∈ {1, 2}, let X^R be the event that each label of R appears exactly twice among the b − L exterior
digits and every other label at most once. On X^R let D be the L + r labels absent from the exterior. For A ⊆ [b] ∖ R, let
ν(R, A) be the probability of X^R ∩ {A ⊆ D} for b − L independent uniform digits. Then
ν(R, A) = [n_e!/(2^r (n_e − 2r)!)]·(b − r − |A|)_(n_e−2r)/b^(n_e).

**EXT (needed, not proved; exterior statements beyond the paper).** There is a constant C_X such that, uniformly over r ∈ {1, 2},
R and |A| = 2:
- (EXT-a) Pr(X^R ∩ {A ⊆ D}) ≤ (C_X + o(1))·ν(R, A);
- (EXT-b, 2e) for every w ∈ [.01L, .03L] and every test 0 ≤ Ψ ≤ 1 of (D, W) with |D| = L + r,
  E[1_(X^R)Ψ(D, W)] = E[1_(X^R)Ψ(D, W*)] + e^(−ω(b)), the e^(−ω(b)) uniform in r, R, w and Ψ;
  (EXT-b, 3e) for e^b ≤ E ≤ N^(10⁻⁹) and H(κ) > E^50000, |E[1_(X^R)Φ(D, V)e(κM/A)]| ≤ b^(O(1))4^b/E, the O(1) uniform in r, R;
- (EXT-c) Λ_b·Pr(X^R ∩ {A ⊆ D} ∩ {bias(D) > ε}) = o(ν(R, A)) for every fixed ε > 0.

**Theorem C.** Assume H1, H2, H3, H4 and EXT with C_X < 25/6. Then conj1 holds: Q₁(b) ≤ m(m − 1)·Q₀(b) for all large b ∈ ℬ.

*Proof.* Let n be a level-one root with pairs (a, c). The only labels that can repeat in the exterior are 2a and 2c + 1, so
the exterior event is X (r = 0), X^({2a}) or X^({2c+1}) (r = 1), or X^({2a, 2c+1}) (r = 2). The labels 2a + 1 and 2c lie
in D, and the middle multiset is Z = (D ∪ the doubled labels outside R) − {2a + 1, 2c} with R's labels counted once fewer:
- r = 2, R = {2a, 2c + 1}: Z = D − {2a + 1, 2c} (a set of size L);
- r = 1, R = {2a}: for each c ≠ a with 2c ∈ D, Z = D + {2c + 1} − {2a + 1, 2c}; symmetrically for R = {2c + 1}.
Each case is a pair (exterior multiset, middle multiset Z) with |Z| = L, multiplicities ≤ 2 and at most two doubles. Run the
proof of Theorem B with 1_(X_D) replaced by 1_(X^R_D) (exterior multiset = ([b] ∖ D) + R). Only three places change.
(1) Step 3's inclusion–exclusion becomes
1_(X^R_D) = ∫_(T^R) e(−2Σ_(x∈R) ψ_x)·Σ_(S⊆E′) (−1)^(|E′|−|S|) ∏_(ext j) [1_S(d_j)·e(Σ_(x∈R) ψ_x 1[d_j = x])] dψ,
with E′ = [b] ∖ D (size b − L − r). This is **proved here**: the sum is 1[image = E′], the integral is 1[N_x = 2 ∀ x ∈ R],
and b − L positions with image E′ and N_x = 2 on R force multiplicity 1 elsewhere. It has ≤ 2^(b−L) products of digit factors
of modulus ≤ 1 for each ψ, so H1 applies pointwise in ψ with the same count.
(2) Step 4 uses EXT-b's (3e).
(3) Step 6′ uses EXT-b's (2e), EXT-c in place of H4, and EXT-a in place of §8 (1).
With #arr(Z) ≤ L! the contributions are, relative to M₁:
- r = 2: ≤ (C_X + o(1))·(b − 1)(L!/b^L)·m(m − 1)·ν(R, A)/(M₁/|A_b|) = (C_X + o(1))·κ₂, with κ₂ = (n_e)₄/(b)₄ → 256/625;
- r = 1: ≤ (C_X + o(1))·2·(b − 1)(L!/b^L)·m(m − 1)·ν({2a}, {2a + 1, 2c})/(M₁/|A_b|) = (C_X + o(1))·κ₁, with
  κ₁ = 4(n_e)₂·L/(b)₃ → 64/125;
- r = 0: κ₀ = L²/(m(m − 1)) → 4/25 (Theorem B (ii)).
So Q₁ ≤ (4/25 + C_X·576/625 + o(1))·M₁. Since 4/25 + C_X·576/625 < 4 iff C_X < 25/6, Proposition A with CT's lower bound for
Q₀ finishes the proof. □

**Remarks.** (my judgement) In the uniform model C_X = 1, giving Q₁ ≤ (1.08 + o(1))·M₁, comfortably inside the factor 4.
EXT-b looks like the cheapest of the three: the proofs of (2e) and (3e) (§10 lines 1019–1022, read once, not line by line) use
exterior distinctness only to enumerate unordered outside label sets (≤ 4^b choices). Multisets with ≤ 2 doubles number
≤ b^(O(1))·4^b, which those proofs absorb. EXT-a is a new counting theorem: an analogue of the paper's §§2–8 for exteriors with
one or two prescribed coincidences, with the inclusion of two named labels in D. Nothing in the paper states it. EXT-c is H4
again on X^R.

**Which of the paper's comparisons gives the upper bound for Q₁ (the brief's question).** §8 (1) is two-sided and gives the
upper bound for the exterior-distinct part (Theorem B (ii), with H4). §§10 and 17's comparisons (2e), (3e), (4) are
two-sided absolute estimates and carry over (Theorem B). No comparison of the paper counts the level-one roots with a repeated
exterior label (model share 87 %). That gap, and the atypical alphabets (H4), are exactly what is missing.

## 4. Question (3): what is provable now

### Proposition R (proved here by re-running the paper's §17 argument, its proofs and not only its statements, given the paper's §8 (1), (3a), §9 typicality, §10 (2e), (3e), §15's dense estimate and §16 (1); no H1)

Let b → ∞ through admissible prime powers (in particular b ∈ ℬ), p = L/b, and let 𝒟 be the paper's family in §17 line 1607
(bias ≤ b^(−1/4) together with §15's norm conditions; Pr(D ∈ 𝒟 | X) = 1 − o(1) by §§8, 9). Let Y₁ be the event that exactly
one middle digit is not in D. Then

    Pr(X ∩ Y ∩ {D ∈ 𝒟}) = (1 + o(1))·p^L·Pr(X),     Pr(X ∩ Y₁ ∩ {D ∈ 𝒟}) = (1 + o(1))·L(1 − p)p^(L−1)·Pr(X),

so the relaxed near miss (one middle letter off the unused alphabet) is completed at the fair rate p/(L(1 − p)).

*Proof.* The first equality is the paper's §17 (1) (line 1479; **read**). For the second, let Y^(i₀) be the event
{z_i ∈ D for all i ≠ i₀}. Then 1_(Y₁) = Σ_(i₀<L) (1_(Y^(i₀)) − 1_Y). It suffices to show
Pr(X ∩ Y^(i₀) ∩ {D ∈ 𝒟}) = (1 + o(1))·p^(L−1)·Pr(X ∩ {D ∈ 𝒟}) uniformly in i₀. Then the sum is
L·p^(L−1)·Pr(X, D ∈ 𝒟)·[(1 − p) + o(1)], and 1 − p ≥ 3/4 keeps the o(1) relative.
Run §17 with the product ∏_(i≠i₀) 1_D(z_i). If i₀ ∈ [g, L − g), expand over I ⊆ [g, L − g) ∖ {i₀}. If i₀ is in V_g, replace
the exact indicator at i₀ by 1 inside the test Φ.
- The coefficients p^(·)(1 − p)^|I| are nonnegative and sum to 1 (§17.2).
- Each term is a product with h_D at I and factor one elsewhere, and §17.2–17.4 treat exactly such products ("factor one at
  all other positions", line 1526; weight O(log b) for v = 1, line 1553).
- Dense terms use §15 with "arbitrary complex digit functions" at the other middle positions (line 1475), and §17.5.
- In the reassembly, §16 (1) allows "unrestricted positions" (line 1434; the mask [b] has bias 0), so
  Π(∏_(i∈y, i≠i₀) 1_D) = (1 + o(1))·p^(m′−1)·(ends) if i₀ ∈ y. Otherwise the ends test of §10 (2e) has the factor one at i₀.
So §17's display after line 1598 holds with p^L replaced by p^(L−1), uniformly in i₀: every bound there is uniform in the term and
the cut. □

**Standing.** This is as strong as the paper's Theorem 1, which rests on the same §15 dense estimate (read by our readers in `Z3/`, not refereed
here line by line). My judgement: the restriction D ∈ 𝒟 on the near-miss side cannot be removed by these
tools, for the reason of §2 (i). Without it the statement would be Pr(X ∩ Y) ≥ (1 − o(1))·(p/(L(1 − p)))·Pr(X ∩ Y₁), which
needs H4-type upper control. This is a relaxed analogue of conjecture 1's *content* (a near miss is completed at the fair rate),
not of its letter: membership in D instead of an exact multiset, and an exterior-distinct near miss instead of a pair-balanced
one.

### What is not provable now (my judgement, with the reason)

- An upper bound Q₁ ≤ C·M₁ for any constant C, or even Q₀ ≤ C·M₀. The routes and statements available give nothing below
  |A_b|·e^(−(0.478+o(1))b) (§8 (1), the exterior alone), against model values of about e^(−b)·|A_b|. Closing the gap needs
  exact multiset control of the middle at probability L!/b^L = e^(−(1+ln 5+o(1))L). That is H1's job in CT (EX-A: the paper's
  dense method cannot supply it). The model-rate bound for Q₁ meets the same obstruction plus EXT.
- The exterior-distinct part alone without H1: Q₁^(0) ≤ Pr(X)·|A_b| (trivial from §8 (1)) is exponentially above M₁.

## 5. Dead end, in one paragraph (for `DEAD-ENDS.md`)

**Conjecture 1 from H1 (C1H, 2026-12-23).** H1 with H2 and the paper's §§8, 10, 17 (CT) gives Q₀ ≥ (1 − o(1))·M₀, and with one
large-deviation statement H4 also Q₀ ~ M₀. Conjecture 1 additionally needs Q₁ ≤ (4 − δ)·M₁. CT's comparison is two-sided, but
it lives on the exterior-distinct event X, and level-one roots with distinct exterior are only about 13 % of Q₁ in the model
(bounded by 4/25 of M₁ in Theorem B). The other 87 % have one or two repeated labels in the exterior, and no statement of the
outside paper counts such exteriors. The route stops at EXT: an exterior count with one or two prescribed coincidences, with
§10 (2e)/(3e) on those events. It also stops at H4, because the paper controls atypical alphabets only to O(b^(−A₀)), against
a projection loss e^(Θ(b log log b/log b)). With both, conjecture 1 follows for C_X < 25/6 (Theorem C). Conjecture 1 gives
no information at a base where Q₁ = 0 (Q₁(32) = Q₀(32) = 0, verified); deriving existence from it also needs Q₁(b) > 0 for all
large b ∈ ℬ, which is open.

## 6. Computations, files, machine use

- `EX/c1h/qcount.c` (C, 128-bit; counts Q_j(b) for (n², n³) by the Lean definitions). On ivory, `cc -O2`, runs for
  b = 8–20 under the wrapper (`nice -n 19 ionice -c3`, `ulimit -v 1500000`, `timeout`), output `EX/c1h/small_bases.txt`.
  `EX/c1h/smallq.py`, an independent transcription, agrees at b = 8, 10, 12.
- M4: niced-process count 0 before the run. `~/claude/exq-c1h/`: `cc -O2 -o qcount qcount.c; nice -n 19 ./qcount 32` under
  `alarm 280`: 51.1 s, one process. Output copied to `EX/c1h/b32.out`, console `EX/c1h/run_b32_console.txt`. The files
  `qcount.c`, `qcount` and `b32.out` remain there (mine).
- Model constants (python one-liner, exact rationals; printed above): κ₀ = 0.16063, κ₁ = 0.51313, κ₂ = 0.40860 at b = 2^10;
  0.16000, 0.51200, 0.40960 at b = 2^20 and beyond; exact shares f₀, f₁, f₂ = 0.1296, 0.4608, 0.4096 at b = 2^20.
- Rules: nothing under /tmp written by me (the harness's own cwd file aside); no subagents; clones only read. At the end
  (14:57 UTC) `ps` on ivory and on the M4 shows nothing of mine running.
