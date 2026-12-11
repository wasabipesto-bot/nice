# C10U notes (prover, 2026-12-11 15:08 UTC)

**Complete.** `PROOF.md` §§0–11 and Appendices A, B (14,700 words); `check.py` exits 0 in 34 s (`check_out.txt`,
"ALL OK"). No source error changes any theorem. The section order is the brief's; nothing had to move.

**Departures from the sources and slips found** (file, line):
1. `C10D/PROOF.md` l.354: "b²/(b² − 1) ≤ 1 + 10^{−100}" is stated with no reason; it does not follow from ln b ≥ 40
   (that gives only 1 + 2·10^{−35}). It is true because x₀(g) > 151. Here: Lemma 7.4(b), b² − 1 ≥ 10^{131}.
2. `C10D/PROOF.md` l.388 (and l.220): "x₀(g) ≥ 151" is read off the table (d ≤ 6) but used for every d. Proved here
   for every g ≥ 10 (Lemma 7.4(a): φ_g ≤ φ₁₀ and φ₁₀(151) = −0.30 < 0).
3. `C10D/PROOF.md` l.356: "(it is 1.0234·10^{−4})": the value is 1.0233…·10^{−4}; the bound 1.03·10^{−4} stands.
4. `C10/PROOF.md` l.245: "C_π⁺ contains at most 2" rationals: it contains at most one (length < 1/Q²); the
   constant 4 is kept.
5. Known slips the brief named, handled: "decreasing for x ≥ 4" → x > 7 for the D_b bound (§10.2), only x ≥ 151 used;
   1.140624·10¹² written as such and rounded up to 1.141·10¹²; S3 §8.5's 6b²/(b² − 1) ≤ 6.0000001 and 0.21/w ≤
   0.01w^{−0.6534001} restated with their hypotheses (b² ≥ 6·10⁷ + 1; w ≥ 6528.7, so w ≥ 6600 suffices) in §9.4.
6. Consolidation choices: one D (AB's D_b; the prime-power value is D₁); D − K₁ − K₂ ≥ 9 (D: ≥ 7). The Gaussian form
   after Theorem C adds |r′| ≤ 0.21w^{−0.3466}, a one-line consequence of §9.4 (not in the sources).
7. My own slip, caught by check.py and fixed: §10.2 first justified ⌈c₁L⌉ ≤ 48.4x² by "1 ≤ 0.1x²", which gives
   48.402; replaced by 1 ≤ x²/22801.

**Doubtful points, most doubtful first.**
1. Theorem A's constants cannot be tested at reachable M; check.py verifies only the exponent arithmetic of every
   step (exact) and Lemma 1.2 on random instances. The induction is the load-bearing part of the whole result.
2. §0.6's description of Drmota–Mauduit–Rivat Problem 2 is taken from the brief; I could not consult the paper (no web).
3. Lemma 8.1(b) interchanges the double series of log(sin πz/(πz)) by absolute convergence (stated, not expanded).
