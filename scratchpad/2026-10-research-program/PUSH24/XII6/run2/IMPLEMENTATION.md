# c12x version 1: frozen source for review and packaging (2026-12-20)

**Frozen source: `c12x.c`, sha256 `38a0c722b50be04e3f87db568172d69d202f816e7eed898be45a3d1f3a4d1d1f`.**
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
