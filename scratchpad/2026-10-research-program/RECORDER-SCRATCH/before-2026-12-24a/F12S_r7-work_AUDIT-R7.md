# F12S round 7 (`c12_63i` derived from `c12_67`, `c12_68` and a numeric ledger): independent audit, phase 1 (reading)

Phase 1 written 2026-12-23 by an independent auditor working alone; first `date -u` of this audit 19:58:47 UTC,
file finished at 20:05:12 UTC (`date -u`, same call as the write of that stamp). I built none of the audited files
and edited none. Nothing was compiled. eventeo was touched by ONE ssh call (20:00 UTC) that ran only
`cd ~/research/f12s-r6/src && sha256sum R7*.lean`. Evidence in `F12S/audit12-work/`: `eventeo-r7-sha.txt`,
`ivory-r7-sha.txt`, `eventeo-sorted.txt` (58 vs 58 files), `far.py` (exact far-test margins), `r12-struct.txt`,
`r13-struct.txt`, `inth-struct.txt` (structure diffs).

## 0. Verdict of phase 1

**No defect found that could make `F12S.R7.c12_63i_M3 : Field67 → Field68 → Field63` typecheck while the
mathematics is wrong**, subject to phase 2 (rebuild from empty, `#print axioms`) and to round 6's own audit (its
222-module closure, incl. `R6Tables69`, which is still not on ivory: round 6's D1). The structural fact is the same
as in round 6: once `R7M3` compiles, `c12_63i_M3` is a term whose only hypotheses are `Field67` and `Field68`; every
corrected statement, soundness lemma and kernel check in between is then necessarily discharged. What a compile
cannot check is (a) that `Field63/67/68` are the package's fields and that nothing else of the record is used,
(b) the trusted base, (c) the documentation. (a) and (b) hold on reading; (c) has defects (§7). Five defects, all in
documentation, the build script and the manifest's bookkeeping; none in the Lean of the chain.

Wording: after a clean phase 2 and round 6's M3, "`c12_63i` is derived in Lean from `c12_67`, `c12_68` (which stay
hypotheses) and a kernel-checked numeric ledger". It is not a proof of C12.63 (i) from first principles, and the
package stays "a Lean check of the assembly, not a Lean proof of conjecture 12" (18 hypotheses).

## 1. The statement and the derivation — HOLDS

- **Field types.** `Field63`, `Field67`, `Field68` (`src/R7Defs.lean` l. 33–48) are character-for-character the
  types of `Remaining11.c12_63i` (l. 81–82), `c12_67` (l. 57–59), `c12_68` (l. 62–65) of
  `F12S/conj12s/F12S/Remaining11.lean` (sha256 `0a16a7e2…`, as `R7Link` cites). Definitional equality is
  elaborator-checked three times: `R7CheckM3H.lean` (`{ R with c12_63i := c12_63i_M3_of69 … R.c12_67 R.c12_68 } :
  Remaining11`, compiled per NOTES-G), `R7Link.lean` (`link63`, `link63'`, `link67`, `link68`: round 7's own link
  file after the split; compile NOT recorded in any note, see D2), and the draft `Remaining13.lean` itself
  (`c12_63i := F12S.R7.c12_63i_M3 R.c12_67 R.c12_68` into `Remaining12`).
- **Only `c12_67`, `c12_68` are used.** Grep of the 44 manifest files for `c12_*`, `Field*`, `Remaining*`: the only
  field types used are `Field63/67/68`, `Field69big` (an internal intermediate, not a hypothesis of the final
  theorem); `Field69` appears once, in a comment; no `Remaining*` is imported. `c12_63i_M3`'s type has exactly the
  two arguments. In `Remaining13` they are passed as `R.c12_67`, `R.c12_68`, the structure's own fields (no
  differently quantified copy).
- **Circularity: none.** `c12_63i` is never an input (it occurs only as the name of the target). The written
  proofs of C12.67 (`niceness-conjectures/contrib/lumen/phase-box/PROOF.md` l. 6–15: "uses C12.66 … No upper bound
  on m"; it cites SL only for the test SL (6),(7)) and C12.68 (`box-descent/PROOF.md` l. 4–36, m ≥ M, no upper
  bound, cites SL for (6),(7)) and NB (`nonunit-box/PROOF.md` l. 29–63: SL §§1–2 "at step one", (6),(7)) cite SL's
  formulas, not C12.63 (i)'s conclusion; I read their headers and every SL/C12.63 mention, not the full proofs.
  Neither field, as stated, contains `c12_63i`: `c12_68` concludes `InTable`, `c12_63i` concludes `ElevenT`;
  PG above 10⁹ (the Lean part) is what bridges them.
- **The argument.** `c12_63i_of` (`R7Assembly.lean` l. 17–48) is `Lumen.Dyadic.from_table` restricted to m ≥ 10⁹:
  `c12_67` gives (Q, A, τ) with g ∣ τ, g ≤ |τ| ≤ 300g; τ = g·u gives 1 ≤ |u| ≤ 300, u ≠ 0; `c12_68` gives `InTable`;
  `Field69big` gives (g, Q, |u|) ∈ `ElevenU`; `decide` maps `ElevenU` to `ElevenT` with τ = g·u. Correct.
  `Field69big` (PG above 10⁹ with the residual triples excluded) is then proved from `Ledger63'`
  (`R7Field69big.lean`, `R7Final.lean`) by the chain of design §2.4, line by line as written: stage 1→2 by
  `resid9` (if (g,Q,t) ∈ ResidU) or `complete` + A1 `step_dvd` (l. 93–108); stage 2→3 by `row_soundM M9` or
  round 6's `row_sound'` (valid for every m ≥ 16·10⁶); stage 3→4 by `cover` with 1 ≤ ρ (`rN_pos`) hence 1 ≤ cap;
  stage 4 by B4 `line_excludesM` at 16·10⁶ (round-6 retests, through the copy `line_okM_16F`) or at M9 (round-7
  retests), or parity `no_4_4_4_8`.
- **Ledger fields, one sentence each** (all decidable facts about explicit data; none restates the conclusion — the
  conclusion `ElevenU` appears only inside `Complete` as "no row needed"):
  `rows_ok` — each of round 6's 199 decoded rows satisfies the closed numeric `Row.OK` (N1–N7 at 16·10⁶);
  `complete` — every `InTable` quadruple outside eleven ++ residuals and not excluded by the step divisibility has
  a row (round 6's `Complete`); `lines_ok` — each of the 22 round-6 retests satisfies the closed numeric `Line4.OK`;
  `rows9_ok` — each of the 5 rows at 10⁹ satisfies `Row.OKM M9` (N1 with `SideOK` at 16·10⁶, N2/N3/N5/N7 with Z₀,
  S, b₀, the elimination bound at 10⁹, N4/N6 M-free); `resid9` — each `InTable` quadruple whose triple is in
  `ResidU` has a row in `rows9` with the same (g, d, Q, t) (proved by case analysis in `R7Resid9`, not data);
  `lines9_ok` — each of the 6 retests satisfies `Line4.OKM M9`; `cover` (`Cover63'`) — every survivor with cap ≥ 1
  of every row of `rows ++ rows9` is (1, −N), N ≥ 1, and each 1 ≤ ρ ≤ cap is a retest of `lines` or `lines9` with
  the same (g,d,Q,t,N,ρ), or the row is (4,4,4,8).
- **Rule-5 change `Cover63'`/`Ledger63'`** (`R7Defs` l. 183–197): the guard `1 ≤ e.1.cap D →` is exactly round 6's
  `lines_cover` guard; it costs nothing in the chain because stage 3 supplies 1 ≤ ρ ≤ cap (`R7Field69big` l. 47–48).
  Valid. The frozen `Cover63`/`Ledger63` are kept and unused.

## 2. The scale change — HOLDS

Every place the scale enters, read in the definitions and the checker:
| piece | Prop (`R7Defs`) | checker (`R7Check69M9`) | soundness |
|---|---|---|---|
| N1 `SideOK` | `Row.sideM`: `SideOK` at 16·10⁶ (round 6's) | `sideOK` (D's, unchanged) | reused |
| Z₀ = ⌊M/e₊⌋ | `Row.Z₀M M` | `Z0M Mc` | `Z0M_eq` (SoundA l. 20) |
| 2·I₀² < Z₀ | `Row.sideM` | `Nat.blt 2048 (Z0M Mc r)` | `n12M_sound` |
| root/log certificates iZ, A1, V3, lZ | through Z₀ in `chordsM`, `costsM`, `budgetM` | `forceN (Z0M Mc r) (certOK r)` | `n12M_sound` (`N12M`) |
| N2 S, b₀ | `Row.constsM M` | `n12OKM` with `Mc` | `n12M_sound` |
| N3 chords | `Row.chordsM M` (Z₀M) | `n3OKM Mc` | `n3M_sound` |
| N5 budget + tail | `Row.costsM M`, `Row.budgetM M` | `n5OK` (M-free; sees Z₀ only via the certificates) | `budget_soundM`, `tail_soundM` |
| N7 elimination `< M` | `Row.elimM M` | `elimOneM Mc` | `elimOneM_sound`, `n7M_sound` |
| retest S, b₀, off-line extra e·r/M | `Line4.OKM M` | `checkLineM Mv` (N2, `fd < fn·Mv`, cJ, cI) | `line_okM_of_check` |
| N4 classes, N6 lines/far | `r.classes`, `r.lines` (M-free) | `n4OK`, `n6OK` | round 6 |

- `row_okM_of_check` (`R7Check69M9SoundJ` l. 88–113) is stated for every `Mc ≥ 16·10⁶` and concludes
  `Row.OKM Mc (decode pp r) r.surv`; `rows9_ok` (`R7Rows9Ok` l. 29–44) instantiates it at `Mc9`, rewritten to
  `M9` by `Mc9_eq : Mc9 = M9 := rfl`. `row_soundM` (`R7RowM` l. 75) takes `16000000 ≤ M`, `M ≤ m`,
  `Row.OKM M`; `master` is used at m ≥ 16·10⁶ (l. 83–89), unchanged. `fixed_lineM`/`line_excludesM` (`R7LineM`
  l. 108, 566) likewise. Truncated `Nat.sub (fn·Mc) fd` cannot make N2 pass vacuously (0 on the right makes the
  check fail, and `sideOK` gives 2fd < fn·16·10⁶ ≤ fn·Mc anyway).
- Soundness of the whole chain does not depend on whether 16·10⁶ was replaced in the "right" places: every
  `…M` predicate reaches the conclusion only through the Lean-proved `row_soundM`/`line_excludesM`; a wrong
  split could only make a check fail, not make a false statement provable.
- **`R7Data9Eq`**: `pp9_eq : C9.pp9 = R6.C69.pp69`, `cls9_eq : C9.cls9 = R6.C69.cls69` by `decide +kernel`;
  `pp9_facts := pp9_eq ▸ pp69_facts`, `cls9_cert := pp9_eq ▸ cls9_eq ▸ cls69_cert` (`R7Rows9Ok` l. 23–24). The other
  shared data of `R7Data9` (`sq9`, `sq64_9`) and the 9 tables of `R7Tables9` have their own kernel checks
  (`R7Tabs9A/B`: `sqOK`, `sq64OK`, `tabOK` ×9). `R7Data9`/`R7Tables9` contain only `def`s (grep: 341 + 9
  definitions, no other keyword).
- **Five and six.** Five rows = the three residual triples of `ResidU` × their d-values in `rowTbl`: (3,1,6) at d = 3;
  (4,1,6) at d = 4, 8; (9,4,3) at d = 9, 27 (`R7Resid9` l. 66–86; the (6,12) clause of `InTable` is excluded since
  its Q = 6). That they are ALL is a Lean theorem (`resid9_holds` quantifies over every `InTable` quadruple), not
  a data claim. Six retests = (4,4,3,6), (4,8,3,6), (4,8,4,8) on the line (1, −1) at r = 1, 2, the r ≤ 2 diagonal
  cases that round 6 covered by PG §5 below 10⁹ (design §1.4); r ≥ 3 stays with round 6's 22 retests. That they
  suffice is decided by the kernel on round 6's survivor table (`cover63_rows69`, `R7Cover` l. 81) and on the five
  rows (`h9_rs9`, `R7Rows9Ok` l. 50; all five rows have `surv := []`, so it is trivial there), tied to the real rows
  by `hrs : rs.map survData = survData69` (round 6). A missing case shows as a failed check, not as a wrong theorem.
- **Tightest margin** (row (4,4,1,6), `row9_2`): the far test `Row.lines` conjunct 1,
  10/(3π³·min(h,c)·33²) < μ, decided by `farOK` (`R6Check69` l. 370–373) in exact rationals with
  1/π³ ≤ piDen³/piLoN³ (π > piLoN/piDen, from Mathlib's `pi_gt_d20`) and 1/min = max(1/h, 1/c). The direction is
  right: a rational UPPER bound of the left side strictly below μ. My exact recomputation (`audit12-work/far.py`,
  μ = 32774080932086489/2⁶⁴): bound 0.00176284, μ 0.00177669, margin 1.385·10⁻⁵ = 0.78 % of μ (the manifest says
  .000014, 0.8 %: agrees; the design's "0.6 %" is slightly off, remark R3). μ in turn is admitted only through N5
  (`budgetM`, exact, with rounded-up tables) — no floating point anywhere in the kernel's path. Margins of the other
  four rows: 71 %, 15 %, 57 %, 95 %.

## 3. Vacuous checks and trusted base — HOLDS (pending phase 2's `#print axioms`)

- Grep of all 44 manifest files (incl. `gen/lean/R7Data9.lean`, `R7Tables9.lean`) for `sorry`, `admit`, `axiom`,
  `native_decide`, `ofReduceBool`, `trustCompiler`, `unsafe`, `implemented_by`, `extern`, `opaque`, `partial`,
  `macro`, `elab`, `syntax`, `notation`, `instance`, `local`, `attribute`, `@[`, `autoImplicit`: no hit in code
  (one comment "notation for the real parameters", `R7CheckLine9Sound` l. 88; "no `sorry`" in `R7Defs`' header).
  `set_option` only `maxRecDepth`, `maxHeartbeats` (0 in generated rows/data, 400000/1000000 `in` single
  theorems), and linters: harmless.
- Vacuity: `Cover63'` over `rows ++ rows9` uses exactly the lists of the ledger (no `List.all` over a shorter
  list); `getD 0` for a missing direction gives cap 0, which the guard skips and which stage 3 can never reach
  (it supplies 1 ≤ ρ ≤ cap); empty ledgers are not constructible (design §2.3, and `resid9`, `complete` are
  Props over the package's `InTable`). `surv = []` for the five rows makes `row_soundM`'s conclusion
  `∃ D ∈ [] …` false: the row certifies a contradiction, as intended.
- `decide +kernel` (all decide `… = true` on closed Boolean terms; none adds an axiom): `R7Rows9_k` ×5 (p1:
  `tabsMatch`, `dirsEq`, `n12OKM Mc9`, `n3OKM Mc9`, `n7OKM Mc9`), `R7Rows9_k_n4` ×5 (`n4OK cls9`), `R7Rows9_k_n56`
  ×10 (`n5OK`, `n6OK`), `R7Tabs9A` 6 + `R7Tabs9B` 5 (`sqOK`, `sq64OK`, `tabOK` ×9), `R7Lines9_0` 4 + `R7Lines9_1` 2
  (`checkLine9` per retest), `R7Cover` 1 (`cover63_rows69`), `R7Data9Eq` 2, `R7Rows9Ok` 1 (`h9_rs9`): **41 in 21
  files**. The manifest's "45 in 23 files" counts four comment mentions (`R7Cover` l. 87, `R7Ledger` l. 34,
  `R7Lines9_0` l. 7, `R7Lines9_1` l. 7; remark R1, as round 6's R1).

## 4. Generated data — HOLDS

`gen63.py` = D's `gen69.py` with `M16` in the side conditions and `MC = 10⁹` in Z₀, T = fM − 1, S and the
elimination bound (l. 21–22, 157–165, 256); survivors are listed (l. 252–257), not dropped; caps are
⌊V²/μ²⌋ and re-checked by `lineOK` in the kernel. `split9.py` only re-cuts the emitted `check69M` theorem into
three conjunct-wise kernel files and `row9_k_ok` re-assembles exactly `check69M` by `simp only [check69M, …]`
(`R7Resid9` l. 31–49). `choices63.txt`: the five quadruples with the designer's parameters. Every emitted number
reaches the chain only through a kernel check of a checker with a Lean soundness theorem; no data choice can hide
a case, since the cases are enumerated by Lean theorems over `InTable` (`resid9_holds`, `Complete`) and by the
kernel-checked cover. Hashes of `gen63.py`, `emit63.py`, `split9.py`, `choices63.txt`, `genlines9.py`,
`port_line9.py`, `gen_remaining13.py`, `gen_build_all7.py` match the manifest; `gen_manifest7.py`
(`4bd7596e…`) and `gen_build_all7f.py` (`49272696…`) are named in NOTES-F, not in the manifest (remark R2).

## 5. Source of record — HOLDS

All 44 manifest hashes and line counts match ivory (42 in `src/`, `R7Data9`/`R7Tables9` in `gen/lean/`);
`MANIFEST-R7.txt` itself is `681bb80a…`, as NOTES-F. eventeo `~/research/f12s-r6/src/R7*.lean`: 58 files, all 58
byte-identical to ivory's 56 `src/` + 2 `gen/lean/` files; none only on one side. The first 222 rows of
`gen/manifest_R7M3.tsv` equal `manifest_R6M3_now.tsv` (name and hash): round 7 adds only its 44 modules to R6M3's
closure. `src/` files not in the manifest: `R7AxiomsB`, the 9 `R7Check*` files, `R7IntH`, `R7IntM3`,
`R7Link`, `R7Remaining13`; only `R7CheckRemaining13` imports one of them (`R7Remaining13`): no manifest file does.
The names `R7M3` assumes (`F12S.R6.C69.rows69`, `F12S.R6.rows69_ok`, `F12S.R6.completeOK_rows69`,
`F12S.R6.rows69_survData`) exist with those types in `r6-work/gen/lean4/R6M3.lean` l. 16–34 and
`src/R6Rows69All.lean` l. 18, 26.

## 6. Integration drafts — HOLDS for the Lean, DEFECTS D1–D4 in script and documentation

- `pkg/F12S/Remaining13.lean` (`d0fcf37d…`): its structure is `Remaining12`'s (r6-work `pkg/F12S/Remaining12.lean`)
  with exactly the `c12_63i` block removed (diff: that block and the name; 19 → 18 fields); `c12_67`, `c12_68` are
  still fields. `remaining12_of_remaining13` is 18 bare projections plus `c12_63i := c12_63i_M3 R.c12_67 R.c12_68`;
  `remaining13_of_remaining12` 18 projections; `conj12_of_remaining13 := conj12_of_remaining12_M3 ∘ …`, no other
  input. `src/R7Remaining13.lean` and `src/R7IntH.lean` carry the identical structure text.
- README draft: says "derived from `c12_67`, `c12_68` and a numeric ledger: built, not audited", "18 hypotheses",
  "not a Lean proof of conjecture 12", never "proved". But see D1, D3, D4.
- `build-all.sh` (`1a82a1c9…`): builds R6M3, `F12S.Remaining12`, `F12S.Remaining12M3` (round 6's D2 fixed), the 44 R7
  modules in manifest order and `F12S.Remaining13` (`bash -n` only, not run). See D2.

## 7. Defects, most serious first

Nothing found that could let `c12_63i_M3` typecheck with the mathematics wrong.

1. **D1 (documentation, link)** README draft l. 16–17 and `MANIFEST-R7.txt` l. 92–94 (audit item (4)) say the
   definitional link of `Field63/67/68` is "compiled both ways in D's `R6Link.lean`: `link67`, `link68`, `link63`,
   `link63'`". After the split (round 6's D3), `r6-work/src/R6Link.lean` holds only `link69`, `link69'`; the
   round-7 links are in `src/R7Link.lean`, which is in no manifest, no build list, and no note records its
   compile. Cite `remaining12_of_remaining13` (elaborator-checked) or `R7CheckM3H` (compiled), or add `R7Link`
   to the build.
2. **D2 (build script)** `pkg/build-all.sh` l. 67–74: the summary prints and tests only `CheckAll`'s 54 axiom lines
   (unchanged, no round-6/7 result in it). The axioms of `c12_63i_M3` (`R7M3` l. 22) and
   `conj12_of_remaining13` (`Remaining13` l. 131) land only in `logs-all/R7M3.log`, `logs-all/F12S.Remaining13.log`
   and are neither printed in the summary nor checked: the brief's "prints the axioms of round 7's results" is not
   met. Add those two logs to the summary with the same exact-match test.
3. **D3 (documentation)** README l. 13 asserts "standard axioms only" for a result (`R7M3`) that has never been
   compiled (it needs `R6M3`); same as round 6's D4. Write it after phase 2.
4. **D4 (documentation)** README l. 23 cites `R7/NOTES.md` for the rule-5 changes; no such file is produced by the
   build script or the drafts. `Remaining13.lean` l. 8 and `R7IntM3` l. 9 cite "`int-tools/gen_remaining13.py`";
   the generator is `F12S/r7-work/gen/gen_remaining13.py`.
5. **D5 (bookkeeping)** `build-all.sh` takes `R7/<m>.lean` for all 44 modules, but on ivory (the source of record)
   `R7Data9.lean`, `R7Tables9.lean` live in `gen/lean/`, not `src/`; the copy step must take them from there (or
   from eventeo `src/`, byte-identical). Not a correctness issue; say it in the integration leg's instructions.

Remarks (not defects): **R1** manifest's `decide +kernel` count 45 in 23 files includes 4 comment mentions; actual 41
in 21 files. **R2** `gen_manifest7.py`, `gen_build_all7f.py` unhashed in the manifest (hashes in NOTES-F).
**R3** far margin: design says 0.6 %, manifest 0.8 %, exact 0.78 %. **R4** `R7Check69M9SoundC` header (l. 5–10)
still says the N4/N5 soundness is "not written at the time of this file"; superseded by `R7Check69M9SoundJ`.
**R5** `okM_16` (B0a) and `S_monoM` are proved but not on the chain's path (stage 2 at 16·10⁶ uses round 6's
`row_sound'` directly); harmless. **R6** NOTES-F records one slip against the rules: a background compile's 1 KB
progress output went to the harness's task file under ivory `/tmp`.

## 8. For phase 2 (rebuild from empty)

Same regime as round 6's phase 2 (fresh directory on eventeo, Mathlib and the package reused read-only through
`leanpath.txt`, every compile under `flock ~/research/pr-lean.lock`, `nice -n 10`, `timeout 900`; touch no
`keep-up.*`, no other process).
1. Round 6's phase 2 first (its 222 modules incl. `R6Tables69` and `R6M3`), or reuse its audited `build/` only if
   its hashes are those of `manifest_R6M3_now.tsv`. Note NOTES-F's risk: D changed `TabFacts` after some R7
   files were compiled; only a rebuild from empty of round 7 against the final round-6 oleans settles that.
2. Copy the 44 modules (42 from `src/`, 2 from `gen/lean/`); `sha256sum -c` against `MANIFEST-R7.txt` (44 OK).
3. Regenerate on eventeo with the manifest's commands (`gen63.py`, `emit63.py` shared/tables/row 0–4, `split9.py`,
   `genlines9.py`) into a fresh directory; `cmp` against `R7Data9`, `R7Tables9`, `R7Rows9_k*`, `R7Lines9_0/_1`
   (expected byte-identical); `R7Tabs9A/B` against the inline script text in NOTES-F.
4. Compile in manifest order; every log exit 0, no `sorry` warning, no error.
5. `#print axioms` wanted, each exactly `[propext, Classical.choice, Quot.sound]` or a subset:
   `F12S.R7.c12_63i_M3` (the headline), `c12_63i_M3_of`, `c12_63i_M3_of69`, `c12_63i_of_ledger'`,
   `field69big_of_ledger'`, `c12_63i_of`, `ledger63_of_parts`, `row_soundM`, `line_excludesM`, `fixed_lineM`,
   `row_okM_of_check`, `line_okM_of_check`, `cover63_of_B`, `rows9_ok`, `resid9_rs9`, `lines9_ok`, and
   `F12S.conj12_of_remaining13`, `F12S.remaining13_of_remaining12`; the kernel facts `h9_rs9`, `cover63_rows69`,
   `pp9_eq`, `cls9_eq`, `row9_k_p1/_n4/_n5/_n6`, `l9n*_check` expected `[propext]` or none — in particular never
   `Lean.ofReduceBool` or `Lean.trustCompiler`.
6. Compile `R7Link` and `R7CheckM3H` against the package's `F12S.Remaining11` (the link both ways), and
   `F12S.Remaining13` + `R7IntM3`.
7. Grep every compiled R7 source once more for the keywords of §3 (the copies, not ivory's).

## 9. Not checked

- The full written proofs of C12.66–C12.68 (headers and every SL / C12.63 citation only) and whether the package
  fields `c12_67`, `c12_68` render those texts faithfully: prior audits' scope; round 7 takes them as hypotheses.
- Round 6's closure (222 modules) beyond the names and types round 7 uses: round 6's own audit (`AUDIT-R6.md`);
  `R6Tables69` is still absent on ivory.
- The proofs inside `R7LineM` (708 lines), `R7RowM`, `R7CheckLine9Sound`, `R7Check69M9Sound*` line by line: they
  are kernel-checked once compiled; I read their statements and hypotheses, not every tactic step.
- Running the generators (phase 2, eventeo).

## Phase 2 (rebuild from sources of record; written 2026-12-24 00:42:04 UTC, `date -u` in the same call)

**Verdict: yes — the package's hypothesis `c12_63i` may be replaced by `F12S.R7.c12_63i_M3 R.c12_67 R.c12_68`,
conditional on the round-6 auditor's verdict on the 226 round-6 `.olean` files my tree took over.**

**What `c12_63i_M3` takes.** `#check` (no binder): `F12S.R7.c12_63i_M3 : F12S.R7.Field67 → F12S.R7.Field68 →
F12S.R7.Field63`. It is a function of exactly two arguments, and their types are the package's `c12_67` and `c12_68`
types. My `Audit12` writes the whole type out by hand from `Remaining11` (l. 57–65, 81–82) as
`audit12_by_hand` and proves it with the bare term `F12S.R7.c12_63i_M3`. The assignment
`{ R with c12_63i := c12_63i_M3 R.c12_67 R.c12_68 } : Remaining11` and the reverse reads `R.c12_63i : Field63`,
`R.c12_67 : Field67`, `R.c12_68 : Field68` all elaborate. The numeric ledger is not an argument: it is
discharged inside `R7M3` (round 6's rows through `R6M3`, round 7's by `R7Rows9Ok`/`R7Lines9`/`R7Cover`).

**What the integration draft does with it.** `Remaining13` keeps `c12_67` and `c12_68` as fields, and
`remaining12_of_remaining13` sets `c12_63i := F12S.R7.c12_63i_M3 R.c12_67 R.c12_68`, i.e. the structure's own
fields. The draft `pkg/F12S/Remaining13.lean` (`88416e25…`) has the same body as the compiled twin
`src/R7IntM3.lean` (`22618c4e…`; diff after the header is empty). The other 18 fields are projected unchanged.
`#check F12S.conj12_of_remaining13 (R : F12S.Remaining13) : Niceness.conj12`: no further argument, so no new
hypothesis appears and none is strengthened (`remaining13_of_remaining12` compiles).

**Run.** Driver PID 137437, eventeo `~/research/f12s-r7-audit/`, 2026-12-24T00:05:31Z–00:32:32Z, `DONE2` = `status 0`.
- Sources: 60 sources, each sha256-checked against `order.txt` before every compile and again after the run
  (`sha256sum -c`: all OK). Their hashes equal the round-7 manifest's 44 + R7Link (the current `MANIFEST-R7.txt`
  `9964d30b…`: 45 modules, 0 differences).
- Results: 91 `exit 0` lines (60 compiles + 31 elaborations with `-D autoImplicit=false
  -D relaxedAutoImplicit=false`, no olean). No other result line, no `SORRY` flag, no skipped entry, and no log of
  the 91 contains "error" or "sorry".
- The 60 compiles: the 44 manifest modules; R7Link, R7CheckM3H, R7AxiomsB and the 8 other R7Check* files; R7IntH,
  R7IntM3, R6Remaining12 + R7Remaining13 (the older M2 draft); my `Audit12` (`04dbdc31…`). `R7M3` (`464b1dd2…`)
  compiled 00:23:54–00:24:00.
- The 31 autoImplicit-off elaborations: every hand-written R7 file, the drafts, `Audit12`. Excluded: generated data
  and rows, and the `#print`-only check files.

**Axioms.** All 115 `#print axioms` lines are within `propext`, `Classical.choice`, `Quot.sound`:
- 102 are exactly the three.
- 5 are `[propext]` (the kernel facts `h9_rs9` and others).
- 8 say "does not depend on any axioms" (`cover63_rows69`, `pp9_eq`, `cls9_eq`).

In `Audit12`: `audit12_by_hand`, `c12_63i_M3`, `c12_63i_M3_of`, `c12_63i_M3_of69`, `c12_63i_of_parts`,
`ledger63_of_parts`, `c12_63i_of_ledger'`, `field69big_of_ledger'`, `c12_63i_of`, `row_soundM`, `fixed_lineM`,
`line_excludesM`, `row_okM_of_check`, `line_okM_of_check`, `cover63_of_B`, `rows9_ok`, `resid9_rs9`, `lines9_ok`,
`F12S.R6.rows69_ok`, `conj12_of_remaining13`, `remaining13_of_remaining12` are the standard three. `h9_rs9` is
`[propext]`; `cover63_rows69`, `pp9_eq`, `cls9_eq` depend on none. No `ofReduceBool`, no `trustCompiler`.

**Forbidden-construct grep** (`sorry|admit|^\s*axiom |native_decide|ofReduceBool|trustCompiler|unsafe|implemented_by|extern|csimp`
over my `src/`, 60 files, and `ref6/`, the round-6 auditor's 227 sources): 12 hits. All are comments ("no
`sorry`", R7AxiomsB's header naming `Lean.ofReduceBool`, `Lean.trustCompiler`); none is code.

**Taken over from round 6.**
- 226 `.olean` files from `~/research/f12s-r6-audit/build/` (one copy, read only on his side): the 222 modules
  of `MANIFEST-R6.txt` plus `R6IntH`, `R6IntM3`, `R6Link`, `R6CheckM3S`.
- His sources equal the current `MANIFEST-R6.txt` for all 222 (0 differences), and the 4 extras equal ivory's
  `r6-work/src/`. Every one has an `exit 0` line in his logs.
- `R6M3.olean` here is byte-identical to his (`629db6c1…`), built from `R6M3.lean` `2dd4ffbe…`.
- I did not recompile them. **My verdict is conditional on his.**

**Coverage.** Phase 1 covered every Lean statement of the chain, the definitions, the checkers' scale split, the
generators and the drafts. Phase 2 compiled the full closure beyond round 6 from empty with standard axioms.

**Not covered.**
- The tactic proofs line by line (kernel-checked instead).
- I did not regenerate the generated files: `R7Data9`, `R7Tables9`, `R7Rows9_k*`, `R7Lines9_0/_1` are trusted
  through their kernel checks, not by `cmp` against a fresh run.
- The full written proofs of C12.66–C12.68 (headers and SL citations only).
- `R7CheckAll`/`R7CheckAllH` and the current `build-all.sh` (`9141ec71…`), added after my phase-1 read: read, not
  compiled. `R7CheckAll` imports the package module `F12S.Remaining13`, which needs round 6's integration first.
- Round 6's closure (his audit).

**Builders' fixes after phase 1** (read; they do not change any compiled module):
- D1: `R7Link` is now in the manifest, the README cites it, and it is compiled here.
- D2: `R7CheckAll`, 48 lines, is tested by `build-all.sh`.
- D3: the README no longer asserts the axioms before the build.
- D4: the README's citations are corrected.
- D5: `R7Data9`/`R7Tables9` were moved into `src/`, sha256 unchanged.
- R1: the count is now 41; I count 41 in 21 files, the manifest says 22 files.

**Still stale:** `gen/manifest_R7M3.tsv` l. 222, and with it the round-6 half of the generated closure list, carry
the OLD `R6M3` hash `add0b9bf…`. The current one is `2dd4ffbe…`. Regenerate it with `gen_manifest7.py` against
the final round-6 tree.

**What remains for the integration.**
1. Order: round 6 → `Remaining12` (after its audit), then round 7 → `Remaining13`.
2. Copy the 45 round-7 modules from `F12S/r7-work/src/` byte-identical to `MANIFEST-R7.txt`
   (`9964d30bbe540edaabd3137e74a61a05e2c1b4c3634bd13afbee7a34fbf7450f`), among them:
   - `R7M3` `464b1dd260c4534e139ce1da0c22dded5e06ca470d762333d475d1369fa8eb2a`
   - `R7Link` `487b66ffaf8075ff17a6153f12e289fdcd9f8ed2338a405831126c44416c09de`
3. Copy these as well:
   - `pkg/F12S/Remaining13.lean` `88416e2556dd34d1858bbce4bc6358ae05c7ed62da0a57ca0f1fb9413da7884d`
   - `src/R7CheckAll.lean` `1a9a908e3fe5248247cd3bd383ad311c26342c4e254943c23e9d8c2cbf29cc46`
   - `pkg/build-all.sh` `9141ec7183c8eeb00e06cda7343f3eacb1a62f603f77ebdf9c7fe8fad8af71f6`
4. Run `build-all.sh` once from empty. Its `F12S.Remaining13` and `R7CheckAll` lines are the first compile of
   those two package files.
5. Regenerate the stale `manifest_R7M3.tsv` (and the manifest's round-6 reference) against the final `R6M3`.
6. README (`bd0cb3cc…`) wording:
   - Until that build: "derived from `c12_67`, `c12_68` and a numeric ledger: built, not audited".
   - After it and this audit: "derived in Lean from `c12_67`, `c12_68` (which remain hypotheses) and a
     kernel-checked numeric ledger (audited)".
   - Never "proved"; 18 hypotheses remain, and it is not a Lean proof of conjecture 12.

My audit files: `F12S/audit12-work/eventeo/` (`Audit12.lean`, `order.txt` `83c8083f…`, `driver.sh` `ffedf307…`),
`RUNNING.md`, `cmp6b.py`. My first driver start (PID 137284) failed without compiling: no `lean-toolchain` in my
tree. Its outputs are in `attempt1/`. Nothing of mine is running.
