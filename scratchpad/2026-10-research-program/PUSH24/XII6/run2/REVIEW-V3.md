# Review of `c12x` version 3: the change from version 2 (2026-12-20)

Frozen source `PUSH24/XII6/run2/c12x.c`, sha256 `6db5ead27b92c4cf3923d70f9a113c507e3af45f2924ac34cb0b4a0938bc13de`
(checked on ivory and on the M4 at 20:16–20:17 UTC). Version 2 is `c12x_v2.c` (`118da1fa…`). My diff is
`review/v3/v2_v3.diff` (50 lines). Files are in `review/v3/` here and in `~/claude/c12-review/v3/` on the M4, where
all computation ran under `nice -n 19`. Line numbers refer to the v3 file.

**Verdict: fit to run as it is. I found no defect.** One optional hardening, H1 below, closes the one blind spot of
the modular check. It is not needed for correctness: correct code cannot reach that spot.

## 1. What the diff touches

| place | change |
|---|---|
| lines 1–2 | `#define _POSIX_C_SOURCE 200809L` before every include |
| header | a v3 note |
| new code, lines 445–472 | `MODP[]`, `mulp`, `powp`, `horner`, `mod_check`, `g_corrupt` |
| `word_check`, lines 477–479 | a test-only corruption hook, then `mod_check(a, c, v)` for every word |
| `main`, mode `word` | goes through `word_check` and reads `C12X_CORRUPT`; no other mode reads it |

Nothing else is touched: the sieve, the exact ends, `times_n`, `exact_lin` (including the verdict), `exact`, the cuts,
the word loop, the output format, `REF[]` and the selftest are all unchanged. The new macro does not change the
build. Clang builds the file cleanly with `-O2 -Wall -Wextra` and also with `-std=c99 -Wall`; the macro resolves
the v2 caution about `open_memstream` under `-std=c99`.

## 2. The modular check

**Primality.** p₁ = 2⁶¹ − 1 = 2,305,843,009,213,693,951 and p₂ = 2⁶¹ − 31 = 2,305,843,009,213,693,921.
- The constants in the code are exactly these two numbers.
- Both are prime. I checked them with my own deterministic Miller–Rabin over the first 12 prime bases, which is
  valid below 3.3·10²⁴. p₁ is also the Mersenne prime M₆₁.
- Both are greater than m, so m is a unit mod p, and m⁻¹ = m^(p−2) by Fermat.

**Closed form.** n = a·b^v·R_u + c·R_v with R_k = (b^k − 1)/m, an integer for every k ≥ 0 (R₀ = 0).
- Mod p this gives R_k ≡ (b^k − 1)·m⁻¹. That holds for all u, v ≥ 0, every a, c < b, c = 0 included, and the
  extremes u or v = 1 or L − 1.
- `powp` is square-and-multiply with r = 1 % p, and handles e = 0.
- The code computes n mod p from (a, c, u = L − v, v, b) alone. It never reads XN or any digit string.

**Bounds.** These hold in `unsigned __int128`.
- Residues are < p < 2⁶¹, and a product of two residues is < 2¹²².
- A Horner step is h·b + d < 2⁶¹·2²⁴ + 2²⁴ < 2⁸⁶, using b ≤ 16,000,001 < 2²⁴.
- `(powp(b,k) + p − 1) % p` stays below 2⁶².

**Which digits are evaluated.** Horner runs over XS2[0 … XLS2 − 1] and XC2[0 … XLC2 − 1]. These are exactly the
cells the verdict reads, and nothing writes the buffers between the verdict in `exact_lin` and `mod_check` (in
production). The length check first requires 1 ≤ XLS2 ≤ 2L, 1 ≤ XLC2 ≤ 3L and non-zero top digits. So a trim that
kept a leading zero aborts, and a trim that lost a non-zero digit changes the value by d·b^k ≢ 0 (mod p), which
also aborts.

**Can a wrong digit string pass?**
- A natural error is caught unless the difference between the wrong and the true value is divisible by p₁p₂ ≈ 2¹²².
- **Systematic blind spot:** the check compares integer values, not representations. A string with the right
  value but a digit ≥ b (a non-canonical carry) passes both primes, and any modulus would. My mutant q9 does
  exactly this and passes at run time on 4 of 5 large-L words (§3).
  - In v3 this is unreachable, because every digit is reduced as `cur % b` in the final carry loop.
  - But if it happened, the verdict, which runs before the check, would index `XCNT` at d ≥ b, out of bounds.
- **What the closed form and the product share:** the inputs (a, c, v), L = ⌊(b + 3)/5⌋, b, and the convention
  "u copies of a on top". The check therefore proves that the digit strings are n² and n³ for the word that
  `word_check` was asked about. It cannot detect an error in which words are enumerated, or a wrong L; those rest
  on the proofs in REVIEW §1.
- **H1 (optional):** in `mod_check`, also require every digit to be < b, and call it before the verdict. That is
  one O(L) comparison loop. With H1, a passing string is the canonical base-b representation of an integer
  ≡ n² (mod p₁p₂), with the right number of digits.

## 3. My tests (M4)

- **Output identity v2 = v3**, byte for byte:
  - `run` over every base 101–30,000 (23,920 bases with a length class).
  - The word-bearing bases 100,665, 101,625, 104,265, 1,006,425, 8,000,265 and 15,982,665 (one W word each).
  - 14,821,685 (447,115 surviving triples, no word).
  - All exits 0. The selftest passes.
- **Big-integer digit strings against v3's production path** (`review/v3/wdig3.c` calls `word_check`, so the
  modular check and, for L ≤ 20,000, the cross-check run before the dump; `checkdig.py` is from the v2 review):
  - 359 words from the v2 sample, including the extreme words: **359 PASS.**
  - The largest word (15,982,665, L = 3,196,533): **PASS** (n² and n³ rebuilt from the 6,393,066 + 9,589,599 digits equal the big-integer powers; verdict not).
- **Corrupted digit at large L:** `C12X_CORRUPT=2` and `=3` (one middle digit of n² or n³ +1) on the
  15,982,665 word, and `=2` on the 1,006,425 word: **all caught**, `SELFCHECK word modular … p = 2⁶¹ − 1`,
  exit 6. The uncorrupted word exits 0, in 0.48 s.
- **Mutants** (`mutate_v3.py`, `mtest_v3.sh`, `mtest_v3.out`). Detectors: selftest; `run 101 3000`; `run 8000265`;
  and mode `word` on five words with L > 20,000, where only the modular check guards the digits.

| mutant | selftest | run 101–3000 | run 8000265 | `word` exits at L > 20,000 | comment |
|---|---|---|---|---|---|
| v00 | 0 | same | 0 | 0,0,0,0,0 | |
| q1 shifted copy loses its top digit | 6 | 6 | 6 | 6,6,6,6,6 | |
| q2 n³ strip from 3L − 1 | 6 | 6 | 6 | 6,6,6,0,6 | the 0: n³ shorter than 3L, so the mutant has no effect |
| q3 division skips the top digit | 6 | 6 | 6 | 6,6,6,6,6 | |
| q4 carry loop one cell short | 6 | 6 | 6 | 6,6,0,0,6 | the 0s: top cell already 0, no effect |
| q5 `+=` → `=` | 6 | 6 | 6 | 6,6,6,6,6 | **now aborts in production** (in v2 it was silent there) |
| q6, q8 verdict skips a top digit (lenient) | 0 | same | 0 | 0 | not a digit error; the check is not meant to see it (it can only add a false NICE) |
| q7 (equivalent) | 0 | same | 0 | 0 | |
| q9 non-canonical digit, same value | 6 | 6 | 6 | **0,0,0,0,6** | the blind spot of §2; caught at L ≤ 20,000 by the schoolbook cross-check, and at 2 of the large words because the value changed in the n³ pass |

  Every mutant that makes a digit string wrong in value (q1–q5) now aborts at run time on the production path.
- **UBSan** (clang 17, `-O1 -g -fsanitize=undefined -fno-sanitize-recover=all`):
  - `run 101 3000`: exit 0, output identical to the plain build, no report.
  - `run` at 100,665, 1,006,425, 8,000,265 and 15,982,665 (each with a word through the new check): exit 0, outputs
    identical, no report.
  - `selftest` PASSED, no report.
  - ASan was not run: Apple's ASan deadlocks on this macOS, and eventeo was not to be used.

## 4. Not checked

- No build with the cluster's gcc and no x86 run of v3 (my runs are clang/arm64 only).
- No ASan on v3.
- The cost increase is the author's figure: I saw 0.48 s per word at the top base, against 0.19 s in v2.

## 5. Process

- No forbidden file opened.
- The idle wrapper shells of my background jobs were again not all under `nice`. At most three of my processes
  computed at once.
- Still running: nothing (checked 20:33 UTC on the M4).

## Version 4 (H1): review of the diff v3 → v4

Frozen source `c12x.c` sha256 `c8bb3af4e0a403f7b5dbbc15ae545b6a499a452e64b4f10a9c4012be14f22326` (checked on ivory and the
M4, 21:09 UTC); v3 = `c12x_v3.c` (`6db5ead2…`). Diff: `review/v4/v3_v4.diff` (header note; new `wdigit` (lines 423–426);
two loops in `exact_lin`, lines 440–441). **Nothing else is touched.** The loops run after both products and the trims and
**before the verdict** (and before the test predicates) reads any digit; they cover **every cell** of both buffers
(XS2[0 … 2L − 1], XC2[0 … 3L − 1], a superset of the trimmed strings); digits are unsigned, so "< b" is the full range
check; failure is exit 6. The test-only corruption hook (mode `word`) runs after this check and keeps digits < b.

**Tests (M4).**
- q9 (one non-canonical digit, same value): **exit 6 at all five large words** ("SELFCHECK word digit >= b"),
  against 4 of 5 passing in v3.
- `run` 101–30,000: byte-identical to v3. Also identical at 100,665, 101,625, 104,265, 1,006,425, 8,000,265,
  15,982,665 and 14,821,685; every exit 0. Selftest PASSED.
- UBSan (clang, `-O1 -fsanitize=undefined -fno-sanitize-recover=all`): `selftest` PASSED, no report; `run 15982665`
  (a word) exit 0, no report, output identical to the plain build.

**What is certified at run time for each word that reaches the word check.**
- The two strings consist of digits in [0, b).
- Their lengths are ≤ 2L and ≤ 3L, with non-zero top digits. So each string is the canonical base-b representation of
  some integer N₂, N₃ (b^(ℓ−1) ≤ N < b^ℓ).
- N₂ ≡ n² and N₃ ≡ n³ modulo p₁p₂ ≈ 2¹²², where n mod p comes from (a, c, u, v, b) alone, never from the digits.
- So the strings are those of n² and n³, unless a wrong value agrees with the true one modulo both primes. That cannot
  happen systematically, only by a coincidence of probability about 2⁻¹²² per word.
- The verdict (length sum = b, every digit at most once) is then read from certified strings. The same code was
  checked against the definition in all my tests.

**Not certified at run time:**
- that the word is the intended one (enumeration, L, the cuts);
- that discarded digits and words were rightly discarded (the sieve, LOW/HIGH/AM);
- the verdict logic itself.

These rest on the proofs (REVIEW §1), the closed-form self-checks, and the tests.

**Verdict on version 4: fit to run.** Nothing of mine is running (checked 21:12 UTC).
