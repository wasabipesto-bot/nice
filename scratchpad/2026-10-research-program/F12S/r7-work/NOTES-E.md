# NOTES-E (round 7, builder E), newest leg first

R7Defs: DONE 2026-12-23 17:47:38 UTC (compile 17:47:33–17:47:38, exit 0, 5.1 s, 6,523 MB), 199 lines, sha256
e940706335f07732c7dc69f21cfa59cf8316bf79a13c05a4c60a00cae4c55a18; `build/R7Defs.olean` exists. Contents: the
sketch verbatim + `Cover63'`, `Ledger63'` (rule 5, below).

## Rule-5 change (first): `Cover63'`, `Ledger63'`

The sketch's `Cover63` lacks the guard `1 ≤ e.1.cap D →` that round 6's `Ledger69'.lines_cover` has
(`r6-work/src/R6Final.lean` l. 22): three generated survivors with cap 0 are not of the form (1, −N). Added to
`R7Defs` (after the verbatim sketch text, which is untouched): `Cover63'` (same body, guard after `∀ D ∈ e.2,`)
and `Ledger63'` (`Ledger63` with `cover : Cover63' …`). Later statements use the primed names: D1 becomes
`field69big_of_ledger'`, D2 `c12_63i_of_ledger'`.

## FOR THE ASSEMBLY (leg 9, `R7Ledger.ledger63_of_parts`): hypotheses still open and who discharges them

`ledger63_of_parts pp pp9 rs rs9 … : Ledger63' (rowsOf pp rs) L4.lines69 (rowsOf pp9 rs9) C9.lines9`, with
`rowsOf pp rs = rs.map (fun r => (C69.decode pp r, r.surv))`. Already discharged inside: `lines_ok :=
L4.lines69_ok` (round 6, B), `lines9_ok := C9.lines9_ok` (round 7, B), `cover := LC9.cover63_of_survData pp pp9 rs
rs9 hrs h9` (round 7, B). Open:
- `hrows_ok : ∀ e ∈ rowsOf pp rs, e.1.OK e.2`: round 6, builder D (leg 12 rows `rows69`, `pp69` and the
  soundness `R6Check69Sound*`, in progress).
- `hcomplete : Complete (rowsOf pp rs)`: round 6, the `Complete` check on D's rows (round 6's ledger field).
- `hrs : rs.map LC.survData = LC.survData69`: round 6, builder B's one `decide +kernel` line once D's rows exist.
- `hrows9_ok : ∀ e ∈ rowsOf pp9 rs9, Row.OKM M9 e.1 e.2`: round 7, builder F (legs 4, 7; `R7Rows9_k`,
  `R7Check69M9Sound*`).
- `hresid9 : Resid9 (rowsOf pp9 rs9)`: round 7, builder F (leg 7, `R7Resid9`).
- `h9 : LC9.cover63B LC.lines69E C9.lines9E (rs9.map LC.survData) = true`: `decide +kernel` on F's five rows
  (B's note: expected immediate, no survivors).
If a builder delivers its rows in another form (not `C69.Row69` + `C69.decode`), `rowsOf` must be adapted.
`c12_63i_of_parts` composes it with D2: `Field67 → Field68 → <the six pieces> → Field63`.

## Director's message after legs 1/5 (18:11 UTC): pieces 1–3

**1. `R7Final` (M2): DONE.** `field69big_of_ledger' h := field69big_of_ledger'_B4 h line_excludesM`. My B4 has the
sketch's type exactly, so it is passed directly. `c12_63i_of_ledger' h67 h68 h := c12_63i_of h67 h68
(field69big_of_ledger' h)`. **`c12_63i_of_ledger'` assumes exactly `Field67`, `Field68`, `Ledger63' rows lines
rows9 lines9`, and nothing else.** `#check` output: `∀ {rows lines rows9 lines9}, Field67 → Field68 → Ledger63' …
→ Field63`. Axioms of both theorems: `[propext, Classical.choice, Quot.sound]`.

| file | lines | sha256 | exit | wall | peak |
|---|---:|---|---:|---:|---:|
| `src/R7Final.lean` (imports `R7Field69big`, `R7LineM`, `R7Assembly`) | 30 | `8d86143d9b183016…` | 0 | 4.3 s (18:12:55) | 6,528 MB |
| `src/R7CheckFinal.lean` | 5 | `d33f54e3a2204757…` | 0 | 4.4 s (18:13:38) | 6,521 MB |

**2. Leg 9 skeleton `R7Ledger`: DONE as far as the pieces exist** (see "FOR THE ASSEMBLY" above).

| file | lines | sha256 | exit | wall | peak |
|---|---:|---|---:|---:|---:|
| `src/R7Ledger.lean` (imports `R7Cover`, `R7Final`) | 54 | `e29cf055638da5af…` | 0 | 4.4 s (18:14:32) | 6,543 MB |
| `src/R7CheckLedger.lean` | 4 | `c5a363610dc61767…` | 0 | 4.4 s (18:15:03) | 6,531 MB |

Axioms of `ledger63_of_parts`, `c12_63i_of_parts`: `[propext, Classical.choice, Quot.sound]`. Exported:
`rowsOf`, `ledger63_of_parts`, `c12_63i_of_parts`.

**3. Leg 10 preparation, drafts only (package untouched).** It is built on builder B's leg-16 draft
(`r6-work/pkg/F12S/Remaining12.lean`, `pkg/build-all.sh`, which exist).
- `gen/gen_remaining13.py` (`ffc79230f0e9c73c`) generates `Remaining13`: the 18 field blocks of `Remaining12`
  other than `c12_63i`, verbatim and token-checked. It also generates
  `remaining12_of_remaining13 (R) {rows lines rows9 lines9} (hL : Ledger63' …)` with
  `c12_63i := F12S.R7.c12_63i_of_ledger' R.c12_67 R.c12_68 hL`, `remaining13_of_remaining12`, and
  `conj12_of_remaining13 (R) (h69 : Field69) (hL)`.
- Outputs: `pkg/F12S/Remaining13.lean` (`b4f7a9ff3f205020`, imports `F12S.Remaining12`, `R7Final`) and the test
  copy `src/R7Remaining13.lean` (133 lines, `641ad6ff6724b5fb`, imports `R6Remaining12`, `R7Final`). The test copy
  compiled with exit 0, 4.8 s, 6,600 MB (18:17:38). `src/R7CheckRemaining13.lean` exit 0 (18:20:06).
  Axioms of `conj12_of_remaining13` and `remaining13_of_remaining12`: `[propext, Classical.choice, Quot.sound]`.
- `gen/gen_build_all7.py` (`6115ff2bd43647b9`) produces `pkg/build-all.sh` (`4b57fbc14f1787bd`). That is B's draft
  plus 38 `R7*` modules from `R7/` in import order, compiled after `F12S.Remaining12` and before
  `F12S.Remaining13`. It passes `bash -n` but has not been run. The module list includes files still in progress
  (F's rows, `R7Check69M9Sound*`), so regenerate it at leg 10 proper.
- `pkg/README-R7-draft.md` says "`c12_63i` is DERIVED in Lean from `c12_67`, `c12_68` (which stay hypotheses) and
  a numeric ledger". It never says "proved", and it keeps the sentence "a Lean check of the assembly, not a Lean
  proof of conjecture 12".
- Once round 6's `c12_69_of_ledger'` exists, the final form needs only `h69 := c12_69_of_ledger' hL69`.

## Leg 5 (`R7LineM`: B0b, B3, B4): DONE (2026-12-23 18:10 UTC)

No change to a frozen statement in this leg: `line_okM_16`, `fixed_lineM`, `line_excludesM` are the sketch's
statements verbatim (copied by script from `sketch/round7/R7Layer.lean`).

| file | lines | sha256 | exit | wall | peak |
|---|---:|---|---:|---:|---:|
| `src/R7LineM.lean` (imports `R6Row`, `R6Line`, `R7Defs`; NOT `R6Final`) | 708 | `97297774551329742eec0af4c59664834def9e196e9fa5b79852d09bdfb15c0e` | 0 | 39.8 s | 6,767 MB |
| `src/R7CheckLineM.lean` | 5 | `e29ab5b34f1cace62d0d3be4ec8e8e5bbaccc34db84d2fb6767d9ee295636b6c` | 0 | 4.4 s | 6,522 MB |

Axioms of all three: `[propext, Classical.choice, Quot.sound]`. Compile 18:08:58–18:09:38 UTC (under two minutes,
not split).

- B0b: `unfold Line4.OKM Line4.OK; simp only [Nat.cast_ofNat]`.
- B3: port of round 6 `fixed_line'` (`R6Line`): `master_gen` at `hm16 : 16000000 ≤ m` (from `hM`, `hm`), `SideOK`
  unchanged; `S_mono` replaced by `S_mono_atM` (S_mono with `16·10⁶` ↦ `M`, hypothesis `2 < f·M` from `SideOK`
  and `M ≥ 16·10⁶`), `off_alpha` by `off_alphaM` (`Z ≥ M/e₊`), the off-line function `B3` and its summability at
  `M`. `set_option maxHeartbeats 400000 in` on this theorem (the port hit 200000 at the `hsumre` step).
- B4: port of builder A's `line_contra` (`R6Final`, read at 17:51 UTC) for general `M`; the `M`-free helpers of
  `R6Final` §4 are private copies here with suffix `7`. The final `linarith only […]` of that text hits "maximum
  recursion depth" (also in round 6's own `R6Final.log` at 17:54 UTC, l. 335); replaced by `set` of the six finite
  quantities (`Ux`, `Vy`, `L1`, `L2`, `exJ`, `exI`), `clear_value`, and `lt_irrefl _ (hineq.trans_le hchain)`
  with `hchain` built by `le_trans`/`add_le_add` (may help builder A).
- File-level `set_option linter.constructorNameAsVariable false` (the linter hit max recursion on B4, as in
  `R6Final`).

Exported (names in no sketch): `S_mono_atM`, `off_alphaM`, `sum_Icc_shift_nat7`, `inv_pow4_tail7`,
`line_term_le7`, `line_series_le7`, `ex_tail_le7`, `tsum_split_y7`, `tsum_wt_right7`, `tsum_wt_left7`,
`ex_summable7`, `sqrt4096_7` (namespace `F12S.R7`). One diagnostic file `R7DiagE` was compiled once on eventeo
and deleted (source, olean, log).

## Leg 1: DONE (2026-12-23 17:50 UTC)

- R7Defs DONE (see top).
- `R7Assembly.lean` (50 lines, sha256 f4d394c7…bd4d4): C `c12_63i_of` as frozen, imports only `R7Defs`; proof is
  `Lumen.Dyadic.from_table`'s argument restricted to m ≥ 10⁹. Compile 17:48:41–17:48:47 UTC, exit 0, 5.9 s,
  6,526 MB.
- `R7CheckAssembly.lean` (3 lines, sha256 c8ad8d48…800c): exit 0, 4.2 s, 6,494 MB; axioms of `c12_63i_of`:
  `propext, Classical.choice, Quot.sound`.
- Exported: nothing beyond the sketch names.
