# c12x version 2: frozen source for packaging (2026-12-20)

**Frozen source: `c12x.c`, sha256 `118da1fa501e4a9fbf2e7e36a5578c077152e9ba0163a31d730e845645768d32`.**
Version 1 kept unchanged as `c12x_v1.c`, sha256 `38a0c722b50be04e3f87db568172d69d202f816e7eed898be45a3d1f3a4d1d1f`
(reviewed in `REVIEW.md`); v0 as `c12x_v0.c` (`d24cba34…af1d123b`).

Work 17:55–19:30 UTC. The M4 (`~/claude/c12-run2/`, nice 19, at most three processes) and eventeo
(`~/research/c12x/`, nice 15, at most two). Logs of this round in `v2/` unless named otherwise.

## Why version 2

`exact()` (schoolbook, 3L² steps) costs about 56 h per word near b = 1.6·10⁷ (`anvil2/NOTES.md`, REVIEW D1). Version 2
checks each word in linear time; it also folds in the reviewer's findings D2 and D3.

## The linear word check (section "v2: linear word check", functions `times_n`, `exact_lin`, `word_check`, `wfail`)

**Identity.** n = [a]^u[c]^v = Σ_{i<v} c·b^i + Σ_{v≤i<L} a·b^i = c·R_v + a·b^v·R_u with R_k = (b^k − 1)/m, m = b − 1.
So for any digit string X: X·n = a·b^v·(X·b^u − X)/m + c·(X·b^v − X)/m. Each quotient is exact because b ≡ 1 (mod m)
gives m | b^k − 1; X·b^k − X ≥ 0. `times_n` forms each difference digit by digit with a borrow (final borrow must be 0),
divides it by the single digit m from the top (final remainder must be 0), multiplies by a or c, adds at offset v or 0,
then normalises the carries (final carry must be 0: the product has at most lx + L digits). Any failure: exit 6.
n² = n·n (X = the L digits of n), n³ = n²·n (X = the 2L digits of n², leading zeros included: the value is the same).
The digits of n² and n³ are then trimmed of leading zeros and tested exactly as `exact()` does (total length b, every
digit at most once).

**Bounds at b ≤ 16,000,001 (< 2²⁴).** Digits < 2²⁴. Division: cur = rem·b + digit ≤ (m − 1)·b + b − 1 = m·b − 1 < 2⁴⁸,
so each quotient digit cur/m < b. Each product cell receives at most two terms (one from each R) of at most
(b − 1)² < 2⁴⁸: < 2⁴⁹; carry < 2⁴⁹/b + 1 < 2²⁶; cur < 2⁵⁰. All in `uint64_t`. Lengths: n² ≤ 2L, n³ ≤ 3L digits, buffers
3L + 4.

**Cost.** O(L): about 0.18 s per word at L = 3,200,000 on the M4 (`c12x word 15999999 …`, three words: 0.161–0.179 s);
on eventeo the whole word phase of `run 15982665` (1,086,910 surviving triples through the digit sum plus one word) took
0.72 s. Memory: four extra buffers of 3L + 4 words, touched only when a word is checked: peak RSS 558 MB at b =
15,982,665 (with a word), against 146 MB without.

**Cross-check kept.** `exact()` (schoolbook, unchanged) runs as well when L ≤ 20,000 (b ≤ 100,000; never in the
production range, always in `selftest`'s small bases and in tests), and the two digit strings (lengths and every
significant digit) and verdicts must agree, else exit 6. Mode `wtest LO HI` does `run`'s work and passes every
surviving word (no congruence filter) through both products; mode `wrand LO HI N SEED` does the same for N uniformly
random words per base (any a, c, v, not only survivors); mode `word b a c v` times the linear check alone.
Env `C12X_TESTPRED` = 1 (length condition only), 2 (digits of n² distinct), 3 (length condition and digits of n²
distinct) replaces the verdict for tests; `run` and `selftest` refuse to start with it (exit 2).

## Changes from v1 (`diff c12x_v1.c c12x.c`)

**The sieve and the exact ends are unchanged** (`low_sieve`, `high_sieve`, `ap_hit`, `cub_*`, `egcd_*`, `sq_thr`,
`divm_`, `qdiv`, `zthr`, `high_pass`, `low_pass`, `stest`, and from the c12_128 part `lowK`, `highP` apart from one exit
code, `exact`, `mul`, `digsum_ok`). `run` output at the 9 test bases of DESIGN.md is **byte-identical to v1's** (sha256
equal at all 9, on the M4 and on eventeo: `v2/xcheck_m4v2.log`, eventeo `xcheck_ev3.log`), and `run 101 3000` is
byte-identical to v1's (sha256 4fb0a817…246dc6) — the words there go through the new check (and the cross-check).

| where | change | reason |
|---|---|---|
| header | v2 description, the modes, the exit codes | |
| `lowK`, `highP` | `exit(2)` → `exit(7)` on "no repeat within the cap" | D3: one meaning per exit code |
| `verify_base` (diagnostic) | the candidate count (L − 1)·m² in `double` | D3: signed overflow above b ≈ 2·10⁶ |
| `push` | the result of `realloc` checked (exit 5) | D3 |
| new section: `times_n`, `wfail`, `exact_lin`, `word_check`, buffers `XS2 XC2 WT WD`, `g_wtest`, `g_pred`, `g_xlimit` | the linear check and its cross-check | D1 |
| `fast_base` | allocates/frees the four buffers; the word loop calls `word_check` (in `wtest`: every survivor through both, `WT` lines for positives of a test predicate) | D1 |
| `REF[]` | 15,999,999 removed (time); added 10 (the nice root 69), 1,006,425, 8,000,265, 15,982,665 (b ≡ 0 mod 5) | words in every selftest |
| new `RUN101_3000_FNV`, `LCTL[]`, `word_bufs`, `word_free` | selftest parts 2 and 3 | D2 |
| `main` | modes `wtest`, `wrand`, `word`; `C12X_TESTPRED` read, refused by `run` and `selftest`; selftest parts 2 and 3; exit 2 for usage errors (were 1) | |

**Exit codes** (one meaning each, top of the file): 0 all passed; 1 selftest/wtest/wrand mismatch; 2 usage or range
refused; 3 closed-form or inverse self-check; 4 write error; 5 allocation; 6 word-check self-check; 7 impossible
expansion. **HIGH margin:** the reviewer shows margin 4 would suffice; the code keeps 5 (the safe side: it can only add
words to check).

## Selftest (version 2)

1. 22 reference bases with their checksums: the 18 of v1 minus 15,999,999, plus 10 (69 is nice: `W 10 6 9 1 1 NICE`,
   checksum f4cfa0fc51f09983 from `wtest 10 10`), 1,006,425 (cf09077a1327697d: **v1's schoolbook gave the same
   checksum**, `anvil2/test/logs/wtime.log`, 930 s), 8,000,265 (2da8cc5129f21c12) and 15,982,665 (b ≡ 0 mod 5,
   1e8de987f4ecda0e), whose W lines equal the first run's. With 100,665, 101,625, 104,265, **seven reference bases
   carry a word through the congruence.**
2. The whole text of `run 101 3000` (1,058,955 bytes): FNV-1a 8f9cebbc77ddea43, computed with Python from v1's output
   file (the reviewer's reference, sha256 4fb0a817…).
3. 20 length controls (`v2/lenctl.py`, Python big integers): words at b = 102, 103, 104, 105 (5L − b = 3, 2, 1, 0) and
   100,665, covering (z₂, z₃) = (0, 0), (0, 1), (1, 1), (1, 2) — the only combinations that occur — each with its exact
   ℓ(n²), ℓ(n³) and its verdict under the length-only predicate (true at one control per base); the linear lengths must
   match, the length-only verdict must match, the real verdict must be "not", and for L ≤ 2,000 the schoolbook lengths
   too.

Time: **24 s on the M4, 103 s on eventeo** (one core; measured while a sanitizer run used the second core).

## Validation of version 2

| test | result |
|---|---|
| build `-O2 -Wall -Wextra` | clean on the M4 (clang 17) and eventeo (gcc 14) |
| selftest | PASSED on both (`v2/selftest_*`) |
| (a) `wtest 101 3000`: every surviving word of every base, both products, full digit strings | **225,430 words, 0 mismatches** (M4; again under UBSan and under ASan+UBSan) |
| (a′) `wrand`, uniformly random words (not only survivors) | 101–3,000, 30 per base: 69,600 words; 20,001–20,200, 3 per base: 480 (L ≈ 4,000); 100,000–100,010: 9 (L ≈ 20,000): **0 mismatches** |
| (b) positive controls | base 10: `W 10 6 9 1 1 NICE`, nice = 1, through the new check (and the cross-check); predicates on `wtest 101 130` (72,162 words compared, 0 mismatches each): length only 69,783 positives (1,753 among the congruence words, `nice` > 0 at 18 bases), n² distinct 188 (9; 3 bases), length + n² distinct 167 (7; 2 bases); **every positive of predicates 2 and 3 and 400 evenly spaced positives of predicate 1 recomputed with Python big integers: 0 false** (`v2/predcheck.py`, `v2/predcheck.log`) |
| (c) first run's W lines (eventeo, `v2/wcmp_*`) | 320 bases with first-run words (every 21st of the 6,265 such bases plus the 20 largest with b ≡ 0 mod 5; 193 at b ≡ 0, 122 at b ≡ 3): every run exit 0, nice = 0; 376 first-run words; 213 c12x words, **all 213 also in the first run with the same verdict "not"**; the other 163 first-run words have a top digit that c12x's length rule removes (checked digit by digit with `c12x ends`: P_a ≤ 3, reason L, for all 163); 0 words only in c12x |
| (d) UBSan (clang, M4) and ASan+UBSan (gcc, eventeo) | `run 101 3000` (sha256 = v1's), `wtest 101 3000` (225,430 words, 0 mismatches), `run` at 1,006,425, 8,000,265, 15,982,665 (W lines and checksums as reference), selftest: **no report** (`v2/san2_*`) |
| byte identity | 9 test bases: v2 = v1 on both machines; the 3 word bases: eventeo = M4 |

## Fault injection on version 2 (`v2/mutate2.py`, `v2/mtest2.sh`, results `v2/mtest2_final.txt`)

The reviewer's 22 mutations applied unchanged to v2, plus 11 of the new code. Detectors: selftest; `run 101 3000`
(exit, output against v2's = v1's reference); `wtest 101 1000`; 69 in base 10 (`fast 10 10`); `run` at 1,006,425 and
8,000,265 (exit, output against reference).

| mutant | change | caught by | v1 (REVIEW §3) |
|---|---|---|---|
| m00 | none (the frozen source) | **none** |  |
| m01 | ap_hit window lengthened by one (p <= phi + 1) | selftest (exit 1); run 101..3000 differs |  |
| m02 | low square period test off by one (>= instead of >) | **none** | v1: selftest pass (as in v1) |
| m03 | high square window starts at a leading zero (plo = z2) | selftest (exit 1); run 101..3000 differs | v1: selftest pass |
| m04 | high cube probes include a leading zero (j >= z3) | selftest (exit 1); run 101..3000 differs | v1: selftest pass |
| m05 | low square residue A0 off by one | selftest (exit 3); run-time exit 3; run 101..3000 differs; wtest (exit 3); word bases differ/exit 3 |  |
| m06 | inverse off by one in ap_hit (unit case) | selftest (exit 1); run 101..3000 differs |  |
| m07 | digit class skipped: high pass stops at A21 instead of A31 | selftest (exit 1); run 101..3000 differs |  |
| m08 | zthr: A31 one too small | selftest (exit 3); run-time exit 3; run 101..3000 differs; wtest (exit 3); word bases differ/exit 3 |  |
| m09 | cube recurrence: second difference dropped | selftest (exit 3); run-time exit 3; run 101..3000 differs; wtest (exit 3); word bases differ/exit 3 |  |
| m10 | HIGH margin 4 instead of 5 in the word loop (lo = L - P - 3) | selftest (exit 1); run 101..3000 differs; word bases differ/exit 0 |  |
| m11 | digit-sum residue wrong (+1) | selftest (exit 1); run 101..3000 differs; 69 lost; word bases differ/exit 0 |  |
| m12 | low square threshold +1 | selftest (exit 3); run-time exit 3; run 101..3000 differs; wtest (exit 3); word bases differ/exit 3 |  |
| m13 | high square threshold +1 | selftest (exit 3); run-time exit 3; run 101..3000 differs; wtest (exit 3); word bases differ/exit 3 |  |
| m14 | low cut one too high (L - 3 - maxP) | selftest (exit 1); run 101..3000 differs; word bases differ/exit 0 |  |
| m15 | second high pass condition strict (> instead of >=) | selftest (exit 1); run 101..3000 differs | v1: selftest pass |
| m16 | ap_hit: the threshold value d == thr no longer excluded | selftest (exit 1); run 101..3000 differs | v1: selftest pass |
| m17 | lowK cube step loses the -e term | selftest (exit 1); run 101..3000 differs; word bases differ/exit 0 |  |
| m18 | exact: leading zeros of n^2 not stripped | selftest (exit 6); run-time exit 6; run 101..3000 differs; wtest (exit 1, 15211 mismatches); 69 lost | v1: selftest pass |
| m19 | highP: length rule never fires | selftest (exit 1); run 101..3000 differs |  |
| m20 | low sieve: cube loop window shortened by one at the top (i < E - 1) -- sound direction | selftest (exit 1); run 101..3000 differs |  |
| m21 | low sieve: cube loop window lengthened by one (i <= E) | selftest (exit 1); run 101..3000 differs |  |
| m22 | AM rule: lo = L - 1 instead of L - 2 for a = m (drops v = L - 2: unsound) | selftest (exit 1); run 101..3000 differs |  |
| n01 | v2: zero-remainder check removed | **none** |  |
| n02 | v2: term a placed one position too high (off = v + 1) | selftest (exit 6); run-time exit 6; run 101..3000 differs; wtest (exit 6); 69 lost; word bases differ/exit 6 |  |
| n03 | v2: borrow lost in X b^k - X | selftest (exit 6); run-time exit 6; run 101..3000 differs; wtest (exit 6); 69 lost; word bases differ/exit 6 |  |
| n04 | v2: carry-out check removed | **none** |  |
| n05 | v2: leading zeros of n^2 not stripped | selftest (exit 6); run-time exit 6; run 101..3000 differs; wtest (exit 1, 15211 mismatches); 69 lost |  |
| n06 | v2: leading zeros of n^3 not stripped | selftest (exit 6); run-time exit 6; run 101..3000 differs; wtest (exit 1, 39386 mismatches); 69 lost |  |
| n07 | v2: length condition dropped from the verdict | selftest (exit 6); 69 lost |  |
| n08 | v2: digits of n^3 not tested | selftest (exit 6); run-time exit 6; run 101..3000 differs; wtest (exit 1, 276 mismatches); 69 lost |  |
| n09 | v2: digits a and c swapped in the product | selftest (exit 6); run-time exit 6; run 101..3000 differs; wtest (exit 1, 223097 mismatches); 69 lost |  |
| n10 | v2: production cross-check (L <= 20000) disabled | **none** |  |
| n11 | v2: division remainder discarded (rem = 0) | selftest (exit 6); run-time exit 6; run 101..3000 differs; wtest (exit 1, 223097 mismatches); 69 lost |  |

Not caught, with the reason: **m02** (low-side period test `>=`): output identical in every tested base; it is unsound
only when the period M equals E − 2 exactly, which no tested base meets; the proof (REVIEW §1 (6)) covers the frozen
code. **n01, n04, n10** remove a check (zero remainder, carry out, the L ≤ 20,000 cross-check) from correct code, so by
construction nothing changes; that the checks work is shown by n03 (a lost borrow) being stopped by the zero-remainder
check itself ("SELFCHECK word division remainder", exit 6) and by n02, n05, n06, n08, n09, n11 being stopped by the
cross-check. **Now caught that v1's selftest missed:** m03, m04, m15, m16, m18 (selftest part 2 or the cross-check);
n07 (verdict ignoring the length condition) is caught only by selftest's base 10 (a base-10 word with distinct digits
but the wrong total length then gets different verdicts from the two checks: exit 6). In production (L > 20,000) the cross-check is off:
there, mutants of the word check are caught by `selftest`, which every job runs first.


## Cost (version 2)

The words no longer matter: a word costs ≈ 0.2 s (M4) to ≈ 0.7 s (eventeo) at the top of the range, and the first run
had 7,522 words in all. The bases that carry words are bases with long ends, and those cost more for the sieve (second
high pass, exact ends up to ≈ L): at the 320 word-bearing bases on eventeo, k = 1.60·10⁻⁶ s per unit b at b ≡ 0
(192 of them; against ≈ 7.4·10⁻⁷ for an ordinary base of that class) and 4.6·10⁻⁷ at b ≡ 2, 3, 4 (the length rule
removes their pairs); the slowest base took 27.6 s on eventeo. Such bases are a few per cent of the range (the first
run had 432,019 pass-2 bases of 12,000,000, about a quarter at b ≡ 0): even if every one cost 2.2× an ordinary base,
the total grows by about 2%. **Estimate unchanged: ≈ 0.97 × the first run's planned 7,300 ≈ 7,000 cluster core-hours,
range 4,900–9,400** (the planned range ×0.965, plus 2%); the calibration job measures it.

# (history) c12x version 1: frozen source for review and packaging (2026-12-20)

**Version 1 source, now `c12x_v1.c`, sha256 `38a0c722b50be04e3f87db568172d69d202f816e7eed898be45a3d1f3a4d1d1f`.**
Previous version kept unchanged as `c12x_v0.c`, sha256 `d24cba345e8de5f30adca6c42a5e9850501a256a22e9611b78a95956af1d123b`
(the program measured in `DESIGN.md`).

Work 15:49–17:00 UTC (times from `date -u`). The M4 (`~/claude/c12-run2/`, `nice -n 19`) and eventeo
(`~/research/c12x/`, `nice -n 15`). Logs of this round are in `v1/` unless named otherwise.

## Build

    cc  -O2 -Wall -Wextra -o c12x c12x.c     # Apple clang 17.0.0, arm64 (the M4): no warnings
    gcc -O2 -Wall -Wextra -o c12x c12x.c     # gcc 14.2.0, x86-64 (eventeo, Debian): no warnings

libc only; needs `__int128` (gcc, clang). Not yet built with the cluster's gcc (8 or 11) or in Rocky Linux 8: the
packager's job.

## Use

    c12x run LO HI      production: every base LO..HI inclusive, 101 <= LO <= HI <= 16000000, else exit 2
    c12x selftest       19 reference bases, one line each, then "selftest 19 bases: PASSED" (exit 0) or FAILED (exit 1)

`run` writes, per base, the J lines (c with J ≥ h, J capped at L − 1), the A lines (a with exact P_a listed), the W
lines (words through the digit sum, `not` or `NICE`), and an S line with counts and an FNV-1a checksum `chk` (no CPU
time, so the output is byte-identical across machines); then `DONE LO HI`. Bases with b mod 5 = 1 produce **no line
at all** (no nice number exists there, Proposition V; the merge must enumerate only b mod 5 ≠ 1). Exit codes: 0 all
passed; 2 range refused, or an exact expansion found no repeat within its pigeonhole cap (impossible); 3 a closed-form
digit or an inverse disagreed with its definitional check; 4 write error on stdout; 5 allocation failure. A non-zero
exit means the block's output must be discarded.

## Reference checksums (`selftest`)

The expected `chk` of each base is the `chk` field that **v0** wrote in `c12x_v0 fast b b` (cut 1/16, comparison
mode — the same computation as v1's `run`), built with Apple clang on the M4, 2026-12-20 15:50 UTC (`v1/ref_v0_S.txt`,
`ref_v0_S.log`). The `chk` hashes the J/A/W lines and a summary line, not the CPU time, so v0 `fast` and v1 `run`
must agree.

| b | why | chk |
|---|---|---|
| 102, 104, 105, 110 | small; b mod 5 = 2, 4, 0, 0; many words (105: 591 through the digit sum) | b64e5c75fcb4709a, 0c4007e1bb0cd4d0, 9c69db9e14ab994e, 248fe4b912700e98 |
| 2,000, 4,000 | b ≡ 0 mod 5 | 5b4f9c2b9b155b3c, 574e9f90927a27e6 |
| 100,665, 101,625, 104,265 | the three bases near 10⁵ with a word through the digit sum | a6c33dc1daca5b35, 6dcaa8cad8672ea3, 45ef3659471aade7 |
| 1,000,109 | 4P, four end-passing pairs in the first run | a7ac3220ccf21087 |
| 1,000,125 | b ≡ 0 mod 5 with long ends | a762e93949295771 |
| 1,048,577; 2,359,297; 4,782,970; 9,437,185; 14,348,908 | power rows 2²⁰ + 1, 9·2¹⁸ + 1, 3¹⁴ + 1, 9·2²⁰ + 1, 3¹⁵ + 1 | 6b3ae4e5dd3f4ebb, e502cdc757858049, 3e7bbb5a868114f3, 7bccc41c9d71a4c8, 06b558f77d34a8a7 |
| 14,821,685 | 4P, b ≡ 0 mod 5, one end-passing pair, 447,115 surviving triples | cb208a1dcce40307 |
| 15,947,938 | 9P, one end-passing pair | 78796fdcd6759625 |
| 15,999,999 | near the top of the range | 941fd63fef13e8df |

`selftest` takes 25 s on the M4 and about 90 s on eventeo (one thread).

## Changes from v0 (`diff c12x_v0.c c12x.c`: 130 lines)

Untouched: the whole c12_128 part (`lowK`, `highP`, `mul`, `exact`, `digsum_ok`, `search_base`, `verify_base`, …)
and, in the sieve, `egcd_inv`, `divm_`, `sq_thr`, `ap_hit`, `cub_digit`, `cub_next`, `subm`, `qdiv`, `low_sieve`,
`high_pass`, `low_pass`, `stest`.

| where | change | reason |
|---|---|---|
| file header | describes v1, the modes, exit codes, build line | documentation |
| `CHKSTEP` (macro) → `g_chkstep` (variable) | the high-side self-check runs on every digit with a % g_chkstep = 0; `run` and `selftest` set 1 (every digit), `fast` keeps v0's 16 (env `C12X_CHKSTEP` overrides it, for timing) | brief: check every digit in production |
| `high_sieve` | the test `a % CHKSTEP` reads `a % g_chkstep`, and its comment | same |
| `egcd_table` | `exit(5)` if an allocation fails | non-zero exit on any failure |
| `zthr` | the three empty-body `for` loops are written with the `;` on its own line | `-Wall` warning only; no change in logic |
| `fast_base` | new parameters `prod` (1: S line without the CPU field) and `fo` (output stream); returns the checksum; `exit(5)` on a failed allocation; `qsort` skipped on an empty list | the `run` and `selftest` modes; gcc's UBSan reported `qsort(NULL, 0, …)` (nonnull argument) at bases where no a is listed — harmless, but undefined by the letter |
| new: `REF[]`, `out_ok`, modes `run`, `selftest` in `main` | as described above; `run` checks the range strictly (`strtol`, whole argument), `fflush` + `ferror` at the end (exit 4) | brief |
| `main`, mode `fast` | reads `C12X_CHKSTEP`, passes `prod = 0`, `stdout` | timing of the self-check |

## Validation of v1 (all on the frozen source unless said)

| test | machine | result |
|---|---|---|
| `-O2 -Wall -Wextra` build | M4 clang 17 arm64; eventeo gcc 14 x86-64 | clean on both |
| `selftest` | both | 19 of 19, PASSED, exit 0 (`v1/selftest_m4.log`, `v1/selftest_eventeo.log`) |
| `run b b` at the 9 test bases of DESIGN.md | both | exit 0; output **byte-identical between the two machines** at all 9 (sha256 in `v1/xcheck_m4.log`, `v1/xcheck_eventeo.log`) and identical to v0's `fast` output with the CPU field and DONE line removed (9 of 9, before the qsort guard; that guard changes no output, the hashes are the same before and after) |
| range refusal | M4 | `run 100 200` and `run 101 16000001`: exit 2; `run 101 106`: bases 102–105, b = 101 and 106 silent |
| UBSan (`clang -O1 -g -fsanitize=undefined -fno-sanitize-recover=all`) | M4 | `run 101 3000` (2,320 bases, 61,333 lines, byte-identical to the plain build), `stest 101 3000 1 10` (3,593,680 digits, 0 errors), `run` at 1,000,109, 1,000,125, 2,359,297 (chk as reference), `selftest` PASSED: **no report** (`v1/san_ubsan.log`) |
| ASan + UBSan (`gcc -O1 -g -fsanitize=address,undefined -fno-sanitize-recover=all`) | eventeo | first run (v1 before the qsort guard): UBSan stopped `run` at 1,000,109 and 2,359,297 with "null pointer passed as argument 1, which is declared to never be null" at the `qsort` line (`v1/san_asan_ubsan_first.log`). After the guard, the same list: **no report**, outputs as above (identical sha256 of `run 101 3000` across plain, UBSan and ASan builds: 4fb0a817…246dc6), `selftest` PASSED (`v1/san_asan_ubsan.log`) |
| `stest` on 1,000 consecutive bases | M4 | 100,000–100,999 at m/10: 800 bases, 80,398,200 digits, **0 false discards**, 0 self-check failures (`v1/stest_wide_blk.log`) |
| `stest` at 9,437,185 (b ≡ 0 mod 5), all digits | M4 (v0 build, run left in DESIGN.md) | finished: 9,437,183 digits, **0 false discards**; low side kept 3 (1 true long end), high side kept 4 (1 true) (`stest_big_A.log`) |
| `stest` at four bases near 1.6·10⁷, all digits | M4 (v1 before the qsort guard, which `stest` does not use) | 15,820,444 (an end-passing pair in the first run, m/10), 15,999,993 (m/16), 15,999,997 (m/10): **0 false discards**, 0 self-check failures; low side kept 6 (2 true), 5 (0 true), 3 (0 true), high side 0 (`v1/stest_wide_p2.log`, `v1/stest_wide_p3.log`). **15,999,995 (b ≡ 0 mod 5) still running at hand-back** (M4 PID 34182, parent 34168; output appended to `~/claude/c12-run2/stest_wide_p1.log`; expected near 18:00 UTC by the 9,437,185 run's rate) |
| `run` against `c12_128 search` (no sieve), every base 100,000–101,999 | M4 | 1,600 bases with a length class: per-base surviving triples, words through the digit sum and nice **identical**; 2 words (100,665 and 101,625), not nice; survivors at 10 bases; nice = 0 (`v1/words_2k.log`) |

**Why the first sanitizer attempt (DESIGN.md) did not finish.** It was never computing: Apple clang 17's AddressSanitizer
runtime deadlocks during process start-up on this macOS (27.2). A `sample` of the stuck process shows it inside
`__asan::InitializeShadowMemory` → `MemoryMappingLayout::Next` → `get_dyld_hdr` → `dyld_shared_cache_iterate_text_swift`
→ `_Block_copy` → `malloc`, which ASan itself intercepts before it is initialised: a self-deadlock, before `main`. A
second attempt this round hung the same way (killed by PID, 33850/33861/33863). What I changed: UBSan alone on the M4
(works), and ASan + UBSan with gcc on eventeo (x86-64 Linux) instead of clang on the M4. The brief asked for clang on
the M4; that combination cannot run here.

## Cost on x86 and the self-check (eventeo, one thread, `v1/timing_x86.log`, `python3 -I analyse_x86.py v1/timing_x86.log` → `v1/timing_x86_analysis.txt`)

Same 48 random bases as DESIGN.md §3 plus the 9 test bases; per base, interleaved: `bridge run` (unmodified,
gcc -O2), `c12x run` (v1, every-digit high check), `c12x fast` with `C12X_CHKSTEP=16` (v0's sampling).

| class | bases | bridge k (s per unit b) | run / bridge | fast16 / bridge | run / fast16 |
|---|---|---|---|---|---|
| b ≡ 0 mod 5 | 17 | 4.58·10⁻⁷ | 1.62 | 1.28 | 1.27 |
| b ≡ 4 | 10 | 5.14·10⁻⁷ | 0.74 | 0.74 | 1.01 |
| b ≡ 3 | 11 | 4.65·10⁻⁷ | 0.77 | 0.77 | 1.00 |
| b ≡ 2 | 10 | 4.59·10⁻⁷ | 0.76 | 0.76 | 1.00 |
| **stratified** | 48 | | **0.965** | 0.881 | 1.096 |

- **The x86 ratio is worse than the M4's** (0.68 there): on x86 c12x's high side, which runs over every digit only when
  b ≡ 0 mod 5, costs 1.28× the bridge even with v0's sampled check. The 128-bit arithmetic of the per-digit checks
  and of the cube recurrences is relatively dearer on this x86 core than on the M4.
- **The high-side check on every digit adds 27% at b ≡ 0 mod 5 and nothing elsewhere: +9.6% of the total.**
- **Revised estimate: 0.965 × the first run's planned 7,300 = about 7,000 cluster core-hours (4,900–9,200 over the
  planned range 5,100–9,500).** Still under the 10,000 aim and well under the 25,000 ceiling. The cluster's cores (EPYC)
  are neither eventeo's FX-6300 nor the M4; the calibration job will give the real figure. The bridge itself needs
  ≈ 13,400 eventeo core-hours for the range (k = 4.74·10⁻⁷).

## Left for the next agents

- Independent review of the sieve section (DESIGN.md §4 step 1) and of the 2026-12-15 discard rules.
- The package (block rule, worker scripts, calibration, merge with its own base enumeration), its test in Rocky
  Linux 8 with Python 3.6, and a build with the cluster's gcc; the comparison script against the first run.
- If the cost matters: the self-check could be made cheaper (it is the 128-bit long division in `high_sieve`), but
  that is a logic change and was not made.
