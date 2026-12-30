# CHECK-B, pull request 286 (`contrib/lumen/shell-energy/`, claim 285): referee B

Written 2026-12-30 (clock read 20:37 UTC). Lean not compiled by me. Method B: I rebuilt the objects from TRANSFER.md
§§1–2.3 and from the statements of C4.75 and C4.77 that `compile-2026-12-30c/REPORT.md` prints. I evaluated both sides
exactly on small cases with my own programs, and used mutants. `B/FIRST.md` was written before I read the
contribution. I read the compile report `compile-2026-12-30d/REPORT.md` after FIRST.md.

## Verdict

**PROVED AS STATED** in method B's sense: every end statement (`split_bound`, `three_counts`, `shell_mass`,
`short_shell`, `clipped_bound`) and every statement behind them (`exception_iff`, `exceptional_card`, `band_card`,
`shell_cast`, `data_of_short`) holds on every case I computed. I found:
- no error, no gap and no counterexample;
- no hypothesis that nothing satisfies;
- no frequency that falls between the exceptional set, C4.75's `Resonant` and the hypothesis of `mode_off`;
- no loss beyond the harmonic factor.

The bound has no content at any reachable size. It is below the trivial 12K² only when R > 4.22·10^13. This is room,
not a defect.

The compile report agrees with my reading statement by statement: 32 theorems, three standard axioms, exit 0, no
warnings. Conjecture 4 is OPEN; nothing here decides it.

## 1. Proved as stated? (common question 1)

The cases I computed:
- **Hinge (my counts).** Every pair of the box [−2K, 2K]² was coded three ways (`B/hinge.py`).
  - Every K from 1 to 60 at 19 values of β each (1,140 cases, 16,689,600 band pairs).
  - K = 125, 216, 343, 512 at 4 or 5 values of β each (17 cases, 21,387,416 band pairs).
  - In all: 38,077,016 band pairs, 5,435,672 of them exceptional, 0 between the definitions.
- **Direct mass (`B/mass.py`).** The exponential sums were computed at 60 digits.
  - The phase is an exact rational reduced mod 1. cos and sin come from a Taylor series after reduction to
    |θ| ≤ π/8. π is computed by Machin's formula.
  - Error per e(·) < 10^−55. The largest stated error of a mass is < 2.9·10^−52.
  - Coverage: 37 grids, K = 1 to 8, 32 regular grids plus 5 at and around β = K^(−1/3). That makes 404 sets of
    frequencies: the full band, clips at eight values of L, the empty set, E alone, and a fifth of the band.
  - Every hypothesis, cut, count and weight is an exact rational. The cube roots are computed to 60 digits.
- **Comparisons.** mass ≤ `split_bound` ≤ `three_counts` = K·rate in all 404 sets (0 violations). The two orders of
  summation agree to within the stated error (`by_frequency`).
- **Largest ratios** of a computed mass:
  - to K·rate (`short_shell`/`clipped_bound`): 2.01·10^−8 (K = 8, m = 48, Nw = 2, ξ = 0, β = 1, full band);
  - to `split_bound`: 1.14·10^−6 (K = 1, m = 6, Nw = 2, ξ = 1/3, β = 1, S = E);
  - to the trivial #S: 0.998 (K = 1, β = 1/16, S = E).
- **Per frequency** against C4.77's B + U (off E) at most 1.21·10^−6, against B + V (all) 1.14·10^−6. ΣP_i = 1
  exactly; max P_i/w = 5.6, below the 12 allowed (K = 1, m = 7, Nw = 13/6).

Nothing is tested sharply: the constants are 10^6 to 10^8 above the reachable sums (see §4).

## 2. The objects against the record (common question 2; points (a), (b))

**(a) The set and the count.**
- `band K` = box(2K) \ box(K), where box K = [−(K−1), K−1]². So band K is K ≤ max(|u|, |v|) < 2K: closed below, open
  above, all signs, the axes included, v = 0 included. This is the record's shell (§2.2).
- `mem_band` and an enumeration with a direct height test agree on every K ≤ 60. `hinge.py` compares them: 0 mismatches.
- #band = 12K² − 4K exactly at every K computed (asserted in every case, up to K = 512). The 12K² used is an upper bound.
- `shell_cast` is the integer test read in the reals. It is the same as C4.77's `Shell` and as C4.75's first two clauses.
- `clipped K L`: the counts were asserted and the masses bounded for L = 0 and K − 1 (empty, mass 0), K and ⌊3K/2⌋
  (partial: (2L+1)² − (2K−1)²), 2K − 2, 2K − 1, 2K and 3K (the whole band), for every K from 1 to 8. The upper cutoff
  is inclusive, as display (2) needs (0 < |k|_∞ ≤ 2D).

**(b) The hinge.** `exceptional D β p := Vertex p.1 p.2 ∧ Resonance β (min β (1/D)) p.1 p.2`. Clause by clause
against `Lumen.Shell.Resonant K D β` and against the hypothesis ¬(Vertex ∧ Resonance β δ) of `mode_off` with
δ = min(β, 1/D):
- **v ≠ 0.** It is explicit in `Vertex` and in `Resonant`. At v = 0, Lean's −u/0 = 0 < 1/4 also excludes it.
  - In my runs: 69,540 + 9,818 band pairs with v = 0. None is exceptional; all are covered by `mode_off`.
- **Vertex interval.** Closed at both ends in all three. 46,010 band pairs have their vertex exactly at 1/4 or at 1.
- **Sign.** All three use the signed quotient βu²/(3v). The derivative at the vertex is −βu²/(3v). My OFF77 was coded
  through that derivative, with integer residues and the other sign, and agrees on every pair. The distance to the
  nearest integer is the same for x and −x, and it is used so.
- **≤ in (3).** Closed in all three. 9,734 ties exactly at the radius 2δ: all exceptional, all counted by C4.75.
- **Radius.** 2·min(β, 1/D) with D³ = K in all three. `exception_iff` sets C4.75's R to D, and its R³ = K is D³ = K.
  On the two sides of β = K^(−1/3) (tested exactly by comparing β³K with 1):
  - below the threshold: 690 cases;
  - at equality: 10 cases (K = 1, 8, 27, 125, 216, 343, 512, with β = K^(−1/3));
  - above the threshold: 457 cases;
  - rational β just above and below the root at every non-cube K ≤ 60.
- **Result.** In every case, (band ∧ E286) = R75 and (band ∧ ¬E286) ⊆ OFF77: gap1 = gap2 = gap3 = 0. The three were
  coded independently: Fractions for E286; cross-multiplied integers and two candidate integers for R75; the vertex
  derivative and residues for OFF77. `mode_cubic` has no frequency hypothesis, so it covers every E.
- **K = 1:** 8 pairs, 2 exceptional at all 19 β computed. **By reading.** `split_bound` passes `mode_off … rfl s.off ho` with `ho : ¬exceptional D (R/N) p`. That is
  definitionally the `mode_off` premise with δ = min(R/N, 1/D), the same δ as in `Data.off`.

**Normalisation.** `mass` = Σ_{i<m} P_i Σ_{p∈S} |S_i(p)|². P_i = #J_i/#I (the share of the whole of I), and
S_i = the mean over J_i's own samples of e(R(ut² + vt³)), with the real phase unreduced. This is the left side of (2)
restricted to S, with Pr(J) as in §1.

## 3. Hypotheses (common question 3; point (e))

`short_shell`/`clipped_bound`: `Grid m R N w` (0 < R, 0 < N, 0 < w, mw = 1/4, 2 ≤ Nw, R/N ≤ 1), 0 < K, 24Kw ≤ 1,
S ⊆ band K (or S = clipped K L), any ξ. `data_of_short` derives each field of `Data`. I re-derived each and checked
each exactly on all 37 grids (`data=True` in every one):
- `Scales`: positivity; mw = 1/4; Nw ≥ 2; RK/N² ≤ 1/48 from (RK/N²)(Nw) = βKw ≤ 1/24; 16βKw ≤ 1 from β ≤ 1 and
  24Kw ≤ 1.
- β ≤ 1, D³ = K and Q³ = R: from `root_cube`. D ≥ 1 (`Data.oneD`) follows from D³ = K ≥ 1.
- 24βKw² ≤ β (from 24Kw² ≤ w ≤ 1/24); 24βKw² ≤ 1/D (from (24βKw)(Dw) ≤ 1 and D ≤ K); 96βKw² ≤ 1 (from
  4w·24βKw ≤ 1/6); RK(1/(QD))³ = 1 (`Data.radius`).

These give every hypothesis of `shell_bound` (0 < K, 1 ≤ D, D³ = K, 0 < β = R/N ≤ 1), of `mode_off` and of
`mode_cubic` (a = 1/(QD) > 0). The hypotheses hold together, for example at K = 1, m = 6, w = 1/24, N = R = 48.

**The record's parameters** (in writing, not in Lean):
- R_* ≤ N from §1, "β ≤ b^(−5γi)".
- 24Kw ≤ 1 for every K ≤ 2D (§2.2 "1 ≤ K ≤ 2D") from §1, "Dw ≪ b^(−2γi)", for large b.
- mw = 1/4 from §1, "Partition I into ⌈|I|b^(m+3γi)⌉ equal half-open intervals of length w".
- Nw ≥ 2 from §1, "Nw ≫ 1", made explicit by N ≥ b^((1−c+6γ)d) and w ≍ b^(−m−3γi): exponent ≥ (1−2c+3γ)d > 0.

No explicit base threshold is given, and none is claimed.

## 4. Constants and mutants (common question 4; points (c), (d))

**(c), (d) by re-derivation.**
- 32448 = 12·2704; 194688 = 12·16224; 6912 = 12·36·16 with 12K²·D² = 12·K·D⁵ (D³ = K); 61406100 = 525·36·57² =
  525·116964 with D⁵·(1/(QD))² = K/Q².
- B = `baseCost` = (2704 + 16224·H_m)/(w²RK) is C4.77's.
- U = 36w(4D/(Rw))² is `mode_off`'s term and V = 36w(57a/w)² is `mode_cubic`'s, with a = 1/(QD).
- `separate` splits S into E and S \ E with P_i unchanged.
- The counts are #S ≤ 12K², #(S\E) ≤ 12K² and #E ≤ 525π²D⁵.
- Numerically: three_counts / K·rate − 1 is below 10^−50 in every case.

**Mutants of `exceptional`.** Each leaves frequencies uncovered: not exceptional, yet a vertex with (3), so `mode_off`
does not apply.

| mutant | uncovered, K ≤ 60 | uncovered, K ≥ 125 | miscounted |
|---|---|---|---|
| vertex interval open | 29,586 (exceptional pairs with the vertex at 1/4 or 1) | 3,612 | – |
| (3) strict | 5,928 (exactly the radius ties) | 3,806 | – |
| radius δ in place of 2δ | 1,254,944 | 1,308,414 | – |
| vertex sign flipped | every exceptional pair (2,805,122 and 2,630,550) | | as many again (u/(3v) ∈ [1/4, 1] is not `Resonant`, so not countable by `shell_bound`) |

**Weights normalised by each piece's own count.** ΣP_i = m (6 to 49 in my grids) in place of 1, so the left side is
no longer (2). It still stays below K·rate: largest ratio 9.6·10^−7. That is room, not a pass.

**12K² lowered to 12K² − 4K − 1.** `band_le` fails for S = band K at every K (#band = 12K² − 4K). The final bound is not
refuted with it (room).

**Each of the three coefficients lowered.** It cannot fail at the reached sizes: the largest ratio to K·rate is
2.0·10^−8, and to split_bound 1.1·10^−6. This is room, not a pass.

**24Kw ≤ 1 dropped** (`B/mass_mut.txt`, `Grid` true): at K = 1, m = 1, `Scales` (16βKw = 4), both sides of `off`
and `cubic` fail; at K = 2, m = 2, `Scales` and `cubic`; at K = 3, m = 6, `Scales`.

**R ≤ N dropped.** At β = 2 (K = 1) and β = 3 (K = 2), `Grid.hb` fails, as does `shell_bound`'s β ≤ 1 and `Scales`'
16βKw ≤ 1.

In all five of these cases the conclusion is still numerically true (the bound is huge). The hypotheses are needed by
the proof; refuting the conclusion without them is out of reach at computable sizes.

## 5. The rules of claim 285 (common question 5)

1. Integer pairs, sign and vertex conventions, ≤ in (3), v = 0, endpoints, both sides of and equality at
   β = K^(−1/3), shell boundary: **met** (§2, by enumeration and by reading).
2. The same shifted-grid probabilities as (2): **met**.
3. Empty and truncated sets, inclusive cutoff: **met** (`clipped_bound` for every natural L; computed for L < K,
   partial, and whole).
4. Small exact enumerations against a direct weighted calculation: **met** (contributed, and mine at 60 digits).
5. Stop or narrow on a norm or sign mismatch: **none survives**.
6. A finite scale assumption incompatible with the paper: **none**. 24Kw ≤ 1 and R ≤ N follow from §1 for large b, in
   writing.
7. A loss beyond the harmonic factor: **none** (§7).
8. No claim of the dyadic sum, a threshold, the transfer or a conjecture result: **met**. NOTES.md says these remain
   separate.

## 6. The contributed controls (common question 6)

`check.py` was read, not run. Its counts were reproduced by my own code (`B/controls.py`, `controls.txt`), and every
figure agrees with NOTES.md:
25 shell/β combinations and 48,000 signed pairs; 420 with v = 0; 240 vertex endpoints; 8 exact hits on the distance
boundary; 3 cases with Kβ³ = 1; 20 grids, 4,800 modes and 455,704 sample–mode pairs; 200 subsets, 40 of them empty.

Beyond the notes: 9,446 hits and 12 grids with unequal piece counts. Its float sums were not reproduced value by value.
My 60-digit sums are on my own grids, not on its grids.

## 7. Differences from the record's §2.3 (common question 7; point (f))

Order by order, with H_m ≤ 1 + ln m = 1 + ln(1/(4w)):

| record per shell | Lean | marked |
|---|---|---|
| K(1 + log(1/w))/(w²R_*) | (32448 + 194688·H_m)K/(w²R) | explicit constant |
| K^(8/3)/(wR_*²) | 6912K^(8/3)/(wR²) | explicit constant |
| K/(wR_*^(2/3)) | 61406100π²K/(wR^(2/3)) | explicit constant |

There is no loss in K, w, R_* or m beyond the harmonic factor, which the record also has.

- **Wider:** any S ⊆ band K, any real ξ and N, any integer K ≥ 1 (not only dyadic K).
- **Narrower:**
  - one shell only;
  - the record's o(·) conditions become the explicit 24Kw ≤ 1 and R ≤ N;
  - 12K² is used for both the whole count and the off-resonance count (#(S\E) would be sharper).
Not errors: Lean's D = ∛K is local and is not the record's D = ⌈b^(m+γi)⌉; Lean's m counts the intervals and is not
  the record's m = ⌊ci⌋.

**(g) Size.** With the most favourable w = 1/(24K), m = 6K (`B/size.py`, `size.txt`), K·rate < 12K² iff:
R > 4.220·10^13 at K = 1 to 64, R > 4.23·10^13 at K = 1000, R > 6.08·10^13 at K = 10^5, R > 1.99·10^16 at K = 10^8.

At R = 10^6 the bound is 1.2·10^5 times the trivial bound. N ≥ R makes such sizes unreachable for a direct sum (more
than 10^13 samples), so **no reachable size has a nontrivial bound**. This is room, not a defect; the record only needs
the orders.

## 8. What the record may state (common question 8)

May state: "For integers K, m ≥ 1 and reals R, N, w > 0 with mw = 1/4, Nw ≥ 2, R ≤ N and 24Kw ≤ 1, any shift ξ and any
set S of integer pairs with K ≤ max(|u|, |v|) < 2K (in particular the shell cut at any inclusive height L), the weighted
mean square Σ_i P_i Σ_{(u,v)∈S} |S_i(u, v)|² of C4.37 §2.3 (P_i the share of J_i in the samples of I, S_i the mean over
J_i) is at most (32448 + 194688·H_m)K/(w²R) + 6912K^(8/3)/(wR²) + 61406100π²K/(wR^(2/3)). It is proved in Lean, given
C4.75's `shell_bound` and C4.77's `mode_off` and `mode_cubic`. The sharper form is #S·B + #(S\E)·U + #E·V."

Must not state: a sharp or a nontrivial bound at any reachable size; the sum over the dyadic scales, display (2),
(1) or (5); the derivation of 24Kw ≤ 1 and R ≤ N from the record's parameters in Lean; a base threshold, the transfer
estimate, or anything on conjecture 4 beyond "open".

**Dependence** (by reading the imports and names):
- **From C4.75:** `Shell.shell_bound` (hypotheses 0 < K, 1 ≤ D, D³ = K, 0 < β, β ≤ 1, every p `Resonant`) and
  `Shell.box_size`, plus the definitions `Resonant` and `center`. Through it, C4.74's `vertex_count` and
  `Fejer.Near`/`Fejer.vertex`.
- **From C4.77:** `mode_off` (`Scales`, `Shell`, β ≤ 1, 1 ≤ D, δ = min(β, 1/D), 24βKw² ≤ δ, ¬(Vertex ∧ Resonance)),
  `mode_cubic` (`Scales`, `Shell`, a > 0, RKa³ = 1, 96βKw² ≤ 1) and `harmonic_nonneg`, plus the definitions `Scales`,
  `Shell`, `Vertex`, `weight`, `start`, `energy`, `baseCost` and `harmonic`.
- **From C4.76:** the definitions `Resonance`, `argument`, `average` and `window`. `near_off` and `near_cubic` are used
  only inside C4.77.
- **From C4.72/C4.73:** only through C4.76/C4.77 (`shifted_grid`, `grid_sum`) and the definitions of `wave` and `phase`.

What stands if a dependency is withdrawn: without C4.75: the band facts, `by_frequency`, `separate`, `split_bound` and `data_of_short` stand;
  `exceptional_card`, `three_counts`, `shell_mass`, `short_shell` and `clipped_bound` fall.
- Without C4.77: everything from `split_bound` on falls, and the band facts and `data_of_short` stand.

## 9. Anything that should stop the recording

Nothing. Nothing in the files is out of place, and the rule-5 scan is clean (mine and the compile's). `reproduce.sh`
offers `lake exe cache get` under `GET_CACHE`; it was not run.

## What I did not check

The Lean proofs beyond reading the four files; shells with K > 512 in the hinge; direct masses with K > 8; any size
where the bound is nontrivial (impossible); check.py's float values one by one; the record's parameter conditions
(in writing only).

## Files and rule slips

**In `B/`:**
- `FIRST.md`.
- Programs: `hinge.py`, `mass.py`, `controls.py`, `size.py`, `run.sh`.
- Outputs: `hinge_large.txt`, `mass_mut.txt`, `controls.txt`, `size.txt`, and the excerpts `hinge_small_excerpt.txt`
  and `mass_main_excerpt.txt`. The full `hinge_small.txt` (221 kB) and `mass_main.txt` (108 kB) stay in the M4 folder,
  with the four empty logs.

**Rule slips:** a 1-second `sleep` inside the ssh command that started the M4 run, to read back the PID file; short
sanity runs of the two scripts at tiny sizes on ivory (under `timeout 20`, nice 19, each under a second). Nothing of
mine is running on ivory or on the M4.
