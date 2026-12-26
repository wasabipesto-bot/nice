# Check B of pull request 174 (`short-periods`)

State (13:02 UTC): complete. Verdicts unchanged by the data. Run 1 and run 2 both read once (markers present); outputs in `B/run1-all.txt`, `B/run2-all.txt`; nothing of mine runs on the M4 or on ivory.

## Gap or counterexample first

None found. No step of the written proof fails on my reading; no exact datum contradicts any statement or any
finite intermediate lemma (data below). The one thing the text does not give is a number: K (and kappa, and every
"sufficiently large b") is an existence statement only, as the text itself says (lines 32-34).

## Verdicts

| Statement | Verdict |
|---|---|
| 2 <= s <= 7: m n <= K b^(1/3) B, one absolute K | proved as stated (K not a number) |
| s = 1: m n <= K b^(1/3) B = K b^(4/3) | proved as stated (follows from the power saving plus finitely many b; K not a number) |
| s = 1: m n <= b^(4/3 - kappa) for b >= b_0, some kappa > 0 | proved as stated (kappa, b_0 not numbers) |

## The object, emptiness, citations

(a) The object is our (W\*) at e = 1 exactly: the window floor((xB + y)^3/(bB^2)) mod B, X in [B, bB), Y in [0, B),
n >= 2, constants per column, no fibre hypothesis (lines 13-25). (b) Since only the EXISTENCE of K is claimed, the
claim restricted to any finite set of (b, s) is empty (take K large); it has content only as b grows. The power
saving at s = 1 is asymptotic: no finite datum can confirm or refute it. Data can show how large K must be at
least, whether the ratio m n / (b^(1/3) B) drifts upward, and can test the finite lemmas; that is what I did.
(c) Citations, each used inside its hypotheses:
- 172 §2 covering lemma (2) (any set in an interval of length V with Q | Delta on every triple: size <= 2V/sqrt(Q)
  + 2^omega(Q)): used at 174 l. 79-84 (restated exactly), §4 l. 360-364 (q | Delta on pieces of length Wh), §7
  l. 575-576 (fixed value of y^2 + 2rby mod Q, leading coefficient 1, so Q | Delta follows from the triple weights).
  General lemma, no hypothesis on b or s.
- 172 §3 (nonflat / flat triples, consequence 1, eps R <= 1/24): used as 174 l. 85-99, then in §4 (6), (7), §5
  (covers), §6 (spread). 174's restatement matches 172's consequence 1 (12J intervals of length R, 2(J - 1)
  crossing triples, 2^(2/3) N alpha^(1/3) + 8 N eps nonflat). eps R = o(1) is checked at every use (s >= 2 in §4;
  S + rho > 0 in §5; v >= 1 and d = b^(1+o(1)) in §6).
  Nothing else of 172 is used (not its theorem, not s >= 8, not b >= 210). Both referees of 172 found these lemmas
  proved as stated (I read their verdict lines only); my verdict on 174 is conditional on them, and they are
  elementary enough that I re-derived both covering statements while reading.
- C4.21 §1 (trapezoid/Fejer bound for one combined quadratic of reduced denominator q within an arc 1/(2J)): used
  in (5) with J = floor(B/(2C)), C <= omega 4^omega, R = (b - 1)B. The cited inequality does not use s >= 8 or the
  threshold (those enter only its absorption step, which 174 does not use). J >= 2 holds for large b at every s >= 1.
- C4.21 §2 (unit lift at 2 and 3; simultaneous cube count 3^omega (V - U)^2 classes mod bT^2 for two cubes fixed
  mod bT^3): used in §2. The count is general; 174 multiplies by 1 + B/T^2 itself, so C4.21's T^2 <= B is not needed.

## Steps checked (every section read; all 619 lines reached)

- §1 reduction (l. 59-73): no K gives a sequence with n mu -> infinity; bounded b is finitely many cases, s <= 7 is
  fixed along a subsequence; tau(L), C^omega(L) are b^(o(1)). Correct. This is WHY K is not a number.
- §2 (2) (l. 115-164): J(x) identity; one class mod N = bt^2 has <= 1 + B/t^2 points; at p | t the difference
  quotient is a unit (3 times a unit at 3); cube-root counts 3p^(2w) and p^(k - ceil(k/3)) <= d^(2/3); <= 2L/d
  targets when d <= L; unique target when d > L; min(T^2, b^(2/3)) classes; sum over tau(b)^2 profiles. Correct.
  Explicit form I derived and tested: m <= 4 tau 3^omega (b + bT^2/B) + tau^2 3^omega (b^(2/3) + B).
- §3 one digit (l. 175-194): (4) by expansion; T^2 | 3j in the integral case; |z| < t^2/b; j count gcd(3, t) b/t
  <= 3b/t; r count gcd(6j, t) b/t <= 6 gcd(j, t) b/t; sum of gcd(z, t) <= L tau(t); total m <= 4b + 72 b tau(b) when
  T > sqrt b. Correct.
- §3 (5) (l. 196-234): selector (main term 4^omega 2^(-omega) = 2^omega against error < 2^omega: strict, so a
  coefficient exists); reduced denominator exactly q; W/J = b^(1+o(1)), Gamma = b^(o(1)); then
  Z <= b^(o(1)) (b/(BM) + 3 + 1/M). Correct.
- §3 two to seven digits (l. 236-283): Q | q; Q <= b^(3/2+o(1)) from (5) and m > b^(1/4) B; D <= 6bB/m (needs m >= 6Q,
  i.e. s >= 2); 2^omega sqrt(Q) classes per target (I rechecked 2p^(e/2), also at p = 2 with even linear term);
  D sqrt(Q) <= b^(3/4+o(1)) (the case QD > B would give B <= b^(3/2+o(1)), impossible for s >= 2); T | 6ADQ/gcd(Q, b);
  gcd(Q, b) >= Q^(1/(s+1)); T <= b^(2 - 3/(2(s+1)) + o(1)); then bT^2/B <= B for s >= 2. Correct.
- §4 (l. 285-367): k bounds (exponents 5/6 - s/2 + eta < 0 at s >= 2), gap d in [k, 2kh], (6) main term recomputed
  exactly as (6kZ/v)^(1/3) V/N, mu R <= b^(-eta/2); the two alternatives (49/108 < 1/2; -5/36 < 0); (7) with
  coefficient 12^(1/3) < 3; Dirichlet step; triple weights give Delta = ac(a + c)/gcd(a, c) on x^2; determinant
  bound 1/4 < 1; span V <= 2 K_1 v U/B; q | Delta from bB | Delta * 3(y - y0) for all y; m <= 8bB/sqrt(q), Z <= 192;
  final (7) with l <= 2h. Correct. s <= 7 is not used in §§2-4 beyond s being fixed; s >= 2 is used.
- §5 (l. 369-439): cover counting S <= 2 alpha - 2/3; gap (9) gives a cover at S + rho (count
  O(b^(o(1))(1 + b^(-S/2) d^(1/3))) = o(n) rechecked); no-gap case beta <= 2: m << b^(3 alpha - 2 - S/2 + 2 rho) < b^alpha;
  beta > 2: cells of length min(b, b^(S+rho)), exponents 7 alpha/3 - 13/9 + rho, 1/2, 2 alpha - 7/6 + rho all < alpha.
  Correct (when S + rho < 1 the single cell has length b^(S+rho), which is what the displayed bound uses).
- §6 (l. 441-495): sqrt(b)-separated subset; gaps b^(1+o(1)); b^(o(1)) bins of length min(b, n^3)/log b; spread in
  progressions; (10); linear consequence (determinant 1/4); slope 6d(x - x*)/b^2; u = b^2/gcd(6d, b^2) with
  b^(1-o(1)) <= u <= b^(1+o(1)). Correct.
- §7 (l. 497-578): interpolation lemma (Vandermonde D subpower; |E| = o(1) on [0, H) since l lambda < 1; Lagrange
  coefficients O(H^(l-a))/b^(l lambda - o(1))); degree 3: b | Du^3; t^3 <= b^2 D; degree 2: zero or >= 1/t^2 >
  b^(-3/2+o(1)), so t^2 | 3D g_Y, t = b^(o(1)); at most t classes mod b; theta_y = 3(2rby + y^2)/b^2; l = 1,
  lambda = 9/10; b^(1/10+o(1)) residues; each gives <= 2b/sqrt(Q) + 2^omega(Q) = b^(o(1)) columns; n <= b^(1/10+o(1))
  against n >= b^(1/3-o(1)). Correct.

## Slips (none changes a statement)

1. l. 186: "at most 3b/t choices of j" is gcd(3, t) b/t (same bound). 2. Letters reused with different meanings
(D in §3, §4, §7; W as Fejer length and as 8 * 2^omega; J as Fejer length, as ceil(max(1, Z)), as an index set);
harmless but a reader must track them. 3. l. 409-414: the group count is 1 + b^(2 - beta), so the bound is
b^(S+rho)(1 + b^(2-beta)); with beta <= 2 this is the displayed exponent. 4. l. 426: the cells have length
min(b, b^(S+rho)), not "at most b" with b cells' worth of count; the display is right only with this reading.

## The junction

174 covers every b >= 2 and 1 <= s <= 7 with one constant K_174 that is NOT a number (existence only; also kappa and
the threshold at s = 1). 172 covers b >= 210, s >= 8 with 1000. C4.21 at S = 1 covers every b >= 2, s >= 8
(B = b^s >= b^(19/3) holds) with 32000 F, F <= 3/2 for b < 210 (at most three prime factors), so 48000 there.
168 (under check) would cover 2 <= b <= 209, every s >= 1, with 1000. The ranges meet without a gap: s = 7 | 8 is the
boundary between 174 and 172 / C4.21, and b = 209 | 210 between C4.21 (or 168) and 172 at s >= 8. Together
(conditional on 172 as checked) m n <= max(K_174, 48000) b^(1/3) B at e = 1 for EVERY b >= 2 and EVERY s >= 1:
one absolute constant, but not a known number, because K_174 is not one. 174 uses 172 only for its two elementary
lemmas (above), not its theorem; the junction uses 172's theorem.

## The sentence the record may state

For every base b >= 2 and block length 1 <= s <= 7, B = b^s, every (W\*) rectangle at e = 1 (X in [B, bB),
Y in [0, B), |Y| >= 2, constant window per column, any fibres) has |X||Y| <= K b^(1/3) B for an absolute constant K
whose existence is proved but whose value is not computed; at s = 1 moreover |X||Y| <= b^(4/3 - kappa) for some
absolute kappa > 0 and all b beyond an uncomputed threshold (contributed, pull request 174; written; uses the two
covering lemmas of pull request 172 §§2-3 and the cited estimates of C4.21 §§1-2; Lean holds auxiliary lemmas only).
It must NOT state: a numerical K, kappa or threshold; that 1000 holds for s <= 7; conjecture 4; anything about the
actual lists; that the theorem is tested on data (finite data cannot test an unquantified constant).

## Exact maxima and lemma tests

Method: `B/search.c` (on the M4), exhaustive over closed rectangles as described in `B/FIRST.md`: for each pair of
smallest columns, each class of x, branch and bound with a bound that prunes only branches that cannot beat the
best; m = 1 gives B. Validated against all-subsets brute force (`B/brute.py`) at (2,1), (3,1), (4,1), (5,1), (2,2),
(3,2), (2,3): equal maxima 2, 4, 6, 8, 4, 9, 8. Range: s = 1 every b in [2, 200]; s = 2 every b in [2, 24]; s = 3
every b in [2, 9]. Output `B/run1-all.txt` (each line: max m n, its m and n, ratios, one argmax X and Y).

- **Largest ratio m n / (b^(1/3) B) over the whole range: 0.9622, at b = 168, s = 1** (m = 446, n = 2; at s = 1 this
  is also the ratio to b^(4/3)). Next: 0.9449 (b = 4, s = 1), 0.9357 (b = 5), 0.9245 (b = 3), 0.8962 (b = 7).
  So K >= 0.97 is forced by data; nothing here exceeds 1.
- s = 2: largest 0.8860 at b = 24 (m = 736, n = 2, X a progression of step 18); otherwise m = 1 or ratio <= 0.54.
- s = 3, b <= 9: every maximum is the trivial m = 1, n = B (ratio b^(-1/3) <= 0.79).
- Shape: every nontrivial maximum (146 of 199 bases at s = 1, 4 of 23 at s = 2) has n = 2 and X (almost) an arithmetic
  progression; none has n >= 3 beyond b = 5. At s = 1 the nontrivial maxima satisfy m <= 2.66 b (largest m/b at
  b = 168), consistent with (3) m <= b^(1+o(1)) and far inside the explicit one-digit bound 4b + 72 b tau(b).
- Trend: at s = 1 the ratio to b^(4/3) does not grow: on b in [195, 200] it lies in [0.17, 0.26]; the maxima are
  of size about b to 3b, i.e. ratio about b^(-1/3) times a bounded factor, with isolated peaks (b = 168: 0.96;
  b with many small factors give the larger m). This is compatible with the power saving but cannot show it.
- Run 2 (`B/run2-all.txt`), every test 0 failures; every mutant fails somewhere:
  - pairs.c, all column pairs at s = 1 (b <= 120, 287,980 pairs), s = 2 (b <= 14, 63,336), s = 3 (b <= 6, 33,365):
    explicit (2) 0 failures, largest m2/bound 0.0135, so this test has little power (my bound is loose by factors
    tau^2 3^omega); its mutant (B + b + bT^2/B)/8 fails on 157 + 19 + 10 pairs; the bare ratio m2/(B + b + bT^2/B)
    stays <= 0.64. Z per pair = m2^2/(bBM) <= 1.11 (s = 1), 0.67, 0.44: (5) holds with no visible b^(o(1)).
    One digit, pairs with T > sqrt(b) (286,633): m2 <= 4b + 72 b tau(b) 0 failures, max m2/b = 1.05 (weak power);
    mutant m2 <= b/4 fails 3,105 times.
  - tests.py: T1 §2 classes per (target, profile) <= 3^omega d^(2/3): 11,428,481 cases, 0 failures, mutant (no 3^omega)
    1,297,546 failures. T2 identity (4): 4,914 / 0 / mutant 4,553. T3 §6 slope 6d(x - x*)/b^2: 400 / 0 / 400.
    T4a b | Du^3 => t^3 <= b^2 D: 213,140 / 0 / 23,508. T4b nonzero => >= 1/t^2: 5,627,968 / 0 / 286,116.
    T5 Vandermonde integrality: 1,187 / 0 / 774. T6 selector with weights <= 4^omega: 2,986 / 0 / 618.
    T7 cited quadratic count <= 2V/sqrt(Q) + 2^omega(Q): 14,142 / 0 / mutant 6 failures (low margin, but it can fail).
  - Not testable on data: the o(1) statements of §§4-7 (covers, repeated distance, interpolation precision (12)),
    the power saving, and K itself.

## What I re-derived and what I only read

- §1: the reduction re-derived; the two cited lemmas of 172 read in 172's own text and its referees' verdict lines,
  the nonflat-triple count re-derived, the flat-triple and slope-sum parts only read.
- §2: re-derived (J identity, class and root counts, both profile cases, the sum giving my explicit form of (2));
  the simultaneous cube count of C4.21 §2 only read.
- §3: one digit re-derived in full; the selector and the inequality from the Fejer bound to (5) re-derived, the
  Fejer/trapezoid bound of C4.21 §1 itself only read; two to seven digits re-derived (Q, D, root count, T exponent).
- §4: re-derived at the level of exponents and the explicit coefficients ((6) main term, 12^(1/3), Delta weights,
  determinant 1/4, span, Z <= 192); the claim that exceptional intervals sum to o(1) only checked by exponent.
- §5: re-derived (cover step, both no-gap cases, all exponents).
- §6: slope identity, bin count and u bounds re-derived; the "linear consequence" followed, not re-derived in detail.
- §7: interpolation lemma and the integer steps re-derived; the final count re-derived.
All of this is at the level of exponents and o(1) bookkeeping, done in about 13 minutes of reading for 619 lines:
a reading of that speed can miss a subtle error in the o(1) handling, and my "proved as stated" should be weighed
with that. Referee A's exact recomputation is the deeper check.

## Rule breaches of my own

Twice I wrote a clock time into the state line before reading it (12:06 for 12:02, 12:16 for 12:11); both corrected
within a minute from `date -u`. Nothing of mine runs on ivory.
