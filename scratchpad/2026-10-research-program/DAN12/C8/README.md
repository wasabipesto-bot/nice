# DAN12 / C8: pair-balanced candidates Q_j(b) for b = 26 and b = 30 (2026-12-01)

**Status (written 2026-12-01 ~06:00 UTC).** Base 26 complete; base 30 running on the M4 (launched
2026-12-01T05:54:27Z, expected to finish about 18:30–19:00 UTC the same day). Collect with
`bash /home/claude/projects/nice/scratchpad/2026-10-research-program/DAN12/C8/src/collect.sh`.

## What is counted

Even base b = 2m. Candidates: n with ℓ(n) + ℓ(n²) = b (base-b digit lengths) and n + n² ≡ b(b−1)/2 (mod b−1).
Labels are paired (0,1), (2,3), …, (b−2, b−1). Pair-balanced: each of the m pairs supplies exactly two of the b
digits of n and n² together. Level j = number of pairs with the even label twice (= number with the odd label
twice, by the digit sum: a normal pair (2i, 2i+1) sums to 4i+1, even-twice to 4i, odd-twice to 4i+2, the normal
total is m(2m−1) = m(b−1) ≡ 0, so #odd − #even ≡ 0 mod b−1 with |#odd − #even| ≤ m < b−1; both the C exact path and
Python assert the equality for every pair-balanced root). Q_j(b) = number of pair-balanced candidates of level j.

## Bounds (`src/bounds.py`, Python integers; `runs/bounds.txt`)

For every k, the exact first and last n with k digits and n² of b−k digits; exactly one k is realised per base
(`splits=1`), and the neighbours of each end fall outside. Residues of n mod b−1 found by brute force.

| b | ℓ(n)+ℓ(n²) | first n | last n | residues mod b−1 | candidates |
|---|---|---|---|---|---|
| 12 | 4+8 | 5,986 | 20,735 | 0, 10 | 2,682 |
| 14 | 5+9 | 38,416 | 143,739 | 0, 12 | 16,202 |
| 18 | 6+12 | 8,016,759 | 34,012,223 | 0, 16 | 3,058,290 |
| 20 | 7+13 | 64,000,000 | 286,216,701 | 0, 18 | 23,391,230 |
| 24 | 8+16 | 22,469,029,418 | 110,075,314,175 | 0, 22 | **7,617,937,806** (= published) |
| 26 | 9+17 | 208,827,064,576 | 1,064,813,277,239 | 0, 24 | **68,478,897,012** |
| 30 | 10+20 | 107,808,230,993,742 | 590,489,999,999,999 | 0, 28 | **33,288,397,862,502** |

## Counter (`src/pairs.c`, from scratch; only the sister `CUBE/src/pcube.c` was read as a template)

- One residue class at a time: n, n+h, n+2h, … with h = b−1. n² carried by second differences in radix R = b¹²
  (low limb f0 = low 12 digits, high limb f1 = the remaining 5 or 8 digits); n itself is the third "limb".
- Per-pair counts packed 4 bits per pair in one u64 (m ≤ 15 fields). `T3[v]` = packed counts of the 3 digits of
  v < b³; a 12-digit limb is 4 lookups (three divisions by constants).
- Stage 0: w = counts of f0's 12 digits; stop if some field ≥ 3, detected branch-free as
  `(w & 0xCC…C) | (w & (w>>1) & 0x11…1)` (bit 2 or 3 set, or bits 0 and 1 both set).
  Stage 1: w += counts(n) − (12 − ℓ(n)) (the padding zeros of the 12-digit limb are subtracted from pair 0's
  field); same test. Stage 2: w += counts(f1) − (24 − ℓ(n²)); pair-balanced iff w == 0x22…2 (m fields).
- Every stage-2 pass is redone in the exact path (128-bit n², every digit by division, ℓ(n) and ℓ(n²) checked,
  both limbs compared with the carried ones; any disagreement exits with `MISMATCH`) before it is counted.
- Logs: one `C` line per chunk (2³⁰ candidates of one class) with cand, s0, s1, pb, the level vector; one `H` line
  per level-0 or level-1 root (n and level). A restart skips chunks already logged.
- `-DDIAG`: every candidate also goes through the exact path; the fast verdict must equal the exact one
  (else `MISMATCH`); logs a checksum over (f0, f1, n) of every candidate and the histogram of the largest pair count.

**Why the packed comparison cannot be fooled by field overflow.** No field ever overflows on the counted path:
stage 0 sums 12 digits (each field ≤ 12 < 16). Stage 1 is entered only if every field is ≤ 2 and adds the 12
digits of n's limb (field ≤ 14); the subtracted padding is ≤ the zeros that limb actually contains in pair 0's
field, so there is no borrow. Stage 2 likewise (≤ 2 + 12). So the stage-2 word holds the true per-pair counts of
all b digits, and equality with 0x22…2 is exactly pair-balance. (Even without the stage tests the equality could not
be false: if Σ dᵢ16ⁱ = 0 with dᵢ = cᵢ − 2, cᵢ ≥ 0, then carrying from field 0 upward gives dᵢ = 16kᵢ − kᵢ₋₁ with every
kᵢ ≥ 0 because dᵢ ≥ −2 > −16, and Σdᵢ = 15Σkᵢ; the total number of digits is fixed at b = Σcᵢ, so Σdᵢ = 0, all
kᵢ = 0, all dᵢ = 0. The total is < 2⁶⁴ since b·16¹⁴ < 2⁶².) The exact path re-derives everything anyway.

Build: `gcc -O3 -march=native -Wall -fopenmp -DBASE=<b> -o target/pairs<b> src/pairs.c`, and with `-DDIAG` as
`target/pairs<b>d` (b ∈ {24, 26, 30}). M4: `clang -O3 -mcpu=native -Wno-unknown-pragmas -DBASE=<b> …` (no OpenMP).

## Validation

1. **Small bases** (`src/slow.py` over the full range, Python integers only; `runs/small_bases_python.txt`) and
   **base 24 in full** (C, `runs/b24.log`, `runs/sum_b24.txt`; repeated in full with the M4's build,
   `runs/b24_m4.log`, `runs/sum_b24_m4.txt`, identical):

   | b | candidates | Q₀ (published) | Q₁ (published) | full Q_j, j = 0, 1, 2, … |
   |---|---|---|---|---|
   | 12 | 2,682 | 0 (0) | 9 (9) | 0, 9, 8, 1 |
   | 14 | 16,202 | 0 (0) | 9 (9) | 0, 9, 20, 3 |
   | 18 | 3,058,290 | 9 (9) | 127 (127) | 9, 127, 362, 208, 18 |
   | 20 | 23,391,230 | 10 (10) | 164 (164) | 10, 164, 689, 690, 111, 1 |
   | 24 | 7,617,937,806 (7,617,937,806) | 60 (60) | 2,040 (2,040) | 60, 2,040, 12,198, 19,780, 9,455, 1,150, 23 |

   Command (base 24): `nice -n 19 target/pairs24 22469029418 110075314175 runs/b24.log 4 30` then
   `cd src && python3 -I sumlog.py --expect-cand 7617937806 --roots ../runs/roots_b24.txt ../runs/b24.log`.
2. **C diagnostic mode against the Python reference** (`src/diagcheck.sh SCRATCH BINDIR 24 26 30`): five windows
   per base (0, 13.7 %, 50 %, 86.3 %, end of range, ≈ 80,000 candidates each): candidate count, checksum over the
   carried limbs and n of every candidate, survivors of stage 0 and stage 1, pair-balanced count, level histogram
   and histogram of the largest pair count: **all 15 windows equal** (`runs/diagcheck_ivory.txt`). The standard
   windows contain almost no pair-balanced roots, so 12 more windows of ≈ 12,000 candidates were centred on
   level-0 and level-1 roots (3 + 3 at base 24, 3 + 3 at base 26): all equal (`runs/diagcheck_ivory_roots24.txt`,
   `runs/diagcheck_ivory_roots26.txt`).
3. **Production runs**: every level-0/1 root is in the log and is re-verified with Python integers by
   `src/sumlog.py` (residue, b digits, pair-balance, level, both even-twice and odd-twice counts); per-level totals
   come from the chunk lines; the listed roots per level must equal the chunk totals; the candidate total must
   equal the exact count of bounds.py.
4. **M4**: same sources (sha256 equal), built there; `diagcheck.sh` windows for bases 24 and 30 plus two root
   windows at base 24: all equal (`runs/diagcheck_m4.txt`); and base 24 in full with the M4 binary (above).

## Results

**Base 26 (ivory, 4 threads, 2026-12-01 05:52:39–05:56:15 UTC; `runs/b26.log`, `runs/sum_b26.txt`):**
candidates 68,478,897,012, equal to the exact count; 3,742 level-0/1 roots re-verified with Python integers
(`runs/roots_b26.txt`).

| j | 0 | 1 | 2 | 3 | 4 | 5 | 6 | ≥7 | total |
|---|---|---|---|---|---|---|---|---|---|
| Q_j(26) | **91** (published 91) | **3,651** | 25,944 | 53,086 | 35,740 | 7,370 | 350 | 0 | 126,232 |

**Base 30:** running on the M4 (below). `collect.sh` prints the table into `runs/sum_b30.txt`.

## Speed

- ivory (Xeon vCPU): 10.3 ns per candidate per core at base 24, 12.6 at base 26, 13.4 at base 30.
- M4: 4.0 ns per candidate at base 24 (one process alone, 7.6 × 10⁹ in 30.6 s); at base 30 with six processes
  running together, 8.4 ns per candidate per process (the base-30 triple table is 216 KB against 110 KB at base 24,
  and stage 0 passes 46 % of candidates against 29 %; the six processes progress at equal rates).

## Base 30 run on the M4

- Directory `~/claude/runs/pairs-1201/` on `justin@mayalaran` (src/, bin/, logs/). `src/run_m4.sh` splits
  [nlo, nhi] into 60 disjoint pieces (`logs/pieces.txt`), runs them with `xargs -P 6`, each `nice -n 19
  ../bin/pairs30 A Z ../logs/b30_p<i>.log 1 30`, under `caffeinate -i`. Launcher PID 84021 in
  `logs/run_m4.pid` (and `logs/caffeinate.pid`). Progress file: `~/claude/runs/pairs-1201/logs/progress.txt`
  (start line, one line per finished piece with its rc, then `all done`).
- Launched 2026-12-01T05:54:27Z. 108 chunks of 31,080 after 159 s, no error lines: 0.68 chunks/s, so about
  12.7 h in all: **expected finish about 18:30–19:00 UTC 2026-12-01**.
- Collect (on ivory, after it is done): `bash src/collect.sh`. It checks `all done` and 60 × rc=0, that no
  `pairs30` process is left, that the `.err` files hold only start lines; copies the logs to `runs/m4/` and compares
  every file by sha256; checks the pieces cover the range; runs `sumlog.py` (candidate total against
  33,288,397,862,502, re-verification of every listed root, level table into `runs/sum_b30.txt`, roots into
  `runs/roots_b30.txt`); only then removes `~/claude/runs/pairs-1201` on the M4 and confirms no counter process
  is left. Any failure stops it before the M4 is touched. If a piece was interrupted, rerunning `run_m4.sh`
  resumes (finished chunks are skipped; a repeated chunk's root lines are deduplicated by `sumlog.py`).

## Files

`src/pairs.c` counter · `src/bounds.py` exact bounds · `src/slow.py` Python reference / small-base counter ·
`src/diagcheck.sh` C-vs-Python windows · `src/sumlog.py` totals + root re-verification · `src/run_m4.sh` M4
launcher · `src/collect.sh` M4 collection · `runs/` logs and outputs · `target/` binaries.
