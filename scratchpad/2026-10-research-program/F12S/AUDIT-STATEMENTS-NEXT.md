# F12S, second level: audit of the statements (role Z, second round)

Written 2026-12-20, 03:35–03:45 UTC (`date -u`), by the independent statement auditor, alone. Subject:
`F12S/sketch/Next.lean` §§1–2 (the new definitions and the twelve fields of `In59` and `In63`) against the record.
I did not read proofs and wrote no Lean. Working files: `F12S/audit-z2/` (`checks.py`, `checks.out`; run on the M4
in `~/claude/f12s-z2/`, one process, `nice -n 19`, standard library only; nothing computed on ivory).

## 0. Verdict, defects first

**No defect.** No field is stronger than or different from its record. Eight fields are EXACT, four are WEAKER in a
harmless way. `c12_0` is [C12] exactly, for every b ≥ 3, with no hidden b mod 5 condition. The new definitions
match the papers. No field is vacuous or unusable, and none contains `c12_59` or `c12_63` wholesale. Two remarks,
neither in a statement:
1. **The designer's note 1 is worded wrongly; its substance is right.** C12.56's recorded statement *does* include
   (9;3;27): the source, `pr78/CHECK-A.md` and the entry all list five classes and add that (3,27) "is empty here".
   The field lists four, which makes it WEAKER, and the emptiness lemma `nine_three_empty` is true (§3).
2. **[C12] at a = m.** XII2 §0's sentence "these forced digits are digits of n², n³" is false at a = m ((a/m)² = 1).
   The field still holds there, but only through the convention K ≥ 7: a nice word with a = m has u ≤ 2
   (`DAN12/C12/SKETCH.md`, "for a = m the two leading digits of n² are both m as soon as u ≥ 3"; re-derived in §2).

## 1. Each field against its record

Read for every field: the EXPERIMENTS entry, the referees' recordable statement, and the head of the source text.

| field | verdict |
|---|---|
| `c12_0` | EXACT (§2) |
| `c12_56` | WEAKER: four of the five recorded classes (the fifth is empty) |
| `c12_57` | EXACT |
| `c12_41` | EXACT |
| `c12_58` | WEAKER: conclusion only |
| `c12_35` | EXACT |
| `c12_40` | WEAKER: conclusion only |
| `c12_38` | EXACT |
| `c12_46` | WEAKER: conclusion only |
| `c12_62` | EXACT |
| `c12_63i` | EXACT |
| `c12_55` | EXACT to the recorded Consequence |

**`c12_56` (C12.56; `pr78/CHECK-A.md`; `nine-translates/NOTES.md` "Result").**
- Hypotheses: m > 16·10⁶ (strict, as in all three), 5 ∤ m, 9 | m, m/9 composite with a prime factor other than 2
  and 3; 1 ≤ x < m; gcd(x², m) = 9; Q·x³ = 9mA + eT, e = ±1. The field has each. No gcd(A, Q) and no condition mod 4,
  as the source says ("No primitivity of the relation and no condition on m modulo 4 are needed").
- Classes: the record has five, (1,27), (1,54), (2,27), (2,54), (3,27). `NineCls` has the first four. WEAKER,
  harmless: (3,27) is empty whenever 9 | m (§3).
- Conclusion: "a ≤ i < j < a + m/12, Z(i) = Z(j)" for every integer a. `Window12` writes j < a + m/12 as
  12(j − a) < m, which is equivalent. Z is XII16's cube label with X = x³; the package's `Z_eq_lab` identifies
  `HeavyNine.Z` with `lab`.
- **`Cond56` and "composite"**: settled below.

**"Composite" (the designer's question).** The source says "m/9 a composite integer with a prime factor other
than 2 or 3" and "the cases m = 9P with P prime and m having only factors 2 and 3 are outside the statement".
`pr78/CHECK-A.md` uses it the same way. Its divisor choice has two branches:
- branch (ii), D₀ = 1, takes D = the least prime p ≥ 7 of m/9 and needs "H ≥ p because m/9 is composite";
- "composite" is used nowhere else.

So "composite" means "> 1 and not prime". Given a prime factor p ∉ {2, 3}, m/9 ≥ p > 1, so "composite" reduces to
"not prime". That is `Cond56` exactly: 9 | m ∧ ¬(m/9).Prime ∧ ∃ p prime, p | m/9, p ≠ 2, 3. Its complement inside
9 | m is "m/9 prime or m/9 = 2^i·3^j (1 included)", which is the record's excluded set. EXACT.

**`c12_57` (C12.57; `pr80/CHECK-A.md`; `six-classes/NOTES.md` "Statement").**
- Hypotheses: m > 16·10⁶ strict; 5 ∤ m and m ≢ 2 (mod 4), which is `Adm`; 1 ≤ x < m (A and the source; the entry
  says "a digit"); g = gcd(x², m) is `gN`; Q·x³ = g·m·A ± T, written with T : ℤ and |T| from the table. No gcd
  condition, as recorded.
- The six classes: `Six` = (3,1,9), (4,1,8), (4,2,16), (4,1,16), (7,1,49), (8,1,64). These are identical to the entry,
  to A and to the source.
- The window: [a, a + 49m/500), so 500(j − a) < 49m is `Window`.
- **`Exc57` against the table, row by row (P prime, exponents ≥ 0 as the source says):**
  - (3;1;9): 3P, 3·2^i ↔ `IsGP 3 ∨ IsGPow2 3`.
  - (4;1;8), (4;2;16): 4P, 8P, 2^i, 3·2^i ↔ `IsGP 4 ∨ IsGP 8 ∨ IsPow2 ∨ IsGPow2 3`.
  - (4;1;16): 4P ↔ `IsGP 4`.
  - (7;1;49): 7·2^i ↔ `IsGPow2 7`.
  - (8;1;64): none, and no disjunct.
  The entry, A's table and the source's table agree, so the field is EXACT.

**The whole-base rows.** Each range was checked against the entry title, the theorem bullet and the recordable
statement of referee A:

| field | record | range in Lean | conclusion recorded | verdict |
|---|---|---|---|---|
| `c12_41` | C12.41, pr58 A | i ≥ 23 | "base 3·2^i + 1 has no nice two-run number" (plus end facts as "precisely") | EXACT |
| `c12_58` | C12.58, pr82 A | 22 ≤ i ≤ 43 | every digit 0 ≤ x ≤ m has J, K < ⌈.092m⌉; hence no nice two-run number | WEAKER: conclusion only |
| `c12_35` | C12.35, pr48 A | e ≥ 16 | "no nice two-run number in base b" | EXACT |
| `c12_40` | C12.40, pr56 A | 21 ≤ i ≤ 57 | every digit except m − 3 has both ends < ⌈.0888m⌉, m − 3 ≤ m/9 + 4; hence none | WEAKER: conclusion only |
| `c12_38` | C12.38, pr52 A | j ≥ 14 | "no nice number … two runs" | EXACT |
| `c12_46` | C12.46, pr62 A | i, j ≥ 3, 16·10⁶ < m < 10¹⁶, both strict | every digit has both ends < ⌈.0888m⌉; hence none | WEAKER: conclusion only |

- Each row is "for every base in the row". None is per digit or per class, and none needs `Adm`.
- 43 and 57 are the records' own upper bounds. The assembly needs only i ≤ 40 and i ≤ 39 (§5).
- `NoTwoRun` is the referees' "[a]^u[c]^v, u, v ≥ 1, a ≠ c, a ≠ 0" (pr58 A spells it out).
- **C12.46's count, recomputed** (`checks.out`): 591 pairs (i, j) with i, j ≥ 3 and 16·10⁶ < 2^i·3^j < 10¹⁶. They run
  from 17,006,112 = 2⁵·3¹² to 9,882,774,340,543,152 = 2⁴·3³¹, as recorded. No member equals a bound, so strict and
  non-strict bounds give the same set.

**`c12_62` (C12.62; `pr88/CHECK-A.md`, `CHECK-B.md`).**
- "For every m ≥ 10⁹, with no condition on the factorisation of m (5 | m allowed), every digit x with
  gcd(x, m) = 1: J(x) < ⌈m/10⌉ and K(x) < ⌈m/10⌉." That is ¬`Long` (m+1) x, for m ≥ 10⁹ not strict, with no `Adm`.
- 1 ≤ x < m is forced by coprimality at m ≥ 2, so the field is EXACT, not weaker.
- A writes the statement conditional on PR 84 (C12.60), which was not yet established when A wrote. The entry states
  it unconditionally, and C12.60 is recorded, checked twice. The field follows the entry. C12.60's size condition is
  at most 684,204,032 < 10⁹.

**`c12_63i` (C12.63 (i); `pr90/CHECK-A.md` recordable statement 1).**
- Hypotheses: m ≥ 10⁹, 5 ∤ m, m ≢ 2 (mod 4), 1 ≤ x < m, g > 1, and J or K ≥ ⌈m/10⌉. Lean: `Adm`, `1 < gN`, `Long`.
- Conclusion: Q·x³ = g·m·A + τ with Q ≥ 1, gcd(A, Q) = 1, and (g; Q; |τ|) among the eleven classes.
- The field drops "Q ≥ 1", but every entry of `ElevenT` has Q ≥ 1, so the conclusion implies it. EXACT.
- The open step in `c12_63_holds` (Q ≥ 1 from the list, gcd symmetry) is therefore sound.

**`c12_55` (C12.55; `pr76/CHECK-C.md` "Statements that may be recorded").**
- "For every base b with m = b − 1 ≥ 9·10¹² there is no nice two-run number": 9·10¹² ≤ m, not strict.
- The entry labels it a conditional synthesis. The field is its Consequence, the same treatment the first level gave
  `c12_63`. Its inputs C12.39 and C12.45 (and the rest) are inside this one field.

## 2. `c12_0` against XII2 §0 [C12]

**What the paper says.** b ≥ 3, m = b − 1, L = ⌈b/5⌉, n = [a]^u[c]^v with u, v ≥ 1, a ≠ c, a ≠ 0. "If n is nice then
u + v = L, v ≤ J(c) and u ≤ K(a)." J(c) is the largest v ≤ L − 1 with the low v digits of c²/m², −c³/m³ distinct.
K(a) is the largest u ≤ L − 1 with the forced digits distinct, and K ≥ 7 by convention. The proof is in
`DAN12/C12/SKETCH.md`.

**The field.** ∀ b n u v a c, 3 ≤ b, 1 ≤ u, 1 ≤ v, a ≠ c, a ≠ 0, a < b, c < b, the digits are `replicate v c ++
replicate u a`, `Nice b n` ⟹ u + v = `Lw b` ∧ `JGe b c v` ∧ `KGe b a u`. Clause by clause:
- **u + v = L needs no b mod 5 condition.** An L′-digit n has 2L′ − 1 or 2L′ digits in n² and 3L′ − 2 … 3L′ in n³.
  Nice means the two counts sum to b, so 5L′ − 3 ≤ b ≤ 5L′, which forces L′ = ⌈b/5⌉. For b ≡ 1 (mod 5) the interval
  is empty, so no nice number exists and the clause holds vacuously. The field is true for every b ≥ 3 as stated.
  `checks.out` confirms this for every b < 400.
- **v ≤ J(c) ⟺ `JGe b c v`.** v ≤ L − 1 follows from u ≥ 1, and the paper's argument gives `LowOK b c v` at v
  itself. `JGe`'s ∃-form, "some v′ ≥ v up to L − 1", is the same as v ≤ J(c).
- **The residues.** n ≡ c·R_v and m·R_v ≡ −1 (mod b^v) give y·m² ≡ c² and z·m³ ≡ −c³. That is `LowOK` literally.
- **c = 0.** It is allowed, and the field then says no such nice n exists. That is true: n² ends in 2v ≥ 2 zeros.
- **u ≤ K(a) ⟺ `KGe b a u`.** The convention K ≥ 7 is the disjunct u ≤ 7.
- **The forcing bounds hold for every b ≥ 2.** They are 3/b³ < 1/m² for the square and 4/b⁴ < 1/m³ for the cube. The
  forced range is z₂+1 … u−3 and z₃+1 … u−4, with z₂ ≤ 1 and z₃ ≤ 2 for a ≥ 1, which is `lead0`.
- **At a = m** the forced-digit sentence fails ((a/m)² = 1 has fractional digits 0, while n² begins with m m …).
  - The field is still true there. If u ≥ 3, then n ≥ b^L − b^v gives b^{2L} − n² ≤ 2b^{2L−u} ≤ b^{2L−2}, so n² starts
    with two digits m and n is not nice.
  - So u ≤ 2 ≤ 7, and `KGe` holds by the convention. SKETCH.md records this case.

**Verdict: EXACT, for every base b ≥ 3**, and that is the paper's range. Usable: max(u, v) ≥ ⌈L/2⌉ ≥ ⌈m/10⌉
because L ≥ (m+1)/5. The ∃-forms then give `Long` at the bar, and KGe's u ≤ 7 disjunct is excluded by bar > 7.

## 3. The new definitions

- **`Six`, `NineCls`, `Exc57`, `Cond56`, `Window12`:** §1. `eleven_split` (proved) confirms
  `ElevenT` = `Six` ∪ 9 × `NineCls` ∪ {(9,3,27)}, which is C12.59's "same eleven classes" (`pr76/CHECK-C.md` §2).
- **`IsGPow2`:** ∃ i, m = G·2^i with i ≥ 0. The source says "the exponents in exceptional families are
  nonnegative".
- **(9;3;27) empty, the claim behind `nine_three_empty`.**
  - The argument is in `pr76/CHECK-C.md` §2 and `pr78/CHECK-B.md`: gcd(x², m) = 9 ⇒ 3 | x; then 81y³ = 9mA ± 27, so
    9y³ = mA ± 3, which is ≡ ±3 (mod 9) because 9 | m. That is impossible.
  - Exact check (`checks.out`): for every m ≤ 20,000 with 9 | m (2,222 moduli) and every x < 9m with
    gcd(m, x²) = 9, 3x³ ≢ ±27 (mod 9m). 0 hits.
  - Separately, gcd(m, x²) = 9 forces 9 | m (every m ≤ 3,000, every x).
  - The lemma as stated in Lean (any x, any A, τ with |τ| = 27) is therefore true.
- **Nothing new about the ends.** `Long`, `JGe`, `KGe` and `Lw` are the first level's, already audited. `c12_0` is
  the first field that ties them to `Nice`, and it ties them exactly (§2).

## 4. Vacuity, usability, containment

- **Not vacuous.**
  - `c12_56` and `c12_57` have class digits at real moduli (pr78 A: 20 moduli with every non-empty g = 9 class;
    pr80 B: 507 digits at 82 moduli).
  - The rows' ranges are non-empty.
  - `c12_63i`'s premise holds wherever a long non-unit exists.
- **Usable.**
  - `c12_57` concludes `Window m (x³)`, the exact input of `not_long_of_window`. `c12_56` concludes `Window12`,
    which `window_of_window12` turns into the same input.
  - `InClasses`' `Rel` with g = `gN` is the hypothesis form of both class fields.
  - `c12_63i`'s output plus Q ≥ 1 is `InClasses`.
  - `exc57_closed` and `exc56_closed` close every shape. They are listed in §5.
- **No field contains another level's result.**
  - `c12_55` covers only m ≥ 9·10¹², so it gives `c12_63` above 9·10¹² and nothing below.
  - No field implies `c12_59`, and none implies `c12_63` on [10⁹, 9·10¹²).
  - `Rows` is built by bare projection from `R.base` and never mentions `c12_59` or `c12_63` (`Next.lean` l. 175–176).

## 5. The designer's two notes

**Note 1, "(9;3;27) is not covered by C12.56's recorded statement".**
- As worded, this is refuted. The record lists (3,27) among its five classes and adds that the class is empty.
- As meant, it is confirmed: the field omits it, and a lemma, true by §3, closes it. Either design is faithful.

**Note 2, "C12.39 and C12.45 are not needed": confirmed.**
- C12.39 is 9·2^i for i ≥ 58, and 9·2⁵⁸ = 2.59·10¹⁸. C12.45 is 2^i·3^j for i, j ≥ 3 and m ≥ 10¹⁶. Both lie entirely
  at or above 9·10¹², outside C12.59's range.
- Inside the range, 9·2^i has i ≤ 39 (9·2³⁹ = 4.95·10¹² < 9·10¹² < 9·2⁴⁰), which C12.40 (21 ≤ i ≤ 57) covers.
  2^i·3^j < 9·10¹² < 10¹⁶ is covered by C12.46.
- `pr76/CHECK-C.md` lists C12.39 and C12.45 among C12.59's inputs only as the upper parts of these rows.

The other bounds in the designer's row table were recomputed in `checks.out`. They are:
- the lower limits 3¹⁵ = 14,348,907, 3·2²² = 12,582,912, 2²³ = 8,388,608, 7·2²¹ = 14,680,064, 4·3¹³ = 6,377,292,
  9·2²⁰ = 9,437,184 and ⌈16·10⁶/9⌉ = 1,777,778, each against 16·10⁶;
- the upper limit 7·2⁴⁰ = 7.70·10¹² < 9·10¹² < 7·2⁴¹, against 9·10¹².

Every shape in the table lands inside its row's recorded range.

## 6. Not checked

- The truth of any record: proofs, ledgers, computations, C12.60 (on which C12.62 rests), and C12.55's inputs.
- The compilation of `Next.lean` and its proved lemmas. I relied on the designer's report.
- Whether `pr48/CHECK-A.md`'s "e = 17, 18 not re-run by A" is fully closed by `RUNS-E17-E18.md`. The entry says it
  is; I did not open the runs.
- The checks in `checks.py` are small (m ≤ 20,000; b < 400). They support the arguments; they do not prove them.

Nothing of mine is left running on the M4 or on ivory.
