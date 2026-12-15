# PR 54 (`contrib/lumen/nine-dyadic/`, issue 53): check B (foundations and own code)

Referee B, 2026-12-15, about 19:50–20:10 UTC (`date -u` read at 20:04:29 and 20:07:09). Working files are in
`contrib-checks/pr54/B/`, all on ivory. Every run was niced, single-process and short. I did not use eventeo. I did
not read `pr54/A/` or `CHECK-A.md`, and I ran none of the contributed scripts (`audit.py`, `sweep.py`, `tests.py`,
`reproduce.sh`). I read `NOTES.md` and the asserts of `sweep.py` and `audit.py` (grep) only, to learn where
m₀ = 9·2^58 is fixed. I scanned the two Lean files. `FIRST.md` was written before the proof was read.

## Verdict

**PROVED AS STATED, at the depth checked below.** No step failed, and every exact test I made agrees with the text.

Three parts were checked by their conclusions on exact data rather than line by line (see "Not checked"):
- the uniform §5 interval table;
- XII8 Lemma 3's divisibility by 9 of the linear term (W integral with factor d);
- the §4.2 Weyl-sum case split.

**Statement that may be recorded.** Let b = 9·2^i + 1 with i ≥ 58, and E = ⌈.0888m⌉. Then:
- no digit x with gcd(x, 6) = 1, or with x ≡ 2 (mod 4) and 3 ∤ x, has an end ≥ E;
- every digit with an end ≥ E is an odd multiple of three, and its end is ≤ m/9 + 4;
- consequently base b has no nice two-run number [a]^u[c]^v. The argument also excludes a = c, the one-run case.

It uses [C12], XII5 Lemmas 1–8, XII8 §0 and Lemma 3 and XII14 §2, none of them with a primality hypothesis. It also
uses two computed finite tables: the §3 list, recomputed here, and the §5 interval table, which I did not recompute.
It does not use the exact run or PR 52.

## Where i ≥ 58 enters

i ≥ 58 is the base of the §5 periodic interval table, which was computed for i = 58…63 and has period 6. It is also
the m₀ at which the analytic inequalities are evaluated. **None of the analytic inequalities is binding at 58.** My
exact values (`B/consts.py`), as ratios of the allowed side to the required side:

| inequality | i = 58 | i = 57 | i = 56 | i = 55 |
|---|---|---|---|---|
| §3 even r, integer test 7.1·d·\|t\|·q·D² ≤ m (d = 8, D = 9, \|t\| < 8.8·10⁶, q < 1.92·10⁷) | **3.337** | 1.669 | 0.834 (fails) | 0.417 |
| §5: 32R√m < .001m (R = 18,432) | **2.731** | 1.931 | 1.365 | 0.965 (fails) |
| §4.3 positivity (H₀/P)(S/P)M√P with M = .05, P = 2^(i−3) | 38.0 | 26.8 | 19.0 | 13.4 |

- **Tightest step at i = 58:** the §5 condition 32·18,432·√m < .001m, with ratio 2.73. Next is the even-r integer
  test at d = 8, with ratio 3.34.
- **Both hold at i = 57.** The first failures are at 56 (the even-r test) and at 55 (§5, as `NOTES.md` says).
- **The analytic part seems to reach i = 57.** That extension would need the §5 table at the class of 57, and the
  claim does not make it. This is not a defect.

## The four new ingredients (derived before reading theirs; all agree)

1. **Half-integer centre (§2, d = 8, q odd).**
   - Why it is needed: with t odd the integer-centre congruence t(2z − 1) + 2H ≡ 0 (mod M = m/72) has no solution,
     because the left side is odd. So one centres at z + ½ with tz + H ≡ 0 (mod M) and reflects at distances
     jqD/2, j = 1, 3. The positions are integral because qD is odd.
   - Identities re-derived: F(kⱼ + jqD) − F(kⱼ) ≡ jDτ/m (mod m), and the second difference is
     m(dHD(z − qD) + h) − τqD² + Dτ/m. After multiplying by β this gives −(Dτ/m)(qD − β) mod 1.
   - Bounds: the remainder is > 3βD|τ|/m since qD ≥ 9 > 4β, and < ½.
   - Exact test: on real digits it produces both collisions at the first admissible centre at both ends. The digits
     tested were 2, m/3 + 2 and 2m/3 + 2 at i = 14 (q = 1, t = ±1), and m/3 ± 2 or 2m/3 ± 2 at i = 57, 58 and 63
     (`B/reflect.out`).
2. **Stride fixing the odd part of the square modulus (§4.1).**
   - Setup: with g = gcd(x², m), the square coordinate runs modulo N₀ = m/g, which is 9·2^i (g = 1), 9·2^(i−2)
     (g = 4) or 2^i (g = 9).
   - Strides: λ = l = 9 for d = 1, and λ = 9, l = 18 for d = 8 (both non-constant terms of Q carry a factor 2). These
     fix Q(λj) modulo l by differencing C(k, 2), so the count is modulo P = 2^i or 2^(i−3), a power of two, as in
     PR 46 §5.
   - For d = 9 no stride is needed. Checked.
3. **Separate estimate at even q (§4.2).**
   - For 4 | q the leading coefficient U = Zq²λ of the quadratic Z(j) has 2-part ≥ 16, so the Weyl sum
     degenerates unless the linear coefficient is odd.
   - I re-derived V = (Q(λ) − Q(0))/l = Z(q/2)(2k₀ + qλ − 1) + H, which is odd because H is odd. Hence θ ≥ 1/G′
     with G ≤ 32² = 1024.
   - Closing constant: 1.25²·1024·.0001 = .16 < 1. Checked.
4. **Periodic interval certificates for rational cubes (§5).**
   - The digit set, from the d = 1, 8 rational-cube rows (q, t) = (1, ±1), (4, ±4) and (4, 8, 16, 32 with |t| = q):
     y³ ≡ ±1 (mod m/q) gives y ≡ ±1 (mod m/(3q)), since cubing is a bijection on odd residues mod 2^k and
     y³ ≡ ±1 (mod 9) iff y ≡ ±1 (mod 3).
   - With h odd for q > 1 this gives 6 + 12 + 6 + 12 + 24 + 48 = **108 shapes**, as stated.
   - I did not recompute the 1,296 intervals. I tested the conclusion directly (below).

**Reflection against XII14 §2 (integer test, either sign, integral slope W, η = ±1).**
- I re-derived F(z + jqD) − F(z − jqD) ≡ 2ηjDτ/m (mod m) for general W and η. The integral part is djD·(left side
  of (2)), which is ≡ 0 (mod m).
- I re-derived the difference m(dHD(2z − 3qD − 1) + h)/2 − 3τqD²/2 + ηDτ/m, hence −(Dτ/m)(3qD/2 − ηβ) mod ½.
- Lower bound: ≥ 4βD|τ|/m since 3qD/2 ≥ 6 > 5β.
- Upper bound: ≤ (3/2 + β/4)/7.1 = .2465 < ¼.
- Centres form one progression of step M/4: t = 2t′ with t′ odd, and ηH + qW is odd.
- No primality is used.
- On real digits (x = m − 2, and 2m/3 ± 2 with q = 2, t = ∓2) the two j = 1, 2 pairs both collide at the first centre
  at i = 14, 57, 58 and 63.

## §3 list and §6 residue table (own exact code)

**`B/table.py`** implements (5) as stated: K = 9 (d = 9) or 9d, the grid j < 2K, C(r) = 1, .578, 1/3, and the
admissibility rules of §3 (gcd(q, t) = gcd(q, m), equal 2-parts, 3 | t for d = 9, 3 ∤ q ⇒ 3 ∤ t for d = 1, 8,
q ≢ 2 mod 4, d = 8 ⇒ q even). It reproduces the text exactly:
- **28, 19 and 8 pairs**, with q ≤ 32 and |t| ≤ 71.
- d = 9: q ∈ {1, 3, 5, 7}, |t| ∈ {3, 9}.
- Rational cubes: d = 1 at (1, 1), (4, 4); d = 8 at (4, 4), (8, 8), (16, 16), (32, 32); d = 9 only at q = 1, 3,
  never at q = 5, 7.

Closest calls:
- d = 1, q = 5: .43966 against .44. This one is harmless: if it were in, it would be a noncube ratio, which §4
  handles (q = 5 ≤ 32, and t = 5 is not admissible).
- d = 8, (40, 8): .43966, also out and harmless.
- The error budget: the even-r cost is 45.1·.0013 = .05863 < .06.
- §4.1: |δ(0)| is largest at d = 9, q = 5, |t| = 3 (.684) and at d = 8, (4, 4) (.680), both < .69.
- Also checked: 143·.003 + .05863 = .48763 < .5; r < 600,000; mθ ≤ 4.29·10⁶ < 4.4·10⁶; M ≥ .0574 > .05.

**`B/local.py`** (mod 512) checks §6:
- S = {±t/q : t = 3, 9; q = 1, 3, 7} = {1, 3, 9, 145, 219, 293, 367, 503, 509, 511}. This is exactly `ends` in
  `Local.lean`.
- I = S ∪ {±3/5, ±9/5} adds 103, 203, 309, 409. This is exactly `interiors`.
- Ten odd A satisfy 3A³ ∈ S: 1, 39, 67, 77, 133, 379, 435, 445, 473, 511. Only the ten diagonal pairs pass both
  interior conditions.
- With the full set I at the ends there are 14 roots and four unequal pairs, (11, 501), (73, 439) and their reverses,
  as the text says.
- (3Ak)²(3Ak + 5) ≢ 0 (mod 512) for all ten residues and k = 1…4. The only solutions over all odd A are A = 169
  (k = 1) and A = 227 (k = 3), neither of them a root.
- k = 5L − m ∈ {1, 2, 3, 4} (k = 5 would need 5 | m); along i the values cycle 1, 2, 4, 3.
- Interior cubes: X₁ = c²(3a − 2c) = 27C²(3A − 2C) and X₇ = 27A²(3C − 2A) (XII8 §0 table), so d = 9 and Z₇, Z₁ are
  as stated. Both are odd multiples of three.

## Trace of a long-end digit: x = m − 3 = 3y, y = 3·2^i − 1

- **§1.** y is odd and prime to 3, so g = gcd(x², m) = 9 and d = gcd(x³, m) = 9: third row, Z = 3y³, ρ₀ = 3.
  The square period is m/9 = 2^i, so each end is ≤ m/9 + 4.
- **§2.** Since (m/3)² ≡ 0 (mod m), y³ ≡ −1 and Z ≡ −3 (mod m), giving q = 1 and t = −3, both odd. The integer test
  needs q even, and the half-integer test is for d = 8 only. Neither applies, correctly.
- **§3.** The pair (1, 3) is on the d = 9 list.
- **§4.** This section removes only q = 5, 7.
- **§5.** This section is for d = 1, 8 only. So m − 3 survives with a long end, as the text intends.
- **§6, the pair.**
  - Both run digits are odd multiples of three. With a = m − 3, A = y ≡ −1 (mod 512), and 3A³ ≡ −3 ∈ S.
  - The other run digit C must satisfy the end and interior tests, which force C ≡ A ≡ −1 (mod 512).
  - Then 5n ≡ −3k and (−3k)²(5 − 3k) ≢ 0 (mod 512) for k = 1…4. For example k = 4 (i = 58) gives 144·(−7) ≢ 0.
    This contradicts n²(n + 1) ≡ m(m + 1)/2 ≡ 0 (mod 512).
  - The same argument excludes a = c = m − 3, the one-run number.
- **On real bases** (exact, i = 7…17; `B/pairmax.out`):
  - J(m − 3) = m/9 − 2 and K(m − 3) = m/9 + 3. The bound m/9 + 4 is attained up to 1.
  - J + K = 2m/9 + 1 ≥ L, so only the digit-sum step stops (m − 3, m − 3).
  - At i = 14, 57, 58 and 63, 400 random cube positions in each window of m − 3 gave no square-label hit, consistent
    with a long end there.

## Exact tests on real bases 9·2^i + 1 (outside the claim)

**`B/ends9.c`.** It computes exact J and K for every digit from the definitions, using exact b-adic and real-digit
recurrences with early exit. It was validated against our own earlier long-division reference (`truth46.py`, from
`pr46/B`) for **every digit** at i = 2…6: identical outputs. Full runs cover i = 2…17. (i = 18 was cut by my
280-second limit and discarded.)

- **i = 7…17:** the only digit with an end ≥ E is x = m − 3, at both ends. Rows g = 1 and g = 4 stay below E. Their
  largest ends are .0590m (g = 1, i = 7), falling to .003m (i = 17), and .0556m ≈ m/18 (g = 4, at x = m/2 + 2).
  This is consistent with §§1–5 already at small i.
- **i ≤ 6:** rows g = 1, 4 and other g have long ends (for example 14 low and 35 high at i = 2). This is outside
  the claim; E ≤ 52 there.
- **Pair filter:**
  - For i ≥ 7, no pair a ≠ c has J(c) + K(a) ≥ L. The largest is .170m against L ≈ .2m.
  - Only (m − 3, m − 3) passes.
  - For i = 5 and 6 unequal pairs pass the filter.
- **Exact search for the conclusion (`B/search.py`):** for i = 2…11, every (a, c, v) with v ≤ J(c) and
  L − v ≤ K(a) was multiplied out in full. There is no nice two-run number and no nice one-run number. i = 12…17 are
  settled by the pair filter for a ≠ c.
- **Digit formulas:** the square-label form of §1 (XII5 Lemma 1) was validated for every digit and every position
  2…E − 4 at i = 6, 7, 8, and the direct cube-digit formula at i = 6…8: 0 mismatches. The polynomial F of (1) was
  matched to the direct cube digits at both ends: low position k is D(−k − 1), high position j is D(j − 1).
- **§5 conclusion (`B/probe.py`, `probe_special.out`):** I took every digit x = y with y³ ≡ ±1 (mod m/4), plus
  x = 2y < m with y³ ≡ ±1 (mod m/32): 120 digits, a superset of the 108 shapes. I sampled cube positions in each
  window and inverted the square progression.
  - At i = 57, 58, 59, 60, 61, 62, 63 and 100 (also at 14, 16 and 21), every end of every §5 shape gets an exact
    cube digit = square label inside the window within at most 200 samples.
  - The ends without a sampled hit are exactly the digits m − 2, m/3 ± 2, 2m/3 ± 2 and 2, with q ∈ {1, 2}. These
    are not §5 shapes but reflection cases, and `reflect.py` certifies them as above.

## Lean (scan only; not compiled by me)

The scan for the listed tokens finds only `#print axioms` lines (three in `Local.lean`, one in `Half.lean`). There
is no `sorry`, `native_decide`, `axiom` declaration, `extern`, `IO`, `#eval`, `macro` or `elab`. `decide +kernel`
is used in `Local.lean`.

- `Local.lean`:
  - `test` (on the roots, the interior conditions force a = c mod 512) and `last` (the digit-sum polynomial is
    nonzero) are finite kernel decisions.
  - `obstruction`: if 512 | m, 1 ≤ 5(u + v) − m ≤ 4, n ≡ 3(au + cv), 512 | n²(n + 1) and the four residue
    memberships hold, then False. This is exactly §6 given the residue sets.
  - Its sets equal my recomputed S and I.
- `Half.lean`:
  - `half`: from qX = mζ + τ, the centre equation D(τc + ζ) = mL, qD = 2s + 1 and the size conditions (in units
    1/(2m³)), one of the two half-integer pairs has equal labels ⌊raw/2m³⌋ mod b. Here
    raw = (m + 1)X(m²k(k − 1) + 2mk + 2) = 2m³·βF(k) at an end (W = 0, η = 1).
  - This is the §2 half-integer test, without the existence of the centre or the window bounds.
- Neither file proves the theorem. They are auxiliary.

## Gaps and slips

No gap. Slips and remarks, none affecting the result:

1. "Both inequalities hold at m₀ = 9·2^58": they also hold at 57 (ratios 1.67 and 1.93). The stated threshold is
   set by where the §5 table starts, not by a failing inequality. Worth one sentence.
2. In §3, (5) at d = 1, q = 5 misses .44 by only 3.4·10⁻⁴, and d = 8, (40, 8) likewise. Both are harmless, since
   §4 would handle them, but the text's "28 pairs" depends on that margin.
3. "Of 512 residues, ten satisfy the end test" should read "of the 256 odd residues". The count is the same.
4. "Consequently both run lengths will be ≤ m/9 + 4, hence both at least E" needs m > 54,000 in
   4m/45 − 4 > .0888m + 1. This holds trivially.

## Not checked

- The 1,296 §5 interval certificates and their period-6 argument (gl⁴ | 63m) were not recomputed. Instead, the
  conclusion was tested directly by sampling: all 108 shapes, both ends, at i = 57…63 and at i = 100. This is
  evidence for those exponents, not a proof for all i.
- XII8 Lemma 3(a, b, d): that the interior linear term is dWk with W integral (divisibility by 27 of the coefficients
  of (az^L + (c − a)z^v − c)³). Read in outline only. The Z₇ and Z₁ formulas themselves were checked.
- §4.2's case r ≥ H₀ / r < H₀ via XII5 Lemma 8, and §4.3's orthogonality count, were checked by their constants
  only. They are the PR 46 §5 argument, which our PR 46 reports checked, with P a power of two in the same role.
- XII5 Lemmas 3–8 were taken as checked in pr46/pr48 CHECK-C, as used here with r odd ∈ {1, 3, 9} on the grid.
- Lean: not compiled (referee A's task).

## Rule breaches

None known. Everything ran on ivory at nice 19, one process at a time, each ≤ 280 s; the load was 0.0–0.3 before
the runs. Nothing was written under /tmp. eventeo was not touched. Nothing of mine is left running.
