# CHECK-B: pull request 322, `clean-step` (claim 321), referee B

Method B: objects rebuilt from the recorded text (C4.37 §§1 to 4) and from the Lean definitions read literally,
both sides of every named identity evaluated with own exact programs, mutants. `FIRST.md` was written before any
proof body was read. Lean not compiled by me. `Lumen.Redraw.paired` (320) taken AS GIVEN, not refereed. Files in
`contrib-checks/pr322/B/`: `FIRST.md`; `exact_checks.py` with `exact_out.txt` (run on the M4, nice 19);
`controls.py` with `controls_out.txt` and `size.py` with `size_out.txt` (run on ivory, about a second each).
All rationals exact (`fractions`); the size with 60-digit decimals.

## Verdict first

No error, no gap, no counterexample, no hypothesis that nothing satisfies, no difference between a Lean
statement and the recorded text it is offered for, at the level of the one-step recursion of §4. Every one of
the 23 theorems holds on every case computed; `equal_gap` and `at_split` are EXACT on every sample; `prob` is
the record's A_i word for word. What the record must carry: (a) `factor` = p_i/p_(i−1) is on paper only, and
holds exactly when z ≥ 2i − 2 (z ≥ 3b/4 is sufficient, not necessary); (b) the bound is below the trivial bound
only above b ≈ 10^602 (log10 b > 602.13 at the smallest i; infimum 602.06 over the range), and below the main
term for every z ≥ 3b/4 only above b ≈ 10^1204; (c) the error is ABSOLUTE; (1), the relative summation and the
stable form are not offered. Two of the five assigned mutants cannot fail (room, not passes; below).

## 1. The 23 theorems (question 1)

Count of the sources: 23 theorems, 12 definitions (as assigned). "Confirmed" = holds on every case computed
with own code AND re-derived by me on paper (FIRST.md §§4, 5 and the lines below).

| Module | Theorems | Verdict |
|---|---|---|
| CSClean | `used_le`, `used_full`, `used_ok`, `used_apart`, `joint` | confirmed (b ≤ 3, words x of length ≤ 3 and y ≤ 2, every Z; 4,604 `joint` cases, 0 failures) |
| CSSlice | `occurs`, `lower_digit`, `upper_digit`, `lo`, `high`, `join` | confirmed (125,684 cases, b = 1..4, r, m ≤ 2, u beyond nodes(b^r) included, every Z; 0 failures); `high` needs v ∈ nodes(b^m): without it fails (b = 2, m = 1, v = (2, 0)) |
| CSCount | `add_one`, `add_pair` | confirmed (23,656 cases: b = 1..5, every Z, every S ⊆ [0, b+2) (letters ≥ b included), every n with #S ≤ n ≤ b+2; 0 failures; diagonal pairs passing: 0); without Z ⊆ range b or #S ≤ n they fail (examples below) |
| CSAddress | `position`, `sliced` | confirmed (83,520 rational x in [0, 3), b ∈ {2,3,4,5,10}, r, m ≤ 3, 5,316 with b^r x an integer: 0 failures; 55,760 t in [0, 2]: 0 failures); fails for x < 0 as predicted in FIRST §5 |
| CSChild | `last_letters`, `extend`, `observed`, `refreshed` | confirmed (125,684 cases, b = 1..4, r, m ≤ 2, u beyond nodes(b^r) included, every Z; 0 failures) |
| CSMean | `pass_cast`, `equal_gap` | confirmed; `equal_gap` exact on 4,056 cases (b = 2, 3, 4 every Z, b = 10 three Z; r ≤ 2, m ≤ 1; N ∈ {7, 40, 97/2, 64}; six ξ, negative ones included), 0 mismatches, 439 with a nonzero gap; plus 468 boundary-heavy cases (b = 2, 4, 8, N = 8, 16, 32, ξ = 0) with 850 (case, point) pairs where t² or t³ terminates at the depth read, 0 mismatches |
| CSRecord | `at_split` | confirmed, exact on 432 cases (b = 2, 3, every Z, i ≤ 3, 1 ≤ m ≤ i, two N, three ξ), 0 mismatches; m = 0 excluded rightly (b = 2, Z = {0, 1}, i = 1, N = 40: delta 0, gap −2/5) |
| CSRecord | `step` | given the statement of 320 (`Redraw.paired`): an instance of it, rewritten by `at_split` |

`step` reads (as the source states it): for b ≥ 2 with `[NeZero b]`, c, γ > 0, 100γ < min(c, 1 − 4c),
⌈100/γ⌉₊ ≤ i ≤ d ≤ b/10 (natural division), b^((1−c+6γ)d) ≤ N, any real ξ, Z ⊆ range b:
|prob b i Z N ξ − factor b #Z (i−1)·prob b (i−1) Z N ξ| ≤ 4^i·`Redraw.cost b i γ`, cost = C₀·b^(−(γi/2)),
C₀ = (64+36π²)+(32+40π+36π²)+√(16π²+1024π+837) = 96+40π+72π²+√(…) = 997.17441059547… (recomputed).

## 2. The object (question 2): `prob` against the record's A_i

Record §1: "a uniform point t = (j + ξ)/N ∈ I for integer j, arbitrary 0 ≤ ξ < 1 and real N > 0. Let A_i be the
probability that the first i fractional digits of each of t², t³ are jointly distinct and in Z ⊆ [0, b) ∩ ℤ.
Use floors at terminating expansions."

Lean, read literally: `window ξ N (1/2) (1/4)` = Ico ⌈N/2 − ξ⌉ ⌈3N/4 − ξ⌉ = {j : 1/2 ≤ (j+ξ)/N < 3/4} for N > 0
(left end closed, right end open, the record's I), point `NearVertex.sample ξ N j` = (j + ξ)/N, no further shift.
`full b i t` = (⌊b^i t²⌋.toNat, ⌊b^i t³⌋.toNat). `readPair b i` = `Bins.digits b i u v`: position j reads
(u if j even, v if odd)/b^(j/2) mod b, so position 2k is the (i−k)-th fractional digit of t² and 2k+1 that of
t³: square first within a pair, the LAST (deepest) digit first. Exactly 2i letters, leading zeros kept (fixed
width), floors, so a terminating expansion is read with trailing zeros. `passAt` = 1 iff the letter set ⊆ Z and
has 2i elements (⇔ the 2i letters pairwise distinct and in Z). `prob` = Σ passAt / #window. This is A_i word
for word; ξ any real (wider than 0 ≤ ξ < 1, harmless: an integer change of ξ reindexes j); an empty window gives
0 (not the record's case: N ≥ b^(…) > 0 makes it nonempty). Own direct extraction of fractional digits from t²
and t³ against `prob` read literally: 6,048 cases (b = 2..5 every Z, b = 10 four Z; i = 0..3; N ∈ {7, 40, 97/2, 64}; ξ ∈ {0, 1/3, −5/7, 5/2, −3, 999/1000}), 0 mismatches. Example (b = 10, i = 3, t = 5/8): readPair = (0, 4, 9, 4, 3, 2) for t² = 0.390625, t³ = 0.244140625: positions 0, 1 = third digits, 4, 5 = first digits.

## 3. Hypotheses (question 3)

`step`: as printed above; Z ⊆ range b is the record's Z ⊆ [0, b) ∩ ℤ; no z ≥ 3b/4 (wider than §1's statement of
(1)); N ≥ b^((1−c+6γ)d) in terms of d, so one N serves every i ≤ d (iteration possible). All hold together:
e.g. γ = 100/50001, c = 1/5, i = d = 50001, b = 500010 (smallest), N = b^((1−c+6γ)d). The record's choices meet
them: §1 fixes c, γ with 100γ < min(c, 1−4c), T = ⌈100/γ⌉ ≤ i ≤ d ≤ b/10, the same N bound. Generic lemmas: no
record parameter; `equal_gap` needs Z ⊆ range b, N > 0, any r, m ≥ 0, any real ξ; `at_split` 0 < m ≤ i;
`sliced` t ≥ 0; `position` x ≥ 0; `high`/`join` v ∈ nodes(b^m); `add_*` Z ⊆ range b, #S ≤ n. All hold from
b = 1 (b ≥ 1 by `NeZero`), N > 0, with no size condition.

**The range.** 100γ < min(c, 1 − 4c) ≤ 1/5 ⇒ γ < 1/500; i ≥ ⌈100/γ⌉ ≥ 50001; b ≥ 10d ≥ 10i ≥ 500010.

## 4. Constants and mutants (question 4)

C₀ recomputed (60 digits). The factor 4^i = 2^(n+l) with n + l = 2(i−m) + 2m = 2i, unchanged from 320; nothing
is lost in `step` (the identity is exact).

Mutants, each against `equal_gap` with 320's `delta` computed from its own definition (672 cases each:
b = 2, 3, 4, every Z, r, m ∈ {0, 1}, three N, two ξ):
- denominator b(b − 1): FAILS in 108/672 (first: b = 2, Z = {0, 1}, r = m = 0, N = 40, ξ = 0: delta = −2/5,
  mutant gap −9/10). Must fail: the diagonal pairs are in 320's b² average.
- a dropped leading zero of the cube: FAILS in 136/672 (first: b = 2, Z = {0}, N = 40: delta 0, mutant 9/10);
  FIRST §6 example: b = 2, i = 1, N = 400: 1 instead of 17/100.
- (z − n)² in `choices`: FAILS in 210/672 in `equal_gap`, 301/7278 in `add_pair`.
- L without the maximum: CANNOT FAIL (room, not a pass). Read as L = z − 2(i−1) unclamped in L·max(0, L−1): if
  L ≤ 0 then max(0, L−1) = 0, so the product is identical to `factor` for every z. Read as both clamps removed,
  (z−n)(z−n−1) in ℤ: it differs from `choices` only for z < n, where prob_(i−1) = 0 and mark Z n S = 0 (no clean
  word of n letters from fewer than n), so the product is unchanged: 0/672 in `equal_gap`, 0/7278 in `add_pair`.
  The clamps are load-bearing for the VALUE of `factor` only, not for any identity or for `step`.
- the closed window [1/2, 3/4]: FAILS in 22/672 (only where 3/4 is a grid point: first b = 2, Z = {0, 1},
  N = 40, ξ = 0: −2/5 against −7/22); FIRST §6 example b = 2, N = 4: 0 against 1/2.
Hypotheses dropped in the generic lemmas, each failing as predicted: `add_pair` without Z ⊆ range b (b = 3,
Z = {0, 5}: 0 against 2); `add_one` without #S ≤ n (b = 3, S = {0, 1}, n = 1: 2 against 0); `high` without
v ∈ nodes(b^m) (b = 2, m = 1, v = (2, 0)); `position` at x = −1/4 (0 against 1); `sliced` at t = −1/2;
`at_split` at m = 0 (delta 0 against gap −2/5, b = 2, Z = {0, 1}, i = 1, N = 40).

## 4a. `factor` against the record's p_i/p_(i−1) (identification (ii); on paper, NOT in Lean)

p_i = (z)_(2i)/b^(2i) (§1). (z)_(2i) = (z)_(2i−2)(z−2i+2)(z−2i+1), so whenever p_(i−1) ≠ 0, i.e. z ≥ 2i − 2:
p_i/p_(i−1) = (z−2i+2)(z−2i+1)/b² = L·max(0, L−1)/b² = `factor b z (i−1)` (both 0 at z = 2i−2 and 2i−1).
Exhaustive exact check b = 2..11, z = 0..b, i = 1..b+1: 200 agree wherever p_(i−1) > 0, 0 differ; in the
other 445 cases p_(i−1) = p_i = 0 and the ratio is 0/0 (e.g. b = 10, z = 2, i = 3), where `factor` = 0. So the
exact condition is z ≥ 2i − 2 (with Z ⊆ [0, b)); the notes' z ≥ 3b/4 (with 2i ≤ b/5) is sufficient, not
necessary. Where they differ: nowhere numerically where the ratio is defined; the record's UNCLAMPED count
(z−2i+2)(z−2i+1) of §4 differs from `choices` for z ≤ 2i − 3 (z = 2i−3 gives 2, `choices` 0), but there no clean
string of depth i−1 exists, so §4's sentence is vacuous there. The identification itself is not in Lean.

## 4b. `equal_gap` and the glue with 320

Both sides computed separately on small exact samples (outside the large-scale hypotheses: these test
conventions only): 320's `delta` from its own definition at m+1, R = b^r, p = `readPair b r ∘ headPair`,
q = `readPair b (m+1)`, K = `Redraw.clean (forbidden b Z)`, against `prob` at r+m+1 minus `factor b #Z (r+m)`
times `prob` at r+m: 4,056 cases (b = 2, 3, 4 every Z, b = 10 three Z; r ≤ 2, m ≤ 1; N ∈ {7, 40, 97/2, 64}; six ξ, negative ones included), 0 mismatches, 439 with a nonzero gap; plus 468 boundary-heavy cases (b = 2, 4, 8, N = 8, 16, 32, ξ = 0) with 850 (case, point) pairs where t² or t³ terminates at the depth read, 0 mismatches. `at_split` (m ≥ 1, R = b^(i−m)): 432 cases (b = 2, 3, every Z, i ≤ 3, 1 ≤ m ≤ i, two N, three ξ), 0 mismatches.

Glue in `step`: `Redraw.paired` is applied with D = Fin b, F = `forbidden b Z` = {a : Fin b | a ∉ Z},
p = `readPair b (i − m) ∘ headPair` : ℤ×ℤ → Fin (2(i−m)) → Fin b, q = `readPair b m` : Idx → Fin (2m) → Fin b,
m = `splitIndex c i`: the types of 320's `paired` exactly; `level b i c` unfolds to (b:ℝ)^(i−m), the R of
`at_split`; 0 < m from `split_gap` (C4.88) and m ≤ i from c ≤ 1. Same sample: `delta` is `Sampled.empirical`,
the sum over `window ξ N (1/2) (1/4)` at `NearVertex.sample ξ N j` divided by the count, the finset and points
of `prob`. Decoders: p reads the first r = i − m fractional digits from `Shift.digits (b^r) t`, q the next m from
`address (b^m)` of the torus point (`sliced`: ⌊b^(r+m)x⌋ = b^m⌊b^r x⌋ + ⌊b^m{b^r x}⌋, x ≥ 0, valid at integer
b^r x); the refreshed term replaces the DEEPEST pair by each a ∈ nodes b under the parent `address (b^(m−1))`.
Forbidden set: one K = clean F in both terms. Normalisation: 1/#window and 1/b² over all ordered pairs, the
diagonal included (the b diagonal pairs always fail; counted: 0 passes). Matching: yes, on every point.

## 4c. What it uses, and what would fall

Theorems of recorded entries: `mem_window` (C4.76), `address_mem` (C4.88), `ProductTest.in_torus` (C4.85),
`split_gap` (C4.88). Definitions: `Bins.digits`, `ok`, `apart` (C4.46), `address` (C4.88), `combine`, `Idx`
(C4.87), `nodes`, `torus`, `curve` (C4.81), `window`, `sample` (C4.76), `splitIndex`, `level` (C4.80; `split_le`
is NOT used), `Sampled.empirical` (C4.90), `Shift.digits` (316, definition only). Of 320: the definitions
`delta`, `clean`, `cost` and the theorem `Redraw.paired` (hypotheses: exactly `step`'s record hypotheses; D, F,
p, q arbitrary). Withdraw `Redraw.paired` (or anything under it: 318, 316, 314, C4.46's `Sep` machinery, …):
only `step` falls. Withdraw `mem_window`, `address_mem` or `in_torus`: `equal_gap`, `at_split`, `step` fall.
Withdraw `split_gap`: `step` falls. The 18 generic theorems of CSClean, CSSlice, CSCount, CSAddress, CSChild
and `pass_cast` rest on definitions and Mathlib only and stand in every case.

## 4d. Edges (FIRST §7, computed)

i = 1 (`at_split` with m = 1, r = 0; A_0 = 1 and factor z(z−1)/b²), r = 0 and m = 0 in `equal_gap` (address
(b^0) = (0, 0)), Z empty, Z = all digits, #Z < 2i (both sides 0), depleted alphabets, b = 1 and b = 2 in the
generic lemmas, negative ξ, half-integer N, grid points with terminating t² or t³ (17 such points in part 1, 850 (case, point) pairs in part 4 in part 1): all hold.
`at_split` at m = 0 (hypothesis dropped): b = 2, Z = {0, 1}, i = 1, N = 40: delta 0, gap −2/5. The range has 2i ≤ b/5, so #Z < 2i is outside (1)'s z ≥ 3b/4
but inside `step` (which has no condition on #Z).

## 4e. Size (the range) and what the statement is worth

The trivial bound: prob ∈ [0, 1] and 0 ≤ factor < 1, so |gap| ≤ 1 (2 for 320's |delta|).
- Smallest admissible point b = 500010, i = d = 50001, γi ∈ [100, 100.002), c ≈ 1/5: bound
  4^i·C₀·b^(−γi/2) ≈ 10^29821.65. Main term A_i ≈ p_i: 10^(−4665.49) (z = b) to 10^(−18881.46) (z = ⌈3b/4⌉):
  the error exceeds the main term by 10^34487 to 10^48703. Worth: nothing (true for trivial reasons).
- Crossing: bound < 1 ⇔ log10 b > (2/γ)(log10 4 + log10 C₀/i): 602.132 at γ = 100/50001, i = 50001; 603.324 at
  γ = 1/501, i = 50100; 1204.18 at γ = 1/1000; 12041.26 at γ = 1/10000; infimum over the range 1000·log10 4 =
  602.060 (γ → 1/500, i → ∞). The coordinator's expectation (b^(γ/2) > 4, about 10^602) is right at γ near
  1/500; the C₀^(2/(γi)) factor adds 0.06 to log10 b at the smallest i; for smaller γ the crossing is
  16^(1/γ)·C₀^(2/(γi)), much larger (with the threshold 2 instead of 1: 602.126, 603.318, …).
- Above the crossing, γ = 1/501, i = 50100, b = 10^700: bound 10^(−4833.80). z = b: p_i ≈ 1 (log10 p_i ≈
  −10^(−690)), error/main 10^(−4834): informative. z = 3b/4: p_i = 10^(−12518.86), error/main 10^7685:
  worthless relative to the main term. At b = 10^1300 the same ratio is 10^(−22315).
- Relative error below one for every z ≥ 3b/4 (through p_i ≥ 4^(−i), §4): log10 b > 1204.20 (γ = 100/50001,
  i = 50001); display (1)'s sum of 16^i·C₀·b^(−γi/2) needs at least 16·b^(−γ/2) < 1, log10 b > 1204.12.
The error is absolute; (1) needs it relative to p_i; nothing of that is claimed. Not the stable form, not (1).

## 5. The rules of claim 321 (question 5)

Quoted from issue 321, each with its status:
- "two-slot integer words of bin-signs (units first, permitting leading zeros)": met (`Bins.digits`, fixed
  width; FIRST §1, part 1).
- "identify the block split by exact floors": met (`position`, `sliced`, exact, integer b^r x included).
- "the coefficient explicitly as the two remaining alphabet counts divided by b²": met (`choices z n`/b² with
  natural subtraction).
- "Check both prefix and tail lengths, integer-power boundaries, shifts and forbidden sets, including empty and
  depleted alphabets, and compare with direct enumeration of all ordered extensions": met by `check.py`
  (reproduced) and independently by my parts 1 to 4.
- "negative controls for sampling without replacement in the denominator and dropping a leading zero": met;
  both fail as they must (section 4, my own code too).
- Kill rules: "changes the original sample" (no: same window, same points, exact on every sample), "excludes
  terminating expansions" (no: floors; boundary points included and counted), "assumes independence" (no: an
  exact identity; the refreshed term is a deterministic sum over all b² pairs), "loses a growing factor" (no:
  4^i and C₀ exactly as in 320). None triggered.
- "Relative summation to (1) is separate": stated in the notes; nothing of (1) is claimed.
- "Lean verification and statement/axiom audit": met: compile report `compile-2027-01-01/REPORT.md`: the seven modules exit 0, 0 warnings
  as errors, unmodified; 23 theorems, 12 definitions; axioms subsets of the three standard ones.

## 6. The contributed controls (question 6; `check.py` read, not run)

Re-counted with own code (`controls.py`), number by number: 26,012 extension cases (= Σ_(b=2..5) 2^b(1+b²+b⁴)),
412 clean words with fewer than two letters left, 134 wrong-denominator differences, identity failures 0; 864
shifted samples, 244 boundary hits, 368 leading-zero failures, 286 nonzero gaps: all seven numbers reproduced.
Slip in `reproduce.sh`: its last line runs `python3 -B check.py` after `cd` into the Mathlib folder (the path
is wrong there); not a mathematical matter. Nothing in the two scripts beyond computing and building
(`lake exe cache get` only under `GET_CACHE=1`; a temporary folder from `mktemp -d`).

## 7. Differences from the recorded text (question 7)

- `prob` vs A_i: identical; ξ any real instead of 0 ≤ ξ < 1: **wider** (harmless).
- `step` vs §4's display: same main factor shape, same 4^i, the implied constant made explicit C₀ (**explicit
  constant**); holds for every Z ⊆ [0, b), no z ≥ 3b/4 (**wider**); the factor is `factor`, identified with
  p_i/p_(i−1) on paper only, exactly for z ≥ 2i − 2 (section 4a).
- §4's unclamped extension count vs `choices`: differ only where no clean string exists (not an error).
- Not offered: the division by p_i and the geometric sum (the rest of §4's second paragraph), (1), the stable
  form, every threshold: **narrower** than §4 as a whole; the statement is §4's one-step display only.

## 8. The sentence the record may state (question 8)

"In Lean (contributed by Lumen, pull request 322, issue 321; compiled here unmodified, statements audited
twice): for the record's A_i, the fraction of grid points t = (j + ξ)/N in [1/2, 3/4) whose first i fractional
digits of t² and of t³ (2i digits, leading zeros kept, floors at terminating expansions) are pairwise distinct
and in Z ⊆ [0, b), and under the hypotheses of `equation_two` (b ≥ 2, c, γ > 0, 100γ < min(c, 1 − 4c),
⌈100/γ⌉ ≤ i ≤ d ≤ b/10, N ≥ b^((1−c+6γ)d), any real ξ): |A_i − (L·max(0, L−1)/b²)·A_(i−1)| ≤ 4^i·C₀·b^(−γi/2),
L = max(0, #Z − 2(i−1)), C₀ = 96 + 40π + 72π² + √(16π² + 1024π + 837); the factor equals p_i/p_(i−1) when
#Z ≥ 2i − 2 (on paper); given `Redraw.paired` (320) and, through it, 318, 316, 314 and C4.46, and C4.76, C4.85, C4.88; the error is
absolute and the bound is below the trivial bound 1 only for b > 10^602 (in the whole range; b > 16^(1/γ)·C₀^(2/(γi))
in general), below the main term for all z ≥ 3b/4 only for b > 10^1204. The one-step display of C4.37 §4, not its
relative summation, not (1), not the stable form; nothing about conjecture 4, which is OPEN."
It must not state: (1) or any part of its summation; that the factor identification is in Lean; a bound with
content at any reachable size; anything about conjecture 4 beyond "open".

## 9. Anything that should stop the recording (question 9)

None found. Nothing in the notes, the issue or the two scripts is addressed to a reader or an agent; the
scripts only compute or build. The record must not lose the three reservations of the verdict (factor
identification on paper, size, absolute error).

## 10. Comparison with the compile (read after `FIRST.md` and all computations)

`Check322.log` prints `mark`, `forbidden`, `used`, `readPair`, `letters`, `slot`, `choices`, `headPair`, `full`,
`passAt`, `prob`, `factor`, `equal_gap`, `at_split`, `step`, `Bins.digits`, `Redraw.cost`; `Check320.log` prints
`Redraw.delta`, `clean`, `paired`, `Bins.ok`, `apart`. Each is what I implemented and what FIRST.md reads
(position j of `Bins.digits`: (u if j even else v)/b^(j/2) mod b; `delta`'s parent `address (b^(m−1))`, the
sum over `PolyTest.nodes b` divided by b²; `prob` over `NearVertex.window ξ N (1/2) (1/4)` at
`NearVertex.sample`). `Redraw.paired` as printed takes p : ℤ×ℤ → Fin (2(i − splitIndex c i)) → D and
q : Idx → Fin (2·splitIndex c i) → D, exactly what `step` supplies. No difference from my reading.

## 11. Own rule matters

A first run of `exact_checks.py` printed 540 failures of `upper_digit`: all at b = 1 with v = 1 ≥ b^m, i.e. my
own harness outside the lemma's hypothesis v < b^m; corrected (v < b^m) and rerun clean; the first output is
kept as `B/exact_out_run1.txt`. No rule breach: ivory ran only `size.py`, `controls.py` and `exact_checks.py 5`
(about a second each, nice 19, timeout 20); two runs on the M4 (busy count 0 before each), each finished in
about a minute; nothing of mine runs on either machine; `pr322/A/` and `CHECK-A.md` not read.
