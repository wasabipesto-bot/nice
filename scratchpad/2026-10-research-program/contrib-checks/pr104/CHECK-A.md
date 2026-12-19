# PR 104 (`three-residuals`), referee A

Read in `~/projects/niceness-conjectures/contrib/lumen/three-residuals/` at the working copy `04c0fb0` (read-only).
Working files `contrib-checks/pr104/A/`; computation and Lean on eventeo in `~/research/contrib-check-pr104-a/`.
Started 11:51 UTC, report 12:15 UTC (ivory clock, `date -u`). `FIRST.md` was written before the proof was read.

## Verdicts

- **(L) the local statement of §1 with its exceptions: PROVED AS STATED.** Its two engines are Lean theorems whose
  statements match the written use exactly; the factor choice of §4 and the dictionary to ends are correct
  line by line; every arithmetic claim recomputed exactly. Two wording slips, no gap.
- **(S) the synthesis of §5 as an implication: PROVED AS STATED** (as an implication: the inputs are not vouched for).
  Every base 16,000,000 < m < 10⁹ falls into exactly one of the cases, each input is used inside its recorded range and
  in its recorded form. One citation slip in the 3P row (it names the bridge; the forced range starts inside range A
  of C12.16, a different computed part with a lighter label), no hole.

## Recordable statements

**(L).** Let m = b − 1 > 16,000,000 with 5 ∤ m and m ≢ 2 (mod 4), 1 ≤ x < m, X = x³, g = gcd(m, x²), and let
Q·X = g·m·A + τ for integers Q, A, τ (no coprimality) with (g; Q; |τ|) = (3; 1; 18), (4; 1; 24) or (9; 4; 27). Unless
m = 3P (first), m ∈ {4P, 8P, 2^i} (second), m = 9P (third), P prime: for every integer a there are integers
a ≤ i < j < a + 49m/500 with Z(i) = Z(j), Z(k) = ⌊b·{F(k)/m}⌋ (all integers k); hence J(x) ≤ ⌈49m/500⌉ − 1 and
K(x) ≤ ⌈49m/500⌉ + 5, both < ⌈m/10⌉. No upper bound on m. The window statement: Lean (`placed`, `translate8`,
`shortTranslate8`) for the engines, writing for the choice of factors and the dictionary.

**(S).** IF Proposition V (XII14), C12.13, C12.16, C12.32, C12.34, C12.37, C12.64 + C12.65, C12.66–C12.69, C12.59 and (L)
hold as recorded, THEN no base with 16,000,000 < b − 1 < 10⁹ has a nice two-run number; with C12.44 (b ≤ 16,000,000),
Proposition V (b − 1 = 16,000,000) and C12.63 (ii) (b − 1 ≥ 10⁹), the only nice two-run root in any base is 69 in base
10 (conjecture 12 in every base), at the trust of the weakest input (list below).

## 1. Statement audit of the three Lean theorems (attack item 1)

Compiled from the working copy, unmodified (sha256 in `A/lean-sha256.txt`, identical in `A/lean.out`); my own
`A/Ax.lean` prints the statements, the definitions and the axioms.

- **The label.** `Wall.digit m X k = (raw/scale) % (m+1)`, `raw = (m+1)·X·(m²k(k−1) + 2mk + 2)`, `scale = 2m³`;
  `HeavyNine.Z` is the same expression. Lean's `Int` `/` and `%` are Euclidean (`ediv`/`emod`), i.e. floor and a
  non-negative remainder for the positive divisor 2m³ and m + 1. raw/2m³ = b·F(k)/m exactly, and
  ⌊b·F/m⌋ mod b = ⌊b·{F/m}⌋ (as b{F/m} < b). So the Lean label is the cube label of §1 at every integer k, negative
  included; `Wall.digit_eq` (compiled) states the same identity. Low cube digit j is Z(−j − 1), high cube digit j is
  Z(j − 1) (XII5 Lemma 1(c) = XII2 Lemma N(i)).
- **`placed`** (m X q D g H B t z w c a : ℤ): m = g·D·H, 0 < D, 0 < g, 0 < m, 0 < q, q·X = m·B + g·t, g ∣ 2B,
  2tz = 1 + Hw, 5 ≤ c, c odd, 2(c + 2)² ≤ H, 4|t|(m + 1) ≤ c·m, 500(H + 6cqD) < 49m ⊢ ∃ i j, a ≤ i ∧ i < j ∧
  500(j − a) < 49m ∧ digit i = digit j. This is (2) with G = g, h = t, gcd(2h, H) = 1 as a Bézout witness, and its
  conclusion is (1) exactly (j < a + 49m/500 strict, i ≥ a). X is any integer (noncubes allowed).
- **`translate8`**: X = 4mA + 24e, e = ±1, m = 8RH, 61 ≤ H, 6z = 1 + Hw, 144 ≤ R, ¬R ∣ 3H ⊢ ∃ l, a ≤ l ∧ 12(l + 2R − a)
  < m ∧ Z l = Z (l + 2R). No upper bound on H and no lower bound on m are needed here (§3 states H ≤ 449 and
  m > 16,000,000; harmless extra hypotheses).
- **`shortTranslate8`**: same with 7 ≤ H ≤ 60 and 16,000,000 < m instead of 61 ≤ H and ¬R ∣ 3H; same conclusion.
  §3's "gcd(6, H) = 1" is the Bézout hypothesis 6z = 1 + Hw.
- Both §3 conclusions give a pair i = l < j = l + 2R with j − a < m/12 < 49m/500 (12·49 = 588 > 500), so (1).

**Scan** (all six files: `Integral`, `Small` and the four imported, `heavy-nine/Nine`, `two-pair/Wall`,
`six-classes/Scaled`, `nine-translates/Translate`): clean, the only hits are `#print axioms` lines.
**Compile** (eventeo, systemd scope MemoryMax 7500M, `-DwarningAsError=true`, one file at a time, `A/lean104.sh`):
Nine 0, Wall 0, Scaled 0, Translate 0, Integral 0, Small 0, own Ax 0. `placed`, `translate8`, `shortTranslate8`:
[propext, Classical.choice, Quot.sound]. Log `A/lean.out`.

## 2. §4, shape by shape (attack item 2); exact arithmetic in `A/arith.py` → `A/arith.out`

- **(3; 1; 18).** X = 3mA ± 18. m even ⇒ x odd (2 ∤ g) ⇒ X odd, right side even: impossible. 3 | g ⇒ 3 | x; 9 | m would
  give 9 | gcd(m, x²). So U = m/3 is odd, prime to 3 (and to 5 by hypothesis). U prime: m = 3P (exception). Else D =
  least prime factor ≥ 7, H = U/D ≥ ⌈√U⌉. Least admissible U = 5,333,339 ⇒ H ≥ 2,310 > 2,300 ≥ 1,458 = 2·27².
  (3): 1/7 + 150/2310 = 0.20779 < 147/500. G = 3, B = 3A (3 | 6A), h = ±6, c = 25: 24(m + 1) ≤ 25m.
- **(9; 4; 27).** 4X = 9mA ± 27 forces m odd; x = 3y gives 4y³ = (m/3)A ± 1; 27 | m impossible mod 9 (4y³ ∈ {0, ±4}).
  U = m/9 prime to 30; least admissible U = 1,777,781 ⇒ H ≥ 1,334 ≥ 450 = 2·15². (3): 1/7 + 312/1334 = 0.37674 <
  441/500. G = 9, q = 4, B = 9A, h = ±3, c = 13.
- **(4; 1; 24).** 3 | m ⇒ 3 | x, contradicting g = 4. m = 4·2^j·U, U prime to 30.
  j = 0: U > 4,000,000 (least 4,000,001), H ≥ 2,001 > 1,458, (3) 0.21782 < 196/500 (G = 4, h = ±6, B = 4A, 4 | 8A).
  j = 1: U > 2,000,000 (least 2,000,003), H ≥ 1,415 ≥ 450, (3) 0.19798 < 392/500 (G = 8, h = ±3, 8 | 8A).
  j ≥ 2: U = 1 is m = 2^i; else U ≥ 7. H = U ≥ 450: D = 2^(j−1) ≥ 2, 1/2 + 78/450 = 0.67333 < 0.784. 7 ≤ U ≤ 449:
  R = 2^(j−1) > 16,000,000/(8·449) = 4,454.3, so R ≥ 8,192 ≥ 144, R even and 3U odd ⇒ R ∤ 3U (checked for every
  U ≤ 449 prime to 30); 7 ≤ U ≤ 60 goes to `shortTranslate8` (m > 16,000,000 given), 61 ≤ U ≤ 449 to `translate8`.
- In every §2 application H | U and U is prime to 30, so gcd(2h, H) = 1. Balanced and repeated factors (U = P·P′,
  P²) are covered because only D ≥ 7 and H ≥ √U are used; nothing else falls through: U = 1 occurs only at m ∈ {3, 9,
  4, 8} (below the range) or m = 2^i; U prime with j ≥ 2 is handled (no exception needed).
- **Slips (wording only):** (a) the (4; 1; 6) bullet says "j = 0 or 1. Then U > 2,000,000" and then uses H > 2000 at
  j = 0, which needs U > 4,000,000 (true since m = 4U > 16,000,000; not said). (b) "U = 7·P" in the attack list is
  vacuous: ±2·3⁻¹, ±4⁻¹ and ±3 are not cubes modulo 7, so a factor 7 of U leaves no residual digit in any row
  (observed: 0 digits at m = 4·2^20·7); the argument does not depend on it.

## 3. The dictionary (attack item 3)

XII16 §1 (E), from [X5.1]: J(x) = v makes Z(−1), …, Z(−v) distinct; K(x) = u ≥ 8 makes Z(z₃), …, Z(u − 5) distinct,
u − 4 − z₃ ≥ u − 6 consecutive integers (z₃ ≤ 2); K ≤ 7 is below any bound. With W = ⌈49m/500⌉ = the number of
integers in [a, a + 49m/500): J ≥ W would put W distinct labels in the window a = −W; K ≥ W + 6 likewise. So
J ≤ W − 1, K ≤ W + 5. W + 5 < ⌈m/10⌉ iff (enough) m/500 > 6; at m = 16,000,001: W = 1,568,001, W + 5 = 1,568,006 <
1,600,001. Correct, signs included.

## 4. (S), step by step (attack item 4)

Partition of 16,000,000 < m < 10⁹: (a) 5 | m or m ≡ 2 (mod 4): Proposition V. (b) otherwise m ∈ {3P, 4P, 8P, 9P, 2^i}:
whole-base results. (c) otherwise: C12.59, whose hypothesis is supplied at that base by units (C12.64 + C12.65),
non-units C12.66 → C12.67 → C12.68 → C12.69 → eleven classes or a residual triple, and a residual triple contradicts
(L) because (b) removed the union of the exception columns. Every base is in a case. Interfaces: C12.67 gives
Q·X = g·m·A + τ, gcd(A, Q) = 1, g | τ, t = |τ|/g; C12.68 and C12.69 use the same Q·X/g = mA + u, g = gcd(m, x²); the
residual triples (3,1,6), (4,1,6), (9,4,3) are (3; 1; 18), (4; 1; 24), (9; 4; 27), and (L) needs no coprimality, so it
applies; the eleven (g, Q, t) of step 3 are exactly C12.59's eleven (g; Q; g·t). x = 0, m: J(0) = 0, J(m) ≤ 1, K(m) = 2.
Joints: b ≤ 16,000,000 (m ≤ 15,999,999) C12.44; m = 16,000,000: 5 | m, V; m = 10⁹: 5 | m, and C12.63 from 10⁹.

Inputs, recorded range, use, label (from `EXPERIMENTS.md` and, for the computed parts, the entries' own text):

| input | recorded range | needed | label |
|---|---|---|---|
| Prop. V (XII14, C12.23) | 5 ∣ m or m ≡ 2 (4) | same | written, checked twice |
| C12.16 (3P) | P ≥ 3,700,000 (Thm C ≥ 44,184,955; bridge 10,819,336–44,184,955; range A 3.7·10⁶–10,819,336), under (H) = C12.15 Thm E (P ≥ 631) | P ≥ 5,333,334 | written, checked three times; bridge and X, X₂ computed and checked; **range A (5.33–10.82·10⁶ is in it) one run of the author's prober, sample-verified by separate code, its README reasoning not read by a second reader** |
| C12.32 (4P) | P ≥ 4,000,000 | P > 4,000,000 | contributed, checked twice |
| C12.34 (8P) | P ≥ 2,000,000 (pairs only) | P > 2,000,000 | contributed, checked twice |
| C12.13 (9P) | P ≥ 10⁶ (Thm C ≥ 4,775,437; Thms A, B + bridge 1,777,778–4,775,436) | P ≥ 1,777,778 | written, checked three times, bridge re-run in full |
| C12.37 (2^e) | e ≥ 24 (24–29 computed, re-run here) | 24 ≤ e ≤ 29 | contributed, checked three times |
| C12.64 + C12.65 | m ≥ 16,000,000, any m | gap | contributed, each part checked twice; ledger and certificate each by one referee |
| C12.66, C12.67, C12.68 | m ≥ 16,000,000, 5 ∤ m, m ≢ 2 (4) | gap | contributed, checked twice each |
| C12.69 | 16,000,000 ≤ m < 10⁹ | gap | contributed, checked twice; ledger, certificate by one referee |
| C12.59 | 16,000,000 < m < 9·10¹² | gap | conditional reduction derived by two referees (own inputs C12.56, C12.57 and its whole-base shapes) |
| C12.63 (ii) | m ≥ 10⁹ | m ≥ 10⁹ | contributed, checked twice |
| C12.44 | b ≤ 16,000,000 | same | exact computation by one program; samples by a different program |
| (L) | m > 16,000,000 | gap | this PR; Lean engines, written rest; this report |

The 9P row: m = 9P > 16,000,000 gives P > 1,777,777.8; C12.13's exact state covers P ≥ 10⁶, with no hole at
1,777,778–4,775,437 (Theorems A, B and the bridge). **Slip:** §5's 3P row cites "C12.16 including its bridge,
P ≥ 3,700,000"; the bases 5,333,334 ≤ P < 10,819,336 rest on range A (addendum of C12.16), not on the bridge; the
recorded range covers them, but the label for that stretch is the lighter one above. Nothing else in the gap is in
none of the cases.

## 5. Tests (own code, `A/lemtest.py`; outputs `A/fg.out`, `A/bg.out`; eventeo, one process, nice 15)

- `placed`: 1,500 random instances with noncube X (G ∈ {1, 2, 3, 4, 6, 8, 9, 12}, q ≤ 4, c ∈ {5, …, 25}, H at
  2(c + 2)², D = 1 allowed), longest injective run of exact labels over 4m + 3W positions: always < W. 0 failures.
- `translate8`: 9 parameter sets at the edges (H = 61, R = 144, 145, 146; H = 449; H = 1001; R = 4096), every a over
  4 ranges: the least l ≥ a with Z(l) = Z(l + 2R) always has l + 2R − a ≤ 0.0067m < m/12. 0 failures.
  `shortTranslate8`: H = 7, 11, 13, 17, 19, 29, 49, 59 at m just above 16,000,000: worst 0.0358m (H = 7). 0 failures.
- Real residual digits (2 per modulus), longest injective run in [−2W, 2W): 3·P·P′, 3·P², 3·11·P, 9·P·P′, 9·11·P,
  9·P², 4·P·P′, 4·11·P, 8·11·P, 8·P·P′, 16·P, 128·P, 4096·P, 4·2^14·451, 4·2^14·449, 4·2^17·59, 4·2^20·11: all < W;
  largest 0.0625m (16·P). Contrast at the exceptions (4P, 9P, 3P just above 16,000,000): runs 0.125m, 0.111m,
  0.115m ≥ W (expected; those bases are closed by the whole-base results, not by (L)).

## Not checked

The inputs themselves (only their recorded statements, ranges and labels); the written proofs of §§2–3 beyond the
Lean statements (Lean proves them); B's item (5) in full (exact J, K at many moduli); the contributed `test.py` and
`reproduce.sh` (read, not run). No third reading of the chain (referee C).

## Rule breaches

None. One short script on ivory (`arith.py`, under a second, niced, capped); nothing written under `/tmp` or
`/dev/shm`; everything else on eventeo, one process at a time; nothing of mine is left running on ivory or eventeo.
