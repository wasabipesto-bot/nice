# NOTES-F (round 7, builder F), newest leg first

## Repairs of the round-7 audit's D1–D5 (AUDIT-R7.md §7), 2026-12-23 ≈ 20:20 UTC, drafts only

- D1: `R7Link` (D's, sha 487b66ffaf8075ff) compiled by me 20:09:21–20:09:26 UTC, exit 0, 5.6 s, 6,583 MB, 4 axiom lines
  standard; added to `MANIFEST-R7.txt` (now 45 modules) and to the build list; README and manifest cite `R7Link`.
  (`R8SLink`, sha 9d78520aa62d63d4, compiled 20:10:24–20:10:29 UTC, exit 0, 5.1 s, 6,587 MB, for round 8.)
- D2: `src/R7CheckAll.lean` (sha 1a9a908e3fe52482; the auditor's §8 list, 48 `#print axioms`) after
  `F12S.Remaining13` in the build; `build-all.sh` tests `R7Link` (4) and `R7CheckAll` (48) lines: each "does not
  depend on any axioms" or a subset of the standard three. Scratch twin `src/R7CheckAllH.lean` (46 names that exist
  without R7M3) compiled 20:12:43–20:12:49 UTC, exit 0, 5.8 s, 6,681 MB: 46 lines, all standard (none other).
- D3/D4: `pkg/README-R7-draft.md` rewritten (one current paragraph; axioms only "printed by `R7CheckAll` … after M3";
  rule-5 changes cited in `R7/MANIFEST-R7.txt` item 5; generator paths `F12S/r7-work/gen/…`); `pkg/F12S/Remaining13.lean`
  (now 88416e2556dd34d1) and `src/R7IntM3.lean` cite `F12S/r7-work/gen/gen_remaining13.py`.
- D5: ONE source of record: `R7Data9.lean`, `R7Tables9.lean` MOVED from `gen/lean/` to `src/` (sha 318f6f2773847ad6,
  74690bb7c06f26d9 unchanged); all 45 modules are copied from `src/`. Round 8 likewise: the duplicate copies in
  `r8-work/gen/lean/` deleted, `src/` is the record.
- Remarks: R1 count now computed from uses (`:= by decide +kernel` / a line `decide +kernel`): 41 in 22 files (R7Cover
  and R7Rows9Ok each have one use); R2 `gen_build_all7f.py` hash in the manifest (a43219c1cb98e807; `gen_manifest7.py`
  97731db2af3f54f3 here); R3 margin 0.78 %.
- The /tmp slip: the 500-byte harness task output `/tmp/claude-1000/…/tasks/b0nxin3j3.output` existed; deleted
  2026-12-23 ≈ 20:08 UTC (checked absent).
- Current hashes: `pkg/build-all.sh` 9141ec7183c8eeb0 (on D's round-6 script of 20:05 UTC; `bash -n` OK, not run),
  `pkg/MANIFEST-R7.txt` 9964d30bbe540eda.

## Legs F-AUD7 and F-INT7: DONE (2026-12-23 ≈ 19:50 UTC)

- `pkg/MANIFEST-R7.txt` (sha256 681bb80aba025d1f): 44 modules beyond round 6's 222 (closure of `R7M3` minus closure of
  `R6M3`, D's `manifest.py` on eventeo, TSVs in `gen/`), 45 `decide +kernel` in 23 files, measured costs, generators
  with sha256 and commands, the audit paragraph. Written by `gen/gen_manifest7.py` (4bd7596e164bcf28).
- `pkg/build-all.sh` (1a82a1c9f12aad0b): D's round-6 script + `F12S.Remaining12M3` + the 44 R7 modules in manifest
  order + `F12S.Remaining13`; `bash -n` OK, not run. Written by `gen/gen_build_all7f.py` (49272696b3eb53d1),
  superseding E's `gen_build_all7.py`.
- Base: D's `Remaining12` (round 6 integrated first).
- `src/R7IntH.lean` (scratch, 137 lines, sha 640c692f4e51d1e9; imports `R6IntH`, `R7M3H`): `Remaining13` (18
  fields, E's text verbatim), `remaining12_of_remaining13H` (c12_63i := `c12_63i_M3_of69 rs hrows_ok hok hrs
  R.c12_67 R.c12_68`), `remaining13_of_remaining12`, `conj12_of_remaining13H (R) (h69) (rs) (hrows_ok) (hok) (hrs)`.
  Compiled 19:49:13–19:49:19 UTC, exit 0, 5.8 s, 6,696 MB; axioms of both theorems the standard three.
  Outstanding hypotheses (all round 6, builder D): `h69` (`R6.c12_69_M3`), `rs`/`hrows_ok` (`R6M3.rows69_ok`),
  `hok` (`R6.completeOK_rows69`), `hrs` (`R6Rows69All.rows69_survData`).
- Final draft `pkg/F12S/Remaining13.lean` (d0fcf37d3a6db381; imports `F12S.Remaining12M3`, `R7M3`):
  `conj12_of_remaining13 (R : Remaining13) : Niceness.conj12 := conj12_of_remaining12_M3 (remaining12_of_remaining13 R)`,
  no hypotheses. Scratch twin `src/R7IntM3.lean` (ab79e8b5fc11acf0; imports `R6IntM3`, `R7M3`), NOT compiled: it
  closes with one compile each of `R7M3` and `R7IntM3` once `build/R6M3.olean` and `build/R6IntM3.olean` exist.
- `pkg/README-R7-draft.md` rewritten for the M3 form ("derived from `c12_67`, `c12_68` and a numeric ledger: built,
  not audited"; 18 hypotheses; Lean check of the assembly, not a proof).

## Legs 4 and 7 (rows at M = 10⁹; reassigned from builder D by the director, 2026-12-23 ≈ 17:58 UTC)

**Decision (leg 4): generalise, do not copy.** D's checker `R6Check69` (namespace `F12S.R6.C69`) has one global
`M = 16000000`, used in exactly four places: `sideOK` (PG (3), `SideOK`), `Z0N` (`Z₀ = ⌊M/e₊⌋`), the N2 part of
`n12OK` (`M/e₋ ≤ (S(fM − 1))²`, `1 ≤ 16b₀²(fM − 1)`) and `elimOne` (`e₊·cap·|poly| < M`). Everything else (`n4OK`,
`n5OK` — it sees `Z₀` only through the certificates `iZ`, `A1`, `V3`, `lZ` that `certOK` ties to `Z₀` —, `n6OK`,
`tabOK`, `tabsMatch`, `dirsEq`, `chordsAux`, `decode`) does not depend on M and is IMPORTED unchanged. The R7 files
(namespace `F12S.R7.C9`) define only the M-dependent pieces with a parameter `Mc : ℕ` (`Z0M Mc`, `n12OKM Mc`,
`n3OKM Mc`, `elimOneM Mc`, `n7OKM Mc`, `check69M Mc`), and the soundness is proved for every `Mc ≥ 16·10⁶` to
`Row.OKM Mc (decode pp r) r.surv`, instantiated at `M9` for the kernel runs. One checker, any instance.
**Where 16·10⁶ stays:** `sideOK` (D's, reused: `SideOK` stays at 16·10⁶ by design §2.1; this also gives
`2 < f·16·10⁶`, hence `fMc − 1 > 0`). **Where it becomes `Mc`:** `Z₀`, N2 (`S`, `b₀`), the root/log certificates of
`Z₀` (through `Z₀`), and the elimination bound — the same split as in B2.

### Generator (leg 4) and the numbers (leg 7, risk 1): ALL FIVE ROWS PASS, in Python and in the kernel

- `gen/gen63.py` = D's `gen69.py` with `M16 = 16·10⁶` in the side conditions and `MC = 10⁹` in `Z0`, `T = fMC − 1`,
  `S` and the elimination bound (nothing else changed). `gen/choices63.txt`: the five quadruples with the designer's
  parameters (design7-work/NOTES.md probe 1). `gen/emit63.py` = D's `emit69.py` writing namespace `F12S.R7.C9`
  (`sq9`, `sq64_9`, `pp9`, `cls9`, `tab9_*`, `row9_k`); `gen/split9.py` splits each row check into three files.
  Ran on eventeo `~/research/f12s-r6/gen-f/` 17:59:09–18:00:34 UTC. `R7Data9` is identical to D's `R6Data69`
  up to the names (diffed).
- Exact arithmetic (gen63): μ = .007584, .001777, .003863, .005767, .048588; far-test margin (μ − 10/(3π³min(h,c)33²))
  .005390, **.000014 for (4,4,1,6)** (0.8 % of μ), .000572, .003299, .046120; max cap 616, 2168, 1493, 304, 9;
  survivors none.
- Kernel (`decide +kernel`, eventeo, 18:15–18:2x UTC): every piece of every row exit 0; per row: p1 (tabsMatch, dirsEq,
  N1/N2, N3, N7) ≈ 2.9 s / 0.7 GB, N5+N6 ≈ 13 s / 1.5 GB, N4 ≈ 18 s / 2.0 GB.

### State at 18:28 UTC: legs 4 and 7 PARTIAL, blocked on round 6's soundness of N4 and N5

Compiled (eventeo, `compile.sh`, all exit 0; axioms of every theorem `[propext, Classical.choice, Quot.sound]`,
the kernel row checks `[propext]` only; no `sorry`, no `native_decide`, no `ofReduceBool`):

| file | lines | sha256 (16) | wall | peak | content |
|---|---:|---|---:|---:|---|
| `R7Check69M9` (Mathlib-free) | 57 | 5b91ff5a753aa252 | 0.4 s | 0.5 GB | `Z0M`, `n12OKM`, `n3OKM`, `elimOneM`, `n7AuxM`, `n7OKM`, `check69M`, `Mc9` |
| `R7Check69M9SoundA` | 175 | 2dfaa82f074091b2 | 11.6 s | 6.6 GB | `Z0M_eq`, `N12M`, `n12M_sound` (port of D's `n12_sound`), `n7AuxM_sound`, `elimOneM_sound`, `n7M_sound` |
| `R7Check69M9SoundB` | 169 | e64e8be852c4de0d | 16.0 s | 6.6 GB | `chord_soundM` (D's `chord_sound` text, `Z0N r` ↦ `Z0M Mc r`, `N12` ↦ `N12M Mc`), `n3M_sound` |
| `R7Check69M9SoundC` | 59 | 60ea7eee4d787b5e | 6.5 s | 6.5 GB | `lines_soundM` (D's `lines_sound` with `N12M`), `check69M_sound_part` |
| `R7Data9`, `R7Tables9` (generated) | — | 318f6f2773847ad6, 74690bb7c06f26d9 | 55 s, 9.8 s | 3.0, 0.8 GB | shared data, 9 tables |
| `R7Tabs9A`, `R7Tabs9B` | 24, 22 | 6d67420c0d825153, d1b6cb857d094 2a3 | 30 s, 38 s | 1.4 GB | `sqOK sq9`, `sq64OK sq64_9`, `tabOK` of the 9 tables |
| `R7Rows9_k`, `_k_n4`, `_k_n56` (k = 1…5) | 47/11/13 | in the shell log of 18:27 | ≤ 18 s each | ≤ 2.0 GB | the rows and their kernel checks |
| `R7Resid9` | 107 | 23668b6effd70092 | 5.1 s | 6.6 GB | `row9_k_ok`, `rows9`, `Mc9_eq`, `rowTbl_some`, **`resid9_holds : Resid9 rows9`**, `rows9_part` |
| `R7CheckRows9` | 9 | 1a5fcc593cb9b0fb | 4.3 s | 6.5 GB | axioms |

`check69M_sound_part` / `rows9_part` give, for every row of `rows9`: `Row.sideM M9`, `Row.constsM M9`,
`Row.chordsM M9`, `lines`, `Row.elimM M9` (survivors `[]`), plus the Boolean `n4OK … = true`, `n5OK … = true`.
**Missing for `rows9_ok : ∀ e ∈ rows9, Row.OKM M9 e.1 e.2`:** `classes` (from `n4OK`; Mc-free: builder C's
`classes_sound` per `NOTES-D.md` "GOALS FOR B AND C", with `hC` from my `chordsM` — usable as is once built) and
`Row.budgetM M9` (from `n5OK`; needs builder B's `tail_sound` and D's N5 assembly, both stated with `N12` and
`(decode pp r).Z₀` = `Z0N r`: they need a port to `N12M Mc` / `Z0M Mc r`, as I did for N3 and N6). Then
`rows9_ok` is three lines in `R7Resid9` (or a new file).
**Risk:** D announced (NOTES-D 18:25) that `TabFacts` becomes `TabFacts sq t` with more fields; when D rebuilds
`R6Check69SoundC`, my `SoundB`/`SoundC` (which call `tabOK_sound` and take `TabFacts tx`) need the extra argument
and a recompile, and everything after them too.
**Deviations:** rows split into three kernel files each (no compile over a minute); my own shared data `R7Data9`
(not D's `R6Data69`, which is not handed in; identical content). One background compile sequence of mine
wrote its 1 KB progress output to the harness's task file under ivory `/tmp` (harness default; noted).
Exported (names in no sketch): all declarations above, namespace `F12S.R7.C9`.

## Leg 8 (`R7Field69big`: D1): DONE with B4 as an explicit hypothesis (compiled 2026-12-23 17:55:59–17:56:04 UTC, check 17:56:49 UTC)

**Statement form (first):** D1 is for builder E's guarded ledger `Ledger63'` (rule-5 change of `NOTES-E.md`;
`Cover63'` is in `R7Defs`). Because `build/R7LineM.olean` did not exist at 17:54:01 UTC (`date -u` on eventeo)
and E's notes did not say leg 5 DONE, the theorem is `field69big_of_ledger'_B4 : Ledger63' rows lines rows9 lines9
→ (hB4 : <the sketch's type of line_excludesM, verbatim, as a ∀>) → Field69big`. The final name
`field69big_of_ledger'` is NOT yet defined. **One line removes the hypothesis**, once `R7LineM` is DONE (add
`import R7LineM`):

    theorem field69big_of_ledger' {rows lines rows9 lines9} (h : Ledger63' rows lines rows9 lines9) : Field69big :=
      field69big_of_ledger'_B4 h (fun M hM l hok => line_excludesM M hM l hok)

(if E proves B4 under a primed name with added hypotheses, those must be derivable inside `stage34F`, which has
`u ≠ 0`, `1 ≤ l.N`, `l.b₀ < l.S` via `Line4.OKM`, and `1 ≤ l.r`). D2 `c12_63i_of_ledger'` (needs E's `R7Assembly`
C and the above) is not written: `R7Final.lean` waits for both.

B0b: private copy `line_okM_16F` (`simp only [Line4.OKM, Line4.OK, Nat.cast_ofNat]`), so stage 4 for `l ∈ lines`
uses `lines_ok` + B0b + B4 at `M = 16·10⁶`, not round 6's leg 15, as the design says. When E's `line_okM_16` is
built, the copy may be replaced by it (same statement).

| file | lines | sha256 | exit | wall | peak |
|---|---:|---|---:|---:|---:|
| `src/R7Field69big.lean` (imports `R7RowM`, `R6Arith`) | 116 | `3302e188426922851eb223b5c642c572326adf60349b9c0256d68ecf8e8bbd18` | 0 | 4.7 s | 6,553 MB |
| `src/R7CheckField69big.lean` | 5 | `4b246069c23e7cd684a2cb9cb5e9960ef308f02e71339d8de6274fbec75889f0` | 0 | 4.3 s | 6,521 MB |

Axioms of `line_okM_16F`, `stage34F`, `field69big_of_ledger'_B4`: `[propext, Classical.choice, Quot.sound]`.

Proof (design §2.4): `InTable` gives `rowTbl g d = some (s, bs)` and `1 ≤ Q` (the (6,12) clause has Q = 6); if
`(g,Q,t) ∈ ResidU`: `resid9` + `row_soundM M9`; else `complete` (divisibility by A1 `step_dvd`) + round 6's
`row_sound'` at `m ≥ 16·10⁶`. Then `stage34F`: `1 ≤ ρ` by `rN_pos`, so `1 ≤ cap D`, `cover` gives `D = (1, −N)`
and a retest of `lines` (B0b copy + `hB4` at 16·10⁶), of `lines9` (`hB4` at `M9`) or parity (A8 `no_4_4_4_8`).

Exported (names in no sketch): `line_okM_16F`, `stage34F`, `field69big_of_ledger'_B4`.
`set_option linter.unusedVariables false` (binder names in `hB4` kept as in the sketch).

## Leg 2 (`R7RowM`: B0a, B1, B2): DONE (compiled 2026-12-23 17:49:21–17:49:54 UTC, check 17:50:45 UTC)

| file | lines | sha256 | exit | wall | peak |
|---|---:|---|---:|---:|---:|
| `src/R7RowM.lean` (imports `R7Defs`, `R6Row`) | 255 | `5a7dcfdf59a98dae08b8d514633c30d508b5c520b93977ebfaf4a03f72de7b82` | 0 | 32.8 s | 6,642 MB |
| `src/R7CheckRowM.lean` | 5 | `58777b535085b5f470cec4ed6b8955895ec851ecf015c2889d3684a49ecc3cce` | 0 | 4.3 s | 6,521 MB |

Axioms of `okM_16`, `S_monoM`, `row_soundM`: `[propext, Classical.choice, Quot.sound]`. No `sorry`. Statements are
the sketch's (`R7Layer.lean`) verbatim; no rule-5 change.

- B0a `okM_16`: only `Row.constsM` differs from `Row.consts` up to unfolding (`((16000000 : ℕ) : ℝ)` vs the real
  literal): `simp only [Row.constsM, Row.consts, Nat.cast_ofNat]`, the rest `Iff.rfl`.
- B1 `S_monoM`: the round-6 proof with `16000000` ↦ `(M : ℝ)`; `0 < f` from `2 < f·M`, `0 < M`.
- B2 `row_soundM`: the round-6 `row_sound'` body. Where the constant 16000000 occurred: `master` (kept, with
  `16·10⁶ ≤ m` from `hM`, `hm`), `r1 : 2 < f·16·10⁶` (kept: from `SideOK`; `2 < f·M` derived from it for
  `S_monoM`), `hT2` (kept: needs only `m ≥ 16·10⁶`), `Row.Z₀` ↦ `Row.Z₀M M` (`Z₀ ≤ Z` from `M ≤ m`), `S_mono` ↦
  `S_monoM`, `Row.chords/costs/budget` ↦ `…M`, the elimination bound `< M` (closes by `omega` with `M ≤ m`).

Exported: nothing new (no helper declarations).
