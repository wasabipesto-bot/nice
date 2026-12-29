# Pull request 236 (`continued-draw`), referee B

Lean not compiled by me. I read the seven modules (`FreeLetter`, `FreePair`, `FreeRun`, `Cap`, `Survive`,
`OldPayoff`, `Across`) in full as statements, and the definitions they use from 228/232 through the compile reports
`compile-2026-12-28d/`, `-29a/` (`draw`, `charge`, `odds`, `factor`, `mass`, `path`, `turn`, `paid`, `allowed`,
`prefix_law`) and the sources of `low`, `words`, `rep`, `offset`, `available`, `weight`, `offsetStep`. Record read:
O = `offset-words/NOTES.md` §2, §3.4, §5, §5.1, §6; the verdicts of both checks of 228 and of 232. `B/FIRST.md` was
written (05:52 UTC) before any Lean body, the notes' §1–§3 or `check.py` was opened. My programs `B/core.py`,
`B/tests.py` were written from O §2/§3.4 and the printed C4.47 definitions before I read `check.py`; outputs
`B/*.out`. Runs on the M4 in its folder, one process at a time, nice 19, busy count read in a call of its own before
each of the six runs (1, 1, 2, 1, 0, 0), every run in the foreground under 540 s, every enumeration bounded by an
assertion before it starts. I did not read `pr236/A/` or `CHECK-A.md`. Report finished 06:14 UTC (date -u).

## Verdict

**None**: no error, no gap in what is claimed, no counterexample, no hypothesis that nothing satisfies, and no
difference between a named Lean statement and the recorded sentence it is to replace, for the sentences listed in
(k). Every exact statement I evaluated holds in every case (904 cuts, 416 drop-last cases, 565 roots for `across`),
and every mutant of point (i) fails. Three limits the record must carry (none a defect; the notes disclose the
first and third, the second is a one-line definitional step):
- **(L1)** O §3.4's "each bin initially has at least p − 1 − ⌊p/2⌋ choices" becomes the explicit hypothesis
  ⌊p/2⌋ + 2h + 1 ≤ p (h pairs). It is the exact budget (a bin can receive all 2h letters) and is implied, with
  h = n + 1, by C4.49's own 20(n + 1) ≤ p; the notes' p = 3 example shows it cannot be dropped.
- **(L2)** `across` is at a fixed root y. That its long side, averaged over the roots, is C4.47's `drawn` at depth i
  for the payoff F∘path (and the short side `drawn` at depth q for G∘path) is true by unfolding (`paid` with
  n + 1 = m − k steps is literally the summand of `drawn`; the root ranges h < p^(r+k−1) coincide since
  r + k = r′ + k′), but no Lean statement says it for a general payoff (C4.49's `average` is for the payoff 1).
- **(L3)** The 3^(2n) density of O §5.1 is not a Lean statement: Lean has `third` (p ≤ 3·#spare) and
  `at_most_three` (ρ ≤ 3 per letter). The product over 2n letters and the identification of the uniform proposal
  tree with two independent ordinary words (pull request 234's classes) stay written.

## (a) Statement audit (from the sources; agrees with the compile report `compile-2026-12-29b/REPORT.md`)

Conventions: p, R ≥ 1 (`NeZero`), b = pR, letters indexed in positions of `path x w` (lower 2r letters, then the
digits of w₁, w₂ alternately, units first, square first); natural subtraction; x/0 = 0; m_c = available(c).

| Lean | ordinary mathematics | record |
|---|---|---|
| `room d n h` | first n letters nonzero, distinct; used_c + h ≤ m_c for all c | O §3.4 "at least … choices" made exact |
| `rate d n z` | p/(m_c − q_c(n)) if z ≠ 0 unused, else 0; no cap | O §3.4 "1/p into 1/(m_c − k_c)", killing removed |
| `under d n` | q_c(n) ≤ ⌊p/2⌋ for all c | O §2 cap; = `odds` kill (prior count ≥ ⌊p/2⌋), `weight` (q ≤ ⌊p/2⌋), `allowed` |
| `density x v k` | rate of letter 2r+2k times rate of letter 2r+2k+1 with the square in the history | square before cube, cube without the square |
| `run x f l k w` | 𝔼_{a,b<p} density(turn w k a b)·run(l−1) — the proposal tree of `draw`, `density` for `charge` | O's draw "without killing" |
| `survives x v k`, `mask` | under at letter 2r+2k; f·[survives] | J (survival through n pairs) |
| `uniform_letter` | legal history: rate/p = 1/#spare(bin w k) on spare proposals, 0 otherwise | "uniform among the remaining letters in the bin" |
| `rate_average`, `pair_average` | room h+1 (resp. 2(l+1)), gcd: average rate over the p proposals = 1; pair = 1 | probability law |
| `ordered` | density(turn w k a b) = rate(square on old path)·rate(cube on the path turned by a only) | cube after the square |
| `normalized` | gcd, k+l ≤ m, room 2l at 2r+2k: run(1) = 1 (no cap hypothesis) | "draw to the end without killing" |
| `retained` | gcd, k+l ≤ m, legal, under, ⌊p/2⌋+2l+1 ≤ p: run(1) = 1 | idem, (L1) |
| `run_le`, `separate`, `last_pair` | monotone on Re; run(n+l) = run_n(run_l); last pair spelled out | §5 "the last pair" |
| `third`, `at_most_three` | j ≤ n < j+2l, under at j, legal at n, 3(⌊p/2⌋+2l) ≤ 2p: p ≤ 3#spare_s; ρ ≤ 3 | §5.1 "p/3 on available choices", (L3) |
| `cap_step` | under(n+1) ⇔ under(n) ∧ q_{bin(d n)}(n) < ⌊p/2⌋ | — |
| `cap_rate`, `cap_pair` | [under n]·odds = [under n+1]·rate; [survives k]·charge = [survives k+1]·density | killed = free on survivors |
| `cut_at` | k+n+l ≤ m, any x, w, f: run_{n+l}(mask_{k+n} f) = [survives k]·draw_n(run_l f) | O (2) "this latter law with the survival indicator", partial J |
| `weighted` | M·draw_n f = M·run_n(mask_{k+n} f), M = mass at 2r+2k | (2) with the starting weight |
| `drop_last` | k+n < m, survives k, Re f ≥ 0: Re draw_{n+1} f ≤ Re run_{n+1}(mask_{k+n} f) | O §6 "drop just the last pair's survival" |
| `drop_paid` | same with M, no survival hypothesis | idem, mass-zero starts |
| `old_value` | gcd, k+n < m, ⌊p/2⌋+2(n+1)+1 ≤ p, g invariant under the last turn: M·draw_n g = M·run_{n+1}(mask_{k+n} g) | — |
| `across` | gcd, r+k = r′+k′, m = k+n+1, m′ = k′+n, ⌊p/2⌋+2(n+1)+1 ≤ p, inverses c, c′ at depths i, q, any y, Re F ≥ 0 everywhere, G a function of the first 2(r+k+n) letters: Re(paid_i(n+1,F) − paid_q(n,G)) ≤ Re(M·run_{n+1}[mask_{k+n}(F − G)∘path]) on the long root | O §6 at a fixed lower root, (L2) |
| `exponential` | across with F = e^{s(A+Z)}, G = e^{sA}: integrand mask·e^{sA}(e^{sZ} − 1) | J e^{σtδ_{H,i−1}(S_−)}(e^{σtZ} − 1) |

- `run` is the record's draw without killing, from the same lower root and words as C4.47's `draw` (in `across`:
  `low`/`words` at the long depth with inverse c). Its one-step law is the record's by `uniform_letter` + `ordered`
  + C4.47's `full_bin`/`distinct`; the whole-path law is the induction of these (written, as 228's (c′)). I
  checked it as a path measure: Lean-form `run` = my spare-count law on all 1734 legal starts (`law.out`).
- Off the room condition: from a legal history `run`(1) ≤ 1 (each average is 1 or 0) and is < 1 in 31 of 77
  legal starts without room; from an illegal history the natural-subtraction rate is not a law (`run`(1) > 1 in
  197 of 405 illegal starts, `extra.out`). Harmless: every statement that interprets `run` as a law carries
  `room`/`legal`, `cut_at` is an algebraic identity, and in `across` M = 0 on illegal starts.
- J: tested only at letter 2r+2(k+n); equal to "the cap held at every letter" because counts never decrease
  (`previous`); both forms gave the same `cut_at` value in all 904 cases, including mid-pair crossings.
- Ranges: ⌈p/2⌉ ≥ 10(n+1) ≥ 2(n+1)+1 and 3⌊p/2⌋ + 6(n+1) ≤ 3p/2 + 3p/10 < 2p, so C4.49's 20(n+1) ≤ p (in
  `fixed_step` with n = 800, `variable_step`, e.g. n = 1129 at A = 9) implies both hypotheses with h = n + 1;
  least p: 3205 and 9597 at n = 800, 4521 and 13545 at n = 1129, against 20(n+1) = 16020, 22600
  (`survival11.out`; also no violation for n < 200, p ∈ [20(n+1), 20(n+1)+400)). The growing range of C4.37 /
  C4.44 inherits 20(n+1) ≤ p from `variable_step`. Hypotheses in Lean the notes omit: none; the reverse: none.

## (b) The free law — sound

Re-derived: on a legal history #spare = m_c − q_c, so rate/p = 1/#spare (`uniform_letter`); the p proposals run
bijectively through the bin (asserted in my code at every start, `check_bin`), so the average is #spare·(1/#spare)
= 1 if #spare ≥ 1 (`rate_average`); room 2(l+1) leaves ≥ 2l+1 after a positive square, so the cube average is 1
(`first_room`, `pair_average`); a square of rate zero contributes 0 whatever follows. The budget 2l is exact:
before letter t, q_c ≤ q_c(0) + t, need q_c(0) + t + 1 ≤ m_c for t ≤ 2l − 1. Tested: mass 1 at all 790 room
starts (all p, R of the list, two equal bins and the bin of zero arising), and at all 132 legal starts ABOVE the
cap that have room (`extra.out`). Boundary example (p = 3, R = 2, history (2, 1), both next digits in bin 0):
mass 0, room fails, ⌊p/2⌋+2h+1 ≤ p fails, the mutant ⌊p/2⌋+2h ≤ p holds (`law.out`): the room hypothesis
cannot be weakened to the mutant. Remark: (2, 1) is not the lower path of a root at depth 1 (roots give (0,0),
(4,2), (4,4)); it is a history for `run`, which Lean states for every x, w.

## (c) The cut identity — sound

Re-derived: `cap_step` (the new count is the old one plus one in the letter's bin), hence [under n]·odds(d n) =
[under n+1]·rate(d n) (both zero if the letter is not fresh; otherwise odds = rate iff prior count < ⌊p/2⌋);
twice for the pair, with the cube on the square's history (`cap_pair`); turning at k leaves the first 2r+2k
letters (`freeze_cap`, `past_mask`); induction gives `mask_draw` and with `separate` `cut_at`. It is the pathwise
identity both reports on 228 wrote by hand, now for every payoff f, every l, every start (legal or not, above the
cap or not: J_0 = [survives k] on the right), with no division by a survival probability; with M (`weighted`).
Where `run` is not a law it is still an identity of the two finite sums. Tested exactly: 904 identities (p ∈ {3,
4, 5, 7, 9}, R ∈ {2, 3, 4, 6}, composite p = 4, 9 and composite R = 4, 6, R > p), 391 starts above the cap, 275
illegal starts, 146 with a cap crossing inside the cut (`cut.out`).

## (d) Dropping the last pair's survival — sound

Re-derived: by `at_stop` the killed draw is run(mask_{k+n+1} f); pathwise mask_{k+n+1} f ≤ mask_{k+n} f in real
part when Re f ≥ 0 (J_{n+1} ≤ J_n, `stop_back`), and `run_le`. It is the record's sentence for an arbitrary
terminal payoff with nonnegative real part; survival through the penultimate pair (mask at k+n) is distinct
from survival at the end (the killed draw through n+1). `drop_paid` with M covers mass-zero starts. Tested: 416
cases, all hold, 186 strict (`cut.out`).

## (e) The adjacent difference — sound, with (L2)

Chain re-derived: `prefix_law` (C4.49) turns paid_q(n, G) into the long paid stopped after n pairs (G sees only
2q letters); `room_of_mass` (M ≠ 0 ⇒ legal and under ⇒ room 2(n+1) under the hypothesis); `unchanged`/`run_const`
(an invariant payoff keeps its value through the last pair under room) give `old_value`: S(G) = M·run_{n+1}(J_n G);
`increment` subtracts it from `drop_last`·M. Tested at roots (CRT words from y, both depths with their own
inverses): 565 roots, both splits (m = m′+1, m = m′), n ∈ {0, 1}, p ∈ {5, 7, 9, 11, 13, 15}, R ∈ {2, 4, 6}:
`across` holds in all, strict in 80; `old_value` equal in all 565 (`across.out`).
- L is `paid` at depth i with n + 1 = m − k steps: literally C4.47's `drawn` summand for F∘path (L2).
- With s = σt, A = δ_{H,i−1}(S_−) (a function of the first 2q letters), Z = δ_{H,i}(S_+) − δ_{H,i−1}(S_−):
  F = e^{σtδ_{H,i}(S_+)}, G = e^{σtδ_{H,i−1}(S_−)}, and the right side is exactly M·E_run[J_n e^{σtδ_{H,i−1}(S_−)}
  (e^{σtZ} − 1)], for both signs (s any real). The rewrite in `exponential` is e^{s(A+Z)} − e^{sA} = e^{sA}(e^{sZ}−1).
- Nothing in the inequality depends on the centre move: both centres sit inside the payoffs. The move enters only
  in the next sentence of O §6 (replace δ_{H,i−1}(S_−) by its value at j and expand): issue 237 / pull request 238.

## (f) The density bound — only the per-letter bound

`at_most_three` is ρ ≤ 3 at every legal history from a capped start through 2l letters under 3(⌊p/2⌋+2l) ≤ 2p
(exact worst case checked for p < 400, l ≥ 1: no violation; l = 0 is vacuous). "Density ≤ 3^(2n) relative to two
independent ordinary words" is not stated: it needs (i) the product of the 2n rates along a path (a run_le-type
lemma run_n f ≤ 3^(2n)·(uniform proposal average of f) for f ≥ 0, not present), and (ii) that the uniform
proposal tree after n pairs is two independent uniform words of the ordinary classes — C4.47's `redraw`/`step`
for the tree, but no Lean link to pull request 234's `words`/`ordinary`. Both written (L3).

## (g) Delivered of step (1), item by item

Definition of the continued draw: yes (`run`, same tree as `draw`; one-step law `uniform_letter`, `ordered`).
Normalisation: yes (`normalized` under room, `retained` under ⌊p/2⌋+2h+1 ≤ p), also from legal starts above
the cap. Identity with the killed draw and partial indicator: yes (`cut_at`, `mask_draw`, `weighted`). Last pair:
yes (`last_pair`, `partial_step`). Dropping the last pair's survival: yes (`drop_last`, `drop_paid`, `increment`).
Comparison of two depths at a fixed root: yes (`across`, `exponential`); averaged over roots: definitional, not
stated (L2). Left for target B, in order: the one-line `drawn = 𝔼_h paid` for a general payoff (or `across`
averaged); step (2) the centre move (δ_{H,i−1}(S_−) → value at j, first-order expansion; 238); step (3) the drift
(4): §5.1's density (L3), the narrow-word input (234), the last-pair hits (issue 239), (5); step (4): (6)–(8),
§6.2, the bound on E_j, the summation of §7 with the projection errors ε back to ν (C4.47/C4.48 bound the gap only
for their test payoffs), then C4.37's transfer.

## (h) Issue 235's kill rules — met

Proposal order and bin sizes: the tree of `draw`, square then cube, m_c = p − [c = 0], both letters in one bin
(`ordered`; cube-sees-square mutant fails). Explicit spare condition throughout, also over the cap: room 2l, no
cap hypothesis in `normalized`. Comparison on retained prefixes without division: `cut_at`. Arbitrary nonnegative
payoff, penultimate vs end distinguished: `drop_last`. Zero-step (l = 0, n = 0 in my tests), cap-crossing (146),
small bins (p = 3, 4) tested.

## (i) My programs and the mutants

Objects built from the record: roots V_e = R^i(c·y^e mod p^i), digits units first, square first; proposals
shift(w,k,a) = w + b^k R^(m−k) a mod b^m; my continued law counts spare letters directly (not m_c − q_c); the
killed draw from C4.47's printed `odds`/`charge`/`draw`; exact `Fraction`s; payoffs deterministic pseudo-random
rationals of the whole path (F ≥ 0 where required; G of the first 2q letters). Real payoffs suffice: every kernel
is real, so Re commutes with all of them. Survival probabilities, R = 2, start r = 2 under the cap, two pairs:
p = 9: (1, 1, 1/5) occurs at a root and at arbitrary starts; p = 11: (1, 1, 2/7) at arbitrary starts; (1, 0, 0)
occurs at both p, and its continued mass is 1 (`survival9.out`, a run stopped by its 540 s limit after the p = 9
part, and `survival11.out`, rerun on 1500 roots and 300 starts).

| mutant | result |
|---|---|
| cap passed only below ⌊p/2⌋ (strict) in J | `cut_at` fails in 20 crossing cases; `old_value` fails at 26 roots |
| cube rate without the square removed | `cut_at` fails in 83 cases; `old_value` at 43 roots |
| J at n + 1 on the right of `across` | inequality violated at 35 roots |
| G depending on the last pair | `old_value` fails at 181 roots; `across` violated at 15 of 123 |
| payoff with negative real part in `drop_last` | violated in 183 cases |
| rate with the whole bin as denominator | mass ≠ 1 at 56 room starts; `old_value` fails at 178 roots |
| `retained` with ⌊p/2⌋ + 2h ≤ p | the p = 3 boundary example meets it and has mass 0 |

Every mutant of the list failed.

## (j) The contributed `check.py` (read, not run)

It enumerates full class representatives (seeds modulo R^t, p^t lifts each) weighted by falling factorials and
compares, as exact path measures, with a sequential construction that recomputes each offset from the low digits
and picks a spare letter (square before cube), at every survival cut; checks the marginal at the cut against the
killed law, total mass 1 under its spare assertion, and full − old ≤ change for one positive payoff (a weighted
sum of squares + 1), with strictness iff the last survival drops. Not vacuous (it asserts some case with
0 < survival₂ < survival₁, and the exhausted p = 3 case has mass 0). Limits: it models the record's law, not
Lean's `rate` (natural subtraction) or `run` on illegal starts; no roots and no two depths (`across` is tested
only through the same-depth increment, the depth change being C4.49's `prefix_law`); one payoff; no mutants; the
first case (p = 2, R = 1, h = 0) is trivial.

## (k) Level and wording

May be recorded, given the clean compile (`compile-2026-12-29b`) and that 228 and 232 stand: "the draw of C4.36
§3.4 continued without killing is defined in Lean on the proposal tree of C4.47's killed draw (each letter
uniform among the spare letters of its bin, the cube after the square) and is a probability law from a legal
prefix with room 2h (in particular from a retained prefix when ⌊p/2⌋ + 2h + 1 ≤ p); for every payoff, cut and
start, the continued draw with the survival indicator after n pairs equals the killed draw through n pairs followed
by the continued draw (no division by a survival probability); for payoffs of nonnegative real part, dropping the
last pair's survival only increases the killed expectation; and at every fixed lower root, with
⌊p/2⌋ + 2(n+1) + 1 ≤ p, the long projected expectation of F minus the short one of G (G a function of the shared
letters) is at most the starting mass times the continued expectation of J_n(F − G); for exponential tests the
integrand is J_n e^{σtδ_{H,i−1}(S_−)}(e^{σtZ} − 1), both signs. Per-letter rate ≤ 3 under 3(⌊p/2⌋ + 2h) ≤ 2p.
Both conditions follow from 20(n+1) ≤ p, so they hold on the recorded ranges." Still written: the root average
(L2), the 3^(2n) density (L3), the projection errors back to ν. Must not be said: that the drift (4), (5), the
centre move, the recurrence (6), the bound on the exceptional mass, the chain C4.36–C4.44, or conjecture 4 is in
Lean or settled by this; that §5.1's density bound is in Lean.

## Compile report

`compile-2026-12-29b/REPORT.md` appeared while my tests ran; I read it after my verdicts were formed. Its printed
statements of `room`, `rate`, `under`, `density`, `run`, `survives`, `mask`, `normalized`, `retained`,
`at_most_three`, `last_pair`, `cut_at`, `partial_step`, `weighted`, `drop_last`, `drop_paid`, `old_value`,
`across`, `exponential` agree with my reading above, hypothesis by hypothesis; no difference.

## Rule slips of my own

One run (`survival`, first attempt) reached its 540 s `timeout` (rc 124) in the foreground: no harm, its partial
output kept, the rest rerun with smaller bounds. Nothing of mine is left running on the M4 (checked: no
`tests.py` process). Nothing written on ivory outside `contrib-checks/pr236/B/` and this report; no `/tmp`.
Nothing declined.
