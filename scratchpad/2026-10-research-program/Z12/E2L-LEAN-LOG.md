# E2L-LEAN leg: log

- State at 09:20, 2027-01-01 UTC (`date -u` 09:20:48): done. `Fam.Common` and `Fam.TwoEll` compile; the three checks passed; eventeo powering off since 09:20:15 UTC (hold file removed, idle-off script run, it answered "eventeo powering off"). Stop rules: none met.
- **Conditional.** `every_large_base_F2` and `many_nice_F2` are theorems with two hypotheses, `CommonField F2` and `Low.LowTransferBound F2`, which stand for two theorems on paper (Theorem 20′ via S2L-C1 §Q1; Theorem N8). Nothing about existence at b = 2ℓ is claimed here.

## What compiles

- Two new leaf modules against the tree's build at `984c6ba` (read-only; tree clean, no commit, no `order.txt` line): `Fam.Common` (imports `PermFar`; 252 lines) and `Fam.TwoEll` (imports `Corollaries`, `LowComplete`, `Fam.Common`; 314 lines). No existing module changed.
- Compiles (wrapper `Z12/e2l/e2l.sh`; compile lines `Z12/e2l/e2l.log`): 4 Lean runs, 74 s. `Fam.Common` exit 0, 43 s, first attempt. `Fam.TwoEll` exit 1 in 0 s (module search, below), then exit 0 in 8 s. Check file exit 0, 23 s. No lock waits.
- Warnings, all in `Fam.TwoEll`: `hcut`, `hr` unused in `independent_bound_h1` (kept so the copy has the `_of` form's hypotheses); exponents 120000 (in `exteriorSite_h1`) and 1080 (in `sitesC_F2`) not evaluated, harmless, as in legs B2 and R5-2.
- `Fam.Common`: `CommonComparison`, `sparseWeight`, `near_bound_budget`, `sparseWeight_le`, `common_of_split_budget` (namespace `Contour`); `CommonEstimateAt`, `budget_tilt`, `common_of_character_budget`, `discrepancy_of_original_budget`, `commonAt_of_sparse` (namespace `Circle`).
- `Fam.TwoEll`, namespace `Low`: `LowTransferBound`, `lowTransferBound_of_rate`, `independent_bound_h1`, `exterior_h1`, `exterior_bound_h1`, `exteriorSite_h1`, `inventory_start_upto`. Namespace `Corollaries`: `CommonField`, `SitesC`, `budget_lt_hundred`, `density_le_one`, `sitesC_of_sites`, `eventual_bounds_of_sitesC`, `many_nice_of_sitesC`, `every_large_base_of_sitesC`, `F2`, `mem_F2`, `F2_component`, `sitesC_F2`, `every_large_base_F2`, `many_nice_F2`.
- The two targets as printed: `every_large_base_F2 : CommonField F2 → Low.LowTransferBound F2 → ∃ B, ∀ b ∈ F2, B ≤ b → ∃ n, Nice b n`; `many_nice_F2 : CommonField F2 → Low.LowTransferBound F2 → ∃ B, ∀ b ∈ F2, B ≤ b → 11 * mainTerm b ≤ 25 * ↑(niceList b).length`.
- Assembly: `SitesC F2` = ⟨hC, `exteriorSite_h1 hL` with the start at 2^1080 from `inventory_start_upto` (`inventory_start_large` at q = ℓ, s = log₂ b, any depth j ≤ 1152), `Core.bandSite_any F2`, `UpperLayout.upperSite_any F2`⟩; `F2_component`: ℓ ∈ primeFactors, ℓ ≠ 2, 2ℓ ≤ ℓ^10 ≤ (ℓ^v_ℓ(b))^10.

## Deviations from the draft statements

- None in the two hypotheses, `CommonComparison`, `sparseWeight`, `near_bound_budget`, `sparseWeight_le`, `CommonEstimateAt`, `common_of_character_budget`, `discrepancy_of_original_budget`, `commonAt_of_sparse`, `SitesC`, `F2`, the `*_of_sitesC` targets and the two F2 targets: text as drafted (the printed forms above and in `check.out`).
- `commonAt_of_sparse`: the draft's binders `{Φ p ρ}` written with types (`{p : Params} {ρ : ℝ}`, Φ from the section variable).
- `common_of_split_budget` (no draft text): its near hypothesis is the budget bound at b, `sparseWeight b (ρ/2) * exp (-c₁*b) + 3^b * exp (-A*b) ≤ exp (-c*b)`; no `c ≤ 1` (unused there; `common_of_character_budget` supplies c ≤ 1 to `CommonEstimate`).
- The `_h1` copies take the h₁ line as a hypothesis `hone` (at g, or at g = guard for `exterior_h1`); `exterior_bound_h1` takes the field's bound at b and the start at 974…1152. `exteriorSite_h1` as drafted.
- Added: `budget_tilt`, `budget_lt_hundred`, `density_le_one`, `mem_F2`, `F2_component`, `sitesC_F2`, `inventory_start_upto`, `eventual_bounds_of_sitesC` (helpers).

## Checks

1. Regression: `sitesC_of_sites` compiles (ρ = density p, c₁ = 100); the check file compiles `example : ∃ B, ∀ b ∈ primePowBase, B ≤ b → ∃ n, Nice b n := every_large_base_of_sitesC (sitesC_of_sites primePow_sites)`.
2. Shape of `LowTransferBound`: `lowTransferBound_of_rate : (∃ B₀, ∀ b ∈ Φ, B₀ ≤ b → ∃ N, 0 < N ∧ 1000 * b ≤ N ∧ Low.TransferRate b N) → Low.LowTransferBound Φ` (the hypothesis form of `exteriorSite_of`; the proof is the line h₁ of `independent_bound_of`, 24 lines).
3. Check file `Z12/e2l/Check.lean`, output `Z12/e2l/check.out`: axioms of both targets, `every_large_base_of_sitesC`, `sitesC_of_sites`, `exteriorSite_h1`, `common_of_character_budget` (and three more): propext, Classical.choice, Quot.sound only. Census (closure over types and values, the A2 method): `every_large_base_F2` 58,643 constants, `many_nice_F2` 58,637; none of `family_primePow`, `primePowBase`, `primePowFamily`, `ppFamily`, `Sites`, `Sites.bridge`, `primePow_sites`, `TransferRate`, `transferRate_pp`, `transferRate_comp`, `BridgeInput`, `sitesC_of_sites` occurs (the string search finds only `UpperLayout.bridge`, an unrelated lemma of the upper window). Positive control: the closure of `every_large_base_primePow` (59,620) contains nine of them.
4. No `sorry`, `axiom`, `native_decide`, `unsafe`, `implemented_by`, `set_option` in either source (grep).

## Sources and slips

- Sources only on eventeo `~/research/nice1-fam/side/E2L/Fam/` and in the port folder's unsynced `work/e2l/Fam/` (sha256 4c67cd11… Common, 4a411aa9… TwoEll, equal on both); read copies of tree files under `work/e2l/read/`.
- Module search: with the side `build/` first in LEAN_PATH, Lean took every `Fam.*` module from it, so the first `Fam.TwoEll` run failed on `Fam.NoSmall`; fixed by symlinks in the side `build/Fam/` to the tree build's `Fam/*.olean` (read-only use). A later merge into the tree needs only two `order.txt` lines.
- Slips: one `ls ~/research/` on eventeo printed the other folders' names (nothing opened, nothing named here); the first `Fam.TwoEll` run above.
