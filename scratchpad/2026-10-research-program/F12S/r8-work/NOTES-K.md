# Notes of builder K, round 8 (newest leg first)

# Track N

## Leg N3b `R8NExpand` (`nm_expansion : NMExpansion`) and `R8NMasterFinal`: DONE (21:18 UTC)

`NMExpansion` is proved **as written**. I found no counterexample, so there is no primed form.
`master_SL` (the frozen sketch type) and `master_alias` (round 9's requested type) now have no hypothesis left.

| file | lines | sha256 (16) | exit | wall | peak |
|---|---:|---|---:|---:|---:|
| `src/R8NExpand.lean` (imports `R8NMaster`, `R8NTent`) | 438 | 360bc88e329d8a23 | 0 | 11.8 s (21:15 UTC) | 6636 MB |
| `src/R8NMasterFinal.lean` | 50 | 6e8f5b2f4277b3f2 | 0 | 5.9 s (21:17 UTC) | 6549 MB |
| `src/R8NCheckMasterFinal.lean` | 5 | 9565e1e4fd0e4a6a | 0 | 5.6 s | 6533 MB |

- Axioms of `nm_expansion`, `master_SL` and `master_alias`: `[propext, Classical.choice, Quot.sound]`.
- No `sorry`, `native_decide` or `admit` in any of the three files.
- A script compared the statement texts, whitespace-normalised:
  - `master_SL` is identical to the sketch `R8Layer.lean`;
  - `master_alias` is identical to `design9-work/R9ReqN.lean`.
- The one-liners:
  - `master_SL := master_SL_H nm_expansion alias_sum Ycoef_hasSum xw_evenW …`
  - `master_alias := master_alias_H nm_expansion alias_sum Ycoef_hasSum xw_evenW …`

**Test before proving (done before writing Lean).**
- I computed the triple sum fibre by fibre, in the order `i`, then `s`, then `j`. It equals
  `cutL(a, B)·cutL(a/g, C/g)·trap(w, h, Rg·round(C/g)/m − σ)`, with:
  - `A = F − c₁` and `B = F/m + c₂`;
  - `C = A + B − round B`;
  - `cU j = coef w h j · e(−jσ)`.
- This is SL (6): `P(z)·U(gRb/m)·P(z + A₀ − gb)` with `b = round(C/g)`.
- Degenerate instances:
  - `g = 1` needs nothing special: Lemma F at `a₀ = a/g < 1/2` selects the single `b`.
  - `a → 1/2`: excluded by `1/(m+1) ≤ 1/2 − a`.
  - The window is never empty: `T ≥ 4000`, and `2T − 2 ≤ hi − lo` follows from `Long`.
- The vanishing needs no bound on the lift `t`: two positive tents force `|t| < 2a ≤ 1 − 2/(m+1)`.

**Route as built (builder A's route, with one simplification).**
- The vanishing reuses round 6's `vanish` (B3, `R6Zero`). I did not port Corollary A. When both tents are
  positive, a trapezoid with plateau `p = c = (1 − |t| − 2/(m+1))/2` is positive at
  `shifted + t/2 − 1/2` (`nx_mid`). `vanish` then forces the address trapezoid to vanish.
- Reused as they are:
  - round 6: `trap_hasSum`, `coef_summable`, `vanish`;
  - builder B: `S.lemmaF_i`, `sincR_sq`;
  - the package: `Lumen.Address.long`, `inverse`, `Window.length`, `gM`, `M_pos`;
  - builder A: `nm_Hs_nonneg`.
- Nothing from round 6 is ported.

**Exported** (names in no sketch):
- `nxTerm` (`nmTerm` with `A`, `B` abstract) and `nx_nmTerm_eq` (by `rfl`);
- `nxEquiv`, the order `(j, (s, i))`;
- `nx_Hs_eq`, `nx_ee_mul_zero`, `nx_tent_one`, `nx_tent_g`;
- `nx_inner`, `nx_middle`, `nx_outer`;
- `nx_fiber_i`, `nx_fiber_s`, `nx_fiber_j`;
- `nx_norm`, `nx_summable_norm`, `nx_expand`;
- `nx_cutL_lt`, `nx_mid`, `nx_trap_pos`, `nx_vanish`, `nx_point`, `nm_expansion`;
- in `R8NMasterFinal`: `master_SL`, `master_alias` (namespace `F12S.R8`).

**Left:** nothing. Nothing of mine is running on eventeo.
