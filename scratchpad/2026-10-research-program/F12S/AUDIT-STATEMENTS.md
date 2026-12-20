# F12S: audit of the statements (role Z)

Written 2026-12-20, finished 02:50 UTC (`date -u`), by the independent statement auditor. Subject:
`F12S/sketch/Design.lean` §§1–6 (the definitions and the 19 fields of `Inputs`) against the record. I did not read
the proofs and wrote no Lean. Working files: `F12S/audit-z/` (scripts and outputs; computations on the M4 in
`~/claude/f12s-z/`, one process at a time, `nice -n 19`, standard library only; nothing run on ivory).

## 0. Verdict, defects first

**No defect.** No field is stronger than its record. Eleven fields state their record exactly. Seven are weaker in
a harmless way (listed in §1). Every definition matches the one notion of "end" that the records use, and no field
is vacuous. Three things need fixing, none in a statement:
1. **C12.66's recorded wording is false**, as the designer says. The same slip is in both referees' recordable
   statements of pull request 96. The corrected sentence is in §4. It does not touch the package, because C12.66 is
   not a field.
2. **A citation to fix.** The doc comment of `c12_59` points to `pr80/CHECK-A.md` and `CHECK-B.md`. Those reports
   derive the pieces (B's "derived sentence"), but C12.59 as a recordable sentence is in `pr76/CHECK-C.md` (the
   "Statements that may be recorded" and §2). Cite the EXPERIMENTS entry and `pr76/CHECK-C.md` as well.
3. **x = m in the record.** The record says two things about K at x = m: "K ≥ 7 by convention" and "K(m) = 2 by
   definition" (XII5 §0, quoted again in XII16). No field depends on which is meant (§2).

## 1. Each field against its record

Sources read for every field: the EXPERIMENTS entry, the referees' recordable statement, and the head of the source
text. Per-field notes follow the table.

| field | verdict |
|---|---|
| `c12_1` | EXACT to what was run (see note) |
| `c12_9` | EXACT |
| `c12_44` | EXACT |
| `propV` | EXACT |
| `c12_15E` | EXACT |
| `c12_16` | EXACT (the conditional form) |
| `c12_32` | WEAKER: conclusion only |
| `c12_34` | EXACT |
| `c12_13` | EXACT |
| `c12_37` | WEAKER: conclusion only |
| `c12_64` | EXACT to the entry; WEAKER than referee A's sharpening |
| `c12_65a` | EXACT |
| `c12_65b` | EXACT |
| `c12_67` | EXACT |
| `c12_68` | EXACT |
| `c12_69` | EXACT |
| `c12_70` | WEAKER: ends form |
| `c12_59` | WEAKER: stronger premise |
| `c12_63` | EXACT |

**The runs below 16·10⁶ (`c12_1`, `c12_9`, `c12_44`).** Both of the designer's questions are settled here.
- **Which bases were run.** All three runs covered exactly the bases b with b mod 5 ≠ 1. The bases with
  m ≡ 2 (mod 4) were run too, so the fields claim nothing that was not computed.
  - `DAN12/C12/halfblock.c` line 191: `if (b % 5 == 1) return;`.
  - `PUSH24/XII6/bridge.c` line 451: the same test.
  - `merge_check.py` and `anvil/merge.py` enumerate `b % 5 != 1` and nothing else.
- **Where C12.1 starts.** It starts at b = 2. The first chunk is `c_0000002_0001002.out`. `analyze.out` reads
  "bases summarised 80000; max base 100000; missing []", and 80,000 is exactly the count of 2 ≤ b ≤ 100,000 with
  b mod 5 ≠ 1. No `decide` lemma is needed below.
- **The three ranges.**
  - C12.1: 2 … 100,000, 80,000 bases.
  - C12.9: 100,001 … 1,000,000, 720,000 bases. 100,001 ≡ 1 (mod 5), so the run is 100,002 … 1,000,000 in
    effect (`MERGE.txt`: VERIFIED).
  - C12.44: 1,000,002 … 16,000,000, 12,000,000 bases (`RESULT.md` §2: VERIFIED). 1,000,001 ≡ 1 (mod 5).
- **No gaps between them.** The three ranges abut. The bases b ≡ 1 (mod 5) fall to `propV`, and so does
  m = 16·10⁶.
- **Against the wording.** C12.1's wording ("every base ≤ 100,000") is broader than the run, and the field states
  the run. Proposition V(i) supplies the rest; this is CHECK-C's slip 2 of pull request 104.
- **The conclusion of `c12_1`.** "b = 10 ∧ n = 69" is the record's (b, a, c, u, v) = (10, 6, 9, 1, 1), because
  `Nat.digits 10 69 = [9, 6]`.

**`propV`.**
- XII14 §5 says that a base with 5 | m or m ≡ 2 (mod 4) has no nice number at all.
- Dan's `Pandigital` means "exactly once", which is the setting of §5.
- The field adds b ≥ 2 (m ≥ 1), which does no harm.

**`c12_15E`, `c12_16`.**
- `K3` is C12.15's 𝒦₃ = {3x′ : 0 < x′ < M, 3x′³ ≡ ±1 (mod M)}.
- The bound is ⌈13m/100⌉ − 1 with M ≥ 631 prime.
- `HypH` is C12.16's (H): J and K ≤ L − ⌈7m/100⌉.
- The range is M ≥ 3,700,000. The entry's addendum closes 3.7·10⁶ ≤ M < 10,819,336 by range A *under (H)*, so the
  conditional form is the recorded one.
- Tested against the Lean definitions (§2): C12.15's kill test reproduces exactly. At M = 619, x′ = 477 has K = 244
  ≥ U = 242, the only violation. Every class digit of every prime 631 ≤ M ≤ 997 stays below U (`k3_range.out`).
  M = 631 itself has no class digit.

**`c12_32`, `c12_34`, `c12_13`, `c12_37`.**
- The thresholds are the recorded ones: P ≥ 4·10⁶, P ≥ 2·10⁶, P ≥ 10⁶ and e ≥ 24.
- `c12_13` follows C12.13's "Exact state". Its parts are Theorem C from 4,775,437, Theorems A and B with the bridge
  from 1,777,778, and XII9 Cor. 5 for 10⁶ … 1,777,777.
- `c12_32` and `c12_37` drop the recorded end bounds and keep only "no nice two-run number". This is WEAKER, and
  harmless.

**`c12_64`.**
- The field is identical to the entry and to `pr92/CHECK-A.md` in every respect: m ≥ 16·10⁶ (not strict), a unit
  with 1 ≤ x < m, t₀ = min(r, m − r), H_Z = m/gcd(m, x − Z), and the bounds 231/159 and 100/64 with ±N, 1 ≤ N ≤ 5.
- Referee A's sharpening (t₀ ∈ {1, 8}, gcd(H_Z, 10) = 1) is not transcribed, so the field is WEAKER than A's
  statement.

**`c12_65a`, `c12_65b`.** Identical to `pr94/CHECK-A.md` (a) and (b): the four rows, m ≥ 16·10⁶ (part (b)'s range
includes C12.62 above 10⁹, as recorded).

**`c12_67`.**
- The field matches `pr98/CHECK-A.md`: m ≥ 16·10⁶, `Adm`, g > 1, a long end, gcd(A, Q) = 1 and 1 ≤ Q ≤ 64.
- "1 ≤ |τ|/g ≤ 300 (g | τ)" is written g | τ ∧ g ≤ |τ| ≤ 300g, which is equivalent.

**`c12_68`.**
- The table was parsed by script from both PROOF.md heads (`table_count.py`). `box-descent` = `progression-grid` =
  `rowTbl`, row for row.
- The count is 267 quadruples and 175 triples, as the record and referee A of pull request 102 have it.
- `InTable`'s extra branch (g = 4, d ∈ {4, 8}, Q = 6, t = 12) is the text's.
- The u-form is equivalent because g | x² | x³.

**`c12_69`.**
- The field matches `pr102/CHECK-A.md`: 16·10⁶ ≤ m < 10⁹, u ≠ 0, the table as a hypothesis.
- The eleven classes and the three residuals are in (g, Q, t) form.
- `ElevenU` and `ResidU` equal the lists in the text.

**`c12_70`.**
- The field matches `pr104/CHECK-A.md` (L), B's (L) in the |τ|/g notation, and the contributor's NOTES §1.
- The bound is strict: m > 16·10⁶.
- There is no coprimality condition, as recorded.
- The exception rows are 3P | 4P, 8P, 2^i | 9P, row by row, exactly as `Exc70` has them.
- The triples are (3;1;18), (4;1;24) and (9;4;27). This is (3,1,6), (4,1,6), (9,4,3) multiplied by g.
- The field states the ends consequence, not the window statement: WEAKER.

**`c12_59`.**
- The statement in `pr76/CHECK-C.md` and the entry: 16·10⁶ < m < 9·10¹², both bounds strict, 5 ∤ m,
  m ≢ 2 (mod 4).
- The exception shapes are not part of the statement: C12.59 closes them inside, so the field rightly has none.
- The classes are "the eleven classes of C12.54(b)", whose recorded form includes gcd(Q, A) = 1, so `InClasses`
  states the record exactly.
- The premise quantifies over every 0 ≤ x ≤ m, while the record's reduction excludes 0 and m "by XII5 §0". The
  premise is therefore stronger, which makes the field WEAKER. That is harmless, but the assembly then owes the
  endpoint lemma.

**`c12_63`.** It is C12.63's recorded Consequence, "no nice two-run number for b − 1 ≥ 10⁹", with 10⁹ ≤ m not
strict.

## 2. The definitions against the papers

**`TwoRunNice` matches Dan's antecedent.** It is word for word the antecedent of `Niceness.conj12`
(`dan-1130/.../Statements.lean` l. 265), with 2 ≤ b split off; the conclusion is `b = 10 ∧ n = 69`.

**`LowOK`, `HighOK`, `JGe`, `KGe`, `Long` are XII2 §0 [C12] literally.**
- The low end: y ≡ x²/m² and z ≡ −x³/m³ (mod b^v).
- The high end: positions z₂+1 … u−3 and z₃+1 … u−4.
- `lead0` is the exact number of leading zeros for 1 ≤ x ≤ m.
- The cap is L − 1, and K ≥ 7 by convention.

**One notion throughout.** XII15 §0 and XII16 quote this same [C12] sentence verbatim. The contributed proofs
(`unit-list`, `unit-residuals`, `nonunit-box`, `phase-box`, `box-descent`, `progression-grid`, `three-residuals`)
define no ends of their own: they use "J(x) or K(x) ≥ ⌈m/10⌉" through XII15, XII16 and XII5. So there is one
notion of "long end", and it is the one the fields quantify over.

**Tested.** `defs_probe.py` is a literal Python transcription of the Lean definitions, with natural-number
truncation, and takes the maxima without assuming monotonicity.
- 838 of 838 (J, K) pairs agree with referee C's independent big-integer `ends_small.out` (pull request 104;
  m = 30 … 342), with 0 mismatches.
- `LowOK` and `HighOK` are downward closed on all 838 digits.
- C12.15's sharp test reproduces (§1).

**K at x = m.**
- At x = m, (x/m)² = 1 has no leading zero under `lead0`. Every forced digit is 0, so the raw K is 4 and `KGe`
  makes it 7 (`ends.out`, b = 31 … 2000).
- XII5's "K(m) = 2 by definition" is a convention for a value that the text leaves undefined: read literally,
  z₂ = ∞ for the number 1.000….
- **No field's truth depends on it.**
  - Every field that mentions `Long` has a bar ⌈m/10⌉ ≥ 1,600,001.
  - The thresholds in `c12_15E` and `HypH` are ≥ 245.
  - Under either reading, x = m is never long there.
  - J(0) = 0 agrees with XII5.
- I suggest that the record (XII16's quotation) say "K(m) ≤ 7 (the convention)" instead of "K(m) = 2".

## 3. Vacuity and usability

No field quantifies over an empty set by a slip, and each field's hypotheses are met where the assembly calls it:
- **`c12_70`.** `Exc70` ⊆ `Family`, so ¬`Family` m gives ¬`Exc70`.
- **`c12_67` → `c12_68` → `c12_69`.** The output of `c12_67` (Q ≤ 64, g | τ, 1 ≤ |τ/g| ≤ 300, gcd = 1) is exactly
  the input of `c12_68`, and `c12_68`'s `InTable` is the input of `c12_69`.
- **`c12_16`.** It takes `HypH`, which `hypH_of_E` gives from `c12_15E` (3.7·10⁶ ≥ 631).
- **`c12_59`.** `Adm` holds and the range 16·10⁶ < m < 9·10¹² contains the gap.
- **The run fields.** They abut at 10⁵ and 10⁶. `c12_44` and the gap fields meet at m = 16·10⁶, which is `propV`.
- **`KLe`.** It is never asked at N < 7 (where `KGe`'s "E ≤ 7" would make it false), so nothing is vacuous.

## 4. Finding 1 (C12.66): confirmed

**What the record says.** The entry, `pr96/CHECK-A.md` (Recordable statement) and `pr96/CHECK-B.md` all state the
seven rows before the long-end hypothesis:
- the entry and A: "… g > 1 … Then (g, d) is one of … If J(x) or K(x) ≥ ⌈m/10⌉ …";
- B: "a digit x with g > 1 (so (g, d) is one of the seven rows) and J(x) or K(x) ≥ ⌈m/10⌉", where the
  parenthesis hangs on g > 1.

**Counterexample.** Take m = 16,000,017 = 11·1,454,547 (5 ∤ m, m ≡ 1 mod 4) and x = 11. Then
g = d = 11 (`c1266.out`), and (11, 11) is no row.

**The contributor's text.** `nonunit-box/NOTES.md` and the PROOF.md head do not state the rows at all. They come
from XII15 Lemma B (g ≤ 10) under the long-end hypothesis. B's own step 2 derives them that way.

**Corrected sentence for the record:** "Let m = b − 1 ≥ 16,000,000 with 5 ∤ m and m ≢ 2 (mod 4), 1 ≤ x < m,
X = x³, g = gcd(m, x²) > 1, d = gcd(m, X), Z = m/d. If J(x) or K(x) ≥ ⌈m/10⌉, then (g, d) is one of (3,3), (4,4),
(4,8), (7,7), (8,8), (9,9), (9,27), and (i) … or (ii) …."

## 5. Not checked

- The truth of any record: proofs, ledgers, certificates, and the runs' internals beyond their base enumeration.
- The Lean sketch's compilation and its `decide` lemmas: I did not rerun them; the counts were re-derived by
  script.
- The definitions only up to m = 342 against C's data, and up to m = 2,991 on class digits.
- XII9 Corollary 5 and XII2's [C12] proof itself.
- Whether XII12's J and K carry the L − 1 cap. If they do not, `c12_15E` is weaker, which is harmless.

Nothing of mine is left running on the M4 or on ivory.
