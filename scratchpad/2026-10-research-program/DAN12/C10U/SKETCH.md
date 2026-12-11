# C10U: one self-contained proof of the digit-sum theorem (opened 2026-12-11 14:46 UTC, at the user's word: "Continue that work now until the final self-contained proof and statement is complete")

**Why.** The theorem (every degree, every integer polynomial, every integer base above a threshold) is proved,
but across seven files written on seven days, each citing the earlier ones "unchanged" or "with these
replacements": `../C10/PROOF.md`, `../C10S/PROOF.md`, `../C10S3/PROOF.md`, `PROOF-PRIMES.md`, `PROOF-NX.md`,
`../C10D/PROOF.md`, `PROOF-ALLBASES.md` (34,000 words). Each layer was audited, but an audit of "what the earlier
file really uses" is exactly the kind of step that hides errors. A human expert or a formaliser needs one
document with every lemma stated once, in its final generality, with its final constants, and proved.

**What is written.** `C10U/PROOF.md`: Theorem A (the inverse theorem for the top coefficient), Theorem B (the
local limit theorem on an interval), Theorem C (all 0 ≤ n < m in a fixed base: the final statement). Nothing is
cited except a short list of classical facts stated precisely in an appendix.

**Rules fixed before the work.**
1. No new mathematics and no re-tuning of constants: this is a consolidation. A statement may only change if a
   source turns out to be wrong; every such case is recorded with the line.
2. Done means: (a) my own line-by-line reading; (b) two independent checkers who see ONLY the unified document
   (not the seven sources): any step they cannot verify from the document alone is a gap; (c) one outside
   referee on the same text; (d) every repair applied and the checks re-run; the first version kept.
3. If the consolidation exposes an error in a source that changes the theorem, stop and report that first.
