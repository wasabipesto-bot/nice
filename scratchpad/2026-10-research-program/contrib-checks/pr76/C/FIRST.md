# Referee C (third reading), PR 76 chain at 9e12 and reduction C12.59: first notes (before the proofs)

Statements read: C12.54 (classification from M = 9e12), C12.55 (synthesis, conditional), C12.56/57 (class-conditional
window bounds m/12, 49m/500), C12.59 (reduction for 1.6e7 < m < 9e12).
- Refuting the chain: a base m >= 9e12 with a nice [a]^u[c]^v; the longer run's digit then has an end >= ceil(m/10).
  Leaves (from pr72/CHECK-C.md): 0 Prop V; 1 units; 2 classification; 3 H > 10,560 (L0, L', [C3..C9]); 4 H = 1 rows;
  5 g = 9 (R >= 7000H, new); 6 (4;2;16) at the bar m/10 with sqrt(m) = 3e6 (new size); 7 m = 7*2^i, i >= 41 (new rows).
- Threshold-dependent pieces to recheck at 9e12: resultant bounds (4) J^3 Q^3 |tau| (tau^2 + Q^2 g^3) < M for every
  zero-mode row (largest: g = 3, J = 47); R >= 7000H <=> m >= 63000 H^2 at H = 10,560; Hit's 512C <= D; the
  (4;2;16) sweep sizes (9*98/N at N = 3e6); 7*2^40 < 9e12 <= 7*2^41; the tightest ledger lines (rank formula (1)).
- Reduction: weakest points expected in coverage (a shape m that is neither in a class-conditional hypothesis nor in
  an exception closed by a whole-base result in range), in the K bound (+5), and in the class list (5 + 6 = 11?).
- Controls: m1 = 7*2^41, m2 = 9*9919*2^27 (7000H <= R < 50000H: the new g = 9 regime), m3 generic.
