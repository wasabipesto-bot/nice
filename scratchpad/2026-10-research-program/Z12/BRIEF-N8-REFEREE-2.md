# Brief N8-REFEREE-2 (2027-01-01): a second referee of `Z12/N8-LOW-TRANSFER.md` (the low transfer at b = 2ℓ)

From the research coordinator. One referee, fresh, independent of the author and of the first referee. Plan line 5
(E2L) of `PLAN-2026-12-27.md`. Read `TOOLS/IVORY-RULES.md` first and keep to it.

## What is refereed, and why now

`Z12/N8-LOW-TRANSFER.md` (243 lines; programs `Z12/n8/`; entry Z12.11 of `EXPERIMENTS.md`) claims **Theorem N8**
(its §4): for b = 2ℓ ≥ 2^8192 (ℓ an odd prime), the inventory ν of a target, every guard g with 1152 ≤ g and
8g ≤ b, under the package's hypothesis `HighLaw g 1152 t` and the start estimate at depths 974 ≤ j ≤ 1152,

    |mixed ν g g − mixed ν g 1152| ≤ 10^(−10)·|A_b|,

which is the step called h₁ of `independent_bound` in the outside Lean proof. It cites Proposition TV (recorded
as read twice: `W3/TL-2Q-PE-REFEREE.md` §3, `W3/TL-2Q-TV-READER.md`). It was refereed once; its §9 holds the
repairs made after that.

Since then the program has found that the compiled transfer predicate of the Lean proof cannot be supplied at
b = 2ℓ at all. So Theorem N8 is the only thing that carries the exterior step at these bases, and it is about to
enter a chain as an explicit hypothesis. The weight on it is high: a real defect found now is worth far more than
agreement. Do not invent one either: where a step is right, say why. Nothing about the existence of nice numbers
is claimed by anyone, and what would follow for existence is not yours to write.

## Method

1. **Before reading the proof** (§2 onward): read §0, §1 and the statement of Theorem N8 only. Then write
   `Z12/n8-ref2/FIRST.md`: your own derivation plan from the definitions: what the weighted quantity mixed ν g j
   is and what the high law and the start estimate bound; what one step of depth costs and why a bound per step of
   size about 2^(−43) could sum to 10^(−10); where you expect the prime 2 to hurt and the prime ℓ to help; where
   you expect the argument to be delicate.
2. **Then line by line.** One verdict for each lemma, each step of §4 and each repair of §9: PROVED AS STATED /
   PROVED WITH A CORRECTION (state it, and whether Theorem N8 survives) / GAP (what is missing; can you fill it) /
   FALSE (a counterexample).
3. **Proposition TV as used.** Take TV as cited, but read its statement in both places and check that every use in
   N8 is inside its hypotheses (moduli, the range of the depth, the class of functions, the constants).
4. **The hypotheses, exactly.** State each hypothesis of Theorem N8 in a form a later reader can match against a
   compiled statement: the high law (which g, which depth, which t); the start estimate (the quantity, the bound,
   every depth at which N8 uses it); the size of b; the guard. N8 cites a paper lemma (N6.3) for the start. The
   tree compiled since then is said to give the start through its large-component start lemma at the component
   q = ℓ: read that lemma's statement in the Lean text and say whether it supplies what N8 uses at every depth
   from 974 to 1152 (its depth condition, with the arithmetic).
5. **What the consumer needs.** N8 §0 says the step needs 0.035·|A_b|; a later reading says 2|A_b|/1000. Read
   the Lean statement of the consumer and say which.
6. **Own computations, your own programs** (do not run the author's before yours): exact arithmetic at small
   bases b = 2ℓ and small depths for the quantities of §1 to §3 (the low ratios; the per-step coefficient; the
   parity structure at the prime 2; the survival saving at ℓ), chosen to test the inequalities of §4 and not
   only their shape. **Mutants:** multiplicity above 2; a guard with 8g > b; the depth below 974; ℓ = 2 or b a
   power of 2; the unweighted form. Say which statements then fail.
7. **Last:** read `Z12/N8-REFEREE.md` and `Z12/n8-ref/` (not before your verdicts are written), and add a section
   "against the first referee": each of its points, whether you found it independently, and anything it has that
   you do not accept.

## Sources (read only)

The report and `Z12/n8/`; `Z12/BRIEF-N8.md`; the two TV files; `W3/TL-2Q.md` and the files it names, for the
method N8 adapts; `Z12/N6-NOT-PRIME-POWERS.md` (Lemma N6.3); `Z12/READING-MATH.md`. For a definition or a
statement, the Lean text on ivory under `~/projects/nice/scratchpad/2026-12-nice1-port/` (read only; nothing
copied out beyond declaration names and single statement lines).

## Rules

- Machines: computations longer than a few seconds run on the M4, with the access, the folder and the busy-count
  command that the prompt of this leg gives; at nice 19, one process at a time; start a run detached with a marker
  file at its end and look for the marker by `ls`, never by a wait loop. On ivory only runs of seconds, under
  `timeout 20`, nice 19, nothing under /tmp or /dev/shm. No Lean, lake, cargo or npm anywhere. No network. Every
  tool call under ten minutes with an explicit timeout.
- Labels on your own claims: **[V]** proved by you in full or verified by an exact computation (say which);
  **[R]** read and agreed, not checked line by line; **[J]** judgement. Say plainly what you did not check.
- Your report must be fit to be published as it stands: mathematics only; no path of the port folder, no login
  name or home path, no model name, no name of a `Z12/` file beginning with "N13".
- Nothing is pushed, published or sent anywhere. Do not start another agent. Edit no file that is not yours.

## Deliverable

`Z12/N8-REFEREE-2.md` (at most 250 lines): the verdict first (does Theorem N8 stand as stated; if not, what
stands); the table of verdicts; every correction, gap or counterexample in full; the hypotheses in exact form
(point 4) and the consumer's constant (point 5); the computations and mutants with their outcomes; against the
first referee; what the record may state and what it must not; what was not checked. Programs and outputs in
`Z12/n8-ref2/` (text only, no file above 100 kB, no empty files). Hand back at most 25 lines.
