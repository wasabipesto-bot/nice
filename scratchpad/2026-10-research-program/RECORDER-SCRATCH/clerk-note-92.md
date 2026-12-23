# Clerk note for recorder round 92 (2026-12-23, the relay of the holiday window; plan `PLAN-2026-12-23.md`)

Read the plan's "State" log first (the two newest entries, 15:26 and 15:30 UTC). Source reports are the authority
for every number and every wording; each of the three reports below was refereed once today and repaired by its
author afterwards (the first line of each report says so). Nothing below is in Lean. Nothing below changes the
status of any of the twelve conjectures: 1, 2, 4 stay open.

## Entries for `EXPERIMENTS.md` (newest first, above EX.5 / C1.3 / S23.1), with suggested labels

1. **C2.3 The pinned conjecture 2 against the conditional existence theorem (ours; written; refereed once, repairs
   applied; conditional).** Sources: `W2/C24-ASSESSMENT.md`, `W2/REFEREE-C24.md`, files `W2/c24/`, `W2/c24-ref/`.
   Record, in the report's and the referee's wording: (a) the pinned Lean statements of conjectures 2 and 4 compared
   by `diff` with the outside repository's file in two clones; what is quantified (every b ≥ 2, one ε, a cost bound
   with no output term in conjecture 2; conjecture 4's bound contains the output size); (b) Lemma 1 (a machine's
   cost is at least the number of outputs), Lemma 3 (sizes of the intervals and of A_b, verified by two programs for
   every admissible b from 6 to 400); (c) Corollary 2: under H1, H2, H3 the pinned conjecture 2 is false; Corollary
   2′: H1 restricted to any infinite set of admissible prime powers suffices, with H2 and H3; (d) nothing
   unconditional follows: write it as "the routes in the record give no lower bound on the number of nice numbers in
   large bases, not even one", not as a status; (e) Propositions 5 and 6 and the three readings with their quantifier
   prefixes, as repaired; (f) R1 to R6 of the earlier assessment gone through: none met; R4's existence clause met
   only conditionally; (g) conjecture 4 untouched. Limits: one referee; conditional on H1 to H3 (H3 is an outside
   written proof, read as EX.4 says). Do NOT write that conjecture 2 is false or refuted: it is false IF the three
   hypotheses hold.
2. **EX.6 The pure quadratic lemma for cubes below half the band (ours; written; refereed once, repairs applied).**
   Sources: `EX/Q-CUBES.md`, `EX/REFEREE-Q2.md`, files `EX/q2/`, `EX/q2-ref/`. Record: Theorem A and its
   corollaries C1 (pure Lemma Q for cubes: for fixed ε, K and b ≥ b₀(ε, K), every S in the band with
   2(Kb + 1)/ln(b/2) ≤ |S| ≤ (1/2 − 2ε)L and all unit multipliers), C2 (arbitrary factors at the low and top
   positions, trivial gaps, a bounded number of heavy band factors: quote the exact budget), C3 as repaired; the
   size of b₀ in the written chain as the referee computed it (about 10^150 for K = 3 and |S| ≤ L/4, about 10^76
   for K = 1): say plainly that the result is for astronomically large bases and that the displayed bound is vacuous
   at every base where A_b can be enumerated (the referee tested the inequalities inside the proof instead: quote
   his counts); relation (R) and its consequence, proved and verified on all of A_b for b = 8, 9, 13, 17, 25: relative
   single-digit decoupling is false on A_b even for a flat factor (discrepancy ≥ b^(−1/2)/2), and this does not
   contradict H1; the scoped correction to EX.5 (an ℓ¹ method does prove the pure case below half the band; what
   stands is a judgement about one scheme). Open, exactly: (1/2 − τ′)L < |S| ≤ .98L for the pure case (the report's
   O1 as repaired), and arbitrary factors at Θ(L) band positions (O2: the core of H1). If EX.5's entry says "the ℓ¹
   family is dead" without scope anywhere, add a pointer to EX.6 there (do not rewrite EX.5).
3. **EX.7 Routes to existence that avoid or weaken H1 (ours; written; refereed once, four claims withdrawn or
   corrected, repairs applied).** Sources: `EX/Q-ROUTES.md` (its §0 is the chain of implications that stands: copy
   the chain from there, not from this note), `EX/REFEREE-Q4.md`, files `EX/q4/`, `EX/q4-ref/`. Record: Route T (the
   characteristic function of the middle histogram) with Propositions T1, T2, T3; Proposition K (found by the
   referee, proof written by the author, constants recomputed by both: counting the sets D by C(b, L) instead of 2^b
   lowers the threshold of the conditional theorem EX.3 from K > 2.525 to K > 2.3322); Proposition S (a route
   without H1, on a named exponent hypothesis S(ε)); Lemma Q_D defined (Lemma Q with masks) and what implies
   Q_full; what was withdrawn: "Lemma Q ⇒ Q_full", "(E) proved to suffice", the first version of R5, "exactly
   2L − 2r". Q_full is not shown sufficient for anything: say so. Judgements stay labelled as judgements.

## Other files

- `PUBLIC/README.md` (12-line table, one section per conjecture, current state only): conjecture 2's section gets
  C2.3 in two sentences (false under the three hypotheses, even with H1 on an infinite set of bases only; nothing
  unconditional); where the conditional existence theorem is described, the threshold becomes K > 2.3322 with the
  pointer to EX.7 (if the README names no threshold, do not add one), and one clause on EX.6 (the pure case for
  cubes below half the band is proved, in astronomically large bases). `EX/CONDITIONAL.md` itself is NOT edited.
- `PUBLIC/OPEN.md`: P13 (H1) gets, as sub-statements in its own section and without new problem numbers: what is
  now proved toward it (EX.6), the exact open ranges O1 and O2, Route T and Lemma Q_D as intermediate targets with
  the chain of EX.7 in one line, the threshold K > 2.3322, and the sentence that relative single-digit decoupling is
  false on A_b. Item P14 is NOT touched in this round (its report is with a referee). Keep the head sentence true.
- `PUBLIC/DEAD-ENDS.md`: the dead-end paragraph of `W2/C24-ASSESSMENT.md` (with the hypothesis the referee added);
  from `EX/Q-CUBES.md` the decoupling paragraph; from `EX/Q-ROUTES.md` the routes R2, R4, R5 and (E) in the repaired
  wording ("the available routes give no more than …"), each with its nearest earlier item.
- `PUBLIC/publish.py` COPY list: add `W2/C24-ASSESSMENT.md`, `W2/REFEREE-C24.md`, `W2/c24`, `W2/c24-ref`,
  `EX/Q-CUBES.md`, `EX/REFEREE-Q2.md`, `EX/q2`, `EX/q2-ref`, `EX/Q-ROUTES.md`, `EX/REFEREE-Q4.md`, `EX/q4`,
  `EX/q4-ref`. No BRIEF file (`W2/BRIEF.md` stays out), no compiled program (`EX/q2-ref/digits`, `EX/q2-ref/fw`:
  check that the binary filter skips them), NEVER `EX/q1/`. Nothing of assignments still running or not yet
  refereed: `EX/Q-SQUARES.md`, `EX/q3`, `W2/P1-COMPOSITE.md`, `W2/p1c`, `W2/P14-COVERAGE.md`, `W2/p14`, `EX/q5`,
  `EX/q6`, `EX/h27`, `TL/`, `W2/p9`, and every `*-ref` folder of a referee still at work. `EX/Q-ROUTES.md` cites the
  consultation with an outside model: cite it the way the published reports of earlier rounds do, and keep the
  lint's rule on model names.
- `JOURNAL.md`, `LEDGER.md`: as usual. Journal events outside the results: the user's message of about 15:16 UTC
  asking for more Lean formalisation steps of conjecture 12 in this window (recorded verbatim in `DECIDED.md`); the
  build machine woken at 15:17 UTC and the Lean line opened (a design of round 6 and a pilot of a certified numeric
  evaluator; no result yet; the package remains a Lean check of the assembly from 20 hypotheses, not a Lean proof
  of conjecture 12); the first run of the patched `sync.sh` at 15:21 UTC (no downloaded paper on the synced tip).
- The Claude doc: one status update in the usual place (the three results in four lines; the Lean line opened; ten
  agents at work; budget estimate 54 % at 15:26 UTC).

## Hand back

The usual log (files changed, labels used, anything you could not do), and whether `python3 PUBLIC/publish.py`
(dry run, no push) passes its lint, with the README counts (12 table rows, 12 sections). Do not push: the director
publishes and syncs.
