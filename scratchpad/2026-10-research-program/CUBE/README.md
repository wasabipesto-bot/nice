# CUBE: do exact all-digits-distinct events of cubes occur as often as the odds model says? (opened and closed 2026-11-30)

**Result (20:35 UTC, `EXPERIMENTS.md` CUBE.1): yes.** Bases 27, 28, 30 hold 97 + 1,743 + 509 = **2,349** pandigital
cubes against 2,338.2 expected (ratio 1.005, 95 % interval 0.96–1.05): on the model by the rules below, which
were fixed before the count. One-repeat near misses: 2,408 against 2,348.8 (1.025). `src/compare.py` prints the
table (`runs/compare.out`); `runs/hits_b*.txt` list every hit and near miss (all re-verified with Python
integers). The M4's logs are in `runs/m4/`; its working directory is removed.

**Why.** The odds of a second nice number (`../2026-08-cost-probability/`) rest on one untested step: that the
event "every digit exactly once" has the probability the random-digit model gives it. For n²‖n³ the event is too
rare to count (0.05 expected over every base searched). REP.2 (this morning) showed that near misses in the
neighbouring length classes follow the model, and said plainly that the exact case stays unconstrained.
Dan Stoyell's conjecture 9 (`../2026-11-external/dan-1130/conjectures/README.md`, commit `82620c52`) names a
place where the exact event can be counted by the thousand: **pandigital cubes**, n³ with exactly b digits, each
once. His exhaustive counts at bases 10–24 are 27 % low (76 against 104.8) and base 26 gives 369 against 384.3.
Bases 27, 28 and 30 are open and hold 2,338 expected hits: enough to read the ratio to 2 %.

**What is counted.** For b = 27, 28, 30: every n with ℓ(n³) = b in the residue classes the digit sum allows
(2.1 × 10¹³ numbers). Recorded: exact hits, and near misses with one digit twice (with the right digit sum
these repeat 0 and miss b − 1 or the reverse; the crude model gives them the same expectation as the hits).

**Expectation (his formula, recomputed here independently by `src/bounds.py`; equal to his to the last digit).**
E₃(b) = N(b)·(b − 1)·b!/bᵇ·β(b):

| b | candidates N(b) | β(b) | E₃(b) |
|---|---|---|---|
| 26 (check) | 242,819,386,475 | 0.96641 | 384.32 |
| 27 | 195,528,140,641 | 0.89744 | 112.03 |
| 28 | 7,181,322,244,728 | 0.96932 | 1,728.83 |
| 30 | 13,808,714,635,451 | 0.96392 | 497.29 |
| **27 + 28 + 30** | | | **2,338.15** (σ = 48.4, 2.07 %) |

**How the result will be read (written 2026-11-30 12:52 UTC, before any count of bases 27, 28, 30 exists).**
S = P₃(27) + P₃(28) + P₃(30).
- His conjecture 9: 0.9 ≤ S/2,338.1 ≤ 1.1, that is 2,105 ≤ S ≤ 2,571.
- Mine, sharper: **on the model** if |S − 2,338| ≤ 2σ (2,241 ≤ S ≤ 2,435): then the 27 % shortfall at bases
  10–24 was a small-base effect or chance, exact events of cubes follow the model at the 2 % level, and the nice
  odds get no correction. **A real deficit** if S < 2,193 (3σ low, ratio below 0.938): then a mechanism thread
  opens with these cubes as the laboratory (two thousand exact events and their near misses to take apart), and
  the nice odds carry that factor as an open uncertainty. In between: undecided; the next data would be base 32
  (about 2.5 × 10¹⁴ candidates: a card job, priced before it is proposed).
- Second sample, no threshold: T = the one-repeat near misses. Reported as T/E and (S + T)/2E (σ = 1.46 %). A
  deficit confined to exact hits would show as S low with T on the model (his small bases: 0.74 against 0.96).
- My expectation, for the record: on the model, within ±4 %.

**Counter (`src/pcube.c`, written from scratch; his counter was not read).** The cube is carried by third
differences in radix b¹² (two limbs, the low 24 digits) with 64-bit additions; a 12-digit limb is tested through
a table of digit triples without branches; whatever could still be a hit or a one-repeat near miss is redone
exactly (192-bit cube, every digit by division) and its low 24 digits are compared with the carried limbs.
14 ns per candidate on ivory, 4–5 ns on the M4.

**Validation before the run.**
- Base 24 in full: 18 hits and 27 one-repeat near misses (12 + 15), equal to his published counts.
- Base 26 in full (finished 13:03 UTC): 369 hits over 242,819,386,475 candidates, equal to his published count; plus
  382 one-repeat near misses (161 + 221), new, against 384.3 expected. All 751 numbers re-verified with Python
  integers (`src/verify_hits.py`).
- Diagnostic mode against a Python reference that shares nothing with the C code (`src/slow.py`,
  `src/diagcheck.sh`): five windows per base at the start, inside and at the end of the range, bases 24, 26, 27,
  28, 30: candidate counts, a checksum of the carried limbs of every candidate, the counts of distinct low 12 and
  low 24 digits, and the histogram of distinct digits through the exact path all equal (`runs/diagcheck.txt`);
  repeated on the M4's build for bases 24 and 30.

**Runs.** ivory, four threads at the lowest priority: bases 26, 27, 28 (`src/run_ivory.sh`, started 12:49 UTC,
about 7.5 h). M4, six single-threaded processes at the lowest priority under `~/claude/runs/cube-1130/`: base 30
in 60 disjoint ranges (`src/run_m4.sh`, started 12:50 UTC, 4–8 h). `src/sumlog.py` totals a log and says whether
every chunk is there; the candidate totals must equal N(b) above. Every hit is re-verified with Python integers
before it is counted in the result.

`conj4_accounting.py` / `.txt`: the size of conjecture 4's output term against a deep overlap join (see the
review, `../2026-11-external/dan-1130-REVIEW.md`).

Binaries are built into `target/` (not synced; `src/` holds symlinks): `gcc -O3 -march=native -fopenmp -DBASE=<b> -o target/pcube<b> src/pcube.c`, and the same with `-DDIAG` as `pcube<b>d`.

Reading the logs: each process writes one start line to its `.err` file (so the files are not empty); a failure
would be a line starting with `MISMATCH`, `exact:`, `cubeR:`, `subR:`, `hit buffer` or `log holds`. On the M4 the
first 294 chunks took 341 s with six processes (6.5 ns per candidate): base 30 should finish about 17:00 UTC.
