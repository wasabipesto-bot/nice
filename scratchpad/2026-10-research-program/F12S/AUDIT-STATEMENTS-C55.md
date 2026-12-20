# F12S, third level (`c12_55`): audit of the statements (role Z, third round)

Written 2026-12-20, 04:00–04:08 UTC (`date -u`), by the independent statement auditor, alone. Subject:
`F12S/sketch/C55.lean` §§1–3 (the new definitions, the six fields of `In55`, the abbreviations `F62`, `F63i`) against
the record. I did not read proofs and wrote no Lean. The copy in `F12S/conj12s/F12S/C55/Defs.lean` has the same
`In55`, `m6`, `Window20`, `Pow3W` and `TabL` text as the sketch (`diff`, no output). Working files: `F12S/audit-z3/`
(`checks.py`, `checks.out`; run on the M4 in `~/claude/f12s-z3/`, one process, `nice -n 19`, standard library only;
nothing computed on ivory).

## 0. Verdict, defects first

**No defect.** No field is stronger than or different from its record.

| field | verdict |
|---|---|
| `c12_43L0` | WEAKER, harmless: eleven classes under `Adm` only; "(and then A is even)" at (4;1;8), 2^e dropped; `Pow3W` lets f < 2 |
| `c12_39` | WEAKER: conclusion only (the record also restricts the long digits) |
| `c12_45` | WEAKER: conclusion only |
| `c12_55n` | EXACT to `Hit.lean` `nine` at the use. It has no gcd(Q, A) and no `Adm` hypothesis, exactly as `nine` and pr76 A ("gcd(Q, A) not required: more general") |
| `c12_55f` | EXACT to C12.47's form with A odd; `Adm` is an extra hypothesis (WEAKER, harmless) |
| `c12_55s` | EXACT: the pair form of pr76 A item 7 and C12.49, i ≥ 41 |

Two findings that are not defects in a statement:
1. **The audit focus's "9·2^e is only in the (9;1;27)/(9;3;27) row" is false as a reading of the table, and harmless.**
   XII16's table (and `TabL`, faithfully) also contains 9·2^e in:
   - (4;2;16): H = 9, e ≥ 4;
   - (9;2;27): f = 2, H = 1, e ≥ 1;
   - (9;1;54), (9;2;54): 4 | W, f = 2.

   `checks.out` §2: m = 288 lies in six rows. 7·2^e is likewise in (4;2;16) (H = 7). None of this matters: m₆ = 1
   is closed by `smooth_rows` before `TabL` is consulted, and `tab_small` assumes m₆ ≥ 2. The prover of `tab_small`
   should expect 7·2^e (m₆ = 7) in the (4;2;16) row, and (through `Pow3W`'s free f) in the (9;·;54) rows; the latter
   rows fix g = 9 anyway.
2. **The label of `c12_43L0`.** Its doc says "checked three times". Theorem L₀ and Proposition L′ *as statements*
   were certified PROVED AS STATED by readings A and B. Reading C certified Corollary 12, and tested the table with
   the L′ constants on exact ends at 1.02·10¹⁰–10¹². C12.43's own Trust bullet says "checked twice", and its title says
   "three times". Suggested doc: "checked twice (XII16 readings A, B); a third reading tested the table on exact ends
   at 1.02·10¹⁰–10¹²".

## 1. Each field against its record

### `c12_43L0` (C12.43; XII16 §6 Theorem L₀ with Proposition L′)

**Hypotheses.**
- The threshold 10,200,000,000 = 1.02·10¹⁰, not strict, as in L₀ ("m ≥ 1.02·10¹⁰").
- `Rel m x (gN m x) Q A τ` is Q·x³ = g·m·A + τ with g = gcd(x², m) (`gN` = gcd(m, x²)).
- `Int.gcd Q A = 1` is "gcd(Q, A) = 1".
- `Long` is "x has a long end" (end ≥ ⌈m/10⌉, the audited [C12] ends).
- 1 ≤ x < m is "a digit" restricted to the interior (WEAKER).

**The restriction to `ElevenT` under `Adm`.** L₀ covers the 15 classes and sends 5 | m or m ≡ 2 (mod 4) to L⁺. Under
`Adm`, Step 0 gives g ∈ {3, 4, 7, 8, 9}, and the classes of the 15 with those g are exactly `ElevenT`. So the
restriction is WEAKER and loses no case.

**The conclusion `TabL`, row by row against the table of Theorem L with L′'s constants** (§6 l. 371–382; L′ l. 498–512):

| class | XII16 (with L′) | `TabL` | verdict |
|---|---|---|---|
| (3;1;9) | 3P; 3·2^e | `IsGP 3 ∨ IsGPow2 3` | same (e ≥ 0 allowed: weaker) |
| (4;1;8) | 4P; 8P; 2^e (and then A is even) | `IsGP 4 ∨ IsGP 8 ∨ IsPow2` | parity dropped: weaker |
| (4;1;16) | 4P | `IsGP 4` | same |
| (4;2;16) | 4P; 8P; 2^e·H, e ≥ 4, H odd ≤ 2,177 (L′) | same three disjuncts | same |
| (7;1;49) | 7·2^e | `IsGPow2 7` | same |
| (8;1;64) | none | no disjunct | same |
| (9;1;27), (9;3;27) | 9·2^e; 3^f·W, f ≥ 3, 3 ∤ W, W ≤ 2,688 (unchanged by L′) | `IsGPow2 9 ∨ Pow3W m 2688 (3 ≤ f)` | same |
| (9;1;54) | 3^f·W, 3 ∤ W, (4 \| W or (W odd, f ≥ 3)), W ≤ 10,560 in both cases (L′) | `Pow3W m 10560 (4 ∣ W ∨ (W odd ∧ 3 ≤ f))` | same; f ≥ 2 not required: weaker |
| (9;2;27) | 9P; 2^e·3^f·H, f ≥ 2, (e,f) ≠ (0,2), gcd(H,6) = 1, H ≤ 2,688 (L′) | same | same |
| (9;2;54) | 9P; as (9;1;54) with W ≤ 10,560 in both cases (L′) | `IsGP 9 ∨ Pow3W …` as (9;1;54) | same |

**The (9;·;54) side conditions, settled from XII16 and its readings.** The designer was unsure; its reading is right.
- Theorem L's table: (4 | W, W ≤ 10,560) or (W odd, f ≥ 3, W ≤ 15,973 resp. 31,886).
- L′ lowers the odd bound to 10,560: "W ≤ 10,560 for (9;1;54) and (9;2;54) in both of their cases". Its proof says
  the bound "now also holds for odd m (W = H ≤ H\*\*)".
- **f ≥ 3 stays in the odd case.** For odd m with f = 2, the Π-part is S = 9 < 11, so the heavy family does not
  apply. Step 2(b) gives m = 9P. Step 4 then excludes 9P for Q = 1, which is why (9;1;54) has no 9P, and it keeps 9P
  for (9;2;54).
- W ≡ 2 (mod 4) cannot occur under `Adm`.
- Readings A (l. 61, "the A-parity split … for (9;1;54), (9;2;54) is right"), B (l. 72–73) and C (l. 204–210)
  recompute H\*\* = 10,560 for both.

**L′'s constants recomputed** (`checks.out` §1): H\*\* = max(⌈N_min/g⌉ − 1, ⌊11c₁ + 0.6⌋) gives:
- 2,177 for (4;2;16);
- 2,688 for (9;1;27), (9;2;27), (9;3;27);
- 10,560 for (9;1;54), (9;2;54);
- 962, 577, 11,201 for the rows L′ leaves at H = 1.

L′'s size step holds at L₀'s threshold: S ≥ 1.02·10¹⁰/31,887 = 319,879 > 110, and Step 2(b)'s 10·H\*² = 1.0168·10¹⁰ is
below 1.02·10¹⁰ (H\*max = 31,886.7, (9;2;54)). `checks.out` §2: no `Adm` m < 3·10⁵ with m₆ > 10,560 lies in a non-G·P
cell, which supports `tab_big` (a check, not a proof).

**The "(and then A is even)" omission** only widens the conclusion, so the field is WEAKER. The remark of reading A
(8P at (4;1;8) is not sharp) changed nothing in the table, and `TabL` keeps 8P.

**Verdict: WEAKER, harmless.**

### `c12_39` (C12.39; pr54 A recordable statement)

- "For m = b − 1 = 9·2^i with i ≥ 58 there is no nice two-run number."
- The field is `∀ i ≥ 58, NoTwoRun (9·2^i + 1)`.
- The record also states the digit restriction (odd multiples of three, ends ≤ m/9 + 4), which the field drops.
  WEAKER: conclusion only.
- At 9·10¹² the row needs i ≥ 40 (9·2³⁹ = 4.95·10¹² < 9·10¹² < 9·2⁴⁰). C12.40 covers 21 ≤ i ≤ 57, so the joint
  57/58 is tight and correct.
- Label "checked twice + a third check of its finite ingredient": as in the entry.

### `c12_45` (C12.45; pr60 A recordable statement)

- "m = 2^i·3^j, i, j ≥ 3, m ≥ 10¹⁶ … (2) Base b has no nice two-run number."
- The field: 3 ≤ i, 3 ≤ j, 10¹⁶ ≤ 2^i·3^j, `NoTwoRun`. The bound is not strict, as recorded; 10¹⁶ is not of the form,
  so strictness is moot.
- WEAKER: conclusion only (the record adds the long-digit form x = 3y).
- Label "checked three times": the entry's title. The third reading covered the analytic inputs.

### `c12_55n` (C12.55 §5.1; `Hit.lean` `nine`; pr76 A "§5 at 9·10¹²", B (c), C Leaf 5)

**The record's statement** (pr76 A, input 5): g = 9, 7 ≤ H ≤ 10,560, equal cube digits Z(l) = Z(l + 2R) inside every
window of length m/20, by `nine` with R ≥ 7,000·H. `nine`'s hypotheses are:
- `classes m X A e` (the five g = 9 relations, with no coprimality);
- e = ±1, X = 27y³;
- m = 9RH, 7 ≤ H, 6z = 1 + Hw;
- 7,000H ≤ R, 2 | R ∨ 3 | R, and 2 | R → X odd.

Its conclusion: ∃ l, a ≤ l < l + 2R, 20(l + 2R − a) < m, Z(l) = Z(l + 2R).

**The field against `nine`.**
- **Each of `nine`'s hypotheses follows from the field's**, as the three referees say. With H = m₆ and
  R = m/(9H) = 2^{v₂}·3^{v₃−2}:
  - 9 | m and x = 3y follow from g = 9;
  - R > 1 because R ≥ 7,000H, hence 2 | R or 3 | R;
  - R even ⇒ m even ⇒ x odd (else 4 | g);
  - gcd(H, 6) = 1 gives 6z = 1 + Hw;
  - 7,000H ≤ R ⟺ m ≥ 63,000H², which holds for H ≤ 11,952 at 9·10¹² (`checks.out` §1).
- **`classes` is exactly** `Rel m x 9 Q A τ` with (9, Q, |τ|) ∈ ElevenT, e = sign τ, X = x³. My `checks.out` §3
  (5,186 relations, m ≤ 3,000) found no case of 3 ∤ x, nor of m even with x even.
- **The window.** The conclusion is `Window20` with i = l, j = l + 2R. `Lumen/Hit.lean` in the package is
  byte-identical to the contributed file. Its `Z` has the same text as `Lumen.HeavyNine.Z`, so `Z_eq_lab` gives
  `lab`.

**What the field omits.**
- No `Adm` hypothesis. `nine` does not need 5 ∤ m (the §5 text uses 5 ∤ m only to get H ≥ 7, which the field assumes
  directly).
- No gcd(Q, A) hypothesis. pr76 A states explicitly that `nine` does not need it.

So the field is the recorded statement, slightly more general in context, and dischargeable from `nine` (DESIGN §5).

**Verdict: EXACT.**

### `c12_55f` (C12.55 §5.2; C12.47's statement; pr76 A input 6, B (c), C Leaf 6)

**Against C12.47's statement.** C12.47 reads: "1 ≤ x < m with gcd(x², m) = 4 and x³ = 2mA + 8ε (equivalently
2x³ = 4mA + 16ε), A odd, ε = ±1". The field has:
- `gN m x = 4`;
- `Rel m x 4 2 A τ`, |τ| = 16;
- gcd(2, A) = 1, which is A odd.

**Against §5.2.** §5.2 writes y³ = (m/4)A₀ + e with A₀ odd. This is the same A, because x = 2y gives
16y³ = 4mA ± 16.

**The bar and the range.** "Excluded at the bar ⌈m/10⌉" from 9·10¹² (pr76 A, B, C, and the entry) is ¬`Long`. The
sweep is checked at N = √m ≥ 3·10⁶, which is √(9·10¹²) exactly.

**What the field adds.** `Adm` is extra: C12.47 says "no condition on … 5 | m". That makes the field WEAKER, and
harmlessly so, because the assembly has `Adm`.

**Verdict: EXACT** (up to the harmless `Adm`).

### `c12_55s` (C12.55 §5.3; pr76 A input 7; C12.49's form)

**The record.** pr76 A: "m = 7·2^i, i ≥ 41: no run of length ≥ m/10 with a g = 7 digit". C12.49's form: "if
n = [a]^u[c]^v is a nice two-run number … neither run has length ≥ m/10 with a digit x such that gcd(x², m) = 7 (a
statement about pairs)".

**The field against it.**
- Its antecedent is `TwoRunNice` spelled out at b = 7·2^i + 1.
- Its conclusion is the conjunction over both runs of ¬(m ≤ 10·length ∧ gcd(m, digit²) = 7), which is "length ≥ m/10".
- The range i ≥ 41 is the record's own (7·2⁴⁰ = 7.70·10¹² < 9·10¹² ≤ 7·2⁴¹).

**Both runs are covered by the source.** The source argues for any run of length ≥ m/10 with g = 7, not only the
longer one:
- the α row bounds that run below .115m;
- u + v > m/5 then gives the partner > .085m.

So the field's symmetric form is what is proved.

**The gcd-7 digit is automatically interior.** gcd(m, 0) = gcd(m, m²) = m ≠ 7, so neither 0 nor m qualifies.

**Verdict: EXACT.**

## 2. `c12_62` and `c12_63i` in place of C12.54 (a), (b)

**The types match.** `F62` and `F63i` are textually the types of `In63.c12_62` and `In63.c12_63i`.
- `c12_55_holds` takes `Rows`, `In59`, `F62`, `F63i` and `In55`, never `In63`.
- `Rows` and `In59` contain no `c12_55`.
- `Remaining4.toRemaining2` sets `c12_55 := c12_55_holds R.rows R.in59 R.c12_62 R.c12_63i R.in55`.

**No hidden dependence.** I opened the sources of C12.62 (`two-lifts/PROOF.md`) and C12.63 (i)
(`spaced-lifts/PROOF.md`).
- Each proves its statement for every m ≥ 10⁹.
- From `divisor-ranks` each uses only §1, the threshold-free rank lemma and formula (1), never C12.54's statement.
- C12.55 enters only C12.63 **(ii)**, the synthesis, which is not used here.

**What this means for the label.** Lean will check that the recorded *statement* of C12.55 follows from recorded
results:
- C12.43 (L₀ + L′), C12.39, C12.45, C12.62, C12.63 (i);
- the rows and cofactor theorems already in `Rows`/`In59`, Proposition V, [C12];
- the three re-proofs recorded inside C12.55.

It does so **by a route that differs from C12.55's recorded proof.** The recorded proof takes units and the
classification from C12.54 (a), (b), re-proved at 9·10¹² with the new rank ledger of pull request 76 (i). Lean does
not check that route. `c12_55_holds` should be labelled along these lines: "C12.55's statement, proved in Lean from
C12.62 and C12.63 (i) (from 10⁹) in place of C12.54 (a), (b), with the other inputs as recorded". It should not be
called a formalisation of pull request 76's synthesis as written.

**What the referees of C12.55 certified that is no longer used:**
- C12.54 (a), (b) at 9·10¹². This includes the tightest inequality of C12.55's chain, the unit diagonal Q = 1, r = 5
  (1.4–1.7 %).
- C12.54 (c) as such. The assembly re-derives Corollary 12 from L₀ + L′ and the cofactor rows, which is how (c) is
  proved anyway.
- XII15 Lemma T and Proposition 6, cited only for units.

The evidence for the replacement is comparable:
- C12.62's ledger has a worst ratio in [0.980, 0.984], recomputed exactly by pr88 A and C.
- C12.63 (i)'s tightest line is 0.903.

Everything else C12.55's referees certified is used: the three re-proofs, the cell enumeration (as the case tree), and
every cited row in its range.

## 3. The designer's three cautions

1. **"The re-proofs have no record ID of their own": confirmed.**
   - EXPERIMENTS has no entry for them. They appear only in C12.55's "Re-proved at 9·10¹²" clause and its "The
     re-proofs, numerically" bullet, under C12.55's label.
   - C12.55's "Not checked" names the threshold-free algebra of C12.47 §§1.2–4 and C12.49 §§1–5. That algebra was
     checked when C12.47 (pr64 A, B) and C12.49 (pr68 A, B) were recorded, and it is threshold-free. pr76 C re-derived
     parts of it: #64 §1.2, and the partner gcds, parity and sign step of #68.
2. **"§5.3 is a pair statement": confirmed.**
   - pr76 A's input 7 and C12.49's referees' statement are pair-shaped. C12.55's entry calls it "the row 7·2^i for
     i ≥ 41", which reads like a whole-base result, but that is shorthand.
   - A whole-base field at 7·2^i would be a consequence of the whole chain (the classification, (4;2;16) and the
     table), so it would be stronger than §5.3's record.
3. **"(4;2;16) needs A odd": confirmed, and necessary.**
   - It is in C12.47's statement and in §5.2 ("A₀ odd").
   - With A even, 2x³ = 4mA ± 16 is the (4;1;8) relation x³ = 4m(A/2) ± 8. The record does not exclude that class at
     2^e·H; Theorem L keeps 2^e for it. So the field without A odd would claim more than the record.
   - My small-m sample (`checks.out` §4) has no long A-even end beyond m = 112, so I have no counterexample. The
     argument above is the reason.
   - The assembly gets A odd from gcd(A, Q) = 1 with Q = 2.

**Proposed record entries (one sentence each).**
- **C12.55a (§5.1).** For m = b − 1 ≥ 9·10¹² with m₆ = H, 7 ≤ H ≤ 10,560, every digit x with gcd(x², m) = 9 in one of
  the five g = 9 relations Q·x³ = 9mA ± 27 or ± 54 (no coprimality needed) has two equal cube digits Z(l) = Z(l + 2R),
  R = m/(9H), in every window of m/20 positions, hence no end ≥ ⌈m/10⌉. In Lean as `Hit.lean` `nine` (compiled by
  pr76 A, standard axioms). Its hypotheses at the use (R ≥ 7,000H ⟺ m ≥ 63,000H², true to H = 11,952) were checked in
  exact arithmetic by pr76 A, B and C.
- **C12.55b (§5.2).** For every m ≥ 9·10¹², a digit 1 ≤ x < m with gcd(x², m) = 4 and 2x³ = 4mA ± 16, A odd, has
  J(x), K(x) < ⌈m/10⌉. The zero-mode test (r ≤ 21) and every size use of C12.47's sweep at N = 3·10⁶ were checked in
  exact arithmetic by pr76 A, B and C (tightest 9·98/N = 2.94·10⁻⁴ < 3·10⁻⁴). C12.47 §§1.2–4 and its §4.1 table are
  cited as checked under C12.47; pr76 C re-derived §1.2.
- **C12.55c (§5.3).** For m = 7·2^i, i ≥ 41, no nice two-run number [a]^u[c]^v in base m + 1 has a run of length
  ≥ m/10 whose digit x has gcd(x², m) = 7 (a statement about pairs). All seven numerical rows and the span conditions
  were checked at 9·10¹² by pr76 A, B and C (tightest row β, Q ≥ 4: ratio ≥ 1.04 at 9·10¹², ≥ 1.30 at 7·2⁴¹, where it
  is used). C12.49 §§1–5 are cited as checked under C12.49; pr76 C re-derived the partner gcds, parity and the sign
  step.

## 4. The definitions

- **`m6`.** It is (m / 2^{v₂(m)}) / 3^{v₃(m / 2^{v₂(m)})}. For m > 0 this is XII16's m₆ = m/(2^{v₂}3^{v₃}) (l. 393)
  and divisor-ranks' H (head, l. 6), because v₃ is unchanged by removing 2s. Exact.
- **`Window20`.** It is "a ≤ l < l + 2R < a + m/20", written as 20(j − a) < m. Exact to `nine`'s conclusion
  (j = l + 2R).
- **`Pow3W`.** It is m = 3^f·W, 3 ∤ W, W ≤ B, with the side condition c(f, W). It is the table's "3^f·W, 3 ∤ W" with
  f = v₃(m). It does not require f ≥ 2 (which g = 9 forces): a looser conclusion, harmless.
- **`TabL`.** As in §1: every row matches XII16 §6 with L′'s three lowered constants. (8;1;64) has no disjunct. The
  only omissions widen the conclusion.

## 5. Vacuity, usability, containment

**Not vacuous.** Each field's premises are met at real moduli:
- `c12_43L0`: every class with long digits.
- `c12_55n`: x = 3 satisfies Rel m 3 9 1 0 27 at any m with 9 | m and m₆ in range, with gcd(m, 9) = 9.
- `c12_55f`: x = m/2 + 2ε is always a (4;2;16) class digit (C12.47 sharpness).
- `c12_55s` assumes a nice word, like every whole-base row: vacuous only if true, which is its content.

**Usable.**
- `c12_63i` outputs `Int.gcd A Q = 1` with (gN, Q, |τ|) ∈ ElevenT. This feeds `c12_43L0` (gcd symmetric), `c12_55n`
  (gN = 9 rewritten) and `c12_55f` (Q = 2 gives gcd(2, A) = 1).
- `Window20` → `Window` (proved), then `not_long_of_window`.
- `c12_55s`'s ≤ accepts the assembly's strict m < 10u.
- The thresholds 1.02·10¹⁰ ≤ 9·10¹² and i ≥ 41 (`seven_range`, proved) fit.

**No field contains `c12_55`.**
- The three re-proofs are a window lemma, a digit lemma and a pair lemma.
- `c12_43L0` is a table.
- `c12_39` and `c12_45` are rows on families of measure zero in the range.
- `c12_55` follows only through the proved assembly.

## 6. Not checked

- The truth of any record: proofs, ledgers, C12.47's and C12.49's algebra, `Hit.lean`'s compile (taken from pr76 A).
- That `nine`'s hypotheses are *derivable in Lean* from the field's: I checked this by hand and with `checks.out` §3,
  not formally.
- The compilation of `C55.lean` (I relied on the designer's report).
- `checks.py` is small (m ≤ 3·10⁵ for the table, m ≤ 3,000 for the classes, m ≤ 8,192 for ends). It supports the
  arguments and proves nothing.

Nothing of mine is left running on the M4 or on ivory; nothing was written under `/tmp`.
