# Check of pull request 348 (`contrib/lumen/weighted-parents/`, claim 347), referee A

**Verdict: PROVED AS STATED**, given `pair` of pull request 346 exactly as its Lean source states it (taken as
given, not refereed) and given the compile. Every step of the eight modules was followed line by line and every
constant recomputed in exact arithmetic; no error, no gap. Lean not compiled by me; the compile report
(`contrib-checks/compile-2027-01-01d/REPORT.md`, present when these verdicts were written) prints `Data`,
`entry`, `peak`, `weighted`, `power_scale` and `pair` exactly as I read them, 25 theorems, 6 definitions and
1 structure, exit 0, no warnings, the three standard axioms only. Conjecture 4 is OPEN; nothing here decides it.

**Statement that may be recorded.** In Lean (namespace `Lumen.WeightedParents`, given `pair` of 346): for
q ∈ {3/2, 2/3}, ONE complex sequence w with |w_r| ≤ 1, real h with 1 ≤ |h|, natural D with 32|h| ≤ D,
natural b with D⁵ ≤ b, real B ≥ b, real A ≥ B/8, natural n with A + n ≤ B, m = bB, and
P_j = max over 0 ≤ a ≤ c ≤ b of |Σ_{a≤r<c} w_r e(hm((b(A+j)+r)/m)^q)| (the cut chosen per parent, after w):
D²·Σ_{j<n} P_j² ≤ 64·B·b², and D²·ε²·#{j < n : P_j ≥ εb} ≤ 64·B for every real ε > 0. Also `weighted`: under
`Data` (any natural L ≥ 1 with 32|h|L² ≤ B, b ≥ 1, no b ≤ B), for any cuts a_j ≤ c_j ≤ b,
Σ_j |Σ_{[a_j,c_j)} …|² ≤ 8nL⁴ + 56·⌊b/L²⌋²·B·L³. It has content only from b ≥ 32⁵ = 33,554,432 (below).

Files: `A/FIRST.md` (written before the proofs), `A/exact.py` + `exact.out` (integer/rational arithmetic),
`A/small.py` + `part1.out`, `part2.out`, `counts.out`, `counts_cexp.out`, `A/ties.py` + `ties.out`,
`A/sample.py` + `sample32.out`, `sample23.out`. All computation on the M4 at nice 19.

## 1. Proved as stated?

Yes, by reading, given `pair`. The chain, each step checked:
- `energy` (WPGram): Σ_j|Σ_{r∈S} x_jr|² = Σ_{r,s∈S} dot(r,s) (as a complex number; the left side real), then the
  triangle inequality. `swap`: dot(r,s) = conj dot(s,r). `trivial_dot`: |dot| ≤ n. Correct.
- `far` (WPFar): for s ≤ b, r + L ≤ s ≤ r + L²: `Span b B |h| r s A n` holds (0 < b, 0 < B, 0 < |h| from
  |h| ≥ 1, 0 ≤ r, s ≤ b, r < s, 32|h|(s−r) ≤ 32|h|L² ≤ B, B/8 ≤ A, A+n ≤ B); the weights factor out as
  w_s·conj(w_r) (this is where ONE mask for all parents is used); `pair` gives 10B/(π|h|(s−r)), and
  π|h|(s−r) ≥ 2L (π ≥ 2, |h| ≥ 1, s−r ≥ L) gives 5B/L. Correct.
- `band`, `row` (WPRow): for r, s in one block [u, u+L²) with u + L² ≤ b: near set Ico(r+1−L, r+L) (natural
  subtraction) has at most 2L−1 ≤ 2L members, each |dot| ≤ n ≤ B (`span_length`: n ≤ 7B/8 ≤ B from
  A ≥ B/8 > 0); every other s has s ≥ r+L or r ≥ s+L with |s−r| ≤ L²−1, so `far` applies directly or after
  `swap`. Row: L²·5B/L + 2L·B = 7BL. `segment`: L² rows, 7BL³. Correct.
- `prefix_le`, `interval_le` (WPPrefix): a prefix [0,u), u ≤ b, is ⌊u/H⌋ whole blocks plus a tail of at most H
  terms (Lean: u ≤ ⌊u/H⌋H + H), the block norms extended to all ⌊b/H⌋ blocks (nonnegative); an interval is a
  difference of two prefixes: |S| ≤ 2(H + Σ_k |block_k|). Correct, including a = c, c = b, and b < H (K = 0).
- `interval_sq`, `all_intervals` (WPIntervals): (2(H+Σ))² ≤ 8H² + 8(Σ)² ≤ 8H² + 8K·Σ|block|² (Cauchy–Schwarz
  over the K = ⌊b/H⌋ blocks); summed over parents with a per-block bound M: 8nH² + 8K²M. Correct.
- `whole`, `weighted`, `saving` (WPBound): block k < K lies in [0, b) (kH + H ≤ KH ≤ b); M = 7BL³, H = L²:
  8nL⁴ + 56K²BL³. `saving`: L·(8nL⁴ + 56K²BL³) = 8nL⁵ + 56B(KL²)² ≤ 8Bb² + 56Bb² = 64Bb² from n ≤ B,
  L⁵ ≤ b², KL² ≤ b. Correct.
- `maximal`, `exceptional` (WPPeak): `achieved` picks a maximising cut per parent (choice over j), then
  `saving`; `exceptional` by Chebyshev: #T·(εb)² ≤ Σ P_j², divide by b² > 0. Correct.
- `power_scale` (WPScale): L = D²: 0 < D from 32|h| ≤ D and |h| ≥ 1; 32|h|(D²)² ≤ D·D⁴ = D⁵ ≤ b ≤ B gives
  `small`; (D²)⁵ = (D⁵)² ≤ b². Correct.

## 2. Is the object the record's object?

C4.38 §2.3: phases m·g((bA+r)/m) mod 1, m = b^(j+1), A = ⌊b^j F⌋, r in a subinterval of {0,…,b−1}, g = u^(3/2)
or u^(2/3) (and its inverse in slow units), frequency h a fixed nonzero integer, weights fixed in [0, 1] and the
same for all parents, normalisation 1/b, max over index intervals J'. Lean: `wave x` = exp(2πx·i) (C4.72),
phase h·m·((b(A+j)+r)/m)^q with m = bB (the same with B = b^j), digits r ∈ [a, c), 0 ≤ a ≤ c ≤ b (every
subinterval of {0,…,b−1}, the empty one included), the threshold εb (the same normalisation). The same object,
with wider ranges (section 7). On I = [1/2, 199/200) the fast coordinate F = t² lies in [1/4, 0.990) and t³ in
[1/8, 0.985): the parents A/B lie in [1/8, 1) as `lo`, `hi` require (t = 1/2, t³ = 1/8 is the tie, admitted).

## 3. Hypotheses, together, and the record's choice

As printed (compile log and source): `q = 3/2 ∨ q = 2/3`; `∀ r, ‖w r‖ ≤ 1`; `1 ≤ |h|`; `32*|h| ≤ ↑D`;
`D^5 ≤ b` (naturals); `↑b ≤ B`; `B/8 ≤ A`; `A + ↑n ≤ B`; D, b, n natural, q, A, B, h real. They hold together:
D = 32, h = 1, b = B = 32⁵, A = B/8, n = 7B/8 (all exact). None is vacuous; 1 ≤ |h| and 32|h| ≤ D force
D ≥ 32; n = 0 is allowed (trivial). The record's choice meets them for large b: "Fix j ≥ 1" (B = b^j ≥ b),
"A = ⌊b^j F⌋" (with the ranges above), "for fixed integer h ≠ 0" (D = ⌊b^(1/5)⌋ ≥ 32|h| once
b ≥ (32|h|)⁵, the notes' threshold ⌈32|h|⌉⁵, checked), "w_r any fixed weights in [0,1]" (|w_r| ≤ 1).

## 4. Constants re-derived

5 = 10/2 (`far`); 7 = 5 + 2 (`row`); 7BL³ = L²·7BL; 8 = 2²·2 (two prefixes, then (x+y)² ≤ 2x²+2y²);
56 = 8·7; 64 = 8 + 56; L = D², D⁵ ≤ b ⇒ L⁵ ≤ b² and 32|h|L² ≤ B. The substitution checked exhaustively on 288
small integer cases (`exact.out`: 0 violations). Room (not errors): (i) `far` bounds every far pair by 5B/L; summing
`pair` harmonically gives a row at most (2L−1)B + (20B/π)·ln(L+1), so 7 could be 2 + O(log L/L); the power
L³ comes from the near band (2L−1 entries at cost B), not from the far pairs. (ii) A head/body/tail split of
[a, c) gives |S| ≤ 2H + Σ|block|, hence 8nL⁴ + 14K²BL³: the 56 carries a factor 4 of room. (iii) `Span` needs
only 32|h|(L²−1) ≤ B.

## 5. Rules of claim 347 (issue 347), one by one

- "Stop or narrow if the estimates cost the full B b² for fixed h as b grows": saving 64/D² with
  D = ⌊b^(1/5)⌋, i.e. O(b^(−2/5)) after division by Bb². Met.
- "require j ≥ 2": B ≥ b admits B = b (j = 1). Met.
- "cover only one graph or sign": q = 3/2 and 2/3, every real h with |h| ≥ 1 (both signs). Met.
- "put the mask inside the parent maximum": the mask is a hypothesis fixed before the parents; only the cut is
  inside `peak`. Met.
- Tests "varying endpoints, empty/partial blocks, boundary lengths, parent-dependent mask as negative control":
  exhaustive endpoints including a = c; partial blocks (b = 29, H = 9; b = 35, H = 16); shortness ties
  (b = B = 128, L = 2; B = 576, L = 3, |h| = 2); the two controls are arithmetic only (no sums computed). Met.
- Target "power saving after division by B b² for B = b^j, j ≥ 1, on the same coordinate range": met.

## 6. The contributed controls (`check.py` read, not run; own code)

Its cases (four sizes × two q × two signs × four masks, A = ⌈B/8⌉, n = B − A): 64 cases and 30,128 parent
maxima reproduced exactly (`counts.out`: 16·(196 + 112 + 504 + 1071)). "Up to 136 distinct maximizing cuts":
my code gives **137** (case b = 35, B = 1225, L = 4, h = ±2, q = 3/2, full mask), with both exp(2πiφ) and
cos/sin (`counts_cexp.out`). `ties.out`: in that case many parents have EXACT ties (cuts of one digit, each of
modulus exactly 1) decided by rounding, so the count depends on the floating-point library: a number about
rounding, not mathematics. Slip of no consequence. The bounds it asserts (blocks, `interval_le`, `weighted`,
`saving`, three thresholds): hold on my cases (section (e)). The two controls: reproduced exactly (point (d)).

## 7. Differences from the recorded text

- Real |h| ≥ 1 with |h| ≤ D/32 ≤ b^(1/5)/32, in place of one fixed integer h: **wider**.
- Complex weights |w_r| ≤ 1 in place of [0, 1]: **wider**. Real A, any real B ≥ b in place of ⌊b^j F⌋, b^j: **wider**.
- All consecutive parents in [B/8, B), not only long ones, and no measure-to-count conversion: **wider**.
- Explicit rate 64B/(D²ε²) exceptions, b ≥ (32|h|)⁵: **explicit constant**.
- Only the exponential-sum step at one frequency: the assertion of §2.3 (weighted counts in every interval of
  the circle, uniform in w) is not given: **narrower** (by design; offered in 350). No error.

## 8. What the record may state, and what not

May: the statement above, as the exponential-sum input of C4.38 §2.3 for the ACTUAL phases at one frequency,
in mean square and in exceptional count over the parents, one fixed mask, the cut per parent; in Lean given
`pair` of 346. Must not: that §2.3, the start, §2.1, §2.2 or §2.4 are in Lean or proved by this; that the bound
has content below b = 32⁵; anything about conjecture 4.

## 9. Anything that should stop the recording

Nothing of this pull request. It stands or falls with `pair` of 346 (used only in `far`).

## Which earlier statements are used

Recorded: C4.72's `wave` (definition) and `unit_wave` (|wave x| = 1, in `entry_le`). Earlier link: `pair` of 346
with its hypothesis `Span b B |h| r s A n` (at natural b, r, s cast to reals) and q ∈ {3/2, 2/3}, in `far`
only, together with the structure `Span`. If `pair` were withdrawn, these stand: `dot`, `swap`, `energy`,
`trivial_dot`, `Data`, `entry`, `entry_le`, `span_length`, `block`, `budget`, `tail_le`, `full_le`,
`prefix_le`, `interval_le`, `interval_sq`, `all_intervals`, `cuts`, `allowed`, `has_cuts`, `peak`, `below`,
`achieved`; these fall: `far`, `band`, `row`, `segment`, `whole`, `weighted`, `saving`, `maximal`,
`exceptional`, `power_scale`. Lean scan of the eight files (the brief's list, `#eval` … `opaque`): no hit.

## The assignment's common points (i) to (iv)

(i) It formalises, for one fixed frequency, the conclusion of the second proof paragraph of §2.3: "summation by
parts gives an o(b) bound in measure also for the actual weighted exponential sum by (3)", with the max over
intervals J' ⊆ {0,…,b−1} inside and the weights outside, in counting form over parents ("o(b^j) exceptional
long parents"). It does not give: display (3) itself (the linearised sum in measure over t: not needed on this
route), the last paragraph (trigonometric approximation of interval indicators, bracketing, every interval of
the circle, tolerances to zero), the passage to both coordinate orders at once (each q is one application).
Quantifiers: w, h, q fixed before the parents; the exceptional set depends on them and on ε; its size bound
is uniform in w, as the record says. The error is relative to b (P_j ≥ εb) and the count relative to B, not
to n: for n ≪ B it says nothing (the notes say so). Route: the record's is a mean square over the slope α and
summation by parts; the contributed one is a Gram sum with the pair correlations of 346 on the true phases.
For this step it delivers more than §2.3 asserts (an explicit power saving, all B ≥ b, |h| up to b^(1/5)/32);
it delivers less than the §2.3 assertion (no intervals of the circle).
(ii) Above the trivial bound (Σ P_j² ≤ nb² ≤ 7Bb²/8), exact (`exact.out`): `power_scale` only from
b ≥ 32⁵ = 33,554,432 (D ≥ 32 is forced) and n > 64B/D² (n > B/16 at D = 32; saving factor 7D²/512 = 14 there);
one instance at b = B = 32⁵ is about 9.85·10¹⁴ digit terms: out of reach, as the coordinator expects.
`saving`: from L = 74, B ≥ 175,232, n = 153,328, b ≥ 47,107 (7.2·10⁹ terms); `weighted`: least n·b about
1.89·10⁹ (L = 58, b = 20,068, n = 94,192, B = 32L²): out of reach in ten minutes. But the inner `far`
(L ≥ 6), `row`, `segment`/`whole` (L ≥ 9, B = 2592, n = 2268, b ≥ 81) beat their trivial bounds at
computable sizes, and were tested there: **the coordinator's "nowhere" is right for the end statements, not
for these inner ones.**
(iii) Which is which: the end statement `power_scale` only on a sample of parents at its least size (point
(e)); the inner statements exhaustively (point (e)).
(iv) Yes, together (section 3); none vacuous.

## Points (a) to (h)

(a) Derived on paper before reading WPRow (see `FIRST.md`, item 1): Gram expansion of one block of L²
digits; the band |s−r| < L, at most 2L−1 entries a row at cost n ≤ B; the far pairs L ≤ |s−r| ≤ L²−1 by `pair`,
whose `short` needs 32|h|(s−r) ≤ B: 32|h|L² ≤ B gives it with room L²−1 vs L². The constant 7 and L³ as in
section 4; given away: the harmonic sum of 1/(s−r) (uses the worst pair for all), the factor |h| ≥ 1.
(b) Two prefixes, each at most H plus ALL K block norms (not only those inside the cut), so one bound serves
every parent-dependent cut; Cauchy–Schwarz over the K blocks, the partial pieces trivially (the tail of each
prefix at most H). 8nL⁴ + 56K²BL³ recomputed; K = ⌊b/L²⌋ natural, used only through KL² ≤ b. Sound.
(c) As printed (compile log line for `power_scale`): the weights w are a universally quantified variable of the
theorem, fixed before the parents; `P := fun j => peak (entry q A B h b w j) b`, the supremum over `cuts b`
taken inside the sum, parent by parent. So the order is as the coordinator says. 8nD⁸ + 56Bb²/D² ≤ 64Bb²/D²
from nD¹⁰ ≤ Bb² (n ≤ 7B/8, D¹⁰ ≤ b²); the second clause by Chebyshev. The saving is D²/64 against Bb², i.e.
7D²/512 against the trivial nb²; D ≤ b^(1/5); |h| ≤ D/32. Confirmed.
(d) b = B = D⁵, A = B/8, n = ⌊7B/8⌋ (and n = B − ⌈B/8⌉, as in `check.py`), h = 1. Complex mask per parent
(P_j = b): violation iff D²n > 64B, first at **D = 9** (coordinator: 9, right). Binary quadrant mask per parent
(P_j² ≥ b²/32: the most populous of four half-open quadrants holds at least b/4 phases, each within 45° of its
bisector, projection at least 1/√2): violation iff D²n > 2048B, first at **D = 49** (coordinator: 49, right;
48² = 2304 < 2340.6 < 2401 = 49²). Both hold at the notes' D = 32 and D = 64 resp. Note: D = 9 is not
admissible (D ≥ 32|h| ≥ 32); the binary control first violates at an admissible D = 49.
(e) Own code, exhaustive cuts (prefix sums; the largest interval sum = diameter of the b + 1 prefix points, by
convex hull), double precision with a per-term error bound (stated in the outputs). Part 1 (`part1.out`):
8 sizes (b, B, L, |h|) = (5,32,1,1), (40,32,1,1) [b > B], (9,128,2,1) [tie, partial block], (3,128,2,1)
[K = 0], (20,192,2,3/2), (11,200,2,3/2), (36,300,3,1), (17,100,1,3) × both q × both signs × A ∈ {B/8,
B/8 + 0.37} = 64 cases, 6 masks each (zero, full, binary, complex, conjugate of parent 0, conjugate of the
middle parent: each fixed for all parents). Part 2 (`part2.out`): L = 9 (b = 81, 167), 10 (b = 100), 12
(b = 144), B = 32L², n = ⌊7B/8⌋, both q and signs (at L = 12, h = −1 the Gram part skipped), where `far`,
`row`, `whole` are below their trivial bounds. No violation anywhere; largest ratios lhs/rhs: `far` 0.147,
`pair` (given) 0.234, `band` 0.618, `row` 0.162, `whole` 0.139, `interval_le` 0.488, `weighted` 0.048,
`saving` 0.008, exceptional 0.0033; float errors at most 5 against margins above 78. `power_scale`
(`sample*.out`, D = 32, b = B = 32⁵, A = B/8, h = 1, 12 parents per q, ≈10 s each, exact cubic Taylor phase
with remainder < 3·10⁻¹⁴): with the mask conjugate to parent 0, P_0 = b, P_j ≈ 0.15b/j (q = 3/2) and
≈ 0.09b/j (q = 2/3) for j = 1, 3, 10, 1000, tiny at j = n − 1; full mask P_j ≤ 2.3. Failure would need a mean
P_j above 9.0·10⁶ ≈ 0.27b over all 2.9·10⁷ parents. A sample is not a test of the sum; it shows only that the
one adversarial parent decays as expected.
(f) The record's display (3) is for the linearised sum, with "the maximum over all 2^b masks inside would be
invalid". The contribution keeps the mask outside and the interval inside, on the actual phases: consistent
with that warning; it replaces (3) and the summation by parts for one h; it is not the interval-of-circle
assertion (section 7).
(g) 64 cases and 30,128 maxima reproduced; 137 in place of 136 (rounding of exact ties, section 6).
(h) Section 5: all met.

## Mutants

- q = 1 (h = 1, integer A = B/8, full mask, D = 32, b = B = 32⁵): every term e(integer) = 1, P_j = b,
  D²n/(64B) = 14 > 1: **fails** (exact). `pair` is where curvature enters.
- b > B (B = 8, A = 1, n = 7, b = 32⁵, D = 32, h = 1, mask conjugate of parent 0): P_0 = b exactly,
  1024b² > 512b²: **fails** (exact). b ≤ B is needed (it supplies `small`).
- Mask per parent: the two controls, **fail** from D = 9 and D = 49 (point (d)).
- 4nL⁴ in `weighted`: cannot fail at K = 0 (|S| ≤ b < L²); on all my cases at most doubles the ratio (≤ 0.096):
  not refuted; room at K ≥ 1 not decided. D³ on the left, D⁴ ≤ b, 32|h| ≤ D dropped: not refuted; the only exact
  large sum with a fixed mask is one parent (P = b), which cannot exceed 64Bb²/D^k for k ≤ 5: reported as
  room not decided, not as a pass. The proof needs each of them.

## Not checked

The compile (not mine); `pair` and its proof (taken as given); `power_scale` over all parents at any admissible
size (out of reach); `weighted`/`saving` above their trivial bounds (out of reach).

## Rule breaches of my own

One Python edit of my own script on the shared reading machine (`python3 -`, under a second) ran without reading the load first and
without `timeout 20 python3 -I`. On the M4 one wrapper shell of mine (PID recorded) was stopped after its first
run, the second run done separately; one `sleep 1` inside a remote call. Nothing of mine runs on either machine.
