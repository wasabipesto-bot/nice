# Second reading of `PROOF4.md` (MixGF): the referee's returned findings, recorded by the director

Recorded 2026-12-15 02:57 UTC. The referee (one Opus agent, alone; brief `PUSH24/BRIEF-READING.md`) reported that the harness
refused its writes of `FINDINGS-FIRST.md`, of this report and of its plan line ("subagents return findings as text"),
and refused its read of the earlier report `CHECK4.md`; it did not try another route. What follows is the text it
returned, unedited. **There is therefore no comparison with the earlier report, and no findings-first file.** The
referee's scripts are in `readB-M4/`.

---

**Verdict: PROVED AS STATED.** MixGF (12 | m, 9 ∤ m, nice mixed G3–F two-run root ⇒ m = 3·2^f), given [C12], PROOF3
(P_τ…W_τ, G3W, T3, Q3) and Lemma N. I found no gap.

**One slip, which does not affect the result:** in the T3 section, the step "w ≤ 6.001/H" needs M₃ ≥ 2,000, but the
lemma's own hypotheses allow M₃ ≥ 1,775. The conclusion w ≤ 0.2401 still holds for M₃ ≥ 800, and the theorem only uses
M₃ > 333,333.

**What I recomputed with my own code:**
- Every inequality in Lemma F3, G3W(c), the T3 section and the case analysis, by hand.
- An independent census of all 50,000 bases with 100,001 < b ≤ 10⁶: the same 3 bases stay open, all with m = 3·2^f.
- The same census for 10⁶ < b ≤ 1.9·10⁶: the only open base is 1,572,865 = 3·2¹⁹ + 1.
- The F3 and G3W(c) walls and their collisions, and true J and K against the bounds, in 261 bases to 13,000 plus 18
  bases from 10⁵ to 10⁶. There were no violations; the largest run/bound was 0.962.
- End-passing pairs to b = 9,001: the same bases as the kill test (13, 25, 49, 97, 133). I count 39 pairs where it
  says 37, probably a different K convention for tiny L. The kill test is not part of the proof.

**Not done:** [C12] and Lemma T were taken as cited. No comparison with the earlier report (see above).
