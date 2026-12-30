# Compile 2026-12-30c: pull requests 278, 280, 282, 284

*Recorded by the research coordinator at 2026-12-30 17:58 UTC from the text the compile agent returned (the harness declined the agent's own write of this file); nothing in it is changed. Checked against the files beside it before recording: 30 logs, each ending in `rc 0`, none with a warning, an error or `sorry`; the 26 source hashes of `eventeo/local-sha.txt` equal those of `eventeo/remote-sha.txt` and of the working copy; the four check logs hold 94 axiom lines (23, 21, 26, 24), every one with the three standard axioms, as the report says. The assignment's count of 24 theorems for pull request 278 was the coordinator's error (23 by a count of the sources and in the notes), and its "H ≥ 2" describes the notes' intended use, not a Lean statement: the report's counts and statements stand.*

eventeo, `~/research/compile1228d/sep264/`, 2026-12-30 17:52–17:55 UTC (from `date -u`).
Lean 4.36.0 (611c117b), Mathlib fc4f59e5. One file per call under flock, `-DwarningAsError=true`, foreground, timeout 540 s.
The assignment names repository `17037db3`. The working copy is at `26f0a925`, and `git diff --stat 17037db3 HEAD -- contrib/lumen/` is empty.

## Setup

- **Folder counts before:** 126 module oleans in the common folder and 55 in `sep264/`, as the assignment says.
- **Folder counts after:** 126 and 81; `sep264/build` holds 92 oleans with the check files. `build/Growth.olean` is d6c52a76… before and after, and `find build -newer <hold file>` lists 0 files.
- **Earlier sources unchanged:** the 126 common sources match the earlier lists, and the 55 `sep264/` sources match the lists of 30a and 30b.
- **Imported modules:** the 14 built KL*/SD* sources (C4.72, C4.73) match `first-derivative/` and `second-derivative/` of the working copy. Every import of the 26 files is one of the 26 or a KL/SD module, and the KL/SD modules import only Mathlib, so nothing reaches the shadowed `Growth`. No import had to be built first.
- **Name collisions:** none of the 26 names or the 4 check names occurs in `src/`, `build/`, `mine/`, `sep254/`, `sep264/` or `pinned248/`, or elsewhere in the working copy.
- **Rule-5 scan** over the 26 files: no hits. There is one `decide` (VSFourier), and no `set_option`, `grind` or attributes.
- **Contributed scripts:** the four `reproduce.sh` were read, not run. Each has a `GET_CACHE` branch with `lake exe cache get`, which was not used. The `git archive` steps of 280 and 284 are not needed because the folders are merged. The `check.py` files import only `fractions`, `math`, `cmath`, `itertools` and `collections`.
- **Copy:** the 26 sources were copied unmodified, and `eventeo/local-sha.txt` equals `eventeo/remote-sha.txt` (cmp).

## Per-file results

All files: exit 0, 0 warnings/errors, no `sorry`.

| 278 | wall | 280 | wall | 282 | wall | 284 | wall |
|---|---|---|---|---|---|---|---|
| FJWave | 14.4 s | VSGeometry | 2.5 s | NVGrid | 2.5 s | FIPartition | 2.9 s |
| FJLower | 2.4 s | VSCover | 2.2 s | NVGeometry | 2.4 s | FICurvature | 3.0 s |
| FJExpansion | 2.2 s | VSSmall | 2.4 s | NVOff | 2.7 s | FISplit | 2.4 s |
| FJCount | 2.6 s | VSScale | 2.6 s | NVCentral | 2.4 s | FIRanks | 2.7 s |
| FJSums | 2.4 s | VSFourier | 2.8 s | NVOuter | 2.8 s | FIMode | 2.3 s |
| FJQuadratic | 2.5 s | VSCount | 2.4 s | NVCubic | 2.4 s | Check284 | 2.2 s |
| FJVertex | 2.4 s | Check280 | 2.1 s | NVWindow | 2.4 s | | |
| Check278 | 2.1 s | | | NVNear | 2.3 s | | |
| | | | | Check282 | 2.2 s | | |

The 14.4 s of FJWave includes loading Mathlib.

## Hashes (sha256)

Sources: `eventeo/local-sha.txt` (26 lines). Check files: Check278 9f26a792…66d4, Check280 7fa1a286…cbb4, Check282 8ca5df18…c029, Check284 012f5eef…af84.

| folder | NOTES | reproduce | check.py |
|---|---|---|---|
| fejer | ce9848b7…4913 | 0b54dd6e…f8cd | c95e9b68…df02 |
| vertex-shell | 127714ed…3db | 080343b7…9a761 | 8b332a33…349d |
| near-vertex | 67e730ee…9699357 | e6a8fd12…b6 | 675f6c7d…4071 |
| far-intervals | 48ee49e1…f714 | 6fa96121…32e | 69a260eb…d90 |

The statements below drop `Lumen.`, instance and universe arguments, and some line breaks. The verbatim text is in the logs named in each section.

## 278 fejer (namespace Lumen.Fejer; 23 theorems, notes "All 23"; the assignment's 24 is wrong)

Axioms: all 23 use [propext, Classical.choice, Quot.sound]. Verbatim: `logs/Check278.log`, lines 4–125.
```
def Near ρ x := ∃ z : ℤ, |x - ↑z| ≤ ρ
def block H x := ∑ a ∈ range H, KL.wave (↑a * x)          def kernel H x := ‖block H x‖^2 / ↑H
def moment s f h := ∑ i ∈ s, KL.wave (↑h * f i)          def hits s f ρ := {i ∈ s | Near ρ (f i)}
def cost n H M L := π^2/4 * (↑n/↑H + 8*M*√(↑H*L) + 36/√(↑H*L))
def quadratic a r j := a * (r + ↑j)^2                    def vertex β v u := β * ↑u^2 / (3*↑v)
weighted {H s t f} : 0 < H → t ⊆ s → (∀ i ∈ t, Near (1/(2*↑H)) (f i)) →
  ↑t.card * (4/π^2*↑H*↑H) ≤ ↑s.card*↑H + 2*∑ h ∈ Ico 1 H, (↑H - ↑h) * (moment s f h).re
count_subset {H s t f} : 0 < H → t ⊆ s → (∀ i ∈ t, Near (1/(2*↑H)) (f i)) →
  ↑t.card ≤ π^2/(4*↑H) * (↑s.card + 2*∑ h ∈ Ico 1 H, ‖moment s f h‖)
count {H ρ} : 0 < H → ρ ≤ 1/(2*↑H) → ∀ s f, ↑(hits s f ρ).card ≤ π^2/(4*↑H) * (↑s.card + 2*∑ h ∈ Ico 1 H, ‖moment s f h‖)
quadratic_count {H a M ρ n} : a ≠ 0 → 0 < H → ρ ≤ 1/(2*↑H) → 1 ≤ M → ↑(n-1) ≤ M → ∀ r,
  ↑(hits (range n) (quadratic a r) ρ).card ≤ cost n H M (2*|a|)
vertex_count {H β ρ v J} : 0 < J → 0 < β → v ≠ 0 → 0 < H → ρ ≤ 1/(2*↑H) → ∀ {s : Finset ℤ},
  (∀ u ∈ s, |u| ≤ ↑J ∧ Near ρ (vertex β v u)) → ↑s.card ≤ cost (2*J+1) H (2*↑J) (2*β/(3*|↑v|))
```

In ordinary mathematics (e(x) = e^{2πix}, A_h = Σ_{i∈S} e(h·x_i), sums unnormalised):
- **Near ρ x:** some integer is within distance ρ of x, closed.
- **Kernel:** F_H(x) = |Σ_{0≤a<H} e(ax)|²/H. Kernel lemmas: F_H ≥ 4H/π² when Near(1/(2H), x) (`kernel_lower`), and F_H(z) = H at integers.
- **weighted:** suppose T ⊆ S and every x_i with i ∈ T is within 1/(2H) of an integer. Then (4/π²)H²|T| ≤ H|S| + 2Σ_{1≤h<H}(H−h)·Re A_h.
- **count_subset:** |T| ≤ (π²/(4H))(|S| + 2Σ_{1≤h<H}|A_h|).
- **count:** the same for the set of all hits at any ρ ≤ 1/(2H).
- **The bound B (`cost`):** B(n, H, M, L) = (π²/4)(n/H + 8M√(HL) + 36/√(HL)).
- **quadratic_count:** for samples a(r+j)², 0 ≤ j < n, a ≠ 0, M ≥ 1 and M ≥ n−1: #hits ≤ B(n, H, M, 2|a|).
- **vertex_count:** fix J ≥ 1, β > 0 and v ≠ 0. Any finite set of integers u with |u| ≤ J and Near(ρ, βu²/(3v)) has at most B(2J+1, H, 2J, 2β/(3|v|)) elements.

Other declarations:
- Wave and kernel: `wave_nat`, `block_int`, `block_shift`, `chord_norm` (|e(x)−1| = 2|sin πx|), `chord_block`, `kernel_int`, `block_lower` (|block| ≥ 2H/π).
- Expansion: `cross`, `row`, `norm_step`, `weight_step`, `expansion` (|block|² = H + 2Σ(H−h)·Re e(hx)), `total`.
- Sums: `reciprocal_sum` (Σ_{1≤h<H} h^{−1/2} ≤ 2√H), `sum_bound`.
- Quadratic: `quadratic_moment` (|A_h| ≤ 4M√(2h|a|) + 9/√(2h|a|), via `Second.second_derivative` with μ = 2h|a| and C = 1).
- Vertex: `interval_hits` (u ↦ j = u + J identifies the two hit sets).

Against the notes: no difference. The notes' intended use (J = 2K, H = ⌊K^{1/3}/10⌋) is stated by the notes as written only; Lean takes J, H and the radius inequality as inputs.

## 280 vertex-shell (namespace Lumen.Shell; 21 theorems, as in the notes)

Axioms: all 21 use the three standard axioms. Verbatim: `logs/Check280.log`, lines 4–104.
```
def center u v := -↑u/(3*↑v)
def Resonant K R β u v := ↑K ≤ max |u| |v| ∧ max |u| |v| < 2*↑K ∧ v ≠ 0 ∧ 1/4 ≤ center u v ∧
  center u v ≤ 1 ∧ Fejer.Near (2*min β (1/R)) (Fejer.vertex β v u)
def pairs K R β := let t := Icc (-↑(2*K)) ↑(2*K); {p ∈ t ×ˢ t | Resonant K R β p.1 p.2}
mem_pairs (p) : p ∈ pairs K R β ↔ Resonant K R β p.1 p.2
per_vertex {K R β v s} : 0 < K → 1 ≤ R → R^3 = ↑K → 0 < β → β ≤ 1 → (∀ u ∈ s, Resonant K R β u v) →
  ↑s.card ≤ 105*π^2*R^2
count_pairs {K R β} : 0 < K → 1 ≤ R → R^3 = ↑K → 0 < β → β ≤ 1 → ↑(pairs K R β).card ≤ 525*π^2*R^5
shell_bound {K R β S} : 0 < K → 1 ≤ R → R^3 = ↑K → 0 < β → β ≤ 1 → (∀ p ∈ S, Resonant K R β p.1 p.2) →
  ↑S.card ≤ 525*π^2*R^5
```

In ordinary mathematics (R = K^{1/3} here, not the record's R_*; δ = min(β, 1/R)):
- **Resonant(u, v)** holds when all of these hold:
  - K ≤ max(|u|, |v|) < 2K and v ≠ 0;
  - 1/4 ≤ −u/(3v) ≤ 1;
  - some integer is within 2δ of βu²/(3v), closed.
- **pairs:** the resonant (u, v) in the box [−2K, 2K]². **mem_pairs:** that box loses nothing, so pairs is exactly the resonant set.
- **per_vertex:** for fixed v, at most 105π²R² values of u, for K ≥ 1, 0 < β ≤ 1 and R³ = K.
- **count_pairs, shell_bound:** at most 525π²R⁵ = 525π²K^{5/3} pairs, also for any finite subset of resonant pairs.

Other declarations:
- Geometry: `bounds` (|u|, |v| ≤ 2K), `denominator` (K ≤ 3|v| ≤ 6K), `phase_size` (|βu²/(3v)| ≤ 2βK), `spacing` (X(u) − X(w) ≥ β(w−u)/2 for u ≤ w).
- Counting: `cover`, `box_size`, `box_bound` (#[−2K, 2K] ≤ 5K), `short_interval` (at most 9).
- Small β: `local_bound`, `spacing_bound` (≤ 9(8βK+1)), `small_beta` (≤ 81R² for β ≤ 1/R).
- Fourier regime: `cutoff` (for R ≥ 20 there is H > 0 with 10H ≤ R ≤ 20H and 2δ ≤ 1/(2H)), `curvature`, `roots`, `cost_bound`, `fourier_bound` (R ≥ 20 and β ≥ 1/R).
- `row_bound`.
- Coverage of the cases in `per_vertex`: R ≥ 20 is split at β = 1/R; R < 20 is covered by the box bound 5K ≤ 100R².

Against the notes: no difference.

## 282 near-vertex (namespace Lumen.NearVertex; 26 theorems, as in the notes)

Axioms: all 26 use the three standard axioms. Verbatim: `logs/Check282.log`, lines 4–202. Notation: Cons s = `Consecutive s`; Close = `Close s ξ N w u v`; S = ‖∑ j ∈ s, term R N ξ u v j‖.
```
def sample ξ N j := (↑j + ξ)/N      def term R N ξ u v j := KL.wave (KL.phase R u v (sample ξ N j))
def argument β u v := β*↑u^2/(3*↑v)  def Resonance β δ u v := ∃ z : ℤ, |argument β u v - ↑z| ≤ 2*δ
def Close s ξ N w u v := ∀ j ∈ s, |sample ξ N j - center u v| ≤ 2*w     -- center u v := -↑u/(3*↑v)
def window ξ N x w := Ico ⌈N*x - ξ⌉ ⌈N*(x+w) - ξ⌉
def average R N ξ x w u v := (∑ j ∈ window ξ N x w, term R N ξ u v j) / ↑(window ξ N x w).card
off_resonance : 0 < R → 0 < N → v ≠ 0 → |↑v| ≤ 2*K → 0 < δ → 24*(R/N)*K*w^2 ≤ δ →
  ¬Resonance (R/N) δ u v → Cons s → Close → S ≤ 4/(π*δ)
cubic : 0 < R → 0 < N → 0 < K → 0 < a → v ≠ 0 → K ≤ 3*|↑v| → |↑v| ≤ 2*K → R*K*a^3 = 1 →
  96*(R/N)*K*w^2 ≤ 1 → Cons s → Close → S ≤ 1 + 28*N*a
window_card : 0 < N → 0 < w → ∀ ξ x, |↑(window ξ N x w).card - N*w| < 1
mem_window : 0 < N → (j ∈ window ξ N x w ↔ x ≤ sample ξ N j ∧ sample ξ N j < x + w)
near_off : 0 < R → 0 < N → 0 < w → 2 ≤ N*w → R/N ≤ 1 → 1 ≤ D → δ = min (R/N) (1/D) → v ≠ 0 →
  K ≤ max |↑u| |↑v| ∧ max |↑u| |↑v| < 2*K → 1/4 ≤ center u v ∧ center u v ≤ 1 →
  x - w ≤ center u v ∧ center u v ≤ x + 2*w → 24*(R/N)*K*w^2 ≤ δ → ¬Resonance (R/N) δ u v →
  ∀ ξ, ‖average R N ξ x w u v‖ ≤ 4*D/(R*w)
near_cubic : 0 < R → 0 < N → 0 < w → 2 ≤ N*w → 0 < K → 0 < a → R*K*a^3 = 1 → v ≠ 0 → [shell] → [vertex in [1/4,1]] →
  x - w ≤ center u v ∧ center u v ≤ x + 2*w → 96*(R/N)*K*w^2 ≤ 1 → ∀ ξ, ‖average R N ξ x w u v‖ ≤ 57*a/w
```

In ordinary mathematics (β = R/N, t_j = (j+ξ)/N, c = −u/(3v), X = βu²/(3v)):
- **Resonance:** (3), that is, some integer z has |X − z| ≤ 2δ, closed.
- **off_resonance:** let s be a set of consecutive integers with every |t_j − c| ≤ 2w, and |v| ≤ 2K. If (3) fails and 24βKw² ≤ δ, then |Σ_{j∈s} e(R(ut_j² + vt_j³))| ≤ 4/(πδ).
- **cubic:** with K ≤ 3|v| ≤ 6K, 96βKw² ≤ 1 and RKa³ = 1 (a > 0), the same sum has modulus at most 1 + 28Na. No resonance condition is needed.
- **Window count:** the window J = [x, x+w) holds the j with t_j ∈ J, and its size differs from Nw by less than 1.
- **near_off:** the mean S_J over the window satisfies |S_J| ≤ 4D/(Rw), under these hypotheses:
  - Nw ≥ 2, β ≤ 1, D ≥ 1, δ = min(β, 1/D);
  - the shell, v ≠ 0, 1/4 ≤ c ≤ 1, x − w ≤ c ≤ x + 2w;
  - 24βKw² ≤ δ, and (3) fails.
- **near_cubic:** |S_J| ≤ 57a/w under Nw ≥ 2, RKa³ = 1, the shell, 1/4 ≤ c ≤ 1, x − w ≤ c ≤ x + 2w and 96βKw² ≤ 1.

Other declarations:
- Grid: `sample_mono`, `cut`, `translate` (reindexes a consecutive set onto range n, keeping the real span).
- Geometry: `close_span`, `bend_eq` (2u + 6vt = 6v(t−c)), `bend_abs`, `speed_eq` (β(2ut + 3vt²) = −X + 3βv(t−c)²), `speed_error` (≤ 24βKw²), `strip` (failure of (3) gives δ < 1/4 and one strip), `bend_sign`.
- `off_side` (2/(πδ) on one side).
- Central and outer pieces: `cardinality` (≤ 1 + 2Na), `central`, `short_radius`, `outer` (13Na through `Second.grid_sum`).
- Window: `window_consecutive`, `window_close`, `normalize` (|mean| ≤ 2B/(Nw)), `shell_bounds` (K ≤ 3|v| and |v| ≤ 2K).
- `off_factor`.

Against the notes: no difference.

## 284 far-intervals (namespace Lumen.Intervals; 24 theorems, as in the notes)

Axioms: all 24 use the three standard axioms. Verbatim: `logs/Check284.log`, lines 4–197. Notation: E i = `energy R N ξ w u v i`.
```
def start w i := 1/2 + ↑i*w
def weight ξ N w i := ↑(window ξ N (start w i) w).card / ↑(window ξ N (1/2) (1/4)).card
def energy R N ξ w u v i := weight ξ N w i * ‖average R N ξ (start w i) w u v‖^2
structure Scales m R N w K : 0 < R; 0 < N; 0 < w; 0 < K; ↑m*w = 1/4; 2 ≤ N*w; R*K/N^2 ≤ 1/4; R/N*w*(16*K) ≤ 1
def Shell K u v := K ≤ max |↑u| |↑v| ∧ max |↑u| |↑v| < 2*K
def Vertex u v := v ≠ 0 ∧ 1/4 ≤ center u v ∧ center u v ≤ 1
def leftSet m w c := {i ∈ range m | start w i + 2*w ≤ c}    def rightSet m w c := {i ∈ range m | c + w ≤ start w i}
def middle m w c := {i ∈ range m | start w i - w < c ∧ c < start w i + 2*w}
def harmonic m := ∑ n ∈ range m, 1/(↑n+1)                    def baseCost m R w K := (2704 + 16224*harmonic m)/(w^2*R*K)
cover : 0 < N → 0 < w → ↑m*w = 1/4 → ∀ ξ, (range m).biUnion (fun i => window ξ N (start w i) w) = window ξ N (1/2) (1/4)
disjoint : 0 < N → 0 < w → ∀ m ξ, (↑(range m)).PairwiseDisjoint fun i => window ξ N (start w i) w
weight_sum : 0 < N → 0 < w → ↑m*w = 1/4 → 2 ≤ N*w → ∀ ξ, ∑ i ∈ range m, weight ξ N w i = 1
weight_bound : [same hypotheses] → ∀ ξ i, weight ξ N w i ≤ 12*w      (weight_nonneg: 0 ≤ weight)
exterior : Scales m R N w K → Shell K u v → ¬Vertex u v → ∀ ξ, ∑ i ∈ range m, E i ≤ 2704/(w^2*R*K)
far : Scales → Shell → Vertex u v → ∀ ξ, ∑ i ∈ leftSet m w c, E i + ∑ i ∈ rightSet m w c, E i ≤ 16224*harmonic m/(w^2*R*K)
middle_weight : 0 < N → 0 < w → ↑m*w = 1/4 → 2 ≤ N*w → ∀ ξ c, ∑ i ∈ middle m w c, weight ξ N w i ≤ 36*w
per_mode {T} : Scales → Shell → (Vertex u v → ∀ i ∈ range m, start w i - w ≤ c ∧ c ≤ start w i + 2*w →
  ‖average R N ξ (start w i) w u v‖ ≤ T) → ∑ i ∈ range m, E i ≤ baseCost m R w K + 36*w*T^2
mode_off {D δ} : Scales → Shell → R/N ≤ 1 → 1 ≤ D → δ = min (R/N) (1/D) → 24*(R/N)*K*w^2 ≤ δ →
  ¬(Vertex u v ∧ Resonance (R/N) δ u v) → ∀ ξ, ∑ E i ≤ baseCost m R w K + 36*w*(4*D/(R*w))^2
mode_cubic {a} : Scales → Shell → 0 < a → R*K*a^3 = 1 → 96*(R/N)*K*w^2 ≤ 1 → ∀ ξ, ∑ E i ≤ baseCost m R w K + 36*w*(57*a/w)^2
```
(Here c = `center u v`.)

In ordinary mathematics (I = [1/2, 3/4), J_i = [1/2 + iw, 1/2 + (i+1)w) for 0 ≤ i < m, with mw = 1/4):
- **P_i (`weight`):** #{j : t_j ∈ J_i} / #{j : t_j ∈ I}, normalised by the whole of I.
- **S_i (`average`):** the mean of the terms over the samples of J_i, normalised by J_i's own count.
- **E_i** = P_i|S_i|².
- **Partition:**
  - the J_i cover the samples of I (`cover`) and are pairwise disjoint (`disjoint`), half-open;
  - ΣP_i = 1;
  - 0 ≤ P_i ≤ 12w;
  - `full_count`: #I ≥ N/8.
- **FICurvature (`exterior`):** if v = 0 or c ∉ [1/4, 1], then Σ_i E_i ≤ 2704/(w²RK), under Scales and the shell.
- **Far test:** J_i lies on the left when x_i + 2w ≤ c, and on the right when c + w ≤ x_i (x_i = 1/2 + iw, closed tests).
- **Near test:** x_i − w < c < x_i + 2w (strict). At most 3 such intervals, total weight ≤ 36w.
- **far:** with a vertex c ∈ [1/4, 1], the far intervals contribute at most 16224·H_m/(w²RK), where H_m = Σ_{n=1}^{m} 1/n.
- **per_mode:** if |S_i| ≤ T for every i with x_i − w ≤ c ≤ x_i + 2w when a vertex exists, then Σ_i E_i ≤ (2704 + 16224H_m)/(w²RK) + 36wT².
- **mode_off:** T = 4D/(Rw) for modes that do not both have a vertex in [1/4, 1] and satisfy (3); needs β ≤ 1, D ≥ 1, δ = min(β, 1/D) and 24βKw² ≤ δ.
- **mode_cubic:** T = 57a/w for every mode, with RKa³ = 1 and 96βKw² ≤ 1.

Other declarations:
- Partition: `step_le`, `interior`, `full_count`.
- Curvature: `bend_upper` (|2u + 6vt| ≤ 16K on I), `bend_exterior` (≥ K/4 without a vertex), `interval_square` (|S_i|² ≤ 676/(w²RB), via `Second.grid_sum`).
- Split: `decompose`, `middle_card` (≤ 3), `harmonic_nonneg`.
- Ranks: `ranked_interval` (E_i ≤ 8112/(w²RK)·1/(n+1)), `side`, `left_bound`, `right_bound`.
- Definition `reciprocal`.

Against the notes: no difference.

## Files

`logs/` holds 30 logs: the 26 modules and 4 check files. `eventeo/` holds Check278.lean, Check280.lean, Check282.lean, Check284.lean, local-sha.txt and remote-sha.txt (26 lines each).

eventeo: the hold file was removed and `off_if_idle.sh` ran at 17:55:35 UTC ("powering off").
