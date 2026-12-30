# Assignments, 2026-12-30, fourth batch (pull requests 286 and 288; merged 20:14 UTC, public repository at `5534db8b`; written 20:17 UTC on 2026-12-30)

Brief: `contrib-checks/BRIEF-CHECK.md`. **These parts of `contrib-checks/ASSIGNMENTS-2026-12-29b.md` are in force
word for word: its opening paragraph (lines 3 to 18: machines and rules, through the section of
`ASSIGNMENTS-2026-12-26.md` it names), its paragraphs on formalisations, on the two referees' methods, on `FIRST.md`
and on the compile report (lines 23 to 47), its section "What is recorded" (lines 49 to 78) and its section
"Verdicts".** Read them first. Up to three other referees share the M4 in this batch: the busy count decides, not
this sentence. The compile report of this batch is `contrib-checks/compile-2026-12-30d/REPORT.md`; if it exists when
your verdicts are written, compare it with your reading and say so; do not wait for it.

| Pull request | Topic folder | Files (lines) | Reports | M4 folders |
|---|---|---|---|---|
| 286 | `shell-energy` | `NOTES.md` (142), four Lean modules (336 lines: `SEShell` 70, `SECombine` 82, `SEFactors` 79, `SEBound` 105), `check.py` (139), `reproduce.sh` (65) | `contrib-checks/pr286/CHECK-A.md`, `CHECK-B.md`; files `A/`, `B/` | `~/claude/contrib-check-pr286-a/`, `-b/` |
| 288 | `dyadic-energy` | `NOTES.md` (125), three Lean modules (240 lines: `DEPartition` 100, `DESum` 75, `DEBound` 65), `check.py` (119), `reproduce.sh` (69) | `contrib-checks/pr288/CHECK-A.md`, `CHECK-B.md`; files `A/`, `B/` | `~/claude/contrib-check-pr288-a/`, `-b/` |

At most 250 lines a report. Do not read the other referee's files before your own verdicts are written. **Treat
every claim as wrong until you have checked it.**

## What is recorded, in addition

The section "What is recorded, in addition" of `contrib-checks/ASSIGNMENTS-2026-12-30c.md` (its lines 21 to 77,
with the nine common questions at its end) is in force: C4.72 and C4.73 as described there, and the nine questions
that both referees answer for every pull request, each in a section of its own. Recorded since (entries in
`EXPERIMENTS.md`, each refereed twice and compiled here; every referee of this batch reads the entries C4.74 to
C4.77 and the four sections of `contrib-checks/compile-2026-12-30c/REPORT.md`, which print the statements, before
the Lean of this batch):

- **C4.74** (pull request 278, `contrib/lumen/fejer/`, namespace `Lumen.Fejer`): the Fourier step of C4.37 §2.2
  for one fixed v. Used here only through C4.75.
- **C4.75** (pull request 280, `contrib/lumen/vertex-shell/`, namespace `Lumen.Shell`): for every integer K ≥ 1,
  a real R ≥ 1 with R³ = K (NOT the record's R_*) and 0 < β ≤ 1: the pairs (u, v) with K ≤ max(|u|, |v|) < 2K, v ≠ 0,
  1/4 ≤ −u/(3v) ≤ 1 and some integer within 2·min(β, 1/R) of βu²/(3v) (`Resonant`) number at most 525π²K^(5/3)
  (`shell_bound`, for any subset of them).
- **C4.76** (pull request 282, `contrib/lumen/near-vertex/`, namespace `Lumen.NearVertex`): the two near-vertex
  estimates on one interval at one frequency (`near_off`: 4D/(Rw) off the resonance condition; `near_cubic`:
  57a/w with RKa³ = 1).
- **C4.77** (pull request 284, `contrib/lumen/far-intervals/`, namespace `Lumen.Intervals`): with the structure
  `Scales` (0 < R, N, w, K; mw = 1/4; Nw ≥ 2; RK/N² ≤ 1/4; (R/N)·w·16K ≤ 1), I = [1/2, 3/4) cut into m half-open
  pieces J_i of length w, P_i = `weight` (the share of J_i in the samples of I), S_i = `average` (the mean over
  J_i's own samples), `energy` = P_i|S_i|²: for one frequency (u, v) of the shell, Σ_i P_i|S_i|² ≤
  (2704 + 16224·H_m)/(w²RK) + 36w·T² with T = 4D/(Rw) off the resonance condition (`mode_off`) or T = 57a/w
  (`mode_cubic`), each under its displayed hypotheses.

**None of these is the transfer estimate.** After C4.77 the record says of C4.37: the sum over one frequency shell,
the sum over the dyadic scales, (1), (2), (5), the derivation of the hypotheses from the record's parameters and
every threshold in the base are written and not in Lean. This batch is offered for the first two of these.

**The two pull requests of this batch are merged and NOT refereed and NOT recorded.** 286 imports `FIMode` of C4.77
and `VSCount` of C4.75 (and through them C4.72 to C4.76). 288 imports `SEBound` of 286 (and through it all of
286). Each referee has ONE pull request. A referee of 288 does not referee 286: they say exactly which statements
and definitions of it 288 uses, with which hypotheses, and which statements of 288 would stand if 286 were
withdrawn. Every referee says the same for C4.72 to C4.77.

**The recorded text** for both is `contrib/lumen/paired-heads/TRANSFER.md` in the public working copy (C4.37): §1
(notation: R_*, N, β = R_*/N, the grid, the partition, S_J(k), the displays (1) and (2), the cutoff D and L = 2D),
§2.2 (display (3) and the count), §2.3 (the pieces, the three terms for one frequency, the sum over J, over the
shell and over the dyadic scales). Read §§1 to 2.3 whole, and the entry C4.37 of `EXPERIMENTS.md` with its dated
pointers. In `FIRST.md`, from that text alone and before reading a contributed proof: what the step your pull
request is offered for says, with its quantifiers, the set of frequencies and the normalisation of display (2),
and what a finite statement must contain to replace it.

## Pull request 286, `shell-energy` (claim 285; target B step (3): the mean square of C4.37 §2.3 summed over one frequency shell)

End statements (namespace `Lumen.ShellEnergy`): `split_bound`, `three_counts`, `shell_mass`, `short_shell`,
`clipped_bound`, with `exception_iff`, `exceptional_card`, `band_card`, `shell_cast`, `data_of_short` behind
them. `height` (u, v) = max(|u|, |v|); `band K` = the integer pairs with K ≤ height < 2K; `mass m R N ξ w S` =
Σ_{i<m} Σ_{(u,v)∈S} P_i|S_i(u, v)|² with the weights and means of C4.77; `Grid m R N w` (as Lean prints it; the notes
say R, N, w > 0, mw = 1/4, Nw ≥ 2, R ≤ N); `root` = the nonnegative real cube root; `rate m R w D Q` =
(32448 + 194688·H_m)/(w²R) + 6912·D⁵/(wR²) + 61406100·π²/(wQ²). `short_shell`: for a positive integer K with
24Kw ≤ 1, any S ⊆ band K and any shift ξ, mass ≤ K·rate(m, R, w, ∛K, ∛R), that is
(32448 + 194688·H_m)·K/(w²R) + 6912·K^(8/3)/(wR²) + 61406100·π²·K/(wR^(2/3)). `clipped_bound`: the same for the
band cut at an inclusive height L.

Points beyond the nine:
- (a) **The set and the count.** `band K` against the shell of the record and of C4.75 and C4.77 (closed below,
  open above, all signs, the axes, v = 0 included in the band); `shell_cast`; `band_card` 12K² − 4K exactly and
  the 12K² used; `clipped` with L < K (empty), K ≤ L < 2K − 1 (a partial shell) and L ≥ 2K − 1.
- (b) **`exception_iff`, the hinge of this pull request.** Set `exceptional D β p` beside `Lumen.Shell.Resonant`
  of C4.75 and beside the hypothesis under which `mode_off` of C4.77 applies, clause by clause: v ≠ 0 (Lean's
  division by zero is total: what happens at v = 0 in each), the closed vertex interval, the sign of the quotient
  (βu²/(3v) against −X of C4.76/C4.77: distance to the nearest integer is the same for x and −x, check it is used
  so), ≤ in (3), the radius 2·min(β, 1/D) with D³ = K. **Every frequency of the band that is not exceptional must
  satisfy the hypotheses of `mode_off` exactly as C4.77 prints them, and every exceptional one must be counted by
  C4.75's `shell_bound`**: a frequency that falls between the two definitions (not counted as exceptional and not
  covered by `mode_off`) is an error; find one or show there is none, by reading (A) and by enumeration with both
  definitions coded independently from the two compile reports (B).
- (c) **`separate`, `split_bound`, `three_counts`.** The exchange of the two finite sums with P_i unchanged
  (`by_frequency`); the three counts (all of S, the non-exceptional, the exceptional) and their bounds 12K², 12K²,
  525π²D⁵; that B = `baseCost` is (2704 + 16224·H_m)/(w²RK) of C4.77 and the two T² terms are those of
  `mode_off` and `mode_cubic` with a = 1/(QD).
- (d) **The constants**, each re-derived: 32448 = 12·2704, 194688 = 12·16224, 6912 = 12·36·16 with K²D² = K·D⁵,
  61406100 = 525·36·57² with D⁵/(QD)² = K/Q², and RK·(1/(QD))³ = 1.
- (e) **`data_of_short`**: from `Grid` and 24Kw ≤ 1 alone, every field of `Data` and through it every hypothesis
  of C4.75's `shell_bound` (0 < β ≤ 1, D ≥ 1, D³ = K) and of C4.77's `Scales`, `mode_off` (24βKw² ≤ δ on both
  sides of the minimum) and `mode_cubic` (96βKw² ≤ 1; Nw ≥ 2), listed one by one with the line that gives it.
  Does the record's choice of parameters give R_* ≤ N and 24Kw ≤ 1 for every K ≤ 2D of its range for large b (in
  writing: which sentence of the record)?
- (f) **Against the record's §2.3**: the three terms it states for one shell and the Lean's three, order by order
  in K, w, R_* and m; a loss beyond the harmonic factor is to be named.
- (g) **Size.** The trivial bound is mass ≤ #S (each |S_i| ≤ 1, ΣP_i = 1). Say at which sizes of K, w, R the
  bound is below 12K² at all, and whether any reachable size is among them.
- **The claim's rules** (issue 285): "Match the actual integer pairs, sign and vertex conventions and ≤ in (3)
  across the two developments, including v = 0, the two vertex endpoints, both sides of β = K^(-1/3) and equality,
  and shell boundary frequencies. Use the same shifted-grid probabilities as (2). Check empty and truncated sets,
  including an inclusive upper cutoff, and compare small exact enumerations with a direct weighted calculation.
  Stop or narrow if a norm or sign mismatch survives, a finite scale assumption is incompatible with the paper, or
  a loss in K, w, R_* or m beyond the displayed harmonic factor remains. No claim of summing the dyadic scales, a
  base threshold, the full transfer or a conjecture result."
- **Mutants for B**: `exceptional` with the vertex interval open, with (3) strict, with the radius δ in place of
  2δ, with the sign of the vertex flipped (each must leave a frequency uncovered or miscounted: show it); the
  weights normalised by each piece's own count; 12K² lowered to 12K² − 4K − 1; each of the three coefficients
  lowered (report room where a mutant cannot fail); 24Kw ≤ 1 or R ≤ N dropped.

## Pull request 288, `dyadic-energy` (claim 287; target B step (3): the sum over the dyadic frequency shells up to an inclusive cutoff)

End statements (namespace `Lumen.DyadicEnergy`): `cover`, `disjoint`, `partition`, `piece_full`,
`mass_partition`, `mass_clipped`, `piece_bound`, `band_sum`, `band_sum_le`, `dyadic_sum`, `subset_sum`,
`full_sum`, `harmonic_log`, `log_bound`, `twice_cutoff`. `depth 0` = 0 and `depth n` = 1 + ⌊log₂ n⌋;
`frequencies L` = the integer pairs with 0 < height ≤ L; `piece S j` = the part of S in band 2^j; `upper m L R w`
as Lean prints it (the notes: 2L·C(L, d(m)) with C(x, h) = (32448 + 194688h)/(w²R) + 6912x^(5/3)/(wR²) +
61406100π²/(wR^(2/3))). `dyadic_sum`: under `Grid` and 24Lw ≤ 1, for any S ⊆ frequencies L and any shift,
mass ≤ (2^(depth L) − 1)·rate(m, R, w, ∛L, ∛R); `subset_sum` and `full_sum` with 2L in place of 2^(depth L) − 1;
`log_bound` with H_m replaced by depth m; `twice_cutoff`: L = 2D under 48Dw ≤ 1.

Points beyond the nine:
- (a) **The partition.** `frequencies L` is exactly the square of radius L without the origin (all signs, the
  axes); every pair of height h > 0 lies in exactly one band 2^j, j = ⌊log₂ h⌋ < depth L; coverage and
  disjointness for any subset; `piece_full`: the piece of the full set is the band clipped at the inclusive
  height L; L = 0, L = 1, L a power of two (the top band holds only height L), one below and one above a power of
  two. Compare with direct enumeration (B: every L up to at least 300).
- (b) **`piece_bound`.** For each j < depth L: K = 2^j ≤ L, so 24Kw ≤ 1 follows from 24Lw ≤ 1; the use of
  `short_shell` of 286 with that K (which hypotheses, exactly); the monotonicity of the rate in the root argument
  (rate at ∛(2^j) ≤ rate at ∛L) and what it costs in the middle term (Σ_j 2^j·(2^j)^(5/3) against
  (2^(depth L) − 1)·L^(5/3)); that the last, partial shell is charged with its full K = 2^j ≤ L and not with 2L.
- (c) **`band_sum`, `band_sum_le`.** Σ_{j<depth L} 2^j = 2^(depth L) − 1 ≤ 2L for every L including 0; no factor
  that counts the scales; where equality or near-equality occurs.
- (d) **`harmonic_log`.** H_(2^j − 1) ≤ j by blocks, H_m ≤ depth m for every m including 0 and 1 (equality at
  m = 1); the record has 1 + log(1/w) or the like: compare the orders.
- (e) **`twice_cutoff` against display (2).** Is `mass` over `frequencies (2D)` the left side of (2) of the
  record exactly: the same set of frequencies (is the origin excluded there; is the cutoff inclusive; is it the
  max-norm), the same weights P_J and means S_J(k), the unreduced real phase for integer frequencies, no missing
  or extra normalising factor? Is Lean's D here the record's D? What does (2) assert on its right side, and does
  the Lean bound, as an expression in L, R_*, w and m, have the orders the record's argument needs when the
  record's parameters are put in (in writing; the derivation of the saving is NOT in this pull request: say
  exactly what is missing)?
- (f) **Dependence on 286**: which of its statements and definitions are used; what of 288 stands without it (the
  partition, the geometric sum, the harmonic bound) and what falls.
- **The claim's rules** (issue 287): "Require exact coverage and disjointness with zero excluded, positive and
  negative coordinates and axes, L = 0, 1, powers of two, one below or above and the inclusive top frequency. Keep
  the same half-open shifted-grid weights and normalization. Check that all finite hypotheses hold on lower shells,
  that the sum introduces no factor counting the number of scales, and that the last shell is charged only at a
  permitted scale. Test the shell partitions against direct enumeration and evaluate the full weighted sum
  independently on small shifted grids. Stop or narrow on a lost endpoint, incompatible scale assumption, or extra
  logarithmic or power loss. This target ends at a finite bound in L, R_*, w and the interval count. The
  base-dependent saving, full transfer and conjecture remain separate."
- **Mutants for B**: the origin included; height < L in place of ≤ L; depth without the "+ 1"; bands [2^j, 2^(j+1)]
  closed above (double counting); 2^(depth L) − 1 replaced by 2^(depth L) − 2 and 2L by L (find the L where each
  fails); H_m ≤ depth m − 1 (m = 1); the rate at ∛(2^j) summed exactly against the stated bound (report the room);
  24Lw ≤ 1 replaced by 24·(L/2)·w ≤ 1 (the top shell then lacks its hypothesis: show the L).

## The compile (report `contrib-checks/compile-2026-12-30d/REPORT.md`)

The seven contributed Lean modules, unmodified, against our Mathlib, on eventeo in `~/research/compile1228d/`, by
the agent that made it, in its separate folder `sep264/` where the modules of C4.72 to C4.77 were built (81 modules
there after the last batch, 126 in the common folder; count both and say so if a number differs). READ the two
`reproduce.sh` (do not run them or any contributed script; each offers `lake exe cache get` under a variable:
never that; that of pull request 288 extracts another pull request with git: not needed, the folders are merged).
The scan of the brief's rule 5 over the seven files first, and a check that no new module name collides with one
already built in either folder. One file at a time under `flock ~/research/pr-lean.lock` (another agent of this
program may hold that lock for minutes at a time today: a call that waits for it still ends under ten minutes;
if the lock is not free in that time, try again in a new call, at most three times, then hand back and say so),
warnings as errors, each in the foreground with a timeout under ten minutes, each in a call of its own. Imported
built modules (`FIMode`, `VSCount` and whatever else the files import): source hashes compared with the working
copy. Order: `SEShell`, `SECombine`, `SEFactors`, `SEBound`; then `DEPartition`, `DESum`, `DEBound`; then
`Check286.lean`, `Check288.lean`: `#check` and `#print axioms` of every public theorem (32 and 27 by a count of
the sources: count them yourself and say so if a number differs) and `#print` of every definition and structure.
Hold file `~/research/keep-up.compile1230d` first thing; at the end remove it and run
`bash -l ~/research/scripts/off_if_idle.sh` (it leaves the machine on while another hold file exists: that is
right). The report, AT MOST 250 LINES counted with its blank lines, one section per pull request: exit code,
warnings, wall time per file; versions; sha256 of every file; axioms (one line if all are subsets of the three
standard ones, every exception by name); **in full as Lean prints them, and then in ordinary mathematics: for 286
`height`, `box`, `band`, `exceptional`, `mass`, `Data`, `Grid`, `root`, `rate`, `clipped`, `shell_cast`,
`exception_iff`, `exceptional_card`, `band_card`, `split_bound`, `three_counts`, `shell_mass`,
`data_of_short`, `short_shell`, `mem_clipped`, `clipped_bound`; for 288 `depth`, `frequencies`, `piece`,
`upper`, `mem_frequencies`, `position`, `piece_full`, `cover`, `disjoint`, `partition`, `mass_clipped`,
`piece_bound`, `band_sum`, `band_sum_le`, `dyadic_sum`, `subset_sum`, `full_sum`, `harmonic_log`,
`log_bound`, `twice_cutoff`**; every other public declaration in one line; differences from the notes' own
accounts. In the ordinary-mathematics lines check every index range, every denominator and every normalisation
against the Lean printout before writing it. Never `lake update`, never `lake exe cache get`, never a `lake build`
of Mathlib. Name no other agent's files or work on that machine. If the harness declines the write of the report,
the report is returned as text and not written another way.
