# Referee report on W2/P14-COVERAGE.md (P14, coverage past 0.9492)

Written 2026-12-23 15:37 UTC by an independent referee of this program, alone. Folder `W2/p14-ref/`. "Report" =
`W2/P14-COVERAGE.md`; "paper", "companion", M10/M15/M16/M17 as there. Nothing in the report or `W2/p14/` was changed.
Labels as in rule 8 of brief 2 of line EX (not published).

## Verdicts

| Item | Verdict |
|---|---|
| T1 | Proved with a repair (R1: take 0.3 ≤ λ < 1/3). Conditional on the paper and companion as read |
| T1 numbers | Correct. θ₁ = 0.9492494874, and 0.9509494078 at rate 0.867. One mislabel: 0.9492048 is not the optimum under the companion's own constants; that optimum is 0.9492133 (R2) |
| N1 | Proved with a constant repair (R3: \|f\| ≤ 2, not 1) |
| N2 | Proved as stated. The standard inputs are the standard forms, with the right constants. One citation is mislabelled (R4) |
| N3 | Proved as stated for the class it names (arguments that use only ‖c‖₂ of the coefficients). "Exactly at 6g = L − t + O(1)" is an upper barrier, not an exact point (R5) |
| N4 | Proved as stated; tested numerically. It is near-trivial, because past L/2 the two ends overlap |
| P1 | Proved as stated |
| Lemma M | Proved as stated. Its use ("Dead") is a statement about M17's proof of (6), not about the true Fourier mass or the route (R6). The exponent Z^(3/4) is overstated when J is near one end only (R7) |
| Kill criterion | Partly refuted (proved): its mechanism, "loses b^(σ/6) per singleton mask", is refuted by P1. What the report puts in its place, "the route stops at M17 (4)", is my judgement-level claim: proved only for one proof method (uncentred encoding), and open for the centred version |
| EC(λ̄) | Nearly exact. T2's proof needs one more adjustment (R8) |
| SC(J) | Not exact: the "dense counterpart" has no quantified statement (gap G1) |
| T2 | Proved with repair R8, conditional on EC(λ̄). Values recomputed: 0.9520910, 0.9550801, 0.9555150 at λ* = 0.5418693 |
| T3 | Gap (G2): hidden hypotheses (the general-ends count, the occupancy asymptotic, the coverage law for general ends), and the limit value is slightly misquoted |

## 1. T1 (the main item)

**The formulas (read, companion §3.2 (1), §3.3 (2), §3.4; re-derived here).**
- Factoring p^L out of (1) leaves (L)_m/L^m · Binom(a, λ)(h).
- ln((L)_m/L^m) = −L[λ + (1 − λ)ln(1 − λ)] + o(L) = −L·I(λ) + o(L).
- The binomial probability at h = qa has rate a·KL(q‖λ), with a = (1 − λ)L.
- With L = b/5 and Pr(X)p^L = e^(−0.8b + o(b)) this gives C(λ, q) = 0.8 + 0.2[I(λ) + (1 − λ)KL(q‖λ)].
- Missed labels are only those of F. F has (1 − λ)L labels, receiving (1 − q)a uses, so each label is missed with
  Poisson probability e^(−(1 − q)). This gives Z = 1 − 0.2(1 − λ)e^(−(1 − q)).

Both formulas match the report. **Proved here** (from the companion's (1) and its Poisson statement).

**The optimisation (verified by computation).** Script `W2/p14-ref/opt_check.py` (50-digit `decimal`, bisection),
output `opt_check.out`. Command: `nice -n 19 ionice -c3 bash -c 'ulimit -v 1500000; timeout 120 python3 -I opt_check.py'`,
on ivory, a few seconds, load 0.66.

| Check | Value |
|---|---|
| Companion row (0.332, 0.034) | C = 0.849751897142, Z = 0.949151518429. Matches the companion's table and its bounds at 83/250, 17/500 |
| Report's point (0.3325, 0.0337) | C = 0.849960440946, Z = 0.949204819510. Matches, but it is not the optimum at λ = 0.3325 (0.949210476, q* = 0.0335886) |
| Optimum under the companion's own constants | λ < 0.33256, sup 0.9492132878 |
| θ₁ (λ → 1/3, rate 0.85) | 0.949249487448 at q* = 0.0340694590. Matches the report's 0.9492494… |
| θ₁ (rate 0.867) | 0.950949407844 at q = 0. Matches. C(λ, 0) = 0.8 + 0.2λ < 0.867 for λ ≤ 1/3 |
| (0.33333, 0.03408) | C = 0.8499955917 < 0.85 and Z = 0.9492486987 > 0.94924. Matches |
| Monotonicity | λ ↦ Z(λ, q*(λ)) is increasing on the grid 0.001 … 0.333 |

Where the cap comes from: 2τ/σ = 2·10⁻⁵ against w₁ − g = (0.1663 − λ/2)L, which gives λ < 0.33256. **Proved here**
from companion §3.2.

**R2.** The phrase "with the companion's own constants the method reaches θ = 0.94920" should read "reaches every
θ < 0.9492133". Note also that this already exceeds 0.9492. So P14 *as literally posed* follows from the companion with
its own constants and a better (λ, q). The re-choice of constants (T1) adds 3.6·10⁻⁵ beyond that.

**Where the constants enter (read; my own search of the companion in full and of M10, M16, M17 for ε, σ, τ, w₁, B⁶,
the scale condition, .01L/.03L, 1/6).**

| Place | Constants |
|---|---|
| M17 (2) / M10 (3e) | e^b ≤ E ≤ N^ε, height > E^50000 |
| M17 §2 | The cut count 2\|I\|/σ < w₁ − g |
| M17 §3 (6) | Cost Z^(4σ). Needs b large for fixed σ |
| M17 §4 shells | 4σ < 1/50000 and 8σ ≤ ε |
| M17 §5 | τL/2 designated factors. M15 for c = τ/2. The projected bound O(Q²)(C₁b^(−1/4)log b)^(τL/2) = e^(−ω(b)) holds for every fixed τ |
| M17 §6 | (2e) at w = G |
| Appendix A Proposition | E^(10⁶) ≤ min(B, N/B⁶) for all w ∈ [g, G] |
| Appendix B | R = E^(10⁴), B ≥ R^(100), N ≥ B⁶R^(100), T² \| B, B⁶ \| N. Negligible terms R^(10)(B³/√N + B^(3/2)/N^(1/4)) and R⁵B^(5/2)/√N |
| Companion §3.1–3.2 | λ in the densities of E, F and in the cost 2^m |
| M15 | Designated positions in [.01L, .99L] |

The report's seven items cover all of these with two exceptions:
- **(a)** the lower half of the scale condition, B ≥ E^(10⁶);
- **(b)** M15's window.

The report says (a) holds "because w ≥ g linear in L". With ε = 10⁻⁷(1 − 3λ') it needs 10⁶ε = 0.1(1 − 3λ') ≤ g/L ≈ λ/2.
This fails for small λ: at λ = 0.01, 0.1(1 − 3λ') ≈ 0.05 > 0.005. Likewise item 4 (T² | B) needs 2·8001·ε ≤ λ/2, and
item 7 needs g ≥ .01L, that is λ ≥ 0.02. T1 as written fixes an arbitrary admissible (λ, q).

A third point is not on the list but is inherited: M10's own hypotheses .01L ≤ g ≤ .03L and B⁸ | N (lines 816, 880,
915) and its numerical check at line 933 fail at w ≈ L/6. The companion replaces them by Appendix A/B and states that
B⁶ | N suffices (Appendix B §1). T1 uses the Proposition through its first sentence (general scales), not through its
displayed range .166L ≤ g ≤ .1663L. Reading the proof, nothing there is specific to .166 (my judgement). This is
inherited from Theorem A, not new to T1.

**R1 (repair).** In the proof, choose (λ, q) with 0.3 ≤ λ < 1/3. This is always possible: Z(λ, q*(λ)) → θ₁ as λ → 1/3
by continuity, and q can be raised slightly to make C < 0.85 strict. Then:
- g/L ≥ 0.15 − o(1) ≥ 10⁶ε = 0.1(1 − 3λ') ≤ 0.01, which gives (a);
- 2·8001ε ≤ 0.0017 ≤ g/L, which gives item 4;
- g ≥ .01L, which gives (b).

Alternatively, put ε = 10⁻⁷·min(1 − 3λ', λ) and require λ ≥ 0.02.

**Order of quantifiers (checked).** The choices are made in this order: (λ, q), then λ', then ε, then σ = ε/10, then
τ = σ(λ' − λ)/10; then the fixed C, Q, s; then b₀ depending on all of them. Every "sufficiently large b" in M16 and M17
is for fixed constants. No constant is chosen after b, and none depends on another in a circular way.

The numerical checks:
- 4σ = 0.4ε ≤ 4·10⁻⁸ < 2·10⁻⁵;
- shell decay (1/50000 − 4σ)·10⁸·b ≥ 1996b > 200b + b ln 4;
- cut count 2τ/σ = (λ' − λ)/5 < (λ' − λ)/2.

All hold. The quadratic-mode term R⁵B^(5/2)/√N ≤ N^(−1/12 + 5.0005·10⁴ε + o(1)) is negligible, since 6w < L. **Proved here.**

**Verdict on T1: proved with R1**, conditional on the paper and companion as read (the same status as Theorem A).
Statement as it stands after the repair:

> For every θ < 0.9492494874… and all sufficiently large admissible prime powers b, Pr(X ∩ Y, U(n) > θb) ≥ e^(−0.85b);
> and the same at e^(−0.867b) for every θ < 0.9509494078….

## 2. N1–N4

**N1.** The decomposition n = zP + μT + ν is valid. Any function of (z, μ) = ⌊n/T⌋ is constant between N/T cuts, so it
is an admissible Z. The sup over A and Z then splits over μ with free phases. The box-norm inequalities are standard:
- ‖f‖□⁴ = E_(z,z')|E_ν f f̄'|²;
- |E α(ν)β(z)f| ≤ ‖f‖□ for |α|, |β| ≤ 1.

**R3.** f = F − ΠF has |f| ≤ 2, not 1. Then ‖f_μ‖□⁴ ≤ 8·sup_(α,β)|E αβ f_μ|, and the upper bound is unchanged. The
equivalence "up to fourth powers" stands with these constants. **Proved (with R3).**

The sentence "M10 §1 and Appendix A estimate exactly this, with v < Y" is a reading, and it is right (M10 lines 866–885).

**N2.** Every step checked. The forms used are these:
- **Fejér:** F_X(θ) = Σ_(|x|≤X)(1 − |x|/(X + 1))e(xθ) = (X + 1)⁻¹|Σ_(0≤x≤X)e(xθ)|² ≥ 0. This is an identity.
- **Large sieve:** for δ-spaced points α_r mod 1, Σ_r|Σ_(n∈I)a_n e(nα_r)|² ≤ (|I| − 1 + δ⁻¹)Σ|a_n|². This is the
  Selberg / Montgomery–Vaughan constant, recalled. Even Gallagher's |I| + δ⁻¹ suffices.
  - Here δ = 1/(4N). If j ≠ j', the spacing needs 1/(BT) − M/(2N) ≥ 1/(4N), which holds since MBT ≪ N.
  - The result is (|I| + 4N)|I|/N² ≤ 5. Correct.
- **Weyl differencing:** |Σe(φ)|² ≤ |I| + 2Σ_(1≤d<|I|)|Σ_n e(φ(n + d) − φ(n))|, with the linear bound
  min(|I|, 1/(2‖α‖)). Both standard.
- **Min-sum:** for α = r/q exactly, Σ_(1≤d≤X)min(Y, ‖dα‖⁻¹) ≪ (X/q + 1)(Y + q log q).
  - This is true and elementary here, because α is exactly rational: each block of q consecutive d meets each residue
    once, so a block contributes ≤ Y + 2q Σ_(1≤i≤q/2) 1/i.
  - **R4:** it is *not* Vaughan's Lemma 2.2 verbatim. That lemma is the min(XY/x, ‖αx‖⁻¹) form. Replace the citation by
    the one-line proof above.
- **The rest:** the denominator range [NB/(2A), NB], the bound |S|² ≪ log(NB)(2A/(NB) + 1/N + B/N), the count
  e^(O(b))B⁴T and the final inequality all check. The n = n' diagonal gives exactly BT(M + 1)(A + 1)(B + 1)²|I|/N²
  ≥ B⁶T/(2N). **Proved as stated** (proved here, with R4).

**N3.** Reading confirmed: Appendix A §1 ("Cauchy and Parseval then apply") and Appendix B §1 ("By Parseval and Cauchy")
use only ‖c‖₂ (M10 (1) line 858, Σ|f|² ≤ 4). The sup over ‖c‖₂ ≤ 4 is 4‖S‖₂, and the arithmetic B⁶T ≥ 18N is right.
The proof covers exactly the class "bound |Σc_ξS_ξ| using only ‖c‖₂ and the sizes |S_ξ|", which is what the text says.

**R5.** To reach accuracy E^(−50) the class already fails at 6g ≥ L − t − O(log_b E). So "stops exactly at
6g = L − t + O(1)" should read "cannot pass 6g = L − t + O(1)". Both are L/6 − o(L). **Proved (with R5 wording).**

Two smaller points:
- The bullet "T, Y = e^(O(b))" under "two candidates" holds only for E = e^(O(b)), the (2e) case. For (3e), E goes up
  to N^ε. That paragraph is judgement in any case.
- The asymmetric-window count is labelled as the report's reading. I did not check it.

**N4.** Proof checked. #{ends completing γ inside the image} ≤ c_γ, which gives E ΠF ≤ max c_γ/B² ≤ N/B².

Verified by computation: `W2/p14-ref/n4_test.py`, output `n4_test.out`, same wrapper, < 1 s. At (b, L, t, g) = (5, 4, 1, 3),
(3, 7, 1, 4), (3, 7, 1, 5), (7, 4, 1, 3), E(F − ΠF) = 0.99987, 0.99570, 0.99952, 0.99998, against the claimed lower
bounds 0.96, 0.667, 0.963, 0.980. All hold.

Remark (my judgement): for 2g > L the two "ends" overlap, so N4 says little beyond the obvious. Its content is that the
true range lies at or below L/2. **Proved as stated.**

## 3. P1, Lemma M, and the kill criterion

**P1.** Every step checked against M16 lines 1444–1460:
- the factorisation c_θ/c₀ = E_ν[e(−θY_rest)]·∏_(i∈G₀)mean_(R_i)e(−b^iθd) is valid, because the additive split of y'
  and the product law are exact;
- segments of length ℓ inside the contiguous block G₀ still determine β to within b^(−ℓ) < Q^(−2);
- the geometric sum needs only J₀ → ∞ (ratio b^(2/J₀ − σ/6));
- the error is exp(−Ω(m₀(log b)²/b)).

**Proved as stated.** (Trivial case: c₀ = 0 means Γ ≡ 0.) Note that M16's local σ = min(δ/2, 1/4) is not M17's σ.

**Lemma M.** Parseval plus the sup bound: Σ_(h≠0)|1̂_D(h)| ≥ (p − p²)/(p b^(−1/4)). **Proved.** Also
w_j(1_D) ≥ |1̂_D(j)| (take t = 0). Correct.

**R6.** What Lemma M shows is that *M17's encoding proof of (6)* charges each specified membership digit at least
(1 + 4b^(1/4))·p. It does not bound the true Σ_(H(κ)≤Z)|f̂(κ)| from below. "Dead" for route 1 is therefore a statement
about that proof method. Elsewhere it should be labelled my judgement (summary line 25 states it as fact).

**R7.** The number of specified J-digits is at most max(u, v) − d ≈ 2 log_b Z − d if J lies near one end, so the cost is
≥ Z^(1/2 − o(1))b^(−d/4). The figure Z^(3/4) holds only if J reaches both ends. The conclusion is unchanged.

**The kill criterion in OPEN.md (quoted).** "the companion's Appendix A method cannot do it (its diagonal B⁶/N reaches 1
at L/6), so a different mean-value argument is needed; if none is found, the remaining route is an occupancy large
deviation inside the projected core, which loses b^(σ/6) per singleton mask (`Z3/READING-EXTENSIONS.md` §5)."
- Its first half is *confirmed* by N2/N3 (proved).
- Its last clause is *refuted as a statement about the projection step* by P1 (proved): no loss per non-product position
  outside a long flat block.

What should replace it is my judgement, partly proved: the route needs the sparse comparison M17 (4) for a non-product
interior test, that is SC(J). M17's own proof of (6) cannot give it with uncentred memberships (Lemma M, about that
method). With centred memberships the question is open: the Fourier ℓ¹ of 1_dist, and M15 with a non-h_D factor at
designated positions.

Suggested text: "Kill criterion: route (2) as in N3; route (3) stops unless SC(J) (both parts) is proved; the projection
step is not the obstruction (P1)."

## 4. T2, T3 and the conditional statements

**EC(λ̄)** has its quantifiers essentially complete: λ̄ fixed, ∃ε, c, every fixed K, uniform as in M10.

**R8.** T2's proof must do two things:
- take ε ≤ EC's ε, use E = min(Z^c, N^ε) on the shells, and require 4σ < c;
- replace items 2, 4 and 5 of T1's list (all internal to Appendix A/B), not item 2 alone, by EC.

The range of w should read: all w ∈ [g, G] with G = w₁ + s < λ̄L/2. With R8, **T2 is proved conditional on EC(λ̄)** (with
the λ ≥ 0.3 restriction of R1, harmless here).

Values (verified by computation, `opt_check.out`):

| λ̄ | Z*_inj |
|---|---|
| 0.4 | 0.9520910 |
| 0.45 | 0.9538243 |
| 0.5 | 0.9550801 |
| saturation | 0.9555150 at λ* = 0.5418693, q* = 0.2774349 |
| rate 0.867, saturation | 0.9625069 at λ* = 0.6296 |

All match the report.

**G1 (SC(J)).** "The dense counterpart (M15 with the factor Γ(z_J) on J) holds" is not a quantified statement. It needs
three things:
- which products: are the designated h_D factors allowed on J, and with what count c·L;
- the error exp(−ω(b));
- uniformity in Γ and D.

Until it is written, T3 is not an exact conditional theorem. I also did not examine whether SC(J) with *arbitrary*
Γ on nearly the whole core is plausible. N4-type image indicators are the obvious test.

**G2 (T3).** Beyond SC(J) or EC, the general-ends construction needs three things the report does not supply:
- a count analogous to companion §3.2 (1) with the surjection factor;
- the occupancy asymptotic R(λ, e) as a proved lower bound (standard; T2's bullet says so, but T3 omits it);
- the coverage law Z = 1 − 0.2(1 − e)exp(−(1 − q)(1 − λ)/(1 − e)), the analogue of companion §3.3.

Status: T3 is a conditional sketch, not a theorem.

The general-ends formulas themselves are right:
- R(λ, λ) = I(λ) (checked);
- the finite-L exact count converges to R at rate ≈ 0.4 ln L/L (`surj_conv.py`, L up to 2400);
- my finer optimisation (`gen_check.py`, `gen_check.out`) gives 0.949278 / 0.952274 / 0.956217 at λ̄ = 1/3, 0.4, 0.5
  (report: 0.949270 / 0.952274 / 0.956213; its grid is slightly low);
- as λ → 1 the sup is the model value 0.968702 (0.974755 at 0.867), not 0.968682 / "up to 0.96868".

## 5. Labels

- Summary "with the companion's own constants … 0.94920" and the table row "(allowed by the companion's constants)
  0.9492048": a computed point presented as the optimum (R2).
- Summary line 25 and §4 "That is not where the route dies … The route actually stops at M17 (4)": judgement stated as
  fact (R6).
- "Dead" (route 1): a claim about one proof method, worded as a claim about the route (R6).
- N3 bold sentence: the scope matches the proof; "exactly" overstated (R5).
- "The barrier at L/6 belongs to the method": labelled judgement. Fine.
- T3: labelled conditional, but its hypotheses are incomplete (G2).
- N2's "recalled, not re-read" inputs: checked as standard. The min-sum citation is mislabelled (R4).
- Notation: §1 writes "U(n) = D(n)", while D is also the missing-label set. Harmless but confusing.

## 6. Scope, rules

- **Not checked:**
  - the companion's Appendix A/B and M10 beyond the constant audit (inherited by T1; refereed once elsewhere);
  - M15 (§§11–15);
  - the asymmetric-window index count;
  - the report's own scripts in `W2/p14/` (I recomputed independently instead);
  - the plausibility of SC(J).
- **Computations:** all four scripts ran on ivory with the rule-2 wrapper, one at a time, each a few seconds, load
  0.56–0.86. The M4 was not used.
- **Rules:** all followed. No subagents, nothing under /tmp, nothing pushed, no model names, nothing of the outside
  repository run.
