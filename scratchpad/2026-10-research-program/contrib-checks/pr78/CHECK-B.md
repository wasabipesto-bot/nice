# PR 78 (`nine-translates`), referee B

Written 2026-12-18 13:02 UTC; completed 13:46 UTC. Working files are in `contrib-checks/pr78/B/`: `FIRST.md`, `digits.py`, `pickm.py`, `adv.py`, `scan.c`, `summarize.py`, `moduli.txt`, `advm.txt` and the task files. The run is on the M4 in `~/claude/contrib-check-pr78-b/`.

## Verdict

**PROVED, WITH THE GAPS FILLED BELOW.** This rests on my own derivation of every branch except 7 ≤ H ≤ 60, on referee A's Lean compile for that branch, and on the finished computation, which found no counterexample.

## Recordable statement (class-conditional)

Assume:
- m > 16,000,000 and 5 ∤ m;
- m/9 is composite and has a prime factor other than 2 and 3;
- x is a digit, 1 ≤ x ≤ m − 1, with gcd(x², m) = 9, and Q·x³ = 9mA + e·T for some integer A, some e = ±1 and some (Q, T) in {(1,27), (1,54), (2,27), (2,54)}.

Then for every integer a (negative a included) there are positions a ≤ i < j < a + m/12 with Z(i) = Z(j). Here Z is the cube digit of XII16 §1. By (E) of XII16 §1, J(x) ≤ ⌈m/12⌉ − 1 and K(x) ≤ ⌈m/12⌉ + 5, both below ⌈m/10⌉.

**This is CLASS-CONDITIONAL.** It bounds the ends of a digit that is assumed to lie in one of these classes. It classifies nothing below the threshold of the classification (the joint cutoff 10¹⁴). By itself it closes no base below that threshold. It excludes m = 9P and m with only the primes 2 and 3.

## The class (3, 27) is empty

gcd(x², m) = 9 means 9 | m and 3 | x. Write x = 3y.

Then 3x³ = 9mA ± 27 becomes 81y³ = 9mA ± 27, that is, 9y³ = mA ± 3.

Since 9 | m, the right side is ≡ ±3 (mod 9). The left side is ≡ 0 (mod 9). So no such x exists.

The Lean proof disposes of this case by `omega` (`Combine.lean`). My generator confirmed it independently: it found no (3, 27) digits by brute force at 18 small moduli, and none by cube roots at any of the 79 moduli.

## Statement audit

`nine_translates` (`Combine.lean`) takes:
- X = 27y³ and `classes`, which are exactly the relations Q·X = 9mA + eT;
- m = 9DH with D ≥ 2 and H ≥ 7;
- 6z = 1 + Hw, which says H is prime to 6;
- 2 | D implies X is odd;
- 16,000,000 < m;
- when H ≤ 1333: (2 | D or 3 | D) and H·u = 1 + D·v.

Its conclusion is i < j with a ≤ i and 12(j − a) < m, and Z(i) = Z(j).

The Lean Z is ((m+1)X(m²k(k−1) + 2mk + 2) div 2m³) mod (m+1), with Euclidean division. This equals ⌊b{F(k)/m}⌋ for every integer k, negative k included. I checked this equality numerically against my own Z.

Lean does not assume 1 ≤ x ≤ m − 1 or the gcd condition, so the Lean theorem is more general than the claim on these points.

**The written choice of certificate covers every m in the claim.**
- **Smooth split.** Let D be the {2, 3}-part of m/9 and H the rest. If D ≥ 2, then H ≥ 7 is prime to 6 (because 5 ∤ m) and gcd(D, H) = 1. Bézout then gives both certificates, and 2 | D or 3 | D holds.
- **When D = 1.** Take D = p, the least prime of m/9 (p ≥ 7), and H = m/(9p) ≥ p. Then H² ≥ m/9 > 1,777,777 > 1333², so H ≥ 1334 and the small-cofactor hypothesis is vacuous. A parity argument shows x is odd whenever m is even.

The shapes 2P, 3P, P·P′, P², 2^i·3^j·P, large·small and many small primes are all covered.

## What I derived myself (from the definitions, not from the text)

### Large-cofactor branch, H ≥ 1334

Write qX = m·9A + 9t, with q ≤ 2 and |t| ∈ {3, 6}.

**Walls.** H | t(2c − 1) + 2A has a solution c in every H consecutive integers, since gcd(2t, H) = 1.

**Pair identity.** For a pair (c − δ, c + δ) with δ = rqD:
- bF(c+δ)/m − bF(c−δ)/m ≡ 2r·ε·sgn t (mod b), exactly, where ε = |t|b/(mH).
- So a miss forces {bF(c−δ)/m} into an arc of length 2rε at one edge.
- For δ = 3rqD the arc has length 6rε.

**Left ends.** The difference of the two left ends satisfies bF(c−rqD)/m − bF(c−3rqD)/m ≡ −4r²qDt/H + 2rε·sgn t (mod 1), exactly. If both pairs miss, the distance from −4r²qDt/H to the nearest integer is below 4rε.

**Contradiction.** Let w be the least absolute residue of 4tqD modulo H, with w ≠ 0. The multiplier table gives r²|w| ≤ H/2 and r²|w| ≥ 25r. Then the distance of r²w/H from the nearest integer is r²|w|/H ≥ 25r/H. But 4rε ≤ 24r(1 + 1/m)/H < 25r/H, a contradiction. The miss intervals have total length 8rε ≤ 0.9 < 1, so reducing modulo 1 is exact.

**Placement.** The positions run up to c + 3rqD < a + 6rqD + H. The window fits because 300/H + 1/D < 3/4: with H ≥ 1334 and D ≥ 2 this is 0.725.

**The case w = 0.** This happens only when H | D, which with the certificate means m/9 = p². Then c + 2qD is also a wall. The two pairs about c and c + 2qD have equal shifts of size 2ε ≤ 12(1 + 1/m)/H < 1/2, so two consecutive misses are impossible. The window fits once p ≥ 12.

### Small-cofactor branch, H ≥ 61

**Reduction.** The relations reduce to 2X = 9mA′ + 54e with DA′ even. I re-derived this by parity when 2 | D, and by cubes modulo 9 when 3 | D. The same argument excludes (1, 54) and (2, 27).

**Pair shift.** The pair (l, l + 2D) shifts the label by e·η, with η = 6b/(mH), whenever H | 3e(2l + 2D − 1) + A′.

**Second difference.** Along l + 2Hi, the second difference of bF/m is ≡ 12eH/D (mod 1). I recomputed this.

**Three misses.** Three misses at steps 0, n, 2n would need the distance from 12eHn²/D to the nearest integer to be below 2η ≤ 1/5.

**Doubling.** D ∤ 12H because gcd(D, H) = 1 and D ≥ 1334. If every n ≤ D/6 had that distance below 1/5, doubling n would multiply the representative by exactly 4, forcing 4^k < D/5 for the largest power of two 2^k ≤ D/6. But that 2^k has 4^k > D²/144 ≥ D: a contradiction.

**Placement.** H + 4Hn + 2D < 3DH/4 because 1/D + 2/H < 1/12.

### From collision to ends

This is (E) of XII16 §1, cited as read there. The negative positions are covered by the Lean Z and by my scans.

## Gaps and what rests on Lean

1. **I did not derive the case 7 ≤ H ≤ 60 (direct cell targeting: `shortHit`, `shortFloor`, `shortTranslate`).** It rests on referee A's compile of `Translate.lean` and on my numerical tests at H = 7, 11, 13 and 49.
2. **The step "D ≥ 1334 when H ≤ 1333" is my own arithmetic.** The Lean proof only uses D ≥ 144.

No other gaps or slips have been found (final).

## Controls (own C program `B/scan.c`, own digits `B/digits.py`)

**Method.**
- Z(k) is computed exactly from r(k) = X·(C(k,2)m² + km + 1) mod m³, stepped by exact second differences.
- In every task, three blocks of 1,000 steps from random starts are checked against direct big-integer evaluation. Z(−1) and Z(0) were also cross-checked in Python against the Lean formula.
- A two-pointer bitset sweep measures, for every start a in a block, the first collision. A refutation would be a collision-free stretch of length ≥ ⌈m/12⌉.

**Digits.** All x of each class, found by cube roots and CRT. The generator was checked against brute force at 18 small moduli (180 class and sign cases, 0 mismatches). For m > 10⁸ I keep one digit per class and sign; otherwise up to 3.

**Moduli.**
- 43 moduli in the range: 2P, 3P, 4P, 6P, 8P, 12P, 81P, balanced P·P′ with p ≡ 1 and p ≡ 2 (mod 3), 7P, 11P, 13P, 17P, P² (low and high, odd and 18P²), P³, the small-cofactor rows (H = 7 with 2^18, 3^12, mixed and 2^24, and H = 11, 13, 49, 61, 67, 1327, 1331, 1333), H = 1361 with D = 2^11, and many small primes (odd, even, with 3, and 9.4·10⁸). They run from 16,000,047 to 1,056,964,608.
- 36 adversarial moduli with small wall residue |w| ∈ {1, 2, 3, 4, 9, 10, 24} (the r = 25, 13, 7, 3 cells), from 1.6·10⁷ to 9.6·10⁸.

**Window starts.** All starts in [−2m, 2m], capped at ±1.5·10⁸, plus 4 random blocks of 2⌈m/12⌉ + 1 starts in [−2m², 2m²). The first partial run (stopped by me, PID 77991, to cut the budget) used 8 blocks and a cap of ±2·10⁸.

**Final results (run finished 13:45 UTC; outputs in `B/run2.out`, `B/small1.out`, `B/small2.out`, summary in `B/summary-run2.txt`).**
- 616 tasks on 79 moduli, 1.72·10¹¹ window starts examined.
- **0 collision-free windows, 0 stream/direct mismatches.**
- The partial first run (`B/run1-partial.out`, 34 tasks) agrees.

**Tightest case.** At 2P the longest collision-free run is P + 3 = m/18, which is run/W = 2/3:
- m = 16,000,506: run 888,920 against W = 1,333,376, margin 444,456;
- m = 990,000,486: run 55,000,030 against W = 82,500,041, margin 27,500,011.

The ratio run/W falls in the order 2/3 (2P), 1/3 (4P), 2/9 (3P and 6P), 0.19 (H = 7 rows), 1/6 (8P), and so on. The adversarial |w| = 1 moduli reach only run/W ≈ 4·10⁻⁴.

**All-start runs over the full period 2m² + 1** (below the range, so information only):
- m = 17,946 (2P), 12 digits: maximum run 1,004 against W = 1,496;
- m = 9,009 (many small primes), 16 digits: maximum run 62 against W = 751;
- 1.03·10¹⁰ starts in total, 0 collision-free windows.

## The exact run just below the range

`PUSH24/XII6/anvil/result/ends_by_class.txt` lists g = 9 long ends only at 9P, class (9; 2; 27), 12,279 lines, and at the smooth moduli 3^13–3^15, 9·2^17–9·2^20 and 2·3^12–2·3^14, class (9; 1; 27), 20 lines. Both families are outside this claim, so the run is consistent with it.

The run only lists ends ≥ ⌈L/2⌉ ≥ ⌈m/10⌉. It therefore does not test the bar m/12.

## Lean

I did not compile anything; that is referee A's job. A keyword scan of `Combine.lean`, `Large.lean` and `Translate.lean` found only `#print axioms`.

## Rule notes

Harness monitor and background-task output files were written under /tmp on ivory: a few lines each, stopped at the coordinator's request.
