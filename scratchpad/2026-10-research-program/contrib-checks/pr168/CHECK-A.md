# PR 168 (short-windows): check A

State: 12:21 UTC: finished. Proof read line by line, every step re-derived, constants and selector checked exactly
on the M4 (`A/consts.out`, ALL True); the window run `windows.py` ended (marker present, PID 78784 no longer running,
looked at once at 12:21 UTC): 0 violations, output copied to `A/windows.out`. Nothing of mine runs on the M4 or ivory.

## Verdict

**PROVED AS STATED.** No gap found; no slip that changes a
constant. Lean not compiled by me.

**Statement the record may state.** For every integer base 2 ≤ b ≤ 209 and every block length s ≥ 1, with B = b^s:
if X ⊂ [B, bB) and Y ⊂ [0, B) are sets of integers with |Y| ≥ 2 and, for every y ∈ Y, the window
⌊(xB + y)³/(bB²)⌋ mod B does not depend on x ∈ X (this is (W\*) at e = 1, no fibre hypothesis), then
|X|·|Y| ≤ 1000·b^(1/3)·B (the proof gives 933·b^(1/3)·B). It is a bound on the size of rectangles at e = 1, not
conjecture 4, and says nothing about the actual lists A_b. Written, refereed; the Lean file holds three auxiliary
inequalities, not the theorem.

## (a) The object

W3/C4-Q §1: at e = 1, L = 2s + 1, W(x, y) = ⌊n³/b^L⌋ mod B with n = xB + y, b^L = bB², x ∈ [b^(L−s−1), b^(L−s)) =
[B, bB), y < B. The contribution's window and ranges are exactly these; X, Y arbitrary sets, n ≥ 2, nothing else.

## (b) Where the statement is empty, and what data can test

Trivially |X||Y| ≤ (b − 1)B·B, so the claim is empty exactly when (b − 1)·b^s ≤ 1000·b^(1/3) (exact integer test,
cubed): s ≤ 10 at b = 2; s ≤ 5 at b = 3; s ≤ 4 at b = 4; s ≤ 3 at b = 5, 6; s ≤ 2 at b = 7..13; s = 1 at
b = 14..63; at b = 64..209 it bites from s = 1. The theorem as a whole was NOT tested by me on data (maxima of
|X||Y| are referee B's task). Tested on exact windows: the intermediate statements (1) and (2), the reduction
"equal windows ⇒ ‖P_y(x+d) − P_y(x)‖ < 1/B", the flat-triple claims of §2, and the selector of §1 (below).

## Line-by-line: §1, the short combination and the analytic estimate

- **Reduction.** ⌊B·P⌋ mod B = ⌊B{P}⌋ with P = P_y(x) = (x + y/B)³/b, so constancy in x ⇔ {P_y(x)} in a fixed
  [k/B, (k+1)/B). P_y − P_{y0} = u_y x²/(bB) + u_y(y + y0)x/(bB²) + const with u_y = 3(y − y0): recomputed. Each
  difference is within 1/B (strict) of a fixed residue, so a combination with Σ|c_y| ≤ 3 is within 3/B. Correct.
- **The class.** G | 3(y − y0) for all y ⇒ M = G/gcd(G, 3) divides y − y0 (both cases of 3 | G checked). Since
  n ≥ 2, M ≤ |y − y0| < B. Correct.
- **Selector** (the point to attack first). For p | Q = bB/G, v_p(G) < v_p(bB), so some y has v_p(u_y) = v_p(G);
  the sets S_y = {p | Q : p ∤ u_y/G} cover; y0 is in none. A minimal subcover gives each chosen column an exclusive
  prime. b ≤ 209 ⇒ ω(b) ≤ 3 (2·3·5·7 = 210; checked for all b ≤ 209). Overlap forces exactly two columns, sets
  {e1, p}, {e2, p}, three primes: verified by hand (three columns would use all three primes exclusively). Odd
  shared p: u1/G ± u2/G not both ≡ 0 (else p | 2u1). Shared 2: u1 + 2u2 is odd, and at the odd exclusive primes the
  doubled term is a unit / zero as needed. For p ∤ Q, v_p(G) = v_p(bB) and G | U, so gcd(bB, U) = G. Correct.
  Tested: 202,522 random column sets (half of them on arithmetic progressions of divisors of bB) at b = 2, 3, 4, 6,
  12, 23, 30, 42, 60, 66, 90, 105, 120, 150, 168, 180, 198, 204, 209, s = 1..4 (B ≤ 10⁹), my own implementation of
  the recipe (greedy cover, then pruning): gcd(bB, U) = G and Y in one class mod M, 1 ≤ M < B in every case;
  11,777 cases had an overlap. 0 failures. The factor 3 (p = 3 with v_3(u_y) raised by one) is covered because the
  recipe works with u_y = 3(y − y0) throughout, and the class uses M = G/gcd(G, 3).
- **Weight.** [B − N + 1, bB) has length 2N − 1 (N = (b − 1)B); (1/N)·1_{[B−N+1,bB)} ∗ 1_{[0,N)} equals 1 on
  [B, bB), is ≥ 0, mass W = 2N − 1; |ŵ(ξ)| ≤ (1/N)(1/(2‖ξ‖))² = 1/(4N‖ξ‖²). Correct.
- **Fejér.** F_J(v) = sin²(πJv)/(J sin²(πv)); on ‖v‖ ≤ 1/(3J), sin t ≥ (3√3/(2π))t on [0, π/3] gives
  F_J ≥ 27J/(4π²) = 0.684J > 2J/3 (exact, with π < 355/113 + 10⁻⁶). J = ⌊B/9⌋ ⇒ 9J ≤ B ⇒ 3/B ≤ 1/(3J); J ≥ 5 at
  B ≥ 45. The inequality m ≤ (3/(2J))(W + 2Σ(1 − h/J)|T_h|) follows (T_0 = W, T_{−h} = conj T_h). Correct.
- **|T_h|.** e(hαx²) with hα = a/Q_h reduced is Q_h-periodic; its Fourier coefficients are
  (1/Q_h)Σ_x e((ax² − kx)/Q_h), and squaring gives |Σ|² ≤ Q_h·#{t mod Q_h : Q_h | 2t} = g_h·Q_h (I re-derived
  this; it holds with the linear term). The linear term of f shifts the grid; the Q_h grid points have one nearest
  point (bounded by W) and at most two at distance ≥ (j − 1/2)/Q_h per j ≥ 1, giving
  Σ 2Q_h²/(4N(j − 1/2)²) = π²Q_h²/(4N) (Σ 1/(2j − 1)² = π²/8). Correct.
- **Divisor average** (cited M17; re-derived independently): √gcd(h, Q) = Σ_{e | gcd} φ(e) with φ multiplicative,
  φ(p^k) = p^{k/2} − p^{(k−1)/2} ≥ 0; Σ_{h≤j} ≤ jΣ_{e|Q} φ(e)/e ≤ jΠ_{p|Q}(1 + p^(−1/2)); with g_h ≤ 2 this is jΓ,
  Γ = √2Π_{p|b}(1 + p^(−1/2)), maximal at {2, 3, 5} among sets of ≤ 3 primes: Γ < 5.5123 < 5.6 (exact upper
  bounds of the roots). Holds at every exponent (finite truncations of positive series). Correct.
- **Averaging.** Σ_{h<J}(1 − h/J)a_h = (1/J)Σ_{j<J}S(j) ≤ Γ(J − 1)/2; the third term uses Q_h^{3/2} ≤ Q^{3/2} ≤ r³
  and Σ(1 − h/J) = (J − 1)/2. The displayed bound for m follows. Then W < 2r², J ≥ B/11, b ≤ r (needs b ≤ B, i.e.
  s ≥ 1), N ≥ r²/2, √Q ≥ r/√(3M): the three terms are ≤ 33r, 3·5.6·√3·r√M and (3π²√2/4)r; their sum with
  √M ≥ 1 is < 72.57·r√M ≤ 75r√M (exact). (1) holds.

## §2, the pair count (2)

- Equal windows at x and x + d ⇒ ‖P_y(x + d) − P_y(x)‖ < ε = 1/B; as a function of z (y = y* + Mz) a quadratic with
  leading coefficient a = 3dM²/(bB²): recomputed. R² = 2ε/a = 2bB/(3dM²). (εR)² = 2b/(3dBM²) ≤ 2/1200 ≤ 1/576,
  so εR ≤ 1/24 (uses b ≤ B, d ≥ 400, M ≥ 1). Lε = 1/M ≤ 1. Correct.
- Weights (k, −h − k, h): the linear part cancels and the quadratic part is ahk(h + k), error < 2(h + k)ε:
  recomputed. Nonflat ⇒ span ≥ min((2/a)^(1/3), 1/(4ε)) (both branches checked); spans of consecutive triples sum
  to ≤ 2L ⇒ at most 2^(2/3)La^(1/3) + 8Lε nonflat. Correct.
- Flat ⇒ ahk(h + k) < 2(h + k)ε ⇒ hk < R²; collinear lattice points ⇒ q | h, q | k ⇒ q² ≤ hk < R². Correct.
- **Uniqueness at one slope.** Distinct parallel lines share no point, so the two consecutive triples are disjoint
  blocks of the sorted list, x < y < z < w with y − x, w − z ≥ 2q. Secant of the quadratic g on [v, v'] is
  a(v + v') + β, monotone (a > 0), so the middle secant lies between the outer two, each of modulus < ε/q. Hence
  q|e − c| < ε(z − y) + 2qε ≤ ε(w − x) < εL ≤ 1, against c, e ∈ (1/q)ℤ distinct. Correct (and this is what
  `parallel` states).
- On the one line: any triple (first, P, last) of points on the line is flat, so the product of distances is < R²,
  min < R; points spaced by q on each side: at most 2R/q interior points; each consecutive flat triple on that line
  has its own interior middle point. Correct; "even if not consecutive" is right because flatness of a triple uses
  only that its three points are selected and collinear.
- **Summing slopes.** MVT on [x, z] of the chosen triple: f′ differs from u/q by < ε/q (the text's 2ε/q is weaker).
  Adjacent slopes differ by ≥ 1/(q_iq_{i+1}); (c_{i+1} − c_i)q_iq_{i+1} ≥ 1 − 2ε(q_i + q_{i+1}) ≥ 1 − 4εR ≥ 5/6.
  With q_{i+1} < R: (5/6)/q_i ≤ R(c_{i+1} − c_i); c_last − c_first ≤ 2aL; last reciprocal ≤ 1; aR² = 2ε:
  RΣ1/q_i ≤ R + (24/5)Lε. Flat consecutive ≤ 2RΣ1/q ≤ 2R + (48/5)Lε. Correct (`slopes` states exactly this step).
- **Total.** n ≤ 2 + nonflat + flat; 2^(2/3)·3^(1/3) = 12^(1/3) < 2.3; 2R = 2√(2/3)·√(bB/d)/M ≤ 2√(bB/d)/M;
  (8 + 9.6)/M < 20/M. (2) holds. The remark "B ≥ 45 for uniqueness of the nearest integer" is superfluous (B ≥ 3
  suffices); harmless.

## §3, the pair and the finish

- B < 45 ⇒ b ≤ 44, m < bB ≤ 44b < 1000b^(1/3) (44⁵ < 10⁹), n ≤ B: done. m ≤ 1000t ⇒ done (n ≤ B).
  1000·2^(1/3) > 1200 exact. So m > 1200, B ≥ 45.
- Pairs (x_i, x_{i+400}): Σ distances ≤ 400(x_m − x_1) < 400bB; m − 400 > 2m/3 ⇒ a pair with
  400 ≤ d ≤ 600bB/m. Correct; no exceptional range.
- (mu)³ = m³dB/(bM) ≤ 600m²B²/M ≤ 600·5625·bB³ = (150tB)³ (600·75² = 150³ exact); mv ≤ m√(bB)/(20M) ≤
  (75/20)bB; m/M ≤ min(bB, 75√(bB)) ≤ min(b, 75)B. Multiply (2) by m, divide by tB: ≤ 345 + 9.5t² +
  20min(t², 75/t). The text's split gives 942.5 (t ≤ 5) and 987 (5 ≤ t ≤ 6); my exact maximum over b = 2..209
  (t³ = b, rational bracketing of t) is 932.33 at b = 209. < 1000. Correct.
- **Small s.** s = 1, 2, 3 at every b ≤ 209: covered by the same argument (it needs only B ≥ 45 and b ≤ B; B < 45 is
  the trivial case). Nothing is left to a finite check, and none is claimed. b = 2, 3, 4: likewise (B ≥ 45 from
  s ≥ 6, 4, 3 respectively; below that the trivial case; and the statement is empty there anyway, see (b)).

## (c) Cited statements

M16 §1 steps 1 and 3 and M17 §1 (divisor average), M15 PC0 (flat triples): every one re-derived above from
scratch, so the theorem does not depend on them; set beside W3/C4-M17.md §1 (Steps 1-3 of S2′ "use nothing about
b", Step 4 at every base with γ\*₃₀ = 5.512) they are the same steps, used inside their hypotheses (the contribution
takes the cruder factor √2 for g_h, and the true reduced denominator Q = bB/G, as M17's corrected note requires).
P17 as worded in PUBLIC/OPEN.md (the nine primes 23..173 and the composite cases up to 152) lies inside b ≤ 209. C4.21 is used only in the "Cited consequence", inside its
hypotheses: pinned e = 1 at b ≥ 210 has s ≥ (b − 6)/10 ≥ 20 ≥ 8 and b^(s − 19/3) ≥ 2⁶⁰ (checked exactly for
210 ≤ b < 5000, and in general since b ≥ 2⁷, s − 19/3 ≥ 13); with S = 32 C4.21 gives 1000·F, F = 1 when ω(b) ≤ 2.
The "30 pinned bases with 2 ≤ s < 8, e = 1" (b = 22..76, including 42, 66, and (23, 2)): checked.

## (e) Lean file and check.py (read, not run; Lean not compiled by me)

Scan of rule 5 on `Short.lean`: only the three `#print axioms` commands; no `sorry`, `axiom`, `native_decide`,
`#eval`, `unsafe`, `extern`, `macro` or the rest. Imports: `Mathlib.Basic.Real.Basic` (the same path is imported by
ten earlier contributed files; I could not confirm the path here) and four tactic modules.
- `slopes`: real numbers q_i ∈ [1, R], c_i, with aR² = 2ε, 24εR ≤ 1, the gap inequality and c_N − c_0 ≤ 2aL ⇒
  RΣ_{i≤N}1/q_i ≤ R + (24/5)Lε. Exactly the summation of §2; it does not state the rational-separation gap, the
  MVT, or that the q_i are slope denominators.
- `assemble`: from m ≤ bB, w ∈ [0, 1], dm ≤ 600bB, bu³ = dBw, 400v² ≤ bBw, m²w ≤ 5625bB, n ≤ 2.3u + 2v + 2 + 20w,
  b ≤ 209, b ≤ B, t³ = b ⇒ mn ≤ 1000tB. Exactly the algebra of §3 (hv encodes d ≥ 400 and M ≥ 1).
- `parallel`: the uniqueness inequality for two disjoint ordered triples on parallel lines, as in §2.
None states (1), (2), the windows, the selector, or the theorem. `check.py` (read): exact checks of the constants
(π < 22/7 used correctly as an upper bound), the selector over residue patterns, (2) on 520 direct floor tests,
synthetic quadratics for the slope lemma and a negative control. It is consistent with the text; I wrote my own.

## Tests (M4, folder `contrib-check-pr168-a`; copies of my programs in `A/`)

- `consts.py` → `consts.out`: all exact checks above, the selector test (202,522 cases, 0 failures). ALL True.
- `windows.py` → `windows.out`: (2) against exact windows at 17 (b, s) (209/1 … 2/12), random pairs with d ≥ 400 and
  all M ≤ 12, all divisors of bB up to B, random M; the reduction ‖·‖ < 1/B on every hit; at M = 1 the flat-triple
  claims (q < R, one intercept per slope, count ≤ 2R/q, RΣ1/q ≤ R + 24/5); (1) on column pairs/triples (largest
  class of x ∈ [B, bB) by window vector against 75√(bBM)). Result (`A/windows.out`): (2) 530,093 tests (pair, M) at
  21,001 pairs, 0 violations, largest count/RHS 0.5994 (b = 6, s = 4, x = 4730, d = 2592, M = 36, 36 columns); the
  reduction ‖·‖ < 1/B held on every hit (0 failures); 91 flat consecutive triples at M = 1: 0 with q ≥ R, 0 slopes
  with two intercepts, 0 counts above 2R/q, largest RΣ1/q over R + 24/5 = 0.6272; (1) 593 column sets, 0
  violations, largest m/(75√(bBM)) = 0.00436 (b = 101, s = 1, Y = {0, 37}, m = 33). (1) has much slack on this data.

## The junction

This pull request covers 2 ≤ b ≤ 209 and every s ≥ 1 with constant 1000 (in fact 933). 172 claims b ≥ 210, s ≥ 8;
174 claims every b ≥ 2, 1 ≤ s ≤ 7 with an absolute K. At b = 209/210 there is no gap on this side (168 includes 209
at every s); at b ≥ 210 the s = 7/8 junction is between 172 and 174 and is not this pull request's. Without 172 and
174, this one and C4.21 give 1000 for b ≤ 209 (all s) and 1000·F for b ≥ 210 only once B ≥ 2⁶⁰b^(19/3).

## Rule breaches of my own

None known. Nothing run on ivory beyond a one-second integer loop (`python3 -I -B`, niced); nothing of mine left
running on ivory. One process of mine on the M4 at hand-back (PID 78784, above), started at busy count 2. Slips of
mine: the first ivory `find` for a Mathlib checkout walked the file system for a few seconds (read only).
