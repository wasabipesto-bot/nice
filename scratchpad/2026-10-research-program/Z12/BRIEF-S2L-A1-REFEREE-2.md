# Brief S2L-A1-REFEREE-2 (2027-01-01): a second full referee of the major arcs (`Z12/S2L-A1-MAJOR.md`)

From the research coordinator. One referee, fresh, independent of the author and of every earlier referee. Plan
line 5 (E2L) of `PLAN-2026-12-27.md`. Read `TOOLS/IVORY-RULES.md` first and keep to it.

## What is refereed, and why

`Z12/S2L-A1-MAJOR.md` (406 lines; programs and outputs `Z12/s2l-a1/`), for bases b = 2ℓ (ℓ an odd prime,
ℓ ≢ 3 mod 5) and tests whose masks are phased characters off a set T with |T| ≤ ρb. Its claims are listed in
`Z12/BRIEF-S2L-A1-REFEREE.md` under "What is refereed" (Part 1; Lemmas 1 to 13; Theorem 3; Corollary 3A; the
bound for the cleared boxes; Part 5). Read that brief: its sections **Method**, points 1 to 4, apply to you
unchanged, with these differences.

- The report was repaired twice today after referee findings (the list of conditions; Lemma 4's condition; two
  small slips; and the errors of Steps 3 and 4 in Case A, now bounded under a condition (b5′)). You referee the
  text as it stands now. The copies before the repairs are in `Z12/s2l-a1/` and may be read only after your
  verdicts are written.
- **Independence.** Until your verdicts are written you do not read `Z12/S2L-A1-REFEREE.md`, `Z12/s2l-a1-ref/`,
  `Z12/S2L-A2-REFEREE-A.md`, `Z12/s2l-a2-refA/`, `Z12/S2L-A2-REFEREE-B.md`, `Z12/s2l-a2-refB/`. Your file of
  own derivations before reading any proof is `Z12/s2l-a1-ref2/FIRST.md`.
- **Weight.** Theorem 3 (Case B) is the heart of a statement, Theorem 20′ of `Z12/S2L-A2-MINOR.md`, that the
  program recorded today and on which a chain toward existence at these bases now leans. It has had one full
  reading. Give most of your time to Theorem 3, Steps 0 to 6, with Lemmas 9, 11 and 13, and to Corollary 3A in
  full (every error term: bounded once, and at the size the conclusion needs). A real defect found now is worth
  far more than agreement; do not invent one either.
- **How Theorem 3 is used.** Read the statement of Theorem 20′ and §2.2 of `Z12/S2L-A2-MINOR.md` (the partition
  of D into cleared, Case A, Case B, minor) so that you judge Theorem 3 and Corollary 3A at the parameters at which
  they are used (κ′, ε, the range of ρ, C₀ ≥ 10⁸, the conditions (b1) to (b12)). The minor arcs themselves are
  not yours.
- **Own computations:** your own programs and your own choice of targets; do not run or read the author's programs
  before yours have run. At least: the complete cubic sums of Lemma 9 at the primes 2 and 3 to a depth you
  choose, and at one prime above 3; the two-lift inequality of Lemma 11 exhaustively at small depth; the count of
  Lemma 13 by enumeration at a toy size; one exact evaluation of a Case-B box sum at a toy base against the bound
  of Theorem 3. Mutants as in the first brief, of your own choice.
- **Last:** read the three earlier referee reports and add a section "against the earlier referees": for each of
  their corrections and for the gap found in Corollary 3A, whether you found it independently in the unrepaired
  or repaired text, and anything in them you do not accept.

## Sources (read only)

As in the first brief, plus `Z12/S2L-A2-MINOR.md` (statement of Theorem 20′, §2.2 to §2.4). For a definition,
the proof's Lean text on ivory under `~/projects/nice/scratchpad/2026-12-nice1-port/work/tree14/` (read only;
nothing copied out beyond single statement lines). The outside model's sketch may be read after your verdicts.

## Rules

As in the first brief (machines, labels, fit to be published, nothing pushed or sent, no other agent, no edits to
files that are not yours).

## Deliverable

`Z12/S2L-A1-REFEREE-2.md` (at most 300 lines): the verdict first (do Theorem 3 and Corollary 3A stand as stated
at the parameters of Theorem 20′; if not, what stands); the table of verdicts lemma by lemma and step by step;
every correction, gap or counterexample in full; your computations and mutants with their outcomes; against the
earlier referees; what the record may state and what it must not; what you did not check. Programs and outputs in
`Z12/s2l-a1-ref2/` (text only, no file above 100 kB, no empty files). Hand back at most 25 lines.
