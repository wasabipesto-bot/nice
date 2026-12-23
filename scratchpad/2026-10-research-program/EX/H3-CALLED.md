# H27: the five estimates that §§8 and 10 call from §§2–7, re-derived

Written 2026-12-23 15:39 UTC by referee H27, alone. Paper = the read-only clone of `github.com/zeolite311/Nice3-proof`
(commit 389b0ab), `paper/Conjecture_3.md`, cited as "line n". Maps used: `EX/H3-SECTION8.md` (H8), `EX/H3-SECTION10.md`
(H10). Labels: **[P]** proved here (re-derived; the derivation is given so a referee can redo it), **[V]** verified by
computation, **[R]** read only, **[S]** a source's claim, unchecked, **[J]** my judgement.
Working files: `EX/h27/called.c` (one C file, four tests), outputs `EX/h27/runs-T1.txt`, `EX/h27/runs-T234.txt`; run on
the M4 in `~/claude/exq-h27/` (`cc -O2 -o called called.c -lm; nice -n 19 ./called T1 x | T2 | T3 | T4`, 0.3–11 s each).

## Verdict

| item | place | verdict |
|---|---|---|
| 1. §2 real mixing estimate (2) and its use in the transfer | lines 77–125 | correct as written [P] |
| 2. §3 offset energy bound and its single differencing | lines 140–158; reused line 238 | correct as written [P] |
| 3. §7 smoothing cost O(E⁻²) | line 464, with §7.4 lines 497–514 | correct as written for E = e^(Db), D fixed [P] |
| 4. §4.2's use of §2 beyond h ≤ (1/5 − ε)b | line 248 (also 244, 250–254) | correct; the extension holds with the proof as it stands; repair R4 only writes the extended statement out [P] |
| 5. §6 equidistribution replacement | line 386, three bullets | correct as written [P] |

No gap and no error found. Two cosmetic notes (not repairs): line 111's mesh step gives K^(−3/16), better than the K^(−1/8)
stated; line 156's l = 0 count is wasteful but true. Nothing in §8 (1) is left unproved by these five items, and H3 need not
be narrowed on their account.

**Which uniformities are needed, and from where.** §10 (2e), (3e) call none of items 1, 2, 4, 5. They call §7's method only
(H10, §5), and §10 has its own smoothing step (line 864, H10 repair R1), separate from item 3. All five items therefore enter
H3 through §8: items 1, 2, 4 through §4 (1), (2) (lines 201, 206; called at lines 654, 668, 682, 745); item 5 through §6 (1)
(called line 660, D = 10); item 3 through §7 (1) (called lines 622–634, D = 10, g₀ in place of g). The uniformities §8 needs
(H8 §3 table):
- §4 (1), (2) uniform in the forbidden list A, |A| = u ≤ b/20;
- uniform over a residue class modulo b − 1 or a union;
- §4's constant independent of G;
- §6 (1) and §7 (1) uniform over all bounded tests F, A(x), Z(n) of the stated kind.

Each item below states which of these it must carry, and checks that it does.

## Item 1: §2's real mixing estimate

**(a) Statement (line 89), hypotheses (lines 65–69, 79–87).** b = 5L − j. y = Y ranges over J with density w. f(y) = Z = b^(3s/2−t)y^(3/2).
- On J: |J| ≥ b⁻²; w, w′ ≤ b⁶; b⁻⁶ ≤ f′, f″ ≤ b⁶ and |f‴| ≤ b⁶.
- Parameters: m = ⌊d/5⌋, r = d − m, k = ⌊m/2⌋, B = b^m, N = b^r, K = b^k. Cells y = (p + u)/N; a_p = f′(p/N), c_p = {Nf(p/N)}.
- G: |G| ≤ 1, constant on B×B cells, integral zero on every K×K cell. T_G(a, c) = sup_I |∫_I G(u, {c + au})du|.
- Claim (2): mean_p T_G(a_p, c_p) ≤ b^(O(1))B^(−1/32), with an absolute exponent. Then (line 117) |E[A(F − T_kF)]| ≤ b^(O(1))B^(−1/32) and (line 123) |p_d − p_(r+k)P_d/P_(r+k)| ≤ 4^d b^(O(1))b^(−m/32).

Called by §4 (1) through line 248 (continuous transfer, item 4) and line 254 ("fixed high failure … by Section 2"). §8 calls §4 (1)
at line 668 and §4 (2) at lines 654, 682, 745. Uniformities carried: in the list D (only through P_d and the free fraction,
below), and with no class or prime-power hypothesis (the model is continuous). The class enters only at integer conversion,
which §4 does itself (item 4). The call matches the hypotheses.

**(b) Re-derivation [P].** I went as deep as the standard tools: Fejér kernel bounds, Kusmin–Landau, Plancherel on ℝ,
Parseval on the torus.
- *Coordinates (lines 54–67).* I re-derived the table for j = 0, 1, 2, 3.
  - The exponents 2ξ − s ∈ {0, 0, 1, 1} and 3ξ − t ∈ {0, 1, 1, 2} give Y = n²/b^(S₂) and Z = n³/b^(S₃), with S₂ = 2L, 2L, 2L−1,
    2L−1 and S₃ = 3L, 3L−1, 3L−1, 3L−2 (sum 5L − j = b).
  - The X ranges [b^(−κ), 1) follow.
  - f′ = (3/2)b^(3s/2−t)y^(1/2), f″, f‴ and w are explicit powers of y on J = b^(−s)[b^(−2κ), 1), so the b^(±6) bounds and
    |J| ≥ b^(−2/3)/2 hold.
- *Fejér smoothing (line 93).* The degree-Q Fejér density is ≤ min(Q+1, 1/(4(Q+1)z²)), since |sin πz| ≥ 2|z|. So the tail
  beyond ρ = B^(−17/16) is ≤ 1/(2(Q+1)ρ) = O(B^(−1/16)).
  - A torus perturbation ≤ ρ changes the slope by ≤ Sρ = b⁸B^(−17/16). That is negligible against a ≥ b⁻⁶/2 once m is
    larger than an absolute constant.
  - G(u, {c + au}) changes only where c + au is within δ = O(Sρ) of the B-grid. Over u ∈ [0, 1] the line crosses ≤ aB + 1
    grid lines, each costing measure 2δ/a. Total 2δ(B + 1/a) = b^(O(1))B^(−1/16). The same bound holds for the change of T_G.
- *Fourier comparison (lines 95–101).* The empirical law of (a_p/S, c_p) has coefficient mean_p e(φ(p)), with
  φ(x) = lNf(x/N) + v f′(x/N)/S, because e(l{x}) = e(lx).
  - φ″ = (l/N)f″ + (v/(SN²))f‴. The second term is ≤ Q b⁻²/N² ≪ b⁻⁶/N, so φ″ has one sign and |φ″| ≍_(b^(O(1))) |l|/N.
  - φ′ sweeps ≤ b^(O(1))|l| unit intervals. Points with ‖φ′‖ ≤ η number ≤ b^(O(1))(ηN + |l|). Each of the ≤ b^(O(1))|l| + 1
    remaining pieces is O(1/η) by Kusmin–Landau, since the increments φ(p+1) − φ(p) are monotone and stay in one unit
    interval at distance ≥ η from ℤ.
  - With η = √(|l|/N) and n ≥ b^(−O(1))N cells, the normalized sum is ≤ b^(O(1))√(|l|/N); I used |l| ≤ Q ≤ √(|l|N).
  - The smoothed law and (slope marginal) ⊗ (uniform offset) share all l = 0 coefficients. Hence L¹ ≤ L² ≤
    (#modes · max|coef|²)^(1/2) ≤ b^(O(1))(Q²·Q/N)^(1/2) = b^(O(1))B^(−5/16), using N = b^r ≥ B⁴.
  - Slope-marginal density ≤ b^(O(1)): f′/S has derivative ≥ b^(−14) in y and n ≥ b^(−2)N cells, so an arc of length 1/Q
    holds mass ≤ b^(16)(1/Q + 1/N). Summing against the Fejér bound gives b^(O(1)).
- *Uniform offsets (lines 105–111).* For fixed I, Parseval in c gives Σ_l E_a|∫_I G_l(u)e(lau)du|².
  - For |l| ≥ √K: the slope density is ≤ b^(O(1)), so E_a|ĝ(la)|² ≤ b^(O(1))|l|⁻¹∫|ĝ|². Summing, with Σ_l∫|G_l|² ≤ 1,
    gives b^(O(1))K^(−1/2).
  - For |l| < √K: the integral equals ∫∫_(I×[0,1)) G(u, θ)e(l(au − θ)). Subtracting the weight's corner value on each full
    K×K cell costs O((1+a)|l|/K); the two incomplete strips cost 2/K. Squared and summed over |l| < √K this gives
    b^(O(1))K^(−1/2).
  - Sup over I: T_G ≤ 2 sup_x |∫_0^x|. On a mesh of M = ⌈K^(1/8)⌉ points, E max ≤ (M·b^(O(1))K^(−1/2))^(1/2) + 1/M ≤
    b^(O(1))K^(−1/8). The first term is in fact K^(−3/16).
  - With K = b^(⌊m/2⌋) the total is b^(O(1))B^(−1/16) ≤ b^(O(1))B^(−1/32), so (2) holds with room.
- *From mixing to survival (lines 115–119).*
  - The Taylor error in {Nf((p+u)/N)} versus {c_p + a_p u} is ≤ b⁶/(2N), costing b^(O(1))B/N by the crossing count.
  - Z's first r digits ⌊Nf⌋ change ≤ b⁶ + 1 times per cell, so A is a step function with b^(O(1)) pieces, and
    |∫ A·G| ≤ b^(O(1))T_G.
  - Replacing w((p+u)/N) by w(p/N) and the two end cells cost b^(O(1))/N.
  - G = F − T_kF is a B-grid function with |G| ≤ 1 and mean zero on K×K cells.
- *Sign identity and projection (lines 121–123).* For a fixed sign vector, the product of the two tests is the indicator of
  "2d labels distinct, outside D, signs prescribed", because a shared label would need both signs. Averaging over signs
  gives 4^(−d). After projection, only labels not in the first 2(r+k) and of negative sign survive; given those 2(r+k)
  succeed, the sign average gives exactly (b−|D|−2(r+k))_(2(m−k))/b^(2(m−k)) = P_d/P_(r+k).
- *Iteration (line 125).* P_d ≥ ((b−|D|−2d)/b)^(2d) ≥ ε^(2d) and m ≥ (d−4)/5. So the normalized error is
  ≤ (4/ε²)^d b^(O(1))b^(−d/160) ≤ b^(C₀−d/300) once b^(1/160−1/300) ≥ 4/ε². This needs b large in terms of ε only,
  uniformly in D and d.
  - The depths visited decrease geometrically (d ↦ r + k ≈ 0.9d). The error sum is O(b^(C₀−H/300)) ≤ b^(−A) for
    H ≥ 300(C₀ + A).
  - Raising k to H − r < m in the last step is legitimate: mean zero on finer cells implies mean zero on the coarser ones.

**(c) Verdict per step:** coordinates, smoothing, Fourier comparison, uniform offsets, survival, sign identity, iteration:
each correct as written [P].

**(d) Test [V] (T2, sanity check).** f(y) = y^(3/2) on [32^(−2/3), 1), N = 10⁶ (900,787 cells), l = 1…300, v ∈ {0, 7, 1000}.
Worst ratio |mean_p e(φ(p))| / √(l/N) = **1.046** (l = 1). The implied b^(O(1)) constant is ≈ 1 at this size.

## Item 2: §3's offset energy bound

**(a) Statement (line 150).** P = b^r, B = b^m, Y = B³, r ≥ 5m, H = ⌊Bb^(m/8)⌋. μ_w is the law of ((w+By)², (w+By)³)/(PB) mod 1
for y uniform below Y. The claim is

  E_w Σ_(0<max(|h|,|l|)≤H) |μ̂_w(h,l)|² ≪ H²/Y + H²τ(P)²/√P ≪ b^(−3m/4) + τ(P)²b^(−m/4),

followed by the TV conclusion b^(−m/16+o(m)) (line 158).

Called in §3's low transfer (line 172), hence §4 (1) line 246. Re-used with other parameters in §4.1 line 238: M = 2j,
B = b^M, Y = b^(ℓ−M), H = ⌊Bb^(j/8)⌋, ρ = B⁻¹b^(−j/16), r up to ≈ L. §8 reaches it only through §4. Uniformities carried:
the bound does not involve the forbidden list or the class; the class enters only as the z-progression in §4. The
prime-power hypothesis is used only through τ(P) = 1 + r·e for b = p^e. The calls match.

**(b) Re-derivation [P].**
- *Expansion.* |μ̂_w|² = E_(y,y′) e(φ(X′) − φ(X)) with φ(X) = (hX² + lX³)/(PB) and X′ = X + Bv. Then
  (φ(X+Bv) − φ(X)) = [3lvX² + v(2h + 3lBv)X + hBv² + lB²v³]/P, as on line 154. Since w is uniform below P and the
  coefficients are integers, E_w is the complete sum S(v) modulo P.
- *Weights and diagonal.* v = y′ − y has weight (Y − |v|)/Y², and the diagonal gives ≤ (2H+1)²/Y.
- *l = 0.* S(v) ≠ 0 forces P | 2hv, that is P/gcd(P, 2h) | v. This gives ≤ 2|h| values of v per period.
  - The contribution is ≤ Σ_h(4HY/P + 2)/Y = O(H²/P + H/Y) ≤ O(H²/Y).
  - This also holds in §4, where Y = b^(ℓ−M) need not be B³.
- *l ≠ 0, one difference.* |S(v)|² = E_(X,t) e(Δ_t) with linear coefficient 6lvt/P. Hence |S(v)|² ≤ Pr_t(P | 6lvt) =
  gcd(6lv, P)/P.
  - gcd(6lv, P) ≤ 6 gcd(l,P)gcd(v,P), and √x ≤ x for x ≥ 1.
  - Σ_(t≤X) gcd(t, P) ≤ Σ_(d|P) X = Xτ(P).
  - Total ≤ √6(2H+1)(2Hτ(P))(2τ(P))/√P = O(H²τ(P)²/√P).
- *Exponents.* H²/Y = B²b^(m/4)/B³ = b^(−3m/4). H²τ²/√P ≤ b^(2m+m/4−5m/2)τ² = τ²b^(−m/4). In §4:
  H²/Y = b^(3M−ℓ+j/4) ≤ b^(−8j+j/4) (ℓ − 3M ≥ 8j), and H²τ²/√P ≤ τ²b^(4j+j/4−5j) = τ²b^(−3j/4) (r ≥ 5M = 10j), as
  line 238 says.
- *Energy to TV (line 158).* Fejér smoothing of degree H in both coordinates and Parseval give TV(smoothed, uniform)
  ≤ ½(Σ|μ̂|²)^(1/2), and Cauchy in w gives the same for E_w.
  - For a union U of B×B cells, μ(U) ≤ ν(U^ρ) + Pr(|noise| > ρ) ≤ λ(U) + 4Bρ + TV + O(1/(Hρ)). The neighbourhood of the
    2B grid lines has measure ≤ 4Bρ. The complement gives the lower bound.
  - 4Bρ = 4b^(−m/16) and 1/(Hρ) = b^(−m/16), so the total is b^(−m/16+o(m)).
  - τ(P) ≤ 1 + r log₂ b with r ≤ 5m + 5 (in §4, r ≤ L) gives log τ/(m log b) → 0 uniformly.
- *Line 144.* w + By (w < P, y < Y) has density exactly 1/P on [BY, P), so its TV from uniform is ≤ BY/P = B⁴/P. Also
  a = w mod B is uniform (B | P), and the TV of (w, C) against (w, uniform) is E_w TV(conditional), which does not grow
  under w ↦ a.

**(c) Verdict:** expansion, diagonal, l = 0, single differencing, exponents (both parameter sets), TV conversion: each
correct as written [P].

**(d) Test [V] (T1, exact over all w, y, modes; sanity check, the constants are tiny).** I compared the exact energy E_w Σ|μ̂_w|²
with (i) the intermediate bound (diagonal + l = 0 count + Σ weight·√(gcd(6lv,P)/P)) and (ii) H²/Y + H²τ²/√P, for
(b, m, r) = (2,1,5), (3,1,5), (4,1,5), (5,1,5), (2,2,10), (7,1,5), (2,3,15):
- worst energy/intermediate = **0.406** (b = 2, m = 1);
- worst energy/(ii) = **0.151**.

## Item 3: §7's smoothing cost

**(a) Statement (line 464).**
- The test is lifted to a step function of (s, c, h) = (n²/N mod B, n³/N mod 1, n³/N² mod B). It is then smoothed by Fejér
  kernels of degree ⌊ME⁸⌋ (M = B², B, B in normalized coordinates).
- Claim: this "costs O(E⁻²) in the original average", where E = e^(Db) with D fixed.
- The ingredients: a tail O(E⁻⁶) beyond E⁻²/M, and a near-integer event for n²/P, n³/P or n³/N² of probability O(E⁻²).
  That event is majorized by O(E⁻²) times the Fejér kernel of degree ⌊E²/4⌋ together with §7.4's sum bound.

Called through §7 (1) by §8 (3) (lines 622–634), with D = 10, g₀ for g, t = g₀ − g. Uniformities carried: uniform in F, A,
Z (the cost is E_n|f_step − f_smooth|, independent of the tests). The class enters through characters, as in §7 (1). The
call matches: E = e^(10b) is fixed-D.

**(b) Re-derivation [P]; depth: into §7.4 (lines 505–514), re-derived in full.**
- *Tail.* Degree J = ⌊ME⁸⌋ in a normalized coordinate puts mass ≤ 1/(2(J+1)·E⁻²/M) ≤ E⁻⁶/2 beyond E⁻²/M. A
  displacement of ≤ E⁻² cells changes the step value only if B·s = n²/P, B·c = n³/P or h = n³/N² is within E⁻² of an
  integer. The indices are ⌊Bs⌋, ⌊Bc⌋, ⌊h⌋, and P = N/B. So |f_step − f_smooth| ≤ 4(3E⁻⁶/2 + 1[near]).
- *Majorant.* For |x| ≤ δ = E⁻² and J′ + 1 ≈ E²/4, K_J′(x) ≥ (J′+1)⁻¹(sin(π/4)/sin(πδ))². Hence
  1[‖x‖ ≤ δ] ≤ (π²/2)δK_J′(x), and Pr(near) ≤ (π²/2)δ(1 + 2Σ_(1≤j≤J′)|E_n e(jφ(n))|) ≤ 5E⁻² + 2.5 max_j|E_n e(jφ(n))|.
- *Denominators.*
  - jBn²/N has reduced denominator ≥ N/(jB) ≥ N e^(−O(b)).
  - jBn³/N likewise.
  - jn³/N² has denominator ≥ N²/j.
  - All are ≤ N².
- *§7.4 bound.* Two Weyl differences and Cauchy over the first shift give |S|⁴ ≤ (2/N²)Σ_(|d|,|e|<N) min(1, 1/(2N‖6αde‖)),
  since Δ_eΔ_d(αn³) = 6αde·n + const and a linear sum is ≤ min(len, 1/(2‖β‖)).
  - The zero shifts give O(1/N).
  - Grouping m = de: the multiplicity is ≤ 4τ(m) ≤ e^(O(b)) for m ≤ N² = b^(2L). The paper's prime split is
    (1 + 2log₂N)^(√b)·2^(4L) = e^(O(b)).
  - Periods of Q′ = Q/gcd(6, Q): each costs ≤ 1 + Q′log(2Q′)/N.
  - Hence |S|⁴ ≪ 1/N + e^(O(b))(1/Q′ + 1/N²)(1 + Q′log(2Q′)/N) ≤ e^(O(b))log N/N for N e^(−O(b)) ≤ Q′ ≤ N², which is
    e^(−ω(b)) since log N ≍ b log b. The quadratic case is the same with one difference.
- *Conclusion.* max_j |E_n e(jφ)| = e^(−ω(b)) ≤ E⁻², so the smoothing cost is ≤ 6E⁻⁶ + 20E⁻² + e^(−ω(b)) = O(E⁻²).
  Fejér multiplies coefficients by factors in [0, 1], so (2) and (3) survive (H10 checked the same).

**(c) Verdict:** tail, majorant, denominators, §7.4 differencing, divisor bound, period summation: each correct as written
for fixed D [P]. This is the §7 version only. For §10's own smoothing with E up to N^(10⁻⁹), H10's repair R1 (explicit
bounds) is needed and is not part of this item.

**(d) Tests [V] (T3, sanity checks).**
- (a) Weyl inequality: 450 random cubics α = A/Q with random lower terms, N = 64, 128, 256, random intervals. Worst
  |S|⁴/RHS = **0.0058**; the inequality must hold, and it does.
- (b) Fejér lower bound: the constant C in 1[‖x‖ ≤ δ] ≤ CδK_J′ came out as **4.93** at E² = 10⁶, matching π²/2.
- (c) b = 5, L = 8, g = 1, δ = 10⁻² and 10⁻³:
  - Pr(‖n²/P‖, ‖n³/P‖, ‖n³/N²‖ ≤ δ)/(2δ) ranges from 1.11 to 4.81. The 4.81 is the exact hits n ≡ 0 mod 125, which are
    the 1/Q′ term.
  - Pr/majorant is at most **0.667**, so the majorant holds.
  - At these sizes b^L is far too small to see e^(−ω(b)).

## Item 4: §4.2's use of §2 beyond its stated range

**(a) The exact place.** Line 248: "For the continuous leading words, the fixed-depth transfer in Section 2 applies through
depth c and with any fixed additional low list of size 2T. Its proof before integer conversion needs only a positive lower
bound on the free fraction."
- *The depths.* Square leading depth S₂ − L − g + v = L − g + v − e₂, cube S₃ − 2L − g = L − g − e₃ (line 196), e₂ ∈ {0, 1},
  e₃ ∈ {0, 1, 2}. So h ≈ b/5 − (G − 1000)b/log b and h/b → 1/5.
- *Stated range.* §2 states (1) and the fixed-depth transfer for H ≤ h ≤ (1/5 − ε)b (lines 44, 50). For the transfer, the
  list may be linear with b − |D| − 2h ≥ εb.
- *Needed range.* h up to L − g + v, unequal by v − e₂ + e₃ ≤ v + 2 between the words, with the list A ∪ (2T low labels),
  |A| ≤ b/20.
- *Excess.* The excess is o(b) in depth, but it is outside (1/5 − ε)b for every fixed ε.
- *Uses.* Lines 250–254 use the result: the upper bound of §4 (1), (2) and the first assertion of §4 (1). §8 uses these
  at lines 654, 668, 682, 745.

**(b) Where ε enters §2, traced [P].** In the continuous model every quantity is free of depth:
- the coordinates and the b^(±6) bounds (item 1);
- (2), with its absolute b^(O(1)) (line 69);
- the survival step;
- the sign identity.

The depth enters in only two places:
- *(i) Integer conversion, line 63.* The cost b^(h−L+O(1)) is superexponentially small against P_h only when L − h ≥ εb.
  This is the sole use of h ≤ (1/5 − ε)b.
- *(ii) The iteration, line 125.* It needs P_d ≥ exp(−O(d)), which follows from the free fraction
  b − |D| − 2d ≥ εb (item 1, iteration).

Line 69's side condition m ≤ b holds, since m ≤ h/5.

So the transfer holds in the continuous model at every depth with free fraction ≥ ε, with error O_(A,ε)(b^(−A)) uniformly
in the list. This is the paper's line 248 sentence, and it is true.

At §4's depth the free fraction is ≥ 1 − 1/20 − 2(L − g + v + 2)/b − O(T/b) ≥ 0.54 for large b. So ε = 1/2 works, with b
large in terms of 1/2 only (item 1: b^(1/160−1/300) ≥ 16).

**Integer conversion in §4 is done elsewhere and is correct [P].** At line 244 the leading cells and the low residue are
compared jointly:
- The leading word pair (depths ≈ c and a) is constant on integer intervals, since both powers are monotone. There are
  ≤ 2b^c of them.
- On each interval, the count of n in a fixed class modulo b − 1 and with fixed n mod b^(i₀) is ℓ/((b−1)b^(i₀)) + O(1),
  by CRT, since gcd(b, b−1) = 1.
- Summing the O(1) errors gives b^(c+i₀−L+O(1)) after division by the band-class mass b^(L−O(1)). With
  c + i₀ − L ≤ −g/2 + v this is exp(−(G/2 − 1000)b + O(log b)). That is below e^(−5b) for G > 2010, against independent
  denominators ≥ 10^(−b) (line 240).

**The unequal lengths (line 248, the first step) [P].**
- At the first step d = c (the square depth), m = ⌊c/5⌋ and k = ⌊m/2⌋. The cube lacks its last v′ ≤ v + 2 new positions.
- The test "first r pairs good" × "the m new square digits and m − v′ new cube digits good" is still an A × (B-grid
  function), so (2) and the survival step apply unchanged.
- The sign identity holds with 2^(2c−v′) in place of 4^d.
- Projection keeps the first k pairs. Both words are fully tested through r + k because m − k ≥ m/2 ≥ v + 2. This needs
  v ≈ 1000b/log b ≤ b/50 − O(1), that is log b ≥ 5·10⁴ asymptotically. That is a "large b" condition only, with no other
  effect.
- The projected factor is the falling-factorial ratio over the 2c − v′ tested labels. Later steps have equal depths.

**The list depends on the low digits only through independent variables.** After line 244 the low residue is independent
of X, so given the T low pairs the list A ∪ (their labels) is fixed for the continuous transfer, as §2 requires (line 250).

**(c) Verdict:** the use of §2 at depth L − g + v is outside §2's stated range. The proof of §2's transfer extends as it
stands: the only depth restriction in §2 serves integer conversion, which §4 does separately and correctly. Verdict:
correct; **repair R4** makes the statement explicit. Nothing in §8 (1) becomes unproved. H3 need not be narrowed.

> **R4 (to insert after line 50).** "In the continuous model (X uniform on the band, before integer conversion) the
> fixed-depth transfer holds for every depth h ≥ H, for any list D with b − |D| − 2h ≥ εb, and also when the two words
> have depths h and h − v′ with v′ ≤ h/20 (test the cube only through h − v′ in the first step, sign factor 2^(2h−v′)).
> The error is O_(A,ε)(b^(−A)), uniformly in D, h, v′. The restriction h ≤ (1/5 − ε)b serves only the integer conversion
> of line 63."

**(d) Test.** None: the claim is about the continuous model at depths ≈ b/5, which is not reachable at small b. The exact
falling-factorial and telescoping identities used at lines 250–254 were checked by H8 [V there].

## Item 5: §6's equidistribution step

**(a) Statement (lines 384–386).** In (2), replace (s, a, d) = (w²/P mod K, w mod K, 2w/P) by independent uniforms on
[0, K) × ℤ/K × [0, 2), and drop y²/P, at cost exp(−ω(b)). Parameters: N = b^L, B = b^g, P = N/B, K = B², J = P/K = b^(L−3g),
Y = ⌊Be^(−4Db)⌋.

Called through §6 (1) by §8 line 660 (D = 10, G ≥ 3000). Uniformities carried: in f (any step function, |f| ≤ 3), in z, z′,
and in a ("uniformly in a"). The class enters §6 (1) through characters (line 358). The call matches.

**(b) Re-derivation [P].**
- *Argument.* With n = w + y + Pz and K | P (needs L ≥ 3g), n²/P ≡ s + 2az + (d + 2z)y + y²/P mod K. Pz² ≡ 0 and
  2(w+y)z ≡ 2az + 2yz.
- *Bullet 1.* With w = a + Kj and j uniform mod J: s/K = j²/J + 2aj/P + a²/(PK) and d = 2(j + a/K)/J. A d-interval is a
  j-interval, so a rectangle in (s/K, d) is "j in an interval and s/K in an arc".
  - Let g(j) = 1_I(j)e(θj), θ = 2la/P. Its coefficients ĝ(t) = J⁻¹Σ_(j∈I)e((θ − t/J)j) satisfy
    Σ_t|ĝ(t)| ≤ J⁻¹Σ_t min(|I|, 1/(2‖θ − t/J‖)) = O(log 2J).
  - The complete sums satisfy |E_j e((lj² + tj)/J)|² ≤ Pr_h(J | 2lh) = gcd(2l, J)/J.
  - So J⁻¹|Σ_(j∈I) e(ls/K)| ≤ O(log(2J)√(gcd(2l,J)/J)), as stated.
- *Bullet 2.* Take an arc of s/K enlarged by δ = J^(−1/16) and Fejér of degree ⌊J^(1/8)⌋.
  - For x in the arc, the smoothed indicator is ≥ 1 − tail, and the tail is ≤ 1/(2(J^(1/8)+1)δ) = O(J^(−1/16)).
  - The coefficients are ≤ 1. For |l| ≤ J^(1/8), gcd(2l, J) ≤ 2J^(1/8), so the nonzero terms sum to
    O(J^(1/8)log J·J^(−7/16)). The l = 0 term is |arc| + 2δ.
  - The d-interval count error is O(1/J). The complement gives the lower bound.
  - Every rectangle therefore has absolute error O(J^(−1/16)log J), uniformly in a.
- *Bullet 3.* Cells have width ≤ J^(−1/100) in s and in d. There are ≤ (KJ^(1/100) + 1)(2J^(1/100) + 1) rectangles.
  - TV of the cell index from uniform, given a, is ≤ K·J^(1/50−1/16+o(1)) = e^(−ω(b)). Here log K = 2g log b = O(b) and
    log J = (L − 3g)log b ≍ b log b.
  - Couple maximally. The uniform (s*, d*) does not depend on a, and a is uniform (K | P), so (a, s*, d*) are independent
    uniforms, independent of y, z, z′.
  - On coupled cells each of the four arguments moves by ≤ (1 + Y)J^(−1/100) + Y²/P = e^(−ω(b)). Y ≤ B = e^(O(b)) and
    Y²/P ≤ b^(3g−L).
  - The floor changes only if s* + (…) is that close to ℤ, which has probability e^(−ω(b)) because s* is uniform. The
    integrand of (2) is ≤ 81.

**(c) Verdict:** bullets 1, 2, 3 and the argument identity: each correct as written [P]. H8 had checked the order of
magnitude; the constants are now checked.

**(d) Tests [V] (T4, sanity checks).** J = 3⁷, 2¹¹, 5⁵, 7⁴:
- Complete sums (l ≤ 40, 300 random t each): worst |E e((lj²+tj)/J)|²/(gcd(2l,J)/J) = **1.0000**. The bound is attained.
- Interval sums (1500 random l, a, I each, θ = 2la/(p²J)): worst actual/explicit bound = **0.206**, and worst
  actual/(log(2J)√(gcd(2l,J)/J)) = **0.219**.

## What of §§2–7 is now re-derived, and by how many readers

| part | re-derived by | readers |
|---|---|---|
| §1 band table and class rule | H8, H10 (by hand, by computation) | 2 (the table's coordinates in §2 also re-derived here) |
| §2 coordinates, mixing (2), survival, sign identity, iteration | H27; sign identity and bookkeeping also H8 | 1 for (2); 2 for the sign/bookkeeping |
| §2 fixed initial segment | H8 | 1 |
| §3 offset energy, TV conversion | H27 | 1 |
| §3 surviving lists, collisions, root count | H8 | 1 |
| §4 grid estimate (4), §4.1 transfer | H8 (offset reuse at line 238 also H27) | 1 (2 for line 238's exponents) |
| §4.2 integer conversion, continuous transfer at depth c, unequal lengths, combination | H27; partly H8 | 1–2 |
| §5 (all) | H8 (and its modified form (2a)) | 1 |
| §6 major residues, Cauchy steps, minor arcs, class sizes | H8 | 1 |
| §6 equidistribution bullets | H27 (H8 magnitudes only) | 1 |
| §7 §§2–8 | H8 (§7's own parameters), H10 (transplanted to §10's) | 2 |
| §7 smoothing (line 464) and §7.4 | H27, H8 (§7.4), H10 (§7.4 as item W) | 2 (smoothing), 3 (§7.4) |

**Remains read-only or unread:**
- §9 (not called by §8 or §10);
- §§11–16 (not called by H3's statements);
- §17 beyond the quotation of (2) and the use of (2e) at line 1599 (H10 read only those);
- the Lean development (for b = 2^k only, audited elsewhere: `Z3/AUDIT-LEAN.md`);
- the companion `Conjecture_3_Extensions.md` (not needed here).

Standard tools used without re-proof:
- the Fejér kernel bounds;
- Kusmin–Landau;
- Plancherel and Parseval;
- the divisor bound τ(m) ≤ exp(O(log m/log log m));
- Σ_(m≤M) min(X, 1/‖βm‖) ≪ (M/q + 1)(X + q log q).

## Standing of H3 after this reading

H3 consists of four statements of the outside paper: §8 (1), §8 (3a), §10 (2e) and §10 (3e). For prime powers they rest on a
written proof, which is not checked in Lean; the authors' Lean development covers bases 2^k only. Each statement has now
had one line-by-line reading by an agent of this program, and so has each estimate from §§2–7 on which these sections
depend. In particular, the five estimates the first two readings had only read are now re-derived. One of them is §4's use
of §2's transfer at depths just beyond §2's stated range. It holds because the range restriction serves only an integer
conversion that §4 performs separately. No error or gap was found, and the repairs are of exposition only. All of this is
one reader per item; parts of §§2–7 had two or three. No reader has looked at §§9 or 11–16, or at §17 beyond the quoted
statement. Small-base computations agree with every tested inequality but cannot reach the asymptotic regime. H3 is
therefore a carefully read written proof, not a verified one.

## Housekeeping

- *ivory.* Three light commands (file reads, load 0.16–2.37 at the moments read). No computation on ivory: numpy is
  absent, and every test ran on the M4.
- *M4.* The niced-process count was 4 and then 3 before the runs; one process at a time; T1 took 10.8 s, T2 5.8 s, T3 6.2 s,
  T4 0.3 s. At the end no `called` process was running; only `called` and `called.c` remain in `~/claude/exq-h27/`.
- *Nothing written* under /tmp or into the clone. No subagents.
- *Rules not followed.* The ivory `ps` at the end lists other sessions' processes of the same user; none is mine.
  Otherwise, none.
