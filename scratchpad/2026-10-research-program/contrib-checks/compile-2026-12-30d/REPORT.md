# Compile 2026-12-30d: pull requests 286, 288

*Recorded by the research coordinator at 2026-12-30 20:25 UTC from the text the compile agent returned (the harness declined the agent's own write of this file); nothing in it is changed. Checked against the files beside it before recording: 9 logs, each ending in `rc 0`, none with a warning, an error or `sorry`; the 7 source hashes of `eventeo/local-sha.txt` equal those of `eventeo/remote-sha.txt` and of the working copy; the two check logs hold 59 axiom lines (32, 27), every one with the three standard axioms, as the report says.*

eventeo, `~/research/compile1228d/sep264/`, 2026-12-30 20:21–20:23 UTC (from `date -u`).
Lean 4.36.0 (611c117b), Mathlib fc4f59e5. One file per call under `flock -w 240 ~/research/pr-lean.lock`, `-DwarningAsError=true`, foreground, compile timeout 300 s.
The assignment names repository `5534db8b`. The working copy is at `24ce9ed5`, and `git diff --stat 5534db8b HEAD -- contrib/lumen/` is empty.

## Setup

- **Counts before:** common folder 126 module oleans and `sep264/` 81, as the assignment says.
- **Counts after:** 126 and 88; 101 oleans in `sep264/build` with the check files. `build/Growth.olean` is d6c52a76… before and after, and `find build -newer <hold file>` lists 0 files.
- **Earlier sources unchanged:** the 126 common sources match the earlier lists, and the 81 `sep264/` sources match the lists of 30a, 30b and 30c.
- **Imported modules:** the 40 imported built sources (KL*, SD*, FJ*, VS*, NV*, FI*, including `FIMode` and `VSCount`) match the working copy. No import had to be built first.
- **Name collisions:** none of the 7 names or the 2 check names occurs in `src/`, `build/`, `mine/`, `sep254/`, `sep264/` or `pinned248/`, or elsewhere in the working copy.
- **Rule-5 scan** over the 7 files: no hits. `decide` appears 10 times; there is no `set_option`, `grind`, attribute or instance.
- **Contributed scripts:** the two `reproduce.sh` were read, not run. Each has a `GET_CACHE` branch with `lake exe cache get`, which was not used. The `git archive` step of 288 is not needed because the folders are merged. The `check.py` files import only `fractions`, `math`, `cmath`, `itertools` and `collections`.
- **Copy:** the 7 sources were copied unmodified, and `eventeo/local-sha.txt` equals `eventeo/remote-sha.txt` (cmp).

## Per-file results

All files: exit 0, 0 warnings/errors, no `sorry`.

| file | wall | file | wall | file | wall |
|---|---|---|---|---|---|
| SEShell | 2.5 s | SEBound | 3.1 s | DEBound | 2.3 s |
| SECombine | 2.4 s | DEPartition | 2.8 s | Check286 | 2.2 s |
| SEFactors | 2.5 s | DESum | 2.2 s | Check288 | 2.1 s |

## Hashes (sha256)

Sources: `eventeo/local-sha.txt` (7 lines). Check files: Check286 e57f9e17…7936, Check288 f41c57d4…a39b.

| folder | NOTES | reproduce | check.py |
|---|---|---|---|
| shell-energy | e5e59165…3d27 | 9ab55384…7973 | 51caca52…aef |
| dyadic-energy | b9444847…2870 | 91a0b66a…1d45 | 787085e6…000e |

The statements below drop `Lumen.` and some line breaks. The verbatim text is in the logs named in each section.

## 286 shell-energy (namespace Lumen.ShellEnergy; 32 theorems, as in the notes)

Axioms: all 32 use [propext, Classical.choice, Quot.sound]. Verbatim: `logs/Check286.log`, lines 4–169.

```
def height p := max |p.1| |p.2|
def box K := let b := Icc (-(↑K - 1)) (↑K - 1); b ×ˢ b
def band K := box (2*K) \ box K
def exceptional D β p := Intervals.Vertex p.1 p.2 ∧ NearVertex.Resonance β (min β (1/D)) p.1 p.2
def mass m R N ξ w S := ∑ i ∈ range m, Intervals.weight ξ N w i * ∑ p ∈ S, ‖NearVertex.average R N ξ (Intervals.start w i) w p.1 p.2‖^2
structure Data m K R N w D Q : scales : Intervals.Scales m R N w ↑K; beta : R/N ≤ 1; cubeK : D^3 = ↑K; cubeR : Q^3 = R;
  off : 24*(R/N)*↑K*w^2 ≤ min (R/N) (1/D); cubic : 96*(R/N)*↑K*w^2 ≤ 1
structure Grid m R N w : hr : 0 < R; hn : 0 < N; hw : 0 < w; hm : ↑m*w = 1/4; hnw : 2 ≤ N*w; hb : R/N ≤ 1
def root x := Classical.choose (exists_root x)       -- exists_root x : ∃ d, 0 ≤ d ∧ d^3 = max x 0
def rate m R w D Q := (32448 + 194688*Intervals.harmonic m)/(w^2*R) + 6912*D^5/(w*R^2) + 61406100*π^2/(w*Q^2)
def clipped K L := {p ∈ band K | height p ≤ ↑L}
shell_cast : p ∈ band K ↔ Intervals.Shell (↑K) p.1 p.2
exception_iff : Shell.Resonant K D β p.1 p.2 ↔ p ∈ band K ∧ exceptional D β p
exceptional_card : 0 < K → 1 ≤ D → D^3 = ↑K → 0 < β → β ≤ 1 → S ⊆ band K →
  ↑(filter (exceptional D β) S).card ≤ 525*π^2*D^5
band_card : 0 < K → ↑(band K).card = 12*↑K^2 - 4*↑K
split_bound : Data m K R N w D Q → S ⊆ band K → ∀ ξ, mass m R N ξ w S ≤ ↑S.card*Intervals.baseCost m R w ↑K
  + ↑{p ∈ S | ¬exceptional D (R/N) p}.card*(36*w*(4*D/(R*w))^2) + ↑(filter (exceptional D (R/N)) S).card*(36*w*(57*(1/(Q*D))/w)^2)
three_counts : Data … → S ⊆ band K → ∀ ξ, mass m R N ξ w S ≤ 12*↑K^2*baseCost m R w ↑K
  + 12*↑K^2*(36*w*(4*D/(R*w))^2) + 525*π^2*D^5*(36*w*(57*(1/(Q*D))/w)^2)
shell_mass : Data m K R N w D Q → S ⊆ band K → ∀ ξ, mass m R N ξ w S ≤ ↑K * rate m R w D Q
data_of_short : Grid m R N w → 0 < K → 24*↑K*w ≤ 1 → Data m K R N w (root ↑K) (root R)
short_shell : Grid m R N w → 0 < K → 24*↑K*w ≤ 1 → S ⊆ band K → ∀ ξ, mass m R N ξ w S ≤ ↑K * rate m R w (root ↑K) (root R)
mem_clipped : p ∈ clipped K L ↔ (↑K ≤ height p ∧ height p < 2*↑K) ∧ height p ≤ ↑L
clipped_bound : Grid m R N w → 0 < K → 24*↑K*w ≤ 1 → ∀ L ξ, mass m R N ξ w (clipped K L) ≤ ↑K * rate m R w (root ↑K) (root R)
```

In ordinary mathematics (β = R/N with R = R_*, H_m = Σ_{n=1}^{m} 1/n, D = ∛K, Q = ∛R):
- **height** = max(|u|, |v|).
- **box K:** the integer pairs of height < K.
- **band K:** the pairs with K ≤ height < 2K. All signs are included, the axes are included, and v = 0 is in the band.
- **exceptional:** v ≠ 0, 1/4 ≤ −u/(3v) ≤ 1, and some integer is within 2·min(β, 1/D) of βu²/(3v), closed.
- **mass:** Σ_{i<m} P_i Σ_{(u,v)∈S} |S_i(u,v)|², with P_i and S_i the weights and means of C4.77.
- **Data:** `Scales` at K, β ≤ 1, D³ = K, Q³ = R, 24βKw² ≤ min(β, 1/D), and 96βKw² ≤ 1.
- **Grid:** R, N, w > 0, mw = 1/4, Nw ≥ 2, and R ≤ N.
- **root:** the nonnegative cube root, which is 0 for negative arguments.
- **rate** = (32448 + 194688H_m)/(w²R) + 6912D⁵/(wR²) + 61406100π²/(wQ²).
- **clipped K L:** the band cut at height ≤ L, inclusive.
- **shell_cast:** band K equals C4.77's `Shell` at K.
- **exception_iff:** C4.75's `Resonant` (with its R set to D) holds exactly for the exceptional pairs of the band.
- **exceptional_card:** at most 525π²D⁵ exceptional pairs in any S ⊆ band K, for D ≥ 1, D³ = K and 0 < β ≤ 1.
- **band_card:** #band K = 12K² − 4K.
- **split_bound:** mass ≤ #S·B + #(non-exceptional)·36w(4D/(Rw))² + #(exceptional)·36w(57/(QDw))², where B = (2704 + 16224H_m)/(w²RK).
- **three_counts:** the same with the counts replaced by 12K², 12K² and 525π²D⁵.
- **shell_mass:** mass ≤ K·rate(D, Q).
- **data_of_short:** `Grid` and 24Kw ≤ 1 give every field of `Data` with D = ∛K and Q = ∛R.
- **short_shell:** for any S ⊆ band K and any shift, mass ≤ (32448 + 194688H_m)K/(w²R) + 6912K^{8/3}/(wR²) + 61406100π²K/(wR^{2/3}).
- **mem_clipped:** membership in clipped K L, as printed.
- **clipped_bound:** the same bound for the band cut at height L, for any L.

Other declarations:
- `mem_box`, `mem_band`, `box_card` ((2K−1)²).
- `by_frequency` (the two sums exchanged), `separate`.
- From `Data`: `Data.posK`, `Data.oneD`, `Data.posQ`, `Data.radius` (RK(1/(QD))³ = 1).
- `band_le` (#S ≤ 12K²).
- `base_part`, `off_part`, `cubic_part`: the three terms rewritten as K times the three parts of the rate.
- `rate_mono`, `rate_nonneg`.
- Cube root: `exists_root`, `root_nonneg`, `root_cube`, `root_pos`, `root_le`, `root_le_self`.

Against the notes: no difference. `Grid` has no explicit m ≥ 1, which follows from mw = 1/4.

## 288 dyadic-energy (namespace Lumen.DyadicEnergy; 27 theorems, as in the notes)

Axioms: all 27 use [propext, Classical.choice, Quot.sound]. Verbatim: `logs/Check288.log`, lines 4–128.

```
def depth L := if L = 0 then 0 else Nat.log 2 L + 1
def frequencies L := {p ∈ ShellEnergy.box (L+1) | 0 < ShellEnergy.height p}
def piece S j := {p ∈ S | p ∈ ShellEnergy.band (2^j)}
def upper m L R w := 2*↑L * ((32448 + 194688*↑(depth m))/(w^2*R) + 6912*root ↑L^5/(w*R^2) + 61406100*π^2/(w*root R^2))
mem_frequencies : p ∈ frequencies L ↔ 0 < height p ∧ height p ≤ ↑L
position : p ∈ frequencies L → Nat.log 2 (height p).toNat ∈ range (depth L) ∧ p ∈ band (2^Nat.log 2 (height p).toNat)
piece_full (L j) : piece (frequencies L) j = clipped (2^j) L
cover : S ⊆ frequencies L → (range (depth L)).biUnion (piece S) = S
disjoint (L S) : (↑(range (depth L))).PairwiseDisjoint (piece S)
partition : S ⊆ frequencies L → ∀ f, ∑ p ∈ S, f p = ∑ j ∈ range (depth L), ∑ p ∈ piece S j, f p
mass_clipped (L m R N ξ w) : mass m R N ξ w (frequencies L) = ∑ j ∈ range (depth L), mass m R N ξ w (clipped (2^j) L)
piece_bound : Grid m R N w → 24*↑L*w ≤ 1 → j ∈ range (depth L) → ∀ ξ S,
  mass m R N ξ w (piece S j) ≤ 2^j * rate m R w (root ↑L) (root R)
band_sum (L) : ∑ j ∈ range (depth L), 2^j = 2^depth L - 1        band_sum_le (L) : 2^depth L - 1 ≤ 2*↑L
dyadic_sum : Grid m R N w → 24*↑L*w ≤ 1 → S ⊆ frequencies L → ∀ ξ, mass m R N ξ w S ≤ (2^depth L - 1) * rate m R w (root ↑L) (root R)
subset_sum : [same hypotheses] → mass m R N ξ w S ≤ 2*↑L * rate m R w (root ↑L) (root R)
full_sum : Grid m R N w → 24*↑L*w ≤ 1 → ∀ ξ, mass m R N ξ w (frequencies L) ≤ 2*↑L * rate m R w (root ↑L) (root R)
harmonic_log (m) : Intervals.harmonic m ≤ ↑(depth m)
log_bound : Grid m R N w → 24*↑L*w ≤ 1 → S ⊆ frequencies L → ∀ ξ, mass m R N ξ w S ≤ upper m L R w
twice_cutoff : Grid m R N w → ∀ D : ℕ, 48*↑D*w ≤ 1 → ∀ ξ, mass m R N ξ w (frequencies (2*D)) ≤ upper m (2*D) R w
```

In ordinary mathematics (rate as in 286, d(n) = depth n):
- **depth:** d(0) = 0 and d(n) = 1 + ⌊log₂ n⌋.
- **frequencies L:** the integer pairs with 0 < height ≤ L. This is the closed max-norm square of radius L without the origin.
- **piece S j:** the part of S in band 2^j.
- **upper:** 2L·[(32448 + 194688·d(m))/(w²R) + 6912(∛L)⁵/(wR²) + 61406100π²/(w(∛R)²)].
- **mem_frequencies:** membership, as printed.
- **position:** a pair of height h > 0 lies in band 2^j with j = ⌊log₂ h⌋ < d(L).
- **piece_full:** the piece j of the full set is band 2^j cut at height ≤ L.
- **cover, disjoint, partition:** the pieces cover any S ⊆ frequencies L and are pairwise disjoint, so a sum over S splits over the pieces.
- **mass_clipped:** the mass of the full set is the sum over j < d(L) of the clipped bands.
- **piece_bound:** for j < d(L), mass(piece j) ≤ 2^j·rate(∛L). It uses `short_shell` at K = 2^j ≤ L and the monotonicity of the rate.
- **band_sum:** Σ_{j<d(L)} 2^j = 2^{d(L)} − 1.
- **band_sum_le:** 2^{d(L)} − 1 ≤ 2L, for every L including 0.
- **dyadic_sum:** under `Grid` and 24Lw ≤ 1, for any S ⊆ frequencies L and any shift, mass ≤ (2^{d(L)} − 1)·rate(∛L, ∛R).
- **subset_sum:** the same with 2L in place of 2^{d(L)} − 1. **full_sum:** that bound for the full set.
- **harmonic_log:** H_m ≤ d(m).
- **log_bound:** mass ≤ upper(m, L, R, w).
- **twice_cutoff:** for L = 2D with 48Dw ≤ 1, the full mass over frequencies (2D) is at most upper(m, 2D, R, w).

Other declarations:
- `nonzero` (height > 0 ↔ p ≠ (0,0)), `axes`, `scale_le` (2^j ≤ L for j < d(L)), `cutoff_lt` (L < 2^{d(L)}).
- `ordered`, `mass_partition`, `cost_mono`, `short_at`.
- `harmonic_mono`, `block_le`, `harmonic_power` (H_{2^j−1} ≤ j).

Uses of 286: `box`, `band`, `height`, `clipped`, `mass`, `by_frequency`, `Grid`, `root` and its lemmas, `rate`, `rate_mono`, `rate_nonneg`, `short_shell`.

Against the notes: no difference.

## Files

`logs/` holds 9 logs. `eventeo/` holds Check286.lean, Check288.lean, local-sha.txt and remote-sha.txt (7 lines each).

eventeo: the hold file was removed, and `off_if_idle.sh` ran at 20:23:13 UTC. It reported "eventeo powering off", so it found no other hold file at that time.
