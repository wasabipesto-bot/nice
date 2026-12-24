# Audit of round 9 (`c12_62`), phase 1: reading audit

Auditor of round 9 (audit 14). Started 22:32 UTC 2026-12-23 (`date -u` at the first file check: 22:32:34); last
`date -u` before writing: 22:39:32 UTC. Nothing was compiled. Scripts and evidence are in `F12S/audit14-work/`.
No builder's file, sketch or package file was edited.

## Verdict

**No path to a wrong theorem (class A) was found in the legs in scope.** `Field62` is the package's field `c12_62`
word for word, with the same `Long`. Every compiled frozen statement matches the sketch text exactly, and in no
source file can a shadowing name change what it means. None of the 461 files in round 9's reading closure uses
`native_decide`, `axiom`, `sorry`, `implemented_by`, `extern`, `unsafe` or `csimp`. All regenerated data files
match the committed ones byte for byte. I found three B defects (all in drafts and check files) and several C
notes. The final link (`c12_62 := F12S.R9.c12_62_M3` in `Remaining15`) is checked by elaboration only once
`R9M3` exists, so phase 2 must see it compile.

Scope: L0–L5, L7, L8, L9, L10 (in scope since the director's note), L12 in part, `R9M3H`, the follow-on
`R9Follow65o` and `Remaining15n`, and the drafts in `pkg/`. L6's stream and `R9F_CasesOK`, L11, `R9E1Ledger` and
`R9M3` were read only for their interfaces.

## 1. The target type

- **The package's field.** `conj12s/F12S/Remaining11.lean:79` (namespace `F12S`) reads
  `c12_62 : ∀ m x, 10 ^ 9 ≤ m → 1 ≤ x → x < m → Nat.Coprime x m → ¬ Long (m + 1) x`.
- **`Field62`.** `R9Defs.lean:30–31` has the same text. Its only free constant is `Long`. In the whole scanned
  closure (847 Lean files: r6, r7, r8 and r9 sources, layer I, and the package's `F12S`, `Lumen`, `WeylTop` and
  `F12`) the one declaration named `Long` is `F12S.Long` (`conj12s/F12S/Defs.lean:69`). Inside
  `namespace F12S.R9` it resolves to that declaration. There is one definition, not two look-alikes.
- **Copies are byte-identical** (sha256):
  - `r9-work/src/R9Defs.lean` = `sketch/round9/R9Defs.lean` (`1f2105c4…`).
  - The four layer-I copies `LayerSin`, `Base`, `C62Check` and `Row62` = `sketch/layerI/` (`6dc6ae9b…`,
    `c421ff9b…`, `4f34848e…`, `42bbb85b…`).
  - `R8Defs` and `R8SDefs` = `sketch/round8/` (`977d96dd…`, `4c5ee6fd…`).
  - On eventeo, 457 sources in `~/research/f12s-r6/src` are identical to ivory, with 0 differences
    (`audit14-work/eventeo-sha.txt`).
- **Field lists** (`audit14-work/fields.py`):
  - `Remaining15` (16 fields) = round 8's `Remaining14` (17 fields) minus `c12_62`, each field's text verbatim.
  - The `c12_62` field hash is the same in `Remaining11` and `Remaining14` (`d2e2a0ac1e01`).
- **Where the type is checked.**
  - `Remaining15.lean` assigns `c12_62 := F12S.R9.c12_62_M3` against `Remaining14`'s field. Elaboration
    therefore checks `Field62` against the package type by definitional equality.
  - The design's `R9Probe` checked the same thing in the designer's directory.
  - No compiled round-9 check file restates it (see B1).

## 2. Frozen statements

- **Statement text** (`audit14-work/stmts.py`, comments stripped, whitespace normalised). These are IDENTICAL to
  `R9Layer`: `masterTL`, `master_agg`, `series_U2`, `split_TL`, `round_caps`, `short_line`, `fej_alias`, `elim9`,
  `zero9`, `recover`, `tent_shift`, `u0_coprime`, `lemmaT`, `unit_arcs`, `two_shift`.
  - Not present yet: `phase_main`, `small4_not_long`, `c12_62_of_ledger`.
  - I read the binder order and implicitness of each by eye: they are the same.
- **The opened namespaces differ by file** (e.g. `R9A1Master` also opens `F12S.R6`, `R9C1Fej` opens `WeylTop`).
  - Lean resolves a name in the current namespace prefixes (`F12S.R9.X`, `F12S.X`) before opened namespaces. So
    I listed every declaration in the closure whose last component is an identifier of the frozen texts
    (`audit14-work/shadow.py`, `decls.json`).
  - None lies in `F12S`, `F12S.R9` or any opened namespace other than the intended one. `Hs` and `Ycoef` exist only
    in `F12S.R8`, `HZ` and `Long` only in `F12S`. Identical text therefore means the same constants in every file.
- **Forms with `_H` and primes.**
  - `masterTL_H` and `master_agg_H` (hypothesis `NMExpansion`) are discharged in the same file by track N's
    `nm_expansion` (`R9A1Master.lean:256–278`).
  - `short_line_H` (hypothesis `l8_SplitTL`) is discharged by `split_TL` (unprimed `short_line`).
  - No primed round-9 statement exists.
- **The E1 chain.**
  - `l12_ShortLine`, `l12_PhaseMain` and `l12_TwoShift` are the frozen types written as Props.
  - `R9CheckL12` and `R9CheckL8` restate the frozen binders verbatim and discharge them by the documented
    one-liners. The builders' logs show these compiled.
  - `R9M3H.c12_62_M3_of` names every remaining hypothesis (D3, B4, C6, and the round and case fields of the ledger).
  - `R9E1Ledger` adds one decidable hypothesis, `hcap` (the last round's caps ≤ `l6_capT`), which `l6_cover`
    needs. It is a fact about the data, not mathematics.

## 3. Statement meaning (limited, see "Not read")

- I checked the side conditions of the design's §2.3 against the Lean hypotheses for the statements E1 uses.
- The boundary values are as the text states:
  - `Field62`: `10^9 ≤ m`;
  - `Small4`: `≤ 24`, `≤ 8`;
  - `D4`: `2048·(24²+2)² = 684,204,032 ≤ 10⁹`, used as `≤ m` (`R9D4Small.lean`);
  - `u₀` uses `Int` division and remainder, with `.toNat` applied after `% r` with `r ≥ 1`, which is
    non-negative.
- No vacuity found: `Case62` quantifies over all admissible `uR`, `D1R`, `KR` (`Row62.lean:562`).
- For E1 the chain is sound whatever the meaning, because every link is a Lean theorem whose conclusion is
  consumed exactly.
- The written texts (TL, C12.60, XII15) were NOT read, so whether the Lean statements are the text's statements
  is not established here.

## 4. Numeric data and checkers

- **L6 (interface).**
  - `R9F_C62` is a Mathlib-free copy of layer I's checker. `R9F_C62Link` proves `l6_check62 = check62` by a chain
    of `rfl` and `rw` links.
  - `l6_case_of_okF` applies layer I's proved `case62_of_check`.
  - Each case file proves `l6_allF l6_chunk_NNN = true` by `decide +kernel` on the same constant that
    `R9F_CaseList` concatenates. The kernel checks the data itself, not a copy.
- **L9.**
  - `l9_roundOK_sound : l9_baseOK b → l9_roundOK b d → (l9_toRound d).OK` concludes the frozen `Round62.OK`.
  - The data are checked by `decide +kernel` in `R9F_RoundBase`, `R9F_RoundRun0…3`, on `l9_base` and `l9_rd0…3`,
    the very definitions in `R9F_RoundData`.
- **L10.**
  - `P62.progs_ok : ∀ t ∈ progs62, t.OK` concludes the frozen `Prog62.OK` through `prog62_ok_of_check`.
- **Regenerated data** (niced, under ivory's rules, in `audit14-work/regen/`). All match the committed files
  byte for byte:
  - `genRounds.py` (1 s): `R9F_RoundData.lean` matches (`3f3eaee5…`). Last-round caps 24, 16, 12, 8, 6, 4, 3, 2,
    1 for (1, N), N = 1…9; 0 for (1, 10); 1 for (2, 1). These are equal to `l6_capT`.
  - `gen62.py` (76 s): all 354 `R9F_Case_*` and `R9F_CaseList` match. Python finds no failure; the worst case is
    984,061 ppm at (1, 1, 1, 0).
  - `genprog62.py`: `R9D3Data`, `R9D3Rows` and `R9D3Tab_0…3` match. The plateau margins are about 1·10⁻⁵.
- **Forbidden constructs.** The grep over r9 src, the R8N, R8S and R6 sources, layer I and the Lumen modules used
  finds no `native_decide`, `ofReduceBool`, `implemented_by`, `extern`, `unsafe`, `csimp`, `axiom`, `sorry`,
  `admit` or `opaque` outside comments.
- **Axiom logs read on eventeo** (L1–L5, L7, L8, L9, L12, `R9CheckM3H`): each is `[propext, Classical.choice,
  Quot.sound]` or a subset (`audit14-work/eventeo-checklogs.txt`).

## 5. Options and environment

- **`autoImplicit`.**
  - `compile.sh` passes no options and no file sets `autoImplicit`, so it is on.
  - Every identifier in the frozen statements is bound (`audit14-work/unbound.py`, list read by eye).
  - `c12_62_M3 : Field62` has no free names, so an auto-bound name could only generalise an intermediate
    hypothesis, never the final theorem.
- **`set_option`.** Only `maxHeartbeats`, `maxRecDepth` and linters are set. There are no `notation`, `macro`,
  `instance`, `attribute` or `variable` declarations in r9 sources. `R6Check69SoundA` and `R8SCheckSoundC` define a
  tactic macro `qpos` (round 6 and round 8, tactic only).
- **`leanpath.txt`.** It lists the same directories on eventeo for `f12s-r6` and `f12s-int`. None of them holds a
  `Base`, `Row62`, `LayerSin`, `C62Check`, `R9Defs`, `Arc`, `Windows` or `Address` `.olean` that could shadow
  `build/`.
- **Duplicates.** Within r9 the only duplicate names are the identical layer-I copies (sketch vs src). The `l6_`
  names are copies with links proved, so they are not assumed equal.

## 6. Reused layers

- `R8NTent` (`alias_sum`, `Ycoef_bounds`, `Ycoef_hasSum`, `xw_evenW`, `yw_evenW`), `R8NPorts` (G1–G4) and
  `master_SL` are IDENTICAL to `sketch/round8`.
- `master_alias` matches the type requested in `design9-work/R9ReqN.lean` (first lines read).
- Round 9 uses none of `spacing_of_not_branch1`, `loss_le`, `nb_row_sound` (primed or unprimed); `R8NSpacing`
  and `R8NB` are not imported.

## L10 deviation (director's note)

- **The copies in `R9D3Master` are proved in the file** (no `sorry`) in namespace `F12S.R6` under the names
  `l10_SideOK9`, `l10_lift_bound`, `l10_window_trim`, `l10_master_gen9`.
- **They differ from round 6 only as declared** (`audit14-work/cmp_d3master.py`):
  - `16000000` is replaced by `1000000000`.
  - `master_gen` drops `(hA : Adm m)`. Round 6's proof of `master_gen` never uses `hA`: it appears only in the
    signature, `R6Line.lean:16`.
  - `SideOK` becomes `l10_SideOK9`.
- `two_shift` keeps the frozen type.

## Follow-on

- `Field65oSmall` is `Lumen.UnitPairs.Ordinary` (`Lumen/Shifts.lean:61`) with `m < 10 ^ 9` added and nothing else.
- `small_of_c12_65o` is a bare re-application (definitional), so "nothing is strengthened" holds.
- In `Remaining15n`, only `c12_65o` → `c12_65oS` changes; the other 15 field hashes are equal.

## Findings

### A

None.

### B

- **B1. `R9CheckM3.lean` does not check the target type** (line 5: `example (R : F12S.Remaining11) : True :=
  trivial`). It should state `example (R : F12S.Remaining11) : Field62 := R.c12_62` and the field's text
  `:= c12_62_M3`.
- **B2. `pkg/build-all.sh` tests only `R9CheckM3:1`.** The headline `F12S.conj12_of_remaining15` has its axioms
  printed in `F12S.Remaining15`'s log, but no test reads them. Rounds 7 and 8 put their headline into
  `R7CheckAll` and `R8SCheckAll`. Add an `R9CheckAll` (or similar) with `conj12_of_remaining15`,
  `remaining15_of_remaining14` and `c12_62_M3`, and count it in `AXCHECKS`.
- **B3. The `R9M3.lean` draft cannot compile as written:**
  - its L9 import is a comment, while L9 exports `l9_rounds` and `l9_rounds_ok` from `R9F_RoundLedger`;
  - it imports `R9C6Phase`, which does not exist (L11 has `R9C6Phase1…13`).
  - `build-all.sh` and `MANIFEST-R9.txt` (WAITING section) still lack the L9 modules, `R9C1Fej`, `R9C5Tent`,
    L11 and `R9Follow65o`.

### C

- **C1.** `R9F_CasesOK.l6_mem` uses the `decide +kernel` pattern that failed in the builder's own probe
  (`R9F_ProbeK:32`, "failed to synthesize Decidable"). Expect a compile failure. It is fixable without touching a
  statement. Leg in work.
- **C2.** `R9D3Master` declares its copies in `F12S.R6` (they have the `l10_` prefix, so nothing clashes).
  Moving them to `F12S.R9` would be cleaner.
- **C3.** The README draft's wording follows the rule ("replaced by its numeric ledger: built, not audited";
  "a Lean check of the assembly, not a Lean proof"; "16 hypotheses remain"). Its condition "may be used only once
  `R9M3` has run" stands.
- **C4.** The plateau margins of the progression tests are about 10⁻⁵. Lean checks them exactly; this is noted
  only for robustness.

## Not read

- The proof bodies of the analytic legs: `R9B2SplitA`, `R9B2Split`, `R9B4Line*`, `R9C1Fej`, `R9C5Tent`,
  `R9D2Arcs`, `R9D3Shift`, `R9D3CheckSound`, and the `R9F_RoundSound*` bodies apart from the top-level theorem.
- The L11 files; `R8NMaster`, `R8NExpand`, `R8NYw` beyond their statements.
- The written texts (two-lifts PROOF.md, C12.60 NOTES, XII15 Lemma T).
- The round-6 and round-8 track-S files (covered by their own audits).

## For phase 2 (eventeo, rebuild from empty)

1. `F12S.Remaining15` compiles: this is the definitional-equality check of `c12_62_M3` against the field.
2. `#print axioms` for `c12_62_M3`, `conj12_of_remaining15`, `conj12_of_remaining15n`, `c12_65o_of_small`,
   `l6_cases_ok`, `l6_cover`, `l9_rounds_ok`, `P62.progs_ok`, and `two_shift`, `phase_main`, `l10_master_gen9`.
3. Compile a check file opened exactly as `R9Layer` (`open Real Finset F12S F12S.R8`) with
   `example : <frozen type> := @thm` for all 18 statements, ideally with `set_option autoImplicit false`.
4. The kernel evaluations (354 cases, 4 rounds, the tables) re-run from empty in the rebuild, not reused
   `.olean` files.
5. `R9F_CasesOK` (C1) and `R9M3` (B3) compile.
6. No `sorry` warnings in any log.

Nothing of mine is running on ivory or eventeo.

# Phase 2: rebuild from empty and the auditor's own checks (written 2026-12-24T02:01:18Z, `date -u`)

**Verdict: yes. The package's hypothesis `c12_62` may be replaced by `F12S.R9.c12_62_M3`.** It has the field's
exact type, it has no hypotheses, and it depends only on `[propext, Classical.choice, Quot.sound]`. It compiled
from an empty build in the auditor's own tree, and no source needs a change. The wording rule for the package
still holds: it is a Lean check of the assembly of conjecture 12, not a Lean proof of conjecture 12.

## The rebuild

- **Where and when.** eventeo, `~/research/f12s-r9-audit/`. Driver PID 137065, run 00:04:30 to 01:52:43 UTC,
  `DONE2` = `status 0`. The log is copied to `audit14-work/phase2-driver.log`.
- **Order.** 595 entries (`audit14-work/stage/order.txt`). The closure of `R9M3`, `R9CheckM3`, `R9CheckFrozen`,
  `R9CheckAllA`, `R9CheckL11`, `R9M3H*`, `R9CheckM3H*`, `R9Follow65o` and `R9CheckFollow65o`, plus my
  `AuditR9`.
- **Taken over: 140 modules.** Their `.olean` files were copied from `~/research/f12s-r8-audit/build`, which
  that auditor rebuilt from empty with status 0. Each was copied only after the driver re-checked that the
  source sha256 there equals ours.
  - Covered: the package to `F12S.Remaining11`, Lumen, WeylTop, F12, `Generated`, and round 6's
    `R6Base`, `R6LayerDefs`, `R6LedgerDefs`, `R6Enc`, `R6EncSound`, `R6Trap`, `R6Arith`, `R6Costs`, `R6Zero`,
    `R6Master`, `R6Split`, `R6Line`, `R6Joint`, `R6Row`, `R6Diag*`, `R6Final`.
  - The full list is in the log (`TAKEN` lines).
- **Compiled from source: 455 modules, every one exit 0.** This includes every `R9*` module, every track-N `R8N*`
  module round 9 imports, every `R8S*` module, `R6Check69`, `R6Check69SoundA/B/C/T`, and the 354 case files.
  - The 376 Mathlib-free modules ran outside the lock in a 4 GB scope.
  - The 79 Mathlib modules ran in lock batches.
- **Elaborated again with `-D autoImplicit=false -D relaxedAutoImplicit=false`: 72 hand-written files, every
  one exit 0.** These are all hand-written `R9*` files, the layer-I copies, the `R8N*` files in the closure, and
  `AuditR9`.
- **Logs.** 527 `exit 0` lines and no other exit. No module was skipped or missing. No `SORRY` flag, and no
  log contains "error" or "sorry".
- **Peak memory.** `R9F_C62Link` 9,282 MB and `R9F_CasesOK` 8,935 MB. The first is over your 9 GB guideline;
  it is a single process.
- **Forbidden-construct grep** over all 595 sources: no hits (`native_decide`, `ofReduceBool`,
  `implemented_by`, `extern`, `unsafe`, `csimp`, `axiom`, `sorry`, `admit`, `opaque`, `trustCompiler`).

## The auditor's check file `AuditR9.lean` (sha256 `e4c62fc689d4b26a…`), compiled exit 0 with `autoImplicit` off

- **The field written out by hand** (`∀ m x : ℕ, 10 ^ 9 ≤ m → … → ¬ F12S.Long (m + 1) x`) is proved by the bare
  term `F12S.R9.c12_62_M3`.
- **`#check`** gives `F12S.R9.c12_62_M3 : F12S.R9.Field62`.
- **`audit_field_eq : Field62 = <hand-written type>`** holds by `rfl`.
- **`{ R with c12_62 := c12_62_M3 } : F12S.Remaining11`** compiles, and so does the reverse read
  `R.c12_62 : Field62`.
- **All 18 frozen statements** pass. My generator (`audit14-work/gen_audit.py`) took their text from
  `sketch/round9/R9Layer.lean` and `R9Final.lean`, with the sketch's opens, and checked each as
  `example : ∀ <binders>, <conclusion> := @thm`. This covers `phase_main`, `small4_not_long` and
  `c12_62_of_ledger`, and is independent of the builder's `R9CheckFrozen`.
- **`#print axioms`** gives `[propext, Classical.choice, Quot.sound]` for: `c12_62_M3`, `audit_c12_62_hand`,
  `audit_assign`, `c12_62_of_ledger`, `ledger62`, `phase_main`, `two_shift`, `short_line`, `round_caps`,
  `split_TL`, `series_U2`, `masterTL`, `master_agg`, `fej_alias`, `tent_shift`, `unit_arcs`, `lemmaT`,
  `u0_coprime`, `l6_cases_ok`, `l9_rounds_ok`, `P62.progs_ok`, `l10_master_gen9`, `audit_follow_rebuild`.
  `small_of_c12_65o`, `audit_follow_weaker` and `c12_65o_of_small` give `[propext]`.

## The points (a) to (d)

- **(a) L11.**
  - `phase_main` has the frozen type (above).
  - `R9C6Phase.lean:202` reads `phase_main := phase_main_H (fun hm t => tent_shift hm t) series_U2.2.2.1 …`.
    `hC5` is discharged by the compiled `tent_shift` and `hK` by the third conjunct of the compiled `series_U2`.
    Both have the frozen types checked above, and no hypothesis is left.
- **(a) The final assembly.**
  - `R9M3.lean` (`e201767de8f2abbc…`): `c12_62_of_ledger hL` is `l12_c12_62_of_ledger` applied to `two_shift`,
    `short_line` and `phase_main`, and `c12_62_M3 := c12_62_of_ledger ledger62`.
  - `R9E1Ledger.ledger62 : Ledger62 l9_rounds l6_cases P62.progs62`: every field is a compiled theorem
    (L9 rounds and links, `l6_cases_ok`, `l6_cover_l9`, `P62.progs_ok`, `P62.progs_all`).
- **(a) L10's copies** are proved in `R9D3Master.lean`, not assumed. Phase 1 showed that their statements differ
  from round 6's only as declared. Their axioms are standard.
- **(a) The repaired drafts.**
  - B1: `R9CheckM3` now states the reverse read and the assignment.
  - B2: `R9CheckAll` (39 axiom lines, including `conj12_of_remaining15`) is counted in `build-all.sh`
    `AXCHECKS`. It is NOT compiled here, because it needs `F12S.Remaining15n` in the package.
  - B3: `R9M3` compiles.
  - C1: `R9F_CasesOK` compiles.
- **(d) The follow-on.**
  - `Field65oSmall` is the package's `c12_65o` (`Lumen.UnitPairs.Ordinary`) with only `m < 10 ^ 9` added.
  - `small_of_c12_65o : Ordinary → Field65oSmall` compiles, so the narrowed hypothesis is implied by the old one
    and is therefore no stronger.
  - `c12_65o_of_small` rebuilds `Ordinary` from `c12_62_M3` and the narrowed field (`m = 10⁹` falls on the
    `c12_62` side).
  - Adopting `Remaining15n` in a later round therefore cannot make the package claim more than before: it
    replaces a hypothesis by a weaker one and keeps it a hypothesis.
  - The drafts `pkg/F12S/Remaining15.lean` and `Remaining15n.lean` need round 8's `Remaining14` (and, through
    it, `Remaining13`) in the package. They cannot compile now. I read them: field lists verbatim, as in phase 1.

## Integration

- **Hash list diff: empty.** The integration builder's 433 provisional copies (425 in `conj12s/R9/`, 8 in
  `conj12s/R8N/`) each have a sha256 equal to the audited source and to `pkg/MANIFEST-R9.txt`. Every manifest
  module except `R9CheckAll` was rebuilt here.
  - The 39 manifest modules not in those two folders are rounds 6 and 8 modules (`R6*`, `R8S*`) that belong to
    those rounds' integration. Their audited hashes are also equal.
- **The list to copy byte-identical** is `F12S/audit14-work/AUDITED-SHA256.txt` (455 lines, sha256 of the list
  `9a61b61adab47efa…`): the sources compiled from source in this rebuild. The 140 taken-over modules are the
  package's own and round 6's, unchanged.
  - Leave out of the package build: `R9CheckFollow65o`, `R9Follow65o` (until `Remaining15n` is adopted),
    the `R9M3H*`/`R9CheckM3H*` forms, and my `AuditR9`.
- **No source needs a change.** Cosmetic only: `R9M3.lean` line 3 still carries a comment "confirm the final
  module…", which is now stale.
- **Remains for the integration:**
  - compile `F12S.Remaining15` (and `Remaining15n` if adopted) after rounds 6 to 8 are integrated;
  - compile `R9CheckAll` (39 lines, standard);
  - run `build-all.sh`;
  - change the README wording only as the rule allows.

## Not covered

- The written texts (two-lifts PROOF.md §§1–5, C12.60 unit-arcs NOTES §§1–3, XII15 Lemma T): not read, here or
  in phase 1.
- The proof bodies of the analytic legs and of L11's 19 files: not read. Their correctness rests on the kernel
  check above.
- Whether each Lean statement is what the written text states: not established by me. The design's §2.3 tests
  are the builders' and the designer's.
- The `.olean` files taken from the round-8 audit tree: trusted as that audit's rebuild, with source hashes equal.
