# Third reading of `PUSH24/XII10/PROOF.md`: the referee's returned findings, recorded by the director

Recorded 2026-12-15 03:11 UTC. The referee (one Opus agent, alone; brief `PUSH24/BRIEF-READING.md`) reported that the harness
refused its writes of `FINDINGS-FIRST.md` and of this report, and refused its reads of `CHECK.md` and
`CHECK-B.md`; it did not try another route. What follows is the text it returned, unedited. **There is therefore no
comparison with the two earlier reports and no findings-first file.** The referee's scripts are in `checkC/`.

---

**Verdict: PROVED AS STATED.** Theorem C holds for prime M ≥ 4,775,437. Together with the bridge, which I re-ran, and
XII-9 Corollary 5, the result is: no nice two-run number for b = 9M + 1 with M prime ≥ 10⁶. I found no gaps and no
slips beyond the four corrections already listed at the top of the proof, and I confirm (1) and (3) of those.

**Checked by reading:** Lemmas 1–4 line by line (every carry case of Lemma 3), Proposition 5, Lemmas 6, 7, 9, Theorem
1w, Corollary W, and Theorem D (its integrality step and the 4,775,436 sum). Lemma 8 I read line by line except the
fourth-difference step of 8(d), which I only tested numerically. Theorem C's chain, with the XII-8 Theorem 2 and
Lemma 5 hypotheses, holds.

**Recomputed with my own code:**
- The class lists at M₀ = 1,777,778 are identical.
- Every Theorem A constant matches; (★) holds at M_A and fails at M_A − 1.
- Theorem B totals: 0.46518 at most.
- Theorem D bounds: 0.41011; the family bound 0.27403 is valid (true value about 0.2745).
- All of Computation X matches: 129,152 integers, 30,213 entries, 25,037 primes, 150,870 digits, 301,740 digit-ends.
  Every digit-end has a collision checked against the digit definitions.
- Completeness on 250 primes: 0 mismatches.
- The whole bridge: 200,353 primes, 400,526 digits, 0 undecided.
- Exact tests of Lemmas 1, 1′ and 3 at small M passed.

**Not checked:** the XII-9 Corollary 5 computation; the proofs inside [X7.R], [X5.x] and XII-8; the fourth-difference
step of Lemma 8(d) beyond numerical tests.
