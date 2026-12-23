# H10: line-by-line reading of the outside paper's Section 10 and what it calls

Written 2026-12-23 14:55 UTC by an agent of this program (assignment H10 of brief 2 of line EX (not published)), alone. Paper = the
read-only clone, a local clone of `github.com/zeolite311/Nice3-proof`, `paper/Conjecture_3.md` (commit 389b0ab), cited as "line n".
Labels: **proved here**, **verified by computation**, **read**, **a source's claim (unchecked)**, **my judgement**.

## Verdict

1. Our quotations of §10 (2e) and §10 (3e) in `EX/CONDITIONAL.md` (H3) match the paper's text, hypotheses and
   uniformities included; (3e) as we quote it (fixed D, ends V_w) is a special case of the paper's (3e) and equals
   §17 (2). **read; checked here.**
2. Every numbered step of §10 is **correct** or **correct with a repair**; no gap and no error found. The only repair
   of substance: in the smoothing step (§10 §1, line 864) the paper says the boundary exponential sums are
   exp(−ω(b)) "by section 4 of Section 7"; that is not enough when E is as large as N^(10⁻⁹) (allowed in (1t), (3e),
   and used by §17's shells). The explicit bounds that Section 7 §4's method gives do suffice (repair R1 below).
3. The two estimates (1) (untwisted) and (1t) (twisted) and the passage to (2e), (3e) were re-derived here step by step
   from the paper's sketch; the sketch is terse (it says "as in Section 7" for the vertical-mode and centered-case
   arguments), and the re-derivations below supply the omitted details. **my judgement** that the argument is complete
   once these are written in.

## 1. The two statements: paper versus our quotation

**(2e), paper, lines 1009–1013 (read):** "Write V for the two ordered g-digit ends and Φ for a bounded test of modulus
at most one. For any w in the same range [.01L ≤ w ≤ .03L] and test 0≤Ψ≤1 of D and the two w-digit ends W, the
untwisted estimate gives E[1_X Ψ(D,W)] = E[1_X Ψ(D,W\*)] + exp(−ω(b)) in absolute error. Here W\* comprises
independent uniform digits. This follows by taking the accuracy parameter in Section 10 to be exp(Kb) for each fixed
K≥1. Its guards may depend on K." The probability space: uniform root on the legal band with any class restriction
(lines 1021, 1464).

**(2e), ours (`CONDITIONAL.md` line 72–73):** "for w ∈ [.01L, .03L] and any test 0 ≤ Ψ ≤ 1 of (D, the two w-digit ends W):
E[1_X Ψ(D, W)] = E[1_X Ψ(D, W\*)] + e^(−ω(b)), W\* independent uniform digits; valid on A_b."
**Agreement: yes.** Points checked: (a) W\* is independent of n, D = D(n) is the actual alphabet (the paper's ΠF averages
only the two ends and keeps every exterior digit, so D is unchanged) — this is how step 6 of CONDITIONAL uses it;
(b) the error is uniform over all Ψ with 0 ≤ Ψ ≤ 1 and over w in the range (the proof's bound does not depend on Ψ
or w: §3 item P below); (c) "on A_b" holds (passage paragraph, line 1021; §3 item P). **proved here** (§3).

**(3e), paper, lines 1015–1019 (read):** "use Section 10 with exp(b)≤E≤N^ε [ε = 10⁻⁹] ... For any κ modulo A write
H(κ)=min_{q≥1} max(q,|qκ|_A) ... Then |E[1_X Φ(D,V) e(κM/A)]| ≤ b^O(1) 4^b / E if H(κ)>E^50000." Here V = the two
ordered g-digit ends, .01L ≤ g ≤ .03L, B = b^g, A = N/B², M = floor(n³/(NB)) mod A, Φ complex with |Φ| ≤ 1.

**(3e), ours (`CONDITIONAL.md` line 74–75):** "|E[1_(X_D) Φ(V_w) e(κM_w/A)]| ≤ b^(O(1))4^b E⁻¹ if e^b ≤ E ≤ N^(10⁻⁹),
H(κ) > E^50000, any complex Φ with |Φ| ≤ 1." **Agreement: yes, as a special case:** take the paper's test
Φ′(D′, V) = 1[D′ = D]·Φ(V) (modulus ≤ 1) and g := w; then 1_X Φ′(D, V) = 1_(X_D) Φ(V_w), and A, M agree with §17's
A = b^(L−2w), M_w (line 1493). §17 (2) (lines 1509–1514) states exactly our form. The constant in b^(O(1)) and the
threshold in b are uniform in E ∈ [e^b, N^ε], κ, Φ, D and w ∈ [.01L, .03L] (§3 item P). **proved here.** Our range
w ∈ [g, w₁] of §17 (g = ⌈.01L⌉, w₁ = ⌊.02L⌋) lies inside the paper's range. **read, arithmetic.**

## 2. Notation of §10 (read, lines 811–822)

N = b^L, B = b^g (.01L ≤ g ≤ .03L), e^b ≤ E ≤ N^(10⁻⁹), E^(10⁶) ≤ min(B, N/B⁶), T = b^t with t = ⌈8000 log E/log b⌉
(so E^8000 ≤ T ≤ E^8001), P = N/T, Y = ⌊T E^(−1800)⌋; n = x + Pz uniform on [0, N), 0 ≤ x < P, 0 ≤ z < T;
S = ⌊n²/P⌋ mod T², C = ⌊n³/P⌋ mod BT, H = ⌊Bn³/N²⌋ mod BT. In digit terms (**verified by computation**, check 2):
S = square digits L−t … L+t−1; C = cube digits L−t … L+g−1 (t exterior + the low g-digit middle end);
H = cube digits 2L−g … 2L+t−1 (the high g-digit middle end + t exterior). ΠF averages ⌊C/T⌋ and H mod B (the two ends)
uniformly, keeping S, C mod T, ⌊H/B⌋. Scale facts (**proved here**, arithmetic): T² | B (2t ≤ g since t ≤ 8001·10⁻⁹L + 1)
and B⁸ | N (8g ≤ .24L); BE² < N; (BT)²E^60 ≪ N; the condition E^(10⁶) ≤ min(B, N/B⁶) is automatic from
E ≤ N^(10⁻⁹), B ≥ N^(.01), N/B⁶ ≥ N^(.82) (line 1019 says "for sufficiently large b"; it in fact always holds).

## 3. Step-by-step reading

**Statement (1), line 826 (the untwisted comparison).** |E_n A(x)Z(n)(F − ΠF)(S,C,H)| ≤ E⁻¹ for |A|, |Z|, |F| ≤ 1,
Z constant between b^(O(1))N/T cuts. Proved by §§1, 3, 4, 5 below. **Verdict: correct with repair R1.**

**Statement (1t), line 845 (the twisted comparison).** Proved by §§1, 2, 3 (linear modes with the twist).
**Verdict: correct with repair R1.**

**§1, coordinates, centering, smoothing (lines 851–864).** Re-derived (**proved here**):
- s = n²/N mod T, c = n³/N mod B, h = n³/N² mod T give ⌊Ts⌋ = S, ⌊Tc⌋ = C, ⌊Bh⌋ = H (also checked exactly, check 2).
- F − ΠF = (I − Π_C)F + (I − Π_H)Π_C F, each piece bounded by 2.
- Low centering: the step function c ↦ F̃(⌊Tc⌋) with Σ_m F̃(i + Tm) = 0 for each i mod T has Fourier coefficient
  (period B) proportional to Σ_C F̃(C)e(−kC/(BT)), which vanishes when B | k. Since BT is a power of p,
  B ∤ k ⇔ BT/gcd(k, BT) > T, as the paper says (check 5 confirms the vanishing exactly). Fejér smoothing multiplies
  coefficients by factors in [0, 1], so the property survives.
- High centering, (2): for each fixed (s, c), ∫_m^(m+1) f dh = 0 for every integer m, hence
  f_l = T⁻¹Σ_m∫_m^(m+1) f(h)(e(−lh/T) − e(−lm/T))dh and, by Minkowski/Cauchy over (s, c),
  Σ_(a,k)|f_(a,k,l)|² ≤ (2πl/T)²·4 = 16π²l²/T² (check 6: max ratio 0.023 of this bound).
- Fourier ranges |a| ≤ T²E⁸, |k|, |l| ≤ BTE⁸ (Fejér degree = (number of cells)·E⁸ in each normalised coordinate), and
  Σ|f|² ≤ 4 (Parseval, |f| ≤ 2).
- Smoothing cost: the Fejér kernel of degree J has mass ≤ 1/(2(J+1)δ) outside distance δ, = O(E⁻⁶) at δ = E⁻²/M;
  otherwise the point is within E⁻² (in cell units) of a step boundary, i.e. one of n²/P, n³/P, Bn³/N² is within E⁻²
  of an integer. Majorising that indicator by O(E⁻²)·(Fejér kernel of degree ≈ E²/4) costs
  O(E⁻²) + O(max_(1≤j≤E²)|E_n e(jφ(n))|). Denominators (re-derived): j/P has reduced denominator in [N/(TE²), N];
  for n³/P likewise; jB/N² has denominator ≥ N²/(BE²) ≥ N, ≤ N².
  **Repair R1.** The paper then says "section 4 of Section 7 gives exp(−ω(b))". For E = e^(O(b)) that is true, but for
  E up to N^(10⁻⁹) one needs |E_n e(jφ)| ≪ E⁻² explicitly. Section 7 §4's method (re-derived below, item W) gives
  |S|² ≪ (TE²/N)·log N for the quadratic sum and |S|⁴ ≪ e^(O(b))(TE²/N + (log N)/N) for the cubic sums, so
  max|S| ≤ e^(O(b))E^2001 N^(−1/4) ≤ N^(−1/4 + 3·10⁻⁶) ≪ E⁻² throughout the range (check 7, last line). With this the
  smoothing cost is O(E⁻²) in the whole range, as the paper uses.
- Translation (line 866): replace x by w + y, w < P, y < Y uniform (TV cost O(Y/P)); freeze Z(w + y + Pz) to Z(w + Pz):
  differs only if one of b^(O(1))N/T cuts lies in a window of length Y, probability b^(O(1))Y/T = b^(O(1))E^(−1800).
  Two Cauchy–Schwarz steps (in y, removing A; in (z, z′), removing Z) and Jensen in w give the box average
  E f(n) f̄(n+v) f̄(n+Pu) f(n+Pu+v), n = w + y + Pz; shifting the start back by y costs O(Y/P); the pair (z, z′ = z+u)
  gives the weight (1/T)Σ_(|u|<T)∫_(I_u), I_u = [0,1) ∩ [−u/T, 1 − u/T); v has the triangular weights (Y − |v|)/Y².
- Horizontal pair (line 873): (n+v)²/N = s + 2ξv + v²/N, (n+v)³/N = c + 3v·(n²/N) + 3v²ξ + v³/N,
  (n+v)³/N² = h + 3ξ²v + O(Y²/N); 3v·(n²/N) mod B needs n²/N mod B, hence the extended period B for s. Periods of
  G_(v,ξ) in (s, c, h): B, B, T (T | B, v integral). Errors O(Y³/N) × Bernstein bound O(BTE⁸) on derivatives: negligible.
- Vertical map (3) (line 877): re-derived with P = N/T: (n+Pu)² /N = n²/N + 2nu/T + Nu²/T²; (n+Pu)³/N =
  n³/N + 3n²u/T + 3nNu²/T² + N²u³/T³; (n+Pu)³/N² = n³/N² + 3(n²/N)u/T + 3nu²/T² + Nu³/T³. Reducing mod B, B, T with
  r = n mod BT, using BT² | N, T² | B, T⁴ | N, gives exactly (3); in particular changing s by B changes 3su/T by
  3uB/T ≡ 0 mod T because T² | B. **verified by computation** (check 1: exact rational arithmetic, b = 2, 3, 4, 3000
  random (n, u) each, no failure). **Verdict §1: correct with repair R1.**

**§2, the twist (lines 891–903).** Re-derived (**proved here**): writing Tn³/N = BT·K₀ + C + φ, 0 ≤ φ < 1,
gives M = K₀ mod A and e(κM/A) = e(κn³/(NBA))·e(−κC/(ABT))·e(−κφ/(ABT)), the last factor 1 + O(1/(BT)) for |κ| ≤ A/2
(check 2: phase error ≤ 0.491/(BT) observed, bound 1/(2BT)). e(−κC/(ABT)) is a function of C and is absorbed into F.
The mixed difference (n+a+c)³ − (n+a)³ − (n+c)³ + n³ = 6nac + 3ac(a+c) (check 3) with a = v, c = Pu gives the linear
frequency θ = 6κuv/(ABT) and a phase constant in n (harmless: the twisted case is closed by bounding every character
sum in absolute value for each (u, v), see §3). Weight of u = 0 or v = 0: 1/T + 1/Y ≤ 2E^(−6200).
**Verdict: correct as written.**

**§3, simultaneous character estimate (lines 907–935).** Re-derived (**proved here**):
- ξ-smoothing: as a function of ξ (others fixed) the four-corner integrand has derivative
  O(E⁸(TY + TY² + BY)) by Bernstein (∂_s f ≪ TE⁸, ∂_c f ≪ TE⁸, ∂_h f ≪ BE⁸), and TY² ≤ T³E^(−3600) ≤ BTE^(−3600),
  BY ≤ BTE^(−1800), so the Lipschitz constant is ≪ BTE⁸ as stated; extension to period 4 by linear interpolation
  adds slope ≤ 32/3; Fejér of degree K = ⌊BTE^60⌋ has first absolute moment O(log K/K); error O(E^(−50)).
- Support: j mod BT; |a| ≪ BTYE⁸ + B²E⁸ ≪ B²E⁸ (the vertical shear e(3lsu/T²) contributes 3luB/T², |u| < T;
  TY ≤ T² ≤ B); |k|, |l| ≪ BTE⁸; |m| ≤ K. Count B⁶T⁴E^84 (check 7), ℓ¹ cost ≤ 16·B³T²E^42 by Cauchy–Schwarz and
  Parseval (the smoothed product is bounded by 16).
- Cubic coefficient α = (kD + l)/(N²T), D = NT/B. If l ≠ 0, multiplying α by NB = N²T/D gives k + l/D, so the reduced
  denominator q of α is ≥ D/gcd(l, D) ≥ N/(B²E⁸); if l = 0 ≠ k, q = NB/gcd(k, NB) ≥ N/(TE⁸); q ≤ N²T; α ≠ 0 since
  |kD + l| < N²T unless k = l = 0.
- **Item W (the Weyl bound of Section 7 §4, re-derived).** For S = N⁻¹Σ_(n∈I) e(P(n)), I ⊆ [0, N), cubic P with
  leading coefficient exactly a/q reduced: two Weyl differencings and Cauchy over the first shift give
  |S|⁴ ≤ 2N⁻²Σ_(|d|,|e|<N) min(1, 1/(2N‖6αde‖)); d = 0 or e = 0 give O(1/N); grouping m = de (multiplicity ≤ 2τ(|m|),
  τ(m) ≤ e^(O(b)) for m ≤ N² since log N²/log log N² = O(b)) and the standard bound Σ_(m≤M) min(X, 1/‖βm‖) ≪
  (M/Q′ + 1)(X + Q′ log Q′) with Q′ = q/gcd(6, q) give |S|⁴ ≪ e^(O(b))(1/Q′ + (log Q′)/N + Q′(log Q′)/N³). With
  q ≥ N/(B²E⁸) and q ≤ N²T: |S|⁴ ≪ e^(O(b))B²TE⁸/N, the paper's display. Quadratic case (one differencing):
  |S|² ≪ 1/Q′ + (log Q′)/N + Q′(log Q′)/N², Q′ ≤ NB, giving ≪ BE⁸(log N)/N.
- Totals: cubic e^(O(b))B^(7/2)T^(9/4)E^44 N^(−1/4) ≤ N^(−.14) (exponent −.14498195375, check 7, using B ≤ N^(.03),
  T ≤ E^8001, E ≤ N^(10⁻⁹), e^(O(b)) = N^(o(1))); quadratic-only O(B²TE^34)·(BE⁸ log N/N)^(1/2), negligible.
- Linear modes with the twist (lines 939–944): for 0 < 6|uv| ≤ 6T² < E^50000, H(κ) > E^50000 forces
  |6κuv|_A > E^50000; ‖θ + j/(BT)‖ = dist(6κuv, Aℤ)/(ABT) > E^50000/(ABT); |m|/(4N) ≤ BTE^60/(4N) ≤
  E^50000/(2ABT) because A = N/B² and T²E^60 ≤ 2E^50000. Each normalised interval sum ≪ 2ABT/(NE^50000) =
  2T/(BE^50000); ℓ¹ cost O(√(BT·K)) = O(BTE^30); total O(T²E^(−49970)) ≤ E^(−33968). (Exponents: check 7.)
- Untwisted linear terms (line 950): for j ≠ 0, ‖j/(BT) + m/(4N)‖ ≥ 1/(BT) − K/(4N) ≫ 1/(BT); for j = 0 the Riemann
  error per term is O((1 + |m|)/N); both negligible after the ℓ¹ cost. This proves that the box average over n equals
  the independent-variable integral (4) up to O(E^(−50)).
- Hence for the twisted case the whole fourth moment is O(E^(−50)) (every character sum is small in absolute value for
  each (u, v) with uv ≠ 0); fourth root, plus smoothing O(E⁻²), O(1/(BT)) and translation b^(O(1))E^(−1800): total
  O(E⁻²) ≤ E⁻¹ for large b, uniformly in E, κ, U, Z, F. **Verdict §3: correct (with R1 for the smoothing it inherits).**

**§4, removing the vertical modes (lines 954–974).** Re-derived (**proved here**):
- Integrating r in the translated factor turns the character of index (a₀, k₀, l₀) into m_u·(the character of index
  (a₀ + 3l₀uB/T², k₀, l₀)); this is injective in the index, so orthogonality in (s, c, h) persists; the partner index
  in the unshifted factor must be a₁ = a₀ + 3l₀uB/T².
- q = BT/gcd(3k₀, BT). |m_u|² = E_h E_r e(α(2rh + h²) + βh) ≤ Pr_(h mod BT)(BT | 6k₀uh) = gcd(2u, q)/q ≤ 2gcd(u, q)/q.
  Average over |u| < T: ≤ 2τ(q)/q + O(1/T) (τ(q) ≤ τ(BT) = O(b log b), since BT is a prime power: the paper's
  "exp(o(b))" is true and weaker than needed).
- Translating r by q (BT | 3k₀q) shows m_u = 0 unless βq ∈ ℤ, i.e. BT | u(2a₀q + 3l₀q(B/T²)u). With d as in the
  paper, the reduced congruence u(A″ + L″u) ≡ 0 mod d = p^e has gcd(A″, L″, p) = 1 when d > 1; its solutions are
  u ≡ 0 or u ≡ −A″/L″ modulo p^⌈e/2⌉ (two classes; one if L″ is not a unit), so #{|u| < T} ≤ 2(2T/√d + 1).
  **verified by computation** (check 4: all three facts for BT = 27, 64, 125, 64 with p = 3, 2, 5, 2 (b = 4), random
  modes, 1680 values of u in all, no failure).
- Discarded modes (q > R² or d > R⁴, R the least power of p ≥ E^32, R ≤ E^33): Cauchy–Schwarz in (u, ξ, s, c, h) with
  the unshifted factor (L² norm ≤ 4) and orthogonality give cost ≤ 4·(16·max_j(1/T)Σ_u|m_u(j)|²)^(1/2) ≪
  b^(O(1))E^(−32): smaller than the paper's O(E^(−16)).
- Survivors satisfy q | R², d | R⁴ (all are powers of p), hence BT | 3k₀R², BT | 2a₀R⁶, T³ | 3l₀R⁶. For l₀ ≠ 0,
  |l₀| ≥ T³/(3R⁶) and the partner condition gives |u| ≪ YE⁸R⁶ (support |a₀|, |a₁| ≪ BTYE⁸); removing these u from
  the whole average costs ≤ 16·O(YE⁸R⁶/T) ≤ E^(−1594) (check 7); for the remaining u the l₀ ≠ 0 survivors have no
  partner. With l₀ = 0, m_u has period dividing R⁶ in u; #k₀ ≤ 1 + 12R²E⁸ ≤ E^75. **Verdict: correct as written**
  (the paper's sketch omits the Cauchy–Schwarz details; supplied here).

**§5, the two centered cases (lines 978–1005).** Re-derived (**proved here**):
- For l₀ = 0 the index relations (B/T)(a − a′) = a₀ + 3k′v, k = k′ + k₀, l = l′ and the phase (7) follow from expanding
  f(s, c, h)·conj f(s + 2ξv, c + 3vs + 3v²ξ, h + 3ξ²v).
- Small v: |v| < TE^(−1811) has weight ≤ 2E^(−11).
- Low centering: for fixed (k₀, k′, l), the L² norm over (retained v, lattice a₀, ξ ∈ [0, 1]) of the inner sum is
  bounded using (i) ∫_0^1|Σ_(a′) c_(a′)e(−2a′vξ/T)|² ≤ (1 + T/(2|v|))Σ|c_(a′)|² ≤ E^1811 Σ|c|²; (ii) for fixed (a, a′),
  the v with a₀ = (B/T)(a − a′) − 3k′v in the lattice BT | 2a₀R⁶ form one class modulo BT/gcd(6R⁶k′, BT) ≥
  (BT/gcd(k′, BT))/(6R⁶) > T/(6R⁶) (low centering of the coefficient at k′), weight O(R⁶/T + 1/Y). Product
  O((E^2009 + E^3611)/T) ≤ E^(−4389) (check 7) times W²_(k′+k₀,l)W²_(k′,l); triangle inequality over (k′, l) with
  Σ W_(k′+k₀,l)W_(k′,l) ≤ 4, sum over ≤ E^75 values of k₀, and Cauchy–Schwarz in (6) with |m_u| ≤ 1 and the interval
  shift (factor 2): negligible.
- High centering: for fixed (k₀, k′, l, v), a₀ in the lattice has spacing ≥ BT/(2R⁶), so a = a′ + (T/B)(a₀ + 3k′v) has
  spacing ≥ T²/(2R⁶) and, with |a| ≤ T²E⁸, ≤ 1 + 4R⁶E⁸ ≤ E^207 partners (Schur test gives E^207 W W); summing over
  k′, l (≤ 4) and k₀ (≤ E^75): ≤ 4E^282 per expansion, 16E^564 for the product. Removing |l| < E^4000 costs squared
  mass O(E^12000/T²) ≤ O(E^(−4000)) by (2), hence O(E^(564−2000)) in the product. For the rest, the ξ-phase is
  αξ² + (β + 6l′vu/T²)ξ + const, α = 3(l′ − l)v/T (re-derived); |α| ≥ E^1200 gives O(E^(−600)) (second-derivative
  test); else |β + 6l′vu/T²| ≥ E^1210 gives O(E^(−1210)) (first-derivative test, linear derivative, |2αξ| ≤ 2E^1200),
  and the other u have normalised count ≤ 1/T + E^1210T/(3|l′v|) ≤ E^(−979) (|l′| ≥ E^4000, |v| ≥ TE^(−1811)).
  Net O(E^(−36)) after the 16E^564 cost.
- Conclusion: fourth moment O(E^(−11)); first moment O(E^(−11/4)) + O(E⁻²) + b^(O(1))E^(−1800) ≤ E⁻¹/2 per centered
  case for large b. **Verdict: correct as written** (sketch; details supplied).

**Item P, the passage to (2e) and (3e) (line 1021).** Re-derived (**proved here**):
- Every exterior digit lies in exactly one of: the low block (square and cube positions < L − t: a function of
  n mod P = x), the guards (S, C mod T, ⌊H/B⌋), the high block (square positions ≥ L + t, cube positions ≥ 2L + t:
  functions of ⌊n²/b^(L+t)⌋ and ⌊n³/b^(2L+t)⌋, each taking ≤ N/T + 1 values on [0, N), so ≤ 2N/T + 2 cuts; on I_b the
  digit lengths are constant). Splitting by the unordered low set and high set (≤ 2^b·2^b = 4^b pairs) writes
  1_X·Ψ(D, W) exactly as Σ A_(lo)(x)·Z_(hi)(n)·F(S, C, H), with F = 1[guards distinct and disjoint from both sets]·
  Ψ(D, W), D = [b] minus all exterior labels (a function of the fixed sets and the guards), W = (⌊C/T⌋, H mod B).
  Since D does not involve the ends, ΠF = 1[…]·E_(W\*)Ψ(D, W\*), so Σ A Z ΠF = E_(W\*)[1_X Ψ(D, W\*)] pointwise.
- A_b: 1_(A_b) = 1_(I_b)·Σ_(classes r) (b−1)⁻¹Σ_a e(a(n − r)/(b−1)); each character e(an/(b−1)) =
  e(ax/(b−1))·e(aPz/(b−1)) separates into an x-factor (absorbed in A) and a z-factor (absorbed in Z, adding ≤ T cuts,
  T ≤ N/T); the coefficient absolute sum is ≤ #classes ≤ b − 1 (the paper says "one" for a single class; for the
  union defining A_b it is ≤ b − 1: harmless, b^(O(1))). Pr(A_b) ≥ (width of I_b)/(N(b−1)) − 1/N ≥ b^(−3) (band width
  ≥ b^(L−1)·(b^(1/3) − 1) from the table of §1, and at least one class: §1, line 40, re-checked: 0 for b even, (b−1)/2 − 1
  for b ≡ 1 mod 4).
- (2e): apply (1) with g := w and E := e^(Kb) for each fixed K (all scale conditions hold for b ≥ b₀(K), uniformly in
  w ∈ [.01L, .03L]): error ≤ b^(O(1))·4^b·e^(−Kb) after normalising by Pr(A_b), for every K: exp(−ω(b)), uniformly in Ψ.
- (3e): apply (1t) to each separated test, same counting: ≤ b^(O(1))4^b/E. Uniform in E ∈ [e^b, N^ε] (t is chosen
  from E; t ≤ g/2 throughout), κ, Φ, and the guard choice (the guards are only a partition of the exterior; the tested
  event and M do not depend on t). **Verdict: correct with a cosmetic repair** (coefficient sum b − 1, not one).

## 4. Repairs (all minor)

- **R1 (§1, line 864; inherited by (1t), (3e)).** Replace "Section 7 §4 gives exp(−ω(b))" by the explicit bounds
  |E_n e(jn²/P)| ≪ (TE²/N)^(1/2)(log N)^(1/2) and |E_n e(jn³/P)|, |E_n e(jBn³/N²)| ≪ e^(O(b))(TE²/N)^(1/4) for
  1 ≤ j ≤ E², which are ≪ E⁻² for all e^b ≤ E ≤ N^(10⁻⁹) (item W). Needed because §17's shells use (3e) with E up to
  N^ε. For (2e) alone (E = e^(Kb)) the paper's wording is already correct.
- **R2 (line 1021).** Class-character coefficient sum for A_b is ≤ b − 1, not one; absorbed in b^(O(1)).
- **Not repairs, but weaker than true:** discarded vertical modes cost b^(O(1))E^(−32) (paper O(E^(−16)));
  τ(BT) = O(b log b) (paper exp(o(b))); E^(10⁶) ≤ min(B, N/B⁶) holds for every b, not only large b.

## 5. How deep the calls were followed; what remains unread

- §10 calls Section 7 (§§2–8: centering, Fejér smoothing, four corners, the exponential-sum estimate of §4, the
  vertical-mode lemma (5), low and high centering) and Section 1 (legal interval, class rule, conventions). I read all
  of Section 7 and re-derived each piece §10 uses, in the §10 parameters (T for the guards, B for the ends, z < T);
  I did not separately referee Section 7's own statement (1) with its parameters, only its arguments as transplanted.
  Section 1: read lines 1–40; the class rule re-checked by hand; the band widths read from its table (not re-derived
  beyond n ≥ b^(L−1), constant lengths on I_b being CONDITIONAL's [V]).
- §17 lines 1462–1615 were read only to compare the quotation (§17 (2)) and the use of (2e) at w = G (line 1599);
  §17's own proofs are not part of this assignment.
- Unread: Sections 2–6, 8, 9, 11–16 (not called by §10). Standard tools used without re-proof: the Fejér kernel bounds
  and first absolute moment, Bernstein's inequality, the first- and second-derivative tests for oscillatory integrals,
  the divisor bound τ(m) ≤ exp(O(log m/log log m)), and Σ_(m≤M) min(X, 1/‖βm‖) ≪ (M/q + 1)(X + q log q).
- This is a written reading of an outside proof; nothing here is in Lean. One reader (this one); the sketch-to-proof
  details of §§4–5 were supplied here and have not had a second reader.

## 6. Computations

`EX/h10/checks.py`, output `EX/h10/checks.out` (**verified by computation**; run on ivory under the IVORY-RULES wrapper
`nice -n 19 ionice -c3 bash -c 'ulimit -v 1500000; timeout 300 python3 -I checks.py'`, a few seconds, load 0.20):
exact rational checks of the vertical shift (3); the words S, C, H and their digit ranges; the twist phase error;
the mixed difference of a cube; the three facts about m_u; low-centering vanishing; the high-centered bound (2); all
exponent arithmetic of §§2–5 and of R1. Result: 37 PASS, 0 FAIL. The M4 was not used.

## 7. One paragraph for DEAD-ENDS.md (none needed)

No route stopped: §10 (2e) and (3e) hold as quoted, so H3's §10 part is not a weak point of the conditional theorem;
the remaining weight is H1 (and H2, §8).
