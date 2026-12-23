# H8: line-by-line reading of the outside paper's Section 8, with everything it calls

Written 2026-12-23 14:58 UTC by referee H8, alone. Paper = the read-only clone, a local clone of `github.com/zeolite311/Nice3-proof`, `paper/Conjecture_3.md`
(commit 389b0ab), cited as "line n" or "§k (m)" (equation numbers are local to each section). Our text = `EX/CONDITIONAL.md`.
Labels: **[P]** proved here (re-derived, derivation given or summarised so a referee can redo it); **[C]** verified by
computation (script, command, output); **[R]** read only; **[S]** a source's claim, unchecked; **[J]** my judgement.
Working files: `EX/h8/identities.py` (+ `.out`), `EX/h8/xcount.c`, `EX/h8/runs.txt`; M4 copies in `~/claude/exq-h8/`.

## Verdict

1. **Quotations match.** Our §8 (1) and §8 (3a) agree with the paper's text, hypotheses and uniformities included; the
   consequence Pr(D ∈ 𝒟 | X) = 1 − O(b^(−A₀)) that we derive from (3a) is correct [P].
2. **Every numbered step of §8 is correct as written** (one count is loose, harmless). No gap and no error found in §8.
3. The calls into §§4–7 were followed and re-derived down to the level stated in "Depth" below. No error found there.
   Two places in §§2–3 were read but not re-derived; §8 (1) rests on them through §4 (1).
4. The one dependence that could have been circular is not. §8 (5) needs §5 (1) with an inclusion constant C₀ taken
   from §4 (2), while §5 needs the guard length (that is, G) large in terms of C₀. §4's constant depends only on the
   fixed depths T and H, not on G [P, §4 below].
5. Small-base computations (b = 13…32, exhaustive over the band) contradict nothing. They cannot test the asymptotic
   regime: b^(−1/9) is 0.68 at b = 32 [C].

## 1. The two statements, as the paper has them and as we use them

| | paper | ours (`CONDITIONAL.md` lines 69–71) | agree? |
|---|---|---|---|
| §8 (1) | line 618: Pr(X) = (b)_(b−L)/b^(b−L)·(1 + O(b^(−1/9))); setting line 612: b → ∞ through prime powers, b mod 5 ≠ 1, b mod 4 ≠ 3; n uniform on the band, "optionally restricted to one residue class modulo b−1 or any nonempty union of such classes"; X defined line 616 (the whole square, cube indices 0..L−1 and ≥ 2L, b − L digits) | "Pr(X) = (b)_(b−L)/b^(b−L)·(1 + O(b^(−1/9))), on A_b (line 612 allows the class)" | yes [R]: A_b = band ∩ {n²(n+1) ≡ b(b−1)/2 mod b−1}, a nonempty union of classes (line 9, line 40) |
| uniformity of (1) | line 668: "Every bound is uniform over the residue class, and summing the unnormalized estimates gives the union version" | constant uniform on A_b | yes; traced in §3 below [P] |
| §8 (3a) | lines 713–720: on X, g_D = (1_D − p)/(1 − p), D = D_final, p = L/b; "for each fixed A₀ > 0 there is C_(A₀) such that except with probability O(b^(−A₀)) conditional on X, sup_(θ∈ℝ) \|b⁻¹Σ_(d<b) g_D(d)e(θd)\| ≤ C_(A₀)√(log b/b)"; same ensemble as (1) ("Continue with the same notation", line 672; class remark line 676) | "Pr(sup_θ \|b⁻¹Σ_d g_D(d)e(θd)\| > C√(log b/b) \| X) = O(b^(−A₀))" | yes; our C is C_(A₀), any fixed A₀ |
| our corollary | not in the paper | Pr(D ∈ 𝒟 \| X) = 1 − o(1), 𝒟 = {max_(1≤j<b) \|mean_(d∈D) e(jd/b)\| ≤ b^(−1/4)} | [P]: for 1 ≤ j < b, Σ_d e(jd/b) = 0, so b⁻¹Σ_d g_D(d)e(jd/b) = (b(1−p))⁻¹Σ_(d∈D) e(jd/b) and mean_(d∈D) e(jd/b) = (b(1−p)/L)·b⁻¹Σ_d g_D e(jd/b). On the (3a) event this is ≤ (1/p − 1)C_(A₀)√(log b/b) ≈ 4C_(A₀)√(log b/b) ≤ b^(−1/4) for large b. So Pr(D ∉ 𝒟 \| X) = O(b^(−A₀)) |

## 2. Section 8, step by step

Notation of §8: g = ⌈Gb/log b⌉, v = ⌈1000b/log b⌉, g₀ = g + ⌈50000b/log b⌉, D = 10 in §§6–7. The window positions are
named as they are used.

**§8.1, eq. (3): Pr(X) = p_c Pr(X₁) + O(e^(−7b)), p_c = (L+2g)_(2g)/b^(2g). Verdict: correct as written [P].**

- *Parameters of §7.* With E = e^(10b): B = b^(g₀) = exp(O(b)). T = b^t with t = g₀ − g = ⌈50000b/log b⌉, so
  T ≥ e^(50000b) = E^5000, and T ≤ B. Also B^k | N for every fixed k, since kg₀ ≤ L eventually.
- *What §7 projects.* ΠF keeps C mod T, the lowest t digits of C (cube positions L−g₀ … L−g−1), and ⌊TH/B⌋, the top
  t digits of H (cube positions 2L+g … 2L+g₀−1). It averages exactly the cube positions L−g … L−1 and 2L … 2L+g−1,
  as line 629 says.
- *How the tests separate.*
  - Low group: positions < L−g₀ in both powers. It is a function of x = n mod P, P = N/B = b^(L−g₀).
  - High group: square positions ≥ L+g₀ = ⌊n²/(NB)⌋ and cube positions ≥ 2L+g₀ = ⌊n³/(N²B)⌋. Each word takes at
    most N/B = P values and is monotone in n. With the band (O(1) intervals) and the class lift factor e(kPz/(b−1))
    (a function of z = ⌊n/P⌋, B ≤ P cuts), Z has b^(O(1))·N/B cuts, as §7 (1) allows (line 435).
- *The class.* 1[n ≡ r mod b−1] = (b−1)⁻¹Σ_k e(k(n−r)/(b−1)): the coefficients have absolute sum 1, and each
  character is e(kx/(b−1))·e(kPz/(b−1)). Division by the class-and-band mass costs b^(O(1)), since the band has width
  ≥ b^(L−O(1)) (line 40) and a class has share ≥ 1/(b−1).
- *The pairs.* There are 3^b ≤ 4^b ordered pairs of disjoint label sets. For a fixed pair, F(S, C, H) = 1[window
  digits distinct and avoiding both sets], |F| ≤ 1. ΠF = p_c·1[the rest succeeds]: given a successful rest,
  b − L − 2g labels are used and 2g independent uniform digits must be distinct among the L + 2g free ones. Summing
  A·Z·1[rest] over the pairs gives exactly 1_(X₁), each root counted once by its actual sets.
- *Error.* 4^b·b^(O(1))·e^(−10b) ≤ e^(−7b). The paper's 4^b could be 3^b; harmless.

**§8.2, eq. (4): the projection identity. Verdict: correct (an identity) [P].**

- *§6 parameters with D = 10.* v = ⌈100Db/log b⌉ = §8's v, which also equals §4's v. Q = ⌊e^(240b)⌋, Θ ∖ {0} =
  reduced fractions with denominator ≤ 2Q coprime to b. G ≥ 300D = 3000 is required; G is "sufficiently large".
- *Windows.* S = square positions L−g … L+g−1; guards s₀, s₁ = v digits each; M = t_s = 2(g−v) digits.
- *J.* The guards plus all outside positions are exactly §4's J. §4's table (line 196) tests:
  - square low depth c = L−g+v, which contains s₀;
  - square from L+g−v upward, which contains s₁;
  - cube below L−g and from 2L+g upward.

  m = b−L−2g−t_s, d = L+2g+t_s.
- *The identity.* For a fixed outside pair and good guards, F(s₀, M′, s₁) = 1[M′ injective into D], with |D| = d
  fixed. Then mean_(M′<U) e(−θM′)F = p_s·E_(M′|D) e(−θM′), with M′ = Σ b^j d_j sampled without replacement. The
  θ = 0 term gives p_s. This is (4).

**§8.2, eq. (5): E[Λ(D) | J] ≤ b^(−2). Verdict: correct given §4 (2) and §5 (1) [P for the application].**

- *§5's hypotheses.*
  - D has deterministic size d ≥ L ≥ ρb.
  - Inclusion: Pr(W ⊆ D | J) ≤ C′(d)_w/(b)_w for |W| ≤ b/20, uniformly in W. This is §4 (2).
  - Denominators: Θ's denominators ≤ 2⌊e^(240b)⌋ ≤ e^(241b), so C = 241, as line 654 says.
  - A = 2.
  - Sample length: t_s = 2(g − v) ∼ 2(G−1000)b/log b, which is o(b), and its constant 2(G−1000) can be made as
    large as §5 needs.
  - |E e(−θM′)| = |E e(θM′)|.
- *Order of choices (traced).* C′ does not depend on G (§4 below). So one first fixes C′, then G large for §5 (and for
  §4 and §6), then b large for that G. There is no circularity.

**§8.2, truncation and eq. (6): Pr(X₁) = p_s Pr(J)(1 + O(b^(−2))) + O(e^(−7b)). Verdict: correct as written [P].**

- *The truncated test meets §6's hypotheses.* With F set to 0 where Λ(D) > 1/p_s: |ΠF| ≤ p_s(1 + Λ) ≤ p_s + 1 ≤ 2
  and |F| ≤ 1, as §6 (1) requires (line 354). Π acts at fixed guards, and D is a function of the guards and the fixed
  outside sets.
- *Markov.* Pr(Λ > 1/p_s | J) ≤ p_s E[Λ | J] ≤ p_s b^(−2).
- *The two losses are both relatively O(b^(−2)).* The roots lost by truncation number ≤ p_s b^(−2)Pr(J). The lost
  constant term is ≤ p_s²b^(−2)Pr(J).
- *Nonconstant terms.* They are ≤ p_s Λ(D) pointwise. Summed over the outside pairs (Σ_pairs A·Z·1[good guards] =
  1_J) they are ≤ p_s Pr(J)E[Λ | J].
- *Comparison error.* §6 (1) with D = 10 gives e^(−10b) per pair, b^(O(1))4^b e^(−10b) ≤ e^(−7b) in total.

**§8.3: combination into (1). Verdict: correct as written [P, C].**

- *Telescoping.* (b)_m·(d)_(t_s)·(L+2g)_(2g) = (b)_(b−L), using d − t_s = L + 2g and m + t_s + 2g = b − L. Checked
  exactly with rational arithmetic for 400 random parameter sets (`identities.py`, 0 failures) [C].
- *Size of the main term.* (b)_(b−L)/b^(b−L) = exp((−(1 − (1+ln 5)/5) + o(1))b) = e^(−0.478b) ≥ e^(−b) (`identities.out`:
  −0.4773 at b = 10³, −0.4781 at 10⁶) [C]. So the absolute errors e^(−7b) are relatively e^(−6.5b).
- *The error term.* The O(b^(−1/9)) comes only from §4 (1).

**§8.4, eq. (1a): Pr(A ⊆ D_final | X) ≤ C_δ(L)_u/(b)_u, uniformly in |A| = u ≤ b^(1−δ). Verdict: correct as written [P].**

- *The measure μ_A.* Its mass is Pr(A ⊆ D₀ | J)/π_u ≤ C′ by §4 (2).
- *Inclusion for μ_A.* μ_A(W ⊆ D′) = Pr(A∪W ⊆ D₀ | J)/π_u ≤ C′(d)_(u+w)(b)_u/((b)_(u+w)(d)_u) = C′(d−u)_w/(b−u)_w
  (u + w ≤ b/20). This is exactly line 684.
- *Square step.* The test is "M injective into D′ = D₀ ∖ A", with mean p_s(A) = (d−u)_(t_s)/b^(t_s).
  - Truncation where Λ(D′) > 1/p_s(A) loses ≤ π_u p_s(A)∫Λ dμ_A ≤ π_u p_s(A)b^(−2), by Markov under μ_A and (2a).
  - The constant term is ≤ p_s(A)·Pr(A ⊆ D₀ | J) ≤ C′π_u p_s(A).
  - The nonconstant terms are ≤ π_u p_s(A)b^(−2).
  - Together: Pr(X₁(A)) ≤ (C′ + O(b^(−2)))π_u p_s(A)Pr(J) + O(e^(−7b)).
- *Cube step.* The free labels are L + 2g − u, which gives p_c(A).
- *Telescoping.* π_u·[p_s(A)/p_s]·[p_c(A)/p_c] = (L)_u/(b)_u, using (d)_u(d−u)_(t_s) = (d)_(t_s)(d−t_s)_u and
  (L+2g)_u(L+2g−u)_(2g) = (L+2g)_(2g)(L)_u. Checked exactly, 0 failures [C].
- *The absolute errors are harmless.* (L)_u/(b)_u ≥ (L−u)^u/b^u = e^(−O(u)) = e^(−o(b)), against O(e^(−7b))/Pr(X)
  ≤ e^(−6.5b).
- *The event.* X(A) = X ∩ {A ⊆ D_final}, so the quotient is the stated conditional probability.

**§8.4, eq. (2a): ∫Λ(D′)dμ_A ≤ b^(−2) (the modified §5). Verdict: correct; the paper's prose sketch is complete once the
two points below are written out [P].**

- *§5 §§1–2 hold unchanged.* (3) is deterministic in the set and uses only |set| ≥ ρb; here |D′| ≥ L ≥ b/10.
- *§5 §3, point (i): inclusion for the remaining set.* Given D′, the remaining set R after the nonactive draws is a
  uniform N-subset of D′. Hence μ_A(W ⊆ R) ≤ C′(N)_w/(b−u)_w: a uniform N-subset of the b − u allowed symbols, up
  to C′. The nonnegative expansion over the allowed symbols through degree ⌊b/21⌋ is then ≤ C′ × the uniform case.
  The tail is ≤ C′Σ_(w>b/21) C(b,w)(3λ)^w ≤ e^(−cb) for λ ≤ λ₀ small.
- *§5 §3, point (ii): the active phases.* The uniform case concentrates around the mean over the allowed symbols. This
  differs from the full-alphabet mean by ≤ 2u/b ≤ 2b^(−δ). So the active phases have allowed-mean O(b^(−1/4) + b^(−δ)),
  which is O(b^(−τ)) with τ = min(1/8, δ).
- *The rest of §5 goes through with τ.*
  - (E μ^s)^(1/s) ≤ b^(−τ) + O(√(s/b)).
  - The Cauchy coefficient bound at radius 1/(bη) gives [C(b^(−τ) + √(k/b))]^s.
  - With s ≥ k/3 and k = o(b) this is ≤ exp(−c_δ k log(b/k)). Both cases (√(k/b) ≥ b^(−τ) or not) check out.
  - The geometric mean with (3) gives exp(−c_δ M).
  - §5 §4's count with T ≈ T(δ) gives b^(−2).
- *G now depends on δ.* This is legitimate. (1) holds for every sufficiently large G, and X and D_final do not depend
  on G.

**§8.5, eq. (3a). Verdict: correct as written [P].**

- *Input.* (1a) with δ = 1/3 gives Pr(W ⊆ D | X) ≤ C·Pr(W ⊆ U) for |W| ≤ b^(2/3), with U a uniform L-subset.
- *The expansion.* For f real in [−1, 1], exp(λΣ_D(1+f)) = Σ_W ∏_(x∈W)(e^(λ(1+f_x)) − 1)·1[W ⊆ D] has nonnegative
  coefficients.
- *Low degrees.* Through degree b^(2/3) the expectation is ≤ C·(the full uniform sum).
- *Tail.* The tail is ≤ Σ_(w>b^(2/3))(3ebλ/w)^w. With λ = c√(log b/b) the ratio is ≤ 3ec(log b)^(1/2)b^(−1/6) → 0,
  so the tail is superpolynomially small.
- *Centering.* The factor e^(−λL(1+f̄)) ≤ 1.
- *Uniform-set moment.* The Doob increments for sampling without replacement are (f(x_i) − m_(i−1))·(1 − (N−i)/(b−i)),
  a centred draw times a number in [0, 1] (re-derived). This gives E e^(λΣ_U(f − f̄)) ≤ e^(2Lλ²) (Hoeffding's lemma
  even gives e^(Lλ²/2)).
- *Tail bound for the transform.* Markov at x = K√(b log b): failure ≤ C b^(0.41c² − cK) ≤ b^(−A₀−4) for K large.
  On success, |b⁻¹Σ_d g_D(d)f(d)| = |Σ_D(f − f̄)|/(b(1−p)) = O(√(log b/b)).
- *Union bound.* There are 4 functions (cos, sin, two signs) per θ on a mesh-b^(−3) grid of [0, 1]. The transform is
  1-periodic in θ and has derivative ≤ 2πb/(1−p), which gives (3a) with failure O(b^(−A₀−1)).

## 3. The calls, re-derived; and every "uniformly" traced

**§7 (1), the cube-window comparison (lines 418–608). No error found [P except where marked].**

- *The splitting.* F − ΠF = (I − Π_C)F + (I − Π_H)Π_C F.
- *Bound (3).* The high-centred case has Σ_(a,k)|f_(a,k,l)|² = O(l²/T²): subtract the character at each aligned
  interval's endpoint. Re-derived.
- *The double Cauchy to the four corners.* Re-derived, with the Jensen step in w.
- *Translated arguments.* The horizontal and vertical arguments (lines 481–487) were re-derived by expanding (n+v)^k
  and (n+Pu)^k. B⁴ | N is used, and the period B² for s is needed for h′.
- *Weyl-sum independence (§7.4).*
  - The denominator bounds were re-derived, including gcd(kNB + l, N²B) ≤ gcd(l, NB)·N.
  - So was the divisor-count bound exp(O(b)) for de ≤ N².
  - The resulting |S|⁴ = exp(−ω(b)) uses log N ≍ b log b.
- *Vertical modes (5).* Re-derived:
  - the Gauss-sum case q > R²;
  - the translation by q, which forces B³ | u(2a₀qB + 3l₀qu);
  - the one-class count when the u² coefficient is a unit.
- *Surviving modes.* Those with l₀ ≠ 0 are excluded, since B³ | 3l₀R⁶ with |l₀| ≤ 2BE^8, R⁶ ≤ E^198 forces
  B² ≤ 6E^206.
- *Low centering (§7.6).*
  - The progression step for v is B/gcd(6R⁶k′, B) > T/(6R⁶) > E^4800.
  - The period-covering factor is 1 + B/(2|v|) ≤ E^1012, and the result is E^(−2986).
- *High centering (§7.7).*
  - The neighbour count is 1 + 4R⁶E^8 ≤ E^207, giving 16E^564.
  - Stationary phase: O(E^(−600)) when |α| ≥ E^1200.
  - Otherwise the u-count is O(E^(−779)), from |l′v|/B ≥ E^3000·E^(−1011).
  - The net loss is O(E^(−36)).
- *Final exponent.* Fourth root of O(E^(−11)): with the smoothing cost O(E^(−2)) the result is ≤ E^(−1) = e^(−Db).
- *Read only [R]:* the smoothing estimate at line 464. Its probability O(E^(−2)) for an argument near an integer
  relies on §7.4's sums, which I did check.

**§6 (1), the central-square comparison (lines 343–416). No error found [P except where marked].**

- *Self-adjointness.* The kernel Σ_θ e(θ(M − M′))/U is Hermitian.
- *Major residues.*
  - Count O(Q²).
  - θ₀ = Ta/(2q) lies in Θ because T is a power of p larger than 2Q.
  - Per coefficient: O(Q/T + Q²log Q/U).
  - Total: e^(480b)(e^(−760b) + …) = e^((−28D+o(1))b) with D = 10, G ≥ 3000.
- *Fourth-power bound (2) by two Cauchy steps.* Re-derived. The argument s + 2az + (d+2z)y + y²/P uses K | P, which
  needs L ≥ 3g.
- *Minor arcs.* The Dirichlet step shows that minor implies q > Q, including the a/(2q) mod 1/2 ambiguity. The bound
  E_z|E_y e((βz+c)y)|² ≪ 1/q + 1/Y + log q/B + q log q/(BY) ≤ e^(−20Db) was re-derived.
- *Class sizes.* 1 + 2H·gcd(2l, K)/K, giving e^(14Db); the exceptional pairs cost τ(K)e^(−6Db).
- *Total.* e^(−6Db) in (2), so ≤ e^(−Db) for the average.
- *Checked to order of magnitude only [R/P]:* the equidistribution replacement of (s, a, d) by independent uniforms
  (line 386, three bullets). Its scales (J = b^(L−3g), Fejér degree J^(1/8), cells of width J^(−1/100), with errors
  J^(−c)·e^(O(b)) = e^(−ω(b)) since log J ≍ b log b) are consistent. I did not redo the complete-sum bound
  O(log(2J)√(gcd(2l, J)/J)) constant by constant.

**§5 (1), rational phases of a sample without replacement (lines 256–341). No error found [P].**

- *Coding.* β_j, a_j = bβ_j − β_(j+1). An ℓ-block identifies r because differences are ≥ e^(−2Cb) > b^(−ℓ), and no
  block is zero.
- *Coefficient formula (2) and the bound Σ_d|u_d|² ≤ C₁k²/b.* Re-derived via the power series of e(β_(j+1)d/b),
  Parseval mod b with ≤ 2 symbols per class, and Cauchy within groups. This gives (3), using
  ∏_j √(n_(a_j)/k) = e^(−H/2).
- *Active positions.* At least (k−1)/2 positions are active, with mean O(b^(−1/4)).
- *Inclusion transfers to R.* R is a uniform subset of D given D.
- *Concentration.* Nonnegative expansion, then the martingale.
- *Coefficient bound at radius 1/(bη).* Linear term ≤ s, quadratic term ≤ s.
- *Block-cost inequality.* Σ_blocks ≤ M + k log T ≤ 2M by concavity.
- *Word count.* ≤ e^(6Y); the final sum is O((T/b)^(cT/2)).

**§4 (1), (2) (lines 184–254). No error found in what I re-derived [P except where marked].**

- *The transfer step.*
  - Grid estimate (4).
  - The descent parameters satisfy: ℓ − 3m₁ ≥ 8j holds since g − v ≥ 15j and r ≥ 30j; the freezing cost is
    b^(c+ℓ−L) ≤ b^(−j).
  - The untested v cube digits lie inside the first projected block, since v < j.
  - The progression in z of step b − 1 holds because P ≡ 1 mod b−1.
  - The max over ≤ 1 + 2^b previous inventories is taken by the sum of squares, which gives the factor 2^(b/2) in (5).
  - The offset replacement costs b^(−j/16+o(j)), with the energy exponents −8j + j/4 and −3j/4.
  - Step error ≤ e^(C₀b)b^(−j/16) with j ≈ Gb/(64 log b). This beats e^(−5b) for G large.
  - All denominators are ≥ 10^(−b).
- *The constant in (1) and (2) does not depend on G.* This is what §8 (5) needs. The upper bound reduces (line 250) to
  [joint success of T low and H high independent starting pairs]/((b−u)_(2T+2H)/b^(2T+2H)) ≤
  (1 − (u + 2T + 2H)/b)^(−(2T+2H)) ≤ (20/19)^(2T+2H)(1 + o(1)).
  - T = 10000 is from §3.
  - H = H(2) is from §2's iteration, whose error Σ_(d>H) b^(C₀ − d/300) has an absolute C₀.
  - G enters only through how large b must be.
- *(2) from (1).* (b−u)_m/(b)_m = (d)_u/(b)_u, checked exactly [C].
- *The first assertion of (1).* Low fixed-depth failure is O(b^(−1/2)) (§3 collisions, re-derived:
  u²(u−1) ≡ 0 mod p^e iff u ≡ 1 or p^⌈e/2⌉ | u; the multiplicities are 2p^s, 3p^(2s) and gcd(u(2−3u), b)). High
  failure is O(b^(−1/9)) (§2, fixed initial segment, re-derived: M ≥ b^(−2/3)/2, δ = b^(−2/9), √δ = b^(−1/9)).
- *Read, not re-derived [R]:* §4.2's use of §2's continuous transfer through depth ≈ L − g + v. That depth is beyond
  §2's stated range h ≤ (1/5 − ε)b, for which the paper says (line 248) that only the free fraction matters before
  integer conversion. The integer conversion is done separately at depth i₀ ≈ g/2, at cost b^(−g/2+v+O(1)). See §§2–3
  below.

**§3 (lines 127–182) and §2 (lines 42–125).**

- *Re-derived [P]:*
  - The random-sign identity: the success indicator equals 4^d × the sign average, and after projection the
    factorial moments of Bin(R, 1/2) give exactly P_d/P_(r+k).
  - The step-error bookkeeping (b^(−d/300)).
  - The collision estimate.
  - The fixed initial segment.
  - §3's root count for the primitive polynomial modulo q/g.
- *Read only [R]:*
  - §2's real mixing estimate (2) (lines 77–111: Fejér smoothing of slope and offset, the van der Corput bound
    b^(O(1))√(|l|/N), Plancherel for |l| ≥ √K, the coarse-cell mean-zero step).
  - §3's offset energy bound (line 150) and its single differencing.

  Their structure is standard and the exponents fit together, but I did not re-derive them inequality by
  inequality. §8 (1) depends on them through §4 (1). (3a) and the corollary we use depend on them through (1a).

**Every "uniformly", traced [P].**

| claim | source |
|---|---|
| (1) uniform over the class or union | §7 (1): class characters separate into x and z (line 439). §6 (1): line 358. §4: the class is kept at n, giving a progression in z (line 232); the continuous conversion uses gcd(b, b−1) = 1 (line 244). §2: a class is allowed (line 44). §3: the low root is uniform modulo b^(i₀), which the class does not bias, by coprimality. Each estimate is absolute, so division by the class mass ≥ b^(−O(1)) keeps it relative to e^(−0.478b) |
| §4 (1), (2) uniform in A, u ≤ b/20 | §3's step error does not depend on the list, given a free fraction ≥ 1/10. §2's transfer needs a free fraction ≥ ε. The final ratio is ≤ (20/19)^(2T+2H) |
| §5 (1) uniform in the law of D | it uses only the inclusion hypothesis with constant C₀ and |D| ≥ ρb (line 266) |
| (1a) uniform in A, u ≤ b^(1−δ) | C_δ = C′ + o(1); (2a) does not depend on A (τ = min(1/8, δ)) |
| (3a) for each fixed A₀ | through K = K(A₀, C_(1/3)) in the Markov step |

## 4. Numerical sanity checks [C]

- *Commands.* `EX/h8/xcount.c`, compiled on the M4 (`cc -O2`, `-DBASE=29`, `-DBASE=32`). It runs over the whole
  legal band I_b for admissible prime powers b = 13, 17, 25, 29, 32; b = 8 and 9 have no X-root in the band.
  Outputs are in `EX/h8/runs.txt`. The longest run was 70 s (b = 32, 2,335,175,978 roots).
- *Digit lengths.* S₂ and S₃ are constant on the band in every case.
- *X count against the model (b)_(b−L)/b^(b−L):*

  | b | X on I_b | ratio to the model | X on A_b | ratio |
  |---|---|---|---|---|
  | 25 | 73 | 0.80 | 15 | 0.66 |
  | 29 | 259 | 1.10 | 22 | 1.30 |
  | 32 | 2204 | 0.77 | 138 | 0.75 |

- *Per class at b = 32.* The ratios across the 31 classes lie in 0.60–1.03, with about 70 roots each.
- *(1a) with u = 1.* Pr(label ∈ D | X)/(L/b) has a maximum of 1.27 at b = 29 and 1.15 at b = 32.
- *(3a).* The statistic sup_θ|b⁻¹Σ g_D e(θd)|/√(log b/b), on a 64b-point grid, has mean ≈ 0.56 and maximum 0.85 over
  the X-roots.
- *Reading* [J]: consistent with (1), (1a) and (3a) holding with O(1) constants, and the b = 32 deficit is of the size
  that b^(−1/9) = 0.68 allows. These bases are far from the asymptotic regime and test nothing asymptotic.

## 5. What remains unread, and what this reading does not establish

- *Read without re-deriving every inequality:*
  - §2's real mixing estimate (2) (lines 77–111);
  - §3's offset energy bound (lines 148–158);
  - §6's equidistribution bullets (line 386; magnitudes checked);
  - §7's smoothing cost (line 464);
  - §4.2's extension of §2's continuous transfer beyond h ≤ (1/5 − ε)b (line 248).

  If any of these failed, §8 (1)'s relative error and (1a)'s constant would be affected. The structure of §8 would not.
- *Not read at all:* §1's legal-interval table, beyond the length constancy checked by computation; §§9–17 (not called
  by §8); the Lean development (in the outside repository). The Lean development covers b = 2^k only and is audited as a whole in
  `Z3/AUDIT-LEAN.md`; whether it contains a formal two-sided form of §8 (1) or (3a), I did not check.
- *Status.* This is a reading of a written outside proof. For odd prime powers nothing here is in Lean. It is one
  referee's reading, independent of the Section 10 reader.

## 6. Housekeeping

- ivory: two light commands (the identity check, 1 s); load 0.26 at the start.
- M4: the niced-process count was 0–1 before each run; one process at a time, each under 5 minutes.
- Nothing of mine is running on either host (checked at the end).
- Nothing was written under /tmp, and nothing was written into the clone.
- Rules not followed: none.
