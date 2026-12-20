# F12S `conj12s`: audit of round INT7 (`c12_65a_holds`, `Remaining7`, the 30 copies)

Written 2026-12-20, 15:06–15:24 UTC (times from `date -u`), by an independent auditor working alone. I wrote none
of the audited files. In `F12S/conj12s/` I edited nothing except this report. My evidence is in `F12S/audit7-work/`
(check file `Audit7.lean`, its output `audit7.out`, my build log `build-all.audit7.log`, the field comparison
`fields.py`, file lists and hashes), and the rebuild is in `eventeo:~/research/f12s-audit7/`. I did not redo the
earlier audits (`AUDIT*.md`) or the referees' work on pull requests 124–130.

## 0. Verdict

**NO DEFECT IN THE LEAN OR IN THE COPIES. ONE WORDING DEFECT IN `README.md`.** Remarks in §7 are not defects.

- `F12S.conj12_of_remaining7 : F12S.Remaining7 → Niceness.conj12` (Dan's `Niceness.conj12`, from module
  `NicenessConjectures.Statements`) depends on exactly `[propext, Classical.choice, Quot.sound]`, in my own rebuild
  from an empty `build/` (99 of 99 files exit 0) and in my own check file.
- The type of `F12S.c12_65a_holds`, and the type of `Lumen.FiniteSquare.c12_65a`, are each **Expr-identical** (`==`)
  to the field type of `F12S.Remaining6.c12_65a`. That type uses `F12S.t0` and `F12S.Long` from the package's module
  `F12S.Defs`; no constant in it comes from a contributed file. It is exactly C12.65 (a) as recorded.
- `Remaining7` has 26 fields: `Remaining6`'s 27 minus `c12_65a`, same order, each type Expr-identical to
  `Remaining6`'s (and the text of each field identical). `remaining6_of_remaining7` is `Remaining6.mk` with 26 bare
  projections of the same field and `c12_65a := F12S.c12_65a_holds`. The converse map by bare projections compiles.
- The 30 copies are byte-identical to their sources; both hash files check; nothing else was copied; no `.lean` file
  that existed before this round changed except `CheckAll.lean` (three lines added, as described).

**Defect (README wording).** `README.md` line 9 ("checked by two referees (`../../contrib-checks/pr130/`)") and
line 78 ("checked by two referees") do not say that the referees are AI referees (nor that the contributed proof
comes from an AI contributor and has not been read by a person). A reader can take "two referees" for human
refereeing; the brief requires that the README say plainly that `c12_65a` is discharged by contributed Lean checked
by two AI referees. The Lean is not affected. Fix in `int-tools/gen_readme7.py`, then regenerate.

## 1. Copies

**Byte comparison (15:06:36 UTC)**, my own `cmp` of each copy against its source:

```
for f in fejer-all/{Residues,Quadratic,Tent,LemmaC} off-line/Denominator square-address/{Address,Labels,Windows,Arc}
         finite-square/{Block,Kernel,Physical,Tail,Cost,Pairing,Zero,Upper,Compare,Grid,Exclusion}:
  cmp ~/projects/niceness-conjectures/contrib/lumen/$f.lean F12S/conj12s/Lumen/$(basename $f).lean   -> 20 × same
cmp LEANC/weyl-top/WeylTop/{Basic,Expo,Vinogradov,VanDerCorput,Main}.lean and LEANC/weyl-top/WeylTop.lean -> 6 × same
cmp F12/conj12p/F12/{Defs,Digits,Forms,Expsum}.lean                                                    -> 4 × same
```

The working copy `~/projects/niceness-conjectures` was at `cf0fa5fbc6a52d4be5285862fbffa8e51cebcc42`
(2026-12-20T14:12:03Z), clean (`git status --short` empty).

**Provenance of every `Lumen/` file (15:09:20 UTC):** I hashed every `contrib/lumen/*/*.lean` of the working copy and
looked up each of the 30 `Lumen/*.lean` hashes. Each matches exactly one source, and the directories agree with the
README's table "Copied sources" (`fejer-all/` → Residues, Quadratic, Tent, LemmaC; `off-line/` → Denominator;
`square-address/` → Address, Labels, Windows, Arc; `finite-square/` → the 11; the ten earlier files from
`nine-translates/`, `six-classes/`, `divisor-ranks/`, `heavy-nine/`, `two-pair/`, `three-residuals/`).

**Hash files (15:06:40 UTC):** `cd Lumen && sha256sum -c SHA256SUMS`: 30 OK, 0 other. `DEPS-SHA256SUMS`, columns 1+2
in the package: 10 OK; columns 1+3 at the origin paths: 10 OK. The ten earlier lines of `Lumen/SHA256SUMS` are
unchanged against the published copy (the `diff` shows only the 20 appended lines). All 20 new hashes also occur in
referee A's `contrib-checks/pr130/A/ivory-src.sha256` (20 of 20).

**Nothing else copied:** `Lumen/` holds 30 `.lean` files and `SHA256SUMS`; `WeylTop/` and `F12/` hold only `.lean`
files. Not copied, as the notes say: `Line.lean`, `Corollary.lean` (off-line), and every `NOTES.md`, `PROOF.md`,
`reproduce.sh`, `check.py` of the four source directories.

**Older files against the published package (15:06:47 UTC).** `git -C ~/projects/niceness-conjectures ls-files |
grep Remaining6` → `F12S/conj12s/F12S/Remaining6.lean`; the published package (`HEAD` = `3763b0e`, 2026-12-20T05:11Z)
has 67 `.lean` files. Each compared with `git show HEAD:<path>`:

- `.lean` files that differ: **`CheckAll.lean` only** (adds `import F12S.Remaining7`,
  `#check @F12S.conj12_of_remaining7`, `#print axioms` of `conj12_of_remaining7`, `Lumen.FiniteSquare.small_square`,
  `F12S.c12_65a_holds`; `int-tools/CheckAll.lean.prev7` equals the published file).
- `.lean` files gone: none. New `.lean` files: exactly 32 — the 30 copies and `F12S/C65a.lean`,
  `F12S/Remaining7.lean`.
- Non-`.lean` files new: `DEPS-SHA256SUMS`, `NOTES-INT7.md`, `int-tools/{build-all.sh.prev7, CheckAll.lean.prev7,
  gen_readme7.py, gen_remaining7.py, ivory-src7.sha256, README.md.prev7, SHA256SUMS.before7, toposort.py.prev7}`.
  Changed: `build-all.sh`, `build-all.log`, `README.md`, `Lumen/SHA256SUMS`, `int-tools/toposort.py` (this round),
  and `AUDIT.md`, `NOTES-C57.md` (one path prefix and `eventeo` vs `claude@eventeo`: the published copy is the
  rewritten one, a publish-time rewrite older than this round, not a change of the package).

## 2. The field and the theorem

From my `Audit7.lean` (compiled 15:21:17–15:21:22 UTC, exit 0, output `audit7.out`):

```
c12_65a_holds type == Remaining6.c12_65a field type (Expr ==): true
Lumen.FiniteSquare.c12_65a type == field type (Expr ==): true
Niceness.conj12 is from module NicenessConjectures.Statements; F12S.Long from F12S.Defs; F12S.t0 from F12S.Defs
```

The constants of the field type are only core/Mathlib arithmetic (`Nat`, `Int`, `LE.le`, `LT.lt`, `Nat.Coprime`,
`abs`, `Dvd.dvd`, `Nat.cast`, `HSub`, `HPow`, `HAdd`, `Not`, instances) and `F12S.t0`, `F12S.Long` [`F12S.Defs`].
`F12S/Defs.lean` is unchanged against the published copy. The check file also has
`example (R : F12S.Remaining7) : (F12S.remaining6_of_remaining7 R).c12_65a = F12S.c12_65a_holds := rfl` (accepted;
by proof irrelevance this only adds that the types agree up to definitional equality — the Expr test above is the
stronger one). Printed with `pp.fullNames`:

```
F12S.c12_65a_holds : ∀ (m x : ℕ) (d : ℤ), 16000000 ≤ m → 1 ≤ x → x < m → x.Coprime m → 1 ≤ |d| → |d| ≤ 5 →
  ↑m ∣ ↑x ^ 2 - d → 21 ≤ F12S.t0 m x → ¬F12S.Long (m + 1) x
Lumen.FiniteSquare.c12_65a : (the same)
F12S.Remaining6.c12_65a : F12S.Remaining6 → (the same)
theorem F12S.c12_65a_holds : … := Lumen.FiniteSquare.c12_65a
```

No auto-bound implicit entered the statement: the only binders are `m x : ℕ`, `d : ℤ` (relevant because the build
runs with `autoImplicit = true`, §7).

**In words.** For every m ≥ 16,000,000, every x with 1 ≤ x < m and gcd(x, m) = 1, and every integer d with
1 ≤ |d| ≤ 5 and m | x² − d (i.e. x² ≡ d mod m): if t₀ = min(x³ mod m, m − x³ mod m) ≥ 21, then in base m + 1
x is not long, i.e. neither `JGe (m+1) x ⌈m/10⌉` nor `KGe (m+1) x ⌈m/10⌉` (`bar m = cdiv m 10`): J(x) < ⌈m/10⌉
and K(x) < ⌈m/10⌉ with the package's conventions.

**Against the record** (`EXPERIMENTS.md` line 475, C12.65 (a)): "for m ≥ 16,000,000, a unit x with x² ≡ d (mod m),
1 ≤ |d| ≤ 5, and m‖x³/m‖ ≥ 21 has J(x), K(x) < ⌈m/10⌉". Same thresholds, same hypotheses (unit = 1 ≤ x < m with
gcd 1; m‖x³/m‖ = `t0 m x`), same conclusion: **exactly that result**, neither weaker nor stronger. The contributed
`small_square` (|d| ≤ 10, t₀ ≥ 20) is stronger, as the README says; it is not used as a field.

## 3. `Remaining7`

**Text comparison on eventeo (15:09:07 UTC):** `python3 -I fields.py F12S/Remaining6.lean F12S/Remaining7.lean`

```
Remaining6 fields: 27 Remaining7 fields: 26
in 6 not 7: ['c12_65a']
in 7 not 6: []
order of 7 = order of 6 without c12_65a: True
fields with differing text: []
identical text: 26 of 26
```

`diff` of the two structure bodies (including doc comments): only the `structure` line and the three lines of
`c12_65a` (doc comment and statement).

**Lean (`audit7.out`):**

```
Remaining6: 27 fields; Remaining7: 26 fields
Remaining7 fields = Remaining6 fields minus c12_65a, same order: true
fields of Remaining7 whose type is Expr-identical to Remaining6's: 26 of 26
conj12_of_remaining7 type is (Remaining7 → Niceness.conj12) syntactically: true
remaining6_of_remaining7 body head: F12S.Remaining6.mk, 27 arguments
bare projections of the same field: 26; other arguments: [c12_65a := F12S.c12_65a_holds]
```

`#print F12S.remaining6_of_remaining7` shows `fun R => { c12_1 := R.c12_1, …, c12_65a := F12S.c12_65a_holds, … }`.
`conj12_of_remaining7 := fun R => conj12_of_remaining6 (remaining6_of_remaining7 R)`. The converse
`Audit7.remaining7_of_remaining6 (R : F12S.Remaining6) : F12S.Remaining7` with 26 bare projections compiles (axioms
standard). So no field was strengthened, weakened or renamed.

## 4. Soundness scan of the 32 new files (15:07:19–15:07:33 UTC)

`grep -nE` over the 32 files for `sorry admit axiom native_decide opaque implemented_by extern unsafe partial macro
macro_rules elab syntax notation infix* prefix postfix set_option instance attribute local scoped export private
protected decide run_cmd run_tac run_meta #eval #exit initialize ofReduceBool csimp debug`, `@[`, and `open … in`.
Hits: `partial` only in a doc comment (`Remaining7.lean` line 23, "partial re-runs"); `private` theorems/defs in
`Residues`, `Tent`, `Quadratic` (harmless: file-local); `decide` on small facts in `Denominator` line 125, `Labels`
line 132, `WeylTop/Expo.lean` lines 113, 123, 142, 175 (kernel `decide`, not `native_decide`). No `sorry`, `axiom`,
`native_decide`, `opaque`, `implemented_by`, `extern`, `unsafe`, macro/syntax/notation, `set_option`, `attribute`,
`instance`, `@[…]`, `open … in`. `Exclusion.lean` holds two `#print axioms` lines (output only).

**Namespaces.** Every new declaration lives in `Lumen.Fejer`, `Lumen.Projection`, `Lumen.Address`,
`Lumen.FiniteSquare`, `F12`, `WeylTop`, or (our two files) `F12S` (`Remaining7`, `c12_65a_holds`,
`remaining6_of_remaining7`, `conj12_of_remaining7`). None defines anything in `F12S` or `Niceness` besides those;
contributed files only `open F12S`/`F12S.C70`. Lean refuses redeclarations, and the Expr test of §2 shows the field's
statement uses the package's `F12S.t0`/`F12S.Long`; no look-alike (`Lumen.Address.phase`, `F12.phase`,
`Lumen.Fejer.phase` exist, none in the statement).

**Imports.** No file of the published package imports a new module, except `CheckAll.lean` (`import
F12S.Remaining7`), a check file changed this round. The new modules import only Mathlib, Dan's package,
`F12S.C70.Bridge` (`Address`), `F12S.Remaining6` (`C65a`, `Remaining7`) and each other.

**Module-name shadowing (15:09:51 UTC).** `LEAN_PATH` puts the `leanpath.txt` directories before `build/`. I listed
every directory of `leanpath.txt` for an entry named after any of the 50 module roots of the package
(`F12S F12 WeylTop Lumen` and every top-level module, `Check*`, `AxiomsY`, `Audit7`): none.

## 5. My rebuild from empty

**`build-all.sh` read first.** It deletes `build/` and `logs-all/`, compiles each module of `MODS` with
`flock … timeout 900 lean -o`, stops at the first non-zero exit or the first `declaration uses 'sorry'`, and finally
requires 21 of 21 lines of `CheckAll.log` containing "axioms" to end exactly in
`[propext, Classical.choice, Quot.sound]` (a `sorryAx`, any other axiom or a "does not depend on any axioms" line
would fail it: fail-safe). It compiles **every** `.lean` file of the package: the 99 sources it names equal the 99
`.lean` files under `F12S/conj12s/` outside `int-tools/`, `l0a-tools/` (which hold none); `probe-tools/AxiomsY.lean`
is built (15:06:30 UTC, `diff` of the two lists empty). Skipped: none. Weak spots, none of which hides a failure
here: (a) a non-standard axiom in a declaration that no `CheckAll` line reaches is not reported (it cannot affect the
printed theorems); (b) the bare `lean` does not apply `lakefile.toml`'s `autoImplicit = false` (§7); (c) foreign
`LEAN_PATH` directories come first (checked, §4).

**Run.** Sources copied fresh from ivory by one tar stream (15:07:54 UTC): `build-all.sh`, `lakefile.toml`,
`lake-manifest.json`, `lean-toolchain`, root `*.lean`, `WeylTop/`, `F12/`, `F12S/`, `Lumen/`,
`probe-tools/AxiomsY.lean` (104 files); `leanpath.txt` from `~/research/f12s-int/`. `sha256sum -c` of the 104 ivory
hashes on eventeo: 0 failures before the run and again after it (15:21:33 UTC); ivory unchanged in the meantime.
`lake-manifest.json` and `lean-toolchain` equal those of `f12s-int`; Dan's package in `leanpath.txt` is at
`7eb2feab…`, the rev pinned in `lake-manifest.json`. Started 15:08:16 UTC with
`INTDIR=$HOME/research/f12s-audit7 nohup setsid ./build-all.sh > run.log 2>&1 &`, PID 11295 recorded in
`build-all.pid`; lean 4.36.0 (`611c117b`).

**Result:** `build-all.sh end 2026-12-20T15:20:13Z status 0`; `files compiled: 99 of 99`, 99 lines `exit 0`; no
"sorry" in any of the 99 per-file logs; `CheckAll: 21 of 21 axiom lines are exactly [propext, Classical.choice,
Quot.sound]` (the eight `conj12_of_*` incl. `conj12_of_remaining7`, the eleven earlier discharged theorems,
`Lumen.FiniteSquare.small_square`, `F12S.c12_65a_holds`). Warnings in 13 logs: unused variables and deprecations
(`push_neg`, `if_pos`) only; among the new files only `F12.Digits` (unused variable). Log copied to
`F12S/audit7-work/build-all.audit7.log`.

**My check file** (`Audit7.lean`, sha256 `650a146f…`, compiled after the build, 15:21:17–15:21:22 UTC, exit 0):

```
'F12S.conj12_of_remaining7' depends on axioms: [propext, Classical.choice, Quot.sound]
'F12S.remaining6_of_remaining7' depends on axioms: [propext, Classical.choice, Quot.sound]
'F12S.c12_65a_holds' depends on axioms: [propext, Classical.choice, Quot.sound]
'Lumen.FiniteSquare.c12_65a' depends on axioms: [propext, Classical.choice, Quot.sound]
'Lumen.FiniteSquare.small_square' depends on axioms: [propext, Classical.choice, Quot.sound]
'F12S.conj12_of_remaining6' depends on axioms: [propext, Classical.choice, Quot.sound]
'Audit7.remaining7_of_remaining6' depends on axioms: [propext, Classical.choice, Quot.sound]
```

(Two earlier compiles of my own file failed on my own syntax — a doc comment before `#eval`, a `MessageData` numeral,
`ConstantInfo.value!` on a theorem — and were fixed; they touched nothing of the package.)

## 6. The README

Checked against the above (README regenerated 15:04 UTC):

- "follows from the 26 hypotheses of the structure `Remaining7`"; "not a Lean proof of conjecture 12: the 26
  hypotheses are recorded results that Lean does not prove" (line 3): correct and plain.
- "24 of the 26 … two (`c12_55f`, `c12_55s`) are re-proofs recorded inside C12.55": consistent with the fields.
- Status line: "99 of 99 files exit 0, no sorry, `CheckAll` 21 of 21 …; independent audit pending": matches my run.
- Line 9: discharged by `Lumen.FiniteSquare.c12_65a` (PR 130 on 124, 126, 128), copied unmodified, filled with the
  bare constant, `Remaining7` drops the field: correct. **"checked by two referees": does not say AI referees — the
  defect of §0.**
- Chain table row `Remaining7 | 26 | conj12_of_remaining7 | removed c12_65a`: correct. "every kept field passes by
  bare projection": correct for `Remaining7` (§3).
- The 26 fields table: 26 rows, names and order as in `Remaining7`.
- "The 12 discharged statements": 12 rows; `c12_65a_holds` row: label correct (the contributed `small_square` is
  stronger, |d| ≤ 10, t₀ ≥ 20: true); "checked by two referees": same wording defect (line 78); the file list and
  all 31 line counts agree with `wc -l`. "Proved in Lean here" (line 63) covers a theorem whose proof is the
  contributed constant; the row's label says so, acceptable.
- "`CheckAll.lean` prints the axioms of every `conj12_of_*` theorem and of every theorem above": true (21 lines).
- "What a Lean proof … would still need": Later 12 + Never 14 = 26, the same 26 names; `c12_65a` correctly left out;
  marked as the designer's assessment.
- "Copied sources": every directory, pull request and file name agrees with my hash lookup (§1); the ten
  `DEPS-SHA256SUMS` origins are correct.
- "How to rebuild": accurate (it does compile every `.lean` file; stops on error or sorry; checks the axiom lines).
- "Not yet audited: `F12S/C65a.lean`, `Remaining7` and the copies of round INT7": true until this report.
- The list of directories next to the package agrees with `F12S/` except my new `audit7-work/`.

Nothing else is wrong or says more than is established.

## 7. Remarks (not defects) and what this audit does not cover

Remarks:
1. The build runs bare `lean -o` with the core defaults: `autoImplicit = true`, `relaxedAutoImplicit = true`
   (printed by my check file); `lakefile.toml`'s `leanOptions = {autoImplicit = false}` is not applied. An unbound
   name in a statement would silently become a universally bound variable. It does not affect anything checked here
   (the field and theorem types are Expr-equal and their binders and constants listed), and it is the same for every
   earlier round; worth `-DautoImplicit=false` in a future build script.
2. `CheckAll.lean`'s doc comment still says "seven forms" (now eight); noted by the integrator.
3. The contributed files' first-line comments name the contributor's model; kept because the copies must be
   byte-identical. No file of ours (including this report and `audit7-work/`) names a model.
4. `LEAN_PATH` order lets a same-named foreign module shadow ours silently; none exists now (§4), but a future
   dependency could; the integrator's notes record the same check.

Not covered:
- The 20 contributed files and the 10 copied files of our own were **not re-read line by line** beyond the keyword
  scan, the namespace/import review and the statement check; their correctness rests on the Lean kernel (and on
  the two referees of pull request 130 and those of 124, 126, 128, whose reports I only skimmed). The kernel of
  lean 4.36.0 was the only checker; no independent checker (e.g. `lean4checker`, `comparator`) was run.
- Mathlib and Dan's package were taken pre-built through `leanpath.txt`, not recompiled; I checked only that Dan's
  package is at the pinned rev.
- I did not re-audit the earlier levels (`conj12_of_remaining6` and below) beyond their axiom lines in my rebuild,
  nor the correspondence of the other 26 fields with their recorded results.
- The recorded result C12.65 (a) is compared with the Lean statement in words only; the package's definitions of
  `Long`, `JGe`, `KGe`, `t0`, `bar` were accepted as audited earlier.

Nothing of mine is left running on eventeo or ivory (15:21–15:22 UTC: no `lean` or `build-all` process of mine;
PID 11295 gone). I did not touch `~/research/keep-up.*`, used no `pkill`/`pgrep -f`, wrote nothing under `/tmp`
or `/dev/shm` on ivory, ran no `lake`, and pushed nothing.
