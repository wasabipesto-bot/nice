# Compile 2026-12-30e: pull requests 290, 292

*Recorded by the research coordinator at 2026-12-30 23:56 UTC from the text the compile agent returned (the harness declined the agent's own write of this file); nothing in it is changed. Checked against the files beside it before recording: 14 logs, each ending in `rc 0`, none with a warning, an error or `sorry`; the 12 source hashes of `eventeo/local-sha.txt` equal those of `eventeo/remote-sha.txt` and of the working copy; the two check logs hold 71 axiom lines (42, 29), every one with the three standard axioms, as the report says.*

eventeo, `~/research/compile1228d/sep264/`, 2026-12-30 23:52–23:54 UTC (times from `date -u`).
Lean 4.36.0 (611c117b), Mathlib fc4f59e5. One file per call under `flock -w 240 ~/research/pr-lean.lock`, with `-DwarningAsError=true`, in the foreground, with a compile timeout of 300 s.
The assignment names `ed6574e5`. The working copy is at `b34392ff`, and `git diff --stat ed6574e5 HEAD -- contrib/lumen/` is empty.

## Setup

- **Folder counts:** the common folder holds 126 module oleans before and after; `sep264/` held 88 before and 100 after (115 oleans with the check files). `build/Growth.olean` is d6c52a76… before and after, and `find build -newer <hold file>` lists 0 files.
- **Earlier sources unchanged:** the 126 common sources match the earlier lists. The 88 `sep264/` sources match the lists of 30a to 30d. The 47 imported sources KL*, SD*, FJ*, VS*, NV*, FI*, SE*, DE* (these include `DEBound`) match the working copy. No import had to be built first.
- **Mathlib:** the compiled `Mathlib.Analysis.SpecialFunctions.Pow.Real` exists in the Mathlib copy on our search path. Nothing of Mathlib was built or fetched.
- **Name collisions:** none of the 12 module names or the 2 check names occurs in `src/`, `build/`, `mine/`, `sep254/`, `sep264/` or `pinned248/`, or elsewhere in the working copy.
- **Order:** the import lines require exactly the assignment's order.
- **Rule-5 scan** over the 12 files: no hits. `decide` appears 11 times. There is no `set_option`, `grind`, attribute or instance.
- **Contributed scripts:** the two `reproduce.sh` were read, not run. Each has a `GET_CACHE` branch with `lake exe cache get`, which was not used. The `git archive` step of 292 is not needed, because the folders are merged. The `check.py` files import only `fractions`, `math`, `cmath`, `itertools` and `collections`.
- **Copy:** the 12 sources were copied unmodified. `eventeo/local-sha.txt` equals `eventeo/remote-sha.txt` (cmp).
- **Check files:** in 290, 24 theorems sit in the namespace `Scale`, and the check file names them `Lumen.Saving.Scale.*`.

## Per-file results

All files: exit 0, 0 warnings/errors, no `sorry`.

| 290 | wall | 292 | wall |
|---|---|---|---|
| FSGrid | 14.6 s | PTOrtho | 2.6 s |
| FSRoots | 2.2 s | PTParseval | 2.3 s |
| FSTerms | 2.4 s | PTLocal | 2.2 s |
| FSFinite | 2.3 s | PTWeights | 2.2 s |
| FSBase | 2.4 s | PTGrid | 2.6 s |
| FSRecord | 2.2 s | PTTest | 2.2 s |
| Check290 | 2.2 s | Check292 | 2.1 s |

The 14.6 s of FSGrid includes loading Mathlib.

## Hashes (sha256)

The sources are listed in `eventeo/local-sha.txt` (12 lines). Check files: Check290 10e9fc19…0335, Check292 cd5968a0…7a92.

| folder | NOTES | reproduce | check.py |
|---|---|---|---|
| finite-saving | 51872e78…689c | 0ff388ce…d4e6 | 969f4818…9e35 |
| polynomial-tests | 0f091dd6…8a9e | fdc947e8…d748 | 29eeb21f…c829 |

Below, the listed declarations are printed in full (with `Lumen.` dropped and some line breaks joined) for the thirteen the brief names. The other listed declarations are given in ordinary mathematics only, and their full printouts are in `logs/Check290.log` and `logs/Check292.log` (line numbers given).

## 290 finite-saving (namespace Lumen.Saving; 42 theorems, as in the notes)

Axioms: all 42 theorems use [propext, Classical.choice, Quot.sound].

```
structure Scale (X G R : ℝ) (D M : ℕ) : hx : 1 ≤ X; hg : 16 ≤ G; hr : X^3*G^36 ≤ R; hd : D = ⌈X*G⌉₊; hm : M = ⌈X*G^3/4⌉₊
def level b i c := ↑b ^ (i - splitIndex c i)                 -- natural exponent, natural subtraction; splitIndex c i := ⌊c*↑i⌋₊
def cutoff b i c γ := ⌈↑b ^ (↑(splitIndex c i) + γ*↑i)⌉₊       -- real power
def cells b i c γ := ⌈↑b ^ (↑(splitIndex c i) + 3*γ*↑i) / 4⌉₊   -- real power
finite_saving : Scale X G R D M → ↑(DyadicEnergy.depth M) ≤ G → R ≤ N → ∀ ξ,
  ShellEnergy.mass M R N ξ (width M) (DyadicEnergy.frequencies (2*D)) ≤ 1/G^10
joint : 2 ≤ b → 0 ≤ c → 0 ≤ γ → 36*γ ≤ 1 - 4*c → 4 ≤ γ*↑i → i ≤ d → d ≤ b → ↑b^((1 - c + 6*γ)*↑d) ≤ N → ∀ ξ,
  ShellEnergy.mass (cells b i c γ) (level b i c) N ξ (width (cells b i c γ)) (DyadicEnergy.frequencies (2*cutoff b i c γ)) ≤ ↑b^(-10*γ*↑i)
equation_two : 2 ≤ b → 0 < c → 0 < γ → 100*γ < min c (1 - 4*c) → ⌈100/γ⌉₊ ≤ i → i ≤ d → d ≤ b/10 → ↑b^((1 - c + 6*γ)*↑d) ≤ N → ∀ ξ,
  [the same left side] ≤ ↑b^(-10*γ*↑i)
```

The argument order of `mass` is (number of intervals) (R) (N) (ξ) (width) (set).

In ordinary mathematics (natural b, i, d; real c, γ, N, ξ):
- **width M** = 1/(4M).
- **Scale(X, G, R, D, M):** X ≥ 1, G ≥ 16, X³G³⁶ ≤ R, D = ⌈XG⌉ and M = ⌈XG³/4⌉.
- **splitIndex** = m = ⌊ci⌋, a natural floor (0 for ci < 0).
- **level** = b^(i − m), with natural subtraction.
- **cutoff** = D = ⌈b^(m+γi)⌉, the natural ceiling of a real power.
- **cells** = M = ⌈b^(m+3γi)/4⌉.
- **Scale.short:** 48·D·width(M) ≤ 1 (log line 92).
- **Scale.size:** 8M ≤ R (log line 94).
- **Scale.grid:** R ≤ N gives `Grid M R N (width M)`, that is R, N, w > 0, Mw = 1/4, Nw ≥ 2 and R ≤ N (log line 96).
- **upper_le:** under `Scale` and depth(M) ≤ G, upper(M, 2D, R, width M) ≤ 1/G¹⁰ (log line 58).
- **finite_saving:** for a `Scale` with depth(M) ≤ G and R ≤ N, and any shift ξ, the mass with M intervals over the frequencies 0 < max(|u|, |v|) ≤ 2D is at most G⁻¹⁰.
- **depth_bound:** b ≥ 2, i ≤ b, M ≤ b^i and b³ ≤ G give depth(M) ≤ G (log line 69).
- **large_level:** b ≥ 2, 0 ≤ c ≤ 1 and 36γ ≤ 1 − 4c give (b^m)³·(b^(γi))³⁶ ≤ b^(i−m) (log line 40).
- **sample_size:** b ≥ 2, 0 ≤ c ≤ 1, γ ≥ 0, γi ≥ 4, i ≤ d and b^((1−c+6γ)d) ≤ N give b^(i−m) ≤ N (log line 47).
- **cells_le:** b ≥ 2, c ≥ 0, γ ≥ 0 and 36γ ≤ 1 − 4c give M ≤ b^i (log line 50).
- **record_scale:** under the same conditions and γi ≥ 4, `Scale` holds with X = b^m, G = b^(γi), R = b^(i−m), D = cutoff and M = cells (log line 99).
- **record_depth:** depth(cells) ≤ b^(γi) for i ≤ b (log line 108).
- **joint:** for b ≥ 2, c, γ ≥ 0, 36γ ≤ 1 − 4c, γi ≥ 4, i ≤ d ≤ b, N ≥ b^((1−c+6γ)d) and any real ξ: Σ_{i'<M} P_{i'} Σ_{0<max(|u|,|v|)≤2D} |S_{i'}(u,v)|² ≤ b^(−10γi). Here P is a sample share in I = [1/2, 3/4), S is the mean over a piece's own samples, the phase is R(ut² + vt³) with R = b^(i−m), and the w-pieces come from the M intervals.
- **equation_two:** the same bound for b ≥ 2, c, γ > 0, 100γ < min(c, 1 − 4c), ⌈100/γ⌉ ≤ i ≤ d ≤ ⌊b/10⌋, N ≥ b^((1−c+6γ)d) and any real ξ.

Other declarations (one line each; full text in the log):
- `Scale.x_pos`, `g_pos`, `one_le_g`, `r_pos`, `freq_pos`.
- `Scale.freq` (D ≤ 2XG), `lower` (XG³ ≤ 4M), `count` (M ≤ XG³), `count_pos`, `width_pos`.
- `Scale.reserve` (10¹² ≤ G¹⁰), `Scale.cutoff` (2D ≤ 4XG; a theorem, distinct from the definition `cutoff`), `twice`, `inverse_width`.
- `Scale.sixth` ((∛(2D))⁵ ≤ (4XG)²), `root_large` (XG¹² ≤ ∛R), `spare`, `depth_cost` (32448 + 194688·depth ≤ 227136G).
- `Scale.first`, `second`, `third`: the three terms of `upper`, each times 3G¹⁰, against R, R² and (∛R)².
- `share`, `split_lower`, `split_upper`, `split_le`, `cutoff_eq`, `cells_eq`, `large_G` (16 ≤ b^(γi) and b³ ≤ b^(γi) when γi ≥ 4).
- `saving_eq` (1/(b^(γi))¹⁰ = b^(−10γi)).

Against the notes: no difference. These hypotheses are not used:
- `joint` needs only 36γ ≤ 1 − 4c, γi ≥ 4 and d ≤ b.
- `equation_two` never uses c > 0 or 100γ < c.

This is room, not a defect.

## 292 polynomial-tests (namespace Lumen.PolyTest; 29 theorems, as in the notes)

Axioms: all 29 theorems use [propext, Classical.choice, Quot.sound].

```
def torusMean f := Filter.atTop.limUnder fun q => quadrature q f
  -- quadrature q f := (∑ j ∈ nodes q, f (point q j)) / ↑q^2; nodes q := range q ×ˢ range q; point q j := (↑j.1/↑q, ↑j.2/↑q)
def observed R N ξ w F := (∑ j ∈ NearVertex.window ξ N (1/2) (1/4),
    F (cell w (NearVertex.sample ξ N j)) (torus (curve R (NearVertex.sample ξ N j)))) / ↑(NearVertex.window ξ N (1/2) (1/4)).card
  -- cell w t := ⌊(t - 1/2)/w⌋₊; torus z := (Int.fract z.1, Int.fract z.2); curve R t := (R*t^2, R*t^3)
def target M N ξ w u := ∑ i ∈ range M, ↑(Intervals.weight ξ N w i) * u i
def Bounded M L A := ∀ i ∈ range M, ∀ z : ℝ × ℝ, ‖poly L (A i) z‖ ≤ 1
  -- poly L a z := ∑ k ∈ ShellEnergy.box (L+1), a k * character k z; character k z := KL.wave (↑k.1*z.1 + ↑k.2*z.2)
discrepancy : ShellEnergy.Grid M R N w → Bounded M L A → ∀ ξ,
  ‖(observed R N ξ w fun i => poly L (A i)) - target M N ξ w fun i => torusMean (poly L (A i))‖^2 ≤ ShellEnergy.mass M R N ξ w (DyadicEnergy.frequencies L)
equation_four : 2 ≤ b → 0 < c → 0 < γ → 100*γ < min c (1 - 4*c) → ⌈100/γ⌉₊ ≤ i → i ≤ d → d ≤ b/10 → ↑b^((1 - c + 6*γ)*↑d) ≤ N →
  Bounded (Saving.cells b i c γ) (2*Saving.cutoff b i c γ) A → ∀ ξ,
  ‖(observed (Saving.level b i c) N ξ (Saving.width (cells b i c γ)) fun j => poly (2*cutoff b i c γ) (A j))
    - target (cells b i c γ) N ξ (width (cells b i c γ)) fun j => torusMean (poly (2*cutoff b i c γ) (A j))‖ ≤ ↑b^(-5*γ*↑i)
```

In ordinary mathematics (e(x) = e^{2πix}):
- **character k z** = e(k·z).
- **nodes q:** the pairs 0 ≤ a, b < q.
- **point q j** = (a/q, b/q).
- **poly L a z** = Σ_{|k|∞ ≤ L} a(k)·e(k·z), a complex polynomial over the closed box (log line 29).
- **quadrature q f:** the mean of f over the q² grid points (lower-left Riemann sum).
- **torusMean f:** Lean's `limUnder` of `quadrature q f` as q → ∞. It returns a value whether or not the limit exists.
- **curve R t** = (Rt², Rt³).
- **localMean:** the mean of f(curve) over the samples of the i-th window J_i, divided by J_i's own count.
- **cell w t** = ⌊(t − 1/2)/w⌋, a natural floor.
- **torus:** the pair of fractional parts.
- **observed:** the mean, over all samples t of I = [1/2, 3/4) (one denominator, the count of I), of F_{cell(t)}(torus(curve(t))).
- **target** = Σ_{i<M} P_i·u_i, where P_i = `weight` is the share of J_i in the samples of I.
- **grouped:** `target` of the local means.
- **Bounded:** |poly L (A_i)| ≤ 1 for every i < M and every real z.
- **ortho:** for q > 2L and k, p in the box, Σ over the grid of character_p·conj(character_k) = q² if p = k and 0 otherwise (log line 120).
- **exact_mean:** for q > 2L, quadrature q (poly L a) = a(0, 0) (log line 140).
- **mean_limit:** quadrature q (poly L a) → a(0, 0) as q → ∞ (log line 143).
- **parseval:** for q > 2L, the grid sum of |poly|² = (Σ_k |a(k)|²)·q² (log line 146).
- **energy_le:** sup_z |poly L a z| ≤ 1 gives Σ_k |a(k)|² ≤ 1 (log line 152).
- **local_square:** on a `Grid` with sup ≤ 1, |localMean_i(poly) − a(0,0)|² ≤ Σ_{0<|k|∞≤L} |S_i(k)|² (log line 99).
- **regroup:** on a `Grid`, for F 1-periodic in each coordinate, observed = grouped (log line 59).
- **grouped_square:** |grouped − target(a_i(0,0))|² ≤ mass over frequencies L, for `Bounded` A (log line 188).
- **mean_poly:** torusMean(poly L a) = a(0, 0) (log line 65).
- **discrepancy:** on a `Grid` with `Bounded` A and any shift, |observed − Σ_i P_i·torusMean(poly_i)|² ≤ mass over the frequencies 0 < max(|u|, |v|) ≤ L.
- **record_grid:** under the hypotheses of `equation_two` without d ≤ b/10, `Grid(cells, level, N, width(cells))` holds (log line 155).
- **equation_four:** under the hypotheses of `equation_two`, and with each of the M = cells polynomials of coordinate degree ≤ 2D bounded by 1 in modulus on ℝ², |observed − Σ_J P_J·torusMean(g_J)| ≤ b^(−5γi). The identification of torusMean with the normalised torus integral is not in Lean; it is on paper, in the notes.

Other declarations (one line each; full text in the log):
- `char_zero`, `periodic`, `block_zero` (the Fejér block vanishes at a/q for 0 < |a| < q), `char_grid`, `coords`, `zero_in`.
- `recover` (Σ_grid poly·conj(character_k) = a(k)·q² for q > 2L).
- `window_pos` (no empty window on a `Grid`), `char_curve` (character_k(curve) = the term of C4.76), `expand`, `no_origin`, `centered`, `complex_cs`.
- `weighted_cs`, `poly_torus`, `cell_eq` (a sample in J_i has cell = i), `collect`.

Uses of 290: `cells`, `level`, `cutoff`, `width`, `record_scale`, `Scale.grid`, `sample_size` (in `record_grid`) and `equation_two` (in `equation_four`). Everything up to `discrepancy` uses C4.76 to C4.79 only.

Against the notes: no difference. `record_grid` does not take d ≤ b/10, and `equation_four` does.

## Files

`logs/` holds 14 logs. `eventeo/` holds Check290.lean, Check292.lean, local-sha.txt and remote-sha.txt (12 lines each).

eventeo: the hold file was removed, and `off_if_idle.sh` ran at 23:54:03 UTC; it printed "eventeo powering off".
