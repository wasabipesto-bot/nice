# Compile 2026-12-31b: pull requests 302, 304, 306, 308

*Recorded by the research coordinator at 2026-12-31 11:59 UTC from the text the compile agent returned (the harness declined the agent's own write of this file); nothing in it is changed. Checked against the files beside it before recording: 27 logs, each ending in `rc 0`, none with a warning, an error or `sorry`; the 22 source hashes of `eventeo/local-sha.txt` equal those of `eventeo/remote-sha.txt` and of the working copy; the four check logs hold 92 axiom lines (25, 23, 22, 22), every one with the three standard axioms except `Lumen.DigitCenter.nested` ([propext] only), as the report says; the sha256 of `eventeo/Example308.lean` begins 55e8c33698ed4a69. The returned text is 298 lines in this layout; the limit of 250 lines was set for the agent's own file.*

Run on eventeo in `~/research/compile1228d/sep264/`, 2026-12-31 11:53–11:56 UTC (times from `date -u`).
Lean 4.36.0 (611c117b), Mathlib fc4f59e5. One file per call under `flock -w 240 ~/research/pr-lean.lock`, with `-DwarningAsError=true`, in the foreground, with a compile timeout of 300 s.
The assignment names repository `82e1d2b4`. The working copy is at `dce884fd`, and `git diff --stat 82e1d2b4 HEAD -- contrib/lumen/` is empty.

## Setup

- **Folder counts:** the common folder had 126 module oleans before and after. `sep264/` had 123 before and 145 after (169 oleans with the check files and the example). `build/Growth.olean` is d6c52a76… before and after, and `find build -newer <hold file>` lists 0 files.
- **Earlier sources unchanged:** the 126 common sources and the 123 `sep264/` sources match the earlier lists.
- **Imported built modules:** the 82 imported sources (KL…PS, including `PSGrid`) match the working copy. No import had to be built first.
- **Mathlib:** no file imports Mathlib directly.
- **Name collisions:** none of the 22 module names, the 4 check names or the example name occurs in `src/`, `build/`, `mine/`, `sep254/`, `sep264/` or `pinned248/`, or elsewhere in the working copy.
- **Order:** the import lines require the assignment's order.
- **Rule-5 scan** over the 22 files: no hits. There is no `decide`, `set_option`, `grind`, attribute or instance.
- **Contributed scripts:** the four `reproduce.sh` were read, not run. Each has a `GET_CACHE` branch that runs `lake exe cache get`; it was not used. The `git archive` steps of 302, 304 and 306 are not needed, because the folders are merged. The `check.py` files import only `cmath`, `fractions`, `itertools`, `math`, `random` and `collections`.
- **Copy:** the 22 sources were copied unmodified. `eventeo/local-sha.txt` = `eventeo/remote-sha.txt` (cmp).
- **Example308.lean:** the lines between the closing ```lean fence and the next fence at the end of the 308 NOTES (18 lines), unchanged. It is a file of ours, not one of the pull request's modules. sha256 55e8c33698ed4a69…; it was compiled last: exit 0, 0 warnings, 2.1 s.

## Per-file results

Each entry gives exit code, warnings, seconds and the first 16 hex digits of the sha256. The full hashes are in `eventeo/local-sha.txt`.

**302**
- SSPairs 0/0/14.7
- SSLine 0/0/2.1
- SSTensor 0/0/10.7
- SSFormula 0/0/2.2
- SSBounds 0/0/2.3

**304**
- PCGrid 0/0/2.3
- PCBessel 0/0/2.7
- PCDecompose 0/0/2.2
- PCPhase 0/0/2.4
- PCSum 0/0/2.7
- PCScale 0/0/2.5

**306**
- DCAddress 0/0/2.6
- DCResidual 0/0/2.1
- DCNodes 0/0/2.1
- DCVariance 0/0/2.4
- DCMesh 0/0/2.6
- DCRecord 0/0/2.3

**308**
- TSPhase 0/0/2.2
- TSSquare 0/0/2.3
- TSMean 0/0/2.3
- TSUnit 0/0/2.3
- TSFrozen 0/0/2.3

**Check files and example**
- Check302 0/0/2.1 3d10680bd82d623c
- Check304 0/0/2.2 01d17801fd7a304b
- Check306 0/0/2.2 d3046e4d48b6ce78
- Check308 0/0/2.1 2e18f4defb347875
- Example308 0/0/2.1 55e8c33698ed4a69

**Notes and scripts (NOTES, reproduce, check.py)**
- 302: ce9e798d…b788, 299885fe…23ce, 45a11fd2…f2b3
- 304: c37eed3f…cf96, 54616808…2819, ae203d30…df9f1a
- 306: 34f86895…c2f5, f3e7f31f…2206, 6b528833…f9ca3
- 308: f797edc2…8444, 62050900…9e0be7, bff3641c…3816

## How the statements are printed

The starred declarations below are printed as Lean prints them, with `Lumen.` and common prefixes dropped. These are the prefixes:
- `ShellEnergy`: `box`, `height`.
- `PolyTest`: `nodes`, `point`, `character`, `poly`, `quadrature`, `torusMean`, `observed`, `target`, `Bounded`.
- `ProductTest`: `smooth`, `tensor`, `Small`, `Flat`, `InSquare`, `test`.
- `Smoothing`: `meshSize`, `weight`.
- `Saving`: `cutoff`, `cells`, `level`, `width`, `splitIndex`.
- `KL`: `wave`.
- `Fejer`: `block`, `kernel`.
- `coeff` is `Spectrum.coeff`, not `Taylor.coeff` and not `KL.coeff`.

The other listed declarations are given in ordinary mathematics only; their full printouts are in the logs named in each section.

**H₂** stands for the hypotheses of `Saving.equation_two`: 2 ≤ b, 0 < c, 0 < γ, 100γ < min(c, 1−4c), ⌈100/γ⌉ ≤ i ≤ d ≤ ⌊b/10⌋, and b^((1−c+6γ)d) ≤ N.

## 302 smoother-spectrum (namespace Lumen.Spectrum; 25 theorems; axioms: the standard three)

```
*tent D n := ↑(D - n.natAbs) / ↑D        (ℕ subtraction)      *multiplier D k := tent D k.1 * tent D k.2
*sampled q f k := (∑ j ∈ nodes q, f (point q j) * conj (character k (point q j))) / ↑q^2
*coeff q D f k := ↑(multiplier D k) * sampled q f k
*tensor_expand (q D z j) : ↑(tensor q D z j) = (∑ k ∈ box (D+1), ↑(multiplier D k) * (character k z * conj (character k (point q j)))) / ↑q^2
*as_poly (q D f) : smooth q D f = poly D (coeff q D f)
*contracts (q D f k) : ‖coeff q D f k‖ ≤ ‖sampled q f k‖
*vanishes : D ≤ k.1.natAbs ∨ D ≤ k.2.natAbs → ∀ q f, coeff q D f k = 0
*mean : 0 < D → ∀ q f, torusMean (smooth q D f) = quadrature q f
*recovery (q D f) : 2*D < r → k ∈ box (D+1) → sampled r (smooth q D f) k = coeff q D f k
*column : 0 < D → ∀ q, 2*D < r → ∀ j, (∑ u ∈ nodes r, tensor q D (point r u) j) / ↑r^2 = 1/↑q^2
*energy : 0 < D → D ≤ q → ∀ f, ∑ k ∈ box (D+1), ‖coeff q D f k‖^2 ≤ (∑ j ∈ nodes q, ‖f (point q j)‖^2) / ↑q^2
*energy_four : 0 < D → D ≤ q → Small f → ∑ k ∈ box (D+1), ‖coeff q D f k‖^2 ≤ 4
```

In ordinary mathematics:
- `line D` is the set of integers in [−D, D].
- `delta p` = p₁ − p₂.
- `tent D n` = (D − |n|)₊/D. It is 0 for |n| ≥ D, and its value at D = 0 is 0/0 = 0 in Lean.
- `multiplier` is the product of the two tents.
- `sampled q f k` = q⁻²·Σ_{j<q, coordinatewise} f(j/q)·e(−k·j/q).
- `coeff` = multiplier·sampled.
- **multiplicity:** #{(a, a′) ∈ [0, D)² : a − a′ = n} = D − |n| (natural subtraction).
- **block_line:** |B_D(x)|² = Σ_{|n|≤D} (D − |n|)·e(nx).
- **kernel_line:** kernel = Σ_{|n|≤D} tent(n)·e(nx).
- **tensor_expand:** the product weight at z and node j equals q⁻²·Σ_{|k|∞≤D} multiplier(k)·e(k·z)·e(−k·j/q).
- **as_poly:** for all q, D, f and every real z, F(z) = Σ_{|k|∞≤D} coeff(k)·e(k·z).
- **contracts:** |coeff(k)| ≤ |sampled(k)|.
- **vanishes:** coeff(k) = 0 when |k₁| ≥ D or |k₂| ≥ D.
- **dc:** coeff(0) = the node mean of f, for D > 0.
- **mean:** torusMean F = the node mean of f, for D > 0.
- **recovery:** for r > 2D and |k|∞ ≤ D, the sampled coefficient of F on the r-grid equals coeff(k).
- **column:** for a fixed input node j, the mean over the r² output nodes of its weight is exactly 1/q².
- **averaged_square:** |F(z)|² ≤ Σ_j tensor(z, j)·|f_j|², for 0 < D ≤ q.
- **energy:** for 0 < D ≤ q, Σ_{|k|∞≤D} |coeff|² ≤ q⁻²·Σ_j |f(j/q)|².
- **energy_four:** with |f| ≤ 2 everywhere, the sum is at most 4.

Other declarations:
- `box_eq`, `delta_mem`.
- `tent_bounds` (0 ≤ tent ≤ 1), `tent_dc` (tent 0 = 1 for D > 0), `tent_end`.
- `block_pairs`, `complex_weight`, `split_phase`.
- `multiplier_bounds`, `multiplier_dc`, `multiplier_edge`.

Only in the log (`logs/Check302.log`): `line`, `delta`, `multiplicity`, `block_line`, `kernel_line`, `dc`, `averaged_square`.

Against the notes: no difference. The notes state q, D positive; `as_poly`, `contracts` and `vanishes` need neither, and the notes say "no relation between q and D is needed".

## 304 parent-cancellation (namespace Lumen.Parent; 23 theorems; axioms: the standard three)

```
*combine L u j := (j.1 + L*u.1, j.2 + L*u.2)          (Idx := ℕ × ℕ)
*Centered P L f := ∀ u ∈ nodes P, ∑ j ∈ nodes L, f (point (P*L) (combine L u j)) = 0
*hat P g k := (∑ u ∈ nodes P, g u * conj (character k (point P u))) / ↑P^2
*input q f := (∑ v ∈ nodes q, ‖f (point q v)‖^2) / ↑q^2      *low q D T f := ∑ k ∈ box (T+1), ‖coeff q D f k‖^2
*radius b m := ⌊↑b ^ (↑m/3)⌋₊
*bessel : 2*T < P → ∀ g, ∑ k ∈ box (T+1), ‖hat P g k‖^2 ≤ (∑ u ∈ nodes P, ‖g u‖^2) / ↑P^2
*decompose : 0 < P → 0 < L → Centered P L f → ∀ k, Spectrum.sampled (P*L) f k = (∑ j ∈ nodes L, hat P (slice P L f j) k * diff P L k j) / ↑L^2
*low_energy : 0 < P → 0 < L → 0 < D → D ≤ P*L → Centered P L f → ∀ T, low (P*L) D T f ≤ (4*π*↑T/↑P)^2 * input (P*L) f
*individual : 0 < P → 0 < L → 0 < D → D ≤ P*L → Centered P L f → Small f → ∀ k, ‖coeff (P*L) D f k‖ ≤ 8*π*↑(height k)/↑P
*mem_radius (b m k) : k ∈ box (radius b m + 1) ↔ ↑(height k) ≤ ↑b ^ (↑m/3)
*digit_weighted : 2 ≤ b → 0 < m → 0 < D → Centered (b^(m-1)) ((2*D+1)*b) f → Small f → ∀ w, (∀ k ∈ box (D+1), w k ≤ 1) →
   ∑ k ∈ box (D+1) with ↑(height k) ≤ ↑b^(↑m/3), ‖coeff (meshSize b m D) D f k‖^2 * w k ≤ 64*π^2 * ↑b^(2 - 4*↑m/3)
```

In ordinary mathematics:
- **combine:** v = L·u + j.
- **Centered:** in each parent u ∈ [0, P)², the f-values at the L² sample points (Lu + j)/(PL) sum to zero.
- **hat:** the sampled coefficient on the P-grid.
- **slice:** slice_j(u) = f((Lu + j)/(PL)).
- **`Lumen.Parent.diff`:** diff(k, j) = conj(e(k·j/(PL)) − 1).
- **input:** the mean of |f|² over the q² nodes.
- **low:** Σ_{|k|∞≤T} |coeff|².
- **radius** = ⌊b^(m/3)⌋.
- **group:** the sum over the PL-grid splits as a sum over parents u ∈ [0, P)² and offsets j ∈ [0, L)².
- **bessel:** for 2T < P and any g, Σ_{|k|∞≤T} |ĝ(k)|² ≤ P⁻²·Σ_u |g(u)|².
- **decompose:** under `Centered`, sampled_{PL}(k) = L⁻²·Σ_j hat_P(slice_j)(k)·diff(k, j).
- **diff_bound:** |diff| ≤ 4πT/P for |k|∞ ≤ T.
- **separated:** for 2T < P, low ≤ (4πT/P)²·input.
- **full:** low ≤ input, for every T, when 0 < D ≤ q.
- **low_energy:** for every natural T, low ≤ (4πT/P)²·input. There is no separation hypothesis.
- **individual:** |coeff(k)| ≤ 8π|k|∞/P for every k.
- **restricted:** for weights w ≤ 1 on S, Σ_{S∩box} |coeff|²·w ≤ low.
- **mem_radius:** |k|∞ ≤ ⌊b^(m/3)⌋ exactly when |k|∞ ≤ b^(m/3).
- **digit_low:** low at radius(b, m) on the mesh (2D+1)b^m is at most 64π²·b^(2−4m/3).
- **digit_weighted:** for weights w ≤ 1, Σ over |k|∞ ≤ D with |k|∞ ≤ b^(m/3) of |coeff|²·w_k ≤ 64π²·b^(2−4m/3).

Other declarations:
- `split_point`, `size`, `pairing`, `square_mean`, `phase_split`, `on_parent`.
- `coord_bound`, `slice_energy`, `mono_box`.
- `low_small` (low ≤ (8πT/P)²), `radius_scale`.

Only in the log (`logs/Check304.log`): `slice`, `diff`, `group`, `diff_bound`, `separated`, `full`, `restricted`, `digit_low`.

Against the notes: no difference.

## 306 digit-centering (namespace Lumen.DigitCenter; 22 theorems)

Axioms: the standard three, except `nested`, which uses [propext] only.

```
*address P z := (⌊↑P*z.1⌋.toNat, ⌊↑P*z.2⌋.toNat)
*UnitTest φ := ∀ z, InSquare z → ‖φ z‖ ≤ 1
*child P b φ u a := φ (point (P*b) (Parent.combine b u a))
*average P b φ u := (∑ a ∈ nodes b, child P b φ u a) / ↑b^2
*residual P b φ z := if InSquare z then φ z - average P b φ (address P z) else 0
*differenceTest b m φ := residual (b^(m-1)) b φ
*parent_sum : 0 < P → 0 < b → 0 < r → Flat (P*b) φ → u ∈ nodes P → ∀ G,
   ∑ j ∈ nodes (b*r), G (residual P b φ (point (P*(b*r)) (Parent.combine (b*r) u j))) = (nodes r).card • ∑ a ∈ nodes b, G (child P b φ u a - average P b φ u)
*centered : 0 < P → 0 < b → 0 < r → Flat (P*b) φ → Parent.Centered P (b*r) (residual P b φ)
*input_one : 0 < P → 0 < b → 0 < r → Flat (P*b) φ → UnitTest φ → Parent.input (P*(b*r)) (residual P b φ) ≤ 1
*spectral : 2 ≤ b → 0 < m → 0 < D → UnitTest φ → Flat (b^m) φ → let q := meshSize b m D; let f := differenceTest b m φ; let c := coeff q D f;
   c (0,0) = 0 ∧ ∑ k ∈ box (D+1), ‖c k‖^2 ≤ 1 ∧ Parent.low q D (Parent.radius b m) f ≤ 16*π^2 * ↑b^(2 - 4*↑m/3)
*prepared_test : H₂ → ∀ ξ, UnitTest φ → Flat (b^splitIndex c i) φ → [m := splitIndex c i, D := cutoff b i c γ, f := differenceTest b m φ,
   q := meshSize b m D, a := coeff q D f, F := poly D a, W := window ξ N (1/2) (1/4), Z := Strips.points (level b i c) N ξ]
   F = smooth q D f ∧ Small F ∧ (∀ z w, ‖F z - F w‖ ≤ 8*π*↑D*(|z.1-w.1|+|z.2-w.2|)) ∧ a (0,0) = 0 ∧ ∑ k ∈ box (D+1), ‖a k‖^2 ≤ 1 ∧
   ∑ k ∈ box (Parent.radius b m + 1), ‖a k‖^2 ≤ 16*π^2 * ↑b^(-10*γ*↑i) ∧ ∀ G, (∀ j ∈ W, ‖G j‖ ≤ 1) → ‖test W Z G F - test W Z G f‖ ≤ (64 + 36*π^2) * ↑b^(-(γ*↑i/2))
```

For reference, `Flat B f` (C4.85) is: for z, w in the unit square with ⌊Bz₁⌋ = ⌊Bw₁⌋ and ⌊Bz₂⌋ = ⌊Bw₂⌋, f z = f w.

In ordinary mathematics:
- **address:** the coordinatewise ⌊Pz⌋, cast to the naturals; only values outside the square are affected by the cast.
- **UnitTest:** |φ| ≤ 1 on [0, 1)².
- **child(u, a):** φ((bu + a)/(Pb)).
- **average(u):** b⁻²·Σ_a child(u, a), the equal-weight mean over the children's lower corners.
- **residual:** φ(z) − average(⌊Pz⌋) on [0, 1)², and 0 outside.
- **differenceTest:** the residual with P = b^(m−1).
- **`Lumen.DigitCenter.small`:** |residual| ≤ 2 everywhere.
- **`Lumen.DigitCenter.flat`:** `Flat (P·b)` passes to the residual.
- **sample:** on the mesh P·b·r, the node r(bu + a) + j of parent u carries child(u, a) − average(u).
- **parent_sum:** within each parent, every child value occurs exactly r² times.
- **centered:** the residual is `Centered P (b·r)`.
- **variance:** Σ_a |v_a − M|² + b²|M|² = Σ_a |v_a|², for complex values.
- **input_one:** the mean square of the residual over the mesh is at most 1.
- **prepare:** for f = differenceTest: `Small`, `Flat(b^m)`, `Centered (b^(m−1)) ((2D+1)b)`, and input ≤ 1 on the mesh (2D+1)b^m.
- **spectral:** c(0) = 0, Σ_{|k|∞≤D} |c|² ≤ 1, and low at radius ≤ 16π²·b^(2−4m/3).
- **split_gap:** under 100γ < min(c, 1−4c) and ⌈100/γ⌉ ≤ i, m ≥ 1 and 2 − 4m/3 ≤ −10γi.
- **prepared_test:** under H₂, `UnitTest φ` and `Flat(b^m) φ`, seven conclusions hold:
  - F = the smoothed f;
  - |F| ≤ 2;
  - the 8πD Lipschitz bound;
  - a(0) = 0;
  - Σ|a|² ≤ 1;
  - the low sum ≤ 16π²·b^(−10γi);
  - |test(F) − test(f)| ≤ (64 + 36π²)·b^(−γi/2) for every |G_j| ≤ 1.

Other declarations:
- `address_mem`, `coarsen`, `combine_mem`, `floor_at`, `address_at`.
- `child_bound`, `Lumen.DigitCenter.mean_bound`, `repeat_value`, `nested`, `child_sum`, `variance_bound`.

Only in the log (`logs/Check306.log`): `Lumen.DigitCenter.small`, `Lumen.DigitCenter.flat`, `sample`, `variance`, `prepare`, `split_gap`.

Against the notes: no difference.

## 308 translation-square (namespace Lumen.Translate; 22 theorems; axioms: the standard three)

```
*move β t h := (↑h*β*(2*t), ↑h*β*(3*t^2))
*meanShift H β F t z := (∑ h ∈ range H, F (z + move β t h)) / ↑H
*pulse H β t k := Fejer.block H (β * slope k t) / ↑H        (slope k t := ↑k.1*(2*t) + ↑k.2*(3*t^2))
*squareCoeff D a k := ∑ p ∈ pairs D with gap p = k, a p.1 * conj (a p.2)     (pairs D := box (D+1) ×ˢ box (D+1); gap p := p.1 - p.2)
*diagonal D H β t a := ∑ k ∈ box (D+1), ‖a k‖^2 * ‖pulse H β t k‖^2
*powerTest H β F t z := ↑(‖meanShift H β F t z‖^2)
*expansion (D H β t a) : meanShift H β (poly D a) t = poly D (shifted H β t a)      (shifted H β t a k := a k * pulse H β t k)
*power_poly (D H β t a) : powerTest H β (poly D a) t = poly (2*D) (squareCoeff D (shifted H β t a))
*torus_mean (D H β t a) : torusMean (powerTest H β (poly D a) t) = ↑(diagonal D H β t a)
*grid_mean : 2*D < q → ∀ H β t a, quadrature q (powerTest H β (poly D a) t) = ↑(diagonal D H β t a)
*unit_family : 0 < H → Small (poly D a) → ∀ β M τ, Bounded M (2*D) fun i => unitCoeff D H β (τ i) a
*frozen : H₂ → 0 < H → Small (poly (cutoff b i c γ) a) → ∀ β ξ τ, let D := cutoff b i c γ; let M := cells b i c γ; let w := width M;
   ‖(observed (level b i c) N ξ w fun j => powerTest H β (poly D a) (τ j)) - target M N ξ w fun j => ↑(diagonal D H β (τ j) a)‖ ≤ 4 * ↑b^(-5*γ*↑i)
```

The C4.81 definitions used here (Lean text in `logs/Check292.log` of the 30e compile):
- `Bounded M L A := ∀ i ∈ range M, ∀ z, ‖poly L (A i) z‖ ≤ 1`;
- `observed R N ξ w F` = (the sum over the sample of F(cell w t)(torus(curve R t))) / #sample;
- `target M N ξ w u := ∑ i ∈ range M, ↑(weight ξ N w i) * u i`.

In ordinary mathematics:
- **move:** hβ(2t, 3t²).
- **meanShift:** A(t, z) = H⁻¹·Σ_{h<H} F(z + hβ(2t, 3t²)).
- **slope** = k₁·2t + k₂·3t².
- **pulse:** p_k = H⁻¹·Σ_{h<H} e(hβ·slope).
- **shifted** = a_k·p_k.
- **squareCoeff(ℓ):** Σ over ordered pairs (u, v) in the box with u − v = ℓ of a_u·conj(a_v).
- **diagonal** = Σ_k |a_k|²·|p_k|².
- **powerTest** = |A|².
- **unitCoeff** = squareCoeff/4.
- **expansion:** A(t, ·) is the polynomial with coefficients a_k·p_k(t), for every H.
- **square_poly:** |Σ a_k e(k·z)|² = Σ_{|ℓ|∞≤2D} squareCoeff(ℓ)·e(ℓ·z).
- **power_poly:** |A(t, ·)|² is that polynomial of degree 2D.
- **torus_mean:** the C4.81 mean of |A(t, ·)|² equals the diagonal.
- **grid_mean:** the mean on every q-grid with q > 2D equals the diagonal.
- **unit_family:** for H > 0 and |F| ≤ 2, the family |A(τ_i, ·)|²/4 is `Bounded` with degree 2D.
- **diagonal_bound:** diagonal ≤ Σ|a|², for H > 0.
- **frozen:** under H₂, H ≥ 1, |F| ≤ 2 with D = cutoff, any real β and ξ, and any reals τ_s (not required to lie in their cells): |E_j |A(τ_{J(j)}, Z_j)|² − Σ_{s<M} P_s·diagonal(τ_s)| ≤ 4·b^(−5γi).

Other declarations:
- `phase`, `Lumen.Translate.mean_bound`, `pulse_bound` (|p_k| ≤ 1 for H > 0), `Lumen.Translate.small`.
- `gap_mem`, `Lumen.Translate.cross`, `pair_sum`, `square_zero`, `power_dc`.
- `unit_poly`, `unit_mean`, `power_norm`, `observed_quarter`, `target_quarter`.

Only in the log (`logs/Check308.log`): `slope`, `shifted`, `unitCoeff`, `square_poly`, `diagonal_bound`.

Against the notes: no difference. The notes take H ≥ 1. The identities (`expansion`, `power_poly`, `torus_mean`, `grid_mean`) need no condition on H; only the bounds need H > 0.

**The example** (`eventeo/Example308.lean`, not a module of the pull request) compiles. Under H₂, H > 0, `UnitTest φ` and `Flat(b^m) φ`, it applies `frozen` to the polynomial of `DigitCenter.prepared_test`, using that result's second conjunct (`Small F`).

## Files

`logs/` holds 27 logs. `eventeo/` holds Check302/304/306/308.lean, Example308.lean, local-sha.txt and remote-sha.txt (22 lines each).

eventeo: the hold file was removed, and `off_if_idle.sh` ran at 11:56:37 UTC; it printed "eventeo powering off".
