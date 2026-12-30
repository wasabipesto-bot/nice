# Pull request 288 (`contrib/lumen/dyadic-energy/`, claim 287): referee A

Written 2026-12-30 20:27 UTC (from `date -u`). Method A: the three Lean modules (DEPartition 100, DESum 75, DEBound 65 lines) read in full as
statements and followed line by line; NOTES.md, check.py and reproduce.sh read, not run; the statements and
definitions of 286 that 288 uses read in `shell-energy/SE*.lean` (286 itself not refereed by me). `FIRST.md`
was written from the record (TRANSFER.md §§1 to 2.3, C4.37) before the proofs were read. **Lean not compiled by
me.** Own programs and outputs: `pr288/A/` (partition.py, harmonic_rate.py, weighted.py, counts.py and their
`.out`; all run on ivory under `nice -n 19 ionice -c3 timeout 20`, each under 3 s; nothing on the M4).

## Verdict

**PROVED AS STATED, given 286** (every end statement, by reading; no error, no gap, no counterexample). The
left side of `twice_cutoff` is exactly the left side of display (2) of C4.37 (same set, inclusive cutoff 2D,
origin excluded, same weights Pr(J), same means S_J(k), same phase, no extra factor), for the record's D and
any shift. The right side of (2) (≪ b^(−10γi)) is NOT given: the derivation of `Grid` and 48Dw ≤ 1 from the
record's parameters, the substitution of the parameters into `upper`, the exponent arithmetic and the
absorption of d(m) and the constants remain written only. Nothing found that should stop the recording.

## Statement that may be recorded

Given 286 (`short_shell`) and through it C4.72 to C4.77: for natural m, D, reals R, N, w with R, N, w > 0,
mw = 1/4, Nw ≥ 2, R ≤ N and 48Dw ≤ 1, and any real shift ξ, with I = [1/2, 3/4) cut into the m half-open J_i of
length w, P_i = #{j: (j+ξ)/N ∈ J_i}/#{j: (j+ξ)/N ∈ I} and S_i(u, v) the mean of e(R(ut² + vt³)) over the grid
points of J_i:
Σ_{i<m} P_i Σ_{(u,v)∈Z², 0<max(|u|,|v|)≤2D} |S_i(u,v)|² ≤ 4D·[(32448 + 194688·d(m))/(w²R) + 6912(2D)^(5/3)/(wR²)
+ 61406100π²/(wR^(2/3))], d(m) = 1 + ⌊log₂ m⌋ (d(0) = 0). More generally (`dyadic_sum`, `subset_sum`,
`log_bound`), under 24Lw ≤ 1 the same mass over any S ⊆ {0 < height ≤ L} is ≤ (2^(d(L)) − 1)·rate(∛L) ≤
2L·rate(∛L) ≤ upper(m, L, R, w), with rate the coefficient of 286 (H_m in the first term).

## Per point of the assignment

**(a) The partition — sound.** `frequencies L` = box(L+1) (pairs with height < L+1) filtered by height > 0:
exactly {0 < max(|u|,|v|) ≤ L}, all signs, both axes (`axes` proves (L,0), (0,−L) in it), origin out (`nonzero`).
`depth L` = 0 at 0, else ⌊log₂ L⌋ + 1, so 2^(d−1) ≤ L < 2^d (`scale_le`, `cutoff_lt`). `position`: for h =
height > 0, j = ⌊log₂ h⌋ gives 2^j ≤ h < 2^(j+1) and j ≤ ⌊log₂ L⌋ < d(L). `ordered`/`disjoint`: band 2^i ends
below 2^(i+1) ≤ 2^j, half-open above, so distinct pieces are disjoint for ANY S. `cover`: any S ⊆ frequencies L
is the union. `partition`: sum_biUnion. `piece_full`: piece of the full set at j = {2^j ≤ h < 2^(j+1), h ≤ L}
= `clipped (2^j) L` for every j (empty for j ≥ d(L) on both sides). Re-derived by hand; enumerated
(partition.out) for L = 0..40, 63, 64, 65, 127, 128, 129 against the punctured square, every pair in exactly
one band j < d(L), piece = clipped for j < d(L) + 3. L = 0: no bands, empty set; L = 1: one band, 8 pairs;
L = 2^k: the top band holds only height L (8L pairs: 32 at L = 4, 512 at 64, 1024 at 128), kept by the
inclusive cutoff; L = 2^k − 1 and 2^k + 1 behave as expected (top band 176 pairs at 7, 136 at 9).

**(b) `piece_bound` — sound.** For j < d(L): K = 2^j ≤ L (`scale_le`), so 24·2^j·w ≤ 24Lw ≤ 1 (`short_at`, uses
w > 0 from `Grid`). It applies 286's `short_shell` with that K and exactly these hypotheses: `Grid m R N w`
(R, N, w > 0, mw = 1/4, Nw ≥ 2, R/N ≤ 1), 0 < 2^j, 24·2^j·w ≤ 1, `piece S j ⊆ band (2^j)` (by the filter),
any ξ; result mass ≤ 2^j·rate(m, R, w, ∛(2^j), ∛R). Then `cost_mono`: rate is monotone in its D slot only
through D⁵ (286's `rate_mono`, D ≥ 0) and ∛ is monotone (`root_le`), so rate(∛2^j) ≤ rate(∛L). Last shell:
charged with K = 2^(d−1) ≤ L, never 2L or 2^d; its hypothesis is implied by 24Lw ≤ 1 (indeed only
24·2^(d−1)·w ≤ 1 is needed). Cost of the monotonicity, middle term only: Σ_j 2^j·L^(5/3) = (2^d − 1)L^(5/3)
against the exact Σ_j 2^(8j/3); ratio < 2^(8/3) − 1 ≈ 5.35 (max 5.346 over L ≤ 4096, at L = 2^k − 1); with 2L
in place of 2^d − 1, at most 2(2^(8/3) − 1) ≈ 10.70 (max 10.692). A constant, not an order: still L^(8/3).

**(c) `band_sum`, `band_sum_le` — sound.** Σ_{j<d} 2^j = 2^d − 1 in ℝ (geom_sum_mul with x − 1 = 1). For L = 0
both sides 0; for L ≥ 1, 2^d − 1 = 2·2^⌊log₂L⌋ − 1 ≤ 2L − 1, equality exactly at powers of two (checked for
every L ≤ 2^20, integers). No factor counting the scales: the rate is common to all pieces and factored out;
the sum of the radii, not their number, appears. First and third terms: loss 2L/(2^d − 1) ≤ 2.

**(d) `harmonic_log` — sound.** `block_le`: H_(2n−1) − H_(n−1) = Σ_{k=n}^{2n−1} 1/k ≤ n·(1/n) = 1;
`harmonic_power`: H_(2^j−1) ≤ j by induction (2^(j+1) − 1 = (2^j − 1) + 2^j); `harmonic_log`: m ≤ 2^(d(m)) − 1
and H monotone, so H_m ≤ d(m). Exact (harmonic_rate.out): H_m ≤ d(m) for m ≤ 1200, equality only at m = 0, 1;
smallest room for m ≥ 2 is 1/6 (m = 3). Orders: the record has 1 + log(1/w) = 1 + ln(4m); d(m) ≤ 1 + log₂ m,
the same order (factor ≤ 1/ln 2 ≈ 1.44).

**(e) `twice_cutoff` against display (2) — the left side is exact.** (2): Σ_J Pr(J) Σ_{0<|k|_∞≤2D} |S_J(k)|².
- Set: `frequencies (2D)` = Z² ∩ {0 < max(|u|,|v|) ≤ 2D}: max-norm, inclusive, origin excluded. Same.
- Weights: `weight` = (grid points in J_i)/(grid points in I), the record's Pr(J) for a uniform grid point of I
  (TRANSFER §1). Means: `average` = mean of e(R(ut² + vt³)) over the grid points of J_i (`window` = j with
  x ≤ (j+ξ)/N < x + w, read in NVWindow.lean), the record's S_J(k) = E_{t∈J} e(k·z(t)); z(t) = R_*P(t) mod 1
  and k integer, so the unreduced real phase gives the same value (spot-checked in weighted.py). No missing or
  extra normalising factor; `wave x` = exp(2πix).
- Intervals: the record's ⌈|I|b^(m+3γi)⌉ equal half-open intervals of length w tile I, i.e. Lean's m·w = 1/4
  with m = that count. R = R_*. The record's D = ⌈b^(m+γi)⌉ is a natural number: Lean's D (any natural) is it.
- Shift: the record's 0 ≤ ξ < 1; Lean any real ξ (wider).
- Direct evaluation (weighted.out): on 12 small shifted grids (D = 0..3, β ∈ {3/5, 1/7, 1}, ξ ∈ {5/9, −1500,
  0}, 6 with unequal weights), the left side of (2) computed from the record's definitions equals the sum over
  the clipped shells (difference < 1e-9), each shell ≤ K·rate(∛K) ≤ K·rate(∛L), total ≤ upper.
- **What (2) asserts that this does not give:** its right side, ≪ b^(−10γi) uniformly in ξ, N, Z for
  T ≤ i ≤ d and b large. Missing, all written in the record and not in Lean: (i) `Grid` and 48Dw ≤ 1 from the
  record's parameters (R_* ≤ N from "β ≤ b^(−5γi)"; Nw ≥ 2 from "Nw ≫ 1", i.e. N ≥ b^((1−c+6γ)d) and
  w ≥ b^(−m−3γi)/2, giving Nw ≥ b^((1−2c+3γ)d)/2; 48Dw ≤ 1 from "Dw ≪ b^(−2γi)", here Dw ≤ 2b^(−2γi), so
  b^(2γi) ≥ 96 suffices); (ii) the substitution into `upper(m, 2D, R_*, w)`; (iii) the three exponents (I
  recomputed them exactly: 4c − 1 + 7γ, (17c − 6)/3 + 17γ/3, (8c − 2)/3 + 4γ, each < −20γ whenever 100γ <
  min(c, 1 − 4c), no failure on a rational grid of 24,751 points (c, γ); m = ⌊ci⌋ ≤ ci only helps since every
  coefficient of m is positive); (iv) the absorption of d(m) ≤ 1 + i·log₂ b and of the constants (≤ 6.1·10^8,
  times 4D) into the margin b^(−10γi).
- **Orders:** with L = 2D, `upper` = 4D(32448 + 194688d(m))/(w²R_*) + 2·6912(2D)^(8/3)/(wR_*²) +
  4D·61406100π²/(wR_*^(2/3)): exactly the record's three per-shell orders "with K replaced by 2D", with
  log(1/w) → d(m) and explicit constants. Nothing beyond constants is lost in K, w, R_* or m.

**(f) Dependence on 286.** Used: definitions `height`, `box`, `band`, `clipped`, `mass`, `Grid`, `root`,
`rate`; lemmas `mem_box`, `mem_band`, `mem_clipped`, `by_frequency`, `root_nonneg`, `root_le`, `rate_mono`,
`rate_nonneg`, `short_shell` (the only substantive one; hypotheses in (b)). The compile report's list agrees.
From C4.77 directly only the definitions `harmonic`, `reciprocal`, `energy`, `weight`, `start` (and through
`mass` the `average`/`window` of C4.76 and `wave`/`phase` of C4.72); no theorem of C4.72 to C4.77 is used
except through `short_shell` (which uses C4.77's `mode_off`, `mode_cubic` and C4.75's `shell_bound`). **Stands
without 286** (mathematically; the files import SEBound, so formally they would need the few elementary
definitions restated): the partition (`mem_frequencies` to `partition`, `piece_full`), `mass_partition`,
`mass_clipped` (rearrangements), `band_sum`, `band_sum_le`, `harmonic_power`, `harmonic_log` (C4.77's
`harmonic` only), `cost_mono` (elementary). **Falls:** `piece_bound`, `dyadic_sum`, `subset_sum`, `full_sum`,
`log_bound`, `twice_cutoff`.

## The nine common questions

1. **Proved as stated?** Yes for all 15 end statements and the 12 others, by reading, given 286. The proofs
   are short and each step is the one stated in NOTES.md. The compile report (`compile-2026-12-30d`, present
   when this was written) prints the statements exactly as I read them; exit 0, 27 theorems, standard axioms.
2. **Same object?** Yes on every item it touches: phase e(R(ut² + vt³)), grid (j+ξ)/N, I and the half-open J_i,
   P_i normalised by I and S_i by J_i, frequencies the punctured closed max-norm square. The shell conditions
   (v ≠ 0, vertex, (3)) are 286's, not this pull request's. Shells closed below, open above (`band`).
3. **Hypotheses** (as printed): `twice_cutoff`: Grid m R N w (0 < R, 0 < N, 0 < w, ↑m*w = 1/4, 2 ≤ N*w,
   R/N ≤ 1), D : ℕ, 48*↑D*w ≤ 1, ξ : ℝ. The others: Grid, 24*↑L*w ≤ 1, S ⊆ frequencies L. Jointly satisfiable
   (e.g. my grids: m = 12L, N = 8m + 3/7). Record: see (e)(i), sentences of TRANSFER §1 ("Partition I into ...
   equal half-open intervals of length w", "β ≤ b^(−5γi), Nw ≫ 1 and Dw ≪ b^(−2γi)"); met for b large, in writing.
4. **Constants.** 48 = 24·2 (L = 2D). `upper` = 2L·rate with H_m → d(m), the three coefficients identical to
   286's `rate` (32448, 194688, 6912, 61406100; not re-derived here: they are 286's). Room: geometric 2L vs
   2^d − 1 ≤ 2L − 1 (one unit); middle term up to ≈ 10.7 (b); d(m) vs H_m ≥ 1/6 for m ≥ 2.
5. **Claim rules (issue 287)**, one by one:
   - exact coverage and disjointness, zero excluded, both signs, axes, L = 0, 1, powers of two, neighbours,
     inclusive top: MET (general in Lean; enumerated in partition.out);
   - same half-open shifted-grid weights and normalisation: MET ((e));
   - finite hypotheses on lower shells: MET (`short_at`);
   - no factor counting the scales: MET ((c));
   - last shell charged only at a permitted scale: MET (K = 2^(d−1) ≤ L);
   - partitions against direct enumeration, full weighted sum on small shifted grids: MET by check.py
     (claimed) and reproduced independently by me (partition.py, weighted.py);
   - no lost endpoint, no incompatible scale assumption, no extra logarithmic or power loss: MET (constant
     losses only, (b), (c), (d));
   - ends at a finite bound in L, R_*, w, m; saving, transfer and conjecture separate: MET (NOTES "Limits").
6. **Controls (check.py, read, not run).** Its stated counts reproduced exactly from its set-up by my own code
   (counts.out): 30 cutoffs up to 257, 1,058,024 frequency occurrences, 39 grids, 117 selections, 26 with
   unequal weights, 2,540,432 sample-mode pairs. Its tests: the same kinds as mine (punctured square, bands
   by bit length, the geometric sum, shell bounds, a second evaluation by sample pairs); my evaluations are
   independent and agree in kind; I did not reproduce its floating-point values number by number.
7. **Differences from the recorded text.**
   - shells 1 ≤ K ≤ 2D of the record (top shell running past 2D) → bands 2^j ≤ L clipped at L: explicit
     (Lean exact; the record's sum bounds a superset, harmless);
   - "the powers of K sum geometrically, K replaced by 2D" → 2^(d(L)) − 1 ≤ 2L and rate(∛L): explicit
     constant (≤ 2 on the outer terms, ≈ 10.7 on the middle term);
   - 1 + log(1/w) → d(m) = 1 + ⌊log₂ m⌋ (via H_m): explicit constant;
   - "Nw ≫ 1", "Dw ≪ b^(−2γi)", "β ≤ b^(−5γi)" → Nw ≥ 2, 48Dw ≤ 1, R ≤ N: explicit;
   - ξ any real against 0 ≤ ξ < 1: wider;
   - ≪ b^(−10γi): not given (narrower: a finite bound in L, R_*, w, m only);
   - notation (not errors): Lean's m is the interval count (the record's ⌈|I|b^(m+3γi)⌉), not ⌊ci⌋; the D
     inside 286's `rate`/`Data` is ∛K, the D of `twice_cutoff` is the record's D.
8. **The record may state:** "Given 286 and C4.72 to C4.77, the sum over the dyadic frequency shells of C4.37
   §2.3 is in Lean: for R_*, N, w > 0, mw = 1/4, Nw ≥ 2, R_* ≤ N and 48Dw ≤ 1, the left side of (2) of C4.37
   over all 0 < |k|_∞ ≤ 2D is at most 4D[(32448 + 194688(1 + ⌊log₂ m⌋))/(w²R_*) + 6912(2D)^(5/3)/(wR_*²) +
   61406100π²/(wR_*^(2/3))], for every shift." It must not state: (2) itself (its right side), the derivation of
   the hypotheses from b, c, γ, i, d, the exponent arithmetic, any threshold in the base, (1), (5), the transfer
   estimate, or anything on conjecture 4 beyond "open". It stands or falls with 286, which is not yet refereed.
9. **Anything to stop the recording:** none in this pull request. The recording must wait for, and is
   conditional on, the checks of 286 (`short_shell` and through it `exception_iff`, `data_of_short`).

## Size

The bound is non-trivial (below #frequencies = 4L(L+1)) only when R_* is very large: under 24Lw ≤ 1 the third
term alone is ≥ 48L²·61406100π²/R_*^(2/3), so it needs R_*^(2/3) > 12·61406100π²·L/(L+1), i.e. R_* ≳ 2·10^14
(L = 1) to 6.2·10^14 (L large); the first term needs R_* > 9.3·10^6·L or so. My small grids show the bound
~10^10 against masses 10 to 84. In the record's range R_* = b^(i−⌊ci⌋) with i ≥ ⌈100/γ⌉, far beyond.

## Scan, compile, rule breaches

Scan (brief rule 5) over DEPartition, DESum, DEBound (and the four 286 modules): no hit. No `set_option`,
attribute or instance in the 288 files. reproduce.sh: a temporary directory, an optional `git archive` of 286 at
a pinned commit, an optional `lake exe cache get`, compiles and check.py; nothing beyond computing; not run.
Lean not compiled by me; the compile report agrees with my reading of every statement. Rule breaches of my own:
none known. Nothing of mine left running on ivory; nothing started on the M4.
