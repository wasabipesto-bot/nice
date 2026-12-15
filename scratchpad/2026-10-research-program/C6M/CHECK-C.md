# Third reading of `C6M/PROOF.md`: the referee's returned findings, recorded by the director

Recorded 2026-12-15 03:02 UTC. The referee (one Opus agent, alone; brief `PUSH24/BRIEF-READING.md`) reported that the harness
declined its writes of `FINDINGS-FIRST.md` and of this report, and declined its read of `CHECK.md`; it did not try
another route and did not open `CHECK-B.md`. What follows is the text it returned, unedited. **There is therefore no
"Against the earlier reports" section and no findings-first file.** The referee's scripts and outputs are in
`checkC/`.

---

**Verdict: PROVED AS STATED.**

**Gaps:** none found. I checked every lemma, 1.1 to 9.1, by hand: the five digit strings, the carry rules (including
u = p − 2 in the middle string), the vertex form, the injectivity ranges in both cases A and B, the counting identity,
Gauss and Wiener bounds, the regions of Lemma 7.2, T(ι), and the tail for k > 1000.

**Weil citation:** it is stated in the P¹ form with bound (m − 2 + Σdᵢ)√p and pole orders below p. That is the correct
statement, and it agrees with the Cochrane–Pinner affine form. Its hypotheses hold, and all pole cases on the conic are
handled. My exhaustive sums at p = 23, 31, 47 peak at 3.70√p, under the cited 4√p.

**Small cases, all reproduced with my own code:**
- k = 13, 17, 19 by big integers: D = 6152, 98670, 394647.
- k = 31 by direct formulas on eventeo, no recurrences: 1,616,808,717 ≥ 3b/4.
- Lemma 8.1 checked against the direct sum at 39 values of q, Lemma 8.2's coefficients match exactly, and the error
  budget is 1.2692 at k = 57.

**Slip:** π/(4(6 − π²/4)) = 0.22233, not 0.22231 as written. It does not affect anything.

**Not done:** no comparison with the earlier reports (see above); the proof's top note says they found no gap.
