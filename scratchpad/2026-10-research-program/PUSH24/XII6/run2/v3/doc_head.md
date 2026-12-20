# c12x version 3: frozen source for the cluster (2026-12-20)

**Frozen source: `c12x.c`, sha256 `6db5ead27b92c4cf3923d70f9a113c507e3af45f2924ac34cb0b4a0938bc13de`.**
Version 2 kept as `c12x_v2.c` (`118da1fa…68d32`, reviewed in `REVIEW-V2.md`); v1 as `c12x_v1.c`; v0 as `c12x_v0.c`.
Work 19:25–20:30 UTC; logs in `v3/`.

## Build

    gcc -O2 -Wall -Wextra -o c12x c12x.c     # also with -std=c99 and -std=c11: all three warning-free (gcc 14.2, eventeo)
    cc  -O2 -Wall -Wextra -o c12x c12x.c     # Apple clang 17, also -std=c99: warning-free
    ./c12x selftest                          # "... PASSED", exit 0

## Changes from v2

Unchanged: the sieve, the exact ends, the linear product and the verdict. Additions only:

| where | change | reason |
|---|---|---|
| lines 1–2 | `#define _POSIX_C_SOURCE 200809L` before any include | declares `open_memstream` and `clock_gettime` under `-std=c99` / `-std=c11` (REVIEW-V2 caution) |
| header | v3 note | |
| new: `MODP[]`, `mulp`, `powp`, `horner`, `mod_check`, `g_corrupt` | the modular check below | REVIEW-V2 R1 |
| `word_check` | calls `mod_check` for every word at every L, after the linear product; test-only corruption hook | R1 |
| `main`, mode `word` | goes through `word_check` (the production path) and reads `C12X_CORRUPT` (test only; no other mode reads it) | demonstration |

**The modular check (R1).** For p₁ = 2⁶¹ − 1 and p₂ = 2⁶¹ − 31 (both prime: deterministic Miller–Rabin with the first 12
prime bases, valid below 3.3·10²⁴; both exceed m, so m is invertible mod p):
- n mod p = a·b^v·R_u + c·R_v, with R_k = (b^k − 1)·m⁻¹ mod p. This is computed from (a, u, c, v, b) alone by
  square-and-multiply, with m⁻¹ = m^(p−2), never from a digit string.
- Horner's rule over the trimmed digits of n² and n³ must then give (n mod p)² and (n mod p)³.
- It also checks that the trimmed lengths are within 2L and 3L and that their top digits are non-zero (Horner is
  blind to leading zeros).

Bounds: residues < 2⁶¹; a product of two residues < 2¹²²; a Horner step h·b + d < 2⁶¹·2²⁴ + 2²⁴ < 2⁸⁶; all in
`unsigned __int128`. Any mismatch is exit 6, with the base and word named.

**Cost.** Per prime, Horner passes over the 2L digits of n² and the 3L digits of n³, with a 128-bit remainder per digit.
At the largest word-bearing base (b = 15,982,665, L = 3,196,533) the word check takes 0.48 s instead of 0.18 s on the
M4 (+0.30 s: `c12x word 15982665 15982662 7783194 1766829`, v3 against v2). The first run had 7,522 such words: under
two core-hours in all.

## Validation of the change

| test | result |
|---|---|
| builds | gcc with -std=c99, with -std=c11 and with no -std option, each `-O2 -Wall -Wextra`: 0 warnings (`v3/v3gcc.log`); clang default and -std=c99: 0 warnings |
| selftest | PASSED on all builds: M4 27 s; eventeo 107 s for the default build (another agent's container job was running there), 101 s each for the -std=c99 and -std=c11 builds |
| byte identity with v2 | `run` at the 9 test bases: sha256 equal to v1 and v2 on both machines. `run 101 3000`: sha256 4fb0a817…246dc6, equal to v1 and v2. The word bases 1,006,425 and 8,000,265: output equal to v2's. 1,006,425, 8,000,265, 15,982,665: equal between the M4 and eventeo (`v3/v3val_*.log`) |
| `wtest 101 3000` | 225,430 words, 0 mismatches, no abort (both machines) |
| the 320 word-bearing bases of v2 (c), eventeo | 320 of 320 exit 0, no abort; every output byte-identical to v2's; 213 words in both runs with the same verdict, 163 first-run words removed by the length rule, 0 only in c12x (`v3/wcmp3_report.txt`) |
| deliberate corruption at L = 3,196,533 | one middle digit of n² (`C12X_CORRUPT=2`) and of n³ (`=3`) at b = 15,982,665: each stopped with `SELFCHECK word modular … p=2305843009213693951`, exit 6 |

**Mutants of the word check against v3** (`v3/mut/`, `v3/mtest3.sh`, `v3/mtest3_final.txt`): the reviewer's q1–q8 and my
n01–n11. "Production" means the path at L > 20,000, where the schoolbook cross-check is off: `run 1006425`,
`run 8000265`, `word 15982665 …`.

| mutant | change | caught in production | selftest |
|---|---|---|---|
MUTROWS

- **Now caught in production** (v2 caught them only in the selftest): q2, q5, n09, n11, all by the modular check.
- **n05, n06** (leading zeros of n² or n³ kept): inert on these three words, whose squares and cubes have full length.
  On a word with a short square (`word 15999999 1 0 1600000`, ℓ(n²) = 2L − 1) both stop with `SELFCHECK word length`,
  exit 6.
- **Still only in the selftest:** n07, n08, the verdict logic. No run-time check can tell a correct verdict from a
  wrong one without recomputing it.
- **Never caught:**
  - n01, n04, n10 each remove a check that cannot fire on correct code;
  - q6, q8 are lenient: they could only add a false NICE, never lose a nice word, and any NICE would be checked by hand;
  - q7 is an equivalent mutant.

