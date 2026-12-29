# Assignments, 2026-12-29, seventh batch (pull requests 246 and 248; merged 11:45 UTC, public repository at `9f2f0633`; written 11:50 UTC on 2026-12-29)

Brief: `contrib-checks/BRIEF-CHECK.md`. **These parts of `contrib-checks/ASSIGNMENTS-2026-12-29b.md` are in force
word for word: its opening paragraph (lines 3 to 18: machines and rules, through the section of
`ASSIGNMENTS-2026-12-26.md` it names), its paragraphs on formalisations, on the two referees' methods, on `FIRST.md`
and on the compile report (lines 23 to 47), its section "What is recorded" (lines 49 to 78) and its section
"Verdicts".** Read them first. Three other referees share the M4 today. The compile report of this batch is
`contrib-checks/compile-2026-12-29g/REPORT.md`; if it exists when your verdicts are written, compare it with your
reading and say so; do not wait for it.

| Pull request | Topic folder | Files (lines) | Reports | M4 folders |
|---|---|---|---|---|
| 246 | `avoidance-law` | `NOTES.md` (212), six Lean modules (595 lines: `PathEvent` 98, `EventLaw` 96, `ScaleCount` 86, `CountLaw` 121, `RelativeHit` 92, `Avoidance` 102), `check.py` (182), `reproduce.sh` (62) | `contrib-checks/pr246/CHECK-A.md`, `CHECK-B.md`; files `A/`, `B/` | `~/claude/contrib-check-pr246-a/`, `-b/` |
| 248 | `deep-window` | `NOTES.md` (191), seven Lean modules (660 lines: `DeepReadout` 112, `DeepSweep` 104, `DeepZones` 95, `DeepFit` 97, `DeepCount` 75, `DeepStages` 102, `DeepTrial` 75), `check.py` (158), `reproduce.sh` (46) | `contrib-checks/pr248/CHECK-A.md`, `CHECK-B.md`; files `A/`, `B/` | `~/claude/contrib-check-pr248-a/`, `-b/` |

At most 250 lines a report. Do not read the other referee's files before your own verdicts are written, and do not
read the other pull request's check folder at all. **Treat every claim as wrong until you have checked it.**

## What is recorded, in addition

The section "What is recorded, in addition" of `contrib-checks/ASSIGNMENTS-2026-12-29d.md` (its lines 18 to 35) is
in force (C4.50, C4.51, C4.52 and what C4.36 §5.1 and C4.44 §3.2 say about the reference law at the last pair).
Recorded since, each proved in Lean, contributed, compiled here unmodified, statements audited twice (entries in
`EXPERIMENTS.md`; read the entries, they carry the limits):

- **C4.53** (pull request 240, `contrib/lumen/final-hits/`, namespace `Lumen.Hits`; checks `contrib-checks/pr240/`):
  the coarse single and double hit of the last pair under the continued draw (≤ 2·9^(n+1)/b and ≤ 4·9^(n+1)/b²,
  one-sided), with `unroll`, `uniform_blocks`, `last_digit`.
- **C4.54** (pull request 242, `contrib/lumen/fine-density/`, namespace `Lumen.Fine`; checks `contrib-checks/pr242/`):
  the two-sided density under `Balanced`: |u^t·P(f) − M| ≤ 4((3/2)^t − 1)(D + t/p)·M for a nonnegative payoff f,
  M the proposal average of f on legal endpoints (`transfer`, `certain`); `Balanced` is a hypothesis.
- **C4.56** (pull request 244, `contrib/lumen/legal-completions/`, namespace `Lumen.Completions`; checks
  `contrib-checks/pr244/`): the reference count on FULL words, a·L ≤ H + (n² + 5n|F| + 2n + 1)|X||Y|, H ≤ a·U under
  `Bins` and `Windows` (`full_hit`, `other_slot`). Both referees of 244 said what it does NOT give: the
  identification of the legal path event of the continued draw with its `event`, and of C4.54's proposal average on
  legal endpoints with the full word pairs; and that the loss has content at n = 800, λ = 3/4 only for p above
  about 4·10^206.
- **C4.55** (ours; `W3/C4-FW.md`, 292 lines, "Theorem D"; three referee reports `W3/C4-FW-REFEREE-A.md`, `-B.md`,
  `-C.md`; files `W3/c4fw/`): the full window of the pinned join on paper: Lemma W, D1 to D6 and the dated notes of
  the repair round. On paper, conditional, asymptotic, read here only. Conjecture 4 is OPEN.

The open-items file (`OPEN.md`) asks under target B step (1) for the assembly of (5) of C4.36 §5.1 (claim 245) and
under target A item A1 for the finite identities of Theorem D in Lean (claim 247). The contributor has since claimed
the tuple loss of §5.2 (issue 249): not part of this batch. Conjecture 4 is decided by nothing in this batch, and
both contributions say so.

## Pull request 246, `avoidance-law` (claim 245; target B step (1): the assembly of (5) of C4.36 §5.1)

The notes claim, proved in Lean (31 theorems, namespace `Lumen.Avoid`): for positive coprime p, R, b = pR, r fixed
lower pairs, two words of length m with k pairs frozen, n + 1 further pairs drawn by C4.51's continued law
(k + n + 1 ≤ m), S the unused nonzero letters at the start, z ∈ S ∩ F, |F| ≤ n, and P the probability that the first
n new pairs avoid F and the chosen slot of the last pair (`second = false` the square, `true` the cube, drawn square
first) hits z: with T = 2(n + 1), N = T − 1, **|b·u·P − 1| ≤ K_n·(D + 1/p)**,
K_n = [8((3/2)^T − 1)·T + 4 + 6n² + 2n + 1]·(4/3)^N (`estimate_five`), under C4.54's `Balanced` at letter 2r + 2k
with budget T (legal history, 3/4 ≤ u ≤ 1, D ≤ 1/10, 20T ≤ 3p, every residue bin within D of u), `WordTests` (every
ordinary or narrow class of length n has its fraction of words with distinct digits in S within D of u^n) and
C4.50's `Windows p R n l t`; and two sharper forms for any |F| (`with_rounding`: (2E + δ)/u^N; `precise`:
E + (1 + E)·δ/u^N, with E = 4((3/2)^T − 1)(D + T/p), δ = R/p^n + 3D + (n² + 5n|F| + 2n + 1)/p). On the way:
`identify` (path legality with the hit and the avoidance = C4.56's `event` with the selected word first) and
`proposal` (the restricted proposal mass is exactly H/p^(2(n+1))). Left open by its own account: `Balanced` and
`WordTests` from an indexed test family, §5.2, the drift and the Taylor step. Points for both referees (A by
derivation from the sources, B by exact evaluation with programs of its own):

- **(a) Statement audit.** Set each named statement (`alphabet`, `mem_alphabet`, `same_alphabet`, `read_digit`,
  `fresh_pair`, `read_pair`, `fresh_block`, `legal_block`, `pick`, `payoff`, `orient`, `miss`, `reverse_meets`,
  `identify`, `restricted`, `refMass`, `average_count`, `proposal`, `bin_card`, `bin_limits`, `prod_error`,
  `interval`, `scaled`, `divided`, `cost`, `WordTests`, `prefix_bound`, `width`, `rounded`, `scale_identity`,
  `reference`, `probability`, `densityError`, `refError`, `density_nonnegative`, `combine`, `with_rounding`,
  `precise`, `extra_width`, `constant`, `density_le`, `ref_le`, `estimate_five`) beside the recorded sentence it is
  to replace: (5) of C4.36 §5.1 (`contrib/lumen/offset-words/NOTES.md`, from "Fix one of the two final letters" to
  (5)) and C4.44 §3.2. **Is `probability` the probability of (5)**: which draw (C4.51's `run`, from which frozen
  history, square first), which event (`pick`: read from the actual endpoint digits or from something else), which
  letters must avoid F and at which positions, which slot; is u the record's λ_j at the start of the step (which
  count over which denominator; zero deleted how); is the factor b·u the record's (b·λ_j)^(−1) inverted and nothing
  else?
- **(b) The identification** (the step both referees of 244 named as missing). `alphabet` (the image of the fresh
  letters), `fresh_block`, `legal_block`: is legality of the endpoint, as C4.47 and C4.51 define it, equivalent to
  "both new words internally distinct in the starting alphabet and sharing no digit"; where does the frozen prefix
  enter; are the two reference classes (residues modulo R^(n+1)) the ones the lower roots prescribe; is position n
  the last pair; `identify`: `pick` with legality gives C4.56's `event` with the selected word FIRST, for
  `second = true` after `orient` and `reverse_meets`: is anything lost in the exchange (the square is drawn first:
  does the cube slot see the square's last letter excluded, as the draw does)? `same_alphabet` on the support of
  the proposal: on which set is it used?
- **(c) The proposal mass.** `restricted`, `average_count`, `proposal`: the proposal average of the indicator on
  legal endpoints equals H/p^(2(n+1)) exactly, H the count of C4.56 (for which classes A, B, which S, F, z); the use
  of C4.53's `unroll`, `uniform_blocks`, `last_digit` and of C4.49's `roll`; no conditioning on survival; the case
  of zero mass. Is this the M of C4.54's `transfer` for this payoff, at t = T, at the same starting history?
- **(d) The reference side.** `bin_card`, `bin_limits` (L and U as the least and largest spare count over the bins;
  L/p, U/p within D of u; U ≤ p; the deletion of zero: which bin loses a letter and is that inside D);
  `prod_error`, `interval`, `prefix_bound` (|q − u^N| ≤ 3D + c/p: one D for each of the two word tests and one for
  the bin: check the count of the three factors and the exponent N = 2n + 1); `scaled`, `divided`,
  `scale_identity` (b·M = V·q, V = R·|X|/p^n), `rounded` (|V − 1| ≤ R/p^n, V ≤ 2: from C4.50's `counts`),
  `reference` (b·M ≤ 2, |b·M − u^N| ≤ δ). **`WordTests`**: an ABSOLUTE deviation D of a fraction from u^n, for
  every ordinary class modulo R^n and every narrow class modulo R^(n+1): is that what the record's test family of
  C4.36 §4 supplies (the same D as in `Balanced`? relative or absolute there? for all classes or for the classes of
  the lower roots only)? Is it used for more classes than the proof needs?
- **(e) The combination and the sizes.** `combine` (u^N·|b·u·P − 1| ≤ b·M·E + δ): derive it from `transfer` and
  `reference` by hand; `with_rounding`, `precise`; `extra_width` (R·p ≤ p^n from `Windows` alone when n ≥ 1; the
  case t = 0; the notes' sentence "the top condition gives R^(n+1) ≤ b^(n−1)"); `density_le`, `ref_le`,
  `constant` = K_n: recompute K_n from E and δ exactly, with |F| ≤ n giving c ≤ 6n² + 2n + 1 and T/p ≤ T·(D + 1/p).
  **Recompute the notes' size table in exact arithmetic** (the least a with bound < 1/10 at D + 1/p = 10^(−a):
  488 uniform and 287 from `precise` at n = 800; 686 and 403 at n = 1129) and set it beside the sizes already
  recorded (C4.54's coefficient about 10^282 at n = 800; C4.56's content from p ≈ 4·10^206; the third reading of
  C4.44, `contrib-checks/pr220/CHECK-C.md`: every n-dependent constant exp(O(n))). Is exp(O(n))·(D + 1/p) what the
  record's O(D + 1/p) at fixed n means, and does the estimate say anything at the sizes where D is in fact small?
- **(f) Hypotheses against the record.** One by one, where the record supplies each hypothesis of `estimate_five`
  at the place where (5) is used (C4.36 §5.1 and §5.2; C4.44 §3.2): legal frozen history, 3/4 ≤ u ≤ 1, D ≤ 1/10,
  20T ≤ 3p, `Balanced`, `WordTests`, `Windows`, coprimality, z ∈ S ∩ F ("Here the set can include z": is z ∈ F what
  §5.2 uses, and what happens for z ∉ F), |F| ≤ n, k + n + 1 ≤ m; equal final offsets (no extra assumption: where
  in the proof does the equal-offset case go; the referees of 244 found that in the draw the marginal step moves
  into the density of the last pair: is that where it is here); composite R; R = 1; n = 0 (excluded how).
- **(g) What is delivered and what is left** of target B step (1), in the order a formalisation would have to
  proceed: is (5) delivered AS RECORDED for each slot, and under which hypotheses that the record derives rather
  than assumes; the double hit ((4) and C4.53's coarse form) against it; then `Balanced` and `WordTests` from an
  indexed family, §5.2 (claimed, issue 249), the Taylor step, the bound on T. What this rests on (C4.47, C4.49 to
  C4.51, C4.53, C4.54, C4.56 standing).
- **(h) The claim's rules** (issue 245, as the contributor wrote them): an explicit bound for
  |b·u·Pr(hit z in the specified slot and avoid F in the first n pairs) − 1| for each slot, with z available and
  in F, |F| ≤ n, 3/4 ≤ u ≤ 1 and D ≤ 1/10; actual square-first continued draws at arbitrary frozen histories;
  equal final offsets and composite R allowed; all room, width, test and rounding hypotheses exposed; the error at
  most exponential in n times D + 1/p, with R/p^n explicit until absorbed; the event identification and the
  normalised estimates tested by rational enumeration; a failed bridge isolated and only verified substeps
  reported; tuple loss, moving targets and the Taylor argument separate. Met or not, one by one.
- **(i) Your own programs** (exact fractions, small cases; written from the Lean definitions for A and from the
  recorded text for B): the continued draw by direct enumeration of every sequence of shifts from a frozen
  history; P for each slot; legality; H and M; the identity of `proposal` exactly; `combine`, `with_rounding`,
  `precise`; `estimate_five` wherever its hypotheses hold (say whether any enumerable case satisfies them with a
  bound below one, and if none does, how the estimate was tested at all). Cases: R = 1; composite R; equal and
  unequal final offsets; the other last letter in F; a frozen prefix (k > 0) and lower pairs (r > 0); |F| = n and
  |F| > n; S with a bin that lost the letter zero. Outside the hypotheses, to see which are needed: z ∉ F; z ∉ S;
  gcd(p, R) > 1; `Windows` false; u < 3/4. Mutants that must fail: the cube slot with the classes NOT exchanged;
  the last pair required to avoid F; u^T in place of u^N; b in place of b·u; δ without R/p^n in `with_rounding`;
  δ with 2D in place of 3D; c without the term 2n + 1; E with t = T − 2 (the last pair left out of the density);
  K_n without the factor (4/3)^N. If a mutant cannot fail on any case you can reach, say why and how much room
  the bound has.
- **(j) The contributed `check.py`** (read, not run): what it really tests; whether its "grouped" enumeration is
  independent of the direct one and of the Lean route; what is vacuous in it; and whether its numbers (the two hit
  counts 0 and 0 at (p, R, n) = (5, 12, 1); 4 and 7 at (5, 4, 1); 40 and 19 at (7, 4, 1); 48 and 48 at (9, 2, 1);
  7980 and 7980 at (27, 1, 1); relative errors about 0.10135 and 0.10133 at (61, 2, 3); about 6·10^(−7) at
  (10000001, 2, 3) with z = 7, F = {7, 8, 11}, windows (1, 2), uniform bound below 0.00554) are reproduced by your
  own count where your program covers the same cases (take the histories and sets from `check.py` as data).
- **(k) The record.** The sentence the record may state (given a clean compile and given that the cited entries
  stand), with `Balanced`, `WordTests` and `Windows` named as hypotheses and the size of K_n stated; whether it may
  say that (5) of C4.36 §5.1 is in Lean, and with which qualification; and what it must not state: that
  `Balanced` or `WordTests` hold in the application, §5.2, (4), the bound on T, (6), the chain, conjecture 4.

## Pull request 248, `deep-window` (claim 247; target A item A1: the finite identities of Theorem D of OUR report)

The notes claim, proved in Lean (31 theorems, namespace `Lumen.Deep`; the join definitions `joinWindow`,
`lowDigits`, `dig`, `rootLen` taken from the module `Pinned`, which `contrib/lumen/full-heads/extract.sh` prints
from the repository's copy of the outside statement files): with b = pQ = 10s, B = b^s, gcd(p, 3Q) = 1, δ with
3δ ≤ s and Q^δ·p^(3δ) ≥ b·p^(2s), k = s − δ, m = s − 3δ, M = p^(2s)·Q^(2δ): Lemma W and D1, D2 (`factor`,
`quotient`, `locality`, `translated`, `window`, `low_power`: ⌊n³/b^(2s)⌋ = ⌊Q^m·ζ³/p^(2s)⌋ for ζ = η + p^s·Q^δ·x,
n = xB + Q^k·η; its low j digits depend only on ζ modulo p^(2s+j) and Q^max(0, j−m)); the exact one-bin sweep
(`Sweep`, `sweep`: at position i the p children ζ + p^(2s+i)·C·c give the p letters of ONE bin, each once, lower
digits fixed), in zone L with C = 1 (`bottom`, `suffix_sweep`; D3) and in zone T with C = Q^δ through the shift's
p-coordinate, its Q^(2δ) coordinate fixed (`shift_sweep`, `shifts`; D4); the parameter and size statements
(`parameters`, `affine`, `fit`, `complete`; D5); and the counts (`Bins`, `children`, `grow`, `suffix_count`,
`fiber`, `shift_count`, `fiber_size`, `initial`, `passes`, `deep_trial`): given at least L allowed letters in every
bin modulo Q, a unit seed, and the part h₀ of the shift visible modulo p^(s+m), at least L^m suffix values e,
each with one u < b − 1, such that for every shift h ≡ h₀, at least L^(3δ) of the exactly p^(3δ) shifts of the
class of h modulo p^(s+m) and Q^(2δ) pass the whole window for every prefix x in the class, with both low words
kept. Left out by its own account: the seed concentration, the prefix trial, D6, the schedule, conjecture 4.
**The text audited against is OUR report `W3/C4-FW.md` with its dated notes of the repair round, and the three
referee reports `W3/C4-FW-REFEREE-A.md`, `-B.md`, `-C.md`.** Points for both referees:

- **(a) Statement audit.** Set each named statement (`splitMod`, `digit_eq`, `low_eq`, `zeta`, `readout`, `factor`,
  `quotient`, `locality`, `translated`, `window`, `low_power`, `Sweep`, `whole`, `cube_cancel`, `lower_bin`,
  `recover`, `sweep`, `W`, `zeta_unit`, `bottom`, `suffix_sweep`, `shift_sweep`, `shifts`, `parameters`, `affine`,
  `fit`, `complete`, `Bins`, `children`, `grow`, `unit_of_congr`, `suffix_count`, `fiber`, `shift_count`,
  `fiber_size`, `initial`, `passes`, `deep_trial`) beside the sentence of the report it is to carry: Lemma W, D1,
  D2, D3, D4, D5, and the notes of the repair round (fact (b) with "W mod Q^(i+1) unchanged"; D4's corrected
  wording; δ the least integer with Q^δ·p^(3δ) ≥ b·p^(2s)). For each: the same statement, a weaker one, a stronger
  one, or a different one; every hypothesis of the Lean statement that the report does not state (b = 10s where;
  gcd(p, 3Q) = 1 where the report has p > 5 prime, p ∤ Q; the seed a unit modulo p; a ≡ Q^δ·y modulo p^s) and
  every hypothesis of the report that the Lean statement does not need (p prime; p^6 ≤ Q ≤ p^A; 10 | b beyond
  b = 10s).
- **(b) The pinned definitions.** `joinWindow b x Y` and `lowDigits` as `Pinned` gives them, against the pinned
  join as the report and C4.44 use it and against our Python reading `W3/c4a/pinned.py`: which digits of which
  power form the window (positions 2s to 3s − 1 of the cube of n = xB + Y when the root length is 2s: is the root
  length exactly 2s for b = 10s, by which statement); `passes`: what it requires (every letter of the window in A;
  the low s digits of (xB + Y)^d equal to those of (Q^s·y)^d for every d ≥ 2, zeros and order included): is that
  the report's event (the window inside T ∖ E, the low words of square and cube as C4.44 fixes them), more, or
  less; "no inference is made about the common high digits": what does the report need of them?
- **(c) Lemma W, D1, D2.** `factor` (n = Q^k·ζ), `quotient` and the displayed identity, with integer division and
  the actual carries; `locality` at each j (the modulus p^(2s+j) and the power of Q: derive both); `translated`
  (any x ≡ h modulo M at j = s); `window`; `low_power` (d·k ≥ s on the Q side, from 2k ≥ s; the p side from the
  initial congruence): is this D2 as the report states it after referee corrections, for d = 2 and 3, and what is
  the statement for d > 3 worth.
- **(d) The sweeps.** The structure `Sweep` field by field; `cube_cancel`, `lower_bin`, `recover`, `sweep`: the
  injection on `Fin p` and its surjectivity; the unit conditions gcd(p, 3·C·ζ·Q) = 1 (where 3 is used; p = 3
  excluded how); D3 = `bottom`, `suffix_sweep` with i < m, C = 1, the shift needed only modulo p^(s+i+1); D4 =
  `shift_sweep`, `shifts` with C = Q^δ, the representatives by the Chinese remainder theorem, the Q^(2δ)
  coordinate fixed, higher completions arbitrary, the sweep called again at each new state because higher bins can
  change (referee B, correction 1). The notes say two stronger invariants FAIL (the window fixed modulo Q^s in
  zone L; constancy of higher bins): confirm each failure by an example of your own, and check that the report as
  repaired claims neither.
- **(e) D5.** `parameters`: for an integer D ≥ 6 with p^D ≤ Q and s ≥ 16 the least split exists with
  δ ≤ ⌊(2s + 2D + 3)/(D + 3)⌋, 3δ < s, 2k ≥ s: derive it; is the report's D5 this statement or a different one
  (its hypotheses p^6 ≤ Q ≤ p^A, its bound on δ); `affine` (Q^k·p^(2s+m) a unit modulo b − 1); `fit`
  (η < p^(2s+m)·(u + 1) ≤ p^(2s+m)·b ≤ p^s·Q^δ: the last step is the split inequality; Y < B); `complete`; the
  target residue r modulo b − 1: what the report uses it for.
- **(f) The counts and the order of the quantifiers.** `Bins` (for every c < Q at least L members of A below b
  congruent to c modulo Q); `children`, `grow` (disjointness by the digit at the branching position);
  `suffix_count` (at least L^m DISTINCT e < p^(2s+m) with e ≡ a modulo p^(2s)); `fiber`, `fiber_size` (exactly
  p^(3δ) integers H < M with H ≡ h modulo p^(s+m) and modulo Q^(2δ)); `shift_count` (at least L^(3δ) of them pass,
  for all x ≡ H modulo M); `deep_trial`: write out its quantifiers in order and say what each party knows when it
  chooses (the suffix values e and the single u are fixed knowing only h₀ = h mod p^(s+m); the good shifts may
  depend on the suffix and on the Q coordinate). **Is that the order D3, D4 and D6 of the report need**, and does
  the count "at least L^(3δ) of exactly p^(3δ)" agree with referee A's exact count c^(3δ) and with the report's
  cost .03^(3δ) at L = ⌈.03p⌉? The notes' remark that multiplying by (L/p)^m for zone L "would charge for drawing
  unfiltered children": right or wrong against the report's D3 and D6, and what the Lean counts do NOT say about
  the random public draw.
- **(g) Against the report as a whole.** What of Theorem D is now in Lean and what is not: the bin bound as a
  hypothesis (the per-bin concentration of C4.44 §5 on the seeds of §6: referee C's Input S), the prefix trial
  (Input P), D6, the schedule, C4.44 §9's reduction. Does the formalisation show any step of the report to need a
  hypothesis the report does not state, or to be wrong as written? If so: the exact sentence, and whether a dated
  note at C4.55 is needed. Does it rest on anything not in the repository?
- **(h) The claim's rules** (issue 247, as the contributor wrote them): integer division with the actual
  carries; the lower digits fixed and the current digit sweeping exactly its p letters for arbitrary permitted
  higher completions, with the Q coordinate of h held fixed in D4; no assumed constancy of higher bins and no full
  Q^s invariant in D3; exact small cases against direct cubing, including a nonzero translate, the zone boundary,
  and a size control dropping the b factor in D5; stop or narrow at the first counterexample or missing Lean
  implication; no asymptotics, seed concentration, D6 or conjecture status. Met or not, one by one.
- **(i) Your own programs** (exact integers; written from the Lean definitions for A and from the report for B;
  the join read from `Pinned`'s definitions or from the report, not from the contributed script): Lemma W against
  direct cubing; `locality`; both sweeps position by position, at the zone boundary i = m − 1 and i = m, with
  nonzero translates and varying higher completions; `fit` and Y < B; `fiber_size`; `deep_trial` by FULL
  enumeration where it can be reached. **Complete small cases with b = 10s exist at p = 2** (for example
  (p, Q, s) = (2, 45, 9), (2, 65, 13), (2, 85, 17): find the least δ yourself and check 3δ ≤ s; fibres of 2^(3δ)
  shifts can be enumerated); with p = 5 (Q = 2s, 5 ∤ s) from about s = 66, and the contributor's (7, 1000, 700),
  single paths and single positions can be checked. Also: p composite; p = 1; L = 0; L = p; m = 0 (no zone L);
  an alphabet A with unequal bins; a seed that is not a unit; gcd(p, 3) > 1; a split δ that violates the
  inequality (Y ≥ B: the notes' example at δ = 214). Mutants that must fail: the window read at 2s − 1 or 2s + 1;
  Q^(m+1) or Q^(m−1) in the readout; the sweep with C = 1 in zone T; the shift's Q coordinate NOT held fixed;
  `locality` with p^(2s+j−1); L^(3δ+1) in the shift count; L^(m+1) in the suffix count; the fibre taken modulo
  p^(s+m−1); the low-word statement for d = 1. If a mutant cannot fail on any case you can reach, say why.
- **(j) The contributed `check.py`** (read, not run; it loads our `W3/c4a/pinned.py`): what it really tests, what
  is vacuous or circular in it, and whether its numbers (275 least splits; at (p, Q, s, δ) = (5, 2^21, 7, 2) with
  the first two letters of each bin allowed: 78,125 pairs, exactly two passing suffix extensions, each with
  exactly 64 passing shifts; at (7, 1000, 700): least split 215, 214 without the b factor, a path through
  55 + 645 = 700 positions) are reproduced by your own programs where they cover the same cases.
- **(k) The record.** The sentence the record may state (given a clean compile), with `Bins` named as a
  hypothesis and the quantifier order stated; how item A1 of target A should read after it; and what it must not
  state: the seed concentration, the prefix trial, D6, any probability over the public draw, the schedule, the
  reduction, anything on conjecture 4 beyond "open" (conjecture 4 is OPEN; C4.55 is on paper, conditional,
  asymptotic, read here only, and no stronger word is used for it).

## The compile (report `contrib-checks/compile-2026-12-29g/REPORT.md`)

The thirteen contributed Lean modules, unmodified, against our Mathlib, on eventeo in `~/research/compile1228d/`,
by the agent that made it, on top of the eighty-five contributed modules built there (count them and say so if the
number differs). No new module name is among the built ones: check that before copying, and if one is, stop and
report (never rename a contributed file). READ both `reproduce.sh` (do not run them or any contributed script;
they offer `lake exe cache get` under a variable: never that). The scan of the brief's rule 5 over the thirteen
files first. **Pull request 246** imports `FinalHits` (240), `FineLaw` (242), `PairBounds` (244): the same
sources, hashes compared. Order, one file at a time under `flock ~/research/pr-lean.lock`, warnings as errors,
each in the foreground with a timeout under ten minutes, each in a call of its own: `PathEvent`, `EventLaw`,
`ScaleCount`, `CountLaw`, `RelativeHit`, `Avoidance`; then `Check246.lean` of ours. **Pull request 248** imports
`Pinned`, which is not a contributed file: make it as the earlier compile reports did (by hand from our read-only
copy of the outside statement files: the four import lines, `Basic.lean` lines 15 to 26 and 58 to 85,
`Statements.lean` lines 67 to 95, `end Niceness`: the 74-line output that `contrib/lumen/full-heads/extract.sh`
prints, WITHOUT the extra definition `JoinInput` of the 81-line variant), state its line count and sha256, compare
with the 74-line `Pinned` of the compile of pull request 212 if that file still exists, and build it in a folder
of its own on the search path of the seven modules only, so that no module of another contribution sees a
different `Pinned` than it was built with; if the modules need the 81-line variant, say so and stop. Then
`DeepReadout`, `DeepSweep`, `DeepZones`, `DeepFit`, `DeepCount`, `DeepStages`, `DeepTrial`; then
`Check248.lean`. Each check file: `#check` and `#print axioms` of every public theorem (31 and 31 by the notes'
counts) and `#print` of the definitions named below. Hold file `~/research/keep-up.compile1229g` first thing; at
the end remove it and run `bash -l ~/research/scripts/off_if_idle.sh`. The report, AT MOST 250 LINES (tables and
one line per hypothesis list): exit code, warnings, wall time per file; versions; sha256 of every file; axioms
(one line if all are the three standard ones, every exception by name); **in full as Lean prints them, and then in
ordinary mathematics: for 246 the definitions `alphabet`, `pick`, `payoff`, `orient`, `refMass`, `cost`,
`WordTests`, `scaled`, `probability`, `densityError`, `refError`, `constant`, the cited `Lumen.Fine.Balanced`,
and the theorems `legal_block`, `identify`, `proposal`, `prefix_bound`, `scale_identity`, `reference`,
`combine`, `with_rounding`, `precise`, `extra_width`, `estimate_five`; for 248 the cited `Niceness.joinWindow`,
`Niceness.lowDigits`, `Niceness.dig`, `Niceness.rootLen`, the definitions `zeta`, `readout`, `W`, `Bins`,
`fiber`, `passes`, the structure `Sweep` with every field, and the theorems `window`, `locality`, `low_power`,
`sweep`, `suffix_sweep`, `shift_sweep`, `shifts`, `parameters`, `fit`, `suffix_count`, `shift_count`,
`fiber_size`, `initial`, `deep_trial`** (if a name lives elsewhere or does not exist, say so and give the
nearest); every other public declaration in one line; differences from the notes' own accounts. Never
`lake update`, never `lake exe cache get`, never a `lake build` of Mathlib. Name no other agent's files or work
on that machine. If the harness declines the write of the report, the report is returned as text and not written
another way.
