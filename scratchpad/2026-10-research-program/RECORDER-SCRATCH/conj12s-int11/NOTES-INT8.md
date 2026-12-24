# NOTES-INT8: blueprint B0 (`conj12` without `c12_55f`) into the package, step 1 of 2

Written 2026-12-20, work 16:33–16:35 UTC (`date -u` on eventeo and ivory). A bypass, not a proof of `c12_55f`.
No existing file edited (not `build-all.sh`, not `CheckAll.lean`, not the README, no `.lean` file). Nothing pushed.

## 1. Files (source of record on ivory)

| file | lines | sha256 |
|---|---|---|
| `F12S/C55/Assembly2.lean` | 148 | `870175d78c40cd429aea4394a7042f563b98c376e9240d708a7ba7dc5acd0620` |
| `F12S/Remaining8.lean` | 248 | `a1b9c8039f89513cf07505ec516e982dfd1b86c9f2cf424649523aaa13fd847f` |
| `int-tools/gen_remaining8.py` (generator of `Remaining8.lean`) | | `07cca8afd91677b980eb2e3773b8e1f02d92eb193379dbd25fde0d8e5865bc65` |
| `int-tools/CheckInt8.lean` (axiom check, not in the build list) | | `d194d6d39461812fe4dc79d55358454d832456e3e46e0c2911cdba1bc4e792f5` |
| sketch `F12S/sketch/NoC55f.lean` (read, not edited) | 382 | `d03ea86be9c6d5c32d28a6b12932b441e4a7ddd284ef1b842344bb485cf958bb` |

- `Assembly2.lean`: imports `F12S.C55.Assembly`, `F12S.Next.C56`, `F12S.C57.Final`, **`F12S.Next.Assembly59`**
  (see §3); namespace `F12S.C55`, `open F12S F12S.C70 F12S.Next Niceness` (the line of `C55/Assembly.lean`). Body =
  the sketch's §1 verbatim (`F39`, `F45`, `F55s`, `smooth_rows'`, `class_digit'`, `c12_55_holds'`).
- `Remaining8.lean`: imports `F12S.Remaining7`, `F12S.C55.Assembly2`; namespace `F12S`, `open Niceness F12S.C70
  F12S.Next F12S.C55` (the line of `Remaining7`). Generated: `python3 -I int-tools/gen_remaining8.py .` cuts the 26
  field blocks of `structure Remaining7` from `Remaining7.lean`, drops `c12_55f`, asserts each kept block verbatim in
  `Remaining7.lean` and the 25-block body equal line for line to the sketch's `structure Remaining8` body, then
  copies the sketch's text from `namespace Remaining8` to before `end F12S.Round5` unchanged.
- A Python check (run on ivory) confirmed the sketch's §1 occurs verbatim in `Assembly2.lean` and its §§2–4
  (structure to end) verbatim in `Remaining8.lean`.

## 2. Final names

`F12S.C55.F39`, `F12S.C55.F45`, `F12S.C55.F55s`, `F12S.C55.smooth_rows'`, `F12S.C55.class_digit'`,
`F12S.C55.c12_55_holds'`; `F12S.Remaining8` (25 fields), `F12S.Remaining8.rows`, `F12S.Remaining8.in59`,
`F12S.Remaining8.toRemaining3`, `F12S.conj12_of_remaining8 : F12S.Remaining8 → Niceness.conj12`,
`F12S.remaining8_of_remaining7`, `F12S.f62_of_units`, `F12S.c12_55f_of_shapes`.
(Sketch: all in `F12S.Round5`.) No name clash: `smooth_rows`, `class_digit`, `c12_55_holds` (unprimed) stay as they
were in `C55/Smooth.lean` and `C55/Assembly.lean`.

## 3. Deviations from the sketch / blueprint

- Namespaces as above (`F12S.C55` for the §1 statements, `F12S` for the rest) instead of `F12S.Round5`.
- `Assembly2.lean` has a fourth import, `F12S.Next.Assembly59`: with only the blueprint's three imports the
  compile failed (`Unknown identifier eleven_split`); the sketch had it transitively through `F12S.Remaining7`.
  Noted in the file's doc comment.
- The sketch's four trailing `#print axioms` lines are not in the package files; they are in `int-tools/CheckInt8.lean`.
- Module doc comments are new text (the sketch's header split between the two files). Statements and proofs unchanged.

## 4. Compile on eventeo `~/research/f12s-int8/`

Made 16:33 UTC: `lakefile.toml`, `lake-manifest.json`, `lean-toolchain`, `leanpath.txt`, `.lake` (symlinks) copied
from `~/research/f12s-design5/`; the contents of `~/research/f12s-audit7/build/` copied into `build/` (audit7's
`Remaining7.lean`, `C55/Assembly.lean`, `Remaining3.lean` have the same sha256 as ivory's). Sources by tar stream;
eventeo hashes equal ivory's. `LEAN_PATH="$(cat leanpath.txt):$PWD/build"`, each file
`flock ~/research/pr-lean.lock nice -n 10 timeout 560 lean -o build/<F>.olean <F>.lean` (as `build-all.sh` does).

| file | exit | time (UTC) | olean sha256 |
|---|---|---|---|
| `F12S/C55/Assembly2.lean` (first try, three imports) | 1 | 16:33:44–16:33:49 | — |
| `F12S/C55/Assembly2.lean` | 0 | 16:33:59–16:34:04 | `dd132fa6…0a35` |
| `F12S/Remaining8.lean` | 0 | 16:34:09–16:34:15 | `cd2ed36e…450c` |
| `int-tools/CheckInt8.lean` | 0 | –16:34:19 | — |

Logs empty for both files (no warning, no sorry); copies in `int-tools/int8-logs/logs/`. `CheckInt8` printed
`F12S.conj12_of_remaining8 : F12S.Remaining8 → Niceness.conj12` and, for each of `conj12_of_remaining8`,
`C55.c12_55_holds'`, `remaining8_of_remaining7`, `c12_55f_of_shapes`, `f62_of_units`:
`[propext, Classical.choice, Quot.sound]`. No lean process left (16:34:30 UTC).

## 5. For step 2

- `build-all.sh`: after `F12S.Remaining7` add `F12S.C55.Assembly2 F12S.Remaining8` (Assembly2 needs only modules
  before `F12S.Remaining3`… plus `F12S.Next.Assembly59`; placing both after `F12S.Remaining7` is safe).
  `CheckAll.lean`: `import F12S.Remaining8` and the `#print axioms` lines of `int-tools/CheckInt8.lean`; expected
  axiom-line count +5 (or +2 if only the main two). `toposort.py --check` after.
- README: 25 hypotheses; `c12_55f` not proved, not used; C12.55 §5.2 (C12.47), C12.43 L₀/L′, C12.55 §5.1 no longer
  inputs of the main theorem (DESIGN-ROUND5 §3.1 "What the README must then say").
- `Remaining9` (weaker `c12_45`, `c12_46`): `Remaining8` itself needs no change; but `Remaining3` and `In59` carry
  `c12_46` (and `F45` the full `c12_45`) at full strength, so `Remaining9` must either rebuild the full fields from
  the restricted ones plus proved Lean (`remaining8_of_remaining9`) or bypass with its own variants of
  `smooth_rows'`/`c12_55_holds'` and its own map into `Remaining3`.

---

# Step 2 (INT8): `Remaining9`, build files, full rebuild, README

Started 16:36 UTC (`date -u`). Prover's files read, not edited: `F12S/Smooth/Leaves.lean` (172 lines, sha256
`0dec0546b9af5c44…`), `F12S/Smooth/Big.lean` (130, `6b21ea3034fa8aec…`), `CheckSmooth.lean` (`82a0c01f…`). My step-1
files not edited. Backups of the files I change: `int-tools/{build-all.sh,CheckAll.lean,README.md,toposort.py}.prev8`
(toposort.py unchanged in the end).

## 6. `F12S/Remaining9.lean` (276 lines, sha256 `708ed89750057f0a14711d78ade92f8abbcd1d06482348e605eb5db8c76aa112`)

Generated by `python3 -I int-tools/gen_remaining9.py .` (sha256 `a1e022ad…`). It cuts the 25 field blocks of
`structure Remaining8`, checks the 23 unchanged ones token by token (whitespace-split) and verbatim against
`Remaining8.lean`, and replaces `c12_45` (position 24) and `c12_46` (position 20) in place by `c12_45r`, `c12_46r`,
whose types are the `small` hypotheses of `c12_45_holds'`, `c12_46_holds'` extracted from `Big.lean` (asserted
equal to the expected text, whitespace-normalised; only the line break differs). `diff` of the two structure
bodies: only those two blocks (and the structure name).

- `c12_45r : ∀ i j, 3 ≤ i → i ≤ 10 → 3 ≤ j → 10 ^ 16 ≤ 2 ^ i * 3 ^ j → NoTwoRun (2 ^ i * 3 ^ j + 1)`
- `c12_46r : ∀ i j, 3 ≤ i → 3 ≤ j → 16000000 < 2 ^ i * 3 ^ j → 2 ^ i * 3 ^ j < 10 ^ 16 → (i ≤ 10 ∨ 2 ^ i * 3 ^ j < 10 ^ 9) → NoTwoRun (2 ^ i * 3 ^ j + 1)`

Theorems: `F12S.remaining8_of_remaining9`, `F12S.remaining9_of_remaining8` (each restricted field in one line from the
full one), `F12S.conj12_of_remaining9 := conj12_of_remaining8 (remaining8_of_remaining9 R)`; helpers
`F12S.Remaining9.c12_46_full`, `F12S.Remaining9.in59`.

**Deviation (forced): a circularity.** `c12_45_holds'` and `c12_46_holds'` take `I : In59`, and `In59` (frozen,
`F12S/Next/Fields.lean`) has the FULL `c12_46` as a field. So "`c12_46 := c12_46_holds' I … R.c12_46r`" needs an
`In59`, which needs the full `c12_46` first. `smooth_big` uses `I` only in `long_digit I`, i.e. only `I.c12_0`,
which is proved. So `Remaining9.lean` contains, in namespace `F12S.Smooth` (in MY file, the prover's files untouched):
`long_digit_c0` (the proof of `F12S.Next.long_digit` with `c12_0_holds` for `I.c12_0`), `smooth_big_c0` (the proof
of `smooth_big` copied from `Big.lean` by the generator, with the `In59` argument dropped and `long_digit I` →
`long_digit_c0`: exactly one textual replacement, asserted) and `c12_46_of_r` (the proof of `c12_46_holds'` with
`smooth_big_c0`). `Remaining9.c12_46_full` = `c12_46_of_r` fed by projections; `Remaining9.in59` uses it; then in
`remaining8_of_remaining9` both fields are filled by the prover's primed theorems as the blueprint says
(`c12_45 := c12_45_holds' R.in59 …`, `c12_46 := c12_46_holds' R.in59 …`). An auditor should check the three copied
proofs against their originals (the generator's replacements are the only differences).

Compiled first in `~/research/f12s-int8/` (with the prover's two files): Leaves 16:37:50–16:37:56, Big –16:38:01,
Remaining9 16:38:01–16:38:07 UTC, all exit 0, empty logs.

## 7. Build files

- `build-all.sh` (sha256 `87aafd9e…`): after `F12S.Remaining7`: `F12S.C55.Assembly2 F12S.Remaining8
  F12S.Smooth.Leaves F12S.Smooth.Big F12S.Remaining9`; `CheckSmooth` before `CheckAll`; expected axiom lines
  21 → 32. 99 → 105 files. `int-tools/toposort.py . --check build-all.sh`: 105 files, none missing, none extra, no
  order violation.
- `CheckAll.lean` (sha256 `4fa84859…`): `import F12S.Remaining9`; `#check` of `conj12_of_remaining8`, `…9`;
  `#print axioms` of `conj12_of_remaining8`, `conj12_of_remaining9`, `C55.c12_55_holds'`, `Smooth.smooth_big`,
  `Smooth.c12_45_holds'`, `Smooth.c12_46_holds'`, `remaining8_of_remaining7`, `remaining8_of_remaining9`,
  `remaining9_of_remaining8`, `c12_55f_of_shapes`, `f62_of_units` (the lines of `int-tools/CheckInt8.lean` folded
  in, plus `remaining9_of_remaining8`): 32 lines. Doc comment "seven forms" corrected to ten forms.
  `int-tools/CheckInt8.lean` stays a tool outside the package (int-tools is not globbed by toposort/build-all).

## 8. Full rebuild (eventeo `~/research/f12s-int/`)

Sources by one tar stream at 16:38:32 UTC (`build-all.sh`, root `*.lean`, `WeylTop/`, `F12/`, `F12S/`, `Lumen/`,
`probe-tools/AxiomsY.lean`, `int-tools/toposort.py`, `int-tools/ivory-src8.sha256` = the 105 `.lean` files and
`build-all.sh` on ivory); `sha256sum -c` on eventeo all OK before the run and after it. Started 16:38:36 UTC with
`nohup setsid ./build-all.sh > run.log 2>&1 &`, PID 19728 in `build-all.pid` (script deletes `build/`, `logs-all/`).
**Result: 16:38:36–16:53:22 UTC, 105 of 105 files exit 0, no `sorry` in any per-file log, status 0; `CheckAll` 32 of
32 axiom lines exactly `[propext, Classical.choice, Quot.sound]`.** New modules: Assembly2 16:51:35–40, Remaining8
–16:51:45, Smooth.Leaves –16:51:51, Smooth.Big –16:51:57, Remaining9 –16:52:02, CheckSmooth 16:53:14–18. No build
fix needed. `build-all.log` copied back (142 lines, sha256 `8e91a532…`; the INT7 log kept as
`int-tools/build-all.log.prev8`). PID 19728 gone, no lean process of mine left (16:53 UTC). The director's hold file
`~/research/keep-up.f12s-int7` was present; not touched.

## 9. README

`int-tools/gen_readme9.py` (copy of `gen_readme7.py` with: chain to `Remaining9`; a CHANGE override for the
Remaining8/9 rows ("removed, NOT proved: `c12_55f`" / "narrowed in place"); the bare-projection sentence amended
(Remaining8 goes to Remaining3 directly); paragraphs on `c12_55f` (not proved, not used, `c12_55f_of_shapes`) and on
`c12_45r`/`c12_46r` (`smooth_big`); `c12_55_holds'` and `smooth_big` added to the proved statements (14 now; heading
"proved statements (discharged fields and the two round-5 results)"; the `smooth_big` label names the copy
`smooth_big_c0`); the assessment section now = DESIGN-ROUND5 §2.4 ranking for the 11 written hypotheses (ranks 2–12)
plus DESIGN-ROUND4 Part 1's per-field judgment for the 14 others; units Remaining8, Remaining9 listed as not yet
audited; the theorem-existence assert now handles primed names). Regenerated 16:53 UTC with status "built on
2026-12-20 16:38:36–16:53:22 UTC …; independent audit pending". README 167 lines, sha256 `b2fb9138…`. When the
audit lands, rerun `python3 -I int-tools/gen_readme9.py . "<status>"`.

## 10. Deviations in step 2

- The circularity workaround in `Remaining9.lean` (§6): three copied proofs (`long_digit_c0`, `smooth_big_c0`,
  `c12_46_of_r`) in namespace `F12S.Smooth` inside my file; plus helpers `Remaining9.c12_46_full`, `Remaining9.in59`.
- `CheckInt8.lean` not added to the build list; its lines folded into `CheckAll` (plus `remaining9_of_remaining8`).
- The "14 others" are described as "exact computations, or written results resting on a computation", with Round 4's
  judgment; Round 5 has no grouping of its own for them.
- Nothing pushed; nothing under `/tmp` on ivory; waits were done on eventeo (`timeout 280` until-loops), not on ivory.
