# Referee C (third reading): the chain for 16,000,000 < b − 1 < 10⁹ as assembled in 104 §5

Written 2026-12-19, 11:55–12:10 UTC (times from `date -u`). Working files: `contrib-checks/pr104/C/`
(`FIRST.md`, `ends.c`, `gen.c`, `runs.c`, `brute.py`, `pick.py`, `summ.py`, `second.py`, `sizes.py` and their
`*.out`). All computation was on the M4 in `~/claude/contrib-check-pr104-c/`, one process at a time, `nice -n 19`,
`/usr/bin/cc` and `/opt/homebrew/bin/python3 -I`. The longest single run took 123 s. ivory was used only for reading
and writing. Nothing was written under `/tmp`. No contributed or referee program was run or copied, and nothing was
compiled in Lean. The A and B reports of 104 and 106 did not exist when this report was finished (see the last
section).

## Verdict

**THE CHAIN IN THE GAP HOLDS AS STATED IN 104 §5.** The verdict covers the assembly and is conditional on the
local statement (L) of 104 §§1–4, which A and B of 104 are still checking.

- Every base with 16,000,000 < m < 10⁹ is closed by exactly one leaf, and every leaf's hypotheses hold at the
  threshold.
- No conversion between notations loses a case.
- The joints at b = 16,000,000 and at m = 10⁹ are tight, and no base lies on neither side.
- I found no gap. There are two wording slips (§5 below).
- I also checked the parts of (L) that the assembly relies on:
  - the case split of §4 and every size condition at the smallest admissible m, in exact rationals;
  - the end dictionary.
- What I did not do for (L): I did not audit `placed`, `translate8` or `shortTranslate8`, and I did not re-derive
  §§2–3.

**Sentence that may be recorded for conjecture 12 (once 104 (L) is upheld by its two referees):**

> *For every base b with 16,000,000 < b − 1 < 10⁹ there is no nice two-run number. With C12.44
> (b ≤ 16,000,000) and C12.63 (b − 1 ≥ 10⁹), conjecture 12 holds in every base: the only nice root made of two
> constant runs of digits is 69 in base 10.*

The trust label is a written proof with computed parts above 16,000,000, built from contributed proofs each
checked at least twice. It is not in Lean beyond local lemmas, and no person has read it. Below 16,000,000 it is
an exact computation run once on the cluster by the main program, with partial re-runs by a second program.

## 1. The chain, leaf by leaf, for 16,000,000 < m < 10⁹

Below, m = b − 1 and P is a prime. "Long" means an end ≥ ⌈m/10⌉. In XII16 §1, C12.59, C12.64–C12.69 and 104,
J and K are the two ends of [C12] (XII2 §0, restated in XII16 §1), with the same bar ⌈m/10⌉ throughout. A nice
two-run word has u + v = L = ⌈b/5⌉ > m/5, so one of its ends is long.

**Leaf 0, Proposition V (XII14 §5).** It covers 5 | m and m ≡ 2 (mod 4). It has no size condition and is a
two-line proof: digit count, and the digit sum mod 2. It covers m = 16,000,000 (5 | m) and m = 10⁹ (5 | m).

**Leaf 1, the whole-base families** (the union of the exception columns of (L)). Each recorded entry in
`EXPERIMENTS.md` was opened. The forced ranges are exact integer arithmetic (`sizes.out`).

| m | forced by m > 16·10⁶ (and < 10⁹) | recorded range | how the gap's sub-range is covered | label |
|---|---|---|---|---|
| 3P | 5,333,334 ≤ P < 3.34·10⁸ | C12.16: every P ≥ 3,700,000, under (H), which C12.15 Theorem E gives for P ≥ 631 | P < 10,819,336: range A (one run, sampled re-check by separate code); 10,819,336 ≤ P < 44,184,955: the bridge plus X₂; P ≥ 44,184,955: Theorem C | written, checked three times; computations part of the result |
| 4P | P > 4,000,000 | C12.32: every P ≥ 4,000,000 | written, whole range | contributed, checked twice |
| 8P | P > 2,000,000 | C12.34: every P ≥ 2,000,000 (pairs form, enough for C12) | written, whole range | contributed, checked twice |
| 9P | P ≥ 1,777,778 | C12.13: every P ≥ 10⁶ | 1,777,778 ≤ P < 4,775,437: Theorems A and B plus the bridge (the bridge was re-run in full by the third reading); P ≥ 4,775,437: Theorem C | written, checked three times; computations part of the result |
| 2^i | 24 ≤ i ≤ 29 (2²⁴ = 16,777,216, 2²⁹ < 10⁹ < 2³⁰) | C12.37: every e ≥ 24 | **the whole gap part is 24 ≤ e ≤ 29, the exhaustive computation** (the written part starts at e = 30), re-run here in full | contributed, checked three times |

- **9P: no hole.** C12.13's "exact state" covers every P ≥ 10⁶ as three adjacent ranges:
  - 10⁶ … 1,777,777 by XII9 Corollary 5;
  - 1,777,778 … 4,775,436 by A, B and the bridge;
  - ≥ 4,775,437 by Theorem C.

  So the whole forced interval from 1,777,778 up to where Theorem C starts is covered, by Theorems A and B with
  the bridge.
- **3P: no hole.** The three ranges join at 10,819,336 and 44,184,955 with strict inequalities, as checked by the
  third reading of XII13.

**Leaf 2, every other base: the hypothesis of C12.59.** C12.59 has range 16·10⁶ < m < 9·10¹², needs 5 ∤ m and
m ≢ 2 (mod 4), and was read a third time in `pr76/CHECK-C.md` §2. Take any digit 0 ≤ x ≤ m with a long end.

- *x = 0, x = m:* XII5 §0 gives J(0) = 0, J(m) ≤ 1 and K(m) = 2. The leading digit a is never 0, so neither of
  these has a long end.
- *Units (g = 1):* C12.64 and C12.65 apply for m ≥ 16,000,000 of any factorisation.
  - x = ±1 is closed by XII15 Lemma T, which needs only m ≥ 9.
  - x = ±1 + a·m/h with 2 ≤ h ≤ 9 is closed by C12.60. Its size condition 2048(h² + 2)² is at most 14,108,672,
    below 16·10⁶.
  - Every other row of C12.64 is closed by the C12.65 certificate on 16·10⁶ ≤ m < 10⁹, or by C12.65(a).
  - So no unit is long.
- *Non-units, (g, d) rows:* C12.66 uses XII15 Lemma B(c), g ≤ 10, valid for m > 440 (no threshold problem). With
  5 ∤ m and m ≢ 2 (mod 4) it gives the seven rows.
- *Relation:* C12.67 (m ≥ 16·10⁶, no upper bound) gives Q·X = g·m·A + τ with gcd(Q, A) = 1, 1 ≤ Q ≤ 64 and
  1 ≤ |τ|/g ≤ 300. Here g | τ because g | X.
- *Table and the three triples:*
  - C12.68 (m ≥ 16·10⁶) writes the relation as Q·X/g = m·A + u, with u = τ/g and t = |u|, and puts (g, d, Q, t)
    in the table.
  - C12.69 (16·10⁶ ≤ m < 10⁹; its certificate reaches m ≤ 10⁹) then gives (g, Q, t) in the eleven classes or in
    (3, 1, 6), (4, 1, 6), (9, 4, 3).
- *The residual triples:*
  - (L) is stated for m > 16·10⁶, 5 ∤ m, m ≢ 2 (mod 4), any A and any Q. It therefore applies to the relation
    that C12.69 delivers (gcd(Q, A) = 1 is a special case), and its g is the same gcd(m, x²).
  - The base is outside the exception column of every row, because the union of those columns was set aside in
    leaf 1.
  - So the digit is short, a contradiction.
- *What is left* is a digit in the eleven classes, which is exactly C12.59's hypothesis. C12.59 then closes the
  base. Inside C12.59, its own exception shapes are closed by whole-base rows:
  - in the gap these are 3·2^i (C12.41, 23 ≤ i ≤ 28), 7·2^i (C12.58, 22 ≤ i ≤ 27), 3^e (C12.35, e = 16–18,
    computed), 9·2^i (C12.40, 21 ≤ i ≤ 26, computed), 4·3^j (C12.38, 14 ≤ j ≤ 17) and 2^i·3^j with i, j ≥ 3
    (C12.46, computed);
  - the same five families as above.

**Conversions, one digit followed through every interface** (`ends_all.out`; verified by `Q·X == g·m·A + τ` in
integers). m = 16,160,691 = 3·2309·2333 and x = 5,467,911. Then:
- g = 3, d = 3, Q = 1, u = −6, τ = −18, A odd.
- (g; Q; |τ|) = (3; 1; 18) ↔ (g, Q, t) = (3, 1, 6).
- Row (3, 3) at Q = 1 has step 3 and bound 24, and t = 6 is in it, so the digit is in the table.
- C12.69 sends it to the residual triple (3, 1, 6).
- (L) applies with U = m/3 = 2309·2333 (not prime), D = 2309, H = 2333 > 2300, G = 3, B = 3A, h = 6e, c = 25.
- Its exact ends are J = 2,891 and K = 3,507, against ⌈m/10⌉ = 1,616,070.

The same check was done for three more digits:

| m | x | (g, d) | Q | u | (L) branch |
|---|---|---|---|---|---|
| 16,004,648 = 8·11·181,871 | 13,665,670 | (4, 8) | 1 | 6 | (4, 1, 6), j = 1, G = 8 |
| 16,254,423 = 9·1327·1361 | 11,616,825 | (9, 9) | 4 | 3 | (9, 4, 3); smallest allowed H region, H = 1361 |
| 23,068,672 = 2²¹·11 | 20,716,810 | (4, 8) | 1 | −6 | (4, 1, 6), j = 19, §3 with H = 11 ≤ 60 |

**The eleven classes agree.** C12.63's (g; Q; |τ|) list, C12.69's (g, Q, t) list and 104 §5's list are the same
eleven under |τ| = g·t. The three residuals are (3; 1; 18), (4; 1; 24) and (9; 4; 27). C12.56 and C12.57 state their
classes with ± T = τ and do not require gcd(Q, A) = 1. So the coprime relation delivered by the chain is an
instance of their hypothesis. **No conversion loses a case.**

**104 §4, checked as a proof of the exhaustion** (`sizes.out`, exact rationals at the smallest admissible m):

- **(3,1,6).**
  - m is odd: if m is even then 4 | m, so x must be odd, and then X is odd while 3mA + 18e is even.
  - 9 ∤ m.
  - U = m/3 is prime to 30 and at least 5,333,334.
  - Composite U gives H ≥ 2,310 ≥ 1,458 = 2·27².
  - (3): 1/7 + 150/2310 = .2078 < .294.
- **(9,4,3).**
  - m is odd.
  - 27 | m is impossible: it would need 4y³ ≡ ±1 (mod 9), and cubes are 0, ±1 mod 9.
  - H ≥ 1,334 ≥ 450.
  - (3): .3767 < .882.
- **(4,1,6).**
  - 3 ∤ m, and m = 4·2^j·U.
  - j = 0: H ≥ 2,001 ≥ 1,458, and (3) gives .2178 < .392.
  - j = 1: H ≥ 1,415 ≥ 450, and (3) gives .1980 < .784.
  - j ≥ 2 with H ≥ 450 (D = 2^{j−1} ≥ 2): (3) gives 1/2 + 78/450 = .6733 < .784.
  - j ≥ 2 with 7 ≤ H ≤ 449: R = 2^{j−1} > 16·10⁶/(8·449) = 4,454.3, so R ≥ 8,192 ≥ 144. R ∤ 3H because R is even
    and 3H is odd.
  - The spans of §3 are below m/12 < 49m/500:
    - for H ≥ 61, H + 2R < RH/3 ⟺ (R − 3)(H − 6) > 18;
    - for H ≤ 60, 3H + 8R < 2RH.
  - The exceptions are exactly: U prime at j = 0, 1 (4P, 8P), and U = 1 at j ≥ 2 (2^i). U = 1 at j = 0, 1 gives
    m = 4 or 8, outside the gap. j ≥ 2 with U composite, small or large, is covered by §2 or §3.
- In every §2 use, gcd(2h, H) = 1 because H | U and U is prime to 30. G | 2B holds in all four uses.
- The first condition of (2) reduces to 4|h| ≤ m.
- Nothing falls through.

**The end dictionary** (XII16 §1 (E), from XII5 Lemma 1(c)): if no window of W consecutive positions is free of
repeats, then J ≤ ⌈W⌉ − 1 and K ≤ ⌈W⌉ + 5. The case K = 7 lies below every bar. At m = 16,000,001,
⌈m/10⌉ = 1,600,001 and ⌈49m/500⌉ + 5 = 1,568,006, a gap of 31,995. 104 §1's reading of the Lean `Z` matches
this: raw(k) = bX(m²k(k − 1) + 2mk + 2), T = 2m³, raw/T = bF(k)/m, and ⌊bF/m⌋ mod b = ⌊b{F/m}⌋ at every integer
k. I did not open the Lean files to confirm this.

**Is any base of the gap in none of the cases? No.**
- 5 | m or m ≡ 2 (mod 4): leaf 0.
- Otherwise m is in the five families (leaf 1) or not.
- If it is not, every digit is either short, or a class digit, which C12.59 handles.

## 2. The joints

- **b = 16,000,000.** C12.44's merge lists every base 1,000,002 … 16,000,000 with b mod 5 ≠ 1, so m = 15,999,999
  is computed. 1,000,001 ≡ 1 (mod 5) has no nice number by Proposition V(i). m = 16,000,000 is Proposition V.
  From m = 16,000,001 the gap chain applies, and every input there is stated for m ≥ 16·10⁶ or m > 16·10⁶.
- **m = 10⁹.** C12.69 and the C12.65 certificate cover m < 10⁹ (both certificates reach m ≤ 10⁹). C12.63 covers
  m ≥ 10⁹, and m = 10⁹ is also Proposition V. No base is on neither side.
- **What C12.44 rests on** (`PUSH24/XII6/anvil/RESULT.md`):
  - One run of `bridge.c` on the cluster, merged and checksum-verified here: 12,000,000 bases, 0 nice two-run
    words, and every block's self-test on 15 reference bases.
  - A different program (`c12pairs_e`) re-ran 355 bases with all digits: 205, plus 150 random above 7.6·10⁶. It
    also checked 600 bases on every reported value and on the slow-coset candidates. There were no differences.
  - Completeness on digits outside the candidates elsewhere rests on the run's sieve.
- **Below 10⁶:**
  - b ≤ 100,000 by two programs (C12.1, C12.7);
  - 100,001 … 1,000,000 by `bridge.c` once (C12.9), with 5,309 bases re-run by an independent program (C12.27).

  The ranges join at 100,000 | 100,001 and 1,000,000 | 1,000,001.
- **So "conjecture 12 for b ≤ 16,000,000" follows as recorded**, with the label "exact computation, one main
  program, partial independent re-runs".

## 3. Spot recomputations (own code)

- **102, second test at (4, 4, 3, 6), r = 3** (`second.py`, `second.out`). This is my own reading of §§1, 2 and 4.
  - Parameters: 10⁴·(w/g, p, c) = (830, 5100, 400).
  - Derived: f = .0038185, e₋ = 12, e₊ = 36, S = .0188999, s = .0178885.
  - base = .0543664.
  - Off-line extra ≤ .0042448. I summed over all (i, j), line points included, which can only lower the margin.
  - Line bound wp − 2Σ x_k y_k √(gcd(k,3)/3) = .0619718.
  - Margin **.00336**. The claimed lower bound is .00267, and A's interval is [.0026696, .0038613].
  - Method: floating point with explicit tail bounds beyond 2·10⁶ (tails ≤ 2·10⁻⁵). Rounding error is far below
    the margin. It is not a directed-rounding interval.
- **100, largest bound** 27·108·(57² + 9·14²) = 14,617,908 < 16,000,000, exact. This is the group-5 form
  d·r·(L³t² + gN³Q²) with the group maxima Q = 14 and t = 57 (Q ≤ 14 and t ≤ 58 in steps of 3), L = N = 1, r = 108.
  - The cap r = 108 and the membership of the line in group 5 were not recomputed (that needs NB `cap.py`'s
    calculation).
  - The bound has 9.5 % room.
- **92 (line (1,6), r = 1, .97501), 96 (row (9,27), .00202), 98 (row (4,8), (1,1), r = 4, .00085): not done.**
  Each needs a full re-implementation:
  - NB's price (base, axis, tail, the prime-power `joint`);
  - unit-list's spacing DP;
  - phase-box's alias sums.

  That was not possible to do faithfully in this reading. Each of these ledgers is still recomputed by one
  referee only (A of 92, 96, 98).

## 4. Controls from the definitions

**Validation of `ends.c`** (my digit forms from XII5 Lemma 1(a)–(c), 128-bit exact):
- It is identical to `brute.py` (big integers straight from the [C12] definitions) on all 838 digits of b = 31,
  50, 97, 128, 201, 343.
- It reproduces 500 of 500 lines of `PUSH24/XII11/data/elines_1001_1e6.txt`, including b = 1,294 (a residual long
  end below 2,000).

**Six real bases of the gap** (`gen.c` classifies every digit exactly as the chain does; `summ.out`). None is in a
special family, and each exercises a shape that §4 treats:

| m | shape | residual digits |
|---|---|---|
| 16,000,047 | 63P | none: (9,4,3) is empty when 7 \| m |
| 16,254,423 | 9·1327·1361 (smallest H allowed) | 6 of (9,4,3) |
| 16,160,691 | 3·2309·2333 (balanced) | 2 of (3,1,6) |
| 16,004,648 | 8·11·181,871 (j = 1) | 2 of (4,1,6) |
| 24,510,464 | 2¹⁷·187 (§3, H ≥ 61) | 2 of (4,1,6) |
| 23,068,672 | 2²¹·11 (§3, H ≤ 60) | 2 of (4,1,6) |

For each base the controls cover:
- every unit near ±1 (h ≤ 231) and near ±2 (h ≤ 159);
- every unit with x² ≡ ±N (N ≤ 5);
- 400 random units;
- every class digit and every residual digit;
- every in-table non-class digit;
- up to 400 each of box digits outside the table, non-units with no box relation, and digits with (g, d) outside
  the seven rows.

Results:
- **11,234 digits, exact J and K: no end ≥ ⌈m/10⌉ and no class or residual digit above ⌈49m/500⌉ − 1 / + 5.**
- Longest ends by category: units .00067·m; residuals .0099·m; table non-class .0103·m; box .0099·m; classes
  .0209·m.
- **(1) tested directly** (`runs.c`, `runs_res.out`): the longest run of pairwise distinct consecutive cube labels
  over k ∈ [−3·10⁷, 3·10⁷] for all 14 residual digits. That is 6·10⁷ window starts each, both signs of k,
  including the end windows.
  - Every run is ≤ ⌈49m/500⌉ − 1. The largest is 262,154 = .0114·m, at the (4,1,6) digits with j = 1 and the
    §3 case.
- **Contrast at the exception m = 4·4,000,037:**
  - the two (4,1,6) digits have cube-label runs of 2,000,019 = m/8 > 49m/500, so (1) fails there, as its exception
    column says;
  - their true ends are only .021·m;
  - the class digit m − 2 has ends m/8 (long). That base is closed by C12.32, as §5 does.

## 5. Slips (wording only, no effect)

1. 104 §5 table, row 3P: "C12.16 including its bridge". In the gap, 5,333,334 ≤ P < 10,819,336 rests on C12.16's
   **range A** (one run, sampled re-check), not on the bridge. The recorded range P ≥ 3,700,000 is right.
2. 104 §5 step 5 attributes b ≤ 16,000,000 to "C12.44 with the earlier verification through 10⁶". In full, that is
   C12.1 and C12.7 (≤ 10⁵, two programs), C12.9 (≤ 10⁶, one program; partly re-run in C12.27), C12.44, and
   Proposition V(i) for b ≡ 1 (mod 5).

## 6. Inputs of the recordable sentence, with their evidence

- **Proposition V** (XII14 §5): written, ours; elementary.
- **[C12]** (XII2 §0, XII5 §0, XII16 §1 (E)): written, ours, read many times.
- **C12.64** (unit list): written; checked twice; ledger recomputed in interval arithmetic by A of 92.
- **C12.65** (unit residuals): written; checked twice; certificate run by the contributor and re-implemented and
  run by A of 94. Inside it:
  - XII15 Lemma T;
  - C12.60 (checked twice).
- **C12.66**: written; checked twice; margins recomputed by A of 96.
- **C12.67**: written; checked twice; ledger by A of 98.
- **C12.68**: written; checked twice; calculation redone by A of 100.
- **C12.69**: written; checked twice; ledger and certificate redone by A of 102.
- **104 (L)**: Lean for `placed`, `translate8` and `shortTranslate8`; §§1 and 4 in writing. **Under check now (A, B)**;
  §4's arithmetic and the dictionary were also checked here.
- **C12.59**: conditional reduction; derived by two referees; read a third time (pr76 C). Its inputs:
  - C12.56 and C12.57 (checked twice; pieces in Lean);
  - C12.35 (3^e, e = 16–18 by computation re-run here; checked three times);
  - C12.38 (checked twice);
  - C12.39 and C12.40 (9·2^i, 21 ≤ i ≤ 57 by computation re-run here; checked twice);
  - C12.41 (checked twice);
  - C12.46 (computation re-run in full here; checked twice);
  - C12.58 (computation re-run in full here; checked twice);
  - the five families below.
- **C12.16** (3P): written; checked three times. It rests on C12.15 (H): written, checked twice plus a third
  reading. Its computations:
  - range A: author's prober, one run, sampled re-check by separate code;
  - the bridge and X₂: one run, audited by sample.
- **C12.32** (4P) and **C12.34** (8P): contributed, written, checked twice.
- **C12.13** (9P): written; checked three times. Computation X re-done by its checker; the bridge run and re-run in
  full.
- **C12.37** (2^i): checked three times. In the gap entirely by the exhaustive computation for e = 24–29, run by the
  contributor and re-run here in full.
- **C12.63** (m ≥ 10⁹): checked twice; third reading pr88 C.
- **C12.44** with C12.1, C12.7, C12.9 and C12.27: exact computation, as in §2.

## Not checked

- (L) itself beyond §4 and the dictionary: the Lean statements of `placed`, `translate8` and `shortTranslate8` (not
  opened) and the proofs of §§2–3 (A's and B's part).
- The ledgers of 92, 96 and 98.
- The cap r = 108 of 100.
- The certificates of 94 and 102.
- The whole-base theorems themselves (only their recorded statements, ranges and labels).
- C12.56, C12.57 and C12.59 beyond pr76 C.
- The cluster run's sieve completeness.

## Against the other reports

At 12:08 UTC, `contrib-checks/pr104/` held no `CHECK-A.md` or `CHECK-B.md`, so 104 has not been compared.
`pr106/CHECK-A.md` had appeared by then (finished 12:04 UTC), and I read it after everything above was written.

- It finds (P) PROVED AS STATED, from its own full exhaustion with 0 digits lacking a witness.
- It finds (H) PROVED AS STATED as an implication from 104 (L), C12.37 and C12.64–C12.69. It says the case split is
  exhaustive and every conversion is a superset relation.
- This agrees with §1 here, the joints between (g; Q; |τ|) and (g, Q, t) included.
- 106 gives a second, independent route at the four prime shapes. With it, the hypothesis of C12.59 holds in
  every base of the gap, not only outside the five families. 104 §5 does not need it.
- Nothing in that report contradicts this one.

## Rule breaches

None. Nothing of mine is left running on ivory or the M4. Every M4 run was a foreground call under `timeout`,
the longest 123 s.
