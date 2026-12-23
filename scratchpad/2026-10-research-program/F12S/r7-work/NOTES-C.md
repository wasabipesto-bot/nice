# Notes of builder C, round 7 (newest first)

## Leg C-R7: DONE (2026-12-23 19:28 UTC) — `rows9_ok`, `resid9_rs9`, `h9_rs9` for `ledger63_of_parts`

Exact statements (namespace `F12S.R7`, file `src/R7Rows9Ok.lean`), with `rs9 := [row9_1, …, row9_5]`:
```
def rs9 : List C69.Row69
theorem rows9_ok : ∀ e ∈ rowsOf pp9 rs9, Row.OKM M9 e.1 e.2          -- hrows9_ok
theorem resid9_rs9 : Resid9 (rowsOf pp9 rs9)                         -- hresid9 (from F's resid9_holds)
theorem h9_rs9 : LC9.cover63B LC.lines69E C9.lines9E (rs9.map LC.survData) = true   -- h9 (decide +kernel)
```
No frozen statement changed; no hypothesis left. Axioms: `rows9_ok`, `resid9_rs9` `[propext, Classical.choice,
Quot.sound]`, `h9_rs9` `[propext]`.

| file (eventeo `~/research/f12s-r6/src`, source `F12S/r7-work/src`) | lines | sha256 (16) | wall | peak | content |
|---|---:|---|---:|---:|---|
| `R7Check69M9SoundI` | 162 | b51b13da095839cf | 16.6 s | 6.6 GB | `budget_soundM` (D's `budget_sound`, `N12`→`N12M Mc`, `Z0N`→`Z0M Mc`, budget/costs → `…M Mc`) |
| `R7Check69M9SoundT` | 27 | f607c46fed0745db | 4.9 s | 6.5 GB | `tail_soundM` (B's `tail_core` at `Z₀ = Z0M Mc r`) |
| `R7Check69M9SoundJ` | 46 | 20b868d3aaf433d3 | 5.4 s | 6.6 GB | `row_okM_of_check` : `check69M Mc … = true → Row.OKM Mc (decode pp r) r.surv` (any `Mc ≥ 16·10⁶`, given `PPFacts pp`, `ClsCert pp cls`, `sqOK`, `sq64OK`, `tabOK` ×2) |
| `R7Data9Eq` (Mathlib-free) | 13 | 91c78c89e82d3650 | 19.7 s | 2.3 GB | `pp9_eq : pp9 = pp69`, `cls9_eq : cls9 = cls69` (kernel) |
| `R7Rows9Ok` | 56 | 8a080335446e7bfe | 5.3 s | 6.6 GB | `rs9`, `pp9_facts`, `cls9_cert`, `rowsOf_rs9`, `rows9_ok`, `resid9_rs9`, `h9_rs9` |

Uses: F's `check69M_sound_part`, `n12M_sound`, `row9_k_ok`, `sq9_ok`, `sq64_9_ok`, `tab9_*_ok`, `resid9_holds`;
D's `tabOK_sound`, `tabOK_sound2`, SoundI helpers; A's `sumBd_eq`, `bill_le`, `n4Aux_len`; B's `tail_core`,
`tailTab_of_facts`, `pp69_facts`; C's `classes_sound`, `cls69_cert`. No new kernel row checks were needed.

## Leg S3 of round 8 (`R8SRanks`): NOT started (handed back after C-R7).
