# Pull request 56 (`nine-bridge`): the finite computation at every exponent i = 21 … 57, re-run here

Recorded by the research coordinator from the outputs on the compute host (2026-12-15, read 23:10–23:18 UTC).
Program: referee A's own (`contrib-checks/pr56/A/check56.py`, mode `dispose`: it generates the necessary list of
§§1–3 for the exponent from the congruences, and for every listed digit except m − 3 looks for a certificate for
each end: a repeated digit inside the window of length E = ⌈.0888m⌉). Run by referee A at i = 21, 26, 27, 30, 44,
57, by the coordinator (the same file, unchanged) at the other 31 exponents; referee B ran its own, independent
generator and certifier at i = 21, 30, 44, 57 with the same counts.

| i | listed digits | ends without a certificate from this search |
|---|---|---|
| 21 | 425,595 | 0 |
| 22, 23 | 425,599 each | 0 |
| 24 | 425,599 | 1: (x = 95,330,529, high) |
| 25 | 425,599 | 3: (141,247,209, high), (145,776,939, low), (299,440,263, low) |
| 26 | 425,599 | 6: (14,124,543, low), (78,423,387, high), (140,407,989, low), (261,466,023, high), (267,495,657, high), (576,515,985, high) |
| 27 … 57 | 5,291 each | 0 |

Digits disposed of in all: 425,594 + 5 × 425,598 + 31 × 5,290 = 2,717,574, the contribution's own number.

The ten ends for which this program's search found no certificate are not long ends: the coordinator computed
their exact lengths with referee B's exact-ends program (`contrib-checks/pr56/B/`, `ends9.c`: exact long division
from the definitions, no digit formula). At all ten digits both ends are at most 45,816 digits long, under
0.0002·m, against E ≈ 0.0888·m (for example at i = 24, x = 95,330,529: J = 2,436, K = 21,914, E = 13,408,352). The
program's certificate search simply stops earlier than the contribution's on these.

So at every exponent 21 ≤ i ≤ 57 every listed digit except m − 3 has both ends below E, as the contribution states.
