# Q1: the literature on digit functions along squares and cubes, read against H1

Written 2026-12-23 (started 14:30 UTC, this text 14:58 UTC) by an agent of this program, assignment Q1 of
brief 2 of line EX (not published). Working folder EX/q1 (downloaded papers; not published): `src/` holds the downloaded PDFs, `txt/` their `pdf2txt` text (file names
are arXiv numbers, or short names listed in §1). Nothing was computed beyond text extraction. Labels as in the
brief's rule 8: **[P]** proved here, **[R]** read (place given), **[S]** a source's claim, unchecked or read
only through another paper, **[J]** my judgement.

## 0. The answer in ten lines

1. Two families of methods exist for digit functions along polynomials. **ℓ¹ methods** (Mauduit–Rivat 2009 for
   squares; Drmota–Mauduit–Rivat 2011 and Drmota–Müllner–Rivat 2026 for every degree in large bases; Maynard's
   large-base polynomial theorem; Drmota–Rivat 2025; our own C10U) need the Fourier ℓ¹ mass of the digit function to
   be b^(small) per digit. **L∞ methods** need only a uniform sup bound on the Fourier transform of every window of
   digits (the "Fourier property"): Mauduit–Rivat 2015 for primes, Mauduit–Rivat 2018 for squares (generalised by
   Adamczewski–Drmota–Müllner 2022). A third route, Spiegelhofer 2023 for cubes, ends in a Gowers norm.
2. H1's flatness functional F(φ) is, digit by digit, exactly the factor of the L∞ "Fourier property" for a product
   of different single-digit functions [P, §3]. Flatness forces ℓ¹ mass ≥ 1/F(φ) per digit, and √b for quadratic
   phases [P]. So **every ℓ¹ method is excluded** for H1 and for Lemma Q. Arbitrary free factors exclude them a
   second time.
3. **Squares.** The L∞ squares method (Mauduit–Rivat 2018) is the only published method of the right type. It
   does not give "Lemma Q for squares" as published. It is for a fixed base, the constants depend on the base and
   on f in an unstated way, it assumes the Fourier property on all windows, and its window sits at the centre of n²
   (positions L ± 2ρ), outside the middle band. My judgement is that a re-proof with explicit base dependence and a
   movable window would give Lemma Q₂ with a power saving N^(−σ), far more than e^(−Kb) [J].
4. **Cubes.** No L∞ method exists. The step that breaks is elementary [P, §3]. Two van der Corput truncations leave
   a cube window longer than n itself, so the summation cannot equidistribute it ("too many significant
   digits"). Every published cube method pays for that with ℓ¹ (large q) or with iterated elimination ending in a
   Gowers norm of order 4(L+1) (Spiegelhofer). EX.1 already showed that quadratic digit words defeat Gowers norms.
5. Nothing in the literature lets the base grow with the length while keeping arbitrary factors, except
   carry-free function-field analogues (Porritt 2017: q ≥ 500, n ≥ 100(log q)², ℓ¹-type).

## 1. What was read, and how deeply

Depth: **full** = statements and the proof structure read, key lemmas checked against their use; **statements** =
main theorems, hypotheses and the outline section; **abstract** = abstract or first page only; **secondary** = known
to me only from another paper's quotation (named).

| # | Reference | Depth |
|---|---|---|
| 1 | C. Mauduit, J. Rivat, *La somme des chiffres des carrés*, Acta Math. 203 (2009) 107–148 | secondary (not obtained: publisher blocks downloads). Statement as Theorem E of #6, method via #6 §2 and #8 §8 |
| 2 | C. Mauduit, J. Rivat, *Rudin–Shapiro sequences along squares*, Trans. AMS 370 (2018) 7899–7921 | secondary (AMS 403). Statement through #8 Theorem 8.5 ("the proof works exactly the same as in [25]") |
| 3 | C. Mauduit, J. Rivat, *Prime numbers along Rudin–Shapiro sequences*, JEMS 17 (2015) 2595–2642 (`src/mr_jems2015.pdf`) | statements (Defs 1–2, Theorem 1, Remark 1, Corollaries 1–3) |
| 4 | M. Drmota, C. Mauduit, J. Rivat, *Normality along squares* (Thue–Morse), JEMS 21 (2019) 507–548; preprint "The Thue–Morse sequence along squares is normal" (`src/dmr_alongsquares.pdf`) | full for §7 (the two van der Corput steps and the window), statements for Props 1–2 |
| 5 | C. Müllner, *The Rudin–Shapiro sequence and similar sequences are normal along squares*, Canad. J. Math. 70 (2018) 1096–1129, arXiv:1704.06472 | statements (Def 1.1, Thms 1.4, 1.6, Props 3.7, 3.8, outline) |
| 6 | M. Drmota, C. Mauduit, J. Rivat, *The sum-of-digits function of polynomial sequences*, J. London Math. Soc. 84 (2011) 81–102 (`src/dmr6.pdf`, preprint) | full for §§2–3 (Theorem 1, Remarks 1, 4, Lemmas 1–6); §4 skimmed |
| 7 | M. Drmota, C. Müllner, J. Rivat, *Gelfond's polynomial question for linear recurrence based expansions*, arXiv:2612.35125 (21 Dec 2026) | statements + structure (Thm 1.1, Lemmas 3.4, 3.7, start of §4) |
| 8 | B. Adamczewski, M. Drmota, C. Müllner, *(Logarithmic) densities for automatic sequences along primes and squares*, Trans. AMS 375 (2022) 455–499, arXiv:2009.14773 | full for §§7–8 (Defs 7.1, 7.2, Thms 7.3, 8.5 and the proof sketch of 8.5) |
| 9 | M. Drmota, J. Rivat, *Digital functions along squares of prime numbers*, arXiv:2509.17474 (2025) | statements + §3 lemmas (Thms 1–2, Lemmas 6–9, 25) |
| 10 | L. Spiegelhofer, *Thue–Morse along the sequence of cubes*, arXiv:2308.09498 (2023) | statements + the proof description §2.2 + §6.1.2 (the passage to the Gowers norm); the proofs themselves not checked |
| 11 | J. Konieczny, *Gowers norms for the Thue–Morse and Rudin–Shapiro sequences*, Ann. Inst. Fourier 69 (2019) 1897–1913, arXiv:1611.09985 | statements (Thms A, B) |
| 12 | J. Byszewski, J. Konieczny, C. Müllner, *Gowers norms for automatic sequences*, Discrete Analysis 2023:4, arXiv:2002.09509 | statements (Thm A) |
| 13 | J. Maynard, *Primes and polynomials with restricted digits*, IMRN 2022, arXiv:1510.07711 | statements (Thms 1.1–1.3 and the remarks after them) |
| 14 | J. Maynard, *Primes with restricted digits*, Invent. Math. 217 (2019), arXiv:1604.01041 | abstract |
| 15 | J. Bourgain, *Prescribing the binary digits of primes*, Israel J. Math. 194 (2013), arXiv:1105.3895; *… II*, Israel J. Math. 206 (2015), arXiv:1307.0398 | statements |
| 16 | C. Swaenepoel, *Prime numbers with a positive proportion of preassigned digits*, Proc. LMS 121 (2020) 83–151 | secondary (statement as quoted in #17, Thm 1.2) |
| 17 | S. Menon, *Gowers uniformity of primes with sum-of-digits restrictions*, arXiv:2611.37382 (2026) | abstract + its quotation of #16 |
| 18 | C. Swaenepoel, squares with a positive proportion of preassigned digits (Math. Ann.?) | secondary, abstract-level only (a ResearchGate listing as quoted by a search engine); title, venue and statement not verified |
| 19 | S. Porritt, *Irreducible polynomials over a finite field with restricted coefficients*, arXiv:1711.06243 | statements (Thms 1, 2) |
| 20 | R. Dietmann, C. Elsholtz, I. Shparlinski, arXiv:1601.04754; R. Hofer, G. Larcher, H. Zellinger, Proc. AMS 141 (2013); M. Drmota, J. Rivat, *The sum of digits function of squares* (J. London Math. Soc. 2005, `src/dmr_nsquare4.pdf`) | abstracts (Hofer et al.: secondary) |
| 21 | S. Peluse, S. Prendiville, *Quantitative bounds in the nonlinear Roth theorem*, Invent. Math. 238 (2024), arXiv:1903.02592; S. Peluse, *On the polynomial Szemerédi theorem in finite fields*, Duke Math. J. (2019), arXiv:1802.02200 | abstracts (via search); the "degree-lowering" content is my recollection, unchecked |

Downloaded but not used beyond the title page: arXiv 1001.4169, 1110.4830 (Stoll), 1511.01671, 1511.02068, 1910.13402,
2001.07017, 2102.01018, 2609.25367, 2608.17892, 2011.13891, 2612.37592.

## 2. The sources, one by one

For each: statement; hypothesis on the digit function; sequence; saving; how the constants depend on the base q and
the number of digits; whether DIFFERENT single-digit functions and ARBITRARY bounded factors elsewhere are allowed.

**#1 Mauduit–Rivat 2009 (squares, sum of digits).** [S, quoted as Theorem E in #6 p. 3]: for q ≥ 2, m ≥ 2 there is
σ_{q,m} > 0 with #{n ≤ x : s_q(n²) ≡ a mod m} = (x/m)·Q(a, D) + O_{q,m}(x^(1−σ_{q,m})). Method [S, #6 §2 and #8 §8]:
a carry lemma lets the Fourier analysis concentrate on a short window of digits, then incomplete quadratic Gauss
sums. The Fourier analysis uses **L¹ estimates of the Fourier transform** (#8 p. 19: "This result relies on L¹
estimates of the Fourier transform and is thus not possible to extend to general automatic sequences"). Strongly
q-additive function: the same digit function at every position. Base fixed; σ not made explicit in the quotation.

**#2 Mauduit–Rivat 2018 (squares, digital functions with the Fourier property).** [S, through #8 Thm 8.5, which
generalises it to matrix-valued f and states the proof is the same]. Hypotheses: f : ℕ → U has the **carry
property** (#8 Def 7.1; #3 Def 1: for ρ < λ, at most O(q^(λ−ρ)) integers ℓ < q^λ have some k₁, k₂ < q^κ with
f(ℓq^κ + k₁ + k₂)·conj f(ℓq^κ + k₁) ≠ the same with f truncated to its κ + ρ lowest digits). It also has the
**Fourier property** (#8 Def 7.2, #3 Def 2): for all κ ≤ cλ and t ∈ ℝ, |q^(−λ) Σ_(u<q^λ) f(u q^κ) e(−ut)| ≤ q^(−γ(λ)),
γ non-decreasing, γ → ∞. This is a sup bound, with no ℓ¹ condition. Conclusion (#8 Thm 8.5, c ≥ 18):
‖Σ_(n≤x) f(n²) e(nθ)‖ ≪_(d,f,k) (log x)^(ω(q)+2) · x · k^(−η·γ(2⌊3 log x/(100 log k)⌋)/56) [R in #8, p. 21; the
extraction lost the layout; I read the 2 after the norm as the Frobenius subscript]. The saving is k^(−γ(λ*)/56)
with λ* ≈ 0.06·(number of digits of x). If γ is linear this is a power saving x^(−σ). Base: the implied constant
depends on f and k in a way not stated in #8. Different digit functions per position: the definitions allow any
f : ℕ → U, so yes, provided the Fourier property holds for EVERY window [κ, κ+λ) with κ ≤ cλ. That excludes windows
made only of free factors. Arbitrary factors at other positions: not allowed as stated (see §3).

**#3 Mauduit–Rivat 2015 (primes, the same two properties).** [R, Theorem 1 p. 2598] For f with the carry property in
F_(γ,c), c ≥ 10: |Σ_(n≤x) Λ(n) f(n) e(ϑn)| ≪ c₁(q)(log x)^(c₂(q)) · x · q^(−γ(2⌊log x/(80 log q)⌋)/20), with
**explicit** c₁(q) = max(τ(q) log q, log¹⁰ q)^(1/4)(log q)^(2−c₂(q)) and c₂(q) = 2 + max(2, (1+ω(q))/4). It is
non-trivial as soon as liminf γ(λ)/log λ > 20c₂(q)/log q (Remark 1). [R, p. 2596] "the L¹ norm of the discrete
Fourier transform ... is generally not true [small] for other digital sequences", which is why this paper avoids
it. This is the only place where I could check the base dependence of an L∞ method: it is polynomial in log q, which
is harmless in the regime N = b^L, L ≈ b/5 [J].

**#4 Drmota–Mauduit–Rivat 2019 (Thue–Morse along squares is normal).** [R, §7, p. 17] The two van der Corput
steps: shifts r < R = 2^ρ (top truncation at λ = ν + 2ρ by the carry lemma), then shifts s·2^µ with µ = ν − 2ρ (all
digits below µ unchanged). This leaves **the window [ν − 2ρ, ν + 2ρ] of n²**, n < 2^ν, with ρ = 4⌊ν/146⌋ (p. 31).
The Fourier bounds (Props 1–2) come from a contraction lemma for matrix products (Lemma 10) with an inexplicit η.
Base 2 only, a single fixed function.

**#5 Müllner 2018.** [R] For a strongly block-additive b(n) = Σ_j F(ε_(j+m−1), …, ε_j) and gcd(m′, q − 1) = 1 etc.,
(b(n²) mod m′) is normal (Thm 1.4), via Σ_(n<N) e(Σ_ℓ α_ℓ b((n+ℓ)²)) ≪ N^(1−η) (Thm 1.6). The method is #4's.
Fourier bounds come from Props 3.7 (average bound) and 3.8 (uniform bound), with η > 0 inexplicit (matrix
contraction). Fixed q; the same block function at every position.

**#6 Drmota–Mauduit–Rivat 2011 (sum of digits of P(n), large prime base).** [R, Thm 1, Remarks 1–4, Lemmas 2, 3, 5,
6] For d ≥ 2, q ≥ q₀(d) prime, P ∈ ℤ[X] of degree d with leading coefficient prime to q, (q−1)α ∉ ℤ:
Σ_(n<x) e(α s_q(P(n))) ≪ x^(1−σ), σ = c‖(q−1)α‖² with c = c(q, d) and q₀(d) ≤ e^(67 d³ (log d)²). Method: one van der
Corput step and the carry lemma (Lemma 2) remove only the top 1/d of the digits (Remark 4: "When d ≥ 3, we remove
only a smaller proportion (1/d) of digits and this leads to a more difficult situation"). The rest is Fourier
expansion against Vinogradov–Montgomery Weyl bounds (Lemma 3: saving N^(−1/(11d² log d))), controlled by the
**ℓ¹ exponent** η_q of the digit function (Lemma 5(iii): Σ_(h≡a mod q^δ)|F_λ(h)| ≤ q^(η_q(λ−δ))|F_δ(a)|). The
requirement is 2(d−1)η_q < 1/(11 d² log d) (p. 8). For the sum of digits η_q ≍ log log q/log q, hence "q large".
The base is fixed while x → ∞, and the constants depend on q.

**#7 Drmota–Müllner–Rivat 2026 (linear recurrences, includes all integer bases).** [R, Thm 1.1, Lemmas 3.4, 3.7, §4]
Σ_(n≤N) e(α s_G(P(n)) + γn) ≪_(G,P) log N · N^(1 − c‖(A−1)α‖²/log(a₁+1)) when a₁ ≥ a₀(k), the degree being k. In
base q this is a saving e^(−c'·(number of digits)): a constant per digit. Method: Fourier expansion of the whole
digit function against Maynard's Weyl bound, with the ℓ¹ estimate ∫‖U_(µ,λ)‖ ≪ α₀^(−µ)(C log α₀)^(λ−µ) (Lemma 3.7):
ℓ¹ mass (C log q) per digit. The authors call it a new approach that avoids digit cutting (p. 3). ℓ¹ method;
strongly additive.

**#8 Adamczewski–Drmota–Müllner 2022.** See #2; [R] Theorem 7.3 (primes) and Theorem 8.5 (squares), with the
carry property weakened to O(k^(λ−ηρ)).

**#9 Drmota–Rivat 2025 (q-multiplicative functions along squares of primes).** [R, Thm 2] For q prime and f proper
strongly q-multiplicative with η(f) ≤ 1/2000: Σ_(n≤x) Λ(n) f(n²) e(θn) = O((log x)^(5/2) x^(1−(d₁c(f) − d₂η(f)²))),
d₁ = 1/40, d₂ = 16/5. Here c(f) = −log max_t|F₁(t)F₁(qt)|/(2 log q) is the sup exponent and
η(f) = log(max_(0≤t≤1) Σ_(0≤r<q) |F₁(qt + r)|)/log q the **ℓ¹ exponent** (p. 5, (2.2); the type-II bound, Lemma 25, carries
(Σ_ℓ|F_(κ₁,κ₂)(ℓ)|)⁴). Note [R, Lemma 7]: the factorisation F_(κ₁,κ₂)(t) = ∏_κ F_(κ,κ+1)(t/q^(κ₂−κ−1)) holds for every
q-multiplicative f, i.e. for DIFFERENT single-digit functions at different positions. The theorem itself is stated
for strongly multiplicative f (the same function everywhere). For a quadratic phase digit function c(f) ≈ η(f) ≈ 1/2,
so d₁c − d₂η² = 1/80 − 4/5 < 0: excluded [P, arithmetic].

**#10 Spiegelhofer 2023 (t(n³)).** [R, Thm 2.1, Prop 2.2, §2.2] #{n < x : t(n³) = 0} = x/2 + O(x^(1−c)), from
sup_ξ |2^(−ν) Σ_(n<2^ν) e(s₂(n³)/2 + nξ)| ≤ C e^(−νc), with c > 0 and C absolute but not given. Base 2, Thue–Morse
only. Structure [R, §2.2]: (I) linearisation. Van der Corput and the carry lemma remove digits above λ = 2ν(1 + Ξ),
then a decomposition into progressions of difference 2^ρ, ρ = (1 − 2Ξ)ν, makes the cube enter only quadratically
on [2ρ, λ). That window is detected by a Vaaler polynomial of degree H, and another van der Corput step makes the
argument linear. The author stresses that the progressions (length 2^(2Ξν)) are much shorter than the number
2^(6Ξν) of digit combinations detected. (II) uncoupling (Dirichlet approximation, Hölder). (III) elimination:
iterated van der Corput "digit slicing" removes windows of digits one after another. [R, §6.1.2, p. 33] what remains
is K₃ = average over n of ∏ over ε ∈ {0,1}^((L+1)×4) of e(½ s_[c,d)(n2^c + Σ ε_(ℓ,i) r_(ℓ,i) M_(ℓ,i) α₀)). That is a
Gowers-type average of order 4(L+1), bounded by #11–#12. No Fourier sup or ℓ¹ hypothesis appears; the method uses
the Gowers uniformity of Thue–Morse of all orders.

**#11–#12 Konieczny; Byszewski–Konieczny–Müllner.** [R] ‖t‖_(U^s[N]) = O(N^(−c(s))) and the same for Rudin–Shapiro
(Thms A, B of #11). Every automatic sequence that does not correlate with periodic sequences is highly Gowers
uniform (Thm A of #12). Fixed base, inexplicit c(s); along n, not along polynomials. For our purpose: EX.1
(`EX/CONFIGURATION.md` §2) computed that a word of quadratic digit phases has U³ ≈ 0.88^(k−1), independent of b.
The per-digit U³ of e(cd²/b) is 1 (a quadratic phase), so no analogue of #11 holds for H1's factors.

**#13 Maynard, large base.** [R, Thm 1.2] For q > exp(exp(2r)) and P of degree r: Σ_(P(n)<q^k) 1_A(P(n)) = (main
term) + O_(P,A)(… (log q^k)^(−A)), where A is the set of integers missing one digit a₀. The saving is only a power of
log. [R, Thm 1.1 and the remark after it] for primes the statement holds "uniformly over all such choices a₀, …,
a_(k−1)": a different forbidden digit at each position. Single-digit factors may differ by position, but they are
indicators of q − 1 digits, with ℓ¹ mass O(log q) per digit (Fourier structure of A). Maynard [R, p. 2]: "we
separately get superior L¹ control on the Fourier transform of A as q" grows. ℓ¹ method; base fixed and large.

**#15–#18 Prescribed digits.** [R, #15] Bourgain II: primes p < 2^n with r < cn arbitrarily placed binary digits
prescribed, ~2^(−r) N/log N. [S, #16 as quoted in #17] Swaenepoel: in every base q, |A| ≤ cm prescribed digits
(c < c₀(q) explicit), relative error O(m^(−δ)). [S, #18] the same for squares, abstract-level only. These are products
of point indicators on a positive proportion of positions with the constant factor 1 elsewhere. A point indicator
1_a has F(1_a) = 1/b, extremely flat in H1's sense, but its ℓ¹ mass is 1 (normalised), so the circle method works.
The free positions carry the factor 1, not arbitrary factors. Base fixed; errors are powers of log or of m.

**#19 Porritt (function fields).** [R, Thm 1] Monic irreducibles of degree n over F_q with coefficients avoiding a set
R, |R| = s < √q/2, q ≥ 500, n ≥ 100(log q)²: asymptotic with error O(q^(−n^(1/2)/7)). This is the only result I found
where **the base and the length both vary freely**, and it is carry-free. The threshold s < √q/2 is the ℓ¹
borderline: ℓ¹ mass per coefficient ≈ 1 + s/√q [J]. The same √q borderline as ours, in a world without carries.

**#20.** [abstract] Dietmann–Elsholtz–Shparlinski: squarefree integers in sets with < 40 % of binary digits fixed.
[S] Hofer–Larcher–Zellinger: weighted digit sums Σ w_j ε_j(n²) mod q, position-dependent LINEAR digit phases.
Linear phases are not flat (F ≥ 2/π, EX `CONFIGURATION.md` §3), so this is outside H1's class. Drmota–Rivat 2005:
binary, the split s_(<k)(n²) + s_(≥k)(n²).

**Searched for, found nothing:** a Fourier-sup (L∞) result along cubes or any polynomial of degree ≥ 3; any result
with base → ∞ jointly with the length for integers (other than our own C10U, which is ℓ¹-type); Rudin–Shapiro (a
Fourier-flat digital function) along cubes. A 2021 survey (arXiv:2105.03086, search snippet only [S]) lists
Rudin–Shapiro along degree ≥ 3 as open.

## 3. Facts proved here that settle the comparison

Notation: for φ : {0, …, b−1} → ℂ, φ̂(s) := b^(−1) Σ_(d<b) φ(d) e(−sd) (s real), so H1's F(φ) = sup_s |φ̂(s)|.

**(P1) Bounded factors reduce to unimodular ones.** [P] Any z ∈ ℂ with |z| ≤ 1 is (u + v)/2 with |u| = |v| = 1:
write z = ρe^(iθ), choose α ∈ [0, π/2] with cos α = ρ, u = e^(i(θ+α)), v = e^(i(θ−α)). Do this pointwise for each
f_j, giving unimodular u_j, v_j. Then ∏_(j∈J) f_j = 2^(−|J|) Σ_(σ∈{0,1}^J) ∏_j w_(j,σ_j) with w_(j,0) = u_j,
w_(j,1) = v_j. So |E ∏ f_j(·)| ≤ max_σ |E ∏ w_(j,σ_j)(·)|: Lemma Q and H1 with bounded free factors follow from the
unimodular case. The carry property (#3 Def 1) is stated for U-valued f, so this reduction is needed before any
transfer.

**(P2) Position-dependent digit products have the carry property, and their Fourier property is H1's F digit by
digit.** [P] Let f(n) = ∏_(j≥0) φ_j(ε_j(n)) with |φ_j| = 1 (φ_j(0) = 1 for all large j).
(a) Carry. Let ℓ < q^λ, k₁, k₂ < q^κ, m = ℓq^κ + k₁. Since k₁ + k₂ < 2q^κ, ⌊(m + k₂)/q^κ⌋ ∈ {ℓ, ℓ+1}. The digits at
positions ≥ κ + ρ of m and m + k₂ can differ only if ⌊(ℓ+1)/q^ρ⌋ ≠ ⌊ℓ/q^ρ⌋, i.e. ℓ ≡ −1 (mod q^ρ). For the other ℓ
the factors at positions ≥ κ + ρ coincide, and since they are unimodular they cancel in f(m + k₂)·conj f(m). The same
cancellation happens in the truncated function f_(κ+ρ)(n) := f(n mod q^(κ+ρ)), whose factors above κ + ρ are the
constants φ_j(0). So the exceptional ℓ number at most q^(λ−ρ): the carry property holds with η = 1 and implied
constant 1, uniformly in the φ_j and in q.
(b) Fourier. With u = Σ_(j<λ) u_j q^j: q^(−λ) Σ_(u<q^λ) f(uq^κ) e(−ut) = C·∏_(j<λ) φ̂_(κ+j)(q^j t), |C| = 1 (the
constant factors φ_i(0) of the other positions). Hence
|q^(−λ) Σ_(u<q^λ) f(uq^κ) e(−ut)| ≤ ∏_(j<λ, κ+j∈S) F(φ_(κ+j)) for every set S.
So Mauduit–Rivat's Fourier property on the window [κ, κ+λ) holds with q^(−γ) = the product of H1's flatness
functionals of the flat positions in that window. Windows made only of free positions get no bound, and the
published theorems (#2, #3, #8) assume the bound for every window with κ ≤ cλ.

**(P3) Flatness forces large ℓ¹ mass; this excludes every ℓ¹ method.** [P] For unimodular φ on ℤ/b put
φ̂_h := b^(−1) Σ_(d<b) φ(d) e(−hd/b), h = 0, …, b−1 (so φ̂_h = φ̂(h/b) and |φ̂_h| ≤ F(φ)). Parseval gives
Σ_h |φ̂_h|² = b^(−1) Σ_d |φ(d)|² = 1. So 1 ≤ max_h|φ̂_h| · Σ_h|φ̂_h| ≤ F(φ)·Σ_h|φ̂_h|, i.e. **ℓ¹(φ̂) ≥ 1/F(φ)**. For φ(d) = e(cd²/b), b an
odd prime, c a unit, every |φ̂_h| = b^(−1/2) (the classical Gauss sum modulus √b), so ℓ¹ = √b exactly. The ℓ¹ methods
need ℓ¹ ≤ b^(η) per digit with η small against the sup or Weyl saving: 2(d−1)η < 1/(11d² log d) in #6, η ≤ 1/2000 and
d₁c > d₂η² in #9, "superior L¹ control" in #13, (C log q) per digit in #7, an envelope G with G^447 ≤ b in our C10U
(`DEAD-ENDS.md` §7). Flat factors have η ≥ 1/2 − o(1) for quadratic phases, and in general η ≥ log(1/F)/log b.
Arbitrary unimodular free factors can reach √b as well (Cauchy–Schwarz maximum; random phases ≈ 0.886√b, DEAD-ENDS §7).

**(P4) The quadratic phase is Fourier-flat at every real frequency.** [P] For b an odd prime, c a unit, β real:
b^(−1) Σ_(d<b) e(cd²/b + βd) = Σ_h φ̂_h · b^(−1) Σ_(d<b) e((h/b + β)d) with φ(d) = e(cd²/b) expanded as
φ(d) = Σ_h φ̂_h e(hd/b). Using |φ̂_h| = b^(−1/2) and |Σ_(d<b) e(xd)| ≤ min(b, 1/(2‖x‖)): the points h/b + β are
1/b-spaced mod 1, at most two have ‖·‖ < 1/b, and the rest contribute ≤ Σ_(k≥1) 2/(2k) over k ≤ b/2. So
F(e(c·²/b)) ≤ b^(−1/2)(2 + 1 + ln b) = (3 + ln b)/√b. (This is the input #2/#3 would need on flat positions.)

**(P5) Why squares are tractable for L∞ methods and cubes are not: window length and the box defect.** [P]
(a) Squares: for 1 ≤ r < b^ρ and n < b^L, (n+r)² − n² = 2nr + r² < b^(L+ρ+1), so all digits of n² at positions
≥ L + ρ + 1 change only through a carry run, and the carry lemma truncates there. A second shift s′ = s·b^µ leaves the
digits below µ unchanged. The alternating sum n² − (n+r)² − (n+s′)² + (n+r+s′)² = 2rs′ is **constant**. With
µ = L − 2ρ the window has length about 4ρ, a small fraction of L, so b^L summands equidistribute a window of b^(4ρ)
values. (#4 has exactly this window, [ν − 2ρ, ν + 2ρ].)
(b) Cubes: (n+r)³ − n³ = 3n²r + 3nr² + r³ ≥ 3b^(2L−2)·r for n ≥ b^(L−1). A van der Corput step with R = b^ρ shifts
saves at most about b^(−ρ/2), so ρ must grow, and almost all shifts have r ≥ b^(ρ−1). For those, digits up to
position 2L + ρ − 3 change, so the top truncation lies at ≥ 2L + ρ − 3. The bottom cut needs s′ < b^L (the shifted n
must stay in range), so µ ≤ L. The window therefore contains [L, 2L + ρ − 3): **for ρ ≥ 4 it is longer than n
itself**. The window variable takes ≥ b^(L+ρ−3) values against b^L summands and cannot be equidistributed by the
sum over n. This is Spiegelhofer's "too many significant digits" and #6's Remark 4. The alternating sum
n³ − (n+r)³ − (n+s′)³ + (n+r+s′)³ = 6rs′n + 3rs′(r + s′) is **linear in n**: the four window values form a box whose
defect moves with n. In #2's square proof the constant defect is what turns the four-fold product into a U²-type
(box) average, which a Fourier sup and Parseval control.

**(P6) Regime arithmetic.** [P] With N = |A_b| ≈ b^L and L = ⌈b/5⌉: e^(−Kb) ≥ N^(−5K/ln b)·b^(−O(1)). So any power
saving N^(−σ) with σ > 0 fixed, with constants at most e^(o(L log b)), implies the bound for every fixed K once b is
large. A saving e^(−c·L) with c a constant per digit (the size #7 gives for digit sums) implies it only if c > 5K
(> 12.7 for K > 2.53).

## 4. Lemma Q for squares, stated; what the literature gives

**Lemma Q₂ (squares).** Fix τ, K > 0 and ε ∈ (0, 1/2). There is b₀ such that for every prime (or admissible prime
power) b ≥ b₀, with L = ⌈b/5⌉ and n uniform on I_b = [b^(L−1), b^L) or on A_b: for every set S of at least τL positions
of n² in the band [L + εL, 2L − εL), every choice of units c_i mod b (i ∈ S), and every family f_j : {0,…,b−1} → ℂ,
|f_j| ≤ 1, at the positions j ∉ S of n² (0 ≤ j < 2L),

  |E_n ∏_(i∈S) e(c_i·d_i(n²)²/b) · ∏_(j∉S) f_j(d_j(n²))| ≤ e^(−Kb).

Choice of band [J]: every digit at a position ≥ L depends on all of n, the top εL positions essentially only on the
leading digits of n, and the positions < L only on n mod b^(j+1). The band mirrors H1's cube band L + i,
.01L ≤ i < .99L. **H1₂** is the same with "F(φ_i) ≤ η_b on |S| ≥ c*L positions" in place of the quadratic phases.

**What the literature gives: in no regime with b → ∞; for fixed b, only a different statement.** [J, from §§2–3]
- The ℓ¹ methods (#1, #6, #7, #9, #13) cannot reach it at any base (P3).
- The L∞ method (#2 via #8 Thm 8.5) applied to f = the product in Lemma Q₂ needs the Fourier property for every
  window [κ, κ+λ), κ ≤ cλ. The low windows of n² hold only free factors, where the bound fails (P2). The published
  theorem therefore does not apply even for a single fixed base.
- The PROOF uses the Fourier property only on windows inside the van der Corput window, which by (P5a) sits at
  [L − 2ρ, L + 2ρ]. That is outside the band, so S can miss it entirely. What the published proof would give, read
  literally and with its unstated constants, is the statement for a FIXED base with S ⊇ all positions of
  [L − 2ρ, L + 2ρ] and every sub-window used flat [J].
- The window can very probably be moved [J, not checked against #2's proof]. Average over residue classes
  n ≡ n₀ (mod b^a) and shift by r·b^a and s·b^(a+µ): (n + rb^a)² − n² < b^(L+a+ρ+1) and (n + sb^(a+µ))² ≡ n² mod b^(a+µ).
  This moves the window to [L + a − 2ρ, L + a + 2ρ], with n₀ entering only as a linear term, which #2 handles with
  its e(nθ) twist (DMR's Theorem E remark: "could be adapted for any integer valued polynomial of degree 2 at the
  price of a technical discussion"). By pigeonhole, S has a block of length θL with ≥ τθL/2 of its positions for any
  θ; centring the window there gives, by (P2) and (P4), a Fourier bound ((3 + ln b)/√b)^(Θ(τθL)), i.e. a saving
  N^(−σ(τ, θ)). By (P6) that is much stronger than e^(−Kb).
- The two things that would have to be re-proved: (i) #2 with every constant explicit in b, for position-dependent
  factors, needing the Fourier property only on the sub-windows the proof actually uses; (ii) the movable window,
  with uniformity in the residue n₀. Plus the reduction (P1). Whether (i) needs the sup bound on one sub-window
  (fine: choose the window so that this sub-window is S-dense) or on all nested sub-windows (then an adversarial,
  thinly spread S is a problem) is the point I could not check without the 2018 paper.

## 5. Verdict per method against H1 and Lemma Q (cubes, digits ≈ 0.6b in the middle, saving e^(−Kb), b → ∞)

| Method | Hypothesis on the digit function | Different factors / arbitrary free factors | Verdict for H1 / Lemma Q |
|---|---|---|---|
| ℓ¹ + Gauss/Weyl (#1, #6, #7, #9, #13, our C10U) | ℓ¹ mass b^(η) per digit, η small | different: yes in principle (#9 Lemma 7, #13 remark); arbitrary: no | **Dead** (P3): flat ⇒ ℓ¹ ≥ 1/F; quadratic phases have ℓ¹ = √b exactly. The step that breaks: the ℓ¹ sum of the window's Fourier transform against the exponential-sum saving. |
| L∞ "Fourier property" along squares (#2, #8) | carry property + sup bound on every window κ ≤ cλ | different: yes (P2); arbitrary: only outside the window, after (P1) | **Squares: promising** (§4), re-proof needed. **Cubes: no transfer**. The step that breaks is the window length (P5b): the cube window is longer than the summation, and the box defect 6rs′n varies with n. |
| L∞ along primes (#3, #8 Thm 7.3) | same | same | Not about polynomial values; its explicit base dependence (polynomial in log q) is the only evidence that L∞ methods survive b → ∞ [J]. |
| Iterated elimination → Gowers norm (#10 with #11–#12; the outside paper adapts it) | the word's U^(4(L+1)) norm is small | different: yes; arbitrary: only on eliminated windows | **Dead for Lemma Q/H1**: quadratic digit words have U³ ≈ 0.88^(k−1) (EX.1). The final Gowers average K₃ (#10 §6.1.2) cannot see Fourier flatness. |
| Prescribed digits / circle method (#15–#18) | point indicators (ℓ¹ = 1) | free positions carry 1 only | Not applicable: arbitrary free factors break the circle method's ℓ¹ control. |
| Matrix-contraction normality proofs (#4, #5) | finite automaton structure | same block function everywhere | Inexplicit η, fixed base; no path to b → ∞ [J]. |
| Function-field analogues (#19) | ℓ¹ (s < √q/2) | different indicators per coefficient | Carry-free, both parameters vary, but ℓ¹-type: dead for flat factors for the same reason (P3). |

**Single flat position, all others free** (the cleanest test in Q2's brief): the literature says nothing, for
squares or cubes. Every result above needs flatness on a positive proportion of a window.

## 6. Ranked routes (at most five)

**1. Lemma Q₂ by a uniform re-proof of the L∞ squares method.** It is the only published machinery of the right
type. If it fails under b → ∞ and free factors, the cube problem has no template at all; if it works it settles
Q3's model problem with a power saving. *First lemma:* the window lemma for squares with every constant explicit in
b. For unimodular position-dependent f and n in a residue class mod b^a, the two van der Corput steps (shifts
r·b^a, s·b^(a+µ)) reduce E f(n²) to an average over (r, s) of four-fold window products on [L+a−2ρ, L+a+2ρ], with
error ≤ C·b^(−ρ/2)·(L log b)^(O(1)) and C absolute. Then the Parseval/sup step with only the Fourier property of the
sub-windows used. *Kill criterion:* the 2018 proof (once obtained: AMS or the authors) needs the sup bound on all
nested sub-windows of the window, AND an adversarial S of size τL can leave such a sub-window empty, OR some loss
grows like b^(cρ) with c not small. Also killed if Q5's numerics show a resonance for squares at small b.

**2. Cubes: Spiegelhofer's linearisation (#10 §§4–5) followed by an averaged-slope L² lemma in place of the
elimination (§6).** After linearisation the problem is digit words G (Fourier-flat, λ digits) along progressions
αm + β of length M ≪ b^λ. One slope alone needs ℓ¹ (P3). The slopes, however, vary with the outer variables, and
averaging over them should turn ℓ¹ into L² [J]: E_α|E_(m<M) G(αm+β)|² ≈ |Ĝ(0)|² + M^(−1) if α equidistributes over
units mod b^λ. *First lemma:* that one-slope averaged bound, with the exact law of the slopes α(ε, s) of #10 (54) for
n³ in base b. *Kill criterion:* the four slopes are tied by the cubic relation (EX `CONFIGURATION.md` §2: the outside
paper destroys α₁ − α₀ = (6xv + 3v²)/Q). If that relation lets the four windows be in arithmetic progression x, x+h,
x+2h, x+3h, then the consultation's enemy (quadratic phases (1, −3, 3, −1)) shows that Fourier flatness alone cannot
control the four-fold product, and the route is dead.

**3. Cubes: control the "twisted box" by its nonlinearity (degree lowering).** By (P5b) the cube's four window
values form a box with defect D(n) = 6rs′n + const, varying linearly in n; in squares D is constant. Nonlinear
configurations of this kind are where degree-lowering arguments (Peluse; Peluse–Prendiville, #21, recalled, not
read) show control by Fourier (U¹/U²) norms instead of higher Gowers norms. This is the only idea I found that uses
the cubic structure instead of discarding it, which `CONFIGURATION.md` asks for. *First lemma:* for g₁…g₄ on
ℤ/b^w and the map n ↦ (u, A, B, D)(n) from the cube restricted to a short progression (to fix the window-length
problem, P5b), |E_n g₁(u) g₂(u+A) g₃(u+B) g₄(u+A+B+D)| ≤ C·min_i ‖ĝ_i‖_∞^(c) + error. *Kill criterion:* an explicit
family of flat window words with twisted-box average ≥ b^(−o(1)) (small exact computation). Or the observation that
along the progressions forced by P5b the defect becomes constant (then this collapses into route 2).

**4. Carry-free test bed: Lemma Q over F_p[t].** Take n of degree < L over F_p, and the coefficients of n³ at
positions L + i (cubic forms in the coefficients of n). The question becomes |E_n ∏_(i∈S) e(c_i Q_i(n)²/p)
∏_j f_j(Q_j(n))| ≤ e^(−Kp)? There are no carries, both parameters vary as in #19, and Weil/Deligne bounds are
available. Diagnostic only: success does not transfer to the integers, but a resonance there would be strong evidence
against Lemma Q. *First lemma:* the single-flat-coefficient case, |E| ≤ p^(−1/2+o(1)) against all free factors, or an
explicit counterexample. *Kill criterion:* the carry-free problem is no easier: the phases have degree 6 in n and
the free factors are arbitrary functions of cubic forms, so if the first lemma is not quick, drop it.

**5. (none further.)** Gowers-norm routes and every ℓ¹ route are dead (§7); the routes that weaken H1 itself are
Q4's.

## 7. Dead ends, one paragraph each (for `DEAD-ENDS.md`)

- **ℓ¹ methods for H1 / Lemma Q (Mauduit–Rivat 2009; Drmota–Mauduit–Rivat 2011; Drmota–Müllner–Rivat 2026;
  Maynard's large-base theorems; Drmota–Rivat 2025; our C10U).** They all bound a Fourier ℓ¹ sum of the digit
  window against an exponential-sum saving and need ℓ¹ ≤ b^(η) per digit with η small. For unimodular φ,
  ℓ¹(φ̂) ≥ 1/F(φ) (Parseval), so the flat factors that H1 assumes have large ℓ¹. Quadratic phases have ℓ¹ = √b
  exactly, the free factors can as well, and the condition fails by a constant in the exponent, not by a log
  (e.g. d₁c − d₂η² = 1/80 − 4/5 in Drmota–Rivat). [P + R]
- **Transferring Mauduit–Rivat's L∞ squares method (2018) to cubes as it stands.** For cubes no shift r ≥ 1 leaves
  the digits below position 2L − 2 alone ((n+r)³ − n³ ≥ 3b^(2L−2)·r), and the bottom cut is at most L. Two van der
  Corput truncations leave a window longer than n (for shifts r ≥ b^(ρ−1), ρ ≥ 4: length ≥ L + ρ − 3), which the sum
  over n cannot equidistribute, and the box
  defect 6rs′n varies with n. Every published cube method pays for this either with ℓ¹ (large bases) or with
  iterated elimination ending in a Gowers norm of order 4(L+1) (Spiegelhofer); both are excluded for quadratic
  digit phases. [P + R]

## 8. Not obtained, and the rules

Not obtained (publisher blocks; no arXiv version found): Mauduit–Rivat, Acta Math. 2009 (#1); Mauduit–Rivat, Trans.
AMS 2018 (#2), the key paper for route 1, whose sub-window requirement could not be checked; Swaenepoel, PLMS 2020
and the squares paper (#16, #18). The degree-lowering content of #21 is from memory. To obtain #2: the AMS PDF
(institutional access) or HAL record hal-02075857 (blocked for this client).

Rules: no subagents; nothing under `/tmp` (all files in EX/q1 (downloaded papers; not published)); no computation beyond `pdf2txt`; the M4 was not
used; nothing pushed or posted. Every rule of the brief was followed.
