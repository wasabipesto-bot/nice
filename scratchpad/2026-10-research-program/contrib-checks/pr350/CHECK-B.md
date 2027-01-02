# Pull request 350 (`phase-intervals`, claim 349): check by referee B

Written 2027-01-02, finished 00:15 UTC (`date -u`). Lean not compiled by me. Own code and outputs in
`contrib-checks/pr350/B/` (`FIRST.md` written before the proofs were read; `hp.py` 60-digit e(t); `disc.py`,
`parents.py`, `sample.py`, `sizes.py`; outputs `out_*.txt`). All runs on the M4 at nice 19, each under ten
minutes; nothing left running there or here. Referee A's files not read.

**Verdict: PROVED AS STATED**, for `discrepancy`, `uniform`, `intervals`, `all_arcs` (and `brackets`), with
`power_scale` of 348 taken as given. My own derivation (FIRST.md, F1 to F3) is the contributed argument line for
line; every constant was recomputed exactly; every inner statement whose hypotheses hold at small sizes held on
every computed case; the end statements `uniform`, `intervals`, `all_arcs` cannot be tested where they say
anything (b ≥ 2.4·10^19 for `uniform`, b ≥ 6.4·10^29 for the other two). Nothing stops the recording.

**Recordable statement.** Given 348's `power_scale` and the finite Fejér smoother (C4.74, C4.84, C4.86): for an
integer T ≥ 1, an integer b with (32T⁴)⁵ ≤ b ≤ B, reals A, B with B/8 ≤ A, A + n ≤ B, q = 3/2 or 2/3, and ONE mask
0 ≤ w_r ≤ 1 fixed first, there is E ⊆ {0, …, n−1} with 4T²·#E ≤ B such that for every j < n outside E, every cut
0 ≤ u ≤ v ≤ b and every circular interval of length l ∈ [0, 1] (any values in [0, 1] at its two endpoint classes),
|Σ_{u≤r<v} w_r f(X_jr) − l·Σ_{u≤r<v} w_r| ≤ 12b/T, X_jr = m((b(A+j)+r)/m)^q, m = bB. Besides, for nonnegative
weights: |hits − lW| ≤ (2ρ + 1/D + 8/(Dρ))W + Σ_{0<|k|≤D}|F_k| for every arc, D ≥ 1, ρ > 0, 0 ≤ l ≤ 1.

## 1. Proved as stated?

- `discrepancy` (PIDiscrepancy): yes. My derivation: on a hit, 1 = Σ_{j<D} weight(D, D, y − a + ρ, j); the nodes
  with j/D ≥ l + 2ρ sit at circular distance ≥ ρ (the shifted point lies in (ρ − 1, −ρ) mod 1), so their weight
  is ≤ 8/(Dρ) (`tail`, q = D); each kept node carries ≤ (W + R)/D (`node_upper`: the node expands through
  `complex_weight` into tent(k)·e(·)·F_k, 0 ≤ tent ≤ 1); #kept ≤ min((l + 2ρ)D + 1, D) (`few_nodes`, and
  ≤ D for the R part). Upper side: (l + 2ρ + 1/D)W + R + 8W/(Dρ). Lower side: the complementary arc
  (a + l, 1 − l) via `complement_le`, needing l ≤ 1. Tested: 744,660 arc-value checks on 23 point sets
  (grids, a cluster, ties, zero weights, negative and > 1 abscissae, the empty set) × D ∈ {1,2,3,5,8,13,20} ×
  ρ ∈ {1/1000, 1/12, 1/8, 1/2, 3}, exact rational endpoints (at the points and between), 60-digit Fourier sums
  (error < 10^-50), no violation; 12,150 arc values on the 521-point grid; 12 cases in the regime D ≥ 66 where
  the factor is below one (`out_disc_b.txt`, `out_disc_c.txt`). Largest deviation/bound seen 0.086 (small D) and
  0.056 (D ≥ 66): the bound is loose everywhere I looked.
- `node_upper`, `cover`, `mass_one` (used), `few_nodes`, `complement_le`: 912, 11,700, 900, 11,700 and 8,580
  checks, all hold (`out_disc_a.txt`).
- `closed_upper`, `brackets`: read line by line; the extension to free endpoint values by t = min(l + δ, 1) and
  the complementary function 1 − f on (a + l, 1 − l) is right (`opposite`: fract(y − a) = fract(y − a − l) + l − 1
  ∈ (0, l)). The endpoint extremes were tested inside every arc check above (least and most).
- `uniform` (PIRecord): yes, given `power_scale`. E = `bad` = {j < n : ηb ≤ total(j)} depends on (D, η, q, A, B,
  n, b, w) only. `one_frequency` applies `power_scale` with its D := P, h := (k : ℝ): 1 ≤ |k| and 32|k| ≤ 32D ≤ P
  from `mode_bound`; P⁵ ≤ b, b ≤ B, B/8 ≤ A, A + n ≤ B, |w_r| ≤ 1 from `Grid`: all of its hypotheses are met.
  Cauchy–Schwarz over the 2D modes and Chebyshev give P²·#E·η² ≤ 256D²B (FIRST.md F2, identical). Off E,
  `good` = `discrepancy` + `below_peak` (each |F_k| of the block ≤ its peak, by 348's lemma `below`) +
  `digit_mass` (W_uv ≤ v − u ≤ b).
- `intervals`, `all_arcs`: yes; substitution checked exactly for T = 1…5000 (`out_sizes.txt`).
- Compile report `contrib-checks/compile-2027-01-01d/REPORT.md` (present when my verdicts were formed; read
  after them): printed `Arc`, `Grid`, `hits`, `loss`, `discrepancy`, `uniform`, `intervals`, `all_arcs` agree
  with my reading of the sources; 26 theorems, 13 definitions, 2 structures (my count agrees); all axioms the
  three standard ones; exit 0, no warnings.

## 2. Is the object the record's object?

Yes, with one edge. e(x) = exp(2πix) (`wave`); phases m·g((bA' + r)/m) mod 1 with m = bB: with B = b^j and
A' = A + j this is §2.3's m = b^(j+1), g = u^(3/2) (fast) or u^(2/3) (slow). "Interval of the circle": `test`
= [fract(y − a) < l], half-open, wrapping through fract, a any real; `Arc` frees both endpoint classes.
Digit blocks: `Ico u v`, 0 ≤ u ≤ v ≤ b, i.e. every subinterval of {0, …, b−1} including the empty one.
Normalisation: absolute counts against l times the weight of the block, as the record. Edge: the record's slow
parent ⌊b^j/8⌋ (t = 1/2) has index below B/8 when 8 ∤ b^j, so it is outside `lo`; one parent, it can be put in E
(narrower, harmless).

## 3. Hypotheses, together, and the record's choice

As printed: `Grid q A B n b w` (q = 3/2 ∨ q = 2/3; 0 < b; b ≤ B; B/8 ≤ A; A + n ≤ B; ∀ r, 0 ≤ w r ≤ 1), then
`uniform`: 0 < D, 32D ≤ P, P⁵ ≤ b, 0 < ρ, 0 < η; `intervals`/`all_arcs`: 0 < T, (32T⁴)⁵ ≤ b; inner
quantifiers 0 ≤ l ≤ 1, u ≤ v ≤ b, `Arc a l f`. They hold together (T = 1, b = B = 32⁵, A = B/8, n = 7B/8, any
mask). The record's choice meets them for large b: B = b^j, j ≥ 1 fixed ("Fix j ≥ 1 independent of b"); the
fast parents ⌊b^j t²⌋ ≥ b^j/4 − 1 ≥ B/8 and the slow ones save the edge of §2; A + n ≤ B since t < 1; "w_r any
fixed weights in [0, 1], the same for all parents"; T chosen as the largest with (32T⁴)⁵ ≤ b.

## 4. Constants (mutants at the end)

256 = 2D (Cauchy–Schwarz) × 2D (modes) × 64 (`power_scale`). loss + η = 11/T + 1/T² ≤ 12/T, equality only at
T = 1 (room (T − 1)/T²). 4T² exact: (32T⁴)²(1/T)²/(256T⁴) = 4T². 521-point grid, D = 512, ρ = 1/12: R = 0
(N > D), bound/mass = loss = 547/1536 = 0.356120 exactly (the notes: 0.35612). The terms 2ρ and 8/(Dρ) are
what the node route costs; a Selberg–Vaaler majorant would give about W/(D + 1) + R (see the mutant).

## 5. The rules of claim 349 (issue text read with `gh`, read only)

- Mass error arbitrarily small: met (loss(T², 1/T) → 0).
- Frequency set independent of sample size at fixed tolerance: met (modes |k| ≤ D = T², nothing depends on n, b).
- Wrapping and exact endpoint hits: met (fract; `Arc`); tested (ties, a ∉ [0, 1), l = 0, l = 1).
- No union over intervals or masks: met (E from `total`, independent of cut and arc; one mask).
- Exceptional cost not of order B at fixed tolerance as b grows: met by `uniform` (D, ρ, η fixed, P = ⌊b^(1/5)⌋:
  #E ≤ 256D²B/(P²η²) = O(B·b^(−2/5))); NOT by `intervals` as printed, where P = 32T⁴ is tied to the tolerance
  12/T and #E ≤ B/(4T²) stays of order B at fixed T. The notes' joint reading (largest T: o(b) outside o(B)) is
  correct; a user who wants the rule at fixed tolerance must call `uniform`.
- Tests named in the claim (repeated points, translated and wrapping arcs, lengths 0 and 1, zero weights,
  negative control): present in `check.py` (read) and in my own tests.

## 6. The contributed controls (`check.py`, read, not run), number by number

- 5,422 arcs = 9 × 595 + 67 (by reading): not re-run on their six-point set; replaced by my own 744,660 +
  12,150 + 12-case checks. 521-grid bound/mass 0.35612: reproduced exactly (547/1536).
- 3,400 kernel majorants (D ∈ {1, 4, 13, 256}, ρ ∈ {1/8, 1/4}, y = i/16, l = i/16): reproduced with own
  closed-form Fejér code, 3,400 hold, smallest slack 1/8.
- Signed control at D = 12: reproduced, and at D = 1, 2, 3, 5, 40.
- 2,436 parent subintervals (weights (r mod 5)/4, D = 4): reproduced, 2,436 hold (`out_parents_notes.txt`).
- Five scales: reproduced for every T ≤ 5000.

## 7. Differences from the recorded text (C4.38 §2.3)

- "all but o(b^j) long parents" → #E ≤ B/(4T²) among the n ≤ 7B/8 indices of one range [A, A + n) ⊆ [B/8, B):
  explicit constant; wider (all parents of the range, not only long ones); narrower at the slow edge parent.
- "o(b)" → 12b/T under (32T⁴)⁵ ≤ b: explicit constant; content only from T = 13, b ≥ 6.4·10^29.
- "any interval of the circle", "including ones varying by parent": same (the arc is chosen per parent after E);
  wider by the free endpoint values.
- "the same for all parents … exceptional parents allowed to depend on them": same order of quantifiers.
- "the same statement in slow units": same (q = 2/3 with the slow index), separate E per order.
- j fixed, B = b^j: wider (any real B ≥ b, real A; bounds uniform in j).
- Route: no (3), no mean square in α, no summation by parts (the curvature at j = 1 is inside 346/348).

## 8. What the record may state, and must not

May: the recordable statement above, "a finite form of the weighted sentence of C4.38 §2.3 for the parent
indices of one scale, in Lean, given 348", with the generic discrepancy inequality. Must not: that §2.3 is now
usable in §2.4 as it stands (long parents, the §2.1 thresholds, the count of exceptional against clean long
parents are not here); that the error is relative to the weight of the digit block; that one E serves all masks;
that anything holds at computable sizes; that the positive start or anything about conjecture 4 follows.
Conjecture 4 is OPEN.

## 9. Anything that should stop the recording

No. Scan of the nine files for `#eval`, `run_cmd`, `IO`, `unsafe`, `initialize`, `implemented_by`, `extern`,
`elab`, `macro`, `syntax`, `native_decide`, `sorry`, `admit`, `axiom`, `opaque`: no hit. `reproduce.sh` offers
`lake exe cache get` under a variable and a `git fetch` of pull-request heads (known to the assignments);
nothing else out of place.

## Earlier links used, and what stands without them

Used: 348's `power_scale` (first clause only, all eight hypotheses met as in §1), its definitions `entry`,
`peak`, `cuts` and its inner lemma `below` (a cut's sum is at most the sup; `below_peak`); C4.84's `weight`,
`mass_one`, `nonnegative`, `tail`, `Far`, `outside`; C4.86's (302) `line`, `tent`, `tent_bounds`,
`complex_weight`; C4.74's Fejér `kernel`; C4.72's `wave`. Without 348: `discrepancy`, the kernel and arc lemmas,
`closed_upper`, `brackets`, `good`, `digit_mass` stand (`below_peak` needs only the definitions and `below`);
`one_frequency`, `total_sq`, `few_bad`, `uniform`, `intervals`, `all_arcs` fall. Without the smoother: the
discrepancy chain falls; `brackets`, `closed_upper` (they take `controls` as a hypothesis), `total_sq`,
`few_bad`, `one_frequency` stand. No doubt about 348 arose (see sample below: large room at its least size).

## Points (a) to (g)

(a) `discrepancy`: derived (§1); 2ρ from widening by ρ on each side, 1/D from the ceiling in `few_nodes`,
8/(Dρ) the Fejér tail; each is what this route gives. Conventions: l = 0 (only the free point), l = 1 (whole
circle, free point at a), l > 1 excluded by l ≤ 1 (`test` would then be ≡ 1), a outside [0, 1) by fract
(tested with a − 3, a + 2). Own code: grids, cluster, random, ties, 521-grid with D = 512 (deviation 1 against
bound 185.5).
(b) Signed control: N = 2(D + 1), weights (−1)^i: F_k = Σ(−e(k/N))^i = 0 for |k| ≤ D (ratio ≠ 1 since
k ≢ D + 1 mod N), W = 0, so the right side is 0 while hits on [0, 1/N) is 1. Nonnegativity IS a printed
hypothesis (`hw` of `discrepancy`, `Grid.mask`, `hw` of `brackets`).
(c) `uniform`: derived (§1); 256D²B recomputed. Order of quantifiers, as printed: Grid (mask) and D, P, ρ, η;
then ∃ E; then j ∉ E, the cut u, v and a, l, so cut and arc vary with the parent. The cast ℤ → ℝ of k is
`mode_bound`'s. The error (loss + η)·b is absolute: for a block of weight below (loss + η)b it says nothing.
(d) Real substitution (PIRecord): D = T², P = 32T⁴, ρ = η = 1/T (the assignments guessed ρ = 2/T: wrong; with it
one would get 9/T + 1/T²). loss + η = 11/T + 1/T² ≤ 12/T; 4T²·#E ≤ B exact. 12b/T < b first at T = 13; least b
then (32·13⁴)⁵ = 637,700,764,646,701,092,874,886,316,032 ≈ 6.38·10^29 (my FIRST.md estimate 10^40 was wrong).
Best T at b = 10^40, 10^60, 10^100: 42, 420, 42,044 (error 0.286b, 0.029b, 0.0003b). `uniform` says more than
the trivial bounds (loss + η < 1 and #E < 7B/8) first near D = 147, P = 7,543, b ≈ 2.4·10^19; `discrepancy`'s
factor is below one only from D = 66 (min over ρ 8/√D + 1/D = 0.99988; D = 66, ρ = 1/4 gives exactly 1).
(e) Against §2.3 sentence by sentence: §7 above. It delivers §2.3 in finite form for one scale range, more
explicitly than the record (rates, uniform in j). Still needed for §2.4: which parents are long and their count
against B/(4T²) (long parents are a positive proportion of B; constants unchecked here), the §2.1 thresholds
(allowed per parent, since the arc is chosen after E, but their computation is not here), finitely many masks
and both orders by a union of E's, the boundary cells, the same-pair and forbidden-digit counts of §2.2.
(f) Parent grid at small sizes (`parents.py`, `out_parents_grid.txt`): b, B, A, n ∈ {(16, 16, 2, 14),
(21, 441, 441/8, 6), (25, 201/2, 63/5, 8), (32, 32, 4, 28)} (real A, B included), both q, masks zero, full,
binary, rational, adversarial for parent 0 but fixed for all, D ∈ {1, 2, 4}: `below_peak` with `digit_mass`
79,080 cuts, Cauchy–Schwarz 240 parents, score(−k) = score(k), and `good` end to end (with ηb = total(j))
on 44,113,680 arc values: all hold. `one_frequency` and `total_sq` need P⁵ ≤ b (assignments' expectation
that they "do not need the large base" is wrong for these two; right for `below_peak`, `digit_mass`): at the
small sizes the analogue of `total_sq` with P = 32D fails (Σ total² up to 13.2 × Bb²/4 at b = B = 16, D = 4), so
that hypothesis is not idle. Information at the least admissible size (`sample.py`, P = 32, D = 1,
b = B = 32⁵, full mask, not certified beyond the stated double-precision sums): the parents where g′ = 1
(x = 4/9 for q = 3/2, 8/27 for q = 2/3) have peak ≈ 0.76b and 0.74b; generic parents peak ≈ 10 and 3; only
a few parents are stationary, so `power_scale` has large room there. Notes' counts: §6.
(g) Rules of claim 349: §5.

## Mutants (all seven)

- Nonnegativity dropped: FAILS (signed control, D = 1, 2, 3, 5, 12, 40: right side 0 to 10^-57, deviation 1).
- `loss` without 8/(Dρ): CANNOT FAIL on anything I found: strongest form (ρ → 0) max deviation ≤ W/D + R; hill
  climbing from near-extremal sets, largest (maxdev − R)/(W/D) 0.40; the exact extremal N = D + 1 equally
  spaced unit points gives D/(D + 1) < 1. Vaaler's form of the Erdős–Turán inequality, as I recall it
  (deviation ≤ W/(K+1) + 2Σ_{k≤K}(1/(K+1) + 1/(πk))|F_k|, coefficient ≤ 2 per pair), would make this mutant
  true: room, not a pass. Not re-derived here.
- 2T² in place of 4T²: weaker, implied; room.
- 6b/T in place of 12b/T: not testable (trivially true for T ≤ 6; T ≥ 7 needs b ≥ 2.7·10^24); the proof gives
  11/T + 1/T² > 6/T, so it does not reach 6; truth unknown.
- P⁴ ≤ b: not run (least instance b = 2^20 with up to 917,504 parents of 2^20 digits ≈ 10^12 terms, far over
  ten minutes); the sample above suggests room; untested.
- E chosen after the arc: weaker; the printed statement is the strong one (∃ E before ∀ cut, arc, f).
- w_r ≤ 2: not testable at reachable sizes (trivially true for T ≤ 6); the proof breaks at `power_scale`
  (|w| ≤ 1) and `digit_mass`; scaling gives 24b/T only.

## What I could not check

The end statements `uniform`, `intervals`, `all_arcs` on any instance where they have content; the mutants
6b/T, P⁴ ≤ b, w_r ≤ 2 (sizes); the Vaaler citation (from memory, supported only by my search).

## Rule breaches of my own

One `python3` call on the shared reading machine to edit two of my files (about a second) without the load reading, `timeout 20`
and `-I`; one `sleep 1` on the M4 inside a kill command; one run on the M4 started with a 3000-s limit and
stopped by its recorded PID within ten seconds, then restarted with 580 s. No other.
