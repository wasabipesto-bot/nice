# PR 66 (`heavy-nine`, issue 65): referee B

Written 2026-12-18 between 05:32 and 05:53 UTC (start and end read from `date -u`). Working files:
`contrib-checks/pr66/B/` (`FIRST.md` written before reading the proof; `b66.py` is my program; outputs `*.out`
copied from the M4 directory `~/claude/contrib-check-pr66-b/`). I did not read referee A's files.

## Verdict: PROVED AS STATED

The proof rests on one cited input, [S](a) (XII15 Theorem S(a), two readings), used AS STATED THERE: bar ⌈m/10⌉,
threshold m ≥ 10¹⁶, conclusion "x lies in one of the five g = 9 classes" (the 15-class list, read at g = 9). The
contribution does not use [S] at any other bar or threshold. I re-derived everything else from first principles,
by my own route, before reading the contribution's. The two routes are the same in substance (gap 2R, one class
of l modulo H, a residual shift of exactly 6e/(Hm), a slowly turning quadratic phase along l + 2Hi).

## Recordable statement

Let m = b − 1 ≥ 10¹⁶ and H = m/(2^v₂(m)·3^v₃(m)) with 7 ≤ H ≤ 31,886 (no condition on 5 | m or m mod 4). Every digit
x with gcd(x², m) = 9 has J(x) < ⌈m/10⌉ and K(x) < ⌈m/10⌉. Conditional only on [S](a). (The proof gives more for the
digits of the two classes that survive: no ⌈m/20⌉ consecutive cube positions anywhere carry distinct digits, so
J ≤ ⌈m/20⌉ − 1, K ≤ ⌈m/20⌉ + 5; and the local part needs only R = m/(9H) ≥ 50,000·H, i.e. it holds for
7 ≤ H ≤ (m/450,000)^(1/2), which at m = 10¹⁶ is H ≤ 149,071.)

## My derivation (written out; agrees with NOTES.md line by line where they overlap)

1. g = 9 gives 9 | m, m = 9RH with R = 2^v₂·3^(v₃−2); R ≥ 10¹⁶/(9·31,886) > 3·10¹⁰, so R > 1 and 2 | R or 3 | R;
   3 | x, X = 27y³, gcd(y, H) = 1; if R is even then m is even and x is odd. [S](a) gives Q·X = 9mA₀ + e·T with
   (Q, T) among (1,27), (1,54), (2,27), (2,54), (3,27).
2. Class reduction (my own congruences): 81 | 9mA₀ and 27 | X kill (3,27) (3·27y³ − 27e ≡ 0 mod 81 is impossible).
   (1,54) and (2,27): if R is even, parity (X odd); if R is odd then 3 | R, and dividing by 27 gives y³ ≡ ±2, resp.
   2y³ ≡ ±1 (mod 9), impossible (cubes mod 9 are 0, ±1). Survivors: (1,27) and (2,54), both of the form
   2X = 9mA + 54e (A = 2A₀, resp. A₀), with R·A even (from 54(y³ − e) = 81RHA and H odd).
   Brute force over every x with gcd(x², m) = 9 at 20 moduli 9RH (all shapes of (v₂, v₃) with R ≤ 81, H up to 385;
   `t1.out`): only (1,27) and (2,54) occur when R > 1, and (2,54) with A₀ odd only when 4 | R. Coprimality of Q and A₀
   is not used anywhere (correct: it is only a restriction on [S]'s output).
3. Exact shift: F(l+2R) − F(l) = XR·s + 2XR/m (s = 2l + 2R − 1) = m·9Bs + (m/H)(3es + A) + 6e/H, so when
   3es + A ≡ 0 (mod H) (one class l ≡ l₀ mod H, since 6e is invertible) b·F(l+2R)/m − b·F(l)/m is a multiple of b
   plus exactly ε = 6e·b/(Hm), |ε| < 7/8 for H ≥ 7, m > 48. Off that class the change is ≥ b/H − 1 away from a
   multiple of b, so no collision at gap 2R is possible there. Tested exactly: 13,000 (m, x, l) cases at 13 moduli
   from 126 to 6.6·10¹⁸, 0 failures (`t2.out`); and no collision outside the class l₀ was ever observed in the full
   scans (`offclass = 0` in every line of `t3c.out`, `t3cases.out`, `t3cases2.out`).
4. Phase. Along l = k + 2Hi the phase ψ(i) = e·bF(l)/m has second difference 4H²·e·bX/m ≡ 108H²/m (mod 1) for both
   classes (A(m+1)·18H² is an integer because R·A is even or the 1/2 cancels; checked symbolically and by the assertion
   in `own_phase_hit`). Its first difference turns through the circle in steps of 108H²/m, which is ≤ 1/4096 (216m²H² ≤ 2m³/4096 ⇔
   R ≥ 49,152·H); so one first difference lands in [1/32, 1/32 + 108H²/m) and the next
   31 stay in [1/32, 1/16), and 32 steps of size ≥ 1/32 either wrap (the first value
   after a wrap is < 1/16, inside the target (0, 1/8]) or advance by ≥ 1 (impossible without wrapping). At a hit,
   {ψ} ∈ (0, 1/8] and 1/8 + 7/8 < 1, so Z(l) = Z(l+2R) with both signs of e. The hit index satisfies
   i·216m²H² ≤ 2·2m³, i.e. 2Hi ≤ R/3, and l + 2R − a < H + 7R/3 < 9RH/20 = m/20. I recomputed every constant:
   9·50,000·31,886² = 4.575·10¹⁴ < 10¹⁶; 4096·216 = 884,736 = 2·442,368, and 442,368·H² ≤ 450,000·H² ≤ m;
   6(m+1)/(7m) < 7/8 ⇔ m > 48; 20(H + R/3 + 2R) < 9RH for H ≥ 7, R ≥ 350,000.
5. H = 7 by hand: |ε|·b = 6(m+1)/(7m), so the admissible arc for {e·bF(l)/m} is [0, 1/7 − 6/(7m)); the proof's
   target (0, 1/8] sits inside it. The phase step 108·49/m = 5292/m; with R ≥ 350,000, m ≥ 2.2·10⁷ and the
   step is ≤ 2.4·10⁻⁴ ≈ 1/4167 ≤ 1/4096 (the proof's constant; the argument itself needs only ≤ 1/1024). Nothing else depends on H. (H = 5 would give
   |ε|b > 1, which is why 7 is the floor; H = 1 the same.)
6. Ends. Z(k) = ⌊bF(k)/m⌋ mod b = ⌊b{F(k)/m}⌋ is the cube digit at k = j − 1 (high, j ≥ 1) and k = −j − 1 (low, j ≥ 0)
   ([X5.1](c); re-tested against long division and the b-adic inverse: 407,307 digits, 0 mismatches, `t0.out`, with
   negative positions). A window [a, a + ⌈m/20⌉) holds a collision for every a, so by XII16 §1 (E) J ≤ ⌈m/20⌉ − 1 and
   K ≤ ⌈m/20⌉ + 5, both < ⌈m/10⌉: contradiction with the assumed long end.

## Statement audit of `nine` (read, scanned, not compiled: B does not compile)

- `Z m X k = (raw m X k / (2m³)) % (m+1)`, `raw = (m+1)X(m²k(k−1) + 2mk + 2)`: this is ⌊bF(k)/m⌋ mod b, with Lean's
  Int `/` (floor for a positive divisor) and `%` (non-negative), so it is the cube digit at negative k too.
- Hypotheses of `nine`: `classes` (the five relations with sign e and an arbitrary A, i.e. [S]'s output without the
  gcd), X = 27y³, m = 9RH, 7 ≤ H, 6z = 1 + Hw, 50,000H ≤ R, 2 | R ∨ 3 | R, 2 | R → X odd. Each follows from g = 9,
  the shape of m and m ≥ 10¹⁶ in every case (v₂ = 0 forces 3 | R; v₃ = 2 forces R = 2^v₂ with v₂ ≥ 35; 9 ∥ m is
  v₃ = 2), as in item 1. The conclusion is exactly "a ≤ l, l + 2R < a + m/20, Z(l) = Z(l+2R)" for every integer a.
- Scan for the forbidden constructs: the only hits are the three `#print axioms` lines (lines 262–264). No `sorry`,
  `admit`, `axiom` declaration, `native_decide`, `IO`, `unsafe`, `extern`, `implemented_by`, `macro`, `elab`.
- Not in Lean (in writing, checked above): the passage from [S](a) to `classes`, the identification of Z with the
  [C12] digits, and the step (E) from collisions to J, K.

## Gaps and slips

None that affect the result. Slips of presentation only:
- NOTES.md says "These supply exactly the hypotheses of `nine`, with `A` there equal to A₀", while the reduction
  section uses A = 2A₀ (Q = 1) inside the proof; both are right (`nine` takes A₀ and `reduce` produces 2A₀ or A₀),
  but the two A's should be named differently.
- The bound H ≤ 31,886 is a scope choice, not a limit of the proof (item 4 above).

## Tests (my code; exact integers; M4, one process, nice 19)

- `t0.out`: Z against true cube digits, 407,307 digits, 0 mismatches.
- `t1.out`: class census by brute force at 20 moduli (R = 1 rows included as controls).
- `t2.out`: exact shift identity, 13,000 cases, 0 failures.
- `t3cases.out`, `t3cases2.out`: moduli meeting R ≥ 50,000H, every position l in [−E−2, E+2−2R] scanned (all
  residues), every window of ⌈m/20⌉ positions inside [−E, −1] and [2, E−5] checked, plus the cube-only end bounds
  (first repeat among Z(−1), Z(−2), … and Z(2), Z(3), …). Shapes: (v₂, v₃) = (19, 2), (0, 14), (2, 13), (18, 3),
  (20, 2) [H = 7, 7, 7, 7, 11] and, in `t3cases2.out`, (1, 14), (16, 4), (20, 2), (0, 15), (1, 15), (21, 2)
  [H = 7, 7, 13, 11, 35, 17]; digits include x = 3, x = m − 3 and non-trivial cube roots in both classes, both signs.
  RESULTS: 38 (m, x) pairs (moduli 3.3·10⁷ to 1.0·10⁹), all pass: every window of ⌈m/20⌉ positions in both end
  ranges holds a gap-2R collision, the worst window needing (l + 2R − a)/m = 0.0318 < 0.05; the cube-only end bounds
  are at most 0.0159·m (≈ R + O(1), reached at x = 3 and m − 3; the other digits repeat much earlier); no collision off the class l₀.
- `t3c.out`: controls far outside the hypothesis (R = 2 … 1024): the gap-2R collision fails to cover every window
  for R ≤ 12 (as expected; the proof needs R large), and covers them from R = 256 on; the cube-only end bounds are
  short in every control anyway.
- `t4.out`: ten moduli from 2.6·10¹⁵ to 6.6·10¹⁸ (seven of them ≥ 10¹⁶; shapes (50,2), (0,34), (1,33), (2,33),
  (49,3), (44,2), (0,30), (21,16), (45,2), (35,2); H = 7, 11, 13, 29, 35, 31,883, 31,885), five digits each,
  29 window starts each (−E, −E+1, 2, 3 and 25 random): the collision found by the phase jump verified by exact
  Z(l) = Z(l+2R) and l + 2R − a < m/20 in all 1,450 cases; worst (l + 2R − a)/m = 0.0344 at H = 7 (bound 2/63 + 1/189
  = 0.0370).
- `ctl_elines.out`, `ctl_elines2.out`: in the data (b ≤ 10⁶, 5 ∤ m) there are 1,117 long ends of g = 9 digits; the
  1,073 with H ≥ 7 all have R = 1 (m = 9H, outside the statement since R > 1 is forced by m ≥ 10¹⁶); none with R > 1.

## Not checked

- [S](a) itself (cited; two readings), and nothing below its threshold 10¹⁶.
- The Lean compile and `#print axioms` (referee A).
- The "interpretation" remark about XII16 O1 (which rows remain) is not part of the statement; I did not audit it
  beyond noting that H = 1 and R = 1 rows are excluded, as NOTES says.
- Contributed `check.py` and `reproduce.sh`: read, not run, not copied.

## Rule breaches

None of substance. Two to declare: (1) two waits were done as a `sleep 10` loop running on the M4 inside an ssh
call (no sleep ran on ivory, but the ivory call waited up to seven minutes); (2) while looking for the "State"
heading of `PLAN-2026-12-13.md` I saw referee A's one-line verdict there, after this report's verdict and tests were
written; I read none of A's files. Nothing written under /tmp or /dev/shm on ivory; ivory used for two control scripts of under a second
(niced, capped); all computation on the M4 in `~/claude/contrib-check-pr66-b/`, one process at a time, nice 19.
