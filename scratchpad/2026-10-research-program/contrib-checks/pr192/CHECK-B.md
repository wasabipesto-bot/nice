# Check B of pull request 192 (one-digit, issue 191): referee B, from the foundations

**State (04:15 UTC): final.** Verdict: **PROVED, AS STATED** (a partial result; the open range is listed below and
is the complement of what is proved). Every test came back with 0 failures of a true claim; the search found no
violation (largest mn/b^(4/3) found: 0.376). Nothing of mine is running on the M4 or ivory.

Read: `contrib/lumen/one-digit/NOTES.md` (382 lines) whole, the statements of `One.lean`, `check.py` and
`reproduce.sh` (read, not run); cited: C4.25 §3 (`uniform-columns`), C4.26 §2 (`short-periods`), C4.27's
statement and (A) (`effective-strip`), (W*) in `W3/C4-PROVE.md` §1, our check `pr172/CHECK-B.md` (C4.25 §3),
issue 191 (read only). Not read: `pr192/CHECK-A.md`, `pr192/A/`. **Lean not compiled by me.** My statement
before reading the proof: `B/FIRST.md`. My programs and outputs: `pr192/B/` (C and Python, run on the M4).

## Errors first

**No error that breaks a step, no gap that needs a new argument, no counterexample.** Every step of §1 to §5
was re-derived by me from the definition; the only inputs taken on citation are the three facts of C4.25 §3
(nonflat count, one line per slope with its two end intervals, slope sum; checked twice here, `pr172/`), whose
hypotheses (ε < 1/2, εR ≤ 1/24, domain length N with Nε ≤ 1) I matched at each use. Slips are listed at the end.

| Part | Verdict | Re-derived / tested |
|---|---|---|
| Statement, open range | sound; the open range is exactly the complement (sharper form under "For the record") | derived |
| §1 (1), (2) | sound | re-derived; exhaustive at 6 ≤ b ≤ 300, 0 failures |
| §2 (3), local sum | sound; the local bound is attained at k = 1 | re-derived; exact at prime powers, 0 failures |
| §3 products, sieve | sound | recomputed exactly; the tails are proved |
| §4 (6), (7) | sound | re-derived; C4.25 (4) hypotheses matched |
| §5 (8), (9) | sound | re-derived; C4.25 §3 matched; (8) tested (weakly), 0 failures |

## The statement (point a)

- The digit ⌊(xb + y)³/b³⌋ mod b is W(x, y) = ⌊n³/b^L⌋ mod B of `W3/C4-PROVE.md` §1 with L = 2s + e = 3, B = b,
  x ∈ [U/b, U) = [b, b²): the window (W*) at s = e = 1 as a *free* block length (at b ≥ 210 the pinned s is about
  b/10, never 1; the text says so). Equivalently frac((x + y/b)³/b) lies in one half-open bin of width 1/b on X.
- **Where it binds.** m ≤ b² − b and n ≤ b give mn < b³; 10000·b^(4/3) < b³ iff b > 10^(12/5) ≈ 251.19, so the
  bound says nothing at 210 ≤ b ≤ 251 and binds from b = 252 (exact: 252³ = 16,003,008 > 10000·252^(4/3) ≈
  15,917,226; at 251 it reverses). The n = 2 constant 1000 binds only when 1000·b^(4/3) < 2(b² − b): b ≥ 11182.
- **"Any one of".** Each listed condition is proved sufficient on its own: n ≤ 160 by §1–§3 alone (no (5));
  n ≥ 10·b^(1/3) and m²T ≤ 10⁶b³ are the two cases of (5) and §4–§5 use only "one of them"; "all t_y ≤ √b"
  gives m ≤ b + 3b²/T² ≤ 4b by (1) for the lcm of all, hence m²T ≤ 16b³; "some t_y > √b with
  4 + 4H(t_y) ≤ 1000·√(b/T)" gives m ≤ 1000·b·√(b/T) by (2), i.e. m²T ≤ 10⁶b³; H(b) ≤ 249 gives that test since
  H is monotone under divisibility (each local factor increases with a) and T ≤ b.
- **The open range is exactly the complement**, intersected with the proved bound (2): a violation needs
  161 ≤ n < 10·b^(1/3), m²T > 10⁶b³, some t_y > √b, and every t_y > √b with 4 + 4H(t_y) > 1000·√(b/T); with (2)
  this is the displayed 1000·b·√(b/T) < m ≤ b·min_{t_y>√b}(4 + 4H(t_y)), and "H(b) > 249" is implied (redundant).
  **Sharper and also implied:** every t_y > √b then has H(t_y) > 249, hence t_y ≥ 2162160 (the least integer with
  H > 249, my sieve), so b ≥ 2162160, T > √b, and b fails C4.27's condition (A) (u = b^(1/48000) ≥ 2^40, τ(b) ≤ u),
  since at (A) C4.27 gives mn < b^(4/3 − 1/48000) at s = 1 (as recorded, C4.27). The remark on (A) is right and
  only concerns b ≥ 2^1,920,000.
- **Against the record.** No contradiction: C4.23's tables are at b ≤ 209; C4.28's single-column failure is n = 1,
  excluded here (n ≥ 2). **New against C4.26/C4.27 at s = 1:** C4.26 has no explicit constant and C4.27 has
  2^(2^96035) (1000 only at (A)); this gives 10000 (1000 at n = 2) on the listed sub-ranges at every b ≥ 210, which
  with the sieve is every b ≥ 210 below 2162160.

## §1 (point b): sound, re-derived

x = r + bk, 0 ≤ r < b, 1 ≤ k < b. With y/b = u/t (t | b): P_y(r + bk) = (w + bk)³/b, w = r + u/t; the increment
from k₀ to k = k₀ + j is 3w²j + 3wb(k² − k₀²) + b²(k³ − k₀³); bu/t ∈ ℤ makes the middle term integral, so modulo 1
it is 3j(r² + 2ru/t + u²/t²) ≡ 3ju(2rt + u)/t². Both fractional parts lie in one bin of width 1/b, so the centred
residue z of 3ju(2rt + u) mod t² has |z| < t²/b. For t ≤ √b, z = 0 and gcd(u(2rt + u), t) = 1 (2rt + u ≡ u) give
t² | 3j; for all y, T² | 3j (lcm of squares = square of lcm). Per residue r the k's lie in one class modulo
T²/gcd(3, T²), at most 1 + 3(b − 2)/T² of them; summing over b residues gives (1). For one t > √b: z = 0 costs
≤ 3b²/t² < 3b over all r; for z ≠ 0, reducing mod t gives 3ju² ≡ z (mod t), so g = gcd(3, t) | z and j lies in one
class mod t/g: ≤ g·b/t values in [1, b) (t/g | b); then 6ju·r ≡ (z − 3ju²)/t (mod t) has ≤ gcd(6j, t) ≤ 2·gcd(3j, t)
= 2·gcd(z, t) solutions mod t, (b/t)·that many r in [0, b). With gcd(z, t) = Σ_{d|z, d|t} φ(d) and
#{0 < z < L : lcm(d, g) | z} ≤ L/lcm(d, g): g·Σ gcd(z, t) ≤ L·Σ_{d|t} φ(d)gcd(d, g)/d = L·H(t) (local factor
1 + a(1 − 1/p), and 1 + 2a at 3 when 3 | t; H as defined is ≥ this when 3 ∤ t). Both signs, times 2(b/t)·(b/t),
L = t²/b: 4b·H(t); with b first points and < 3b: (2). H(t) ≤ 2τ(t) ≤ 2τ(b), so 4 + 4H ≤ 4 + 12τ(b) holds (with room).

## §2 (point c): sound, rebuilt

Closest pair: n offsets in [0, 1) have a gap < 1/(n − 1), so δ = Q·|y₁ − y₂|/b < Q/(n − 1). Q² > b/16: (1) on the
pair (both t ≤ √b) gives m < 49b. Per column: N = (tx + u)³ = u³ + tJ(x); ⌊N/t³⌋ mod b fixed puts N mod bt³ in t³
consecutive residues, of which the ones ≡ u³ (mod t) are t·(t² values of J): J mod bt² lies in t² consecutive
residues. J(x) − J(x′) = (x − x′)(3u² + 3tu(x + x′) + t²(x² + xx′ + x′²)): unit factor at p | t, p ≠ 3, exactly 3×unit
at 3 | t. At p ∤ t the condition is (tx + u)³ ≡ σ (mod p^k) with x ↦ tx + u bijective: roots a_p (unit; a_2 = 1
since cubing is a bijection of a 2-group), a_p·p^(2w) (valuation 3w < k), p^(k−c) (zero). The profile fixes J mod d
(t invertible mod d), d ≤ t² gives ≤ 2t²/d targets, ≤ 1 + b/t² ≤ 2b/t² prefixes per class mod bt²; the sum over
local profiles of roots/(local d) is exactly L_{p,k} (a_p at p | t, ≤ L_{p,k}): ≤ 4bL(b) per column, 8bL(b) for
"small in at least one profile". Both large (d_i > t_i²): the window of t_i² residues meets the class mod d_i at most
once, so J_i mod bt_i² is fixed, (Qx + V_i)³ is fixed mod bQ³, and x mod bQ² decides both; per class ≤ 1 + b/Q²
prefixes. For a fixed full profile pair all x of X in it share the targets, so the count is ≤ the max over targets,
which factors over primes by CRT, and summing over all (a superset of) profile pairs gives ∏_p (local sum).
**The local claim, re-derived case by case.** p | Q: the column with v_p(t_i) = v_p(Q) has V_i a unit; the
difference quotient Q(x − x′)(A² + AA′ + A′²), A ≡ A′ (mod p), has valuation v_p(Q) + 0 (p ≠ 3) or + 1 (p = 3), so
x is fixed mod p^(k+2q) up to r_p classes; the other column has ≤ c + 1 capped profiles: (c + 1)r_p ≤ F_{p,k}.
p ∤ Q: A₂ = A₁ ± δ mod p^k. d₀ ≥ c: equal profiles; Σ_{w<c} a_p p^(2w) + p^(k−c) ≤ p^(2d₀)(1 + a_p/(p² − 1)) ≤
p^(2d₀)F (F_{p,1} = s_p + 2r_p ≥ 3 ≥ 1 + a_p/(p² − 1)). d₀ < c (so 3d₀ < k): valuations w < d₀ on both sides cost
a_p Σ_{w<d₀} p^(2w) < p^(2d₀)·a_p/(p² − 1) (empty unless k ≥ 4); otherwise one side has valuation exactly d₀;
A = p^(d₀)A′ leaves modulus p^(k−3d₀) with p^(2d₀) lifts; both units: s_p (at p ≡ 1 mod 3 the difference of the cube
congruences is a quadratic with leading coefficient 3δ′ ≠ 0 mod p, ≤ 2 residues, each lifted uniquely by Hensel;
else a_p ≤ s_p); one unit: 2(c − d₀) profile pairs, residue of A′ mod p fixed, ≤ r_p lifts (the three cube roots of
unity mod 3^j are ≡ 1 mod 3). Total ≤ p^(2d₀)(s_p + 2c·r_p + 1_{k>1}a_p/(p² − 1)) = p^(2d₀)F_{p,k}. Product over
p: ≤ δ²F(b); with 1 + b/Q² ≤ (17/16)b/Q² and δ ≤ Q/(n − 1): (3).

## §3 (point d): sound, recomputed

My exact recomputation (`products.py`, `out_products.txt`; primes ≤ 256, k ≤ 40, fractions) gives these suprema.
L ≤ 6.7676·b^(1/3), F ≤ 409.2477·b^(1/3), τ ≤ 3.5273·b^(1/3). L ≤ 32.2719·b^(1/4), F ≤ 234117.998·b^(1/4),
τ ≤ 8.4470·b^(1/4). Each is below its claimed integer (7, 410, 4; 33, 235000, 9). F at 1/3 (409.25 against 410)
and F at 1/4 (234118 against 235000) are tight but true. Each mutant constant 1 % below the true supremum fails as
it must. H sieve: max H over 210 ≤ b < 2162160 is 12636/55 ≈ 229.75, at b = 1995840. The first b ≥ 210 with
H(b) > 249 is 2162160, with H = 2835/11, as claimed.
Tails proved: every local factor ≤ 2k + 8 (F ≤ 3 + 6⌈k/3⌉ + 3/8 at 3, smaller elsewhere; L ≤ a_p·p/(p − 1) + 1 ≤ 7;
τ = k + 1), and (2k + 8)⁴ ≤ 2^k ≤ p^k for k ≥ 40 (88⁴ < 2^40, ratio test); at p > 256, k = 1: L ≤ 3 + 1/p, F ≤ 4,
τ = 2, so f⁴ ≤ 256 < p; k ≥ 2: f ≤ 5k ≤ 4^k, f⁴ ≤ 256^k < p^k (and for r = 3 already p > 64). Consequences:
m ≤ b^(4/3)(56 + 17·410/16) = 491.6·b^(4/3) at T ≤ √b; mT² ≤ bT² + 3b² ≤ 4b²; m⁴T² ≤ 500³·4·b⁶ gives
m²T ≤ 22361·b³; at T > √b: (2) with τ ≤ 4b^(1/3) gives 4b + 48b^(4/3), or (1) gives < 4b. n ≤ 160: max of
n(56 + 17·410/(16(n − 1)²)) and 52n is 8987.4 (n = 160); at n = 2: 983.2 < 1000. (4): 264 + 17·235000/(16·160²)
= 273.75; 10⁴/274 = 36.5, 10⁴/112 = 89.3. (5) in every case: as in "any one of" above.

## §4 (point e): sound, re-derived

J least with 8^J ≥ T/(2n): if J ≥ 1, 64^J < 16T²/n², k_J < 6400T²/n²; J = 0: 400 ≤ 6400T²/n² as n ≤ T. (6):
m > 2k: Σ_{r ≤ m−k}(x_{r+k} − x_r) ≤ k(b² − b − 1), m − k > m/2 pairs, min < 2kb²/m, ≥ k (distinct integers);
m ≤ 2k with D ≥ k: d = D < b² ≤ 2kb²/m. D < k_J: m ≤ D + 1 ≤ k_J; n > b^(2/3) gives mn ≤ 6400b²/n < 6400b^(4/3);
(7) needs n ≥ 10√T/b^(1/6), true in both cases of (5) (case 1 by the violation and m²T ≤ 10⁶b³: n > 10⁴b^(4/3)/m
≥ 10√T·b^(−1/6)). Columns two ranks apart: Σ(y_{i+2} − y_i) < 2b over n − 2 pairs, 2 ≤ δ ≤ 2b/(n − 2) ≤ 3b/n
(n ≥ 6). P_{y'} − P_y = (3δx²/b + (3(y'² − y²)/b)x + (y'³ − y³)/b²)/b²: α = 3δ/b², and each P in its bin minus the
bin centre is in [−1/(2b), 1/(2b)), so the difference is within ε = 1/b (strict) of a constant mod 1. C4.25 (4) with
p = 1 on a domain of length N = V ≤ b (Nε ≤ 1), R = √(2b/(3δ)) ≤ √(b/3), εR ≤ 1/√(3b) ≤ 1/24 (b ≥ 192), ε < 1/2:
2 + 2^(2/3)Vα^(1/3) + 8Vε + 2R + 10Nε ≤ 20 + 2Vα^(1/3) + 2R. ⌈(D + 1)/b⌉ ≤ 1 + D/b pieces; 2·α^(1/3)·Σ lengths ≤
2·9^(1/3)(D + 1)/(bn)^(1/3) ≤ 5D/(bn)^(1/3); 20 + 2√(b/3) ≤ 4√b for b ≥ 50. Times n/b^(4/3): ≤ 5·640 + 4 + 4·640
= 5764 < 10000 using (7), n ≥ 1, n ≤ b^(2/3).

## §5 (point f): sound, re-derived

For y/b = z/T, P_y(x + d) − P_y(x) = (3d(x + z/T)² + 3d²(x + z/T) + d³)/b: quadratic in z, α_i = 3d_i/(bT²),
within 1/b of an integer for every z ∈ Z (same bin). R_i = T√(2/(3d_i)) ≤ T/(√600·8^i) < T/(20·8^i); εR_i ≤
(T/b)√(2/1200) = 0.0408 < 1/24; domain [0, T), Tε ≤ 1, so C4.25's short-interval facts apply with N = T.
**(8):** per component two endpoints (≤ 4); every other point of Z in the cover is the middle of a triple that is
consecutive in Z (components are intervals); nonflat middles ≤ 2^(2/3)Vα^(1/3) + 8Vε (each nonflat triple has
αs³/4 + 2εs > 1 with span s, spans sum ≤ 2V: either s ≥ 1/(4ε) or s > (2/α)^(1/3)); flat middles: one line per slope
(C4.25; needs Nε ≤ 1, met), each line's middles inside two intervals of length R at its first and last selected
points, ≤ 2R/v of them, v < R; derivative samples within 2ε/v of the slopes, adjacent ones ≥ (1 − 4εR)/(vv′) ≥
5/(6vv′) apart, range ≤ 2αT; 1/v_j ≤ R/(v_j v_{j+1}) gives Σ_{all but last} 2R/v ≤ (12/5)R²·2αT = 9.6εT ≤ 10T/b.
Keeping the last line's two intervals (lengths ≤ R in [0, T)) loses at most (8). **The telescoping** |Z ∩ C₀| = n ≤
|Z ∩ C_{J+1}| + Σ_i |Z ∩ C_i \ C_{i+1}| holds for any covers. Sums: V₀ = T, α₀ ≤ 2400/(mT); 2^(2/3)(2400bT/m)^(1/3)
= 9600^(1/3)Z = 21.25Z; for i ≥ 1, V_i ≤ 2R_{i−1} ≤ T/(10·8^(i−1)), giving 21.25·(8/10)Z/2^i = 17.0Z/2^i; total
≤ 38.25Z < 39Z; Σ8V_i/b ≤ 8(1 + 8/70)(T/b) ≤ 8.92; final ≤ 2 + 2R_J ≤ 2 + n/5 (R_J ≤ T/(20·8^J) ≤ n/10). (9) follows.
Endpoints: J < 1 + log₈(T/(2n)) for J ≥ 1; max of ln b·b^(−1/12) is 12/e, so log₈ b ≤ 2.123·b^(1/12) ≤ (9/4)b^(1/12);
T > √b: 14(2 + log₈ b − 7/3) + 11 ≤ 31.5b^(1/12) + 7; with n > 89b^(1/12) and n ≥ 161 this is < 0.40n for every b
(below b^(1/12) = 1.71 use 64.4 ≤ 0.4n); T ≤ √b: 5((1/2)log₈ b − 1/3) + 11 ≤ 21 + 7.5b^(1/12) < 0.40n likewise
(n > 36b^(1/12), n ≥ 161). Closing: n ≤ 97.5Z; case 1: mn ≤ 97.5(bTm²)^(1/3) ≤ 9750b^(4/3); case 2: m > 1000b·√(b/T)
≥ 1000b, Z < (b/1000)^(1/3), n < 9.75b^(1/3). Both contradictions hold.

## One.lean (point g): statements read, not compiled by me

Four theorems over ℝ, pure inequalities; no counting, no floors, no sets:
- `smallT`: m, b, T > 0, m³ ≤ 500³b⁴, mT² ≤ 4b² ⇒ m²T ≤ 1000²b³ (the "small T" consequence of §3; true with room).
- `dyadic`: f(0) ≤ a and f(i+1) ≤ f(i) + r + e/8^i + c/2^i for i < j ⇒ f(j) + (8/7)e/8^j + 2c/2^j ≤ a + jr + (8/7)e + 2c
  (the summation of (8) over the scales, with the substitutions the notes name).
- `terminal`: 0 < m, 1 ≤ n, 0 < T ≤ b, 1 ≤ b, m²T ≤ 10⁶b³, (mn)³ > 10¹²b⁴, D ≥ 0, Dn² ≤ 6400T² ⇒ (Dn)³ ≤ 640³b⁵ and
  D³n² ≤ 640³b⁵ ((7) and the power used in §4) — **case 1 of (5) only**; the case n ≥ 10b^(1/3) is in writing.
- `finish`: Z³m = bT, m²T ≤ 10⁶b³, n ≤ n/5 + 0.40n + 39Z ⇒ (mn)³ ≤ 10000³b⁴ — again case 1 only.
Scan (rule 5 list): the only hits are the four `#print axioms` lines; no `sorry`, `native_decide`, `axiom` declaration,
`unsafe`, `extern`, macros or `IO`. The compile report (`contrib-checks/compile-2026-12-27b/REPORT.md`) says
`One.lean` compiles unmodified (exit 0, 0 warnings), so its first import exists. The local fibre counts, the
covers, the application to digits and case 2 of (5) are not in Lean.

## The script and the kill rules (points h, j)

`check.py` (read): `products()` takes max(1, f^r/p^k) over p ≤ 256, k ≤ 40 in exact fractions and the §3 constant
comparisons; `threshold()` sieves i·H(i) as integers and asserts the first i with H(i) > 249 is 2162160 with
i·H(i) = 557247600 (H = 2835/11); `local()` tests the p ∤ Q local sum with the *smaller* factor gcd(δ, p^k)²
(stronger than the text's p^(2v_p(δ))); `windows()` tests (1) on pairs in the form mT² ≤ 4b² and the §1 shift
facts on bases ≤ 60; it does not test (3), the p | Q case or (8). Steps resting on the script: the six products and
the sieve. **I recomputed both independently** (above and below). Kill rules of issue 191: target ≤ 10000 for
mn/b^(4/3) (met on the covered ranges); "coverage of all bases and sizes with n ≥ 2 for a full result" (not met,
and the text says PARTIAL with explicit coverage, which the rules allow: "Report a partial result only with explicit
coverage or a substantive obstruction"); exact endpoint terms, nonunit and zero columns, small and large
denominators, rounding of ranks (met: J = 0, k_J, ⌈·⌉ pieces, the zero column t = 1 is in (1)); critical
inequalities in Lean or exact arithmetic (met, partly in writing); no conjecture or listing claim (met). No kill rule
is violated.

## Tests with my own programs (point i): what each shows and cannot show

All on the M4, niced, one process at a time; programs and outputs in `B/` (`RUNS.md` has the times).
1. **(1), (2) and the §1 shift facts, exhaustively on real floors** (`prefix.c`, `out_prefix_6_60.txt`,
   `out_prefix_61_300.txt`): every base 6 ≤ b ≤ 300, every column (43,320 + 1,815 single columns, max fibre
   over all x ∈ [b, b²)), every pair of columns for b ≤ 100 and the pairs with Q² ≤ b/16 above (166,949 pairs);
   643 million (x, x′) pairs in one fibre and one residue. **0 failures** of (1) (single and pairs), (2), |z| < t²/b
   and t² | 3j. Largest ratios to the bound: (1) 0.258, (2) 0.167, (1) on pairs 0.085, the pre-sum form of (3)
   (8bL + δ²F(1 + b/Q²)) 0.024. Mutants: |z| < t²/(2b) violated 214,725,328 times, t² | j 13,291,668 times, (1) used for
   t > √b 35,372 times — each detected. The mutants "(1) with 3 → 1" and "(3) without 8bL" or "with δ² dropped"
   were NOT violated: (1) and (3) are far from tight on real data, so data cannot test their constants; their
   intermediate steps are what the structural tests and the local test check.
   Can show: (1), (2), the shift lemma and (3)'s pre-sum bound hold on all real windows of these bases. Cannot show:
   anything at large b, or that the constants are needed.
2. **(3)'s pre-sum bound at larger bases** (`out_prefix_case3.txt`): every pair with Q² ≤ b/16 at b = 512, 576, 720,
   729, 1000, 1024, 1296, 2048, 2187, 2304, over all x ∈ [b, b²). 363 pairs, 0 failures; largest ratio to the
   bound 0.019. The same blind spot as test 1: the bound is loose on data.
3. **The local profile sum, exactly** (`local.py`, `out_local.txt`). Case p ∤ Q: every δ ∈ [1, p^k] at 2^1–2^10,
   3^1–3^6, 5^1–5^4, 7^1–7^4, 11^1–11^3, 13^1–13^3, 17², 19, 19², 23², 31, 31², 37, 37², 61, 61²; 17,938 instances,
   each summing the max simultaneous count over all capped profile pairs: 0 failures of S ≤ p^(2v_p(δ))·F_{p,k}.
   **Attained (ratio 1) at k = 1 for p = 5, 7, 11, 13, 19, 31, 37, 61**, so F cannot be lowered there. Mutants: no
   p^(2d₀) failed 2,436 times, s_p → 1 11,730 times, 2c·r_p → c·r_p 15,734 times. Case p | Q (q = 1, 2; V₁ a unit;
   V₂ a unit or of valuation q): 40,501 instances, 0 failures of S ≤ (c + 1)r_p ≤ F, also attained. Cannot show:
   larger k (the derivation covers it).
4. **Step (8) and the gap choice (6)** (`quad.py`, `out_quad.txt`). (8): 150 cases, b from 1260 to 36000, T = b or
   a divisor ≥ 50; genuine increments 3d(xT + z)² + … and adversarial quadratics with the vertex in the domain;
   d_i ≥ 400·64^i; full, intersected or thinned lists; the text's procedure (keep the last slope's line). Only 38
   steps had ≥ 3 selected points, because ε = 1/b selects almost nothing: **a weak sanity check, not a stress test**.
   Results: 0 failures of (8), of the nonflat bound, of flat-other ≤ min(Σ2R/v, 10T/b), of one line per slope, and
   of the kept middles lying in the R-intervals; largest loss/bound 0.128. Mutants: R/4 intervals caught 7 times,
   dropping the curvature term never. (6): 18,000 tests on random, clustered and two-ended lists, 0 failures; the
   mutant k·b²/m failed 2,380 times.
5. **Refutation search** (`search.c`, `out_search.txt`). Bases 256, 360, 420, 480, 504, 512, 540, 600, 630, 720, 729,
   840, 960, 1008, 1024, 1080, 1260. Column lists:
   - progressions a + gj (g ≤ 30, a ∈ {0, 1, b/2}), which include the suffixes near 0;
   - multiples of b/T for every T | b, with and without 0;
   - greedy lists at b ≤ 720 (150 steps from y₀ = 0 and from y₀ = b/2).

   For every prefix of every list, the program finds the exact largest simultaneous fibre over all x ∈ [b, b²).
   **Largest mn/b^(4/3) = 0.3765, at b = 504, Y = {0, 252}, m = 755.** Next: 0.3741 at b = 360 (greedy, n = 2,
   m = 479, T = 3). The maximum is always at n ≤ 3. Progressions with T = b reach at most 0.165 (b = 729). All
   points are in the proved region. **Inside the open range: none, since the range is empty below b = 2162160.**
   Can show: at these bases the truth is about 4·10⁻⁵ of the constant 10000. Cannot show: anything at
   b ≥ 2162160 or on the open range, nor that these searches find the true maximum.

## For the record

**Sentence the record may state (if referee A agrees):** "For every integer b ≥ 210, X ⊂ [b, b²), Y ⊂ [0, b) with
n = |Y| ≥ 2 and the digit ⌊(xb + y)³/b³⌋ mod b constant on X for each y ∈ Y ((W*) at s = e = 1, free block length):
mn ≤ 10000·b^(4/3) whenever n ≤ 160 (1000 at n = 2), or n ≥ 10·b^(1/3), or m²T ≤ 10⁶b³ (in particular m ≤ 1000b,
or all t_y ≤ √b, or some t_y > √b with 4 + 4H(t_y) ≤ 1000√(b/T)); hence at every 210 ≤ b < 2162160 with no further
condition (H(b) ≤ 249 there, computed). Level: written, with a finite exact computation (the six products and the
sieve, recomputed here) and four auxiliary inequalities in Lean; checked from the foundations by referee B." (t_y = b/gcd(b, y), T = lcm t_y, H as in the notes.)

**Open range, exactly:** b ≥ 2162160 failing C4.27's condition (A); 161 ≤ n < 10·b^(1/3); some t_y > √b, and every
t_y > √b has 4 + 4H(t_y) > 1000·√(b/T) (so H(t_y) > 249 and t_y ≥ 2162160; T > √b); 1000·b·√(b/T) < m ≤
b·min_{t_y>√b}(4 + 4H(t_y)); and mn > 10000·b^(4/3). Nothing is known there beyond C4.27's 2^(2^96035).

**Must not be stated:** a moderate constant at s = 1 for all b (item 2(i) of the open list is answered only on
the sub-ranges above: completely for 210 ≤ b < 2162160, partially beyond); anything on one column (n = 1, where the
bound fails, C4.28); anything on listing; anything on the status of conjecture 4 (still open); that the Lean file
proves the counting (it proves four real inequalities).

## Slips

1. §2, (3) is displayed as "Altogether" but holds only after "Henceforth Q² ≤ b/16"; in general it is
   m ≤ max(49b, b(8L(b) + 17F(b)/(16(n − 1)²))) (L(b) can be near 1, so 49b is not absorbed). §3 uses the max
   correctly (49 ≤ 56), so nothing downstream changes.
2. δ means |V₁ − V₂| (scaled numerators) in §2 and the suffix spacing y′ − y in §4: two meanings of one letter.
3. §1, (2): "≤ (4 + 12τ(b))b" is loose; H(t) ≤ 2τ(t) gives 4 + 8τ(b). Harmless.
4. Statement, "Thus a violation would require …": "H(b) > 249" is implied by the displayed range and can be
   replaced by the sharper "every t_y > √b has H(t_y) > 249, hence t_y ≥ 2162160".
5. The notes say correctly that `terminal` is the first case of (5). They do not say that `finish` is too: case 2
   of the closing is in writing only.
6. §5's test notes: the author's "64 last-scale checks" test the arithmetic of J and k_J only, not (8).
