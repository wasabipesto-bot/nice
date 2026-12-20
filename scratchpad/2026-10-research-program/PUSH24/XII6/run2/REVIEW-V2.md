# Review of `c12x` version 2: the change from version 1 (2026-12-20)

Frozen source `PUSH24/XII6/run2/c12x.c`, sha256 `118da1fa501e4a9fbf2e7e36a5578c077152e9ba0163a31d730e845645768d32`
(checked on ivory and on the M4, 19:15–19:17 UTC); version 1 `c12x_v1.c` `38a0c722…`. My diff:
`review/v2/v1_v2.diff` (272 lines). Working files: `review/v2/` here, `~/claude/c12-review/v2/` on the M4 (all
computation there, `nice -n 19`). Line numbers below are those of the v2 file.

**Verdict: fit to run as it is.** The sieve and the exact ends did not change. The new word check is correct: I
proved it and tested it against my own big integers, up to L = 3,196,533. One recommendation, not a requirement
(R1): add a cheap run-time check of the digit strings for L > 20,000, which is the production case. There, nothing
at run time checks the digits; only the proof and the tests do.

## 1. The diff, classified

| function / place | change | class |
|---|---|---|
| header | v2 text, exit codes | comment |
| `lowK`, `highP` (lines 136, 168) | `exit(2)` → `exit(7)` | exit code only |
| `verify_base` (347–349, 365) | candidate count in `double` | diagnostic mode only (my D3) |
| new section 375–457: `times_n`, `wfail`, `exact_lin`, `word_check`, globals | the linear word check and its cross-check | **new logic** |
| `push` (654–656) | `realloc` checked, exit 5 | my D3 |
| `fast_base` (703–704, 742–748, 767) | 4 new buffers allocated, checked and freed; the word loop calls `word_check` (or `exact_lin` in `wtest`) instead of `exact` | the only change in the production path apart from the new section |
| `REF[]`, `RUN101_3000_FNV`, `LCTL[]`, `word_bufs`, `word_free` (808–854) | selftest data and helpers | test |
| `main` | modes `wtest`, `word`, `wrand`; `C12X_TESTPRED` refused by `run` and `selftest`; selftest parts 2 and 3; exit 2 for usage | test / CLI |

`low_sieve`, `high_sieve`, `ap_hit`, `cub_*`, `egcd_*`, `sq_thr`, `divm_`, `qdiv`, `zthr`, `high_pass`, `low_pass`,
`lowK` and `highP` (apart from the exit code), `exact`, `mul`, `digsum_ok`: **byte-for-byte unchanged in the diff.**
**Output comparison (M4):** `run` gives v1 = v2 byte for byte on every base 101–30,000 (23,920 bases with a length
class, 21 of them with words). It is also byte-identical at 100,665, 101,625 and 104,265 (with words), and at
2,359,297, 4,782,970, 9,437,185, 12,209,442, 14,348,908, 14,821,685 (447,115 surviving triples) and 15,999,999
(without words). All exits were 0. **The author's claim is confirmed.**

## 2. The new word check

**Mathematics.** n = [a]^u[c]^v = a·b^v·R_u + c·R_v, with R_k = (b^k − 1)/m (k copies of the digit 1). So for any
X ≥ 0, X·n = a·b^v·(X·b^k − X)/m |_(k=u) + c·(X·b^k − X)/m |_(k=v). This is the identity in the code, and it is
exact.
- **Why each division is exact:** b ≡ 1 (mod m), so m | b^k − 1, so m | X(b^k − 1).
- **Why the difference is non-negative:** X·b^k ≥ X because k ≥ 1.
- **Why nothing is lost at the top:** X·b^k − X < b^(lx+k), so it fits in lt = lx + k digits. The quotient
  digits are < b, because rem ≤ m − 1 gives cur ≤ (m − 1)b + (b − 1) = mb − 1 < mb. The product X·n < b^(lx+L),
  so it fits in lp = lx + L digits.

**Order of operations and edge cases.** n² = times_n(XN, L) and n³ = times_n(XS2, 2L). The input to the second
product is the untrimmed 2L digits; a leading zero there is harmless.
- **Terms:** term a uses k = u and offset v; term c uses k = v and offset 0. Both k ≥ 1, because 1 ≤ v ≤ L − 1.
- **Digit 0:** c = 0 makes term c vanish (correct). a = 0 never occurs.
- **Extremes:** u or v at 1 or L − 1 were tested (§3).
- **Leading zeros:** stripped from 2L and from 3L, exactly as in v1.
- **Verdict (lines 434–437):** lengths sum to b, and every digit of n², then of n³, is counted at most once. This
  is **the v1 test unchanged**, applied to XS2/XC2.
- **Index bounds:** the P cells hit are < lx + L by the bounds above, so the `length` abort (line 400) cannot fire.

**Limb bounds at b ≤ 16,000,001 (m ≤ 16,000,000 < 2²⁴), recomputed:**

| quantity | bound | author's figure |
|---|---|---|
| digits, quotient digits | ≤ m < 2²⁴ | 2²⁴ |
| division step rem·b + digit | ≤ (m − 1)b + m = b² − b − 1 < 2.56·10¹⁴ < 2⁴⁸ | below 2⁴⁸ ✓ |
| one product mult·WD | ≤ m² < 2⁴⁸ | ✓ |
| accumulator cell | at most one term-a product and one term-c product (each term writes each cell once): ≤ 2m² < 2⁴⁹ | ✓ |
| carry | carry_(i+1) ≤ (2m² + carry_i)/b, so it stays below 2m²/(b − 1) + 1 = 2m + 1 < 3.3·10⁷ < 2²⁵ | < 2²⁶ ✓ (true bound is 2²⁵) |

Everything is u64; indices fit in int (3L + 10 ≤ 9.6·10⁶).

**The three aborts (exit 6).**
- **Final borrow, `length`:** both are impossible for a correct program (above).
- **Remainder ≠ 0:** this catches a corrupted difference, as my q1 and q3 show.
- **Carry out:** this catches a lost cell (q4).

**Can a wrong digit string pass all three?** Yes. They are consistency conditions, not a check of the result. An
error in the accumulation, or in the final carry loop below the top cell, passes them: q5 overwrites instead of
adding and raises no abort. At L ≤ 20,000 (b ≤ about 100,000) `word_check` also runs the schoolbook product and
compares every digit. In production (b > 10⁶) no run-time check covers the digits.

**Recommendation R1 (cheap, O(L), optional):** for production words, compare Σ d_i·b^i mod p over XS2 and XC2
with (n mod p)² and (n mod p)³, for one or two 61-bit primes p. n mod p has the closed form a·b^v·R_u + c·R_v.
This would catch any digit error.

**Memory.** At L = 3,200,000, XS2, XC2, WT and WD are 3L + 10 u64 each, ≈ 76.8 MB each and 307 MB together.
They are allocated with `calloc` in `fast_base` (line 703), every allocation is checked (line 704, exit 5), and
they are freed at line 767. Only pages that are written become resident, so they count only at bases with a word.
Measured on the M4 with `/usr/bin/time -l`:

| base | resident set | CPU time |
|---|---|---|
| 15,982,665 (one word) | 558 MB | 6.5 s |
| 8,000,265 | 281 MB | 3.1 s |
| 1,006,425 | 37 MB | 0.37 s |
| v1 at 15,999,999 (no word) | 146 MB | |

Worst case, with every buffer touched: ≈ 410 MB (v1's) + 307 MB ≈ 720 MB. XS and XC (the schoolbook buffers,
128 MB) are still allocated in production but never touched there.

## 3. My tests

- **Digit strings against big integers** (`review/v2/wdig.c` includes the frozen v2 unchanged and dumps the full
  digit strings of n² and n³; `checkdig.py` rebuilds both integers by divide and conquer and compares them with
  n², n³ computed from the definition, checks that the top digit is non-zero and recomputes the verdict).
  **Every word PASS:**
  - 359 words: 150 random at 101–3,000; 150 random at 3,001–200,000; the extreme words a = m, a = 1, c = 0,
    c = m, v = 1, v = L − 1 at 102, 103, 104, 105, 2,000 and at two random larger bases; the three W words near 10⁵.
  - 69 in base 10 (NICE) and 68 (not).
  - The W word of 1,006,425 (L = 201,285).
  - **The W word of 15,982,665 (L = 3,196,533, b ≡ 0 mod 5): PASS (n² and n³ rebuilt from v2's 6,393,066 + 9,589,599 digits equal the big-integer powers exactly; v2's linear check took 0.19 s, the Python check about 13 min).**
- **Verdicts and words against my brute force:** v2's `run` output equals v1's over 101–30,000. In my first review
  my brute force matched v1 at every base 101–10,000 and at ten larger bases, so v2 matches it there too.
- **Positive control:** 69 in base 10 through the new path: the selftest's base-10 line `W 10 6 9 1 1 NICE`, and
  `wdig` NICE with the digits verified.
- **Mutants** (`review/v2/mutate_v2.py`, `mtest_v2.sh`, results `mtest_v2.out`). Detectors: selftest; `run 101 3000`
  against the reference; `run 8000265` against the reference; the digit-string check on four words with
  L > 20,000 (the production path, no cross-check); 69.

| mutant | caught by | comment |
|---|---|---|
| v00 (none) | – | clean |
| m02 (low period `>=`) | none | identical output |
| m15 | selftest (part 2) | now caught ✓ |
| m18 (schoolbook strip) | selftest exit 6, run exit 6 (cross-check) | now caught ✓ |
| q1 shifted copy loses its top digit | selftest/run exit 6 (remainder), digits 4/4 wrong, 69 lost | |
| q2 n³ strip starts at 3L − 1 | selftest exit 6, digits 3/4 wrong | `run 8000265` unchanged: there the verdict stays "not" |
| q3 division skips the top digit | exit 6 everywhere | |
| q4 carry loop one cell short | exit 6 (carry out) | |
| q5 `+=` → `=` | selftest exit 6 (cross-check), digits 4/4 wrong | **no abort in production; `run 8000265` unchanged** |
| q6, q8 verdict skips the top digit of n² / n³ | **none** | lenient only: they could add a false NICE, never lose a nice word |
| q7 n³ from the trimmed n² | none | equivalent mutant (no stale cell: P is cleared up to lp + 1 = 3L) |

On "m02 unreachable": I agree it is not reached in any tested base, but it is **not proved** unreachable in general.

When the low cut equals h, the mutant needs (h − 2) | m. That would mean m/(h − 2) ∈ (10, 11), and for every
class of b mod 5 that ratio misses 10 by a fixed offset. So it cannot happen for large b.

When L − 4 − maxP < h (b ≡ 0 mod 5 with a long P), E is arbitrary and M = E − 2 can occur at some base. The frozen
code uses `>`, which is proved correct (REVIEW §1 (8)), so this concerns the mutant only. I agree with the author
on n01, n04, n10: removing a check that never fires changes nothing.

## 4. The selftest (25 s on the M4)

- **Both length cases.** The 20 length controls cover (z₂, z₃) = (0, 0), (0, 1), (1, 1), (1, 2), at need = 0, 1,
  2, 3 and at L = 20,133. These are all the combinations that can occur: z₃ = 2 forces z₂ = 1, and z₂ = 1 forces
  z₃ ≥ 1 (REVIEW §1 (4)). ✓
- **Top of the range, b ≡ 0 (mod 5), with a word:** 15,982,665 ✓. Its checksum covers only the verdict "not".
- **Abort paths:** none fires in the selftest, and none can on correct code. They are exercised only by mutants
  (q1, q3, q4 above).
- **Still silent:**
  - (i) Lenient verdict errors (q6, q8): harmless for this search.
  - (ii) A digit error confined to L > 20,000 that keeps the lengths and the verdict "not": q5 shows the
    production path has no run-time detector. The selftest catches q5 only through the cross-check at small L.
    A bug that appears only at large L would pass. R1 closes this.
  - (iii) m02: see above.

## 5. The first run's words

`v2/run1_W.txt` holds 376 first-run words at the author's 320 bases. My `review/v2/lens.py` decides ℓ(n²) and
ℓ(n³) exactly from the top digits of n (an interval argument on integers; no theorem used).

**Result: 213 words have ℓ(n²) + ℓ(n³) = b and 163 do not**, exactly the author's split. On a sample of 40 of
the bases (every 8th), I ran v2 myself: its W lines are exactly the 24 first-run words with length sum = b, it
lists none of the 25 with sum ≠ b, and every verdict is "not". So the 163 dropped words really have the wrong
length; none of them can be nice.

## 6. Other points (no change needed)

- **Packaging caution:** `open_memstream` (selftest part 2) is POSIX 2008. Build without `-std=c99` (gcc's default
  gnu mode is fine); under strict C99 it is undeclared. gcc 8 then only warns, and the pointer could be truncated.
- **Test-only predicate:** `C12X_TESTPRED` is honoured by the diagnostic `fast` mode too. `run` and `selftest`
  refuse it, which is what matters.

## 7. Process

- **Forbidden files:** none opened. I read `v2/run1_W.txt`, the first run's output words; it contains no code.
- **Rule slips:** the shell wrappers of my background jobs (idle) were not all under `nice`. At most three of my
  processes computed at any time.
- **Still running:** nothing (checked 19:33 UTC on the M4).
