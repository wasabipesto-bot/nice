# The cluster run to 16,000,000: merge, verification, independent sample, what follows (2026-12-16)

Work 12:28–14:58 UTC. All computation on eventeo (`~/research/xii6anvil/`, at most three processes at `nice -n 15`);
ivory only for reading, writing and the boundary arithmetic. Small files: `result/` (list at the end).

## 1. What was received

- One tar file, 256,419,840 bytes (sha256 `96a77593…72f5af5`). Listed before extraction: 21,448 entries, 21,431
  regular files and 17 directories; no link, no absolute path, no `..`, only plain names. Extracted into a new empty
  directory (268 MB). Nothing from it was executed.
- Contents: `run/blocks.txt`, `run/progress.txt`, 20,400 block outputs `run/done/blk_NNNNN.out.gz`, an empty
  `run/failed/`, seven job outputs and their worker logs. There is no calibration file in the archive.
- `run/progress.txt`: 20,400 of 20,400 blocks, 12,000,000 of 12,000,000 bases, 0 failed blocks, `all done`.

## 2. Merge and verification

`python3 -I merge.py RUNDIR T2` (our `merge.py`, sha256 `d818f7b1…ef4b8192`), output `result/MERGE-T2.txt`:

- **VERIFIED.** 20,400 of 20,400 blocks; every base 1,000,002 … 16,000,000 with b mod 5 ≠ 1 present exactly once and
  in order (12,000,000 bases); every block ends with its `DONE` line; every per-base checksum recomputes; error lines 0.
- Totals: pass-2 bases 432,019; E lines (a digit with an end ≥ h = ⌈L/2⌉) 932,898; end-passing pairs 320,829;
  words with u + v = L enumerated 50,266,556,499; words through the digit-sum congruence 7,522; bad = 0 everywhere.
- **NICE two-run words found: 0.**
- The seven jobs (one node each): every job output starts with `package version 2`, and each says
  `self-test passed: 15 reference bases byte-identical` (7 of 7; built with gcc 11.2). The job script checks
  `bridge.c` against `SHA256SUMS` (`20209ec8…9473671`) before building and stops on a mismatch; no job output says
  so and all seven went on to build and test, so the check passed in each. The logs do not print the hash itself.
- Worker logs: 896 workers (7 × 128); 20,400 "block done" entries, each block exactly once; 0 failures,
  0 interrupted blocks, 0 stale claims taken over. `run/failed/` is empty.
- One base has an E line but no second pass: b = 1,777,450 (J(1,352,571) = 177,745 = h exactly, found in pass 1
  because there C1 = h). This explains 432,020 bases with lines against 432,019 pass-2 bases. The value was
  recomputed independently (equal), and the base was run with all digits (section 3).

## 3. Independent sample

Program: `c12pairs.c` of `PUSH24/XII15/exp1/` (own digit streams by phases, validated there against big integers;
not `bridge.c`). Copy with three additions, `result/code/c12pairs_e.c`: in `brute` mode it also prints the E lines
exactly as the run does (every digit with J or K ≥ h); a mode `cand` (digits x with |Q·x³ mod m| ≤ 1,000, centred,
for some Q ≤ 4); a mode `endsl` (J and K of listed digits). The search code is unchanged. The second implementation
(`REVERIFY/c12-second/c12.c`) was not used: it refuses b > 2·10⁶ (64-bit bounds).

**Cost, measured first.** `c12pairs brute` takes 41 s at b = 1,000,002 and 367 s at b = 4,000,002 on eventeo (cost
about b^1.6; 2,968 s measured at 14,348,908). A full all-digit check of 300 random bases over the range would take
about 110 eventeo core-hours, so the sample has two levels.

**(A) All digits** (`brute`: J and K of every digit 1 … m, every E line and every end-passing pair; compared as sets
with the run's E and P lines for the base, and the run's S line must say nice = 0, bad = 0, pairs = #P):
205 bases (`result/full_shapes.txt`, `result/sample_full.txt`), 22,193 s of eventeo CPU:
- the 17 power-row bases in the run (b − 1 = 2^20 … 2^23, 3^13 … 3^15, 4·3^12, 4·3^13, 9·2^17 … 9·2^20,
  3·2^19 … 3·2^22; up to b = 14,348,908);
- per shape 3P, 4P, 8P, 9P the 20 smallest bases above 10⁶ with end-passing pairs and the 10 smallest without;
  the 30 smallest bases above 10⁶ with b − 1 = 7P and with b − 1 prime (1,000,004 … 1,244,914);
- 7 random bases of sample (B) spread to 7.6·10⁶ (1,305,549; 1,702,317; 2,225,399; 2,822,548; 3,401,023;
  5,514,970; 7,561,735) and the base 1,777,450 (section 2).

**205 of 205 identical**: the same E lines (217), the same end-passing pairs (102, with the same K(a), J(c)), and the
run's S line nice = 0, bad = 0 with its pair count; 111 of these bases have long ends, 80 have pairs. Bases above
7.6·10⁶ were checked with all digits only at the power rows (9,437,185; 12,582,913; 14,348,908); 300 random bases
with all digits were not affordable, so random coverage is in (B).

**(B) Targeted, 600 bases** (`result/tsample.txt`, `result/sample_targeted.txt`): 300 random bases over the whole
range (seed 20261216); the 20 largest bases (15,999,977 … 16,000,000); the first and last base of 42 blocks (the
first block, the last block, 40 random); per shape 3P, 4P, 8P, 9P: 20 random bases with pairs and 10 with long ends
but no pair, from anywhere in the range; 30 random bases each with b − 1 = 7P and b − 1 prime; the 17 power-row
bases. For each base: J and K of every digit named in the run's E and P lines and of every candidate digit above
(3,841,647 digits in all, 4,236–70,473 per base). Checked: every E value equal; every candidate with an end ≥ h is
listed; both ends of every P line equal and K + J ≥ L; every pair of evaluated digits with K + J ≥ L is listed;
the S line says nice = 0, bad = 0. **600 of 600 agree** (260 E lines and 106 P lines among them; 140 bases with
long ends, 85 with pairs). This checks the values of everything reported and completeness on the slow-coset
digits; completeness on all other digits only in (A).

**(C) Exclusion of the sampled pairs** (`c12pairs analyse`, which recomputes both ends and looks for a collision
between a forced high digit of a and a low digit of c inside each split, and checks uncovered splits with exact
digits): all 208 end-passing pairs at the 165 bases of (A) and (B) with pairs (b up to 15,947,938): both ends equal
the run's P line in 208 of 208; 12,606,272 splits, **every one covered by a cross-end collision**, 0 uncovered, no
nice word (`result/sample_pairs_analyse.txt`).

## 4. Statements that follow

Coverage used: C12.1 (every base ≤ 100,000; only 69 in base 10, which `conj12` allows), C12.9 (every base
100,001 … 1,000,000), this run (every base 1,000,001 … 16,000,000 with b mod 5 ≠ 1), and the fact that a base
b ≡ 1 (mod 5) has no nice number at all. Arithmetic: `result/code/thresholds.py` → `result/thresholds.txt`.

1. **Conjecture 12 is verified in every base b ≤ 16,000,000: closed** (by computation, with the caveats of
   section 6). The three ranges join without a gap (100,000 | 100,001; 1,000,000 | 1,000,001), and the run's base
   list is complete by the merge's own enumeration.
2. **b − 1 = P prime: closed for every prime.** The written Theorem P (C12.8, finite part extended in C12.11) covers
   every prime m ≥ 6,880,923 (Lean from b ≥ 2²⁴, C12.11). The largest prime below 6,880,923 is 6,880,891, base
   6,880,892 ≤ 16,000,000; every prime m ≤ 15,999,999 is inside the run, so the overlap is total. What rests on the
   written Theorem P alone (checked twice [corrected by the coordinator 2026-12-16: this file first said once; second check of 2026-12-15 in EXPERIMENTS.md C12.8], with its exact computation G2 and the extension of C12.11) is now only
   16,000,000 ≤ m ≤ 2²⁴ − 2 = 16,777,214; from b ≥ 2²⁴ it is Lean.
3. **b − 1 = 3P: closed for every prime** (C12.16 from P ≥ 3,700,000). Largest prime below: 3,699,961, base
   11,099,884 ≤ 16,000,000. The run reaches P ≤ 5,333,333; P ≤ 333,333 is in the verification to 10⁶.
4. **b − 1 = 4P: closed for every prime** (C12.32 from P ≥ 4,000,000). Largest prime below: 3,999,971, base
   15,999,885 ≤ 16,000,000. The run reaches exactly P ≤ 3,999,999 (4·3,999,999 + 1 = 15,999,997), and the
   theorem starts at 4,000,000 (first prime 4,000,037): no gap. P ≤ 249,999: verification to 10⁶.
5. **b − 1 = 7P: closed for every prime** (C12.33: every prime with 7P ≥ 16,000,000, i.e. P ≥ 2,285,715; the
   smallest such prime is 2,285,741). The run reaches exactly P ≤ 2,285,714 (7·2,285,714 + 1 = 15,999,999); the
   largest prime there is 2,285,711, base 15,999,978. No prime lies in 2,285,712 … 2,285,740, so there is no prime
   with the base above 16,000,000 and below the theorem. P ≤ 142,857: verification to 10⁶.
6. **b − 1 = 8P: closed for every prime** (C12.34 from P ≥ 2,000,000). Largest prime below: 1,999,993, base
   15,999,945 ≤ 16,000,000. The run reaches exactly P ≤ 1,999,999. (Pairs-only form of the theorem is enough for
   conjecture 12.) P ≤ 124,999: verification to 10⁶. So the open range 125,000 ≤ P < 2,000,000 of OPEN 2(a)/2(m)
   is closed; (O8) itself is not needed any more for conjecture 12.
7. **b − 1 = 9P: closed for every prime** (C12.13 from P ≥ 10⁶). Largest prime below: 999,983, base 8,999,848. The
   67,954 bases 111,119 ≤ P ≤ 999,983 (prime count recomputed: 67,954) are inside the run; P ≤ 111,111 is in the verification to 10⁶.
8. **The power rows: closed for every exponent.** No member in the run's range has b ≡ 1 (mod 5), so all were
   computed (`result/power_members.txt`).
   - 2^e: e ≤ 19 (b ≤ 524,289) by the verification to 10⁶; e = 20 … 23 (1,048,577 … 8,388,609) in the run (also
     earlier by all-digit runs, C12.37); e ≥ 24 by C12.37.
   - 3^e: e ≤ 12 (b ≤ 531,442); e = 13, 14, 15 (1,594,324; 4,782,970; 14,348,908) in the run; e ≥ 16 by C12.35.
   - 4·3^j: j ≤ 11 (b ≤ 708,589); j = 12, 13 (2,125,765; 6,377,293) in the run; j ≥ 14 by C12.38 (4·3^14 + 1 =
     19,131,877 is above the run, so the theorem's start is needed exactly there).
   - 9·2^i: i ≤ 16 (b ≤ 589,825); i = 17 … 20 (1,179,649 … 9,437,185) in the run; i ≥ 21 by C12.39 + C12.40.
   - 3·2^i: i ≤ 18 (b ≤ 786,433); i = 19 … 22 (1,572,865 … 12,582,913) in the run; i ≥ 23 by C12.41.
   All 17 run members were also checked with all digits by the independent program (section 3 (A)).
9. **OPEN.md "inside the exact run to 16,000,000":** 1(a) 3P below 3,700,000 (item 3); 1(b) the run itself and the
   primes below 6,880,923 (items 1, 2); 2(a) and 2(m) d = 4, 7, 8 below their thresholds (items 4–6); 2(c) the rows
   3^e (e ≤ 15), 4·3^j (j ≤ 13), 9·2^i (i ≤ 20), 3·2^i (i ≤ 22) (item 8). All closed as computations. The prime-m
   run still going on eventeo (`xii6prime/`) is now a cross-check only; it was not read.

## 5. Statistics

**End-passing pairs** (`result/pairs_by_shape.txt`, `result/MERGE-T2.txt`): 320,829. By shape of m = b − 1 = G·P,
P the largest prime factor: G = 4: 274,189 pairs at 144,468 bases; G = 8: 44,118 at 37,119; G = 9: 1,247 at 1,123;
G = 3: 1,108 at 985; G = 6: 167 at 161. **Every pair has m = G·P with G ∈ {3, 4, 6, 8, 9} and P prime: 0
exceptions**, as found to 10⁶ (`PUSH24/XII15/exp1/RESULT.md`). By class of the two digits (g = gcd(x², m), τ =
x³ mod m centred): both g = 4 with |τ| ∈ {8, 16, 24}: 318,307 (no |τ| = 32; (8, 8) 197,718; (16, 8) 46,724;
(8, 16) 43,710; (24, 8) 13,911; (8, 24) 13,456; (16, 16) 2,717; (16, 24) 47; (24, 16) 24; no (24, 24)); both g = 3,
|τ| = 9: 1,275 (the G = 3 and G = 6 pairs); both g = 9 with 2x³ ≡ ±27 (q = 2): 1,247. No pair mixes classes of
different g. Words through the congruence: 7,522 (both g = 4, |τ| = 8: 6,945; g = 4 with |τ| 8 and 24: 175; both g = 9, q = 2: 251;
both g = 3: 151).

**Long ends against Theorem L's table** (`result/ends_by_class.txt`; class (g; Q; |τ|) from Q·x³ = g·m·A + τ with
the least Q·|τ|, Q ≤ 30; only ends ≥ h = ⌈L/2⌉ are listed by the run, and h ≥ ⌈m/10⌉, so these are part of the long
ends of Theorem L): 932,898 E lines at 432,020 bases, all in five classes: (4; 1; 8) 874,739 (4P 584,025, 8P
290,714); (3; 1; 9) 24,074 (3P 19,341, 6P 4,733); (4; 1; 16) 21,786 (all 4P); (9; 2; 27) 12,279 (all 9P); (9; 1; 27)
20 (b − 1 = 3^13, 3^14, 3^15, 9·2^17 … 9·2^20 and 2·3^12, 2·3^13, 2·3^14: `result/class_9_1_27.txt`). **Every
one is in the table of Theorem L** (with Theorem L⁺'s additions for m ≡ 2 (mod 4): (3; 1; 9) at 6P, (9; 1; 27) at
2·3^f). No long end at any base outside the table anywhere in 10⁶ < b ≤ 1.6·10⁷; the table is stated for
m ≥ 2·10¹⁷, so this is a consistency check, not a test of the theorem.

## 6. Not checked

- Completeness on digits outside the slow-coset candidates was checked by an independent program only at the
  205 bases of (A); everywhere else the run's sieve is trusted (validated in C12.7, C12.9 and by its own 15
  reference bases per job).
- The 7,522 words through the congruence were not re-derived (they are all "not" by the run and merge).
- The hash of the built program is not in the logs (the check is by the job script's stop rule, see section 2).
- The second implementation (`REVERIFY/c12-second/`) was not run (b > 2·10⁶ unsupported).
- No proof was re-read; the thresholds are taken as recorded in EXPERIMENTS.md C12.8/C12.11, C12.13, C12.16,
  C12.32–C12.41.

## Files

`result/`: `MERGE-T2.txt` (merge output), `pairs_by_shape.txt`, `ends_by_class.txt`, `class_9_1_27.txt`,
`thresholds.txt`, `power_members.txt`, `tsample.txt` and `sample_targeted.txt` (sample (B)), `full_shapes.txt` and
`sample_full.txt` (sample (A)), `sample_pairs_analyse.txt` (C); code in `result/code/` (`c12pairs_e.c`, `tcheck.py`,
`compare_full.py`, `extract_pairs.py`, `index_bases.py`, `sample.py`, `families.py`, `stats.py`, `find_class.py`,
`thresholds.py`, `run_list.sh`). On eventeo only (`~/research/xii6anvil/`): the extracted run (`results/`), the
per-base all-digit outputs (`work/full/`), `work/index.txt` (432,020 bases with lines).

## Addendum (2026-12-18 08:46 UTC, by the research coordinator): a random all-digit sample above 7.6·10⁶

Section 3 (A) had random bases with all digits only up to 7.6·10⁶. Added: 150 random bases in 7,600,001 … 16,000,000
(b mod 5 ≠ 1, seed 20261217; `result/random150_bases.txt`), each run with all digits by `c12pairs_e brute` on eventeo
(2026-12-17 05:44 → 2026-12-18 06:51 UTC, 122.1 core-hours) and compared with the run's lines by
`result/code/compare_full.py`: **150 of 150 identical** (`result/random150_compare_final.txt`; five bases with long
ends, one with an end-passing pair). The first limit of section 6 now reads: completeness on non-candidate digits
was checked by an independent program at 355 bases (the 205 of (A) and these 150); elsewhere the run's sieve is trusted.
