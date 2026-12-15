Working notes, referee A, PR 56 (filled into CHECK-A.md at the end).
- numerics.py / numerics.out: all constants of sections 1-3 at i = 21, 22, 26, 27, 57; 7 FAIL lines are the
  expected failures of the i >= 27 short reflection at i = 21, 22 (and the 7.1 form at 26).
- brute_list.c (eventeo): direct test of every x at i = 21: 425595 listed (row1 990, row2 4119, row3 (3) 182,
  row3 (6)-only 420304), hash 17709538933432486782.
- check56.py gen 21: same count and hash (bit lifting + CRT). gen 57: 5291.
- selftest: label formulas vs long division / b-adic division at m = 72, 144, 288, all x, 30 digits: 0 mismatches.
