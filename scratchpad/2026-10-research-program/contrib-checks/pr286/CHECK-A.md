# Check A of pull request 286 (`contrib/lumen/shell-energy/`, claim 285)

Referee A: the notes and the four Lean modules read line by line (every statement and every proof line, 336 lines),
each named statement set beside the recorded text (C4.37 `TRANSFER.md` §§1 to 2.3) and beside the printed statements
of C4.75 and C4.77 (`compile-2026-12-30c/REPORT.md`); every constant and every step recomputed by hand and in exact
arithmetic. Lean not compiled by me. `FIRST.md` was written before the proofs were read. The compile report of this
batch (`compile-2026-12-30d/REPORT.md`) existed when my verdicts were written; its printed statements agree with my
reading of the sources in every clause (compared below).

## Verdict

**PROVED AS STATED**, given C4.75 (`shell_bound`) and C4.77 (`mode_off`, `mode_cubic`). No error, no gap, no
counterexample, no hypothesis that nothing satisfies. The hinge (point b) has no gap by construction: `exceptional`
is literally the conjunction whose negation is `mode_off`'s premise, with the same β = R/N and the same
δ = min(R/N, 1/D), and `exception_iff` identifies it inside the band with C4.75's `Resonant` (its R set to D); no
frequency of the band falls between the two, and my enumeration (K ≤ 40, ten values of β) finds none. The bound has
no content at any reachable size (below the trivial 12K² only for R > 4.22·10^13; point g): room, not a defect.

## 1. The set and its count (point a) — sound

- `box K` = Icc(−(K−1), K−1)², i.e. height < K (`mem_box`; for K = 0 the interval Icc(1, −1) is empty, as height < 0
  is); `band K` = box(2K) \ box(K) = {K ≤ max(|u|, |v|) < 2K}: closed below, open above, all signs, the axes, v = 0
  included (e.g. (±K, 0), (0, ±K) in, (±2K, 0) out). The record's shell (§2.2 "K ≤ |k|∞ < 2K, k = (u, v)") and
  C4.75/C4.77's `Shell` are the same set.
- `shell_cast`: the integer test max(|u|, |v|) in ℤ cast to ℝ is max(|(u:ℝ)|, |(v:ℝ)|) (Int.cast_max, Int.cast_abs):
  exactly `Intervals.Shell (K:ℝ) u v`. Sound.
- `band_card`: (4K − 1)² − (2K − 1)² = 16K² − 8K + 1 − 4K² + 4K − 1 = 12K² − 4K, using box(K) ⊆ box(2K) and C4.75's
  `box_size` for #Icc. `band_le` uses 12K² − 4K ≤ 12K² (K ≥ 0). Exact, and checked by enumeration for every K ≤ 40
  (`A/sets.out`).
- `clipped K L` = {p ∈ band K : height p ≤ L} (inclusive). By hand: L < K empty; K ≤ L < 2K − 1 the partial shell of
  size (2L + 1)² − (2K − 1)²; L ≥ 2K − 1 the whole band. All three checked exactly for K ≤ 40, 0 ≤ L ≤ 2K + 2.
  `clipped_bound` is `short_shell` on the subset `filter_subset`: the partial top shell is charged at its own K.

## 2. The hinge: `exception_iff` (point b) — sound, no frequency between the definitions

Clause by clause (printed forms: C4.75 `Resonant K R β u v`; C4.77 `Vertex`; C4.76 `Resonance β δ u v :=
∃ z : ℤ, |argument β u v − z| ≤ 2δ`, `argument β u v = βu²/(3v)`; C4.74 `Near ρ x := ∃ z, |x − z| ≤ ρ`,
`vertex β v u = βu²/(3v)`):

| clause | `Resonant` (C4.75) | `exceptional D β` (286) | `mode_off` premise (C4.77) |
|---|---|---|---|
| shell | K ≤ max < 2K | via `p ∈ band K` | `Shell` (separate hypothesis) |
| v ≠ 0 | explicit | inside `Vertex` | inside `Vertex` |
| vertex | 1/4 ≤ −u/(3v) ≤ 1, closed | same (`Vertex`) | same |
| (3) | Near(2·min(β, 1/R), βu²/(3v)), ≤ | Resonance β (min(β, 1/D)): ≤ 2·min(β, 1/D) | Resonance (R/N) δ, δ = min(R/N, 1/D) |

- `exception_iff` is proved by unfolding only (`rw`, `simp only` with `and_assoc`); both sides are the same
  formula with R := D. In `split_bound` the predicate is `exceptional D (R/N)` and `mode_off` is called with δ := min
  (R/N) (1/D) by `rfl` and with `ho : ¬exceptional D (R/N) p`, which is definitionally `¬(Vertex ∧ Resonance (R/N)
  (min (R/N) (1/D)))`, its premise word for word. `exceptional_card` calls `shell_bound` with the same D and β = R/N.
- **v = 0.** Lean's division is total: center = −u/0 = 0 and argument = 0, so `Resonance` HOLDS at v = 0 (z = 0);
  `Vertex` fails (v ≠ 0 and 1/4 ≤ 0 both false), so v = 0 is non-exceptional and goes to `mode_off`, whose premise
  ¬(Vertex ∧ …) holds; `Resonant` is false at v = 0 (explicit v ≠ 0). Consistent; every v = 0 pair of every band
  checked (14,832 in `A/sets.out`).
- **The sign.** All three use +βu²/(3v); the phase derivative at the vertex is −βu²/(3v) (§2.2), and the
  distance to the nearest integer is the same for x and −x. The sign was absorbed in C4.76 (`near_off`, its strip at
  ⌊−X⌋); nothing in 286 depends on it. My enumeration codes the `mode_off` side with the derivative
  β(2uc + 3vc²) = −βu²/(3v) (exact) and finds the same partition.
- **Vertex endpoints** (c = 1/4, c = 1): closed in all three; counted in the enumeration.
- **Equality in (3)**: ≤ in all three; exact equalities at the radius (d = 2β or Kd³ = 8) present and classified
  the same way.
- **Both sides of β = K^(−1/3)**: the radius is 2·min(β, 1/D) with D³ = K on both sides; C4.75 holds for every
  0 < β ≤ 1 (its two branches meet at β = 1/R); the enumeration includes β = 1/D exactly for K = 1, 8, 27.
- **Result of `A/sets.py`** (exact rationals, Lean's x/0 = 0 emulated, K = 1 to 40, β ∈ {1/64, 1/16, 1/7, 1/4, 1/3,
  1/2, 2/3, 3/4, 1} and β = K^(−1/3) where rational, i.e. K = 1, 8, 27, where it is already in the list and is run twice):
  2,370,984 pair evaluations; 415,964 exceptional, 131,662
  with a vertex in [1/4, 1] but off (3), 14,832 with v = 0, 8,556 at a vertex endpoint, 1,250 exceptional with
  equality at the radius; `Resonant` ≠ `exceptional` on the band: 0; neither exceptional nor under `mode_off`
  (uncovered): 0; exceptional and also under `mode_off` (double): 0. Also band = {K ≤ height < 2K}, #band = 12K² − 4K
  and the clipped sizes, all K ≤ 40.

## 3. `by_frequency`, `separate`, `split_bound`, `three_counts` (point c) — sound

- `by_frequency`: Σ_i P_i Σ_p |S_i(p)|² = Σ_p Σ_i P_i|S_i(p)|² by `mul_sum` then `sum_comm`; P_i is not altered
  (`energy` = weight · ‖average‖², C4.77's printed definition). Sound.
- `separate`: Σ_s f ≤ #s·B + #{¬a}·U + #{a}·V from f ≤ B + U off a and f ≤ B + V on a, with #{a} + #{¬a} = #s.
  Re-derived; sound (needs no sign of B, U, V).
- `split_bound`: per frequency, non-exceptional → `mode_off` (B + 36w(4D/(Rw))²), exceptional → `mode_cubic` with
  a = 1/(QD) (B + 36w(57a/w)²). B = `baseCost m R w K` = (2704 + 16224·H_m)/(w²RK), C4.77's. The hypotheses
  passed: `s.scales`, `shell_cast` of S ⊆ band, `s.beta`, `s.oneD`, `rfl`, `s.off`, `ho` for `mode_off`; a > 0,
  `Data.radius` (RK·(1/(QD))³ = 1), `s.cubic` for `mode_cubic`. Every one matches the printed signature.
- `three_counts`: #S ≤ 12K² and #(S \ E) ≤ 12K² (`band_le`, `filter_subset`), #E ≤ 525π²D⁵ (`exceptional_card`,
  with 0 < R/N from `div_pos`); each multiplied by a nonnegative factor (positivity of baseCost uses
  `harmonic_nonneg`). Sound. Note: Lean charges the off term to every non-exceptional frequency, exterior ones and
  v = 0 included (the record charges it only to vertex modes); same order K², so harmless.

## 4. The constants (point d) — all exact

- 32448 = 12·2704; 194688 = 12·16224 (`base_part`: 12K²·(2704 + 16224H_m)/(w²RK) = K(32448 + 194688H_m)/(w²R)).
- 6912 = 12·36·16 (`off_part`: 12K²·36w·16D²/(R²w²) = 6912K²D²/(wR²), and K²D² = D⁶D² = K·D⁵ by D³ = K).
- 61406100 = 525·36·57² = 525·36·3249 (`cubic_part`: 525π²D⁵·36w·57²/(Q²D²w²) = 61406100π²D³/(wQ²) = K·61406100π²/(wQ²)).
- RK·(1/(QD))³ = Q³D³/(Q³D³) = 1 (`Data.radius`, with Q > 0, D > 0 from `posQ`, `oneD`).
- Exact checks in `A/consts.out` (integers, and the four identities on 64 rational cases with K = d³, R = q³).
- With D = ∛K, Q = ∛R: K·rate = (32448 + 194688H_m)K/(w²R) + 6912K^(8/3)/(wR²) + 61406100π²K/(wR^(2/3)), as claimed.

## 5. `data_of_short` (point e) — every field supplied

From `Grid` (0 < R, 0 < N, 0 < w, mw = 1/4, Nw ≥ 2, R/N ≤ 1), K ≥ 1 and 24Kw ≤ 1 (β = R/N > 0):
1. w ≤ 1/4: 24w ≤ 24Kw ≤ 1 (indeed w ≤ 1/24). [`hw'`]
2. 24βKw ≤ 1: β·24Kw ≤ β ≤ 1. [`h1`]
3. `Scales` RK/N² ≤ 1/4: (RK/N²)(Nw) = βKw ≤ 1/24 ≤ (1/4)(Nw) as Nw ≥ 2; divide by Nw > 0 (gives 1/48). [`h2`]
4. `Scales` (R/N)·w·16K ≤ 1: 16βKw ≤ 16/24. [`h3`] Other `Scales` fields 0 < R, N, w, K, mw = 1/4, Nw ≥ 2: direct.
5. `beta` R/N ≤ 1: `g.hb`. `cubeK` (root K)³ = K, `cubeR` (root R)³ = R: `root_cube` (K, R ≥ 0).
6. `off`, β side: 24Kw² = (24Kw)w ≤ w ≤ 1, so 24βKw² ≤ β. 1/D side: D = root K ≤ K (`root_le_self`, K ≥ 1), so
   Dw ≤ Kw ≤ 1/24 ≤ 1; then 24βKw²·D = (24βKw)(Dw) ≤ 1, i.e. 24βKw² ≤ 1/D (`le_div_iff₀`, D > 0 by `root_pos`).
7. `cubic`: 96βKw² = 4(24βKw)w ≤ 4w ≤ 1.
Through `Data`: C4.75's `shell_bound` needs 0 < K, 1 ≤ D (`Data.oneD`: D³ = K ≥ 1), D³ = K, 0 < β, β ≤ 1 — all
supplied; `mode_off` needs Scales, Shell, β ≤ 1, D ≥ 1, δ = min(β, 1/D) (rfl), 24βKw² ≤ δ (both sides, item 6);
`mode_cubic` needs Scales, Shell, a = 1/(QD) > 0, RKa³ = 1, 96βKw² ≤ 1; Nw ≥ 2 is in `Scales`. Sound.
**The record's parameters** (in writing, not in Lean). R_* ≤ N: §1 "Then β ≤ b^(−5γi)" (re-derived: R_* = b^(i−m)
≤ b^(i−ci+1), N ≥ b^((1−c+6γ)d) ≥ b^((1−c+6γ)i), so β ≤ b^(1−6γi) ≤ b^(−5γi) since γi ≥ γT ≥ 100). 24Kw ≤ 1 for
every K ≤ 2D: §2.2 "1 ≤ K ≤ 2D" and §1 "Dw ≪ b^(−2γi)" (re-derived: the partition into ⌈b^(m+3γi)/4⌉ equal pieces
gives w ≤ b^(−m−3γi) and mw = 1/4 exactly; D ≤ b^(m+γi) + 1; so Kw ≤ 2Dw ≤ 4b^(−2γi) ≤ 4b^(−200) < 1/24 for b ≥ 2).
Also Nw ≥ 2 ("Nw ≫ 1": Nw ≥ b^((1−2c+3γ)i)/2 with 1 − 2c > 1/2). So `Grid` and 24Kw ≤ 1 hold on the record's whole
range for every dyadic K ≤ 2D, the partial top shell included.

## 6. `short_shell`, `clipped_bound` — proved as stated

`short_shell` = `shell_mass (data_of_short …)`; `shell_mass` = `three_counts` rewritten by the three parts; the cube
roots exist by the intermediate value theorem (`exists_root`, read: b = max(x, 1), 0 ≤ max(x, 0) ≤ b ≤ b³) and are
nonnegative, exact on x ≥ 0, positive on x > 0, monotone, ≤ x for x ≥ 1. `clipped_bound` as in §1. The compile
report: 32 theorems (my count of the sources: 7 + 7 + 8 + 10 = 32), exit 0, no warning, three standard axioms;
its printed statements equal my reading, including `Grid` without an explicit m ≥ 1 (forced by mw = 1/4).

## 7. Against the record's §2.3 (point f; question 7)

Record per shell: K(1 + log(1/w))/(w²R_*) + K^(8/3)/(wR_*²) + K/(wR_*^(2/3)) (≪). Lean: the same three monomials in
K, w, R_*, with explicit constants 32448 + 194688·H_m, 6912, 61406100π². H_m ≤ 1 + ln m = 1 + ln(1/(4w)) <
1 + ln(1/w): no loss beyond the harmonic factor, in K, w, R_* or m. Differences:
- explicit constant: all three terms; H_m for 1 + log(1/w);
- wider: any integer K ≥ 1 (not only dyadic, not only K ≤ 2D), any subset S, any real ξ (the record 0 ≤ ξ < 1),
  any real R, N; the inclusive cutoff L arbitrary;
- narrower: the explicit hypotheses mw = 1/4, Nw ≥ 2, R ≤ N, 24Kw ≤ 1 in place of the record's o(·) relations
  (met by the record, §5); the off term charged to all non-exceptional frequencies (same order);
- Lean's D = ∛K is local and is not the record's cutoff D (the notes say so); Lean's m is the number of pieces.
No error.

## 8. Size (point g)

Trivially mass ≤ #S ≤ 12K² − 4K (ΣP_i = 1, |S_i| ≤ 1). K·rate < 12K² needs rate < 12K; the most favourable case is
24Kw = 1 (m = 6K); the cubic term alone needs R^(2/3) > 2·61406100π², R > 4.22·10^13 for every K, and the first
term R ≳ 10^7·K·log K for large K. Smallest R (`A/consts.out`): 4.22·10^13 for K ≤ 2^8, 5.42·10^13 at K = 2^16,
2.36·10^14 at 2^20, 3.11·10^20 at 2^40. Since R ≤ N, a grid on I then has at least 10^13 samples: no reachable size
has content. In the record's regime (R_* = b^r, b large) the bound is below 12K² (its exponents in §2.3). Room, not a
defect.

## 9. My computations (question 6, and the claim's direct weighted calculation)

- **Direct weighted calculation** (`A/mass.py` → `A/mass.out`, M4): the printed definitions rebuilt (windows
  [⌈Nx − ξ⌉, ⌈N(x + w) − ξ⌉), P_i over #I, S_i over #J_i), grid, cuts and hypotheses (`Grid`, 24Kw ≤ 1) exact in
  rationals, phases Rt², Rt³ reduced exactly, e(x) by decimal Taylor series at 60 digits (each value and each sum in
  error below 10^−45; outputs printed to 12 digits). 54 cases: K = 1, 2, 3, m ∈ {6K, 6K + 1} (24Kw = 1 and just below),
  N ∈ {8m (Nw = 2), 10m + 1/3, 9m}, ξ ∈ {0, 7/11, −5/3}, β ∈ {1/16, 1/2, 1}, full bands. Both orders of summation
  agree (to 10^−45); every case: mass ≤ #band, mass ≤ the right side of `split_bound` (with the exact exceptional
  count) ≤ K·rate; three_counts = K·rate to 10^−40. Largest mass/#band 0.921, mass/split 1.14·10^−6, mass/(K·rate)
  9.6·10^−9: the bound is tested for its bookkeeping only, never sharply (point g).

- Contributed controls (`check.py`, read, not run) reproduced with my own code, number by number: 48,000 signed
  pairs over 25 shell-β combinations, 420 with v = 0, 240 vertex endpoints, 8 exact hits on the distance boundary,
  3 cases with Kβ³ = 1 (`A/sets.out`, "control-25"); 20 grids, 4,800 modes, 455,704 sample-mode pairs, 200 subsets
  of which 40 empty (`A/control_counts.out`, from its stated grid choices). Its floating sums were not re-run as such.

## 10. Questions 1 to 9 (in brief)

1. End statements `split_bound`, `three_counts`, `shell_mass`, `short_shell`, `clipped_bound` and `exception_iff`,
   `exceptional_card`, `band_card`, `shell_cast`, `data_of_short`: proved as stated (reading every line, given C4.75,
   C4.77). 2. Same object: phase R(ut² + vt³) with e(x) = exp(2πix) (C4.72 `phase`, `wave`), grid (j + ξ)/N, P_i over
   all of I and S_i over its own piece (C4.77 `weight`, `average`), the shell as in §1, v ≠ 0 and the closed vertex
   interval, (3) with ≤ and radius 2·min(β, K^(−1/3)). 3. Hypotheses of `short_shell` as printed: `Grid m R N w`,
   0 < K, 24Kw ≤ 1, S ⊆ band K, any ξ; they hold together (e.g. K = 1, m = 6, w = 1/24, N = 48, R = 3, my runs)
   and on the record's range (§5). 4. Constants: §4. 5. Rules of claim 285: below. 6. Controls: §9. 7. Differences: §7.
   8. Recordable sentence: below. 9. Nothing stops the recording.

**Rules of claim 285**, one by one: (i) the same integer pairs, sign and vertex conventions and ≤ in (3), v = 0, the
two endpoints, both sides of β = K^(−1/3) and equality, shell boundary frequencies: met (§2, by definitions and by
enumeration). (ii) The same shifted-grid probabilities as (2): met (C4.77's `weight`). (iii) Empty and truncated sets
with an inclusive cutoff: met (`clipped`, any subset; §1). (iv) Small exact enumerations against a direct weighted
calculation: met by the contribution in floating point and by my decimal run (§9). (v) No surviving norm or sign
mismatch, no finite assumption incompatible with the record (§5), no loss beyond the harmonic factor (§7): met.
(vi) No claim of the dyadic sum, a threshold, the transfer or a conjecture result: met (notes, last paragraph).

## 11. Dependence (C4.72 to C4.77)

Used directly: C4.77 `mode_off`, `mode_cubic`, `Scales`, `Shell`, `Vertex`, `weight`, `start`, `energy`,
`harmonic`, `baseCost`, `harmonic_nonneg`; C4.76 definitions `Resonance`, `argument`, `center`, `average`, `window`
(and through `mode_off`/`mode_cubic` its `near_off`, `near_cubic`); C4.75 `Resonant`, `center`, `shell_bound`,
`box_size`; C4.74 definitions `Near`, `vertex` (unfolded in `exception_iff`), and `vertex_count` through
`shell_bound`; C4.73 `grid_sum` (through C4.76, C4.77) and `second_derivative` (through C4.74); C4.72 `wave`,
`phase`, `shifted_grid`, `first_difference` (through C4.76). Without C4.75: the set facts, `by_frequency`,
`separate`, `split_bound` stand; `exceptional_card`, `three_counts`, `shell_mass`, `short_shell`, `clipped_bound`
fall (and `box_card` needs C4.75's `box_size`, a counting lemma). Without C4.77: `split_bound` and all after it fall;
the set facts, `exception_iff` (definitions only), `exceptional_card`, `data_of_short` (its `Scales` is a structure
of C4.77) stand in content.

## 12. The sentence the record may state

Given C4.75 and C4.77 (and through them C4.72 to C4.76), and a clean compile: for integers K ≥ 1, m ≥ 1 and reals
R, N, w > 0 with mw = 1/4, Nw ≥ 2, R ≤ N and 24Kw ≤ 1, for every subset S of the integer pairs with K ≤ max(|u|, |v|)
< 2K (all signs, the axes, v = 0) and every real shift ξ, Σ_{i<m} P_i Σ_{(u,v)∈S} |S_i(u, v)|² ≤ (32448 +
194688·H_m)K/(w²R) + 6912K^(8/3)/(wR²) + 61406100π²K/(wR^(2/3)), with P_i, S_i the weights and means of C4.77; the
same for the band cut at any inclusive height L. That the record's parameters meet the hypotheses is in writing
(§5), not in Lean. **Must not state:** the sum over the dyadic scales, (2), (1), (5), the transfer estimate, a
threshold, the parameter conditions in Lean, a bound with content at a computable size, anything on conjecture 4
beyond "open".

## 13. Scan, machines, breaches

Rule-5 scan over the four modules: no hits (mine and the compile report's). Nothing suspicious in the notes, the
Lean files, `check.py` or `reproduce.sh` (the latter offers `lake exe cache get` under GET_CACHE; not run).
Lean not compiled by me. ivory: three scripts of under a second each (`timeout 20`, `nice -n 19`), nothing under
`/tmp`; M4: one detached run (`sets.py 40` then `mass.py`, nice 19, address-space limit in-script) after a busy
count of 1, started 20:25:38 UTC, finished within a minute, one look, outputs copied here, no error output. No rule
breach of mine that I know of.
