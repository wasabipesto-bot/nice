# Referee C (third reading): the synthesis at 10¹⁴ as one argument (pull requests 60, 62, 64, 66, 68, 70, 72)

Written 2026-12-18 (started 05:56 UTC, finished 06:14 UTC by `date -u`). Working files: `contrib-checks/pr72/C/`
(`binding.py`, `controls.py`, `controls2.py`, `controls3.py`, `controls3b.py` and their outputs `*.out`); all runs on
the M4 in `~/claude/contrib-check-pr72-c/`, one process at a time, `nice -n 19`, standard library only. Nothing was run
on ivory beyond a syntax check and text edits; nothing under `/tmp`. Contributed programs were not run or copied.
The A and B reports of 64–72 were read only after the sections above "Against the earlier reports" were settled.

## Verdict

**THE CHAIN HOLDS AS RECORDED.** Every leaf of the case tree below has a closing statement whose hypotheses hold at
that leaf, at the threshold used; the three re-proofs inside `joint-cutoff` §5 read as proofs; Proposition 5′ of
XII15 and Theorem L₀ / Proposition L′ of XII16 use no size of m beyond what 10¹⁴ supplies. No gap found. The
tightest inequality of the chain at 10¹⁴ is one nobody reported: the unit diagonal exclusion of `joint-cutoff` §3 at
Q = 1, r = 5, which holds with a relative margin of 1.8 % (rigorous).

**Statement that may be recorded.** *For every base b with m = b − 1 ≥ 10¹⁴ there is no nice two-run number
n = [a]^u[c]^v.* Inputs (form and threshold as used):
[C12] (XII2 §0) and XII5 §0, Lemma 1(c) (any m); XII14 Proposition V (any m); XII15 Lemmas A–H, R′ and the proofs of
Propositions 1–3, 7 (no size condition), Proposition 5′ (its algebra; only m ≥ 9 and ⌈m/10⌉ > 7), Lemma T (m ≥ 9),
Proposition 6 (m ≥ 10¹²); XII16 Theorem B′ and Proposition 6 (N ≥ N_min), Theorem L₀ and Proposition L′ (m ≥ 1.02·10¹⁰),
[C3], [C4], [C8], [C9] (P ≥ 4.42·10⁷); C12.35–C12.41 (rows 2^e, 3^e, 4·3^j, 9·2^i, 3·2^i, thresholds < 5·10⁷);
#62 = C12.46 (2^i3^j, i, j ≥ 3, 1.6·10⁷ < m < 10¹⁶) and #60 = C12.45 (same, m ≥ 10¹⁶); #64 §§1.2–4 with §1.1
replaced by `joint-cutoff` §5 (R ≤ 22, N = √m ≥ 10⁷, bar m/10 only); #66 Lean theorem `nine` (R ≥ 50,000·H, here
7 ≤ H ≤ 10,560); #68 §§1–4 for m = 7·2^i, i ≥ 44, with the parameters of `joint-cutoff` §5; `joint-cutoff` §§1–5
(its block lemma is #70's, re-proved in its §1).

## 1. The chain, top down, at m ≥ 10¹⁴

Let n = [a]^u[c]^v be nice, a ≠ c, a ≠ 0. H := m₆ = m/(2^{v₂}3^{v₃}).

**Leaf 0: 5 | m or m ≡ 2 (mod 4).** XII14 Proposition V (no size). Closed.

**Reduction to a long digit.** [C12]: u + v = ⌈b/5⌉ > m/5, u ≤ K(a), v ≤ J(c). The longer run has length > m/10,
hence ≥ ⌈m/10⌉, and its digit x satisfies 1 ≤ x ≤ m − 1 (J(0) = 0, J(m) ≤ 1, K(m) = 2, XII5 §0) and has an end
≥ ⌈m/10⌉ ("long"). Pure arithmetic (needs m > 20).

**Leaf 1: x a unit.** `joint-cutoff` §3 (no congruence needed). Read in full: pass 1 (table row g = 1) gives a primitive
QX = mA + τ, Q ≤ 60, |τ| ≤ 300; the six rows cover {1..60} × {1..300} (rows 1–3 projection, rows 4–5 the two pairs
(4,4), (5..7,5..7), row 6 the zero-mode/resultant test with J = 18: 18³·7³·13·(13² + 7²) = 5.7·10⁹ < 10¹⁴); hence t/Q
is a rational cube with denominator e³ | Q ≤ 7, so t/Q ∈ {1, 8}; (1, 8) by the refined Lemma E; (Q, Q) with Q ≥ 4 by rows
4–5; so Q = |τ| ≤ 3 on the line ±(1, −1). The diagonal test leaves r ∈ {1,2,3,4}, {1,2}, {1} (recomputed exactly,
§2 below) — the same lists as XII15 Proposition 5. **(c) Proposition 5′**: I read its proof (XII15 §9.3): it is pure
divisibility algebra (Q | m, x ≡ Z mod m/h, the 2- and 3-adic cases) plus Lemma T (m ≥ 9, ⌈m/10⌉ > 7); no step uses
the size of m. Its "m ≥ 2·10¹⁷" is inherited from Steps 1–2 and Propositions 4–5, which `joint-cutoff` §3 replaces.
The resulting digits Z + a·m/h, h ∈ {2, 3, 9}, are closed by Proposition 6 (m ≥ 10¹²). Closed.

**Leaf 2: x not a unit, 5 ∤ m, m ≢ 2 (4).** g ≤ 10 by the square period; g ∈ {2, 6, 10} impossible (4 | m and x even
⟹ 4 | g), 5 impossible; so g ∈ {3, 4, 7, 8, 9} with d₊, t-divisibility from XII15 Lemma G (I re-derived each).
`joint-cutoff` §2 pass 1 and §4: I enumerated the box Q ≤ 7, t ≤ 13 myself (`box.py` → `box.out`): after the projection rows exactly 57 pairs
remain besides the eleven kept triples (13, 19, 6, 6, 13 for g = 3, 4, 7, 8, 9), none has t²/(Q²g) a rational cube
(the cube cases (4,Q,2Q) for Q = 3..6, (3,1,9), (9,3,9), (9,4,12) all fall in projection rows), and the five J values
follow from the stated zero modes and costs (38.1, 24.3, 10.1, 8.5, 7.6 ≤ 39, 25, 11, 9, 8); every resultant bound
is ≤ 2.3·10¹² < 10¹⁴. The eleven triples are exactly the eleven classes (3;1;9), (4;1;8), (4;1;16), (4;2;16), (7;1;49),
(8;1;64), (9;1;27), (9;1;54), (9;2;27), (9;2;54), (9;3;27), with gcd(Q, A) = 1. So x is a class digit.

**Leaf 3: H > 10,560.** XII16 Theorem L₀ + Proposition L′. **(d)** I read where the threshold enters: Step 2(b)
needs m > 10·H\*² (1.017·10¹⁰); Theorem B′ needs N ≥ N_min; the Step 4–6 inequalities need m ≥ 1.53·10⁸; L′ needs only
S = m/H > 110 (true at 10¹⁴ with room) and its H\*\* = max(⌈N_min/g⌉ − 1, ⌊11c₁ + 0.6⌋) does not depend on m. So
**10,560 is still the right constant at 10¹⁴** (ledger lines 3–18 of XII16 §10; only lines 1–2, the cited [S], needed
2·10¹⁷, and [S] is now replaced by Leaves 1–2). L′'s H\*\* = 11,201 for (7;1;49) is harmless (Step 5 forces m = 7·2^e).
Result: m = G·P, G ∈ {3, 4, 8, 9}, P prime ≥ m/9 > 1.1·10¹³ > 44,184,955, closed by [C3], [C4], [C8], [C9] (whole-base
statements, any P above their thresholds). Closed.

**Leaf 4: H = 1** (m = 2^i3^j; i = 1 is Leaf 0). i = 0: 3^j (C12.3x, j ≥ 16; here j ≥ 30); i = 2: 4·3^j (j ≥ 14);
j = 0: 2^i (i ≥ 24); j = 1: 3·2^i (i ≥ 23); j = 2: 9·2^i (i ≥ 21); i, j ≥ 3: #62 below 10¹⁶, #60 from 10¹⁶. Each is a
whole-base statement used inside its recorded range (thresholds as in XII16 §7, all < 5·10⁷ ≤ 10¹⁴). The partition is
exhaustive. Closed.

**Leaves 5–7: 2 ≤ H ≤ 10,560, hence 7 ≤ H** (prime to 30). G·P shapes are impossible (P ≥ m/9 would divide H).
In the L₀ table: (3;1;9), (4;1;8) need H = 1; (4;1;16) only 4P; (8;1;64) none; (7;1;49) only m = 7·2^e (Step 5: H = m/S
with Π = {2, 7}, so also 3 ∤ m). What is left, and nothing else:

- **Leaf 5, g = 9 (all five classes, any shape with 9 | m).** #66 `nine` with R = m/(9H): R = 2^e3^{f−2} > 1 (as
  m > 9H), so 2 | R or 3 | R; x odd if R even; 6 invertible mod H; X = 27y³; R ≥ 50,000·H because
  9·50,000·10,560² = 5.018·10¹³ < 10¹⁴ (it would fail at H = 31,886: L′ is needed). The class input comes from Leaf 2,
  not from [S] at 10¹⁶. I checked the size-dependent steps of `nine` by hand: 4096C ≤ D ⟺ R ≥ 49,152H; iC ≤ 2D ⟹
  6Hi ≤ R; l + 2R − a < H + R/3 + 2R < 3.15R ≤ m/20 (m ≥ 63R as H ≥ 7). Then J, K ≤ ⌈m/20⌉ + 5 < ⌈m/10⌉ by XII16 (E).
  Single-digit statement; closed.
- **Leaf 6, class (4;2;16)** (any e ≥ 2, any odd cofactor). Re-proof (b1) in `joint-cutoff` §5, read as a proof: the
  zero-mode test at the bar .1 (D = .612 ≤ p − c = .625; w + h = .399 < .4 − 20/M; my rigorous cost ≤ .0070821, zero
  mode .119, .5294/μ ≤ 4.7303 ≤ J = 5; resultant 5³·2³·16·512 = 8.2·10⁶ < 10¹⁴) gives l³ + n³ = 0, line ±(1, −1),
  r ≤ ⌊4.7303²⌋ = 22; with RX ≡ 4x (mod m), m | 4r(X − 4x), the exact input of #64 §1.2 with 361 replaced by 22.
  §1.2: m | 32r(y − ε), R | 8r and R odd ⟹ R | r ⟹ R ≤ 21 (I re-derived X − 4x = 2mA − 8(y − ε)). §2: H = 2R² ≤ 882,
  |δ| < 9/N ⟸ 24H + 12 + 8/m < N = √m ≥ 10⁷; step < 9HN ⟸ 28H + 12 < N; span 4(N−H)(N−2H) > m. §3: T | H, 2T | m
  (3 | P at R = 3), |d| ≤ m/18, change 4b/(9m) < .45, target error 9H/N + 9/N + 2/m < .03. §4: R = 7: 9·98/N < 10⁻⁴;
  R = 1: the leftmost 400/N of an intersection of length ≥ .01 lies inside the real arc, target error 18/N against
  margin > 180/N; the residue table of §4.1 is independent of m. Every square and cube position used is
  ≤ m/16 + 3H + 100N < ⌈m/10⌉ − 5. This proves only "no end ≥ ⌈m/10⌉", which is all the leaf needs. Single-digit;
  closed.
- **Leaf 7, m = 7·2^i (i ≥ 44, since 7·2⁴³ < 10¹⁴ ≤ 7·2⁴⁴), the longer run's digit x.** Its class is (7;1;49) or
  (4;2;16) (Leaf 6). **(a) Pairs:** for g = 7 the closing statement is #68's *pair* theorem "a nice [a]^u[c]^v has no
  run ≥ m/10 whose digit has gcd(x², m) = 7", applied to the longer run (length > m/10). It does not need x to be a
  class digit, and the other run's digit is unrestricted: its gcd is read off the square period at .085m
  (g′ ≤ m/(.085m − 4) < 11.8, and at 7·2^i only g′ ∈ {1, 4, 7} occur), which holds for any digit including units;
  g′ ∈ {1, 4} is closed by the cross collision (the long run's cube vs the partner's square, step ±392/m on k ≡ 0
  mod 8, span 49(.098 − 24/M) > 4), g′ = 7 by §3 on both runs (both ±49 mod 7m; equal signs force a = c, opposite force
  a + c = m) and the middle segment (X ≡ 5a³ ≡ ±245 mod 7m — I re-derived (m − a)² ≡ a², (m − a)³ ≡ −a³ mod 7m from
  7 | a, m; gcd(X, m) = 7; span 245(.083 − 9/M) > 7). The other run has length > m/5 − .115m = .085m by §3's second
  implication, so both square windows used exist; a long (4;2;16) partner is excluded by Leaf 6 anyway. **(b2) The
  extension to i ≥ 44** (`joint-cutoff` §5): every relevant square period m/g′ is even, so R is odd; with gcd(X, m) = 7,
  Z = m/gcd(m, q²X) is a power of two, R is a unit mod Z, and the axis and block estimates of `joint-cutoff` §1 apply
  verbatim to the separate square (R coprime to 7 is not needed: v₇(m) = 1). Progression fits: qT ≤ ρm in every row
  (.00004·1 ≤ .0001; .00004·3, .00001·80, .00002·8 ≤ .001); plateaux (my arithmetic): long .712 ≥ .6894 + 14/M,
  short Q = 3 .494 ≥ .4908, Q ≥ 4 .38 ≥ .3672, cross .01 ≥ .00784 + 2g/M, interior .38 ≥ .0049; supports .804 ≤ .805,
  .59 ≤ .595. The margin/cost table (4765/1270 … 70000/52992) I did not recompute (A and B did). Closed.

Every open cell lands in exactly one input at the threshold used. The digit of the longer run is the only digit
needing a statement in Leaves 1–6; only Leaf 7 uses a pair statement, and it is applied where the partner is free.

## 2. The binding inequalities, rigorous

`binding.py` (own code from XII15 §§3–8 and `joint-cutoff` §1): rational arithmetic, π enclosed by Machin with
alternating-series brackets (width < 10⁻³⁵), |sin πy| bounded above by x − x³/6 + x⁵/120 at x = π_hi‖y‖ (1 for ‖y‖ ≥ .49),
Fourier sums to N = 4096 with the XII15 §5 tails 2/(π²βN), 4/(π²β√N), radicals by integer square roots rounded
outward, every term rounded up (costs) or down (margins) at 10⁻⁴⁰; both entries of the minimum in (1) evaluated.

| inequality (m = 10¹⁴ unless stated) | margin (lower bound) | cost (upper bound) | ratio margin/cost |
|---|---:|---:|---|
| joint pass 1, g = 1 ((w−p)λ vs (1)) | .0011865 | .00094193 | **[1.2597, 1.261]** (A's float 1.261) |
| joint unit pass 2, (Q,t) = (4,4) | .012 | .0094859 | **[1.2650, 1.267]** |
| joint diagonal Q = 1, r = 5 (zero mode vs Err′ + line) | .0476575 | .0468047 | **≥ 1.0182** |
| joint diagonal Q = 1, r = 6 / Q = 2, r = 3 / Q = 3, r = 2 | | | ≥ 1.0534 / 1.0453 / 1.0375 |
| joint (4,2,4) zero mode (Leaf 6) | .119 | .0070821 | J: .5294/μ ≤ 4.7303 |
| unit-cutoff diagonal Q = 1, r = 5 at 10¹⁶ | .0476575 | .0460770 | **[1.0343, 1.037]** (A: 3.6 %) |

(Upper ends of the intervals are the referees' float values, since my bounds are one-sided.) Plateau slack at (4,4):
.0003; diagonal plateaux .0005, .0005, .00083. Caps √r ≤ Σ√j·a_j/μ: 10.44, 6.66, 4.998 → r ≤ 10, 6, 4; survivors
exactly {1,2,3,4}, {1,2}, {1}. In pass 1 the block-lemma entry (.000934) replaces A·B₁ = .00785: that is what pays for
the factor 100. All strict.

## 3. Controls from the definitions (three real moduli)

Digits computed from first principles (b-adic digit j of x²/m², −X/m³ via b ≡ 1 mod m, real digits of (x/m)², (x/m)³),
validated against brute-force expansion (positions 3–38, 15 digits per modulus). Moduli: m₁ = 7·2⁴⁴ = 1.23·10¹⁴
(m₆ = 7); m₂ = 2¹⁹·3⁵·9,919 = 3.07·10¹⁴ (heavy-smooth, m₆ = 7·13·109, R = m/(9H) ≥ 50,000H); m₃ = 12·25,000,000,000,003
(generic).

- Units, 150 random per modulus, both ends: a square–cube equality inside the first ⌈m/10⌉ positions in all 900 ends.
- g = 9 at m₂: all 486 class digits by (Q,|τ|) (162 of (1,27), 324 of (2,54); (1,54), (2,27), (3,27) empty, as
  #66's reduction says); 1,944 (digit, start) cases at six starts a in both end windows: the #66 position (k ∈ [a, a+H),
  n from y₀, the hit among n … n+32) gives Z(l) = Z(l + 2R) inside [a, a + m/20) and inside the window in all 1,944;
  largest delay 28.
- (4;2;16) with R ≤ 21: m₁ (R = 1, 7: 6 digits), m₂ (R = 1, 3, 7, 13, 21: 22 digits). R ∈ {3, 13, 21}: the predicted
  two-cube equality C(k) = C(k + d), d = λm/(2T), at |k| ≤ 38, all 32 ends. R = 7: square–cube matches at both ends
  of all digits, near k ≈ 0 or k ≈ λm/16. R = 1: found for ε = +1 at k = λ(m/16 − 1); for ε = −1 (x = m/2 − 2) only by
  a long scan: m₁ low end cube 1,961,421 with square position 7,697,690,926,007, i.e. inside the 100√m allowance
  above m/16; high end 4,386,511 / 7,696,575,866,688; m₂ low end 3,097,493 / 19,194,195,163,939 (again inside the
  allowance); m₂ high end cube m/16 + 4,380,721, square 19,194,199,217,017 (inside the allowance). All within m/16 + 100√m < ⌈m/10⌉.
- gcd 7 at m₁: the two (7;1;49) digits (they sum to m); 240 partners (80 units, 80 gcd 4, 80 gcd 7), both
  orientations: the cross collision (seven's cube vs partner's square in the first .085m) exists for every unit and
  gcd-4 partner (640/640); for gcd-7 partners only 86/320 within 20,000 positions, as expected (the proof does not use a
  cross collision there); the pair of the two sevens has one at cube 7, square 4.1·10¹².

## Against the earlier reports

Read after the above. A and B of pull request 72 reach the same cell assignment and the same recordable statements;
our numbers agree (A: pass 1 ratio 1.261, (4,4) 1.267; B: (4,4) 1.28, fours cost .00701). Two additions here:
(1) none of them gives the margin of the 10¹⁴ diagonal exclusion: it is 1.8 % at Q = 1, r = 5 (A's 3.6 % is the
10¹⁶ figure of #70; at 10¹⁴ the √m/T part of Err′ is ten times larger); it is still strict; (2) the controls show
the R = 1 square–cube matches of #64 land inside the 100√m allowance at real m ≈ 10¹⁴, so that allowance is used, not
decorative. No disagreement.

## Not checked

The finite tables and enumerations (#64 §4.1 table, #62 bridge, #60 intervals, Proposition 6 table, the cited cofactor
and row theorems), the Lean files, #68's margin/cost table at 10¹⁴ and the non-unit second-pass rows (A and B did),
XII8 Lemmas 1, 3 (middle segment), XII15 Lemmas A–H themselves (taken from their readings).
