# Compile 2027-01-01b (pull requests 324, 326, 328, 330, 332)

Recorded by the research coordinator at 2027-01-01 12:07 UTC from the compile agent's returned text (the agent's own write of this file was declined by its harness); the report's text is unchanged (five blank lines after the per-file results were removed to keep the file within 250 lines). Result, from the agent's short hand-back: all 31 files exited 0 with 0 warnings (26 contributed modules, unmodified, and 5 check files of ours); all 82 theorems use exactly `propext`, `Classical.choice`, `Quot.sound`; theorem counts 23, 15, 19, 15 and 10 and definitions 9, 3, 3, 3 and 3, as the assignment has them; no stable-endpoint module had to be compiled; differences from the notes: none; rule slips: none; the hold file was removed at 12:04:05 UTC and the machine switched off.

## Setup
- Public working copy HEAD is 730e7fea. ea433b91 (named in the assignment header) is its parent, and there is no diff in `contrib/lumen`.
- Machine: eventeo, `~/research/compile1228d/`. Versions: Lean 4.36.0 (611c117b) and Mathlib fc4f59e5, the folders' toolchain; I did not query them again.
- Compile method, unchanged: one file per call, under `flock -w 240 ~/research/pr-lean.lock`, with `-DwarningAsError=true` and a 300 s timeout.
- Pull requests 324, 326 and 328 were built in `sep264/` with `onew264w.sh`.
- Pull requests 330 and 332 were built in the new folder `sep330/` with `onew330w.sh`. That script is `onew264w.sh` with `LEAN_PATH` = `sep330/build` : `sep264/build` : common build : Mathlib.
- Load: `uptime` ran in every compile call. Load averages were 0.00–0.44; no other work was running.

## Before the first compile
- **Rule-5 scan** of the 26 files: no hits.
- **Contributed scripts:** all five `reproduce.sh` and five `check.py` were read, not run.
  - Each `reproduce.sh` offers `lake exe cache get` behind `GET_CACHE`; it was not used.
  - The 332 script falls back to a local `git archive` of pinned commits when a topic is missing; its NOTES offer a `git fetch`. Neither was done.
  - Each `check.py` uses only the standard library with no I/O. Nothing is suspicious.
- **Example file:** no NOTES ends with a Lean block (only `sh` fences), so there is no example file.
- **Imports:** the order needed no change. Only the four files named import Mathlib directly, and both modules exist.
- **Imported sources:** the 146-module closure of CSRecord, EPFactor, EPCarry, PTTest, STRecord, TTModes and TTSpectrum all matches the working copy: 140 modules in `sep264/` and 6 bin-signs modules in the common folder.
- **Copies:** 26 sources, all matching. `local-sha.txt` has 26 lines; `remote-sha.txt` has 26 (18 in `sep264/`, 8 prefixed `sep330/`).
- **Name collisions:** `CRRecord` only (next section).

## The CRRecord collision
- There are two modules named `CRRecord`:
  - `clean-redraw`, pull request 320, sha256 20566bd291d969f7…, built in `sep264/`;
  - `continuous-response`, pull request 330, sha256 f83b7030795d0764…, built in `sep330/`.
- 324's closure holds the 320 module, through UTSum/UTLetters → CSRecord → CSClean → CRRecord.
- The closures of 330 and 332 hold the 330 module. Before compiling I walked their imports: 124 modules, none from clean-redraw, clean-step, paired-replacement or uniform-transfer.
- Where Lean found `CRRecord`, printed by an `#eval` in our check files:
  - Check330.log: `CRRecord resolved from: sep330/build/CRRecord.olean`
  - Check332.log: `CRRecord resolved from: sep330/build/CRRecord.olean`
- **Consequence:** as built here, 324 cannot be imported together with 330/332 into one Lean environment until one of the two modules is renamed. Nothing else follows from the collision. Each pull request compiles against its own `CRRecord` unchanged.

**Shared hypotheses.** Written [R] below: `2 ≤ b → 0 < c → 0 < γ → 100 * γ < min c (1 - 4 * c) → ⌈100 / γ⌉₊ ≤ i → i ≤ d → d ≤ b / 10 → ↑b ^ ((1 - c + 6 * γ) * ↑d) ≤ N`.
- [R−] is [R] without `d ≤ b / 10`.
- In 324 the index is d throughout: `⌈100 / γ⌉₊ ≤ d → d ≤ b / 10`.

**Only in the logs:** the full printouts of all cited declarations, and of every theorem not printed in full below. They are in `Check324.log` … `Check332.log`.

## Pull request 324 (`Lumen.UniformTransfer`)
Per-file results (exit / warnings / s / sha256-16):
- UTSum 0/0/15.0/d07809cc8332e6a9; UTLetters 0/0/2.2/1bf40c0876a6bb07; UTNorm 0/0/2.3/1e95881570701295; UTRate 0/0/2.5/6a88efd38c8dd93a
- UTEvent 0/0/2.4/6e86aa54d5f9723d; UTGrid 0/0/2.2/0f7d3c0e0bbe59ae; UTBound 0/0/2.3/342b1e8b67ff382c; UTRecord 0/0/2.3/39b195c2ae596b77; Check324 (ours) 0/0/2.2/a375f41bc72dea8d
- **Count:** 23 theorems and 9 definitions.
- **Axioms:** all 23 use exactly the three standard axioms.

**In full as Lean prints them**
- `def Lumen.UniformTransfer.C : ℝ := 64 + 36 * Real.pi ^ 2 + (32 + 40 * Real.pi + 36 * Real.pi ^ 2) + √(16 * Real.pi ^ 2 + 1024 * Real.pi + 837)`
- `def Lumen.UniformTransfer.K : ℝ := 2 * Lumen.UniformTransfer.C + 9 * Real.pi ^ 2`
- `def Lumen.UniformTransfer.startBase : ℝ → ℕ := fun γ => ⌈16 ^ (4 / γ)⌉₊`
- `def Lumen.UniformTransfer.baseFor : ℝ → ℝ → ℕ := fun γ η => max 2 (max (Lumen.UniformTransfer.startBase γ) ⌈(2 * Lumen.UniformTransfer.K / η) ^ (1 / 25)⌉₊)`
- `def Lumen.UniformTransfer.event : ℕ → ℕ → Finset ℕ → ℝ → Prop := fun b i Z t => Function.Injective (Lumen.UniformTransfer.written b i t) ∧ ∀ (j : Fin (2 * i)), ∃ a ∈ Z, ↑a = Lumen.UniformTransfer.written b i t j`
- `def Lumen.UniformTransfer.A : ℕ → ℕ → Finset ℕ → ℝ → ℝ → ℝ := fun b i Z N ξ => Lumen.Endpoint.chance N ξ (Lumen.UniformTransfer.event b i Z)`
- `def Lumen.UniformTransfer.stableA : ℕ → ℕ → Finset ℕ → ℝ → ℝ → ℝ → ℝ := fun b i Z N ξ s => Lumen.Endpoint.chance N ξ fun t => Lumen.UniformTransfer.event b i Z t ∧ Lumen.Endpoint.stable b i s t`
- `Lumen.UniformTransfer.bound`: `∀ {b d : ℕ} {N γ c : ℝ} {Z : Finset ℕ}, [R with index d] → ∀ (ξ : ℝ), Z ⊆ Finset.range b → 3 * b ≤ 4 * Z.card → Lumen.UniformTransfer.startBase γ ≤ b → have T := ⌈100 / γ⌉₊; have p := Lumen.Endpoint.normalizer b Z.card; have a := Lumen.UniformTransfer.A b T Z N ξ / p T; |Lumen.UniformTransfer.A b d Z N ξ / p d - a| ≤ Lumen.UniformTransfer.K / ↑b ^ 25 ∧ ∀ (s : ℝ), 2 * ↑d ≤ s → |Lumen.UniformTransfer.stableA b d Z N ξ s / p d - a| ≤ Lumen.UniformTransfer.K / ↑b ^ 25`
- `Lumen.UniformTransfer.uniform`: `∀ {b d : ℕ} {N γ c η : ℝ} {Z : Finset ℕ}, 0 < c → 0 < γ → 100 * γ < min c (1 - 4 * c) → 0 < η → Lumen.UniformTransfer.baseFor γ η ≤ b → ⌈100 / γ⌉₊ ≤ d → d ≤ b / 10 → ↑b ^ ((1 - c + 6 * γ) * ↑d) ≤ N → ∀ (ξ : ℝ), Z ⊆ Finset.range b → 3 * b ≤ 4 * Z.card → have T := ⌈100 / γ⌉₊; have p := Lumen.Endpoint.normalizer b Z.card; have a := Lumen.UniformTransfer.A b T Z N ξ / p T; |Lumen.UniformTransfer.A b d Z N ξ / p d - a| < η ∧ ∀ (s : ℝ), 2 * ↑d ≤ s → |Lumen.UniformTransfer.stableA b d Z N ξ s / p d - a| < η`

**Other definitions**
- `ratio b γ` = 16/b^{γ/2}.
- `written b i t j` = Endpoint.letter b (i − 1 − ⌊j/2⌋) of t² if j is even, of t³ if odd (natural subtraction).

**Other theorems**
- `C_pos`, `K_pos`: C > 0 and K > 0.
- `cost_eq`: 4^i·Redraw.cost b i γ·4^i = C·ratio^i.
- `accumulate`: if q ∈ [0, 1/2], T ≤ d and |f i − f(i−1)| ≤ C·q^i for T < i ≤ d, then |f d − f T| + 2Cq^{d+1} ≤ 2Cq^{T+1}.
- `remove`: ⌊b^{j+k}x⌋.toNat / b^k = ⌊b^j x⌋ (natural division), for x ≥ 0.
- `place`: the k-th digit from the right of ⌊b^i x⌋ is letter b (i−1−k) x, for k < i.
- `read_eq`: readPair of `full` equals `written`, for t ≥ 0.
- `next_mass`: normalizer(i+1) = factor·normalizer(i).
- `lower`: normalizer b n d > 0, for 3b ≤ 4n and d ≤ b/10.
- `normalize`: turns CleanStep's one-step bound into |x/p_i − y/p_{i−1}| ≤ C·ratio^i.
- `relative`: that bound for prob at each level i in range.
- `scale`: startBase ≤ b gives 16 ≤ b^{γ/4}.
- `ratio_bounds`: 0 ≤ ratio ≤ 1/2 and ratio ≤ b^{−γ/4}.
- `Lumen.UniformTransfer.rate`: ratio^i ≤ 1/b^25, for ⌈100/γ⌉ ≤ i.
- `event_iff`: event iff the letters are ⊆ Z with 2i of them, for t ≥ 0.
- `prob_eq`: prob = chance(event), for N > 0.
- `ratio_identity`: normalizer(i+1)/normalizer(i) = factor.
- `ordinary`: |A_d/p_d − A_T/p_T| ≤ 2C·ratio^{T+1}.
- `endpoint`: |stableA_d/p_d − A_d/p_d| ≤ 9π²·ratio^d, for s ≥ 2d.
- `defined`: the window is nonempty and p_j > 0 for every j ≤ d.
- `threshold_bound`: baseFor ≤ b gives 2 ≤ b, startBase ≤ b and K/b^25 < η.

**Cited declarations**
- `Lumen.Endpoint.normalizer b n d` = n.descFactorial(2d)/b^{2d}.
- `Lumen.Endpoint.stable b d s t`: for all u ∈ [t, t + b^{−s}] (closed), agrees b d on t², u² and on t³, u³.
- `Lumen.Endpoint.letter b k x` = ⌊b^{k+1}x⌋ − b⌊b^k x⌋.
- `Lumen.Endpoint.normalizer_lower`: 1/4^d ≤ normalizer.
- `Lumen.Endpoint.factors`: b^k ≤ 2^k·n.descFactorial k, for 3b ≤ 4n and 5k ≤ b.
- `Lumen.Endpoint.normalized_loss`: the stable-minus-plain difference ≤ 9π²(4/b^{γ/2})^d.
- The CleanStep declarations are as in the last batch.

**Notes:** no differences. C = 96 + 40π + 72π² + √…, K = 2C + 9π², B₀ = ⌈16^{4/γ}⌉ and B(γ, η) all match.

## Pull request 326 (`Lumen.IntegralMean`)
Per-file results (exit / warnings / s / sha256-16):
- IMWave 0/0/4.1/5f4e9dbc8a836ced; IMSquare 0/0/4.7/e1bf6b60ccd341d0; IMGrid 0/0/2.5/a95cf9778c5e260f; IMRecord 0/0/2.4/3be674fe27e62d7c; Check326 (ours) 0/0/2.3/ea078528ccaf74b6
- **Count:** 15 theorems and 3 definitions.
- **Axioms:** all 15 use exactly the three standard axioms.

**In full**
- `def Lumen.IntegralMean.square : Set (ℝ × ℝ) := Set.Ico 0 1 ×ˢ Set.Ico 0 1`
- `def Lumen.IntegralMean.mean : (ℝ × ℝ → ℂ) → ℂ := fun f => ∫ (z : ℝ × ℝ) in Lumen.IntegralMean.square, f z`
- `poly_mean : ∀ (L : ℕ) (a : ℤ × ℤ → ℂ), Lumen.IntegralMean.mean (Lumen.PolyTest.poly L a) = a (0, 0)`
- `sharp : ∀ {q L : ℕ}, 0 < q → ((∀ (a : ℤ × ℤ → ℂ), Lumen.PolyTest.quadrature q (Lumen.PolyTest.poly L a) = Lumen.IntegralMean.mean (Lumen.PolyTest.poly L a)) ↔ L < q)`
- `identification : ∀ (L : ℕ) (a : ℤ × ℤ → ℂ), Lumen.PolyTest.torusMean (Lumen.PolyTest.poly L a) = ∫ (z : ℝ × ℝ) in Set.Ico 0 1 ×ˢ Set.Ico 0 1, Lumen.PolyTest.poly L a z`
- `integral_four : ∀ {i b d : ℕ} {N c γ : ℝ} {A : ℕ → ℤ × ℤ → ℂ}, [R] → Lumen.PolyTest.Bounded (Lumen.Saving.cells b i c γ) (2 * Lumen.Saving.cutoff b i c γ) A → ∀ (ξ : ℝ), ‖(Lumen.PolyTest.observed (Lumen.Saving.level b i c) N ξ (Lumen.Saving.width (Lumen.Saving.cells b i c γ)) fun j => Lumen.PolyTest.poly (2 * Lumen.Saving.cutoff b i c γ) (A j)) - Lumen.PolyTest.target (Lumen.Saving.cells b i c γ) N ξ (Lumen.Saving.width (Lumen.Saving.cells b i c γ)) fun j => ∫ (z : ℝ × ℝ) in Set.Ico 0 1 ×ˢ Set.Ico 0 1, Lumen.PolyTest.poly (2 * Lumen.Saving.cutoff b i c γ) (A j) z‖ ≤ ↑b ^ (-5 * γ * ↑i)`

**Other declarations**
- `Lumen.IntegralMean.mode k x` = wave(kx).
- `frequency`: mode = exp(2πik·x).
- `mode_integral`: ∫_{[0,1)} mode k = [k = 0].
- `area`: volume square = 1.
- `mode_pair`: mean(character k) = [k = (0,0)].
- `square_integrable`: a continuous function is integrable on square.
- `character_continuous`: characters are continuous.
- `poly_integrable`: polynomials are integrable on square.
- `grid_sum`: for L < q and p ∈ box(L+1), Σ_{nodes q} character p = q²·[p = 0].
- `grid_exact`: for L < q, quadrature = mean.
- `aliases`: for q > 0, character (q, 0) has quadrature 1 and mean 0.
- `grid_limit`: quadrature q → mean as q → ∞.

**Cited declarations**
- `Lumen.PolyTest.torusMean f` = limUnder atTop of quadrature q f.
- `Lumen.PolyTest.equation_four`: the same as `integral_four`, with torusMean in place of the integral.
- `Lumen.PolyTest.block_zero`: block q (a/q) = 0 for a ≠ 0 with |a| < q.
- `Lumen.KL.wave_int`: wave of an integer = 1.

**Notes:** no differences. torusMean = lim = ∫_S = a₀₀; `sharp` holds for q > 0; `integral_four` is verbatim with ≤ b^{−5γi}.

## Pull request 328 (`Lumen.ContinuousTime`)
Per-file results (exit / warnings / s / sha256-16):
- CTWeights 0/0/2.6/b4f45cbd9bd2ddaf; CTMid 0/0/2.5/47e1cd06d8fffcaf; CTIntegral 0/0/2.8/128ba772fb22d8d6
- CTDiagonal 0/0/4.8/7bd4929aed6229c6; CTScale 0/0/2.6/94d5a96054553857; CTRecord 0/0/2.5/925c4bc3fb0a9ccc; Check328 (ours) 0/0/2.4/b2f0869922a3aafb
- **Count:** 19 theorems and 3 definitions.
- **Axioms:** all 19 use exactly the three standard axioms.

**In full**
- `def Lumen.ContinuousTime.timeSpectrum : ℕ → ℕ → ℝ → (Lumen.Translate.Freq → ℂ) → ℝ := fun D H β a => ∑ k ∈ Lumen.ShellEnergy.box (D + 1), ‖a k‖ ^ 2 * Lumen.ContinuousTime.uniform fun t => ‖Lumen.Translate.pulse H β t k‖ ^ 2`
- `time_mean : ∀ {H b i d : ℕ} {β N c γ : ℝ} {a : Lumen.Translate.Freq → ℂ}, [R] → 0 < H → ↑H * |β| ≤ ↑b ^ (-(γ * ↑i)) → Lumen.ProductTest.Small (Lumen.PolyTest.poly (Lumen.Saving.cutoff b i c γ) a) → Lumen.Sampled.Regular (Lumen.Saving.cutoff b i c γ) (Lumen.PolyTest.poly (Lumen.Saving.cutoff b i c γ) a) → ∀ (ξ : ℝ), have D := Lumen.Saving.cutoff b i c γ; have R := Lumen.Saving.level b i c; |(Lumen.Sampled.realAvg N ξ fun t => ‖Lumen.Translate.meanShift H β (Lumen.PolyTest.poly D a) t (Lumen.PolyTest.torus (Lumen.PolyTest.curve R t))‖ ^ 2) - Lumen.ContinuousTime.timeSpectrum D H β a| ≤ (512 * Real.pi + 1) * ↑b ^ (-3 * γ * ↑i)`
- `Lumen.ContinuousTime.reduction`: the same hypotheses, then `∀ (ξ : ℝ) (G : ℝ → ℂ), (∀ j ∈ Lumen.NearVertex.window ξ N (1 / 2) (1 / 4), ‖G (Lumen.NearVertex.sample ξ N j)‖ ≤ 1) → have D := …cutoff b i c γ; have R := …level b i c; ‖Lumen.Sampled.empirical N ξ fun t => G t * Lumen.Translate.meanShift H β (Lumen.PolyTest.poly D a) t (Lumen.PolyTest.torus (Lumen.PolyTest.curve R t))‖ ^ 2 ≤ Lumen.ContinuousTime.timeSpectrum D H β a + (512 * Real.pi + 1) * ↑b ^ (-3 * γ * ↑i)`

**Other definitions**
- `center w j` = start w j + w/2.
- `Lumen.ContinuousTime.uniform f` = 4·∫_{[1/2,3/4)} f.

**Other theorems** (under `Grid M R N w` where marked)
- `cell_error` (Grid): |weight_j − 4w| ≤ 16/N.
- `weight_error` (Grid): Σ_{j<M} |weight_j − 4w| ≤ 4/(Nw).
- `replace_weights` (Grid): for |v| ≤ 4, the weighted-sum error is ≤ 16/(Nw).
- `center_dist` (Grid): t in the closed cell j < M gives t, center ∈ [0, 1] and |t − center| ≤ w/2.
- `freeze` (Grid): |E atCurve − observed at centres| ≤ Sampled.cost D H β (w/2).
- `diagonal_abs`: |diagonal| ≤ 4, given Small.
- `adjacent` (Grid): uniform f = 4·Σ_j ∫_{start j}^{start(j+1)} f.
- `midpoint` (Grid): |Σ_j 4w·f(center_j) − uniform f| ≤ B, when f oscillates by ≤ B at distances ≤ w/2.
- `continuous_pulse`, `continuous_diagonal`: continuity.
- `exchange`: uniform(diagonal) = timeSpectrum.
- `unfreeze` (Grid): the midpoint sum of the diagonal is within Sampled.cost D H β (w/2) of uniform.
- `from_target` (Grid): |target at centres − timeSpectrum| ≤ 16/(Nw) + Sampled.cost D H β (w/2).
- `absorb`: from Scale and R ≤ N, 16/(N·width M) ≤ G⁻⁵.
- `combined`: cost + 4G⁻⁵ + 16/(Nw) ≤ (512π + 1)G⁻³.
- `total`: the record version of `combined`, under [R−].
- `comparison` (Grid): |realAvg − timeSpectrum| ≤ Sampled.cost D H β w + δ + 16/(Nw).

**Cited declarations** (as printed in earlier batches): `Lumen.Sampled.on_sample`, `power_change`, `diagonal_change`, `scaled_cost`, `bounded_test`, `Regular`, `empirical`, `realAvg`, `spectrum`; `Lumen.Translate.frozen`, `meanShift`; `Lumen.PolyTest.curve`, `torus`. Also printed: `Lumen.Intervals.weight`, `Lumen.Sampled.cost`, `Lumen.Translate.pulse`.

**Notes:** no differences. S = 4∫_I E, the bound (512π + 1)b^{−3γi} and H ≥ 1 (as 0 < H) all match.

## Pull request 330 (`Lumen.ContinuousResponse`, folder `sep330/`)
Per-file results (exit / warnings / s / sha256-16):
- CRGrid 0/0/2.8/13dd28240bcc6f5c; CRAverage 0/0/2.6/ee9c798378c56607; CRBound 0/0/4.9/0e524917aa8d4a2a
- CRRate 0/0/2.7/ce12937f1326d170; CRRecord 0/0/2.5/f83b7030795d0764; Check330 (ours) 0/0/2.4/d03a0b749b4f4212
- **Count:** 15 theorems and 3 definitions.
- **Axioms:** all 15 use exactly the three standard axioms.

**In full**
- `def Lumen.ContinuousResponse.continuousPower : ℕ → ℝ → ℤ × ℤ → ℝ := fun H β k => 4 * ∫ (t : ℝ) in Set.Ico (1 / 2) (3 / 4), ‖Lumen.Translate.pulse H β t k‖ ^ 2`
- `Lumen.ContinuousResponse.bound : ∀ {H : ℕ} {β K : ℝ} {k : ℤ × ℤ}, 0 < β → 0 < K → 0 < H → max |↑k.1| |↑k.2| = K → Lumen.ContinuousResponse.continuousPower H β k ≤ 1 / ↑H + 832 / √(↑H * β * K)`
- `decay : ∀ {H : ℕ} {β K a : ℝ} {k : ℤ × ℤ}, 0 < β → 0 < K → 0 < H → max |↑k.1| |↑k.2| = K → 0 < a → 1 ≤ a * ↑H → 1 ≤ a ^ 2 * (↑H * β * K) → Lumen.ContinuousResponse.continuousPower H β k ≤ 833 * a`
- `Lumen.ContinuousResponse.high : ∀ {N : ℝ} {k : ℤ × ℤ} {b i d : ℕ} {c γ : ℝ}, [R−] → k ∉ Lumen.ShellEnergy.box (Lumen.Parent.radius b (Lumen.Saving.splitIndex c i) + 1) → have β := Lumen.Saving.level b i c / N; have G := ↑b ^ (γ * ↑i); Lumen.ContinuousResponse.continuousPower (Lumen.Translated.steps G β) β k ≤ 3 * ↑b ^ (-4 * γ * ↑i)`

**Other definitions**
- `shiftedMean n f x` = (Σ_{j<n} f((2n + j + x)/(4n)))/n.
- `edge n j` = (2n + j)/(4n).

**Other theorems**
- `indices`: for ξ ∈ [0, 1), HighLag.W (4n) ξ = Ico 2n 3n.
- `exactly`: realAvg (4n) ξ f = shiftedMean n f ξ, for ξ ∈ [0, 1).
- `continuous_shift`: shiftedMean is continuous.
- `strip`: ∫₀¹ f((2n + j + x)/(4n)) dx = 4n·∫_{edge j}^{edge(j+1)} f.
- `average`: ∫₀¹ shiftedMean = 4∫_{[1/2,3/4)} f.
- `transfer`: if realAvg (4n) x f ≤ C for all x ∈ [0, 1), then 4∫ f ≤ C.
- `auxiliary`: some n > 0 has 8 ≤ 4n and 16HβK ≤ 4n.
- `pulse_transfer`: a HighLag.response bound for all N ≥ 8 with 16HβK ≤ N carries over to continuousPower.
- `length_term`: 1/H ≤ 2/G⁴.
- `oscillation_term`: 832/√(HβK) ≤ 1/G⁴, for K ≥ 2G¹⁴.
- `Lumen.ContinuousResponse.rate`: continuousPower(steps G β) ≤ 3/G⁴.
- `radius_gap`: 2(b^{γi})¹⁴ ≤ b^{m/3}.

**Cited declarations** (as printed in earlier batches): `Lumen.HighLag.estimate`, `saving`; `Lumen.Translated.match_response`, `steps`, `steps_lower`, `record_params`; `Lumen.Parent.mem_radius`.

**Notes:** no differences.
- `high` holds for every k outside box(radius + 1), i.e. height > b^{m/3}, with no upper cutoff. It needs neither d ≤ b/10 nor an upper bound on d.

## Pull request 332 (`Lumen.IntegralSix`, folder `sep330/`)
Per-file results (exit / warnings / s / sha256-16):
- ISSpace 0/0/2.4/4ff3709b1f47c49b; ISEnergy 0/0/2.4/7efd4a16c60e6f3e; ISRecord 0/0/2.6/237b5fc080e76554; Check332 (ours) 0/0/2.4/86335a01414693f9 (after one failed attempt, described below)
- **Count:** 10 theorems and 3 definitions.
- **Axioms:** all 10 use exactly the three standard axioms.

**In full**
- `def Lumen.IntegralSix.space : ℕ → ℝ → (ℝ × ℝ → ℂ) → ℝ → ℝ := fun H β F t => ∫ (z : ℝ × ℝ) in Set.Ico 0 1 ×ˢ Set.Ico 0 1, ‖Lumen.Translate.meanShift H β F t z‖ ^ 2`
- `def Lumen.IntegralSix.energy : ℕ → ℝ → (ℝ × ℝ → ℂ) → ℝ := fun H β F => 4 * ∫ (t : ℝ) in Set.Ico (1 / 2) (3 / 4), Lumen.IntegralSix.space H β F t`
- `six : ∀ (D H : ℕ) (β : ℝ) (a : Lumen.Translate.Freq → ℂ), 4 * ∫ (t : ℝ) in Set.Ico (1 / 2) (3 / 4), ∫ (z : ℝ × ℝ) in Set.Ico 0 1 ×ˢ Set.Ico 0 1, ‖Lumen.Translate.meanShift H β (Lumen.PolyTest.poly D a) t z‖ ^ 2 = ∑ k ∈ Lumen.ShellEnergy.box (D + 1), ‖a k‖ ^ 2 * (4 * ∫ (t : ℝ) in Set.Ico (1 / 2) (3 / 4), ‖Lumen.Translate.pulse H β t k‖ ^ 2)`
- `weighted_energy : ∀ {b i d : ℕ} {N c γ : ℝ} {a : Lumen.Translate.Freq → ℂ}, [R−] → ∑ k ∈ Lumen.ShellEnergy.box (Lumen.Saving.cutoff b i c γ + 1), ‖a k‖ ^ 2 ≤ 1 → ∑ k ∈ Lumen.ShellEnergy.box (Lumen.Parent.radius b (Lumen.Saving.splitIndex c i) + 1), ‖a k‖ ^ 2 ≤ 16 * Real.pi ^ 2 * ↑b ^ (-10 * γ * ↑i) → have G := ↑b ^ (γ * ↑i); have β := Lumen.Saving.level b i c / N; Lumen.IntegralSix.energy (Lumen.Translated.steps G β) β (Lumen.PolyTest.poly (Lumen.Saving.cutoff b i c γ) a) ≤ Lumen.IntegralSix.upper b i γ`
- `measured : ∀ {b i d : ℕ} {N c γ : ℝ} {a : Lumen.Translate.Freq → ℂ}, [R] → Lumen.ProductTest.Small (Lumen.PolyTest.poly (Lumen.Saving.cutoff b i c γ) a) → Lumen.Sampled.Regular (Lumen.Saving.cutoff b i c γ) (Lumen.PolyTest.poly (Lumen.Saving.cutoff b i c γ) a) → ∀ (ξ : ℝ), have D := Lumen.Saving.cutoff b i c γ; have R := Lumen.Saving.level b i c; have β := R / N; have H := Lumen.Translated.steps (↑b ^ (γ * ↑i)) β; |(Lumen.Sampled.realAvg N ξ fun t => ‖Lumen.Translate.meanShift H β (Lumen.PolyTest.poly D a) t (Lumen.PolyTest.torus (Lumen.PolyTest.curve R t))‖ ^ 2) - Lumen.IntegralSix.energy H β (Lumen.PolyTest.poly D a)| ≤ (512 * Real.pi + 1) * ↑b ^ (-3 * γ * ↑i)`
- `prepared : ∀ {b i d : ℕ} {N c γ : ℝ} {φ : ℝ × ℝ → ℂ}, [R] → ∀ (ξ : ℝ), Lumen.DigitCenter.UnitTest φ → Lumen.ProductTest.Flat (b ^ Lumen.Saving.splitIndex c i) φ → have m := Lumen.Saving.splitIndex c i; have D := Lumen.Saving.cutoff b i c γ; have R := Lumen.Saving.level b i c; have β := R / N; have H := Lumen.Translated.steps (↑b ^ (γ * ↑i)) β; have F := Lumen.ProductTest.smooth (Lumen.Smoothing.meshSize b m D) D (Lumen.DigitCenter.differenceTest b m φ); Lumen.IntegralSix.energy H β F ≤ Lumen.IntegralSix.upper b i γ ∧ |(Lumen.Sampled.realAvg N ξ fun t => ‖Lumen.Translate.meanShift H β F t (Lumen.PolyTest.torus (Lumen.PolyTest.curve R t))‖ ^ 2) - Lumen.IntegralSix.energy H β F| ≤ (512 * Real.pi + 1) * ↑b ^ (-3 * γ * ↑i)`
- `Lumen.IntegralSix.test`: the hypotheses of `prepared` through `Flat …`, then `∀ (U : ℝ → ℂ), (∀ j ∈ Lumen.NearVertex.window ξ N (1 / 2) (1 / 4), ‖U (Lumen.NearVertex.sample ξ N j)‖ ≤ 1) → have m, D, R, β, H, F as in prepared; ‖Lumen.Sampled.empirical N ξ fun t => U t * Lumen.Translate.meanShift H β F t (Lumen.PolyTest.torus (Lumen.PolyTest.curve R t))‖ ^ 2 ≤ Lumen.IntegralSix.upper b i γ + (512 * Real.pi + 1) * ↑b ^ (-3 * γ * ↑i)`

**Other declarations**
- `upper b i γ` = 16π²b^{−10γi} + 3b^{−4γi}.
- `inner_integrable`, `outer_integrable`: integrability.
- `inner_mean`: space of poly = diagonal.
- `energy_eq`: energy of poly = timeSpectrum.
- `unit_response`: continuousPower ≤ 1, for H > 0.

**Cited declarations**
- `Lumen.Translate.power_poly` and `power_dc`: |meanShift|² as a polynomial, and its constant term = diagonal.
- Also printed: `Lumen.Translated.split_sum`, `step_size`, `weighted`; `Lumen.DigitCenter.prepared_test`, `differenceTest`; `Lumen.ProductTest.smooth`, `Small`; `Lumen.Spectrum.coeff`; `Lumen.Smoothing.meshSize`.
- `Lumen.Translated.translated_test` lives in TTRecord, which no 332 module imports.
  - That is why my first Check332 failed with "Unknown identifier" (exit 1).
  - Our check file now also imports TTRecord, whose closure does not include the 320 `CRRecord`; it then compiled with exit 0.
  - The first log was overwritten by the passing run.

**Notes:** no differences.
- `six` has no hypothesis on H, β or the coefficients; the notes say it holds at H = 0 too.
- `weighted_energy` does not need d ≤ b/10, as the notes say.
- The `test` bound 16π²G^{−10} + 3G^{−4} + (512π + 1)G^{−3} matches.

## Files and end state
- **Check files:** Check324, Check326 and Check328 are in `sep264/mine/`; Check330 and Check332 are in `sep330/mine/`. Copies are in `contrib-checks/compile-2027-01-01b/eventeo/`, next to `local-sha.txt` and `remote-sha.txt`.
- **Logs:** the 31 logs are in `contrib-checks/compile-2027-01-01b/logs/`. Each Check log was fetched before the next pull request's modules started.
- **End state:** my hold file was set at 11:52:29 and removed at 12:04:05 UTC; the off script powered eventeo off at 12:04:06.
- **Never done:** lake update, cache get, a Mathlib build, git fetch, git changes, Lean on ivory, use of /tmp or /dev/shm, pkill or pgrep.
