# Check A of pull request 236 (`contrib/lumen/continued-draw/`, claim 235), written 2026-12-29 05:59 UTC

Referee A. Read in full: `NOTES.md` (203 lines), the seven Lean modules (638 lines), `check.py` (104) and
`reproduce.sh` (55), read, not run. Recorded texts set beside them: O = `offset-words/NOTES.md` §2, §3.4, §4, §5,
§5.1, §6; C4.44 = `low-sampler/NOTES.md` §3.1, §3.2, §3.3; C4.37 via low-sampler §3.1. Inputs read as Lean sources
(not compiled by me): `PathMass`, `Killed`, `RadixDraw`, `Choices`, `Remaining`, `Readout`, `Equation`
(C4.47), `Offsets`, `Weights` (C4.46), `Shared`, `Both`, `RootPair`, `OneLetter` (C4.49); reports read:
`pr228/CHECK-A.md` (d), `pr228/CHECK-B.md` (verdict, end), `pr232/CHECK-A.md` (verdict, table). **Lean not
compiled by me.** `A/FIRST.md` was written at 05:52 UTC before any file of `continued-draw/` was opened. The
compile report `compile-2026-12-29b/REPORT.md` did not exist when my verdicts were written (05:58 UTC); not compared.

## Verdict

**None**: no error, no gap in what is claimed, no counterexample, no hypothesis that nothing satisfies, and no
difference between a named Lean statement and the recorded sentence it is to replace, for the sentences listed in
(k). Limits the record must carry (the notes disclose (L1) and (L2) only implicitly, (L3) not at all; none is a
defect of the Lean files):
- **(L1)** O §5.1's "density bounded by 3^(2n) relative to two independent ordinary words" is NOT a Lean statement:
  only ρ ≤ 3 for every letter at every legal history of the block (`at_most_three`). The product bound against the
  uniform proposals is one line; its identification with two independent ordinary words of pull request 234 is
  nowhere (no file of 236 imports 234).
- **(L2)** `across` is per lower root. That the root average of its left side is `drawn` at depth i minus `drawn`
  at depth q for a GENERAL payoff (so that, with `gap`, it is the record's difference of the two sides of (2)) is a
  definitional unfolding (`rootPath` = `path (low …) (words …)`, n + 1 = m − k, the same p^(r+k−1) roots), true,
  but stated as a theorem nowhere; nor is the passage from a `Pay` (as `drawn`, `timed_gap` use) to a payoff on
  paths (true since `path x v` determines x and v).
- **(L3)** The hypotheses are met in the recorded ranges only for p beyond explicit thresholds, by written
  arithmetic (recomputed exactly, (a)): ⌊p/2⌋ + 2(n+1) + 1 ≤ p for all p ≥ 3205 at n = 800, p ≥ 4521 at
  n = 1129; 3(⌊p/2⌋ + 2l) ≤ 2p with l = n+1 for all p ≥ 9611 resp. 13559. The record's statements are for large p.

## (a) Statement audit (each re-derived from the source; B = pR, ⌊p/2⌋ = `p/2`, `available` c = p − [c = 0])

| Lean | hypotheses | conclusion in words | recorded text |
|---|---|---|---|
| `room d n h` (def) | — | first n letters fresh in order (nonzero, new) and used_c(n) + h ≤ m_c for every c | (budget; record has none: O §3.4 "at least p − 1 − ⌊p/2⌋ choices") |
| `rate d n z` (def) | — | p/(m_c − used_c(n)) if z nonzero and unused, else 0 (ℕ-subtraction, x/0 = 0) | O §3.4 "changes its uniform factor 1/p into 1/(m_c − k_c)", without the kill |
| `under d n` (def) | — | used_c(n) ≤ ⌊p/2⌋ for every c | O §2 retained cap; = `weight`'s k ≤ p/2, = `factor`'s "count before < ⌊p/2⌋" letter by letter, = `allowed` |
| `uniform_letter` | legal d n, k < m | rate(z)/p = 1/#spare_c on spare z, 0 otherwise, for the proposal z = digit k of shift w k a | "each letter uniform among the remaining letters in the indicated bin" |
| `rate_average` | coprime, room (h+1), k < m | 𝔼_a rate = 1 | normalisation of one letter |
| `room_next`, `first_room`, `pair_room` | room (h+1) / 2(l+1), positive rate | room h / 2l+1 / 2l after the letter / square / pair | — |
| `density x v k` (def) | — | rate of the square at 2r+2k times rate of the cube at 2r+2k+1 on the path WITH the new square | O §3.4 "square before cube"; the cube with the square removed |
| `ordered` | k < m | density of turn w k a b = rate(square on w) · rate(cube on turn w k a 0) | the same, cube history independent of the cube proposal |
| `pair_average` | coprime, room 2(l+1), k < m | 𝔼_a 𝔼_b density = 1 | — |
| `run x f l k w` (def) | — | C4.47's proposal tree (same `turn`, 𝔼 over p × p proposals per pair) with `density` in place of `charge` | O's draw "without killing" (Q of pr228-A (d)) |
| `normalized` | coprime, k + l ≤ m, room 2l at 2r+2k | run of 1 = 1 (legal start, cap NOT required) | "this latter probability law" |
| `retained` | coprime, k + l ≤ m, legal and under at 2r+2k, ⌊p/2⌋ + 2l + 1 ≤ p | run of 1 = 1 | O §3.4 "for l ≤ h we can also draw to the end without killing" |
| `run_le`, `separate`, `last_pair` | none / none / k+n < m | monotone in Re; run(n+l) = run_n ∘ run_l; last pair spelled out | — |
| `growth`, `third`, `at_most_three` | j ≤ n < j + 2l, under at j, legal at n, 3(⌊p/2⌋ + 2l) ≤ 2p | used(n) ≤ used(j) + (n − j); p ≤ 3·#spare; rate ≤ 3 | O §5.1 "lower bound p/3 on available choices"; see (L1) |
| `survives x v k`, `mask x k f` (defs) | — | under at letter 2r+2k; f·[under at 2r+2k] | J (survival through k pairs counted from the root) |
| `cap_step` | — | under(n+1) ⟺ under(n) ∧ used_(bin of d_n)(n) < ⌊p/2⌋ | — |
| `cap_rate`, `cap_pair`, `pair_gate` | — / — / k < m | [under n]·odds = [under n+1]·rate; [J_k]·charge = [J_(k+1)]·density | killed and free step laws agree until the first violation |
| `freeze_cap`, `past_mask` | k ≤ m; j ≤ k, k+l ≤ m | later proposals do not change J_j | — |
| `mask_draw`, `at_stop` | k + n ≤ m | P_n(J_n f) = J_0·K_n f | O §3.4 "use this latter law with the survival indicator in (2)" |
| `cut_at`, `partial_step` | k + n + l ≤ m (resp. l = 1) | P_(n+l)(J_n f) = J_0·K_n(P_l f), every x, w, f | pr228-A (d): E_Q[J·g] = D_n(E over the uncapped last pairs of g) |
| `drop_last` | k + n < m, J_0, Re f ≥ 0 | Re K_(n+1) f ≤ Re P_(n+1)(J_n f) | O §6 "drop just the last pair's survival requirement from the positive term" |
| `mass_zero`, `weighted`, `drop_paid` | ¬under / k+n ≤ m / k+n < m, Re f ≥ 0 | M = 0; M·K_n f = M·P_n(J_n f); M·Re K_(n+1) f ≤ M·Re K_n(P_1 f) | the same with the starting mass, starts of mass 0 included |
| `run_const`, `unchanged` | coprime, room 2 / 2(n+1), f invariant under turn at k+n | P_1 f = f; P_(n+1) f = P_n f | — |
| `room_of_mass`, `old_value` | mass ≠ 0, ⌊p/2⌋+h+1 ≤ p / coprime, k+n < m, ⌊p/2⌋+2(n+1)+1 ≤ p, g invariant at k+n | room h; M·K_n g = M·P_(n+1)(J_n g) | — |
| `increment` | as `old_value`, Re f ≥ 0 | Re(M K_(n+1) f − M K_n g) ≤ Re M P_(n+1)(J_n(f − g)) | — |
| `across` | coprime, r+k = r'+k', m = k+n+1, m' = k'+n, ⌊p/2⌋+2(n+1)+1 ≤ p, inverses at r+m and r'+m', any y, Re F ≥ 0, G a function of the first 2(r+k+n) letters | Re(paid(long, n+1, F) − paid(short, n, G)) ≤ Re(M·P_(n+1)[J_n(F − G)∘path]) on the long words, M the long mass at 2j | O §6 at a fixed lower root, before the Taylor step |
| `exponential` | as `across`, A, Z real on paths, A a function of the first 2q letters, s real | the same with F = e^(s(A+Z)), G = e^(sA), integrand J_n e^(sA)(e^(sZ) − 1) | O §6 "J e^(σtδ_(H,i−1)(S_−))(e^(σtZ) − 1)"; C4.44 §3.3 the same with deadlines |

Scan (brief rule 5) over the seven files: no hit for any listed token (grep exit 1). 45 public theorems, as the
notes say. No hypothesis in Lean that the notes omit; the notes' `room` "q_c(u) + a ≤ m_c" includes legality, as
Lean does. **Answers to (a)'s questions.** `run` is the record's draw without killing from the same lower root and
words as C4.47's `draw` (same `turn`, same proposal average, `same_bin`/`full_bin`/`distinct` give the bijection
onto the bin; the cube's history contains the new square; two equal bins handled by `used` on that history). Where
no letter is spare every proposal in the bin has rate 0 and the branch loses its mass (the boundary example); from
an ILLEGAL history `used` counts repeats or zero, m_c − used is then not #spare and P is not a probability law
(irrelevant for weighted statements, M = 0 there; `room` requires legality). `under` is exactly the cap of `odds`,
`mass`, `weight` and `allowed` (a count of ⌊p/2⌋ after the letter passes). J_n tests only the time 2r+2(k+n), but
counts are monotone (`previous`), so it equals passing at every earlier letter, the lower prefix included (J_0).

## (b) The free law

Re-derived: on a legal history #spare_c = m_c − used_c (`remaining`), so ρ/p = 1/#spare on spare letters; the p
proposals run once through the bin; the sum is 1 once #spare ≥ 1. Room decreases by one per positive-rate letter
whatever the cap (so normalisation holds also from a legal history above the cap). A square of rate 0 kills its
branch regardless of the cube (`pair_average` splits on it). The bin of zero: m_0 = p − 1; zero is never fresh.
**Sharpness, exact** (`A/ineq_check.py`, p ≤ 4000, h ≤ 60): ⌊p/2⌋ + 2h + 1 ≤ p holds iff the worst last letter
(bin 0 at count ⌊p/2⌋, all 2h − 1 earlier block letters in bin 0) keeps a spare: the condition is necessary as well
as sufficient. Boundary example recomputed by hand and by program: p = 3, R = 2, history (2, 1) (legal, under the
cap), both next digits in bin 0 = {0, 2, 4}: square forced to 4 (rate 3, average 1), cube has no fresh letter,
run of 1 = 0. It shows that legality + cap do not give normalisation when ⌊p/2⌋ + 2h + 1 > p (here 4 > 3), i.e. the
room hypothesis cannot be dropped; the mutant "⌊p/2⌋ + 2h ≤ p" is met there (3 ≤ 3) and fails.

## (c) The cut identity

Re-derived: cap_rate is [under n ∧ fresh ∧ used < ⌊p/2⌋]·p/(m_c − used) on both sides, since under(n+1) ⟺ under n
∧ used_(bin)(n) < ⌊p/2⌋; applied at the square (time j) and the cube (time j + 1, history with the square) it
gives [J_k]·charge = [J_(k+1)]·density, with J_k(v) = J_k(w) by `freeze_cap`. Induction gives `mask_draw`, then
`separate` and `past_mask` give `cut_at`. It is the pathwise identity both reports on 228 wrote by hand, in the
form pr228-A (d) asked for: for every payoff, every l, every start (J_0 = 0 at a start over the cap), with the
starting mass (`weighted`; M = 0 absorbs J_0), and with no division by a survival probability. Where P is not a
probability law (no room) it is still an identity of finite sums; only its reading as E_Q needs (b).

## (d) Dropping the last pair's survival

Re-derived: `at_stop` gives K_(n+1) f = P_(n+1)(J_(n+1) f); J_(n+1) ≤ J_n pathwise (`stop_back`); P is a positive
kernel (`density_nonneg`) so `run_le` applies to Re. It is O §6's step for an arbitrary terminal payoff with
Re ≥ 0 (no boundedness), survival through n (the penultimate pair) distinguished from survival at the end;
`drop_paid` covers starts of mass zero and writes the right side as K_n(P_1 f) (n killed pairs, one free pair).

## (e) The adjacent difference

Chain re-derived: `prefix_law` (C4.49, checked) turns S(G) into the long killed draw of n pairs times the long
mass (G sees only 2(r+k+n) = 2q letters); `room_of_mass` gives room 2(n+1) when M ≠ 0; `unchanged` (with
`freeze_cap`: J_n is invariant under the last pair) and `weighted` give M K_n G = M P_(n+1)(J_n G) (`old_value`);
subtract from `drop_paid` (`increment`). **Main question.** L = `paid` at (r, m, k, c) with n + 1 = m − k steps: by
unfolding, 𝔼 over y = a₀ + p·h, h < p^(r+k−1), of L(F∘path) is literally `drawn p R r m k c a₀ F` (the projected
side of (2) at depth i, killed, for a GENERAL payoff), and the same for S at depth q (for `history` payoffs that is
`deadlines`). This is (L2): true by definition, not a stated theorem; C4.49's point (i) (long side tied to ν_i only
for the payoff 1) is resolved by this unfolding, not by a new Lean statement. With s = σt, A = δ_(H,i−1)(S_−)
(a function of the first 2q letters: S_− and the constant centre λ_(i−1)^a), Z = δ_(H,i)(S_+) − A, the right side of
`exponential` is exactly O's J e^(σtδ_(H,i−1)(S_−))(e^(σtZ) − 1), both signs (s any real), J = J_n on the long
process, which agrees with the short process through n pairs (C4.49). For C4.44 the centred tests with deadlines
(clipped at q, resp. i) are again functions of the path, so the same. **Nothing in `across`/`exponential` depends
on issue 237's centre move**: the centres are constants inside A and Z. The centre move enters only afterwards
(O §6 "replace the prefactor by its value at j", λ_(i−1)^a against λ_j^a, and the drift (4)'s change of target).

## (f) The density bound

Re-derived `third`: used at n ≤ ⌊p/2⌋ + (2l − 1), so #spare ≥ p − ⌊p/2⌋ − 2l in bin 0 and 3·#spare ≥ p iff
3(⌊p/2⌋ + 2l) ≤ 2p (exact check, no violation for p ≤ 4000, l ≤ 60; "p ≥ 12h suffices" confirmed). Only the bound 3
per letter is in Lean (L1); the 3^(2n) density against the reference words needs: product of 2n rates ≤ 3^(2n)
(one line), the uniform proposals of n pairs = two independent uniform words in their ordinary classes (C4.47's
`peel`/`radix` mechanism, not stated for this use), and pull request 234's `words`/`ordinary` for the class.

## (g) What is delivered of step (1); what is left

Delivered (Lean, given a clean compile and 228/232 standing): the definition of the continued draw (`run`); its
normalisation under an explicit room budget, also over the cap, and the sufficient (and sharp) ⌊p/2⌋ + 2h + 1 ≤ p
from a retained prefix; the identity with the killed draw and the partial indicator for every cut (`cut_at`,
`weighted`); its last pair (`last_pair`, `partial_step`); dropping the last pair's survival for Re f ≥ 0
(`drop_last`, `drop_paid`); the comparison of the two depths at a fixed root (`across`, `exponential`). Left of
step (1): the root average as a theorem (L2), one line. Then, in order: step (2) the centre move (issue 237;
claimed); the Taylor step of O §6 (|tZ| = O(t/p), the prefactor at j); step (3) the drift (4), whose inputs are
(L1) with pull request 234 and the density λ_j^(−2n)(1 + O(D + 1/p)), (5), the double hit, §5.2; step (4) (6), the
summation with the projection errors (`gap`, pull request 230), §6.1–6.2, §7.

## (h) Issue 235's kill rules (as listed in the assignments)

Proposal order and bin sizes: square then cube, cube on the history with the square, m_0 = p − 1, equal bins: met.
Explicit spare-count condition throughout, also over the cap: `room`, decreasing one per letter: met. Comparison
with the killed law without dividing by a survival probability: `cut_at`: met. Arbitrary nonnegative terminal
payoff, J_n against J_(n+1): `drop_last`: met. Zero-step (l = 0 is `rfl`; `mask_draw` with n = 0), cap-crossing
(`cut_at` at every start and on every branch), small bin (p = 3 boundary): met.

## (i) My programs (M4, `~/claude/contrib-check-pr236-a/`, outputs copied to `A/`)

`A/defs_check.py` evaluates the Lean definitions as written (rate, odds/factor, weight, mass, legal, under, shift,
turn, charge, density, draw, run, mask) in exact rationals, on (p, R) = (5,2), (7,2), (5,3), (7,4), (9,2), (4,3),
(8,3), (5,2) with m = 3, (3,2), (11,2), (9,4), (6,5) (prime and composite p and R), r = 1, 200 starts (legal, illegal
with a repeat or zeros, under and over the cap), every k < m: `cut_at` 888 cases (every n, l with k+n+l ≤ m),
`weighted` 496, `drop_last` 257 (100 strict), `old_value` and `increment` 184 each (where the hp holds),
`normalized` 207: all equal / all hold. Mutants, each failing at least once: strict cap in the mask (279), cube rate
on the history without the square (11), J_(n+1) in place of J_n on the right of `increment` (10), G depending on
the last pair (30), payoff with negative real part in `drop_last` (33), `old_value` without the hp (3),
`retained` with ⌊p/2⌋ + 2h ≤ p (2, and the boundary example). `A/ineq_check.py`: the integer inequalities and
thresholds above (no violation). Not run by me: the CRT root words and `across` across two depths (rests on
`prefix_law`, checked under 232); B's survival-probability examples.

## (j) The contributed `check.py` (read)

Two constructions of the free law (falling-factorial weights 1/∏(m_s − k_s)_count on fresh full tuples, and
sequential uniform choice among spare letters with the offset recomputed from the low digits and the square
removed): their equality is a real test. Partly circular: `marked == proposals(h, stop)` filters the same law
by the same predicate (vacuous after `law == proposals(h, 0)`); the "killed" law is the free weight restricted to
safe paths, never built from the per-letter kill rule (`factor` with count < ⌊p/2⌋), so the cut test checks
normalisation of the continuation, not the identity of the two step rules. Words are arbitrary ordinary classes
(`seeds`), not CRT root words; no lower root; `across` is not exercised (only `increment` with one payoff).

## (k) Level and wording

The record may say, given a clean compile and given 228 and 232: "The draw continued without killing of C4.36
§3.4 is defined in Lean (`run`): normalised under an explicit room budget, in particular from every retained prefix
when ⌊p/2⌋ + 2h + 1 ≤ p (a sharp condition); it equals the killed draw with the partial survival indicator at
every cut, for every payoff and start, with the starting mass and no division (`cut_at`, `weighted`); dropping the
last pair's survival is an upper bound for Re f ≥ 0 (`drop_last`, `drop_paid`); and at each fixed lower root the
two projected sides of (2) at (i, n+1) and (i−1, n) satisfy Re(L(F) − S(G)) ≤ Re M·P_(n+1)[J_n(F − G)] for
Re F ≥ 0 and G a function of the 2(i−1) shared letters, in particular O §6's J e^(σtδ_(H,i−1)(S_−))(e^(σtZ) − 1)
(`across`, `exponential`), under ⌊p/2⌋ + 2(n+1) + 1 ≤ p (all p ≥ 3205 at n = 800, ≥ 4521 at n = 1129). Each
letter's rate is at most 3 over a block of l pairs when 3(⌊p/2⌋ + 2l) ≤ 2p." Written still: the root average (L2);
the 3^(2n) density against the reference words (L1); the thresholds on p in the recorded ranges (L3). Must not be
said: the drift (4), (5), the centre move, the Taylor step, the recurrence (6), the bound on the exceptional mass,
§7, the chain C4.36–C4.44, a pinned statement, conjecture 4 (decided by nothing here).

## Rule breaches of my own

None known. Times from `date -u` in the same call. M4: one process at a time, busy count read in a call of its
own before each start (2 and 2). Slip: I listed the M4 folder at 05:58 UTC, before the due time I had noted
(06:05), and the marker was already there (exit 0, run under a minute); I then read it once. Nothing of mine is
left running on the M4 (PID checked) or on ivory. Nothing declined by the harness.
