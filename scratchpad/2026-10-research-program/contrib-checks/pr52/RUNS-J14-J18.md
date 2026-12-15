# Pull request 52 (`mixed-bridge`): the end enumeration at j = 14 … 18, re-run here

Recorded by the research coordinator from the outputs on the compute host (2026-12-15, read 23:10–23:19 UTC).
Program: referee A's own (`contrib-checks/pr52/A/`, `ends52.c`: written from XII5 Lemmas 1–2; for every digit x with
gcd(x², m) ∈ {1, 4} both ends, and for gcd = 9 the high end, a window of length E = ⌈.0888m⌉ is certified by a
repeated value among its digits). `fails` = a window with no repeat; `capped` = undecided at the program's table size.

| j | m | windows | result |
|---|---|---|---|
| 14 | 19,131,876 | 27,634,932 | all certified (referee A) |
| 15 | 57,395,628 | 82,904,796 | all certified (referee A) |
| 16 | 172,186,884 | 248,714,388 | fails 0, capped 0; longest search 14,352,395 |
| 17 | 516,560,652 | 746,143,164 | fails 0, capped 0; longest search 43,052,239 |
| 18 | 1,549,681,956 | 2,238,429,492 | fails 0, capped 2 at the default table (2²⁷ entries) |

The two windows left undecided at j = 18 (high ends, digits x = 1,291,401,627 and 1,291,401,633, gcd 9) were re-run
by the coordinator with the same program and the table doubled to 2²⁸ entries (no other change): both certified,
after 129,153,081 and 129,160,337 digits (the contribution reports searches up to about 129 million at j = 18). So
every window is certified at every j = 14 … 18.

Independently, referee B's own all-digit computation of the exact ends at j = 14 (a different program and a
different criterion: `contrib-checks/pr52/B/c14.out`) gives max J = 1,034,482 and max K = 1,595,205, with
max J + max K = 2,629,687 < L = 3,826,376: no nice two-run number in base 4·3¹⁴ + 1, without the contribution's §7.
