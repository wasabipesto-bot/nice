# Brief N10: the assembly at b = 2ℓ (on paper, does existence now rest on the sparse comparison alone?)

Written by the director, 2026-12-26. You were the referee of N8 (`Z12/N8-REFEREE.md`) and continue from it, now as an
author: your result will be checked by somebody else. The rules of `Z12/BRIEF-N8-REFEREE.md` bind you unchanged
(`TOOLS/IVORY-RULES.md`; the rules of `W3/BRIEF.md`; every Python run on ivory under `timeout 20` and only if it
finishes in a few seconds, anything larger on the M4 in `~/claude/n10/`; the licence rule; no Lean; eventeo stays
off; the public working copy read-only; labels [P], [C], [J], [L]; an action the harness declines is not done by
another route).

## Where the record stands

For b = 2ℓ (ℓ an odd prime) the record has: Z12.9 (`Z12/N6-NOT-PRIME-POWERS.md` with its referee: a table of 27
rows, every use of "b is a power of one prime", classes (a) 13, (b) 4, (c) 1, (d) 9; the sparse bridge needs a new
argument); Z12.10 (`Z12/N7-CONSUMERS.md` with its referee: seven of the (d) rows restated with the prime ℓ alone);
Z12.11 (`Z12/N8-LOW-TRANSFER.md` with your report: the low transfer replaced by a weighted bound). Your own report
names two things nobody examined at b = 2ℓ: `high_law` (which supplies `HighLaw`) and `decouple_relative` with its
family hypothesis. Nobody has put the pieces together.

## The assignment

**The question:** is it true, on paper and at the level of checking each piece has, that for every sufficiently
large admissible b = 2ℓ the existence theorem follows from ONE open statement, the sparse comparison (`BridgeInput`
at b = 2ℓ, written out in N6 §0)? Or is there a further step that is open or false?

1. **The chain.** From the port's final theorem down (the patch and the closure tables `Z12/N3-CLOSURE.md`,
   `Z12/n3/n3-direct.tsv`; the port log `Z12/N5-PORT-LOG.md` lists the interface): the places where the hypothesis
   "b is a power of a prime" enters (N6 names four sites: `clear_dyadic`; `Low.eventual_exterior`; `Core.band`;
   `UpperLayout.upper_estimate`) and, for each site, the complete list of statements below it that use the
   hypothesis, matched to N6's rows. A declaration in the closure that uses the hypothesis and matches no row is a
   finding: classify it as N6 did (true as it stands / true with a changed constant / needs an argument / false at
   b = 2ℓ), with a proof or an exact counterexample.
2. **The two unexamined pieces.** `high_law` and `decouple_relative`: what each states, what it takes from the
   family hypothesis and through which lemmas, and whether those are among N6's rows. Decide each at b = 2ℓ with a
   proof, a restated step with its cost, or the exact open statement. Does `HighLaw g 1152 t` at b = 2ℓ follow from
   the sparse comparison and rows already handled, or does it need something else?
3. **The one (c) row and the (a), (b) rows.** For the (c) row: is its different argument written and proved in
   N6, and did the referee check it? For the 17 rows of classes (a) and (b): which were proved in N6 [P], which
   were spot-checked by N6's referee (it names them), which rest on the author's reading alone. Do not re-prove
   them all: list the level of each, and re-check the three you judge most likely to hide a use of one prime.
4. **The result.** One table: every step of the existence proof that touches the family hypothesis, with its
   status at b = 2ℓ (compiled and base-general / true as stated / restated on paper, by which entry, checked by
   whom / open / false) and one line of evidence. Then the conditional statement the record may make, with every
   hypothesis and qualifier, in the form "for b = 2ℓ ≥ N with ℓ ≢ 3 (mod 5): IF (the open statements, exactly) THEN
   a nice number exists, on paper, given (the cited inputs); not compiled", OR the list of what prevents such a
   statement. Admissibility and thresholds (N6.0; ℓ > 2^(701/29); b ≥ 2^8192; the bridge's own ranges) belong in it.
   A wrong "it all follows" is the error to avoid: an honest list of unread parts is expected.

**Kill criterion:** a step on the path that is false at b = 2ℓ with no restatement serving its consumer, or a
second open statement besides the sparse comparison. Either is a result: state it exactly.

## Report and hand back

Report `Z12/N10-ASSEMBLY.md` (at most 350 lines; "State and next step" on top, kept current from your first twenty
minutes; then "0. Result in brief", limits first), working files `Z12/n10/` (your own programs and outputs only).
Aim to finish within 60 minutes. Hand back in under 200 words: the answer (one open statement, or more: each
exactly); the counts by status; what is [P], [C], [L], [J]; what was not read; any slip; anything that still runs.
