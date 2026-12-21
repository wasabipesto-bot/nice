# Line A, kill test of the step-1 digit formulas with exact big integers (k = 25, 27, 29)

*Written 2026-12-21 17:05 UTC (`date -u`). Runs on the M4 (`~/claude/line-a/`, GMP 6.3.0 through gmpy2 2.3.2 and numpy
2.5.5 in a venv there; every process `nice -n 19`, one at a time) between 16:55 and 17:04 UTC. ivory: reading and
writing only. Nothing pushed or sent.*

## Verdict

**No mismatch.** At every used position of n² and n³ the step-1 formulas give the exact digit, for the best three-lane
members at k = 25, 27 and 29 (three members at 29 counting both phase choices; 1,229,690,374 used positions in all
for the members), and for the C6A control at the same k. Every number of the step-1 table at these k is reproduced
exactly: the G and exterior formula-set counts are the step-1 numbers digit for digit. The exact counts are slightly
above the formula sets, as they should be. **k = 31 was not run** (memory, see below).

## Members (parameters exactly as in `LINE-A-STEP1.md` §3.3 and `br.py setup`)

All: γ = 6 (Γ = −2), q = 3, j₀ = 1, t = 0, ℓ₀ = 1, so the block slopes are (λ₀, λ₁, λ₂) = (1, −4, 3) (the S-member).
Phases a = ⌊a_n·p/a_d⌋, c = ⌊c_n·p/c_d⌋ as in `br.py`; d from the anchor identity.

| tag | k | j | m | s | E | V | o | J | e₀ | e₂ | (a_n/a_d, c_n/c_d) | a, c, d |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| S25j5 (the table's k = 25 row) | 25 | 5 | 160 | 34,078 | 5,452,480 | 115 | 1,258,404 | 1 | 34,424 | 34,079 | (224/720, 272/720) = (56U, 68U) | 10,439,156, 12,676,118, 32,745,029 |
| S25j9 (the other j in `step1_out_k25.txt`) | 25 | 9 | 2,560 | 2,590 | 6,630,400 | 1,843 | 80,484 | 1 | 8,120 | 2,591 | (224/720, 272/720) | 10,439,156, 12,676,118, 381,382 |
| S27 | 27 | 6 | 320 | 76,021 | 24,326,720 | 243 | 2,516,823 | 2 | 76,751 | 76,022 | (224/720, 272/720) | 41,756,626, 50,704,474, 41,624,267 |
| S29g (best G at 29) | 29 | 9 | 2,560 | 41,451 | 106,114,560 | 1,331 | 1,259,620 | 1 | 45,446 | 41,453 | (215/720, 271/720) | 160,315,619, 202,072,245, 532,904,605 |
| S29x (best exterior at 29) | 29 | 9 | 2,560 | 41,451 | 106,114,560 | 1,331 | 1,259,620 | 1 | 45,446 | 41,453 | (211/720, 268/720) | 157,333,003, 199,835,283, 1,253,272 |

Controls: the canonical member of `C6A/PROOF.md` §1, built by `c6a_lib.setup(k, j, a_num=16, c_num=28, den=360)` with j
from `lanebound.jcanon` (= `lanebound.canonical`): k = 25 j = 7 (m = 640, s = 9,748); k = 27 j = 8 (m = 1,280,
s = 20,234); k = 29 j = 7 (m = 640, s = 155,975).

## Results (steps 1–5)

"Used" = positions where the step-1 digit formula applies (`br.excluded_rows`, windows 9 and 6, and the zero row of
square half 1, exactly as in `br.test`). **Exterior** = the exterior of conjecture 3 as in `br.test` and the step-1
table: every position of n², and every position of n³ outside [L, 2L); it has ℓ(n²) + ℓ(n³) − L = b − L positions.
"Formula" columns are the formula sets: G = distinct formula digits over all used positions; G_ext = distinct formula
digits over the used exterior positions.

| member | n ∈ I_b (ℓ(n) = L, ℓ(n²) + ℓ(n³) = b) | used positions compared (square / cube) | mismatches | exact D | exact D/b | formula G/b | exterior positions (b − L) | exact distinct exterior | /(b − L) | /b | formula G_ext/(b − L) | G_ext/b |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| S25j5 | yes | 10,359,712 / 15,028,398 | **none** | 23,675,869 | 0.705596 | 0.680721 | 26,843,545 | 19,404,931 | 0.722890 | 0.578312 | 0.696532 | 0.557226 |
| S25j9 | yes | 13,214,180 / 19,751,340 | **none** | 23,531,602 | 0.701296 | 0.699634 | 26,843,545 | 20,957,424 | 0.780725 | 0.624580 | 0.778718 | 0.622975 |
| C6A k = 25 (control) | yes | 12,301,975 / 18,189,768 | none | 24,528,606 | 0.731009 | 0.724348 | 26,843,545 | 19,712,162 | 0.734335 | 0.587468 | 0.726672 | 0.581338 |
| **S27** | yes | 47,285,062 / 68,875,026 | **none** | 106,686,465 | **0.794876** | 0.779339 | 107,374,182 | 91,528,975 | **0.852430** | 0.681944 | 0.836091 | 0.668873 |
| C6A k = 27 (control) | yes | 51,434,827 / 76,605,924 | none | 101,716,160 | 0.757844 | 0.754570 | 107,374,182 | 82,226,847 | 0.765797 | 0.612638 | 0.761510 | 0.609208 |
| **S29g** | yes | 211,483,002 / 316,105,326 | **none** | 457,755,114 | **0.852635** | 0.851260 | 429,496,729 | 415,537,635 | **0.967499** | 0.773999 | 0.965881 | 0.772705 |
| **S29x** | yes | 211,483,002 / 316,105,326 | **none** | 455,071,843 | **0.847637** | 0.845809 | 429,496,729 | 420,960,698 | **0.980126** | 0.784100 | 0.978142 | 0.782514 |
| C6A k = 29 (control) | yes | 196,840,449 / 291,049,350 | none | 418,727,851 | 0.779941 | 0.773507 | 429,496,729 | 318,937,173 | 0.742583 | 0.594067 | 0.734833 | 0.587866 |

Used positions / b: S25j5 0.7566, S25j9 0.9824, S27 0.8655, S29g and S29x 0.9827. Used exterior positions: S25j5
19,285,409, S25j9 26,302,381, S27 90,968,072, S29 420,977,987. Since nothing mismatched, the distinct *true* digits at
the used positions equal G and G_ext exactly in every row (counted separately: equal).

**Mismatches: none**, at any used position of any member or control (`mism_*.txt` empty).

**Step-1 numbers reproduced exactly** (formula sets): S25j5 G = 22,841,216, G_ext = 18,697,393; S25j9 G = 23,475,833,
G_ext = 20,903,559; S27 G = 104,601,043, G_ext = 89,774,577; S29g G = 457,016,841, G_ext = 414,842,611; S29x
G = 454,090,140, G_ext = 420,108,910: all equal to `step1_out_k25.txt`, `step1_out_k27_g6.txt`, `step1_out_k29_exact.txt`.

**Step 5, the control against the record** (`C6A/CHECK.md` (c), `check2/out_27.txt`, `check2/out_29.txt`; `EXPERIMENTS.md`
C6A.1): k = 27: D = 101,716,160, G = 101,276,666, used 76,605,924 cube / 51,434,827 square: all equal to the record.
k = 29: D = 418,727,851, G = 415,273,635, used 291,049,350 / 196,840,449: all equal. k = 25: G/b = 0.724348 = the
record's 0.72435 (`C6A/NOTES.md`; no exact D on record at 25). The harness agrees with the record.

**Harness validation before the large runs** (`out/vt_*.json` against `out/res_*.json`): at k = 17 (S, j = 5),
k = 19 (S, j = 6) and k = 21 (C6A, j = 7) the step-1 pure-Python harness `br.test` and this one give the same D,
exterior count, G, G_ext and used counts; n built here equals `make_n` (checked for k ≤ 21); k = 21 C6A also equals
the record (D = 1,381,441, G = 1,365,565).

## Time and memory (M4, per step; peak = process maximum RSS so far, which includes the file-backed digit arrays)

| member | 1 build n | 2a n² | 2b digits of n² | 3 square vs formulas | 2c n³ (8 chunks) + digits | 3 cube vs formulas | 4 counts | total | peak RSS |
|---|---|---|---|---|---|---|---|---|---|
| k = 25 (each) | 0.2 s | 0.4 s | 0.2 s | 0.1 s | 3.1 s | 0.2 s | 0.0 s | 4.3 s | 0.77–0.86 GB |
| k = 27 (each) | 0.9 s | 1.7 s | 0.6 s | 0.5 s | 12.1 s | 0.8 s | 0.0 s | 17 s | 2.4–2.5 GB |
| k = 29 (each) | 3.6 s | 8.8 s | 2.3 s | 2.1 s | 60.5 s | 3.3–4.4 s | 0.2 s | 83–84 s | 7.96–7.99 GB (5.4 GB at the squaring) |

Machine: 16 GB (`hw.memsize` 17,179,869,184), about 10 GB free before the runs; the k = 29 peak is at the limit of
"about half". Each step's numbers are written to `res_<tag>.json` as it finishes.

## Not run, and why

- **k = 31.** Not feasible within half of the M4's 16 GB: n has L·31 = 1.33·10¹⁰ bits (1.66 GB), n² 3.3 GB, n³
  5.0 GB; the measured GMP footprint scales linearly (squaring a 3.1·10⁹-bit operand peaked at 5.1 GB: about 13 times
  the operand), so the squaring alone needs about 21 GB, more than the machine has; the k = 29 run already reached 8 GB. A segmented product that
  never holds n³ or a full-size FFT would be needed; not written.
- **The E-member and the O-member** were not run (not asked: the best three-lane member is the S-member).

## Files

Here: `lt.py` (the harness), `vt.py` (reference values from `br.test` at small k), `br.py`, `c6a_lib.py` (unchanged
copies of `AGENDA/br.py` and `C6A/c6a_lib.py`, imported by both), `out/` (`res_*.json`, `log_*.txt`, `vt_*.json`,
`run29.sh`). On the M4 (`~/claude/line-a/`, 49 MB, mostly the venv): the same scripts and outputs; the digit arrays
(`d2_*.u32`, `d3_*.u32`: 0.86 GB and 1.29 GB at k = 29) were memory-mapped files deleted by the script after each run;
no big file remains. Nothing is running there (k = 29 batch PID 11398, finished 17:02:51 UTC).

## Commands (on the M4, in `~/claude/line-a/`)

```
python3 -m venv venv && venv/bin/pip install gmpy2 numpy
nice -n 19 venv/bin/python vt.py S 17 5 6 3 1 1 0 224 720 272 720      # also: S 19 6 …; C6A 21 7
nice -n 19 venv/bin/python lt.py S 17 5 6 3 1 1 0 224 720 272 720 S17  # also S19, C6A 21 7 C21
nice -n 19 venv/bin/python lt.py S 25 5 6 3 1 1 0 224 720 272 720 S25j5
nice -n 19 venv/bin/python lt.py S 25 9 6 3 1 1 0 224 720 272 720 S25j9
nice -n 19 venv/bin/python lt.py C6A 25 C25
nice -n 19 venv/bin/python lt.py S 27 6 6 3 1 1 0 224 720 272 720 S27
nice -n 19 venv/bin/python lt.py C6A 27 C27
nohup ./run29.sh &     # S 29 9 … 215 720 271 720 S29g; C6A 29 C29; S 29 9 … 211 720 268 720 S29x
```

Method in one paragraph: n is assembled as a base-2ᵏ digit array from its definition (R_E, the s + 1 two-digit
coefficients H_ι + pT_ι at E − ιm, the head c\*p² at L − 3), carried, packed into bytes and loaded into GMP; n² = n·n;
n³ = Σ_j n·(chunk j of n²)·2^(jCk), with the low digits emitted after each chunk. Digits are k-bit fields read
from the byte image. The used positions of cube third a / square half h, block i, row r are y = 3E − 1 − (as + i)m − r
and y = 2E − 1 − (hs + i)m − r, so the low 3E (2E) digits reversed and reshaped to (3s, m) ((2s, m)) give every used
position at once; the formulas of `br.cube_digit` / `br.square_digit` are evaluated in int64 on the same grid.

## Addendum (2026-12-21 17:13 UTC, `date -u`): the E-member, and the O-member at k = 27

*Asked by the coordinator after the first hand-back. Same harness `lt.py` (one change: kind `O` passes `opp=True` to
`br.setup`), same machine and rules (one process at a time, `nice -n 19`), runs 17:08–17:12 UTC. Steps 1–4 only (no
control: the control of the section above is unchanged).*

**E-member** (`LINE-A-STEP1.md` §3.1, §7 A1): γ = 6 (Γ = −2), q = 3, j₀ = 1, t = 0, **ℓ₀ = −1**, so (λ₀, λ₁, λ₂) =
(−1, 0, 1). Phases, from the file and its outputs: **(211/720, 268/720)·p** = (52.75U, 67U), the "exterior-optimal
phases" at which the file's k = 29 E row is computed (`step1_out_k29_exact.txt`), inside §7's window around
(53U, 67U); and, for comparison, (224/720, 272/720) = (56U, 68U), the phases of the file's k = 27 E run
(`step1_out_k27_g6.txt`: its exterior count 88,592,983 is reproduced below at these phases). j as for the S-member
(k = 27: j = 6; k = 29: j = 9); the file has no E row at k = 25, so both j = 5 and j = 9 were run.
(Other parameters, from `br.setup`: m, s, E, V, o, J, e₀, e₂ as for the S-member at the same k and j; a, c, d per row in
`out/res_E*.json`.)

**O-member** (§3.4): defined in the file only at k = 33 (t = 187, i.e. offset 13 in `br.py sscan`, (λ) = (1, −4, 3),
opposite-sign steps, a = 52U, c = 79U; claim: every used exterior position carries a distinct digit). At k = 27 I took
the same rule: `br.py sscan 27 6 6 3 1 1 20 208 720 316 720 opp` and the offset whose anchor S mod p/3 and step
ratio match k = 33's (46.21U, 1.158): offset 13, S mod p/3 = 46.03U, ratio 1.174, so **t = 172**, s = 75,849,
V = 55,283, e₀ = 75,851, e₂ = −89,998, phases (208/720, 316/720). This choice is mine, not the file's.

| member | k | j | phases | n ∈ I_b | used positions compared (square / cube) | mismatches | exact D/b | formula G/b | exact exterior distinct /(b − L) | formula G_ext/(b − L) |
|---|---|---|---|---|---|---|---|---|---|---|
| E25j5x | 25 | 5 | 211/720, 268/720 | yes | 10,359,712 / 15,028,398 | **none** | 0.634011 | 0.607332 | 18,836,413 = 0.701711 | 0.675370 |
| E25j5a | 25 | 5 | 224/720, 272/720 | yes | 10,359,712 / 15,028,398 | **none** | 0.634168 | 0.607333 | 18,833,561 = 0.701605 | 0.675370 |
| E25j9x | 25 | 9 | 211/720, 268/720 | yes | 13,214,180 / 19,751,340 | **none** | 0.638640 | 0.636582 | 21,330,527 = 0.794624 | 0.792486 |
| E25j9a | 25 | 9 | 224/720, 272/720 | yes | 13,214,180 / 19,751,340 | **none** | 0.626524 | 0.624527 | 20,931,835 = 0.779772 | 0.777723 |
| **E27x** | 27 | 6 | 211/720, 268/720 | yes | 47,285,062 / 68,875,026 | **none** | 0.710800 | 0.694407 | 90,351,966 = **0.841468** | 0.825086 |
| E27a | 27 | 6 | 224/720, 272/720 | yes | 47,285,062 / 68,875,026 | **none** | 0.710702 | 0.694408 | 90,338,717 = 0.841345 | 0.825086 |
| **E29x** | 29 | 9 | 211/720, 268/720 | yes | 211,483,002 / 316,105,326 | **none** | **0.788309** | 0.786447 | 420,573,180 = **0.979223** | 0.977255 |
| E29a | 29 | 9 | 224/720, 272/720 | yes | 211,483,002 / 316,105,326 | **none** | 0.749798 | 0.748582 | 400,248,278 = 0.931901 | 0.930666 |
| **O27** | 27 | 6, t = 172 | 208/720, 316/720 | yes | 47,178,078 / 68,719,194 | **none** | 0.727196 | 0.711247 | 92,062,130 = 0.857395 | 0.840991 |

b − L = 26,843,545 (k = 25), 107,374,182 (27), 429,496,729 (29). **Mismatches: none** in any row (`mism_E*.txt`,
`mism_O27.txt` empty). The formula sets reproduce the file: E27a G_ext = 88,592,983 (`step1_out_k27_g6.txt`), E29x
G = 422,220,649 and G_ext = 419,728,010 (`step1_out_k29_exact.txt`, "degenerate middle"), digit for digit.

On the claims: at E29x the four exterior families are disjoint in the formula set as the file says (structural count
422,219,886 = all used positions there, from the file; not recomputed here). The O-member's claim does **not** carry
to k = 27 with my choice of t: of its 90,708,352 used exterior positions, 90,300,679 distinct formula digits
(99.55 %), not all; the claim was made at k = 33 only, and at k = 27 m/s and the arc widths differ. The middle-clause
count of §3.4 was not computed (not asked).

Time and memory: k = 25 4.3 s, k = 27 17 s, k = 29 83–84 s per run; peak RSS 0.86, 2.42, 7.99 GB. Commands: as above
with `lt.py S k j 6 3 1 -1 0 211 720 268 720 TAG` (and `224 720 272 720`) for the E-member, `lt.py O 27 6 6 3 1 1 13
208 720 316 720 O27` for the O-member (the `t` argument of kind `O` is the offset added to br.py's least admissible t);
k = 29 by `out/runE29.sh` (nohup, PID 11809, finished 17:12:05 UTC). Nothing is running on the M4; no big file remains.
