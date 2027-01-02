# Compile 2027-01-01d (pull requests 344, 346, 348, 350, 352)

Recorded by the research coordinator at 2027-01-02 00:10 UTC from the compile agent's returned text (the agent's own write of this file was declined by its harness); the report's text is unchanged. Checked against the files beside it before recording: 38 logs, all ending in `rc 0`; 100 axiom lines in the five check logs, each exactly the three standard axioms; the two hash lists of 33 lines equal; the 33 contributed sources equal to the working copy by sha256.

**Summary**
- **Results:** all 33 contributed modules and the 5 check files exit 0 with 0 warnings.
- **Theorem counts:** 19, 25, 26, 10 and 20 (for 346, 348, 350, 352, 344), the same as the assignment. Definitions and structures: 12, 7, 15, 2 and 6.
- **Axioms:** all 100 theorems use exactly [propext, Classical.choice, Quot.sound].
- **Versions:** Lean 4.36.0 and Mathlib fc4f59e5 (the folders' toolchain). The working copy is 785d5833; the assignment's 1d8e5e4e is its parent, and there is no diff in `contrib/lumen`.
- **Load:** `uptime` ran in every compile call; load averages stayed at or below 0.35.

**Before the first compile**
- **Rule-5 scan** of the 33 files: no hits.
- **Contributed scripts:** the five `reproduce.sh` were read, not run. The `check.py` files import only the standard library.
  - Each offers `lake exe cache get` behind a variable; it was not used.
  - 348, 350 and 352 offer a `git fetch` of pull-request heads; it was not done.
  - 344 regenerates the extracted statement file from a path outside `contrib/`; it was not run.
  - Nothing is suspicious.
- **Example file:** no NOTES ends with a Lean block (only `bash` fences), so there is no example file.
- **Mathlib modules imported by name:** `Analysis.SpecialFunctions.Pow.Deriv`, `MeasureTheory.Measure.Lebesgue.Basic` and `MeasureTheory.Measure.Real` are all present.
- **Import order:** no change needed.
- **Name collisions:** none of the 33 module names or 5 check names exists in any folder on the paths used, including the folder of 2026-12-28.
- **Hash lists in `eventeo/`:** `local-sha.txt` and `remote-sha.txt` have 33 lines each (26 in `sep264/`, 7 in `sep338/`), all matching.

**The chain 346 → 348 → 350 → 352: where it was built, and why**
- The import closure of `KLMean` and `SSBounds` is 80 modules, all already in `sep264/`, all matching the working copy.
- It holds no `CRRecord`.
- The module that states `Lumen.Second.second_derivative` is `SDTest` (`second-derivative`). `FLBend` sees it through its line `import PIAll`, then PIEndpoints → … → PIKernel → SSBounds → SSFormula → … → VSGeometry → FJVertex → `FJQuadratic`, whose line `import SDTest` brings it in.
- So the 26 modules were built in `sep264/` (no `sep346/` was needed).
- Search path: `sep264/build` : common build : Mathlib.

**344: where it was built**
- Its 7 modules went into `sep338/`. Search path: `sep338/build` : `sep264/build` : common build : `~/research/compile1228/build` (read only, last before Mathlib). `sep330/build` is not on it.
- Source hashes of the imported `GRRecord` and `GSLink` match the working copy.
- The extracted statement file of C4.41 is the one already on that machine; it is not regenerated, copied or quoted.

**Module counts** (sources / `.olean` files)

| Folder | Before | After |
|---|---|---|
| common | 126 / 143 | 126 / 143 |
| `sep264/` | 206 / 242 | 232 / 272 |
| `sep330/` | 8 / 10 | 8 / 10 |
| `sep338/` | 15 / 18 | 22 / 26 |
| `joint335/` | 8 / 11 | 8 / 11 |

The "before" numbers are the same as my last report.

## 346 (`Lumen.ParentPhases`, in `sep264/`)
Per-file results (exit / warnings / s / sha256-16):
- PPCurve 0/0/15.5/4f38ce62393b6bd5; PPMotion 0/0/2.5/3307a5224ce53610; PPStrip 0/0/2.5/59811a7a5be0c28e
- PPTest 0/0/2.5/a33b68999fc2d065; PPRecord 0/0/2.2/4db853256ef489e7; Check346 (ours) 0/0/2.1/9dedbdfec9d53321

**In full**
- `structure Lumen.ParentPhases.Span (b B h r s A : ℝ) (n : ℕ) : Prop`, fields `base : 0 < b`, `scale : 0 < B`, `mode : 0 < h`, `left : 0 ≤ r`, `right : s ≤ b`, `ordered : r < s`, `short : 32 * h * (s - r) ≤ B`, `lo : B / 8 ≤ A`, `hi : A + ↑n ≤ B`
- `structure Lumen.ParentPhases.Curved (g u v : ℝ → ℝ) : Prop`, fields `first : ∀ x ∈ Lumen.ParentPhases.domain, HasDerivAt g (u x) x`, `second : ∀ x ∈ Lumen.ParentPhases.domain, HasDerivAt u (v x) x`, `bounds : ∀ x ∈ Lumen.ParentPhases.domain, 1 / 5 ≤ v x ∧ v x ≤ 16`, `decreasing : AntitoneOn v Lumen.ParentPhases.domain`
- `def Lumen.ParentPhases.corr : (ℝ → ℝ) → ℝ → ℝ → ℝ → ℝ → ℝ → ℝ → ℕ → ℂ := fun g b B h r s A n => ∑ j ∈ Finset.range n, Lumen.KL.wave (Lumen.ParentPhases.phase g b B h s (A + ↑j) - Lumen.ParentPhases.phase g b B h r (A + ↑j))`
- `Lumen.ParentPhases.pair : ∀ {q A b B h r s : ℝ} {n : ℕ}, Lumen.ParentPhases.Span b B |h| r s A n → q = 3 / 2 ∨ q = 2 / 3 → have m := b * B; ‖∑ j ∈ Finset.range n, Lumen.KL.wave (h * m * ((b * (A + ↑j) + s) / m) ^ q) * (starRingEnd ℂ) (Lumen.KL.wave (h * m * ((b * (A + ↑j) + r) / m) ^ q))‖ ≤ 10 * B / (Real.pi * (|h| * (s - r)))`

**Other definitions**
- `domain` = [1/8, 1].
- `ord1 σ q x` = σqx^{q−1}; `ord2 σ q x` = σq(q−1)x^{q−2}.
- `coord b B r t` = (t + r/b)/B.
- `Lumen.ParentPhases.phase g b B h r t` = h·bB·g(coord).
- `speed u …` = h·b·u(coord); `bend v …` = (hb/B)·v(coord).
- `sep B h r s` = h(s−r)/B.
- `Lumen.ParentPhases.cost B h r s` = 10B/(π h(s−r)).

**Other theorems**
- `pos`: x > 0 on domain.
- `powers`: σx^q for (σ, q) = (1, 3/2) or (−1, 2/3) is Curved with ord1 and ord2.
- `location`: coord ∈ domain.
- `width`: coord s − coord r = (s−r)/(bB).
- `moves`: coord is increasing in r.
- `along`: the derivatives of phase and speed.
- `slope_ratio`: u y − u x = w(y−x) with w ∈ [1/5, 16].
- In `Lumen.ParentPhases.Span`: `sep_bounds` (0 < sep ≤ 1/32), `Span.inside`, `Span.strip` (sep/5 ≤ Δspeed ≤ 1 − sep/5), `falls` (Δspeed is antitone).
- `estimate`: ‖corr‖ ≤ cost, under Span and Curved.
- `reflect`: conj(wave x) = wave(−x).
- `corr_product`: corr as a product sum.
- `reverse_mode`: ‖corr(−h)‖ = ‖corr h‖.
- `graph`: the bound for x^q.
- `correlation`: the bound with |h|.
- `exact_phase`: phase of x^q = h·bB·((bt+r)/(bB))^q.

**Cited declarations:** `Lumen.KL.first_derivative`, `Lumen.KL.wave`, `point` and `between` (as printed in earlier batches).

**Notes:** no differences.

## 348 (`Lumen.WeightedParents`, in `sep264/`)
Per-file results (exit / warnings / s / sha256-16):
- WPGram 0/0/2.3/d270226016e2e15a; WPFar 0/0/2.5/48e9522fa77271cf; WPRow 0/0/2.4/754fc6cbf7723b93; WPPrefix 0/0/2.1/6659016333627274
- WPIntervals 0/0/2.4/bc22746d6cf57d1e; WPBound 0/0/2.6/14070dbd60023887; WPPeak 0/0/2.4/128c25fd72f9a85a; WPScale 0/0/2.4/61b1d46821fc741b
- Check348 (ours) 0/0/2.2/dc232ee8a30c85cf

**In full**
- `structure Lumen.WeightedParents.Data (q A B h : ℝ) (n b L : ℕ) (w : ℕ → ℂ) : Prop`, fields `power : q = 3 / 2 ∨ q = 2 / 3`, `base : 0 < b`, `scale : 0 < B`, `mode : 1 ≤ |h|`, `length : 0 < L`, `small : 32 * |h| * ↑L ^ 2 ≤ B`, `lo : B / 8 ≤ A`, `hi : A + ↑n ≤ B`, `mask : ∀ (r : ℕ), ‖w r‖ ≤ 1`
- `def Lumen.WeightedParents.entry : ℝ → ℝ → ℝ → ℝ → ℕ → (ℕ → ℂ) → ℕ → ℕ → ℂ := fun q A B h b w j r => have m := ↑b * B; w r * Lumen.KL.wave (h * m * ((↑b * (A + ↑j) + ↑r) / m) ^ q)`
- `def Lumen.WeightedParents.peak : (ℕ → ℂ) → ℕ → ℝ := fun x b => (Lumen.WeightedParents.cuts b).sup' ⋯ fun p => ‖∑ r ∈ Finset.Ico p.1 p.2, x r‖`
- `Lumen.WeightedParents.weighted : ∀ {q A B h : ℝ} {n b L : ℕ} {w : ℕ → ℂ}, Lumen.WeightedParents.Data q A B h n b L w → ∀ (a c : ℕ → ℕ), (∀ j ∈ Finset.range n, a j ≤ c j ∧ c j ≤ b) → ∑ j ∈ Finset.range n, ‖∑ r ∈ Finset.Ico (a j) (c j), Lumen.WeightedParents.entry q A B h b w j r‖ ^ 2 ≤ 8 * ↑n * ↑L ^ 4 + 56 * ↑(b / L ^ 2) ^ 2 * B * ↑L ^ 3`
- `power_scale : ∀ {q A B h : ℝ} {n b : ℕ} {w : ℕ → ℂ} {D : ℕ}, q = 3 / 2 ∨ q = 2 / 3 → (∀ (r : ℕ), ‖w r‖ ≤ 1) → 1 ≤ |h| → 32 * |h| ≤ ↑D → D ^ 5 ≤ b → ↑b ≤ B → B / 8 ≤ A → A + ↑n ≤ B → have P := fun j => Lumen.WeightedParents.peak (Lumen.WeightedParents.entry q A B h b w j) b; ↑D ^ 2 * ∑ j ∈ Finset.range n, P j ^ 2 ≤ 64 * B * ↑b ^ 2 ∧ ∀ (ε : ℝ), 0 < ε → ↑D ^ 2 * ↑{j ∈ Finset.range n | ε * ↑b ≤ P j}.card * ε ^ 2 ≤ 64 * B`

**Other definitions**
- `dot x n r s` = Σ_{j<n} x j s·conj(x j r).
- `Lumen.WeightedParents.block x H k` = Σ_{r∈[kH, kH+H)} x r.
- `budget x H K` = H + Σ_{k<K} ‖block‖.
- `cuts b` = {(a, c) : a ≤ c ≤ b}.

**Other theorems**
- `swap`: ‖dot r s‖ = ‖dot s r‖.
- `energy`: Σ_j ‖Σ_S x‖² ≤ Σ_{r,s} ‖dot‖.
- `trivial_dot`: ‖dot‖ ≤ n.
- `entry_le`: ‖entry‖ ≤ 1.
- `Lumen.WeightedParents.far`: for s ≤ b and L ≤ s−r ≤ L², ‖dot‖ ≤ 5B/L.
- `span_length`: n ≤ B.
- `band`: ‖dot‖ ≤ 5B/L + B·[s within distance L of r].
- `Lumen.WeightedParents.row`: each row sum is ≤ 7BL.
- `segment`: Σ_j ‖Σ over a block of L² digits‖² ≤ 7BL³.
- `tail_le`, `full_le`, `prefix_le`, `interval_le` (≤ 2·budget), `interval_sq` and `all_intervals`: the reduction from any interval to blocks.
- `Lumen.WeightedParents.whole`: each block satisfies the segment bound.
- `saving`: L·Σ ≤ 64Bb², for L⁵ ≤ b².
- `allowed`, `has_cuts`, `below`, `achieved`: properties of the peak.
- `maximal`: L·Σ peak² ≤ 64Bb².
- `exceptional`: L·#{ε b ≤ peak}·ε² ≤ 64B.

**Cited declaration:** `Lumen.ParentPhases.pair` (above).

**Notes:** no differences. Both displays match with D ≥ 32 forced; their threshold b ≥ ⌈32|h|⌉⁵ is a remark, not a Lean statement.

## 350 (`Lumen.PhaseIntervals`, in `sep264/`)
Per-file results (exit / warnings / s / sha256-16):
- PIKernel 0/0/2.3/c21f1740010ed6b7; PIArc 0/0/2.4/688b85d2dbab2e33; PIUpper 0/0/2.4/6ac6ab6f77d386b3
- PIDiscrepancy 0/0/2.4/6bc957e788fc8a51; PIParents 0/0/2.3/514ffa4235a89273; PIException 0/0/2.4/d8e07724742dd761
- PIRecord 0/0/2.6/6557c693641d01ee; PIEndpoints 0/0/2.5/1cca9f46c4541c98; PIAll 0/0/2.2/c1f9310e1eafa194; Check350 (ours) 0/0/2.2/6217fc75d80bccc5

**In full**
- `structure Lumen.PhaseIntervals.Arc (a l : ℝ) (f : ℝ → ℝ) : Prop`, fields `bounds : ∀ (y : ℝ), 0 ≤ f y ∧ f y ≤ 1`, `outside : ∀ (y : ℝ), l < Int.fract (y - a) → f y = 0`, `inside : ∀ (y : ℝ), 0 < Int.fract (y - a) → Int.fract (y - a) < l → f y = 1`
- `structure Lumen.PhaseIntervals.Grid (q A B : ℝ) (n b : ℕ) (w : ℕ → ℝ) : Prop`, fields `power : q = 3 / 2 ∨ q = 2 / 3`, `base : 0 < b`, `scale : ↑b ≤ B`, `lo : B / 8 ≤ A`, `hi : A + ↑n ≤ B`, `mask : ∀ (r : ℕ), 0 ≤ w r ∧ w r ≤ 1`
- `def Lumen.PhaseIntervals.hits : Finset ℕ → (ℕ → ℝ) → (ℕ → ℝ) → ℝ → ℝ → ℝ := fun S w x a l => ∑ i ∈ S, w i * Lumen.PhaseIntervals.test a l (x i)`
- `def Lumen.PhaseIntervals.loss : ℕ → ℝ → ℝ := fun D ρ => 2 * ρ + 1 / ↑D + 8 / (↑D * ρ)`
- `Lumen.PhaseIntervals.discrepancy : ∀ {D : ℕ} {S : Finset ℕ} {w : ℕ → ℝ} {l ρ : ℝ}, 0 < D → 0 < ρ → (∀ i ∈ S, 0 ≤ w i) → ∀ (x : ℕ → ℝ) (a : ℝ), 0 ≤ l → l ≤ 1 → |Lumen.PhaseIntervals.hits S w x a l - l * ∑ i ∈ S, w i| ≤ Lumen.PhaseIntervals.loss D ρ * ∑ i ∈ S, w i + Lumen.PhaseIntervals.remainder D S w x`
- `Lumen.PhaseIntervals.uniform : ∀ {D : ℕ} {w : ℕ → ℝ} {ρ q A B η : ℝ} {b n P : ℕ}, Lumen.PhaseIntervals.Grid q A B n b w → 0 < D → 32 * D ≤ P → P ^ 5 ≤ b → 0 < ρ → 0 < η → ∃ E ⊆ Finset.range n, ↑P ^ 2 * ↑E.card * η ^ 2 ≤ 256 * ↑D ^ 2 * B ∧ ∀ j ∈ Finset.range n, j ∉ E → ∀ (u v : ℕ), u ≤ v → v ≤ b → ∀ (a l : ℝ), 0 ≤ l → l ≤ 1 → |Lumen.PhaseIntervals.hits (Finset.Ico u v) w (Lumen.PhaseIntervals.value q A B b j) a l - l * ∑ r ∈ Finset.Ico u v, w r| ≤ (Lumen.PhaseIntervals.loss D ρ + η) * ↑b`
- `Lumen.PhaseIntervals.intervals : ∀ {w : ℕ → ℝ} {q A B : ℝ} {b n T : ℕ}, Lumen.PhaseIntervals.Grid q A B n b w → 0 < T → (32 * T ^ 4) ^ 5 ≤ b → ∃ E ⊆ Finset.range n, 4 * ↑T ^ 2 * ↑E.card ≤ B ∧ ∀ j ∈ Finset.range n, j ∉ E → ∀ (u v : ℕ), u ≤ v → v ≤ b → ∀ (a l : ℝ), 0 ≤ l → l ≤ 1 → |Lumen.PhaseIntervals.hits (Finset.Ico u v) w (Lumen.PhaseIntervals.value q A B b j) a l - l * ∑ r ∈ Finset.Ico u v, w r| ≤ 12 * ↑b / ↑T`
- `all_arcs`: the same hypotheses and conclusion shape as `intervals`, with `∀ (f : ℝ → ℝ), Lumen.PhaseIntervals.Arc a l f → |∑ r ∈ Finset.Ico u v, w r * f (Lumen.PhaseIntervals.value q A B b j r) - l * ∑ r ∈ Finset.Ico u v, w r| ≤ 12 * ↑b / ↑T` in place of the `hits` line.

**Other definitions**
- `modes D` = [−D, D] ∖ {0} (Spectrum.line erased at 0).
- `fourier S w x k` = Σ w_i e(k x_i).
- `remainder` = Σ over modes of ‖fourier‖.
- `node D S w x a j` = Σ w_i·weight D D (x_i + a) j.
- `nodesIn D l ρ` = {j < D : j/D < l + 2ρ}.
- `Lumen.PhaseIntervals.test a l y` = [fract(y−a) < l].
- `Lumen.PhaseIntervals.value q A B b j r` = m((b(A+j)+r)/m)^q with m = bB.
- `score` = peak of entry at mode k.
- `Lumen.PhaseIntervals.total` = Σ over modes of score.
- `Lumen.PhaseIntervals.bad` = {j < n : ηb ≤ total}.
- `controls S w x C`: every arc has error ≤ C.

**Other theorems**
- `node_identity`, `zero_line`, `node_upper`: the kernel.
- `complement_le`, `few_nodes` (#nodesIn ≤ (l+2ρ)D + 1) and `missed`: the arcs.
- `cover`, `Lumen.PhaseIntervals.accumulate`, `node_total`: the upper bounds.
- `one_side`, `mode_count` (2D), `mode_bound` and `loss_scale` (loss(T², 1/T) ≤ 11/T).
- `below_peak`, `digit_mass` and `one_frequency` (P²Σ score² ≤ 64Bb²).
- `Lumen.PhaseIntervals.good`: the error is ≤ (loss + η)b off the bad set.
- `total_sq` (P²Σ total² ≤ 256D²Bb²) and `few_bad`.
- `Lumen.PhaseIntervals.opposite`, `closed_upper` and `brackets`: every endpoint convention.

**Smoother statements the nine modules use.** None from `SSBounds` itself; all are in its closure:
- `Lumen.Smoothing.weight` (SMWeights), `mass_one`, `nonnegative`, `tail` (SMTail) and `Far` (SMAway);
- `Lumen.Spectrum.line`, `tent` and `tent_bounds` (SSPairs), and `complex_weight` (SSLine).

All are printed by `#check` in `Check350.log`, with `Lumen.WeightedParents.power_scale`.

**Notes:** no differences. The bounds 4T²|E| ≤ B and 12b/T under (32T⁴)⁵ ≤ b ≤ B match, and the mask is fixed before E.

## 352 (`Lumen.FirstLevel`, in `sep264/`)
Per-file results (exit / warnings / s / sha256-16):
- FLBend 0/0/2.6/e57a30a9a33a8ea2; FLScale 0/0/2.7/03a252a7b370fe32; FLMode 0/0/2.2/4d9cef4f194d17c3; FLCount 0/0/2.2/93403b8cfced506e
- Check352 (ours) 0/0/2.1/ced4b2af121621b8

**In full**
- `structure Lumen.FirstLevel.Window (A b : ℝ) (n : ℕ) : Prop`, fields `size : 1 ≤ b`, `lo : b / 8 ≤ A`, `hi : Lumen.KL.point A 1 (n - 1) ≤ b`
- `def Lumen.FirstLevel.sample : ℝ → ℝ → ℝ → ℕ → ℝ := fun q A b j => b * ((A + ↑j) / b) ^ q`
- `any_scale : ∀ {q A b l : ℝ} {n T : ℕ}, Lumen.FirstLevel.Window A b n → q = 3 / 2 ∨ q = 2 / 3 → 0 < T → ∀ {a : ℝ} {f : ℝ → ℝ}, 0 ≤ l → l ≤ 1 → Lumen.PhaseIntervals.Arc a l f → |∑ j ∈ Finset.range n, f (Lumen.FirstLevel.sample q A b j) - l * ↑n| ≤ 11 / ↑T * ↑n + 2 * ↑T ^ 2 * (350 * ↑T * √b)`
- `first_level : ∀ {q A b l : ℝ} {n T : ℕ}, Lumen.FirstLevel.Window A b n → q = 3 / 2 ∨ q = 2 / 3 → 0 < T → (700 * ↑T ^ 4) ^ 2 ≤ b → ∀ {a : ℝ} {f : ℝ → ℝ}, 0 ≤ l → l ≤ 1 → Lumen.PhaseIntervals.Arc a l f → |∑ j ∈ Finset.range n, f (b * ((A + ↑j) / b) ^ q) - l * ↑n| ≤ 12 * b / ↑T`

**Other theorems**
- `sized`: (n−1) ≤ b, with natural subtraction.
- `population`: n ≤ b, for b ≥ 8.
- `domain_at`: the sample lies in domain.
- `curved_mode`: ‖Σ wave(phase)‖ ≤ 320b√μ + 9/√μ, with μ = |h|/(5b), via `Lumen.Second.second_derivative` (C = 80).
- `control`: that bound is ≤ 350T√b, for 1 ≤ |h| ≤ T².
- `large_scale`: b ≥ 8 and 2T²·350T√b ≤ b/T.
- `Lumen.FirstLevel.single`: each mode is ≤ 350T√b.
- `Lumen.FirstLevel.combined`: remainder(T²) ≤ 2T²·350T√b.

**Cited declarations**
- `Lumen.Second.second_derivative` (in `SDTest`): for μ > 0, C ≥ 1, M ≥ 1 and (n−1) ≤ M, with μ ≤ |h| ≤ Cμ on `between r 1 n`, ‖Σ_{j<n} wave(F(r+j))‖ ≤ 4CM√μ + 9/√μ.
- `Lumen.KL.point : ℝ → ℝ → ℕ → ℝ`.
- `Lumen.PhaseIntervals.discrepancy`, `Arc` and `brackets` (above).

**Notes:** no differences. Their A + max(n−1, 0) ≤ b is `point A 1 (n−1) ≤ b` with ℕ subtraction, and 320 = 4·80.

## 344 (`Lumen.GridStart`, in `sep338/`)
Per-file results (exit / warnings / s / sha256-16):
- GDPoints 0/0/3.9/67614070b79bc812; GDInterval 0/0/2.5/b639c03ed4472457; GDRank 0/0/2.5/0fd3f599292e0050; GDPartition 0/0/2.3/4b99c71e2e699103
- GDCount 0/0/2.4/9ef84e4ccac7afc1; GDStart 0/0/2.8/058ff7ec299457a7; GDRecord 0/0/2.8/7b877a5e43448fd0; Check344 (ours) 0/0/2.2/eb741b85cf557cfb

**In full**
- `def Lumen.GridStart.fraction : ℕ → ℕ → Finset ℕ → ℝ := fun b T Z => MeasureTheory.volume.real (Lumen.GridStart.clean b T Z) / (99 / 200)`
- `Lumen.GridStart.discrepancy : ∀ {b : ℕ} {N : ℝ}, 0 < b → 0 < N → ∀ (T : ℕ) (Z : Finset ℕ) (ξ : ℝ), |↑(Lumen.GridRows.good b T Z N ξ).card - N * MeasureTheory.volume.real (Lumen.GridStart.clean b T Z)| ≤ 2 * ↑b ^ T - 1`
- `proportions : ∀ {b : ℕ} {N : ℝ}, 0 < b → 5 ≤ N → ∀ (T : ℕ) (Z : Finset ℕ) (ξ : ℝ), |↑(Lumen.GridRows.good b T Z N ξ).card / ↑(Lumen.GridRows.wide N ξ).card - Lumen.GridStart.fraction b T Z| ≤ 8 * ↑b ^ T / N`
- `Lumen.GridStart.start : ∀ {b T : ℕ} {N : ℝ} {Z : Finset ℕ} {α : ℝ}, 0 < b → 5 ≤ N → Z ⊆ Finset.range b → 2 * T ≤ Z.card → 0 < α → 2 * α ≤ Lumen.GridStart.fraction b T Z → 8 * ↑b ^ T ≤ α * N → ∀ (ξ : ℝ), α ≤ ↑(Lumen.GridRows.good b T Z N ξ).card / ↑(Lumen.GridRows.wide N ξ).card / Lumen.Endpoint.normalizer b Z.card T`
- `ample : ∀ {b p Q s : ℕ} {δ α : ℝ}, b = p * Q → b = 10 * s → 0 < δ → ↑p ^ (7 + δ) ≤ ↑Q → 0 < α → Lumen.GridSize.minimum δ α ≤ s → 2 * Lumen.GridSize.depth δ ≤ s → 8 * ↑b ^ Lumen.GridSize.depth δ ≤ α * Lumen.GridSize.grid b p s`
- `continuous_input : ∀ {b p Q s : ℕ} {δ α M : ℝ}, b = p * Q → b = 10 * s → 0 < δ → ↑p ^ (7 + δ) ≤ ↑Q → 0 < α → Lumen.GridSize.minimum δ α ≤ s → 2 * Lumen.GridSize.depth δ ≤ s → 0 < M → Lumen.UniformTransfer.startBase (Lumen.GridSize.rate δ) ≤ b → Lumen.WideCount.threshold M α ≤ b → ∀ (S : Finset ℕ), (∀ Z ⊆ Finset.range b, 7 * s ≤ Z.card → 2 * α ≤ Lumen.GridStart.fraction b (Lumen.GridSize.depth δ) Z) → (∀ Z ⊆ Finset.range b, 7 * s ≤ Z.card → ∀ (ξ : ℝ), 0 ≤ ξ → ξ < 1 → Lumen.WideCount.increments b Z.card (Lumen.GridSize.depth δ) s (Lumen.GridSize.rate δ) M (Lumen.WideCount.share b Z (Lumen.GridSize.grid b p s) ξ)) → have L := Lumen.GridSize.rows α (Lumen.GridSize.grid b p s) s; 0 < L ∧ α * Lumen.GridSize.grid b p s / (16 * 4 ^ s) ≤ ↑L ∧ Lumen.Cube.prefixCount p Q b s L S`

**Other definitions**
- `Lumen.GridStart.band` = [1/2, 199/200).
- `Lumen.GridStart.index b T t` = (full b T t).1 + (full b T t).2.
- `Lumen.GridStart.clean` = {t ∈ band : event b T Z t}.
- `Lumen.GridStart.piece k` = {t ∈ clean : index = k}.
- `Lumen.GridStart.points` = the good indices with index = k.

**Other theorems**
- `upper` (#J ≤ N(c−a) + 1) and `lower` (N(c−a) − 1 ≤ #J).
- `finite_volume` and `interval_error` (|#J − N·vol S| ≤ 1 on order-connected S ⊆ band).
- `in_band`, `index_lt` (index < 2b^T − 1), `Lumen.GridStart.ordered` and `connected`: pieces are order-connected.
- `pieces`, `measurable` (clean is measurable), `total_volume`, `mem_points` and `total_count`.
- `fraction_bounds` (0 ≤ fraction ≤ 1) and `band_error` (|#wide − 99N/200| ≤ 1).

**Cited declarations:** `Lumen.UniformTransfer.event`, `Lumen.Endpoint.normalizer`, `Lumen.GridRows.good`, `wide`, `density`, `Lumen.GridSize.grid`, `depth`, `minimum`, `prefix_rows`, and `Lumen.Cube.prefixCount` (type only).

**Notes:** no differences. |H − N·vol E| ≤ 2D − 1 and |H/W − vol E/(99/200)| ≤ 8D/N hold for any b ≥ 1, T ≥ 0 and N ≥ 5.

## Only in the logs
- The full printouts of all cited declarations are only in `logs/Check346.log`, `Check348.log`, `Check350.log`, `Check352.log` and `Check344.log`.
- So are the full statements of every declaration given above in ordinary mathematics only.

## End state
- **Hold file:** `~/research/keep-up.compile-2027-01-01d` was set at 23:58:47 UTC on 01-01 and removed at 00:06:20 UTC on 01-02. The off script then reported "eventeo powering off 2027-01-02T00:06:20".
- **Folders:** no new folders and no new scripts (`onew264w.sh` and `onew338w.sh` were used as they were).
- **Never done:** lake update, cache get, a Mathlib build, git fetch, git changes, contributed scripts run, Lean on ivory, use of /tmp or /dev/shm, pkill or pgrep.
- **Rule slips:** none.
