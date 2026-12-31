# Compile 2026-12-31c: pull requests 310 (`sampled-diagonal`) and 312 (`high-lags`)

*Recorded by the research coordinator at 2026-12-31 17:59 UTC from the text the compile agent returned (the harness declined the agent's own write of this file). One change: the name of another project's hold file on the machine is left out in two places (marked "[another project's hold file]"); nothing else is changed. Checked against the files beside it before recording: 16 logs, each ending in `rc 0`, none with a warning, an error or `sorry`; the 13 source hashes of `eventeo/local-sha.txt` equal those of `eventeo/remote-sha.txt` and those of the public working copy; 36 axiom lines in `Check310.log` and `Check312.log`, all `[propext, Classical.choice, Quot.sound]`.*

**Setup**
- Public working copy HEAD is db01f3ee. 2925bb17 (named in the assignment) is its parent, and `git diff 2925bb17 HEAD -- contrib/lumen` is empty.
- Machine and folder: eventeo, `~/research/compile1228d/sep264/`, script `onew264w.sh`. Each file was compiled alone under `flock -w 240 ~/research/pr-lean.lock` with `-DwarningAsError=true`, a 300 s timeout and one ssh call per file.
- Versions: Lean 4.36.0 (611c117b) and Mathlib fc4f59e5. These are the folder's toolchain from earlier batches; I did not query them again this batch.
- Load: `uptime` ran in every compile call. Load averages were 0.08–0.33 and I saw no other heavy work. The other project's hold file was present the whole time; I did not look into its folders.

**Before the first compile**
- **Rule-5 scan** of the 13 files (sorry, admit, axiom, unsafe, implemented_by, extern, native_decide, opaque, set_option, macro/elab/syntax, #eval, run_cmd, IO, attribute, private): no hits.
- **Contributed scripts:** both `reproduce.sh` and both `check.py` were read, not run.
  - Each `reproduce.sh` offers `lake exe cache get` behind `GET_CACHE=1`; it was not used.
  - The scripts only compute, and I found nothing suspicious in them or in the notes.
- **Imports:** none of the 13 files imports a Mathlib module directly, so no Mathlib check was needed.
  - The order needed no change. HLSingle imports HLCurve, HLWindow and FJSums; HLWindow imports only HLShape.
  - The transitive closure of TSFrozen, NVWindow, SDGrid and FJSums is 80 modules. All are built in `sep264/` and all their source hashes match the working copy.
  - That gives 80 + 6 = 86 modules for 310 and 21 + 7 = 28 for 312, the counts in the two notes.
- **Name collisions:** none of the 13 module names, nor Check310, Check312 or Example312, exists in either folder.
- **Existing sources:**
  - Common folder: 126 sources, all matching the 28d–29j lists. My first comparison flagged `Joint.lean` only because it excluded sep254 names by name; the common Joint (77fbb29b) matches 28c/28d.
  - `sep264`: 145 sources, all matching the lists of 30a–30e, 31 and 31b.
- **Copies:** the 13 copied sources match the working copy (`local-sha.txt` and `remote-sha.txt`, 13 lines each).

## Pull request 310 (`Lumen.Sampled`)

| file | exit | warnings | s | sha256 (16) |
|---|---|---|---|---|
| STMove | 0 | 0 | 15.7 | 5b2e0d43f9381afd |
| STLocal | 0 | 0 | 2.3 | 6af5e8d5bbf300cb |
| STCell | 0 | 0 | 2.5 | 1ab1bb16b9a2a31f |
| STBoth | 0 | 0 | 2.2 | da9b8e45c7a2a64d |
| STScale | 0 | 0 | 2.5 | 31e72e79c9038fb9 |
| STRecord | 0 | 0 | 2.5 | 3b37efa7f8ad03fa |
| Check310 (ours) | 0 | 0 | 2.2 | e49dbd9aa51eeb27 |

- **Count:** 20 theorems and 9 definitions, as the assignment says.
- **Axioms:** all 20 use exactly [propext, Classical.choice, Quot.sound].

**Definitions, as Lean prints them**
- `def Lumen.Sampled.Regular : ℕ → (ℝ × ℝ → ℂ) → Prop := fun D F => ∀ (z v : ℝ × ℝ), ‖F z - F v‖ ≤ 8 * Real.pi * ↑D * (|z.1 - v.1| + |z.2 - v.2|)`
- `def Lumen.Sampled.cost : ℕ → ℕ → ℝ → ℝ → ℝ := fun D H β w => 256 * Real.pi * ↑D * ↑H * |β| * w`
- `def Lumen.Sampled.empirical : ℝ → ℝ → (ℝ → ℂ) → ℂ := fun N ξ f => (∑ j ∈ Lumen.NearVertex.window ξ N (1 / 2) (1 / 4), f (Lumen.NearVertex.sample ξ N j)) / ↑(Lumen.NearVertex.window ξ N (1 / 2) (1 / 4)).card`
- `def Lumen.Sampled.tag : ℝ → ℝ → ℝ := fun w t => Lumen.Intervals.start w (Lumen.PolyTest.cell w t)`
- `def Lumen.Sampled.atCurve : ℕ → ℝ → ℝ → (ℝ × ℝ → ℂ) → ℝ → ℂ := fun H R β F t => Lumen.Translate.powerTest H β F t (Lumen.PolyTest.torus (Lumen.PolyTest.curve R t))`
- `def Lumen.Sampled.atMean : ℕ → ℕ → ℝ → (Lumen.Translate.Freq → ℂ) → ℝ → ℂ := fun D H β a t => ↑(Lumen.Translate.diagonal D H β t a)`
- `def Lumen.Sampled.realAvg : ℝ → ℝ → (ℝ → ℝ) → ℝ`: the same body as `empirical`, in ℝ.
- `def Lumen.Sampled.response : ℕ → ℝ → ℝ → ℝ → Lumen.Translate.Freq → ℝ := fun H N ξ β k => Lumen.Sampled.realAvg N ξ fun t => ‖Lumen.Translate.pulse H β t k‖ ^ 2`
- `def Lumen.Sampled.spectrum : ℕ → ℕ → ℝ → ℝ → ℝ → (Lumen.Translate.Freq → ℂ) → ℝ := fun D H N ξ β a => ∑ k ∈ Lumen.ShellEnergy.box (D + 1), ‖a k‖ ^ 2 * Lumen.Sampled.response H N ξ β k`

**Definitions in ordinary mathematics**
- `empirical` and `realAvg` are the mean over W = {j ∈ ℤ : ⌈N/2 − ξ⌉ ≤ j < ⌈3N/4 − ξ⌉}, at t_j = (j + ξ)/N, divided by #W. An empty W gives 0.
- `tag w t` = 1/2 + ⌊(t − 1/2)/w⌋₊·w. The floor is a natural floor, so t < 1/2 gives 1/2.
- `Lumen.ShellEnergy.box (D+1)` = [−D, D]² ∩ ℤ².

**Theorems.** A star marks a full statement as Lean prints it. In the printout, `M R w` are implicit and `g : Grid M R N w` is `Lumen.ShellEnergy.Grid M R N w`.
- `motion`: for t, u ∈ [0, 1], |t − u| ≤ w, any β, h ∈ range H and any z: |(z + move β t h).1 − (z + move β u h).1| + |(…).2 − (…).2| ≤ 8·H·|β|·w.
- \*`shift_diff`: `0 < H → Regular D F → t ∈ Set.Icc 0 1 → u ∈ Set.Icc 0 1 → |t - u| ≤ w → ∀ (β : ℝ) (z : ℝ × ℝ), ‖Lumen.Translate.meanShift H β F t z - Lumen.Translate.meanShift H β F u z‖ ≤ 64 * Real.pi * ↑D * ↑H * |β| * w`
- \*`power_change`: `0 < H → Lumen.ProductTest.Small F → Regular D F → t ∈ Set.Icc 0 1 → u ∈ Set.Icc 0 1 → |t - u| ≤ w → ∀ (β : ℝ) (z : ℝ × ℝ), ‖Lumen.Translate.powerTest H β F t z - Lumen.Translate.powerTest H β F u z‖ ≤ cost D H β w`
- `avg_change`: for any finset s, any f, g, and B ≥ 0 with ‖f j − g j‖ ≤ B on s: ‖Σ_s f/#s − Σ_s g/#s‖ ≤ B. An empty s gives 0 ≤ B.
- \*`diagonal_change`: `0 < H → Small (poly D a) → Regular D (poly D a) → t ∈ Set.Icc 0 1 → u ∈ Set.Icc 0 1 → |t - u| ≤ w → ∀ (β : ℝ), ‖↑(Lumen.Translate.diagonal D H β t a) - ↑(Lumen.Translate.diagonal D H β u a)‖ ≤ cost D H β w`. The proof is one `avg_change` over `nodes (2D+1)` through `grid_mean`, with no sum of errors over frequencies.
- \*`tagged`: `Grid M R N w → ∀ {j : ℤ}, j ∈ Lumen.NearVertex.window ξ N (1 / 2) (1 / 4) → have t := Lumen.NearVertex.sample ξ N j; t ∈ Set.Icc 0 1 ∧ tag w t ∈ Set.Icc 0 1 ∧ |t - tag w t| ≤ w`
- `constant_mean`: under `Grid M R N w`, `Lumen.PolyTest.localMean R N ξ w i (fun _ => z) = z` for every i ∈ ℕ. This holds even for i ≥ M, because `window_pos` gives a positive count for every x.
- \*`target_tags`: `Grid M R N w → ∀ (ξ : ℝ) (v : ℝ → ℂ), (Lumen.PolyTest.target M N ξ w fun i => v (Lumen.Intervals.start w i)) = empirical N ξ fun t => v (tag w t)`
- \*`compare_tags`: `Grid M R N w → ∀ (ξ : ℝ) (v : ℝ → ℝ → ℂ) {B : ℝ}, 0 ≤ B → (∀ t ∈ Set.Icc 0 1, ∀ u ∈ Set.Icc 0 1, |t - u| ≤ w → ‖v t t - v t u‖ ≤ B) → ‖(empirical N ξ fun t => v t t) - empirical N ξ fun t => v t (tag w t)‖ ≤ B`
- \*`on_curve`: `Grid M R N w → 0 < H → Small F → Regular D F → ∀ (β ξ : ℝ), ‖empirical N ξ (atCurve H R β F) - Lumen.PolyTest.observed R N ξ w fun j => Lumen.Translate.powerTest H β F (Lumen.Intervals.start w j)‖ ≤ cost D H β w`
- \*`off_curve`: `Grid M R N w → 0 < H → Small (poly D a) → Regular D (poly D a) → ∀ (β ξ : ℝ), ‖(Lumen.PolyTest.target M N ξ w fun j => ↑(Lumen.Translate.diagonal D H β (Lumen.Intervals.start w j) a)) - empirical N ξ (atMean D H β a)‖ ≤ cost D H β w`
- \*`both`: `Grid M R N w → 0 < H → Small (poly D a) → Regular D (poly D a) → ∀ {δ : ℝ}, ‖(Lumen.PolyTest.observed R N ξ w fun j => Lumen.Translate.powerTest H β (poly D a) (Lumen.Intervals.start w j)) - Lumen.PolyTest.target M N ξ w fun j => ↑(Lumen.Translate.diagonal D H β (Lumen.Intervals.start w j) a)‖ ≤ δ → ‖empirical N ξ (atCurve H R β (poly D a)) - empirical N ξ (atMean D H β a)‖ ≤ 2 * cost D H β w + δ`
- `scaled_cost`: from `Lumen.Saving.Scale X G R D M` and H|β| ≤ G⁻¹: cost D H β (width M) ≤ 512π·(G³)⁻¹, where width M = 1/(4M).
- \*`total_cost`: `2 ≤ b → 0 < c → 0 < γ → 100 * γ < min c (1 - 4 * c) → ⌈100 / γ⌉₊ ≤ i → ↑H * |β| ≤ ↑b ^ (-(γ * ↑i)) → 2 * cost (Lumen.Saving.cutoff b i c γ) H β (Lumen.Saving.width (Lumen.Saving.cells b i c γ)) + 4 * ↑b ^ (-5 * γ * ↑i) ≤ (1024 * Real.pi + 4) * ↑b ^ (-3 * γ * ↑i)`
- `cast_avg`: empirical N ξ (fun t => ↑(f t)) = ↑(realAvg N ξ f).
- \*`swap`: `∀ (D H : ℕ) (N ξ β : ℝ) (a : Lumen.Translate.Freq → ℂ), empirical N ξ (atMean D H β a) = ↑(spectrum D H N ξ β a)`
- \*`on_sample`: `2 ≤ b → 0 < c → 0 < γ → 100 * γ < min c (1 - 4 * c) → ⌈100 / γ⌉₊ ≤ i → i ≤ d → d ≤ b / 10 → ↑b ^ ((1 - c + 6 * γ) * ↑d) ≤ N → 0 < H → ↑H * |β| ≤ ↑b ^ (-(γ * ↑i)) → Small (poly (Lumen.Saving.cutoff b i c γ) a) → Regular (Lumen.Saving.cutoff b i c γ) (poly (Lumen.Saving.cutoff b i c γ) a) → ∀ (ξ : ℝ), have D := Lumen.Saving.cutoff b i c γ; have R := Lumen.Saving.level b i c; |(realAvg N ξ fun t => ‖Lumen.Translate.meanShift H β (poly D a) t (Lumen.PolyTest.torus (Lumen.PolyTest.curve R t))‖ ^ 2) - spectrum D H N ξ β a| ≤ (1024 * Real.pi + 4) * ↑b ^ (-3 * γ * ↑i)`. Note that `b / 10` is natural division.
- `response_le`: for 0 < H, Lumen.Sampled.response H N ξ β k ≤ 1 for all N, ξ, β, k. An empty window gives 0.
- \*`bounded_test`: `∀ (N ξ : ℝ) (G V : ℝ → ℂ), (∀ j ∈ Lumen.NearVertex.window ξ N (1 / 2) (1 / 4), ‖G (Lumen.NearVertex.sample ξ N j)‖ ≤ 1) → ‖empirical N ξ fun t => G t * V t‖ ^ 2 ≤ realAvg N ξ fun t => ‖V t‖ ^ 2`. The same sample mean appears on both sides.
- \*`reduction`: the hypotheses of `on_sample`, then `∀ (ξ : ℝ) (G : ℝ → ℂ), (∀ j ∈ Lumen.NearVertex.window ξ N (1 / 2) (1 / 4), ‖G (Lumen.NearVertex.sample ξ N j)‖ ≤ 1) → have D := …cutoff b i c γ; have R := …level b i c; ‖empirical N ξ fun t => G t * Lumen.Translate.meanShift H β (poly D a) t (Lumen.PolyTest.torus (Lumen.PolyTest.curve R t))‖ ^ 2 ≤ spectrum D H N ξ β a + (1024 * Real.pi + 4) * ↑b ^ (-3 * γ * ↑i)`

**Cited declarations, one line each**
- `Lumen.Translate.frozen`: from b ≥ 2, the c/γ/i/d/N record hypotheses, d ≤ b/10, 0 < H and Small (poly D a), for every β, ξ and every τ : ℕ → ℝ: ‖observed (level) N ξ w (j ↦ powerTest H β (poly D a) (τ j)) − target M N ξ w (j ↦ diagonal D H β (τ j) a)‖ ≤ 4·b^(−5γi). Here D = cutoff, M = cells and w = width M. It needs no `Regular` and no H|β| bound.
- `Lumen.Translate.grid_mean`: for 2D < q, quadrature q (powerTest H β (poly D a) t) = diagonal D H β t a.
- `Lumen.Translate.pulse` = block H (β·slope k t)/H, where slope k t = k₁·2t + k₂·3t² and block H x = Σ_{a<H} e(a·x).
- `Lumen.Translate.diagonal D H β t a` = Σ_{k∈box(D+1)} |a_k|²·|pulse H β t k|².
- `Lumen.Translate.powerTest` = ↑(‖meanShift‖²).
- `Lumen.Translate.meanShift` = (Σ_{h<H} F(z + move β t h))/H, where move β t h = (hβ·2t, hβ·3t²).
- `Lumen.Translate.small`: for 0 < H, Small F implies Small (meanShift H β F t).
- `Lumen.Translate.mean_bound`: for 0 < H and ‖g j‖ ≤ B on range H, ‖Σ g/H‖ ≤ B.
- `Lumen.Translate.pulse_bound`: for 0 < H, ‖pulse‖ ≤ 1.
- `Lumen.PolyTest.observed R N ξ w F` = the W-mean of F(cell w t_j)(torus(curve R t_j)).
- `Lumen.PolyTest.target M N ξ w u` = Σ_{i<M} weight ξ N w i · u i.
- `Lumen.PolyTest.regroup`: under Grid, with F i 1-periodic for i < M, observed = grouped.
- `Lumen.PolyTest.grouped` = target of the localMeans.
- `Lumen.PolyTest.localMean` = the mean over window ξ N (start w i) w of f(curve R t_j), without torus.
- `Lumen.PolyTest.weighted_cs`: for r ≥ 0 with Σr = 1, |Σ r_i z_i|² ≤ Σ r_i|z_i|².
- `structure Lumen.ShellEnergy.Grid (m) (R N w)`, fields `0 < R`, `0 < N`, `0 < w`, `↑m * w = 1 / 4`, `2 ≤ N * w`, `R / N ≤ 1`.
- `structure Lumen.Saving.Scale (X G R) (D M)`, fields `1 ≤ X`, `16 ≤ G`, `X ^ 3 * G ^ 36 ≤ R`, `D = ⌈X * G⌉₊`, `M = ⌈X * G ^ 3 / 4⌉₊`. It holds equalities with ceilings, not D ≤ 2XG; that bound is derived as `Scale.freq`.
- `Lumen.PolyTest.record_grid`: the record hypotheses (without d ≤ b/10) give Grid (cells b i c γ) (level b i c) N (width (cells …)).
- `Lumen.Saving.record_scale`: from b ≥ 2, 0 ≤ c ≤ 1, 36γ ≤ 1 − 4c and 4 ≤ γi: Scale (b^{splitIndex c i}) (b^{γi}) (level) (cutoff) (cells).
- `Lumen.Saving.cutoff` = ⌈b^{splitIndex c i + γi}⌉₊, `cells` = ⌈b^{splitIndex + 3γi}/4⌉₊, `width M` = 1/(4M), `level` = b^{i − splitIndex c i} (natural subtraction in the exponent).
- `Lumen.Intervals.start w i` = 1/2 + i·w.
- `Lumen.PolyTest.cell w t` = ⌊(t − 1/2)/w⌋₊.
- `Lumen.PolyTest.cell_eq`: for 0 < N and 0 < w, j ∈ window ξ N (start w i) w implies cell w t_j = i.
- `Lumen.Intervals.cover`: for 0 < N, 0 < w and m·w = 1/4, the union over i < m of window ξ N (start w i) w equals window ξ N (1/2) (1/4).
- `Lumen.NearVertex.window ξ N x w` = Ico ⌈Nx − ξ⌉ ⌈N(x + w) − ξ⌉.
- `Lumen.NearVertex.sample ξ N j` = (j + ξ)/N.
- `Lumen.NearVertex.mem_window`: for 0 < N, j ∈ window iff x ≤ t_j < x + w.
- `Lumen.PolyTest.window_pos`: under Grid, every window ξ N x w has positive count. So a cell cannot be empty, because Grid's field 2 ≤ Nw forces it.
- `Lumen.PolyTest.curve R t` = (Rt², Rt³) and `Lumen.PolyTest.torus` = the pair of fractional parts.
- Also printed: `Lumen.ProductTest.Small f` (∀ z, ‖f z‖ ≤ 2), `Lumen.PolyTest.poly L a z` = Σ_{k∈box(L+1)} a_k·character k z, `Lumen.ShellEnergy.box`, `Lumen.Translate.move`, `Lumen.Translate.slope`, `Lumen.Translate.Freq` (= ℤ × ℤ).

**Differences from the notes (310):** none. The notes' displays match the printouts: the ‖·‖₁ Lipschitz constant 8πD, the constant 256π, 2B + δ, 512πY⁻³ and (1024π + 4)·b^(−3γi). Two points are room, not differences:
- `frozen` takes arbitrary times τ, and the left endpoints are used for them.
- `constant_mean` holds for every i.

## Pull request 312 (`Lumen.HighLag`)

| file | exit | warnings | s | sha256 (16) |
|---|---|---|---|---|
| HLShape | 0 | 0 | 2.4 | c693e92dc7e6f9be |
| HLStrip | 0 | 0 | 3.0 | 14365f0a990025d6 |
| HLCurve | 0 | 0 | 2.9 | 94dce2e95feda7f5 |
| HLWindow | 0 | 0 | 2.7 | e54e16da48e8ffe1 |
| HLSingle | 0 | 0 | 2.3 | bf37bfc59dac1304 |
| HLTotal | 0 | 0 | 2.5 | a3b213ff0c0d0576 |
| HLResponse | 0 | 0 | 2.4 | b09678aef8fb931d |
| Check312 (ours) | 0 | 0 | 2.2 | 0a3f201f2ce7bdfc |
| Example312 (ours) | 0 | 0 | 2.1 | 40e95c5d6d5c0e46 |

- **Count:** 16 theorems and 4 definitions (`W` is an `abbrev`), as the assignment says.
- **Axioms:** all 16 use exactly [propext, Classical.choice, Quot.sound].

**Definitions, as Lean prints them**
- `def Lumen.HighLag.rate : ℝ → ℝ → ℝ → ℤ → ℤ → ℝ → ℝ := fun T N ξ u v x => T / N * Lumen.KL.bend u v (Lumen.Second.grid ξ N x)`
- `def Lumen.HighLag.signal : ℝ → ℝ → ℝ → ℤ → ℤ → ℝ → ℝ := fun T N ξ u v x => Lumen.KL.speed T u v (Lumen.Second.grid ξ N x)`
- `@[reducible] def Lumen.HighLag.W : ℝ → ℝ → Finset ℤ := fun N ξ => Lumen.NearVertex.window ξ N (1 / 2) (1 / 4)`
- `def Lumen.HighLag.response : ℕ → ℝ → ℝ → ℝ → ℤ → ℤ → ℝ := fun H N ξ β u v => (∑ j ∈ Lumen.HighLag.W N ξ, ‖Lumen.Fejer.block H (Lumen.KL.speed β u v (Lumen.NearVertex.sample ξ N j)) / ↑H‖ ^ 2) / ↑(Lumen.HighLag.W N ξ).card`. This is Lean's division, so an empty W gives 0.

**Theorems.** A star marks a full statement as Lean prints it.
- `derivative`: signal T N ξ u v has derivative rate T N ξ u v x at every x, i.e. T(2u + 6vt)/N with t = (x + ξ)/N.
- `curvature`: rate has derivative T(6v)/N² at every x.
- `ordered`: for 0 < T and 0 < N, rate is MonotoneOn or AntitoneOn every set s.
- `limits`: if max|u||v| = K and t ∈ [0, 1], then |2u + 6vt| ≤ 8K and |6vt| ≤ 6|v|.
- \*`rate_bound`: `0 < T → 0 < N → 16 * (T * K) ≤ N → max |↑u| |↑v| = K → ∀ {x : ℝ}, Lumen.Second.grid ξ N x ∈ Set.Icc 0 1 → |rate T N ξ u v x| ≤ 1 / 2`
- \*`strip`: `0 < T → 0 < N → 16 * (T * K) ≤ N → max |↑u| |↑v| = K → 10 * |↑v| < K → (∀ x ∈ Lumen.KL.between (↑l) 1 n, Lumen.Second.grid ξ N x ∈ Set.Icc 0 1) → ∃ z, ∀ x ∈ Lumen.KL.between (↑l) 1 n, ↑z + T * K / N ≤ 1 * rate T N ξ u v x ∧ 1 * rate T N ξ u v x ≤ ↑z + 1 - T * K / N`
- \*`shallow`: `0 < T → 0 < N → 16 * (T * K) ≤ N → 1 ≤ T * K → max |↑u| |↑v| = K → 10 * |↑v| < K → (∀ x ∈ Lumen.KL.between (↑l) 1 n, Lumen.Second.grid ξ N x ∈ Set.Icc 0 1) → ‖∑ j ∈ Finset.range n, Lumen.KL.wave (signal T N ξ u v (Lumen.KL.point (↑l) 1 j))‖ ≤ 26 * N / √(T * K)`
- \*`curved`: `0 < T → 8 ≤ N → 16 * (T * K) ≤ N → 0 < K → max |↑u| |↑v| = K → K ≤ 10 * |↑v| → (∀ x ∈ Lumen.KL.between (↑l) 1 n, Lumen.Second.grid ξ N x ∈ Set.Icc 0 1) → ‖∑ j ∈ Finset.range n, Lumen.KL.wave (signal T N ξ u v (Lumen.KL.point (↑l) 1 j))‖ ≤ 26 * N / √(T * K)`
- \*`length`: `8 ≤ N → ∀ (ξ : ℝ), N ≤ 8 * ↑(W N ξ).card ∧ 0 < ↑(W N ξ).card`
- \*`reindex`: `8 ≤ N → ∀ (ξ T : ℝ) (u v : ℤ), ∃ l, (∀ x ∈ Lumen.KL.between (↑l) 1 (W N ξ).card, Lumen.Second.grid ξ N x ∈ Set.Icc 0 1) ∧ ∑ j ∈ W N ξ, Lumen.KL.wave (Lumen.KL.speed T u v (Lumen.NearVertex.sample ξ N j)) = ∑ j ∈ Finset.range (W N ξ).card, Lumen.KL.wave (signal T N ξ u v (Lumen.KL.point (↑l) 1 j))`
- \*`single`: `8 ≤ N → 0 < T → 0 < K → 16 * (T * K) ≤ N → max |↑u| |↑v| = K → ∀ (ξ : ℝ), ‖∑ j ∈ W N ξ, Lumen.KL.wave (Lumen.KL.speed T u v (Lumen.NearVertex.sample ξ N j))‖ ≤ 208 * ↑(W N ξ).card / √(T * K)`
- \*`moment_bound`: `8 ≤ N → 0 < β → 0 < K → 16 * (↑H * β * K) ≤ N → max |↑u| |↑v| = K → ∀ (ξ : ℝ), ∀ j ∈ Finset.Ico 1 H, ‖Lumen.Fejer.moment (W N ξ) (fun i => Lumen.KL.speed β u v (Lumen.NearVertex.sample ξ N i)) j‖ ≤ 208 * ↑(W N ξ).card / √(↑j * (β * K))`
- \*`lag_sum`: `0 < H → 0 < L → 0 ≤ C → (∀ j ∈ Finset.Ico 1 H, ‖Lumen.Fejer.moment s f j‖ ≤ C * ↑s.card / √(↑j * L)) → ∑ j ∈ Finset.Ico 1 H, ‖Lumen.Fejer.moment s f j‖ ≤ 2 * C * ↑s.card * ↑H / √(↑H * L)`
- \*`mean_square`: `0 < H → 0 < L → 0 ≤ C → 0 < ↑s.card → (∀ j ∈ Finset.Ico 1 H, ‖Lumen.Fejer.moment s f j‖ ≤ C * ↑s.card / √(↑j * L)) → (∑ i ∈ s, ‖Lumen.Fejer.block H (f i) / ↑H‖ ^ 2) / ↑s.card ≤ 1 / ↑H + 4 * C / √(↑H * L)`
- \*`estimate`: `8 ≤ N → 0 < β → 0 < K → 0 < H → 16 * (↑H * β * K) ≤ N → max |↑u| |↑v| = K → ∀ (ξ : ℝ), Lumen.HighLag.response H N ξ β u v ≤ 1 / ↑H + 832 / √(↑H * β * K)`
- \*`saving`: `8 ≤ N → 0 < β → 0 < K → 0 < H → 16 * (↑H * β * K) ≤ N → max |↑u| |↑v| = K → 0 < a → 1 ≤ a * ↑H → 1 ≤ a ^ 2 * (↑H * β * K) → ∀ (ξ : ℝ), Lumen.HighLag.response H N ξ β u v ≤ 833 * a`

**Cited declarations, one line each**
- `Lumen.KL.first_derivative`: for 0 < δ ≤ 1/2 and 0 < h, F continuous on [r, point r h (n−1)], F′ = g on `between r h n`, a + δ ≤ h·g ≤ a + 1 − δ there (a ∈ ℤ), and g monotone or antitone there: ‖Σ_{j<n} e(F(r + jh))‖ ≤ q(δ/2) ≤ 2/(πδ).
- `Lumen.KL.wave x` = exp(2πix), and `Lumen.KL.unit_wave` gives ‖wave x‖ = 1.
- `Lumen.KL.speed R u v t` = R(2ut + 3vt²), and `Lumen.KL.bend u v t` = 2u + 6vt.
- `Lumen.KL.between r h n` = Ioo r (point r h (n − 1)) (natural subtraction), and `Lumen.KL.point r h j` = r + j·h.
- `Lumen.Second.speed_deriv`: speed R u v has derivative R·bend u v t.
- `Lumen.Second.small_span`: for 0 < μ ≤ 1/4, F continuous on [r, r + (n−1)], F′ = g and g′ = h on the open span, μ ≤ |h| there, and g x − g y ≤ 1 there: ‖Σ_{j<n} e(F(r + j))‖ ≤ 13/√μ.
- `Lumen.Second.grid ξ N x` = (x + ξ)/N.
- `Lumen.Fejer.block H x` = Σ_{a<H} e(a·x), and `Lumen.Fejer.moment s f h` = Σ_{i∈s} e(h·f i).
- `Lumen.Fejer.total`: for 0 < H, Σ_s |block H (f i)|² = #s·H + 2·Σ_{h∈[1,H)} (H − h)·Re moment s f h.
- `Lumen.Fejer.reciprocal_sum`: Σ_{h∈[1,H)} 1/√h ≤ 2√H for every H.
- `Lumen.NearVertex.window` and `Lumen.NearVertex.sample`: as under 310.
- `Lumen.NearVertex.mem_window`: as under 310.
- `Lumen.NearVertex.window_card`: for 0 < N and 0 < w, |#window ξ N x w − Nw| < 1.

**Differences from the notes (312):** none. The notes' displays match: 208·m_W/√(TK), 1/H + 832/√(HβK), 833a, 26N/√(TK) in both cases, and |m_W − N/4| < 1.

**Assignment name corrections.** Lean reports these names:
- The cited `Lumen.NearVertex.grid` does not exist. HLShape uses `Lumen.Second.grid`, which is printed instead.
- `speed_deriv` is `Lumen.Second.speed_deriv`, not in `Lumen.KL`.
- `between` and `point` are `Lumen.KL.between` and `Lumen.KL.point`, not in `Lumen.Second`.
- No `Lumen.Second.point` or `Lumen.Second.between` exists in the sources.

## Example312.lean (ours, not one of the pull request's modules)

- The file holds the Lean block at the end of `contrib/lumen/high-lags/NOTES.md`, copied unchanged from the line after "```lean" to the line before the closing fence. It is 16 lines and imports STRecord and HLResponse.
- sha256: 40e95c5d6d5c0e46f99cd3e5f66fd93d49eb4e7a92ff7d75a0509c114e3a9bce.
- Compiled last with warnings as errors: exit 0, 0 warnings, 2.1 s.
- It proves `Lumen.Sampled.response H N ξ β (u,v) ≤ 833*a` under the hypotheses of `Lumen.HighLag.saving`. The step is `β·slope (u,v) t = speed β u v t` by `ring`.
- So the ρ of `saving`/`estimate` (`Lumen.HighLag.response`) and `Lumen.Sampled.response` at k = (u, v) compile as the same quantity under these hypotheses.

## Only in the logs

- **`Check310.log`** (full printouts). Statements given above only in ordinary mathematics:
  - `motion`, `avg_change`, `constant_mean`, `scaled_cost`, `cast_avg` and `response_le`;
  - all 310 cited declarations;
  - the full bodies of `realAvg`, `Small`, `poly`, `box`, `move`, `slope` and `Freq`.
- **`Check312.log`** (full printouts). Statements given above only in ordinary mathematics:
  - `derivative`, `curvature`, `ordered` and `limits`;
  - all 312 cited declarations.

## Counts, files, end state

- **Module counts:**
  - `sep264/` before: 145 sources and 169 `.olean` files.
  - `sep264/` after: 158 sources and 185 `.olean` files (13 modules plus Check310, Check312 and Example312).
  - Common folder: 126 sources and 143 `.olean` files, unchanged. `build/Growth.olean` is still d6c52a76.
- **Where the files are:** Check310.lean, Check312.lean, Example312.lean, local-sha.txt and remote-sha.txt are in `contrib-checks/compile-2026-12-31c/eventeo/`. The 16 logs are in `contrib-checks/compile-2026-12-31c/logs/`.
- **End state:**
  - My hold file `~/research/keep-up.compile-2026-12-31c` was removed at 17:56:41 UTC.
  - `bash -l ~/research/scripts/off_if_idle.sh` reported "eventeo stays up: keep-up file [another project's hold file]; containers running" (rc 1). The other project's hold file was still there and untouched.
- **Never done:** lake update, cache get, a Mathlib build, git changes to the working copy, Lean on ivory, use of /tmp or /dev/shm, pkill or pgrep.
- **Slip:** while copying the sources the remote hash output went for a few seconds to a stray file, `contrib-checks/.r31c`, in the program directory; its 13 lines were moved into `eventeo/remote-sha.txt` and the file was deleted in the next call.
