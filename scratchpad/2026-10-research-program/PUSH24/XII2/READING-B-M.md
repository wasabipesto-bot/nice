# Second reading of `PUSH24/XII2/PROOF.md` (Theorem M): the referee's returned findings, recorded by the director

Recorded 2026-12-15 03:11 UTC. The referee (one Opus agent, alone; brief `PUSH24/BRIEF-READING.md`) reported that the harness
refused its write of `readB-M/FINDINGS-FIRST.md`, and that it therefore did not write this report by another route.
What follows is the text it returned, unedited. Its code and outputs are in `readB-M/` (`rb_*.py`, `rb_*.out`).
It also reports a process breach: the file reader returned the whole proof at once, so its statement-first notes
were not written blind.

---

**Verdict: PROVED AS STATED, given the two [C12] inputs.**

**Gaps:** none. Slips, all minor:
- Lemma N's low end leaves out one line: R/(Q·b^(j+1)) < b^−(j+1), so it does not change the digit.
- Lemma Q's wrap case gives at most 2 values, not 3 (only m above m−1); the bound still holds.
- The Corollary's u-range has up to 0.2M + 2√M + 16.8 integers; this is still < P.
- "Any base" tacitly assumes 4 | m.

**Recomputed or tested, all passing:**
- Every constant and case inequality, by hand.
- Lemma N against long division and b-adic digits.
- Lemmas 5, 7 and 8, the parity rule and the Corollary roots.
- Lemmas W and Q against true J and K: every 4 | m, b from 1,601 to 5,001, plus sampled windows at M ≥ 25,000.
- The 𝓔 tallies: 36,820 / 19,997 / 16,074 / 18.

**Not checked:** C12 itself; windows sampled, not exhaustive.

**Against `CHECK.md`:** agree. The v2 text already fixes its SLIPs 1–4.
