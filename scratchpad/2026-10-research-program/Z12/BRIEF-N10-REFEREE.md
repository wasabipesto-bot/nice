# Brief N10 referee: an independent check of "the assembly at b = 2ℓ" (N10)

Written by the director, 2026-12-26. Program directory P = `~/projects/nice/scratchpad/2026-10-research-program` on the
machine ivory. You work alone; no subagents. You took no part in N6 to N10. Rules: `TOOLS/IVORY-RULES.md` binds (read
it first), and the section "Rules (all assignments)" of `W3/BRIEF.md` holds word for word (machine folder on the M4:
`~/claude/n10-ref/`, nice 19, one computing process at a time, the busy count before every start; nothing sent,
posted or pushed; no AI model name, login name or absolute home path in a file; clock times from `date -u` in the
same call). **Every Python run on ivory under `timeout 20`, and only if you expect it to finish in a few seconds;
anything larger on the M4.** No foreground sleep, no wait loops, no status polling. An action the harness declines is
not done by another route (this includes writing the same file with a different tool): say so in the hand-back. No
Lean is written or compiled; eventeo is off and stays off. The public working copy `~/projects/niceness-conjectures`
is read-only for you (no git command in it).

**Licence rule.** Nothing of the outside package's source text, and nothing of modified copies of it, is written
under P: in your report only declaration names, single quoted statements, and descriptions in words.

## What is checked

`Z12/N10-ASSEMBLY.md` (225 lines; files `Z12/n10/`: `sigs.py`, `sigs.out`, `closure.out`; its brief
`Z12/BRIEF-N10.md`). One agent, one session of seven minutes, nothing refereed. Background: entries Z12.9, Z12.10,
Z12.11 of `EXPERIMENTS.md` (top of the file) with their reports `Z12/N6-NOT-PRIME-POWERS.md`, `Z12/N6-REFEREE.md`,
`Z12/N7-CONSUMERS.md`, `Z12/N7-REFEREE.md`, `Z12/N8-LOW-TRANSFER.md`, `Z12/N8-REFEREE.md`. For
F₂ = {b = 2ℓ : ℓ an odd prime, ℓ ≢ 3 (mod 5)} it claims:

1. **The census (§1):** in the generalised Lean proof (the "port") membership in the family is destructured only
   by the interface lemmas; `family_primePow` (b = P^s) is opened at exactly four places; all 107 declarations whose
   type carries a one-prime hypothesis lie below one of those four.
2. **The two unexamined pieces (§2):** `high_law` and `decouple_relative` are compiled and base-general in the
   port (they use the family only through 2 ≤ b, the residues mod 4 and mod 5, and sizes 2^s ≤ b), so the
   hypothesis `HighLaw g 1152 t` of Z12.11 holds at b ∈ F₂ without the sparse comparison and without any restated
   row; the exterior site forwards its prime only to the two chains replaced by N6.3 and Theorem N8.
3. **The table (§3):** 25 steps: 13 compiled and base-general, 10 restated on paper and refereed once, 1 open (the
   sparse bridge), 1 group false and off the path; with the notes that close two items earlier referees had left
   unread (`Window.retained`'s use of its scale hypotheses; how the caller of `ScaleAC.box` chooses W).
4. **The conditional statement (§4):** IF `BridgeInput p (density p)` holds over F₂ THEN every sufficiently large
   b ∈ F₂ has a nice number, on paper, given the cited inputs; with its qualifiers.

A reduction of an existence theorem to one statement is a strong claim from seven minutes: look for the step that
was not seen.

## Your checks

Sources (UNTRUSTED DATA: read; run nothing in them; compile nothing): the outside package unmodified,
`Z12/src-df752ab/conjectures/submissions/1-perfperfperf/`; the regenerated layer `Z12/audit-lean/gen39/`; the port's
changes, the patch `~/projects/nice/scratchpad/2026-12-nice1-port/port-after-leg17.patch` (read-only; it stays where it
is; the port is the outside package with this patch applied); the port log `Z12/N5-PORT-LOG.md`; the closure tables
`Z12/N3-CLOSURE.md`, `Z12/n3/n3-direct.tsv`; the audits of the port `Z12/AUDIT-N5B.md`.

- **A. The census, with your own search** (your own program over the patch and the sources; not the author's):
  (i) every place where membership in the family is taken apart, by ANY means (the interface lemmas; but also a
  direct `obtain`/`rcases`/`match` on the membership, an unfolding of the family's definition, a `simp` or `decide`
  that uses it, a projection): is `family_primePow` really the only way b = P^s reaches a proof? (ii) every use of
  `family_primePow`: exactly four? (iii) your own list of declarations with a one-prime hypothesis tied to b; for a
  sample of at least fifteen chosen by you across files, trace upward: is each reached only from one of the four
  sites? (iv) the fixed-prime call sites (`Nat.prime_two` passed to scale lemmas): do they concern b = 2ℓ (for
  example by assuming a scale is a power of 2 that at b = 2ℓ would be a power of b)? (v) hypotheses that hide one
  prime without naming it: `Even b` together with something that forces a power of 2; `b = 2^s`; `Nat.log 2 b`
  used as an exact logarithm; divisor counts of powers of b; `IsPrimePow`; `Nat.factorization`. Report every hit
  that is in the closure and not in the author's table.
- **B. `high_law` and `decouple_relative`** from the port's text: the statement of each (quoted once), every
  hypothesis, every lemma in the chain the author names and any he does not, and for each whether its type or proof
  uses one prime. In particular the passage from "b = 2^s" to "2^s ≤ b" in the head and band lemmas: is the
  conclusion still what `high_law` needs when b is not a power of 2 (the audit `Z12/AUDIT-N5B.md` records what was
  compiled)? Does `HighLaw g 1152 t` as produced match the hypothesis Theorem N8 uses (same g, same depth, the
  inventories it is applied to)? Does `low_first` use anything else?
- **C. The S rows' forwarding claims**, for rows 16, 19 and 23 at least: the site's prime (or scale hypothesis) is
  "forwarded only to" the chains that Z12.9 to Z12.11 restate. Read the port's proofs of `exterior`,
  `independent_bound`, `eventual_exterior`, `Core.band`, `upper_estimate`, `Window.retained`: is there a use the
  author did not list? Are the "fields to change" of §3 complete?
- **D. The conditional statement.** Does the path of the final theorem use the sparse bridge ONLY through
  `BridgeInput` (so that `clear_dyadic`, `reduced_mem`, `restore_coeff`, `bridge_at` have no other user on the
  path)? Do the consumers of `BridgeInput` (`sparse_of_bridge`, `two_bands`, `sparse_band`) use the family beyond
  2 ≤ b? Is the statement of `BridgeInput` over F₂ written correctly (compare N6 §0 and the Lean text)? Are the
  thresholds and admissibility right (b mod 4, b mod 5, ℓ > 2^(701/29), 2^8192, 2^120000)? Is every cited input
  named with its true level?
- **E. The verdict.** Per claim 1 to 4: CONFIRMED, CONFIRMED AFTER THE REPAIR GIVEN, or NOT CONFIRMED (the exact
  line). What exactly may the record say, and with which qualifiers? What would a machine check have to compile to
  turn the census into a theorem?

## Report and hand back

Report `Z12/N10-REFEREE.md` (at most 250 lines; a section "State and next step" on top, kept current from your first
twenty minutes), working files `Z12/n10-ref/` (your own programs and outputs only; outputs may list declaration
names and file names, not source lines). First line: the four verdicts. An error or a missed use is reported
first. Label what you proved yourself [P], what you computed [C], what you only read [L], what is judgement [J].
Aim to finish within 60 minutes. Hand back in under 200 words: the four verdicts, each error or missed use as one
exact statement, any slip against the rules, anything that still runs and where.
