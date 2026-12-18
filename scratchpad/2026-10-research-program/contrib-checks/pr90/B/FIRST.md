# PR 90, referee B: statement before reading the proof (written 2026-12-18, after reading only lines 1-40 of PROOF.md)

**Statement (i), my words.** For every integer m >= 10^9 with 5 not dividing m and m not = 2 (mod 4) (base b = m + 1),
for every digit 1 <= x <= m - 1 with g = gcd(m, x^2) >= 2: if J(x) >= ceil(m/10) or K(x) >= ceil(m/10) (J, K the low
and high ends of [C12], as defined in XII15 §0/§1), then there exist integers Q >= 1, A, tau with
Q*x^3 = g*m*A + tau, gcd(A, Q) = 1, and (g, Q, |tau|/g) one of the eleven triples (3,1,3), (4,1,2), (4,1,4), (4,2,4),
(7,1,7), (8,1,8), (9,1,3), (9,1,6), (9,2,3), (9,2,6), (9,3,3). (Equivalently the 11 classes (g;Q;|tau|) of XII15
Theorem S(a) with 5 not | m, m not = 2 mod 4.) Note: "in a class" is existential over (Q, A, tau); a digit may satisfy
the relation for several Q.

**Statement (ii).** (i) + PR 88 (unit digits have no long end for m >= 10^9; uses PR 84 for x near +-1 mod m/h) gives the
hypothesis of C12.59 for 10^9 <= m < 9*10^12, and C12.55 covers m >= 9*10^12; so no nice two-run number for m >= 10^9.

**What refutes (i).** One modulus m >= 10^9 of the admitted shape and one non-unit digit x not in the eleven classes
with an exact end >= ceil(m/10). Checking membership: for Q = 1..3 test whether Q*x^3 mod g*m is within +-g*t of 0
for the listed (Q, t) (with gcd(A, Q) = 1).

**Small exact tests.** Exact ends by my own digit code (b-adic low digits, long-division high digits), validated
against XII11 elines (1001 <= b <= 10^6) and direct rational arithmetic at small m. At m in [10^7, 10^10]: digits
with g in {3, 4, 7, 8, 9} satisfying Q x^3 = tau (mod g m) for small Q and tau just outside the list; neighbours of
class digits; x = m/g' +- c; random non-units. A refuted end costs about sqrt(m) steps; a true long end m/10 steps.

**Where I expect the weakness.** (1) The loss of a factor g at the constant term in the spaced lift: whether the
constant term's loss is the only loss (a spacing-g lift of a quadratic phase can also lose at frequencies that are
multiples of M/g...). (2) Thin margins of the ledger at m = 10^9 for g = 4 (two rows), and the box sizes Q0, t0:
a triple just outside the box but still resonant. (3) The progression step at g = 8, 9 (d = 27 for g = 9). (4) In the
synthesis: PR 84's size condition m >= 2048(h^2 + 2)^2 at each h used by PR 88 at m = 10^9.
