# F12S `conj12s`: audit of round INT10 (`c12_38`, `c12_46r`, `c12_45r` derived from six fields; `c12_65b` narrowed to `c12_65o`; `Remaining11`)

Written 2026-12-21, 06:45–07:14 UTC (times from `date -u`), by an independent auditor working alone. I wrote none of
the audited files. In `F12S/conj12s/` I edited nothing except this report. My evidence is in `F12S/audit10-work/`
(check file `Audit10.lean` and its output `Audit10.out`, my build log `build-all.audit10.log`, the text script
`fields.py` and its output `fields.out`, `autoimplicit.out`, the sha256 list `ivory-src.sha256` and file list
`ship.list` of what I sent to eventeo, the file lists `all-lean.txt`, `pub-lean.txt`, `mods.txt`, `new-files.txt`);
the rebuild and the regeneration are in `eventeo:~/research/f12s-audit10/` (`regen/` for the two generators).

## 0. Verdict

**NO DEFECT FOUND** — in the Lean, in the copies, in the two generated files, in the build script and wrapper, in
the record-level dependency of the six fields, or in `README.md`. Remarks (§10) are not defects.

- `F12S.conj12_of_remaining11 : F12S.Remaining11 → Niceness.conj12` (Dan's `Niceness.conj12`, module
  `NicenessConjectures.Statements`, rev `7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c` = the rev pinned in `lakefile.toml`)
  depends on exactly `[propext, Classical.choice, Quot.sound]`, in my rebuild from an empty `build/` (140 of 140 files
  exit 0, `CheckAll` 54 of 54 axiom lines standard) and in my own check file.
- `Remaining11` = `Remaining10` minus `c12_38`, `c12_46r`, `c12_45r`, with `c12_65b` replaced in place by
  `c12_65o : Lumen.UnitPairs.Ordinary`: 20 fields, the other 19 Expr-identical; `Ordinary` unfolded is Expr-identical to
  the type of `c12_65b` with exactly its 2nd and 4th disjuncts (the two enlarged ranges) removed.
- The four theorems' hypotheses and conclusions are Expr-identical to the `Remaining10` fields;
  `remaining10_of_remaining11` feeds each derivation exactly the five projections and `c12_65b_of_ordinary R.c12_65o`
  (0 non-conforming arguments).
- The two generated files regenerate byte for byte from our generators; a missing base or digit cannot pass (§2).
- **Circularity, Lean: none.** No derivation cone contains a consumer of the `c12_38`, `c12_46r`, `c12_45r`, `c12_45`,
  `c12_46` types, nor `Remaining*`, `Inputs`, `Rows`, `In59`, nor `smooth_big`; `smooth_big`'s cone contains none of the
  new modules. **Circularity, record: none found for any of the six fields** (§5 b); the ordinary part of C12.65 (b)
  stands without the enlarged ranges.

## 1. Copies and older files

**The eighteen copies**, `cmp` of each against the read-only working copy (`~/projects/niceness-conjectures`, HEAD
`d6fdf73`, 2026-12-21 05:12:28 +0000, `git status --short` empty):

```
same CubeRoots Gaps MixedCheck MixedClasses MixedRow OddGap Rotation SixPairs Sweep UpperRow   (contrib/lumen/mixed-list/, 138)
same BoundaryGaps Boundary FourThree ShortStep                                               (four-three/, 140)
same FourPairs Placement Rectangle Shifts                                                     (unit-pairs/, 142)
```

These are all the `.lean` files of the three directories; their `.py`, `NOTES.md`, `reproduce.sh` were not copied.
**Hash file:** `int-tools/SHA256SUMS.before10` is byte-identical to the published `Lumen/SHA256SUMS`; `diff` of it
against the present `Lumen/SHA256SUMS` shows only 18 added lines (the 18 files above); `sha256sum -c`: 59 OK.
`Lumen/` holds 59 `.lean` files and `SHA256SUMS`, nothing else.

**Present package against the published copy** (`~/projects/niceness-conjectures/F12S/conj12s/`, last commit `fb97d63`;
every tracked `.lean` file, 120):

```
DIFFERS CheckAll.lean                     (no file GONE; every other published .lean file byte-identical)
NEW F12S/C38C45C46.lean  F12S/Remaining11.lean  Generated/MixedLedger.lean  Generated/OddCert.lean  + the 18 copies
present .lean files 142, published 120
```

`diff` of `CheckAll.lean`: `import F12S.Remaining11`; the doc comment ("eleven" → "twelve forms", maps to
`Remaining11`, "(41)" → "(54)"); `#check @F12S.conj12_of_remaining11`; 13 `#print axioms` lines
(`conj12_of_remaining11`, `Lumen.Mixed.c12_46r`, `c12_45r`, `Lumen.FourThree.c12_38`, `no_long`,
`Lumen.UnitPairs.wide`, `c12_65b`, the four theorems, the two maps). Only additions. `DEPS-SHA256SUMS` unchanged.
`build-all.sh` against `int-tools/build-all.sh.prev10` (= the published one): MODS 118 → 140 and LUMEN 41 → 59, old
lists kept in order, only the 22 / 18 new names added; new `GENERATED` list and its `case`; the compile line wrapped in
`python3 -I int-tools/wrap.py`; the summary line shows the wrapper's last log line; 41 → 54. Nothing else.

## 2. The two generated files

**(a) Regeneration** (eventeo `~/research/f12s-audit10/regen/`, the two generators sent from ivory's `Generated/`,
`nice -n 15`): `python3 -I gen_cert.py > OddCert.lean` 06:47:35 UTC (exit 0, under a second);
`python3 -I myledger.py MixedLedger.lean` 06:47:35–06:50:15 UTC (exit 0; "bases 591 required 194 digits 14400 digits
required 4872"). Both `cmp`-identical to `Generated/OddCert.lean` (sha256 `12f9248f…`) and `Generated/MixedLedger.lean`
(`661fff7e…`); `Generated/SHA256SUMS -c`: 4 OK; the generators are byte-identical to `contrib-checks/pr140/A/gen_cert.py`
and `pr138/A/myledger.py`. `myledger.py` uses `random.Random` seeded from (m, x, l), so it is deterministic.

**(b) What they search, what Lean asserts, and whether a missing case can pass.**

- `myledger.py` searches, for each m = 2^i·3^j in range, each d ∈ `offsets i` and r = 0…6 with 0 < x = (m/6)r + d < m,
  a cube–cube repeat `label(l·k) = label(l·q)` at both ends (l = ±1): small gaps first, then gaps m/H for 2·3-smooth
  divisors H in a residue class, and asserts the `hit` window conditions; it raises if any digit has no certificate.
  It emits per base `theorem g{i}_{j} : Good i j := by refine give (fun d => if d = … then [7 certificates] else …
  else []) ?_; decide +kernel`, then per i `theorem r{i} … : Good i j` by `span` + `interval_cases j`, and
  `theorem Lumen.Mixed.finite : ∀ i j, 3 ≤ i → 3 ≤ j → 16000000 < 2^i*3^j → 2^i*3^j < 10^16 → Good i j` by
  `interval_cases i` (i ≤ 48). The file declares nothing else (my scan of its declaration lines: 591 `g`, 46 `r`,
  `finite`; two `set_option`s, one `namespace`, no `def`).
  `Good` is the CONTRIBUTED definition (`Lumen/MixedCheck.lean` l. 12–16): `∀ d ∈ offsets i, ∀ r ∈ List.range 7,
  0 < x → x < m → ∃ t, Lumen.Seven.hit m x t` with x = m/6·r + d (as printed by `#print` in `Audit10.out`). `give`
  needs, for every d ∈ `offsets i`, `check` of the list: a d that the `if` chain misses gets `[]`, and a missing
  r gets `getD … (0,0,0,0)`, which fails `hit` for an in-range digit, so `decide +kernel` fails. A missing base fails
  `interval_cases` in `r{i}` or `finite`. The consumer is the contributed `Lumen.Mixed.no_long` (`Lumen/MixedRow.lean`
  l. 61–72), which applies `finite i j … d hd r hr` to the (d, r) that `affine` produces for ANY long digit x of any
  base in range, then `Seven.short`. So coverage of every base and every digit is forced by Lean, and the generator
  carries no logical weight. A wrong certificate cannot pass either: `hit` is decided by the kernel (`finite` depends on
  `[propext, Quot.sound]`).
- `gen_cert.py` finds, at t = 10⁷ and 21 test values of t, linear witnesses k = l(αt + β), a = γt + δ for the six
  digits r ∈ {1, 3, 5}, d = ±3 of m = 972 + 1944t, fits the labels and turn counts by exact polynomial interpolation,
  checks the two `digit_cert` inequalities as polynomials in u = t − 9000 with non-negative coefficients, and emits
  `theorem r1n … r5p (t : ℤ) (ht : 9000 ≤ t) : ∃ w, Seven.hit (972 + 1944*t) (x₀ + x₁*t) w` (r1n: x = 159 + 324t), each
  PROVED in Lean by `digit_cert` with `ring_nf; positivity` (no `decide` in the file). The statements are universal in
  t, so a fit that holds only at the sample points cannot compile. The consumer is the contributed
  `Lumen.FourThree.cover` (`Lumen/FourThree.lean` l. 9–47): for m = 4·3^j, j ≥ 14, it covers d ∈ `offsets 2` =
  {2, −2, 3, −3} and r = 0…6: d = ±2, and d = ±3 with r even, by the contributed `repeats`; the remaining six cases (r
  odd, d = ±3) by `convert r{r}{n|p} t ht' using 2; push_cast; ring_nf` with t ≥ 9841 > 9000. A wrong statement in the
  generated file would leave `convert` goals that `ring_nf` cannot close. No case can be missing.

**(c) The ledger's bases against the field.** My own count (Python text scan, `nice -n 19`): every m = 2^i·3^j with
i, j ≥ 3 and 16,000,000 < m < 10¹⁶: **591** (i = 3…48); the set of `g{i}_{j}` headers equals it exactly (591, each
header `Good i j` matching its name); 591 `decide +kernel`; 46 `r` theorems. Those with i ≤ 10 or m < 10⁹: **194**
(148 with i ≤ 10, 46 more with i > 10 and m < 10⁹). The ledger covers all 591 (it proves `finite`, used for all of
C12.46's bases by `Lumen.Mixed.c12_46`), more than the 194 of the field `c12_46r`.

**(d) `OddCert` against `FourThree.lean`.** `FourThree.lean` imports `OddCert` and uses exactly `r1n r1p r3n r3p r5n r5p`
(l. 35–47), each as `rX t ht'` with `ht' : 9000 ≤ t`; `#check @Lumen.FourThree.r1n` in my check file:
`∀ (t : ℤ), 9000 ≤ t → ∃ w, Lumen.Seven.hit (972 + 1944 * t) (159 + 324 * t) w`. The six statements are, for
r = 1, 3, 5 and d = −3 (n), +3 (p), x = (162 + 324t)r + d: 159 + 324t, 165 + 324t, 483 + 972t, 489 + 972t, 807 + 1620t,
813 + 1620t (read in the file), which is what the `rw [show (972 + 1944*t)/6 = 162 + 324*t …]` in `cover` produces.
All compile in my build; `Lumen.FourThree.r1n` axioms standard.

## 3. `Remaining11`

**Text** (`fields.py`, comments stripped, whitespace normalised; `fields.out`): `counts R10 23 R11 20`; `R11 == R10 minus
c12_38, c12_46r, c12_45r, with c12_65b -> c12_65o : Lumen.UnitPairs.Ordinary in place: True`; names `c12_1 c12_9 c12_44
c12_15E c12_16 c12_32 c12_34 c12_13 c12_64 c12_65o c12_67 c12_68 c12_69 c12_41 c12_35 c12_40 c12_62 c12_63i c12_39
c12_55s`. `Ordinary` (`Lumen/Shifts.lean` l. 61–65) against the text of the field `c12_65b`: "c12_65b with the two
enlarged disjuncts deleted == Ordinary (spaces ignored): True".

**Lean** (`Audit10.out`):

```
type of conj12_of_remaining11 == (Remaining11 → Niceness.conj12): true      module of Niceness.conj12: NicenessConjectures.Statements
fields: Remaining10 23, Remaining11 20
Remaining11 fields = Remaining10 fields minus c12_38, c12_46r, c12_45r, c12_65b → c12_65o in place: true
R11 field types (other than c12_65o) Expr-identical to R10's: 19 of 19
type of field c12_65o == const Lumen.UnitPairs.Ordinary: true
Ordinary (value) == c12_65b with disjuncts 2 and 4 of its 4-way Or removed: true
c12_65b's disjuncts:  kept 1: Int.natAbs Z = 1 ∧ HZ m x Z ≤ 100      removed 2: Int.natAbs Z = 1 ∧ HZ m x Z ≤ 231 ∧ ↑m ∣ ↑x ^ 3 - Z ^ 3
                      kept 3: Int.natAbs Z = 2 ∧ HZ m x Z ≤ 64       removed 4: Int.natAbs Z = 2 ∧ HZ m x Z ≤ 159 ∧ ↑m ∣ ↑x ^ 3 - Z ^ 3
remaining10_of_remaining11 body head: F12S.Remaining10.mk, 23 args
  [c12_1 := R.c12_1, …, c12_64 := R.c12_64, c12_65b := c12_65b_of_ordinary R.c12_65o, …,
   c12_38 := F12S.c12_38_of_six [c12_64, c12_65b_of_ordinary R.c12_65o, c12_67, c12_68, c12_69, c12_63i],
   c12_46r := F12S.c12_46r_of_six [same], …, c12_45r := F12S.c12_45r_of_six [same], c12_55s := R.c12_55s]
non-conforming arguments: 0
value of conj12_of_remaining11: fun R => F12S.conj12_of_remaining10 (F12S.remaining10_of_remaining11 R)
```

(de Bruijn indices shown as names here.) So `Ordinary` is the field with the two enlarged disjuncts removed and
nothing else changed. `remaining11_of_remaining10` (19 projections and `c12_65o := fun … ha => R.c12_65b … (ha.elim
Or.inl (fun h => Or.inr (Or.inr (Or.inl h))))`) compiles with standard axioms: `c12_65o` follows from `c12_65b`, nothing
is strengthened. Both maps and `conj12_of_remaining11` are in `CheckAll` and in my check file.

## 4. The four theorems against the fields

**Expr level** (`Audit10.out`):

```
F12S.c12_38_of_six:  six binder domains closed and Expr-identical to Remaining10 fields [c12_64, c12_65b, c12_67, c12_68, c12_69, c12_63i]: true
F12S.c12_38_of_six:  conclusion closed: true; == the Remaining10 field type: true          (same two lines for c12_46r_of_six, c12_45r_of_six)
F12S.c12_65b_of_ordinary: binder == Ordinary: true; conclusion closed true, == Remaining10.c12_65b type: true
Lumen.UnitPairs.c12_65b : Ordinary → (c12_65b type): true
Lumen.Dyadic.Given fields: [c12_64, c12_65b, c12_67, c12_68, c12_69, c12_63i];  Given field types Expr-identical to Remaining10's: 6 of 6
Lumen.FourThree.c12_38 / Lumen.Mixed.c12_46r / Lumen.Mixed.c12_45r / Lumen.Mixed.c12_46 : Given → (field type): true
```

(`Lumen.Mixed.c12_46` against the old full field `c12_46` of `Remaining8`.) The same by text (`fields.out`). Values:
each `_of_six` is the contributed theorem applied to `{ c12_64 := c12_64, … }`; `Lumen.Mixed.c12_46r` is
`fun I i j hi hj hl hu _ => Lumen.Mixed.c12_46 I i j hi hj hl hu`.

**Against the record, in words.**

- `c12_38 : ∀ j, 14 ≤ j → NoTwoRun (4 * 3 ^ j + 1)`: base 4·3^j + 1 has no nice two-run number for j ≥ 14. C12.38
  (EXPERIMENTS l. 1784–): "for every j ≥ 14 and b = 4·3^j + 1 there is no nice two-run number" — exactly the field.
  Derived in passing: `Lumen.FourThree.no_long` (no end ≥ ⌈m/10⌉ in these bases). Not given: the record's computed
  end values at j = 14…18 (e.g. max J + max K = 2,629,687 at j = 14) and the local table of the written part.
- `c12_46r`: no nice two-run number at m = 2^i·3^j, i, j ≥ 3, 1.6·10⁷ < m < 10¹⁶, (i ≤ 10 or m < 10⁹). C12.46 (l. 1436–):
  at all 591 bases "every digit has both ends < E = ⌈.0888·m⌉; so there is no nice two-run number". The derivation
  goes through `Lumen.Mixed.c12_46` (all 591 bases) and `no_long` (no end ≥ ⌈m/10⌉ at all 591); **not given: the bar
  .0888·m** (only ⌈m/10⌉, the bar of `F12S.Long`).
- `c12_45r`: no nice two-run number at m = 2^i·3^j with 3 ≤ i ≤ 10, j ≥ 3, m ≥ 10¹⁶. C12.45 (l. 1463–): for all i, j ≥ 3,
  m ≥ 10¹⁶, a digit with an end ≥ ⌈.0888m⌉ is x = 3y with y a unit and y³ ≡ ±1 (mod m/6), and no nice two-run number.
  Derived (`Lumen.Mixed.upper`): for 3 ≤ i ≤ 10 no end ≥ ⌈m/10⌉. **Not given: the digit-level classification at
  .0888m**, and nothing for i ≥ 11 (that part is `smooth_big`, from `c12_62`, `c12_63i`).
- `c12_65b` (rebuilt): C12.65 (b) (l. 906–): for m ≥ 1.6·10⁷, a unit x, Z ∈ {±1, ±2}, h = m/gcd(m, x − Z): both ends
  short if |Z| = 1 and h ≤ 100; |Z| = 1, h ≤ 231 and x³ ≡ Z³; |Z| = 2 and h ≤ 64; or |Z| = 2, h ≤ 159 and x³ ≡ Z³ — the
  field, four disjuncts, "short" = not `Long`. Now the hypothesis is only the first and third disjuncts (`c12_65o`); the
  second and fourth are `Lumen.UnitPairs.wide` (for H ≥ 65; below that the ordinary case applies), proved in Lean.

None of the four goes beyond the field; the README does not claim the bars or the classification (§8).

## 5. Circularity

### (a) In Lean

`Audit10.lean`, functions `cone` and `hasHypOf` as in AUDIT-INT9 §4. Types watched: `c12_38`, `c12_46r`, `c12_45r`,
`c12_65b` (from `Remaining10`), the old `c12_45`, `c12_46` (from `Remaining8`). Watched constants include
`Remaining8/9/10` and their projections for these fields, `Remaining3`, `Inputs`, `Next.Rows`, `Next.In59`, `Next.In63`,
`smooth_big`, `smooth_big_c0`, `Lumen.Mixed.finite`, `sorryAx`, `Lean.ofReduceBool`, `Lean.trustCompiler`.

```
cone of Lumen.UnitPairs.wide / Lumen.UnitPairs.c12_65b / F12S.c12_65b_of_ordinary (931/936/937 constants):
  no watched constant except wide; no taker of any of the six types; modules: FourPairs Placement Rectangle Shifts + older
cone of Lumen.FourThree.c12_38 (2176), F12S.c12_38_of_six (2177): present Given, r1n, c12_0_holds, endpoints;
  takers of c12_38/46r/45r/45/46 types: []; taker of the c12_65b type: only Given.mk (and c12_38_of_six itself);
  structures with such a field: [Lumen.Dyadic.Given]
cone of Lumen.Mixed.c12_46r (3225), F12S.c12_46r_of_six (3226): present finite, c12_46, no_long, Given, c12_0_holds,
  endpoints; takers: [] for the five row types; Given.mk for c12_65b; structures: [Given]
cone of Lumen.Mixed.c12_45r (2095), F12S.c12_45r_of_six (2096): present upper, Given, c12_0_holds, endpoints —
  Lumen.Mixed.finite NOT present, module MixedLedger NOT in the cone; takers: as above
cone of F12S.Smooth.smooth_big (1356): present In59 (In59.mk takes the c12_38 and c12_46 types, as known since INT8);
  none of the 22 new modules, no Lumen.Mixed/FourThree/UnitPairs constant
cone of F12S.Smooth.smooth_big_c0 (1531): no taker of any watched type; none of the new modules
sorryAx, Lean.ofReduceBool, Lean.trustCompiler: in no cone
```

So the derivations take none of the three fields, nor the old `c12_45`, `c12_46`, nor any structure containing them
(only `Given`, whose fields are the six); they do not use `smooth_big`, and `smooth_big` does not use them: no circle.

Main theorem and positive control:

```
cone of F12S.conj12_of_remaining11: 5323 constants, 3714 outside the libraries
cone of F12S.conj12_of_remaining10: 3601 constants, 2027 outside the libraries   (positive control)
takers of the c12_38 type (both cones, identical): Remaining2.mk, Remaining3.mk, Remaining8.mk, Remaining9.mk,
  Remaining10.mk, Next.In59.mk      c12_46r: Smooth.c12_46_holds', Smooth.c12_46_of_r, Remaining9.mk, Remaining10.mk
c12_45r: Smooth.c12_45_holds', Remaining9.mk, Remaining10.mk    c12_45: Remaining8.mk    c12_46: Remaining2.mk,
  Remaining3.mk, Remaining8.mk, Next.In59.mk                     (each: only in R11 cone [], only in R10 cone [])
c12_65b: takers only in the R11 cone: [c12_38_of_six, c12_46r_of_six, c12_45r_of_six]; only in R10: []
mentioners only in the R11 cone: the producers c12_38_of_six, Lumen.FourThree.c12_38, c12_46r_of_six,
  Lumen.Mixed.c12_46r, Lumen.Mixed.c12_46, c12_45r_of_six, Lumen.Mixed.c12_45r, c12_65b_of_ordinary, Lumen.UnitPairs.c12_65b
```

The detector finds the consumers of the old chain (it works); the new cone's consumers are exactly those of the control
(fed by `remaining10_of_remaining11`), plus the three derivations as takers of the `c12_65b` type (which they receive
from `c12_65b_of_ordinary R.c12_65o`). No field of `Remaining11` has any of these types (§3), so the only source of a
proof of `c12_38`, `c12_46r`, `c12_45r` in `conj12_of_remaining11` is the derivation. `smooth_big` and
`smooth_big_c0` are in the main cone (still used, as the README says).

### (b) In the record

For each of the six fields I read (or re-read, against AUDIT-INT9 §4 b) the statement and hypotheses of the recorded
proof and searched every proof text (`~/projects/niceness-conjectures/contrib/lumen/{unit-list, unit-residuals,
phase-box, nonunit-box, box-descent, progression-grid, spaced-lifts, two-lifts}/*.md`, plus `unit-arcs/NOTES.md`) for
`C12.38`, `C12.45`, `C12.46`, `C12.36`, `C12.53`, `C12.55`, `C12.59`, `C12.71`, `C12.72`, `#50`, `#52`, `#58`, `#60`,
`#62`, `4·3`, `3^j`, `2^i·3`, `smooth`, `mixed-bridge`, `smooth-bridge`, `smooth-interior`, `heavy`, "power(s) of",
`3-adic`, `v₃`, factorisation phrases. The only hits that name results resting on C12.45/C12.46 are in
`spaced-lifts` (C12.63), and only in its part (ii).

- **`c12_64` (C12.64, `unit-list/PROOF.md`):** l. 5–17 "Let m=b−1 ≥ M=16,000,000, 1≤x<m, gcd(x,m)=1 … No assumption on
  the factors of m." No citation of C12.38/45/46 or of a synthesis. **Establishes it at 4·3^j and 2^i·3^j by itself.**
- **`c12_65b` / `c12_65o` (C12.65 (b), `unit-residuals/PROOF.md`):** statement l. 12–16; §2 l. 141–142 "For m≥10⁹ use
  C12.62" (any factorisation); l. 149–151 h = 1 by XII15 Lemma T, 2 ≤ h ≤ 9 by C12.60; rows with h | u by §1 (small
  squares, l. 176–183); every other row by the certificate (§3, l. 268–275: "row loops use 1≤h≤231 … (6) when
  required"), uniform in m. No moduli set aside, no citation of C12.38/45/46. **By itself.** **The ordinary part
  stands without the enlarged ranges:** "We will impose (6) only above the ordinary bound" (l. 156–157); the ordinary
  rows (h ≤ 100 at |Z| = 1, h ≤ 64 at |Z| = 2, no cube condition) are rows of the same certificate run, closed by the
  same tests; nothing in §§1–3 derives an ordinary row from an enlarged one. The enlarged ranges enter only in §4
  (assembly with C12.64, l. 325–334: for t₀ ≤ 20 "the rational-shift case applies with (6)"), which is not part of the
  field. (The record's trust for the ordinary rows is the same certificate run by the contributor and by referee A of
  pull request 94; the record does not count the ordinary rows separately.)
- **`c12_67` (C12.67, `phase-box/PROOF.md`):** l. 6 "m=b−1≥M=16,000,000, 5∤m, m≢2 mod 4"; uses C12.66
  (`nonunit-box/PROOF.md` l. 6, same hypotheses), SL (6), (7) of C12.63 §§ before §8, TL, XII15. 4·3^j and 2^i·3^j
  (i ≥ 3) satisfy both conditions. **By itself.**
- **`c12_68` (C12.68, `box-descent/PROOF.md`):** l. 6 same hypotheses; uses C12.66 and SL (6), (7). **By itself.**
- **`c12_69` (C12.69, `progression-grid/PROOF.md`):** l. 6 "M≤m=b−1<10⁹, 5∤m, m≢2 mod 4"; cites SL, NB, XII15; l. 280
  "power of 2, giving h=4" concerns the local h. **By itself.**
- **`c12_63i` (C12.63 (i), `spaced-lifts/PROOF.md`):** "Non-unit statement" l. 9–19: m ≥ M, 5 ∤ m, m ≢ 2 mod 4, no
  other condition; §§1–7 use XII15 and `divisor-ranks` §1. **C12.55 and C12.59 are cited only in §8 "Conditional
  conclusion" (l. 547–553)**, which is part (ii); C12.55's synthesis does rest on C12.45–46
  (`divisor-ranks/PROOF.md` l. 311 "by C12.35–41 and C12.45–46", l. 314–315 "With i,j ≥ 3 use C12.46 up to but
  excluding 10¹⁶, then C12.45 from 10¹⁶"). Part (i) does not use §8. **By itself, for the field as stated.**

Cited texts: XII15 (`PUSH24/XII15/PROOF.md`) names 4·3^e and 2^i·3^j only in §11 (test moduli, l. 694) and §13.4–13.5
(outlook, l. 844–885), not in the lemmas §§1–9 that the six cite; `unit-arcs/NOTES.md` l. 26 mentions "the gap in
C12.59" as a range, not as an input. Referee B of 138 left this question open (`CHECK-B.md` l. 174); the answer above
is: no field's recorded proof sets the moduli 4·3^j or 2^i·3^j aside or obtains them through C12.38, C12.45, C12.46.

## 6. Soundness scan of everything new

`grep -nwE` over the 18 copies, the two generated files, `C38C45C46.lean`, `Remaining11.lean`, `CheckAll.lean` for
`sorry admit axiom native_decide opaque implemented_by extern unsafe partial macro elab syntax notation set_option
instance attribute macro_rules initialize #exit #eval private noncomputable abbrev local scoped export infix infixl
infixr prefix postfix`, and separately `skipKernel ofReduce reduceBool trustCompiler debug. run_cmd run_tac
import Lean termination_by decreasing_by @[`:

- `set_option`: `Generated/MixedLedger.lean` l. 4–5 `maxHeartbeats 4000000`, `maxRecDepth 8192`;
  `Generated/OddCert.lean` l. 7 `maxHeartbeats 4000000`. File-scoped, not exported; resource limits only, no effect on
  what the kernel accepts. No other option.
- `abbrev`: `Lumen.Mixed.check` (`MixedCheck.lean` l. 18), `Lumen.Mixed.room` (`Sweep.lean` l. 11). `def`s:
  `offsets candidate Good` (MixedCheck), `Gap` (SixPairs; also `Lumen.FourThree.Gap` in ShortStep), `jump moveBy`
  (Rotation; also `Lumen.FourThree.moveBy` in ShortStep), `delta4 target Choice` (Sweep), `drift` (Rectangle), `Range`
  (Placement), `Ordinary` (Shifts), `structure Remaining11`. All inside `namespace Lumen.Mixed`, `Lumen.FourThree`,
  `Lumen.UnitPairs` or `F12S`; the duplicate short names live in different namespaces. No shadowing of a name used by
  the fields: the Expr-identities of §§3–4 confirm it.
- No `sorry`, `axiom`, `native_decide`, `opaque`, `extern`, `unsafe`, `partial`, `macro`, `elab`, `syntax`, `notation`,
  `instance`, `attribute`, `@[`. The copies carry `#print axioms` lines and a first-line comment naming the
  contributor's model (byte-identical copies, as required).
- `decide +kernel`: only in `Generated/MixedLedger.lean` (591, one per base). Axioms stay standard:
  `Lumen.Mixed.finite` `[propext, Quot.sound]`, and every target of §7. (Plain `decide` on small facts in several files.)
- Imports: only new files and `CheckAll.lean` import a new module (`grep` of every `.lean` of the package). **No older
  module imports a new one.** `Sweep` is imported by nothing (compiled, unused).
- `autoImplicit`: the build calls bare `lean`, so the lakefile's `autoImplicit = false` is not applied (as before). All
  new files except the ledger compile with `-D autoImplicit=false -D relaxedAutoImplicit=false` (exit 0 each,
  `autoimplicit.out`, 07:08:36–07:11:09 UTC); the ledger's signatures bind every variable explicitly (`(i j : ℕ)`,
  `(j : ℕ)`, closed `Good i j`).

## 7. My rebuild from empty

**`build-all.sh` and `int-tools/wrap.py`, read first.** The wrapper (`subprocess.run(sys.argv[1:])` with inherited
stdout/stderr, then one line `=== wall …, peak RSS … , exit N`, then `sys.exit(returncode)`) passes the compiler's
output through unchanged into the per-file log and its exit code unchanged (a signal gives a negative code, i.e. a
non-zero exit status), so the loop still stops at the first non-zero exit of `flock … wrap.py timeout 900 lean`, at
the first "declaration uses 'sorry'", and at a missing source; the final check still needs exactly 54 of 54 standard
axiom lines (a missing, extra or non-standard line changes a count; the wrapper's line contains no "axioms"). Peak RSS
is `RUSAGE_CHILDREN` of the wrapper, i.e. the largest descendant (lean). MODS has 140 names, no duplicate; mapped to
sources, they are exactly the 142 `.lean` files of the package minus `int-tools/CheckInt8.lean`,
`int-tools/CheckInt9.lean` (tools); `Generated/` is included; every `Lumen/*.lean` is in LUMEN.

Sources: one tar stream from ivory (`ship.list`: the 142 `.lean` files, `build-all.sh`, `int-tools/wrap.py`,
`int-tools/toposort.py`) into `~/research/f12s-audit10/`, with `lakefile.toml`, `lake-manifest.json`,
`lean-toolchain`, `leanpath.txt` copied from `~/research/f12s-int/`; `sha256sum -c` of my ivory list on eventeo: all
OK. Dan's package in `leanpath.txt` at `7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c`. Memory before the run (`free -g`,
06:45 UTC): 15 GiB total, 14 available, no swap; load 0.11. Run: `INTDIR=$HOME/research/f12s-audit10 nohup setsid
./build-all.sh` (PID 30454, recorded in `build.pid`; gone at the end; no other job held the lock).

```
build-all.sh start 2026-12-21T06:45:50Z … Lean (version 4.36.0, … commit 611c117b…, Release)
… 140 lines "=== <module> (…) exit 0", none other
=== MixedLedger (Generated/MixedLedger.lean, sha256 661fff7edc20c6c5) exit 0 06:59:37-07:01:50 [wall 133.3 s, peak RSS 9.41 GiB (9867364 KiB), exit 0]
=== OddCert (Generated/OddCert.lean, sha256 12f9248f2a95d86a) exit 0 07:02:22-07:03:04 [wall 42.0 s, peak RSS 6.76 GiB (7083624 KiB), exit 0]
=== F12S.C38C45C46 (… sha256 69328a1f8ebfaf39) exit 0 07:03:31-07:03:37   === F12S.Remaining11 (… sha256 0a16a7e23bfc0c8c) exit 0 07:03:37-07:03:42
=== CheckAll (CheckAll.lean, sha256 ef0fcfe47cd6b4e9) exit 0 07:04:41-07:04:45
files compiled: 140 of 140
CheckAll: 54 of 54 axiom lines are exactly [propext, Classical.choice, Quot.sound] (expected 54 of 54)
build-all.sh end 2026-12-21T07:04:45Z status 0
```

(`build-all.audit10.log`, sha256 `a563e62a…`.) The 140 module lines (name, source sha256, exit) are identical to the
integrator's `build-all.log`. Every other new file took 4.6–6.9 s at about 6.4–6.5 GiB (the Mathlib import). The logs of
the 22 new modules and `CheckAll` contain no warning, error or sorry; their `#print axioms` lines are all standard or
subsets (`Lumen.Mixed.finite` `[propext, Quot.sound]`). My check file `Audit10.lean` (against that `build/`, exit 0,
07:05:25–07:08:02 UTC):

```
'F12S.conj12_of_remaining11' depends on axioms: [propext, Classical.choice, Quot.sound]
'F12S.remaining10_of_remaining11' / 'F12S.remaining11_of_remaining10': [propext, Classical.choice, Quot.sound]
'F12S.c12_65b_of_ordinary' / 'F12S.c12_38_of_six' / 'F12S.c12_46r_of_six' / 'F12S.c12_45r_of_six': [propext, Classical.choice, Quot.sound]
'Lumen.Mixed.c12_46r' / 'Lumen.Mixed.c12_45r' / 'Lumen.FourThree.c12_38' / 'Lumen.FourThree.r1n': [propext, Classical.choice, Quot.sound]
'Lumen.UnitPairs.c12_65b' / 'Lumen.UnitPairs.wide': [propext, Classical.choice, Quot.sound]
'Lumen.Mixed.finite': [propext, Quot.sound]
'F12S.conj12_of_remaining10': [propext, Classical.choice, Quot.sound]
```

(each printed on its own line in `Audit10.out`.)

## 8. The README, claim by claim (`README.md`, 186 lines)

- l. 3: `conj12_of_remaining11`, Dan's `Niceness.conj12` (package `NicenessConjectures`, rev pinned), "the 20
  hypotheses", "not a Lean proof of conjecture 12: the 20 hypotheses are recorded results that Lean does not prove":
  correct.
- l. 5: 19 of 20 one recorded result each, `c12_65o` narrowed to part of one, `c12_55s` a re-proof inside C12.55:
  correct.
- l. 7: the integrator's build (140/140, no sorry, 54/54, ledger 136.1 s, 9.38 GiB); my rebuild reproduces it (140/140,
  54/54; ledger 133.3 s, 9.41 GiB). "independent audit pending": this round's own wording, as expected; now done.
- l. 9, 11: INT9 and INT8 status lines: as audited; no stale "pending".
- l. 13: the three fields "are no longer hypotheses; they are DERIVED in Lean from six other hypotheses, which remain";
  `c12_65b` "replaced by the narrower `c12_65o`"; ranges (4·3^j, j ≥ 14; i ≤ 10 or m < 10⁹; 3 ≤ i ≤ 10); `Ordinary` =
  |Z| = 1 with H ≤ 100, |Z| = 2 with H ≤ 64; "exact type"; the six names; pull requests 140, 138, 142; the enlarged
  ranges "are `Lumen.UnitPairs.wide`, proved in Lean"; "the six fields remain hypotheses, with `c12_65b` itself now
  resting on `c12_65o`"; "checked by two AI referees each and read by no person"; "copied unmodified";
  `remaining11_of_remaining10` "nothing is strengthened": all correct (§§1, 3, 4). Never described as proved outright.
- l. 15: the two generated files "are OURS, not the contributor's", why (imported by `MixedRow`, `FourThree`; the
  contributor's scripts generate them, not in the repository — checked: neither file is in `mixed-list/` or
  `four-three/`; we do not run contributed scripts); generated by the referees' own scripts, regenerated byte for byte;
  what each certifies ("one `decide +kernel` per base", "591 bases", "for every t ≥ 9000", "no `decide`"); "the
  generators carry no logical weight"; the contributor's files `e13c0c57…`, `5aba2957…` not compiled (as in
  `contrib-checks/pr138/CHECK-A.md` l. 18, `pr140/CHECK-A.md` l. 21, 216): correct (§2).
- l. 17: no longer inputs of the main theorem: C12.38's written proof and enumeration, C12.46's restricted part with its
  computation, C12.45's written proof for 3 ≤ i ≤ 10, the two enlarged ranges of C12.65 (b): correct (§5 a: no field of
  `Remaining11` carries them).
- l. 19, 21: INT9/INT8 text, as audited (INT9's correction in place).
- l. 23: `c12_45r`, `c12_46r` "two narrowed hypotheses of `Remaining9` and `Remaining10`, derived in `Remaining11`";
  194 of 591; `smooth_big` "still used by the main theorem": correct (it is in the main cone).
- l. 29–46: chain table (`Remaining11`, 20, "removed, DERIVED … (which stay) … narrowed in place: `c12_65b` →
  `c12_65o`") and the sentence on `remaining10_of_remaining11` ("fed by five projections and the rebuilt `c12_65b`"):
  correct (§3).
- l. 48–68: the 20 fields with their doc comments: names and order match `Remaining11.lean`.
- l. 75–100: "20 proved statements": 20 rows, each printed in `CheckAll`. Rows 97–100: labels (DERIVED, "which stay
  hypotheses", `c12_65b` rebuilt, referees, generated files, "goes through `Lumen.Mixed.c12_46`, all 591 bases";
  `c12_45r` "does not call the ledger's `finite`" — confirmed by my cone: `finite` and module `MixedLedger` are not in
  the cone of `Lumen.Mixed.c12_45r`); `wc -l` counts correct (133, 87, 66, 74, 81, 72, 97, 130, 177, 62, 93, 116, 139,
  75, 41, 249, 79, 83, 54, 6239). "not yet audited here": this round's, as expected.
- l. 104–136: 10 written (`c12_62 c12_69 c12_64 c12_67 c12_68 c12_63i c12_55s c12_39 c12_32 c12_34`) + 10 others
  (`c12_1 c12_9 c12_44 c12_15E c12_16 c12_13 c12_65o c12_41 c12_35 c12_40`) = 20, exactly the names of `Remaining11`;
  "(11 in round INT9 … `c12_45` … now derived)" and "(… 12 in INT9; `c12_38`, `c12_46r` (INT10) … in this group …;
  `c12_65b` is narrowed)": match AUDIT-INT9's lists (c12_45r was in the written group, c12_38, c12_46r, c12_65b in the
  others). The section is labelled as the designers' assessment.
- l. 142–166: copied sources: three new rows (`mixed-list/` 138, `four-three/` 140, `unit-pairs/` 142) and their files;
  "Generated files of ours": correct (§1).
- l. 168–170: rebuild description: correct (wrapper does not change it, §7).
- l. 184: "Not yet audited: …": this round's, to be updated with this report.

No sentence found that is wrong or says more than is established.

## 9. What this audit does not cover

The truth of the 20 hypotheses (recorded results; nothing is checked here beyond their Lean statements, the field
statements against EXPERIMENTS C12.38, C12.45, C12.46, C12.65 (b), and the record-level question of §5 b). The
record-level answer rests on the statements, hypothesis lines, citations and text searches of the six proofs and of
the texts they cite; I did not read the six proofs (≈ 3,000 lines) line by line, so an unnamed use of the rows
4·3^j or 2^i·3^j inside an argument is not excluded by me (but each proof states its hypothesis on m with no
factorisation condition beyond 5 ∤ m, m ≢ 2 mod 4). The mathematics of the contributed Lean (`affine`, `repeats`,
`collide`, `giveGap`, `no_long`, `wide`, …) beyond its compiling with standard axioms and its statements. The
contributed generators and scripts (not run). The earlier audited files and their audits. Mathlib, the Lean kernel
(including its GMP-accelerated arithmetic used by `decide +kernel`) and toolchain 4.36.0 are trusted; no independent
kernel replay (lean4checker or similar). Dan's `Niceness.conj12` was not re-read (name, module, pinned rev only). The
ledger was not compiled with `autoImplicit` off.

## 10. Remarks (not defects)

- R1: README l. 7 ("independent audit pending"), rows 97–100 ("not yet audited here") and l. 184 ("Not yet audited")
  are to be updated with this report; l. 186's list of auditors' directories will lack `audit10-work/`.
- R2: the doc comment of `c12_65o` (`F12S/Remaining11.lean` l. 51–53, README l. 63) ends with the fragment "The rest of
  the field `c12_65b` of `Remaining10` (`contrib/lumen/unit-residuals/`, `contrib-checks/pr94/CHECK-A.md`)", which can
  be misread as saying that "the rest" (the enlarged ranges) comes from those sources. Intended (NOTES-INT10 §4): the
  provenance text of the old field follows. A wording slip in a comment; the Lean is not affected.
- R3: README row 99 (`c12_46r_of_six`) lists `OddGap`, `Gaps`, `SixPairs`, `Rotation`, which are not in the Lean cone of
  `Lumen.Mixed.c12_46r` (they enter through `UpperRow` for `c12_45r`); harmless over-listing.
- R4: trust moves, not grows: C12.38 (written + computed j = 14…18), C12.46 at its 194 field bases (written + 591-base
  computation) and C12.45 for 3 ≤ i ≤ 10 (written) now rest on the six fields that were already hypotheses plus
  kernel-checked certificates (591 `decide +kernel`; six polynomial certificates); `c12_65o` is strictly weaker than the
  old `c12_65b`; `Remaining11` adds no hypothesis. The old proofs remain a second route outside the package.
- R5: the field `c12_46r` covers 194 bases, but `Lumen.Mixed.c12_46` proves the old full `c12_46` (all 591) from the
  six; the package keeps using `smooth_big` for i ≥ 11, m ≥ 10⁹ in the main chain (`remaining8_of_remaining9`).
- R6: `Lumen/Sweep.lean` is compiled but imported by nothing (as NOTES-INT10 says).
- R7: as in INT9 (R5 there), C12.63 (ii) rests on C12.55 and so on C12.45–46; only part (i) is a field. A future use
  of C12.63 (ii) as a hypothesis with these derivations would be circular in the record.
- R8: the `lakefile.toml` in eventeo's `~/research/f12s-int/` (copied into mine) has its package names rewritten to
  `f12sdesign`; it differs from ivory's but is not read by the build (bare `lean` with `leanpath.txt`); the pinned rev
  of Dan's package was checked by `git rev-parse` in the `leanpath.txt` directory.

## 11. My own conduct

Nothing written under `/tmp` or `/dev/shm` on ivory; on ivory only reading, writing, `cmp`/`diff`/`sha256sum`/`grep`,
two short Python text scripts at `nice -n 19` with the 1.5 GB cap (load 0.12–0.14 before each), and a few tiny inline
`python3 -I` text operations (one edit of my own check file, a list comparison of `build-all.sh`, three reformattings of
my own output; milliseconds, not under `nice`). No `lake`, `lean`, `cargo`, `npm` on ivory. On eventeo, in `~/research/f12s-audit10/`: one detached build
(PID 30454, finished 07:04:45 UTC), our two generators once each (`regen/`, finished 06:50:15 UTC), two compiles of
`Audit10.lean` (the first stopped at a syntax error of mine, 07:05:11–07:05:16 UTC) and 21 `lean -D autoImplicit=false`
checks, one at a time under the lock; no `lake update`/`cache get`; no `pkill`/`pgrep`; `~/research/keep-up.*`
untouched. Nothing of mine is running (eventeo `ps` 07:11:43 UTC). My directory `~/research/f12s-audit10/` stays (build
output). No contributed script run. Nothing pushed.

Last written 2026-12-21T07:14:51Z (`date -u` read in the same call as this write).
