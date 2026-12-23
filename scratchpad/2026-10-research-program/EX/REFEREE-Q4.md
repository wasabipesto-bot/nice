# Referee report on EX/Q-ROUTES.md (assignment Q4)

Written 2026-12-23 15:24 UTC (`date -u`) by a referee agent of this program, alone. Read in full: brief 2 of line EX (not published) (sections
"Where the line stands", "Rules", Q4), the machine rules (not published), `EX/Q-ROUTES.md`, `EX/q4/budgets.py`, `EX/q4/budgets.out`,
`EX/CONDITIONAL.md`. Read in part: `EX/CONFIGURATION.md` §4 (Lemma Q's original statement), `ADVISOR/2026-12-23-exist.md`
turn 2 and the summary (the scalar obstruction), `Z3/READING-EXTENSIONS.md` (Theorem A). Not read: the outside paper,
`EX/REFEREE-CONDITIONAL.md` beyond its existence (CONDITIONAL.md's steps were taken as the refereed text), C6A/C6B.
Labels: **[P]** proved here (proof given), **[C]** verified by computation (`EX/q4-ref/check.py` → `EX/q4-ref/check.out`,
command `nice -n 19 ionice -c3 bash -c 'ulimit -v 1500000; timeout 120 python3 -I check.py'`, under a second, load 1.18),
**[R]** read (place), **[J]** my judgement. Notation as in the report and `EX/CONDITIONAL.md` §0.

## Summary of verdicts

| item | verdict |
|---|---|
| Route T statement, Lemma 1 | proved as stated |
| Prop. T1 (T + H2 + H3 ⇒ model rate) | proved as stated |
| Prop. T2 (H1 ⇒ T) | proved, direction right; "weaker than or equal to H1" must read "implied by H1 together with §17 (3)–(6)"; threshold is K > 2.3322 |
| Prop. T3 (T ⇒ Q_full) | proved as stated |
| "Lemma Q ⇒ Q_full" | **gap** (the D-mask on S; also c must be a unit) |
| "Q_full is the first lemma / necessary for any torus route" | necessary for pointwise T only; the rest is judgement |
| Lemma 2 | proved; the budget remark needs a correction |
| Lemma 3 | proved (identity + standard Cramér); numbers confirmed |
| Lemma 4, IE and sign budgets | proved / confirmed |
| Prop. S | proved as stated |
| (E) "proved to suffice" | **wrong label**: no proof exists in the report |
| R5 statement and its comparison with R1 | **wrong** (threshold off by e^(0.18b); "only if κ ≥ 0.545" wrong; R5 does imply R1's L¹ form) |
| (e) K > 1.778 | arithmetic right; **misattributed**: the gain is a re-accounting that holds at the model rate too |
| §4 (b) "exactly 2L − 2r fixed" | **wrong as worded**; a weaker window statement is proved |

## 1. Route T, Propositions T1 and T2

**Statement** [P, checked]. S_b = Pr(X)(L/b)^L/C(b, L) is the uniform-model size of |E[1_(X_D)∏_i v_ψ(z_i)]| at ρ_D(ψ) = 1
when Pr(X_D) = Pr(X)/C(b, L); in the model the size at general ψ is S_b·ρ_D(ψ)^L. So T(κ, ρ₀) asks the comparison error
err_D(ψ) of `CONDITIONAL.md` (1.2) to be e^(−κL) below the model size, with the floor ρ₀. The integrated form
Σ_(D∈𝒟)∫|err_D| = o(Pr(X)L!/b^L) is sufficient by (1.3) (|ε_D| ≤ ∫|err_D|), and pointwise T implies it (proof of T1).

**Lemma 1** [P, re-derived; C]. The moment identity E|S|^(2k) = (k!)²[x^k]f(x)^L (multinomial expansion and orthogonality),
the coefficient bound [x^k]f^L ≤ f(x)^L x^(−k), C(2k, k) ≥ 4^k/(2√k) (k ≥ 1), and both parities check line by line. Constants:
even L, 2√k = √(2L); odd L, f(x)·2√k ≤ f(0.647)·√(2L) = 2.488√L ≤ 3√L; e^(2k g) ≤ e^(L g) since g > 0. My own evaluation:
κ_T = 0.089580 at x* = 0.64664, f(0.647) ≤ 1.759487825517 (exact rational partial sum + geometric tail), g(0.647) ≤ 0.0895801
< 0.0898 [C]. Remarks: (i) the proof works at any x > 0, so "any κ > κ_T" (verdict 1) is also proved, not only κ > 0.0898.
(ii) "The true rate is κ_T" needs the matching lower bound, which is not written (standard saddle point; the exact ratios
at L ≤ 400 support it): label [C], not [P].

**Proposition T1: proved as stated** [P]. Every line checks:
- The identity E[1_(X_D)1_bij^D] = E[1_(X_D)Π_y 1_bij^D] + ε_D, ε_D = ∫e(−Σψ_a)err_D(ψ)dψ, is `CONDITIONAL.md` (1.1)–(1.3):
  integrate (1.2), exchange the finite sums of Π_y with the integral, apply step 1 inside Π_y (Π_y acts on y with e fixed).
- |ε_D| ≤ e^(−κL)S_b(J_L + ρ₀^L): max(a, c)^L ≤ a^L + c^L, and ρ_D(ψ) for ψ uniform on T^D has the law of ρ (|D| = L).
- Σ over ≤ C(b, L) sets: C(b, L)·S_b = Pr(X)(L/b)^L and (L/b)^L = (L!/b^L)(L^L/L!), giving
  Pr(X)(L!/b^L)[3√L e^(−(κ−0.0898)L) + (ρ₀e^(1−κ))^L] with L^L/L! ≤ e^L. Both terms → 0 under κ > 0.0898, ρ₀ < e^(κ−1).
- Reuse of `CONDITIONAL.md`: only (1.1)–(1.3) (no hypothesis) and steps 5–6. Step 5 uses H2 (any fixed μ; here m ≥ 0.19b) and
  the large sieve; step 6 uses §10 (2e) at w = G ∈ [.01L, .03L], §8 (3a) (for Pr(D ∈ 𝒟 | X)), Hoeffding, and §8 (1) for the
  second form and for T ≥ e^(−b). Their hypotheses are those of the conditional theorem and are met unchanged: T1 changes
  nothing before step 5 except that 2^b·η_tot is replaced by Σ_D|ε_D|. H1 and §17 are indeed not used. D ∉ 𝒟 dropped by
  positivity: correct (each E[1_(X_D)1_bij^D] ≥ 0).

**Proposition T2: proved; the direction is right; the wording must be narrowed** [P]. Steps 2–4 of `CONDITIONAL.md` bound
|err_D(ψ)| for D ∈ 𝒟, every ψ, by η_tot, using H1 (step 3), Lemma B (in-house), and §17 (3), (5) and the proofs of (4),
(6) (step 4). Lower bound of the right side of T at κ = 0.09 + δ, ρ₀ = e^(κ−1−δ): e^(−κL)ρ₀^L = e^(−(1+δ)L) and
ln S_b ≥ −b[0.47811 + 0.50040 + 0.32189] − O(log b) (Pr(X) from §8 (1) with Stirling; C(b, L) ≤ e^(bH(1/5)), the right
direction; the rounding L = ⌈b/5⌉ costs O(1)). Total −(1.50040 + 0.2δ)b − O(log b) [C: 1.50040]. Leading H1 term
3·2^(1.2b)e^(−Kb), so the exact threshold is **K > 2.3322 + 0.2δ** [C]; "K > 2.34" is a valid sufficient value; the other
two terms are e^(−ω(b)) or smaller. ρ₀ < e^(κ−1) and κ > 0.0898 hold, so the T obtained is in T1's range.
**What is proved is exactly:** H1 (with its fixed c\*, η_b, any K > 2.3322) together with §17 (3)–(6) as used in step 4
implies T(0.09 + δ, e^(−0.91)) for small δ > 0. "Route T is weaker than or equal to H1" should read "Route T is implied by
H1 given the §17 inputs of H3"; nothing about the converse is proved (the report says so, [J], correctly).

Side remark [P]: the same re-accounting (count D by C(b, L) instead of 2^b in `CONDITIONAL.md` §5) shows the conditional
theorem itself needs only K > 1 + H(1/5) + 1.2 ln 2 = 2.3322, not 2.525. This is the same number as T2's threshold, which
is no coincidence: T2 at the floor is the ledger of §5 with the D-count corrected.

## 2. Proposition T3 and Q_full

**Statement and proof of T3: proved as stated** [P]. With ψ_a = ca²/b, v_ψ = 1_D·e(c·²/b) and the full product is the
left side. The projected term: Π_y acts on f(y′) = ∏_(j<m)v_ψ(digit j of y′), so c_θ = ∏_j mean_d v_ψ(d)e(−θb^j d) by
independence of the digits of uniform y′ < V, each factor = p·|L⁻¹Σ_(a∈D)e(ca²/b − θb^j a)| ≤ pγ_D. With |Θ| ≤ Q² and
m ≥ 0.19b: Q²b^(−m/3) = exp(2Cb − 0.063 b ln b) = e^(−ω(b)). At this ψ, ρ_D(ψ) = ρ_c(D) ≤ ρ₀, so T gives e^(−κL)ρ₀^L S_b =
e^(−(1+δ′)L)S_b with δ′ = κ + ln(1/ρ₀) − 1 > 0 exactly when ρ₀ < e^(κ−1). Correct. The absolute e^(−ω(b)) is below
e^(−(1+δ′)L)S_b = e^(−O(b)), so Q_full is a relative statement in effect.

**"Lemma Q ⇒ Q_full": gap** [P for the gap]. Lemma Q (`CONFIGURATION.md` §4 [R]; `BRIEF-2.md`) puts the pure phase
e(c_i d²/b) at each i ∈ S and allows arbitrary bounded factors only at the *other* positions. Q_full carries
1_D(z_i)e(cz_i²/b) at every middle position, so at least τL positions of S carry the mask 1_D, which Lemma Q does not
allow (it cannot allow arbitrary factors at S: f_i = e(−c d²/b) would give average 1). Expanding 1_D in characters turns
the phase into e((cd² + hd)/b), which is not of Lemma Q's form, and costs ‖1̂_D‖₁ ≈ √L per position, e^((τ/2)L ln L) =
e^(ω(b)) over τL positions; writing 1_D = 1 − 1_(D^c) and expanding leaves the terms with more than |S| − τL masked
positions uncovered. **Repair (what is proved):** let Lemma Q_D be Lemma Q with, at each i ∈ S, the factor
1_E(d)e(c_i d²/b) for an arbitrary E ⊆ [b] (E = D suffices). Then Lemma Q_D with any K > 2.0549 + 0.2δ′ implies Q_full
for units c [P: expand 1_(X_D) into 2^(b−L) exterior products, S = the middle indices in [.01L, .99L], c_i = c, the
remaining middle positions free; 2^(0.8b)e^(−Kb) ≤ e^(−(1.5004+0.2δ′)b) iff K > 2.0549 + 0.2δ′ [C]]. Whether Lemma Q
implies Lemma Q_D is open. Also: T3 allows c ≢ 0 (mod b); for a prime power b a non-unit c is not covered by Lemma Q at
all, so the comparison is for units only. "K ≥ 2.1" in the report is fine for small δ′.

**H1 ⇒ Q_full directly** [P]: φ = 1_D·e(c·²/b) has F(φ) = p·γ_D ≤ b^(−1/3)/5 ≤ η_b, so H1 applies to the same expansion with
𝒥 = the middle positions in [.01L, .99L]; any K > 2.0549 + 0.2δ′ suffices, and only γ_D ≤ b^(−1/3) is needed (not
ρ_c(D) ≤ ρ₀). So "Q_full is weaker than H1" is proved (in the sense "implied by"), without T2.

**In which sense Q_full is "the first lemma" of Route T.** Proved: pointwise T ⇒ Q_full (for the D satisfying the two
conditions), so Q_full is a **necessary consequence, a special case at one ψ, of pointwise T**. Not proved: (i) that the
integrated (L¹) form of T implies Q_full: the L¹ form allows err_D to be large on a set of small measure; (ii) that Q_full
helps prove T (it is not shown sufficient for anything); (iii) that any torus route must prove Q_full: Lemma 3 shows only
that the trivial bound on quadratic tubes is insufficient, not that Q_full itself is needed. The report's "It is necessary
for T, by T3" is right for pointwise T; "and for any torus route, by Lemma 3" is judgement and must be labelled so;
"first lemma" is a judgement of order of attack, fine as [J]. "Q_full is exactly the statistic of the consultation's
obstruction" is correct for the **scalar** obstruction (Q = Σz_i², tested by e(a(Q − q_D)/b), `ADVISOR/2026-12-23-exist.md`
turn 2 (2) [R]); the thin-mask interval-quadratic version is a different statistic. Note on its strength [P]: the uniform-
model value of the Q_full average is S_bρ_c(D)^L with ρ_c(D) ≈ L^(−1/2) for typical D, so Q_full asks far less than the
model gives: only e^(−δ′L) below the per-D main-term scale.

## 3. Lemmas 1–4 and the budgets

- **Torus budget** [C]: κ_T = 0.089580, x* = 0.64664, the bound ∫ρ^L ≤ 3√L e^(0.0898L)L!/L^L proved (§1 above).
- **Lemma 2: proved** [P, re-derived: E[ε^j] = 1[M | j]; N_a ≡ 1 (mod M), M ≥ 2 forces N_a ≥ 1, Σ N_a = L = |D|]. The
  budget remark needs a correction [P, C]: for even L = 2k, |S|^(2k) is a trigonometric polynomial with frequencies
  n_a ∈ [−k, k], so the average over μ_M^D of ρ^L **equals** J_L as soon as M > L/2 (checked: L = 4, M = 3 gives 28 = torus;
  L = 6: M = 3 gives 1026, M = 4 gives 996 = torus) [C]; and for every M the finite average is ≥ J_L (it counts the pairs
  with n ≡ 0 mod M, a superset of n = 0) [P, even L]. So "the torus is the cheapest" is proved for even L, the torus value
  is reached at finite M (not only "M = ∞"), and "falls with M" is unproved (true at L = 6 for M = 2, 3, 4) [J]. §3 (c)'s
  "a finite subfamily suffices, at a larger budget" should read "a finite subfamily of size (⌊L/2⌋ + 1)^L suffices at the
  same budget (even L); M = 2 costs 0.4114".
- **Sign budget** [C]: limit of (1/L)ln(E|R_L|^L/L!) = max_α H(α) − ln 2 + ln(2α − 1) + 1 = 0.41137 (α = 0.9168), my own
  closed form; the report's 0.4067 at L = 800 approaches it. The "0.41 for signs" is the M = 2 budget, correct.
- **Lemma 3: proved** [P]: translation invariance of Haar measure gives the identity; the rate function of the planar
  unit-step walk is I(u) = sup_s(su − ln I₀(s)) (radial reduction of Cramér in ℝ²; the upper bound is the exponential
  Chebyshev bound, the lower bound standard). My values: I(0.5) = 0.2683, u* = 0.8561, sup_u(ln u − I(u)) = −0.91042
  [C]. Consistency check [P]: ∫ρ^L = e^(L·sup(ln u − I) + o(L)) (Laplace), and ∫ρ^L = e^((κ_T − 1)L + o(L)) (Lemma 1 with
  L!/L^L = e^(−L+o(L))); the two computed numbers agree to five places (κ_T − 1 = −0.91042). Hence the heuristic γ
  threshold e^(−1−sup) = 0.9143 is exactly e^(−κ_T). The claim that the trivial bound leaves an error above the main term
  uses E[1_(X_D)∏1_D(z_i)] ≍ S_b; on average over D this is the outside paper's main result (the proportion
  b!L^L/(L!b^b) = Pr(X)(L/b)^L with all middle digits in D, `BRIEF-2.md` [R]), so the conclusion holds for typical D.
  Main term per D = (b − 1)S_b L!/L^L, "about S_b e^(−L)√L" up to the factor (b − 1)√(2π), harmless.
- **Lemma 4: proved** [P]: Möbius inversion on subsets of D′ gives Ryser; (m/2)^m/m! = (e/2)^m(2πm)^(−1/2)(1 + o(1));
  ln(e/2) = 0.30685 [C]. The inclusion–exclusion rate max_α H(α) + ln α + 1 = 1.27846 (α = 0.7822) [C], matching the
  report's 1.2785.
- **Lemma 4's reading** "one structured T needs relative precision (2/e)^m" is a statement about what a term-by-term
  bound must achieve, [J]-level as a conclusion; the arithmetic is right.

## 4. Proposition S and the routes R2–R5

**Proposition S: proved as stated** [P]. Step 1: err_D(ψ) = Σ_κ F̂(κ)T\*_(D,Φ_ψ)(κ) exactly (Π_y linear; the factor outside y
is Φ_ψ on the 2G end digits). Step 2: b^iκ/A ≡ (κ_(m−1−i) + t_i)/b (mod 1) with t_i ∈ [0, 1) from the lower digits of κ,
so |F̂(κ)| ≤ ∏_i w_(κ_(m−1−i)) and Σ_κ = ∏W. Step 3: W(φ) ≤ (4 + ln b)‖φ̂‖₁ (the kernel bound
Σ_j sup_t|K(h − j − t)| ≤ 4 + ln b re-derived: |K(x)| ≤ 1/(2b‖x/b‖), three terms ≤ 1 and Σ_(m≤b/2)1/m); ‖v̂_ψ‖₁ ≤ √b·√(L/b)
= √L (Cauchy–Schwarz, Parseval). Step 4: ((4 + ln b)√L)^m N^(−ε) = exp(L ln b[(m/2L)(1 + o(1)) − ε]) = e^(−ω(b)) for
ε > m/(2L) + η, then (1.3) and steps 5–6 with an absolute error. Correct; it is H1-free (uses H2, H3 §8, §10 (2e)).
Not proved in the report: (i) the λ-version "ε > (1 − λ)/2 suffices with ends covering a fraction λ": the same proof goes
through **given** §10 (2e) at w = λL/2 and H2 with μ = (1 − λ)/5 (H2 is stated for every fixed μ, so that is available),
but (2e) at those windows is an extra hypothesis; label it "proved modulo (2e) at w = λL/2". (ii) "Plain Weyl gives
1/4" and "pointwise square-root cancellation for cubic Weyl sums is a classical open problem": recalled, [J]; the
digit-window function y(n) is not a polynomial phase (floor and reduction mod b^m), so even 1/4 is not a proved input.
(iii) "S is not weaker than H1" and "R3 stronger than H1 on the core": judgement (the report's note is labelled [J], the R3
"Status" line and verdict 3 state it as fact). What is clear [P]: H1 does not imply S directly, since a character has F = 1
and so is never a designated factor of H1.

**R2, (E_λ) and (E_long): "proved to suffice" is wrong for (E)**. Verdict 3 says both (S) and (E) are "proved to suffice".
There is no proposition or proof for (E) in the report: R2's "What each gives" is [J] for (E_λ) and unlabelled for
(E_long), and its own "Counting consistency" paragraph finds the needed constants incompatible with the paper's as quoted
(A > ~4C against A = 100, C = 10⁸). Moreover (E_long) as stated needs, besides (2e) at long windows, two new hypotheses:
a comparison for singleton products on a core of m₀ = C₁b/ln b digits with error e^(−Ab), and an H2 for alphabets of size
m₀ = o(b), which H2 (|E| ≥ μb, μ fixed) does not cover. So (E) is a sketch with three unproved inputs, not an H1-free
sufficient condition. The coverage numbers for (E_λ) are consistent with the companion's formula
Z = 1 − 0.2(1 − λ)e^(−(1−q)) at q = 0 and the rate identity C(λ, 0) = 0.8 + 0.2λ (`Z3/READING-EXTENSIONS.md` Theorem A [R]):
λ = 1/3 gives 0.95095, λ = 1/2 gives 0.9632; labelled [J] in the report, correctly. Inconsistency: verdict 3 says the
"all but O(ηb) labels" event needs windows (1 − η)L/2; §3 (f) says (1 − 5eη)L/2. The second follows from the coverage
formula (1 − 0.2(1 − λ)/e ≥ 1 − η iff λ ≥ 1 − 5eη); the first is a slip. "Weaker than H1? No, incomparable": [J].

**R3**: statement S(ε) with ε > (1 − λ)/2 + η: see Prop. S; "Combined with Prop. S at λ = 1/2 it would lower the needed
exponent to 1/4, Weyl's": strictly, ε > 1/4 + η is needed, so even a Weyl exponent of 1/4 would not reach it.

**R4 (Ryser)**: the statement Σ_T|err_T| = o(m!/b^m·Pr(X_D)·b) is sufficient [P, by Ryser and linearity of Π_y]. "Dominated
by R1" is a judgement about which precision each needs (e^(−1.28m) vs e^(−0.09L)), not an implication between the two
hypotheses; no implication R1 ⇒ R4 or R4 ⇒ R1 is proved. "Atypical T are an e^(−o(m)) fraction": unproved, [J].

**R5: the stated hypothesis is wrong by a factor e^(0.18b); the comparison with R1 is wrong** [P, C].
- Needed per D: by (1.3) and Cauchy–Schwarz, |ε_D| ≤ (∫|err_D|²)^(1/2), and the sum over ≤ C(b, L) sets must be
  o(Pr(X)L!/b^L). So the sufficient per-D statement is **∫_(T^D)|err_D|² = o((S_b·L!/L^L)²)** (equivalently
  o((Pr(X)L!/(b^L C(b, L)))²)), or the summed form Σ_D(∫|err_D|²)^(1/2) = o(Pr(X)L!/b^L). The report writes
  o((L!/b^L·S_b·C(b, L))²); the ratio of its threshold to the needed one is (L/b)^L C(b, L) = e^(0.1785b + O(log b)) [C], so
  the statement as written does not suffice.
- Collision mass [P, C]: ∫ρ^(2L) = (L!)²[x^L]f^L/L^(2L) = e^((c′−2)L + o(L)), c′ = min_x(ln f(x) − ln x) = 0.74309 (x = 1.6698),
  i.e. e^(−1.2569L), not e^(−1.18L) (the exact finite values are −1.126, −1.183, −1.204 at L = 20, 40, 60: the report's
  1.18 is a small-L value). The pair count therefore needs relative precision e^(−0.743L), not e^(−0.82L).
- R1 ⇒ R5 [P]: pointwise T gives ∫|err_D|² ≤ e^(−2κL)S_b²(∫ρ^(2L) + ρ₀^(2L)), which is o((S_bL!/L^L)²) if **κ > c′/2 = 0.3716**
  and ρ₀ < e^(κ−1). The report's "[P: R1's pointwise bound gives the L² bound only if κ ≥ 0.545]" is wrong twice: the value
  (0.545 = (2 − 0.91)/2 comes from the cruder ∫ρ^(2L) ≤ ∫ρ^L) and the "only if" (nothing shows that a smaller κ fails).
- R5 ⇒ R1's L¹ form [P]: Cauchy–Schwarz on each D gives exactly the integrated condition of R1. So "Neither R1 nor R5 implies
  the other" is false for R1's weakest form; what is true is that R5 is not shown to imply pointwise T, and pointwise T is
  shown to imply R5 only for κ > 0.3716.

**(e): arithmetic right, attribution wrong** [P, C]. With the event weight kept inside the hypothesis (H1_X) and D counted
by C(b, L): K > 1 + H(1/5) + 0.4 ln 2 = 1.7777 [C]. But nothing in this uses "any positive count": the model-rate theorem
needs the same inequality (error below the main term e^(−b+O(log b))), as the report itself says in its last sentence. The
gain comes from (i) a changed hypothesis H1_X (H1 with the weight 1_(X_D)), which is implied by H1 at K + 0.8 ln 2 and is
not known to be implied by H1 at the same K, and (ii) the corrected D-count, which alone gives 2.3322 for the original H1
(§1 above). Verdict line "(e) any positive count buys only a constant: K > 1.78 instead of 2.53" should read: "(e) buys
nothing: trading the model rate for a positive count leaves the exponent unchanged; separately, counting D by C(b, L)
lowers the H1 threshold to K > 2.3322, and the variant H1_X needs K > 1.7777 at the model rate".

## 5. §4, the dead routes; in particular (b)

**(b) "Perturbing r consecutive digits of n anywhere leaves exactly 2L − 2r output digits fixed": wrong as worded; a
weaker statement is proved** [P]. For n′ = n + t b^u, |t| < b^r: n′² − n² = 2ntb^u + t²b^(2u), a multiple of b^u of size
< 2b^(L+u+r) + b^(2u+2r) < b^(L+u+r+1) (u + r ≤ L); n′³ − n³ is a multiple of b^u of size < b^(2L+u+r+1) (the factor 3 and
the lower terms included). Hence:
- the digits of n² and of n³ at positions < u are **exactly** unchanged (no carry goes downward);
- the digits of n² at positions ≥ L + u + r + 1, and of n³ at positions ≥ 2L + u + r + 1, are unchanged **unless a carry
  propagates** into them; they are not guaranteed fixed (the report's own proof says "up to carries", contradicting
  "exactly");
- counting with the fixed lengths 2L and 3L, the positions outside both windows number 2(u + L − u − r − 1) = 2L − 2r − 2,
  not 2L − 2r (the windows [u, L + u + r] and [u, 2L + u + r] are inclusive);
- "fixes" can only mean "outside the window that the difference can touch": nothing is proved about whether digits inside
  the windows actually vary over a given family. A family whose free digits are sparse (the C6A/C6B lanes) has cube
  digits inside the windows that are exact, carry-free functions of the free digits.
The proved consequence that matters is: for every free position u ≤ L − 1 the cube window [u, 2L + u + r] contains every
middle cube position L ≤ p < 2L, so no prescription of n that leaves any digit free guarantees a constant middle cube
digit by the window argument. "So the bijection cannot be confined to o(b) positions" is a judgement: it says the support
argument cannot confine it, not that no design can make the affected digits deterministic. "Even a perfect skeleton would
leave about b^(2/3) boundary digits … against odds e^(−Θ(b^(2/3) log b))" is unlabelled and unproved here: [J].

**(d)** [J], labelled; "averaging over bases gives no orthogonality" is a reasoned judgement, fine as such.
**The torus with exceptional ψ discarded by measure**: proved (Lemma 3), for the trivial bound on tubes.
**Ryser with only typical masks**: Lemma 4 proved; "atypical T are an e^(−o(m)) fraction" [J], unlabelled.
**Fourier-ℓ¹ comparison**: Prop. S proved; "the available saving is N^(−o(1))" is [R] from `CONDITIONAL.md` (e^(−100b)), fine.

## 6. Labels and status wording

Judgements worded as facts, with the wording that would be exact:
1. Verdict 1, "The weakest sufficient statement for the existing chain is … Route T": not proved, and false as worded within
   the report (its own L¹ form is weaker; Prop. S is incomparable). Exact: "a sufficient statement implied by H1 (given §17)".
2. Verdict 1 and T2, "Route T is weaker than or equal to H1": exact is "implied by H1 together with §17 (3)–(6)".
3. Verdict 2, "Q_full is weaker than Lemma Q": gap (§2). Exact: "weaker than H1 and than Lemma Q_D".
4. Verdict 2 and R1, "it is **not** within reach": status as fact. Exact: "the methods examined here (Fourier-ℓ¹ at mass √b
   per digit; the paper's Gowers route, EX-A) do not give it".
5. Verdict 2, "So no torus-based route avoids a quadratic statement": exact is "a torus route cannot use the trivial bound
   on quadratic tubes (Lemma 3)".
6. Verdict 3, "(both proved to suffice, both stronger than or incomparable with H1, both out of reach)": (E) is not proved
   to suffice; the comparisons are [J]; "out of reach" should read "the routes available give no more than e^(−100b) per
   character (S) and end windows of .03L (the paper's (2e)) or about L/6 (the companion's Appendix A, `Z3/READING-EXTENSIONS.md`) (E)".
7. Verdict 4, "Dead" for (b), (d), (a), Ryser: each should read "the routes available give no more than …": (b) the window
   argument confines nothing below 0.6b output positions; (a) the L² route needs a pair count at relative precision
   e^(−0.743L); Ryser needs e^(−1.28m) on atypical masks.
8. R3 "Status. … stronger than H1 on the core": [J].
9. R1 "necessary … for any torus route, by Lemma 3": [J] (§2).
10. §3 (a), "The only 'small explicit family' that suffices is the histogram characters": [J]; Lemma 2 itself exhibits others
    (μ_M-valued sign patterns).
11. Lemma 1, "The true rate is κ_T": [C], the lower bound is not written.
12. Lemma 2 remark, "the budget falls with M … the torus is the cheapest": see §3 above.
13. R2 "(E_long) gives existence": unlabelled; [J] at most.
14. Verdict 3 vs §3 (f): windows (1 − η)L/2 vs (1 − 5eη)L/2; the second is right.

## Chain of implications standing after this reading

All [P] here or in the report as checked, with H3's §§8, 10, 17 inputs and H2 as in `CONDITIONAL.md`:
- H1 (K > 2.3322) + H3(§17) ⇒ Route T(0.09 + δ, e^(−0.91)) (T2).
- Route T(κ, ρ₀), κ > κ_T = 0.08958, ρ₀ < e^(κ−1) ⇒ integrated T ⇒ [with H2 + H3(§8 (1), §8 (3a), §10 (2e))] #nice ≥
  (1 − o(1))(b − 1)b!/b^b·|A_b|, hence existence for large admissible prime powers (T1).
- H1 + H2 + H3 ⇒ existence, now with K > 2.3322 (the D-count correction).
- Route T (pointwise) ⇒ Q_full for units c and D with ρ_c(D) ≤ ρ₀, γ_D ≤ b^(−1/3) (T3); H1 (K > 2.055) ⇒ Q_full directly.
- Lemma Q_D (Lemma Q with masks 1_E at S) (K > 2.055) ⇒ Q_full. **Lemma Q ⇒ Q_full is not proved.**
- Q_full ⇒ nothing (not shown sufficient for T or for existence).
- S(ε), ε > m/(2L) + η, + H2 + H3 ⇒ existence at the model rate (Prop. S), H1-free.
- R5 (corrected statement) ⇒ integrated T ⇒ existence; pointwise T with κ > 0.3716 ⇒ R5.
- (E): no implication proved.

## What I did not check

The outside paper (§§8, 10, 17) and H2's proof: taken as in `CONDITIONAL.md`. Steps 2–6 of `CONDITIONAL.md` were checked only
for what T1, T2, S reuse (that the reused statements and their hypotheses are as quoted); I did not re-referee them. The
lower half of Cramér's theorem in ℝ² (standard). R2's coverage arithmetic beyond the consistency of the two quoted points
and the companion's formula. The lane constructions C6A/C6B. The consultation's three answers beyond turn 2's summary.
The numerical claims of §4 (b) about lanes (b², 9/10, b^(2/3)).

## Files, machine, rules

`EX/q4-ref/check.py` (my own code, written independently of `EX/q4/budgets.py`) → `EX/q4-ref/check.out`; one run on ivory
under the wrapper of the machine rules (not published), under a second, load 1.18 before the run. The M4 was not used. Nothing under
/tmp. Nothing in `EX/Q-ROUTES.md` or `EX/q4/` was changed. Rules not followed: none.
