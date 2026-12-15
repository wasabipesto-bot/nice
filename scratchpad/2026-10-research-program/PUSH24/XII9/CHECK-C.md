# Third reading of `PUSH24/XII9/PROOF.md`: the referee's returned findings, recorded by the director

Recorded 2026-12-15 03:13 UTC. The referee (one Opus agent, alone; brief `PUSH24/BRIEF-READING.md`) reported that the harness
refused its writes of `FINDINGS-FIRST.md` and of this report, and refused its read of `CHECK.md`; it did not try
another route. What follows is the text it returned, unedited. **There is therefore no comparison with the two
earlier reports and no findings-first file.** The referee's scripts are in `checkC/`.

---

**Verdict:** Theorem W, Proposition A, Theorem 4 and Corollary 5 hold as stated. I found no gap and no slip.

**What I checked:**
- **Proof steps:** I re-derived every line of Lemmas 1–6 and W1–W6 and the proof of Theorem 4 (W1 parity, the sweep
  Θ(w), the W5 constants, the j = ±18 tail 3π²/(4b³), the 7/18000 margin giving m > 9,772).
- **Cited inputs:** XII-8 Corollary 4 and Lemma 2(c) are quoted exactly, and their hypotheses are met (M prime, a ≠ c,
  m ∤ a²).
- **Computation T:** I recomputed it with my own code (`checkC/tabC.py`). The 17 + 78 classes, all S values,
  Ē₉ = 0.112237, Ē₁ = 0.336711, the cuts 150 and 4,067, and the largest Theorem-W value 508,322.3 at (7; 2) all match.
  Smallest margins: (8; 55) is 0.0013 below the cut, (10; 1) is 0.015 below.
- **Theorem W:** I tested it on exact cube digits (G = 3, 5, 9; M up to 22,501; q ∈ {1, 3, 5, 7, …}). There were no
  violations, and the worst run was 0.979 of the bound.
- **Corollary 5:** my own C prober, validated against big-integer expansions on 398 digits, re-ran 30 of the 55,010
  bases by brute-force class enumeration. Digit counts matched `rd/` exactly, and no digit of ℛ(m) reached the cut.
  Their `rd/` output covers every prime once with the right cut.

**Not checked:** 54,980 bases of Corollary 5, and the cited inputs [X7.1], [X5.n] and [C12].
