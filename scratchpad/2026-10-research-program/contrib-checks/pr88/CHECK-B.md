# PR 88 (`two-lifts`, issue 87): check by referee B

Written 2026-12-18, 19:14 UTC (work 17:50–19:14 UTC). Working files: `contrib-checks/pr88/B/`; all computation on the
M4 in `~/claude/contrib-check-pr88-b/` (at most two processes, nice 19); outputs in `B/m4_outputs.tgz`.

## Verdict

**NOT REFUTED; the foundations I checked hold. No unit end anywhere near m/10.** My job was to try to break the
claim and to re-derive the two-tent test. I did not re-do the exact ledger (354 phase cases, the eight ±2 bounds):
that is referee A's job. So from me: no counterexample, and the analytic steps I re-derived are correct. The
theorem rests on A's exact ledger, which has a 1.1 % margin by the author's own figure.

**Recordable (conditional on A's ledger and on #84 as stated):** for m = b − 1 ≥ 10⁹, with no condition on the
factorisation of m (5 | m allowed), every unit digit x (gcd(x, m) = 1) has J(x) < ⌈m/10⌉ and K(x) < ⌈m/10⌉. #84
is used only for x = ±1 + j·m/H with H = m/gcd(m, x ∓ 1) ≤ 24, 2 ≤ H (H = 1 is Lemma T). #84's size condition
2048(H² + 2)² is at most 684,204,032 < 10⁹ for every such H. The case x ≡ ±2 (mod m/H), H ≤ 8 is closed inside 88
(§4, the progression projected on (1, −4)).

## Gaps and slips found

None that changes the statement. Notes:

1. **(4), 1/√s₂ bound in §4.** "m | s₂H²(4i + j)": if you combine the two congruences by multiplying through, you
   get m | s₂Q²H(4i + j), which is only ≤ s₂H³. The stated H² is still correct, but only by the lcm argument:
   (i + jR) ≡ 0 mod m/gcd(m, s₂Q²) and (4R − 1) ≡ 0 mod m/gcd(m, H) give m | lcm(s₂Q², H)·(4i + j), and
   lcm(s₂Q², H) divides s₂·Q·H ≤ s₂H² because Q | H. For Q = 1 the bound is s₂H. The text should say this.
2. **Zero case of (9).** The text's derivation is right as written: L³t² = N³y² with gcd(L, N) = 1 forces L and
   N to be squares, and only L ∈ {1, 2} survive §2, so L = 1, N = c², n = −c². Then
   (x³ − Z³) − Z(x² − Z²) = x²(x − Z) gives m | H₀(x − Z). The case logic also holds: for x outside the §4 sets,
   a term with H₀ ≤ 24 (c = 1) or H₀ ≤ 8 (c = 2) cannot have a zero parenthesis, so (10) applies to it.
3. **(9) ⇒ t² ≥ Δ.** This holds for both signs of n only because Δ > 0 is required: the branch
   L³t² ≤ N³y² − M/r would allow small t, and Δ > 0 makes it empty. The text says "for Δ > 0", which is
   correct, but it gives no reason. Recommend one line.
4. I wrote FIRST.md after reading PROOF.md, not before (a deviation from the brief's order).

## (c) Foundations re-derived

- **(1), the two-tent test.** B > 0 forces 1/M < z < 1 − 1/M ⊂ (1/b, 1 − 1/b), which is Lemma A(ii). Here
  z = {F/m + εs/m} is XII15's z′, and A − j = t satisfies −z′ < t < 1 − z′, which is Lemma A(i) with j′ = j
  (g = 1). U(Rj/m) > 0 puts the address in the interior of Lemma B(d)'s arc, since w + h = .099999 < .1 − 5/m.
  So Lemma A gives the collision that Lemma B(b) forbids, and G(k) ≡ 0 on the cube window. At most two j
  contribute, and the Fejér window 2T − 1 ≤ E − 6 fits inside the window at both ends.
- **(2).** The twisted periodization has modes B̂(α + q)e((α + q)v) with α = nR/m. B(z)e(ξz) on [0, 1) is
  continuous and periodic because B vanishes near 0 and 1, so its coefficients are B̂(l − ξ). The phase is
  (ξ + l/m)F. Its quadratic part mod 1 is (l + nR)X/m, and its linear part (ξ + l/m)X/m depends on the integer
  in ξ. Confirmed.
- **Shift identity (3).** B̂(ξ)B̂(l − ξ) = e(−l/2)H(ξ)H(l − ξ), and Σ_ξ over α + ℤ is the l-th coefficient of
  B(z)e(αz)·B(z)e(−αz) = B², so the sum does not depend on α. I integrated by parts myself:
  2∫₀ᵃ(1 − t/a)²cos(2πlt)dt = [1 − sinc(2al)]/(π²al²), and Y₀ = 2a/3. Also Y_l ≤ 1/(2π²a²l²) because
  |sin 2πal| = |sin πl(1 − 2a)|. Numerical check (`dirs.py`, α ∈ {0, .123, .5, .77}, l ∈ {0, 1, 2, 5}):
  agreement to 9 digits.
- **Reduction to ten directions (§2).** This is my own floating-point re-derivation, not a proof. I computed u,
  D₁, v, K and C from the trapezoid and tent transforms, took the contribution's (5) = 6777 ppm, and iterated
  (7) with exact gcd(k, r) and (6). Origin 11,667 ppm, C 883 ppm (text: 886). Rounds: 18 directions with
  D² = 234; then 11 with 42; then 10 with 36, stable. The caps for L = 1, N = 1…9 are
  24, 16, 12, 8, 6, 4, 3, 2, 1, plus (2, 1) at r = 1. This is exactly the table in §2. (μ: mine 4007 / 8935 /
  10000 / 10059 ppm, the text's 4004 / 8884 / 9977 / 10037: theirs is slightly lower, as rounding up should give.)
- **What each direction means.** On a line (L, ±N) with denominator r, m | r(Lx² ± N). So the ten directions are
  x² ≡ ∓N (mod m/r) and 2x² ≡ ∓1 (mod m) (r = 1). Only (1, 1), (1, 4) and (1, 9) can have a zero parenthesis.
  (1, 9) (x ≡ ±3) is closed at full cost in §3 (ratio .945951 by the text). (1, 1) and (1, 4) leave
  x ≡ ±1 (mod m/H), H ≤ 24, which goes to #84, and x ≡ ±2 (mod m/H), H ≤ 8, which goes to §4.
- **What closes ±2.** §4 works on a progression of step Q = m/gcd(m, X − Z³), with Q | H ≤ 8. It projects on
  (1, −4): m | H(x² − 4) gives m | H(1 − 4R). Every frequency off that line has 4i + j ≠ 0 and
  1/√s₂ ≤ B₀(2√|i| + √|j|)/√M (see note 1). The positive main term w − p/4 comes from integrating over one
  whole period of the subtracted factor. I did not recompute the two margins (.022966 vs .029496;
  .027375 vs .042996).
- **The (8) bound.** Orthogonality over the d classes, then the sine bound on each class's geometric sum, gives
  d²/(4T²δ²). With δ = ‖dβ + η‖: if d is odd, δ = |t|/m; if d is even, 2δ ≥ ‖t/m‖, so δ ≥ |t|/(2m).
  Confirmed.

## (a) Attack at 10⁹ ≤ m ≤ 10¹⁰: no long unit end

**Digit code.** `ends.c` takes the [C12] definitions as quoted in XII15 §1. It produces digits by recurrences,
with the cube in exact 128-bit arithmetic via G(k) = m²F(k) mod m³. Checks:

- Against brute force from the definitions (long division for the high digits, b-adic inversion for the low
  digits, `verify.py`): every digit of every m ≤ 90 plus 300 random (m, x) with m < 3000. 4,284 cases,
  **0 mismatches**.
- Against the exact-run data file, all digits at b = 1005, 1049, 504269 and 999929: exactly the 14 listed long
  ends, with identical lengths.

**Moduli: 38, from 10⁹ to 10¹⁰.**

- primes 10⁹+7, 5·10⁹+29, 9999999967
- powers 2³⁰, 2³³, 3¹⁹, 10⁹, 10¹⁰
- 9·2²⁷, 9·2³⁰, 9·7·2²⁶
- squares 31627², 99991²
- highly composite 1102701600, 2205403200, 6983776800, 1470268800, and smooth 9378729360
- 2P, 3P, 4P, 5P, 6P, 7P, 8P, 9P, 12P, 16P, 24P, 36P, 48P, 2¹⁰P, 2²⁰P
- 10⁹ + 1, + 2, + 3, 2¹²·3⁵·1009, 1009·1000003

**Units tested at each modulus:**

- every unit Z + a·m/h + δ with Z ∈ {±1, ±2, ±3, ±4}, h | m, h ≤ 64, every a, |δ| ≤ 2
- every unit near a·m/h, h ≤ 12 (this covers m/2 ± 1, m/3 ± 1, m/4 ± 1)
- all solutions (capped) of Q·x³ ≡ τ (mod m) with Q ≤ 4 and |τ| ≤ 64, which includes the cube roots of ±1 and ±8
- square roots of c for |c| ≤ 16
- the ten directions: L·x² ≡ c (mod m/h) with L ∈ {1, 2}, |c| ≤ 9, h | m, h ≤ 24, lifted to m
- 8,000 to 30,000 random units

That is ≈ 877,000 exact (J, K) evaluations, a few repeated between runs.

**Longest unit end found: 99,822 = 0.0000998·m (= 3.16√m)**, a random unit at m = 1000008704 = 2¹⁰·976571,
x = 229377143. **That is about 1/1000 of the bar m/10.**

| Family | Longest end |
|---|---|
| x ≡ +1 (mod m/H) | 2.19√m |
| x ≡ −1 (mod m/H) | 2.54√m |
| x ≡ ±2 (mod m/H) | ≤ 2.40√m |
| x ≡ ±3 (mod m/H) | ≤ 2.43√m |
| Q·x³ ≡ τ | 2.63√m |
| the ten directions | 2.72√m |
| random | 3.16√m |

At every one of the 38 moduli, the structured units behave like random ones, about 2.2–3.2√m.

## (b) Below the threshold: unit long ends exist only at m ≤ 900

- **Exhaustive, every unit of every m from 8 to 20,000 (5 | m included).** The largest m with a unit long end
  is **m = 900** (x = 31, K = 91 ≥ 90). The others near the top are m = 783, 758, 741, 717 and 631. I list 1,814
  unit long ends for 200 ≤ m ≤ 900: 1,643 at J and 421 at K (some digits have both).
  - They are generic digits, not of the hard shapes. For almost all of them the smallest H with x ≡ ±1, ±2, ±3
    (mod m/H) is large.
  - These are birthday fluctuations: at m < 10³ the bar m/10 is only about 2–4√m.
  - Above m = 1,000 the largest unit end is 0.090·m (m = 1085). It falls to 0.044·m at m ≈ 5,000 and to
    0.018·m at 20,000.
- **The exact data** (`elines_1001_1e6.txt`, b to 10⁶, 5 ∤ m, column 1 is b) has **no unit digit** among its
  80,025 long ends, and the exact run to 1.6·10⁷ lists only non-unit classes.
- **Structured and random samples at 24 moduli from 10⁷ to 9·10⁸.** Shapes: primes, 2²⁴, 2²⁷, 2²⁹, 3¹⁷, 9·2²⁰,
  9·2²⁴, 27·2²⁵, P², 720720·14, 735134400, 10⁸, 3P to 48P and 5P. Families as above, 8,000 random units each,
  226,879 digits. The longest end is 0.00088·m (2.80√m, m = 10000019). No family comes near m/10.

So the threshold 10⁹ is an artefact of the analytic ledger, not a feature of the data. Unit long ends stop at
m = 900. Empirically, then, the open range 16·10⁶ < m < 10⁹ holds no unit long end at any modulus I sampled.
This is a control, not a proof.

## Not checked

- The exact ledger: the 354 phase cases with worst ratio .989243, the eight ±2 progression bounds, the constants
  in (5), and the tail bounds of §5 (referee A).
- #84 itself (its own PR).
- XII15 lemmas beyond the hypotheses I used.
- Alias.lean: not read in detail, not compiled (referee B does not compile).
- The contributed scripts: read only to the extent PROOF.md cites them, not run.

## Runs and rule compliance

Every M4 process was started detached with its PID recorded:

- jobs 1 (84319), "all" (84320), 2 (84699), 4 (86210) and 5 (86721) all finished;
- job 3 (85267) was stopped by its PID at 18:34 UTC and replaced by job 4.

At 19:13 UTC nothing of mine was running on the M4 or on ivory. No /tmp use; no eventeo; no Lean. Two short
Python helpers did run on ivory, each a few seconds and niced:

- a one-off text edit of `dirs.py`;
- one `analyze.py` pass over a partial output.
