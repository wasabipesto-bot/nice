# Referee C, pull request 176 (local-slopes): third, adversarial reading

State (13:39 UTC): started; brief and assignments read. (13:52 UTC): reading done, verdict below. Report written
without opening CHECK-A.md or CHECK-B.md. Text read: `origin/main:contrib/lumen/local-slopes/NOTES.md` (568 lines),
cited "line n". Slopes.lean, check.py, reproduce.sh: not read, not run. My only computation: `C/ids.py` (exact
identity checks, under one second on ivory; output `True True True True 2 True`).

**Verdict: PROVED AS STATED, qualitatively (η(τ) and b₀(τ) exist; neither is evaluated, and neither is effective as
written). No gap found; no step proves too much. Five slips, none of substance (end of report).** Statement that may
be recorded: for fixed τ ∈ (0, 1] there are η(τ) > 0 and b₀(τ) such that for every admissible b ≥ b₀ (prime power or
not, even or odd), every S ⊆ [0, L) with |S| ≥ τL and all units c_j mod b, the average over A_b, and over each class
mod b − 1 of I_b, of e(Σ_(j∈S) c_j d_(L+j)(n³)²/b) is at most N^(−η(τ)). This is (O1) and more (any τ, the endpoints).
It says nothing about (O2), H1 or existence. The trivial bound is 1; square-root cancellation over about N roots is
N^(−1/2); the model value is about b^(−|S|/2) = N^(−|S|/(2L)). By my reading of the chain, η is of order τ²·10⁻⁹/A for
τ ≤ 1/10 (A an absolute constant the text does not track), far below the model's τ/2.

## 1. Does the proof prove too much?

For each input below I ran the argument as written and looked for the first step that fails. One step fails in
every case, so no gap. Two lemmas carry the whole result: the preimage bound (line 296 in §2, line 520 in §4) and the
size and translation structure of the averaging set (lines 76, 103, 128, 304, 481, 489).

(a) **c_j = 0, or c_j sharing a prime with b.** In §2 the digit frequency is A_i = 2c(w_i + δ_i) mod b (line 229),
so the map w_i ↦ A_i has gcd(2c, b) preimages. Line 296 ("at most two preimages … including for even b") needs
gcd(2c, b) ≤ 2, which holds for units (checked: max 2 over b < 60). At c = 0, U(X) is constant and the collision
probability is 1, so the four-corner bound gives nothing. In §4, line 520 fails the same way: D ↦ 2c_jD mod b is
constant. Take a composite b and c = b/2 (phase (−1)^d), or c ≡ 0 mod p with b/p bounded. Then 2c ≡ 0 or has a large
kernel, and both steps fail. Take c with gcd(2c, b) = g fixed and b/g → ∞ (e.g. b = 10, c = 2, phase e(d²/5)). Then
the argument still runs, with (g/b) in place of (2/b). There the conclusion is also expected (Gauss sums modulo b/g),
so this is not "too much". The text claims units only (line 16).

(b) **Linear digit phases; digits of n.** For c·d in place of c·d²: in §2, (u + w + δ) − u does not depend on u, so
A_i ≡ 0 and line 296 fails as in (a). In §4, the alternating sum of B_J over the 16 vertices is 0, because no summand
has index set of size 4 (checked). Only carry terms are left, so (15) has no 2c_jD_(uv) part, m_0 is independent of
n, and line 520 fails. A coefficient with constant digit sum (e(a·Σ digits/(b − 1)), constant on a class mod b − 1)
is linear, so it is excluded at the same two lines. For digits of n: (n + dH)¹ has no C_ij inputs, (14) is empty and
the counting has nothing to count. In §2 the slope α = d/N is the same for every n, so t = {hα} does not spread, and
the spacing count of lines 255–268 (samples per piece proportional to length) fails. Here the conclusion is in fact
true (a product of Gauss sums), so the proof proves less, not more.

(c) **Positions outside the band.** *Lowest digits of n³ (below L, periodic in n).* §2: the Taylor discard
(3Nd²R² + d³R³)/(NT) ≤ T^(−1/2) (line 195) measures the discard in cells of the grid at position L + k. At a grid
below L the discard exceeds one cell, so the step at line 196 fails. §4: the omitted d³H_J³ ≤ T³⁰¹ (line 388) is
invisible only at positions ≥ L, outside the exceptions of (2) at P = N. At lower positions it changes digits for
every n, so line 389 fails. The floors F_uv determine D_uv only because the tested positions are ≥ L (lines 476–480).
*Top digits (≥ 2L; smooth in n, non-uniform marginals, EX.17).* §2: α = 3dn²/N³ ~ 1/N, so t lies in an interval of
length about T^(0.1)/N and its digits at index ≥ 2k are frozen at 0. Then X is constant, and lines 281–282
("independent uniform integers") fail; they rest on the spacing count, which needs t to sweep the branches. §4: the
inputs are reduced mod N² (line 434), so positions ≥ 2L are not represented. Also, by line 510, D_uv = 0 at band index
j ≥ 7k, so frequencies move only at the bottom k positions, and that is why §4 is restricted to S ∩ [0, k).

(d) **|S| bounded or o(L).** For |S| = 1 the average is about b^(−1/2), far above N^(−η), so the conclusion is false.
What fails is the absorption of the uniform losses into T^(o(1)) (lines 88–97), which holds only for fixed τ. In §4
the case needs ξk ≥ 1 active bottom digits, and the saving (2/b)^(ξk) must beat 11^(16(L+1))·(C log b)^(20L) (lines
401, 430, 443). At |S∩[0,k)| = 1 the saving is 2/b against a loss b^(Θ(L/ log b)). §2 likewise needs
(C′ log 2b)^L ≤ T^(τ/1600) (lines 237, 301). The true range of the method is |S| ≥ C·L·(ln ln b/ ln b)^(1/2).

(e) **Short intervals; residue classes mod b^m.** On n ≡ 0 mod b^m with 3m ≥ 2L, all middle digits of n³ are 0 and
the average is 1. On such a class, (2) is false (‖n³/N‖ = 0 for every n). Its proof (line 105) enlarges the class to
all roots at cost N/|class| = N^(2/3), not T^(o(1)). Such a class is also not invariant under the translations by
d·r (line 128). A short interval fails at (2) (Weyl needs length ≥ N^(1/3+)), at line 304 (hits per branch O(bN/h)
divided by |I| needs |I| = N·T^(−o(1))), and at line 489 (integrality needs pieces ≥ NT^(−8)). Classes mod d = b − 1
are fine: they have size N^(1−o(1)) (line 76) and the shifts are multiples of d.

## 2. Quantifiers and losses

Parameters: λ = min(10⁻³, τ/100), k = ⌊λL⌋, T = b^k ≥ N^λ/b, ξ = τ/10⁵, a = ξ/10. Each loss is written as T^x, with
x = ln(loss)/(k ln b), and C, C′ absolute constants.

| loss (line) | true size | x |
|---|---|---|
| N/\|I\| (76), b, d, branches 3dh+1 and factor b (268, 304) | O(b³d) | O(1/(λb)) |
| divisor bound in (2) (116) | N^(O(1/ln ln N)) | O(1/(λ ln b)); only against the 1/50 of (2) |
| §2 inactive lower digits; Fejér log (181, 172) | (C ln 2b)^k · O(ln T) | ln(C ln 2b)/ln b |
| §2 active lower digits (182) | b^(#active) < T^ξ | ξ, charged against the saving |
| §2 carry patterns (224) | 2^(L−k+1) | ln 2/(λ ln b) |
| §2 offsets and l (236) | (C′ ln 2b)^(L−k) · O(ln T) | ln(C′ ln 2b)/(λ ln b) |
| §2 2^(τℓ/2) inside (2/b)^(τℓ/2) (296) | | τ ln 2/(800 ln b) |
| §4 carries (401) | 11^(16(L+1)) | 16 ln 11/(λ ln b) ≈ 38.4/(λ ln b) |
| §4 indicator expansions (428) | (C ln 2b)^(16L) (C ln 2N)^16 | 16 ln(C ln 2b)/(λ ln b) |
| §4 four moving majorants (443) | (C ln b)^(4L) (ln N)⁴ | 4 ln(C ln b)/(λ ln b) |
| §4 pieces (479) | T^(6+o(1)) | none: only the discard NT^(−2) |
| §4 multipliers q, s, s′, C (471–496) | T^(O(ε+μ)) | absorbed by A |
| §4 2^(ξk) in (2/b)^(ξk) (524) | | ξ ln 2/ ln b |

Case 1 gives (1) ≤ T^(ξ − τ/1600 + ν(b)) with ν = [ln 2 + ln(C′ ln 2b)]/(2λ ln b) + ln(C ln 2b)/ln b + O(1/(λb)). The
§2 mass is halved because it sits inside the square root of (5) (lines 305–307). Case 2, from |E f| ≥ T^(−ε): four
van der Corput steps give 16ε. Writing μ(b) = [38.4 + 20 ln(C ln 2b)]/(λ ln b), the chain (11) → (10) → (9) → (19)
multiplies 16ε + μ by an absolute constant A. The contradiction needs A(16ε + μ) + ξ ln 2/ ln b + O(1/(λb)) < ξ − 2a =
0.8ξ. **Order of choices:** τ; then λ, k, ξ, a; then ε = ξ/(100·16A), i.e. η = λε(1 − o(1)); then b₀. **Threshold:**
for τ ≤ 1/10, b ≥ b₀(τ) with ln b / (38.4 + 20 ln(C ln 2b)) ≥ 2.5·A·10⁷/τ² (case 2 binds; case 1 needs only about
10⁵/τ²). That is, ln b₀ ≍ A·τ⁻² ln ln b₀. Every loss depends on b and τ only, never on S, the c_j or the class, so
η(τ) is chosen before b and the total is far below N^(η/2) once b ≥ b₀. The sequence form of lines 93–97 gives
exactly ∃η ∃b₀ ∀b ≥ b₀ ∀S, c (I re-derived the negation). The "11^(16(L+1)) = T^(o(1))" of line 401 is correct, but
o(1) here means 38.4/(λ ln b). That has to be below about 10⁻⁵τ, which is what pushes b₀ to exp(10⁹-ish·τ⁻²).

## 3. The central mechanism (re-derived)

**Exhaustive cases.** |S ∩ [0, k)| < ξk or ≥ ξk (lines 176, 361). |S| ≥ τL is used only in case 1 (lines 271–278):
after losing < 3k + 2ℓ ≤ 3.02k ≤ 0.0302τL positions, some block of length ℓ = ⌊k/100⌋ starting at index ≥ 2k has
≥ τℓ/2 active positions and is followed by a full block. Case 2 uses only its own hypothesis. τ may be small because,
after differencing, the phases are linear in the digits of the inputs and each digit costs O(log b) (§1, lines
159–165). The only quadratic-phase ℓ¹ cost is b per active digit on fewer than ξk bottom digits in case 1, i.e. T^ξ,
and the saving T^(−τ/1600) beats it because ξ = τ/10⁵.

**Case 1, the actual slope.** Re-derived: (4) through (8); the Taylor discards; β = 6pd²hn/(NT); G_t; and the carry
linearisation A_i = 2c(w_i + δ_i), which uses (x − bκ)² ≡ x² mod b. Then (7) → (8) by multiplying by h (m·hα ≡ m·t,
tolerance hT^(−3/20) ≤ T^(−1/10)). The slope t = {3dhz₀²} on branches j < 3dh + 1. Along a branch, consecutive roots
are ≥ 6dh/(bN) apart in t, since n ≥ N/b. A piece has length T^(2/3)/N, so it holds ≤ 2bT^(2/3)/h roots, and m·t + B
moves by ≤ 3T^(−0.28) across it. Hence the root count on a branch is ≤ O(bN/h)·|E_j|. This is how the actual
distribution of the slope enters: as an upper density against Lebesgue measure, branch by branch, with no model slope.
My Lipschitz constant for B_j is pdh/(Tz₀) ≤ T^(1/10+o(1)); the text's T^(3/20) is an overestimate. **Four corners:**
m·t = (X- or Y-only terms) + U(X)Y/D² + V(Y)X + (integers). The alternating sum leaves (U(X) − U(X′))(Y − Y′)/D²
modulo 1 (exact check in `C/ids.py`). |numerator| ≤ (D − 1)², so ‖·‖ ≥ 1/D² unless the numerator is 0. Also
12T^(−1/10) < T^(−1/50) = D^(−2). The probabilities are Pr(U = U′) ≤ max Pr(U = u) ≤ (2/b)^(τℓ/2) and
Pr(Y = Y′) = 1/D. The box inequality (E g)⁴ ≤ E□g then gives |E_j| ≤ T^(−τ/800+o(1)), uniformly in the frozen digits.
The X block moves m only at digits i₀ … i₀ + ℓ − 1 (reverse order, line 53), and t only at depth i₀ ≥ 2k, so the
Lipschitz term moves by ≤ T^(0.15−2). Correct.

**Case 2.** (13): checked exactly (2,000 random cases), with remainder d³H_J³ ≤ T^(300+o(1)). A borrow into position
L happens only when (n + dH_J)³ mod N < d³H_J³, which is controlled by (2) at P = N with |w| ≤ T^(102). (14): the
Möbius sum over J ⊇ I₁ ∪ I₂ vanishes unless I₁ ∪ I₂ = {0,1,2,3}. Summand index sets have size ≤ 2, so only the three
disjoint pairs survive, each as a cross term 2D·D′ (checked exactly). The carries enter only through 2v_JB_J + v_J²,
which is linear with pattern-fixed coefficients. A moving×moving product has index union of size ≤ 3 and vanishes.
So the phase is linear in the digits of A₃, C₀₃, C₁₃, C₂₃, with the A₃ coefficient fixed and the C_i3 coefficient
fixed + 2c_jD_(uv), {u,v} = {0,1,2}∖{i} (15). The indicator for each (vertex, piece) is a function of one sum
< 11M + 10 < 16M, expanded on ℤ/16M with ℓ¹ mass O(log M). Its characters factor into fixed real twists on each
input piece, so no dependence on n or r enters the frequencies. The §1 majorant survives a fixed real twist (shift
≤ 1/2 in the geometric sum), including at the radix-N bottom (high part ⌊m/N⌋, cost O(log N) once). (16), (17)
re-derived: e(m_A A₃/N²)·∏_i e(m_i C_i3/N²) = e(θ_n r² + γ_n r) exactly, with θ_n, γ_n as in (17). **The n-dependence
of the four frequencies:** m_A is fixed. m_i(n) depends on n only through F_uv(n) = ⌊6d²nh_uh_v/N⌋, because the band
digits of C_uv are the low digits of F_uv (that is the middle-position use). So m_0 ← F₁₂, m_1 ← F₀₂, m_2 ← F₀₁; all
are constant on the T^(6+o(1)) pieces of the three floors, and none depends on r. The offsets are fixed before
averaging in n, so the frequency is not chosen per root (lines 465–466). **(18)–(19):** (11) is re-derived, including
partial summation on classes mod q. (10) on a piece of length ≥ NT^(−8) gives ‖s·3dqm_A/N²‖ ≤ T^(−84+o(1))/N² < 1/N².
On the 1/N² grid that forces integrality, so multiplying (18) by s removes the n² term on every piece (m_A is global).
(9) on each piece then gives (19) with T^(−92+o(1))/N. (9) and (10) re-derived: hits ≤ q + qΔ/σ + Pσ + PΔ.
**Counting (the "exceptional set" NT^(2a−ξ)):** (F₀₁, F₀₂) are monotone, giving ≤ T^(3+a+o(1)) groups with m₁, m₂
fixed in each. Subtracting (19) and multiplying by N gives (20). F₁₂ < T^(6+o(1)) < b^(7k), so m_0 − m_0′ ∈ b^(L−7k)ℤ
and C h₀(m_0 − m_0′)/N lies on the T^(−7) grid with distance ≤ T^(−92): exact. So m_0 mod N takes
≤ gcd(Ch₀, N) ≤ T^(a+o(1)) values per group. A group spans ≤ N/(6d²h₀h₁) + 1 roots, so F₁₂ ranges over ≤ 1 + h₂/h₀
values. A prescribed m_0 fixes each active digit j < k of F₁₂ up to 2 values (unit c_j), giving ≤ T(2/b)^(ξk)
residues mod T and ≤ T^(3−ξ+o(1)) values. Each value has ≤ NT^(−6+o(1)) roots. The product is NT^(2a−ξ+o(1)), against
≥ NT^(−o(1)) hits. Correct. Uses: unit c_j at line 520; middle positions at lines 388, 476, 510; |S| ≥ τL not at
all (the case hypothesis replaces it).

## 4. Against the record

- **EX.5 (ℓ¹ mass √b per quadratic digit phase).** Met at lines 36–40 and 181–183. The text pays b per active digit,
  but only on fewer than ξk lower digits in case 1. Everywhere else it expands after differencing, where the phases
  are linear in digits (§2 line 229, §4 (14)–(15)) at O(log b) per digit. EX.5's obstruction concerns expanding the
  original factors (and arbitrary factors, i.e. H1), so it is avoided, not contradicted. EX.6's correction already
  scoped EX.5 to that scheme.
- **EX.10 (after two steps the alternating sum is 6rs′n + const, the window longer than n).** Met at (13). The text
  takes four differences and keeps the n-dependent terms C_ij = 6d²nh_ih_j as inputs. The non-constancy that stopped
  EX.10 is the engine here: the digits of C_uv are the moving frequencies (16), and the counting (20) uses them. No
  window is formed (positions ≥ L + 7k of C_uv vanish). No contradiction: EX.10 records the stop of the box-norm
  route, which this text does not take.
- **EX.11 (uniform W(θ) false past 1/3; no positional bookkeeping past L/2 with the known exponents).** The only
  cubic Weyl input is (2): j ≤ T, q ≥ N/(6T), saving (T/N)^(1/4) ≤ T^(−100), needed only at T^(−1/50). This is
  consistent with Theorem C (the true size can be q^(−1/3) < q^(−1/4)). Corollary D′ concerns corollaries of the
  Weyl-sum-times-ℓ¹ scheme of EX.6, which the text does not use, so it does not apply. The claim at line 41 ("no
  assertion improving the uniform cubic Weyl exponent") is correct. Text and record agree; the record's (O1) sentence
  ("a cubic Weyl saving at the high levels would give it") names one sufficient route, not a necessary one.

## Slips (none of substance)

1. Lines 14–18: the quantifiers are in the wrong order (S, c chosen before "there exists η … for every sufficiently
   large b", though S ⊆ [0, L) depends on b). Intended and proved: ∃η(τ) ∃b₀(τ) ∀b ≥ b₀ ∀S ∀c.
2. Line 253: the Lipschitz constant is T^(1/10+o(1)); T^(3/20) is a harmless overestimate.
3. Line 266: the spacing is ≥ 6dh/(bN); "h/(bN)" is a harmless underestimate.
4. Line 13 versus line 70: ⌊(b + 3)/5⌋ = ⌈b/5⌉ only for b ≢ 1 mod 5; fine on admissible bases.
5. Lines 93–97, 401: "T^(o(1))" hides losses of size T^(Θ(ln ln b/(τ ln b))). They are uniform but require
   ln b ≳ 10⁹τ⁻²; the text should state that this is the price.

## What I re-derived, what I only read

Re-derived, with hand arithmetic and the exact checks of `C/ids.py`:

- §1: the length formula and the four intervals, the odd sieve class, (2) (Weyl to the fourth power, q range,
  Fejér), (3), and the digit Fourier majorant;
- §2: all of it;
- §3: (9), (10) and (11);
- §4: (12) through (20) and the count.

Only read: the divisor bound and the Fejér tail as standard facts. Not read: Slopes.lean, check.py, reproduce.sh.

**Weakest step:** the digit-level expansion of §4 (lines 421–451). If any frequency depended on n other than through
F_uv, or on r, the exact congruence (20) and the count would collapse. The text gives this in one dense paragraph,
and no Lean file covers it. I re-derived it and found it correct. The constant A of the multiplier chain is untracked.

**My slips:** a first estimate of the Lipschitz constant (T^(0.1)) was checked against the text's T^(0.15); none else
known. No rule breach; nothing left running.
