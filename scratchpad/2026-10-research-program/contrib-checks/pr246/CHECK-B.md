# Check B of pull request 246 (`contrib/lumen/avoidance-law/`, claim 245, target B step (1))

Referee B. Lean not compiled by me. Files: `contrib-checks/pr246/B/` (FIRST.md written before reading any proof,
Lean file or check.py; own programs `own.py`, `cross.py`, `main.py`, `repro.py`, `out2.py`, `sizes.py`, `ew.py`; outputs `out_*`).
Marks: [P] proved here in writing, [R] read (file and lines), [C] computed exactly by my own programs, [J] judgement.

## Verdict

**PROVED AS STATED** (given a clean compile and given that C4.47, C4.49 to C4.51, C4.53, C4.54, C4.56 stand), as a
statement under three named hypotheses that the record's definitions supply but that Lean does not derive
(`Balanced`, `WordTests`, `Windows`), with K_n = exp(O(n)) (about 10^486 at n = 800). **Errors: none found. Gaps in
what is claimed: none found.** No counterexample in 162 exact cases meeting every hypothesis (648 slot-and-u
evaluations, 432 with |F| ≤ n; 108 with the uniform bound below one, 32 of them with R > 1), the seven rows of the
contributed table, 176 identity cases and 100 evaluations outside the hypotheses; no hypothesis that nothing satisfies
(cases meeting every hypothesis with the uniform bound below one exist and were evaluated, [C]). `probability` IS the
probability of the event of (5) for each slot, from any legal frozen history, square first, with u in the role of
λ_j; the identification the referees of 244 named as missing (`identify`, `proposal`) is made.

Recordable sentence: see (k).

## (a) Statement audit against (5) of C4.36 §5.1 and C4.44 §3.2

My reading of (5) (FIRST.md, from offset-words NOTES lines 413 to 439 [R]): under the draw continued without killing
from a retained prefix at depth j, for either slot, z ∈ S, F ∋ z with |F| ≤ n: Pr(the 2n letters of the first n pairs
avoid F and the slot letter of the last pair is z) = (b·λ_j)^(−1)(1 + O(D + 1/p)), λ_j = 1 − 2j/b, D the maximum over
the test family of §4 (lines 354 to 360) of |H(S) − λ_j^(a_H)|, in the case D < 1/10; C4.44 lines 278 to 290 the same with
C_n(D_j + 1/p) and "early avoidance of any prescribed subset of that tuple containing the letter".
- `probability` (RelativeHit.lean 15 to 18 [R]) = Re of C4.51's `run x (payoff …) (n+1) k w`: the continued, square-first
  draw of n + 1 pairs from the history (lower root x, words w with k frozen pairs). `pick` (EventLaw.lean 13 to 15 [R]) reads
  the ACTUAL endpoint digits: digit (k+n) of the cube word if `second`, else of the square word, equals z; for every i < n
  both digits (k+i) avoid F. The other last letter is free. This is the event of (5) at block positions k..k+n (position n
  of the block is the last pair). No conditioning on survival (the draw has no kill; C4.54 `unrestricted` makes killed and
  continued agree under `Balanced`).
- u: a free real with `Balanced` (3/4 ≤ u ≤ 1 and every bin's spare fraction, zero deleted, within D of u) and `WordTests`
  (every ordinary and narrow n-digit class within D of u^n). With u := λ_j and D := the record's D these are the record's
  definitions read off (the record's bin test is |S ∩ bin|/p over the p letters, zero deleted from S, lines 297, 354 to 357;
  its word tests are "the probability that the tuple has distinct letters all in S", lines 234 to 235, 298 to 300, absolute,
  one D). The left side |p·R·u·P − 1| is exactly |b·λ_j·P − 1|, i.e. (5)'s (bλ_j)^(−1)(1 + O(·)) inverted, nothing else.
  `check.py` itself takes u = 1 − 4/b = λ_2 at r = k = 1 [R, check.py line 23].
- The remaining named statements match the derivation I wrote in FIRST.md before reading them ([P], FIRST.md):
  `combine` (u^N|buP − 1| ≤ bME + δ: from u^N(buP − 1) = b(u^T P − M) + (bM − u^N)), `with_rounding` (bM ≤ 2), `precise`
  (bM ≤ u^N + δ gives E + (1+E)δ/u^N), `reference`, `scale_identity` (bM = V·q, both sides R·H/p^(2n+1)), `rounded`,
  `prefix_bound` (three factors, one D each, u^(2n+1) = u^n·u^n·u), `interval`, `prod_error`, `divided`, `bin_limits`,
  `bin_card`, `width`, `extra_width`, `density_le`, `ref_le`, `constant` = K_n, `estimate_five`. Each read line by line [R].
  Statement-level differences from the record: none that changes (5). Two conventions to note: (i) `WordTests` divides by
  #W with Lean's x/0 = 0, so an EMPTY class would make it demand u^n ≤ D; under `Windows` no class is empty (`width`,
  `nonempty_narrow`; R ≤ p^n/2), so harmless; (ii) `F : Finset ℕ` may contain integers ≥ b (harmless).

## (b) The identification

- `alphabet d j` = values of the letters `fresh` at j (nonzero, not among the first j path letters; `fresh_pair` [R]): the
  record's S. `same_alphabet`: S depends only on the first j letters; used in `restricted` for proposals v that `agree` with
  w through 2r + 2k (`freeze`), i.e. on the support of the proposal. The frozen prefix enters only through S and through the
  two classes `start w.i k` (= w.i / b^k, read modulo R^(n+1) by C4.50's `words … 1`) [R, final-hits/Proposal.lean 41].
- `legal_block` [R]: legality at 2r + 2k + 2i ⟺ both new blocks `good` (digits in S, no internal repeat) and no common digit;
  `fresh_pair` excludes the square of the same step from the cube. This is C4.47/C4.51 legality (distinct nonzero letters).
  [C]: my draw is defined from the record (each letter uniform among unused nonzero letters of the bin fixed by display (3),
  w + b^t c ≡ C mod R^(t+1)); legality = distinctness in S on every path of my brute force.
- `identify` [R]: legal ∧ `pick` ⟺ C4.56's `event` with the selected block first (`orient`), `miss` converting avoidance,
  `reverse_meets` for the swap. Nothing is lost in the exchange: the identification is pathwise on endpoints, `meets` is
  symmetric, and the order of drawing affects only the draw weights, which `transfer` carries. In particular for the cube
  slot the square's last letter equal to z makes the endpoint fail `event` (z would repeat) exactly as in the draw.
  [C] the cube slot counted WITHOUT exchanging the classes differs from the true count in 75 of 176 tiny cases.

## (c) The proposal mass

`proposal` [R]: `roll` of the restricted payoff = refMass = #pairs/p^(2(n+1)) with classes `orient second (start w.1 k,
start w.2 k)`; through `unroll`, `uniform_blocks` (coprime), `restricted`, `average_count` (`ordinary` gives p^(n+1) words
per class). No division by a survival probability; zero mass allowed (an equality). It is literally the M of C4.54
`transfer` at t = 2(n+1) from the same history (`with_rounding` rewrites `transfer`'s M by `proposal`, RelativeHit.lean
37 to 38 [R]). [C] M (my proposal average: each letter 1/p over the p letters of its bin, illegal endpoints 0) equals
H/p^T with H counted directly over full word pairs of the two block classes (C4.56's H, selected word first) in every case
of `cross.py` where full words were enumerable (all 176 cases of `cross.py`, both slots, 0 disagreements).

## (d) The reference side

`bin_limits`: L, U = least and largest spare count over the R bins (zero deleted in bin 0; it is inside D by
hypothesis), U ≤ p by `size_bin` [R]. `prefix_bound`: |q − u^N| ≤ 3D + c/p with one D for the narrow test of X, one for
the ordinary test of Y, one for the bin; N = 2n + 1 [P, FIRST.md; R]. `rounded`: |V − 1| < R/p^n from C4.50 `counts`,
V ≤ 2 from R ≤ p^n [R]. `reference`: bM ≤ 2, |bM − u^N| ≤ R/p^n + 3D + c/p [P]. [C] every one of these on every case
meeting the hypotheses (table in (i)). **`WordTests`**: ABSOLUTE deviation from u^n, for every residue C at E = 1 (mod
R^n, ordinary) and E = R (mod R^(n+1), narrow) [R CountLaw.lean 15 to 19]. This is what the record's family supplies:
C4.36 §4 items 2 and 3 are "for each class", D is one absolute maximum over the whole family (§5 lines 359 to 360), the
same D as the bin tests. The proof uses only two classes (the narrow class `residue p R n A z` and the ordinary class B);
quantifying over all is more than needed but the record gives all [J].

## (e) The combination and the sizes

`combine` derived by hand above [P]. `extra_width` [R, P]: t = 0 makes the cross condition R^(n+1)p^n ≤ b^(n−l) force R = 1;
otherwise the top condition gives R^(n+1) ≤ b^(n−1), hence R·p ≤ p^n. [C `ew.py`]: over all 12,291 instances of
`Windows` with p, R < 60, n ≤ 6: R·p ≤ p^n and R^(n+1) ≤ b^(n−1) whenever n ≥ 1, and no instance has n = 0. `constant`:
cost n n = 6n² + 2n + 1, so K_n = [8((3/2)^T − 1)T + 4 + 6n² + 2n + 1](4/3)^N, using D + T/p ≤ T(D + 1/p) and
R/p^n ≤ 1/p [P]. **Size table recomputed exactly** (`sizes.py`, least integer a with bound < 1/10 at D + 1/p = 10^(−a),
u = 3/4, |F| = n, same sufficient forms as the notes): n = 800: log10 K = 486.23, uniform 488, precise 287; n = 1129:
log10 K = 684.46, uniform 686, precise 403. All four reproduced. Beside the record: C4.54's coefficient 4((3/2)^T − 1) is
10^282.7 at n = 800 (10^398.6 at 1129), the same factor that drives `precise`; the factor (4/3)^N = 10^200.0 (10^282.2) is
the price of dividing by u^N in the uniform form; C4.56's content from p ≈ 4·10^206 is the δ/u^N part. The reading R4 of
C4.44 (every n-dependent constant exp(O(n))) is what makes "O(D + 1/p) at fixed n" in (5) consistent with K_n [J]. The
estimate says nothing unless D + 1/p < 10^(−487) (uniform) or about 10^(−287) (precise) at n = 800; nothing recorded makes
D that small (C4.44's (3) aims at ε = p^(−1/10)), so at the record's thresholds it has content only for astronomically
large p, consistent with the record's non-effective thresholds (C4.36: about exp(0.4·e^1800)) [J].

## (f) Hypotheses against the record (where (5) is used: C4.36 §5.1, §5.2; C4.44 §3.2)

Legal frozen history: a retained prefix is legal [R §2]. 3/4 ≤ u ≤ 1: λ_j ∈ [3/4, 1] up to the pinned depth (§5 line 356).
D ≤ 1/10: (5) is stated after "Assume henceforth D < 1/10". 20T ≤ 3p: an explicit "p sufficiently large" (p ≥ 1068 at
n = 800). `Balanced`, `WordTests`: the record's D with u = λ_j (as for C4.54) — read off the definition, never shown small.
`Windows`: C4.50 `fixed_windows` (800, 8, 80) for R ≤ p^8 covers C4.36's p^6 ≤ R ≤ p^7; at n = 1129 with (l, t) = (10, 111)
the four conditions reduce to R ≤ p^10, R^112 ≤ p^1018, R^11 ≤ p^101, 2R ≤ p^n, all true for R ≤ p^9 [P]. Coprime: yes.
z ∈ S ∩ F: §5.2 avoids the ENTIRE tuple, which contains z; C4.44's lower bound the tuple, its upper bound {z}; so z ∈ F is
exactly what is used; z ∉ F is not needed [R]. |F| ≤ n: tuples have length ≤ n. k + n + 1 ≤ m: the block m = ⌊i/100⌋ > h.
Equal final offsets: no hypothesis; the whole last pair is inside `transfer`'s density and inside C4.56's full-word count,
so the record's marginal sentence (lines 431 to 433) is not used: the step moved into the density, as the referees of 244
said [R]. Composite R: no primality anywhere [R]. R = 1: allowed (then Windows needs t = 0 or l ≤ t ≤ 1 at n = 1). n = 0:
excluded twice: `Windows` is impossible (2R ≤ 1) and `estimate_five` derives n ≥ 1 from z ∈ F, |F| ≤ n [R, C].

## (g) What is delivered, what is left (target B step (1))

Delivered: (5) as recorded, for each slot, from any legal frozen history, under the record's case D ≤ 1/10, with the
hypotheses `Balanced` and `WordTests` (definitional consequences of the record's D at u = λ_j, but the test family is not
indexed in Lean), `Windows` (C4.50 on the recorded ranges) and 20T ≤ 3p. Not delivered: `Balanced`/`WordTests` from an
indexed family; the union over the positions of a test and the change of λ^a (the middle bound of (4)); the double hit at
O(1/(bp)) in the record's form (C4.53 has the coarse 4·9^(n+1)/b²); §5.2 (issue 249, not in this batch); the Taylor step;
the bound on T (C4.52); (6), §6.2, §7, the chain. Rests on C4.47, C4.49, C4.50, C4.51, C4.53, C4.54, C4.56.

## (h) The claim's rules (issue 245 as quoted in the assignment)

Explicit bound per slot, z available and in F, |F| ≤ n, 3/4 ≤ u ≤ 1, D ≤ 1/10: met. Actual square-first continued draws at
arbitrary frozen histories: met (`run`, any legal x, w, k). Equal offsets and composite R: allowed, met. Room, width, test,
rounding hypotheses exposed: met (`Balanced`, `WordTests`, `Windows`; R/p^n kept in `with_rounding`, `precise`). Error
exponential in n times D + 1/p: met (K_n). Identification and normalised estimates tested by rational enumeration: met
(check.py, direct enumeration at n = 1 only; reproduced here). Failed bridge: none. Tuple loss, moving targets, Taylor:
kept separate (notes line 209 to 212).

## (i) Own programs (exact fractions; from the recorded text)

All from the recorded text (C4.36 §3.4 draw, display (3), §4 tests; FIRST.md), never from the Lean or from `check.py`.
`own.py`: (1) `brute`: the draw letter by letter, the bin found by solving w + b^t·c ≡ C mod R^(t+1) directly, each letter
uniform among unused nonzero letters of the bin; also the proposal (1/p per letter, illegal endpoints 0); (2) `grouped`:
the same quantities with letters grouped by residue mod R^(E−t) and the letters of F ∪ {z} tracked one by one (uses p
invertible mod R); (3) `brute_H`: C4.56's H by enumerating FULL word pairs of the two classes; (4) word-test counts by class
(direct and grouped); (5) D = max over bins and EVERY ordinary and narrow class; `Windows` by search over (l, t).
Frozen histories: random legal prefixes of j0 digits per word (k > 0) and, in `repro.py`, extra lower letters (r > 0).

| run | cases | what | result |
|---|---|---|---|
| `cross.py` seeds 1, 2 | 176 (p ≤ 7; R = 1, 2, 3, 4, 6; n ≤ 3; j0 ≤ 1) | brute = grouped for mass, P, M, both slots, with and without last-pair avoidance; M·p^T = H; word counts | 0 disagreements |
| `main.py` r1n1, r1n2, ulow | 63 + 24 + 12 cases (p up to 20011, j0 up to 2000, u down to 0.80) | every named inequality, both slots, u = λ_j and u fitted | 0 violations; `estimate_five` at most 0.0019 of its bound, `precise` 0.048, `transfer` 0.21 |
| r2n3, r3n3, r4n3 (composite), big | 30 + 18 + 3 + 12 cases (R = 2, 3, 4; p up to 10^7 + 1) | the same; both kinds of last-offset pairs occur at R > 1 | 0 violations; tightest: `full_hit` upper reaches equality (big), `reference` 0.71, `transfer` 0.06 |
| `main.py out`, `out2.py` | 100 evaluations | outside hypotheses | only z ∉ S breaks the bound (P = 0); z ∉ F, F = ∅, |F| > n, u = 0.70, `Windows` false (R = 2, n = 1) all stay inside |
| `repro.py` | 7 table rows | own count on check.py's data | all reproduced, see (j) |
| `sizes.py`, `ew.py` | n = 1, 2, 3, 800, 1129; 12,291 window instances | size table; `extra_width` | (e) |

Equal final offsets: always at R = 1; at R > 1 both kinds occur within one case (the last offsets are random per path).
A bin that lost the letter zero: bin 0 in every case. |F| = n and |F| > n: both families (`F=n`, `F=big`); the other last
letter in F: half of F is drawn from z's bin. gcd(p, R) > 1: NOT run (the record's offset equation p^t·c ≡ e mod R has no or
several solutions, so the record's draw is undefined; Lean's `run` is defined by shifts but its uses all assume coprimality).
**Mutants** (max of lhs/rhs over cases meeting the hypotheses; > 1 = caught):
- cube slot without exchanging the classes: caught (the count differs in 75 of 176 cases).
- last pair required to avoid F: caught at the identity (M ≠ H/p^T in every family), NOT at the estimate (0.07): it moves
  P by O(|F|/p) relatively, far inside the bound.
- u^T for u^N in `reference`: caught only at u ≈ 0.80 (ratio 102); not where u ≈ 1 (0.71). b for b·u: caught at u ≈ 0.80
  (`precise` 29.5, uniform 7.4), not where u ≈ 1.
- E at t = T − 2: caught at `transfer` (r1n1, ratio 1.148, 12 violations), not at `precise` (0.13).
- δ without R/p^n (0.71), δ with 2D (0.80), c without 2n + 1 (`full_hit` lower 0.996, `reference` 0.90), K_n without
  (4/3)^N (0.007): cannot fail on reachable cases. Reason: c/p ≥ (n² + 7n + 1)/p dominates the actual reference error, and
  the true |buP − 1| is at most 5 % of `precise` and 0.2 % of the uniform bound; the room is that large everywhere.

## (j) The contributed `check.py` (read, not run)

Read in full [R]; not run. What it tests: per row, a grouped enumeration (letters by residue mod R^(n+1), F withdrawn
from prefix outcomes but kept in the denominators, the last pair in closed form with the equal-offset correction
left − same) giving H and P per slot; at the five n = 1 rows a DIRECT enumeration of all p^T shift sequences
(w + b^j·R^(m−j)·a with wraparound, the actual digits read off, legality ⟺ nonzero density, the denominator histogram equal
to the grouped one). Under `window`: `transfer`, `reference`, `with_rounding` ≤ uniform, `precise`; `strong`: equal offsets
and other-last-letter-in-F occur, uniform < 1/10, the doubled P rejected. Independence: grouped and direct are two
methods of the contributor, sharing the set-up; neither touches Lean; the direct one exists only at n = 1 (T = 4), so the
n = 3 rows rest on the grouped method alone. Vacuous: as tests of the ESTIMATE the rows (27,1,1) and (61,2,3) (uniform
25.1 and 849, `precise` 6.13 and 46.0 by my values); rows 1 to 4 have no estimate (outside the hypotheses); only the last row
is a real test (uniform 0.00553). Missing: any case outside the hypotheses for the estimate, any u ≠ λ_j, more than one
history per row (always r = k = 1, u = 1 − 4/b = λ_2), mutants other than 2P. Its D skips empty classes (row (5,12,1) has
them; Lean would read 0 there; outside `Windows` anyway). **Numbers, by my own count on its data** (`repro.py`): H = 0, 0
at (5,12,1); 4, 7 at (5,4,1); 40, 19 at (7,4,1); 48, 48 at (9,2,1); 7980, 7980 at (27,1,1) (brute = grouped in all five);
|buP − 1| = 0.1013543 and 0.1013346 at (61,2,3) (D = 0.0527); at (10000001,2,3) with z = 7, F = {7, 8, 11}: 6.0·10^(−7) in
both slots, D = 3.5·10^(−7), windows (1, 2), uniform bound 0.00553297 < 0.00554, `with_rounding` 2.34·10^(−4), `precise`
1.20·10^(−4), the doubled-P mutant at 1. All reproduced.

## (k) The record

May state (given the clean compile below and that C4.47, C4.49 to C4.51, C4.53, C4.54, C4.56 stand): **proved in Lean,
contributed, compiled here unmodified (31 theorems, `Lumen.Avoid`): for positive coprime p, R, b = pR, any legal history
of r lower pairs and k frozen pairs with k + n + 1 ≤ m, S its unused nonzero letters, z ∈ S ∩ F, |F| ≤ n, and P the
probability under C4.51's continued square-first draw that the 2n letters of the first n new pairs avoid F and the chosen
slot (square or cube) of the last pair is z: |b·u·P − 1| ≤ K_n(D + 1/p), K_n = [8((3/2)^T − 1)T + 4 + 6n² + 2n + 1](4/3)^(2n+1),
T = 2(n + 1) (about 10^486 at n = 800, 10^684 at n = 1129), under the hypotheses `Balanced` (C4.54), `WordTests` (every
ordinary and narrow n-digit class within D of u^n, absolute) and C4.50's `Windows`; for any finite F ∋ z also
(2E + δ)/u^N and E + (1 + E)δ/u^N, E = 4((3/2)^T − 1)(D + T/p), δ = R/p^n + 3D + (n² + 5n|F| + 2n + 1)/p.** With u = λ_j and
D the record's D this is (5) of C4.36 §5.1 for each slot (and the single-hit sentence of C4.44 §3.2), with equal final
offsets and composite R allowed and the record's marginal step at equal offsets bypassed (the density covers the whole
last pair). It may say "(5) of C4.36 §5.1 is in Lean, under the hypotheses `Balanced` and `WordTests` (the record's case
D ≤ 1/10 for the bin and word tests at u = λ_j, taken as hypotheses: the test family is not indexed in Lean) and
`Windows`, with the constant K_n = exp(O(n))", and the closing of the identification the referees of 244 named.
Must NOT state: that `Balanced` or `WordTests` hold or are derived in the application, or that D is small anywhere; that the
estimate has content at any size a computation reaches at n = 800 (it needs D + 1/p < 10^(−487), or about 10^(−287)
through `precise`); the middle or last bound of (4), (4) itself, the union over a tuple's positions; §5.2 or the tuple loss
(issue 249); the double hit in the record's O(1/(bp)) form; the Taylor step; the bound on T; (6); §6.2; §7; the chain;
anything about conjecture 4 beyond "open".

## Compile report

`contrib-checks/compile-2026-12-29g/REPORT.md` existed when my verdicts were written and was read afterwards: all six
modules and its check file exit 0 with warnings as errors; 27 theorems on the three standard axioms, `fresh_pair`, `width`,
`extra_width` on two, `reverse_meets` on `propext` only; no rule-5 hit. Its printed statements of `alphabet`, `pick`,
`payoff`, `orient`, `refMass`, `cost`, `WordTests`, `scaled`, `probability`, `densityError`, `refError`, `constant`,
`Fine.Balanced`, `legal_block`, `identify`, `proposal`, `prefix_bound`, `scale_identity`, `reference`, `combine`,
`with_rounding`, `precise`, `extra_width`, `estimate_five` agree with my reading of the sources in every hypothesis; its
remark on `WordTests` and an empty class (x/0 = 0) is the convention I note in (a). No difference.

## Not checked

Lean not compiled by me; the Lean proofs were read as statements and steps, not machine-checked by me. That Lean's `run`
equals my record-built draw is taken from C4.51/C4.53's audited statements (my programs never evaluate the Lean
definitions; the contributed direct enumeration and C4.53's checks are the bridge at the shift level). gcd(p, R) > 1 not
run. R > 1 only with n = 3 (Windows needs n ≥ 3 at R = 2); n ≥ 4 at R > 1 not reached; composite R under the hypotheses
only R = 4 at p = 67 (one case, bounds above one); composite R = 6 only in the identity checks. The uniform bound below one
at R > 1 only for p ≈ 10^6 to 10^7. `Windows` at n = 800 and 1129 and the inputs C4.47 to C4.56 were not rederived beyond
the four inequalities in (f).

## Rules

Python on ivory only under the wrapper `nice -n 19 ionice -c3 bash -c 'ulimit -v 1500000; timeout 20 python3 -I -B …'`;
nothing under /tmp or /dev/shm; no cargo, lake, npm or lean; contributed scripts read only; no agents; the M4 busy count
read in calls of their own (1 both times), at most two processes of mine there, nice 19; outputs copied here, nothing of
mine left running on the M4 (both runs ended with their markers). **Slips:** (1) one ivory run (`main.py ulow`) did not
finish in a few seconds and was stopped by its 20 s timeout (exit 124; rerun on the M4); (2) I read the clock once
(`date -u`, 12:06 UTC, alone in its call) while the first M4 run was pending; (3) the second M4 run (`repro.py 6`,
`main.py r4n3`) was looked at twice: once early, together with the due look at the first run, and once when done.
