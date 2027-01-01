# Compile 2027-01-01 (pull requests 314, 316, 318, 320, 322)

Recorded by the research coordinator at 2027-01-01 06:15 UTC from the compile agent's returned text (the agent's own write of this file was declined by its harness); nothing was changed.

**Result.** All 30 files exited 0 with 0 warnings (25 contributed modules, unmodified, and 5 check files of ours).
All 69 theorems use subsets of the three standard axioms (`propext`, `Classical.choice`, `Quot.sound`). Theorem
counts 15, 21, 3, 7 and 23, as the assignment says; definitions and structures 2, 10, 0, 5 and 12.

**Setup**
- Public working copy HEAD is 6c26a59a. 200be1ce (named in the assignment header) is its parent, and there is no diff in `contrib/lumen`.
- Machine and folder: eventeo, `~/research/compile1228d/sep264/`, script `onew264w.sh`. Each file was compiled alone under `flock -w 240 ~/research/pr-lean.lock` with `-DwarningAsError=true`, a 300 s timeout and one ssh call per file.
- Versions: Lean 4.36.0 (611c117b) and Mathlib fc4f59e5, the folder's toolchain from earlier batches; not queried again.
- Load: `uptime` ran in every compile call. Load averages were 0.00–0.55; no other work was running.
- Module counts: `sep264/` had 158 sources and 185 `.olean` files before, 183 and 215 after (25 modules plus 5 check files). Common folder: 126 and 143 before and after.

**Before the first compile**
- **Rule-5 scan** of the 25 files (sorry, admit, axiom, unsafe, implemented_by, extern, native_decide, opaque, set_option, macro/elab/syntax, #eval, run_cmd, IO, attribute, private, @[ , URLs, home paths): no hits.
- **Contributed scripts:** all five `reproduce.sh` and five `check.py` were read, not run. Each `reproduce.sh` offers `lake exe cache get` behind `GET_CACHE=1`; it was not used. The 318, 320 and 322 scripts fall back to `git archive <pinned sha>` of earlier topics when those are missing locally. Each `check.py` uses only the standard library with no I/O. Nothing is suspicious.
- **Example file:** none of the five NOTES ends with a Lean block (only `sh` fences), so there is no example file.
- **Imports:** none of the 25 files imports a Mathlib module directly. The order needed no change. The closure of DCRecord, STRecord, HLResponse, Letters and Offsets is 116 modules: 110 in `sep264/` and 6 in the common folder (Letters, Offsets, Weights, Transfer, Rows, Split). Each name occurs in only one folder, and all 116 source hashes match the working copy. The notes' module counts (115, 93, 124, 132, 141) agree with this closure.
- **`Letters` and `Offsets`** (bin-signs, C4.46): both are in the common folder (`src/` and `build/`), which is on the path of every `sep264/` compile; hashes match the working copy. No bin-signs module had to be compiled.
- **Name collisions:** none of the 25 modules or the 5 check files exists in either folder.
- **Copies:** the 25 copied sources match (`local-sha.txt` and `remote-sha.txt`, 25 lines each).
- **Logs:** each Check log was fetched into `logs/` straight after its check file compiled, before the next pull request's modules started.

**Cited names.** The assignment's namespace guesses `Lumen.Strips.probability`, `Lumen.Bins.ok` and `Lumen.Bins.digits` are correct. Lean reports these names for the others:
- `prepared_test`, `differenceTest`, `split_gap`, `UnitTest`, `address`, `child`, `average`, `residual` are `Lumen.DigitCenter.*`.
- `splitIndex`, `split_upper`, `split_le`, `record_scale`, `sample_size`, `Scale`, `cutoff`, `level`, `width` are `Lumen.Saving.*`.
- `meshSize` is `Lumen.Smoothing.meshSize`, and `coeff` is `Lumen.Spectrum.coeff`.
- `smooth`, `Flat`, `Small`, `test` are `Lumen.ProductTest.*`.
- `on_sample`, `bounded_test`, `response_le`, `spectrum`, `realAvg`, `empirical`, `response`, `Regular` are `Lumen.Sampled.*`.
- The other `response`, plus `saving` and `estimate`, are `Lumen.HighLag.*`.
- `meanShift` and `mean_bound` are `Lumen.Translate.*`.
- `curve`, `torus`, `poly`, `poly_torus`, `nodes` are `Lumen.PolyTest.*`.
- `window`, `sample`, `window_card`, `mem_window` are `Lumen.NearVertex.*`.
- `probability` and `coarse` are `Lumen.Strips.*`.
- `Sep`, `Sep.transfer`, `allowed`, `signs`, `apart` are `Lumen.Bins.*`.
- `combine` and `Idx` are `Lumen.Parent.*`.
- `Lumen.Replacement.combine` is the 318 theorem. A third `combine`, `Lumen.Bins.combine` in bin-signs/Mixture.lean, is outside the imported modules.

**Only in the logs `Check314.log` … `Check322.log`:** the full printouts of every cited declaration and of every theorem not printed in full below.

## Pull request 314 (`Lumen.Translated`)

Per-file results (exit / warnings / s / sha256-16):
- TTFloor 0/0/15.5/19528e0cb31f758d; TTScales 0/0/2.7/4f4646c242c36145; TTModes 0/0/2.4/c842b69c3ea3920b
- TTSpectrum 0/0/2.5/9fa868d80daa6402; TTRecord 0/0/2.4/a0596808cc151fc0; Check314 (ours) 0/0/2.2/ecc70bcde959f340

- **Count:** 15 theorems, 1 definition and 1 structure, as the assignment says.
- **Axioms:** all 15 use exactly [propext, Classical.choice, Quot.sound].

**In full as Lean prints them**
- `def Lumen.Translated.steps : ℝ → ℝ → ℕ := fun G β => ⌊G⁻¹ / β⌋₊`
- `structure Lumen.Translated.Params (G R N : ℝ) (D : ℕ) : Prop`, fields `hg : 16 ≤ G`, `hn : 8 ≤ N`, `hb : 0 < R / N`, `small : G ^ 5 * (R / N) ≤ 1`, `wide : 16 * ↑D ≤ N`
- `translated_square`: `2 ≤ b → 0 < c → 0 < γ → 100 * γ < min c (1 - 4 * c) → ⌈100 / γ⌉₊ ≤ i → i ≤ d → d ≤ b / 10 → ↑b ^ ((1 - c + 6 * γ) * ↑d) ≤ N → ∀ (ξ : ℝ), Lumen.DigitCenter.UnitTest φ → Lumen.ProductTest.Flat (b ^ Lumen.Saving.splitIndex c i) φ → have m := splitIndex c i; have D := cutoff b i c γ; have R := level b i c; have β := R / N; have H := steps (↑b ^ (γ * ↑i)) β; have f := differenceTest b m φ; have q := Lumen.Smoothing.meshSize b m D; Lumen.Sampled.spectrum D H N ξ β (Lumen.Spectrum.coeff q D f) ≤ (16 * Real.pi ^ 2 + 833) * ↑b ^ (-3 * γ * ↑i) ∧ (Lumen.Sampled.realAvg N ξ fun t => ‖Lumen.Translate.meanShift H β (Lumen.ProductTest.smooth q D f) t (Lumen.PolyTest.torus (Lumen.PolyTest.curve R t))‖ ^ 2) ≤ (16 * Real.pi ^ 2 + 1024 * Real.pi + 837) * ↑b ^ (-3 * γ * ↑i)`
- `translated_test`: the same hypotheses through `Flat …`, then `∀ (U : ℝ → ℂ), (∀ j ∈ Lumen.NearVertex.window ξ N (1 / 2) (1 / 4), ‖U (Lumen.NearVertex.sample ξ N j)‖ ≤ 1) → have m, D, R, β, H as above; have F := smooth (meshSize b m D) D (differenceTest b m φ); ‖Lumen.Sampled.empirical N ξ fun t => U t * meanShift H β F t (torus (curve R t))‖ ^ 2 ≤ (16 * Real.pi ^ 2 + 1024 * Real.pi + 837) * ↑b ^ (-3 * γ * ↑i)`

**Other theorems, in ordinary mathematics**
- `steps_le`: for G, β > 0, steps·β ≤ G⁻¹.
- `steps_lower`: for G ≥ 16, β > 0 and G⁵β ≤ 1: 1 ≤ 2G·(Hβ), 1 ≤ H/G³ and 0 < H, where H = steps G β.
- `high_scale`: if 0 < G, 1 ≤ 2G(Hβ), β > 0 and 2G⁷ ≤ K, then 1 ≤ (G⁻³)²·HβK.
- `depth`: for b ≥ 2, 0 ≤ c ≤ 1, γ > 0, 100 ≤ γi, i ≤ d and b^{(1−c+6γ)d} ≤ N: (b^{γi})⁵·level ≤ N.
- `radius_lower`: 2(b^{γi})⁷ ≤ b^{splitIndex/3}, given 100γ < c and 100 ≤ γi.
- `params`: Scale X G R D M and G⁵R ≤ N give Params G R N D.
- `record_params`: the record hypotheses (without d ≤ b/10) give Params (b^{γi}) level N cutoff.
- `match_response`: Lumen.Sampled.response H N ξ β k = Lumen.HighLag.response H N ξ β k.1 k.2.
- `step_size`: Params gives 0 < steps G (R/N) and steps·|R/N| ≤ G⁻¹.
- `mode`: under Params, for k ∈ box(D+1) with 2G⁷ ≤ height k: Lumen.Sampled.response (steps G (R/N)) N ξ (R/N) k ≤ 833·G⁻³.
- `high_mode`: under the record hypotheses, for k ∈ box(cutoff+1) with k ∉ box(radius b m + 1): the same bound, with β = level/N and G = b^{γi}.
- `split_sum`: if Σ_S|A|² ≤ 1, Σ_U|A|² ≤ L, f ≤ 1 everywhere and f ≤ B (with B ≥ 0) on S∖U, then Σ_S |A|²f ≤ L + B.
- `weighted`: under the record hypotheses, total energy ≤ 1 on box(cutoff+1) and energy ≤ 16π²b^{−10γi} on box(radius+1) give spectrum ≤ (16π² + 833)·b^{−3γi}.

- **Notes:** no differences. The constants 16π² + 833 and 16π² + 1024π + 837 = (16π² + 833) + (1024π + 4) match.
- **Room:** `params` and `weighted` do not need d ≤ b/10, as the notes say.

## Pull request 316 (`Lumen.Shift`)

Per-file results (exit / warnings / s / sha256-16):
- SHEnds 0/0/2.3/6ddc7881ffe2e56b; SHGeometry 0/0/2.8/8c77cc6f1d876a49; SHPrefix 0/0/2.4/d43bc2b8e6c65c89; SHPoint 0/0/2.9/1af4c213cbf748e1
- SHAverage 0/0/2.3/8aa96fe459dec7c0; SHCompare 0/0/2.5/03ca3b1bb1517e0d; SHRecord 0/0/3.0/ff4b2c3574ae8a3c; Check316 (ours) 0/0/2.2/d7f40244d7b2ad97

- **Count:** 21 theorems and 10 definitions (`W` is an `abbrev`).
- **Axioms:** all 21 use exactly the three standard axioms.

**In full as Lean prints them**
- `def Lumen.Shift.digits : ℝ → ℝ → ℤ × ℤ := fun R t => (⌊(Lumen.PolyTest.curve R t).1⌋, ⌊(Lumen.PolyTest.curve R t).2⌋)`
- `def Lumen.Shift.bounded : ℝ → ℝ → ℝ → (ℤ × ℤ → ℂ) → Prop := fun R N ξ U => ∀ j ∈ Lumen.Shift.W N ξ, ‖U (Lumen.Shift.digits R (Lumen.NearVertex.sample ξ N j))‖ ≤ 1`
- `def Lumen.Shift.loss : ℕ → ℕ → ℝ → ℝ → ℝ → ℝ → ℝ := fun D H R N ξ ε => 4 * ↑H / ↑(Lumen.Shift.W N ξ).card + (Lumen.Shift.cost D H R N + 4 * Lumen.Strips.probability R N ξ 1 (4 * ε))`
- `compare`: `0 < R → 0 < N → ↑H / N ≤ 1 / 4 → R * (↑H / N) ≤ ε → Lumen.ProductTest.Small (Lumen.PolyTest.poly D a) → Lumen.Sampled.Regular D (Lumen.PolyTest.poly D a) → Lumen.Shift.bounded R N ξ U → 0 < ↑(Lumen.Shift.W N ξ).card → 0 < H → ‖(Lumen.Sampled.empirical N ξ fun t => U (Lumen.Shift.digits R t) * Lumen.PolyTest.poly D a (Lumen.PolyTest.torus (Lumen.PolyTest.curve R t))) - Lumen.Sampled.empirical N ξ fun t => U (Lumen.Shift.digits R t) * Lumen.Translate.meanShift H (R / N) (Lumen.PolyTest.poly D a) t (Lumen.PolyTest.torus (Lumen.PolyTest.curve R t))‖ ≤ Lumen.Shift.loss D H R N ξ ε`
- `translation`: the record hypotheses through `d ≤ b / 10`, `↑b ^ ((1 - c + 6 * γ) * ↑d) ≤ N`, then `∀ (ξ : ℝ), 0 < H → ↑H * (Lumen.Saving.level b i c / N) ≤ ↑b ^ (-(γ * ↑i)) → Small (poly (cutoff b i c γ) a) → Regular (cutoff b i c γ) (poly (cutoff b i c γ) a) → Lumen.Shift.bounded (level b i c) N ξ U → have R := level b i c; have F := poly (cutoff b i c γ) a; ‖(empirical N ξ fun t => U (Lumen.Shift.digits R t) * F (torus (curve R t))) - empirical N ξ fun t => U (Lumen.Shift.digits R t) * meanShift H (R / N) F t (torus (curve R t))‖ ≤ (32 + 40 * Real.pi + 36 * Real.pi ^ 2) * ↑b ^ (-(γ * ↑i))`

**Other definitions**
- `Lumen.Shift.W N ξ` = window ξ N (1/2) (1/4).
- `av S f` = Σ_S f/#S.
- `cap U k` = U k if |U k| ≤ 1, else 0.
- `risk R ε t`: fract(Rt²) or fract(Rt³) is within 4ε of an integer (closed, via `closeTo 1`).
- `original R U F t` = cap U(digits R t)·F(torus(curve R t)).
- `linear R N U F h t` = cap U(digits R t)·F(torus(curve R t) + move (R/N) t h).
- `Lumen.Shift.cost D H R N` = 40π·D·R·(H/N)².

**Other theorems**
- `enumerate`: Σ over Ico l r equals Σ_{j<(r−l).toNat} f(l + j).
- `end_loss`: if |f| ≤ 2, |Σ_{Ico l r} f(j) − Σ f(j+h)| ≤ 4h for every h, even h > r − l.
- `end_avg`: the same divided by #W.
- `advance`: for t ∈ [0, 3/4], s ∈ [0, 1/4], R > 0 and Rs ≤ ε, each coordinate of curve R moves by at most 4ε.
- `taylor`: if h·(R/N) = Rs, the ℓ¹ remainder after the linear shift is ≤ 5Rs².
- `poly_move`: poly(torus z + v) = poly(z + v).
- `cap_unit`: |cap U k| ≤ 1.
- `stable`: if fract x is not within δ of an integer and |y − x| ≤ δ, then ⌊y⌋ = ⌊x⌋.
- `keep`: outside `risk`, digits R (t + s) = digits R t.
- `control`: Small(poly D a) gives |original| ≤ 2.
- `pointwise`: for t ∈ [0, 3/4], H/N ≤ 1/4, R·H/N ≤ ε and h < H: |original(t + h/N) − linear h t| ≤ cost + (4 if risk, else 0).
- `at_index`: the same at the sample points, with risk read through Strips.points.
- `one_shift`: for #W > 0 and h < H, |E original − E linear h| ≤ loss.
- `average_linear`: (Σ_{h<H} E linear h)/H = E[cap U(digits)·meanShift].
- `uncap`: if Lumen.Shift.bounded, cap can be dropped inside E.
- `small_cost`: if D ≤ R, then Lumen.Shift.cost ≤ 40πε².
- `end_cost`: for N ≥ 8 and H/N ≤ ε, #W > 0 and 4H/#W ≤ 32ε.
- `control_loss`: from D ≤ R, 8 ≤ R ≤ N, R·H/N ≤ ε ≤ 1/4 and probability ≤ 9π²ε: #W > 0, H/N ≤ 1/4 and loss ≤ (32 + 40π + 36π²)ε.
- `scale_bounds`: Scale gives 8 ≤ R, D ≤ R and G⁻¹ ≤ 1/4.

**Notes:** no differences. The display 4H/#W + 40πDR(H/N)² + 4p is exactly `Lumen.Shift.loss`, with p = `Lumen.Strips.probability` at the closed distance 4ε.

## Pull request 318 (`Lumen.Replacement`)

Per-file results (exit / warnings / s / sha256-16):
- PRLoss 0/0/2.3/7f1ecca1453539c5; PRRecord 0/0/2.4/7f2cbdc5f61f9ee7; Check318 (ours) 0/0/2.0/b0f04b1aee49c087

- **Count:** 3 theorems and 0 definitions.
- **Axioms:** all 3 use exactly the three standard axioms.

**In full**
- `Lumen.Replacement.paired`: the record hypotheses through `↑b ^ ((1 - c + 6 * γ) * ↑d) ≤ N`, then `∀ (ξ : ℝ), Lumen.DigitCenter.UnitTest φ → Lumen.ProductTest.Flat (b ^ Lumen.Saving.splitIndex c i) φ → Lumen.Shift.bounded (Lumen.Saving.level b i c) N ξ U → have m := splitIndex c i; have R := level b i c; ‖Lumen.Sampled.empirical N ξ fun t => U (Lumen.Shift.digits R t) * Lumen.DigitCenter.differenceTest b m φ (Lumen.PolyTest.torus (Lumen.PolyTest.curve R t))‖ ≤ (64 + 36 * Real.pi ^ 2 + (32 + 40 * Real.pi + 36 * Real.pi ^ 2) + √(16 * Real.pi ^ 2 + 1024 * Real.pi + 837)) * ↑b ^ (-(γ * ↑i / 2))`

**Other theorems**
- `root_loss`: for B ≥ 1, x ≥ 0, C ≥ 0 and |z|² ≤ C·B^{−3x}: |z| ≤ √C·B^{−x/2}.
- `Lumen.Replacement.combine`: if |p − a| ≤ A·B^{−x/2}, |p − z| ≤ D·B^{−x} and |z|² ≤ C·B^{−3x}, then |a| ≤ (A + D + √C)·B^{−x/2}.

**Cited declarations**
- `Lumen.ProductTest.test W Z G f` = Σ_W G_j·f(Z_j)/#W.
- `differenceTest b m φ` = residual (b^{m−1}) b φ (natural subtraction).
- `UnitTest` and `Flat` are restricted to InSquare.

**Notes:** no differences. The Lean constant equals the notes' 96 + 40π + 72π² + √(16π² + 1024π + 837).

## Pull request 320 (`Lumen.Redraw`)

Per-file results (exit / warnings / s / sha256-16):
- CRMean 0/0/2.3/5c51aa579ced967d; CRAtom 0/0/2.1/4afa444764bc8f29; CRSigns 0/0/2.2/cb86caa7052dd5d2; CRRecord 0/0/2.4/20566bd291d969f7; Check320 (ours) 0/0/2.1/91b69a191104a271

- **Count:** 7 theorems and 5 definitions.
- **Axioms:** all 7 use exactly the three standard axioms.

**In full**
- `def Lumen.Redraw.delta : {X Y : Type} → ℕ → ℕ → ℝ → ℝ → ℝ → (ℤ × ℤ → X) → (Lumen.Parent.Idx → Y) → (X → Y → ℝ) → ℂ := fun {X Y} b m R N ξ p q K => Lumen.Sampled.empirical N ξ fun t => have x := p (Lumen.Shift.digits R t); have z := Lumen.PolyTest.torus (Lumen.PolyTest.curve R t); have u := Lumen.DigitCenter.address (b ^ (m - 1)) z; ↑(K x (q (Lumen.DigitCenter.address (b ^ m) z))) - (∑ a ∈ Lumen.PolyTest.nodes b, ↑(K x (q (Lumen.Parent.combine b u a)))) / ↑b ^ 2`
- `def Lumen.Redraw.clean : {n l : ℕ} → {D : Type} → Finset D → (Fin n → D) → (Fin l → D) → ℝ := fun {n l} {D} F x y => if Lumen.Bins.ok F x ∧ Lumen.Bins.ok F y ∧ Lumen.Bins.apart x y then 1 else 0`
- `def Lumen.Redraw.cost : ℕ → ℕ → ℝ → ℝ := fun b i γ => (64 + 36 * Real.pi ^ 2 + (32 + 40 * Real.pi + 36 * Real.pi ^ 2) + √(16 * Real.pi ^ 2 + 1024 * Real.pi + 837)) * ↑b ^ (-(γ * ↑i / 2))`
- `redraw`: `∀ {b i d n l : ℕ} {N c γ : ℝ} {D : Type} [Fintype D] [DecidableEq D]`, the record hypotheses through `↑b ^ ((1 - c + 6 * γ) * ↑d) ≤ N`, then `∀ (ξ : ℝ) (F : Finset D) (p : ℤ × ℤ → Fin n → D) (q : Lumen.Parent.Idx → Fin l → D), ‖Lumen.Redraw.delta b (Lumen.Saving.splitIndex c i) (Lumen.Saving.level b i c) N ξ p q (Lumen.Redraw.clean F)‖ ≤ 2 ^ (n + l) * Lumen.Redraw.cost b i γ`
- `Lumen.Redraw.paired`: the same, with `p : ℤ × ℤ → Fin (2 * (i - Lumen.Saving.splitIndex c i)) → D`, `q : Lumen.Parent.Idx → Fin (2 * Lumen.Saving.splitIndex c i) → D`, and bound `≤ 4 ^ i * Lumen.Redraw.cost b i γ`

**Other declarations**
- `functional`: `delta` as an ℝ-linear map in the kernel K.
- `decode b m q f z` = f(q(address (b^m) z)).
- `decode_test`: for |f| ≤ 1, decode is a UnitTest and Flat (b^m).
- `corner`: for 0 < b and 0 < m, child (b^{m−1}) b (decode) u a = f(q(combine b u a)).
- `atom`: delta on g(x)·f(y) = E[g(p(digits))·differenceTest b m (decode) (torus(curve R t))].
- `separate`: Sep (clean F/2^{n+l}).
- `Lumen.Redraw.transfer`: if a linear T is bounded by ε on all unit products g(x)f(y), then |T(clean F)| ≤ 2^{n+l}·ε.

**Cited declarations**
- `Lumen.Bins.Sep` is inductive, with constructors `atom` (a unit product) and `half` ((P + Q)/2).
- `Lumen.Bins.Sep.transfer` is at exponent E.
- `Lumen.Bins.allowed` gives Sep of [ok x]·[ok y]; `Lumen.Bins.signs` gives Sep of [apart]/2^{n+m}.
- `address P z` = (⌊P·z₁⌋.toNat, ⌊P·z₂⌋.toNat).
- `combine L u j` = (j₁ + L·u₁, j₂ + L·u₂).

**Notes:** no differences. The 2^{n+ℓ}·C₀·b^{−γi/2} and 4^i of the notes match.

## Pull request 322 (`Lumen.CleanStep`)

Per-file results (exit / warnings / s / sha256-16):
- CSClean 0/0/2.3/b6249abd1e736903; CSSlice 0/0/2.5/ab19cdce077e870c; CSCount 0/0/2.3/0f0a0820bc4f2e4b; CSAddress 0/0/2.3/cf2b64570a1627e6
- CSChild 0/0/2.7/26a00d9ac50deb46; CSMean 0/0/2.4/b1b51355d57ca797; CSRecord 0/0/2.3/b2ca36671f7ffb42; Check322 (ours) 0/0/2.1/4df076f9c466b413

- **Count:** 23 theorems and 12 definitions.
- **Axioms:** 20 use exactly the three standard axioms. The exceptions are all subsets: `lower_digit` [propext], `upper_digit` [propext] and `lo` [propext, Quot.sound].

**In full**
- `def Lumen.CleanStep.passAt : (b : ℕ) → ℕ → [NeZero b] → Finset ℕ → ℝ → ℝ := fun b i [NeZero b] Z t => have S := Lumen.CleanStep.letters b i (Lumen.CleanStep.full b i t); if S ⊆ Z ∧ S.card = 2 * i then 1 else 0`
- `def Lumen.CleanStep.prob : (b : ℕ) → ℕ → [NeZero b] → Finset ℕ → ℝ → ℝ → ℝ := fun b i [NeZero b] Z N ξ => (∑ j ∈ Lumen.NearVertex.window ξ N (1 / 2) (1 / 4), Lumen.CleanStep.passAt b i Z (Lumen.NearVertex.sample ξ N j)) / ↑(Lumen.NearVertex.window ξ N (1 / 2) (1 / 4)).card`
- `def Lumen.CleanStep.choices : ℕ → ℕ → ℕ := fun z n => (z - n) * (z - n - 1)`
- `def Lumen.CleanStep.factor : ℕ → ℕ → ℕ → ℝ := fun b z n => ↑(Lumen.CleanStep.choices z (2 * n)) / ↑b ^ 2`
- `def Lumen.CleanStep.full : ℕ → ℕ → ℝ → Lumen.Parent.Idx := fun b i t => Lumen.DigitCenter.address (b ^ i) (t ^ 2, t ^ 3)`
- `step`: `∀ {b i d : ℕ} {N γ c : ℝ} {Z : Finset ℕ} [inst : NeZero b], 2 ≤ b → 0 < c → 0 < γ → 100 * γ < min c (1 - 4 * c) → ⌈100 / γ⌉₊ ≤ i → i ≤ d → d ≤ b / 10 → ↑b ^ ((1 - c + 6 * γ) * ↑d) ≤ N → ∀ (ξ : ℝ), Z ⊆ Finset.range b → |Lumen.CleanStep.prob b i Z N ξ - Lumen.CleanStep.factor b Z.card (i - 1) * Lumen.CleanStep.prob b (i - 1) Z N ξ| ≤ 4 ^ i * Lumen.Redraw.cost b i γ`. It takes an instance argument `[NeZero b]` next to 2 ≤ b.

**Other definitions**
- `mark Z n S` = 1 if S ⊆ Z and #S = n, else 0.
- `forbidden b Z` = {a : Fin b | a ∉ Z}.
- `used x` = the set of values of x.
- `readPair b n u` = Lumen.Bins.digits b n u₁ u₂.
- `letters` = used ∘ readPair.
- `slot b u j` = (u₁ if j is even, else u₂)/b^{⌊j/2⌋} mod b.
- `headPair k` = (k₁.toNat, k₂.toNat).
- `Lumen.Bins.digits` (cited) is the same slot formula as Fin b.

**Other theorems**
- `used_le`: #used ≤ n. `used_full`: #used = n iff x is injective.
- `used_ok`: ok(forbidden) iff #used = n and used ⊆ Z. `used_apart`: apart iff the used sets are disjoint.
- `joint`: clean = mark Z (n + l) (used x ∪ used y).
- `occurs`: a ∈ letters iff some slot j < 2n equals a.
- `lower_digit`, `upper_digit`, `lo`, `high`: digit extraction from v + b^m·u.
- `join`: letters (r + m) (combine (b^m) u v) = letters r u ∪ letters m v, for v ∈ nodes(b^m).
- `add_one`: Σ_{a<b} mark (n + 1)(insert a S) = (#Z − n)·mark n S, for Z ⊆ range b and #S ≤ n (natural subtraction).
- `add_pair`: the sum over nodes b of mark (n + 2) = choices #Z n · mark n S.
- `position`: for x ≥ 0, ⌊b^{r+m}x⌋ = ⌊b^m·fract(b^r x)⌋ + b^m⌊b^r x⌋ (toNat).
- `sliced`: full b (r + m) t = combine (b^m) (headPair(digits (b^r) t)) (address (b^m)(torus(curve (b^r) t))), for t ≥ 0.
- `last_letters`, `extend`, `observed`, `refreshed`: the child-sum identities.
- `pass_cast`: passAt cast to ℂ equals mark.
- `equal_gap`: delta b (m + 1) (b^r) … = prob(r + m + 1) − factor(#Z, r + m)·prob(r + m).
- `at_split`: the same with m ≥ 1 and r = i − m, giving prob i − factor(#Z, i − 1)·prob(i − 1).

**Notes:** no differences.
- The notes' L·max(0, L − 1)/b² with L = max(0, z − 2(i − 1)) is exactly `factor b z (i−1)`, with ℕ subtraction.
- On the window t ∈ [1/2, 3/4), `full` reads the first i fractional digits, as the notes say.

## Files and end state

- **Where the files are:** Check314–Check322.lean, local-sha.txt and remote-sha.txt are in `contrib-checks/compile-2027-01-01/eventeo/`. The 30 logs are in `logs/`.
- **End state:** the hold file was set at 06:01:17 and removed at 06:08:18 UTC; the off script powered eventeo off at 06:08:18.
- **Never done:** lake update, cache get, a Mathlib build, git changes, Lean on ivory, use of /tmp or /dev/shm, pkill or pgrep.
- **Rule slips:** none.
