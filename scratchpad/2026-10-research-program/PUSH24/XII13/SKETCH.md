# XII-13: conjecture 12 for the bases b = 3M + 1, M prime, outside the class pairs: sketch and kill tests

Written 2026-12-14 17:10 UTC, **before any run**. Not a proof. The kill tests and their rules come first; results are
added below each rule after the runs, and nothing above a result is changed afterwards.

Notation: m = b − 1 = 3M, L = ⌈b/5⌉, J(x), K(x) the two ends (`PUSH24/XII2/PROOF.md` §0), X = x³.
𝒦₃(m) = {x = 3x′ : 0 < x′ < M, 3x′³ ≡ ±1 (mod M)} (`PUSH24/XII8/PROOF.md`, Lemma 6).
Hypothesis **(H)**: every digit of 𝒦₃(m) has both ends ≤ E₃(m) (the other prover's statement: E₃ = L − ⌈7m/100⌉).

## 0. What has to be shown

With (H) and Theorem 3 of XII-8 (class pairs, both runs ≥ 7m/100), base 3M + 1 has no nice two-run number as soon as

  **(G) every digit x ∉ 𝒦₃(m), 1 ≤ x ≤ m − 1, has J(x) ≤ ⌈7m/100⌉ − 1 and K(x) ≤ ⌈7m/100⌉ − 1.**

(Then a word with a digit outside the class has that run < ⌈0.07m⌉ and the other run > L − ⌈0.07m⌉ = E₃, which no
digit allows: class digits by (H), the others by (G) again as 0.07m < 0.13m.)

A weaker form is enough, and is what I expect to prove (the difference matters for one class, see §2):

  **(G′)** there is a set 𝒮(m) ⊇ 𝒦₃(m) of digits divisible by 3 such that
  (S1) every digit has both ends ≤ L − ⌈7m/100⌉;
  (S2) every digit outside 𝒮(m) has both ends ≤ ⌈7m/100⌉ − 1;
  (S3) no word [a]^u [c]^v with a ≠ c in 𝒮(m) and min(u, v) ≥ ⌈7m/100⌉ is nice (the middle of the word).

## 1. Kill test KT-0 (the goal itself; rule fixed in advance)

**Program.** `ends.c` of XII-9 (sha256 ffec99b3…; it compiles the unmodified `PUSH24/XII6/bridge.c`, sha256
20209ec8…) in the mode `ends ends 1 25 b`: every digit 1 ≤ x ≤ m − 1 of the base with J(x) ≥ C or K(x) ≥ C,
C = ⌈m/25⌉, with its exact end (probe sieve at cut C, which discards only on an exhibited collision, then the
definitional recurrences). Validation before use: `ends sievetest b b+1 1 25` and `ends ends 1 25` against
`ends brutelist 1 25` on ten bases b = 3M + 1 between 10⁴ and 2·10⁵.

**Bases** (`mkbases3.py kt`): the first prime M ≥ each of 160 equally spaced points of [333,334; 5,300,000]
(m from 10⁶ to 1.59·10⁷; the program's limit is 1.6·10⁷) and of 40 equally spaced points of [33,334; 333,333]: 199 bases.

**Classes recorded** (`kt_classify3.py`): for 3 | x, x = 3x′: y = 3x′³ mod M and the least q ≤ 5 with |q·y|_M ≤ 30 →
(3; q, |t|) (𝒦₃ is (3; 1, 1)); for 3 ∤ x: the least q ∈ {1, 2, 4, 5} with |q·x³|_m ≤ 460 → (1; q, |τ|); M | x apart.

**Rule.**
- (G) is **declared false** if a digit outside 𝒦₃ has an end ≥ ⌈0.07·m⌉ at a base with m ≥ 10⁶. Then I say so at
  once, list the classes, and look for what excludes those words (the middle, as in (G′)), or name the smallest E₃
  for which (G) is true.
- If such digits occur only for m < 10⁶, (G) stands as a statement for M ≥ M₀ above the last such base.
- If a digit with 3 ∤ x has an end ≥ 0.07·m at m ≥ 10⁶, (G′) is false as well (the middle theorem needs 3 | a, 3 | c):
  then the goal as posed needs a smaller E₃, and I name it.
- If the largest non-class end is ≥ 0.06·m at some m ≥ 10⁶, the room under the bar is below 0.01·m: noted, and the
  class concerned goes into 𝒮 (S3) instead of (S2).
- Whatever the outcome: the largest end by class, and every class reaching m/25.

**Result:** §4 (added after the run).

## 2. What I expect, and why (to be revised by the data)

- **3 | x.** The cube digit is 3z + c̄ + carry with c̄ = ⌊(3yk + c)/M⌋ mod 3 (y = 3x′³ mod M, c = ⌊3x′³/M⌋): a coset of
  3ℤ whose phase (3yk + c)/M mod 3 moves at speed 3y/M per position; the square digits lie in two of the three
  cosets. For the class (q; t) (q·y ≡ t mod M) the positions k ≡ k₀ (mod q) form q teeth 3/q apart, each drifting
  3t/M per q positions. Free arc of length 1: for q = 1 an end is collision-free for at most m/(9|t|) positions
  (𝒦₃: m/9; (1; ±2): m/18 = 0.0556·m; (1; ±3): m/27); for q ≥ 2 a tooth is always in the squares' arc: ends o(m).
  The walls of XII-9 Theorem W (odd q) are at m/6, above all of these. So the expected largest non-class end is
  **m/18 (class (1; ±2))**, 0.0144·m under the bar.
- **3 ∤ x.** No coset structure; the walls are at m/6 but the squares should collide long before. Expected: no
  digit with 3 ∤ x reaches m/25 (as for 9M).
- The certificate at α = 0.07 has non-resonant term 8/(α²√(d·m)) (d = 3 for 3 | x, 1 for 3 ∤ x): below ½ only from
  m ≈ 3.6·10⁶ (3 | x) and m ≈ 1.1·10⁷ (3 ∤ x). So every analytic threshold will be near M ≈ 10⁷, and the finite
  range below is large. That is the cost of the bar 0.07 (the 9M family had 0.0885 and d = 9).

## 3. Further kill tests (rules fixed here, before the proofs; details when each proof is written)

- **KT-A (exact counting, 3 | x).** On ≥ 40 bases (M from 2·10⁴ to 5·10⁶) and every digit of the listed classes:
  the matched window and arc built exactly as in the proof exist with the stated sizes, and **every** solution of
  the congruence inside them is a real equality of a cube digit and a square digit (exact digits from the
  definitions). Kill: one false collision, or a rectangle smaller than the proof says.
- **KT-B (weighted certificate, 3 ∤ x).** On ≥ 40 bases: for sampled digits with 3 ∤ x the measured |P(jM)|, |Q(jM)|
  (3 ∤ j) are below the bound of the discrepancy lemma, and for digits of the listed classes the right side of the
  certificate with measured values is < ½ at M above the threshold. Kill: a measured value above its bound.
- **KT-D (middle).** On real pairs of 𝒮 at ≥ 10 primes above the threshold: exact Φ < ½ for 8 splits per pair; on a
  few words the two windows share a digit value (exact digits). Kill: Φ ≥ ½ at a prime above the stated threshold.
- **KT-P (prober).** Every witness re-checked from the definitions with big integers; the exact ends (bridge.c) of
  every probed digit on ≥ 20 bases agree with the decision. Kill: one wrong witness.

## 4. Results of the kill tests (added 2026-12-14 17:35–18:05 UTC, after the runs; nothing above was changed)

**KT-0.** Validation passed (`validate.out`: ten bases b = 3M + 1 from 10,042 to 199,804, `sievetest` at cut m/25:
0 errors in 771,030 digits; `ends` identical to the brute-force list). Run: 199 bases, m from 100,029 to
15,900,009 (160 above 10⁶), two processes on eventeo, 17:12–17:33 UTC (`kt.0.out`, `kt.1.out`, `kt.summary`).

- **No digit outside 𝒦₃ has an end ≥ ⌈0.07·m⌉ in any of the 199 bases.** By the rule, (G) stands; no redirection.
- 182 digit-ends reach m/25, in two classes only: 𝒦₃ = (1; ±1) (127 digit-ends, largest 0.11116·m at b = 2,686,840)
  and (1; ±2) (55 digit-ends, largest 0.05651·m at b = 953,872; 0.05581·m for m ≥ 10⁶). The law m/18 + O(√m).
- **No digit with 3 ∤ x reaches m/25 in any base**, so (G′) is not contradicted either.
- The largest non-class end is below 0.06·m, so by the fourth rule nothing had to be moved for the data's sake.
  (1; ±2) is nevertheless treated through (S1) + (S3) and not through (S2): not because the data ask for it but
  because exact counting reaches the bar 0.07 for it only from M ≈ 3.2·10⁹ (`thresholds.out` §2, line [alt]).

**KT-A** (`check.out` F, G2, H2, H3). 3 | x: 20 primes from 20,011 to 1,747,001, 682 digit-ends of the eleven classes:
the rectangle of the proof exists with its sizes every time, and all 943,601 solutions of the congruence are real
collisions. 3 ∤ x, (1; ±τ): 12 primes from 20,011 to 1,750,009, 540 digit-ends: the same, 91,594 solutions, none
false. No kill.
**KT-B** (`check.out` I3, K1, K2). Lemma V's bounds hold on 602 measured sums (largest ratio 0.43 for 3 ∤ j, 0.996 for
j = 3); the right side of (W₃) with measured values is at most 0.4460 at the first primes above the thresholds
(16 digit-ends). No kill. (At j = 3 the measured |P||Q| is 0.7205: the bound is not lossy there, and this is what
forces the separate treatment of |τ| ≤ 22.)
**KT-D** (`check.out` M1, M2). 2,784 generic pairs of 𝒮 at 14 primes above 2·10⁶: least d_j(X₇) = 65,223 (the proof
needs 360); exact Φ at most 0.79 (generic) and 0.92 (a + c = m) of the bounds; eight words at M = 2,000,003 share at
least 46,054 digit values between the two windows. No kill.
**KT-P** (`check.out` P; `exc_probe.summary`). 24 bases against `bridge.c`; 199,268 + 3,772 witnesses re-checked with
big integers, none wrong. No kill.
