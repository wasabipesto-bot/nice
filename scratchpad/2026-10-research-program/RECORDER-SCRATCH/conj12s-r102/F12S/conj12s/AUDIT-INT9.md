# F12S `conj12s`: audit of round INT9 (`c12_37`, `c12_58` derived from six fields; `Remaining10`)

Written 2026-12-20, 18:41–19:01 UTC (times from `date -u`), by an independent auditor working alone. I wrote none of
the audited files. In `F12S/conj12s/` I edited nothing except this report. My evidence is in `F12S/audit9-work/`
(check file `Audit9.lean` and its output `Audit9.out`, my build log `build-all.audit9.log`, the text script
`fields.py` and its output `fields.out`, `autoimplicit.out`, the sha256 list `ivory-src.sha256` of the 120 `.lean`
files and `build-all.sh`, the file lists `files.txt`, `pub-files.txt`); the rebuild is in
`eventeo:~/research/f12s-audit9/`.

## 0. Verdict

**NO DEFECT IN THE LEAN, IN THE COPIES OR IN THE RECORD-LEVEL DEPENDENCY. ONE WORDING DEFECT IN `README.md`.**
Remarks (§9) are not defects.

- `F12S.conj12_of_remaining10 : F12S.Remaining10 → Niceness.conj12` (Dan's `Niceness.conj12`, module
  `NicenessConjectures.Statements`, rev `7eb2feab…` = the pinned rev) depends on exactly
  `[propext, Classical.choice, Quot.sound]`, in my rebuild from an empty `build/` (118 of 118 files exit 0, `CheckAll`
  41 of 41 axiom lines standard) and in my own check file.
- `Remaining10` = `Remaining9` minus `c12_37`, `c12_58`: 23 fields, same names, same order, each type Expr-identical;
  no field of `Remaining10` contains the type of `c12_37` or `c12_58`. `remaining9_of_remaining10` is 23 bare
  projections plus `c12_37_of_six` / `c12_58_of_six` applied to exactly the six projections `c12_64, c12_65b, c12_67,
  c12_68, c12_69, c12_63i` (checked on the elaborated term: 0 non-conforming arguments).
- The six binder domains of `c12_37_of_six` and `c12_58_of_six` are Expr-identical to the six `Remaining9` fields, and
  their conclusions are Expr-identical to the fields `c12_37`, `c12_58`. `Lumen.Dyadic.Given`'s six field types are
  Expr-identical to the same `Remaining9` fields.
- **Circularity, Lean level: none.** In the cones of `Lumen.Dyadic.c12_37`, `Lumen.Seven.c12_58`, `c12_37_of_six`,
  `c12_58_of_six` no constant takes the `c12_37` or `c12_58` type as a hypothesis, and no structure with such a field
  (`Remaining*`, `Inputs`, `Rows`, `In59`, `In63`) occurs. In the cone of `conj12_of_remaining10` such consumers occur
  (`Remaining9.mk`, `Rows.mk`, `In59.mk`, …) exactly as in the cone of `conj12_of_remaining9` (the positive control,
  identical lists); the only constants the new cone adds that mention the two types are the two derivations themselves
  (as producers).
- **Circularity, record level: none found, for each of the six fields (§4 b).** Each recorded proof is stated for every
  m in its range with no assumption on the factorisation of m, and none of them, nor the results they cite (C12.60,
  C12.62, C12.66, XII15 §§1–9, `divisor-ranks` §1), sets the moduli 2^e or 7·2^i aside or cites C12.37, C12.58 (or
  pull requests 46, 82). The one place in these texts where the 2^e row enters through a citation is C12.63 **(ii)**
  (`spaced-lifts` §8 cites C12.55, whose synthesis uses C12.37); the field `c12_63i` is part (i) only.

**Defect (README wording, `README.md` line 11).** "So the written part and the exhaustive computation of C12.37 and the
certifier run of C12.58 are no longer inputs of the main theorem; **what they stated now rests on those six fields**".
For C12.58 this says more than is derived. The recorded C12.58 (EXPERIMENTS, pull request 82) states that every digit
has both ends < ⌈.092m⌉ (and < ⌈.09m⌉ except one end at i = 36); what is derived is `Lumen.Seven.no_long` (no end
≥ ⌈m/10⌉, the bar of `F12S.Long`) and the field (no nice two-run number). Referee B of pull request 136 already said the
derived statement is weaker than the recorded C12.58. (For C12.37 the sentence is right: the record's "every end below
⌈m/10⌉, e ≥ 24" is exactly `Lumen.Dyadic.no_long`.) Suggested wording: "what the two fields state (no nice two-run
number in those rows; with no end reaching ⌈m/10⌉) now rests on those six fields; C12.58's sharper bar .092m is not
derived". The Lean is not affected.

## 1. Copies and older files

**The eleven copies**, `cmp` of each against the read-only working copy `~/projects/niceness-conjectures/` (HEAD
`2a800da516d7ae1ea18bcede0ddbf2f05e6f579a`, 2026-12-20 17:39:43 +0000, `git status --short` empty, the 11 files
tracked):

```
SAME Pairs SAME Roots SAME Affine SAME Six SAME Classes SAME DigitInputs SAME DyadicRow     (contrib/lumen/dyadic-row/)
SAME SevenCheck SAME Ledger SAME CoverSeven SAME SevenRow                                  (contrib/lumen/seven-row/)
```

**Hash file.** `diff int-tools/SHA256SUMS.before9 Lumen/SHA256SUMS`: only lines 31–41 added (the eleven files);
`SHA256SUMS.before9` is byte-identical to the published `Lumen/SHA256SUMS`; `sha256sum -c`: 41 of 41 OK; each added
hash equals `sha256sum` of the source in `contrib/lumen/` (listed in my session; e.g. `DyadicRow 4457b658…`,
`SevenRow b1e5abe2…`). **Nothing else copied:** `Lumen/` holds 41 `.lean` files and `SHA256SUMS` only (no
`check.py`, `generate.py`, `NOTES.md`, `reproduce.sh`); the 30 older copies are byte-identical to the published ones.

**Present package against the published copy** (`~/projects/niceness-conjectures/F12S/conj12s/`, every `.lean` file):

```
DIFF ./CheckAll.lean
NEW  ./F12S/C37C58.lean   NEW ./F12S/Remaining10.lean   NEW ./int-tools/CheckInt9.lean
NEW  ./Lumen/{Affine,Classes,CoverSeven,DigitInputs,DyadicRow,Ledger,Pairs,Roots,SevenCheck,SevenRow,Six}.lean
(no file GONE)   present .lean files 120, published 106
```

`diff` of `CheckAll.lean`: `import F12S.Remaining10` added; the doc comment ("ten forms" → "eleven forms", maps
"`Remaining7` … `Remaining10`", "(32)" → "(41)"); `#check @F12S.conj12_of_remaining10`; nine `#print axioms` lines
(`conj12_of_remaining10`, `Lumen.Dyadic.no_long`, `Lumen.Dyadic.c12_37`, `Lumen.Seven.no_long`, `Lumen.Seven.c12_58`,
`c12_37_of_six`, `c12_58_of_six`, `remaining9_of_remaining10`, `remaining10_of_remaining9`). Only additions. Non-`.lean`
differences: `build-all.sh` (MODS gains the eleven + `F12S.C37C58 F12S.Remaining10` after `F12S.Remaining9`; LUMEN
gains the eleven; 32 → 41; nothing else; `int-tools/build-all.sh.prev9` = the published one), `Lumen/SHA256SUMS`,
`README.md`, `build-all.log`, and five Markdown/log files (`AUDIT.md`, `AUDIT-INT7.md`, `AUDIT-INT8.md`, `NOTES-C57.md`,
`int-tools/build-all.log.prev8`) where the published copy has the publisher's path rewriting (`eventeo`, `C12/`,
`~/research`), as in AUDIT-INT8 §1 (I diffed `AUDIT-INT8.md` and the log; the other three as there). New non-`.lean` files: `NOTES-INT9.md`, `int-tools/`
generators (`gen_remaining10.py`, `gen_readme10.py`), backups `*.prev9`, `SHA256SUMS.before9`, `ivory-src9.sha256`.

## 2. `Remaining10`

**Text** (`fields.py`, comments stripped, whitespace normalised): `counts R9 25 R10 23`; `R10 == R9 minus c12_37,
c12_58 (names, types, order): True`. `diff` of the two structure bodies: only the header and the two removed blocks
(doc comment + field), so the 23 doc comments are verbatim. The 23 names: `c12_1 c12_9 c12_44 c12_15E c12_16 c12_32
c12_34 c12_13 c12_64 c12_65b c12_67 c12_68 c12_69 c12_41 c12_35 c12_40 c12_38 c12_46r c12_62 c12_63i c12_39 c12_45r
c12_55s`.

**Lean** (`Audit9.out`):

```
F12S.conj12_of_remaining10 : F12S.Remaining10 → Niceness.conj12
module of Niceness.conj12: NicenessConjectures.Statements
type of conj12_of_remaining10 == (Remaining10 → Niceness.conj12): true
fields: Remaining9 25, Remaining10 23
Remaining10 fields = Remaining9 fields minus c12_37, c12_58, same order: true
R10 field types Expr-identical to R9's: 23 of 23
Remaining10 fields whose type contains the c12_37 or c12_58 type: []
value of F12S.conj12_of_remaining10: fun R => F12S.conj12_of_remaining9 (F12S.remaining9_of_remaining10 R)
remaining9_of_remaining10 body head: F12S.Remaining9.mk, 25 args
  [c12_1 := R.c12_1, …, c12_37 := F12S.c12_37_of_six [c12_64, c12_65b, c12_67, c12_68, c12_69, c12_63i], …,
   c12_58 := F12S.c12_58_of_six [c12_64, c12_65b, c12_67, c12_68, c12_69, c12_63i], …, c12_55s := R.c12_55s]
non-conforming arguments: 0
```

(each kept argument is the projection of the same name; each derived one is the theorem applied to the six
projections in that order). `remaining10_of_remaining9` compiles (23 projections) with standard axioms.

## 3. The two theorems against the two fields

Expr level (`Audit9.out`):

```
F12S.c12_37_of_six: six binder domains closed and Expr-identical to Remaining9 fields [c12_64, c12_65b, c12_67,
  c12_68, c12_69, c12_63i]: true
F12S.c12_37_of_six: conclusion closed: true; == Remaining9.c12_37 type: true
F12S.c12_58_of_six: six binder domains … : true ;  conclusion closed: true; == Remaining9.c12_58 type: true
Lumen.Dyadic.Given fields: [c12_64, c12_65b, c12_67, c12_68, c12_69, c12_63i]
Given field types Expr-identical to Remaining9's: 6 of 6
Lumen.Dyadic.c12_37 : Given → (c12_37 type): true
Lumen.Seven.c12_58 : Given → (c12_58 type): true
value of F12S.c12_37_of_six: fun c12_64 … c12_63i => Lumen.Dyadic.c12_37 { c12_64 := c12_64, …, c12_63i := c12_63i }
```

The same by text (`fields.out`): binder names and texts equal the `Remaining9` field texts, conclusions equal.

**Against the record, in words.** `c12_37 : ∀ e, 24 ≤ e → NoTwoRun (2 ^ e + 1)`: for every e ≥ 24, base 2^e + 1 has no
nice two-run number. EXPERIMENTS C12.37: "for b = 2^e + 1 with e ≥ 24, every digit … has both ends below ⌈m/10⌉, so
base b has no nice two-run number" — the field is the conclusion of the record, its range exactly. `c12_58 : ∀ i,
22 ≤ i → i ≤ 43 → NoTwoRun (7 * 2 ^ i + 1)`: for 22 ≤ i ≤ 43, base 7·2^i + 1 has no nice two-run number. C12.58: "for
m = 7·2^i, 22 ≤ i ≤ 43, every digit has J, K < ⌈.092m⌉ … so no nice two-run number in these bases" — the field is the
conclusion, range exact; the ends bound is not part of the field (see the README defect, §0).

## 4. Circularity

### (a) In Lean

`Audit9.lean`, function `cone` (transitive closure over types, values, constructors, descending into every non-library
constant, as in AUDIT-INT8 §2), and `hasHypOf e t` (a ∀ or λ binder in `e` whose domain is `t`):

```
cone of Lumen.Dyadic.c12_37: 2026 constants, 672 outside the libraries
  watched constants present: [F12S.Next.c12_0_holds, F12S.endpoints]
  constants taking the c12_37 type as a hypothesis: []      … the c12_58 type: []
  mentioning the c12_37 type at all: [Lumen.Dyadic.c12_37]  … the c12_58 type: []
  structures in the cone with a field of the c12_37 or c12_58 type: []
cone of Lumen.Seven.c12_58: 2042 constants — hypotheses: [] / []; mentions: [] / [Lumen.Seven.c12_58]; structures: []
cone of F12S.c12_37_of_six: 2027 — hypotheses [] / []; mentions [Lumen.Dyadic.c12_37, F12S.c12_37_of_six] / []; structures []
cone of F12S.c12_58_of_six: 2043 — hypotheses [] / []; mentions [] / [Lumen.Seven.c12_58, F12S.c12_58_of_six]; structures []
cone of F12S.remaining9_of_remaining10: 2233 — hypotheses [F12S.Remaining9.mk] / [F12S.Remaining9.mk]; structures [Remaining9]
```

(watched list: `Remaining9`, `Remaining9.c12_37`, `Remaining9.c12_58`, `Remaining8`, `Remaining7`, `Remaining3`,
`Inputs`, `Next.Rows`, `Next.In59`, `Next.In63`, `conj12_of_remaining9`, `c12_0_holds`, `endpoints`, `sorryAx`,
`Lean.ofReduceBool`, `Lean.trustCompiler`; only the two proved theorems `c12_0_holds`, `endpoints` are in the
derivation cones.) So the derivations take neither field, nor any structure containing one, nor `sorryAx`/`ofReduceBool`.

Main theorem and positive control (lists compared by script):

```
cone of F12S.conj12_of_remaining10: 3601 constants, 2027 outside the libraries
cone of F12S.conj12_of_remaining9 : 3219 constants, 1666 outside the libraries   (positive control)
taking the c12_37 type as a hypothesis (both cones, identical): Inputs.mk, Next.Rows.mk, Remaining.mk, Remaining2.mk,
  Remaining3.mk, Remaining8.mk, Remaining9.mk
taking the c12_58 type as a hypothesis (both, identical): Next.In59.mk, Remaining2.mk, Remaining3.mk, Remaining8.mk,
  Remaining9.mk
structures with such a field (both, identical): Inputs, Next.In59, Next.Rows, Remaining, Remaining2, Remaining3,
  Remaining8, Remaining9
mentioning the types: only in the R10 cone: [F12S.c12_37_of_six, Lumen.Dyadic.c12_37] and
  [F12S.c12_58_of_six, Lumen.Seven.c12_58]; only in the R9 cone: none
sorryAx, Lean.ofReduceBool, Lean.trustCompiler: in neither
```

The detector finds the consumers in the old chain, so it works; in the new cone the consumers are those of the old
chain (fed by `remaining9_of_remaining10`), and the only new constants are the two producers, whose own cones contain
no consumer. Since no field of `Remaining10` contains either type, the only source of a proof of either type in
`conj12_of_remaining10` is the derivation.

### (b) In the record

For each of the six fields I read the statement and the dependency paragraph of the recorded proof, every citation
in it (`grep` of `C12.`, `#nn`, `XIIk`, `NB`, `SL`, `TL`, `Ranks`, `Lemma`), and the cited texts' statements; and I
searched all eight proof texts (plus `unit-arcs/NOTES.md`, `XII15`, `divisor-ranks`) and the referees' reports of
pull requests 84–102 for `C12.37`, `C12.58`, `#46`, `#82`, `smooth-ends`, `seven-dyadic`, `2^`, "power(s) of two",
"dyadic", `7·2`. Paths under `~/projects/niceness-conjectures/contrib/lumen/` unless noted.

- **`c12_64` (C12.64, `unit-list/PROOF.md`):** l. 5–17 "Let m=b−1 ≥ M=16,000,000, 1≤x<m, gcd(x,m)=1 … **No assumption
  on the factors of m.**" Tools: TL (`two-lifts`, C12.62's text, l. 8–11 "No hypotheses on the prime factors of m"),
  XII15 Lemmas B, C (XII15 §1, l. 86–113: "no hypothesis on the factorisation of m"). No citation of C12.37/C12.58.
  **Establishes its statement at 2^e and 7·2^i by itself.**
- **`c12_65b` (C12.65 (b), `unit-residuals/PROOF.md`):** l. 5–19; §2 l. 141–150: m ≥ 10⁹ by C12.62 (EXPERIMENTS C12.62:
  "with no condition on the factorisation of m (5 | m allowed)"); M ≤ m < 10⁹ by m = hN, XII15 Lemma T (h = 1), C12.60
  (2 ≤ h ≤ 9; a statement in h for every m ≥ 2048(h² + 2)², `unit-arcs/NOTES.md` l. 9–20), and the certificate (§3
  "Integer implementation", l. 268–300: loops over h ≤ 231 and residues N₀ mod Dh², with λ = 1/m in a closed interval
  "contain[ing] every λ in range"), uniform in m. No row of moduli set aside. **Establishes it by itself.**
- **`c12_67` (C12.67, `phase-box/PROOF.md`):** l. 5–15: m ≥ M, 5 ∤ m, m ≢ 2 mod 4, "No upper bound on m"; uses C12.66
  (`nonunit-box/PROOF.md` l. 5–10, same hypotheses, only XII15 Lemmas B, G for the seven (g, d) rows), SL (6), TL,
  XII15. **By itself.**
- **`c12_68` (C12.68, `box-descent/PROOF.md`):** l. 5–14: same hypotheses; uses C12.66 and the method (not the
  conclusion) of pull request 98; the 2-adic step at l. 291 ("put x=2y and 2^a₀ exactly dividing m") is a case split
  inside the argument, not an exclusion of moduli. **By itself.**
- **`c12_69` (C12.69, `progression-grid/PROOF.md`):** l. 5–35: 16·10⁶ ≤ m < 10⁹, the table of C12.68 as a hypothesis;
  cites SL (for the eleven classes), NB, XII15, and adapts C12.65 §§2–3 (l. 282–283); "a power of 2, giving h=4"
  (l. 280) concerns h = m/gcd(m, x − z), a local quantity. The certificate "covers m ≤ 10⁹ (closed)" (EXPERIMENTS).
  **By itself.**
- **`c12_63i` (C12.63 (i), `spaced-lifts/PROOF.md`):** "Non-unit statement" l. 9–19: m ≥ 10⁹, 5 ∤ m, m ≢ 2 mod 4, no
  other condition; §§1–7 use XII15 lemmas and `divisor-ranks` §1 (a frequency estimate for any m, l. 25–40 there).
  **C12.55 and C12.59 are cited only in §8 "Conditional conclusion" (l. 549–553)**, which is part (ii), the synthesis;
  C12.55's synthesis does rest on C12.37 at 2^i (`divisor-ranks/PROOF.md` l. 311, "by C12.35–41 and C12.45–46") and
  treats 7·2^i separately (§5.3). Part (i) does not use §8. **By itself**, for the field as stated (part (i) only).

Conclusion: no field's recorded proof handles m = 2^e (e ≥ 24) or m = 7·2^i (22 ≤ i ≤ 43) through C12.37, C12.58 or a
result resting on them. Not checked: the proofs line by line beyond these places (a hidden, unnamed use of the rows
cannot be excluded by reading headers and citations, but every one of the six states its hypothesis on m without a
factorisation condition, and every cited result does the same). Referees A of 134 and B of 136 reached the same
answer by text search only.

## 5. Soundness scan of everything new

`grep -nwE` over the eleven copies, `F12S/C37C58.lean`, `F12S/Remaining10.lean`, `int-tools/CheckInt9.lean` for
`sorry admit axiom native_decide opaque implemented_by extern unsafe partial macro elab syntax notation set_option
instance attribute macro_rules initialize #exit #eval private noncomputable abbrev def local scoped export`, and
separately `skipKernel ofReduce reduceBool trustCompiler debug. Lean. run_cmd run_tac import Lean termination_by
decreasing_by @[`:

- `set_option`: `Affine.lean` l. 5 `maxHeartbeats 2000000`, `Ledger.lean` l. 5–6 `maxHeartbeats 2000000`,
  `maxRecDepth 4096` (file scope, not exported), `Six.lean` l. 15 `set_option maxHeartbeats 1000000 in`. Harmless.
- `def`/`abbrev`: `Lumen.Dyadic.{sq, cu, Both, Blocked, Certified}`, `Lumen.Seven.{Cert, highHit, lowHit, hit, liftX,
  test4, passes, Valid}`; every declaration of the copies is inside `namespace Lumen.Dyadic` or `Lumen.Seven` (no
  dotted top-level names); no `open Lumen…` in `C37C58.lean`/`Remaining10.lean`. No shadowing of a name used by the
  fields: the Expr-identity of §§2–3 confirms it.
- `decide +kernel`: `Six.lean` l. 19–30 (12 certificates, `ledger`, e = 24…29), `Ledger.lean` (44, one per i and sign,
  `all_valid`); axioms stay standard (`Lumen.Seven.all_valid`: `[propext]`; every target in §6). 
- No other hit (no `sorry`, `axiom`, `native_decide`, `opaque`, `extern`, `unsafe`, `partial`, `macro`, `elab`,
  `syntax`, `notation`, `instance`, `attribute`). The copies contain `#print axioms` lines and a first-line comment
  naming the contributor's model (byte-identical copies, as required).
- Imports: the copies import `Block`, `Exclusion` (older contributed), `F12S.Endpoints`, `F12S.Next.C0` and each other;
  `C37C58` imports `F12S.Remaining9`, `DyadicRow`, `SevenRow`; `Remaining10` imports `F12S.Remaining9`, `F12S.C37C58`.
  **No older module imports a new one** (the only importers are new files, `CheckAll.lean`, `int-tools/CheckInt9.lean`).
  No new module name collides with a top-level module or directory in any `leanpath.txt` root (checked on eventeo).
- `autoImplicit`: the build calls bare `lean`, so the lakefile's `autoImplicit = false` is not applied (as remarked in
  AUDIT-INT7). All 13 new files also compile with `-D autoImplicit=false -D relaxedAutoImplicit=false` (exit 0 each,
  `autoimplicit.out`, 18:57–18:58 UTC): no statement relies on an auto-bound name.

## 6. My rebuild from empty

`build-all.sh` read first. MODS has 118 modules, no duplicate; my comparison against the 120 `.lean` files: every file
is in it except `int-tools/CheckInt8.lean`, `int-tools/CheckInt9.lean` (tools; `CheckInt9`'s lines are a subset of
`CheckAll`'s); every LUMEN name is in MODS and every `Lumen/*.lean` is in LUMEN. A failure cannot pass: the loop stops at
the first non-zero exit of `flock … timeout 900 lean` (exit code passed through), at the first "declaration uses
'sorry'", and on a missing source; the final check needs 41 of 41 axiom lines exact (a missing, extra or non-standard
line changes a count). `build/` and `logs-all/` are deleted first.

Sources: one tar stream from ivory's `F12S/conj12s/` (the 120 `.lean` files and `build-all.sh`) into
`~/research/f12s-audit9/` with `lakefile.toml`, `lake-manifest.json`, `lean-toolchain`, `leanpath.txt`, `.lake` copied
from `~/research/f12s-int/`; `sha256sum -c` of my ivory list: all OK before and after the run. Dan's package in
`leanpath.txt` at `7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c` = the rev pinned in `lakefile.toml`. Run:
`nohup setsid env INTDIR=$HOME/research/f12s-audit9 ./build-all.sh > run.log` (PID 54875, recorded; gone at the end).

```
build-all.sh start 2026-12-20T18:42:16Z … Lean (version 4.36.0 …)
… 118 lines "=== <module> (…) exit 0", none other
=== Pairs … exit 0 18:54:06-18:54:11        === SevenCheck … exit 0 18:54:47-18:54:52
=== Roots … exit 0 18:54:11-18:54:16        === Ledger     … exit 0 18:54:52-18:55:01
=== Affine … exit 0 18:54:16-18:54:25       === CoverSeven … exit 0 18:55:01-18:55:07
=== Six … exit 0 18:54:25-18:54:30          === SevenRow   … exit 0 18:55:07-18:55:13
=== Classes … exit 0 18:54:30-18:54:36      === F12S.C37C58 (sha256 024decaf19b639a1) exit 0 18:55:13-18:55:18
=== DigitInputs … exit 0 18:54:36-18:54:43  === F12S.Remaining10 (sha256 90b59ba1df0bf5fc) exit 0 18:55:18-18:55:24
=== DyadicRow … exit 0 18:54:43-18:54:47    === CheckAll … exit 0 18:56:21-18:56:26
files compiled: 118 of 118
CheckAll: 41 of 41 axiom lines are exactly [propext, Classical.choice, Quot.sound] (expected 41 of 41)
build-all.sh end 2026-12-20T18:56:26Z status 0
```

(`build-all.audit9.log`, sha256 `eeb5e65f…`). The module lines (name, source sha256, exit) are identical to the
integrator's `build-all.log`. The logs of the 13 new modules contain only the contributed `#print axioms` output (all
standard; `Lumen.Seven.all_valid` `[propext]`), no warning, no error, no sorry. My check file `Audit9.lean` (compiled
against that `build/`, exit 0, 18:56:40–18:57:08 UTC):

```
'F12S.conj12_of_remaining10' depends on axioms: [propext, Classical.choice, Quot.sound]
'F12S.remaining9_of_remaining10' depends on axioms: [propext, Classical.choice, Quot.sound]
'F12S.remaining10_of_remaining9' depends on axioms: [propext, Classical.choice, Quot.sound]
'F12S.c12_37_of_six' depends on axioms: [propext, Classical.choice, Quot.sound]
'F12S.c12_58_of_six' depends on axioms: [propext, Classical.choice, Quot.sound]
'Lumen.Dyadic.c12_37' depends on axioms: [propext, Classical.choice, Quot.sound]
'Lumen.Dyadic.no_long' depends on axioms: [propext, Classical.choice, Quot.sound]
'Lumen.Seven.c12_58' depends on axioms: [propext, Classical.choice, Quot.sound]
'Lumen.Seven.no_long' depends on axioms: [propext, Classical.choice, Quot.sound]
'F12S.conj12_of_remaining9' depends on axioms: [propext, Classical.choice, Quot.sound]
```

## 7. The README, claim by claim

- Line 3: `conj12_of_remaining10`, Dan's `Niceness.conj12`, rev pinned, 23 hypotheses, "not a Lean proof of conjecture
  12": correct.
- Line 5: 22 of 23 one recorded result each, two narrowed, `c12_55s` a re-proof inside C12.55: correct.
- Line 7: build status as run by the integrator; my rebuild reproduces it (118/118, 41/41). "audit pending": now done.
- Line 9: INT8 status: as audited.
- Line 11: `c12_37`, `c12_58` described as **DERIVED** from six hypotheses "which remain", never as proved outright:
  correct; the ranges (2^e, e ≥ 24; 7·2^i, 22 ≤ i ≤ 43), the six names, "exact type", pull requests 134/136, "checked
  by two AI referees and read by no person", "copied unmodified": correct. "the written part and the exhaustive
  computation of C12.37 and the certifier run of C12.58 are no longer inputs of the main theorem": true (§4 a).
  **"what they stated now rests on those six fields": DEFECT for C12.58** (§0).
- Lines 13–17: INT8/INT7 text, as audited.
- Lines 21–37: chain table (Remaining10, 23, "removed, DERIVED … (which stay)") and the sentence on
  `remaining9_of_remaining10`/`remaining10_of_remaining9`: correct (§2).
- Lines 39–67: the 23 fields with their doc comments: they match `Remaining10.lean` (names, order).
- Lines 69–90: "16 proved statements": 16 rows, each in `CheckAll` (checked: the 16 names and the 11 `conj12_of_*`
  are printed there); rows 89–90 labels "DERIVED … (which stay hypotheses) … checked by two AI referees, read by no
  person": correct; file lists and `wc -l` counts correct (83, 42, 117, 126, 43, 50, 66, 140; 123, 70, 893, 58);
  "not yet audited here": now audited.
- Line 92: correct.
- Lines 96–129: 11 written (`c12_45r c12_62 c12_69 c12_64 c12_67 c12_68 c12_63i c12_55s c12_39 c12_32 c12_34`) + 12
  others (`c12_1 c12_9 c12_44 c12_15E c12_16 c12_13 c12_65b c12_41 c12_35 c12_40 c12_38 c12_46r`) = 23, exactly the
  names of `Remaining10`; "(14 in round INT8; `c12_37` and `c12_58`, both in this group, are now derived …)": matches
  EXPERIMENTS F12S.11's list of 14. Correct.
- Lines 135–154: copied sources: the two new rows (`dyadic-row/` 134, `seven-row/` 136) and their files: correct (§1).
- Line 171 ("Not yet audited: the eleven copies …, `C37C58.lean`, `Remaining10`"): now out of date.

## 8. What this audit does not cover

The truth of the 23 hypotheses (recorded results; nothing is checked here beyond their Lean statements, the two field
statements against EXPERIMENTS C12.37, C12.58, and the record-level question of §4 b). The record-level answer rests
on reading statements, dependency paragraphs and every citation of the six proofs and of the results they cite, plus
text searches; I did not read the six proofs (≈ 2,700 lines) line by line, so an unnamed use of the two rows inside an
argument is not excluded by me. The mathematics of the contributed Lean (`classified`, `by_list`, the certificates)
beyond its compiling with standard axioms and its statements; the earlier audited files and their audits. Mathlib,
the Lean kernel and toolchain 4.36.0 are trusted; no independent kernel replay (lean4checker or similar) was run.
Dan's `Niceness.conj12` was not re-read (name, module, pinned rev only).

## 9. Remarks (not defects)

- R1: README lines 89–90 and 171 say "not yet audited"; line 7 says "audit pending": to be updated with this report.
- R2: the derivation moves C12.37 at 24 ≤ e ≤ 29 from an exhaustive computation re-run here onto written results with
  ledgers (C12.67–C12.69) plus kernel-checked certificates (`Six.lean`), and C12.58 from a certifier run onto the same
  six plus 44 kernel-checked certificates (`Ledger.lean`). The trust of `conj12_of_remaining10` does not grow: the six
  were already hypotheses of `Remaining9`, and `Remaining10` adds none. The old proofs remain a second route outside
  the package, as the README says.
- R3: the build compiles with bare `lean` (autoImplicit not false); harmless here (§5).
- R4: `CheckInt9.lean` is a tool outside the build list (its nine lines are in `CheckAll`), as the notes say.
- R5: `spaced-lifts` §8 (C12.63 (ii)) does rest on C12.55 and so on C12.37 at 2^i; only part (i) is a field. Any
  future use of C12.63 (ii) as a hypothesis together with this derivation would be circular in the record; the package
  proves the assembly C12.63 in Lean instead (`c12_63_holds`, from `Rows`, which is filled downstream of the derivation).

## 10. My own conduct

Nothing written under `/tmp` or `/dev/shm` on ivory; on ivory only reading, writing, `cmp`/`diff`/`sha256sum`/`grep`
and one short Python text script at `nice -n 19` (load 0.79), plus one inline Python parse of my own output. No `lake`,
`lean`, `cargo`, `npm` on ivory. On eventeo: one detached build (PID 54875, finished), one compile of `Audit9.lean`
and thirteen `lean -D autoImplicit=false` checks, one at a time under the lock; no `lake update`/`cache get`; no
`pkill`/`pgrep -f`; `~/research/keep-up.*` untouched. My directory `~/research/f12s-audit9/` stays (build output).
Nothing pushed.

Last written 2026-12-20T19:01:25Z (`date -u` read in the same call as this write).
