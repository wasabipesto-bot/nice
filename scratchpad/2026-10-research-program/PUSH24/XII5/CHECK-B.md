# Second reading of `PUSH24/XII5/PROOF.md`: the referee's returned findings, recorded by the director

Recorded 2026-12-15 03:16 UTC. The referee (one Opus agent, alone; brief `PUSH24/BRIEF-READING.md`) reported that the harness
refused its write of `checkB/FINDINGS-FIRST.md`, and that it therefore did not attempt this report. What follows is
the text it returned, unedited. It read `CHECK.md` only after its findings were complete. Its scripts are in
`checkB/`.

---

**Verdict: PROVED, WITH THE GAPS FILLED** (Theorem C and Corollaries P, P′ and E), for the current version of
`PROOF.md` with the post-check repairs.

**Slips and gap:**
- **H rounded down (slip).** The table gives H(1/14) = 93.96, but the value is 93.9621; H(1/20) = 160.60, but the
  value is 160.6003. H is an upper bound, so it should read 93.97 and 160.61. The corollaries do not use these two
  values.
- **P′ monotonicity (gap).** "Increasing in m" is not immediate because of the +ρ̄ term. It holds because
  2M̄ > 1 + 2/b; the argument stands.
- **Lemma 2 (cosmetic).** At E = 7 or 8, the K ≥ 7 convention breaks it. Not relevant at m ≥ 10⁶.

**Checked with my own code:**
- Every constant exactly: B₁, R, δ, u, G, D, the 8D² and G² conditions, and the P′ thresholds.
- The lemmas on exact data: Lemma 1/N, the F transform and ε_b, Lemma 7, Lemma 8, and the Lemma 9 subgroup identity
  and mass bound.
- The Lemma 4–8 chain on 54 real ends.
- On eventeo: the whole prime base m = 1,016,263 has no end ≥ m/30; in 40 bases at B₁(1/8), x = m − 2 has
  K = m/8 + 6.5 and satisfies the conclusion.

**Not checked:** the §7 example and survey, the §8 closure table, and [C12]/[N].

**Against `CHECK.md`:** we agree. Its two slips are already repaired in the current text; it missed the H rounding.
