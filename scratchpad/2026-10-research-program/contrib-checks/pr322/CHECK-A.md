# Pull request 322 (claim 321, `contrib/lumen/clean-step/`, namespace `Lumen.CleanStep`): referee A

Written 2027-01-01 (clock read 06:25 UTC before writing). Method A: Lean sources read line by line, each statement
set beside TRANSFER.md §§1 and 4, every step re-derived by hand; own exact programs on the M4 (files in
`contrib-checks/pr322/A/`: `FIRST.md`, `check_a.py` with `out_check_a.txt`, `check_a6.py` with `out_check_a6.txt`).
Lean not compiled by me. Compile report and `Check322.log` read after my own reading: they agree with it (below).

## Verdict

**PROVED AS STATED**: 22 theorems outright, `step` given the statement `Lumen.Redraw.paired` of 320 (taken as
given, not refereed). No error, no gap, no counterexample. The end statement is the record's one-step line of §4
with an explicit constant, on the record's own sample and event, exactly (the identity `equal_gap` is exact, both
terms on the same sample). Two things the record must say with it: (1) the identification of `factor` with
p_i/p_(i−1) is ON PAPER (it holds exactly whenever p_(i−1) ≠ 0, i.e. |Z| ≥ 2i − 2, a wider condition than the
notes' z ≥ 3b/4; when p_(i−1) = 0 both A's vanish); (2) SIZE: the bound is absolute and is below the trivial
bound 1 only for b > 16^(1/γ)·C₀^(2/(γi)), hence never below b = 2^2000 ≈ 1.15·10^602; below that size `step`
says nothing that |A_i − f·A_(i−1)| ≤ 1 does not. It is not (1), not the stable form, not the stability clause.
Conjecture 4 is OPEN; nothing here decides it.

## Verdicts on the 23 theorems (place of each proof read)

| Theorem (module) | Verdict | Remark |
|---|---|---|
| `used_le`, `used_full`, `used_ok`, `used_apart`, `joint` (CSClean) | proved as stated | #image = n iff injective; `joint`: ok∧ok∧apart iff union ⊆ Z and #union = n + l (omega on #∪ ≤ #x + #y, each ≤ length) |
| `occurs`, `lower_digit`, `upper_digit`, `lo`, `high`, `join` (CSSlice) | proved as stated | `lower_digit` any v, j < m; `upper_digit` needs v < b^m; `join` needs v ∈ nodes(b^m) (needed: v = (3,0), b = 3, m = 1 breaks it), u arbitrary |
| `add_one`, `add_pair` (CSCount) | proved as stated | needs Z ⊆ range b (needed: Z = {0,3}, b = 3 gives 1 vs 2) and #S ≤ n |
| `position`, `sliced` (CSAddress) | proved as stated | x ≥ 0, t ≥ 0; exact also at integer b^r x |
| `last_letters`, `extend`, `observed`, `refreshed` (CSChild) | proved as stated | child sum over all b² ordered pairs of `nodes b` |
| `pass_cast`, `equal_gap` (CSMean) | proved as stated | exact identity, every r ≥ 0, m ≥ 0 (tail m + 1 ≥ 1), any ξ, N > 0 |
| `at_split` (CSRecord) | proved as stated | 0 < m ≤ i; at m = 0 the left side is 0 identically (q reads the empty word) while the right is not: `hm` is needed |
| `step` (CSRecord) | proved as stated, GIVEN `Redraw.paired` (320) | m = ⌊ci⌋ ≥ 1 by `split_gap` (C4.88), m ≤ i from c ≤ 1; `level b i c` is by definition (b:ℝ)^(i − splitIndex c i) (C4.80), so the `rw [level]` is literal |

Rule-5 scan of the seven files (`#eval`, `run_cmd`, `IO`, `unsafe`, `initialize`, `implemented_by`, `extern`,
`elab`, `macro`, `syntax`, `native_decide`, `sorry`, `admit`, `axiom`, `opaque`): no hit. Counted myself: 23
theorems, 12 definitions (`mark`, `forbidden`, `used`, `readPair`, `letters`, `slot`, `choices`, `headPair`, `full`,
`passAt`, `prob`, `factor`). `reproduce.sh` and `check.py` read, not run: nothing suspicious (`git archive` of
pinned commits, `lake exe cache get` behind `GET_CACHE=1`, standard-library Python without I/O).

## (a) What `prob` is, against the record's A_i, word for word

`prob b i Z N ξ` = (Σ over j ∈ `window ξ N (1/2) (1/4)` of `passAt b i Z ((j + ξ)/N)`)/#window, where
`window` = Ico ⌈N/2 − ξ⌉ ⌈3N/4 − ξ⌉, i.e. exactly the integers j with (j + ξ)/N ∈ [1/2, 3/4) (`mem_window`,
C4.76): half-open, as the record's I. `passAt` = 1 iff S ⊆ Z and #S = 2i, S = `letters b i (full b i t)`,
`full b i t` = (⌊b^i t²⌋.toNat, ⌊b^i t³⌋.toNat), `letters` = the set of values of `Bins.digits b i u v`, whose
position j < 2i is digit ⌊j/2⌋ (from the units) of u for even j, of v for odd j: square first within a pair,
units first between pairs. Since t² < 9/16 and t³ < 27/64 (and in any case because only the low i digits are
read), these 2i letters are the first i fractional digits of t² and of t³, in reverse order of position; leading
zeros kept (digit 0 of a short integer is read as 0); floors, so the terminating expansion at a b-adic boundary
(b = 10, t = 1/2, i = 3 reads (0,5,5,2,2,1): 0.250 and 0.125). #S = 2i iff all 2i letters are pairwise distinct,
across the two words too. Record §1: "the probability that the first i fractional digits of each of t², t³ are
jointly distinct and in Z … Use floors at terminating expansions", uniform t on the grid points of I: **the same
event on the same sample**, probability count/count. Differences: ξ any real (record 0 ≤ ξ < 1: wider, a shift
of j); Lean's 0/0 = 0 would allow an empty window, but under `step`'s hypotheses N ≥ 4 so the window is not
empty. Checked by program: Lean `prob` = long-division `prob` in all 2460 configurations (Part 3).

## (b) `factor` against the record's p_i/p_(i−1) (ON PAPER, not in Lean)

`factor b z n` = `choices z (2n)`/b², `choices z k` = (z ∸ k)(z ∸ k ∸ 1) (ℕ). At n = i − 1 this is L·max(0, L − 1)/b²
with L = max(0, z − 2i + 2), as the notes say. Record §1: p_i = (z_*)_(2i)/b^(2i). If z ≥ 2i − 2 then
(z)_(2i−2) > 0 and p_i/p_(i−1) = (z − 2i + 2)(z − 2i + 1)/b², which equals `factor` (at z = 2i − 2 and 2i − 1 both
are 0). If z < 2i − 2 the ratio is 0/0, `factor` is 0, and A_i = A_(i−1) = 0 (fewer letters than positions), so
Lean's line is then 0 ≤ bound. Exact check: z ≤ 60, i ≤ 31: 961 agree where p_(i−1) ≠ 0, 0 differ; the 930 other
pairs are exactly z < 2i − 2, Lean factor 0 in all (Part 4). **Condition: p_(i−1) ≠ 0, i.e. |Z| ≥ 2i − 2**; under
the record's z_* ≥ 3b/4 and 2i ≤ b/5 it always holds. The Lean statement never mentions p_i; this
identification is a written remark.

## (c) `add_one`, `add_pair`

By hand: if S ⊆ Z, #S = n, then insert a S passes at n + 1 iff a ∈ Z \ S: #Z − n letters (no truncation since
#Z ≥ n). Otherwise no insert passes (it would need #S = n and S ⊆ Z). `add_pair` applies `add_one` twice,
(#Z − n)(#Z − (n + 1)) = `choices` via Nat.sub_sub; a diagonal pair inserts one letter and fails; the
denominator b² counts it. Exhaustive: b = 2..5, all Z ⊆ range b, all S ⊆ {0..b} (S may hold a letter ≥ b), all
n with #S ≤ n ≤ b + 2: 13,168 cases, 0 failures, 0 diagonal passes, 188 clean sets with fewer than two letters left
(Part 1).

## (d) `position`, `sliced`

b^(r+m)x = b^m·{y} + b^m⌊y⌋ with y = b^r x, and ⌊a + integer⌋ = ⌊a⌋ + integer: exact, including {y} = 0; x ≥ 0
makes both floors nonnegative for `toNat`. `sliced` is this for x = t², t³: `Shift.digits (b^r) t` = (⌊b^r t²⌋,
⌊b^r t³⌋) (316, the definition only), `torus` = fractional parts (C4.81), `address (b^m)` = floors of b^m·z
(C4.88), `combine L u j` = (j₁ + L u₁, j₂ + L u₂) (C4.87): the same integers. In `step`, R = `level b i c`
= (b:ℝ)^(i − m) literally. Exact check, b = 2..7, r, m = 0..3, sample points and b-adic t: 44,576 cases of
`position`, 108 with b^r x an integer, 0 failures; `sliced` 0 failures; `readPair (full)` equals the long-division
digits position by position, 0 failures; `join` 3,840 random cases with u ≥ b^r allowed, 0 failures (Part 2).

## (e) `observed`, `refreshed`, `equal_gap`, `at_split`

`delta b (m+1) (b^r) N ξ p q (clean F)` (320) at p = `readPair b r ∘ headPair`, q = `readPair b (m+1)`,
F = `forbidden b Z`: first term clean(prefix r, tail of address(b^(m+1)) z) = `mark` of the r + m + 1 letters of
`combine (b^(m+1))` (`observed`, `join`) = `passAt (r+m+1) t` (`sliced`); refreshed term: parent u =
address(b^m) z, children `combine b u a` over all b² pairs; `extend` inserts a₁, a₂; `add_pair` gives
`choices(#Z, 2(r+m))`·`passAt (r+m) t` (`sliced` at m). Divided by b²: `factor`. Same j, same t, same divisor
#window: exact. `at_split` is the reindexing r = i − m, m − 1. Own code computing `delta` from its definition
(both sums separately) and `prob` from long division: b = 2..7, r + m + 1 ≤ 3 (r = 0, m = 0 included), five
samples (t = 3/4 on the grid at N = 64), all Z for b ≤ 5 and 11 per b = 6, 7: 2460 configurations, 0 failures of
either term or of the difference, 576 nonzero gaps (Part 3). **These small cases are outside the large-scale
hypotheses: they test conventions and the identity, not the bound.**

## (f) Edges

r = 0: `readPair b 0` reads nothing, `letters` = ∅; tested. m = 0: `join` (nodes 1 = {(0,0)}, combine 1 u (0,0) = u)
and `equal_gap` (tail 1, parent address(1) z = (0,0)) hold, tested; `at_split` needs m ≥ 1 (above), and `step`
has m ≥ 1. Z = ∅: prob_i = 0 (i ≥ 1) and `factor` = 0: 0 ≤ bound. Z = range b: z = b, no truncation while
2i ≤ b. #Z < 2i: prob_i = 0 and `factor` = 0 (L ≤ 1): 0 ≤ bound; inside the range 2i ≤ b/5 this only occurs for
small Z (no z ≥ 3b/4 is assumed by `step`). All tested (Part 3 covers every Z for b ≤ 5).

## (g) Size, and what the statement is not

C₀ = 96 + 40π + 72π² + √(16π² + 1024π + 837) = 997.1744105954719… (60 digits in Part 5). Since A_i ≤ A_(i−1) ≤ 1
and `factor` ≤ 1, the trivial bound is 1. 4^i·C₀·b^(−γi/2) < 1 iff ln b > 2 ln 4/γ + 2 ln C₀/(γi). With γ < 1/500
(100γ < min(c, 1 − 4c) ≤ 1/5) this needs b > 4^1000 = 2^2000 = 10^602.06 (infimum over admissible γ, i, not
attained); at γ = 100/50001, i = 50001: b > 10^602.13. The coordinator's "b^(γ/2) > 4, about 10^602" is right up
to the factor C₀^(1/i) (the exact condition is b^(γ/2) > 4·C₀^(1/i)). **Range**: the hypotheses force b ≥ 500,010
and i ≥ 50,001 (i ≥ ⌈100/γ⌉ > 50,000, d ≤ b/10); at that point (γ = 100/50001) the bound is 10^29821.65 while
A_i ≈ p_i = 10^(−4665.49) (Z all digits) or 10^(−18881.46) (z = ⌈3b/4⌉). Relative to the main term: error < p_i
needs b^(γ/2) > 7.11·C₀^(1/i) at z = 3b/4 (b > 10^851.9), > 16·C₀^(1/i) with the record's p_i ≥ 4^(−i)
(b > 2^4000 = 10^1204.1); the record's division step needs 16^i·C₀·b^(−γi/2) small, again b > 10^1204. **Below
b ≈ 10^602 `step` is weaker than the trivial bound** (indeed provable without 320); its only content at any
reachable size is the exact identity `equal_gap`/`at_split` reducing the recursion to 320's |delta|. The error
is absolute; (1) needs it relative to p_i: nothing of that is claimed. Not (1), not the stable form, not the
stability requirement at i = d.

## The nine common questions

1. **Proved as stated**: yes, table above; `step` given `Redraw.paired`. Compile report: all seven files exit 0,
   0 warnings, axioms subsets of the standard three; the printed statements of `passAt`, `prob`, `choices`,
   `factor`, `full`, `step`, `equal_gap`, `at_split`, `sliced`, `position`, `add_one`, `add_pair`, `refreshed`,
   `Bins.digits`, `Redraw.cost` in `Check322.log` agree with my reading of the sources, word for word.
2. **Object**: the record's A_i (same sample, same half-open window, same digits with floors and leading zeros,
   same "jointly distinct and in Z"), the record's factor (on paper, (b)), the record's error form 4^i b^(−γi/2)
   with explicit constant. The refreshed pair is the equal-weight mean over the b² children; here that is the
   counting of ordered extensions itself and needs no area identification (identification (i) of 318 enters only
   inside 320's bound, taken as given).
3. **Hypotheses of `step`** as printed: [NeZero b], 2 ≤ b, 0 < c, 0 < γ, 100γ < min c (1 − 4c), ⌈100/γ⌉₊ ≤ i,
   i ≤ d, d ≤ b/10 (ℕ division), b^((1 − c + 6γ)d) ≤ N (rpow), ξ real, Z ⊆ range b. Jointly satisfiable (c = 1/5,
   γ = 100/50001, i = d = 50001, b = 500,010, N = b^((1−c+6γ)d)). Record §1 gives each (Transfer hypotheses,
   T = ⌈100/γ⌉, m = ⌊ci⌋); `[NeZero b]` follows from b ≥ 2. No z_* ≥ 3b/4 needed.
4. **Constants**: C₀ = (64 + 36π²) + (32 + 40π + 36π²) + √(16π² + 1024π + 837) = 96 + 40π + 72π² + √(…): as in
   `Redraw.cost`; 4^i = 2^(2(i−m) + 2m) from 320; `step` adds no constant (the identity is exact).
5. **Rules of claim 321**: one-step bound for A_i on the original shifted sample at 4^i C₀ b^(−γi/2): met; refresh
   of two ordered letters over all b²: met; two-slot words of bin-signs, units first, leading zeros: met; block
   split by exact floors: met (`position`); coefficient = the two remaining alphabet counts over b²: met;
   summation to (1) separate: stated. Kill rules: prefix and tail lengths, integer-power boundaries, shifts,
   forbidden sets, empty and depleted alphabets, direct enumeration of ordered extensions: in `check.py` (read)
   and in my own checks; negative controls (b(b − 1), dropped leading zero): present and fail; stop conditions
   (changed sample, terminating expansions excluded, independence assumed, a growing factor lost): none occurs.
6. **Contributed controls** (`check.py`, not run), reproduced with own code over the same parameter sets
   (`check_a6.py`): 26,012 extension cases, 412 depleted clean words, 134 wrong-denominator failures; 864 shifted
   samples, 244 boundary hits, 368 leading-zero failures, 286 nonzero gaps: all equal.
7. **Differences from the record**: ξ any real (wider); any Z ⊆ [0, b), no z_* ≥ 3b/4 (wider); factor defined for
   all z and = p_i/p_(i−1) when p_(i−1) ≠ 0 (explicit; on paper); constant C₀ absolute instead of "≪" depending on
   c, γ (explicit constant); asserted for every b ≥ 2 rather than "b sufficiently large" (wider, but vacuous
   below 2^2000). No error.
8. **Record may state** (given 320's `paired`, once 320 is recorded): see the last section. Must not state: that
   (1), its division by p_i, the stable form or any threshold is in Lean; that `factor` = p_i/p_(i−1) is in Lean;
   that the bound has content at any reachable base.
9. **Stop**: nothing in 322 itself. Its end statement rests on 320 (and through it 314, 316, 318), all unrecorded:
   recording `step` requires `Redraw.paired` recorded first.

## Mutants (own code, Part 3 and Part 1)

| Mutant | Result |
|---|---|
| denominator b(b − 1) | fails: 584 of 2460 configurations (172 of 13,168 in Part 1) |
| a dropped leading zero of the cube | fails: 298 configurations |
| (z − n)² in `choices` | fails: 824 configurations (300 in Part 1) |
| L without the maximum | **cannot fail (room)**: differs only where z < 2i − 2, where prob_(i−1) = 0 (1100 configurations differ in the factor, 0 in the identity) |
| closed window [1/2, 3/4] for `prob` (320's `delta` half-open) | fails: 190 configurations, only where t = 3/4 is a grid point |
| hypotheses dropped (by hand and Part 1/2) | Z ⊄ range b breaks `add_one`; v ∉ nodes(b^m) breaks `join`; m = 0 breaks `at_split` |

## What 322 uses, and what falls with each

- 320 (unrecorded, AS GIVEN): `Redraw.paired` (only in `step`; all of its hypotheses are `step`'s, with
  D = Fin b, F = `forbidden b Z`, p, q of the right lengths 2(i − m), 2m); definitions `delta`, `clean`, `cost`.
  Withdrawn: `step` falls (its statement would stand only as the trivial inequality for b < 2^2000); the other
  22 stand (they use the definitions, which are plain and could be restated).
- 316 (unrecorded): the definition `Shift.digits` only (inside `delta` and `sliced`).
- C4.46 (`Bins.digits`, `ok`, `apart`; `Offsets.lean` sha256 8ef7cb96… unchanged since its compile): definitions
  used throughout; no theorem of C4.46 is used.
- C4.88: `address`, `address_mem` (`equal_gap`, with `in_torus` of C4.85), `split_gap` (`step`: m ≥ 1).
- C4.87: `combine`, `Idx`. C4.81: `torus`, `curve`, `nodes`. C4.76: `window`, `sample`, `mem_window`
  (`equal_gap`: t ≥ 0). C4.80: `splitIndex`, `level` (`step`). C4.90: `empirical` (inside `delta`).
  Withdrawing any recorded theorem here (`address_mem`, `in_torus`, `mem_window`, `split_gap`) removes
  `equal_gap`/`at_split`/`step` as proved, not the generic lemmas of CSClean, CSSlice, CSCount, CSAddress, CSChild.
- Doubt about 320: none about the statement as printed; its bound is absolute, with the same size limit.

## The sentence the record may state

C4.92 (pull request 322, `contrib/lumen/clean-step/`, `Lumen.CleanStep`; given `Lumen.Redraw.paired` of 320):
for integers b ≥ 2, reals c, γ > 0 with 100γ < min(c, 1 − 4c), ⌈100/γ⌉ ≤ i ≤ d ≤ b/10, real N ≥ b^((1−c+6γ)d),
any real shift ξ and any Z ⊆ {0, …, b − 1}, with A_j the fraction of grid points t = (k + ξ)/N in [1/2, 3/4)
whose first j fractional base-b digits of t² and of t³ (floors, leading zeros kept) are 2j pairwise distinct
digits of Z: |A_i − (L·max(0, L − 1)/b²)·A_(i−1)| ≤ 4^i·C₀·b^(−γi/2) with L = max(0, |Z| − 2(i − 1)),
C₀ = 96 + 40π + 72π² + √(16π² + 1024π + 837) ≈ 997.17; the factor equals p_i/p_(i−1) whenever p_(i−1) ≠ 0 (on
paper); the bound is absolute and below the trivial bound 1 only for b > 2^2000 ≈ 10^602; not (1), not the stable
form; nothing about conjecture 4.

## Own conduct

Computation on the M4 only (the assigned folder `contrib-check-pr322-a/`, nice 19, foreground, busy counts 0 and 1
before the two runs, each under 10 minutes, no error files left); nothing run on ivory; nothing of mine running
on either machine. No harness refusal. Other referee's files not read.
