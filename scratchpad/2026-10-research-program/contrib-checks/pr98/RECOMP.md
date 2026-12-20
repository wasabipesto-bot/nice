# PR 98 (`contrib/lumen/phase-box/`, C12.67): third recomputation of the ledger of §5 and the inequality of §6

Started 2026-12-20 02:26 UTC (`date -u`). Working files: `contrib-checks/pr98/R/`. Runs: eventeo `~/research/recomp-pr98/`, one process at a time, `nice -n 15`.

## Verdict: THE LEDGER HOLDS

All 2,665 triples of §5 hold in rigorous arithmetic, and so does the separate inequality of §6 for the 2,666th. No case fails and none is undecided. My numbers agree with the contributor's table to within 2 ppm in every row. They also agree with the first recomputation (last section).

One finding, already reported by referee A: in §6 the stated reason "3(1/w′+1/a′)/8 < 6" is false; the value is 6.1086. The bound min(1, 6/B) still holds by a better multiplier, and the margin does not depend on it (details in §6 below).

## What I computed, and how

I derived the computation from `phase-box/PROOF.md` §§1–6 and `nonunit-box/PROOF.md` §§1, 4, 5 alone. I did not open, run or copy any contributed program or referee A's code. Every program is my own:

- `R/ia.py`: interval arithmetic on Fractions, rounded outward to 2⁻¹²⁸ after each product and quotient.
  - π comes from Machin's formula with alternating-series brackets, and is checked against 50 published digits.
  - |sin πx| comes from exact alternating Taylor partial sums at endpoints rounded outward, on [0, π/2].
  - Roots are directed integer k-th roots.
  - There is no floating point in any decision; floats appear only in printing.
- `R/rows.py`: the row constants, and `rem` = wa²/g − loss − base − axis − tail, from NB §1, §4 and §5 (x_j through 4096, blocks B = 32 and 64, the better per side). It also computes the caps of NB `cap.py` from NB (4), as described in NB §5.
- `R/off.c`: `off` from §1. For each triple, every unit u mod r (u = 0 when r = 1), and the 8,192 terms with Lj ≠ Ni:
  - factors at scale 2⁴⁰ with floor/ceil bounds;
  - √(K/Z₀) by exact 128-bit integer square roots;
  - lower and upper sums in unsigned 128-bit;
  - the maximum over u. Compiled with UBSan.
- `R/ledger.py`:
  - `line` from §4 (all the listed bounds, taking the least valid one per (i, D));
  - the assembly rem − off − line;
  - §6.
- `R/run_M.sh`: the same calculation with 16,000,000 replaced by a smaller M.

The margin interval is [rem_lo − off_hi − line_hi, rem_hi − off_lo − line_lo]. It encloses the exact value of the formulas with exact S, b₀, π and sines. Its width is below 2·10⁻¹⁰ throughout.

### Choices of reading

- **p₀ for even i.** I added p₀ = 10⁻⁹ undivided by g, which is conservative, as NOTES says the script does. The text has p₀/g. The difference is ≤ 10⁻⁹.
- **The caps.** They need μ of NB §5. I took μ from the NB table (millionths, rounded down) as the cited input of C12.66. I did not recompute NB's `joint` (§§2–3).
- **Searching the caps.** Exceptionality r²(L² + N²) < Z₀ is decided in exact rationals. Pairs with L or N above 64 are excluded by the two bounds of NB §5, which I verified. For speed, r above the least point where a bound nonincreasing in r (gcd(k, r) replaced by k) drops below μ is skipped. Every remaining r is tested exactly from the top down, with no monotonicity in gcd assumed.

## The case list

Each row's caps come from NB (4) with NB's μ. Every r from 1 to the cap is taken for each allowed (L, N); both signs of n are covered by the reflection.

| g,d | allowed (L,N): cap | triples |
|---|---|---:|
| 3,3 | (1,1):222 (1,2):96 (1,3):38 (1,4):3 (1,5):3 (1,6):6 (1,7):4 (2,1):24 (2,3):3 (3,1):4 (3,2):2 (4,1):1 | 406 |
| 4,4 | (1,1):260 (1,2):90 (1,3):6 (1,4):10 (1,5):10 (1,6):1 (2,1):32 (3,1):6 (3,2):2 (4,1):2 (5,1):1 | 420 |
| 4,8 | (1,1):340 (1,2):138 (1,3):12 (1,4):20 (1,5):19 (1,6):4 (1,7):1 (1,8):2 (2,1):60 (2,5):1 (3,1):14 (3,2):4 (4,1):5 (5,1):2 (6,1):1 | 623 |
| 7,7 | (1,1):210 (1,2):5 (1,3):18 (1,4):1 (2,1):27 (2,3):1 (3,1):6 (4,1):2 | 270 |
| 8,8 | (1,1):198 (1,2):30 (1,3):5 (1,4):2 (2,1):24 (3,1):6 (4,1):2 | 267 |
| 9,9 | (1,1):142 (1,2):32 (2,1):16 (3,1):3 (4,1):1 | 194 |
| 9,27 | (1,1):276 (1,2):100 (1,3):2 (1,4):3 (1,7):1 (1,8):1 (2,1):66 (3,1):20 (3,2):4 (4,1):8 (5,1):3 (6,1):1 (7,1):1 | 486 |

- **Total: 2,666.** The count agrees with the contributor's in every row, and the per-row maxima of r agree with the NB table (222, 260, 340, 210, 198, 142, 276).
- **Sensitivity to μ.** The closest exclusion is r = cap + 1 at (3,3)(1,6). There the right side of (4) is 1.4·10⁻⁵ below μ, so the list depends on NB's μ being right to about 14 ppm. Referee A reports that the caps proved by the pr96 referee are at or below these.

## Results at M = 16,000,000 (ppm; upward costs, margin as an interval)

The rem parts, comparable with the NB table:

| g,d | loss | base | axis | tail | rem |
|---|---:|---:|---:|---:|---:|
| 3,3 | 63.98 | 4001.83 | 41.83 | 1210.12 | 13682.24 |
| 4,4 | 93.51 | 3407.95 | 52.71 | 1103.29 | 14342.53 |
| 4,8 | 93.51 | 2409.79 | 147.02 | 1354.92 | 14994.76 |
| 7,7 | 194.98 | 2393.49 | 108.09 | 829.66 | 15473.77 |
| 8,8 | 236.58 | 2319.90 | 135.72 | 822.13 | 15485.66 |
| 9,9 | 284.30 | 2121.33 | 168.42 | 745.97 | 15679.98 |
| 9,27 | 284.30 | 1224.75 | 972.42 | 1032.39 | 15486.13 |

The worst triple in each row:

| g,d | worst (L,N,r) | off | line | margin | contributor |
|---|---|---:|---:|---|---:|
| 3,3 | (1,2,1) | 19.90 | 10640.20 | [3022.145, 3022.146] | 3021 |
| 4,4 | (1,1,1) | 23.43 | 13341.47 | [977.633, 977.633] | 976 |
| 4,8 | (1,1,4) | 484.91 | 13658.20 | [851.654, 851.655] | 850 |
| 7,7 | (1,1,210) | 2048.38 | 8903.62 | [4521.764, 4521.765] | 4521 |
| 8,8 | (1,1,189) | 1926.90 | 9147.15 | [4411.606, 4411.606] | 4410 |
| 9,9 | (3,1,2) | 510.97 | 8082.36 | [7086.658, 7086.658] | 7086 |
| 9,27 | (1,1,2) | 1037.53 | 13344.24 | [1104.363, 1104.363] | 1103 |

The worst triple in each row is the contributor's.

The tightest cases overall (the special triple excluded):

1. (4,8),(1,1,4): [.0008516541, .0008516542]
2. (4,4),(1,1,1): [.0009776328, .0009776328]
3. (4,8),(1,1,1): [.0010031323, .0010031324]
4. (9,27),(1,1,2): [.0011043634, .0011043634]
5. (9,27),(1,1,105): [.0012443731, .0012443732]
6. (9,27),(1,1,108): [.0015494143, .0015494144]

**The special triple (3,3),(1,1,1).** By the §5 inequality it fails, with margin −.0011536 (off 6.17 ppm, line 14829.70 ppm). This is consistent with the text's assignment of it to §6.

## §6 (g = d = 3, r = L = N = 1)

In exact intervals:

- S + 2√(18/M) = .00500808 < .005009;
- w′[(M/(600T₀))² + 6·.204/64] = .00141653 < .001417;
- w′a′/3 = .01164333;
- **margin [.0052187224, .0052187225]** (contributor: .0052187).

**The slip.** The text says 3(1/w′+1/a′)/8 < 6. In fact 3(1/w′+1/a′)/8 = 42675/6986 = 6.1086.

- The bound Σ_{|l|≥B} W ≤ 6/B holds anyway. For t ≥ 1, sinc(t) ≤ 1/(πt) ≤ 1/π, so the multiplier is ≥ 1 − 1/π. That gives the constant (1/w′+1/a′)/(4(1 − 1/π)) = 5.974.
- Even with 6.1086 in place of 6, the first cost is .00502720, and the margin is .0051996.

## Where the ledger first fails

I kept the same 2,666 triples and replaced 16,000,000 by M throughout rem, off and line (`R/run_M.sh`, logs `R/ledger_M*.log`):

| M | minimum margin |
|---|---|
| 12,500,000 | [+30.788, +30.788] ppm at (9,27),(1,1,90) |
| 12,400,000 | [−108.927, −108.927] ppm at (9,27),(1,1,90) |

So the ledger, with the triples fixed, first fails between 12.4·10⁶ and 12.5·10⁶.

The caps would also move with M through NB's μ. That is not recomputed here.

## Not recomputed

- NB's μ (its `joint`, §§2–3) is used as the cited input for the caps.
- No Lean.
- No reading of SL, TL or XII15 beyond what the text states.
- The proof itself was not re-refereed, beyond the sanity checks of the constants used: C ≥ 1/(π²a), p, p₀, the cap exclusion bounds, and the §6 slip.

## Against the first recomputation

Read after the numbers above were final (`CHECK-A.md`).

- **Triples.** Both computations have the same 2,666 triples, the same worst triple in every row, and (4,8),(1,1,4) as the global minimum.
- **Lower ends.** Referee A's lower ends exceed mine by 0.01–0.02 ppm in every row (for example 851.67 against 851.654 at the minimum). The difference sits in rem: A has 14994.77 against 14994.756; off and line agree to 0.01 ppm. A took rem from the pr96 referee's interval code, so the difference is between two implementations of NB's base/axis/tail with rounding or blocking details. It is far below any margin.
- **Upper ends.** A's upper ends are wider: [851.67, 957.52] against my [851.654, 851.655]. A's upper end evidently uses coarser lower bounds on the costs; the decision uses only the lower end.
- **§6.** A has .0052187, as I do. A reports the same §6 slip, 6.1086, and the same remedy, 1 − 1/π.
- **Caps.** I reproduce the contributor's caps exactly from NB's μ. A additionally compared them with the caps proved in pr96, and all of those are ≤.
- **Where the ledger first fails.** A gives +30.8 ppm at 12.5·10⁶ and a lower end of −108.9 ppm at 12.4·10⁶, both at (9,27),(1,1,90). Mine are +30.788 and −108.927 at the same triple: agreement.
- **Not reproduced.** A's §6-alone threshold, M ≈ 3.84·10⁶, is not reproduced here.

Finished 2026-12-20 02:40 UTC (`date -u`). Nothing of mine is left running on eventeo or ivory.
