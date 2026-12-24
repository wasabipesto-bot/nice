# P4-TBA: the open averaged statement (TBA) of the single-label line (report of assignment PA, wave 3)

*Prover agent of this program, working alone (assignment PA of `W3/BRIEF.md`). Nothing here is refereed. Labels:
**[P]** proved here; **[C]** computed (program, range); **[J]** judgement; **[L]** taken from elsewhere, not re-proved.
Working files: `W3/pa/`.*

## State and next step

- 2026-12-24 04:02 UTC: started. Read in full: `W3/BRIEF.md`, `TOOLS/IVORY-RULES.md`, `W2/P4-SINGLE-LABELS.md`,
  `W2/P4T-TOP-BAND.md`, `W2/REFEREE-P4T.md`, `W2/P4T2-BAND-JOINT.md`, `W2/REFEREE-P4T2.md`.
- Nothing proved yet. Nothing runs anywhere (no process started on ivory, the M4 or eventeo).
- **Next step:** read line E's proof of E1 (`PUSH24/E/PROOF.md` §4: Lemma P, Res⁺, Proposition X; es_chain in
  `LEAN610/BLUEPRINT-6.md` §4) with one question: for a frequency vector that contains band positions, the
  integrality step fails for a given top block H only when a certain multiple of H is close to a lattice; is the set
  of such top blocks H small (an exceptional set of TOP blocks, next to line E's exceptional set of LOW parts)? If
  yes, route 1 below.
- **Route 1 (planned, not yet examined):** "E1 with r marked band positions outside an exceptional set of top
  blocks", then a recursion on the number of marked band positions: Pr(E ∧ marks) ≤ Pr(marks ∧ middle count) +
  Σ over one more mark; this turns (TBA) into (i) the marked E1 and (ii) an exponential-moment bound for the number
  of J-hits in the band jointly with one digit (the band's own law, no E).
