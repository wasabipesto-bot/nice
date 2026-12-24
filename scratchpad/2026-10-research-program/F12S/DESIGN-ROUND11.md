# F12S, round 11: blueprint for the field `c12_34` (base 8P + 1)

The package `F12S/conj12s/` is a Lean check of the ASSEMBLY of the written proof of conjecture 12 from named
hypotheses. **It is not a Lean proof of conjecture 12**, and no milestone of this round may be described as one.

## State and next step

(Kept current; the newest entry is first. Clock times are from `date -u` in the call that wrote them.)

- 2026-12-24 04:04 UTC: BOTH TEXTS READ IN FULL (eight-bridge = EB, cofactor-eight = E8), plus eight-24 (T24) §§1–3, which EB
  cites for its counting lemma and square coordinates. **First finding: the round is much larger than the
  director's 20 legs.** EB is a statement about PAIRS and cites, beyond the round-10 layer: (i) XII14 Corollary
  8(a) (every end ≤ P + 1029; in XII14 it rests on XII5 Theorem C and Lemma W); (ii) XII14 Corollary 8(b) (no nice
  word with both digits in 𝒦₈; it rests on XII8 Corollary 4, i.e. Theorem 3 with two double-precision
  computations, and on XII2 Theorem M2, 6,078 words); (iii) XII8 Theorem 2 (the middle certificate) for the two
  designated segments X₁, X₇ in BOTH orientations with the square window of the LONGER end; (iv) T24 §1 (a
  counting lemma modulo 2P with a parity frequency) and EB §3's perturbed weight; (v) XII2 Lemma 5 in its full
  form 2·v₂(n) = v₂(m) − 1 (round 10's Z1 has only "v₂(m) odd", useless at m = 8P); (vi) cross-end distinctness
  (a square digit of one end against a cube digit of the other), which `Next.c12_0_holds` does not give.
  Working plan for (i) and (ii), to be verified before freezing: (i) for m = 8P follows inside the round from the
  round's own end relation plus XII14 Lemma W (no Theorem C); (ii) is used by EB only in §2.3 alternative 2 when
  both ends have Q = 2, and there the text's own parity argument of alternative 1 (h, h′ odd; σ = +1 gives a = c,
  σ = −1 gives c = m − a and h′ even) closes the case without the citation: a DEVIATION FROM THE TEXT'S ROUTE,
  not a repair of a gap; to be tested by script and stated plainly.
  **Next step:** read XII14 §2 (Lemma W), XII8 §§1–4 (Theorem 2), the Lean of rounds 8 and 10 (what is general
  enough to reuse: `CrossWin`, `middle_runs`, `cert1`'s internals, `lemma8`, `lemmaR`), then Part 1's table.
- 2026-12-24 04:03 UTC: design file created. Read so far: the designers' brief, `TOOLS/IVORY-RULES.md`,
  `DESIGN-ROUND10.md` with Amendment 1, `BRIEF-LEG10.md`, `r10-work/AUDIT-R10.md` (both phases),
  `r10-work/MANIFEST-R10.txt`, the head of `conj12s/README.md`. **Next step:** the rest of the README, then the
  two texts (`eight-bridge/PROOF.md`, `cofactor-eight/PROOF.md`) in full, then the step table (Part 1).
  Nothing compiled yet; nothing of mine runs anywhere.
