# Check B of pull request 344 (`contrib/lumen/grid-start/`, claim 343), referee B

Begun 2027-01-01 about 23:58 UTC; this text written from 00:09 UTC on 2027-01-02 (read with `date -u`). Lean not
compiled by me. Method B: my own derivation first (`pr344/B/FIRST.md`, written from the record and the assignment's
statement list before the notes or the Lean were opened), then the notes and all seven modules read line by line,
then my own exact programs on the M4 (`pr344/B/b344.py`, output `b344.out`; `pr344/B/b344f.py`, output
`b344f.out`): Fractions and integers for every count and every decision; volumes as sums of enclosures of square
and cube roots to 10^-60 (integer `isqrt` and integer cube-root bisection), so every volume is an interval of width
below 10^-57 and every comparison is certified at both ends. The contributed `check.py` and `reproduce.sh` were read,
not run. Referee A's files were not read before the verdicts below were written.

## Verdict

- **`discrepancy`: PROVED AS STATED.** |#good − N·vol(clean)| ≤ 2b^T − 1 for b ≥ 1, N > 0 real, any T, finite Z ⊂ ℕ,
  real ξ; holds on all 16,632 + 3,000 exact instances; my derivation gives the same argument (each level set of the
  two addresses is an interval, error below one each, at most 2b^T − 1 values of the sum). Room: the true bound is
  below the number of maximal clean runs, at most ⌈P/2⌉ < 0.80005·b^T + 2 (P the number of pieces).
- **`band_error`, `fraction_bounds`, `proportions`, `start`: PROVED AS STATED** (exact tests, and my derivation gives
  the same constants: 8 from W ≥ N/4, which needs only N ≥ 200/49).
- **`ample`: PROVED AS STATED**; the new hypothesis 2·depth δ ≤ s cannot simply be dropped (exact instance below).
- **`continuous_input`: PROVED AS STATED, CONDITIONAL**: given `prefix_rows` of C4.105 as printed, with the
  continuous lower bound 2α ≤ `fraction` (all Z ⊆ range b, #Z ≥ 7s) and the one-step increments as HYPOTHESES;
  content only above b ≥ ⌈16^(400/ε)⌉ > 2^12800. Its hypothesis 2·depth δ ≤ s is implied by its others (redundant).
- No error, no gap, no counterexample, no hypothesis that nothing satisfies. Conjecture 4 is OPEN; nothing here
  decides it.

## 1. Proved as stated?

Read line by line (my reading of each step, beside my derivation in FIRST.md):
- `upper`, `lower` (GDPoints): the grid indices with sample in [a, c] lie in Icc ⌈Na − ξ⌉ ⌊Nc − ξ⌋, those with
  sample in (a, c) contain Ioo ⌊Na − ξ⌋ ⌈Nc − ξ⌉; card formulas and floor/ceil bounds give #J ≤ N(c − a) + 1 and
  ≥ N(c − a) − 1. Correct for any real ξ and real N > 0; the empty case is handled by a case split.
- `interval_error` (GDInterval): an order-connected S ⊆ band lies between Ioo(inf, sup) and Icc(inf, sup), both of
  measure sup − inf, so |#J − N·volume.real S| ≤ 1 for ANY endpoint convention; empty S handled. Correct.
- `index`, `index_lt`, `ordered`, `connected` (GDRank): index = ⌊b^T t²⌋ + ⌊b^T t³⌋ (C4.96's `full`, as `toNat`);
  on the band both addresses lie in [0, b^T − 1] (C4.88's `address_mem`), so index < 2b^T − 1; both are monotone;
  equal index at x ≤ y forces equal addresses on [x, y] (omega), and C4.97's `event_iff` makes the event depend on
  the addresses only, so each `piece` is order-connected. Simultaneous jumps merely leave some index value empty.
- `pieces`, `measurable`, `total_volume`, `points`, `total_count` (GDPartition): clean = ⋃ over the 2b^T − 1 index
  values, disjoint, each measurable (order-connected), finite volume; the count split by fibres. Correct.
- `discrepancy`: triangle inequality over the 2b^T − 1 fibres, each ≤ 1. `proportions`: W ≥ 99N/200 − 1 ≥ N/4 for
  N ≥ 5; |H − W·f| ≤ |H − Nv| + f·|Nλ − W| ≤ 2b^T; divide by W ≥ N/4. `start`: H/W ≥ f − 8b^T/N ≥ 2α − α; the
  normalizer is in (0, 1] from 2T ≤ #Z and #Z ≤ b (Z ⊆ range b). `ample`, `continuous_input`: see (d), (e).
Exact tests (B): every end statement of GDCount and GDStart holds on every case computed (§6, Mutants).

## 2. The record's object?

Yes. The event is C4.97's `event` (the letters ⌊b^(k+1)x⌋ − b⌊b^k x⌋ of positions 1..T of t² and t³, floors,
leading zeros kept, 2T pairwise distinct, each in Z); the grid is C4.103's `good`/`wide` (t = (j + ξ)/N,
I = [1/2, 199/200) half-open as in C4.41 §5, `mem_wide` for N > 0); the measure is Lebesgue (`volume.real`),
finite and measurable by proof, not by assumption; `fraction` = vol(clean)/(99/200) is exactly the probability of
C4.38 §2 for t continuous uniform on I; the normaliser is C4.83's `normalizer` = (#Z)_(2T)/b^(2T), the record's p_T;
the share in `start` is C4.104's `share` at depth T (by unfolding; `continuous_input` passes it to `prefix_rows`).

## 3. Hypotheses, as Lean states them; joint satisfiability; the record's sizes

- `discrepancy`: 0 < b, 0 < N; T, Z, ξ free. `band_error`: 0 < N. `proportions`: 0 < b, 5 ≤ N.
- `start`: 0 < b, 5 ≤ N, Z ⊆ range b, 2·T ≤ #Z, 0 < α, 2·α ≤ fraction b T Z, 8·b^T ≤ α·N; ξ free. Jointly
  satisfiable at small sizes (2,408 of my instances satisfy all of them, e.g. b = 2, T = 1, Z = {0, 1}, f ≈ 0.17494).
- `ample`: b = p·Q, b = 10s, 0 < δ, p^(7+δ) ≤ Q (real power), 0 < α, minimum δ α ≤ s, 2·depth δ ≤ s.
- `continuous_input`: those of `ample`, then 0 < M, startBase (rate δ) ≤ b, threshold M α ≤ b, any S, the continuous
  bound `∀ Z ⊆ range b, 7*s ≤ #Z → 2*α ≤ fraction b (depth δ) Z` and the increments for every such Z and every
  ξ ∈ [0, 1) with share b Z (grid b p s) ξ. These are those of `prefix_rows` less its start, plus the continuous
  bound and 2·depth δ ≤ s, and nothing more.
- The record's sizes (C4.38 §3, C4.41 §5 (3)): T = ⌈100/γ⌉ fixed, s → ∞, N ≥ b^((3/4+ε)s) "eventually": 8b^T ≤ αN,
  N ≥ 5, 2T ≤ #Z (7s ≥ 2T) and 2T ≤ s all hold eventually; the continuous bound is C4.38 §2's assertion (written,
  not proved here); the increments are C4.41 §5 (2) (written, open in Lean).

## 4. Constants: mutants (B)

All seven asked for (details under "Mutants"): two fail (2b^T − 2, exactly at T = 0; `ample` without 2·depth δ ≤ s);
four cannot fail, reported as room (b^T; N ≥ 4; 4 for 8; the closed band); α for 2α not found failing (53,720 exact
instances) and not proved unable to fail.

## 5. The rules of claim 343 (issue 343), one by one

1. "a Lean bound with an explicit O(b^T) error in the count compared with N times Lebesgue measure for the actual
   joint clean digit event on [1/2, 199/200)": met (2b^T − 1, `volume.real`, C4.97's `event`, the band of C4.103).
2. "independent of the alphabet and shift": met (any finite Z ⊂ ℕ, any real ξ; Z ⊆ range b only in `start`, where
   it is needed for p_T ≤ 1).
3. Kill rule "complexity quadratic in b^T": not fired (linear: one piece per value of the address sum).
4. "the event or half-open convention changes": not fired (the same `event`, `wide` = Ico as in C4.103).
5. "regularity of the alphabet or a generic shift is needed": not fired.
6. "a sampled measure substitutes for Lebesgue measure": not fired.
7. "an unspecified endpoint loss remains": not fired (`band_error`: ≤ 1, charged in `proportions`).
8. "Include T = 0, simultaneous jumps, sparse and full alphabets, exact endpoints, and controls": met (T is any
   natural in Lean; `check.py` covers the rest; reproduced with my own code, (g)).

## 6. The contributed controls, reproduced with my own code (number by number)

1,634 cells for b ∈ {1, 2, 3, 4, 6, 8, 10, 27}, T ∈ {0, 1, 2}: reproduced (per case in `b344.out`, e.g. 1,163 at
b = 27, T = 2). Six simultaneous internal cuts: reproduced, at t = 3/4 (b = 8, T = 2), 2/3 (27, 1), and 2/3, 5/9,
7/9, 8/9 (27, 2) — exactly the t = p/q in lowest terms with q³ | b^T, as derived in FIRST.md. 3,000 count
comparisons and 2,400 fraction comparisons on the same design (five alphabets, N ∈ {1, 5, 27, 200, 45/7}, five
shifts): reproduced, all pass; largest |H − Nv|/b^T = 0.6350, largest |H/W − f|·N/b^T = 0.9300. Endpoints at
N = 200, ξ = 0: [1/2, 199/200) 99 points, open 98, closed 100 (and (1/2, 199/200] 99): reproduced. Left-limit
control: at t = 2/3, b = 27, T = 1 the letters are (12, 8), just left (11, 7); clean for {8, 12} at 2/3 and not to
its left: reproduced. (`check.py` tests `proportions` at N = 45/7 and 27 etc.; it also tests only Z inside or equal
to range b plus the empty set; my tests add Z = {0, …, 2b + 1} and shifts −100 and 1234.567.)

## 7. Differences from the recorded text

- C4.38 §3 "costs O(b^T/N) uniformly, by counting on the O(b^T) intervals": explicit constant (2b^T − 1 in the
  count, 8b^T/N in the share, for N ≥ 5); the "intervals" are the fibres of the address sum, as in the record.
- Wider: any real ξ (C4.41 §5: ξ ∈ [0, 1)), any finite Z ⊂ ℕ for `discrepancy`/`proportions`, b ≥ 1, T = 0.
- Narrower: `continuous_input` is conditional (the continuous start and the increments are hypotheses); `ample`
  adds 2·depth δ ≤ s (the record: "eventually").
- Not given: the record's "A_T/p_T is bounded above" (C4.38 §3). Not needed: `prefix_rows`/`wide_lower` use only
  the lower bound; and A_T/p_T ≤ 1/p_T holds trivially.

## 8. What the record may state, and must not

May state: in Lean, for b ≥ 1, N > 0, any T, finite Z, real ξ, the number of grid points (j + ξ)/N of
[1/2, 199/200) in the joint clean event at depth T differs from N times its Lebesgue measure by at most 2b^T − 1;
for N ≥ 5 the share differs from the continuous probability on [1/2, 199/200) by at most 8b^T/N; hence a continuous
lower bound 2α at depth T with 8b^T ≤ αN gives the normalised start α; and C4.105's link holds with its start
replaced by the continuous lower bound for every alphabet of at least 7s of the 10s digits (plus 2T ≤ s), the
continuous bound and the increments remaining hypotheses. Must not state: the positive start (C4.38 §2) as proved,
the increments as proved, the composition with the rectangle of C4.103 (not made), content at a reachable size, or
anything about conjecture 4 beyond "open".

## 9. Anything that should stop the recording: nothing.

## Points (a) to (h)

**(a) `discrepancy`.** The ranges on I: A = ⌊b^T t²⌋ ∈ [⌊b^T/4⌋, ⌈39601b^T/40000⌉ − 1], B = ⌊b^T t³⌋ ∈
[⌊b^T/8⌋, ⌈7880599b^T/8000000⌉ − 1] (my program asserts both ends on every case). The number of pieces is
P = (A-range) + (B-range) + 1 − (simultaneous cuts) < 1.6001·b^T + 3 (e.g. 161 at b = 10, T = 2; 1,163 at b = 27,
T = 2). The notes' 2b^T − 1 is the trivial range of the sum over [0, 1)², valid, not sharp. Each piece is
[x, y) (floors are right-continuous); the Lean does not need the side: `interval_error` is convention-free. Count
in an interval: error < 1 (Lean: ≤ 1). Room: with R maximal clean runs, |H − Nv| < R ≤ ⌈P/2⌉ < 0.80005·b^T + 2.
At the degenerate points: N real non-integer — allowed, used (N = 1/3, 9/2, 45/7, 7919/3 tested); ξ any real —
allowed (−7/6, 3, −100, 1234.567 tested); Z any finite set — elements ≥ b are never letters, harmless; T = 0 — the
event is always true, clean = band, and the statement is |W − 99N/200| ≤ 1; b = 1 — every letter is 0, so for T ≥ 1
the event is empty and the statement reads |0 − 0| ≤ 1, for T = 0 as above. Volume: `volume.real`, measurability
PROVED (`measurable`). Simultaneous jumps (t = 2/3, b = 27): both addresses jump at once, the index skips a value,
that fibre is empty, `interval_error` covers the empty set; no special handling needed.

**(b)** `band_error`: |W − 99N/200| ≤ 1 for N > 0; `proportions` uses W ≥ 99N/200 − 1 ≥ N/4 ⟺ N ≥ 200/49, so
N ≥ 5 gives W ≥ 5/4, i.e. W ≥ 2: no division by zero under the hypotheses. The constant: 2b^T/W ≤ 8b^T/N, where
2b^T = (2b^T − 1) + 1 (discrepancy plus the band error times f ≤ 1): recomputed, exact. Below N = 5 the statement
is not asserted, but it is true for every N > 0 (both H/W, with Lean's H/0 = 0, and f lie in [0, 1], and
8b^T/N > 1 there): no instance fails at N ∈ {1/3, 1, 2, 4, 9/2}. It has content only for N > 8b^T. `fraction b T Z`
is the record's probability (uniform on I, first T digits of both powers, floors).

**(c) `start`.** `normalizer b #Z T` is C4.83's (#Z)_(2T)/b^(2T) = the record's p_T; BOTH properties are used:
p_T > 0 (from 2T ≤ #Z, to divide) and p_T ≤ 1 (from Z ⊆ range b). The conclusion is a LOWER bound for the
normalised share, and it is the start hypothesis of `wide_lower`/`prefix_rows` word for word: the same `share`
(good over wide at depth T), the same normaliser, the same depth `depth δ`, for every Z ⊆ range b with 7s ≤ #Z and
(more than needed) every real ξ. Without Z ⊆ range b it would be false (b = 2, T = 1, Z = {0, …, 9}: p_1 = 45/2,
f ≈ 0.175): needed and present. An upper bound at depth T is neither needed by the recorded links nor given.

**(d) `ample`.** From `minimum δ α ≤ s` (⌈8/α⌉ ≤ s ≤ b, so 8 ≤ αb), `depth_cost` (s ≥ 64), 2T ≤ s (so
4(T + 1) ≤ 3s), and C4.105's `scales` (b^((3/4+ε)s) ≤ N): 8b^T ≤ αb·b^T = αb^(T+1) ≤ αb^(3s/4) ≤ αN. Recomputed.
Is 2T ≤ s needed: some condition beyond T ≤ s is (mutant below); what the proof uses is 4(T + 1) ≤ 3s, so 2T ≤ s
is stronger than necessary. Cost at the record's sizes: none — wherever `continuous_input` has content,
b ≥ startBase(rate δ) = ⌈16^(400/ε)⌉ with ε ≤ 1/8, so s = b/10 ≥ 16^3200/10, while 2T = 2⌈10^4/ε⌉ is at most
about 2·10^4/ε; 2T ≤ s follows from `startBase ≤ b` and is redundant there (C4.105's `sizes` alone needs s ≥ T;
at δ = 1 the new condition asks s ≥ 1,440,000 instead of 720,000 in `ample` alone).

**(e) `continuous_input`.** Hypotheses: exactly those of `prefix_rows` less the start, plus the continuous bound and
2·depth δ ≤ s, nothing more (checked against the statement printed in `compile-2027-01-01c/REPORT.md`). Conclusions:
0 < L, α·grid/(16·4^s) ≤ L and `Cube.prefixCount p Q b s L S` with L = `rows α (grid b p s) s` = ⌊αN/(8·4^s)⌋, the
floor of C4.105 (not free). The composition with `rectangle` of C4.103 is NOT made anywhere. The continuous bound
is what C4.38 §2 asserts in writing: for every fixed T, for b large, every alphabet omitting at most 3b/10 letters
(here: Z ⊆ range b, #Z ≥ 7s, b = 10s), probability bounded below by c_T > 0 depending only on T; with 2α = c_T and
T = depth δ (which depends on δ only) it is the same statement at the given b, unnormalised, as in §2; neither more
nor less, except that §2's threshold "b large" is not explicit, so the composition has an inexplicit threshold.

**(f) The continuous bound at small sizes** (exact enumeration of all alphabets of exactly 7s digits; supersets only
add clean pieces; volumes certified to 10^-57; this is information about the hypothesis, not a test of the theorem):
| b, T | alphabets | least `fraction` (certified, 15 digits) | attained at Z | p_T (7s digits) | least f/p_T |
|---|---|---|---|---|---|
| 10, 1 | 120 | 0.192443778906739 | {0,1,4,5,7,8,9} | 0.42 | 0.4582 |
| 10, 2 | 120 | 0.030593144965738 | {0,1,3,4,7,8,9} | 0.084 | 0.3642 |
| 20, 1 | 38,760 | 0.153872414540537 | {0,…,4,8,9,10,13,14,16,…,19} | 0.455 | 0.3382 |
| 20, 2 | 38,760 | 0.052400733829528 | {0,…,4,8,9,12,13,14,16,…,19} | 0.15015 | 0.3490 |

Beside the minimiser, H/W (exact counts): b = 10, T = 1: 96/495, 94/495, 95/495 at N = 1000 (ξ = 0, 1/2, 5/7) and
1904/9900, 1905/9900, 1906/9900 at N = 20,000; b = 20, T = 2: 26/495, 24/495, 29/495 at N = 1000 and 519/9900,
516/9900, 521/9900 at N = 20,000 (all in `b344f.out`); the deviations stay well inside 8b^T/N. From b = 10 to 20
the least fraction falls at T = 1 and rises at T = 2; no trend can be read off two bases. At the depth the record needs (T ≥ 80,000, b > 2^12800) nothing is within reach.

**(g)** Reproduced in full, §6. **(h)** §5: every rule met, no kill rule fired.

## (i) to (iv) of the batch

(i) `discrepancy`/`proportions` formalise C4.38 §3's sentence "replacing continuous measure in §2 by that grid costs
O(b^T/N) uniformly, by counting on the O(b^T) intervals cut by the powers" and C4.41 §5 (1)'s "counting each
interval on the shifted grid costs O(1) points, uniformly in ξ; with |I|N + O(1) grid points this gives error
O(b^T/N) in the fraction"; `start` gives "A_T/p_T is bounded ... away from zero" from a continuous bound (not "above");
`continuous_input` the substitution into the assembly. They give it for every b ≥ 1 and real N > 0 (record: b
large), every ξ, every finite Z; the error absolute in the count and relative to N in the share, not relative to the
mass. They do NOT give §2 (the continuous bound itself) nor the increments. (ii) `discrepancy` beats the trivial
bound |H − Nv| ≤ 99N/200 + 1 once N > 400(b^T − 1)/99 (every N at T = 0); `proportions` once N > 8b^T; `start` needs
N ≥ 16b^T (α ≤ 1/2); `ample` and `continuous_input` only at b ≥ ⌈16^(400/ε)⌉ > 2^12800, s ≥ T ≥ 80,000.
(iii) The hypotheses of GDCount/GDStart hold at small sizes and were tested as statements (16,632 + 3,000 instances,
2,408 for `start`); those of `ample`/`continuous_input` hold only far beyond reach: tested on paper only (d).
(iv) All jointly satisfiable at small sizes for GDCount/GDStart; in `continuous_input`, 2·depth δ ≤ s is implied by
startBase ≤ b and b = 10s (redundant, harmless); the continuous bound and the increments are open, so whether all
hypotheses of `continuous_input` hold at any b is unknown; none is vacuous by contradiction.

## Dependence

GDCount/GDStart use C4.97's `event`, `event_iff`; C4.96's `full`; C4.88's `address_mem`; C4.103's `good`, `wide`,
`mem_wide`; `NearVertex.sample`; C4.83's `normalizer`. `ample` uses only C4.105's size theorems (`sizes`,
`depth_cost`, `scales`, `gap_bounds`, `minimum`, `depth`, `grid`); `continuous_input` also `prefix_rows` (and
through it C4.103, C4.104). If C4.105 is withdrawn, `ample` and `continuous_input` fall and the other 18 stand; if
C4.104 is withdrawn, only `continuous_input` falls; if C4.103 is withdrawn, everything naming `good`/`wide` falls
(`points`, `mem_points`, `total_count`, `discrepancy`, `band_error`, `proportions`, `start`, `continuous_input`),
the rest stands; if C4.97 is withdrawn, only `upper`, `lower`, `band`, `finite_volume`, `interval_error`, `in_band`
and `ample` stand.

## Lean files

Seven modules read in full. Scan for `#eval`, `run_cmd`, `IO`, `unsafe`, `initialize`, `implemented_by`, `extern`,
`elab`, `macro`, `syntax`, `native_decide`, `sorry`, `admit`, `axiom`, `opaque`: no hit. 20 theorems and 6
definitions (`band`, `index`, `clean`, `piece`, `points`, `fraction`), as the assignment counts. Lean not compiled
by me. The compile report (`compile-2027-01-01d/REPORT.md`, recorded 00:10 UTC, read after my verdicts) prints `fraction`, `discrepancy`, `proportions`, `start`, `ample`
and `continuous_input` exactly as I read them (same hypotheses, same order, same constants), all seven modules exit
0 with 0 warnings, 20 theorems, all on [propext, Classical.choice, Quot.sound]: it agrees with my reading. Its note
"hold for any b ≥ 1, T ≥ 0 and N ≥ 5" is loose for `discrepancy`, which needs only N > 0.

## Mutants

- **2b^T − 2 in `discrepancy`: FAILS, exactly at T = 0**: b = 1, T = 0, Z = {0}, N = 1/3, ξ = 0: H = W = 0, N·vol =
  33/200 > 0 (4,536 failures, all at T = 0). It cannot fail at T ≥ 1: for b = 1 the event is empty; for b ≥ 2,
  |error| < ⌈P/2⌉ ≤ b^T ≤ 2b^T − 2 (table for b^T ≤ 10 in `b344.out`, and < 0.80005b^T + 2 ≤ b^T beyond).
- **b^T in `discrepancy`: ROOM** (cannot fail: the same bound, |error| < ⌈P/2⌉ ≤ b^T for every b, T; 0 failures).
- **N ≥ 4 in `proportions`: ROOM** (true for every N > 0, see (b); 0 failures at N < 5).
- **4 in place of 8: ROOM** (cannot fail: |H/W − f| < (R + 1)/W with W > 99N/200 − 1; for b^T ≥ 4 and N > 4b^T
  this is ≤ 4b^T/N, for N ≤ 4b^T trivial; b^T ≤ 3 by hand; 0 failures, largest ratio |H/W − f|·N/b^T = 0.93 at N ≥ 5).
- **Band closed on the right: ROOM** for `discrepancy`, `band_error` and `proportions` (per-interval error ≤ 1 for any
  convention; 0 failures in 16,632; equality |W − 99N/200| = 1 at N = 200, ξ = 0 for the closed band).
- **α in place of 2α (in `start`, hence in the continuous bound):** NOT FOUND FAILING, and not proved unable to fail: 0 failures in
  53,720 exact instances (2,520 in the general run; 51,200 in a dedicated search with α = the certified lower end of
  `fraction`, Z = range b, N from 8b^T/α to 3·8b^T/α in 400 steps, 16 shifts, for (b, T) = (2,1), (3,1), (4,1),
  (6,1), (8,1), (10,1), (4,2), (27,1); `b344f.out`). My bound (H/W > f − (R + 1)/W) excludes failure only when
  1 − p_T exceeds about (0.8b^T + 3)/(3.96b^T), so for p_T near one (T = 1, Z = range b, b large) it is undecided
  by me; the factor 2 is what the contributed proof uses, and the mutant is reported as not shown to fail.
- **`ample` without 2·depth δ ≤ s: FAILS**: δ = 1 (depth 720,000), α = 1, p = 1, Q = b = 7,200,000, s = 720,000:
  every other hypothesis holds (p^8 = 1 ≤ Q, minimum = max(720,000, 8) ≤ s), and the conclusion
  8b^T ≤ b^s/(b − 1) = b^T/(b − 1) is false.

## Rule breaches of my own

None. The shared reading machine: reading, writing, file edits of under a second (load read first). The M4: two processes of mine, nice
19, busy count read before the start (3; an earlier reading of 5 held it back); both ended, nothing left running.
