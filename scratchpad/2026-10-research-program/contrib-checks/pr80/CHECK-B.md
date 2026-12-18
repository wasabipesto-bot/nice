# PR 80 (`six-classes`, issue 79): referee B

*Written 2026-12-18 between 12:51 and 14:05 UTC by referee B. I did not read referee A's files and did not run
any contributed program. My working files are in `pr80/B/`: `FIRST.md`, the programs `digits.py`, `scan.c`, `run.py`,
`casegen*.py`, `analyze.py`, `validate*.py`, the case lists, the raw outputs `out_*` and the summaries `summary_*.txt`.
The computation ran on the M4 in `~/claude/contrib-check-pr80-b/`, as one process at a time at nice 19.*

## Verdict

**PROVED AS STATED (class-conditional), as far as B checked it.** My digit scans found no counterexample. Every
excepted shape that I scanned does show the long runs, and every non-excepted shape that I scanned stays at or below
m/12 + 7. That is under the bar 49m/500 by a factor of 0.85 or less. I read the written case split, the zero-residue
step, the placement and the end dictionary, and recomputed every size inequality: all hold. I found no gap. The local
wall criterion rests on `two-pair/Wall.lean` (C12.52) and on `Scaled.lean`/`Short.lean`. Referee A compiles those; B
did not compile any Lean.

## Recordable statement

Let m = b − 1 > 16,000,000 with 5 ∤ m and m ≢ 2 (mod 4). Let x be a digit with g = gcd(x², m) and Q·x³ = g·m·A ± T,
where (g; Q; T) is one of (3;1;9), (4;1;8), (4;2;16), (4;1;16), (7;1;49) or (8;1;64). Then every window
[a, a + 49m/500), a ∈ ℤ, contains two equal cube labels, unless (row, m) is excepted:
- (3;1;9): m = 3P or 3·2^i;
- (4;1;8) and (4;2;16): m = 4P, 8P, 2^i or 3·2^i;
- (4;1;16): m = 4P;
- (7;1;49): m = 7·2^i;
- (8;1;64): no exception.

Outside the exceptions, J(x) ≤ ⌈49m/500⌉ − 1 and K(x) ≤ ⌈49m/500⌉ + 5, both < ⌈m/10⌉.

**This is class-conditional.** It bounds digits that are assumed to lie in these six classes. Below the threshold of
the classification (Theorem S, recorded from 10¹⁴ in C12.51) it says nothing about other digits, so by itself it
closes no base in 16,000,000 < m < 10¹⁴.

## The derived sentence: "the one remaining shape for a nice word with such a long digit is g = 7, m = 7·2^i"

Setting: a nice two-run word [a]^u[c]^v. By [C12] (XII2 §0), u + v = L = ⌈b/5⌉, u ≤ K(a) and v ≤ J(c), so one of
u, v is ≥ ⌈L/2⌉ ≥ ⌈m/10⌉. Assume that this long run's digit is in one of the six classes. The derivation, step by step:

1. **[V]** (XII14 Proposition V) disposes of 5 | m and of m ≡ 2 (mod 4).
2. **PR 80 together with (E)** (XII5 Lemma 1(c), XII16 §1) gives J, K < ⌈m/10⌉ outside the table. So m is one of the
   table's shapes.
3. Each excepted shape except 7·2^i is closed for m > 16,000,000 by a recorded statement of "no nice two-run
   number" (the threshold arithmetic is in C12.44 = `PUSH24/XII6/anvil/RESULT.md` §4):
   - 3P: P > 5.33·10⁶ ≥ 3.7·10⁶, C12.16;
   - 4P: P > 4·10⁶, C12.32;
   - 8P: P > 2·10⁶, C12.34;
   - 2^i: i ≥ 24, C12.37;
   - 3·2^i: i ≥ 23, C12.41.
4. **7·2^i** has i ≥ 22, since 7·2^21 is inside the exact run (C12.44). C12.49 covers it from 2·10¹⁷, and C12.53 (S3)
   re-proves it at 10¹⁴ for i ≥ 44. So what remains open is exactly 22 ≤ i ≤ 43, the 22 bases of PR 82.

So the sentence is correct, with that range. **Slip:** NOTES.md cites "the combined conclusion of C12.46" for the smooth
exceptions. The shapes that are actually needed, 2^i and 3·2^i, are the rows C12.37 and C12.41, which C12.46's
combined line only cites; C12.46 itself is the i, j ≥ 3 family. The sentence is also class-conditional: a long digit
outside these six classes, or with g = 9 (PR 78), or a unit digit below 10¹⁴, is not covered.

## Exception table against XII16 Theorem L (§6) and the exact run

**Against Theorem L's table.** PR 80's table is Theorem L's table with two changes:
- 3·2^i is added to (4;1;8) and (4;2;16). This is harmless over-inclusion: in my scan, (4;1;8) at 3·2^23 has a longest
  run of only .042m, while (4;2;16) there reaches .131m.
- For (4;2;16), the family 2^e·H with H ≤ 21,510 is cut down to 2^i and 3·2^i (by `small_four` and the H ≥ 256 branch).

**Against the exact run** (`ends_by_class.txt`). Its long ends lie at 3P and 6P (g = 3), and at 4P and 8P (g = 4). All of
these are excepted or have m ≡ 2 (mod 4). No missing shape was found.

**Vacuous cells** (found while generating digits, and true by residues):
- g = 3 needs v₃(m) = 1, so the 9·2^i-type moduli carry no g = 3 digit. It also needs ±9 to be a cube residue at
  every prime of m, so 7 ∤ m and 13 ∤ m (for example, 3·7·P has no class digit).
- (4;1;16) needs 7 ∤ m and 9 ∤ m.
- g = 7 needs 9 ∤ m.

## The written parts, recomputed

The case split covers every m outside the table. For each branch I checked that the conditions gcd(2t, H) = 1 or
gcd(t, H) = 1, g | 2B (or g | B for half-integral centres) and H ≥ 2(c+2)² hold. The widths, as fractions of m:

| branch | width / m | below 49/500 = .098? |
|---|---|---|
| g = 8 | 1/16 + 198/m | yes |
| g = 7, m odd | 1/14 + 174/m | yes |
| g = 3, 7 with p ≤ 2000 | ≤ 1/21 + 0.006 | yes |
| g = 3, R ≥ 4, p > 2000 | (1/4 + 78/2001)/3 = .09633 | yes (tightest written margin) |
| g = 7, same branch | .337/7 | yes |
| g = 4, R = 1, p = 3, c = 17 | (1/3 + 102/2001)/4 = .0961 | yes |
| g = 4, R = 2 | ≤ (1/6 + 102/1414)/4 | yes |
| g = 4, R ≥ 4, H ≥ 256 | (1/8 + 54/256)/4 | yes |
| `small_four` (D ≥ 15,686) | H + 31D/12 < 2.744D ≤ 49m/500 | yes |

Further checks:
- `scaled`'s choice of r: if u < c then u ≤ c²/4 because c ≥ 5, so the step (u−1)(c² − 4u) ≥ 0 is valid.
- Zero residue (H | a₀ = f²tD): the translated wall's v is integral (f = 2) or even (f = 1). It occurs exactly at
  m = 3P², 4P², 8P², and I scanned those shapes: the longest runs are ≤ .0005m.
- The pairs used are j = fr and 3fr, which is the true (1, 3) form; the false q·D = 2 shortcut is not used.
- The 1.02·10¹⁰ size condition of L₀ is replaced by the reduced bound H ≥ 2(c+2)², and all H in the split exceed it at
  m > 1.6·10⁷.

## Digit controls (own code)

**Programs.**
- `digits.py` builds the class digits by CRT of the roots of Q·y³ ≡ ±T modulo g·m, then filters on gcd(x², m) = g.
- `scan.c` computes Z(k) = ⌊b·N(k)/m³⌋ by an exact 128-bit recursion and finds the longest Z-injective run over each
  stretch by a two-pointer. This tests every window start in the stretch, negative positions included.

**Validation.**
- The labels agree with the b-adic high and low cube digits: 170,154 checks at b < 140.
- The class-digit sets agree with brute force at 1,542 (m, row) pairs.
- The C labels agree with Python big integers: 750 labels, up to m ≈ 1.07·10⁹ and |k| up to 3m².

**Coverage.**
- 507 digits, 82 moduli from 16,003,011 to 540,680,628, 176 (modulus, shape, row) cells, 702 stretches, about
  5.65·10¹⁰ window starts tested.
- Every start in [−3m, 3m − W] at 37 small moduli (1.6–1.9·10⁷) and in [−1.2m, 1.2m − W] at about 33 more.
- At 1.2·10⁸–5.4·10⁸: the stretch [−.3m, .3m) and three random stretches of .3m anywhere in |k| ≤ 2m².
- Shapes covered: 12P, 24P, 48P, 16P, 3·11·P, 3·17·P, 3·p·P, 3·P·Q, 3·P², 3·16·P, 3·4·P·Q, 3·2^19·11, 3·2^10·P,
  4·9·P, 4·3·7·P, 4·P·Q, 4·P², 4·3^14, 4·3^17, 4·7^8, 9·2^21, 9·2^25, 2^i·7, 2^16·253, 2^21·253, 2^16·257, 2^17·243,
  2^15·511, 3·2^20·7, 3·4·7·11·13·17·19·23, 7P, 7·4·P, 7·3·P, 7·P², 7·4·P², 7·3·2^20, 7·3·2^24, 7·2^18·11,
  7·2^10·P, 7·24·P, 8P (g = 8), 8·3·P, 8·P·Q, 8·P², 8·3^14, 8·7^8, 8·3·7·P.

**Results.**
- **No window without a collision at any non-excepted (row, m).**
- **Tightest case:** 12P, for the rows (3;1;9) and (4;2;16), at every size scanned. At m = 16,100,124 (x = 4,926,207,
  g = 3) the longest run is 1,341,684 = m/12 + 7, against ⌈49m/500⌉ = 1,577,813.
- Next tightest: 7P at m/14, 16P and 8P (g = 8) at m/16, 2^22·7 under (4;2;16) at .0716m.
- **Controls at the excepted shapes** reach the bar, as they should:

  | shape | longest run / m |
  |---|---|
  | 3P | .1667 |
  | 4P | .125–.1306 |
  | 8P | .125 |
  | 2^24 | .1312 |
  | 3·2^23 (g = 3) | .2264 |
  | 7·2^22 | .1241 |

## Not checked

- The Lean files: not compiled by B. I read the statements of `scaled` and `small_four` and scanned both files:
  nothing found except `#print axioms`.
- XII16 Lemma 1 and `Wall.lean`: not re-derived.
- The large moduli (> 2·10⁸) were scanned at only one digit per row and only at about 14 shapes. Nothing was scanned
  above 5.4·10⁸.
- Cells with no class digit could not be tested (they are vacuous).

Nothing of mine is left running on the M4 or on ivory. The only computation on ivory was a few seconds of niced
validation. I wrote nothing under /tmp.
