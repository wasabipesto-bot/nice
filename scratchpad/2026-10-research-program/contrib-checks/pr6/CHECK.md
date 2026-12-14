# PR-6 check: six Conjecture 6 witnesses (k = 18, 21, 22, 23, 25, 26)

Checked 2026-12-14, 19:20–19:29 UTC. Verdict: **all six rows CONFIRMED.** Every claimed length and every claimed D
is reproduced exactly by three programs (two GMP, one Python) for k ≤ 23, and by two GMP programs for k = 25, 26.
None of the contribution's code (`check.py`, `exact.cpp`, `scan.cpp`, `Replay.lean`) was run, compiled or imported.
`NOTES.md` was read, and the six rows and the `root` and `check` definitions in `Replay.lean` were read as text only.

## Definitions as read (pin `7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c`, local copy `2026-11-external/dan-1130/conjectures`, HEAD verified)

- `len b x = (Nat.digits b x).length`: the number of base-b digits, with no leading zeros.
- `word b 2 3 n = Nat.digits b (n^2) ++ Nat.digits b (n^3)` and `distinctLetters b n = (word b 2 3 n).toFinset.card`:
  the number of distinct digit values among all digits of n² and n³, internal zeros included.
- `I b = lengthRoots b 2 3 = (Finset.range (b ^ rootBound b 2 3)).filter (len b (n^2) + len b (n^3) = b)`, with
  `rootBound b 2 3 = (b − 2)/5 + 1` (floor division). So n ∈ I b ⟺ n < b^(⌊(b−2)/5⌋+1) ∧ len(n²) + len(n³) = b.
  **There is no lower end**: the length condition already forces n > 0.
- `conj6constructive`: the output `t.mem 0` satisfies `∈ I b ∧ 3 * b ≤ 4 * distinctLetters b (t.mem 0)`.

The contribution's paraphrase (n < b^(⌊(b−2)/5⌋+1), the length sum is b, and 3b ≤ 4·distinctLetters) is exactly what the
definitions say. (For these b, ⌊(b−2)/5⌋+1 = L = ⌊(b+3)/5⌋. Every n has exactly L digits, at the bound.)

## The six rows (from `Replay.lean`, fields k, m, s, f, A, B, Δ, M, C, expected D) — `rows.txt`

| k | m | s | f | A | B | Δ | M | C | D claimed |
|---|---|---|---|---|---|---|---|---|---|
| 18 | 126 | 396 | 1782 | 20878918117 | 21860454252 | 22443897231 | 22906317483 | 1589445764 | 197699 |
| 21 | 86 | 4820 | 18 | 3467995752563 | 884997022921 | 486947976445 | 4398042316801 | 50955817537 | 1622548 |
| 22 | 168 | 4904 | 9410 | 591019352364 | 1905578108520 | 5850905884395 | 5864059218603 | 4444741919241 | 3285910 |
| 23 | 235 | 6835 | 588 | 62659206565529 | 37468663874215 | 54679758997952 | 70368727400449 | 39067297021047 | 6656976 |
| 25 | 310 | 20950 | 32 | 395437125706551 | 1038077503117858 | 875341588590803 | 1125899839733761 | 300155747196908 | 27131324 |
| 26 | 138 | 95145 | 49667 | 35860159681736 | 241817504427739 | 1501057828696815 | 1501199831050923 | 11784940825355 | 52777706 |

## Ambiguity in the certificate

None that matters.

- **Field order.** The Lean structure names them `head, first, start, delta, modulus, last`. That matches NOTES's (f, A, B, Δ, M, C).
- **Placement.** Lean puts `first` at b^(sm) and block i (i = 1..s) at b^((s−i)m), with block s carrying `last`.
  This agrees with the NOTES display (A·b^E, interior at b^(E−im), C at the bottom).
- **Sign.** Every field is a `Nat`, so none is negative.
- **"mod".** NOTES fixes "least nonnegative remainders". The argument B + (i−1)Δ is never negative, so every reading of mod gives the same value.

No alternative reading had to be tried. Every interior correction is < b^m, so the blocks do not overlap (program P asserts this). The
formula is plain integer addition, so the overlap would not matter anyway.

## Programs (ours, in this directory; run on eventeo under `~/research/pr6-check/`, `nice -n 10`, `timeout`)

- **A (`chkA.c`, GMP).**
  - n built by mpz arithmetic: f·p·p shifted; (b^E − 1)/p by an exact division, divisibility checked; A·b^E; the interior by a balanced shift-and-add tree; + C.
  - n² = n·n and n³ = n²·n by `mpz_mul`. The length is ⌈bitlen/k⌉ from `mpz_sizeinbase(·,2)`.
  - The bound is checked as bitlen(n) ≤ k·rootBound.
  - Digits are read as k-bit fields straight from the limbs. D is counted in a bit map.
- **B (`chkB.c`, GMP, written differently).**
  - n laid out in a raw limb array by our own carry-propagating adds: a 1 at every k-bit position below kE; the corrections stepped additively mod M; f·p² placed as a 128-bit value. Then imported.
  - n² by `mpz_mul`, n³ by `mpz_pow_ui`.
  - **Both products cross-checked against n by our own residues mod 2⁶¹−1 and mod 10⁹+7**, independent of GMP's multiplication.
  - Digits from `mpz_export` with nails (one k-bit digit per 32-bit word). The length is the exported word count, and the top digit is checked nonzero.
  - The bound is checked as #digits(n) ≤ rootBound. D is counted in a byte array.
- **P (`chkpy.py`, Python 3.13 integers only).**
  - Interior from a binary string of zero-padded m-digit blocks; repunit from a binary string of `0…01` groups, checked as rep·p = b^E − 1.
  - n², n³ by Python.
  - Digits by cutting `bin()` into k-bit slices, with the top digit checked nonzero.
  - Run for k ≤ 23. k = 25 would take about 30 min and k = 26 about 1.5 h at the measured ×3.2 per doubling, which is beyond the per-call foreground limit, so P was not run there.

Raw outputs: `outA.txt`, `outB.txt`, `outP.txt`. The n residues mod 10⁹+7 and 10⁹+9 agree across all programs (A via GMP, B and P by their own arithmetic).

## Results (every quantity, by each program)

For every row, every program reported: n < b^rootBound true, len(n²) + len(n³) = b true, 4D ≥ 3b true. B's two mod-check flags were both true.

| k | prog | len n | len n² | len n³ | sum = b | D | 3b/4 | surplus | n mod 10⁹+7 | n mod 10⁹+9 | time |
|---|---|---|---|---|---|---|---|---|---|---|---|
| 18 | A | 52429 | 104858 | 157286 | 262144 | 197699 | 196608 | 1091 | 275110792 | 983648533 | 0 s |
| 18 | B | 52429 | 104858 | 157286 | 262144 | 197699 | 196608 | 1091 | 275110792 | 983648533 | 0 s |
| 18 | P | 52429 | 104858 | 157286 | 262144 | 197699 | 196608 | 1091 | 275110792 | 983648533 | 1 s |
| 21 | A | 419431 | 838861 | 1258291 | 2097152 | 1622548 | 1572864 | 49684 | 49615689 | 899198866 | 0 s |
| 21 | B | 419431 | 838861 | 1258291 | 2097152 | 1622548 | 1572864 | 49684 | 49615689 | 899198866 | 1 s |
| 21 | P | 419431 | 838861 | 1258291 | 2097152 | 1622548 | 1572864 | 49684 | 49615689 | 899198866 | 16 s |
| 22 | A | 838861 | 1677722 | 2516582 | 4194304 | 3285910 | 3145728 | 140182 | 361960617 | 497496679 | 0 s |
| 22 | B | 838861 | 1677722 | 2516582 | 4194304 | 3285910 | 3145728 | 140182 | 361960617 | 497496679 | 1 s |
| 22 | P | 838861 | 1677722 | 2516582 | 4194304 | 3285910 | 3145728 | 140182 | 361960617 | 497496679 | 54 s |
| 23 | A | 1677722 | 3355443 | 5033165 | 8388608 | 6656976 | 6291456 | 365520 | 184991809 | 754834578 | 2 s |
| 23 | B | 1677722 | 3355443 | 5033165 | 8388608 | 6656976 | 6291456 | 365520 | 184991809 | 754834578 | 2 s |
| 23 | P | 1677722 | 3355443 | 5033165 | 8388608 | 6656976 | 6291456 | 365520 | 184991809 | 754834578 | 171 s |
| 25 | A | 6710887 | 13421773 | 20132659 | 33554432 | 27131324 | 25165824 | 1965500 | 650172254 | 748666059 | 7 s |
| 25 | B | 6710887 | 13421773 | 20132659 | 33554432 | 27131324 | 25165824 | 1965500 | 650172254 | 748666059 | 9 s |
| 26 | A | 13421773 | 26843546 | 40265318 | 67108864 | 52777706 | 50331648 | 2446058 | 249190355 | 422786128 | 14 s |
| 26 | B | 13421773 | 26843546 | 40265318 | 67108864 | 52777706 | 50331648 | 2446058 | 249190355 | 422786128 | 20 s |

The claimed square lengths, cube lengths, D and surpluses all match exactly.

## Verdicts

| k | verdict |
|---|---|
| 18 | CONFIRMED (A, B, P): in I_b, D = 197699 as claimed, surplus 1091 |
| 21 | CONFIRMED (A, B, P): D = 1622548 as claimed, surplus 49684 |
| 22 | CONFIRMED (A, B, P): D = 3285910 as claimed, surplus 140182 |
| 23 | CONFIRMED (A, B, P): D = 6656976 as claimed, surplus 365520 |
| 25 | CONFIRMED (A, B, with independent residue checks of both products): D = 27131324 as claimed, surplus 1965500 |
| 26 | CONFIRMED (A, B, with independent residue checks of both products): D = 52777706 as claimed, surplus 2446058 |

## Not checked

- Nothing about how the witnesses were found: `scan.cpp`, the phase recipe in NOTES, the "proved algebraic conversion", and the scorer claims.
- No kernel proof. These are machine computations.
- For k = 25, 26, programs A and B share GMP. B's residue checks make a GMP multiplication error that still gives the same results unlikely, but they are not a proof against one.
- The fingerprints in NOTES are not given numerically, so they were not compared.
- Nothing about the other five open k (9, 10, 11, 14, 15), and nothing about a polynomial-time RAM program, which `conj6constructive` asks for. These six rows are finite instances only.
