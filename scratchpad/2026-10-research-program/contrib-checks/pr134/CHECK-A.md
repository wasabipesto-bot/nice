# PR 134 (`dyadic-row`, issue 133): referee A

Contribution read at `~/projects/niceness-conjectures/contrib/lumen/dyadic-row/` (working copy `2a800da`; sha256 of
the seven Lean files in `A/contrib-src.sha256`). Working files: `contrib-checks/pr134/A/`. Compiled on eventeo in
`~/research/pr134-a/`.

## Verdict

**PROVED AS STATED (in Lean, conditional on the six fields).** `Lumen.Dyadic.c12_37 : Given → ∀ e, 24 ≤ e →
F12S.NoTwoRun (2 ^ e + 1)` compiles on our full package unmodified with axioms `[propext, Classical.choice,
Quot.sound]`; `Given` has exactly the six fields `c12_64`, `c12_65b`, `c12_67`, `c12_68`, `c12_69`, `c12_63i` with
types Expr-identical to those of `F12S.Remaining9`; its conclusion is Expr-identical to the field
`Remaining9.c12_37`. No gap, no slip affecting the result.

## Recordable statement

For every e ≥ 24 and m = 2^e, no digit 0 ≤ x ≤ m has an end (J or K) ≥ ⌈m/10⌉, hence base 2^e + 1 has no nice two-run
number (`no_long`, `c12_37`) — proved in Lean from the six recorded fields C12.64, C12.65 (b), C12.67, C12.68, C12.69
(all at 16,000,000 ≤ m, C12.69 only below 10⁹) and C12.63 (i) (m ≥ 10⁹), plus results already proved in the package
(`F12S.Next.c12_0_holds`, `F12S.endpoints`, `Lumen.FiniteSquare.c12_65a` of PR 130, the Lumen modules `Address`,
`Windows`, `Labels`, `Block`, `Wall`, `F12S.C70.Bridge` injectivity lemmas). It is the same statement as recorded
C12.37 (e ≥ 24; the referees' form "every digit 1 ≤ x ≤ m − 1 has both ends below ⌈m/10⌉", here including x = 0, m)
and the field's type exactly; it is not stronger and not weaker. It replaces the old basis of C12.37 (written for
e ≥ 30 + exhaustive computation for 24 ≤ e ≤ 29, independent of the chain) by a Lean derivation from six other
hypotheses of `Remaining9`; the field can be removed from `Remaining9` by the term
`Lumen.Dyadic.c12_37 ⟨R.c12_64, R.c12_65b, R.c12_67, R.c12_68, R.c12_69, R.c12_63i⟩`. What it changes is the trust
basis, not the hypothesis count of the chain's weakest links: C12.37 then rests on the six written/certified fields
instead of its own written proof and exhaustive run (the old proof remains as an independent second route).

Report finished 2026-12-20 18:02 UTC (`date -u`); nothing of mine is left running on eventeo or ivory.

## 1. Scan and compile

**Scan** (all seven files read in full): no `#eval`, `run_cmd`, `IO`, `unsafe`, `initialize`, `implemented_by`,
`extern`, `elab`, `macro`, `syntax`, `native_decide`, `sorry`, `admit`, `axiom`, `opaque`. `set_option
maxHeartbeats` in `Affine.lean` (2,000,000, file-wide) and `Six.lean` (1,000,000, on `ledger`). `decide`: plain
`decide` on small closed facts (`Nat.Coprime 5 2`, `16000000 < 2^24`, `0 < 2`, and the list conversions
ElevenU → ElevenT, ResidU → ResidT in `DigitInputs.from_table`); **`decide +kernel` only in `Six.lean`, theorem
`ledger`, the twelve witness lines** (exponent n = e − 1 = 23 … 28, sign ±1). Neither adds an axiom (see below).
No module name collides with a package module.

**Compile** (eventeo, `~/research/pr134-a/`, made like `~/research/f12s-int/`: its `lakefile.toml`,
`lake-manifest.json`, `lean-toolchain`, `leanpath.txt`, `.lake/packages` links copied; the CONTENTS of
`~/research/f12s-int/build/` (105 `.olean`, build-all status 0 at 16:53 UTC) copied into `build/`; source hashes of
the 104 package `.lean` files on eventeo identical to the program directory, `A/ivory-src.sha256` vs
`A/eventeo-f12s-int-src.sha256`). One file at a time, `flock ~/research/pr-lean.lock systemd-run --user --scope
-p MemoryMax=… -p MemorySwapMax=0 nice -n 15 timeout 900 lean -o build/<F>.olean src/<F>.lean`
(script `A/run.sh`); no `lake update`, no `lake exe cache get`, no `lake build`; the contributor's `reproduce.sh` not
run and nothing here depends on it (it rebuilds a narrow slice; our compile used the full package).

| file | exit | time (UTC, 2026-12-20) | warnings |
|---|---|---|---|
| Pairs | 0 | 17:43:50–17:43:56 | 0 |
| Roots | 0 | 17:43:56–17:44:08 | 0 |
| Affine | 0 | 17:44:08–17:44:23 | 0 |
| Six | 0 | 17:44:23–17:44:33 | 0 |
| Classes | 0 | 17:44:33–17:44:51 | 0 |
| DigitInputs | 0 | 17:44:51–17:45:07 | 0 |
| DyadicRow | 0 | 17:45:07–17:45:16 | 0 |
| CheckA134 (ours) | 0 | 17:45:17–17:45:30 | 0 |

**Axioms** (`A/compile-logs.txt`): every `#print axioms` in the seven files (`Blocked.short`, `two`, `last`, `plus`,
`minus`, `residual`, `classified`, `unit_not_long`, `from_table`, `long_digit`, `no_long`, `c12_37`) and in our check
file (`no_long`, `c12_37`, `fieldcheck134`, `fieldcheck134'`): exactly `[propext, Classical.choice, Quot.sound]`.
No `Lean.ofReduceBool`, no `Lean.trustCompiler`, no `sorryAx`.

## 2. THE FIELD CHECK

Our file `A/CheckA134.lean` (imports `DyadicRow`, `F12S.Remaining9`, `F12S.C70.Final`):

```lean
theorem fieldcheck134 (R : F12S.Remaining9) : ∀ e, 24 ≤ e → F12S.NoTwoRun (2 ^ e + 1) :=
  Lumen.Dyadic.c12_37 ⟨R.c12_64, R.c12_65b, R.c12_67, R.c12_68, R.c12_69, R.c12_63i⟩
theorem fieldcheck134' (R : F12S.Remaining9) : F12S.Remaining9 :=
  { R with c12_37 := Lumen.Dyadic.c12_37 ⟨R.c12_64, R.c12_65b, R.c12_67, R.c12_68, R.c12_69, R.c12_63i⟩ }
```

Both elaborate (the second places the term into the field itself). At the Expr level (MetaM, same file):
`Given` fields = `[c12_64, c12_65b, c12_67, c12_68, c12_69, c12_63i]`, each **Expr-identical** to the
`Remaining9` field of the same name (6 of 6); the conclusion of `Lumen.Dyadic.c12_37` after its single binder
`Lumen.Dyadic.Given` is Expr-identical to the type of `Remaining9.c12_37`; so is the type of `fieldcheck134`.
**Answer: yes**, the theorem applied to the six projections has exactly the type of the field `c12_37`.

## 3. Cone search (independence)

Same method as `F12S/conj12s/AUDIT-INT8.md` §2 (transitive closure of constants in types, values, constructors,
descending into every non-library constant), roots `Lumen.Dyadic.c12_37`, `Lumen.Dyadic.no_long`, `fieldcheck134`:

- `c12_37`: 2,026 constants (672 outside the libraries); `no_long`: 1,847 (551); `fieldcheck134`: 2,040 (685).
- Contained in none of the three cones: `F12S.Remaining9.c12_37` (the projection), `Remaining`, `Remaining2` …
  `Remaining8`, `F12S.Inputs`, `Next.In59`, `Next.In63`, `Next.Rows`, `C55.In55`, `C70.c12_70_holds`, `F12S.Exc70`,
  `c12_55f_of_shapes`, `Remaining7.c12_55f`, `sorryAx`, `Lean.ofReduceBool`, `Lean.trustCompiler`.
  (`Remaining9` itself is in the cone of `fieldcheck134` only, as the type of `R`.)
- Constants whose type or value contains the `c12_37` type as a subterm: in the cone of `c12_37` only
  `Lumen.Dyadic.c12_37` itself; in the cone of `no_long` none; in that of `fieldcheck134` also `Remaining9.mk`
  (the constructor, reached through the type of `R`) and `fieldcheck134`. The `c12_55f` type: none in any cone.
- Positive control: the cone of `F12S.conj12_of_remaining9` contains `Remaining9.c12_37` and `C70.c12_70_holds`
  (both true), so the search sees them when they are used.
- Modules of the cone: `F12S.Defs`, `F12S.Endpoints`, `F12S.PropV`, `F12S.Next.C0`, `F12S.C70.Bridge`,
  `NicenessConjectures.Basic`, `WeylTop.Basic`, `WeylTop.VanDerCorput`, `F12.Expsum`, the Lumen modules `Address`,
  `Arc`, `Block`, `Compare`, `Cost`, `Denominator`, `Exclusion`, `Grid`, `Kernel`, `Labels`, `LemmaC`, `Pairing`,
  `Physical`, `Quadratic`, `Residues`, `Tail`, `Tent`, `Upper`, `Wall`, `Windows`, `Zero`, and the seven contributed
  files. No `F12S.C55.*`, no `F12S.C70.Final`/`Shapes`, no `F12S.Next.Fields`/`Assembly59`.
- **The exception column.** `from_table` stops before C12.70: it returns the raw class (ElevenT, or ResidT when
  m < 10⁹) from `c12_67`/`c12_68`/`c12_69` (m < 10⁹) or `c12_63i` (m ≥ 10⁹), with no `¬ Family m` or `Exc70`
  hypothesis. At m = 2^e the non-unit case is then closed in `Classes.classified` for EVERY g = 4 class: g = 4 forced
  (`even_digit` from g ≤ 10 by `Address.long`), (4; 1; 8) and (4; 2; 16) by the cancellation y ≡ ±1 mod 2^(e−2) and the
  four digits 2, m − 2, m/2 ± 2 with the affine collisions for every t ≥ 1 (`Affine.lean`), (4; 1; 16) by parity,
  and the residual (4; 1; 24) for e ≤ 29 by `Six.lean`. Every other ElevenT/ResidT row has g ≠ 4 and is excluded by
  `even_digit`. So the exception for powers of two is handled, not skipped. (Compared with our `F12S/NonUnits.lean`,
  whose `nonunit_in_classes` assumes `¬ Family m`: the adapted `from_table` has no such hypothesis and a weaker
  conclusion, which is what makes it applicable at 2^e.)

## 4. The six fields at their recorded strength and range

Since the six `Given` types are Expr-identical to the fields, every use is type-checked against the full recorded
hypotheses; no field is strengthened. Ranges, from the code: `c12_64`, `c12_65b` at 16,000,000 ≤ m = 2^e, unit digits
(their recorded range: every m ≥ 16,000,000); `c12_67`, `c12_68`, `c12_69` only in the branch `m < 10⁹`
(e ≤ 29), with `Adm (2^e)` proved (`admissible`), `c12_69` given `m < 10⁹` explicitly; `c12_63i` only in the branch
`¬ m < 10⁹` (e ≥ 30). All six projections are in the cone. The recorded statements of C12.63 (i), C12.64, C12.65,
C12.67–C12.69 (EXPERIMENTS) do not exclude powers of two, and their records and reports (pr90 … pr102) do not cite
C12.37 (grep), so at the level of the written record the dependency is one-way, as the notes say; I did not re-read
those written proofs for a hidden use of the dyadic row.

## 5. Adapted joints (`DigitInputs.lean`) beside ours

- `unit_not_long`: same statement as `F12S/Units.lean` `unit_not_long`, with `Given` for `Inputs` and the proved
  `Lumen.FiniteSquare.c12_65a` for the field `c12_65a`; proof otherwise the same case split.
- `long_digit`: same statement as `F12S/Next/Assembly59.lean` `long_digit` minus the binder `I : In59`, with
  `Next.c12_0_holds` for `I.c12_0` (the same substitution as our `Smooth.long_digit_c0`).
- `long_digit_range`: identical statement to ours.
- `from_table`: NOT the same as `NonUnits.nonunit_in_classes` (see §3): no `¬ Family m`, conclusion is the raw
  table membership. The list conversions are our `eleven_conv`/`resid_conv`, re-decided.

## 6. What I recomputed (own code `A/recompute.py`, run on eventeo, `nice -n 15`, one process at a time)

- **The eight rows of the table** (`A/out-table-six.txt`) from the label definitions (square label
  ⌊(m+1)x²(ε + m a)/m²⌋ mod (m+1), cube label ⌊(m+1)x³(m²k(k−1) + 2mk + 2)/(2m³)⌋ mod (m+1)) and the window
  inequalities of `Both`/`Blocked`, for e = 24 … 40, 48, 56, 64, 75, 100, 128: all 8 collisions with the stated
  common labels (8, 24, m − 54, m − 53, 2560t + 2, 1, 3584t − 2, 7680t − 14) hold, 0 failures of 23 exponents.
  (Lean proves them for every t ≥ 1; this is a control.)
- **The twelve witnesses of `Six.lean`**: w odd, 0 < 2w < 2^(n+1), 2^n | w³ − 3s, both `Both` halves true; and the
  other lift w + 2^(n−1) is not a root mod 2^n (uniqueness control): 12 of 12.
- **Exact ends J, K** (definitions `LowOK`/`HighOK`, L = ⌈b/5⌉; code validated against the recorded
  `PUSH24/XII11/data/elines_1001_1e6.txt` lines for b = 1005, 1017, exact agreement, `A/out-elines-control.txt`; and
  against the record at small e: all digits, long ends at e = 7 (40 digits) and 8 (14), none at 9 … 12,
  `A/out-control.txt`) of the four digits 2, m − 2, m/2 ± 2 and of the two residual digits 2w per exponent
  (`A/ends.out`):

| e | 2 (J, K) | m − 2 | m/2 + 2 | m/2 − 2 | 2w, s = +1 | 2w, s = −1 | largest end / m |
|---|---|---|---|---|---|---|---|
| 24 | 1, 6 | 2557, 2566 | 2150, 350608 | 1048623, 3753 | 3959, 11374 | 2363, 204 | 0.0625 |
| 25 | 1, 6 | 3069, 3078 | 2289, 700306 | 405547, 2714 | 1507, 1813 | 412503, 6789 | 0.0209 |
| 26 | 1, 6 | 5117, 5126 | 5221, 1403816 | 4194305, 5423 | 3767, 4556 | 206251, 4004185 | 0.0625 |
| 27 | 1, 6 | 6141, 6150 | 4579, 2799165 | 8388615, 11408 | 4961, 1314 | 6504, 5789 | 0.0625 |
| 28 | 1, 6 | 10237, 10246 | 17617, 5605538 | 16777227, 7668 | 6646, 4621 | 12634474, 11155086 | 0.0625 |
| 29 | 1, 6 | 12285, 12294 | 14940, 11194374 | 33554432, 10842 | 43064, 18477 | 11399, 8015 | 0.0625 |
| 30 | 1, 6 | 20477, 20486 | 20885, 22393118 | 52834347, 33066 | — | — | 0.0492 |

  Every end is below ⌈m/10⌉ (largest 0.0625·m, the low end of m/2 − 2, J ≈ m/16). Consistent with the theorem; the
  Lean does not need these numbers. A first run with Python sets ran out of its 3 GB cap at e ≥ 29 for the longest
  sequences (`A/ends-first.out`); re-run with a bitmap (`A/ends.out`; e = 24 repeated, identical). e = 32 not
  completed (memory in the first run, not repeated).

## Gaps and slips

None in the Lean. Remarks (not gaps): (i) the NOTES say "the type of `F12S.Remaining7.c12_37`"; the field is
unchanged in `Remaining9`, shown above. (ii) The NOTES table writes positions for m − 2 as "a or first cube"; the
Lean uses two cube positions per end there (`Blocked`'s second disjunct), as the notes explain.

## Not checked

The written proofs of the six fields (taken as hypotheses, as the field check requires). The exhaustive check of
all non-unit digits at e = 24 (assigned to B). The contributor's `check.py` and `reproduce.sh` (read, not run).

## Rule breaches of my own

None. All compilation and computation on eventeo; on ivory only reading, writing and hashing. Nothing written under
`/tmp`. No plan file written (the assignment overrides the brief there).
