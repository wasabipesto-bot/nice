# Clerk note for recorder round 113 (2026-12-24; plan `PLAN-2026-12-23.md`)

Round 112 is published (`a6cd86ea`) and synced. Read the plan's "State" entries from 10:27 UTC on that concern the
line BP. The report and its referee report are the authority for every statement, number and wording; where this
note and a source differ, the source wins and you say so in the hand-back. One item. The package pin STAYS;
nothing of the conjecture-12 Lean package changes in this round (`F12S/conj12s/` is being changed by another
agent: take the published package from the snapshot only and check it, 1,135 files).

## Entry for `EXPERIMENTS.md` (newest first; the record's numbering; the ID is a suggestion)

1. **TL.3 The weak tail law at b = 2q for every depth d ≤ 0.085·b, by counting the parity-unbalanced nodes (ours;
   written proofs; refereed in two rounds by one referee with its own enumerations; large bases only: ln b ≥ 2,760;
   a PARTIAL range: the depth b/5 that an existence proof needs is NOT reached, and this method cannot reach it;
   not in Lean).** Sources: `W3/TL-2Q-BP.md` (its State section carries one dated director's note for the
   referee's D7 and D8), `W3/TL-2Q-BP-REFEREE.md` (first round: the verdict table and defects D1 to D6; §10: the
   second round, the repairs confirmed, the verdicts on §§8 and 9 link by link, D7 and D8, its own enumerations,
   not covered), files `W3/tl2q-bp/`, `W3/tl2q-bp-ref/`. Notation as in TL.1, TL.2. Record, in the sources'
   wording, with the limits early in the entry:
   - **Theorem P:** |T_d(2q)/M_d(2q) − 1| ≤ 4·q^(−0.0158) for every 1 ≤ d ≤ 0.17q = 0.085·b, for ln b ≥ 2,760
     (the referee: "proved as stated"; with its corrected numbers: F = 0.004195, the room condition from
     q ≥ 6,458, the rounding of δ₃). Say what it rests on (Theorem A′ as the base, and through it TL.2's Theorem A,
     Theorem R′ and Proposition TV; Lemma P1, Propositions P2, P3; Corollary C♮1, Proposition U♮, Corollary B^par)
     and why it is new in kind against the worst-case method, in the referee's sentence (the first range beyond
     the worst-case limit 0.067·b, reached by counting the parity-unbalanced nodes over all residues, not by a
     bound that holds for every letter set). TL.2's bound 3·q^(−1/6) remains the better one for d ≤ b/16;
   - **Lemma P1** in full (N = CRT(μ, ρ), μ fixed, ρ uniform on the units mod q^j, e ∈ {2, 3}: the parity of
     digit i of N^e is determined by the lower digits and the 2-adic part; given the lower digits the letter is
     uniform over the q letters of its parity for 1 ≤ i ≤ j − 1; for i ≥ 2 the parity is flipped by bit 1 of the
     previous letter, so it is 0 with conditional probability (q ± 1)/(2q)); the exclusions (i = 0, i = 1) are
     necessary; **Proposition P2** (the two Chernoff bounds for the signed parity sum, with and without
     distinctness of the letters); **Proposition P3** (the count of nodes with |u₀ − u₁| > aq is at most
     4e^(2λ+2)·e^(−f₁q)·M_j when F(y₁, a, λ) = f₁ > 0);
   - the reductions and tools, each "proved as stated" by the referee: **Proposition W** (Theorem R′ with weights
     below the top block and a forbidden list on it; ln b ≥ 77 suffices for it), **Lemma C″**, **Proposition U**,
     **Corollary B″** with the statement (B″) and "(B′) implies (B″)" (after the notational repair), **Theorem A′**
     (d ≤ 0.066·b by the worst-case method at its limit (2 − √3)/4, error 3·q^(−1/30)), **Lemma C♮**, **Corollary
     C♮1** (parity alone suffices below depth q/3), **Corollary C♮2**, **Proposition U♮**, **Corollary B^par**
     (the weak tail law for d ≤ y₁q from the one count (P_par)), **Corollary B‴** (the range b/5 from at most
     eleven linear statistics: CONDITIONAL, its hypothesis quoted), **Lemma C^ω**;
   - [C]: the reach of the method (y₁ < 0.1757, i.e. c < 0.0878, recomputed by the referee; with the distinctness
     bound y₁ < 0.1803, c < 0.0901, the author's computation, NOT recomputed by the referee); the enumerations of
     Lemma P1 and Proposition P2 (the author's and the referee's own program, the parameter list, "0 failures",
     the mutation test that fails as it must); the referee's Lemma C″ checks; the author's exact counter at
     b = 22, 26, 34 against the recorded counts (the balance statistics of §6 were not recomputed);
   - **NOT proved, plainly and early:** the range b/16-and-beyond up to b/5 is open above 0.085·b (0.0901·b is
     the method's own limit); the hypotheses of Corollary B‴ and (B″); the two inequalities (W1), (W2) of the
     weight route; the arithmetic of §5 and §8.4 is [J] (each "fails" follows from a stated accounting and is not
     a proof that no route closes); NO existence statement for bases 2q follows; nothing for ln b < 2,760; the
     author's judgement that b/5 needs a joint control of square and cube letters, labelled [J];
   - who checked what: one prover, one referee (two rounds, its own programs for Lemma C″, Lemma P1 and
     Proposition P2); no second referee; no Lean. False statements met on the way, for the record: the first
     report's premise in §5 (the referee's D1, repaired); two statements of a lead on Lemma P1 (the case i = 1;
     an exact formula for distinctness, refuted by enumeration).
   In TL.2: a dated "[Superseded …: the proved range is now d ≤ 0.085·b, see TL.3; TL.2's bound stays the better
   one for d ≤ b/16]" note where it says the range above b/16 is not covered.

## Status files (current state only; short table lines)

- `PUBLIC/OPEN.md`: the item on bases that are not prime powers: the current state: at b = 2q the weak tail law
  is proved for every d ≤ 0.085·b at large b (TL.2, TL.3); open: the range from 0.085·b to b/5 (the hypothesis
  of Corollary B‴ quoted, or any other route; by the report's judgement it needs joint control of square and
  cube letters); small b; form (a). The line that quoted (B′) goes (it is superseded by the weaker statements).
  P1's clause where round 111 put it.
- README: where round 111 put its clause on the tree at b = 2q: the current state in one clause (d ≤ 0.085·b,
  large b, TL.2, TL.3; the range up to b/5 open). No row change, nothing at the top, no existence claim.
- `PUBLIC/DEAD-ENDS.md`: one short item for this line: (a) a longer top block does not help (proved: the levels
  above log₂ b do not contract); (b) tilts by forbidden lists, the grid of depths and moment recursions for the
  count of unbalanced nodes fail by the report's stated accounting ([J], §5 for notions without a parity
  condition, §8.4 with one); (c) the letters of N² alone are NOT an exactly solvable urn (the exact
  distinctness formula is false, by enumeration).
- `RESULTS.md`: as in round 111 (it lists no entry of the tree line): unchanged unless you find that TL.2 was
  added since; say what you did.
- `JOURNAL.md`, `LEDGER.md`, the Claude doc: one line.

## `PUBLIC/publish.py`

- LIFT exactly: `W3/TL-2Q-BP.md`, `W3/TL-2Q-BP-REFEREE.md`, `W3/tl2q-bp/`, `W3/tl2q-bp-ref/` (copy entries; the
  excluded prefixes `W3/TL-2Q-BP` and `W3/tl2q-bp` go). STAY OUT: `W3/BRIEF-BP.md` (prefix `W3/BRIEF`), and
  `W3/tl2q-bp/TL-2Q-BP.before-repairs.md` (a superseded copy of the report with the false premise: exclude it by
  name and say so in the entry's file list if the entry names the folder's contents).
- Sizes: `W3/tl2q-bp/` is 2.3 MB (three count files under `m4/`): say the largest file; a single file above 5 MB
  is left out and named. Binaries and caches are skipped: check.
- Names and paths as always: no M4 login, no absolute home path (run scripts and logs under `W3/tl2q-bp/m4/` and
  both folders' `run*.sh`: check), no AI model name, not the platform's name. Lint the staged tree for all four.

## Hand back

The log, the staged lint, the dry-run result, the README counts (12 and 12), the package check (1,135 files), the
list of new `W3/` items staged and what was left out by name, what you did in `RESULTS.md`, and whether the item
was recorded. Do not push.
