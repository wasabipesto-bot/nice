# REP.2 counter: notes (2026-11-30, 05:44–06:15 UTC)

Counts only; no interpretation.

## What was built

- `src/count.c`: the counter. C11 with `unsigned __int128`. For each n in the class it keeps n², n³ and the
  differences d2 = 2n+1, d3 = 3n²+3n+1, e3 = 6n+6 as little-endian base-b digit arrays and steps n → n+1 by
  digit additions with carry (sq += d2, d2 += 2, cu += d3, d3 += e3, e3 += 6). K = popcount of the OR of
  `1 << digit` over all digits of n² and n³. Work is split into chunks of 2²² n (atomic chunk counter, pthreads).
  Built-in checks (any failure aborts): every chunk is initialised from exact 128-bit values and, at its last n,
  the digit arrays and K are compared with an exact 128-bit conversion (every chunk is verified; the count of
  verified chunks must equal the number of chunks); a carry out of any array is fatal; len(n²)+len(n³) = T at both
  ends of the range and, in `hist` mode, not at n_lo−1 or n_hi (T(n) is nondecreasing in n, so each class is one
  maximal interval); n_hi³ < 2¹²⁶ asserted with overflow-checked multiplication; histogram total must equal N.
  `hist` prints the histogram plus every n with K ≥ b−4 (candidates for extreme.csv); `dump` writes one byte K per
  n through the same chunk code (single thread).
- `src/slow.py`: independent reference in Python integers (repeated `divmod`, `len(set(digits))`). It also derives
  the ranges: `exposure.length_range` pieces are merged (they were always contiguous) and checked against an
  independent bisection on the monotone length function, plus direct length checks at both ends and just outside;
  asserts n_hi³ < 2¹²⁸. Output: `ranges_all.csv` (bases 10–36, T = b−1, b, b+1).
- `src/crosscheck.sh` (counter dump vs slow.py on every n of a window), `src/pick_windows.py` (random windows,
  recorded seed), `src/run_classes.sh` (runs the classes, records wall time), `src/assemble.py` (builds the CSVs;
  re-asserts sum of counts = N, extreme lists complete, the two top bins ≥ the extreme threshold, and that any
  class counted twice agrees exactly).

## Builds

- ivory: `gcc (Debian 14.2.0-19) 14.2.0`, `gcc -O3 -march=native -std=c11 -Wall -Wextra -pthread count.c -o count`,
  run under `nice -n 19`, 4 threads.
- mayalaran (M4): `Apple clang version 17.0.0 (clang-1700.0.13.5)`,
  `cc -O3 -mcpu=apple-m4 -std=c11 -Wall -Wextra -pthread src/count.c -o count`, 8 threads, in `~/claude/rep/`.
  Same `count.c` on both (sha256 4531b665…8d56, checked on both machines). CPU only.

## Commands

```
python3 src/slow.py ranges > ranges_all.csv
bash src/run_classes.sh <count> ranges_all.csv 12 30 4 <out> pm      # ivory, T = b±1, bases 12–30
bash src/run_classes.sh <count> ranges_all.csv 10 24 4 <out> eq      # ivory, T = b, bases 10–24
bash src/run_classes.sh ./count src/ranges_all.csv 31 36 8 out pm    # mayalaran, T = b±1, bases 31–36
bash src/run_classes.sh <count> ranges_all.csv 31 32 4 <out> pm      # ivory recount of 31–32 (cross-machine)
python3 src/pick_windows.py ranges_all.csv 20261130                  # cross-check windows
bash src/crosscheck.sh <count> b T lo hi <dir>                       # per window / per small class
python3 src/assemble.py ranges_all.csv . raw/ivory raw/mayalaran raw/ivory_recheck raw/ivory_eq
```

## Cross-checks (all passed; none disagreed)

1. Every n of every nonempty class T ∈ {b−1, b, b+1} at bases 10–20 (26 classes): counter dump = slow.py on every n
   (also T per n), and counter `hist` (2 threads) = slow.py histogram. Log: `crosscheck_small.log`.
2. Bases 24, 28, 32, 36, both classes (32/T=31 is empty): seed 20261130, windows in `crosscheck_windows.txt`
   (b T lo hi offset-in-class). 24/23 and 24/25 whole class (668,356 and 5,202,136 n); 10⁷ consecutive n at
   28/27 (offset 4,668,890), 28/29 (39,195,678), 32/33 (245,009,909), 36/35 (5,581,056,388), 36/37
   (45,850,652,924). Counter dump = slow.py on every n. Log: `crosscheck_large.log`.
3. Cross-machine: the M4 build's dumps of the same 7 windows have the same sha256 as the ivory dumps checked in 2
   (`crosscheck_m4_sha.txt`); the full classes 31/30, 31/32, 32/33 were counted on both machines and the raw
   outputs (histograms and all K ≥ b−4 lists) are identical.
4. Base 10, T = 10: exactly one n with K = 10, n = 69 (`raw/ivory_eq/raw_10_10.txt`).

## Timings (wall, per class)

Bases 12–30 on ivory (4 threads, nice 19): every class ≤ 4 s except 29/30 (4.0·10⁸ n, 15 s); all of 12–30 in 29 s.
T = b, bases 10–24: 0.45 s in all. mayalaran (8 threads):

| base | T | N | s |
|---|---|---|---|
| 31 | 30 | 604,983,420 | 3 |
| 31 | 32 | 1,900,483,212 | 8 |
| 32 | 33 | 2,665,083,198 | 11 |
| 33 | 32 | 2,850,959,878 | 13 |
| 33 | 34 | 5,868,060,874 | 26 |
| 34 | 33 | 4,003,113,620 | 17 |
| 34 | 35 | 36,310,497,072 | 164 |
| 35 | 34 | 8,793,885,947 | 39 |
| 36 | 35 | 54,631,308,042 | 244 |
| 36 | 37 | 180,388,604,670 | 874 |

Ivory recount: 31/30 30 s, 31/32 88 s, 32/33 114 s. Per-class times are in `raw/*/timing.csv`.
Total enumerated in the b±1 classes: 298,742,292,181 n.

## Outputs

- `counts.csv` (`base,T,K,count`, every occupied K, nonempty classes only), `ranges.csv` (`base,T,n_lo,
  n_hi_exclusive,N`, bases 12–36, T = b±1; empty classes are listed as `0,0,0`), `extreme.csv` (`base,T,K,n`),
  `known_T_eq_b.csv` (`base,T,K,count`, T = b, bases 12–24; 11, 16, 21 have no T = b class and are absent).
- `extreme.csv` omits bins that hold more than 2,000 n: 32/33 K=29 (4,173), 34/33 K=30 (2,558), 35/34 K=31
  (2,535), 36/35 K=32 (5,747). Every other top-two bin is listed in full.
- `raw/`: the counter's raw outputs per class and machine (histogram, every n with K ≥ b−4, summary line),
  timing logs, builds. `ranges_all.csv` also covers T = b and bases 10–11.

sha256:
```
1b780e191e31f7239dc21aa23bcb04f3577488f9e1289ab9ecb2bb3817ebe513  counts.csv
8a2a1cb7427556d475e01df71b3790927a0f2d1070cc3b12d9ccce47828acc02  ranges.csv
d4d54d7c3b3bd68be37eb60e465e216fd3f6b73a0f286eda47a4c227c58f4a6d  extreme.csv
9f9ff9eb2e1405be4632a12475d1cfc59311d62c1fe24c2010d3b98559565035  known_T_eq_b.csv
4531b665575abf48eabcd42677f54cb553ba20b7982167ba36f4fe23547c8d56  src/count.c
63d41446cf8c851125e238fda58f3fe1c3862bdf70907ffb3d5c5504746f282a  src/slow.py
```

## Anything odd

- Nothing in the counts. Operational only: the first launch on mayalaran did not start (a zsh glob error, then
  scp dropped the exec bit); relaunched with `bash`, no work lost. The run was far faster than the 09:30 budget
  (≈4.8 ns/n aggregate on 8 M4 threads).
- `exposure.py` prints its sizing table on import; `slow.py` suppresses that output.
- mayalaran: `~/claude/rep/` removed entirely after every result was copied back and its sha256 verified;
  nothing else there was touched. No GPU, no network beyond ssh, no project API, no subagents.
