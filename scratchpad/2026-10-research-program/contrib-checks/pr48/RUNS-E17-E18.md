# Pull request 48 (`ternary-ends`): the exhaustive step at e = 17 and e = 18, re-run here

Recorded by the research coordinator from the outputs on the compute host (2026-12-15, read 15:08 and 15:39 UTC).
The program is referee B's own (`contrib-checks/pr48/B/`, `ends_long.c`: written from the mathematics, checked by
that referee against exact long division at small e and against the full run at e = 16). It examines both ends for
units and the high end for digits divisible by 3 exactly once, as the contribution's step does.

| e | m | windows | result |
|---|---|---|---|
| 17 | 129,140,163 | 200,884,698 (low 86,093,442; high 114,791,256) | every window certified; longest search 2,351,268 cube digits |
| 18 | 387,420,489 | 602,654,094 (low 258,280,326; high 344,373,768) | 602,654,090 certified within the program's cap of 5,000,000 cube digits; 4 windows undecided at that cap |

The four windows left undecided at e = 18 (all high ends, digits divisible by 3 exactly once): x = 1,861,608;
131,001,771; 256,418,718; 385,558,881. The coordinator re-ran exactly these four with the same program and the cap
raised to 40,000,000 (hash table 2²⁶; no other change): all four are certified, after 9,043,096; 8,135,439;
9,040,968 and 5,846,751 cube digits. So every one of the 602,654,094 windows at e = 18 is certified.

Agreement with the contribution's own table: the window counts are equal at both exponents (200,884,698 and
602,654,094); the longest search here is the contribution's "largest probe count" plus 2 at both exponents
(2,351,266 + 2 and 9,043,094 + 2), the same offset referee B found at e = 16 (its program counts two leading
positions that the contributed program skips).

So the computed part of pull request 48 is confirmed by independent programs at e = 16 (two programs), e = 17 and
e = 18 (one program).
