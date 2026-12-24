# F12S `conj12s`: audit of round INT8 (B0 `Remaining8` without `c12_55f`; B1 `smooth_big`, `Remaining9`)

Written 2026-12-20, 16:54–17:32 UTC (times from `date -u`), by an independent auditor working alone. I wrote none
of the audited files. In `F12S/conj12s/` I edited nothing except this report. My evidence is in `F12S/audit8-work/`
(check file `Audit8.lean` and its output `Audit8.out`, my build log `build-all.audit8.log`, the text scripts
`fields.py`, `leaves.py`, the exact-integer script `smooth_check.py` and its output `smooth_check.out`, the output
`CheckInt8.out` of the integrator's tool file, the sha256 list `ivory-lean.sha256`); the rebuild is in
`eventeo:~/research/f12s-audit8/`.

## 0. Verdict

**NO DEFECT IN THE LEAN. ONE WORDING DEFECT IN `README.md`.** Remarks (§10) are not defects.

- `F12S.conj12_of_remaining9 : F12S.Remaining9 → Niceness.conj12` and `F12S.conj12_of_remaining8 : F12S.Remaining8 →
  Niceness.conj12` (Dan's `Niceness.conj12`, module `NicenessConjectures.Statements`, rev `7eb2feab…`) depend on exactly
  `[propext, Classical.choice, Quot.sound]`, in my rebuild from an empty `build/` (105 of 105 files exit 0) and in my
  own check file.
- **`c12_55f` is really unused.** In the dependency cone of `conj12_of_remaining9` (3,219 constants) and of
  `conj12_of_remaining8` (3,022) there is no `F12S.C55.In55`, no `Remaining4`–`Remaining7`, no `C55.c12_55_holds`,
  `C55.class_digit`, `C55.smooth_rows`, and **no constant whose type or value contains the type of the field
  `c12_55f`** as a subterm (Expr search). The same search on `conj12_of_remaining7` (positive control) finds `In55`,
  `c12_43L0_holds`, `c12_55n_holds` and the `c12_55f` type, so the detector works.
- **`c12_43L0_holds` and `c12_55n_holds` are outside the cone** of both new main theorems (and so are the types of
  the fields `c12_43L0`, `c12_55n`). The README's sentence is true.
- `Remaining8` = `Remaining7` minus `c12_55f`: 25 fields, same names, same order, each type Expr-identical (`==`).
  `Remaining9` = `Remaining8` with `c12_45` → `c12_45r` and `c12_46` → `c12_46r` in place; the other 23 types
  Expr-identical. Each narrowed field is the full one with one extra hypothesis and nothing else changed
  (`c12_45r`: `i ≤ 10`; `c12_46r`: `i ≤ 10 ∨ m < 10⁹`). Both maps `remaining8_of_remaining9`,
  `remaining9_of_remaining8` compile.
- The conclusion of `C55.c12_55_holds'` after its 7 hypotheses is Expr-identical to the field `c12_55` of
  `Remaining3` (and of `In63`).
- The three copies in `Remaining9.lean` differ from their originals only in the source of `c12_0`: the type of each
  copy is Expr-identical to the original's type with its first binder `(I : In59)` removed; the circularity that
  forced them is real.
- 194 of the 591 bases of C12.46 satisfy the restriction (my own count, exact).

**Defect (README wording, `README.md` line 97).** The ranking row for `c12_45r` reads "rank 2 | `c12_45r` | i ≥ 11 by
the general wall lemmas: B1, compiled, 14 leaves; i ≤ 10 stays | 1–2 + audit". That is DESIGN-ROUND5 §2.4's row for
the OLD field `c12_45`, with the name changed. B1 is now done, so the route column describes finished work and the
legs column ("1–2 + audit") reads as the cost of what is left of `c12_45r`. What is left (3 ≤ i ≤ 10) is, by
DESIGN-ROUND5 §2.3 (`c12_45`, "Legs for the rest as written: about 13, plus the evaluator; or the lead L1"), not
reachable by B1 at all (§2.2 (e): "lemmas fail: N₀ = 2^i < 162 or < 1458"). The row therefore says more than is
established about how close `c12_45r` is. The sentence above the table (line 93) mentions the change but the row
itself is wrong. Fix in `int-tools/gen_readme9.py` (route: "3 ≤ i ≤ 10: written as C12.45, or L1 (§3.3)"; legs:
"≈ 13 + evaluator"), then regenerate. The Lean is not affected.

## 1. Nothing older changed

Published copy: `~/projects/niceness-conjectures/F12S/conj12s/` (HEAD `fd5bc1f6…`, Sun Dec 20 15:28:46 2026 +0000,
`git status --short` empty). Byte comparison of every `.lean` file of the present package against it:

```
DIFF ./CheckAll.lean
NEW ./CheckSmooth.lean
NEW ./F12S/C55/Assembly2.lean
NEW ./F12S/Remaining8.lean
NEW ./F12S/Remaining9.lean
NEW ./F12S/Smooth/Big.lean
NEW ./F12S/Smooth/Leaves.lean
NEW ./int-tools/CheckInt8.lean
(no file GONE)   present .lean files 106, published 99
```

So exactly as expected: `CheckAll.lean` the only changed `.lean` file; five new library files, one new check file in
the build (`CheckSmooth.lean`), one tool file outside the build (`int-tools/CheckInt8.lean`). Diff of `CheckAll.lean`:

```
2a3
> import F12S.Remaining9
5,6c6,9
< /-! Axioms of the seven forms of the main theorem and of every discharged statement. Expected for each line:
< exactly `propext`, `Classical.choice`, `Quot.sound`. `build-all.sh` counts the lines. -/
---
> /-! Axioms of the ten forms of the main theorem (`conj12_of_inputs`, `conj12_of_remaining`,
> `conj12_of_remaining2` … `conj12_of_remaining9`), of every discharged or proved statement, and of the maps between
> `Remaining7`, `Remaining8`, `Remaining9`. Expected for each line: exactly `propext`, `Classical.choice`, `Quot.sound`.
> `build-all.sh` counts the lines (32). -/
14a18,19
> #check @F12S.conj12_of_remaining8
> #check @F12S.conj12_of_remaining9
23a29,30
> #print axioms F12S.conj12_of_remaining8
> #print axioms F12S.conj12_of_remaining9
37a45,53
> #print axioms F12S.C55.c12_55_holds'
> #print axioms F12S.Smooth.smooth_big
> #print axioms F12S.Smooth.c12_45_holds'
> #print axioms F12S.Smooth.c12_46_holds'
> #print axioms F12S.remaining8_of_remaining7
> #print axioms F12S.remaining8_of_remaining9
> #print axioms F12S.remaining9_of_remaining8
> #print axioms F12S.c12_55f_of_shapes
> #print axioms F12S.f62_of_units
```

Only additions and the doc comment. Non-`.lean` files that differ: `build-all.sh` (MODS gains `F12S.C55.Assembly2
F12S.Remaining8 F12S.Smooth.Leaves F12S.Smooth.Big F12S.Remaining9` after `F12S.Remaining7` and `CheckSmooth` before
`CheckAll`; expected axiom lines 21 → 32; nothing else), `README.md` (regenerated), and three Markdown files
(`AUDIT-INT7.md`, `AUDIT.md`, `NOTES-C57.md`) where the published copy has `eventeo` for `claude@eventeo` and `C12/`
for `DAN12/C12/`: the publisher's path rewriting, not a change of the package. New non-`.lean` files: `NOTES-INT8.md`,
`NOTES-SMOOTH.md`, `int-tools/` generators, backups `*.prev8`, logs.

## 2. `Remaining8` and B0

**Text** (`fields.py`, comments stripped, whitespace normalised): `counts 26 25 25`; `R8 == R7 minus c12_55f (names,
types, order): True`. `diff` of the two structure bodies: only the header and the removed 4-line block of `c12_55f`
(doc comment included), so the 25 doc comments are verbatim.

**Lean** (`Audit8.out`):

```
F12S.conj12_of_remaining8 : F12S.Remaining8 → Niceness.conj12
Niceness.conj12 : Prop
fields: Remaining7 26, Remaining8 25, Remaining9 25
Remaining8 fields = Remaining7 fields minus c12_55f, same order: true
R8 field types Expr-identical to R7's: 25 of 25
conclusion of C55.c12_55_holds' (after its 7 hypotheses) == Remaining3 field c12_55: true
conclusion of C55.c12_55_holds' == old C55.c12_55_holds conclusion type used before: true   [In63.c12_55]
type of C55.c12_55_holds':
F12S.Next.Rows → F12S.Next.In59 → F12S.C55.F62 → F12S.C55.F63i → F12S.C55.F39 → F12S.C55.F45 → F12S.C55.F55s →
  ∀ (m : ℕ), 9 * 10 ^ 12 ≤ m → F12S.NoTwoRun (m + 1)
F12S.C55.F39 body == F12S.Remaining8.c12_39 type: true     (likewise F45/c12_45, F55s/c12_55s, F62/c12_62, F63i/c12_63i)
```

So the seven hypotheses of `c12_55_holds'` are exactly `Rows` (6 fields of `Remaining8`), `In59` (built in
`Remaining8.in59` from the proved `c12_0_holds`, `c12_56_holds`, `c12_57_holds` and five projections + `c12_46`), and
five abbreviations whose bodies are Expr-identical to field types of `Remaining8`. None is `In55` or the `c12_55f`
type. `Remaining8.toRemaining3`: 22 bare projections, `c12_65a := c12_65a_holds`, `c12_55 := c12_55_holds' R.rows
R.in59 R.c12_62 R.c12_63i R.c12_39 R.c12_45 R.c12_55s` (24 = the fields of `Remaining3`); `conj12_of_remaining8 :=
conj12_of_remaining3 R.toRemaining3`; `remaining8_of_remaining7` is 25 bare projections.

**Cone** (`Audit8.lean`, function `cone`: transitive closure of the constants in types, values, constructors,
descending into every non-library constant; library constants cannot mention package ones):

```
cone of F12S.conj12_of_remaining8: 3022 constants, 1490 outside the libraries
  contains F12S.C55.In55: false            contains F12S.C43.c12_43L0_holds: false
  contains F12S.C55.N.c12_55n_holds: false contains F12S.Remaining7/6/5/4: false/false/false/false
  contains F12S.C55.c12_55_holds: false    contains F12S.C55.class_digit: false   contains F12S.C55.smooth_rows: false
  contains F12S.C55.c12_55_holds': true    contains F12S.C55.smooth_rows': true
  contains F12S.c12_55f_of_shapes: false   contains sorryAx / Lean.ofReduceBool / Lean.trustCompiler: false
  constants of the cone mentioning the c12_55f type: []
  constants of the cone mentioning the c12_43L0 type: []
  constants of the cone mentioning the c12_55n type: []
cone of F12S.conj12_of_remaining7 (positive control): In55 true, c12_43L0_holds true, c12_55n_holds true,
  C55.c12_55_holds true, ... c12_55f type mentioned by [F12S.C55.In55.c12_55f, ...]
```

The modules of the cone (listed in `Audit8.out`) include `F12S.C55.Assembly` (for `long_run`, which takes only
`In59`), `F12S.C55.Smooth` and `F12S.C55.Table`/`Defs` (definitions and `m6` lemmas), but no constant with `In55` or
the three field types.

**How `c12_55_holds'` closes the level m ≥ 9·10¹²** (read, `F12S/C55/Assembly2.lean`):

- not `Adm m` (5 ∣ m or m ≡ 2 mod 4): `propV_holds` (proved).
- m₆ = 1: `smooth_rows'` (same proof as `C55.smooth_rows` with `N.c12_39`, `I.c12_46`/`c45` passed explicitly):
  3^j → `c12_35` (via `In59`), 2·3^j not admissible, 4·3^j → `c12_38`, 2^i → `c12_37` (`Rows`), 3·2^i → `c12_41`,
  9·2^i → `c12_40` (i ≤ 57) / `c12_39` (i ≥ 58), i, j ≥ 3 → `c12_46` (< 10¹⁶) / `c12_45` (≥ 10¹⁶).
- otherwise `long_run` gives a long digit of the pair; a unit → `c12_62`; a non-unit → `c12_63i` gives its class;
  g = 7 at m = 7·2^i → `c12_55s` (i ≥ 41 by `seven_range`, correct: 7·2^40 < 9·10¹²); else `class_digit'`.
- `class_digit'`, by `eleven_split`: a class of `Six` not in `Exc57` → `c12_57_holds` window contradicts the long
  end. **(4; 2; 16)** is in `Six`; its `Exc57` row is shared with (4; 1; 8): 4P → `shape_4P` (`c12_32`, P > 4·10⁶),
  8P → `shape_8P` (`c12_34`), 2^k and 3·2^k → m₆ = 1, contradicting `h6`. The other rows: (3;1;9) 3P →
  `shape_3P` (`c12_16` with `c12_15E` via `hypH_of_E`), 3·2^k → m₆ = 1; (4;1;16) 4P → `c12_32`; (7;1;49) 7·2^k →
  `hpair`, which `c12_55_holds'` discharges by `c12_55s` before calling. Every shape of `Exc57` (3P, 3·2^k, 4P, 8P,
  2^k, 7·2^k) is covered, each by a field that is in `Remaining8` or by m₆ = 1 (fields of `Remaining8` again).
  g = 9 with `Cond56` → `c12_56_holds` (proved); without `Cond56`: m/9 prime → `shape_9P` (`c12_13`), m/9 2·3-smooth
  → m₆ = 1, contradiction. (9; 3; 27) → `nine_three_empty`.

Statements and proofs of `Assembly2.lean` §1 and of `Remaining8.lean` from `namespace Remaining8` to the end are
byte-identical to the sketch `F12S/sketch/NoC55f.lean` (lines 27–148 and 238–376; `diff` empty).
`c12_55f_of_shapes` and `f62_of_units` are side results outside the cone of the main theorems (above).

## 3. `Remaining9` and the narrowed fields

`fields.py`: R8/R9 differ only at positions 19 and 23 (0-based):

```
R8 c12_46  : ∀ i j, 3 ≤ i → 3 ≤ j → 16000000 < 2 ^ i * 3 ^ j → 2 ^ i * 3 ^ j < 10 ^ 16 → NoTwoRun (2 ^ i * 3 ^ j + 1)
R9 c12_46r : ∀ i j, 3 ≤ i → 3 ≤ j → 16000000 < 2 ^ i * 3 ^ j → 2 ^ i * 3 ^ j < 10 ^ 16 → (i ≤ 10 ∨ 2 ^ i * 3 ^ j < 10 ^ 9) → NoTwoRun (2 ^ i * 3 ^ j + 1)
R8 c12_45  : ∀ i j, 3 ≤ i → 3 ≤ j → 10 ^ 16 ≤ 2 ^ i * 3 ^ j → NoTwoRun (2 ^ i * 3 ^ j + 1)
R9 c12_45r : ∀ i j, 3 ≤ i → i ≤ 10 → 3 ≤ j → 10 ^ 16 ≤ 2 ^ i * 3 ^ j → NoTwoRun (2 ^ i * 3 ^ j + 1)
```

In words: `c12_45r` = "for 3 ≤ i ≤ 10, j ≥ 3 and 2^i·3^j ≥ 10¹⁶, base 2^i·3^j + 1 has no nice two-run number" (C12.45
restricted to i ≤ 10; nothing else changed). `c12_46r` = "for i, j ≥ 3, 16·10⁶ < 2^i·3^j < 10¹⁶, and (i ≤ 10 or
2^i·3^j < 10⁹), no nice two-run number" (C12.46 restricted; nothing else changed). Against the record
(`EXPERIMENTS.md` C12.46: "the 591 bases b − 1 = 2^i·3^j with i, j ≥ 3 and 16,000,000 < b − 1 < 10¹⁶"; C12.45:
"i, j ≥ 3 and b − 1 ≥ 10¹⁶"): the full fields match the record's ranges, the narrowed ones are sub-ranges.

Lean (`Audit8.out`): `Remaining9 fields = Remaining8 fields with c12_45 -> c12_45r, c12_46 -> c12_46r in place: true`;
`R9 unchanged field types Expr-identical to R8's: 23 of 23`; `c12_45r == small of c12_45_holds': true`;
`c12_46r == small of c12_46_holds': true`; conclusions of `c12_45_holds'`, `c12_46_holds'` Expr-identical to the
`Remaining8` fields `c12_45`, `c12_46`. `remaining9_of_remaining8` (each narrowed field by dropping the extra
hypothesis) and `remaining8_of_remaining9` compile (my rebuild) with standard axioms: the new structure is weaker
exactly in those two places.

**The 194** (`smooth_check.py`, run on eventeo, exact integers):

```
C12.46 bases (i,j>=3, 1.6e7 < m < 1e16): 591
  smallest (5, 12, 17006112) largest (4, 31, 9882774340543152)       [= the record's 2⁵·3¹² and 2⁴·3³¹]
  kept by c12_46r (i <= 10 or m < 1e9): 194 ; removed (i >= 11 and m >= 1e9): 397
  of the kept: i <= 10: 148 ; i >= 11 and m < 1e9: 46
c12_45r families: i in 3..10 ( 8 values of i )
```

## 4. The three copies

`diff` of each copy against its original (whole declaration text):

```
long_digit (F12S/Next/Assembly59.lean) vs long_digit_c0:
< theorem long_digit (I : In59) {m n : ℕ} (hm : 16000000 < m) (hT : TwoRunNice (m + 1) n) :
> theorem long_digit_c0 {m n : ℕ} (hm : 16000000 < m) (hT : TwoRunNice (m + 1) n) :
<   obtain ⟨hL, hJ, hK⟩ := I.c12_0 (m + 1) n u v a c (by omega) hu hv hac ha0 ha hc hd hN
>   obtain ⟨hL, hJ, hK⟩ := F12S.Next.c12_0_holds (m + 1) n u v a c (by omega) hu hv hac ha0 ha hc hd hN
smooth_big (F12S/Smooth/Big.lean) vs smooth_big_c0:
< theorem smooth_big (I : In59) (c62 : F62) (c63i : F63i) :
> theorem smooth_big_c0 (c62 : F62) (c63i : F63i) :
<   obtain ⟨x, hxm, hL⟩ := long_digit I hm0 hT
>   obtain ⟨x, hxm, hL⟩ := long_digit_c0 hm0 hT
c12_46_holds' (F12S/Smooth/Big.lean) vs c12_46_of_r:
< theorem c12_46_holds' (I : In59) (c62 : F62) (c63i : F63i)
> theorem c12_46_of_r (c62 : F62) (c63i : F63i)
<     exact smooth_big I c62 c63i i j (by omega) hj h.2
>     exact smooth_big_c0 c62 c63i i j (by omega) hj h.2
```

Lean: for each pair the original's type has first binder `F12S.Next.In59`, the rest is closed, and it is
Expr-identical to the copy's type; `c12_0_holds type == In59 field c12_0: true`. Judgment: the replacement changes
nothing but the source of the one fact `c12_0`; no hypothesis is added or dropped (the copies take exactly `F62`,
`F63i` and, for `c12_46_of_r`, the `small` hypothesis = `c12_46r`). The circularity is real: `c12_46_holds'` takes
`I : In59`, and `In59.c12_46` is the full field (Lean: `conclusion of c12_46_of_r == In59 field c12_46: true`), so
`In59` cannot be built from `Remaining9` before the full `c12_46` is; `smooth_big` and `c12_46_holds'` are frozen by
the blueprint. `Remaining9.in59` then uses `c12_46_full` (= `c12_46_of_r` on projections), and
`remaining8_of_remaining9` feeds that `In59` to the prover's unmodified primed theorems. Not circular in Lean.

## 5. The mathematics of B1 as formalised

- **Class table.** `ElevenT` = (3,1,9), (4,1,8), (4,1,16), (4,2,16), (7,1,49), (8,1,64), (9,1,27), (9,1,54),
  (9,2,27), (9,2,54), (9,3,27) (`F12S/Defs.lean` line 85). `eleven_split` (proved, `Next/Assembly59.lean`) splits
  into `Six` (the first six, `Next/Defs.lean` line 16), `g = 9 ∧ (Q,T) ∈ NineCls` with `NineCls` = (1,27), (1,54),
  (2,27), (2,54), and (9,3,27). `smooth_big` handles: `Six` by `c12_57_holds` with `not_exc57_smooth` (all six
  shapes of `Exc57`: 3P, 3·2^k, 4P, 8P, 2^k, 7·2^k; proof: 9 ∣ m forces P = 3 hence m ≤ 24, or 3 ∣ 2^k); the four
  g = 9 classes one `rcases` branch each (`cls_1_27`, `cls_1_54`, `cls_2_27`, `cls_2_54`), none forgotten (the
  `rcases` is exhaustive or Lean would reject it); (9;3;27) by `nine_three_empty`.
- **u and the sign.** `tau27`: τ = e·9·3; `tau54`: τ = e·9·6, e = ±1. Engines take `e * g * u` with g = 9: `excl_H`
  with u = 3 for (9;1;27); `excl_IV_even_gen` / `excl_IV_odd_gen` with u = 6 (`u % 4 = 2`), `Coprime (2^(i−2)) (6/2)`.
  (9;1;54) handled for both parities of A. Correct.
- **`Int.gcd A 2 = 1`** is used only in the branch (9; 2; 54), through `odd_of_gcd hg` (after `rfl` substitutes
  Q = 2); no other branch uses `hg`.
- **The 14 leaves.** `leaves.py`: all 22 declarations of the sketch `F12S/sketch/SmoothBig.lean` (the 14 `sorry`
  leaves and the 8 proved ones) have token-identical statements in `Smooth/Leaves.lean` + `Smooth/Big.lean`
  (`differences: 0`); the proved part of the sketch is byte-identical in `Big.lean`; helpers added in `Leaves.lean`
  only with prefix `sm_`. All leaves are proved in Lean (no `sorry` in my rebuild).
- **Exact re-check of the size and window leaves** (`smooth_check.out`):

```
size162: lhs 162, rhs at corner i=8: 256, holds True; at i=7: 128, holds False
size1458: lhs 1458, rhs at corner i=11: 2048, holds True; at i=10: 1024, holds False
size450: lhs 450, rhs at corner i=11: 2048, holds True; at i=10: 1024, holds True
winH: worst lhs/(49m) on grid = 0.4724 at i=8, j=3; strict < holds: True
winIVo Q=1: worst lhs/(49m) on grid = 0.1777 at i=11, j=3; strict < holds: True
winIVo Q=2: worst lhs/(49m) on grid = 0.2607 at i=11, j=3; strict < holds: True
winIVe: worst lhs/(49m) on grid = 0.2107 at i=11, j=3; strict < holds: True
```

  (grid 8 or 11 ≤ i < 160, 3 ≤ j < 160, `Fraction`). All seven values equal the design's table; `size1458` is the
  leaf that fixes i ≥ 11, as the design says.

## 6. Soundness scan of everything new

`grep -nwE 'sorry|admit|axiom|native_decide|opaque|implemented_by|extern|unsafe|partial|macro|elab|syntax|notation|
set_option|instance|attribute|macro_rules|initialize|decide|@\['` over `Assembly2.lean`, `Remaining8.lean`,
`Remaining9.lean`, `Smooth/Leaves.lean`, `Smooth/Big.lean`, `CheckSmooth.lean`, `CheckAll.lean`,
`int-tools/CheckInt8.lean`: the only hits are four plain `decide` in `c12_55f_of_shapes` (`Remaining8.lean` lines
241–245, finite tuple facts) and the word "computation" in two doc comments. No `#exit`, `#eval`. Imports: the new
modules import only `F12S.Remaining7`, `F12S.C55.Assembly`, `F12S.Next.C56`, `F12S.C57.Final`,
`F12S.Next.Assembly59` and each other; no older module imports a new one (the only importers of the new modules are
`Remaining8/9.lean`, `Smooth/Big.lean`, `CheckSmooth.lean`, `CheckAll.lean`, `CheckInt8.lean`). The cones contain no
`sorryAx`, `Lean.ofReduceBool`, `Lean.trustCompiler`.

## 7. My rebuild from empty

`build-all.sh` read first. It compiles the 105 modules in MODS; my comparison of MODS against the `.lean` files of
the package: every file is in it except `int-tools/CheckInt8.lean` (a tool, compiled separately by me, exit 0, output
in `CheckInt8.out`), no module twice. A failure cannot pass: the loop stops at the first non-zero exit of
`flock … timeout 900 lean` (flock and timeout pass the exit code), at the first "declaration uses 'sorry'", and the
final check requires 32 of 32 axiom lines exact (a missing or extra axiom changes the count). `build/` is deleted
first; no module name of the package collides with a top-level module of the `leanpath.txt` roots (listed).

Sources: one tar stream from ivory's `F12S/conj12s/` at 16:56 UTC into `~/research/f12s-audit8/` (with
`lakefile.toml`, `lake-manifest.json`, `lean-toolchain`, `leanpath.txt`, `.lake` links copied from
`~/research/f12s-int/`); `sha256sum -c` of my ivory list of the 106 `.lean` files: all OK. Dan's package in
`leanpath.txt` is at `7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c` = the rev pinned in `lakefile.toml`. Run:
`INTDIR=~/research/f12s-audit8 nohup setsid ./build-all.sh > run.log` (PID 24004, recorded; gone at the end).

```
build-all.sh start 2026-12-20T16:56:39Z ... Lean (version 4.36.0 ...)
... 105 lines "=== <module> (...) exit 0", none other
=== F12S.C55.Assembly2 (sha256 870175d78c40cd42) exit 0 17:23:41-17:23:47
=== F12S.Remaining8   (sha256 a1b9c8039f89513c) exit 0 17:23:47-17:24:35
=== F12S.Smooth.Leaves (sha256 0dec0546b9af5c44) exit 0 17:24:35-17:24:41
=== F12S.Smooth.Big   (sha256 6b21ea3034fa8aec) exit 0 17:24:41-17:25:29
=== F12S.Remaining9   (sha256 708ed89750057f0a) exit 0 17:25:29-17:25:35
=== CheckSmooth ... exit 0 ;  === CheckAll ... exit 0 17:27:02-17:27:07
CheckAll: 32 of 32 axiom lines are exactly [propext, Classical.choice, Quot.sound] (expected 32 of 32)
build-all.sh end 2026-12-20T17:27:07Z status 0
```

(`build-all.audit8.log`, sha256 `21e4ca15…`). The logs of the five new library modules are empty (no warning); no log
contains "error". My check file `Audit8.lean` (compiled against that `build/`, exit 0):

```
'F12S.conj12_of_remaining9' depends on axioms: [propext, Classical.choice, Quot.sound]
'F12S.conj12_of_remaining8' depends on axioms: [propext, Classical.choice, Quot.sound]
'F12S.remaining8_of_remaining9' depends on axioms: [propext, Classical.choice, Quot.sound]
'F12S.remaining9_of_remaining8' depends on axioms: [propext, Classical.choice, Quot.sound]
'F12S.remaining8_of_remaining7' depends on axioms: [propext, Classical.choice, Quot.sound]
'F12S.C55.c12_55_holds'' depends on axioms: [propext, Classical.choice, Quot.sound]
'F12S.Smooth.smooth_big' depends on axioms: [propext, Classical.choice, Quot.sound]
'F12S.Smooth.c12_45_holds'' depends on axioms: [propext, Classical.choice, Quot.sound]
'F12S.Smooth.c12_46_holds'' depends on axioms: [propext, Classical.choice, Quot.sound]
'F12S.c12_55f_of_shapes' depends on axioms: [propext, Classical.choice, Quot.sound]
'F12S.f62_of_units' depends on axioms: [propext, Classical.choice, Quot.sound]
'F12S.Smooth.smooth_big_c0' depends on axioms: [propext, Classical.choice, Quot.sound]
'F12S.Smooth.c12_46_of_r' depends on axioms: [propext, Classical.choice, Quot.sound]
'F12S.Smooth.long_digit_c0' depends on axioms: [propext, Classical.choice, Quot.sound]
```

## 8. The README, claim by claim

- Line 3: `conj12_of_remaining9`, 25 hypotheses, "not a Lean proof of conjecture 12", Dan's `Niceness.conj12`, rev
  pinned: correct.
- Line 5: 24 + 1 hypotheses, two narrowed, `c12_55s` a re-proof inside C12.55: correct (25 names checked, §2).
- Line 7: build status as the integrator ran it; my rebuild reproduces it (105/105, 32/32). "audit pending": now done.
- Line 9: "`c12_55f` is NOT proved; it is no longer used" — correct, never called proved. "closes the class (4; 2;
  16) above 9·10¹² by `c12_57_holds` and `c12_56_holds` … and the whole-base rows": (4; 2; 16) is closed by
  `c12_57_holds` and rows only; `c12_56_holds` serves the g = 9 classes (remark R1, not a defect). "`c12_43L0_holds`
  and `c12_55n_holds` stay proved but are no longer used by it": true (cone, §2). `c12_55f_of_shapes`: correct.
  `Remaining7` unchanged: correct (§1).
- Line 11: the two narrowed fields and "194 of its 591 bases": correct (§3). "`smooth_big` … given `c12_62` and
  `c12_63i`": its type also takes `In59`, of which only the proved `c12_0` is used (the copy `smooth_big_c0` shows it)
  (remark R2). "`remaining9_of_remaining8` shows the new fields are only weaker": correct.
- Line 13, row 83: `c12_65a` "checked by two AI referees and read by no person": present (INT7's defect fixed).
- Lines 19–32: the chain table and counts (Remaining8 25, Remaining9 25) correct; row 29 "removed, NOT proved";
  line 32 exception for `Remaining8` correct.
- Lines 34–64: the 25 fields with their doc comments: they match `Remaining9.lean`.
- Lines 66–85: "14 proved statements": 14 rows, each compiled and in `CheckAll`; rows 84–85 say "not yet audited"
  (now audited). Row 85 "(from `c12_45r`, `c12_46r`, `c12_62`, `c12_63i`)": the Lean also passes `Remaining9.in59`
  (remark R2).
- Line 87: `CheckAll` prints the axioms of every `conj12_of_*` and every theorem of the table: checked, all 14 and
  all ten main forms present.
- Lines 91–126: grouping 11 written + 14 others = 25, the 25 names of `Remaining9`: correct. **Line 97: DEFECT**
  (§0). Line 126 (`c12_46r`, "194 of its 591 bases"): correct.
- Lines 128–167: unchanged in substance from INT7; line 165 ("Not yet audited") is now out of date.

## 9. What this audit does not cover

The truth of the 25 hypotheses (recorded results: written proofs, computations, contributions; nothing about them is
checked here beyond their Lean statements against `EXPERIMENTS.md` C12.45, C12.46). The earlier audited files and
their audits (`AUDIT*.md`), including the wall engines `excl_H`, `excl_IV_*_gen` (AUDIT-C43) and the contributed Lean
(AUDIT-INT7): not re-read beyond what B0/B1 call. Dan's statement `Niceness.conj12` was not re-read (only its name,
module and pinned rev). Mathlib, the Lean kernel and toolchain 4.36.0 are trusted; no independent kernel replay
(lean4checker or similar) was run. My numeric script re-checks inequalities that Lean already proves; it adds no
trust. The design's mathematical claims outside B0/B1 (Parts 1, 2.3, 3.3, 4 of DESIGN-ROUND5) were not checked.

## 10. Remarks (not defects)

- R1 (README line 9): `c12_56_holds` is named among what closes the class (4; 2; 16); it closes the g = 9 classes.
- R2 (README lines 11 and 85): `smooth_big`, `c12_45_holds'`, `c12_46_holds'` take `In59` in their types; the README
  lists only `c12_62`, `c12_63i` (and `c12_45r`, `c12_46r`). Harmless: only `c12_0` (proved) is used.
- R3: `Remaining9.lean` declares the copies in namespace `F12S.Smooth`, i.e. a file outside `F12S/Smooth/` adds names
  to that namespace. No clash; a reader looking for `F12S.Smooth.smooth_big_c0` must look in `Remaining9.lean`.
- R4: older per-file logs carry linter warnings (unused variables, deprecated `push_neg`), as before this round.
- R5: the published copy's Markdown has `eventeo`/`C12/` where the working copy has `claude@eventeo`/`DAN12/C12/`
  (three files): the publisher's rewriting, unrelated to this round.

## 11. My own conduct

Nothing written under `/tmp` or `/dev/shm` on ivory; on ivory only reading, writing and three short Python text
scripts at `nice -n 19`, load 0.02–0.11. No `lake`, `lean`, `cargo`, `npm` on ivory. On eventeo: one detached build
(PID 24004, finished), three compiles of my check file and one of `CheckInt8.lean`, each under the lock; no
`lake update`/`cache get`; no `pkill`/`pgrep -f`; `~/research/keep-up.*` untouched. Two of my first compiles of
`Audit8.lean` failed on my own syntax (`to` as a name, a numeral typed as `MessageData`); fixed in my file. Nothing of
mine is running (checked 17:29:51 UTC). Nothing pushed.

Last written 2026-12-20T17:32:12Z (`date -u` read in the same call as this write).
