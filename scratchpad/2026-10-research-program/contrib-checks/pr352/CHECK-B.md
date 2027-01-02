# Check B of pull request 352 (`contrib/lumen/first-level/`, claim 351), referee B

Written 2027-01-02, about 00:09 UTC (from `date -u` at 00:08:43). Lean not compiled by me. I read the four modules
in full, and the statements they use from 350, 346, C4.72 and C4.73. Before reading any proof I wrote my own
derivation of §2.2 (`B/FIRST.md`). My code is in `B/` (`exact.py`, `inner.py`, `scan.py`, with their outputs
`*.out`); every run was on the M4 at nice 19, with at most two processes of mine at a time, none longer than ten
minutes. Referee A's files were not read.

## Verdict

**PROVED AS STATED**, on my reading of the Lean text, for `first_level` and `any_scale`, and for every
intermediate statement. I derived each step myself and it agrees with the contribution's: the curvature ends,
the use of C4.73, `control`, the mode count, ρ = 1/T, `large_scale`, and `population`. The compile agent's log
`contrib-checks/compile-2027-01-01d/logs/Check352.log` (its REPORT.md did not exist yet) prints every statement
exactly as I read it, with exit 0 and only the axioms propext, Classical.choice and Quot.sound. No error and no
gap. I found one slip in the notes (the negative control, under (e)) and one coordinator's expectation that is
wrong (ρ = 2/T, under (b)).

**What may be recorded.** `Lumen.FirstLevel.first_level`: let q = 3/2 or 2/3, T ≥ 1 an integer, b real with
b ≥ (700T⁴)², A real with b/8 ≤ A and A + max(n−1, 0) ≤ b, and n ≥ 0. Then for every circular arc of length
l ∈ [0, 1] and every test f allowed by `Arc a l f`,
|Σ_{j<n} f(b((A+j)/b)^q) − l·n| ≤ 12b/T. `any_scale`: the same for every b ≥ 1 (no threshold), with the bound
11n/T + 700T³√b. Neither says anything until b ≈ 1.0·10^14 (see (c)).

## Q1. Proved as stated?

- Lean: I followed every line of the four modules. `sized` and `population` follow from `Window` (n − 1 ≤ 7b/8, so
  n ≤ b when b ≥ 8). `domain_at` puts t/b in [1/8, 1] on the closed span. `curved_mode` checks each hypothesis of
  C4.73 as printed (C = 80, μ = |h|/b/5, M = b, with 1 ≤ b and n − 1 ≤ b; continuity on the closed span;
  derivatives and bounds on the open span). `single` covers q = 2/3 with σ = −1 and −h in place of h, which
  gives h·b·x^(2/3) exactly. `combined`: there are 2T² modes by `mode_count`, and `mode_bound` gives
  1 ≤ |k| ≤ T². `any_scale` applies `discrepancy` at D = T², ρ = 1/T, weights 1, then `loss_scale` and
  `brackets`. `first_level` uses `population` and `large_scale`. The proof term is consistent at every step I
  read.
- My own programs. The end statements cannot be tested where they say anything. At every computable size their
  right side is at least n: `any_scale` needs b > 490000·T⁶ and T ≥ 12, and `first_level` needs T ≥ 14 and
  b ≥ 7.2·10^14. I therefore tested the inner statements, with hypotheses in exact rationals and sums at 70
  digits (error below 10^(−50)). b ∈ {64, 96, 512, 1000, 2048}, both q, 11 windows each (n = 0 and 1 at both
  ends, n = 2 ending at b, the full window b/8…b, real A = b/8 + 1/2, the record's four ranges). In all:
  141,232 second differences; 2,244 sums |S_h| with 1 ≤ |h| ≤ 9; 1,980 exact arc classifications, each over
  every point of its window. No failure (`B/inner-small.out`, `B/inner-mid.out`):
  - |Δ²(h·y_j)|/μ lies in [1.1118, 17.6857]. Theory says [5·2/9, 5·32/9] = [1.111, 17.78], well inside the
    allowed [1, 80].
  - The largest |S_h|/(320b√μ + 9/√μ) is 0.0070.
  - The `control` and `combined` inequalities hold at every T with |h| ≤ T².
  - The inequality "worst Arc error ≤ loss(T²,1/T)·n + the actual remainder" holds, but it is VACUOUS at the
    T used (T ≤ 3), because loss ≥ 1 for T ≤ 10. It is reported as a consistency check, not as a test.

## Q2. Is the object the record's object?

Yes. `wave x` = exp(2πix) (C4.72). `sample q A b j` = b((A+j)/b)^q (rpow), which is the record's b·g(k/b) with
k = A + j. The test is any f in [0, 1] that equals 1 where 0 < {y−a} < l and 0 where {y−a} > l, with the two
endpoint classes free. That is every convention for [a, a+l] mod 1. Counts are unnormalised, against l·n. The
error is absolute and compared with b, not with n. The record has b an integer and k an integer; Lean allows both
real, which is wider.

## Q3. Hypotheses as printed; can they hold together; does the record meet them?

`first_level` (as printed in the log): `Window A b n` (1 ≤ b, b/8 ≤ A, point A 1 (n−1) ≤ b); q = 3/2 ∨ q = 2/3;
0 < T; (700T⁴)² ≤ b; 0 ≤ l; l ≤ 1; `Arc a l f`. `any_scale`: the same without (700T⁴)² ≤ b. They hold together
(for example T = 1, b = 490000, A = b/8, any n ≤ 7b/8 + 1), and none is vacuous. `size` is implied by the
threshold in `first_level` but is needed in `any_scale` (M = b ≥ 1). In §2.2 the record's choice is b large,
k/b in each piece, and no rate. The four cases of (d) lie in [1/8, 1], so the record meets the hypotheses for
every T with (700T⁴)² ≤ b. To get o(b), T must grow with b; the notes take T = ⌊(b/700²)^(1/8)⌋, which gives
about 61.7·b^(7/8), on paper.

## Q4. Constants (mutants below)

Re-derived in exact arithmetic (`B/exact.out`):

- |q(q−1)|x^(q−2) at the closed ends. q = 3/2: 3/4 at x = 1 and (3/4)√8 ≈ 2.12 at x = 1/8. q = 2/3: 2/9 and
  32/9. Both are decreasing in x, so [1/5, 16] holds with slack.
- `control`: 320√(b|h|/5) + 9√(5b/|h|) ≤ 73√5·T√b ≈ 163.24·T√b, against the 350 claimed. The notes' route gives
  320T + 27 ≤ 347T.
- `loss(T², 1/T)` = 10/T + 1/T² ≤ 11/T, with equality at T = 1.
- `large_scale`: equality 700T³√b = b/T exactly at b = (700T⁴)² (checked at T = 1, 2, 13, 14, 32, 100).

## Q5. Rules of claim 351 (issue 351, read with `gh`)

- "Either sign or graph fails": met. Both q are covered, and both signs of h (`single`, 2T² modes).
- "A derivative hypothesis fails at the range boundary": met. The domain is the closed [1/8, 1], checked at both
  ends. C4.73 needs continuity on the closed span and derivatives on the open span.
- "Error o(b) with a stated scale": met. The scale T = ⌊(b/490000)^(1/8)⌋ and the rate O(b^(7/8)) are on paper in
  the notes, a one-line consequence of `first_level`; neither is a Lean theorem.
- "A positive proportion of indices thrown out": met. There is no exceptional set.
- "Passage to arcs assumes no endpoint ties": met. `Arc` leaves both endpoint values free, and the tie classes
  are exact in my tests: at b = 64, k = 16 with q = 3/2 gives 8, and k = 8 with q = 2/3 gives 16.
- The checks the claim asks for (empty and short ranges, both ends, exact hits, a zero-curvature control) are all
  in the notes' script and in mine.

## Q6. Contributed controls (`check.py` read, not run)

- Its counts follow from its loops: 4·2·6·6 = 288 sums and 4·2·6·4·4 = 768 arc counts. I did not run it. My
  analogues are wider (2,244 sums and 1,980 arc classifications, at 70 digits and exact) and all pass.
- Its arc assertion 11n/3 + 18900√b ≥ |error| is vacuous at b ≤ 2048, because the right side is above n.
- The tie identities at b = 64 reproduce exactly. In float64 the tie phases come out exact (8.0, 16.0, 36.0;
  `B/float-ties.out`).
- The five scale substitutions (T = 1, 2, 13, 32, 100) reproduce as exact equalities.
- The linear control reproduces only with f = 1 at the integers; see (e).

## Q7. Differences from the recorded text (C4.38 §2.2)

- **Explicit constant**: an O_h(√b) per mode becomes 350T√b for |h| ≤ T², and "asymptotically uniform" becomes
  11n/T + 700T³√b or 12b/T.
- **Wider**: every window of consecutive indices, not only fixed subintervals; every arc and every endpoint
  convention; real A and b; both orders (q and 1/q) on one common domain.
- **Narrower**: none within the first sentence.
- **Not given at all** (the rest of §2.2): the subdivision and the mesh limit with thresholds moving with the
  slope; the count of long cells ∫F′p_a dt > 0.608; the loss of at most 2(3b/10) to the forbidden set; the
  same-pair repeat; the 0.007b. The notes say so.

## Q8. What the record may state / must not

May state: "In Lean (pull request 352, `Lumen.FirstLevel.first_level`, `any_scale`): the first-level phases
b((A+j)/b)^q, q = 3/2 or 2/3, over any window of consecutive indices with (A+j)/b in [1/8, 1], fall in every
arc [a, a+l] (any endpoint values) with count l·n up to 11n/T + 700T³√b, and up to 12b/T once b ≥ (700T⁴)². This
is the equidistribution sentence of C4.38 §2.2 with an explicit rate; it has content only from
b ≈ 1.0·10^14." Must not state: §2.2 in full, the count of long cells, 0.608 or 0.007b, the forbidden digits, the
positive start, or anything about conjecture 4 (which is OPEN).

## Q9. Anything that should stop the recording

Nothing. Two caveats travel with the statement: no content below about 10^14, and the rate T(b) is stated on
paper only.

## (i) Against C4.38 §2.2, with the quantifiers

- **What it formalises.** `first_level` formalises "The phases {b g(k/b)} at fast left endpoints are
  asymptotically uniform, also on each fixed subinterval of the piece", together with its two supporting
  sentences (the second derivative ≍ |h|/b, then O_h(√b) by the estimate of TRANSFER §2.1; trigonometric
  approximation of interval indicators). `curved_mode` and `single` formalise the first supporting sentence;
  `discrepancy` of 350, applied in `any_scale`, formalises the second.
- **Order of the quantifiers.** The statement holds for every T, then every window, then every arc and every f,
  with no exceptional set. So it is uniform in what §2.2 fixes.
- **Place of the error.** The error is absolute, about b^(7/8), and compared with b. So a window of length
  o(b^(7/8)) gets nothing.
- **Route.** It is the record's route (C4.73 plus a smoother), with Fejér nodes in place of a generic
  trigonometric approximation. It delivers more than the sentence asserts: explicit, uniform, every convention.
- §2.3's route question does not arise for this pull request.

## (ii) From which size each end statement says more than the trivial bound

- `first_level` against n: T ≥ 14 and b ≥ (700·14⁴)² = 723,136,637,440,000 ≈ 7.2·10^14. The coordinator's
  arithmetic is confirmed. Against n/2 (the trivial bound at l = 1/2): T ≥ 28 and b ≥ 1.85·10^17.
- `any_scale` at its best T, longest window (n = ⌊7b/8⌋ + 1): T = 15 and b ≥ 102,515,625,000,000 ≈ 1.03·10^14.
  Shorter windows need larger b.
- The coordinator's "nowhere within reach of a computation" is confirmed.

## (iii) Tests: which is which

The end statements were not tested within their range (out of reach). The inner statements (the curvature
hypotheses through second differences, C4.73's bound per mode, `control`, `combined`) were tested exactly or at
70 digits: Q1.

## (iv) Joint satisfiability

See Q3: they can hold together, and none is vacuous.

## Points beyond the nine

**(a)** The second derivative in j of h·b·((A+j)/b)^q is h·q(q−1)·x^(q−2)/b with x = (A+j)/b. Its size lies in
[(2/9)|h|/b, (32/9)|h|/b] ⊂ [|h|/(5b), 16|h|/b], with the ends recomputed above for both q at x = 1/8 and x = 1.
C4.73 is applied as printed: 0 < μ, 1 ≤ C = 80, 1 ≤ M = b, n − 1 ≤ M, and on the open span
μ ≤ |h(t)| ≤ 80μ, which gives 4·80·b·√μ + 9/√μ. `control` was recomputed: ≤ 73√5·T√b ≤ 350T√b. Sound.

**(b)**
- The statements of 350 used are `discrepancy` (unit weights, D = T², ρ = 1/T) and `brackets`. `brackets` uses
  `closed_upper` and `opposite` internally, plus the definitions `modes`, `fourier`, `remainder`, `hits`, `test`,
  `loss`, `controls`, `Arc` and the lemmas `mode_count`, `mode_bound`, `loss_scale`. `all_arcs` and the parent
  statements are not used.
- **The coordinator's ρ = 2/T is wrong.** The Lean passes 1/T (as the notes say). With ρ = 2/T the loss would be
  8/T + 1/T².
- 11/T ≥ 10/T + 1/T², and 2T²·350T√b = 700T³√b: both recomputed.
- At n = 0, `point A 1 (0−1)` = A + 0, so the window says b/8 ≤ A ≤ b. The sum is empty and the statement reads
  0 ≤ RHS. At n = 1 the window is the same. A is real throughout, and (A+j)/b ≥ 1/8 > 0, so rpow causes no
  trouble.

**(c)**
- From √b ≥ 700T⁴: b = √b·√b ≥ T·700T³√b, exactly as `large_scale` has it.
- n ≤ b comes from `Window` and b ≥ 8: n − 1 ≤ b − A ≤ 7b/8 (`population`), and b ≥ 490000 gives b ≥ 8.
- The thresholds are as in (ii).

**(d)**
- The four cases as u-ranges: fast-left [1/4, 4/9] with q = 3/2; fast-right [8/27, (199/200)³ ≈ 0.985] with
  q = 2/3; slow-left [1/8, 8/27] with q = 2/3, starting at exactly 1/8, which the closed `lo` allows when 8 | b
  (otherwise at ⌈b/8⌉); slow-right [4/9, (199/200)² ≈ 0.990] with q = 3/2. All lie in [1/8, 1].
- My tests ran each record range as a window at b = 64, 96, 512, 1000 and 2048.
- Not here: the long cells against thresholds that move with the slope, the forbidden digits, the same-pair
  repeat, and the integral (see Q7).

**(e)** Recomputed exactly (T = 32, b = 538,760,697,610,240,000, A = b/8, n = 471,415,610,408,960,001). Every phase
is the integer A + j.
- With f = 1 at the integers (the half-open [0, 1/4)): the error is 3n/4 ≈ 3.54·10^17, above 12b/T ≈ 2.02·10^17.
- **Slip in the notes.** `Arc 0 (1/4)` leaves f free at the integers, and with f = 0 there the error is
  n/4 ≈ 1.18·10^17, below 12b/T. So "the error is 3n/4" holds for one convention only.
- The control's point survives with a convention-free choice: a = 0, l = 1, f = 0 at the integers gives error
  n > 12b/T, already at T = 14, b = (700·14⁴)² (n = 632,744,557,760,001 > 619,831,403,520,000).

**(f)** The true sup error over all arcs and conventions, by the circle-discrepancy formula with float64 phases
(`B/scan.out`). b = 2^6 … 2^22, both q, four windows (full b/8…b, fast-left, b/2 with n = b/3, real A):
- The error is between 0.32√b and 1.34√b throughout. At b = 2^22, the full window errs by 2,233 (q = 3/2) and
  2,731 (q = 2/3), while the best `any_scale` bound is 3.2·10^7 = 8.6n.
- So the bound stays above the trivial one at every size computed. Once it starts to say something it is still
  about 10^4 times the observed error. This is information only.

**(g)** See Q6. The counts 288 and 768 follow from the loops and the five substitutions are exact; my own
analogues all pass.

**(h)** See Q5. All rules are met.

## Mutants (all six)

| Mutant | Outcome |
|---|---|
| 350T³√b in place of 700T³√b | Cannot fail: TRUE, since 146√5 ≈ 326.5 ≤ 350 on my sharper `control`. Room in the constant. |
| (700T³)² ≤ b in `first_level` | Proof fails: `large_scale` is false (T = 2, b = 31,360,000: 700T³√b = b > b/T). No counterexample to the mutated statement: it first has content at T ≥ 14, b ≥ 3.7·10^12, out of reach, and the observed errors are about √b. Room in the statement. |
| b/16 ≤ A | Cannot fail: [1/5, 16] still holds on [1/16, 1] (exact; the bound ≤ 16 holds down to 72^(−3/4) ≈ 0.0405 and fails at 1/32). The Lean breaks only because 346's `domain` is [1/8, 1]. Room. |
| q = 1 | FAILS. `single`: at b = 2^18, T = 1, n = 229,377 > 350·512. `first_level`: at T = 14 with a = 0, l = 1 (any convention), and at T = 32 with f = 1 at the integers (see (e)). |
| 5n/T in place of 11n/T | Proof fails: `loss_scale` with 5/T is false for every T (loss = 10/T + 1/T²). Statement not refutable in reach (needs T ≥ 6, b > 2.3·10^10). Room. |
| 6b/T in `first_level` | Proof fails: needs n ≤ 5b/11, but n reaches 7b/8. Statement not refutable in reach (T ≥ 7, b ≥ 2.8·10^12). Room. |

## Lean files, scan, earlier links

- **Scan.** The four FL modules and the nine PI modules have no hit for `#eval`, `run_cmd`, `IO`, `unsafe`,
  `initialize`, `implemented_by`, `extern`, `elab`, `macro`, `syntax`, `native_decide`, `sorry`, `admit`, `axiom`,
  `opaque`.
- **`reproduce.sh`.** It only builds and checks. It fetches this repository's own pull-request refs when they are
  absent and offers `lake exe cache get` under GET_CACHE. Nothing suspicious.
- **Earlier statements used, taken as given:**
  - 350: as in (b).
  - 346: `domain`, `Curved`, `powers`, `coord`, `phase`, `bend`, `along`.
  - C4.72: `wave`, `point`, `between`.
  - C4.73: `second_derivative`.
  - C4.86: indirectly, through 350.
- **If one were withdrawn:**
  - Without 350: `sized`, `population`, `domain_at`, `curved_mode`, `control`, `large_scale` and `single` stand.
    `combined`, `any_scale` and `first_level` fall.
  - Without 346: only `sized`, `population`, `control` and `large_scale` stand.
  - Without C4.73: everything from `curved_mode` on falls.
- No doubt about any earlier link.

## Not checked; rule breaches

- Not checked: Lean compilation (not mine; compared with the compile log only); the end statements within their
  range (out of reach); the proofs of 346, 350, C4.72 and C4.73 (taken as given).
- Rule breaches: none.
