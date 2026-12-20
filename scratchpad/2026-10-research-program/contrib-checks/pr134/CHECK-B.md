# PR 134 (`dyadic-row`, issue 133): referee B

Contribution read in `~/projects/niceness-conjectures/contrib/lumen/dyadic-row/` (working copy at `2a800da`), read-only.
Working files: `contrib-checks/pr134/B/` (`FIRST.md` written before the proof was read; `table.py`, `ends.c`,
`cross.py`, `classes.py` and their outputs `*.out`). All computation ran on the M4 in
`~/claude/contrib-check-pr134-b/`, one process at a time, `nice -n 19`. No contributed script was run or copied. No
Lean was compiled (referee A's task).

## Verdict

**PROVED AS STATED (conditionally on the six fields, as claimed).** The reduction from the six fields to the four
digits 2, m − 2, m/2 ± 2 (plus, for 24 ≤ e ≤ 29 only, the two residual digits 2w with w³ ≡ ±3 mod m/2) is complete
as mathematics; every computed ingredient I could recompute agrees; no gap found.

## The statement that may be recorded

For every e ≥ 24, with m = 2^e and b = m + 1: every digit 0 ≤ x ≤ m has J(x) < ⌈m/10⌉ and K(x) < ⌈m/10⌉ (the
concrete ends of `F12S/Defs.lean`), hence base 2^e + 1 has no nice two-run number, **provided** the six recorded
results C12.64, C12.65 (b), C12.67, C12.68, C12.69 (16,000,000 ≤ m < 10⁹) and C12.63 (i) (m ≥ 10⁹) hold in exactly
the forms of the `Remaining9` fields `c12_64`, `c12_65b`, `c12_67`, `c12_68`, `c12_69`, `c12_63i`. Its conclusion is
exactly the field `c12_37` (`∀ e, 24 ≤ e → NoTwoRun (2 ^ e + 1)`), i.e. the same statement as the recorded C12.37
(not stronger, not weaker in its conclusion); what changes is the support: C12.37 was an unconditional written proof
(e ≥ 30) plus an exhaustive computation (24 ≤ e ≤ 29); this is a Lean derivation (if A's compile confirms) from six
other hypotheses of the package, with twelve kernel-checked witnesses for 24 ≤ e ≤ 29. Used inside the package it
removes `c12_37` as an independent hypothesis but does not make the row unconditional.

## The argument as mathematics (read from the foundations)

1. **Units** (x odd): `unit_not_long` is, line for line, `F12S/Units.lean` `unit_not_long` with `I.c12_65a` replaced
   by the theorem `Lumen.FiniteSquare.c12_65a` (pull request 130, already in the package). Uses `c12_64`, `c12_65b`
   at m ≥ 16,000,000 (2^24 = 16,777,216): in range.
2. **Non-units** (x even, so g = gcd(m, x²) > 1; m = 2^e is admissible: 5 ∤ m, m ≡ 0 mod 4). `from_table` is
   `F12S/NonUnits.lean` `nonunit_in_classes` with one change: where the original ends with C12.70 (`I.c12_70`) to
   exclude ResidT, it returns the ResidT membership (only for m < 10⁹) to the caller. This is the right handling: 2^e
   is in the exception column of C12.70 for g = 4 (`Exc70`: g = 4 ∧ IsPow2 m), so C12.70 could not be used; it is
   not skipped, the residual class is treated in `Six.lean`. For m ≥ 10⁹ (e ≥ 30, as 2^29 < 10⁹ < 2^30) it uses
   `c12_63i` (ElevenT only). Ranges: `c12_67`, `c12_68` from 16,000,000, `c12_69` with m < 10⁹, `c12_63i` with
   m ≥ 10⁹: each at its recorded range and strength; nothing is used but the field's own conclusion.
3. **Reduction to the digits.** A long end forces g ≤ 10 (`Lumen.Address.long`, package, Lean; proved in
   `Lumen/Arc.lean` for m > 440). x odd is a unit; 4 | x gives 16 | g; so x = 2y, y odd, g = 4 exactly
   (v₂(x²) = 2). With g = 4 the only ElevenT triples are (4,1,8), (4,1,16), (4,2,16) and the only ResidT triple is
   (4,1,24). Writing Q·8y³ = 4mA + τ:
   - (1, ±8): y³ = (m/2)A ± 1, so 2^(e−1) | y³ ∓ 1;
   - (1, ±16): 2y³ = mA ± 4 ⇒ y³ = (m/2)A ± 2, even = odd: impossible;
   - (2, ±16): y³ = (m/4)A ± 1, so 2^(e−2) | y³ ∓ 1;
   - (1, ±24) (m < 10⁹ only): y³ = (m/2)A ± 3, so 2^(e−1) | y³ ∓ 3.
   Cancellation: y³ − w³ = (y − w)(y² + yw + w²) with the second factor odd for y, w odd, so 2^n | y³ − w³ ⇒
   2^n | y − w (`Roots.cancel`). From 2^(e−2) | y ∓ 1 and 0 < y < m/2 = 2·2^(e−2): y ∈ {1, 2^(e−2) ± 1,
   2^(e−1) − 1}, i.e. x ∈ {2, m/2 ± 2, m − 2} (`small`; the (1, ±8) case enters through the weaker modulus 2^(e−2),
   harmless). From 2^(e−1) | y − w with 0 < y, w < 2^(e−1): y = w (`unique`). No gcd(Q, A) = 1 condition is needed.
   The reduction is complete: every non-unit digit with a long end lies in the six digits named (four for e ≥ 30).
   Checked exhaustively at e = 24 by `classes.py` (below).
4. **The four digits for every e ≥ 24** (`Affine.lean`, m = 8192t, t = 2^(e−13) ≥ 2^11): each row exhibits a
   square-digit and a cube-digit (or two cube digits) inside the window with equal value. Tied to the definitions
   (my `table.py`, and checked against the concrete F12S digits at small indices): `sq m x 1 a` is fracDig(x², m²,
   a + 1), `cu m x k` (k ≥ 0) is fracDig(x³, m³, k + 1); `sq m x (−1) c` (c ≥ 2) is the b-adic digit c − 1 of x²/m²,
   `cu m x k` (k ≤ −1) is the b-adic digit −k − 1 of −x³/m³. The windows in `Both` / `Blocked` keep all positions
   below m/10 − 4; the tightest are the indices about 768t = 0.09375 m (m/2 + 2 high, m/2 − 2 low), < 0.1 m.
5. **The residual digits for 24 ≤ e ≤ 29** (`Six.lean`): one root w per (e, sign) and one collision per end; by
   `unique` the digit is 2w. A failed search is never used.
6. **`long_digit`, `long_digit_range`**: identical to `F12S/Next/Assembly59.lean` with `I.c12_0` replaced by the
   theorem `F12S.Next.c12_0_holds`; u + v = ⌈b/5⌉ forces u ≥ ⌈m/10⌉ or v ≥ ⌈m/10⌉ since
   2⌈m/10⌉ − 2 ≤ (m − 1)/5 < ⌈(m + 1)/5⌉.

## Independence (by reading)

Import cone of `DyadicRow` (48 modules in the package plus the seven contributed, resolved by my own import walk):
no occurrence of `c12_37` (other than the contributed theorem's own name), `c12_55f`, `In55`, `c12_70`,
`c12_70_holds`, `Remaining*`, `Inputs` or `In59` as a hypothesis (only in comments and in the theorem names
`c12_0_holds` / `propV`, which are theorems). The `Given` fields are textually the `Remaining9` fields (`Rel` vs
`F12S.Rel`, same constant). Scan of the seven contributed files: `decide +kernel` twelve times in `Six.lean` only
(the witnesses); no `native_decide`, `sorry`, `admit`, `axiom`, `opaque`, `extern`, `implemented_by`, `unsafe`,
`#eval`, `run_cmd`, `elab`, `macro`, `syntax`, `initialize`; `#print axioms` lines only. The axiom output is A's.

## What I computed (own code, M4)

All runs 2026-12-20 between 17:45 and 18:20 UTC (`date -u` in each call; see the outputs).

- **`ends.c`**: exact J(x), K(x) straight from `LowOK` / `HighOK` (b-adic digits by the exact recurrence; fractional
  digits by exact shifts, m a power of two), capped at L − 1. **Validated** against `cross.py`, a brute force of the
  Lean definitions (JGe/KGe as maxima over v, u ≤ L − 1 with modular inverses mod b^v), on **every** x at e = 8 and
  e = 10: identical (255 and 1,023 digits).
- **Exhaustive e = 24** (m = 16,777,216, bar = 1,677,722): all 16,777,215 digits 1 ≤ x < m, units included
  (`scan24.out`, 31 minutes): **no long end**; max J = 1,048,623 at x = m/2 − 2, max K = 1,048,579 at x = m − 4
  (a digit with 4 | x, K = m/16 + 3). This settles 2^24 + 1 by computation alone, without the six fields.
- **Exact ends of the digits the classification leaves** (`list.out`, `list2.out`), against bar = ⌈m/10⌉:

  | e | bar | 2: J, K | m−2: J, K | m/2+2: J, K | m/2−2: J, K | 2w (s=+1): J, K | 2w (s=−1): J, K |
  |---|---|---|---|---|---|---|---|
  | 24 | 1,677,722 | 1, 6 | 2,557, 2,566 | 2,150, 350,608 | 1,048,623, 3,753 | 3,959, 11,374 | 2,363, 204 |
  | 25 | 3,355,444 | 1, 6 | 3,069, 3,078 | 2,289, 700,306 | 405,547, 2,714 | 1,507, 1,813 | 412,503, 6,789 |
  | 26 | 6,710,887 | 1, 6 | 5,117, 5,126 | 5,221, 1,403,816 | 4,194,305, 5,423 | 3,767, 4,556 | 206,251, 4,004,185 |
  | 27 | 13,421,773 | 1, 6 | 6,141, 6,150 | 4,579, 2,799,165 | 8,388,615, 11,408 | 4,961, 1,314 | 6,504, 5,789 |
  | 28 | 26,843,546 | 1, 6 | 10,237, 10,246 | 17,617, 5,605,538 | 16,777,227, 7,668 | 6,646, 4,621 | 12,634,474, 11,155,086 |
  | 29 | 53,687,092 | 1, 6 | 12,285, 12,294 | 14,940, 11,194,374 | 33,554,432, 10,842 | 43,064, 18,477 | 11,399, 8,015 |
  | 30 | 107,374,183 | 1, 6 | 20,477, 20,486 | 20,885, 22,393,118 | 52,834,347, 33,066 | — | — |
  | 31 | 214,748,365 | 1, 6 | 24,573, 24,582 | 44,115, 44,770,655 | 134,217,751, 45,616 | — | — |

  Every end is below the bar; the largest ratio is 0.63 (m/2 − 2, low end, J ≈ m/16). The digits 2w are those of
  `Six.lean` (residual class only below 10⁹, so none at e ≥ 30). The six digits are exactly the solutions:
  `classes24.out` enumerates every x ≡ 2 (mod 4) at e = 24 against Q·x³ ≡ ±T (mod 4m) for (Q, T) = (1, 8),
  (1, 16), (2, 16), (1, 24): {2, m − 2}, none, {2, m/2 ± 2, m − 2}, {4,449,014, 12,328,202}.
- **The eight rows** (`table.py`, `table.out`): the two labels of each row recomputed from the definitions
  (`Lumen.Wall.digit`, `Dyadic.sq`) equal the claimed label, and the window conditions of `Both` / `Blocked` hold,
  at e = 24 … 32, 40, 50, 64, 75, 76, 100, 128, 200 and at every t = 1 … 2000 (m = 8192t, not only powers of two):
  **8 of 8 match, no mismatch**. At e = 24: (2, high) a = 2, k = 2, label 8; (2, low) 6, −2, 24; (m−2, high)
  524,286, 524,294, m − 54; (m−2, low) −524,290, −524,282, m − 53; (m/2+2, high) 262,144, 1,572,864, 5,242,882;
  (m/2+2, low) 1,048,577, −1,048,576, 1; (m/2−2, high) 786,432, 524,288, 7,340,030; (m/2−2, low) 786,428,
  −1,572,865, 15,728,626 (all as in the table, t = 2,048).
- **The twelve witnesses** (`table.out`): for each, w odd, 0 < w < m/2, 2^(e−1) | w³ − 3s, and w equals the root I
  computed by lifting bit by bit; both collisions hold with the stated positions inside the windows: **12 of 12
  match, no mismatch**. Roots: e = 24: 2,224,507 (+), 6,164,101 (−); e = 25: 2,224,507, 14,552,709; e = 26:
  19,001,723, 14,552,709; e = 27: 52,556,155, 14,552,709; e = 28: 119,665,019, 14,552,709; e = 29: 253,882,747,
  14,552,709.
- **Range of e for exact ends**: 24 ≤ e ≤ 31 for the four digits (int128 bound), 24 ≤ e ≤ 29 for the residual
  digits (where they arise); all digits at e = 24 only (e = 25 would take about an hour; not run).

## Not checked

- Lean not compiled (A); the label lemmas `low`, `high`, `disjoint`, `cube_eq`, `C70.highOK_inj`, `lowOK_inj`,
  `Address.long` and `digit_cert` were not re-derived by me; my exact ends computed from the F12S definitions replace
  them as a control at 24 ≤ e ≤ 31.
- The symbolic polynomial certificates (`digit_cert` quotients q(t)) were not re-derived; the eight labels were
  checked at every t = 1 … 2000 and at e = 24 … 32, 40, 50, 64, 75, 76, 100, 128, 200.
- The six fields themselves (recorded results, outside this check).

## Rule breaches of my own

None known. The 31-minute e = 24 scan was detached on the M4 (PID 37644, recorded in `scan24.pid`; finished
18:19 UTC); I waited for it with three ssh calls that slept on the M4 side (under ten minutes each), no loop on
ivory. Nothing of mine runs on the M4 or ivory (checked 18:20 UTC). The NOTES name `Remaining7`; the six field types
are unchanged in `Remaining9` (compared by reading).
