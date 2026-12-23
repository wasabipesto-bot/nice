# Referee report on EX/C1-CONDITIONAL.md (C1H: what H1 gives for conjecture 1)

Written 2026-12-23 15:08 UTC by a referee agent of brief 2, alone. Labels as in the brief's rule 8. "Report" = the report
under review, `EX/C1-CONDITIONAL.md`. "CT" = `EX/CONDITIONAL.md`. "Paper" = the read-only clone, a local clone of `github.com/zeolite311/Nice3-proof`, `paper/Conjecture_3.md` (cited by line). My files are in `EX/c1h-ref/`. I did not
read `EX/c1h/` before my recounts were finished.

## Verdicts in brief

| item | verdict |
|---|---|
| 1. §0: Lean statement, definitions, F1, F2, Proposition A | proved as stated, with two cosmetic repairs (R1, R2) |
| 2. §1: recounts b = 8, 10, 12, 32 | the author's numbers are reproduced exactly; the logical claims of §1 need a repair (R3) |
| 3. §2: CT's machinery two-sided except in two places | correct (an inference from CT's proof, which CT's text does not state for D ∉ 𝒟; I re-checked it) |
| 4. Lemma M | proved as stated; uses H2 only in its recorded form |
| 5. Theorems B and C | proved as stated (conditional); constants confirmed; H4, EXT-a, EXT-c precise; EXT-b needs its uniformity written out (R4) |
| 6. Proposition R | proved, to the same standard as the paper's Theorem 1; every cited place states what the report says; labelling repair (R5) |
| 7. "my judgement" labels | honest, with two places where a judgement or an unproved claim reads as more (R3, R6) |

No step of the report is wrong. No gap was found in Lemma M or in Theorems B and C as conditional statements.

## 1. Section 0

**Read.** a local clone of `github.com/danstoyell/nice_numbers_research`, `conjectures/lean/NicenessConjectures/Statements.lean` lines 15–20: the quoted doc
comment and `def conj1 : Prop := ∃ B : ℕ, ∀ b ∈ powTwoFamily, B ≤ b → Q b 2 3 1 ≤ (b / 2) * (b / 2 - 1) * Q b 2 3 0`
agree character by character with the report. **Verified by computation** (`diff`): Statements.lean is identical in the
`dan-1130` clone; Basic.lean differs from it only in the doc comment of `I` (line 81). Head 2c578d29. The page wording
(`conjectures.tex`, conjecture "Recover the last two labels" and the paragraph after it) is quoted correctly, and so is the
level list "3, 3, 4, 4, 4, 6".

**Read**, `Basic.lean`, against the report's restatement: `powTwoFamily`, `word`, `rootBound = (b−2)/5+1`,
`lengthRoots`, `DigitSumOK`, `sieveRoots`, `PairBalanced`, `evenDoubled`, `oddDoubled`, `AtLevel`, `Q` are restated
correctly. m = b/2 is the Lean `b / 2`. The level-one word T_(a,c) is correct (pair a doubles 2a, so 2a + 1 is missing;
pair c doubles 2c + 1, so 2c is missing; a ≠ c is forced).

- **Repair R1 (cosmetic).** "These are exactly the admissible powers of two" is false as written: b = 2 and b = 4 are
  admissible (2 mod 5 = 2, 4 mod 5 = 4, neither ≡ 3 mod 4) and not in ℬ. Correct form: ℬ is exactly the set of admissible
  powers of two that are at least 8. (Proved here: 2^k mod 5 = 1 iff 4 | k, since 2 has order 4 mod 5; 2^k ≡ 0 mod 4 for
  k ≥ 2.)
- **Repair R2 (cosmetic).** "This is the paper's A_b": proved here for the admissible b that matter. For b = 5L − j,
  j ∈ {0, …, 3}, rootBound = ⌊(5L − j − 2)/5⌋ + 1 = L, so the cut n < b^L loses no root of length L, and n²(n + 1) = n² + n³.
  Lean's L = ⌊(b + 3)/5⌋ equals the paper's ⌈b/5⌉ for every b ≢ 1 mod 5 (checked for each residue).

**F1: proved as stated** (re-derived): pair i contributes 4i + 1, 4i or 4i + 2; with j of each kind the total is
b(b − 1)/2. I add the converse, which the Lean comment asserts: a pair-balanced word with e even-doubled and o
odd-doubled pairs has digit sum b(b − 1)/2 + (o − e), and the sieve forces o − e ≡ 0 mod b − 1 with |o − e| ≤ m < b − 1,
so o = e. **Verified by computation**: no sieve root at b = 8–20 or 32 is pair-balanced with o ≠ e (`qref` output
`unequal=0`).

**F2: proved as stated** (re-derived: m(m − 1) ordered pairs, b!/(2!·2!) arrangements). **Verified by computation**
(`EX/c1h-ref/smallchecks.py`, `smallchecks.out`): among all 6⁶ words of length 6, 720 = 6! are at level 0 and 1080 =
m(m − 1)·6!/4 at level 1. The reformulation "conj1 at b ⇔ Q₁/Q₀ ≤ 4·M₁/M₀ (for Q₀ > 0)" is correct.

**Proposition A: proved as stated** (re-derived line by line).

## 2. Section 1: recounts and the logic of question (2)

**Verified by computation, independently.** Before reading `EX/c1h/` I wrote two programs from `Basic.lean`:
- `EX/c1h-ref/qlit.py`: a literal transcription (every n < b^rootBound, `Nat.digits` semantics, the Lean level
  predicates). Run on ivory under the wrapper: `python3 -I qlit.py 8 10 12 14 16 18 20`, output `qlit_small.out`.
- `EX/c1h-ref/qref.c`: the band of total length b by binary search (the total length is nondecreasing in n), the residue
  test applied to every n of the band (no residue-class shortcut), digits by generic 128-bit division by b, and a check
  that the lengths just outside the band are wrong. Small bases on ivory (`qref_small.out`), identical to `qlit.py`.
  b = 32 on the M4 in `~/claude/exq-c1ref/`: niced-process count 0 before the run; `nohup nice -n 19 ./qref 32`, one
  process (PID 58116), about 4 min; output copied to `EX/c1h-ref/b32.out`.

| b | my \|A_b\| | my Q₀, Q₁ (other levels) | author's \|A_b\| | author's Q₀, Q₁ (other levels) |
|---|---|---|---|---|
| 8 | 2 | 0, 1 (n = 21) | 2 | 0, 1 (n = 21) |
| 10 | 24 | 1 (n = 69), 1 (n = 63) | 24 | 1 (n = 69), 1 (n = 63) |
| 12 | 33 | 0, 0 | 33 | 0, 0 |
| 14, 18, 20 | 62, 1112, 10638 | 0, 0; Q₃(20) = 2 (64448, 109098) | same | same |
| 32 | 150,656,514 | 0, 0; levels 3: 2162580180, 2219325525; 4: 2218910900, 2262143935, 3194400270; 6: 3207705221 | 150,656,514 | identical roots and levels |

Band for b = 32: [1073741824, 3408917802) = [2^30, …), as the author's `band_start`. The example n = 21 at b = 8 was
checked by hand (441 = 671₈, 9261 = 22055₈). So Q₁(8) = 1 > 0 = Q₀(8): the Lean inequality fails at b = 8 and B ≥ 9. Q₀(32)
= Q₁(32) = 0. All agree with the report.

**The logical claims of §1 (and Answers (2), §5).** The facts proved are: (a) at any base with Q₁(b) = 0 the inequality
Q₁(b) ≤ m(m − 1)Q₀(b) holds whatever Q₀(b) is; (b) conj1 together with "Q₁(b) > 0 for all large b ∈ ℬ" gives existence for
all large b ∈ ℬ. Both **proved here** (trivial). The report goes further: "**Proved here.** conj1 does not imply that a nice
number exists in any base", "Conjecture 1 does not imply existence", and "Existence does not imply conj1 either, so the two
statements are logically independent".

- **Repair R3.** These sentences are not proved, and in the strict sense they cannot be: conj1 and existence are closed
  arithmetic statements, and if either is true the corresponding material implication holds; "logically independent" has no
  proof without a model in which one holds and the other fails. The b = 32 example does not help either, because conj1 is a
  statement about large b. Corrected form (proved): *conj1 gives no information at a base where Q₁(b) = 0 (b = 32 is such a
  base in ℬ); a derivation of existence from conj1 needs, in addition, Q₁(b) > 0 for all large b ∈ ℬ, which is an open
  existence statement of its own; no implication from existence to conj1 is known.* The words "logically independent"
  should go.

## 3. Section 2: is CT two-sided except in two places?

**Read** (CT §§1–6, its step rows in `EX/REFEREE-CONDITIONAL.md` §1, paper lines 1475–1481, 1593–1611). Correct.
- Step 1 (1.1) is an identity; (1.3) is an equality with an absolute error |ε_D| ≤ sup_ψ |err_D(ψ)|.
- Steps 2–4 bound |err_D(ψ)| two-sidedly. CT itself writes "Fix D ∈ 𝒟" at the head of §4, so the claim that the bound holds
  for every D is the report's inference. I re-checked it against CT's text: step 3 uses H1 (no condition on D), Lemma B
  (uniform in v) and the inclusion–exclusion (any D); case A uses F(r) ≤ 2η_b from Lemma B, not the bias of D (unlike the
  paper's own line 1585, which uses the bias hypothesis); step 4 uses §17 (2) = §10 (3e) (any test of D), (5) and the
  re-proved (6) (uniform properties of s, r only). So the inference holds: **proved here** (by reading).
- Step 5: H2 gives |Ξ − (b − 1)| ≤ δ(b) for typical D′ (two-sided); for atypical D′ only |Ξ| ≤ Λ. CT makes Pr(D′ atypical)
  exponentially small only for D ∈ 𝒟 (bias ≤ b^(−1/4), step 6), so for D ∉ 𝒟 the available bound is Λ times the mass, as
  the report says (place (i)).
- Step 6: §10 (2e) and §8 (1) are two-sided. The lower bound takes real parts of Ξ; the upper bound uses |Ξ| ≤ b − 1 + δ.
- Place (ii): §8 (1), (1a), (3a) (paper lines 616–618, 672–674, 717–720), §10 (2e), (3e) (lines 1009–1017) are all stated on
  X or conditional on X. **Read.** My grep for "repeat", "collision", "coincid" agrees with the report's: the only
  coincidence counts are §3's (line 178) and §4's collision handling for distinct lists. I read §§8, 10, 15–17 in full; §§2–7
  only by grep, so "none of the paper's statements counts exteriors with repeats" is confirmed only to that depth.
- Line 1481 says "The result need not control the contribution of atypical alphabets from above": quoted correctly.
- log Λ_b = Θ(b log log b/log b): proved here from ℓ ≈ 2Cb/log b and log Λ = ℓ(log b − log ℓ + 1) + O(1).
- The exact model split: **proved here** (positions of the four copies are a uniform arrangement) and **verified by
  computation** (`EX/c1h-ref/consts.py`, `consts.out`): f₀, f₁, f₂ = 0.129537, 0.461864, 0.408599 at b = 2^10; limits 81/625,
  288/625, 256/625 = 0.1296, 0.4608, 0.4096.

## 4. Lemma M

**Proved as stated** (for b ≥ b₂). Line by line:
- Given the positions P of the doubled copies (with labels), the rest is a uniform bijection onto U: correct, all words with
  multiset Z′ are equally likely and each placement has |U|! completions.
- At most 2k + 1 ≤ 5 runs; the longest has M ≥ (m′ − 4)/5 ≥ b/30 ≥ μ₁b once 0.036b − 0.8 ≥ b/30 (b ≥ 300); M ≥ 2ℓ for large b.
- R is a function of P, so U_R is a uniform M-subset of U given P, and the word on R is a uniform bijection onto U_R given P,
  U_R and the word off R: correct.
- θ ↦ b^sθ permutes Θ and Θ_off (gcd(q, b) = 1, the reduced denominator is unchanged, so q | b − 1 is unchanged): correct.
  φ depends on θ mod 1 only, since S_τ is an integer.
- (i) is CT step 5's bound, which is a bound on Σ_θ |E_σ e(θS_σ)| (large sieve per block, Cauchy–Schwarz over θ), valid for any
  E with |E| ≥ 2ℓ positions: correct.
- (ii) Hoeffding 1963, Theorem 4 (without replacement dominated by with replacement) with Theorem 2, range 2:
  Pr(|mean − μ| ≥ t) ≤ 2exp(−Mt²/2); t = ε₁/(2√2) gives 2exp(−Mε₁²/16) per part, 4exp(−Mε₁²/16) ≤ 4exp(−ε₁²b/480) for
  both. The reduction from |mean_(U_R)| > ε₁ with |mean_U| ≤ ε₁/2 to a coordinate deviation > ε₁/(2√2) is correct.
- **H2 is used only in its recorded form.** CT §2 (and `EX/LEMMA2-CHECK.md` §1, read) states H2 for every fixed C > 0 and
  μ > 0, with ε₀(C, μ), for all E ⊆ [b] with |E| ≥ μb and bias ≤ ε₀, σ a uniform bijection from {0, …, M − 1}, S_σ = Σ b^jσ(j).
  Lemma M uses it with C = 10⁸ (the C of Θ) and μ₁ = 1/40, for E = U_R, block value S_τ starting at b⁰: exactly that form.
  Only the notational clash (CT's H2 writes φ_E for the bias function, Lemma M for the permutation phase) needs care; it is
  not an error.

## 5. Theorems B and C

**Theorem B: proved as stated**, conditional on H1, H2, H3, H4. Checked line by line:
- Decomposition (B.1): the middle multiset of a level-one root on X_D is Z_(D,a,c) = D + {2a, 2c + 1} − {2a + 1, 2c}, with
  2a + 1, 2c ∈ D; both directions; uniqueness of (a, c). Correct. Z has multiplicities ≤ 2 and k(Z) = #({2a, 2c + 1} ∩ D)
  doubles.
- Step 1′: ∫ e(Σ_a (N_a − Z_a)ψ_a) dψ = 1[N = Z on D̃]; with z ∈ D̃^L and Σ Z_a = L this is 1_Z. Correct.
- Steps 2′–4′: CT's err bound uses only |v_ψ| ≤ 1 (Lemma B) and is independent of the support of v_ψ and of D ∈ 𝒟 (see §3
  above). Correct.
- Step 5′: the y′ with 1_Z(e, y′) = 1 are the #arr(Z − e) integers S_σ; B(Z′) ≤ b − 1 + Λ_b, and ≤ b − 1 + δ₁ when
  bias(U(Z′)) ≤ ε₁/2 (Lemma M, with Θ = −Θ). Correct.
- Step 6′: Ψ ∈ [0, 1] because #arr ≤ m′! and B ≤ b + Λ_b; both parts of the bias split are tests of (D, W), and w = G lies
  in [.01L, .03L], so §10 (2e) applies. The identity b^(−m′)E_(W*)[1[W* ⊆ Z]#arr(Z − W*)g(Z − W*)] = (#arr(Z)/b^L)E_π[g(Z −
  π_ends)] is correct (words with multiset Z ↔ (end word, middle word)). Bias step: |mean_Z − mean_D| ≤ 4/L; Hoeffding with
  t = ε₁/(8√2) gives 4b·exp(−m′ε₁²/256); removing r ≤ 4 copies from m′ moves a mean by at most 2r/(m′ − r) ≤ 8/(m′ − 4)
  (proved here: |rS − m′R| ≤ 2rm′); total ε₁/4 + 4/L + 8/(m′ − 4) ≤ ε₁/2. Correct.
- #odd(D)·#even(D) ≤ (L/2)²: correct (AM–GM). (B.3) follows term by term, including 2m²(m′!(b + Λ)/b^(m′))e^(−ω(b)) and
  m²2^bη_tot.
- Ledger: (L!/b^L)Pr(X) = (1 + O(b^(−1/9)))b!/b^b since (b)_(b−L) = b!/L!; 3·2^(2b+L)e^(−Kb) = e^((2.2 ln 2 − K)b) = o(e^(−b))
  for K > 1 + 2.2 ln 2; M₁/|A_b| ≥ e^(−b). Correct. H4 is used once, with ε = ε₁/8, exactly as stated.
- Part (i): same computation with Z = D (no doubles). Correct; note it needs H4, which CT's lower bound does not.
- The remark that 4/25 exceeds f₀ because the weights 2^(−k(Z)) were dropped: **proved here**: with Pr(2a ∈ D) → p = 1/5
  independently for the two doubled labels, E 2^(−k) → (1 − p/2)² = 0.81, and 0.16 × 0.81 = 0.1296 = f₀.

**Theorem C: proved as stated**, conditional on H1, H2, H3, H4, EXT with C_X < 25/6.
- The partition of level-one roots by r ∈ {0, 1, 2} and the middle multisets (r = 2: Z = D − {2a + 1, 2c}; r = 1, R = {2a}:
  Z = D + {2c + 1} − {2a + 1, 2c}, covering both "2c + 1 ∈ D" (double) and "one copy outside" (single)) are correct and
  exhaustive: only 2a and 2c + 1 can repeat in the exterior.
- The inclusion–exclusion with the torus over R: **proved here** as in the report (image = E′ and N_x = 2 on R force
  multiplicity one elsewhere since |E′| + r = b − L). ≤ 2^(b−L) products, each a digit product of modulus ≤ 1 for fixed ψ;
  H1 pointwise in ψ, then integrate. Correct.
- ν(R, A) = [n_e!/(2^r(n_e − 2r)!)]·(b − r − |A|)_(n_e−2r)/b^(n_e): **proved here** and **verified by computation** by full
  enumeration (`smallchecks.out`: (b, n_e, R, A) = (7, 4, {0}, {1, 2}): 72 = 72; (7, 5, {0, 3}, {1, 2}): 90 = 90;
  (8, 5, {5}, {1, 2}): 600 = 600).
- κ₂ = (n_e)₄/(b)₄ and κ₁ = 4(n_e)₂L/(b)₃: **proved here** ((b − 4)_(n_e−4) = (b − 4)!/L!, (b − 3)_(n_e−2) = (b − 3)!/(L − 1)!).
  **Verified by computation** (`consts.out`, exact rationals): κ₀, κ₁, κ₂ = 0.160626, 0.513127, 0.408599 at b = 2^10 (the
  report's 0.16063, 0.51313, 0.40860); 0.16, 0.512, 0.4096 from b = 2^20 on. Limits: 4/25; 64/125 + 256/625 = 576/625;
  (4 − 4/25)/(576/625) = 25/6 exactly. At b = 2^10 the finite-b threshold is 4.1654, so the theorem's C_X < 25/6 is correct
  asymptotically (it carries + o(1)). Uniform model with C_X = 1: 0.16 + 0.9216 = 1.0816, the report's 1.08.

**Are H4 and EXT precise enough to be hypotheses?** H4: yes (bias, Λ_b and the law on A_b are all defined; Λ_b depends on
the fixed C = 10⁸). EXT-a and EXT-c: yes. **Repair R4 (EXT-b).** "§10 (2e) and §10 (3e) hold with 1_X replaced by 1_(X^R)"
should be written out, because the proof needs the error terms uniform in R and in the test: (EXT-b, 2e) for every w ∈
[.01L, .03L] and every test 0 ≤ Ψ ≤ 1 of (D, W) with |D| = L + r, E[1_(X^R)Ψ(D, W)] = E[1_(X^R)Ψ(D, W*)] + e^(−ω(b)), the
e^(−ω(b)) uniform in r, R, w and Ψ; (EXT-b, 3e) for e^b ≤ E ≤ N^(10⁻⁹) and H(κ) > E^50000,
|E[1_(X^R)Φ(D, V)e(κM/A)]| ≤ b^(O(1))4^b/E with the O(1) uniform in r, R. The report's "uniformly over r ∈ {1, 2}, R" in
EXT's preamble implies this, so this is a wording repair, not a gap.

## 6. Proposition R

**Proved**, to the same standard as the paper's Theorem 1 (it inherits §15's dense estimate, §16 (1), §10 (2e), (3e), §§8–9
typicality). Every line checked:
- 1_(Y₁) = Σ_(i₀)(1_(Y^(i₀)) − 1_Y): correct. The reduction to the uniform estimate for Y^(i₀) and the use of
  Pr(X ∩ Y ∩ 𝒟) = (1 + o(1))p^L Pr(X, 𝒟) and 1 − p ≥ 3/4 (p ≤ 1/4 for b ≥ 16): correct.
- Re-running §17 with i₀ removed: the expansion over I ⊆ [g, L − g) ∖ {i₀} has nonnegative coefficients summing to one; the
  sparse terms are products with h_D on I and constant factors elsewhere, as §17.2 has them; the dense and projected terms
  allow arbitrary bounded factors at i₀; §16 with the mask [b] at i₀ (bias 0, |R_i|/b = 1) gives p^(m′−1); the ends test of
  (2e) carries factor one at i₀ when i₀ ∉ y. Every bound used is uniform in the term and in the cut, hence in i₀. Correct.

The paper's statements as cited (**read**, each in the paper itself):

| cited | paper says | agrees? |
|---|---|---|
| §17 (1), line 1479 | Pr(X, Y, D ∈ 𝒟) = (1 + o(1))Pr(X)p^L, under the dense hypothesis | yes |
| §17.2 coefficients | line 1518: nonnegative, sum one | yes |
| line 1526 | "Put f on M_w equal to the product of the remaining h_D factors, with factor one at all other positions" | yes |
| line 1553 | weights sum O(log(2b)) for v = 1 or a character | yes |
| line 1475 | "The other middle and exterior digits may carry arbitrary complex digit functions of modulus at most one" | yes |
| line 1434 (§16) | "Unrestricted positions are allowed" | yes |
| line 1607 | the family with the bias condition and §15's norm conditions; "Sections 8 and 9 give conditional mass tending to one" | yes |
| §17 display after line 1598 | lines 1601–1603 | yes |
| line 1331 (§15, via the report's "§§8, 9") | norm conditions hold with conditional probability 1 − o(1) by Section 9 | yes |

`EX/H3-SECTION10.md` (a map): its verdict is that every numbered step of §10 is correct or correct with a minor repair;
nothing there touches (2e) or (3e) as used here.

- **Repair R5 (labelling).** "Proved here from the paper's statements" should read "proved here by re-running the paper's §17
  argument (its proofs, not only its statements), given the paper's §8 (1), (3a), §9 typicality, §10 (2e), (3e), §15's
  dense estimate and §16 (1)". In Answers (3), "Pr(X ∩ Y ∩ 𝒟)/Pr(X ∩ Y₁ ∩ 𝒟) → the model ratio p/(L(1 − p))" should be
  "= (1 + o(1))·p/(L(1 − p))" (the ratio tends to 0), and "exactly the fair rate" should be "asymptotically the fair rate".
- The "Standing" sentence "The restriction D ∈ 𝒟 ... cannot be removed by these tools" is an unlabelled judgement; it is
  accurate for the reason of §2 (i) but should carry the label.

## 7. The "my judgement" labels

Checked each place labelled "my judgement" and every bold summary sentence.
- Honest and not overclaimed: the paragraph on Q₁ > 0 being as hard as existence; the reading of what §8 (3a) gives at a
  fixed ε (my own reading of lines 722–726 agrees and is stronger: with λ fixed instead of c√(log b/b) the truncated
  exponential series of line 724 does not converge to a small tail at all); the H2⁺ alternative; "EXT-b looks like the
  cheapest" (consistent with line 1021, which enumerates unordered outside sets); §4's list of what is not provable now.
- "(my judgement) In the uniform model C_X = 1": under-labelled, not overclaimed; it is true by the definition of ν.
- **R6.** Inside the judgement paragraph of §1: "Under H1, H2, H3 the argument of §3 also gives Q₁(b) > 0 (lower bound for
  the exterior-distinct part)". The report writes only upper bounds; a lower bound for Q₁^(0) would need CT's lower-bound
  route (typical D, the congruence, real parts of Ξ for multisets with doubles). It is plausible but not written: it should
  read "I expect that ... (not written out)".
- "Not provable now ... Even Q₀ ≤ C·M₀ is out of reach" (Answers (3), bold): labelled, but phrased as a status. Its content
  is correct as a statement about available bounds: **proved here**, ln Pr(X) = −(1 − 0.2(1 + ln 5) + o(1))b = −(0.478 + o(1))b
  and ln(L!/b^L) = −(1 + ln 5 + o(1))L. Better phrasing: "our routes and the paper's statements give no upper bound below
  |A_b|e^(−(0.478+o(1))b)". The unexplained term "TB-type product bounds" in §4 should be defined or dropped.
- The R3 sentences of §1 are stated as proved; they are not (see §2 above).

## What I did not check

- The paper's §§2–7, 9, 11–15 (read only by grep or not at all); the proofs of §10 (2e), (3e) and of §15 (I relied on the
  statements); EX-B's S1–S6/D1 behind H2.
- CT's own steps 3–4 line by line (I re-checked only the properties the report uses: no dependence on D ∈ 𝒟 or on the
  support of v_ψ), relying on `EX/REFEREE-CONDITIONAL.md` §1 for the rest.

## Machine use and rules

- ivory: `qlit.py` (seconds), `qref.c` small bases (seconds), `consts.py`, `smallchecks.py` (under a minute), each under
  `nice -n 19 ionice -c3`, `ulimit -v 1500000`, `timeout`, load ≤ 0.6 before each run. Nothing written under /tmp by me (the
  harness's own cwd file aside).
- M4: `~/claude/exq-c1ref/` (qref.c, qref, b32.out, b32.err, pid); one process, finished; niced count 0 before and after.
- At 15:07 UTC `ps` on ivory and on the M4 shows nothing of mine running. No subagents. Clones only read. The report under
  review and `EX/c1h/` unchanged. No rule broken.
