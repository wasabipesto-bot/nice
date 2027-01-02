# Compile 2027-01-02 (pull requests 354, 356, 358, 360, 362, 364, 366, 368, 370, 372)

Recorded by the research coordinator at 2027-01-02 06:18 UTC from the compile agent's returned text (the agent's own write of this file was declined by its harness); the report's text is unchanged. Checked against the files beside it before recording: 68 logs (58 modules, 10 check files), every one ending in `rc 0`, none with a warning or `sorry`; the 58 hashes of `eventeo/local-sha.txt` equal those of `eventeo/remote-sha.txt`; the 58 contributed sources in the list equal the working copy at `e5bc5809`.

## Summary
- All 58 contributed modules and the 10 check files: exit 0, 0 warnings, under warnings as errors.
- Theorem counts: 17, 23, 21, 21, 17, 26, 14, 17, 11 and 12 (179 in all). They equal the assignment's counts.
- Axioms: all 179 theorems depend on exactly [propext, Classical.choice, Quot.sound].
- Versions: Lean 4.36.0 and Mathlib fc4f59e5 (the toolchain of these folders).
- Working copy: at e5bc5809. Its parent is 254219c5, and there is no diff in `contrib/lumen` between the two.
- Load on the build machine: every compile call ran `uptime`; the load stayed at or below 0.60.

### Pre-checks
- **Rule-5 scan** of the 58 Lean files: no hits. The files contain no string literals.
- **Contributed scripts:** the ten `reproduce.sh` were read, not run.
  - Each offers `lake exe cache get` behind a variable, and a `git fetch` of pull-request heads from the project repository. Neither was done.
  - Only 362's script regenerates the extracted statement file from outside the contribution. It was not run. (The assignment said "from 362 on"; in fact only 362's script does this.)
  - Each `check.py` imports the standard library only. Nothing is suspicious.
- **Example file:** no NOTES contains a Lean block, so there is none in this batch.
- **Mathlib:** no module imports Mathlib by name.
- **Build order:** the assignment's order needed no correction.
- **Name collisions:** none. No new module or check name exists in any folder on the paths used, the 2026-12-28 folder included.
- **Imported sources:** `FLCount` and `GDStart` match the working copy (93403b8cfced506e and 058ff7ec299457a7). Their closures are the ones checked in the last two batches.
- **Hash lists:** 58 lines each, all matching (52 in `sep264/`, 6 in `sep338/`). They are in `eventeo/` and copied to `logs/`.

### Where each batch was built
| Pull requests | Folder | Search path |
|---|---|---|
| 354, 356, 358, 360, 364, 366, 368, 370, 372 (52 modules) | `sep264/` | `sep264/build` : common : Mathlib |
| 362 (6 modules) | `sep338/` | `sep338/build` : `sep264/build` : common : `~/research/compile1228/build` (read only, last before Mathlib) |

- `sep330/` is on neither path.
- The extracted statement file is the one already on the machine. It was not regenerated, copied or quoted.

### Module counts (sources / oleans)
| Folder | Before | After | Change |
|---|---|---|---|
| common | 126 / 143 | 126 / 143 | none |
| `sep264/` | 232 / 272 | 284 / 333 | +52 modules, 9 check oleans |
| `sep330/` | 8 / 10 | 8 / 10 | none |
| `sep338/` | 22 / 26 | 28 / 33 | +6 modules, 1 check olean |
| `joint335/` | 8 / 11 | 8 / 11 | none |

The "before" numbers are the same as in my last report.

### Cited declarations the assignment asked for
| Pull request | Declaration | Note |
|---|---|---|
| 354 | `Lumen.FirstLevel.first_level` | printed in `Check354.log` |
| 362 | `Lumen.UniformTransfer.event` | — |
| 362 | From 344: `Lumen.GridStart.band`, `in_band`, `clean`, `finite_volume`, `fraction`, `proportions` | These are the 344 statements its modules use. 362 does **not** use `Lumen.GridStart.points`: `FVInterval` defines its own `Lumen.FirstVolume.points`. It also uses `Lumen.GridRows.good` and `wide` (338) and `Lumen.Endpoint.letter`. |
| 364 | C4.109 = `Lumen.PhaseIntervals.all_arcs` (350) | Used in `SCWeighted` with `Arc`, `Grid` and `value`. Seen through `SCGap`'s `import CUPiece` → CUUnit → … → CUModel → `MTRobust` → … → MTCuts's `import FLCount` → FLMode → FLBend/FLScale → `PIAll`. |

- Only in the logs: the full printouts of every declaration given below in ordinary mathematics only, and of the cited declarations.
- The per-file line format is exit / warnings / seconds / first 16 hex digits of the sha256.

## 354 (`Lumen.Moving`, in `sep264/`)
Per-file results:
- MTCuts 0/0/14.9/5f4cb5d6cf2de8d5; MTBands 0/0/2.2/51345e1d354f1c4a; MTTest 0/0/3.6/c95180635d1b65d7; MTBound 0/0/2.5/dab3a05f8d1dcb35
- MTCount 0/0/2.4/4f78c670a4a9e30c; MTRobust 0/0/2.4/8aa7bb87767e2388; Check354 (ours) 0/0/2.1/957d43c8a6507409

In full (as Lean prints them):
- `def Lumen.Moving.Trend : ℕ → (ℕ → ℝ) → Prop := fun n f => MonotoneOn f ↑(Finset.range n) ∨ AntitoneOn f ↑(Finset.range n)`
- `def Lumen.Moving.Slopes : ℕ → (ℕ → ℝ) → Prop := fun n a => ∀ i ∈ Finset.range n, 2 / 3 ≤ a i ∧ a i ≤ 1`
- `def Lumen.Moving.accept : ℝ → ℝ → ℝ → ℝ := fun z t y => if Int.fract y ≤ Lumen.Moving.left t + z ∨ Lumen.Moving.right t - z ≤ Int.fract y then 1 else 0`
- `def Lumen.Moving.rate : ℝ → ℝ := fun t => 2 / 5 + 19 / 50 * t`
- `def Lumen.Moving.depth : ℝ → ℝ := fun t => 3 / 10 * (1 + 1 / t) + 1 / 100`
- `Lumen.Moving.moving : ∀ {n K : ℕ} {E : ℝ} {x θ : ℕ → ℝ}, Lumen.Moving.Fixed n x E → Lumen.Moving.Trend n θ → ∀ (c : Bool), (∀ i ∈ Finset.range n, 0 ≤ θ i ∧ θ i ≤ 1) → 0 < K → |∑ i ∈ Finset.range n, (Lumen.Moving.cut c (θ i) (x i) - θ i)| ≤ (↑K + 1) * E + ↑n * (1 / ↑K)`
- `Lumen.Moving.first_count : ∀ {n K : ℕ} {q A b z : ℝ} {a : ℕ → ℝ}, Lumen.FirstLevel.Window A b n → q = 3 / 2 ∨ q = 2 / 3 → Lumen.Moving.Slopes n a → Lumen.Moving.Trend n a → |z| ≤ 1 / 10 → 0 < K → (700 * (↑K ^ 2) ^ 4) ^ 2 ≤ b → |∑ i ∈ Finset.range n, Lumen.Moving.accept z (a i) (Lumen.FirstLevel.sample q A b i) - ∑ i ∈ Finset.range n, (Lumen.Moving.rate (a i) + 2 * z)| ≤ 50 * b / ↑K`
- `Lumen.Moving.stable`: the hypotheses of `first_count`, then `∀ (f : ℕ → ℝ), (∀ i ∈ Finset.range n, Lumen.Moving.accept (-z) (a i) (Lumen.FirstLevel.sample q A b i) ≤ f i ∧ f i ≤ Lumen.Moving.accept z (a i) (Lumen.FirstLevel.sample q A b i)) → |∑ i ∈ Finset.range n, f i - ∑ i ∈ Finset.range n, Lumen.Moving.rate (a i)| ≤ 50 * b / ↑K + 2 * z * ↑n`
- `Lumen.Moving.unshifted : ∀ {n K : ℕ} {q A b : ℝ} {a : ℕ → ℝ}, Lumen.FirstLevel.Window A b n → q = 3 / 2 ∨ q = 2 / 3 → Lumen.Moving.Slopes n a → Lumen.Moving.Trend n a → 0 < K → (700 * (↑K ^ 2) ^ 4) ^ 2 ≤ b → |(∑ i ∈ Finset.range n, if Int.fract (Lumen.FirstLevel.sample q A b i) ≤ 1 - a i * Lumen.Moving.depth (a i) ∨ 1 - a i * (1 - Lumen.Moving.depth (a i)) ≤ Int.fract (Lumen.FirstLevel.sample q A b i) then 1 else 0) - ∑ i ∈ Finset.range n, (2 / 5 + 19 / 50 * a i)| ≤ 50 * b / ↑K`

Other definitions, in ordinary mathematics:
- `Lumen.Moving.cut c t y` = [fract y < t, or c and fract y = t].
- `Fixed n x E`: for every cut 0 ≤ u ≤ v ≤ n, every c and every t ∈ [0,1], |Σ_{u≤i<v}(cut − t)| ≤ E.
- `bin K y` = ⌊yK⌋₊.
- `left t` = 1 − t·depth t; `right t` = 1 − t(1 − depth t).

Other theorems:
- `increasing`: cut is monotone in t. `arc_cut`: cut is an `Arc` at 0 of length t. `fixed_grid`: `first_level` gives `Fixed` with E = 12b/T.
- `bin_mono`: bin is monotone. `bin_range`: bin K t ≤ K. `sandwich`: k/K ≤ t ≤ min(1, (k+1)/K).
- `consecutive`: each fibre of the bin map under a monotone θ is a consecutive range of indices.
- `formulas`: left = 0.7 − 0.31t and right = 1.3 − 0.69t, for t ≥ 2/3.
- `separated`: 0 ≤ left + z < right − z ≤ 1.
- `shifted_trend`: the shifted cut-points stay monotone.
- `split_test`: accept − (rate + 2z) is the difference of two cut terms.
- `band_error`: each bin costs E plus #bin·(1/K).
- `two_cuts`: the error of the accept count is ≤ 2((K+1)E + n/K).

Notes: no differences. b ≥ (700K⁸)², the bounds 50b/K and 50b/K + 2zn, and A + max(n−1, 0) ≤ b (`Window`) all match. `stable` allows |z| ≤ 1/10; the notes state 0 ≤ z.

## 356 (`Lumen.CurvedUnits`, in `sep264/`)
Per-file results:
- CUModel 0/0/2.6/215433b296eec8ae; CUCells 0/0/2.4/c366d697a4c08eb1; CUCompare 0/0/2.5/7e8f6e8206ad934c; CUPowers 0/0/9.4/24da7aa24bc3bad5
- CUUnit 0/0/2.5/eab05528f54032ab; CUPiece 0/0/2.6/a2789012dac18971; Check356 (ours) 0/0/2.1/bb9fbf27da48bec9

In full (as Lean prints them):
- `structure Lumen.CurvedUnits.Model (Y F : ℝ → ℝ) (a ε : ℝ) : Prop`, fields: `cont : ContinuousOn Y Lumen.CurvedUnits.unit`, `grows : StrictMonoOn Y Lumen.CurvedUnits.unit`, `span : Y 1 ≤ Y 0 + 1`, `slopes : ∀ t ∈ Lumen.CurvedUnits.unit, 2 / 3 ≤ F t ∧ F t ≤ 1`, `ref : 2 / 3 ≤ a ∧ a ≤ 1`, `drift : ∀ t ∈ Lumen.CurvedUnits.unit, |F t - a| ≤ ε`, `affine : ∀ t ∈ Lumen.CurvedUnits.unit, |Y t - (Y 0 + a * t)| ≤ ε`
- `def Lumen.CurvedUnits.Long : (ℝ → ℝ) → (ℝ → ℝ) → Prop := fun Y F => ∃ r ∈ Lumen.CurvedUnits.unit, (r = 0 ∨ Y r = ↑⌊Y r⌋) ∧ r + Lumen.Moving.depth (F r) ≤ 1 ∧ ∀ t ∈ Set.Ico r (r + Lumen.Moving.depth (F r)), ⌊Y t⌋ = ⌊Y r⌋`
- `def Lumen.CurvedUnits.hit : (ℝ → ℝ) → (ℝ → ℝ) → ℝ := fun Y F => if Lumen.CurvedUnits.Long Y F then 1 else 0`
- `structure Lumen.CurvedUnits.Piece (q b A : ℝ) (n : ℕ) : Prop`, fields: `exponent : Lumen.CurvedUnits.power q`, `low : b / 8 ≤ A`, `high : A + ↑n ≤ b`, `bounds : ∀ t ∈ Set.Icc A (A + ↑n), 2 / 3 ≤ Lumen.CurvedUnits.slope q (t / b) ∧ Lumen.CurvedUnits.slope q (t / b) ≤ 1`
- `structure Lumen.CurvedUnits.Cell (q b x : ℝ) : Prop`, fields: `exponent : Lumen.CurvedUnits.power q`, `base : 0 < b`, `low : b / 8 ≤ x`, `high : x + 1 ≤ b`, `bounds : ∀ t ∈ Lumen.CurvedUnits.unit, 2 / 3 ≤ Lumen.CurvedUnits.speed q b x t ∧ Lumen.CurvedUnits.speed q b x t ≤ 1`
- `Lumen.CurvedUnits.comparison : ∀ {Y F : ℝ → ℝ} {a ε : ℝ}, Lumen.CurvedUnits.Model Y F a ε → ε ≤ 1 / 20 → Lumen.Moving.accept (-(2 * ε)) a (Y 0) ≤ Lumen.CurvedUnits.hit Y F ∧ Lumen.CurvedUnits.hit Y F ≤ Lumen.Moving.accept (2 * ε) a (Y 0)`
- `Lumen.CurvedUnits.count : ∀ {q b A : ℝ} {n K : ℕ}, Lumen.CurvedUnits.Piece q b A n → 0 < K → (700 * (↑K ^ 2) ^ 4) ^ 2 ≤ b → |∑ i ∈ Finset.range n, Lumen.CurvedUnits.indicator q b A i - ∑ i ∈ Finset.range n, Lumen.Moving.rate (Lumen.CurvedUnits.slopes q b A i)| ≤ 50 * b / ↑K + 64`

Other definitions, in ordinary mathematics:
- `Lumen.CurvedUnits.unit` = [0,1]. `power q`: q = 3/2 or q = 2/3.
- `slope q x` = q·x^{q−1}; `height q b t` = b(t/b)^q.
- `graph q b x t` = height(x+t); `speed q b x t` = slope((x+t)/b).
- `slopes q b A i` = slope((A+i)/b); `indicator q b A i` = hit at the cell A+i.

Other theorems:
- `start_mem`, `end_mem`: 0 and 1 lie in `unit`.
- `width`: 0.61 ≤ depth a ≤ 0.76. `depth_gap`: |depth v − depth a| ≤ ε. `depth_mem`: depth(F t) ∈ unit. `variation`: that bound along a Model.
- `Lumen.CurvedUnits.floors`: the floor is constant on [r, v) iff Y v ≤ ⌊Y r⌋ + 1.
- `cases_long`: Long holds iff either Y(depth F0) ≤ ⌊Y0⌋ + 1 or there is an r with Y r = ⌊Y0⌋ + 1 and r + depth ≤ 1.
- `phase_error`: |Y(depth F0) − (Y0 + a·depth a)| ≤ 2ε.
- `necessary`: Long ⇒ fract Y0 ≤ left a + 2ε or fract Y0 ≥ right a − 2ε. `sufficient`: the converse with −2ε, for ε ≤ 1/20.
- `signed_gap`: on `domain`, slope is monotone (increasing for q = 3/2, decreasing for q = 2/3) and 16-Lipschitz.
- `derivative`, `Lumen.CurvedUnits.location`: calculus facts for the graph.
- `local_gap`: |speed t − speed 0| ≤ 16/b. `Lumen.CurvedUnits.step`: the mean-value form of the graph.
- `model`: a Cell gives a Model with a = speed 0 and ε = 16/b.
- `unit_bound`: for b ≥ 320, accept(∓32/b) brackets hit.
- `subunit`: each index of a Piece is a Cell. `slope_trend`, `slope_range`: slopes is monotone and lies in [2/3, 1].

Notes: no differences. |N − Σ p(a)| ≤ 50b/K + 64 and the definition of `Long` both match.

## 358 (`Lumen.FirstMass`, in `sep264/`)
Per-file results:
- FMEnd 0/0/2.2/5c7214fb0b12b945; FMSum 0/0/2.4/9a1b1d10e4cf52f6; FMBand 0/0/2.2/d0f3d24785b7b71b; FMRound 0/0/2.4/5513c4cc64f75144
- FMLower 0/0/2.4/e667f351f2a34d3d; FMRecord 0/0/2.6/ac76f7de00f314de; Check358 (ours) 0/0/2.1/7af88026383b3e14

In full (as Lean prints them):
- `structure Lumen.FirstMass.Band (q u v : ℝ) : Prop`, fields: `exponent : Lumen.CurvedUnits.power q`, `lo : 1 / 8 ≤ u`, `hi : v ≤ 1`, `gap : 1 / 10 ≤ v - u`, `first : 2 / 3 ≤ Lumen.CurvedUnits.slope q u ∧ Lumen.CurvedUnits.slope q u ≤ 1`, `last : 2 / 3 ≤ Lumen.CurvedUnits.slope q v ∧ Lumen.CurvedUnits.slope q v ≤ 1`
- `structure Lumen.FirstMass.Inward (b u v A : ℝ) (n : ℕ) : Prop`, fields: `low : b * u ≤ A`, `high : A + ↑n ≤ b * v`, `low_gap : A < b * u + 1`, `high_gap : b * v < A + ↑n + 1`
- `def Lumen.FirstMass.successful : ℝ → ℝ → ℝ → ℝ → Finset ℕ := fun q b u v => {i ∈ Finset.range (Lumen.FirstMass.units b u v) | Lumen.CurvedUnits.Long (Lumen.CurvedUnits.graph q b (↑(Lumen.FirstMass.start b u) + ↑i)) (Lumen.CurvedUnits.speed q b (↑(Lumen.FirstMass.start b u) + ↑i))}`
- `def Lumen.FirstMass.first : ℝ → Finset ℕ := fun b => Lumen.FirstMass.successful (3 / 2) b ((1 / 2) ^ 2) ((2 / 3) ^ 2)`
- `def Lumen.FirstMass.second : ℝ → Finset ℕ := fun b => Lumen.FirstMass.successful (2 / 3) b ((2 / 3) ^ 3) ((199 / 200) ^ 3)`
- `Lumen.FirstMass.first_mass : ∀ {K : ℕ} {b : ℝ}, 0 < K → (700 * (↑K ^ 2) ^ 4) ^ 2 ≤ b → b * (337879303 / 540000000) - (100 * b / ↑K + 146) ≤ ↑(Lumen.FirstMass.first b).card + ↑(Lumen.FirstMass.second b).card`
- `def Lumen.FirstMass.threshold : ℝ := (700 * (10000 ^ 2) ^ 4) ^ 2`
- `Lumen.FirstMass.before_exclusions : ∀ {b : ℝ}, Lumen.FirstMass.threshold ≤ b → 615 / 1000 * b ≤ ↑(Lumen.FirstMass.first b).card + ↑(Lumen.FirstMass.second b).card`

Other definitions, in ordinary mathematics:
- `Lumen.FirstMass.total` = Σ_{i<n} indicator.
- `Lumen.FirstMass.start b u` = ⌈bu⌉₊; `units b u v` = ⌊bv⌋₊ − start (natural subtraction).
- `Lumen.FirstMass.weight q u v` = (2/5)(v−u) + (19/50)(v^q − u^q); `mass` = total over the inward range.

Other theorems:
- `square_cube`, `cube_square`, `sq_slope`, `cb_slope`: power identities.
- `squares`, `cubes`: the two bands are `Band`.
- `increment`: height(i+1) − height(i) ≤ slope + 16/b. `telescope`: the same summed, with +16.
- `piece_lower`: (2/5)n + (19/50)Δheight − (50b/K + 71) ≤ total.
- `band_domain`, `band_slope`: the band lies in `domain` with slopes in [2/3, 1]. `Lumen.FirstMass.slow`: the slow increment is ≤ the fast increment.
- `rounded`: for b ≥ 20, (start, units) is `Inward`. `full_piece`: Inward ⇒ Piece. `height_at`: height(bx) = b·x^q.
- `ends`: bw − 2 ≤ (2/5)n + (19/50)Δheight. `Lumen.FirstMass.lower`: bw − (50b/K + 73) ≤ mass.
- `as_card`: mass = #successful. `coefficient`: the sum of the two weights is 337879303/540000000.

Notes: no differences. The bound 0.615b at (700·10000⁸)² matches, and so does the per-piece count loss of 71.

## 360 (`Lumen.FirstClean`, in `sep264/`)
Per-file results:
- FCSpan 0/0/2.7/b209938eeb05aedb; FCUnit 0/0/2.5/738d253da4144dbe; FCBand 0/0/2.4/6a52925fd20b7ff9; FCPair 0/0/2.4/4302591d66ea2e00
- FCLabels 0/0/2.2/31d389f3b0c178e5; FCClean 0/0/2.5/886821525a83398b; Check360 (ours) 0/0/2.1/faa3a0f9bfd09c89

In full (as Lean prints them):
- `def Lumen.FirstClean.pool : ℝ → Finset (ℕ ⊕ ℕ) := fun b => (Lumen.FirstMass.first b).disjSum (Lumen.FirstMass.second b)`
- `def Lumen.FirstClean.clean : ℝ → Finset ℕ → Finset (ℕ ⊕ ℕ) := fun b D => {e ∈ Lumen.FirstClean.pool b | Lumen.FirstClean.squareDigit b e ∉ D ∧ Lumen.FirstClean.cubeDigit b e ∉ D}`
- `structure Lumen.FirstClean.Good (b : ℝ) (s t : Lumen.FirstClean.Span) : Prop`, fields: `square : Lumen.FirstClean.Fits s`, `cube : Lumen.FirstClean.Fits t`, `below : s.hi ≤ b`, `separated : t.lo + 1 ≤ s.lo`
- `Lumen.FirstClean.digits : ∀ {b : ℝ} {e : ℕ ⊕ ℕ}, 10000 ≤ b → e ∈ Lumen.FirstClean.pool b → Lumen.FirstClean.cubeDigit b e < Lumen.FirstClean.squareDigit b e ∧ ↑(Lumen.FirstClean.squareDigit b e) < b`
- `Lumen.FirstClean.unique_labels : ∀ {b : ℝ}, 10000 ≤ b → Set.InjOn (Lumen.FirstClean.squareDigit b) ↑(Lumen.FirstClean.pool b) ∧ Set.InjOn (Lumen.FirstClean.cubeDigit b) ↑(Lumen.FirstClean.pool b)`
- `Lumen.FirstClean.loss : ∀ {b : ℝ}, 10000 ≤ b → ∀ (D : Finset ℕ), (Lumen.FirstMass.first b).card + (Lumen.FirstMass.second b).card ≤ (Lumen.FirstClean.clean b D).card + 2 * D.card`
- `Lumen.FirstClean.clean_count : ∀ {b : ℝ} {D : Finset ℕ}, Lumen.FirstMass.threshold ≤ b → ↑D.card ≤ 3 / 10 * b → 15 / 1000 * b ≤ ↑(Lumen.FirstClean.clean b D).card`

Other definitions, in ordinary mathematics:
- `Span`: a pair (lo, hi). `Lumen.FirstClean.digit w` = ⌊lo⌋₊.
- `Fits w`: 0 ≤ lo, lo + 1/2 < hi ≤ digit + 1.
- `offset`: the chosen witness r of Long (0 if there is none). `portion` = [x + r, x + r + depth(speed r)). `rise` is the same span mapped by height.
- `Inside q b x w`: w and rise(w) both Fit; the span lies in [x, x+1]; a boundary start; length depth(slope(lo/b)).
- `Lumen.FirstClean.block` and `other`: the portion and its rise at start + i. `Bounds`: those lie in the band.
- `sq`, `cb`: the square and cube spans per tag. `squareDigit` and `cubeDigit` are their digits.

Other theorems:
- `constant_digit`, `Lumen.FirstClean.ordered`, `Lumen.FirstClean.gap`: digit facts.
- `slow_width`: Y r + 1/2 < Y(r + depth).
- `at_start`, `contained`: a Long cell gives an `Inside` portion. `height_mono`: height is monotone.
- `Lumen.FirstClean.bounds`, `before`: digits increase in i.
- `left_good`, `right_good`, `Lumen.FirstClean.good`: every tag is `Good`.
- `split_order`: the first piece's digits are below the second's.
- `Lumen.FirstClean.separate`: distinct tags have distinct digits.
- `Lumen.FirstClean.allowed`: floors on both spans are as required.
- `banned`: an injective label hits D at most #D times.
- `Lumen.FirstClean.large`: threshold ≤ b ⇒ 10000 ≤ b.

Notes: no differences. #clean ≥ 0.015b when #D ≤ 0.3b at threshold, and the label injectivity per column (not across columns) both match.

## 362 (`Lumen.FirstVolume`, in `sep338/`)
Per-file results:
- FVEnds 0/0/2.2/c41592e6fa182184; FVInterval 0/0/2.9/a39f2c8d9017eec8; FVLength 0/0/2.5/bf888268c40eb713; FVEvent 0/0/3.7/0a58db359dce36ed
- FVMass 0/0/2.4/53be40b2aef5ce28; FVGrid 0/0/2.8/f1f8a180ea0907eb; Check362 (ours) 0/0/2.2/501441315848df71

In full (as Lean prints them):
- `structure Lumen.FirstVolume.Point (B x y : ℝ) : Prop`, fields: `low : 1 / 2 ≤ Lumen.FirstVolume.root B x`, `high : Lumen.FirstVolume.root B x ≤ 199 / 200`, `square : B * Lumen.FirstVolume.root B x ^ 2 = x`, `cube : B * Lumen.FirstVolume.root B x ^ 3 = y`
- `def Lumen.FirstVolume.interval : ℝ → ℕ ⊕ ℕ → Set ℝ := fun B e => Set.Ico (Lumen.FirstVolume.root B (Lumen.FirstClean.sq B e).lo) (Lumen.FirstVolume.root B (Lumen.FirstClean.sq B e).hi)`
- `def Lumen.FirstVolume.omitted : ℕ → Finset ℕ → Finset ℕ := fun b Z => Finset.range b \ Z`
- `Lumen.FirstVolume.volume_lower : ∀ {b : ℕ} {Z : Finset ℕ}, Lumen.FirstMass.threshold ≤ ↑b → ↑(Lumen.FirstVolume.omitted b Z).card ≤ 3 / 10 * ↑b → 3 / 800 ≤ MeasureTheory.volume.real (Lumen.GridStart.clean b 1 Z)`
- `Lumen.FirstVolume.first_fraction : ∀ {b : ℕ} {Z : Finset ℕ}, Lumen.FirstMass.threshold ≤ ↑b → ↑(Lumen.FirstVolume.omitted b Z).card ≤ 3 / 10 * ↑b → 1 / 132 ≤ Lumen.GridStart.fraction b 1 Z`
- `Lumen.FirstVolume.grid_fraction : ∀ {b : ℕ} {Z : Finset ℕ} {N : ℝ}, Lumen.FirstMass.threshold ≤ ↑b → ↑(Lumen.FirstVolume.omitted b Z).card ≤ 3 / 10 * ↑b → 3200 * ↑b ≤ N → ∀ (ξ : ℝ), 1 / 200 ≤ ↑(Lumen.GridRows.good b 1 Z N ξ).card / ↑(Lumen.GridRows.wide N ξ).card`
- `Lumen.FirstVolume.alphabet : ∀ {b : ℕ} {Z : Finset ℕ}, Lumen.FirstMass.threshold ≤ ↑b → Z ⊆ Finset.range b → 7 * b ≤ 10 * Z.card → 1 / 132 ≤ Lumen.GridStart.fraction b 1 Z ∧ ∀ (N : ℝ), 3200 * ↑b ≤ N → ∀ (ξ : ℝ), 1 / 200 ≤ ↑(Lumen.GridRows.good b 1 Z N ξ).card / ↑(Lumen.GridRows.wide N ξ).card`

Other definitions, in ordinary mathematics:
- `root B x` = √(x/B).

Other theorems:
- `from_square`, `inverse`, `from_cube`: the endpoints give `Point`.
- `Lumen.FirstVolume.points`: both ends of every tag are Points.
- `trace_pair`: t ∈ interval ⇒ t ∈ [1/2, 199/200), with Bt² and Bt³ in the two spans.
- `length_bound`: interval length > 1/(4B). `Lumen.FirstVolume.disjoint`: intervals of distinct tags are disjoint.
- `at_zero`: letter b 0 x = ⌊bx⌋₊. `event_one`: distinct first digits in Z give the depth-1 event.
- `Lumen.FirstVolume.inside`: interval ⊆ GridStart.clean b 1 Z. `interval_mass`: volume ≥ 1/(4B).
- `mass_sum`: #clean·(1/(4b)) ≤ volume. `omissions`: 10#Z ≥ 7b ⇒ #omitted ≤ 0.3b.

Notes: no differences. The bounds 3/800, 1/132 and 1/200 (for N ≥ 3200b, every ξ) match, as do the threshold and depth one.

## 364 (`Lumen.SlowChildren`, in `sep264/`)
Per-file results:
- SCGap 0/0/2.8/d6f6cd4997476cac; SCFit 0/0/2.7/f15a1f9048d80c81; SCSlope 0/0/2.3/82671f7f7c614652; SCGraph 0/0/2.2/f3d3a4f48b1beb39
- SCWeighted 0/0/2.5/f2cb05acd9c60490; SCRecord 0/0/2.6/34127da757f5d891; SCMask 0/0/2.4/a333d5f9117683fd; Check364 (ours) 0/0/2.2/9ede1a06b54708dd

In full (as Lean prints them):
- `def Lumen.SlowChildren.Supports : (ℝ → ℝ) → (ℝ → ℝ) → Prop := fun Y H => ∃ s ∈ Lumen.CurvedUnits.unit, ∃ t ∈ Set.Icc s 1, Y t ≤ ↑⌊Y s⌋ + 1 ∧ Lumen.Moving.depth (1 / H s) ≤ Y t - Y s`
- `def Lumen.SlowChildren.Regular : ℕ → ℕ → (ℕ → ℝ) → (ℕ → ℝ) → Prop := fun b T w X => ∀ (u v : ℕ), u ≤ v → v ≤ b → ∀ (a l : ℝ), 0 ≤ l → l ≤ 1 → ∀ (f : ℝ → ℝ), Lumen.PhaseIntervals.Arc a l f → |∑ i ∈ Finset.Ico u v, w i * f (X i) - l * ∑ i ∈ Finset.Ico u v, w i| ≤ 12 * ↑b / ↑T`
- `def Lumen.SlowChildren.mask : Finset ℕ → ℕ → ℝ := fun D r => if r ∈ D then 1 else 0`
- `def Lumen.SlowChildren.bad : ℝ → ℝ → ℝ → ℕ → Finset ℕ → ℕ → ℕ → Finset ℕ := fun q A B b D u v => {r ∈ Finset.Ico u v | r ∈ D ∧ Lumen.SlowChildren.Supports (Lumen.CurvedUnits.graph q (↑b * B) (Lumen.SlowChildren.origin A b r)) (Lumen.CurvedUnits.speed q (↑b * B) (Lumen.SlowChildren.origin A b r))}`
- `Lumen.SlowChildren.slow_units : ∀ {q A B : ℝ} {b n T : ℕ} {w : ℕ → ℝ}, Lumen.PhaseIntervals.Grid q A B n b w → 0 < T → (32 * T ^ 4) ^ 5 ≤ b → ∃ E ⊆ Finset.range n, 4 * ↑T ^ 2 * ↑E.card ≤ B ∧ ∀ j ∈ Finset.range n, j ∉ E → ∀ (u v : ℕ), u ≤ v → v ≤ b → ∀ z ∈ Lumen.SlowChildren.segment (A + ↑j) B, ∀ a ∈ Set.Icc (2 / 3) 1, Lumen.CurvedUnits.slope q z = 1 / a → Lumen.SlowChildren.cost q (A + ↑j) B b w u v ≤ Lumen.Moving.rate a / a * Lumen.SlowChildren.weight w u v + 12 * ↑b / ↑T + 128 / 5`
- `Lumen.SlowChildren.weighted : ∀ {q A B z h : ℝ} {b n j u v T : ℕ} {w : ℕ → ℝ}, Lumen.PhaseIntervals.Grid q A B n b w → j ∈ Finset.range n → Lumen.SlowChildren.Regular b T w (Lumen.PhaseIntervals.value q A B b j) → u ≤ v → v ≤ b → z ∈ Lumen.SlowChildren.segment (A + ↑j) B → Lumen.CurvedUnits.slope q z = h → h ∈ Set.Icc 1 (3 / 2) → 16 / B ∈ Set.Icc 0 (1 / 100) → Lumen.SlowChildren.cost q (A + ↑j) B b w u v ≤ (Lumen.Moving.rate (1 / h) / (1 / h) + 8 / 5 * (16 / B)) * Lumen.SlowChildren.weight w u v + 12 * ↑b / ↑T`
- `Lumen.SlowChildren.forbidden : ∀ {q A B : ℝ} {b n T : ℕ} (D : Finset ℕ), Lumen.SlowChildren.Row q A B b → A + ↑n ≤ B → 0 < T → (32 * T ^ 4) ^ 5 ≤ b → ∃ E ⊆ Finset.range n, 4 * ↑T ^ 2 * ↑E.card ≤ B ∧ ∀ j ∈ Finset.range n, j ∉ E → ∀ (u v : ℕ), u ≤ v → v ≤ b → ∀ z ∈ Lumen.SlowChildren.segment (A + ↑j) B, ∀ a ∈ Set.Icc (2 / 3) 1, Lumen.CurvedUnits.slope q z = 1 / a → ↑(Lumen.SlowChildren.bad q (A + ↑j) B b D u v).card ≤ Lumen.Moving.rate a / a * ↑D.card + 12 * ↑b / ↑T + 128 / 5`

Other definitions, in ordinary mathematics:
- `miss x y z` = [0 < fract(z−x) < y − x].
- `L h ε` = 1 − depth(1/h) + 0.3ε; `R h ε` = 1 + depth(1/h) − h − 1.3ε.
- `flag` = [Supports].
- `Control Y H h ε`: Y monotone, Y1 − Y0 ≤ h + ε, H ≥ h − ε.
- `Row q A B b`: power q, 0 < b ≤ B, B/8 ≤ A, A + 1 ≤ B.
- `segment A B` = [A/B, (A+1)/B]; `origin A b r` = bA + r.
- `support`: flag at the cell origin.
- `Lumen.SlowChildren.weight w u v` = Σ_{u≤r<v} w_r; `Lumen.SlowChildren.cost` = Σ w_r·support.

Other theorems:
- `miss_arc`: miss is an Arc. `at_edge`: miss is 0 at the edges.
- `width_formula`: depth(1/h) = 0.31 + 0.3h. `edges`: 0 ≤ L < R ≤ 1. `gap_rate`: 1 − (R − L) = rate(1/h)·h + 1.6ε.
- `Lumen.SlowChildren.phase`: Supports ⇒ fract Y0 ≤ L or fract Y0 ≥ R. `pointwise`: flag ≤ 1 − miss.
- `of_grid`, `scale_pos`, `within`, `sample_mem`: the row lies in the domain.
- `slopes_close`: slopes differ by ≤ 16/B. `drift_bound`: speed differs from the slope by ≤ 16/B.
- `increasing_graph`: the graph is strictly increasing. `chord`: the mean-value form. `Lumen.SlowChildren.control`: Control holds with ε = 16/B.
- `good_rows`: `all_arcs` gives Regular off E. `at_origin`: graph(origin) at 0 equals `value`.
- `small_drift`: 16/B ≤ 1/100. `weight_bound`: weight ≤ b.
- `Lumen.SlowChildren.upper`: for a fixed row, cost ≤ (rate a/a)·weight + 12b/T + 128/5.
- `as_count`: cost with the mask = #bad. `mask_weight`: weight of the mask ≤ #D.

Notes: no differences. The bound (p_a/a)Σw + 12b/T + 128/5 matches, as do 4T²#E ≤ B and the fixed-mask order.

## 366 (`Lumen.FastChildren`, in `sep264/`)
Per-file results:
- FAFreeze 0/0/2.3/0fb6d41f08e5f06f; FAArc 0/0/2.3/4918bf5ef2eb5772; FAWeight 0/0/2.4/3aabc3ddc1374ae6
- FAAllowed 0/0/2.5/2dbc2f0a83b42b75; FAMargin 0/0/3.4/4f559eb85eecc3bf; FAPair 0/0/2.3/0811ef44e282d7df; Check366 (ours) 0/0/2.1/95a14528df5193b5

In full (as Lean prints them):
- `def Lumen.FastChildren.permit : Finset ℕ → ℕ → ℝ := fun D r => if r ∉ D then 1 else 0`
- `def Lumen.FastChildren.kept : ℝ → ℝ → ℝ → ℕ → Finset ℕ → ℕ → ℕ → Finset ℕ := fun q A B b D u v => {r ∈ Finset.Ico u v | r ∉ D ∧ Lumen.CurvedUnits.Long (Lumen.CurvedUnits.graph q (↑b * B) (Lumen.SlowChildren.origin A b r)) (Lumen.CurvedUnits.speed q (↑b * B) (Lumen.SlowChildren.origin A b r))}`
- `def Lumen.FastChildren.success : ℝ → ℝ → ℝ → ℕ → ℕ → ℝ := fun q A B b r => Lumen.CurvedUnits.hit (Lumen.CurvedUnits.graph q (↑b * B) (Lumen.SlowChildren.origin A b r)) (Lumen.CurvedUnits.speed q (↑b * B) (Lumen.SlowChildren.origin A b r))`
- `Lumen.FastChildren.allowed_lower : ∀ {q A B : ℝ} {b n T : ℕ} (D : Finset ℕ), Lumen.SlowChildren.Row q A B b → A + ↑n ≤ B → 0 < T → (32 * T ^ 4) ^ 5 ≤ b → ∃ E ⊆ Finset.range n, 4 * ↑T ^ 2 * ↑E.card ≤ B ∧ ∀ j ∈ Finset.range n, j ∉ E → ∀ (u v : ℕ), u ≤ v → v ≤ b → Lumen.FastChildren.Block q (A + ↑j) B b u v → ∀ z ∈ Lumen.SlowChildren.segment (A + ↑j) B, ∀ a ∈ Set.Icc (2 / 3) 1, Lumen.CurvedUnits.slope q z = a → Lumen.Moving.rate a * (↑v - ↑u - ↑D.card) - 12 * ↑b / ↑T - 64 ≤ ↑(Lumen.FastChildren.kept q (A + ↑j) B b D u v).card`
- `Lumen.FastChildren.lower : ∀ {a q A B z : ℝ} {b n j u v T : ℕ} {w : ℕ → ℝ}, Lumen.PhaseIntervals.Grid q A B n b w → 0 < T → (32 * T ^ 4) ^ 5 ≤ b → j ∈ Finset.range n → Lumen.SlowChildren.Regular b T w (Lumen.PhaseIntervals.value q A B b j) → u ≤ v → v ≤ b → Lumen.FastChildren.Block q (A + ↑j) B b u v → z ∈ Lumen.SlowChildren.segment (A + ↑j) B → Lumen.CurvedUnits.slope q z = a → a ∈ Set.Icc (2 / 3) 1 → Lumen.Moving.rate a * Lumen.SlowChildren.weight w u v - 12 * ↑b / ↑T - 64 ≤ Lumen.FastChildren.gains q (A + ↑j) B b w u v`
- `Lumen.FastChildren.surplus : ∀ {a : ℝ} {b T : ℕ} {f s U D : ℝ}, 60000 ≤ T → (32 * T ^ 4) ^ 5 ≤ b → a ∈ Set.Icc (2 / 3) 1 → ↑b * Lumen.Moving.depth a - 2 ≤ U → D ≤ 3 / 10 * ↑b → Lumen.Moving.rate a * (U - D) - 12 * ↑b / ↑T - 64 ≤ f → s ≤ Lumen.Moving.rate a / a * D + 12 * ↑b / ↑T + 128 / 5 → 6 / 1000 * ↑b ≤ f - s`
- `Lumen.FastChildren.joint : ∀ {q A B : ℝ} {b n T : ℕ} {C p : ℝ} {N : ℕ} (D : Finset ℕ), Lumen.SlowChildren.Row q A B b → A + ↑n ≤ B → Lumen.SlowChildren.Row p C B b → C + ↑N ≤ B → 60000 ≤ T → (32 * T ^ 4) ^ 5 ≤ b → ↑D.card ≤ 3 / 10 * ↑b → ∃ E ⊆ Finset.range n, ∃ F ⊆ Finset.range N, 2 * ↑T ^ 2 * (↑E.card + ↑F.card) ≤ B ∧ ∀ j ∈ Finset.range n, j ∉ E → ∀ k ∈ Finset.range N, k ∉ F → ∀ (u v : ℕ), u ≤ v → v ≤ b → Lumen.FastChildren.Block q (A + ↑j) B b u v → ∀ (l r : ℕ), l ≤ r → r ≤ b → ∀ z ∈ Lumen.SlowChildren.segment (A + ↑j) B, ∀ y ∈ Lumen.SlowChildren.segment (C + ↑k) B, ∀ a ∈ Set.Icc (2 / 3) 1, Lumen.CurvedUnits.slope q z = a → Lumen.CurvedUnits.slope p y = 1 / a → ↑b * Lumen.Moving.depth a - 2 ≤ ↑v - ↑u → 6 / 1000 * ↑b ≤ ↑(Lumen.FastChildren.kept q (A + ↑j) B b D u v).card - ↑(Lumen.SlowChildren.bad p (C + ↑k) B b D l r).card`

Other definitions, in ordinary mathematics:
- `InBand`: the speed lies in [2/3, 1] on the unit. `Block`: InBand for every r in [u, v).
- `Lumen.FastChildren.lo a ε` = left a − 2ε; `hi a ε` = right a + 2ε.
- `gains` = Σ w_r·success.

Other theorems:
- `freeze`: a Model with ε = 16/B.
- `in_gap`: miss = 1 inside the gap. `arc_bounds`: 0 ≤ lo < hi ≤ 1. `arc_length`: 1 − (hi − lo) = rate a − 4ε. `accept_eq`: 1 − miss = accept(−2ε).
- `minorant`: 1 − miss(value) ≤ success.
- `weighted_lower`: (rate a − 64/B)·weight − 12b/T ≤ gains.
- `as_kept`: gains with permit = #kept. `permit_weight`: v − u − #D ≤ weight of permit.
- `cancellation`: an algebraic identity.

Notes: no differences. The bounds p_a(v − u − #D) − 12b/T − 64 and 0.006b (for T ≥ 60000 and #D ≤ 0.3b) match. The exceptional sum 2T²(#E + #F) ≤ B is the notes' B/(2T²).

## 368 (`Lumen.ChildMatch`, in `sep264/`)
Per-file results:
- CMTurn 0/0/2.3/2e8cb932a9341c38; CMCover 0/0/2.3/94efca7346c5aca2; CMLabel 0/0/2.2/3f01debe74037402
- CMCount 0/0/2.1/0e53bba781142af9; CMJoint 0/0/2.2/aa06b2288cc0a96b; Check368 (ours) 0/0/2.1/a8a51bf6943895e5

In full (as Lean prints them):
- `structure Lumen.ChildMatch.Cover (q B : ℝ) (b P Q u v : ℕ) : Prop`, fields: `row : Lumen.SlowChildren.Row q (↑P) B b`, `size : 10000 ≤ ↑b * B`, `last : v ≤ b`, `slopes : Lumen.FastChildren.Block q (↑P) B b u v`, `low : ∀ r ∈ Finset.Ico u v, ↑b * ↑Q ≤ Lumen.CurvedUnits.height q (↑b * B) (Lumen.SlowChildren.origin (↑P) b r)`, `high : ∀ r ∈ Finset.Ico u v, Lumen.CurvedUnits.height q (↑b * B) (Lumen.SlowChildren.origin (↑P) b r + 1) ≤ ↑b * ↑Q + ↑b`
- `def Lumen.ChildMatch.both : ℝ → ℝ → ℕ → ℕ → ℕ → Finset ℕ → ℕ → ℕ → Finset ℕ := fun q B b P Q D u v => {r ∈ Lumen.FastChildren.kept q (↑P) B b D u v | Lumen.ChildMatch.label q B b P Q r ∉ D}`
- `def Lumen.ChildMatch.rejected : ℝ → ℝ → ℕ → ℕ → ℕ → Finset ℕ → ℕ → ℕ → Finset ℕ := fun q B b P Q D u v => {r ∈ Lumen.FastChildren.kept q (↑P) B b D u v | Lumen.ChildMatch.label q B b P Q r ∈ D}`
- `Lumen.ChildMatch.charge : ∀ {p q B : ℝ} {P Q b u v : ℕ}, Lumen.ChildMatch.Cover q B b P Q u v → q * p = 1 → ∀ (D : Finset ℕ), (Lumen.ChildMatch.rejected q B b P Q D u v).card ≤ (Lumen.SlowChildren.bad p (↑Q) B b D 0 b).card`
- `Lumen.ChildMatch.count : ∀ {p q B : ℝ} {P Q b u v : ℕ}, Lumen.ChildMatch.Cover q B b P Q u v → q * p = 1 → ∀ (D : Finset ℕ), ↑(Lumen.FastChildren.kept q (↑P) B b D u v).card - ↑(Lumen.SlowChildren.bad p (↑Q) B b D 0 b).card ≤ ↑(Lumen.ChildMatch.both q B b P Q D u v).card`
- `Lumen.ChildMatch.floors : ∀ {q B x y : ℝ} {P Q b i u v : ℕ} {D : Finset ℕ}, Lumen.ChildMatch.Cover q B b P Q u v → i ∈ Lumen.ChildMatch.both q B b P Q D u v → x ∈ Set.Ico (Lumen.ChildMatch.fast q B b P i).lo (Lumen.ChildMatch.fast q B b P i).hi → y ∈ Set.Ico (Lumen.ChildMatch.slow q B b P i).lo (Lumen.ChildMatch.slow q B b P i).hi → ⌊x⌋₊ = b * P + i ∧ ⌊y⌋₊ = b * Q + Lumen.ChildMatch.label q B b P Q i ∧ i < b ∧ Lumen.ChildMatch.label q B b P Q i < b ∧ i ∉ D ∧ Lumen.ChildMatch.label q B b P Q i ∉ D`
- `Lumen.ChildMatch.matched : ∀ {p q B : ℝ} {P Q b n N T : ℕ} (D : Finset ℕ), q * p = 1 → Lumen.SlowChildren.Row q (↑P) B b → ↑P + ↑n ≤ B → Lumen.SlowChildren.Row p (↑Q) B b → ↑Q + ↑N ≤ B → 60000 ≤ T → (32 * T ^ 4) ^ 5 ≤ b → ↑D.card ≤ 3 / 10 * ↑b → ∃ E ⊆ Finset.range n, ∃ F ⊆ Finset.range N, 2 * ↑T ^ 2 * (↑E.card + ↑F.card) ≤ B ∧ ∀ j ∈ Finset.range n, j ∉ E → ∀ k ∈ Finset.range N, k ∉ F → ∀ (u v : ℕ), u ≤ v → Lumen.ChildMatch.Cover q B b (P + j) (Q + k) u v → ∀ z ∈ Lumen.SlowChildren.segment (↑(P + j)) B, z ^ q ∈ Lumen.SlowChildren.segment (↑(Q + k)) B → ∀ a ∈ Set.Icc (2 / 3) 1, Lumen.CurvedUnits.slope q z = a → ↑b * Lumen.Moving.depth a - 2 ≤ ↑v - ↑u → 6 / 1000 * ↑b ≤ ↑(Lumen.ChildMatch.both q B b (P + j) (Q + k) D u v).card`

Other definitions, in ordinary mathematics:
- `Lumen.ChildMatch.fast` = the portion at origin bP + r.
- `Lumen.ChildMatch.slow` = its rise.
- `Lumen.ChildMatch.label` = digit(slow) − bQ (natural subtraction).

Other theorems:
- `turn`: height_p ∘ height_q = id when qp = 1. `reciprocal`: 1/slope_p(x^q) = slope_q(x).
- `Lumen.ChildMatch.supports`: an Inside portion gives Supports on the slow side. `index_cast`: origin P b r = bP + r.
- `big`: 0 < bB. `Lumen.ChildMatch.cell`: each unit is a Cell. `chosen`: kept ⇒ Inside.
- `digit_eq`: digit(fast) = bP + i. `in_slow`: the slow span lies in [bQ, bQ + b].
- `label_spec`: digit(slow) = bQ + label, with label < b. `ordered_labels`: labels increase. `injective`: labels are injective.
- `witness`: a kept child makes its slow unit Supports.

Notes: no differences. #both ≥ #kept − #bad over the full slow row [0, b) matches, and so does the 0.006b combination.

## 370 (`Lumen.ChildRepeats`, in `sep264/`)
Per-file results:
- CRPChord 0/0/2.2/6df5e3914eb1e5d7; CRPStarts 0/0/2.9/c5441a5d1efaa8e7; CRPLoss 0/0/3.0/0475f8d0f852ba59
- CRPFresh 0/0/2.3/dcda6b1a1b2ade22; CRPRecord 0/0/2.2/3c382f63d314dc37; Check370 (ours) 0/0/2.0/03a41c08c37efe5f

In full (as Lean prints them):
- `def Lumen.ChildRepeats.Away : ℝ → ℝ → ℕ → ℕ → ℕ → ℕ → ℕ → Prop := fun q B b P u v K => ∀ t ∈ Lumen.ChildRepeats.cut P b u v, ↑K * Lumen.CurvedUnits.slope q (t / (↑b * B)) ≤ ↑K - 1`
- `def Lumen.ChildRepeats.repeats : ℝ → ℝ → ℕ → ℕ → ℕ → Finset ℕ → ℕ → ℕ → Finset ℕ := fun q B b P Q D u v => {i ∈ Lumen.ChildMatch.both q B b P Q D u v | Lumen.ChildMatch.label q B b P Q i = i}`
- `def Lumen.ChildRepeats.fresh : ℝ → ℝ → ℕ → ℕ → ℕ → Finset ℕ → Finset ℕ → ℕ → ℕ → Finset ℕ := fun q B b P Q D H u v => {i ∈ Lumen.ChildMatch.both q B b P Q D u v | Lumen.ChildMatch.label q B b P Q i ≠ i ∧ i ∉ H ∧ Lumen.ChildMatch.label q B b P Q i ∉ H}`
- `Lumen.ChildRepeats.repeat_count : ∀ {q B : ℝ} {K P Q b u v : ℕ}, Lumen.ChildMatch.Cover q B b P Q u v → Lumen.ChildRepeats.Away q B b P u v K → 0 < K → ∀ (D : Finset ℕ), (Lumen.ChildRepeats.repeats q B b P Q D u v).card ≤ K`
- `Lumen.ChildRepeats.loss : ∀ {q B : ℝ} {K P Q b u v : ℕ}, Lumen.ChildMatch.Cover q B b P Q u v → Lumen.ChildRepeats.Away q B b P u v K → 0 < K → ∀ (D H : Finset ℕ), (Lumen.ChildMatch.both q B b P Q D u v).card ≤ (Lumen.ChildRepeats.fresh q B b P Q D H u v).card + K + 2 * H.card`
- `Lumen.ChildRepeats.local_count : ∀ {q B : ℝ} {K P Q b u v : ℕ} {D : Finset ℕ}, Lumen.ChildMatch.Cover q B b P Q u v → Lumen.ChildRepeats.Away q B b P u v K → 0 < K → ∀ (H : Finset ℕ), 1000 * (K + 2 * H.card) ≤ b → 6 / 1000 * ↑b ≤ ↑(Lumen.ChildMatch.both q B b P Q D u v).card → 5 / 1000 * ↑b ≤ ↑(Lumen.ChildRepeats.fresh q B b P Q D H u v).card`
- `Lumen.ChildRepeats.survivors`: the hypotheses and exceptional sets of `matched`, through `↑b * Lumen.Moving.depth a - 2 ≤ ↑v - ↑u`, then `∀ (K : ℕ), 0 < K → ↑K * (a + 16 / B) ≤ ↑K - 1 → ∀ (H : Finset ℕ), 1000 * (K + 2 * H.card) ≤ b → 5 / 1000 * ↑b ≤ ↑(Lumen.ChildRepeats.fresh q B b (P + j) (Q + k) D H u v).card`

Other definitions, in ordinary mathematics:
- `Lumen.ChildRepeats.cut P b u v` = [bP + u, bP + v].

Other theorems:
- `normalized`: the cut lies in the segment.
- `away_of_anchor`: K(a + 16/B) ≤ K − 1 ⇒ Away. `rises`: K·Δheight ≤ (K − 1)Δx.
- `front`: digit ≤ lo < digit + 1/2. `starts`: the start positions of repeats.
- `distance`: repeats i < j satisfy j < i + K.
- `new_digits`: fresh children have floors bP + i and bQ + label, with distinct digits outside D ∪ H.

Notes: no differences. At most K repeats, a loss of K + 2#H, and 0.005b when 1000(K + 2#H) ≤ b, all match.

## 372 (`Lumen.LongPortions`, in `sep264/`)
Per-file results:
- LPShape 0/0/2.3/a3b4de32c70d52fe; LPRound 0/0/2.5/69cefe6ea77ebc86; LPCover 0/0/2.4/4915e8970ebe5ad8
- LPChild 0/0/2.2/1576246b52fe4ed9; LPRecord 0/0/2.4/72c277e432a557b1; Check372 (ours) 0/0/2.0/aa14497c7bcda4f8

In full (as Lean prints them):
- `structure Lumen.LongPortions.Portion (q B : ℝ) (P Q : ℕ) (w : Lumen.FirstClean.Span) : Prop`, fields: `left : ↑P ≤ w.lo`, `right : w.hi ≤ ↑P + 1`, `bottom : ↑Q ≤ Lumen.CurvedUnits.height q B w.lo`, `top : Lumen.CurvedUnits.height q B w.hi ≤ ↑Q + 1`, `order : w.lo ≤ w.hi`, `slopes : ∀ x ∈ Set.Icc w.lo w.hi, Lumen.CurvedUnits.slope q (x / B) ∈ Set.Icc (2 / 3) 1`, `wide : w.lo + Lumen.Moving.depth (Lumen.LongPortions.localSlope q B w) ≤ w.hi`
- `structure Lumen.LongPortions.Trim (q B : ℝ) (b P u v : ℕ) (w : Lumen.FirstClean.Span) : Prop`, fields: `ordered : u ≤ v`, `stop : v ≤ b`, `left : ↑b * w.lo ≤ Lumen.SlowChildren.origin (↑P) b u`, `right : Lumen.SlowChildren.origin (↑P) b v ≤ ↑b * w.hi`, `length : ↑b * Lumen.Moving.depth (Lumen.LongPortions.localSlope q B w) - 2 ≤ ↑v - ↑u`
- `structure Lumen.LongPortions.Descendant (q B : ℝ) (b P Q : ℕ) (w : Lumen.FirstClean.Span) (D H : Finset ℕ) (i : ℕ) : Prop`, fields: `left : ↑b * w.lo ≤ (Lumen.ChildMatch.fast q B b P i).lo`, `right : (Lumen.ChildMatch.fast q B b P i).hi ≤ ↑b * w.hi`, `portion : Lumen.LongPortions.Portion q (↑b * B) (b * P + i) (b * Q + Lumen.ChildMatch.label q B b P Q i) (Lumen.ChildMatch.fast q B b P i)`, `first : i < b`, `second : Lumen.ChildMatch.label q B b P Q i < b`, `distinct : i ≠ Lumen.ChildMatch.label q B b P Q i`, `fst_new : i ∉ D ∪ H`, `snd_new : Lumen.ChildMatch.label q B b P Q i ∉ D ∪ H`
- `Lumen.LongPortions.from_inside : ∀ {q B : ℝ} {P Q : ℕ} {w : Lumen.FirstClean.Span}, Lumen.CurvedUnits.Cell q B ↑P → Lumen.FirstClean.Inside q B (↑P) w → Lumen.FirstClean.digit (Lumen.FirstClean.rise q B w) = Q → Lumen.LongPortions.Portion q B P Q w`
- `Lumen.LongPortions.cover : ∀ {q B : ℝ} {P Q b u v : ℕ} {w : Lumen.FirstClean.Span}, Lumen.LongPortions.Portion q B P Q w → Lumen.SlowChildren.Row q (↑P) B b → 10000 ≤ ↑b * B → Lumen.LongPortions.Trim q B b P u v w → Lumen.ChildMatch.Cover q B b P Q u v`
- `Lumen.LongPortions.descendant : ∀ {q B : ℝ} {P Q b i : ℕ} {D H : Finset ℕ} {w : Lumen.FirstClean.Span}, Lumen.LongPortions.Portion q B P Q w → Lumen.SlowChildren.Row q (↑P) B b → 10000 ≤ ↑b * B → 4 ≤ b → i ∈ Lumen.LongPortions.children q B b P Q w D H → Lumen.LongPortions.Descendant q B b P Q w D H i`
- `Lumen.LongPortions.nested : ∀ {q B x : ℝ} {P Q b i : ℕ} {D H : Finset ℕ} {w : Lumen.FirstClean.Span}, Lumen.LongPortions.Descendant q B b P Q w D H i → 0 < b → x ∈ Set.Ico (Lumen.ChildMatch.fast q B b P i).lo (Lumen.ChildMatch.fast q B b P i).hi → x / ↑b ∈ Set.Ico w.lo w.hi`
- `Lumen.LongPortions.branching : ∀ {p q B : ℝ} {P Q b n N T : ℕ} (D : Finset ℕ), q * p = 1 → Lumen.SlowChildren.Row q (↑P) B b → ↑P + ↑n ≤ B → Lumen.SlowChildren.Row p (↑Q) B b → ↑Q + ↑N ≤ B → 60000 ≤ T → (32 * T ^ 4) ^ 5 ≤ b → ↑D.card ≤ 3 / 10 * ↑b → ∃ E ⊆ Finset.range n, ∃ F ⊆ Finset.range N, 2 * ↑T ^ 2 * (↑E.card + ↑F.card) ≤ B ∧ ∀ j ∈ Finset.range n, j ∉ E → ∀ k ∈ Finset.range N, k ∉ F → ∀ (w : Lumen.FirstClean.Span), Lumen.LongPortions.Portion q B (P + j) (Q + k) w → ∀ (K : ℕ), 0 < K → ↑K * (Lumen.LongPortions.localSlope q B w + 16 / B) ≤ ↑K - 1 → ∀ (H : Finset ℕ), 1000 * (K + 2 * H.card) ≤ b → 5 / 1000 * ↑b ≤ ↑(Lumen.LongPortions.children q B b (P + j) (Q + k) w D H).card ∧ ∀ i ∈ Lumen.LongPortions.children q B b (P + j) (Q + k) w D H, Lumen.LongPortions.Descendant q B b (P + j) (Q + k) w D H i`

Other definitions, in ordinary mathematics:
- `localSlope q B w` = slope(lo/B).
- `beginAt` = ⌈b(lo − P)⌉₊; `endAt` = ⌊b(hi − P)⌋₊.
- `children` = fresh on [beginAt, endAt).

Other theorems:
- `Lumen.LongPortions.wide`: hi ≥ lo + 0.61. `trim`: for b ≥ 4, (beginAt, endAt) is a Trim.
- `Lumen.LongPortions.bounds`: the units lie inside the span. `Lumen.LongPortions.normalize`, `scale_at`: rescaling identities.
- `reference`: lo/B and (lo/B)^q lie in the two segments, with localSlope ∈ [2/3, 1].
- `at_offset`: each row offset is again a Row.

Notes: no differences. For b ≥ 4, v − u ≥ bd(a) − 2 matches, as do the nesting bx ≤ X and Y ≤ by and the labels bP + i and bQ + s_i.

## End state
- **Hold file:** `~/research/keep-up.compile-2027-01-02` was removed at 06:10:13 UTC. The off script then reported "eventeo powering off 2027-01-02T06:10:14".
- **Folders and scripts:** no new folder and no new script. `onew264w.sh` and `onew338w.sh` were used as they are.
- **Never done:** lake update, cache get, a Mathlib build, git fetch, git changes, contributed scripts run, Lean on ivory, use of /tmp or /dev/shm, pkill or pgrep.
- **Rule slips:** none.
