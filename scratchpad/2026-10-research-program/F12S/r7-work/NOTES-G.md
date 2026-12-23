# Notes of builder G, round 7 (newest first)

## Leg G-R7: DONE (2026-12-23 19:38 UTC, `date -u`) — M3 of round 7, round-6 facts as hypotheses

No frozen statement changed. Namespace `F12S.R7`, file `src/R7M3H.lean` (imports `R7Rows9Ok`, `R6Complete69`):
```
theorem c12_63i_M3_of (rs : List C69.Row69)
    (hrows_ok : ∀ e ∈ rowsOf C69.pp69 rs, e.1.OK e.2)          -- D: R6M3.rows69_ok
    (hcomplete : Complete (rowsOf C69.pp69 rs))                -- D: complete_of_ok … completeOK_rows69
    (hrs : rs.map LC.survData = LC.survData69)                 -- D: R6Rows69All.rows69_survData
    (h67 : Field67) (h68 : Field68) : Field63
  := c12_63i_of_parts C69.pp69 C9.pp9 rs rs9 h67 h68 hrows_ok hcomplete hrs rows9_ok resid9_rs9 h9_rs9
theorem rowsOf_eq_rowsOf69 pp rs : rowsOf pp rs = R6.rowsOf69 pp rs := rfl
theorem c12_63i_M3_of69 (rs) (hrows_ok : ∀ e ∈ R6.rowsOf69 C69.pp69 rs, e.1.OK e.2)
    (hok : C69.completeOK rs = true) (hrs : …) : Field67 → Field68 → Field63      -- D's exact forms
```
`pp` is instantiated at D's `C69.pp69` (compiles, `R6Data69`); the rows are a variable `rs` because
`C69.rows69` (`R6Rows69All`) is not built yet. Round-7 facts: C's `rows9_ok`, `resid9_rs9`, `h9_rs9`.

Field check (`src/R7CheckM3H.lean`, imports `F12S.Remaining11`): `{ R with c12_63i := c12_63i_M3_of69 rs h1 h2 h3
R.c12_67 R.c12_68 } : F12S.Remaining11` typechecks, so `Field63` is definitionally the package's field type and
`Field67`/`Field68` take the package's own fields (the same check as the sketch's `R7Probe`, and E's
`R7Remaining13` line `c12_63i := F12S.R7.c12_63i_of_ledger' R.c12_67 R.c12_68 hL`).
Axioms of `c12_63i_M3_of`, `c12_63i_M3_of69`: `[propext, Classical.choice, Quot.sound]`.

| file | lines | sha256 | exit | wall | peak |
|---|---:|---|---:|---:|---:|
| `src/R7M3H.lean` | 41 | `52ff5c3a8c73833379f338a4159de3f7d0641d8a0743e580a26b9a05dfa36d6a` | 0 | 5.2 s (19:35:54) | 6,630 MB |
| `src/R7CheckM3H.lean` | 14 | `fd6733e208bc1bcef859cb4a4bcb1ebf07916feb1c046617aff0582a2e1e39f3` | 0 | 5.2 s (19:38:24) | 6,684 MB |
| `src/R7M3.lean` (NOT compiled; copied to eventeo `src/`) | 24 | `464b1dd260c4534e139ce1da0c22dded5e06ca470d762333d475d1369fa8eb2a` | — | — | — |

### `R7M3.lean` — FOR WHOEVER IS RESUMED WHEN `build/R6M3.olean` EXISTS

`theorem c12_63i_M3 : Field67 → Field68 → Field63 := c12_63i_M3_of69 C69.rows69 rows69_ok R6.completeOK_rows69
rows69_survData` (imports `R6M3`, `R7M3H`; `#print axioms` inside). Names assumed from D's generated
`r6-work/gen/lean4/R6M3.lean` and `r6-work/src/R6Rows69All.lean`: `F12S.R6.C69.rows69`, `F12S.R6.rows69_ok`
(over `rowsOf69 pp69 rows69`), `F12S.R6.completeOK_rows69` (declared in `F12S.R6` after `open C69`, so NOT
`C69.completeOK_rows69`), `F12S.R6.rows69_survData`. If D renames one, only that line changes. Compile:
`~/research/f12s-r6/compile.sh R7M3` (expect ≈ 5 s, 6.6 GB; the kernel work is in D's files).

Exported (names in no sketch): `c12_63i_M3_of`, `rowsOf_eq_rowsOf69`, `c12_63i_M3_of69`, (later) `c12_63i_M3`.
