# Q4: routes to existence that avoid or weaken H1

Written 2026-12-23 15:14 UTC (`date -u`) by an agent of this program, alone. Inputs read: `EX/BRIEF-2.md`, `TOOLS/IVORY-RULES.md`,
`EX/CONDITIONAL.md` (all), `EX/CONFIGURATION.md` (all), `ADVISOR/2026-12-23-exist.md` (the consultation summary; the three
answers were not reread), `Z3/READING-EXTENSIONS.md` (all), `PUBLIC/DEAD-ENDS.md` §§2, 3a, 3b, `C6A/PROOF.md` (statement,
§§0–1, status), `C6B/PROOF-PART1.md` (interface), `C6B/PROOF-PART2.md` §§0, 10, `DAN12/C10U/PROOF.md` §0. The outside paper
itself was not opened; where I use its §17 (4)–(6) or §10 (2e), (3e), I use them **as quoted in `EX/CONDITIONAL.md`**.
Labels: **[P]** proved here (proof in this file); **[C]** verified by computation (`EX/q4/budgets.py` → `budgets.out`);
**[R]** read (place given); **[S]** a source's claim, unchecked; **[J]** my judgement. Notation is that of
`EX/CONDITIONAL.md` §0 (b, L, p = L/b, A_b, X, X_D, D, 𝒟, z_i, y, e, G, m, V = A = b^m, Θ, Q, Π_y, v_ψ, err_D(ψ)).

## Verdict

1. **The weakest sufficient statement for the existing chain is not H1 but Route T** (§2, R1): a bound on the single
   comparison error err_D(ψ) for the full product ∏_i v_ψ(z_i), at relative precision e^(−κL) with any κ > κ_T = 0.08958
   (the torus budget, proved below), only for typical D. **Proved:** Route T + H2 + H3 ⇒ nice numbers at the model rate;
   H1 (K > 2.34) + H3 ⇒ Route T; so Route T is weaker than or equal to H1. Route T only concerns position-independent tests,
   i.e. the characteristic function of the middle histogram.
2. **Proved:** Route T contains the full-length quadratic statement **Q_full** (one constant c, every middle position,
   D-masked, relative saving e^(−(1+δ)L)). Q_full is weaker than Lemma Q, and it is exactly the statistic of the
   consultation's obstruction. It is the first lemma of R1, and it is **not** within reach. **Proved:** the quadratic tubes
   in T^D cannot be discarded by measure (their measure is e^(−I(u)L) with I(u) < 1). So no torus-based route avoids a
   quadratic statement.
3. **New H1-free sufficient conditions** (both proved to suffice, both stronger than or incomparable with H1, both out of
   reach):
   - (S) a single-character comparison for the core integer with saving N^(−ε), ε > m/(2L) ≈ 0.48. Plain Weyl gives 1/4.
     With end windows covering a fraction λ of the middle, ε > (1 − λ)/2 suffices.
   - (E) the end comparison §10 (2e) extended to windows of length L/2 − O(b/log b).

   On the way, the weaker event "X ∩ Y with all but O(ηb) labels used" needs only (2e) at windows (1 − η)L/2 and no H1
   (judgement, following the outside companion's Theorem A).
4. Dead (paragraphs in §4):
   - (b) designed roots plus a small free part;
   - (d) special bases or root subfamilies;
   - (a) as a second moment: it becomes a two-root pair count at precision e^(−0.41L);
   - inclusion–exclusion over subsets (Ryser): it is dominated by the torus and needs precision e^(−1.28m) on Gowers-atypical masks.

   (e) "any positive count" buys only a constant: K > 1.78 instead of 2.53.

## 1. Proved statements

**Lemma 1 (torus budget)** [P, C]. For L ≥ 2 put ρ(ψ) = |L⁻¹Σ_(a≤L) e(ψ_a)| on T^L and J_L = ∫ρ^L dψ. Then
J_L ≤ 3√L·e^(0.0898 L)·L!/L^L. The true rate is κ_T = min_x g(x) = 0.08958 at x* = 0.6466, where g(x) = ln f(x) − ½ln(4x)
and f(x) = Σ_j x^j/(j!)². The exact ratio approaches it: 0.0873, 0.0884, 0.0890 at L = 100, 200, 400 [C (1), (3)].

*Proof.* Take k ≥ 1 and S = Σ_a e(ψ_a). Expanding S^k·S̄^k by the multinomial theorem and integrating gives
E|S|^(2k) = Σ_(k₁+…+k_L=k) (k!/∏k_a!)² = (k!)²[x^k] f(x)^L [C (2): agrees with word enumeration at five (L, k)].
All coefficients are positive, so [x^k]f^L ≤ f(x)^L x^(−k) for every x > 0.

- *L = 2k.* J_L = L^(−L)E|S|^(2k), so J_L·L^L/L! ≤ (k!)²/(2k)!·(f(x)²/x)^k. Since C(2k, k) ≥ 4^k/(2√k), this is at most
  2√k·(f(x)²/(4x))^k = 2√k·e^(L·g(x)).
- *L = 2k + 1.* Since ρ ≤ 1, J_L ≤ L^(−(L−1))E|S|^(2k). The same steps give J_L·L^L/L! ≤ f(x)·2√k·e^(2k·g(x)).

At x = 0.647: f(0.647) = 1.7594878… (exact rational partial sum plus a geometric tail) and g(0.647) ≤ 0.08958 < 0.0898 [C (1)].
So both parities are ≤ 3√L·e^(0.0898L)·L!/L^L. □

For comparison:
- the sign budget (±1 phases) is 0.4067 at L = 800 and rising toward the director's 0.4114 [C (4)];
- the inclusion–exclusion budget Σ_t C(L,t)(1 − t/L)^L/(L!/L^L) has rate 1.2755 at L = 1600, toward 1.2785 [C (6)].

**Lemma 2 (finite averaging)** [P]. Let M ≥ 2, μ_M be the M-th roots of unity, D a set of L labels and z ∈ [b]^L. Then
1_bij^D(z) = E_(ε∈μ_M^D)[∏_(a∈D) ε̄_a·∏_i 1_D(z_i)ε_(z_i)].

*Proof.* The average is 1[z ∈ D^L]·∏_a E[ε_a^(N_a−1)] = 1[z ∈ D^L]·∏_a 1[N_a ≡ 1 mod M]. Each N_a ≥ 0 with N_a ≡ 1 forces
N_a ≥ 1, and Σ_a N_a = L = |D|, so every N_a = 1. □

So the torus may be replaced by any finite group μ_M^D. For M = 2 the test functions are real sign patterns on D. The
budget falls with M, from 0.41 (M = 2) to 0.0896 (M = ∞); the torus is the cheapest.

**Proposition T1 (Route T suffices)** [P, given H2, H3 as used in `EX/CONDITIONAL.md`]. Put S_b := Pr(X)·(L/b)^L/C(b, L) and
ρ_D(ψ) := |L⁻¹Σ_(a∈D) e(ψ_a)|. **Hypothesis T(κ, ρ₀):** there is b₀ such that for every admissible prime power b ≥ b₀,
every D ∈ 𝒟 and every ψ ∈ T^D,

    |err_D(ψ)| ≤ e^(−κL)·S_b·max(ρ_D(ψ), ρ₀)^L.

If T(κ, ρ₀) holds with κ > 0.0898 and ρ₀ < e^(κ−1), then #nice ≥ (1 − o(1))(b − 1)·b!/b^b·|A_b|.

*Proof.* `CONDITIONAL.md` (1.1) and the linearity of Π_y (finite sums exchanged with the integral, then the torus identity
inside Π_y, as in its step 1) give exactly

    E[1_(X_D)1_bij^D] = E[1_(X_D)Π_y 1_bij^D] + ε_D,   where ε_D = ∫_(T^D) e(−Σψ_a)·err_D(ψ) dψ.

Then |ε_D| ≤ ∫|err_D| ≤ e^(−κL)S_b·(J_L + ρ₀^L) by Lemma 1, since ρ_D has the law of ρ. Summing over the at most C(b, L)
sets D ∈ 𝒟:

    Σ_D |ε_D| ≤ Pr(X)·(L!/b^L)·[3√L·e^(−(κ−0.0898)L) + (ρ₀e^(1−κ))^L] = o(Pr(X)·L!/b^L),

using L^L/L! ≤ e^L. Steps 5–6 of `CONDITIONAL.md` (which use H2, §8 (1), §8 (3a), §10 (2e), and not H1) give
Σ_(D∈𝒟) E[1_(X_D)Π_y 1_bij^D] ≥ (1 − o(1))(b − 1)(L!/b^L)Pr(X). Sets D ∉ 𝒟 are dropped by positivity. □

**Proposition T2 (H1 ⇒ Route T)** [P, given H3 as in `CONDITIONAL.md` steps 2–4]. Steps 2–4 there give, for D ∈ 𝒟 and every ψ,
|err_D(ψ)| ≤ 2^L(2^(τL)e^(−100b) + 3·2^b e^(−Kb) + 2^L Q²(2η_b)^(τL/2)).

The right side of T is at least e^(−κL)S_bρ₀^L. Take κ = 0.09 + δ and ρ₀ = e^(κ−1−δ). By §8 (1), C(b, L) ≤ e^(bH(L/b)) and
the constants of `budgets.out` (8), this lower bound is exp(−b[0.47811 + 0.50040 + 0.32189 + 0.2(1 + δ)] + O(log b)) =
e^(−(1.5004 + 0.2δ)b + O(log b)). The leading H1 term is 3e^((0.8318 − K)b). So any fixed K > 2.34 gives T(κ, ρ₀) for
small δ; the e^(−100b) and e^(−ω(b)) terms are smaller still. H1 at any K > 2.53 (what the chain uses) therefore implies
Route T. □

The converse is not known. Route T concerns one family of tests, and nothing in it gives products of different functions
at different positions [J].

**Proposition T3 (Route T ⇒ Q_full)** [P]. Fix c ≢ 0 (mod b) and D ∈ 𝒟 satisfying both:
- ρ_c(D) := |L⁻¹Σ_(a∈D) e(ca²/b)| ≤ ρ₀;
- γ_D := sup_β |L⁻¹Σ_(a∈D) e(ca²/b − βa)| ≤ b^(−1/3).

Then T(κ, ρ₀) gives **Q_full**:

    |E_(n∈A_b)[1_(X_D)·∏_(i<L) 1_D(z_i)e(c z_i²/b)]| ≤ e^(−(1+δ′)L)·S_b + e^(−ω(b)),   δ′ = ln(1/ρ₀) − 1 + κ > 0.

*Proof.* Put ψ_a = ca²/b, so v_ψ = 1_D·e(c·²/b) and the full product is the left side. The projected term is
E[1_(X_D)Φ_ψ Σ_θ c_θ e(θy)] with |c_θ| = ∏_(j<m) |mean_d 1_D(d)e(cd²/b − θb^j d)| ≤ (pγ_D)^m. Hence its modulus is at most
|Θ|·(pγ_D)^m ≤ Q²·b^(−m/3) = exp(2Cb − (m/3)ln b) = e^(−ω(b)), since m ≥ 0.19b. Apply T at this ψ: max(ρ_D(ψ), ρ₀) = ρ₀. □

Two comparisons:
- Lemma Q (any K ≥ 2.1, S = all of [.01L, .99L], constant c_i = c, the exterior expanded into 2^(b−L) products) implies
  Q_full. So Q_full is weaker than Lemma Q and than H1.
- Q_full is the obstruction's statistic: for every permutation of D, Σ z_i² = Σ_(a∈D) a².

**Lemma 3 (the quadratic tubes are heavy)** [P for the identity, C for the numbers]. For any fixed q : D → T and u ∈ (0, 1),
by the translation invariance of Haar measure,

    μ{ψ ∈ T^D : |L⁻¹Σ_(a∈D) e(ψ_a − q(a))| ≥ u} = Pr(|S_L| ≥ uL),

where S_L is a planar walk of L independent uniform unit steps. By Cramér's theorem, Pr(|S_L| ≥ uL) = e^(−L·I(u) + o(L)) with
I(u) = sup_s(su − ln I₀(s)) (standard; I did not re-derive the lower half). I(u) < 1 for u < u* = 0.856 [C (5)]. The main
term per D is about S_b·e^(−L)·√L. A trivial bound |∏v_ψ| ≤ ∏1_D on such a tube (q quadratic, u < u*) therefore leaves an
error of order e^(−I(u)L)·S_b, which exceeds the main term.

So any proof of R1, in L¹ or pointwise, must give a non-trivial bound for E[1_(X_D)∏v_ψ] on quadratic tubes. Heuristic [J]:
if on the tube the product behaved like (u·γ)^L times a coherent quadratic average of size γ^L, the tube would be harmless
only when γ < e^(−1−sup_u(ln u − I(u))) = 0.914 [C (5)]. This is a heuristic level for Q_full's rate, not a theorem.

**Proposition S (single-character reduction)** [P, given H2, H3 steps 5–6]. For D ∈ 𝒟, Φ a product of digit functions
of modulus ≤ 1 on the 2G end digits e, and κ ∈ ℤ/A, put

    T*_(D,Φ)(κ) := E[1_(X_D)Φ(e)(e(κy/A) − Π_y e_κ(y))],   where e_κ(y) = e(κy/A).

**Hypothesis S(ε):** |T*| ≤ N^(−ε) for all such D, Φ, κ and all b ≥ b₀. If ε > m/(2L) + η for a fixed η > 0, then nice
numbers exist at the model rate.

*Proof.*
1. On ℤ/A, f(y) = ∏_(i∈y) v_ψ(z_i) = Σ_κ F̂(κ)e_κ(y). Π_y is linear and Φ_ψ = ∏_(ends) v_ψ is an admissible Φ. Hence
   err_D(ψ) = Σ_κ F̂(κ)·T*_(D,Φ_ψ)(κ) exactly, and |err_D(ψ)| ≤ (Σ_κ|F̂(κ)|)·sup|T*|.
2. Σ_κ|F̂(κ)| ≤ ∏_i W(v_ψ). Write κ in base b: digit i of y sees the frequency (κ_(m−1−i) + t_i)/b, where t_i ∈ [0, 1) is
   fixed by the lower digits of κ. Bound each factor by w_(κ_(m−1−i)) and sum the digits of κ independently. This is
   `CONDITIONAL.md` step 4; I re-derived it.
3. W(φ) ≤ (4 + ln b)·‖φ̂‖₁ for every φ (the proof of Lemma B (ii) there, which uses nothing about s). For v_ψ,
   ‖v̂_ψ‖₁ ≤ √b·(mean|v_ψ|²)^(1/2) = √L.
4. So sup_ψ|err_D(ψ)| ≤ ((4 + ln b)√L)^m·N^(−ε) = exp(L ln b·[(m/2L)(1 + o(1)) − ε]). For ε > m/(2L) + η this is below
   e^(−2b)·S_b-scale for large b. T1 then applies, with κ arbitrary and an absolute error. □

Notes on S:
- *The size it asks for.* With G ≤ .03L, the condition is ε ≳ 0.47–0.48.
- *Plausibility.* In the random model with product tests Φ, |T*| ≈ N^(−1/2)·e^(O(b)), so S(0.48) is consistent with
  counting [J].
- *What the paper gives.* The outside paper's (4), applied to a single character (which satisfies its (6) trivially),
  gives |T*| ≤ e^(−100b) = N^(−o(1)) [R: `CONDITIONAL.md` steps 4, H3]. That is far from N^(−0.48).
- *With longer ends.* If the ends cover a fraction λ of the middle and §10 (2e) holds at w = λL/2, the same proof needs
  only ε > (1 − λ)/2.
- *Is S weaker than H1?* No. S implies the comparison for every core product of bounded factors with ℓ¹-mass ≤ N^(ε−η),
  hence H1 for designated sets inside the core (with the event weight 1_(X_D)) [J].

**Lemma 4 (one structured mask in Ryser's formula)** [P, C]. 1_bij^(D′)(y) = Σ_(T⊆D′) (−1)^(m−|T|) ∏_i 1_T(z_i) (Ryser). A single
term with |T| = m/2 has model size (m/2)^m/b^m, which is (e/2)^m·(2πm)^(−1/2)·(1 + o(1)) times the whole sum m!/b^m. That is
e^(0.3069m) [C (7)]. So in this expansion one quadratically structured T ⊆ D′ already needs relative precision (2/e)^m.

**(e): the constant only** [P, arithmetic]. Keep the event 1_(X_D) inside the dense hypothesis instead of expanding it into
2^(b−L) products (H1_X: the same as H1 with the weight 1_(X_D) and product factors elsewhere). Count D by C(b, L) = e^(0.5004b)
rather than 2^b. The remaining losses are 2^L (choices of I) and 2^|I| (the normalisation r/2), so the chain needs
K > 1 + 0.5004 + 0.2773 = 1.778 instead of 2.525. Nothing below the model main term (b − 1)(L!/b^L)Pr(X) ≈ e^(−b) can be
traded: a lower bound by positivity still needs the error below the main term.

## 2. Routes, ranked

**R1. Route T, histogram characteristic function (rank 1).**
- *Statement.* T(κ, ρ₀) of Prop. T1 with κ > 0.0898 and ρ₀ < e^(κ−1). The weakest form is the L¹ condition
  Σ_(D∈𝒟)∫|err_D(ψ)|dψ = o(Pr(X)L!/b^L).
- *Why it is weaker than H1.* It is implied by it (T2). The test is position-independent, so it depends on n only through
  the middle histogram. The precision is relative, e^(−0.09L), with absolute size about e^(−1.5b); no product of different
  functions is asked for.
- *Why it suffices.* T1.
- *First lemma.* Q_full (T3): full middle, one constant c, D-masked, with relative saving e^(−(1+δ)L) against S_b. It is
  necessary for T, by T3, and for any torus route, by Lemma 3. **Not within reach** [J]: it is Lemma Q at full length, which
  the Fourier-ℓ¹ methods (mass √b per digit) and the paper's Gowers route (EX-A) both miss. It is Q2/Q3's object in its
  sharpest form, and Q5 can test it directly: S = the whole interior, constant c, free factors only 1_D and the exterior event.
- *Kill.* Either a resonance in Q_full: the conditional average |E[∏e(cz_i²/b) | X_D ∩ Y]| above the noise floor and
  growing relative to b^(−L/2) as b grows (EX-A's b ≤ 29 "full middle" column shows none). Or a proof that Lemma Q's
  natural methods fail at full length with constant c.

**R2. Long end windows: the coverage line to existence (rank 2; H1-free).**
- *Statements.*
  - (E_λ): §10 (2e) (and the twisted (1t)/(3e) the companion uses) for end windows of λL/2 digits each.
  - (E_long): the same at λ = 1 − O(1/log b), with total-variation error e^(−(1+δ)b). Add a comparison for singleton
    products on the remaining core of m₀ = C₁b/ln b digits, and a small-alphabet H2 (|D′| = m₀).
- *What each gives.*
  - (E_λ) alone gives roots in X ∩ Y with D(n) ≥ (1 − 0.2(1 − λ)/e − o(1))·b at rate ≤ 0.8 + 0.2λ [J, by the outside
    companion's Theorem A argument with λ freed; its reader found the cap λ < 1/3 to be Appendix A's, not the counting's].
  - (E_long) gives existence.
- *Counting consistency.* TV ≤ e^(−(1+δ)b) for the ends needs roughly m₀ ≥ 2.5b/ln b. The singleton sum m₀!·e^(−Ab) ≪ e^(−b)
  needs m₀ ln m₀ < (A − 1)b, where e^(−Ab) is the comparison error. The large sieve in step 5 needs m₀ ≥ 2 log_b(10Q²). These
  are compatible only if A > ~4C, with Q = e^(Cb). The paper's constants as quoted (A = 100, C = 10⁸) are not; whether its
  low-height error is really e^(−7Cb) (quoted in `CONDITIONAL.md` step 4) I cannot check without §17 [J].
- *Weaker than H1?* No, they are incomparable: (E_long) is a total-variation statement about almost the whole middle.
  The obstruction's law satisfies (E_long) on the ends. It fails the short-core comparison, so the quadratic content
  migrates into the short core and the window comparison [J].
- *First lemma.* (2e) for windows L/6 < w ≤ L/4. That alone gives coverage 1 − 0.2(1/2)/e = 0.963 at λ = 1/2, beyond the
  outside 0.9508 and the posed coverage problem's target 0.9492 [J]. Combined with Prop. S at λ = 1/2 it would lower the
  needed twisted exponent to 1/4, Weyl's.
- *Kill.* A proof that every second-moment method over the window frequencies carries the h = 0 diagonal B⁶/N (`Z3/READING-EXTENSIONS.md`
  §2, Appendix A) and that no higher-moment substitute exists. Or a numerical non-uniformity of the two long end windows
  given D at small b. Not tried here.

**R3. Strong twisted estimates, Prop. S (rank 3; a calibration, H1-free).**
- *Statement.* S(ε) with ε > (1 − λ)/2 + η.
- *Status.* Proved sufficient; stronger than H1 on the core.
- *Where it stands.* The known exponent is effectively 0 (e^(−100b) per character). Weyl for plain cubic sums with
  denominators about N² gives 1/4, and only without the event weight. Pointwise square-root cancellation for cubic Weyl
  sums is a classical open problem [J, from memory].
- *Use.* It names the trade-off curve between end length and twisted saving. The known point (λ = 1/3, ε ≈ 0) is far below
  the line.
- *Kill.* No method gives a pointwise cubic exponent above 1/4 with digit-event weights.

**R4. Ryser / inclusion–exclusion over T ⊆ D′ (rank 4; dominated).**
- *Statement.* Σ_T |err_T| = o(m!/b^m·Pr(X_D)·b), where err_T is the comparison error of ∏_i 1_T(z_i).
- *What is gained.* For Gowers-typical T the dense terms are the paper's own §15 (factors 1_T − |T|/b), so H1 is needed
  only for Gowers-atypical T [J; it rests on §15 accepting typical sub-alphabets, as the companion's two-type alphabets do].
- *Why it is dominated by R1.* Atypical T (any power-saving threshold b^(−a₀)) are an e^(−o(m)) fraction of all T. The
  precision needed is the inclusion–exclusion budget e^(−1.28m), not e^(−0.09L). One structured T already needs (2/e)^m
  (Lemma 4).
- *Kill.* It is already dominated; keep it only if a method handles real masks but not phases.

**R5. Second moment / L² over ψ (rank 5; dominated).**
- *Statement.* ∫_(T^D)|err_D|² dψ = o((L!/b^L·S_b·C(b,L))²). By Parseval this is a statement about pairs of roots in X_D
  whose middles have the same histogram.
- *Why it suffices.* By Cauchy–Schwarz [P, one line].
- *Why it is dominated.* The collision mass is about e^(−1.18L) against the needed e^(−2L), so the pair count needs
  relative precision about e^(−0.82L), for a two-root statistic. Neither R1 nor R5 implies the other [P: R1's pointwise
  bound gives the L² bound only if κ ≥ 0.545].
- *Kill.* As for R1, plus the two-root coupling.

## 3. The brief's (a)–(f), answered

- (a) The only "small explicit family" that suffices is the histogram characters (R1). Its L² version is R5, a pair count.
  No other random parameter exists: different bases concern disjoint sets of integers, so averaging over b has no
  orthogonality to exploit [J].
- (b) Dead, §4.
- (c) F′ is needed only for the family v_ψ = 1_D·e(ψ) and its Bohr pieces, and only through the full product. That family is
  the histogram's characteristic function (R1). Its structure does not remove the quadratic content (T3, Lemma 3). A finite
  subfamily suffices (Lemma 2), at a larger budget.
- (d) Dead, §4.
- (e) Only K > 1.778 (§1).
- (f) "All but k labels used", k = ηb with η fixed: R2's first stage, no H1, needs (2e) at windows (1 − 5eη)L/2. Now
  (outside, unrefereed here) k ≈ 0.049b. For k = o(b) one needs windows (1/2 − o(1))L, which is essentially (E_long).
  Otherwise the core's occupancy large deviation has the same torus/Ryser budgets as the bijection, up to e^(o(L)) [J].

## 4. Dead ends (paragraphs fit for `DEAD-ENDS.md` §3b)

- **Designed roots plus a small free part (b).**
  - Perturbing r consecutive digits of n anywhere leaves exactly 2L − 2r output digits fixed (low square and cube below the
    perturbation, top square and cube above it) [P: for n′ = n + t·b^u with t < b^r, n′² − n² = 2ntb^u + t²b^(2u) occupies positions [u, L + u + r] and
    n′³ − n³ = 3n²tb^u + … occupies [u, 2L + u + r]; the positions outside are fixed up to carries, u + (L − u − r) of each
    power]. No prescription of fewer than L digits of n fixes any middle cube digit, apart from rare
    carries. So the bijection cannot be confined to o(b) positions.
  - The lane families (C6A, C6B) are rigid: two phases, about b² members. Their best skeleton reaches 9/10. Even a perfect
    skeleton would leave about b^(2/3) boundary digits to biject with only poly(b) members, against odds
    e^(−Θ(b^(2/3) log b)).
  - A hybrid with b^r members needs equidistribution at precision 1/#family [J]. Already recorded in spirit as "prescribing
    digits reaches too little" (§3a).
- **Special bases or root subfamilies (d).** Nothing makes the core of the cube middle more random in particular bases
  (2^k, prime b, prime b − 1). Residue-class or end-digit restrictions of n do not touch the core. Roots of different bases
  are disjoint integer ranges, so averaging over bases gives no cancellation [J].
- **The torus with exceptional ψ discarded by measure.** Any flatness threshold u < 0.856 (in units of the maximal mean)
  leaves sets of measure e^(−I(u)L) > e^(−L), above the main term's scale (Lemma 3). In particular sets correlated with
  quadratic phase patterns cannot be thrown away.
- **Ryser's inclusion–exclusion with only Gowers-typical masks handled.** Atypical subsets T ⊆ D′ are an e^(−o(m)) fraction
  of all T. A single quadratically structured T of size m/2 has relative weight (e/2)^m (Lemma 4).
- **Fourier-ℓ¹ comparison of the whole core product** (Prop. S): it needs a single-character saving N^(−0.48). With the
  paper's end windows the available saving is N^(−o(1)).

## 5. Files, machine, rules

- `EX/q4/budgets.py` → `EX/q4/budgets.out`: κ_T (min 0.089580; rigorous evaluation at x = 0.647); the moment identity
  against word enumeration; the exact ratios at L ≤ 400; the sign budget; the Cramér rate and u* = 0.8561;
  sup(ln u − I) = −0.910; the inclusion–exclusion rate; Lemma 4's rate; the entropy constants.
- One run on ivory, under `nice -n 19 ionice -c3`, `ulimit -v 1500000`, `timeout 300`, at load 1.33. The coordinator
  reported it ran about two minutes while two other agents were also computing (load 2.8). It had finished when I checked,
  and I did no further computation.
- The M4 was not used. Nothing under /tmp. Nothing of mine is running (ps checked at the end).
