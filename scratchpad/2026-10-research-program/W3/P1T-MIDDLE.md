# Conjecture T beyond the cap method (wave 3, assignment PT)

*One agent of this program, working alone. Started 2026-12-24 03:58:49 UTC (`date -u`). Working files `W3/pt/`.
Labels: [P] proved here, [C] computed (program and range), [J] judgement, [L] a lead from elsewhere not re-proved.
Cites "P1T" = `W2/P1-CONJECTURE-T.md`, "ALL" = `W2/P1T-ALL-LEVELS.md`, "HIGH" = `W2/P1T-HIGH-LEVELS.md`,
"P1C" = `W2/P1-COMPOSITE.md`.*

## State and next step

(Kept current; a resumed agent continues from here.)

- 04:01 UTC: reading done (brief, IVORY-RULES, P1T, ALL, HIGH, P1C, both referee reports, TB.1/TB.2 entries).
  Nothing proved yet. Nothing runs anywhere (no remote process started).
- Candidate routes being examined (none tested yet):
  1. **Tiny residual.** After P1T Theorem C the only classes not good are R_i (2-adic valuation ≥ (i − 1)/2), which
     is heuristically a share ≈ 2^(−i/2) of the even nodes. At middle levels the deficit of R_i is at most 2i·|R_i|;
     it would be paid by ANY surplus of the good classes of size ≥ 2i·2^(−i/2) per node. Needs: (a) an upper bound
     for |R_i| against the number of nodes of a good class; (b) a lower bound for the surplus of a good class.
  2. A potential function on the signed parity imbalance of the letters (deficit nodes push their children towards
     balance).
- Next step: exact counts at b = 10, 14, 22, 26 of |R_i|/T_i and of the surplus of the unit class and of the good
  even classes per level, to see whether route 1's two inequalities hold with room.

## Remote processes

None started.
