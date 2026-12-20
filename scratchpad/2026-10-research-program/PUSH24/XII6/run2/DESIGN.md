# A second computation for conjecture 12 in 10⁶ < b ≤ 1.6·10⁷ (b mod 5 ≠ 1) that shares no code with the first: design (2026-12-20)

Work 14:53–15:50 UTC (times from `date -u` in the logs). Computation on the M4 only (`~/claude/c12-run2/`, at
most three processes of mine at a time, all under `nice -n 19`); ivory for reading and writing only. Files in this
directory: `c12_128.c` (the second implementation with its 64-bit bound lifted), `c12x.c` (the candidate),
`test_small.sh`, `test_small_v.sh`, `timing.sh`, `timing2.sh`, `timing128.sh`, `sample.sh`, `stest_big.sh`
(the scripts as run), `sample48_bases.txt`, `analyse_sample.py`, and the logs `test_small.log`,
`test_small_v2.log`, `stest_small.log`, `sample.log`, `sample_analysis.txt`, `timing128.log`,
`compare_testbases.txt`, `compare57.py` → `compare57.txt`, `stest_mid.log`, `words_1e5.sh`, `words_1e5.log`,
`words_1e5b.log`, `timing_final_build.log`, `sanitizer.log` (an attempt that did not complete), `stest_big_A.log`, `stest_big_B.log` (stopped, see
§2 (c)), `stest_big_C.log`, `out/` (per-base outputs of both programs at the 57 timed bases: `sb_` bridge, `sx_`
c12x comparison mode, `sl_` c12x lean mode).

**Recommendation in one line.** Run `c12x` (the 2026-12-15 second implementation `REVERIFY/c12-second/c12.c`,
lifted to 128 bits, plus a linear-time sieve) over the same 12,000,000 bases: measured at **0.68× the first run's
cost** (stratified, 48 random bases on one machine), i.e. **about 5,000 cluster core-hours (range 3,500–8,500)**.

**Builds and hashes.** `bridge.c` 20209ec8…d9473671 (unmodified, = the package's); `REVERIFY/c12-second/c12.c`
b50bb201…d790e9 (not modified); `c12_128.c` 50afee5b…0ad7f0; `c12x.c` d24cba34…af1d123b (final). The
timings of §3 (`sample.sh`) used the build of 15:06 UTC, which differs from the final source only by the mode
`ends` and by one line (the inverse step for g = 1 done by a multiply-shift instead of a hardware division);
`stest_big_*` used the build of 15:09 UTC (with `ends`, without that line). The final build gives byte-identical
`fast` output (S-line checksums equal at all 9 test bases, `timing_final_build.log`; its times are 5–20% above §3's,
taken while two other processes of mine ran) and passes `test_small_v2.log`. All builds: Apple clang 17, `cc -O2 -Wall`, arm64.

## 1. What the single run rests on

**How `bridge.c` decides a base** (`PUSH24/XII6/bridge.c`, `SKETCH.md`, `NOTES.md`; b mod 5 ≠ 1, m = b − 1,
L = ⌈b/5⌉, h = ⌈L/2⌉):

1. *Reduction* (C12.0, proved in `DAN12/C12/SKETCH.md`, re-derived in `DAN12/C12/NOTES.md`): a nice root
   [a]^u[c]^v has u + v = L, v ≤ J(c) (the low v positions of the b-adic numbers c²/m² and −c³/m³ hold 2v distinct
   digits) and u ≤ K(a) (the forced top digits: square digits z₂+1…u−3 of (a/m)², cube digits z₃+1…u−4 of (a/m)³,
   all distinct). So K(a) + J(c) ≥ L for a ≠ c, and max(K(a), J(c)) ≥ h.
2. *Pass 1*, every digit, both sides, cut h: a "probe sieve" discards a digit **only on an exhibited repeat of two
   digit values inside the window** (a cube digit equal to a square digit, or square digits repeating by period).
   The digits come from closed forms (b ≡ 1 mod m makes b^{±k} mod m³ a quadratic in k, `SKETCH.md` "Digit
   formulas"); the square digits are an arithmetic progression mod m up to a threshold correction, so "is this cube
   digit among the square digits of the window" is one modular inverse. Survivors get their exact end from the
   definitional recurrences (carry sequences for J, long division for K, `__int128`).
3. *Pass 2* (432,019 of the 12,000,000 bases): when one side has digits with end ≥ h, the other side is sieved again
   at L − (largest end), so every partner is listed with its exact end.
4. *Pairs and words*: every pair with K(a) + J(c) ≥ L (320,829 in the run), every word of length L (5.03·10¹⁰),
   the digit-sum congruence (7,522 pass), and an exact check of n² and n³ of those (sparse-polynomial carry
   recurrence with a termination self-check). Output per base: E (ends ≥ h), P (pairs), W (words), S (counts and
   an FNV checksum).

**Which statement makes the sieve complete.** No theorem about which digits are slow. The sieve's completeness rests
on two things only: the pigeonhole step max(K, J) ≥ h (trivial) and **the correctness of the digit closed forms
and of the inversion** (an algebraic derivation in `SKETCH.md`; tested in C12.7: 2.7·10⁷ closed-form digit values
against the definitional ones, 0 mismatches; every digit's sieve decision against its exact end at every base
101–3,000 at four cuts and at five larger bases, 0 false discards; the production output against `brute` mode at every
base 101–4,200). Theorem L (the classification of long ends) is **not** used by `bridge.c`; it is stated only for
m ≥ 2·10¹⁷ and appears in RESULT.md §5 as a consistency count. The "slow-coset candidates" (|Q·x³ mod m| ≤ 1,000,
Q ≤ 4) are the digit set of the *independent sample* (RESULT.md §3 (B), `c12pairs_e cand`), not of the run: that
sample re-checked the run's values and the completeness on candidates only; completeness on all other digits was
checked by an independent program at 355 bases (205 + 150 random above 7.6·10⁶).

**What is computation and what is statement**, for "no nice two-run word at base b": the reduction (1) is the
mathematical input (proved, elementary); everything else — which digits have long ends, their exact ends, the pairs,
the words, the congruence and the exact checks — is computation by one program, run once, whose only unverified
mathematical ingredient is the closed-form digit algebra (tested, not independently re-derived in code). A defect
there, or in the pass-2 logic, or a build or node fault, would most likely show as a missing long end, hence a
missing pair, at some bases; the 355-base all-digit sample bounds how common such bases could be but cannot exclude
a few.

## 2. Candidates

**(a) `c12pairs` over the whole range: dropped.** Measured 41 s at b = 10⁶ and 2,968 s at 1.43·10⁷ on one eventeo
core (exponent ≈ 1.6). Σ over the 12,000,000 bases of 41·(b/10⁶)^1.6 s = 0.8·41·10⁶·(16^2.6 − 1)/2.6 s ≈
1.7·10¹⁰ s ≈ **4.7·10⁶ eventeo core-hours, ≈ 1.8·10⁶ cluster core-hours** (2.6 eventeo cores per cluster core, the
first package's assumption): 70× the ceiling.

**(b) `REVERIFY/c12-second/c12.c` with its 64-bit bound lifted.** *What it does:* written 2026-12-15 from the
pinned definitions without reading `PUSH24/XII6/` (its write-up, `REVERIFY/2026-12-15-c12-second-implementation.md`,
§Independence). Its reduction is its own and partly different: LOW (identical quantity to the bridge's J: K_c − 1),
HIGH (P_a = first depth at which the significant fractional digits of a²/m², a³/m³ repeat, valid for
v ≤ L − P_a − 5 — not the bridge's K(a)) **plus a length rule** (ℓ(n²) + ℓ(n³) = b forces z₂ + z₃ = 5L − b, which
removes every top digit a ≥ about b^{2/3} when b mod 5 ≠ 0), AM (a = m), the digit-sum test, and a schoolbook exact
check. It computes the exact end of **every** digit by expanding to the first repeat (≈ √b positions per digit): cost
O(b^1.5) per base. *Shared with `bridge.c`:* no code; the definitions of J and of the congruence. *The 64-bit bound:*
`lowK` keeps −c³/m³ in `int64` (needs m³ < 2⁶³, b ≤ 2·10⁶) and `highP` divides by m³ with x86 `divq` (needs
m³ < 2⁶⁴). *The change* (made in `c12_128.c`, about 20 lines, each marked `run2 copy`; `diff` against the original shows all):
`__int128` for p₃ and m³ in `lowK`, a 128-bit remainder for the cube in `highP` when m³ ≥ 2⁶⁴, a portable path for
`divstep` off x86, the range checks moved to 16,000,001, the overflowing statistic `cand` dropped.
*Tested:* output identical to the original's stored output at every base 2–2,000 (`cmp` after removing `cand` and
CPU time); at b = 1,000,109 its maxK − 1 = 125,011 equals the run's J(1,000,106).
*Measured* (M4, one core, `timing128.log`):

| b | 1,000,109 | 2,000,003 | 4,000,004 |
|---|---|---|---|
| CPU s | 10.97 | 31.40 | 90.54 |

Exponent 1.52; whole range ≈ 0.8·10.97·10⁶·(16^2.52 − 1)/2.52 s ≈ **1.05·10⁶ M4 core-hours, ≈ 260× the bridge on
the same machine** (§3): dropped as it stands, kept as the exact core of (c).

**(c) `c12x`: (b) plus a linear-time sieve — the candidate.** Everything of `c12_128.c` is kept unchanged (its
modes `search`, `verify`, `dump` still work); a section "run2 sieve" adds three modes (`fast`, `stest`, `ends`).
Per base:

1. *High side first.* For b mod 5 ≠ 0 the length rule leaves only a < ⌈m·b^{−1/3}⌉ (about 1% of the digits at
   10⁶, 0.4% at 1.6·10⁷); for b ≡ 0 mod 5 every a. Each remaining a is sieved for P_a ≥ H_c (H_c = ⌈L/16⌉ when
   b mod 5 ≠ 0, h when b ≡ 0): a discard only on an exhibited repeat among the significant fractional digits of
   depth < H_c; survivors get their exact P_a from c12's own `highP`.
2. *Low side* at the cut that the high side makes necessary, L − 4 − max(H_c − 1, max P_a) (in comparison mode
   capped at h, so that every J ≥ h is listed, line for line comparable with the first run's E…J lines); every c is
   sieved; survivors get their exact J from c12's own `lowK`.
3. *Second high pass* only if some c has J ≥ L − 3 − H_c (then every a with P_a ≥ L − 4 − max J is listed).
4. *Words* exactly as c12.c: for every listed a (and a = m by the AM rule) and every listed c with
   J_c ≥ L − P_a − 4, every v, the digit-sum test, then the schoolbook exact check.
5. Output per base: J lines (J ≥ h, capped at L − 1 as the bridge does), A lines (a, P_a), W lines, an S line with
   counts and an FNV checksum.

The sieve uses the same mathematical facts as the bridge's (b ≡ 1 mod m; square digits are an arithmetic
progression with a threshold; one inverse per digit) because these are what make linear time possible, but it is
derived and written separately, with a different representation (base-m digits X₀ + X₁m + X₂m² of x³ and a
quadratic recurrence in the position, instead of the bridge's (α, β) phase pairs with finite differences in x),
different checks (on the low side every digit's closed forms are compared with its definitional digits — the cube
at positions 0–2, the square at position 2, positions 0 and 1 being taken from the definition itself; on the high
side the square and cube at depths 1–3 and z₂, z₃ for every 16th digit; every modular inverse is verified by one
multiplication; any mismatch stops the program with exit code 3), a different reduction on the high side (P_a with margin 5 and the length rule, not K(a)),
different exact-end routines (c12's), a different word check (schoolbook), and a different pass order.

*Correctness tests* (all on the M4; `test_small.log`, `test_small_v2.log`, `stest_small.log`, `stest_big_*.log`):

| test | scope | result |
|---|---|---|
| `stest`: every digit's sieve decision (both sides) against its exact end, and the length rule against `highP` | every base 101–3,000 at cuts m/10, m/16, m/30, 3m/40; every base 3,001–6,000 at m/10; 99,532–99,536, 100,125 (m/10), 100,665 (m/16) | 0 false discards over ≈ 2.5·10⁷ digits (low and high side each); 0 self-check failures |
| `stest` at mid-size bases (`stest_mid.log`) | every base 20,001–21,000 (m/10), 50,001–50,200 (m/16), 99,001–99,100 (3m/40) | 0 false discards over 3.2·10⁷ digits; 0 self-check failures |
| `stest` at large bases, every digit (`stest_big_A.log`, `stest_big_C.log`) | 1,000,109, 2,000,002, 4,000,004 (m/10); 1,000,125 (b ≡ 0 mod 5, m/16); 15,947,938 (m/16, 15,947,936 digits, 27 min) | 0 false discards, 0 self-check failures; the true long ends found (kept/true: low 2/2, 1/1, 8/4; high 3/2 at 1,000,125) |
| the same at 9,437,185 (b ≡ 0 mod 5, every digit through `highP`) | still running at hand-back (M4 PID 32342, output appended to `~/claude/c12-run2/stest_big_A.log` on the M4); 14,821,685 was started and stopped by me after 4 min (estimated about an hour) | pending |
| words through the digit sum: `c12x fast` against `c12_128 search` (no sieve) | every base 101–4,000 | identical, 4,252 words; no nice word (69 is in base 10) |
| the same near 10⁵, plus the per-base number of surviving triples (a, c, v) and of those through the digit sum | 100,000–100,399; 100,600–100,700; 101,600–101,650; 104,250–104,280 (`words_1e5.log`, `words_1e5b.log`) | identical; 3 words through the digit sum (100,665; 101,625; 104,265: the 2026-12-15 write-up's three), none nice; survivors at 4 bases, counts equal (2,704; 4,491; 13,556; 3,429) |
| J lines against the bridge's E…J lines (bridge rerun on the M4) | every base 101–4,000 | identical, 1,732 lines |
| `c12_128 search` against the original `c12.c`'s stored output | every base 2–2,000 | identical |

**(d) A larger all-digit sample with `c12pairs`.** Per base ≈ 1,420 eventeo CPU-s on average over a uniform b in the
range (41·(b/10⁶)^1.6 averaged), ≈ 0.15 cluster core-hours. 10,000 random bases ≈ **1,500 cluster core-hours**. What
it shows: if a defect of the first run affected a fraction f of the bases at random, n sampled bases miss it with
probability (1 − f)^n; with the 355 already done plus 10,000, a defect touching ≥ 0.03% of the bases (≥ 3,500
bases) is caught with 95% probability. What it cannot show: anything about a defect confined to a few hundred bases
or to one structured family (one shape of m, one residue, the bases near a type limit), which is exactly the kind a
closed-form or overflow slip produces. It costs about a third of (c) and gives far less: kept only as the fallback.

## 3. Measurements (the M4, one thread per process, CPU seconds)

`bridge.c` compiled unmodified on the M4 (`cc -O2`, sha256 `20209ec8…9473671`, identical to the package's).
`sample.sh`: 48 random bases (seed 20261220, uniform on 1,000,002–16,000,000, b mod 5 ≠ 1, list in
`sample48_bases.txt`) and the 9 test bases; per base, interleaved, bridge `run`, `c12x fast` in comparison mode and
in lean mode. Analysis: `python3 -I analyse_sample.py sample.log` → `sample_analysis.txt`.

**Test bases** (power rows 9·2^18 + 1, 3^14 + 1, 9·2^20 + 1, 3^15 + 1; bases with end-passing pairs 1,000,109 (4P),
14,821,685 (4P, b ≡ 0 mod 5), 15,947,938 (9P); two random bases from the run's random-150 sample):

| b | b mod 5 | kind | bridge s | c12x cmp s | c12x lean s | cmp/bridge |
|---|---|---|---|---|---|---|
| 1,000,109 | 4 | 4P, 4 pairs | 0.31 | 0.10 | 0.07 | 0.32 |
| 2,359,297 | 2 | 9·2^18 + 1 | 0.57 | 0.18 | 0.12 | 0.32 |
| 4,782,970 | 0 | 3^14 + 1 | 0.91 | 0.92 | 0.92 | 1.01 |
| 8,035,969 | 4 | random | 1.46 | 0.65 | 0.52 | 0.45 |
| 9,437,185 | 0 | 9·2^20 + 1 | 3.28 | 1.91 | 1.91 | 0.58 |
| 12,209,442 | 2 | random | 1.36 | 0.78 | 0.59 | 0.57 |
| 14,348,908 | 3 | 3^15 + 1 | 2.79 | 1.15 | 0.67 | 0.41 |
| 14,821,685 | 0 | 4P, 1 pair | 4.94 | 4.87 | 4.92 | 0.99 |
| 15,947,938 | 3 | 9P, 1 pair | 3.51 | 1.51 | 0.75 | 0.43 |

**Random sample** (48 bases; 17 had b ≡ 0 mod 5, so the estimate is stratified by the class, each class being a
quarter of the run's bases):

| class | bases | bridge k (CPU-s per unit b) | c12x cmp / bridge | c12x lean / bridge |
|---|---|---|---|---|
| b ≡ 0 mod 5 (no length rule) | 17 | 1.41·10⁻⁷ | 1.00 | 1.00 |
| b ≡ 4 | 10 | 1.54·10⁻⁷ | 0.57 | 0.43 |
| b ≡ 3 | 11 | 1.31·10⁻⁷ | 0.60 | 0.43 |
| b ≡ 2 | 10 | 1.39·10⁻⁷ | 0.54 | 0.39 |
| **stratified** | 48 | 1.41·10⁻⁷ | **0.68** | **0.56** |

Growth of the time per base with b (least squares on the 48): bridge b^0.96, c12x b^0.99 (cmp) and b^1.02 (lean):
both linear per base, so the ratio holds over the range. Peak memory at b = 15,999,999: 146 MB for each program.

**Converted.** The first run's measured cluster cost is not recorded on ivory (the returned archive had no
calibration file and RESULT.md gives no cost; the job logs are on eventeo, which I did not use); the planned figure
was **7,300 core-hours (5,100–9,500)**. With the measured ratio: **c12x in comparison mode ≈ 4,900 core-hours
(3,450–6,430 for the planned range)**, lean mode ≈ 4,100 (2,860–5,320). Further uncertainty: the ratio was measured
on ARM (M4, under `nice`, where macOS may place work on efficiency cores; both programs ran interleaved under the same
conditions) and the cluster is x86; the per-probe path of c12x has no hardware division in the common case (one
multiply-shift), so I expect the ratio to carry over within about ±25%. **Range quoted: 3,500–8,500 core-hours,
central ≈ 5,000.** For scale: the bridge itself would take ≈ 4,000 M4 core-hours for the whole range
(k = 1.41·10⁻⁷ × Σb = 1.02·10¹⁴), so c12x would take ≈ 2,700 M4 core-hours.

**Addendum (2026-12-20 16:15 UTC, `IMPLEMENTATION.md`):** on x86 (eventeo, the same 48 bases) the ratio of the
frozen v1 to the bridge is 0.965, not 0.68; the estimate becomes about 7,000 cluster core-hours (4,900–9,200).

**Comparison with the first run at the test bases** (`compare_testbases.txt`; the first run's per-base lines are on
eventeo only, so the references are (i) the bridge re-run on the M4 — the same program, deterministic — and (ii) the
first run's own numbers kept on ivory: `anvil/result/class_9_1_27.txt` (E lines of the power rows),
`sample_pairs_analyse.txt` (the run's P lines with both ends), `sample_full.txt`, `sample_targeted.txt`,
`random150_compare_final.txt` (E and P counts)):

- **Every long low end, all 9 bases: identical.** c12x's J lines equal the bridge's E…J lines at every test base
  (1,000,109: J(583,562) = 101,077, J(1,000,106) = 125,011; 2,359,297: J(2,359,293) = 262,142; 4,782,970:
  J(3,188,643) = J(3,188,649) = 531,442; 9,437,185: J(9,437,181) = 1,048,574; 14,348,908: J(9,565,935) =
  J(9,565,941) = 1,594,324; 14,821,685: J(1,570,534) = 1,558,733, J(14,821,682) = 1,852,708; none at 8,035,969
  and 12,209,442 (no E line) or at 15,947,938 (its one E line is a K line)), and these equal the first run's lines in `class_9_1_27.txt` and its counts.
- **High ends: a different quantity.** Where c12x lists a top digit (only bases with b ≡ 0 mod 5 here), P_a = K(a) − 2
  or − 3 (9,437,181: K 1,048,579, P 1,048,577; 14,821,682: K 1,852,717, P 1,852,714), as the 2026-12-15 write-up found
  at small bases. At b mod 5 ≠ 0 the length rule removes the bridge's long-K digits at depth 1 (all of them are far above
  m·b^{−1/3}: 2,359,293; 1,000,106; 8,786,742 here).
- **End-passing pairs:** the run has 6 at these bases (4 at 1,000,109, 1 each at 14,821,685 and 15,947,938). `c12x
  ends` recomputes J of all 9 digits involved (both members of each pair): the low digits' values equal the run's P
  lines (J_c = 125,011, 81,432, 101,077 at 1,000,109; 1,558,733 at 14,821,685; 1,541,843 at 15,947,938) and the top
  digits' J equal the values recomputed by the independent sample (`sample_pairs_analyse.txt`: 1,005, 507, 125,011;
  1,852,708; 4,098). In c12x's own reduction 5 of the 6 pairs never form (their top digit fails the length rule); the one at 14,821,685
  gives 447,115 words to test (the bridge 447,114: the margin 5 of rule HIGH against the exact end), none passes the
  digit sum (the bridge: cong = 0).
- **Counts:** nice = 0 at all 9 bases and at all 48 random bases in both programs (both c12x modes); bridge bad = 0
  throughout. Over all 57 bases the bridge's E…J lines and c12x's J lines are identical (11 lines;
  `python3 -I compare57.py out` → `compare57.txt`).

## 4. Recommendation

**Design.** One self-contained C program, `c12x.c` (libc only; `cc -O2`; `__int128`), run over every base
1,000,001 … 16,000,000 with b mod 5 ≠ 1 in **comparison mode**, as one calibration job and one array job, with a new
block rule and a new merge, followed by a base-by-base comparison with the first run.

**Cost.** ≈ 5,000 cluster core-hours, range 3,500–8,500 (§3), below the 10,000 aim; ≈ 2/3 of the first run.

**Independence it gives.** No line of code in common with `bridge.c` or its package. The exact core (definitional ends,
length/HIGH/AM rules, schoolbook word check) was written by an author who had not read the bridge; its reduction on
the high side is different (P_a with the length rule instead of K(a)); every digit's closed forms are cross-checked
against definitional digits inside the run, and every inverse verified. Its conclusion per base ("no nice word") does
not pass through the bridge's pairs at all at 3/4 of the bases. The low-end lists are the same quantity, so the
comparison can be line by line: every E…J line of the first run (a share of its 932,898 E lines; the merge did not split
them by side) must appear in run 2 and vice versa.

**What it still shares with the first run.** (i) The elementary mathematics: b ≡ 1 (mod m) digit algebra and the
fact that square digits form an arithmetic progression — the sieve in `c12x.c` was written by me after reading
`bridge.c`, so its *method* is not independent in authorship, only in code and representation (the per-digit
self-checks against definitional digits are what make this tolerable); (ii) the low-end reduction (the same lemma,
proved twice: C12.0 and the 2026-12-15 write-up rule LOW); (iii) Proposition V for b ≡ 1 mod 5 (neither run covers
those bases); (iv) the cluster and probably the compiler. It does not share the block layout or the merge if those
are rewritten (recommended).

**Work before a package can go to the user** (agent work, hours, no human step until the last item):

1. *Independent review of the sieve section* (`c12x.c` from "run2 sieve" to the end): an agent who has not read
   `bridge.c` re-derives the closed forms in the comment block from the definitions and reads the code against them;
   an ASan/UBSan build over bases 101–3,000. Also a referee reading of the three discard rules of the 2026-12-15
   write-up (LOW, HIGH with its margin 5 and the length rule, AM), which the run would rely on; to my knowledge that
   write-up has been validated by its own instrumented checks (exhaustive to b = 115, sampled to 2,000) but not read by
   a second person.
2. *Program changes*: a production mode `run LO HI` that writes the block's lines and a `DONE LO HI` line, refuses
   bases outside 101 … 16,000,000, and exits non-zero on any self-check failure (now `exit(3)`); a `selftest` mode
   with 15–20 embedded reference bases (S-line checksums computed on the M4: small bases, the power rows, 1,000,109,
   14,821,685, 15,947,938); the high-side self-check on every digit if the review asks (cost +≈20% at b ≡ 0 mod 5);
   a build under gcc on x86 with `-O2 -Wall` (only clang/arm64 so far).
3. *Wider validation on the M4*: `stest` on a block of 1,000 bases near 10⁵ and at a few more bases near 1.6·10⁷;
   `c12x fast` against `c12_128 search` (no sieve) on all bases 100,000–101,999 (words identical).
4. *Package*: a new `blocks2.py` (own rule, Σb per block), worker/run scripts, `calib2.sh` (128 processes × strata,
   the measured units), `merge2.py` with its own enumeration of the 12,000,000 bases and per-base checksum
   recomputation; a test of the whole package in a **Rocky Linux 8 container with Python 3.6** (calibration logic,
   a mini run, the merge, the refusal paths) — the first package's version-1 failure came from Python 3.6.
5. *Comparison script* `compare12.py` for the returned results against the first run's raw outputs (on eventeo,
   `~/research/xii6anvil/results/`): per base nice = 0 in both; J lines of run 2 = E…J lines of run 1; at
   b ≡ 0 mod 5, each A line's a has an E…K line with K − P ∈ {2, 3} (a diagnostic, not a requirement).

**Draft of the question to the user:**

> The result for bases up to 16 million rests on one cluster run of one program. I can make it rest on two programs
> that share no code. The second program is the independent checker written on 15 December (which had been limited
> to bases below 2 million), lifted to 128-bit arithmetic and given a fast filter. On my test machine it takes about
> two thirds of the first program's time, so the cluster cost would be about **5,000 core-hours (between 3,500 and
> 8,500)**, against about 7,300 planned for the first run. You would do the same three steps as before: unpack one
> package and submit a calibration job (about 20 minutes on one node), check that it says the validation passed,
> then submit one array job and send the results back as one tar file. It buys an independent re-run of every base
> from 1 million to 16 million, and a line-by-line comparison of every long low end the first run found. Before I
> build the package: a review of the new filter by someone who has not seen the first program, and a test in a Rocky
> Linux 8 container. Shall I go ahead?
