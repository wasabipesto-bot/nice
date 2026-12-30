# Pull request 288 (`dyadic-energy`, claim 287): check B

Referee B, method B (objects rebuilt from the record with my own programs; exact rationals; exponentials at 70
digits). Lean not compiled by me. Files: `contrib-checks/pr288/B/` (`FIRST.md` written 20:22 UTC before the
contributed argument was read beyond its statement; `partition.py`, `sums.py`, `energy.py`, `controls.py` and
their `.out` files). Report written 20:31 UTC.

## Verdict

**PROVED AS STATED, given pull request 286's `short_shell`** (every end statement holds on every case computed;
no error, no gap, no counterexample, no hypothesis that nothing satisfies). The partition, the geometric sum and
the harmonic bound stand on their own; `piece_bound`, `dyadic_sum`, `subset_sum`, `full_sum`, `log_bound` and
`twice_cutoff` stand only with 286's `short_shell` (merged, not refereed, not recorded). The left side of
`twice_cutoff` is the left side of display (2) of the record exactly; the right side of (2), ≪ b^(−10γi), is NOT
given (see Q8). Conjecture 4 is open; nothing here bears on it beyond that.

First: no error, no gap, no counterexample. Differences from the record are all of kind "explicit constant",
"narrower" or "wider" (Q7); one notational clash (the letter m) and one point the record leaves open in writing
(the right side of (2)) are below.

## What I rebuilt and ran (all mine; the contributed scripts read, not run)

- `partition.py` (M4): for every L = 0..300, every lattice point of [−L−3, L+3]², the record's set
  {0 < max(|u|,|v|) ≤ L} against `frequencies L` built from the printed definitions (box K = [−(K−1), K−1]²,
  band K = box 2K \ box K, depth, piece, clipped, coordinate tests only), membership in every band j < depth L + 2.
  37,459,149 lattice points visited; output `partition.out`.
- `sums.py` (M4): `band_sum`, `band_sum_le` exactly for L = 0..10⁶; H_m ≤ depth m exactly (fractions) for
  m = 0..4096 and as a rigorous upper bound (40 digits, every rounding upward) for m = 1..2²⁰; the cost of the root
  argument at 50 digits for L = 1..10⁵; the mutants. Output `sums.out`.
- `energy.py` (M4): display (2)'s left side computed directly on 39 shifted grids (L ∈ {0,1,2,3,4,5,7,8,9,15,16,17}
  × three grids, plus L = 6, 8, 12 with 48Dw = 1 exactly): exact rational samples, cuts, counts, weights and phases
  (reduced mod 1 exactly), e(x) by Taylor series at 70 digits with π by Machin; error of each mass below 10⁻⁶⁰
  (the bound is derived in the script's header; a re-run at 90 digits differs by nothing in the 25 printed decimals on the 18 grids re-run (`energy90.out`)). The shells are indexed by
  my own j = bitlength(h) − 1. Output `energy.out`; 26 of the 39 grids have unequal weights; per-J counts 2 or 3.
- `controls.py` (ivory, < 1 s): the contributed control counts.

## Point (a): the partition

For every L = 0..300 (`partition.out`): the record's set equals `frequencies L` at every point of
[−L−3, L+3]² (origin excluded, all four sign quadrants, both axes, the inclusive top ring); every frequency lies in
exactly one band 2^j and that j is < depth L (no frequency in a band j ≥ depth L); `piece_full` (piece of the full
set = band 2^j clipped at height ≤ L) holds for every j < depth L + 2; counts exact: #frequencies = (2L+1)² − 1,
every lower band 12K² − 4K, the top band (2L+1)² − (2K−1)². Degenerate cases: L = 0: empty, depth 0, no band;
L = 1: one band, 8 pairs; L = 2: band 2 clipped to height 2 (16 pairs); L = 3: band 2 whole (40); at L = 2^k
(k ≤ 8) the top band holds height L only, 8L pairs (e.g. L = 256: 2048); at 2^k − 1 the top band is whole, at
2^k + 1 it holds two heights (e.g. L = 257: 4104). **The partition: confirmed, no failure, L up to 300.**
**The clipped top shell: confirmed** (charged at its own K = 2^(depth L − 1) ≤ L).

## Point (b): `piece_bound`

For j < depth L: `scale_le` gives 2^j ≤ L (checked: 2^(n−1) ≤ L < 2^n for every L ≤ 10⁶); `short_at` gives
24·2^j·w ≤ 1 from 24Lw ≤ 1 and w > 0. 286's `short_shell` is applied with exactly: `Grid m R N w` (unchanged),
0 < 2^j, 24·2^j·w ≤ 1, `piece S j ⊆ band (2^j)` (from the filter), any ξ; it returns
mass ≤ 2^j·rate(m, R, w, ∛(2^j), ∛R). `cost_mono` (286's `rate_mono` with `root_le`, needing R > 0, w > 0, ∛(2^j) ≥ 0)
raises ∛(2^j) to ∛L; only the middle term 6912·D⁵/(wR²) moves. The last, partial shell is charged with its own
K = 2^(depth L − 1) ≤ L, never with 2L. Room of the root step in the middle term,
Σ_{j<n} 2^j·2^(5j/3) / ((2^n − 1)·L^(5/3)): between 0.1869 (L = 2^k − 1, minimum at L = 65535) and 1 (L = 1), over L = 1..10⁵; the first and third terms are constant in K and lose nothing.
On the grids, every shell sum is below 286's own per-shell bound and below 2^j·rate(∛L) (largest ratio 1.58·10⁻⁸, at L = 15, m = 90, N = 720, ξ = 0, β = 1).

## Point (c): `band_sum`, `band_sum_le`

Σ_{j<depth L} 2^j = 2^(depth L) − 1 and 2^(depth L) − 1 ≤ 2L exactly for every L = 0..10⁶ (`sums.out`), no
factor that counts the scales. Tight: 2^(depth L) − 1 = 2L − 1 exactly at the powers of two (all 20 up to 10⁶)
and at L = 1; equality with 2L only at L = 0 (0 = 0); the least slack for L > 0 is 1. **Confirmed.**

## Point (d): `harmonic_log`

H_m ≤ depth m exactly (fractions) for m = 0..4096 and by a directed-rounding upper bound for m = 1..2²⁰;
H_(2^j − 1) ≤ j exactly for j ≤ 12. Equality only at m = 0 and m = 1; the least gap for m ≥ 2 is 1/6 at m = 3;
the gap grows like (1/ln 2 − 1)·ln m (3.1 at m = 4095). Against the record's 1 + log(1/w) = 1 + ln(4m): depth m
is 3, 5, 7, 11, 20 against 4.18, 5.56, 6.95, 9.32, 16.2 at m = 6, 24, 96, 1024, 10⁶: the same order, a factor
at most 1/ln 2 asymptotically. **Confirmed.**

## Point (e): `twice_cutoff` against display (2)

Left side: `mass m R N ξ w (frequencies (2D))` = Σ_{i<m} P_i Σ_{0<max(|u|,|v|)≤2D} |S_i(u,v)|² with P_i =
#{j : t_j ∈ J_i}/#{j : t_j ∈ I} and S_i the mean of e(R(ut² + vt³)) over J_i's own samples (C4.77's `weight`,
`average`, `window` = the j with x ≤ (j+ξ)/N < x + w). This is (2)'s left side term for term: the same max-norm
set, origin excluded, cutoff inclusive at 2D; Pr(J) is the share of I's grid points in J; S_J(k) the mean over
J's grid points of e(k·z(t)), and for integer k, e(k·z(t)) = e(R_*(ut² + vt³)) (the torus reduction is invisible);
no other normalising factor; the order of the two sums is (2)'s. Lean's D is any natural number; the record's
D = ⌈b^(m+γi)⌉ is one, so it may be the record's D. Lean's R is any 0 < R ≤ N (the record's R_* = b^r); ξ any real
(record 0 ≤ ξ < 1: wider); m is the number of intervals (the record's own m = ⌊ci⌋ is a different letter).
Right side: upper(m, 2D, R, w) = 4D·[(32448 + 194688·depth m)/(w²R) + 6912·(2D)^(5/3)/(wR²) + 61406100π²/(wR^(2/3))],
i.e. 2·K·C(K) at K = 2D with the record's three terms K(1 + log(1/w))/(w²R_*), K^(8/3)/(wR_*²), K/(wR_*^(2/3)): the
same orders in D, w, R_* and m, the logarithm as depth m ≤ log₂(1/w) − 1 (with m = 1/(4w)), no extra factor.
**What of (2) is not given:** its right side. Putting R_* = b^r, w ≍ b^(−m−3γi), D = ⌈b^(m+γi)⌉ into the three
terms, the three exponents 4c − 1 + 7γ, (17c − 6)/3 + 17γ/3, (8c − 2)/3 + 4γ, each below −20γ, absorbing depth m
and the constants (32448, 194688, 6912, 61406100π²) for large b, and the derivation of the hypotheses below from the
record's parameters: all in writing only (the last paragraph of the record's §2.3), not in this pull request.
Hypotheses for large b, in writing (record §1, "Then β ≤ b^(−5γi), Nw ≫ 1 and Dw ≪ b^(−2γi)" and "Partition I into
⌈|I|b^(m+3γi)⌉ equal half-open intervals of length w"): R ≤ N from β ≤ b^(−5γi) < 1; mw = 1/4 from the equal
partition (w is then 1/(4·count), compatible with w ≍ b^(−m−3γi)); Nw ≥ 2 from N ≥ b^((1−c+6γ)d), i ≤ d, m ≤ ci:
Nw ≫ b^((1−2c+3γ)d) → ∞; 48Dw ≤ 1 from Dw ≪ b^(−2γi) with i ≥ T. Each needs b large; none is in Lean.

## Point (f): dependence on 286 and on C4.72 to C4.77

Used from 286 (`Lumen.ShellEnergy`): definitions `height`, `box`, `band`, `clipped`, `mass`, `rate`, `root`,
`Grid` (fields `hr`, `hw` used directly; the whole structure passed to `short_shell`); theorems `mem_box`,
`mem_band`, `mem_clipped`, `by_frequency`, `root_nonneg`, `root_le`, `rate_mono`, `rate_nonneg`, `short_shell`
(hypotheses as in (b)). Through these, C4.77's `weight`, `average` (C4.76's `window`, `term`, `sample`), `energy`,
`harmonic`, `reciprocal`, `harmonic_nonneg`, and C4.72's `wave`, `phase`. `short_shell` rests on 286's
`data_of_short`, `shell_mass`, `three_counts`, `exception_iff`, `exceptional_card` and through them on C4.75's
`shell_bound`, C4.77's `mode_off`, `mode_cubic`, C4.76's `near_off`, `near_cubic`, C4.73's `grid_sum`, C4.72, C4.74.
**Without 286's theorems** (its definitions kept): `mem_frequencies`, `nonzero`, `axes`, `scale_le`, `cutoff_lt`,
`position`, `piece_full`, `cover`, `ordered`, `disjoint`, `partition`, `mass_partition`, `mass_clipped` (these use
only the membership lemmas and `by_frequency`, an exchange of two finite sums), `short_at`, `cost_mono`,
`band_sum`, `band_sum_le`, `harmonic_mono`, `block_le`, `harmonic_power`, `harmonic_log` stand.
**Falls with `short_shell`:** `piece_bound`, `dyadic_sum`, `subset_sum`, `full_sum`, `log_bound`, `twice_cutoff`.

## The nine questions

**Q1 (each end statement).** B: every end statement holds on every case computed. `cover`, `disjoint`, `partition`, `piece_full`,
`mem_frequencies`, `position`: every L ≤ 300, every point of [−L−3, L+3]². `mass_partition`, `mass_clipped`:
the direct sum minus the sum of the shell sums at most 1.5·10⁻⁶⁶ on 39 grids (also 7·10⁻⁶⁷ on an asymmetric
subset). `band_sum`, `band_sum_le`: every L ≤ 10⁶, exact. `harmonic_log`: m ≤ 4096 exact, m ≤ 2²⁰ rigorous.
`piece_bound`, `dyadic_sum`, `subset_sum`, `full_sum`, `log_bound`, `twice_cutoff` (the last on the 18 grids
with L even, incl. three with 48Dw = 1, ξ = 1500.5, β = 1/1000): hold on all 39 grids, given 286. Largest ratios
of a computed sum to a bound: per shell to 286's `short_shell` 1.58·10⁻⁸ and to `piece_bound` 1.58·10⁻⁸ (L = 15,
m = 90, edge grid); to `dyadic_sum` 1.10·10⁻⁸ (same grid); to `full_sum`/`subset_sum` 5.90·10⁻⁹ and to
`upper` (`log_bound`, `twice_cutoff`) 5.76·10⁻⁹ (L = 17, m = 102, N = 816, ξ = 0, β = 1). Precision: 70 digits,
error of each mass < 10⁻⁶⁰ (rigorous count in `energy.py`), 90-digit re-run identical. **The bounds sit eight orders
above the sums at every reachable size (the trivial bound #S is below them too), so the numerical test of the
inequalities is weak; what is tested sharply is the exact identity of the partition and the exact algebra of the
geometric and harmonic sums.** Proofs of the Lean files read line by line (they are short): no step I could not
follow; no `sorry`, no hit of the rule-5 tokens. The compile report (`compile-2026-12-30d/REPORT.md`, 288 section, and
`logs/Check288.log`), read after my verdicts were formed: three modules exit 0, 27 theorems on the three standard
axioms; its printed statements and its list of uses of 286 agree with my reading; no difference.

**Q2 (the record's object).** Same phase e(R(ut² + vt³)) with e(x) = exp(2πix); same grid (j + ξ)/N and half-open
I and J_i; same set (max-norm, 0 < height ≤ L inclusive, all signs, axes; within it each shell closed below, open
above, the top one clipped at L); P_i normalised by I's count, S_i by J_i's own count. The vertex, v ≠ 0 and (3)
do not occur in 288 (they are inside 286's `short_shell`).

**Q3 (hypotheses as Lean prints them).** `dyadic_sum`, `subset_sum`, `log_bound`: `Grid m R N w` (0 < R, 0 < N,
0 < w, m·w = 1/4, 2 ≤ N·w, R/N ≤ 1), 24·L·w ≤ 1, S ⊆ frequencies L, any ξ; `full_sum`: the same with
S = frequencies L; `twice_cutoff`: `Grid`, any D : ℕ, 48·D·w ≤ 1, any ξ; `piece_bound`: `Grid`, 24Lw ≤ 1,
j < depth L. They hold together (my grids: m = 6L, w = 1/(24L), N = 8m, R = N meets all of them with equality).
The record's parameters meet them for large b: Point (e).

**Q4 (constants, mutants).** The constants are 286's; 288 adds only 2^depth − 1, 2L and depth m. Mutants (all fail where they must):
origin included: covered by no band at every L = 0..300; adds exactly Σ P_i = 1 to the mass (to 3·10⁻⁶⁹).
Height < L: loses the 8L top-ring pairs at every L ≥ 1 (e.g. 67.7 of a mass of 610.6 at L = 17, m = 102). Depth without "+1":
loses the top band at every L ≥ 1. Bands closed above: double counting at every L ≥ 2 (mass +117.8 at the same grid).
2^depth − 2: fails at every L ≤ 10⁶ (the sum is exactly 2^depth − 1). 2L → L: fails at every L not of the form
2^k − 1 (first L = 2). H_m ≤ depth m − 1: fails at m = 0..7, 11..15, 31 (no other m ≤ 4096). 24(L/2)w ≤ 1 with
w = 1/(12L): the top shell lacks 24Kw ≤ 1 at every L = 1..10⁶ (K = 2^(depth−1) > L/2 always). Room, not a pass:
the root step (rate at ∛(2^j) summed exactly) keeps between 0.187 and 1 of the stated middle term; the factor
2L/(2^depth − 1) ∈ (1, 2]; and the whole bound is 10⁸ above the sums.

**Q5 (the rules of claim 287).** Rule by rule (issue 287): exact coverage and disjointness with zero excluded, both signs, axes, L = 0, 1, powers
of two and their neighbours, inclusive top frequency: met (Lean statements; my enumeration). Same half-open
shifted-grid weights and normalisation: met (286's `mass` = C4.77's `weight` and `average`). Finite hypotheses
on lower shells: met (`short_at`; `Grid` unchanged). No factor counting the scales: met. Last shell charged only
at a permitted scale (2^(depth L − 1) ≤ L): met. Partitions tested against direct enumeration and full weighted
sum evaluated independently on small shifted grids: done by me (and in floating point by the contributor). No
lost endpoint, no incompatible scale assumption, no extra logarithmic or power loss (depth m is the record's log
with base 2): met. Ends at a finite bound in L, R_*, w and m; the base-dependent saving, the transfer and the
conjecture left separate: met, and the notes say so.

**Q6 (the contributed controls).** `check.py` read, not run (floating point; its full-sum second route is a
Dirichlet-kernel expansion over sample pairs). Its four counts reproduced by my own counting code from the grid
choices it states (`controls.out`): 30 cutoffs up to 257, 1,058,024 frequency occurrences; 39 grids, 26 with
unequal weights; 117 selections; 2,540,432 sample-mode pairs. Its agreement "within 10⁻⁸" is replaced here by
agreement of the direct sum with the sum of the shell sums within 1.5·10⁻⁶⁶ at 70 digits. Nothing else in it to
reproduce; its upper bounds are floats and, as it says, supply no proof input.

**Q7 (differences from the recorded text).**
- (2)'s cutoff 2D exactly, while §2.2 lets the shells run to K = 2D (heights to 4D − 1): narrower, and exactly (2).
- "≪" of §2.3 made explicit: 2L·C(L) with the record's K·C(K) at K = L, i.e. a factor 2 from the geometric sum
  (2^depth − 1 ≤ 2L − 1): explicit constant.
- 1 + log(1/w) replaced by depth m = 1 + ⌊log₂ m⌋ ≤ log₂(1/w) − 1: explicit constant (base-2 logarithm).
- Finite hypotheses 24Lw ≤ 1 (48Dw ≤ 1), Nw ≥ 2, R ≤ N, mw = 1/4 in place of the record's asymptotic sentences:
  explicit constant; 24Lw ≤ 1 is stronger than the top shell needs (24·2^(n−1)·w ≤ 1) by a factor L/2^(n−1) < 2:
  narrower, harmless.
- ξ any real, N, R any positive reals: wider.
- The right side ≪ b^(−10γi) of (2): not given (Point (e)).
- Letters: Lean's m = the record's number of intervals, not the record's m = ⌊ci⌋; Lean's R = R_*.

**Q8 (the sentence the record may state).** "For integers m, L ≥ 0 and reals R, N, w with 0 < R ≤ N, mw = 1/4,
Nw ≥ 2 and 24Lw ≤ 1, any shift ξ and any set S of integer pairs with 0 < max(|u|,|v|) ≤ L, the weighted mean
square Σ_i P_i Σ_S |S_i(u,v)|² of C4.37 (2) (C4.77's weights and means) is at most (2^(1+⌊log₂L⌋) − 1)·C(L, H_m)
≤ 2L·C(L, H_m) ≤ 2L·C(L, 1 + ⌊log₂ m⌋), C(x, h) = (32448 + 194688h)/(w²R) + 6912x^(5/3)/(wR²) + 61406100π²/(wR^(2/3));
at L = 2D under 48Dw ≤ 1 this bounds the left side of (2) exactly; proved in Lean given pull request 286's
`short_shell`." It must NOT state: that (2) is proved (its right side ≪ b^(−10γi), the parameter derivation and
the thresholds stay written); anything about 286 as checked; the transfer estimate; anything on conjecture 4
beyond "open".

**Q9 (anything that should stop the recording).** Nothing in 288 itself. One condition: its six bounds rest on 286's `short_shell`, which is merged and NOT
refereed by me; the record must not state them unconditionally before 286 is recorded. Suspicious content: none
(the notes ask the reader to `git fetch` and offer `lake exe cache get` under a variable; not done, not needed).

## Rule breaches of my own

None that I know of. My scripts ran on ivory only as smoke tests of under two seconds (niced, `timeout 20`,
no ionice and no ulimit in the wrapper of the brief's rule 2). On the M4: one process at a time, busy count read
before each start (0, 1, 1, 1). Several clock readings while the first run was pending, before I handed back.
Empty error files on the M4 deleted, not copied. Nothing of mine left running on ivory or the M4.
