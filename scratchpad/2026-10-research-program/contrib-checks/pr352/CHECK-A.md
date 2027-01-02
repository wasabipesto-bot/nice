# Check of pull request 352 (`contrib/lumen/first-level/`, claim 351), referee A

**Verdict: PROVED AS STATED** (by reading; Lean not compiled by me), for both end statements `any_scale` and
`first_level`, taking as given, exactly as their sources state them: of 350 `discrepancy`, `brackets`,
`mode_count`, `mode_bound`, `loss_scale` and the definitions `Arc`, `controls`, `hits`, `test`, `loss`, `modes`,
`fourier`, `remainder`; of 346 `powers`, `along` and the definitions `domain`, `Curved`, `coord`, `phase`, `bend`
(the assignments file names only 350: 352 also stands on 346); of C4.72 `wave`, `point`, `between`; of C4.73
`Lumen.Second.second_derivative`; of C4.86 `line`. No error, no gap. Slips: one sentence of the notes' control
(the error "3n/4" holds for the half-open arc only, see (e)); three expectations of the assignments file are wrong
(ρ is 1/T, not 2/T; the mutant b/16 ≤ A and the mutant 350T³√b are room, not failures).

**Statement that may be recorded.** For real A, b and natural n with 1 ≤ b, b/8 ≤ A, A + (n − 1) ≤ b (natural
subtraction; at n = 0 this asks A ≤ b), q = 3/2 or 2/3, natural T ≥ 1, 0 ≤ l ≤ 1 and any f with `Arc a l f`
(values in [0, 1], f = 1 where 0 < {y − a} < l, f = 0 where {y − a} > l, free at the two endpoint classes):
|Σ_{j<n} f(b((A+j)/b)^q) − l·n| ≤ 11n/T + 700T³√b (`any_scale`); if moreover (700T⁴)² ≤ b, the error is at most
12b/T (`first_level`). Nothing below b ≈ 1.03·10^14 (`any_scale`) or 7.23·10^14 (`first_level`) says more than
the trivial bound n; for the record's four pieces, nothing below 5.4·10^15 (see (c), (d)).

Files: `A/FIRST.md` (before the proof), `A/exact.py` → `A/exact.out` (exact arithmetic), `A/count.py` →
`A/g.out`, `A/f_small.out`, `A/f_large.out`, `A/f_xl.out` (counts with exact fractional-part location).
Computation on the M4 only, nice 19, one process at a time.

## 1. Proved as stated? (A: every line of the four modules read, the notes' derivation followed)

- `Window` (FLBend 10–13): `size : 1 ≤ b`, `lo : b/8 ≤ A`, `hi : point A 1 (n-1) ≤ b`, i.e. A + ((n−1 : ℕ):ℝ)·1 ≤ b.
- `sized`: (n−1) ≤ b − A ≤ 7b/8 ≤ b. `population` (b ≥ 8): n ≤ (n−1) + 1 ≤ 7b/8 + 1 ≤ b. Both correct.
- `domain_at`: coord 1 b 0 t = (t + 0/1)/b = t/b ∈ [1/8, 1] for t ∈ [A, A + (n−1)]: from b/8 ≤ A and A + (n−1) ≤ b. Correct.
- `curved_mode`: phase g 1 b h 0 t = h·b·g(t/b); `along` (346) gives the derivatives speed = h·u(t/b) and
  bend = (h/b)·v(t/b); with v ∈ [1/5, 16] (`Curved.bounds`) and v ≥ 0: |bend| ∈ [|h|/(5b), 80·|h|/(5b)]. Applied:
  `second_derivative` with C = 80, μ = |h|/b/5, M = b, r = A: its hypotheses 0 < μ (|h| > 0, b > 0), 1 ≤ C,
  1 ≤ M (= `size`), (n−1) ≤ M (= `sized`), continuity on [A, A + (n−1)], both derivatives and both bounds on
  the open span `between A 1 n`. Its bound 4CM√μ + 9/√μ = 320b√μ + 9/√μ. Correct.
- `control`: recomputed in (a). `large_scale`: recomputed in (c).
- `single`: q = 3/2 uses `powers` with σ = 1 (g = x^(3/2)); q = 2/3 uses σ = −1 (g = −x^(2/3)) and mode −h:
  (−h)·b·(−((A+j)/b)^(2/3)) = h·sample. Both signs of h and both graphs covered (the claim's first rule).
- `combined`: the Fourier coefficient with unit weights is Σ_j e(k·sample_j); `mode_bound`: 1 ≤ |k| ≤ T²;
  `mode_count`: 2T² modes; so remainder(T², range n, 1, sample) ≤ 2T²·350T√b = 700T³√b. Correct.
- `any_scale`: `discrepancy` with D = T² (> 0), ρ = 1/T, w ≡ 1, S = range n: |hits − l·n| ≤ loss(T², 1/T)·n +
  remainder; `loss_scale`: loss ≤ 11/T; so `controls (range n) 1 sample (11n/T + 700T³√b)`, and `brackets`
  passes from the half-open `test` to every `Arc`. Correct.
- `first_level`: `any_scale`, then n ≤ b (`population`, b ≥ 8 from `large_scale`) and 700T³√b ≤ b/T: 11b/T + b/T. Correct.

Scan of the four files for `#eval`, `run_cmd`, `IO`, `unsafe`, `initialize`, `implemented_by`, `extern`, `elab`,
`macro`, `syntax`, `native_decide`, `sorry`, `admit`, `axiom`, `opaque`: no hit. Lines 57/51/39/38 as listed.

## 2. Is the object the record's object?

Phase: `wave x` = exp(2πix) (C4.72), arcs on the circle through `Int.fract`; the phase is b·g(k/b) with
g(u) = u^(3/2) or u^(2/3), k = A + j: the record's {b·g(k/b)} of C4.38 §2.2. Differences: A and b real (record:
integers k, integer base b): **wider**; the window is any run of consecutive indices with k/b in the closed
[1/8, 1] (record: a fixed subinterval of a half-open piece): **wider**; the arc test allows every endpoint
convention: **wider**. The error is absolute (relative to nothing; the record's "asymptotically uniform" is
error o(n) for a fixed subinterval): **explicit constant**, rate O(b^(7/8)) by the notes' choice of T.

## 3. Hypotheses as the sources state them; together; met by the record

`any_scale`: `z : Window A b n`, `hq : q = 3/2 ∨ q = 2/3`, `ht : 0 < T`, `hl : 0 ≤ l`, `hl' : l ≤ 1`,
`hf : Arc a l f`. `first_level`: the same and `hb : (700*(T:ℝ)^4)^2 ≤ b`. They hold together (b = (700T⁴)²,
A = b/8, any n ≤ 7b/8 + 1, f the half-open indicator); none is vacuous; `Window.size` is implied by `hb` in
`first_level`. The record's use (§2.2: k/b in [1/4, 4/9) or [8/27, (199/200)³) and, for the slow order,
[1/8, 8/27) or [4/9, (199/200)²)) meets the window for every b ≥ 1 (all four inside [1/8, 1]); T is free and
the record's "b large" meets `hb` for each fixed T. (The compile report was not there when this was written:
the statements above are from the sources, not from a Lean printout.)

## 4. Constants re-derived

Second derivative bounds, C = 80, μ = |h|/(5b), 320 + 27 = 347 ≤ 350, the sharp constant 163.24, loss 10/T + 1/T²
≤ 11/T, 2T² modes, 700T³√b ≤ b/T from √b ≥ 700T⁴, n ≤ 7b/8 + 1 ≤ b at b ≥ 8, 11 + 1 = 12: all in (a)–(c),
exact (`A/exact.out`). Room: 350 could be 164 (so 700 could be 327), 11 could be 9 (ρ = 2/T gives loss
8/T + 1/T²), 12 could be 10.

## 5. Rules of claim 351 (issue 351), one by one

- Either sign or either graph fails: no; both σ and both signs of h in `single` (reversed sign for q = 2/3). Met.
- A derivative hypothesis fails at the range boundary: no; `Curved` holds on the closed [1/8, 1], the window is
  closed at both ends (x = 1/8 and x = 1 reached), g'' at the ends recomputed in (a). Met.
- The error cannot be made o(b) with a stated scale: it can: T = ⌊(b/700²)^(1/8)⌋ gives 12b/T = O(b^(7/8)). Met.
- A positive proportion of indices thrown out: none; no exceptional set. Met.
- The passage to arcs assumes no endpoint ties: no; `Arc` leaves f free at both endpoint classes, `brackets` handles it. Met.
- Empty and short ranges, both ends, exact hits, zero-curvature control: in `check.py` (n = 0, 1, 2, A = b,
  the ties at b = 64, q = 1); reproduced with my own code in 6 and (e), (f). Met.

## 6. The contributed controls (`check.py` read, not run; own code)

288 mode sums (4 b × 2 q × 6 windows × 6 h) and 768 arc counts (× 4 a × 4 l): reproduced, all inside the
inequalities `check.py` asserts (`A/g.out`); my largest |S_h|/(320b√μ + 9/√μ) is 0.007033 (not compared with
the contributor's printed value: their script not run). Arc counts exact (fractional parts located by integer
roots with 96 bits, endpoints dyadic, so the comparisons are exact); the floating evaluation `check.py` uses
agrees with the exact count in all 768 cases. Ties at b = 64: 64·(16/64)^(3/2) = 8 and 64·(8/64)^(2/3) = 16,
exact integers (detected exactly). The control inequality 3nT > 48b and the five substitutions
2T²·350T·(700T⁴)·T = (700T⁴)² for T = 1, 2, 13, 32, 100: reproduced exactly.

## 7. Differences from the recorded text

- The record's "asymptotically uniform, also on each fixed subinterval": here explicit and uniform over all runs
  of indices and all arcs: **explicit constant**, **wider** (ranges as in 2).
- The record gives O_h(√b) per mode; here 350·T·√b for 1 ≤ |h| ≤ T²: **explicit constant**.
- The record's "approximating periodic interval indicators above and below by trigonometric polynomials": here
  350's node sum of Fejér weights with D = T², ρ = 1/T (`discrepancy`, `brackets`): **explicit constant**.
- No error, nothing narrower except the window's demand A ≤ b at n = 0 (**narrower**, harmless: the sum is empty).

## 8. What the record may state, and must not

May state: "In Lean (given pull requests 346 and 350 as stated, C4.72, C4.73, C4.86), for q = 3/2 or 2/3, every
run of consecutive (real) indices A + j with (A+j)/b in [1/8, 1] and every circular arc with any endpoint
convention, the count of the phases b((A+j)/b)^q in the arc differs from l·n by at most 11n/T + 700T³√b, and by at
most 12b/T when b ≥ (700T⁴)²; error O(b^(7/8)) uniformly; no exceptional index: C4.38 §2.2's first sentence with
explicit constants." Must not state: that §2.2 (the count of long cells, their moving thresholds, the subdivision,
the integral 0.608, the forbidden set, the same-pair repeat, the 0.007b) is in Lean, that the positive start is
proved, or that anything here says more than the trivial bound below b ≈ 10^14 (10^15 to 10^20 for the pieces).

## 9. Anything that should stop the recording

Nothing, provided the compile prints the statements read here and pull requests 346 and 350 stand.

## Common points (i) to (iv)

(i) Both end statements formalise C4.38 §2.2, lines 148 to 160: "The phases {b g(k/b)} at fast left endpoints are
asymptotically uniform, also on each fixed subinterval of the piece", with its proof sentences ("the second
derivative in k of h b g(k/b) has magnitude comparable to |h|/b … O_h(√b) … Approximating periodic interval
indicators above and below by trigonometric polynomials gives uniform distribution"). They do NOT give the rest of
§2.2 (lines 160 to 171: the subdivision with the thresholds of §2.1 that move with the slope, the count of long
cells, the integral, the forbidden set, the same-pair repeat), nor §2.1 or §2.4. Ranges: b real ≥ 1 (and
(700T⁴)² ≤ b for `first_level`), every j < n, a real start A. First level only: no parents, no mask, no
exceptional set, so the §2.3 questions of quantifier order do not arise; the arc and the window are universally
quantified. Error: absolute, 12b/T, not relative to n: for a window with n ≤ 12b/T it says nothing. The record's
§2.3 route (mean square over the slope) concerns parents and is not used here; for §2.2 the contributed route
(second-derivative bound per mode, then a trigonometric majorant) is the record's own, and it delivers MORE than
the sentence (an explicit rate, uniform over windows and endpoint conventions).

(ii) See (c) and (d): `first_level` says more than the trivial bound n only from T = 14, b = 723,136,637,440,000
(and then only for windows with n > 6b/7); `any_scale` at its best T (T = 15) from b = 102,515,624,999,999
≈ 1.03·10^14; on the record's pieces from b ≈ 5.40·10^15 (fast right) to 3.16·10^20 (slow left). The
coordinator's expectation (nowhere within reach of a computation) is correct.

(iii) `any_scale`'s hypotheses hold at every b ≥ 1: the statement itself was tested on every window and arc
computed in (f) and 6, and holds, trivially (its right side exceeds n there). `first_level`'s hypothesis holds at
the computed b ≥ 490,000 with T = 1 only, where 12b > n: trivial. Inner statements tested on real data: `single`
and `curved_mode` (true mode sums against their bounds) and the chain through `discrepancy` with the TRUE
remainder (loss(T²,1/T)·n + Σ_{1≤|k|≤T²}|S_k| ≥ the true error over all arcs, T = 1 to 4): hold in every window.

(iv) The hypotheses hold together (section 3); none is vacuous; `Window.size` is redundant under `hb`.

## Points beyond the nine

**(a)** F(j) = h·b·((A+j)/b)^q: F'' = (h/b)·q(q−1)·x^(q−2), x = (A+j)/b ∈ [1/8, 1]. q = 3/2: (3/4)x^(−1/2),
decreasing, 3/4 at x = 1 and (3/4)√8 = 2.1213… at x = 1/8 (square 9/2). q = 2/3 (graph −x^(2/3), mode −h):
(2/9)x^(−4/3), 2/9 at x = 1 and 32/9 at x = 1/8. Both inside [1/5, 16] (1/5 ≤ 2/9; 32/9 ≤ 16), so |F''| ∈
[|h|/(5b), 16|h|/b] = [μ, 80μ], μ = |h|/(5b): the assignments file's ends are confirmed. C4.73 as its source
states it (SDTest lines 47–54): 0 < μ, 1 ≤ C, 1 ≤ M, (n−1) ≤ M, continuity on the closed span, the two
derivatives and μ ≤ |h t| ≤ Cμ on the open span; bound 4CM√μ + 9/√μ; applied with C = 80, M = b. `control`:
b√μ = √b·√(|h|/5) ≤ T√b and √(bμ) = √(|h|/5) ≥ 1/3, so 320b√μ + 9/√μ ≤ 320T√b + 27√b ≤ 347T√b ≤ 350T√b:
correct. Sharp: over 1 ≤ |h| ≤ T² the left side is at most (320/√5 + 9√5)·T√b ≤ 163.24·T√b (exact, `exact.out`).

**(b)** `any_scale` uses 350's `discrepancy` with unit weights, D = T² and **ρ = 1/T** (the coordinator guessed
2/T), then `brackets` (which uses `closed_upper` and `opposite` inside; 352 itself calls neither `closed_upper`
nor `all_arcs`). loss(T², 1/T) = 2/T + 1/T² + 8/T = 10/T + 1/T² ≤ 11/T (1/T² ≤ 1/T; exact at T = 1, 2, 3, 14,
100). 2T² modes × 350T√b = 700T³√b. The window field `point A 1 (n−1) ≤ b` at n = 0: the natural subtraction
gives 0, so it asks b/8 ≤ A ≤ b for an empty sum (harmless narrowing). A real: used only through b/8 ≤ A and the
span; tested with A = b/8 + 1/2.

**(c)** `large_scale`: √b ≥ 700T⁴ gives 700T³√b·T ≤ √b·√b = b, and b ≥ 700² ≥ 8. n ≤ b comes from `population`
(n − 1 ≤ b − A ≤ 7b/8, so n ≤ 7b/8 + 1 ≤ b at b ≥ 8), i.e. from the window and b ≥ 8. Trivial bound: the count
lies in [0, n]; the longest window has n = ⌊7b/8⌋ + 1; 12b/T < n needs 12/T < 7/8 (T ≤ 13: 12/13 − 7/8 = 5/104
> 0, never), so T ≥ 14, b ≥ (700·14⁴)² = 723,136,637,440,000 ≈ 7.23·10^14; exactly 12b/14 =
619,831,403,520,000 < n = 632,744,557,760,001. The coordinator's arithmetic is right. `any_scale` at its best T:
T = 15, smallest integer b = 102,515,624,999,999 (T = 14: 104,944,999,537,776; T = 16: 109,951,162,777,599;
exact bisection through squares).

**(d)** The record's four cases as windows: fast left (t² ∈ [1/4, 4/9), g = u^(3/2), q = 3/2), fast right
(t³ ∈ [8/27, (199/200)³), g = u^(2/3)), slow left (t³ ∈ [1/8, 8/27), phase b·u^(2/3)), slow right
(t² ∈ [4/9, (199/200)²), phase b·u^(3/2)). All inside [1/8, 1]; slow left starts at exactly 1/8, allowed (A = b/8,
closed `domain`). Covered for every b ≥ 1. First size where `first_level` beats n on the whole piece (exact):
fast right T = 18, b = 5,399,780,682,240,000; slow right T = 22, b ≈ 2.69·10^16; fast left T = 62, b ≈ 1.07·10^20;
slow left T = 71, b ≈ 3.16·10^20. Not here, and the notes say so (lines 37–40): the long cells and their
thresholds d(a(t)) moving with the slope (§2.1, subdivision, mesh to zero), the passage from arcs to cells, the
integral > 0.608, the loss 2(3b/10) to the forbidden digits, the same-pair repeat, the 0.007b.

**(e)** q = 1, T = 32, b = (700·32⁴)² = 538,760,697,610,240,000 (the hypothesis with equality), A = b/8 =
67,345,087,201,280,000 (an integer), n = 7b/8 + 1 = 471,415,610,408,960,001: every phase A + j is an integer.
Arc a = 0, l = 1/4 with f = 1 at the integer class (half-open [0, 1/4)): count n, error 3n/4 ≈ 3.54·10^17 >
12b/T = 202,035,261,603,840,000: the control holds. With f = 0 there (open arc (0, 1/4), also an `Arc`): error
n/4 ≈ 1.18·10^17 < 12b/T. **The notes' "the error on [0, 1/4) is 3n/4" holds for the half-open convention only**
(a slip; the control stands, one arc suffices; with l = 1 and f = 0 at the integers the error is n).

**(f)** Own code (`A/count.py`): fractional parts located exactly by integer square and cube roots at 96 bits,
integer phases detected exactly, the supremum of |count − l·n| over ALL `Arc` tests computed as max d − min d + 1
with d_i = i − n·u_(i) on the sorted fractional parts (certified within 2n·2^(−96)). Per b, eight windows: the
full [⌈b/8⌉, b] for both q, A = b/8 + 1/2 for both q, and the four pieces of (d). Sizes b = 64, 96, 100, 512,
1000, 2048, 4096, 10^4, 2^15, 2^16, 10^5, 2^18, 10^6, 2^20, 2^22, 10^7 (at 10^7 seven of the eight windows: I cut the run under the ten-minute rule; the slow right piece at 10^7 was not computed). Results (tables in
`A/f_small.out`, `A/f_large.out`, `A/f_xl.out`): the true error over all arcs is at most 1.42·√b in every window
(largest 1.410·√b at b = 10^5, A = b/8 + 1/2, q = 3/2); the bound 11n/T + 700T³√b at its best T is between 557
(b = 64) and 24,836 (b = 10^7) times the true error; √b is the right scale of the true error at these
sizes. Mode sums |S_h|, 1 ≤ h ≤ 16: at most 2.15·√b; at most 0.0031 of 350⌈√h⌉√b and 0.0066 of 320b√μ + 9/√μ
(stationary phase makes |S_h| ≍ √b: the √b of C4.73 is the true scale, its constant loose by about 150). The
chain through `discrepancy` with true remainders held in every window. Ties: every integer phase counted exactly
(b = 64: A + j = 16, q = 3/2 gives 8; A + j = 8, q = 2/3 gives 16; up to 83 integer phases per window at b = 2^22).
Information on looseness only, not a test within the range of the statements.

**(g)** See 6: 288 sums and 768 arc counts reproduced; five substitutions and the control inequality exact.

**(h)** See 5: all six rules met.

## Mutants (exact arithmetic in `A/exact.out`)

- 350T³√b in place of 700T³√b: **room** (cannot fail): the sharp mode constant 163.24 gives 2T²·163.24·T√b
  ≤ 327T³√b by the same route; FLScale loses only constants.
- (700T³)² ≤ b in `first_level`: the step 700T³√b ≤ b/T fails (at b = (700T³)², 700T³√b = b > b/T for T ≥ 2;
  computed at T = 2 and 14), and no other T in `any_scale` repairs it. Whether the weakened statement is false is
  not decidable at a reachable size (it says more than n only for T ≥ 14, b ≥ 3.69·10^12). Proof fails; truth open.
- b/16 ≤ A: **room**: on [1/16, 1] the curvatures stay in [1/5, 16] (q = 2/3: (2/9)·16^(4/3) ≈ 8.96, exact
  through cubes; q = 3/2: 3) and n ≤ 15b/16 + 1 ≤ b at b ≥ 16; only 346's fixed `domain` = [1/8, 1] stops the Lean
  proof as written. (For q = 2/3 the bound 16 holds down to x ≥ 72^(−3/4) ≈ 0.0404.)
- q = 1: **fails**: the exact counterexample of (e).
- 5n/T in place of 11n/T: not reachable by this route (min over ρ of loss(T², ρ) = 8/T + 1/T² > 5/T); not
  decidable at a reachable size. 9n/T does hold by the route (ρ = 2/T): room between 9 and 11.
- 6b/T in `first_level`: not reachable (11·7/8 > 6; with ρ = 2/T the route gives 10b/T); not decidable at a
  reachable size. 10b/T holds by the route: room between 10 and 12.

## What I could not check; rule breaches; a declined action

Lean not compiled by me. The compile report `contrib-checks/compile-2027-01-01d/REPORT.md` did not exist when my
verdicts were written; it appeared afterwards and I compared it then: the four modules exit 0, no warnings, and
`logs/Check352.log` prints `Window`, `sample` and all ten theorems exactly as read above (the same hypotheses,
`11 / ↑T * ↑n + 2 * ↑T ^ 2 * (350 * ↑T * √b)` and `12 * b / ↑T`), axioms propext, Classical.choice, Quot.sound
only; it prints `second_derivative`, `discrepancy` and `brackets` as I quoted them. No difference. The statements of 346, 350, C4.72, C4.73 and C4.86 that 352 uses were read as stated, not
refereed; no doubt about them arose. If 350 were withdrawn: `Window`, `sample`, `sized`, `population`,
`domain_at`, `curved_mode`, `control`, `large_scale`, `single` stand, `combined`, `any_scale`, `first_level` fall.
If 346 were withdrawn: `control`, `large_scale`, `sized`, `population` stand (and `domain_at` with its two
definitions), the rest falls. If C4.73 were withdrawn: `curved_mode` and everything after it falls.
Rules: nothing computed on the shared reading machine (file handling and `awk` summaries only); on the M4 nice 19,
one process of mine at a time, the busy count read before each start (0, 0, 0, 3) except before one rerun of
`exact.py` of about a second; the last run (b = 10^7) cut by me with its recorded PID, nothing of mine left running
there. Section 3 above says the statements were read from the sources: that remains true; the compile printout
agrees. One action was declined by the harness: a shell append
of the later sections of this report while one figure was still a placeholder for a run not yet finished; I
did not repeat it; these sections were written afterwards with the Edit tool, with figures taken from finished
output only.
