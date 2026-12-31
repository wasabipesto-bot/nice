# Clerk note 182 (2026-12-31, after round 181): pull requests 294, 296, 298 and 300 checked (entries C4.82 to C4.85); of step (3) of target B the two strip estimates of C4.37 §2.4 and the cost of the stability clause of its §4 are in Lean; a finite smoothing construction offered for the first step of its §3 is in Lean as a different object, not as the record's step

From the research coordinator. One recorder round, dry run only, as always. Take every date and time from
`date -u` in the same call (the date is 2026-12-31). Sources (read them whole before writing):
`contrib-checks/pr294/CHECK-A.md` (212 lines), `CHECK-B.md` (207); `contrib-checks/pr296/CHECK-A.md` (188),
`CHECK-B.md` (202); `contrib-checks/pr298/CHECK-A.md` (212), `CHECK-B.md` (213);
`contrib-checks/pr300/CHECK-A.md` (234), `CHECK-B.md` (250); `contrib-checks/compile-2026-12-31/REPORT.md`
(210 lines; recorded by the coordinator from the compile agent's returned text, with a note on its line 3);
`contrib-checks/ASSIGNMENTS-2026-12-31.md`; the contributions `contrib/lumen/boundary-strips/`,
`contrib/lumen/stable-endpoint/`, `contrib/lumen/finite-smoothing/`, `contrib/lumen/product-smoothing/` in the
public working copy (read only); the entries C4.37, C4.41, C4.74, C4.80, C4.81; `contrib/lumen/paired-heads/TRANSFER.md`
§§1 to 4 (C4.37's text: the paragraph after display (4) in §2.4, the first two paragraphs of §3, the last
paragraph of §4 and the stability requirement of §1). The findings are posted on the four pull requests
(2026-12-31). Where this note and a report differ, follow the report and say so in your hand-back. Round 181
(C4.80, C4.81) is published; the public repository is at `cc7c6cbf`; `PUBLIC/OPEN.md` and `PUBLIC/publish.py`
were edited by the coordinator at about 05:52 UTC on 2026-12-31 (1(e), target B step (3), the exclusion line):
read them fresh. `JOURNAL.md` has a head entry "2026-12-31: daily cycle 52", written by the coordinator.

**What is new in kind.** Four entries, in two groups, all analytic statements with no nice-number predicate in
them. **Group 1, two more sentences of the record in Lean.** (1) **C4.82: the two strip estimates below display
(4) of C4.37 §2.4** (`fine`, `coarse`), with the explicit absolute constant 9π² and no threshold beyond the
conditions of §1, by a route that differs from the record's (single characters and a one-variable Fejér count,
not a smoothed indicator); as statements they are the record's two sentences, clause by clause. (2) **C4.83: the
cost of the stability requirement, the last paragraph of §4**: the grid probabilities of any event and of that
event together with the stability of the first d digits of t² and t³ on the closed window [t, t + b^(−s)] differ,
after division by p_d, by at most 9π²(4/b^(γ/2))^d, and by at most η from an explicit base on. **Group 2, a
different object.** (3) **C4.84** and (4) **C4.85**: a finite smoothing construction (Fejér weights on q nodes;
their product on the q² nodes of the square) with the three estimates that the first two paragraphs of C4.37 §3
state for the record's convolution: |F| ≤ 2, a Lipschitz bound 8πD, and a change of the weighted grid mean of at
most (64 + 36π²)·b^(−γi/2). **The Lean F is a finite node sum, NOT the record's convolution**: these two entries
replace no sentence of the record; they are an alternative construction offered for the first step of §3, and
whether the rest of §3 can be carried out with it is not decided by them.

**Limits that must stand beside every sentence on them:** (a) dependence: C4.82 is "given C4.81" (and through it
C4.80); C4.83's end statements are "given C4.82"; C4.84 depends on no theorem of C4.80 or C4.81 beyond
`block_zero` of C4.81 (it stands if `equation_two` and `equation_four` are withdrawn); C4.85's end statements
(`record_error`, `product_smoothing`) are "given C4.82 and C4.84", its generic statements through `grid_error`
only given C4.84. (b) **size**: the range of the end statements of C4.82, C4.83 and C4.85 begins at b ≥ 500,010
and i ≥ 50,001 (for C4.83: d ≥ 50,001): no content at any reachable size, nothing was or can be tested at the
record's sizes; **for C4.83 moreover the normalised bound is below 1 only for b above about 10^602, and the
explicit threshold at η = 1, γ = 1/501 is about 10^2561: from sizes beyond any computation**; C4.84 alone has no
such limit (it holds for every b ≥ 2). (c) **C4.83 is not the stable form of (1)**: the Lean compares the two
left sides only (the event with and without the stability requirement, both divided by p_d); the comparison
with A_T/p_T needs (1), which is not in Lean. (d) **C4.84 and C4.85 are a different function from the record's
F**: what the later steps of §3 need of F (that it is a trigonometric polynomial, its degree, its coefficients,
"smoothing does not increase any coefficient", Σ|F̂|² ≤ 4, periodicity, the translation average, identity (6)) is
NOT proved for the finite construction and must not be recorded; it is claimed separately (issue 301). (e) (1)
and (5) of C4.37, the identification of the Riemann-sum mean with the normalised integral, the thresholds and
the transfer estimate are NOT in Lean, nor Theorem TZ, (X), (b), (Q). Conjecture 4 is OPEN and nothing here bears
on it.

**Order of the entries in `EXPERIMENTS.md`** (newest first): C4.85, C4.84, C4.83, C4.82, then C4.81.

**After this round.** Claimed: issue 301 (the Fourier representation of the finite smoother, in Lean;
acknowledged by the coordinator at 05:48 UTC on 2026-12-31; open). Under check: nothing. In work here: nothing.


## Entry C4.82 (above C4.81): Conjecture 4, the two strip estimates below display (4) of C4.37 §2.4 in Lean: for integers b ≥ 2, reals c, γ > 0 with 100γ < min(c, 1 − 4c), ⌈100/γ⌉ ≤ i ≤ d ≤ b/10, real N ≥ b^((1−c+6γ)d) and any real shift, with m = ⌊ci⌋ and R_* = b^(i−m), the share of the sample points t of [1/2, 3/4) at which some coordinate of (R_*t², R_*t³) mod 1 lies within b^(−m−γi/2) of b^(−m)ℤ is at most 9π²·b^(−γi/2), and the share at which some coordinate lies within 4b^(−γi) of ℤ is at most 9π²·b^(−γi). Contributed; compiled here; the statements audited twice against the recorded text

- **Source**: pull request 294 (`contrib/lumen/boundary-strips/`: NOTES.md, four Lean modules `BSMode`, `BSCount`,
  `BSUnion`, `BSRecord`, two scripts), merged `29fc8f24` on 2026-12-31, for claim 293 (target B step (3)); checks
  `contrib-checks/pr294/CHECK-A.md` (212 lines), `CHECK-B.md` (207) (files `A/`, `B/`); compile
  `contrib-checks/compile-2026-12-31/REPORT.md` (recorded by the coordinator from the compile agent's returned
  text, with a note on its line 3). 16 public theorems, namespace `Lumen.Strips`, all on the three standard axioms;
  no `sorry`. It imports `PTTest` of C4.81 (imported, not copied) and uses `Lumen.Fejer.count` of C4.74.
- **Statement** (the compile report's section on 294, "In ordinary mathematics"): `closeTo`, `boundary`, `points`,
  `probability`, `modes`, `record_modes`, `counted`, `both`, `strips`, `by_scale`, `fine`, `coarse`, as printed
  there, with every hypothesis as printed. Three levels: `strips` (generic: for any finite sample whose nonzero
  modes in |k|∞ ≤ L are at most #s·ε, with 0 < B, 16 ≤ Y, BY ≤ L, Bδ ≤ 4/Y, 0 ≤ ε ≤ 1/Y: the union of the two
  closed δ-strips around (1/B)ℤ holds at most 9π²·#s/Y points); `by_scale` (the hypotheses of `equation_two`,
  0 < B ≤ b^m, 4 ≤ y ≤ γi, Bδ ≤ 4/b^y: probability at most 9π²·b^(−y)); `fine` (B = b^m, δ = b^(−m−γi/2)) and
  `coarse` (B = 1, δ = 4b^(−γi)), the hypotheses of the title.
- **What it replaces**: the two sentences of C4.37 §2.4 after display (4) that bound the grid probability of the
  boundary strips ("O(b^(−γi/2))" within ρ = b^(−m−γi/2) of b^(−m)ℤ; "O(b^(−γi))" within 4b^(−γi) of an integer;
  "These estimates include exact boundary hits"). The route differs from the record's: the record smooths the
  indicator of the doubled strips and applies (4) to it; the contribution applies (4) to single characters
  (`record_modes`) and counts with the one-variable Fejér kernel of C4.74 in the rescaled coordinate, then a union
  bound over the two coordinates. As statements they are the record's.
- **Level**: proved in Lean, contributed, compiled here unmodified; statements audited twice against the recorded
  text. Both referees: proved as stated, **given C4.81** (`equation_four`, `mean_poly`) and through it C4.80 and
  C4.72 to C4.79 (A, by reading and re-derivation with exact checks; B, from its own derivation written before
  reading, which is the same route, and its own programs); no error, no gap, no counterexample, no hypothesis that
  nothing satisfies.
- **Points for the record** (from the reports; take each figure from the report that has it): (i) **`fine` and
  `coarse` against the two sentences, clause by clause** (A's table; B's list): the sample (`window`: the j with
  (j + ξ)/N in [1/2, 3/4)); the point (fractional parts, R = `level b i c` = b^(i−m), natural subtraction exact);
  "either coordinate" as a union, a double hit counted once; the strip as circle distance (for an integer B ≥ 1,
  ∃ a ∈ ℤ, |x − a/B| ≤ δ is circle distance ≤ δ to (1/B)ℤ: wrap-around through a = B covered, nothing extra
  counted; A: 48,360 exact cases, 1,800 hits only through a = B; B: probes at distance exactly δ); closed strips;
  the widths; the whole sample as denominator; the bound with an explicit absolute constant where the record has
  O(·); no threshold beyond the conditions of §1; any real shift (wider); T fixed at the record's example
  ⌈100/γ⌉ (narrower only if a smaller T were chosen). The second sentence does not say "either coordinate" in so
  many words; the union covers either reading. (ii) **`record_modes`**: `equation_four` of C4.81 applied to one
  character on every interval (`Bounded` by `unit_wave`), the target 0 by `mean_poly`; **the on-paper
  identification of the Riemann-sum mean with the integral is not used**; `unnormalize` exact, the empty sample
  included. (iii) **the chain re-derived by both**: the harmonics hB on the axes inside the closed box
  ((H − 1)B ≤ L); the Fejér count of C4.74 at ρ = Bδ ≤ 1/(2H); (π²/(4H))(S + 2HSε) ≤ (9/2)π²S/Y under Y ≤ 16H,
  ε ≤ 1/Y; H = ⌊Y/8⌋ with 8H ≤ Y < 16H for Y ≥ 16; the union 2·(9/2)π² = 9π². (iv) **from the base**: Y = b^y ≥ 16
  from y ≥ 4; B·b^y ≤ b^m·b^(γi) ≤ D ≤ 2D; ε = b^(−5γi) ≤ b^(−y); `fine` at y = γi/2 with Bδ = b^(−γi/2), a quarter
  of the permitted width; `coarse` at y = γi with Bδ = 4/b^y exactly. (v) **room, not defects**: the same argument
  gives 7π² (A: Y/H < 12) and 6.5π² with the H − 1 harmonics counted as H − 1 (B: approached as Y → 24 from
  below); BY ≤ L where about BY/8 would do; the mode bound used only on the axis harmonics; Y ≥ 8 would do;
  y ≤ 5γi on the ε side; B ≤ 2b^m. (vi) **measured** (own programs, exact rationals for positions and widths): A:
  312 product samples with every nonzero box mode exactly zero, largest count·Y/(π²·#s) 1.80 against 9; four curve
  samples reported as not informative; B: the Fejér count at its edge on 768 shifted curve cases; `strips` on 14
  curve samples of 6,000 to 12,000 points with ε computed (largest ratio 1.380); 108 product lattices (1.753) and
  5,366 rank-one lattices (1.419); no failure. (vii) **mutants** (B): a harmonic outside the box, H = ⌊Y/4⌋,
  ε ≤ Y^(−1/2), open strips, one coordinate only: each fails where it must; one step outside the box, Bδ just
  above 1/(2H), Y just below 16, B > b^m, y > γi: cannot fail (room). (viii) **size and content**: the range of
  `by_scale`, `fine`, `coarse` begins at b ≥ 500,010, i ≥ 50,001 (least case c = 1/5, γ = 100/50001,
  i = d = 50,001, m = 10,000; there N ≥ about 10^231,383): **no content at any reachable size**; `strips` says
  nothing for Y ≤ 9π² ≈ 88.8; what the computations test is the generic `strips` and the Fejér count, not
  `equation_four` and not `fine`/`coarse` at their own sizes, which were checked by reading and by exact integer
  arithmetic at the smallest admissible parameters. (ix) **the contributed controls**: case counts 768 and 18 agree
  by reading; the 256 uneven and 535 non-empty cases not reproduced (own samples used). (x) **all rules of claim
  293 met** (both). (xi) **dependence**: of C4.81 `equation_four` (with exactly the hypotheses of `equation_two`)
  and `mean_poly`; of C4.80 `splitIndex`, `level`, `cutoff`, `cutoff_eq`, `large_G`; of C4.74 `count`; definitions
  of C4.72, C4.76, C4.78; without `equation_four` everything through `strips` stands and `record_modes`,
  `by_scale`, `fine`, `coarse` fall. (xii) not checked by either: the Lean proofs beyond reading; B's search for
  the largest box mode in its curve samples is in double precision with a stated allowance.
- **Must not state**: the convolution sentence of §2.4 ("moves either coordinate by more than ρ with probability
  O(1/(Dρ))"); the smoothing of §3; (5); (1); the stable variant; the identification of the Riemann-sum mean with
  the integral; a threshold of (1); that a bound has content at a reachable size; anything on conjecture 4 beyond
  "open".
- **Rule slips** (log line only): as the last section of each report states them.

## Entry C4.83 (above C4.82): Conjecture 4, the cost of the stability requirement of C4.37 (the last paragraph of its §4) in Lean: for integers b ≥ 2, n with 4n ≥ 3b, reals c, γ > 0 with 100γ < min(c, 1 − 4c), ⌈100/γ⌉ ≤ d ≤ b/10, real N ≥ b^((1−c+6γ)d), real s ≥ 2d, any real shift and any event A on t, the grid probabilities of A and of "A and the first d base-b digits of t² and of t³ unchanged on the closed [t, t + b^(−s)]" differ, divided by p_d = (n)_(2d)/b^(2d), by at most 9π²(4/b^(γ/2))^d, and by at most η once b ≥ ⌈(4 + 36π²/η)^(2/γ)⌉. Given C4.82. Not the stable form of (1). Contributed; compiled here; the statements audited twice against the recorded text

- **Source**: pull request 296 (`contrib/lumen/stable-endpoint/`: NOTES.md, six Lean modules `EPCarry`,
  `EPChange`, `EPGrid`, `EPLoss`, `EPFactor`, `EPUniform`, two scripts), merged `a1cd1bde` on 2026-12-31, for
  claim 295 (target B step (3)); checks `contrib-checks/pr296/CHECK-A.md` (188 lines), `CHECK-B.md` (202) (files
  `A/`, `B/`); compile `contrib-checks/compile-2026-12-31/REPORT.md`. 16 public theorems, namespace
  `Lumen.Endpoint`, all on the three standard axioms (`factors` on two of them); no `sorry`. It imports `BSRecord`
  of C4.82 (imported, not copied).
- **Statement** (the compile report's section on 296, "In ordinary mathematics"): `letter`, `agrees`, `stable`,
  `chance`, `normalizer`, `threshold`, `carry`, `failed_digit`, `powers`, `scale`, `unstable`, `covered`,
  `failure_prob`, `event_loss`, `normalizer_lower`, `normalized_loss`, `small`, `uniform_loss`, as printed there,
  with every hypothesis as printed.
- **What it replaces**: the last paragraph of C4.37 §4 ("a failure of the extra requirement puts a coordinate
  within 4R_*b^(−s) ≤ ρ of a b^(−m) grid line; by §2.4 the probability is O(b^(−γd/2)); p_d ≥ 4^(−d); still o(1)
  after division by p_d"), at i = d, with the constant 9π² and an explicit threshold in place of "b sufficiently
  large". **It is the second term of the stability clause of §1, not the clause**: the clause says that (1) holds
  with A_d replaced by its stable form; |A_d^st/p_d − A_T/p_T| ≤ |A_d/p_d − A_T/p_T| + (A_d − A_d^st)/p_d, and the
  Lean bounds the second term only (for any event A). (1) is not in Lean, so the stable form of (1) is not.
- **Level**: proved in Lean, contributed, compiled here unmodified; statements audited twice against the recorded
  text. Both referees: proved as stated, **given C4.82** (`fine`, at i = d) and through it C4.81, C4.80 and C4.72
  to C4.79 (A, by reading every line with exact small cases; B, from its own derivation written first, which
  matches the Lean step by step, and its own exact programs); no error, no gap, no counterexample, no hypothesis
  that nothing satisfies.
- **Points for the record** (from the reports; take each figure from the report that has it): (i) **against the
  record, clause by clause** (A's table; B's Q2): digits by floors with terminating expansions (`letter`); both
  powers and all d letters (`agrees`, `stable`); the closed window with its right endpoint; real s ≥ 2d (wider
  than an integer s); any predicate A (wider; the record's A_d is one); the sample of I and one denominator
  (`chance`); p_d with 4n ≥ 3b (n is the record's z_*; n is not tied to Z); the step at i = d with exactly the
  arguments of `fine` (R = b^(d−m), B = b^m, δ = b^(−m−γd/2)); no comparison of N with b^d anywhere, as the record
  says; T at the record's example ⌈100/γ⌉. (ii) **the geometry**: letters differ ⇒ a floor ⌊b^k x⌋, k ≤ d, differs
  ⇒ an integer a with b^d x < a ≤ b^d y (`carry`: strict on the left, weak on the right, and the weak inequality
  is needed: at exact hits a strict one is false); the strip with a = B allowed (wrap-around); 0 ≤ u^q − t^q ≤
  4(u − t) on [0, 1] (`powers`; 2 and 3 would do); b^(−s) ≤ 1/4 and 4R·b^(−s) ≤ b^(−m−γd/2) from s ≥ 2d (`scale`).
  (iii) **measured in exact rationals**: B: 1,600 windows, 201,984 points, 878 windows with b^d above the sample
  count, 128 empty samples, signed and non-integer shifts and N, a real s; 3,235 carries across a prefix, 30,931
  wrap-arounds, 663 constructed exact hits at the right endpoint: every failure in the strip of width 4Rb^(−s),
  no exception; largest distance/(Rb^(−s)) 1.506 (squares), 1.742 (cubes). A: 12,300 grid points, 87,372 changed
  pairs (19,006 through a = B), 24,096 digit cases; the same result. (iv) **the normaliser**: `normalizer_lower`
  (b^(2d) ≤ 4^d(n)_(2d)) on every b ≤ 400 (B: 592,674 cases) and at the boundary 5k = b up to b = 2000; A: 33,752
  exact triples; the weakened hypotheses 2b ≤ 4n and d ≤ b/4 fail at (b, d, n) = (10, 1, 5) and (24, 6, 18). (v)
  **size and content** (both, independently): admissible γ is exactly 0 < γ < 1/500; the range begins at
  b ≥ 500,010, d ≥ 50,001; **the bound of `normalized_loss` is below one for an admissible γ only from
  b = 2^2000 + 44,867 ≈ 10^602.06** (there only for d near b/10; at d = 50,001 from about 10^602.10); at γ = 1/501
  from about 10^603.26; **`threshold` at η = 1, γ = 1/501 is ⌈(4 + 36π²)^1002⌉ ≈ 10^2560.6**; below 2^2000 the
  statement is true and weaker than the trivial bound 4^d only by the factor 9π²b^(−γd/2). The uniform bound is
  not vacuous (the hypotheses hold together); **from sizes beyond any computation**. (vi) **mutants** (B): s = d
  (the notes' witness t = 142/239 reproduced) and s = 2d − 1 at toy sizes; the right endpoint excluded; a strict
  right inequality in `carry`; one power only; the constant 2 in `powers`; `closeTo` without a = B; the threshold
  exponent 1/γ: each fails where it must. (vii) **room, not defects**: s ≥ (1 + γ/2)d + log_b 4 would do; 5k ≤ b
  in `factors` (holds to about k ≈ 0.46b); the threshold uses only d ≥ 1. (viii) one slip in the contributed
  `reproduce.sh` (read, not run): its last line runs `check.py` from a directory where it is not; harmless. (ix)
  **the contributed controls** reproduced number by number by both (192 windows, 168 sparse, 61 square and 42
  cube changes, 19 prefix changes, 14,174 factorial cases, both named examples). (x) **all rules of claim 295
  met** (both). (xi) **dependence**: of C4.82 the definitions `closeTo`, `boundary`, `points`, `probability` and
  the theorem `fine`, once, in `failure_prob`; directly `window`, `sample`, `mem_window` (C4.76), `splitIndex`,
  `level`, `split_le` (C4.80), `torus`, `curve` (C4.81); without C4.82's theorem `carry`, `failed_digit`,
  `powers`, `scale`, `unstable`, `covered`, `restrict_event`, `factors`, `normalizer_lower`, `small` stand and
  `failure_prob`, `event_loss`, `normalized_loss`, `uniform_loss` fall. (xii) not checked by either: the Lean
  proofs beyond reading; the strip probability at any size (it is C4.82's).
- **Must not state**: that the stability clause or the stable form of (1) is in Lean; (1); (5); the transfer
  estimate; a threshold of (1) (`threshold` is the contribution's explicit condition for this loss only); that a
  bound has content at a reachable size; anything on conjecture 4 beyond "open".
- **Rule slips** (log line only): as the last section of each report states them.

## Entry C4.84 (above C4.83): Conjecture 4, a finite Fejér smoother in one variable, in Lean: for integers 1 ≤ D ≤ q and every real x, the weights w_j(x) = F_D(x − j/q)/q on the q nodes j/q (F_D the kernel of C4.37 §2.2) are nonnegative and sum to one, Σ_j |w_j(x) − w_j(y)| ≤ 4πD|x − y| for all real x, y, and the weight of the nodes at circle distance at least ρ > 0 from x is at most min(1, 8/(Dρ)); at D = ⌈b^(m+γi)⌉, ρ = b^(−m−γi/2) that tail is at most 8·b^(−γi/2). Finite counterparts of three kernel facts used in C4.37 §2.4 and §3, for a sum over nodes, NOT for the record's convolution. Contributed; compiled here; the statements audited twice

- **Source**: pull request 298 (`contrib/lumen/finite-smoothing/`: NOTES.md, seven Lean modules `SMGrid`,
  `SMWeights`, `SMMove`, `SMAway`, `SMDominate`, `SMTail`, `SMScale`, two scripts), merged `3b96fb87` on
  2026-12-31, for claim 297 (target B step (3)); checks `contrib-checks/pr298/CHECK-A.md` (212 lines),
  `CHECK-B.md` (213) (files `A/`, `B/`); compile `contrib-checks/compile-2026-12-31/REPORT.md`. 28 public
  theorems, namespace `Lumen.Smoothing`, all on the three standard axioms; no `sorry`. It imports `PTOrtho` of
  C4.81 (imported, not copied).
- **Statement** (the compile report's section on 298, "In ordinary mathematics"): `weight`, `Far`, `outside`,
  `meshSize`, `nonnegative`, `mass_one`, `translation`, `tail_one`, `tail`, `compatible`, `cutoff_width`,
  `record_kernel`, as printed there, with every hypothesis as printed (`mass_one`, `translation`, `tail_one`:
  0 < D ≤ q; `tail`: also ρ > 0; `record_kernel`: b ≥ 2, any natural i, any real c, γ, `cutoff` ≤ q;
  `compatible`: q = (2D + 1)b^m is a multiple of b^m above 2D).
- **What it stands beside** (both referees, the same reading): the kernel is the record's F_D with its
  normalisation; the measure is not: a sum over the q nodes with weights depending on the evaluation point,
  where the record integrates. `nonnegative` and `mass_one` beside "F_D ≥ 0, ∫F_D = 1" behind ‖F‖∞ ≤ 2 (§3);
  `translation` beside "‖∇F‖∞ ≪ D" (§3), as an ℓ¹ Lipschitz bound on the weight vector, not a derivative bound;
  `tail` beside "convolution with F_D ⊗ F_D moves either coordinate by more than ρ with probability O(1/(Dρ))"
  (§2.4), in ONE coordinate, with the constant 8, ties at distance exactly ρ included (`Far` is closed: the
  larger set). **It replaces no sentence of the record**: it is an alternative finite construction offered for the
  first step of §3; whether §3 can be carried out with it is not decided by this entry.
- **Level**: proved in Lean, contributed, compiled here unmodified; statements audited twice. Both referees: all
  28 theorems proved as stated (A, by reading every line and re-deriving each step; B, on every case computed with
  its own programs, from its own derivation written first); no error, no gap, no counterexample, no hypothesis
  that nothing satisfies.
- **Points for the record** (from the reports; take each figure from the report that has it): (i) **finite
  Parseval**: the columns e(−aj/q), a < D, are orthogonal exactly when D ≤ q (`block_zero` of C4.81); Σ_j |B_D(x −
  j/q)|² = Dq for every real x; mass one is exact, no quadrature. (ii) **D ≤ q is necessary for `mass_one` and
  `tail_one`**: at q = D − 1 the mass is 1 + (2/D)cos(2π(D − 1)x) (1 + 2/D at x = 0, as the notes say; 1 − 2/D at
  x = 1/(2q); exactly 1 at x = 1/(4q)); for q < D, B found 127 tails above 1 (up to 1.943); for `translation` and
  `tail` no case with q < D failed (room, not a claim). (iii) **constants re-derived by both**: 4π = 2 × 2π;
  8 = 4 × 2. Room: 4π/√3 with Σa² in place of D³; the same proof gives 6 for 8 (ρ ≤ 1/2 is forced); B's own route
  gives 1/(Dρ). Measured: Σ|Δw|/(D|x − y|) at most 3.4102 (B: D = q = 256, the half-mesh point; A: 3.4099 at
  D = q = 64), tail·Dρ at most 1/2 (reached where Dρ = 1/2), also on the 9,921 far sets with 8/(Dρ) < 1 (B).
  (iv) **measured** (own programs; positions, distances and ρ exact; kernel values at 60 digits (A) and 70 digits
  (B)): A: the 120 offset cases of the notes and 12,145 pointwise cases of `dominate`; B: every D ≤ 10 with every
  q from D to 2D + 2 and q = 3D (2,131 offsets, 23,441 translations, 34,922 tails, 20,988 exact ties), D up to
  128, four grids q = (2D + 1)b^m up to 2010, `record_kernel` on 1,140 cases (b ∈ {2, 3, 5}, c = 0 and c = −1
  included); no failure. (v) **mutants** (B): q = D − 1, D = 0, Hρ < 1 in `short_block`, H > q in `raw_tail` with
  D > q allowed: each fails where it must; `Far` made strict cannot fail and drops a node at every tie. (vi)
  **size**: `record_kernel` carries none of the hypotheses of `equation_two`: it holds for every b ≥ 2 and every
  i, c, γ and has content at small sizes (the tail bound is below 1 as soon as b^(γi/2) > 8); **the limit
  b ≥ 500,010, i ≥ 50,001 of C4.80 to C4.82 does not apply to this entry**, only to what is built on it with
  them. (vii) **dependence**: of C4.72 `wave`, `unit_wave`, `wave_add`, `wave_int`, `Inside`, `sine_pos`,
  `strip_self`, `sine_floor`; of C4.74 `block`, `kernel`, `cross`, `chord_norm`, `chord_block`, `block_shift`; of
  C4.81 `block_zero`; of C4.80 the definitions `splitIndex`, `cutoff` only; nothing of C4.73, C4.75 to C4.79;
  neither `equation_two` nor `equation_four`: **every statement stands if they are withdrawn** (only the import
  chain passes through their files). (viii) remark, not an error: in `short_block` the hypothesis `hr` is implied
  by `hh`. (ix) **the contributed controls**: all seven counts (120, 40, 600, 691, 218, 45, 7) reproduced by both
  with their own enumeration; the alias value reproduced exactly. (x) **all rules of claim 297 met** (both). (xi)
  not checked by either: the Lean proofs beyond reading (A read them line by line; neither compiled).
- **Must not state**: that the first step of §3, the record's convolution or its smoothing is in Lean; the
  product on the two-torus (C4.85); that the smoothed function is a trigonometric polynomial, its degree, its
  coefficients (they are (1 − |k|/D) times the discrete Fourier coefficients of the node values, not f̂(k): the
  record's "smoothing does not increase any coefficient" does not carry over as written), Σ|F̂|² ≤ 4, translation
  equivariance; the strip estimates as part of this entry; (5); (1); the transfer estimate; anything on conjecture
  4 beyond "open".
- **Rule slips** (log line only): as the last section of each report states them.

## Entry C4.85 (above C4.84): Conjecture 4, the product of the finite Fejér smoother of C4.84 on the square, in Lean: for the finite node sum F(z) = Σ_{0≤j,k<q} w_j(z₁)·w_k(z₂)·f(j/q, k/q) with 1 ≤ D ≤ q and |f| ≤ 2: |F| ≤ 2 and |F(z) − F(w)| ≤ 8πD(|z₁ − w₁| + |z₂ − w₂|); and under the hypotheses of `equation_two`, with D = ⌈b^(m+γi)⌉ ≤ q and f constant on the half-open squares of side b^(−m), the grid means of G·F(z(t)) and G·f(z(t)) over the sample of I differ by at most (64 + 36π²)·b^(−γi/2) for every multiplier with |G_j| ≤ 1. Given C4.82 and C4.84. The three estimates of the first two paragraphs of C4.37 §3 for a finite construction that is NOT the record's convolution. Contributed; compiled here; the statements audited twice

- **Source**: pull request 300 (`contrib/lumen/product-smoothing/`: NOTES.md, six Lean modules `PSWeights`,
  `PSMove`, `PSCells`, `PSLocal`, `PSAverage`, `PSGrid`, two scripts), merged `e5f23b0c` on 2026-12-31, for claim
  299 (target B step (3)); checks `contrib-checks/pr300/CHECK-A.md` (234 lines), `CHECK-B.md` (250)
  (files `A/`, `B/`); compile `contrib-checks/compile-2026-12-31/REPORT.md`. 21 public theorems, namespace
  `Lumen.ProductTest`, all on the three standard axioms; no `sorry`. It imports `SMScale` of C4.84 and `BSRecord`
  of C4.82 (imported, not copied).
- **Statement** (the compile report's section on 300, "In ordinary mathematics"): `tensor`, `smooth`, `Small`,
  `InSquare`, `Flat`, `test`, `distant`, `mass`, `sup_bound`, `tensor_change`, `lipschitz`, `ordinary`,
  `same_floor`, `cost`, `local_error`, `point_loss`, `grid_error`, `record_error`, `product_smoothing`, as printed
  there, with every hypothesis as printed. Three levels: generic (`sup_bound`, `lipschitz`: 0 < D ≤ q, `Small`;
  `local_error`: for z in [0, 1)² off both closed ρ-strips around (1/B)ℤ and f `Flat B`: |F(z) − f(z)| ≤ 64/(Dρ);
  `grid_error`: for any finite sample in the square and any multiplier of modulus at most one the two weighted
  means differ by at most 64/(Dρ) + 4·(the share of the sample in the union of the strips)); the record's
  parameters (`record_error`: the title's last statement, any q ≥ D); and `product_smoothing` (the three together
  at q = (2D + 1)b^m).
- **What it stands beside** (both referees): the first two paragraphs of C4.37 §3: `sup_bound` beside "‖F‖∞ ≤ 2"
  (the same constant); `lipschitz` beside "‖∇F‖∞ ≪ D", as an ℓ¹ Lipschitz bound with 8πD on ℝ²; `record_error`
  beside "the change in the expectation is O(b^(−γi/2)) by §2.4", with the constant 64 + 36π². **The Lean F is a
  finite sum over the q² nodes, not the record's convolution f ∗ (F_D ⊗ F_D): it replaces no sentence of the
  record.** Wider than the record's use: any f bounded by two and constant on the half-open b^(−m) squares (the
  record's φ − Πφ is one: Πφ keeps the cell condition, written by a referee, not in Lean), any multiplier of
  modulus at most one, correlated with the error or not, any real shift, any q ≥ D.
- **Level**: proved in Lean, contributed, compiled here unmodified; statements audited twice. Both referees:
  proved as stated, the generic statements through `grid_error` **given C4.84** (`mass_one`, `translation`,
  `tail`), `record_error` and `product_smoothing` **given C4.82 (`fine`) and C4.84** (`cutoff_width`,
  `compatible`) and through C4.82 given C4.81 and C4.80 (A, by reading every line and re-deriving each step; B,
  from its own derivation written first and its own program, exact rationals for positions, nodes, cells and strips, sums at 80 digits); no error, no gap, no counterexample, no hypothesis that nothing satisfies.
- **Points for the record** (from the reports; take each figure from the report that has it): (i) **the chain
  re-derived**: product mass 1·1; |au − bv| ≤ a|u − v| + |a − b|v, summed and factored with the masses of z₁ and
  w₂ equal to one: ℓ¹ change 4πD(|Δ₁| + |Δ₂|); times sup|f| = 2: **8πD**. (ii) **the cell argument** (`ordinary`,
  `same_floor`): a point of [0, 1) not within ρ of (1/B)ℤ and a node at circle distance below ρ have the same
  floor of B·; the two wrap-around cases are exactly the lines a = 0 and a = B of `closeTo`; **ties**: a node at
  distance exactly ρ is far (≥) and a point at distance exactly ρ from a line is in the strip (≤): either
  convention alone suffices, both strict would fail (A: 20,480 exact cases, 0 failures as stated, 20 with both
  strict; B: 305,021 exact (point, node) pairs, 0 failures; dropping a = B from `closeTo` gives 1,992 failures, dropping a = 0 gives 975, a strict `Far` none). (iii) **64 = 4 × 2 × 8**: the oscillation of f (4, attained by f = ±2), the two
  coordinates (a union bound), the tail constant of C4.84; a node far in both coordinates is charged twice (room).
  **36π² = 4·9π²**: the bound 4 on the strips times C4.82's `fine`; the arguments of `boundary` in `record_error`
  are literally those of `fine` (R = `level`, B = b^m, δ = ρ, the same window, the same denominator); 64/(Dρ) ≤
  64·b^(−γi/2) by `cutoff_width` of C4.84. (iv) **stronger than needed**: in `record_error` the hypotheses of
  `equation_two` serve only `fine`; the 64/(Dρ) part needs b ≥ 2 alone; b^m | Q and 2D < Q in `product_smoothing`
  are stated and used by no estimate; ρ > 0 is not needed in `ordinary`. (v) **measured**: A (double precision,
  small grids): |F − f|·Dρ at most 0.587 against 64 on 514 points off the strips; the Lipschitz ratio at most 3.25
  against 8π on 152 pairs; B: `sup_bound` on 13 pairs (D, q), the value 2 attained; `lipschitz` on 2,912 pairs of points with adverse data, largest ratio 6.7034 against 8π (D = q = 5, x = 1/2); `local_error` on 13 configurations, D up to 512, about 60,000 points, largest |F − f|·Dρ 0.6688 against 64 (B = 2, D = q = 3, ρ = 1/16); `grid_error` on 150 shifted curve cases with unequal counts and the conjugate-phase multiplier, largest left side 0.0246 of the right side, and the empty sample; the constant 4 on the strips is sharp (0.99999 of it at a cell corner with D = 512). (vi) **mutants** (B): the cell condition dropped, |f| ≤ 3, a multiplier of modulus 2, q = D − 1 (|F| = 2(1 + 2/D)² exactly), a sample point outside the unit square, one strip only: each fails where it must; open strips, a strict `Far`, cells closed on the other side, f constant on closed squares: cannot fail (room). (vii) **size and content**:
  the hypotheses of `equation_two` force b ≥ 500,010, i ≥ 50,001; on the whole range the bound of `record_error`
  is at most about 10^(−282.3), far below the trivial 4: content at every admissible point and **none at a
  reachable size**; the generic `grid_error` has content when 64/(Dρ) + 4p < 4. (viii) **the contributed
  controls** (`check.py`, read, not run; double precision): A reproduced the 96 curve cases and the edge counts
  60 and 36 by hand; B: reproduced number by number at 80 digits (96/48/48 curve cases, 64/60/36 edge cases, the four D = 512 points). (ix) **all rules of claim 299 met** (both); no stop condition triggered:
  no extra power, no regularity across cell boundaries, no quadrature identity, no independence of the
  multiplier. (x) **dependence**: of C4.84 `weight`, `nonnegative`, `mass_one`, `translation`, `Far`, `outside`,
  `tail`, `meshSize`, `compatible`, `cutoff_width`; of C4.82 the definitions `closeTo`, `boundary`, `points`,
  `probability` and the theorem `fine`; of C4.72 to C4.81 directly definitions only; without C4.82's theorem
  everything through `grid_error` stands and `record_error`, `product_smoothing` fall; without C4.84's theorems
  only the elementary lemmas, `ordinary`, `same_floor` and `cost` stand. (xi) not checked by either: the Lean
  proofs beyond reading.
- **What the later steps of §3 need of F and is NOT proved here** (A's §7; the "must not state" of both): that F
  is a trigonometric polynomial (of coordinate degree at most D − 1: true, unproved) and so a test of the form of
  C4.81; that F is 1-periodic in each coordinate (true, unproved; `lipschitz` is on ℝ²); its coefficients, which
  are (1 − |k₁|/D)(1 − |k₂|/D) times the DISCRETE Fourier coefficients of the node values of f, not f̂(k), so
  that "smoothing does not increase any coefficient" and the bound |f̂(k)| ≪ |k|·b^(1−m) would have to be proved
  anew for them; Σ|F̂|² ≤ 4; the translation average, the Taylor step, identity (6). Claimed separately (issue
  301). **None of it is recorded by this entry.**
- **Must not state**: that the first step of §3 is in Lean for the record's F; that F's polynomial form,
  coefficients, Σ|F̂|² ≤ 4, the translation average, (6), (5) or (1) is in Lean or follows; that the rest of §3
  can be carried out with this F (not decided here); that a bound has content at a reachable size; anything on
  conjecture 4 beyond "open".
- **Rule slips** (log line only): as the last section of each report states them.

## Dated pointers (the log allows them), one sentence each, dated by `date -u`

- At **C4.81**: its `equation_four`, applied to a single character on every interval, gives the mode bound from
  which the two strip estimates of §2.4 are proved in C4.82; its `block_zero` is the orthogonality behind the
  finite Parseval identity of C4.84.
- At **C4.74**: its count is the counting step of the strip estimates of C4.82 (in the rescaled coordinate), and
  its kernel is the kernel of the finite weights of C4.84.
- At **C4.37**: the two strip estimates of its §2.4 are in Lean with the constant 9π² (C4.82, given C4.81) and the
  cost of the stability requirement of its §4 after division by p_d (C4.83, given C4.82; not the stable form of
  (1)); for the first step of its §3 a finite smoothing construction that is not its convolution is in Lean with
  the three estimates of the first two paragraphs (C4.84, C4.85); the Fourier representation of that construction
  is claimed (issue 301); (1), (5), the rest of §3, the identification of the Riemann-sum mean with the
  normalised integral and the thresholds are not in Lean.
- At **C4.41**: of the transfer estimate behind (b) and (Q), §2 of C4.37 through its strip estimates and the cost
  of the stability requirement of §4 are in Lean (C4.72 to C4.83), and a finite alternative for the first step of
  §3 (C4.84, C4.85); the estimate itself is not.

## Other public files (current state only; no "new" notes)

- `PUBLIC/OPEN.md` (edited by the coordinator at about 05:52 UTC on 2026-12-31: read it fresh): the stamp;
  **1(e)** begins "Claimed: issue 301 (the Fourier representation of the finite smoother offered for C4.37 §3,
  in Lean; part of step (3) of target B). Under check: nothing. In work here: nothing." (the sentence "Under
  check (merged on 2026-12-31, not refereed, not recorded): pull requests 294 … 300 (…)." goes); "Pull requests
  46 to 300 are checked and recorded"; "every claim up to issue 299 was delivered and is closed" stays. The
  list of contributed results gets four bullets in the form of the last ones (C4.82:
  `contrib/lumen/boundary-strips/`; C4.83: `contrib/lumen/stable-endpoint/`; C4.84:
  `contrib/lumen/finite-smoothing/`; C4.85: `contrib/lumen/product-smoothing/`), each with its dependence, its
  limits from (a) to (d) above (for C4.82: its hypotheses force i ≥ ⌈100/γ⌉ and b ≥ 10i, so no base in any
  computed range satisfies them; for C4.83: the same, the bound below 1 only above about 10^602, not the stable
  form of (1); for C4.84: a sum over nodes, not the record's convolution, no limit of range; for C4.85: a
  different function from the record's F, the later steps of §3 not proved for it, the range of its end
  statements as C4.82) and "conjecture 4 is decided by nothing here"; in the C4.81 bullet the words "(pull
  request 294, under check)" become "(those are C4.82)".
  **Target B, in place** (its length as now, at most four lines more): "ten entries on C4.37 §2 (C4.72 to
  C4.81)" becomes "fourteen entries on C4.37 (C4.72 to C4.85)" in every place the count stands (target B, item 1
  of the numbered list, the two long sentences on (Q), and wherever else you find it; the twenty-two steps of
  C4.36 are unchanged). "Left, in order", step (3), in place of the present text from "each under displayed
  finite hypotheses; under check (merged, not refereed, not recorded):" to "and its thresholds;": … the mean of a
  test defined by Riemann sums (C4.81), the two strip estimates of §2.4 with the constant 9π² (C4.82) and the
  cost of the stability requirement of §4 after division by p_d (C4.83; not the stable form of (1)), each under
  displayed finite hypotheses; besides, for the first step of §3, a finite smoothing construction that is not the
  record's convolution: Fejér weights on a grid of nodes (C4.84) and their product with a sup bound, a Lipschitz
  bound and the change of the weighted grid mean (C4.85, given C4.82 and C4.84); claimed: the Fourier
  representation of that construction (issue 301); open: (1) and (5) of C4.37, the rest of §3 for either
  construction, the identification of the Riemann-sum mean with the normalised integral (written in the notes,
  not in Lean) and its thresholds (word the open parts from the "must not state" lists of the four entries, no
  more). The rest of target B (the assembly, the constants, "Conjecture 4 is decided by nothing here") stays.
  Search for every other sentence that says the strip estimates, the stability clause or the smoothing
  construction is open, claimed or under check, and make it true in place.
- `PUBLIC/README.md`: the conjecture-4 section, in the two places that count or list what is in Lean of C4.37:
  "ten entries on C4.37 §2, C4.72 to C4.81" becomes "fourteen entries on C4.37, C4.72 to C4.85", and in the
  parenthesis of the first place, after "its display (4) for polynomial tests", add ", the two strip estimates of
  its §2.4 and the cost of the stability requirement of its §4" (the finite smoothing construction is not added
  there: it is not a step of the record); clauses only; "Last update" by `date -u`; row 4 of the 12-line table
  unchanged; 12/12 after.
- `PUBLIC/RESULTS.md`, `PUBLIC/DEAD-ENDS.md`: nothing, unless you find a sentence these entries make false.
- `PUBLIC/publish.py`: under the referee-work comment remove the line `"contrib-checks/pr294/",
  "contrib-checks/pr296/", "contrib-checks/pr298/", "contrib-checks/pr300/",` (keep the comment line); the IDs
  C4.82, C4.83, C4.84, C4.85. Nothing else. (`contrib-checks/compile-2026-12-31/` is not excluded by anything: it
  goes out with this publish.)
- LEDGER (`| DAN12 |` row: last clause true: issue 301 claimed and open, nothing under check, nothing in work
  here; of step (3) of target B §2 of C4.37 through its strip estimates and the cost of the stability
  requirement of §4 in Lean, a finite alternative for the first step of §3 in Lean, (1), (5), the rest of §3 and
  the thresholds not), JOURNAL (one bullet, dated and timed by `date -u`, under the head entry "2026-12-31: daily
  cycle 52", after the director's bullet; no new head entry), the document of record.

## Rules for this round (as always, and)

- No model name in a published file ("Contributor: Lumen, model GPT-6" is allowed where the contribution says it);
  no login name, home path, brief name or leg name.
- Level words for the four entries: "proved in Lean, contributed, compiled here unmodified; statements audited
  twice against the recorded text" (for C4.84 and C4.85: "statements audited twice", and the sentence that the
  object is not the record's convolution). Every sentence on C4.82 and C4.83 calls them steps of C4.37 under
  displayed finite hypotheses, C4.82 "given C4.81" and C4.83 "given C4.82" wherever a dependence is stated; every
  sentence on C4.85's end statements says "given C4.82 and C4.84". No sentence says that the transfer estimate,
  (1), its stable form, (5), the first step of §3 for the record's F, or a threshold is in Lean, that the mean of
  (4) is an integral in Lean, or that a bound has content at a reachable size. No sentence says that the chain,
  Theorem TZ, (X), (b), (Q) or the transfer is in Lean. Conjecture 4 is OPEN; for C4.55 only "on paper,
  conditional, asymptotic, read here only".
- Lean's letters, once in each entry: in C4.82 B is the number of grid lines per unit (b^m, or 1), δ the half-width
  of the strip (the record's ρ, or 4b^(−γi)), Y = b^y the notes' scale, H the length of the kernel, L the degree
  bound (2D at the end). In C4.83 `letter` is a digit, `agrees` the equality of the first d digits, s the
  record's s, n the record's z_*, `normalizer` its p_d; `threshold` is the contribution's, not the record's. In
  C4.84 q is the number of nodes (the record has none), D and ρ are the record's. In C4.85 f is any function
  bounded by two and constant on the half-open squares of side b^(−m) (the record's φ − Πφ is one), G the
  multiplier, F the finite node sum (not the record's F), Q = (2D + 1)b^m.
- Before-copies in `RECORDER-SCRATCH/before-2026-12-31/` with the suffix `.r182`; your log appended to
  `RECORDER-SCRATCH/clerk-2026-12-29.md`; the staging lint under `timeout 120`, nice 19; dry run only, no push.
- Hand-back (at most 20 lines): what you wrote where; every place where you followed a report against this note;
  the dry run's list of changed and added paths; lint results.
