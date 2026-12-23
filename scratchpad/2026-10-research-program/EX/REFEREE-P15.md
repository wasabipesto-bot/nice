# Referee report on P15 (`EX/P15-EXTERIOR.md`)

Written 2026-12-23 17:22 UTC by an agent of this program, alone, as referee of P15. Labels: **[P]** proved here, **[V]** verified
by computation (script, command, output), **[R]** read (source and place), **[S]** a source's claim (unchecked), **[J]** my
judgement. "Paper" = the read-only clone, `paper/Conjecture_3.md` of a local clone of `github.com/zeolite311/Nice3-proof` (@ 389b0ab), cited by
line. H8, H10, H27 = `EX/H3-SECTION8.md`, `EX/H3-SECTION10.md`, `EX/H3-CALLED.md`. C1.3 = `EX/C1-CONDITIONAL.md`. My files:
`EX/p15-ref/`. Nothing in `EX/p15/` or in the report was changed.

## Verdict per item

| item | verdict |
|---|---|
| 1. Statements, family, definitions, H3⁺ | ℬ is exactly the pinned family [R, V]; all objects are C1.3's [R]. **Repair R1** (wording of H3⁺'s reading depth) and optional **R2** (§8 (3), (6) can be replaced by §4 (1)'s first assertion) |
| 2. H4 from §4 (2) | **proved as stated** [P, re-derived line by line], conditional on §4 (1)–(2) and §8 (1). The reversal of C1.3's judgement is **correct** |
| 3. Q₀ ~ M₀, (4/25 + o(1))·M₁, EXT-b | **proved as stated** (conditional); 4/25 recomputed; EXT-b proved at H10's depth |
| 4. Steps "changed by an explicit factor" | sign identity: **proved** [P, V]. The other rows marked [P] have no written proof: **gap in labelling** (**repair R3**: mark them [J]); none is used by Theorem P15 |
| 5. Assembly | **proved as stated**, with wording **repair R4** (limits of κ in the condition). 0.512 vs 0.4608 is a different normalisation, not an inconsistency [P, V] |
| 6. EXT′, EXT-a⁺ | EXT′ well posed with **repair R5** (quantifiers, ε₁); EXT-a⁺ ⇒ EXT′ **proved with repair R6** (range of W, centring); the claim that EXT-a⁺ "holds for R = ∅" is **wrong as stated** at linear |W| (**repair R7**: weaken C_* to e^(o(b)), which the proof allows and which then does hold for R = ∅ [P]) |
| 7. Recomputation | **agreement in every count** (own C program, own definitions, b = 8–28 full, b = 32) [V] |
| 8. Wording | **repair R8** (the small-base table is mostly off the family); two sentences below |

## 1. The statements

**Family [R, V].** `conjectures/lean/NicenessConjectures/Basic.lean` of a local clone of `github.com/danstoyell/nice_numbers_research` line 54 (head 2c578d2):
`powTwoFamily : Set ℕ := {b | ∃ k, 3 ≤ k ∧ ¬ 4 ∣ k ∧ b = 2 ^ k}`; `Statements.lean` lines 19–20: `conj1 := ∃ B, ∀ b ∈
powTwoFamily, B ≤ b → Q b 2 3 1 ≤ (b / 2) * (b / 2 - 1) * Q b 2 3 0`. So ℬ = {2^k : k ≥ 3, 4 ∤ k} = {8, 32, 64, 128, 512, …}
exactly, and Theorem P15's conclusion is the Lean inequality. ℬ consists of admissible prime powers (C1.3 §0), so CT and the
paper apply.

**Definitions [R].** Q₀, Q₁, M₀, M₁, m = b/2, "level-one" (T_(a,c)), the exterior (all of n², cube indices < L and ≥ 2L),
X, X^R, D (L + r labels), ν(R, A), Λ_b, bias: all are C1.3's (§0, §2, §3), used unchanged. "Doubled label" = a label of R
(twice in the exterior). "Pair pattern" = 𝒫_r of P15 §1 (|𝒫₂| = m(m − 1), |𝒫₁| = 2m(m − 1)). "Atypical-alphabet part" = the
Λ_b·Pr(… ∩ {bias(D) > ε₁/8}) term of EXT′. P15 defines the last three only in §1; they should be referred to there from
the Outcome (cosmetic).

**H3⁺ and reading depth [R, from the readings' own tables].** H3 (CONDITIONAL §2) = §8 (1), (3a), §10 (2e), (3e), §17 (3),
(5) and the proofs of (4), (6). Added by P15:

| statement | line | used for | reading depth |
|---|---|---|---|
| §4 (1), (2) | 201, 206 | Theorem H4 | §4's own steps re-derived by H8 (§3 of H8); the estimates §4 calls (§2 mixing (2), §3 offset energy, §4.2's extension of §2) were only read by H8 and re-derived by H27 (items 1, 2, 4). One reader per item, §4.2 partly two. Uniformity in the list (u ≤ b/20), in the class, and C′ independent of G: traced by H8 §3 [R] and re-read by me at lines 186–254 |
| §8 (3), (6) | 631, 662 | Theorem H4 step 1 | re-derived by H8 (§2 of H8), one reader |
| §10 (1), (1t) | 826, 845 | EXT-b | re-derived by H10 from the paper's sketch, with H10's repair R1 (needed for (1t) at E up to N^(10⁻⁹)); one reader |

None of these is in Lean for this use (the outside Lean development proves conjecture 3's lower bound for b = 2^k; I did not
check whether any of its theorems contains §4 (2) at linear list size).

**Repair R1.** P15's "H8 and H10 read all of these line by line and found them correct" should read: "§4 (1)–(2) and §8 (3),
(6) were re-derived by H8, with the parts of §§2–4 they call re-derived by H27; §10 (1), (1t) by H10 with its repair R1; one
reader per item, a written outside proof, not machine-checked." The theorem's hypothesis should name H3⁺ as "the paper's
statements … as written", not as "checked".

**Repair R2 (optional, simplifies H3⁺) [P].** Theorem H4 uses §8 (3), (6) only to get Pr(J) ≤ e^(O(b/log b))·Pr(X). §4 (1)'s
first assertion gives this directly: Pr(J) = (1 + O(b^(−1/9)))(b)_m/b^m and, by §8 (1), Pr(X) = (1 + O(b^(−1/9)))(b)_(b−L)/b^(b−L),
so Pr(J)/Pr(X) ≤ 2·b^k/(d)_k ≤ 2·5^k with k = t_s + 2g = d − L = O(b/log b) (since (d)_k ≥ L^k and L/b ≥ 1/5). So H3⁺ can be
H3 + §4 (1), (2) + §10 (1), (1t). §4 (2) is itself derived from §4 (1) (line 254).

## 2. H4 from §4 (2)

**What §4 (2) says [R, lines 186–206, 250–254].** b → ∞ through admissible prime powers; n uniform on the legal band in any
class mod b − 1 or nonempty union (so on A_b); G fixed large; g = ⌈Gb/log b⌉, v = ⌈1000b/log b⌉; m = b − L − 2(g − v) − 2g
tested exterior positions (the whole square except its central 2(g − v) digits; the cube outside [L − g, 2L + g)); J = their
joint distinctness; d = b − m deterministic. "For any fixed list A of u ≤ b/20 distinct labels … uniformly, Pr(J) =
(b)_m/b^m(1 + O(b^(−1/9))), Pr(J(A)) ≤ C(b − u)_m/b^m", hence Pr(A ⊆ D | J) ≤ C′(d)_u/(b)_u. There is no ε and no free depth:
the list size runs up to b/20, the constant is uniform in A and u (it is ≤ (20/19)^(2T+2H)(1 + o(1)) with T, H absolute; H8 §3,
line 250), and the threshold in b depends on G only.

**The proof, line by line [P].**
- X ⊆ J and D ⊆ D₀: the tested positions are exterior positions, so labels absent from the exterior are absent from them; on
  X they are distinct. |D₀ ∖ D| = k = t_s + 2g. Correct.
- Step 1 (Pr(J) ≤ 2·6^(t_s+2g)·Pr(X)): from (3), (6), p_c p_s Pr(J)(1 + O(b⁻²)) = Pr(X) + O(e^(−7b)) and Pr(X) ≥ e^(−0.48b);
  p_c ≥ (L/b)^(2g), p_s ≥ ((d − t_s)/b)^(t_s) ≥ (L/b)^(t_s). Correct (5 in place of 6 also works; see R2 for a shorter route).
- Step 2: exp(λΣ_(D₀)h) = ∏_(x∈D₀)(1 + (e^(λh(x)) − 1)) has nonnegative coefficients since h = 1 + f ≥ 0. For |W| ≤ b/20, §4 (2)
  bounds Pr(W ⊆ D₀ | J) by C′·Pr(W ⊆ U); summing all W gives ≤ C′·E exp(λΣ_U h). Tail: C(b, w) ≤ (eb/w)^w ≤ (20e)^w and
  e^(2λ) − 1 ≤ 6λ give Σ_(w>b/20)(120eλ)^w ≤ 2·2^(−b/20) for λ ≤ 1/(240e). Centring factor e^(−λd(1+f̄)) ≤ 1 since f̄ ≥ −1.
  Hoeffding 1963 Thm 4 plus Hoeffding's lemma (range 2) gives E exp(λΣ_U(f − f̄)) ≤ e^(dλ²/2). Correct.
- Step 3: Markov with μ = min(s, λ₀): e^(−μsd + μ²d/2) ≤ e^(−μ²d/2); the tail term 2^(1−b/20)e^(−μsd) ≤ 2e^(−0.034b) is below
  2e^(−μ²d/2) because μ²d/2 ≤ λ₀²b/2 ≈ 1.2·10⁻⁶b. With s = ε/(2√2) (real or imaginary part, two signs: four sums), d ≥ b/5 and
  a union over 1 ≤ h < b: Pr(bias(D₀) > ε/2 | J) ≤ 4b(C′ + 2)e^(−c(ε)b), c(ε) = min(ε²/8, λ₀²)/10. Correct.
- Step 4: |mean_D| ≤ (d/L)|mean_(D₀)| + k/L ≤ |mean_(D₀)| + 2k/L, and 2k/L = O(1/log b) < ε/2 for large b. Then
  Pr(X ∩ {bias(D) > ε}) ≤ Pr(J)·Pr(bias(D₀) > ε/2 | J) ≤ e^(−c(ε)b + O(b/log b))·Pr(X). Correct. The conditioning on X is
  handled exactly by step 1 (a ratio e^(O(b/log b)), the price of passing from X to the larger event J).

**Is c(ε) large enough?** The use (C1.3 (B.3) and step 6′) needs only Λ_b·Pr(bias(D) > ε₁/8 | X) → 0, i.e. c(ε₁/8)·b beating
log Λ_b + O(Gb/log b) = O(b log log b/log b). Any fixed c > 0 does; no rate is needed. Q-ROUTES Proposition K (K > 2.3322)
concerns H1's decay against the number of alphabets, a different quantity; it does not enter here. The threshold is
astronomically large (c(ε₁/8) ≤ λ₀²/10 ≈ 2.3·10⁻⁷, so log b must exceed roughly 10⁷·G·(log log b)) and ineffective (ε₁ is H2's).
[P, J for the size.]

**The reversal.** C1.3 judged from (1a) and (3a) that the paper gives only about exp(−b^(1−δ)). That judgement overlooked that
§4 (2), on J rather than X, holds for lists of linear size. The reversal is correct [P]. Theorem H4 is therefore proved
from the paper's §4 (1)–(2) and §8 (1) (or §8 (3), (6)), at the reading depth of the table in §1: one line-by-line reading per
item, a written outside proof.

## 3. Q₀ ~ M₀, the 4/25 bound, EXT-b

**Corollary (C1.3 Theorem B without H4): proved as stated [P].** Uses, marked:
- lower bound Q₀ ≥ (1 − o(1))M₀: CT (H1, H2, H3 in full);
- upper bounds: H1 (steps 2′–4′, η_tot, K > 1 + 2.2 ln 2), H3's §17 (3), (5), (6) and §10 (3e) (steps 3–4), H2 via Lemma M
  (step 5′), §10 (2e) (step 6′), §8 (1) (ledger), Theorem H4 at ε = ε₁/8 (from §4 (1)–(2) and §8 (1));
- (ii) adds #odd(D)·#even(D) ≤ (L/2)² and #arr ≤ L!.

4/25 recomputed: κ₀ = L²/(m(m − 1)) → (1/25)/(1/4) = 4/25; exact values 0.204167 (2^5), 0.170363 (2^6), 0.160626 (2^10) [V,
`refcheck.out` (A), from first principles: Σ ν·(b − 1)L!/b^L over the pairs, divided by M₁/|A_b|]. The model share
f₀ = (1 − q²)² → 0.1296, q = 4/5, checked by enumerating the four copy positions at b = 8, 10, 12 [V, (B)].

**EXT-b: proved as stated [P], at H10's depth.** The decomposition into low block, guards, high block is H10's item P; replacing
sets by multisets with multiplicity ≤ 1 off R and ≤ 2 on R gives ≤ 2^(b−r)3^r per block, ≤ 4^b·9^r pairs; F carries the
pattern test and Ψ; D is a function of the guards and the fixed multisets, not of the averaged ends, so ΠF = 1[…]·E_(W*)Ψ. The
error is uniform in R (fixed R per statement, the count 9^r ≤ 81 is uniform), w and Ψ. (2e) needs (1) at E = e^(Kb) (no R1
needed); (3e) needs (1t) with R1.

## 4. The steps "changed by an explicit factor"

**Sign identity: proved [P] and verified [V].** Re-derivation: if the R-counts differ from s or 2 − s, or a non-R label
repeats within o or within w, both sides vanish. Otherwise o uses exactly N_o distinct non-R labels (all needing sign +1) and
w uses N_w (all needing −1); a shared label needs both signs, so the product vanishes; if disjoint, the N_o + N_w signs are
fixed and the rest free, so the mean is 2^(−(N_o+N_w)). Summing over s ∈ {0,1,2}^R: for each (o, w) at most one s matches
(s(x) = count_o(x)), giving the indicator that o ⊎ w has R doubled and the rest distinct. My exhaustive check, own code and
parameters (b, |o|, |w|, R) = (4, 3, 3, {0, 2}), (5, 2, 2, {1, 3}), (6, 3, 2, {0}), (5, 4, 2, {4}): 100,750 cases, 0 mismatches
[V, `refcheck.py` (C)].

**The other rows marked [P] in P15 §5 (§8.1 (3), §8.2 (4)–(6), §5 via the run reduction, §8.3, §8.4).** Each has a one-line
reason, not a proof. Read as sketches they are plausible [J]:
- §8.2 (4) is a finite identity and does extend: the valid M′ are the arrangements of a multiset, and the projection is their
  Θ-Fourier mean.
- §5 via the longest run free of doubled copies is Lemma M's mechanism. It still needs §5's inclusion hypothesis on J^R, which
  is open.
- §8.1 (3) is understated. When R-copies may sit in the averaged cube windows, the completion probability depends on how many
  copies remain (0, 1, 2 per label). Pr(X^R) becomes a sum of ≤ 3^r terms p_c(s)·Pr(X₁^(R,s)), each with its own "rest"
  event that needs its own count.

**Repair R3.** Mark these rows [J] ("expected explicit factor, sketch"), keeping [P] for the sign identity and for §10
(2e)/(3e) (P15 §3). Theorem P15 does not use them; they bear only on the open route to EXT-a⁺.

## 5. The assembly

- **Recomputed [P, V].** κ₁ = 4(n_e)₂L/(b)₃ → 4·(16/25)·(1/5) = 64/125 = 0.512; κ₂ = (n_e)₄/(b)₄ → 256/625 = 0.4096. The
  condition is 4/25 + C₁·0.512 + C₂·0.4096 < 4, i.e. C₁·0.512 + C₂·0.4096 < 3.84 = 96/25. With C₁ = C₂ = C:
  C < (96/25)/(576/625) = 25/6 exactly. Uniform model C = 1: 1.0816·M₁, margin 4/1.0816 = 3.698. Finite-b thresholds:
  4.1426 (2^5), 4.1458 (2^6), 4.1591 (2^7), 4.1654 (2^10); 3.949 at b = 8 [V, (A)].
- **0.512 vs 0.4608.** This is a different normalisation, not an inconsistency [P]. With q = n_e/b → 4/5, the exact model share
  of one doubled label in the exterior is f₁ = 2q²(1 − q²) = 2q²[2q(1 − q) + (1 − q)²] = 0.4608. The bound uses #arr(Z) ≤ L!.
  This counts the case "both copies of the other doubled label in the middle" with weight 1 instead of 1/2, which gives
  2q²[2q(1 − q) + 2(1 − q)²] = 4q²(1 − q) = κ₁. So κ₁/f₁ → 2/(1 + q) = 10/9 [V, (B)]. κ₂ = f₂ exactly.
- **Direction and m(m − 1).** F2 gives M₁ = (m(m − 1)/4)·M₀. So Q₁ ≤ (κ + o(1))M₁ and Q₀ ≥ (1 − o(1))M₀ give
  Q₁ ≤ ((κ + o(1))/(4(1 − o(1))))·m(m − 1)·Q₀ ≤ m(m − 1)Q₀ once κ < 4. "4·M₁/M₀" = m(m − 1) is the pinned right side
  (b/2)(b/2 − 1). Correct.
- **Repair R4.** P15 writes "C₁κ₁ + C₂κ₂ < 96/25" with κ_r both finite and limiting. It should read
  C₁·64/125 + C₂·256/625 < 96/25.
- **"Sufficiently large" depends on:**
  - the thresholds of H1 (b₀, K), H2 (b₂, δ(b)) and the paper's statements (for the chosen G);
  - EXT′'s o(1) and the margin 96/25 − (C₁·64/125 + C₂·256/625);
  - the convergence of κ_r;
  - Theorem H4's requirement c(ε₁/8)b ≫ b log log b/log b.

  All are ineffective, as stated.

## 6. EXT′ and EXT-a⁺

**EXT′ well posed: yes, with repair R5.** Fully quantified it reads: there are constants C₁, C₂ ≥ 0 with C₁·64/125 + C₂·256/625
< 96/25 such that, for r = 1, 2, limsup over b ∈ ℬ of LHS_r(b)/Σ_(𝒫_r)ν ≤ C_r. Here n is uniform on A_b, D has the L + r
labels absent from the exterior, and ε₁ = ε₀(10⁸, 1/40) is H2's constant. Because ε₁ is defined only through H2, EXT′ as
written depends on H2's constant. The hypothesis-free form is "for every fixed ε > 0" (stronger); either should be said.
Using it in step 6′ is correct: (b + Λ_b)/(b − 1) ≤ Λ_b for b ≥ 3, so step 6′'s bracket is ≤ (b − 1)(1 + o(1))·LHS_r [P].

**EXT-a⁺ ⇒ EXT′: proved with repair R6 [P].**
- The atypical clause applies EXT-a⁺ to A ∪ W with |A ∪ W| ≤ b/20 + 2. Either state EXT-a⁺ for |W| ≤ b/20 + 2, or cut the
  expansion at b/20 − 2 and take λ₀ = 1/(252e).
- U′ is uniform in [b] ∖ (R ∪ A), whose mean of e(h·/b) is O(1/b), not 0; absorbed.
- The identity ν(R, A ∪ W) = ν(R, A)·Pr(W ⊆ U′) holds: under the model, given X^R ∩ {A ⊆ D}, the non-R exterior labels are a
  uniform (n_e − 2r)-subset of [b] ∖ (R ∪ A), so D ∖ A is a uniform (L + r − 2)-subset. Checked against the closed form.

**EXT-a⁺'s "(which hold for R = ∅)": wrong as stated; repair R7.**
- For R = ∅ the paper gives Pr(W ⊆ D | X) ≤ C_δ(L)_u/(b)_u only for |W| ≤ b^(1−δ) ((1a), line 674). At linear |W| it gives
  inclusion on J, not on X.
- Its constant is C_δ = C′ + o(1) (H8 §3 table), not 1 + o(1) as P15 says [R]. That the constant tends to 1 for bounded u
  follows from line 250 (the starting-pair ratio → 1 for a bounded list), but neither the paper nor H8 states it [J].
- The proof of EXT-a⁺ ⇒ EXT′ uses C_* only multiplied by e^(−c(ε)b). So C_* may be replaced by e^(o(b)), and in that form
  the R = ∅ case is proved [P]: Pr(X ∩ {W ⊆ D}) ≤ Pr(J ∩ {W ⊆ D₀}) ≤ 2C′(b − w)_m/b^m. Also
  ν(∅, W) = (b − w)_m/b^m·(b − w − m)_k/b^k ≥ (b − w)_m/b^m·(0.14)^k with k = O(b/log b), so the ratio is ≤ e^(O(b/log b)).
- Repair: state EXT-a⁺'s first clause with e^(o(b)) in place of C_*, and replace the parenthetical by "for R = ∅ the first
  clause follows from §4 (1)–(2) and §8 (1) (proof above); the second is (1a) with constant C_δ."

**Is EXT′ strictly weaker than H4 ∧ EXT, and is anything lost?**
- (EXT-a ∧ EXT-c) ⇒ EXT′ with C₁ = C₂ = C_X [P, summing]. H4 and EXT-b are now theorems (given H3⁺).
- "Strictly weaker" cannot be proved for statements about one fixed sequence of numbers. What holds is that EXT′ asks for
  less: aggregated, one-sided, at one ε. P15 says only "the converse is not claimed", which is right.
- Nothing needed by Theorem C is lost: step 6′ uses exactly the aggregated sums [P, by inspection of C1.3 step 6′].

## 7. Recomputation [V]

`EX/p15-ref/extref.c`: my own program, written from the Lean definitions, not from `ext.c`.
- **Definitions.** word = digits(n²) ++ digits(n³); the band by binary search on len(n²) + len(n³) under the cut
  n < b^((b−2)/5+1); exterior = word positions outside [S₂ + L, S₂ + 2L).
- **Mode "full".** A_b membership is decided by the digit sum (Lean's DigitSumOK). The congruence n²(n + 1) is checked
  against it: 0 disagreements for every b ≤ 28.
- **Mode "cong"** is used for b = 32. T₁ is counted by explicit loops over (R, A).
- **Runs.**
  - ivory, under the wrapper, load 0.70: b = 8–14 (`ivory_small.txt`).
  - M4 (busy count 1, 1, 1 before the three runs): b = 16–24 (1 s), 28 (7 s), 32 (37 s, alarm 280)
    (`runs_16_24.txt`, `run28.txt`, `run32.txt`).
- **Agreement.** Every field agrees with P15's `all_runs.txt` at every b run (8, 10, 12, 14, 16, 18, 20, 22, 24, 28, 32):
  - |A_b|, X₀..₂, S₀..₂ and Q₁ by r;
  - b = 32: |A_32| = 150,656,514, X = 138, 5328, 75976, S = 1409, 4717, 3038, Q₀ = Q₁ = 0;
  - b = 8: Q₁ = 1 (r = 1), Q₀ = 0.
- **Ratios.** `refcheck.py` (D), with ν computed by direct counting: identical to `ratios.out` to two decimals at every b.
- **Model constants** recomputed from first principles: (A), (B) above.
- **ℬ up to 16 is {8} only.** The other bases in P15's table (20, 22, 24, 28, 30) are not in ℬ, and 20, 22, 24, 28, 30 are
  not prime powers at all. In P15's table only b = 32 lies in the family. b = 64 is out of reach (the band runs to 64^13).

## 8. Wording

- **Repair R8.** "At every base b ≥ 20 the measured C₁, C₂ lie in 0.63–0.91" should say "at the even bases 20–32 (of which
  only 32 is in ℬ, and 20–30 are not prime powers)". The paper's statements do not apply at those bases.
- "Proved" depending on less-read parts: Theorem H4 and EXT-b are proved from statements at the depth of §1's table (one
  reader each, written proof). Say so where "proved" is used (R1). The §5 table's [P] marks are R3.
- "Exactly the pinned family": correct (§1).
- Nothing in P15 asserts conjecture 1 unconditionally. The Outcome's "Then conj1 holds as pinned" is inside a conditional
  theorem and is fine. §9's "H4 is proved" should read "H4 is proved from the paper's §4 (1)–(2) and §8 (1)".

**Two sentences for the public record.** "Assume the open estimate H1 and the lemma H2 (checked once, not refereed twice), together with the outside paper's statements §4 (1)–(2), §8 (1), (3a), §10 (1), (1t), (2e), (3e) and §17 (3)–(6) as
written (each read line by line once by this program, not machine-checked), and one further open estimate, EXT′, an
aggregated upper bound with constants C₁·64/125 + C₂·256/625 < 96/25 for level-one exteriors with one or two repeated labels;
then conjecture 1 holds for all sufficiently large b in its pinned family {2^k : k ≥ 3, 4 ∤ k}, with an ineffective
threshold. Under the same hypotheses without EXT′, the large-deviation statement H4 for the unused alphabet follows from
the paper's §4 (2), so Q₀ = (1 + o(1))·M₀ and the level-one roots with distinct exterior number at most (4/25 + o(1))·M₁;
nothing here is unconditional, and EXT′ is open."

## 9. What I did not check

- Whether the outside Lean development contains §4 (2) or a two-sided §8 (1) for b = 2^k.
- §§2–3 of the paper and the pattern versions of §§2–4 (open in P15 too).
- §10 (1), (1t) themselves: I used H10's reading.
- C1.3's Theorems B and C beyond the places P15 changes: I relied on REFEREE-C1H for the rest.
- Whether Q-ROUTES Proposition K's K > 2.3322 serves the upper bounds. My judgement is that it does, since every D in (B.3)
  has |D| = L or L + r, but I did not write it out.
- The H1 hypothesis itself.

## 10. Housekeeping

- ivory: one `cc -O2` and four sub-second runs under `nice -n 19 ionice -c3 bash -c 'ulimit -v 1500000; timeout …'`, load
  0.54–0.70. Nothing under /tmp; the clones were only read.
- M4: the busy count was 1, 1, 1, 2 before the four runs (one process at a time, each under 40 s). Files are in
  `~/claude/exq-p15ref/` (extref.c, extref, refcheck.py, outputs) and are left there.
- Nothing of mine is running on either host (see the hand-back).
- Rules not followed: none.
