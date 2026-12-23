# Clerk note for recorder round 93 (2026-12-23, the relay of the holiday window; plan `PLAN-2026-12-23.md`)

Read the plan's "State" log first (the entries from 15:31 UTC on). Source reports are the authority for every number
and wording. Each report below was refereed once today and repaired by its author afterwards (its first line says
so), except item 3, which is itself a reading. Nothing below is in Lean. No status of the twelve conjectures changes.

## Entries for `EXPERIMENTS.md` (newest first), with suggested labels

1. **EX.8 The model problem, the quadratic lemma for squares: both one-sided halves (ours; written; refereed once,
   repairs applied).** Sources: `EX/Q-SQUARES.md`, `EX/REFEREE-Q3.md`, files `EX/q3/`, `EX/q3-ref/`. Record:
   Theorems A, A′ (free factors above) and B, B1, B2 (free factors below), for n over a progression in any
   subinterval J of [b^(L−1), b^L) with the factor b^L/|J|, and Corollary I for I_b and A_b (the constant
   b^L/|I_b| ≤ 2b^(2/3) from b = 8 is the author's derivation after the referee's report, which had b ≥ 64: say
   "author's constant, not re-checked by the referee"); the size of b₀ (ln b ≥ 10K + o(1) on route A, about 10¹¹
   for K = 2.53; ln b ≥ 20K/(1 − 3x) on route B1); NOT proved: the two-sided lemma, and anything about cubes; the
   open lemma (four-fold window average), as restated in the report's §5 after the referee found the diagonal terms
   missing: quote it from the report, as an OPEN statement whose truth is being tested (an assignment is running:
   record no outcome); its implication to the two-sided lemma is a judgement; the computation (the adversarial
   search at b = 7, 11, 13: 27 square configurations and 27 noise runs; the referee reproduced the b = 7 table to
   six digits with an independent optimiser; b = 11, 13 and the |S| = 3 rows not re-checked).
2. **TB.3 The tree bound for every base (ours; written; refereed once, repairs applied).** Sources:
   `W2/P1-COMPOSITE.md`, `W2/REFEREE-P1C.md`, files `W2/p1c/`, `W2/p1c-ref/`. Record: Proposition 2 (the first
   factor for every base: T_1(b) = b − ∏_{p^a∥b}(p^⌊a/2⌋ + 1); matches direct counts for 3 ≤ b ≤ 1450); Theorem 5
   (T_k ≤ U_k for every b ≥ 3, 2 ≤ k ≤ ⌊b/2⌋; U_k ≥ T_k in exact arithmetic at 94 pairs by the referee and 672 by
   the author); Corollary 6 (T_k ≤ 2.55·T_1·∏(b − 2i) for every b ≥ 7 and 2 ≤ k ≤ L; the factor 1.871 and the
   exponent −cb + 1.25 from b = 400; the number of nice numbers at most b^L·e^(−cb + 1.55); the range 7 ≤ b ≤ 400
   rests on an exact rational computation, maximum 8738303833/3439820800 at b = 42, k = 9); the exact obstacle (§4)
   with the failures of the class-wise inequality; Conjecture T (T_{i+1}(b) ≤ (b − 2i)·T_i(b); verified, NOT
   proved: no counterexample at i = 1 for b ≤ 1450, at i = 2 for b ≤ 200, and deeper at the bases of the report's
   table; the ratio tends to 1). Not checked by the referee: the deeper table rows he names; the step from nice
   numbers to the tree is read only.
3. **EX.9 The five estimates that the readings of §8 and §10 called without re-deriving (hypothesis H3; one
   reader).** Source: `EX/H3-CALLED.md`, files `EX/h27/`. Record its table (five items, each "correct as written",
   re-derived, with the worst numerical ratio as a small-base sanity check only), item 4 in a sentence of its own
   (§4.2's use of §2 beyond its stated depth: the restriction in §2 serves only the conversion to integers; the
   continuous transfer needs only a free fraction ≥ ε and §4 does its own conversion; one expository repair R4), and
   its closing paragraph "standing of H3 after this reading" as the new standing: copy that paragraph's content,
   not more. One reader per item; a written outside proof; not in Lean for prime powers; §§9, 11–16 and most of
   §17 unread.
4. **(only if the plan's log says the author's repairs to `W2/P14-COVERAGE.md` are in; otherwise leave it for round
   94) The next label of the series that recorded the reading of the companion paper (the entry with 0.9492).**
   Sources: `W2/P14-COVERAGE.md`, `W2/REFEREE-P14.md`, files `W2/p14/`, `W2/p14-ref/`. Record, from the repaired
   report and the referee: P14 as literally posed already follows from the companion's own constants (optimum
   0.9492133); T1 (every θ < 0.9492494874 at rate 0.85, θ < 0.9509494078 at rate 0.867, for large admissible prime
   powers; conditional on the outside paper and companion as read; proof restricted to 0.3 ≤ λ < 1/3): a gain of
   at most about 4·10⁻⁵, which meets the letter of the problem and not its intent: say so in those words; N1 to N4
   (where the mean-value route stops: for arguments that use only the ℓ² norm of the four-corner coefficients;
   "cannot pass L/6"; the end comparison is false past L/2, near-trivially); P1 and Lemma M; T2 under the named
   open statement EC; T3 as the repaired report now states it (a theorem only if the report says so).

## Other files

- `PUBLIC/README.md`: the existence clause gets H3's new standing from EX.9 in one clause and EX.8 in one clause
  (the model problem for squares is proved one-sidedly; the two-sided case is open). Where the tree bound is
  described (the section that cites TB.1 or TB.2, if any), one sentence from TB.3. Conjecture 3's section gets the
  P14 result in one sentence only if item 4 is recorded. Table: 12 rows; sections: 12; current state only.
- `PUBLIC/OPEN.md`: P1 (the exact tree bound): what is now proved (TB.3) and what is open (Conjecture T, stated
  exactly, with the range verified and the report's suggestion of the family b = 2q as a judgement). P13: H3's
  standing (EX.9) and the squares sub-statements (EX.8: the two halves proved, the restated open lemma quoted as
  open). P14, only with item 4: the problem restated honestly (the literal threshold is met; the intent, coverage
  toward the model's 0.9687, needs the open statement EC or SC), with the corrected kill criterion as the referee
  words it (the L/6 half confirmed; the per-mask loss clause refuted for the projection step; where the route stops
  is a judgement for centred memberships).
- `PUBLIC/DEAD-ENDS.md`: the dead-end paragraphs of `EX/Q-SQUARES.md` ("our combinations need …"), of
  `W2/P1-COMPOSITE.md` §4 (class-by-class proofs: the judgement labelled as such), and, with item 4, of P14.
- `PUBLIC/publish.py` COPY list: `EX/Q-SQUARES.md`, `EX/REFEREE-Q3.md`, `EX/q3`, `EX/q3-ref`,
  `W2/P1-COMPOSITE.md`, `W2/REFEREE-P1C.md`, `W2/p1c`, `W2/p1c-ref`, `EX/H3-CALLED.md`, `EX/h27`; with item 4:
  `W2/P14-COVERAGE.md`, `W2/REFEREE-P14.md`, `W2/p14`, `W2/p14-ref`. Compiled programs are skipped by the binary
  filter: check (`W2/p1c` has a C counter and its binary; `EX/q3-ref` has compiled C). NEVER `EX/q1/`, and never a
  folder `src/` or `txt/` of downloaded papers (`EX/q9/src`, `EX/q9/txt` will exist: `EX/q9` is not in this
  round at all). Nothing of assignments still running or unrefereed: `EX/Q-DEGREE-LOWERING.md`, `EX/q6`,
  `EX/q6-ref`, `EX/q5`, `EX/q7`, `EX/q9`, `TL/`, `W2/p9`, `W2/p11`, `W2/p6`.
- `JOURNAL.md`, `LEDGER.md`: as usual. Journal, outside the results: round 92 published at 15:38 UTC; the Lean
  pilot's first measurement (a 4,096-term sum of the ledgers' kind checked by the kernel in 2.0 s, without
  `native_decide`; soundness proofs in progress; no hypothesis discharged; the package remains a Lean check of the
  assembly from 20 hypotheses, not a Lean proof of conjecture 12).
- The Claude doc: one status update in the usual place.

## Hand back

The usual log, whether the dry run of `python3 PUBLIC/publish.py` (no push) passes its lint, and the README counts.
Do not push: the director publishes and syncs.
