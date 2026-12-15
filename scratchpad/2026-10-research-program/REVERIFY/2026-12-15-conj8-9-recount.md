# Independent recount of conjectures 8 and 9: final record

Two verifier agents (Opus, each alone), 2026-12-15. Code written from the pinned Lean definitions
(`../2026-11-external/dan-1130/conjectures/lean/NicenessConjectures/Statements.lean`) without reading this
program's counting code; only the published OUTPUT (run logs' per-chunk `C` lines, hit and root lists) was read.
First verifier: 1.78 core-hours on eventeo, ran out of room (its interim record, recorded by the director
05:21 UTC, is folded in below). Continuation: 05:22–09:18 UTC, 7.25 core-hours on eventeo (`c89/tally.txt`).
Total 9.03 core-hours. Code, logs and outputs: `c89/` (and `~/research/recount89/` on eventeo).

**No disagreement with any published number was found.** What is proved independently and what rests on
samples is separated below.

## Conjecture 9: (9/10)·ΣE₃ ≤ P₃(27) + P₃(28) + P₃(30) ≤ (11/10)·ΣE₃

The pinned `conj9` sums over bases **27, 28 and 30** only (base 29 is not in the statement, so it was not
sampled). P₃(b) counts n < b^((b−1)/3+1) whose cube's base-b digits are 0, …, b−1 once each.

- Record: true, S = 97 + 1,743 + 509 = 2,349 against ΣE₃ = 2,338.16. The first verifier's N₃, β₃ and E₃ agree
  to the last digit. The conjecture holds iff 2,105 ≤ S ≤ 2,571.
- **Lower bound, proved independently** (first verifier): all 2,349 listed hits are pandigital cubes in range,
  so S ≥ 2,349 ≥ 2,105.
- **Candidate set and coverage, checked independently** (`c89/tiling.py`): a pandigital cube needs
  len(n³) = b and n³ ≡ b(b−1)/2 (mod b−1). Computed from the definition: base 27, n ∈ [2,541,865,828,329,
  7,625,597,484,986], class 13 mod 26, 195,528,140,641 candidates; base 28, n ∈ [10,578,455,953,408,
  32,122,422,687,591], classes 0, 3, …, 24 mod 27, 7,181,322,244,728 candidates; base 30,
  n ∈ [190,037,275,571,927, 590,489,999,999,999], class 0 mod 29, 13,808,714,635,451 candidates. The published
  runs' chunk records tile each set exactly (183, 6,696 and 12,900 chunks; no gap, no overlap). This checks the
  published records, not the computation inside each chunk.
- **Upper bound: supported by random samples, not proved.** Recounted with `c89/cube.c` (first verifier's
  counter; the continuation used its hit-only build, `-O3 -march=native -DHITONLY`, checked against the full
  build on windows around the first and last published hit of each base and with the exact-path `DIAG` build on
  10⁶ base-28 candidates). Units are the published chunks; samples are uniformly random chunks (first verifier
  seed 20261215, continuation seed 20261216 in `c89/gen_queue.py`; queue `c89/queue.txt`, its first 265 lines
  are the phase reached at 07:10 UTC, unchanged by the later reordering). In every recounted chunk my hit count
  equals the published per-chunk `exact` and my hits equal the listed hits there, number for number:

  | base | chunks recounted | candidate fraction f | hits found = listed there |
  |---|---|---|---|
  | 27 | 15 of 183 | 8.24 % | 8 = 8 |
  | 28 | 213 of 6,696 | 3.19 % | 45 = 45 |
  | 30 | 405 of 12,900 | 3.14 % | 15 = 15 |
  | all | 633 | 3.20 % of 21,185,565,020,820 | 68 = 68 |

  The statement the samples support (`c89/compare2.out`): if the published count had missed M hits placed at
  random among the candidates (or in M distinct chunks chosen at random), independently of the sample, the chance
  of finding no miss in the sample is at most (1 − f)^M. Breaking the upper bound needs M ≥ 223:
  - pooled over the three bases: probability ≤ 0.0007; misses compatible at 5 %: fewer than 92; at 1 %: fewer than 142;
  - all 223 in base 28 alone: ≤ 0.0008 (5 %: < 93; 1 %: < 143);
  - all 223 in base 30 alone: ≤ 0.0009 (5 %: < 94; 1 %: < 145);
  - all 223 in base 27 alone: ≤ 5·10⁻⁹ (5 %: < 35; 1 %: < 54); a miss of 223 in base 27 would also mean more than
    three times its 97 listed hits.

  This says nothing about an error confined to a small structured set of candidates that the random chunks
  happen to avoid (for example one missed region inside few chunks); the tiling check rules out a whole
  unrecorded region.

## Conjecture 8: ½ ≤ m(m − 1)·Q₀/(4·Q₁) ≤ 2 at bases 24, 26, 30 (first verifier; unchanged)

- Record: true, with ratios 0.971, 0.972 and 0.895.
- The first verifier's code reproduces the published Q_j at bases 12 to 20.
- **Recounted in full, base 24**: 60, 2,040, 12,198, 19,780, 9,455, 1,150, 23; equal level by level, root lists equal.
- **Recounted in full, base 26**: 91, 3,651, 25,944, 53,086, 35,740, 7,370, 350; equal level by level, root lists equal.
- Base 30: 30 random chunks (1 % of the candidates); every chunk equal at every level. All 51,686 listed
  base-30 roots are correct, so Q₁ ≥ 50,820; falsifying the conjecture at base 30 would need more than 40 % of
  the level-1 roots to have been missed. Not extended by the continuation (one nine-minute call would add about
  0.45 %, which changes nothing; the compute went to conjecture 9).

## Proved independently / supported / not checked

- Proved independently: conjecture 8 at bases 24 and 26 (full recounts); conjecture 9's lower bound; every listed
  base-30 root (conj 8) and every listed cube hit (conj 9) is correct; the conj-9 candidate sets and the exact
  tiling of them by the published chunks.
- Supported by samples: conjecture 8 at base 30 (1 %, plus the 40 % margin); conjecture 9's upper bound (3.2 %
  pooled, ≥ 3.1 % in each of bases 28 and 30, 8.2 % in base 27; ≥ 223 random misses excluded at p ≤ 0.001).
- Not checked: a full independent recount of P₃(28), P₃(30) (about 100 and 190 core-hours at the measured
  43 s per 2³⁰-candidate chunk on eventeo) or of P₃(27) (168 chunks left, about 2 core-hours); conjecture 8 at
  base 30 beyond 1 %.

## Files (continuation)

`c89/tiling.py` (candidate sets, tiling check, `cand_b*.txt`), `gen_queue.py` + `queue.txt` (`queue_v1.txt`:
the order before base 27 was moved last), `drive2.py` (two children at `nice -n 15`, per-child `timeout`),
`run_h28.log`, `run_h30.log` (S/X lines), `tally.txt` (child CPU per call), `compare2.py` + `compare2.out`;
`compare.out` is the first verifier's `compare.py` rerun on its own logs (full-build runs, which also match the
published near-miss counts: base 27, 15 chunks, base 28, 2 chunks, no difference; its cu30 sample was never run).
