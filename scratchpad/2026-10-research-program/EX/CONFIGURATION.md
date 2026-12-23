# EX-A: is Lemma F′ alive? The configuration that survives in the paper's dense estimate

Written 2026-12-23 04:44 UTC. Paper: a local clone of `github.com/zeolite311/Nice3-proof`, `paper/Conjecture_3.md` (cited as "line n").
Labels: [V-read] verified by me by reading; [V-comp] verified by me by computation (code in `EX/a/`); [S] a source's
claim, unchecked; [J] my judgement.

## Verdict (five lines)

1. **F′ is dead by this route; it is not refuted as stated.** The reduction ends in ‖F‖_(U^(s+2)(ℤ/Kℤ)) of the target word, s + 2 ≥ 3 (in practice ≈ 1.2·10¹¹), a full Gowers cube on which quadratic phases of the window's units digit cancel identically; quadratic digit words keep U³ ≈ 0.88^(k−1), independent of b [V-read, V-comp].
2. Minimal true statement in its place: the paper's own Section 15 (per-digit ‖g‖_(U^j(ℤ/bℤ)) ≤ b^(−a₀) for 2 ≤ j ≤ s₀ = 10¹³, saving N^(−δ)); F′ (Fourier supremum ≤ (log b)^(−1/4) only) stays an open conjecture, consistent with exact tests at b ≤ 29 [V-read, V-comp].
3. First lemma for a prover, if anyone: **Lemma Q** (§5 below), the quadratic special case of F′, which neither Section 15 nor Section 17 covers; it needs a method ending in a Fourier (U²-type) quantity of the block word, not a U^(≥3) one [J].
4. The flatness level alone already defeats the paper's carry lifting, even at U²: Section 9's row-sum bound loses (C log 2b)^(2^s+s+1), and (log b)^(−1/4) flatness gives ‖f‖_(U²)^4 ≤ (log b)^(−1/2) [V-read].
5. Dead ends: "F′ via the paper's §§11–15 (Gowers-norm reduction) with Fourier-flat digit factors"; "redo the (log b)^(−1/3) torus decomposition against U^(s₀)" (the structured part has weight b^(Θ(1)), which the sparse comparison does not accept) [J, reasons in §4].

## 1. The configuration, exactly

**Input (Section 11 (1), line 1036).** A normalized sum over 0 ≤ n < N of U(n mod P₀)·Z(n)·e(ξn)·G(n)·F(n³/(N²R)).
Scales (lines 1029–1032): R = b^⌊rL⌋ with r = 10⁻⁷, P = N/R, P₀ = N/R⁴⁰, K = R³ (the cube band), J = R⁴, S = R⁵,
Y = b^⌊(log_b R)/2⌋. G is the product of the digit weights: square positions with place values in [P₀, NR) and cube
positions in [P₀, P²) (line 1038) [V-read].

**Step A: Fejér smoothing and Cauchy in the frequency j** (line 1050, display (2), lines 1052–1053):
|A′|² ≤ Σ_j a_j |E_n U(n mod P₀) B_j(n)|².

**Step B: vertical van der Corput** (Section 11 §3, (4) at lines 1073–1074). Shifts n ↦ n + P₀ m s, s < S, with m = m(x₀)
≤ R¹² chosen so that ‖6m x₀/R⁴²‖ ≤ 2R⁻¹² ((3), line 1061). After Cauchy the shift is h = P₀ c, c = m d, 0 < |d| < S,
weighted by the positive kernel F_J(α(n)), α(n) = ((n+h)³ − n³)/(N²R) (line 1069).

**Step C: horizontal van der Corput** (Section 11 §4, (6) at lines 1100–1101). Write n = x + P z, 0 ≤ x < P, 0 ≤ z < R;
shifts v, 0 < |v| < Y. The surviving quantity, to be bounded with a power saving uniformly in d, v, is

    (1/Y) Σ_{0<|v|<Y} E_{x<P} ω(x) | E_{z<R} ∏_{e,f∈{0,1}} C^{e+f} G(a_ef + P z) |,   a_ef = x + e h + f v.

So in the free variables (x; d, v; z) the four copies are the numbers n_ef(z) = x + e·h + f·v + P·z, h = P₀ m(x) d:
a two-dimensional parallelogram in the horizontal variable x (directions h and v), carried linearly by z.
Ranges: x < P (weight ω(x) of mean 1 + O(R⁻¹⁰⁰⁰), Section 12 (1), line 1135), 0 < |d| < R⁵, 1 ≤ m ≤ R¹², 0 < |v| < Y ≈ R^(1/2),
z < R. Digits covered: all of G (square [P₀, NR), cube [P₀, P²)), in each of the four copies.

**Step D: exact linear windows** (Section 11 §5, line 1109). Every digit group of n_ef(z)^j (j = 2, 3) with base power
D₀ ≥ P₀ and D₀W ≤ P² is exactly floor((a^j + j a^(j−1) P z)/D₀) mod W: a linear floor window in z with slope
j a_ef^(j−1) P/D₀ and intercept a_ef^j/D₀.

**Step E: partition and the target** (Section 15 §1, lines 1339–1358). The designated middle region is cut into windows of
≤ ⌊.001 l⌋ digits, l = log_b R; one target window of k digits, K = b^k ≤ R^.001, place values PQ/K to PQ, with
R¹⁰⁰⁰ ≤ Q ≤ N/R¹⁰⁰⁰ (line 1341). All other windows (square and cube, in all four copies) are nuisance windows, each
≤ .001 l digits, s of them in total, 1 ≤ s ≤ s₀ − 2 (line 1343). The target reads floor(K(α_f z + γ_ef)) mod K with

    α_f = 3(x + f v)²/Q,    γ_ef = a_ef³/(PQ)                    (line 1352)

so two slope groups (f = 0, 1), each holding two copies (e = 0, 1) with equal slope and intercepts differing by
Δ = γ₁₀ − γ₀₀ = 3c x²/(R³⁹ Q) mod 1 (line 1408).

**Step F: s differencing steps in z** (Section 13 (2), lines 1208–1210; shift laws Section 14 (1), line 1277). Each step
takes a shift t ∈ [1, ⌊√R⌋] from a law that makes ‖β t‖ ≤ τ/W for the window being removed (so it freezes) and couples
α₀ t with a residue mod K; τ = R^(−u/(100 s₀)) (line 1350). After s steps the z-average becomes the cube
E_{z,h} ∏_ω C^|ω| T(z + d_ω), d_ω = Σ_j h_j^(ω_j), ω ∈ {0,1}^s.

**Step G: the last two directions** (Section 13 (3)/(4), lines 1232–1234 and 1251; Section 15 (4), lines 1398–1400;
Section 15 §4, lines 1414–1416). The other slope group (f = 1) is bounded by one and **discarded** (line 1236: "Bound the
other group's integral by one"). Cauchy in the starting point adds one direction: U^(s+1)(ℤ/Kℤ) of
F₀ = F(· + γ₀₀)·conj F(· + γ₁₀) (line 1356). Averaging Δ over x (mass O(1/K) per residue, line 1410) turns the e-pair into
one more free direction l:

    E_x ω ∫ ‖F_{0,ξ}‖_(U^(s+1))^(2^s) dξ ≪ E_l ‖F·conj F(·+l)‖_(U^(s+1))^(2^s) ≤ ‖F‖_(U^(s+2))^(2^(s+1)).

**The surviving configuration** is therefore the full Gowers cube {y + ω·r + ε l : ω ∈ {0,1}^(s+1), ε ∈ {0,1}} on
ℤ/Kℤ, with y, r₁, …, r_(s+1), l (essentially) free and uniform, carrying the **k-digit target word**
F(y) = ∏_(i<k) f_i(d_i(y)) [V-read]. The horizontal parallelogram (h, v) and the cubic arithmetic are used only to make
the slopes generic (Section 15 §2, (3) at line 1378: quadratic Weyl sums in w with denominators ≥ R⁸⁰⁰) and the shift Δ
equidistributed (§4); they leave no trace in the final norm.

**The property of the per-digit function used at the last step.** Section 15's hypothesis (lines 1328–1329):
‖g_D‖_(U^j(ℤ/bℤ)) ≤ b^(−a₀), 2 ≤ j ≤ s₀ = 10¹³, a₀ = 1/(20·2^(s₀)). It enters through Section 9 (3) (line 785, proof at
lines 801–807): ‖∏ f_i(x_i)‖_(U^s(ℤ/b^m)) ≤ b^(−ck/2) when k digits have ‖f_i‖_(U^s) ≤ b^(−c). Used at order s + 2,
giving ‖F‖_(U^(s+2)) ≤ b^(−a₀c₀L/(2s₀)) ≤ R^(−u), u = min(.001, a₀c₀/(4s₀)) (lines 1347–1348). The loss it has to beat is
(16/τ)^(s/2) = R^(us/(200s₀)) from the shift-law densities (line 1399, D_j ≤ 16/τ at line 1392) plus O(τ) boundaries
(line 1400); hence a **power-of-b saving per digit is required**, not just a constant one.

**Where 10¹³ comes from** (line 1343). The order is s + 2 with s = number of nuisance windows. Each window has at most
⌊.001 l⌋ ≈ 10⁻¹⁰ L digits (the radix must satisfy max(K, W)/τ ≤ R^0.03 for Section 14, line 1263); the four copies cover
at most 12L digits; so s ≤ 12L/⌊.001 l⌋ + 12 ≈ 1.2·10¹¹. s₀ = 10¹³ is a safe round bound. Because R is a fixed power
N^(10⁻⁷) of N, s is a constant independent of b, which is why a fixed (huge) Gowers order suffices [V-read].

## 2. The kill criterion

**Yes, the criterion is met** [V-read, V-comp]. The surviving cube has dimension s + 2 ≥ 3. On any cube of dimension
≥ 3, Σ_ω (−1)^|ω| Q(y + ω·r) = 0 for every quadratic Q (third differences of a quadratic vanish); the 3-cube with
r₁ = r₂ = r₃ = h is exactly the four-window enemy (x, x+h, x+2h, x+3h) with multiplicities (1, −3, 3, −1). For the
target window's **units digit**, d₀(y) = y mod b is linear in y, so e(c·d₀²/b) cancels identically on the cube: its
contribution is 1 at every cube point. For higher digits of the window, carries break the identity only partly:

| b | k | U²(F) | U³(F) | U⁴(F) |
|---|---|---|---|---|
| 5 | 1 / 2 / 3 / 4 | .669 / .501 / .382 / .288 | 1.000 / .880 / .778 / .690 | 1.000 / .927 / .868 / – |
| 7 | 1 / 2 / 3 | .615 / .419 / .291 | 1.000 / .876 / .770 | 1.000 / .921 / – |
| 11 | 1 / 2 / 3 | .549 / .334 / .206 | 1.000 / .874 / .766 | 1.000 / .916 / – |
| 13 | 2 (c = 1 and c = 6) | .308 / .288 | .873 / .873 | – |

F(y) = ∏_(i<k) e(d_i(y)²/b) on ℤ/b^kℤ (c = 1 unless stated), exact norms, `EX/a/u3word.c` on the M4 [V-comp]. The per-digit
factor of U³ is ≈ 0.88 and of U⁴ ≈ 0.92, **the same for b = 5, 7, 11, 13**, while U² falls with b. So for Fourier-flat
quadratic digit factors the final quantity of the route decays like e^(−0.13k) at U³ (and, I expect, more slowly at
order 10¹¹), never like b^(−ηk) [J for the extrapolation].

**Consequences.**
- The route cannot prove F′. Even retuning τ to beat the loss (taking τ = λ^(Θ(k·2^s/s)) when ‖F‖_(U^(s+2)) ≤ λ^k with
  λ < 1 independent of b) gives at best a saving e^(−c k/s), i.e. e^(−c′b) with c′ of order 10⁻²³ before the two square
  roots of Section 11, and only if the carry transfer at order s + 2 has a b-uniform gap, which nobody has shown. F′
  needs e^(−Kb) for every K (for the existence chain at least K slightly above 1: the main term is about e^(−0.8b)·e^(−L)
  [J]). [J, from the displayed losses]
- **Minimum hypothesis the reduction needs:** per-digit ‖f‖_(U^j(ℤ/bℤ)) ≤ b^(−a) for all 2 ≤ j ≤ s + 2 (≈ 1.2·10¹¹), a
  fixed a > 0 — essentially the paper's hypothesis. U³ alone is not enough: the order is the number of eliminated windows
  plus two, so lowering it means fewer, longer windows, which Section 14's coupling (radix ≤ R^0.03 τ) forbids
  [V-read].
- Already at U²: F′'s level (log b)^(−1/4) is too weak for Section 9 (3). The row-sum bound (lines 803–806) is
  (C_s log 2b)^(2^s+s+1)·‖f‖_(U^s)^(2^s); with ‖f‖_(U²)^4 = Σ|f̂|⁴ ≤ sup|f̂|² ≤ (log b)^(−1/2) the product exceeds 1
  [V-read].
- **Redoing the torus decomposition (step 2) against U^(s₀).** The remainder would have to have every U^j norm
  ≤ b^(−a₀) (a constant bound is not accepted, see the loss above). By the inverse theory on ℤ/bℤ the structured part
  then correlates with degree-(s₀ − 1) polynomial phases or nilsequences at scale b^(−a₀), with complexity b^(Θ(1)); even
  the simplest such piece, e(cd²/b), has Fourier ℓ¹ weight √b. The sparse comparison (Section 17) tolerates weight
  b^(o(1)) per digit only on the few frequency digits near the core ends (the liaison's reading A3, which I did not
  re-derive) [S/J]. So the structured part is accepted by neither machine: this is exactly the gap Lemma Q names.

**What a proof of F′ along the paper's lines would have to add** [J]: a step that uses the cubic structure at the level
of the target digits instead of discarding it. In the paper the other slope group is thrown away and the two slopes
(α₀ z, α₁ z) are proved jointly equidistributed (line 1388), so the relation α₁ − α₀ = (6xv + 3v²)/Q is deliberately
destroyed. A replacement must end in a Fourier (U²-type) quantity of the block word: for a digit product the block
Fourier transform factorises, Σ_y F(y) e(−θy) = ∏_i Σ_d f_i(d) e(−θ b^i d), and for quadratic factors each factor is an
incomplete Gauss sum O(b^(1/2) log b), a power saving. Fourier-level methods of this kind are the Mauduit–Rivat
square method; for cubes the published method (Spiegelhofer, whom the paper adapts, line 1025) passes through Gowers norms,
as the paper does [my recollection of the literature, unchecked].

## 3. Is F′ itself true on roots?

Not refuted. Candidates [J unless marked]:

- **Quadratic and interval-quadratic digit factors** e(c d²/b), 1_I(d) e(c d²/b): Fourier-flat (Gauss sums, b^(−1/2)
  log b). No reason found for resonance on a single number's digits: the enemy needs four windows whose values form a
  progression in a free variable; the middle digits of one cube at different positions are not related additively
  (adjacent windows have slopes in ratio b, not in progression). Tested below: no excess.
- **Digit sum modulo b − 1 or 2(b − 1), or any real linear phase e(θd):** not Fourier-flat. For every real θ some j has
  |θ − j/b| ≤ 1/(2b), and then |E_(d<b) e((θ − j/b)d)| ≥ 2/π [V-read: geometric sum]. So the compulsory congruence and
  every linear statistic are excluded by the hypothesis; they need no correction.
- **n modulo small numbers, the units digit, carries of cubing:** these are not functions of single middle digits. The
  exterior factors are arbitrary, and the exterior determines n (n < N and n³ mod N), but a product of single-digit
  exterior factors cannot reproduce a generic function of n; pinning n by exterior indicators shrinks the average to
  ≤ (pinned set)/N, far below e^(−Kb). A factor family with resonance must survive on a set of roots of density
  ≥ e^(−Kb) = b^(−O(L/log b)), i.e. after fixing only O(L/log b) digits of n.
- **Correction to the statement (minor):** "Fourier supremum" must include the zero frequency (the mean), as the brief's
  model computation (log b)^(−τL/4) assumes. With that reading I would not change F′.

**Small exact test** [V-comp; `EX/a/midphase.c`, M4, one process, 95 s]. All roots of length band I_b (and the class A_b
where non-empty), b prime; "interior" = middle indices 1 … L−2. Maximum over c of |average of ∏ e(c d_i²/b)|:

| b | L | roots in I_b | N_r^(−1/2) | full middle (quad) | full middle (cubic e(cd³/b)) | uniform model b^(−L/2) |
|---|---|---|---|---|---|---|
| 17 | 4 | 7,720 | 1.1e−2 | 1.9e−2 | 1.9e−2 | 3.5e−3 |
| 19 | 4 | 18,941 | 7.3e−3 | 1.4e−2 | 4.3e−2 | 2.8e−3 |
| 23 | 5 | 546,240 | 1.4e−3 | 2.0e−3 | 3.0e−3 | 3.9e−4 |
| 29 | 6 | 83,151,498 | 1.1e−4 | 1.6e−4 | 2.0e−4 | 4.1e−5 |
| 29 (A_b) | 6 | 5,939,393 | 4.1e−4 | 7.8e−4 | 6.4e−4 | 4.1e−5 |

At b = 29 the enemy pattern (1, −3, 3, −1)·c on four consecutive interior digits gives 1.4e−3 against the model
b^(−2) = 1.2e−3; 300 random coefficient vectors give at most 1.4e−3 (model 1.2e−3); the interior 4-digit tuple is at
total-variation distance 0.037 from uniform, equal to the pure sampling-noise scale 0.037. Every value is at the larger
of the noise floor and the uniform model (maxima over 28 values of c sit 1.5–2× above the floor). The apparent outlier
(b = 19 cubic, 4.3e−2) is the uniform model for cubic phases: 19 ≡ 1 mod 3, so a cubic Gauss sum can reach 2√19, and
(2/√19)⁴ = 4.4e−2; for b = 17, 23, 29 (≡ 2 mod 3) the cubic model is 0 and the values sit at the noise floor.

**What this can and cannot show.** It can show a gross resonance (an average orders of magnitude above N^(−1/2) for a
flat product over the middle); there is none at b ≤ 29. It cannot say anything about e^(−Kb) for large b: L ≤ 6
leaves 2–4 interior digits, the band holds at most 10⁸ roots, so the noise floor is far above any asymptotic bound, and
"τL interior factors" has no meaning at this size. b = 31 has no band (31 = 5·7 − 4) [V-comp].

## 4. Lemma Q (the first lemma a prover could attempt) and the dead-ends entry

**Lemma Q (quadratic digital sums along cubes, conjectural)** [J]. Let b run through admissible prime powers, τ > 0 and
K > 0 fixed. For every set S of at least τL middle indices in [.01L, .99L], every choice of units c_i mod b (i ∈ S),
and arbitrary digit factors of modulus ≤ 1 at all other square and cube positions (exterior and middle),

    | E_(n∈A_b) ∏_(i∈S) e(c_i d_(L+i)(n³)²/b) · ∏_(other positions) f_j(digit_j) | ≤ e^(−Kb)   for b ≥ b₀(τ, K).

It is the case of F′ that the U^(s+2) route provably cannot reach (the table in §2) and that Section 17 does not accept
(weight √b per digit). If Lemma Q is false, F′ is false; if Lemma Q is proved by a method that ends in block Fourier
transforms, that method is the candidate for F′. I know of no route to it; I would treat it as an open problem rather
than a prover's lemma.

**For DEAD-ENDS** (proposed text): "Lemma F′ via the paper's dense estimate (§§11–15). The reduction ends in
‖F‖_(U^(s+2)(ℤ/Kℤ)) of the k-digit target word, s ≈ 1.2·10¹¹ = number of eliminated windows, a full Gowers cube; it
needs per-digit U^j ≤ b^(−a) for all j ≤ s + 2. Fourier-flat factors do not give this: e(c d²/b) has per-digit U³ = 1
and its k-digit word has U³ ≈ 0.88^(k−1) for b = 5–13 (exact). Redoing the torus decomposition against U^(s₀) yields a
structured part of weight b^(Θ(1)), outside Section 17. F′ itself is not refuted (no resonance at b ≤ 29). EX-A,
2026-12-23."

## Files

- `EX/a/midphase.c`: root enumeration and phase averages (run on the M4 in `~/claude/ex/a/`).
- `EX/a/u3word.c`: exact U², U³, U⁴ of digit words.
Nothing of mine is left running on ivory or the M4 (checked with ps at 04:44 UTC).
