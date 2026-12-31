# Compile 2026-12-31: pull requests 294, 298, 296, 300

*Recorded by the research coordinator at 2026-12-31 06:05 UTC from the text the compile agent returned (the harness declined the agent's own write of this file); nothing in it is changed. Checked against the files beside it before recording: 27 logs, each ending in `rc 0`, none with a warning, an error or `sorry`; the 23 source hashes of `eventeo/local-sha.txt` equal those of `eventeo/remote-sha.txt` and of the working copy; the four check logs hold 81 axiom lines (16, 28, 16, 21), every one with the three standard axioms except `Lumen.Endpoint.factors` (two of them), as the report says.*

The compile ran on eventeo in `~/research/compile1228d/sep264/`, 2026-12-31 05:59–06:02 UTC (times from `date -u`).
Lean 4.36.0 (611c117b), Mathlib fc4f59e5. One file per call under `flock -w 240 ~/research/pr-lean.lock`, with `-DwarningAsError=true`, in the foreground, compile timeout 300 s.
The assignment names `e5f23b0c`. The working copy is at `cc7c6cbf`, and `git diff --stat e5f23b0c HEAD -- contrib/lumen/` is empty.

## Setup

- **Folder counts:** the common folder had 126 module oleans before and after. `sep264/` had 100 before and 123 after (142 oleans with the check files). `build/Growth.olean` is d6c52a76… before and after, and `find build -newer <hold file>` lists 0 files.
- **Earlier sources:** the 126 common sources and the 100 `sep264/` sources match the earlier lists. The 59 imported sources (KL*, SD*, FJ*, VS*, NV*, FI*, SE*, DE*, FS*, PT*, which include `PTTest` and `PTOrtho`) match the working copy. No import had to be built first.
- **Mathlib imports:** no file imports Mathlib directly.
- **Order:** the import lines require the assignment's order.
- **Name collisions:** none of the 23 names or the 4 check names occurs in `src/`, `build/`, `mine/`, `sep254/`, `sep264/` or `pinned248/`, or elsewhere in the working copy.
- **Rule-5 scan** over the 23 files: no hits. There is one `decide` (BSRecord), and no `set_option`, `grind`, attribute or instance.
- **Contributed scripts:** the four `reproduce.sh` were read, not run. Each has a `GET_CACHE` branch with `lake exe cache get`, which was not used. The `git archive` steps of 296 and 300 are not needed, because the folders are merged. The `check.py` files import only `fractions`, `math`, `cmath`, `itertools` and `functools`.
- **Copy:** the 23 sources were copied unmodified, and `eventeo/local-sha.txt` equals `eventeo/remote-sha.txt` (cmp).

## Per-file results

Every file: exit 0, 0 warnings, no `sorry`. Wall time in seconds; the full sha256 of each source is in `eventeo/local-sha.txt`.

| 294 | s | 298 | s | 296 | s | 300 | s |
|---|---|---|---|---|---|---|---|
| BSMode | 14.7 | SMGrid | 2.3 | EPCarry | 2.3 | PSWeights | 2.1 |
| BSCount | 2.4 | SMWeights | 2.3 | EPChange | 3.0 | PSMove | 2.1 |
| BSUnion | 2.7 | SMMove | 2.3 | EPGrid | 2.3 | PSCells | 2.7 |
| BSRecord | 2.5 | SMAway | 2.3 | EPLoss | 2.2 | PSLocal | 2.3 |
| Check294 | 2.1 | SMDominate | 2.4 | EPFactor | 2.3 | PSAverage | 2.3 |
| | | SMTail | 2.4 | EPUniform | 2.6 | PSGrid | 2.4 |
| | | SMScale | 2.1 | Check296 | 2.1 | Check300 | 2.1 |
| | | Check298 | 2.1 | | | | |

**Check files:** Check294 b35d110a…60e3, Check298 ce185746…4b1, Check296 9ef8fdf9…7398, Check300 e7584594…299d.

**Notes and scripts (NOTES, reproduce, check.py):**
- 294: 8eff2224…60c7, 3b738784…28cc, 12ef5a9e…e84c
- 298: b5112286…9546, 797e5314…28bc, 074e5203…9133
- 296: ad280026…1a59, 1f16c9f9…fab2, 8b76bb72…6eb6
- 300: 0b038414…afba3, 016114bc…b598, 21e0615b…42bc

**Conventions below:** declarations marked with a star are printed as Lean prints them, with `Lumen.` dropped and some line breaks joined. Every other listed declaration has its ordinary-mathematics line only; its printout is in the log named in each section. Common notation:
- e(x) = e^{2πix}.
- The sample is the integers j with t = (j+ξ)/N in I = [1/2, 3/4).
- z(t) = ({Rt²}, {Rt³}) with R = level = b^(i−m), m = ⌊ci⌋, D = cutoff = ⌈b^(m+γi)⌉.
- **H₂** stands for the hypotheses of `Saving.equation_two`: 2 ≤ b, 0 < c, 0 < γ, 100γ < min(c, 1−4c), ⌈100/γ⌉ ≤ i ≤ d ≤ ⌊b/10⌋, and b^((1−c+6γ)d) ≤ N.

## 294 boundary-strips (namespace Lumen.Strips; 16 theorems; axioms: all three standard ones)

```
*closeTo B δ x := ∃ a : ℤ, |x - ↑a/↑B| ≤ δ
*boundary s z B δ := {j ∈ s | closeTo B δ (z j).1 ∨ closeTo B δ (z j).2}
*probability R N ξ B δ := let s := NearVertex.window ξ N (1/2) (1/4); ↑(boundary s (points R N ξ) B δ).card / ↑s.card
*strips : modes s z L ε → 0 < B → 16 ≤ Y → ↑B*Y ≤ ↑L → ↑B*δ ≤ 4/Y → 0 ≤ ε → ε ≤ 1/Y → ↑(boundary s z B δ).card ≤ 9*π^2*↑s.card/Y
*by_scale : H₂ → ∀ ξ, 0 < B → B ≤ b^Saving.splitIndex c i → 4 ≤ y → y ≤ γ*↑i → ↑B*δ ≤ 4/↑b^y →
   probability (Saving.level b i c) N ξ B δ ≤ 9*π^2*↑b^(-y)
*fine : H₂ → ∀ ξ, probability (level b i c) N ξ (b^splitIndex c i) (↑b^(-↑(splitIndex c i) - γ*↑i/2)) ≤ 9*π^2*↑b^(-(γ*↑i/2))
*coarse : H₂ → ∀ ξ, probability (level b i c) N ξ 1 (4*↑b^(-(γ*↑i))) ≤ 9*π^2*↑b^(-(γ*↑i))
```

In ordinary mathematics:
- **modes s z L ε:** for every k ≠ 0 with |k|∞ ≤ L, |Σ_{j∈s} e(k·z_j)| ≤ #s·ε. This bounds the sum, not the mean.
- **points R N ξ j** = ({Rt_j²}, {Rt_j³}).
- **closeTo B δ x:** x is within δ (closed) of some a/B with a ∈ ℤ.
- **boundary:** the j in s for which either coordinate is closeTo. The union is counted once.
- **probability** = #boundary / #sample, with the whole sample as denominator.
- **record_modes:** under H₂, the sample points satisfy `modes` with L = 2D and ε = b^(−5γi).
- **counted:** for one coordinate v, #{j : B·z_v within Bδ of ℤ} ≤ (9/2)π²·#s/Y. Hypotheses: `modes`, 0 < B, 0 < H, (H−1)B ≤ L, 0 ≤ ε ≤ 1/Y, 0 < Y ≤ 16H, Bδ ≤ 1/(2H).
- **strips:** under `modes`, 0 < B, Y ≥ 16, BY ≤ L, Bδ ≤ 4/Y and 0 ≤ ε ≤ 1/Y: #boundary ≤ 9π²·#s/Y.
- **by_scale:** under H₂, 0 < B ≤ b^m, 4 ≤ y ≤ γi and Bδ ≤ 4b^(−y): probability ≤ 9π²·b^(−y).
- **fine:** P(either coordinate within b^(−m−γi/2) of b^(−m)ℤ) ≤ 9π²·b^(−γi/2).
- **coarse:** P(either coordinate within 4b^(−γi) of ℤ) ≤ 9π²·b^(−γi).

Other declarations:
- Definitions: `spike`, `axis`, `harmonic` (`Lumen.Strips.harmonic`, distinct from `Lumen.Intervals.harmonic`).
- Lemmas: `spike_poly`, `unnormalize`, `harmonic_mem`, `moment_le`, `sum_le`, `simplify_bound`, `rescale`, `both` (both coordinates with H given), `length_bounds` (H = ⌊Y/8⌋), `probability_bound`.

Full printouts of `modes`, `points`, `record_modes` and `counted`: `logs/Check294.log`, lines 8–80.

Against the notes: no difference.

## 298 finite-smoothing (namespace Lumen.Smoothing; 28 theorems; axioms: all three standard ones)

```
*weight q D x j := Fejer.kernel D (x - ↑j/↑q) / ↑q
   Fejer.kernel H x := ‖Fejer.block H x‖^2/↑H;  Fejer.block H x := ∑ a ∈ range H, KL.wave (↑a*x)
*Far ρ x := ∀ z : ℤ, ρ ≤ |x - ↑z|
*outside q x ρ := {j ∈ range q | Far ρ (x - ↑j/↑q)}
*mass_one : 0 < D → D ≤ q → ∀ x, ∑ j ∈ range q, weight q D x j = 1
*translation : 0 < D → D ≤ q → ∀ x y, ∑ j ∈ range q, |weight q D x j - weight q D y j| ≤ 4*π*↑D*|x - y|
*tail : 0 < D → D ≤ q → 0 < ρ → ∀ x, ∑ j ∈ outside q x ρ, weight q D x j ≤ 8/(↑D*ρ)
*record_kernel : 2 ≤ b → ∀ i c γ, Saving.cutoff b i c γ ≤ q → ∀ x y, let D := cutoff b i c γ; let ρ := ↑b^(-↑(splitIndex c i) - γ*↑i/2);
   (∀ j, 0 ≤ weight q D x j) ∧ ∑ j ∈ range q, weight q D x j = 1 ∧
   ∑ j ∈ range q, |weight q D x j - weight q D y j| ≤ 4*π*↑D*|x - y| ∧ ∑ j ∈ outside q x ρ, weight q D x j ≤ 8*↑b^(-(γ*↑i/2))
```

In ordinary mathematics:
- **weight:** w_j(x) = |B_D(x − j/q)|²/(Dq), where B_D(t) = Σ_{a<D} e(at) and 0 ≤ j < q.
- **Far ρ x:** dist(x, ℤ) ≥ ρ. A tie counts as far.
- **outside:** the nodes j < q with x − j/q far.
- **meshSize b m D** = (2D+1)·b^m.
- **mass_one:** for 0 < D ≤ q and every real x, Σ_j w_j(x) = 1.
- **translation:** Σ_j |w_j(x) − w_j(y)| ≤ 4πD|x − y|.
- **tail_one:** the far weight is at most 1.
- **tail:** for ρ > 0, the far weight is at most 8/(Dρ).
- **compatible:** b^m divides (2D+1)b^m, and 2D < (2D+1)b^m, for b ≥ 2.
- **cutoff_width:** b^(γi/2) ≤ D·b^(−m−γi/2), for any real c and γ.
- **record_kernel:** for q ≥ D, the four properties hold at ρ = b^(−m−γi/2), with tail ≤ 8b^(−γi/2).

Other declarations:
- Definitions: `basis`, `values`.
- Finite Parseval: `orthogonal`, `coefficient`, `squares`, `block_values`, `block_sum` (Σ_j |B_D(x − j/q)|² = Dq).
- Weights and translation: `nonnegative`, `diff_wave`, `difference`, `cs`, `norm_comparison`, `movement`.
- Tail: `interior`, `sine`, `short_block` (|B_H| ≤ H/2 when far and Hρ ≥ 1), `chord`, `chord_sq`, `chord_sum`, `swap_bound`, `dominate`, `raw_tail`, `tail_units`.

Full printouts of `meshSize`, `tail_one`, `compatible` and `cutoff_width`: `logs/Check298.log`.

Against the notes: no difference.

## 296 stable-endpoint (namespace Lumen.Endpoint; 16 theorems)

Axioms: all three standard ones, except `factors`, which uses only [propext, Quot.sound].

```
*letter b k x := ⌊↑b^(k+1)*x⌋ - ↑b*⌊↑b^k*x⌋            (: ℤ)
*agrees b d x y := ∀ k < d, letter b k x = letter b k y
*stable b d s t := ∀ u ∈ Set.Icc t (t + ↑b^(-s)), agrees b d (t^2) (u^2) ∧ agrees b d (t^3) (u^3)
*chance N ξ A := let W := NearVertex.window ξ N (1/2) (1/4); ↑{j ∈ W | A (NearVertex.sample ξ N j)}.card / ↑W.card
*normalizer b n d := ↑(n.descFactorial (2*d)) / ↑b^(2*d)
*threshold γ η := ⌈(4 + 36*π^2/η)^(2/γ)⌉₊
*normalized_loss : 2 ≤ b → 0 < c → 0 < γ → 100*γ < min c (1-4*c) → ⌈100/γ⌉₊ ≤ d → d ≤ b/10 → ↑b^((1-c+6*γ)*↑d) ≤ N →
   2*↑d ≤ s → ∀ ξ, 3*b ≤ 4*n → ∀ A : ℝ → Prop,
   |chance N ξ A / normalizer b n d - chance N ξ (fun t => A t ∧ stable b d s t) / normalizer b n d| ≤ 9*π^2*(4/↑b^(γ/2))^d
*uniform_loss : [the hypotheses of normalized_loss] → 0 < η → threshold γ η ≤ b → [the same left side] ≤ η
```

In ordinary mathematics (the step is taken at i = d):
- **letter:** the (k+1)-th base-b fractional digit, by floors.
- **agrees:** the first d letters agree.
- **stable:** for every u in the closed interval [t, t + b^(−s)], the first d digits of u² equal those of t², and those of u³ equal those of t³.
- **failures:** the sample points that are not stable.
- **chance(A):** the share of the sample with A(t), over the whole sample.
- **normalizer** = p_d = n(n−1)…(n−2d+1)/b^(2d).
- **threshold** = ⌈(4 + 36π²/η)^(2/γ)⌉.
- **carry:** for x ≤ y whose first d letters differ, some integer a has b^d·x < a ≤ b^d·y.
- **failed_digit:** for m ≤ d, x ≤ y with b^(d−m)(y − x) ≤ δ and a differing letter, {b^(d−m)·x} is within δ of b^(−m)ℤ.
- **unstable:** an unstable t in [1/2, 3/4) has one of its two points within b^(−m−γd/2) of b^(−m)ℤ. Conditions: b ≥ 2, m ≤ d, γ ≤ 1, γd ≥ 100, s ≥ 2d.
- **covered:** under these conditions, failures ⊆ `Strips.boundary` with R = level(b, d, c), B = b^m and δ = b^(−m−γd/2).
- **event_loss:** |chance(A) − chance(A ∧ stable)| ≤ 9π²·b^(−γd/2) for every predicate A.
- **normalizer_lower:** 4^(−d) ≤ p_d for b ≥ 2, 3b ≤ 4n and d ≤ ⌊b/10⌋.
- **normalized_loss:** |chance(A)/p_d − chance(A ∧ stable)/p_d| ≤ 9π²·(4/b^(γ/2))^d.
- **uniform_loss:** for b ≥ threshold(γ, η), the same left side is at most η.

Other declarations: `crossed`, `to_strip`, `powers` (0 ≤ u^q − t^q ≤ 4(u − t) for q = 2, 3), `scale`, `failure_prob`, `restrict_event`, `factors` (b^k ≤ 2^k·(n)_k for 5k ≤ b and 3b ≤ 4n), `small`.

Full printouts of `failures`, `carry`, `failed_digit`, `unstable`, `covered`, `event_loss` and `normalizer_lower`: `logs/Check296.log`.

Against the notes: no difference.

## 300 product-smoothing (namespace Lumen.ProductTest; 21 theorems; axioms: all three standard ones)

Name note: `Lumen.ProductTest.mass` is a theorem (the product weights sum to one). It is distinct from the definition `Lumen.ShellEnergy.mass` of C4.78.

```
*tensor q D z j := Smoothing.weight q D z.1 j.1 * Smoothing.weight q D z.2 j.2
*smooth q D f z := ∑ j ∈ PolyTest.nodes q, ↑(tensor q D z j) * f (PolyTest.point q j)
*Small f := ∀ z, ‖f z‖ ≤ 2
*Flat B f := ∀ z w, InSquare z → InSquare w → ⌊↑B*z.1⌋ = ⌊↑B*w.1⌋ → ⌊↑B*z.2⌋ = ⌊↑B*w.2⌋ → f z = f w
   InSquare z := z.1 ∈ Set.Ico 0 1 ∧ z.2 ∈ Set.Ico 0 1
*test W Z G f := (∑ j ∈ W, G j * f (Z j)) / ↑W.card
*lipschitz : 0 < D → D ≤ q → Small f → ∀ z w, ‖smooth q D f z - smooth q D f w‖ ≤ 8*π*↑D*(|z.1 - w.1| + |z.2 - w.2|)
*grid_error : 0 < D → D ≤ q → 0 < ρ → 0 < B → Small f → Flat B f → (∀ j ∈ W, InSquare (Z j)) → (∀ j ∈ W, ‖G j‖ ≤ 1) →
   ‖test W Z G (smooth q D f) - test W Z G f‖ ≤ 64/(↑D*ρ) + 4*(↑(Strips.boundary W Z B ρ).card / ↑W.card)
*record_error : H₂ → ∀ ξ, Saving.cutoff b i c γ ≤ q → Small f → Flat (b^splitIndex c i) f → ∀ G, (∀ j ∈ window ξ N (1/2) (1/4), ‖G j‖ ≤ 1) →
   ‖test W Z G (smooth q (cutoff b i c γ) f) - test W Z G f‖ ≤ (64 + 36*π^2)*↑b^(-(γ*↑i/2))
   [W := window ξ N (1/2) (1/4), Z := Strips.points (level b i c) N ξ]
*product_smoothing : H₂ → ∀ ξ, Small f → Flat (b^splitIndex c i) f → let D := cutoff b i c γ; let Q := Smoothing.meshSize b (splitIndex c i) D;
   let F := smooth Q D f; b^splitIndex c i ∣ Q ∧ 2*D < Q ∧ Small F ∧ (∀ z w, ‖F z - F w‖ ≤ 8*π*↑D*(|z.1-w.1|+|z.2-w.2|)) ∧
   ∀ G, (∀ j ∈ W, ‖G j‖ ≤ 1) → ‖test W Z G F - test W Z G f‖ ≤ (64 + 36*π^2)*↑b^(-(γ*↑i/2))
```

In ordinary mathematics:
- **tensor:** w_{j₁}(z₁)·w_{j₂}(z₂).
- **smooth:** F(z) = Σ over the q² nodes (j₁/q, j₂/q) of tensor·f(node). This is a finite sum, not a convolution.
- **Small:** |f| ≤ 2 everywhere.
- **InSquare:** z ∈ [0, 1)².
- **Flat B f:** f is constant on each half-open square of side 1/B, inside the unit square only.
- **test:** the mean over the sample W of G_j·f(Z_j).
- **sup_bound:** Small f gives Small F, for 0 < D ≤ q.
- **lipschitz:** |F(z) − F(w)| ≤ 8πD(|z₁ − w₁| + |z₂ − w₂|).
- **same_floor:** for x, y in [0, 1), x not within ρ of (1/B)ℤ and dist(x − y, ℤ) < ρ give ⌊Bx⌋ = ⌊By⌋.
- **local_error:** off both closed strips, |F(z) − f(z)| ≤ 64/(Dρ).
- **grid_error:** for sample points in [0, 1)² and |G_j| ≤ 1, |test(F) − test(f)| ≤ 64/(Dρ) + 4·#boundary/#W.
- **record_error:** under H₂ and q ≥ D, with f `Small` and `Flat(b^m)` and any |G_j| ≤ 1, the error is at most (64 + 36π²)·b^(−γi/2).
- **product_smoothing:** for q = (2D+1)b^m: b^m divides q, 2D < q, the sup bound, the Lipschitz bound and the error bound all hold together.

Other declarations:
- Definition `distant`.
- Lemmas: `positive`, `split_sum`, `mass`, `term_norm`, `weighted`, `product_diff`, `tensor_change` (ℓ¹ change ≤ 4πD(|Δ₁| + |Δ₂|)), `node_in`, `ordinary`, `distant_le`, `four`, `cost`, `point_loss`, `in_torus`.

Full printouts of `InSquare`, `sup_bound`, `same_floor` and `local_error`: `logs/Check300.log`.

Against the notes: no difference. `Flat` constrains f only on the unit square, as the notes say.

## Files

`logs/` holds 27 logs. `eventeo/` holds Check294/298/296/300.lean, local-sha.txt and remote-sha.txt (23 lines each).

eventeo: the hold file was removed. `off_if_idle.sh` ran at 06:02:32 UTC and printed "eventeo powering off".
