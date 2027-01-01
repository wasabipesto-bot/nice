# Compile 2027-01-01c (pull requests 336, 338, 340, 342; joint build of 335)

Recorded by the research coordinator at 2027-01-01 18:21 UTC from the compile agent's returned text (the agent's own write of this file was declined by its harness); the report's text is unchanged (four blank lines after the per-file results were removed to keep the file within 250 lines). Checked against the files beside it before recording: 36 logs, 35 ending in `rc 0` and the intended negative control `JointControl.log` in `rc 1`, none with a warning or `sorry`; the 29 hashes of `eventeo/local-sha.txt` equal those of `eventeo/remote-sha.txt` except the one line of `ISSpace` that the joint build changes on purpose; the 20 contributed sources in the list equal the working copy at `542265c9`.

**Summary**
- **Results:** all 20 contributed modules and the 4 check files exit 0 with 0 warnings.
- **Joint build of 335:** its 8 modules and `JointTransferCheck` (unmodified) exit 0. My reversed root and comparison root also exit 0. The negative control exits 1, as intended.
- **Theorem counts:** 20, 19, 15 and 11, the same as the assignment. Definitions: 3, 7, 5 and 7.
- **Axioms:** all 65 theorems use subsets of [propext, Classical.choice, Quot.sound]. Five use a strict subset, [propext, Quot.sound]:
  - `Lumen.GridRows.stride_pos` and `Lumen.GridRows.opposite`;
  - `Lumen.WideCount.sufficient`, `Lumen.WideCount.shrink` and `Lumen.WideCount.reserve`.
- **Versions:** Lean 4.36.0 and Mathlib fc4f59e5, the folders' toolchain. The 12-28 folder has the same `lean-toolchain` and `leanpath.txt`.
- **Working copy:** 542265c9. The assignment's 7e057388 is its parent; there is no diff in `contrib/lumen`.
- **Load:** `uptime` ran in every compile call; load averages stayed at or below 0.53.

**Before the first compile**
- **Rule-5 scan** of the 21 Lean files: the only hits are the nine `#print axioms` lines of `JointTransferCheck`.
- **Contributed scripts:** the five `reproduce.sh` and `stage.py` were read, not run. The `check.py` files import only the standard library.
  - Each offers `lake exe cache get` behind a variable; it was not used.
  - 340 and 342 fall back to `git archive`, and the notes suggest a `git fetch`. Neither was done.
  - The Pinned-extraction lines refer to a path outside `contrib/`; they were not run.
  - Nothing is suspicious.
- **Example file:** no NOTES ends with a Lean block (only `sh`/`bash` fences), so there is no example file.
- **Mathlib modules imported by name:** all seven are present (`MeasureTheory.Integral.Prod`, `Data.Nat.Digits.Lemmas`, `Analysis.SpecialFunctions.Pow.Real`, and `Tactic.Positivity`, `.FieldSimp`, `.Linarith`, `.Ring`).
- **Import order:** no change needed. It does matter that 340 imports `GRRecord` (338) and that 342's `GSLink` imports `WCRecord` (340).
- **Imported sources:** the closure of PRRecord and UTRecord is 154 modules (148 in `sep264/`, 6 in the common folder), all matching the working copy. Its `CRRecord` is clean-redraw's; the continuous-response one is not in it.
- **Name collisions:** none of the new module names exists in any folder on the paths used.
- **Hash lists in `eventeo/`:** `local-sha.txt` has 29 lines (21 sources plus the 8 joint inputs); `remote-sha.txt` has 29 (`sep264/` 5, `joint335/` 9, `sep338/` 15).

**Module counts** (sources / `.olean` files)

| Folder | Before | After |
|---|---|---|
| common | 126 / 143 | 126 / 143 |
| `sep264/` | 201 / 236 | 206 / 242 (336 and Check336) |
| `sep330/` | 8 / 10 | 8 / 10 |
| `sep338/` (new) | – | 15 / 18 (338, 340, 342 and three checks) |
| `joint335/` (new) | – | 8 / 11 |

The "before" numbers are the same as my last report.

**Search paths**
- 336: `sep264/build` : common build : Mathlib.
- 338, 340, 342: `sep338/build` : `sep264/build` : common build : `~/research/compile1228/build` (read only) : Mathlib.
- 335: `joint335/build` : `sep264/build` : common build : Mathlib.
- `sep330/build` is on none of them.

## Where `Product` came from (C4.41)
- `Product`, `Pick`, `LiftsGrid`, `Selected`, `Join`, `Mass` and `Pinned` were resolved from `~/research/compile1228/build`, the compile folder of 12-28. This is printed by an `#eval` in `Check338.log`.
- Nothing in that folder was changed or recompiled.
- **Source hashes** against the working copy:
  - `Product`, `Pick`, `LiftsGrid`: `cube-lifts`;
  - `Selected`: `selected-masks`;
  - `Join`, `Mass`: `full-heads`.
- **`Pinned`:** it is not in the working copy. Its source and `.olean` in that folder are byte-identical to those in `~/research/compile1228d/sep254`. It is not quoted; for its declarations the check files print signatures only (`#check`).
- In the same run, `UTRecord` and `CRRecord` were resolved from `sep264/build`.
- **Consequence:** anything that imports a module of 338, 340 or 342 needs `~/research/compile1228/build` on its path, as well as `sep338/build`. `sep264/` itself does not depend on the 12-28 folder.

## Pull request 336 (`Lumen.ParentArea`, in `sep264/`)
Per-file results (exit / warnings / s / sha256-16):
- ParentAreaTile 0/0/17.2/ec5ed229ab888c9f; ParentAreaPartition 0/0/2.8/43f4183bb6caabfe; ParentAreaIntegral 0/0/2.5/36f0bdf9db0d42d8
- ParentAreaCenter 0/0/2.5/6f3da2f8b829794c; ParentAreaRecord 0/0/2.4/12a9ddabe987d160; Check336 (ours) 0/0/2.3/30a1b07cf778d874
- **Count:** 20 theorems and 3 definitions.
- **Axioms:** all 20 use exactly the three standard axioms.
- **Imports:** 336's closure goes through PRRecord only, with the clean-redraw `CRRecord`.

**In full**
- `def Lumen.ParentArea.mean : ℕ → (ℝ × ℝ → ℂ) → Lumen.Parent.Idx → ℂ := fun P φ u => (∫ (z : ℝ × ℝ) in Lumen.ParentArea.tile P u, φ z) / ↑(MeasureTheory.volume.real (Lumen.ParentArea.tile P u))`
- `Lumen.ParentArea.identification : ∀ {P b : ℕ} {u : Lumen.Parent.Idx} {φ : ℝ × ℝ → ℂ}, 0 < P → 0 < b → u ∈ Lumen.PolyTest.nodes P → Lumen.ProductTest.Flat (P * b) φ → Lumen.ParentArea.mean P φ u = Lumen.DigitCenter.average P b φ u`
- `at_torus : ∀ {b m : ℕ} {φ : ℝ × ℝ → ℂ}, 0 < b → 0 < m → Lumen.ProductTest.Flat (b ^ m) φ → ∀ (v : ℝ × ℝ), Lumen.DigitCenter.differenceTest b m φ (Lumen.PolyTest.torus v) = φ (Lumen.PolyTest.torus v) - Lumen.ParentArea.mean (b ^ (m - 1)) φ (Lumen.DigitCenter.address (b ^ (m - 1)) (Lumen.PolyTest.torus v))`
- `Lumen.ParentArea.five : ∀ {b i d : ℕ} {N c γ : ℝ} {φ : ℝ × ℝ → ℂ} {U : ℤ × ℤ → ℂ}, 2 ≤ b → 0 < c → 0 < γ → 100 * γ < min c (1 - 4 * c) → ⌈100 / γ⌉₊ ≤ i → i ≤ d → d ≤ b / 10 → ↑b ^ ((1 - c + 6 * γ) * ↑d) ≤ N → ∀ (ξ : ℝ), Lumen.DigitCenter.UnitTest φ → Lumen.ProductTest.Flat (b ^ Lumen.Saving.splitIndex c i) φ → Lumen.Shift.bounded (Lumen.Saving.level b i c) N ξ U → have m := Lumen.Saving.splitIndex c i; have R := Lumen.Saving.level b i c; have P := b ^ (m - 1); ‖Lumen.Sampled.empirical N ξ fun t => U (Lumen.Shift.digits R t) * (φ (Lumen.PolyTest.torus (Lumen.PolyTest.curve R t)) - Lumen.ParentArea.mean P φ (Lumen.DigitCenter.address P (Lumen.PolyTest.torus (Lumen.PolyTest.curve R t))))‖ ≤ (64 + 36 * Real.pi ^ 2 + (32 + 40 * Real.pi + 36 * Real.pi ^ 2) + √(16 * Real.pi ^ 2 + 1024 * Real.pi + 837)) * ↑b ^ (-(γ * ↑i / 2))`

**Other definitions**
- `side P j` = [j/P, (j+1)/P).
- `tile P u` = side P u₁ × side P u₂.

**Other theorems** (P > 0 and b > 0 wherever used)
- `measurable_tile`: tiles are measurable.
- `Lumen.ParentArea.area`: volume tile = ofReal(1/P²).
- `mem_side`: x ∈ side P j iff ⌊Px⌋ = j.
- `inside`: for j < P, side ⊆ [0, 1).
- `in_square`: for u ∈ nodes P, the tile lies in InSquare.
- `addressed`: address P z = u on the tile.
- `corner`: point P u ∈ tile P u.
- `refine_side`: x ∈ side P j iff ∃ r < b with x ∈ side (Pb) (r + bj).
- `Lumen.ParentArea.partition`: tile P u = ⋃_{a ∈ nodes b} tile (Pb) (combine b u a).
- `Lumen.ParentArea.separate`: those children are pairwise disjoint.
- `real_area`: volume.real tile = 1/P².
- `flat_cell`: under Flat P, φ is constant on the tile.
- `flat_integrable`, `parent_integrable`: integrability on tiles.
- `integral_parent`: ∫_tile φ = (Pb)⁻²·Σ_{a ∈ nodes b} child P b φ u a, under Flat (Pb).
- `contains`: z ∈ tile P (address P z) on InSquare.
- `centered`: ∫_tile residual P b φ = 0.

**Cited declarations** (as printed in earlier batches): `Lumen.Replacement.paired` (C4.94), `Lumen.DigitCenter.average`, `child`, `address`, `UnitTest`, `differenceTest`, `residual`, `split_gap`, `Lumen.ProductTest.Flat`, `InSquare`, `Lumen.PolyTest.nodes`, `point`, `torus`, `curve`, `Lumen.Saving.splitIndex`, `level`, `Lumen.Shift.bounded`, `digits`.

**Notes:** no differences. The constant is 96 + 40π + 72π² + √…; the identity needs no boundedness of φ.

## Pull request 338 (`Lumen.GridRows`, in `sep338/`)
Per-file results (exit / warnings / s / sha256-16):
- GRTranslate 0/0/2.2/2708cf5dbb77dc5c; GRSample 0/0/2.7/47e781316dd17e7f; GRPlaces 0/0/2.4/5cebcbf74187d0bb
- GRLetters 0/0/2.2/d98aec0b4d288376; GRRows 0/0/2.2/21c1307558752fb4; GRRecord 0/0/2.3/3fd04704cb8bfa4d; Check338 (ours) 0/0/2.2/b4a6611d3addb7fe
- **Count:** 19 theorems and 7 definitions.
- **Axioms:** standard, with `stride_pos` and `opposite` at [propext, Quot.sound].

**In full**
- `def Lumen.GridRows.density : ℕ → ℕ → ℕ → ℝ := fun b p s => ↑b ^ s / ↑(Lumen.GridRows.stride b p s)`
- `def Lumen.GridRows.wide : ℝ → ℝ → Finset ℤ := fun N ξ => Finset.Ico ⌈N / 2 - ξ⌉ ⌈199 * N / 200 - ξ⌉`
- `def Lumen.GridRows.good : ℕ → ℕ → Finset ℕ → ℝ → ℝ → Finset ℤ := fun b s Z N ξ => {j ∈ Lumen.GridRows.wide N ξ | Lumen.UniformTransfer.event b s Z (Lumen.NearVertex.sample ξ N j)}`
- `def Lumen.GridRows.lowerCount : ℕ → ℕ → ℕ → ℝ → Prop := fun b s L N => ∀ Z ⊆ Finset.range b, 7 * s ≤ Z.card → ∀ (ξ : ℝ), 0 ≤ ξ → ξ < 1 → L ≤ (Lumen.GridRows.good b s Z N ξ).card`
- `def Lumen.GridRows.liftRow : ℕ → ℕ → ℤ → ℕ := fun a D i => a + D * i.toNat`
- `def Lumen.GridRows.headBlock : ℕ → ℕ → ℕ → ℕ → List ℕ := fun b x s k => List.take s (b.digits ((x * b ^ s) ^ k)).reverse`
- `Lumen.GridRows.rows : ∀ {p b s h L : ℕ} {E W Z : Finset ℕ}, 8 ≤ b → 0 < p → p ∣ b → h < p ^ s → ∀ (r : ℕ), Z ⊆ Finset.range b → 7 * s ≤ Z.card → Disjoint Z E → Disjoint Z W → Lumen.GridRows.lowerCount b s L (Lumen.GridRows.density b p s) → ∃ X, L ≤ X.card ∧ ∀ x ∈ X, Lumen.Cube.row p b s h r E W x`
- `input_two : ∀ {p Q b s L : ℕ}, b = p * Q → b = 10 * s → 0 < s → ∀ (S : Finset ℕ), Lumen.GridRows.lowerCount b s L (Lumen.GridRows.density b p s) → Lumen.Cube.prefixCount p Q b s L S`
- `rectangle : ∀ {p Q b s L : ℕ}, b = p * Q → b = 10 * s → 0 < s → p.Coprime Q → ∀ (S : Finset ℕ), S.Nonempty → (∀ η ∈ S, Lumen.Cube.admissible p Q b s η) → 0 < L → Lumen.GridRows.lowerCount b s L (Lumen.GridRows.density b p s) → ∃ X Y K E W r t, X.Nonempty ∧ Y.Nonempty ∧ L ≤ 2 ^ b * X.card ∧ S.card * (p - p / 2) ^ s ≤ p ^ s * (b * (2 ^ b * 2 ^ b) * Y.card) ∧ Niceness.JoinInput b X.toList Y.toList ∧ r + t ≡ 0 [MOD b - 1] ∧ Disjoint K E ∧ Disjoint K W ∧ Disjoint E W ∧ (∀ x ∈ X, Lumen.Selected.key b s x = K ∧ x ≡ r [MOD b - 1]) ∧ (∀ y ∈ Y, (Lumen.Full.low b y s).toFinset = E ∧ y ≡ t [MOD b - 1]) ∧ ∀ x ∈ X, ∀ y ∈ Y, Niceness.JoinPasses b x y ∧ (Niceness.joinWindow b x y).toFinset = W`

**Other definitions**
- `stride b p s` = (b−1)·p^{2s} (natural subtraction).

**Other theorems**
- `stride_pos`: stride > 0, for b > 1 and p > 0.
- `opposite`: ∃ r < b−1 with r + y ≡ 0 (mod b−1).
- `origin`: for p | b and h < p^s there is a < stride such that every a + stride·n equals p^s h + p^{2s} m and is ≡ r (mod b−1).
- `mem_wide`: i ∈ wide iff 1/2 ≤ (i+ξ)/N < 199/200, for N > 0.
- `nonneg`: wide indices are ≥ 0 when ξ < 1.
- `lift_inj`: liftRow is injective on wide, for D > 0.
- `lift_eq`: at ξ = a/stride and N = density, sample = liftRow/b^s, for i ≥ 0.
- `bounds`: 1/2 ≤ x/b^s < 199/200 gives b^s ≤ 2x and x < b^s.
- `length_power`: (xb^s)^k has 2sk base-b digits, for 2^k ≤ b and b^s ≤ 2x < 2b^s.
- `head_size`: headBlock has length s.
- `scale_power`: ⌊b^{2sk}(x/b^s)^k⌋ = (xb^s)^k.
- `leading`: headBlock[j] = Endpoint.letter b j ((x/b^s)^k), for j < s.
- `word_size`: leftWord has length 2s, for b ≥ 8.
- `word_mem`: each `written` letter occurs in leftWord.
- `clean_word`: event gives leftWord Nodup and ⊆ Z.
- `Lumen.GridRows.alphabet`: for b = 10s, #E ≤ 2s and #W ≤ s, 7s ≤ #(range b ∖ (E ∪ W)).

**Cited declarations**
- `Lumen.Cube.prefixCount`, `row`, `win`, `word`, `admissible`, `from_counts`; `Lumen.Full.low`, `leftWord`; `Lumen.Selected.key`.
- `Lumen.UniformTransfer.event`, `written`; `Lumen.NearVertex.sample`; `Lumen.Endpoint.letter`.
- `JoinInput`, `JoinPasses` and `joinWindow` are in `Niceness` (from `Pinned`); only their types are printed.

**Notes:** no differences. The costs L ≤ 2^b|X| and |S|(p−⌊p/2⌋)^s ≤ p^s·b·4^b·|Y| match, as do the sample [1/2, 199/200) and ξ ∈ [0, 1).

## Pull request 340 (`Lumen.WideCount`, in `sep338/`)
Per-file results (exit / warnings / s / sha256-16):
- WCReserve 0/0/2.3/9cc068fba6be414c; WCSum 0/0/2.3/a0444f216f69b39a; WCCount 0/0/2.4/633f4bdd79779a10; WCRecord 0/0/2.4/e8723d8b8494923d
- Check340 (ours) 0/0/2.1/9e86ebfe93162fdc
- **Count:** 15 theorems and 5 definitions.
- **Axioms:** standard, with `sufficient`, `shrink` and `reserve` at [propext, Quot.sound].

**In full**
- `def Lumen.WideCount.room : ℕ → ℕ → ℕ → Prop := fun b n d => b + 4 * d ≤ 2 * n + 2`
- `def Lumen.WideCount.increments : ℕ → ℕ → ℕ → ℕ → ℝ → ℝ → (ℕ → ℝ) → Prop := fun b n T d γ M f => ∀ (i : ℕ), T < i → i ≤ d → |f i - Lumen.CleanStep.factor b n (i - 1) * f (i - 1)| ≤ M * (4 ^ i * Lumen.Redraw.cost b i γ)`
- `def Lumen.WideCount.share : ℕ → Finset ℕ → ℝ → ℝ → ℕ → ℝ := fun b Z N ξ i => ↑(Lumen.GridRows.good b i Z N ξ).card / ↑(Lumen.GridRows.wide N ξ).card`
- `def Lumen.WideCount.threshold : ℝ → ℝ → ℕ := fun M δ => ⌈(4 * M * Lumen.UniformTransfer.C / δ) ^ (1 / 25)⌉₊`
- `def Lumen.WideCount.rowsNeeded : ℝ → ℝ → ℕ → ℕ := fun δ N s => ⌊δ * N / (8 * 4 ^ s)⌋₊`
- `Lumen.WideCount.transfer : ∀ {b n d T : ℕ} {γ M : ℝ} {f : ℕ → ℝ}, 2 ≤ b → Lumen.WideCount.room b n d → 0 < γ → 0 < M → Lumen.UniformTransfer.startBase γ ≤ b → ⌈100 / γ⌉₊ ≤ T → T ≤ d → Lumen.WideCount.increments b n T d γ M f → |f d / Lumen.Endpoint.normalizer b n d - f T / Lumen.Endpoint.normalizer b n T| ≤ 2 * M * Lumen.UniformTransfer.C / ↑b ^ 25`
- `Lumen.WideCount.original : ∀ {b d : ℕ} {N c γ : ℝ} {Z : Finset ℕ}, 2 ≤ b → 0 < c → 0 < γ → 100 * γ < min c (1 - 4 * c) → ⌈100 / γ⌉₊ ≤ d → d ≤ b / 10 → ↑b ^ ((1 - c + 6 * γ) * ↑d) ≤ N → ∀ (ξ : ℝ), Z ⊆ Finset.range b → Lumen.WideCount.room b Z.card d → Lumen.UniformTransfer.startBase γ ≤ b → have T := ⌈100 / γ⌉₊; |Lumen.UniformTransfer.A b d Z N ξ / Lumen.Endpoint.normalizer b Z.card d - Lumen.UniformTransfer.A b T Z N ξ / Lumen.Endpoint.normalizer b Z.card T| ≤ 2 * Lumen.UniformTransfer.C / ↑b ^ 25`
- `wide_lower : ∀ {b T s : ℕ} {N γ M δ : ℝ}, b = 10 * s → 0 < s → 5 ≤ N → 0 < γ → 0 < M → 0 < δ → Lumen.UniformTransfer.startBase γ ≤ b → Lumen.WideCount.threshold M δ ≤ b → ⌈100 / γ⌉₊ ≤ T → T ≤ s → (∀ Z ⊆ Finset.range b, 7 * s ≤ Z.card → ∀ (ξ : ℝ), 0 ≤ ξ → ξ < 1 → δ ≤ Lumen.WideCount.share b Z N ξ T / Lumen.Endpoint.normalizer b Z.card T ∧ Lumen.WideCount.increments b Z.card T s γ M (Lumen.WideCount.share b Z N ξ)) → Lumen.GridRows.lowerCount b s (Lumen.WideCount.rowsNeeded δ N s) N`

**Other theorems**
- `sufficient`: 7b ≤ 10n and d ≤ b/10 (natural division) give room.
- `shrink`: room at d gives room at i ≤ d.
- `reserve`: b^k ≤ 2^k·n.descFactorial k, for k ≤ 2d.
- `mass`: 1/4^d ≤ normalizer, for b ≥ 2.
- `positive`: normalizer > 0.
- `normalize_step`: the one-step bound with M becomes |x/p_i − y/p_{i−1}| ≤ M·C·ratio^i.
- `rounding`: |#wide − 99N/200| < 1.
- `samples`: for N ≥ 5, N/4 ≤ #wide.
- `propagate`: δ/2·4^{−d} ≤ f d.
- `Lumen.WideCount.count`: δN/(8·4^s) ≤ #good.
- `threshold_ok`: threshold ≤ b gives 2MC/b^25 ≤ δ/2.
- `enough`: 8·4^s ≤ δN gives rowsNeeded > 0.

**Cited declarations** (printed): `Lumen.UniformTransfer.C`, `K`, `startBase`, `ratio`, `A`, `bound`, `next_mass`, `accumulate`, `rate`; `Lumen.CleanStep.factor`, `step`; `Lumen.Endpoint.normalizer`, `normalizer_lower`; `Lumen.Redraw.cost`.

**Notes:** no differences.
- The factor (n−2i+2)(n−2i+1)/b² is `CleanStep.factor b n (i−1)` with ℕ subtraction; there is no truncation for n ≥ 7s ≥ 7i.
- b ≥ max(⌈16^{4/γ}⌉, ⌈(4MC/δ)^{1/25}⌉) and L = ⌊δN/(8·4^s)⌋ match.

## Pull request 342 (`Lumen.GridSize`, in `sep338/`)
Per-file results (exit / warnings / s / sha256-16):
- GSChoice 0/0/2.5/a78515071e455fbd; GSScale 0/0/2.4/0dafe2d9c1fdde5f; GSFloor 0/0/2.2/f62c268b0b901071
- GSRecord 0/0/2.1/e98ccbf4db9b68d2; GSLink 0/0/2.1/e5acfedc3dc4b9f0; Check342 (ours) 0/0/2.1/dac18376dca127f8
- **Count:** 11 theorems and 7 definitions.
- **Axioms:** all 11 use exactly the three standard axioms.

**In full**
- `def Lumen.GridSize.gap : ℝ → ℝ := fun δ => 1 / 8 - 1 / (8 + δ)`
- `def Lumen.GridSize.cut : ℝ → ℝ := fun δ => 1 / 4 - Lumen.GridSize.gap δ / 2`
- `def Lumen.GridSize.rate : ℝ → ℝ := fun δ => Lumen.GridSize.gap δ / 100`
- `def Lumen.GridSize.depth : ℝ → ℕ := fun δ => ⌈100 / Lumen.GridSize.rate δ⌉₊`
- `def Lumen.GridSize.grid : ℕ → ℕ → ℕ → ℝ := fun b p s => ↑b ^ s / ↑((b - 1) * p ^ (2 * s))`
- `def Lumen.GridSize.minimum : ℝ → ℝ → ℕ := fun δ α => max (Lumen.GridSize.depth δ) ⌈8 / α⌉₊`
- `params : ∀ {δ : ℝ}, 0 < δ → 0 < Lumen.GridSize.cut δ ∧ 0 < Lumen.GridSize.rate δ ∧ 100 * Lumen.GridSize.rate δ < min (Lumen.GridSize.cut δ) (1 - 4 * Lumen.GridSize.cut δ) ∧ 1 - Lumen.GridSize.cut δ + 6 * Lumen.GridSize.rate δ < 3 / 4 + Lumen.GridSize.gap δ`
- `Lumen.GridSize.sizes : ∀ {p Q b s : ℕ} {δ α : ℝ}, b = p * Q → b = 10 * s → 0 < δ → ↑p ^ (7 + δ) ≤ ↑Q → 0 < α → Lumen.GridSize.minimum δ α ≤ s → have c := Lumen.GridSize.cut δ; have γ := Lumen.GridSize.rate δ; have N := Lumen.GridSize.grid b p s; have L := Lumen.GridSize.rows α N s; 0 < c ∧ 0 < γ ∧ 100 * γ < min c (1 - 4 * c) ∧ ⌈100 / γ⌉₊ ≤ s ∧ ↑b ^ ((1 - c + 6 * γ) * ↑s) ≤ N ∧ 5 ≤ N ∧ 8 * 4 ^ s ≤ α * N ∧ 0 < L ∧ α * N / (16 * 4 ^ s) ≤ ↑L`
- `prefix_rows : ∀ {p Q b s : ℕ} {δ α M : ℝ}, b = p * Q → b = 10 * s → 0 < δ → ↑p ^ (7 + δ) ≤ ↑Q → 0 < α → Lumen.GridSize.minimum δ α ≤ s → 0 < M → Lumen.UniformTransfer.startBase (Lumen.GridSize.rate δ) ≤ b → Lumen.WideCount.threshold M α ≤ b → ∀ (S : Finset ℕ), (∀ Z ⊆ Finset.range b, 7 * s ≤ Z.card → ∀ (ξ : ℝ), 0 ≤ ξ → ξ < 1 → have f := Lumen.WideCount.share b Z (Lumen.GridSize.grid b p s) ξ; α ≤ f (Lumen.GridSize.depth δ) / Lumen.Endpoint.normalizer b Z.card (Lumen.GridSize.depth δ) ∧ Lumen.WideCount.increments b Z.card (Lumen.GridSize.depth δ) s (Lumen.GridSize.rate δ) M f) → have L := Lumen.GridSize.rows α (Lumen.GridSize.grid b p s) s; 0 < L ∧ α * Lumen.GridSize.grid b p s / (16 * 4 ^ s) ≤ ↑L ∧ Lumen.Cube.prefixCount p Q b s L S`

**Other declarations**
- `Lumen.GridSize.rows α N s` = ⌊αN/(8·4^s)⌋₊.
- `gap_bounds`: 0 < gap < 1/8.
- `depth_cost`: depth ≤ s gives 10000 ≤ gap·s and 64 ≤ s.
- `Lumen.GridSize.factor`: p^{7+δ} ≤ Q gives p ≤ b^{1/8−gap}.
- `density_bound`: b^{(3/4+ε)s} ≤ grid, for p ≤ b^{1/8−ε} and εs ≥ 1.
- `scales`: the two inequalities of `sizes` for N.
- `large`: b ≥ 64 gives 8^s ≤ N.
- `payment`: 8·4^s ≤ αN.
- `floor_bound`: L > 0 and αN/(16·4^s) ≤ L.
- `Lumen.GridSize.grid` is literally `Lumen.GridRows.density` unfolded, with (b−1) in ℕ.

**Notes:** no differences. ε = 1/8 − 1/(8+δ), c = 1/4 − ε/2, γ = ε/100 and the conditions of `sizes` match.

## Pull request 335: the joint build (`~/research/compile1228d/joint335/`)
- **(1) Sources:**
  - `LumenContinuousResponseRecord.lean` is a byte copy of `continuous-response/CRRecord.lean` (sha256 f83b7030795d0764…, equal).
  - The ISSpace diff is one line: `< import CRRecord` / `> import LumenContinuousResponseRecord` (new sha e04e7261ad607350…).
  - ISEnergy, ISRecord and CRGrid…CRRate are unmodified.
- **(2) Compiles:** search path as above. Each exit / warnings / s / sha256-16:
  - CRGrid 0/0/2.9/13dd28240bcc6f5c; CRAverage 0/0/2.6/ee9c798378c56607; CRBound 0/0/4.9/0e524917aa8d4a2a; CRRate 0/0/2.6/ce12937f1326d170
  - LumenContinuousResponseRecord 0/0/2.6/f83b7030795d0764; ISSpace 0/0/2.4/e04e7261ad607350; ISEnergy 0/0/2.4/7efd4a16c60e6f3e; ISRecord 0/0/2.6/237b5fc080e76554
  - The module logs keep their names in `logs/` (`CRGrid.log` … `ISRecord.log` there are joint-build runs).
- **(3) `JointTransferCheck.lean`**, unmodified (c7aca4d2b9a40d5c): exit 0, 0 warnings, 2.3 s. All nine declarations' axioms are exactly [propext, Classical.choice, Quot.sound].
  - Lean prints plain `#check` in binder form, so the contributed output is not text-comparable with my earlier logs.
  - My root `JointCompare.lean` (22d926d30f451cfd; same two imports; `#check @` and `#print axioms` of the nine) gives text identical, declaration for declaration, to the earlier logs:
    - `Lumen.Redraw.redraw` and `paired`: compile-2027-01-01 `Check320.log`;
    - `Lumen.ContinuousResponse.radius_gap` and `high`: `Check330.log`;
    - `Lumen.UniformTransfer.bound` and `uniform`: `Check324.log`;
    - `Lumen.IntegralSix.six`, `prepared` and `test`: `Check332.log`.
  - All nine are IDENTICAL.
  - Where the modules were found (from `JointCompare.log`): `CRRecord` from `sep264/build` (clean-redraw); `LumenContinuousResponseRecord` and `ISSpace` from `joint335/build`; `UTRecord` from `sep264/build`.
- **(4) Reversed root** `JointReverse.lean` (c6df4dc0bc9800d7: `import ISRecord`, `import UTRecord`, then the same nine lines): exit 0. Its output is identical to that of `JointTransferCheck`.
- **(5) Negative control** `JointControl.lean` (69d5589341aa9c4e; `import CRRecord` alone):
  - `CRRecord` was resolved from `sep264/build`, and `#check Lumen.Redraw.paired` succeeds.
  - `#check Lumen.ContinuousResponse.high` fails: `error(lean.unknownIdentifier): Unknown identifier `Lumen.ContinuousResponse.high``. Exit 1, as expected.
- **(6) Module name in declarations:** no declaration in the joint environment has a name containing `LumenContinuousResponseRecord` (0 found). The module itself is number 4745 of 4749 in the environment.
- **(7) Closure size:** by my count of import lines, `JointTransferCheck` holds 173 modules, itself included (164 from `sep264/` and the common folder, plus the 8 joint modules, plus the root). This is the same as the notes.
- **Notes:** no differences.

## Only in the logs
- The full printouts of every cited declaration are only in `logs/Check336.log`, `Check338.log`, `Check340.log` and `Check342.log`.
- So are the statements given above in ordinary mathematics only.
- The joint logs are `logs/JointTransferCheck.log`, `JointReverse.log`, `JointControl.log` and `JointCompare.log`.

## End state
- **Hold file:** `~/research/keep-up.compile-2027-01-01c` was set at 18:00:32 and removed at 18:11:38 UTC. The off script then reported "eventeo powering off 2027-01-01T18:11:38".
- **Folders:** new ones are `sep338/` and `joint335/`, with scripts `onew338w.sh` and `onewj335.sh`. Nothing else in `sep264/`, `sep330/` or the 12-28 folder was changed.
- **Never done:** lake update, cache get, a Mathlib build, git fetch, git changes, contributed scripts run, Lean on ivory, use of /tmp or /dev/shm, pkill or pgrep. No computation ran on ivory.
- **Rule slips:** none.
