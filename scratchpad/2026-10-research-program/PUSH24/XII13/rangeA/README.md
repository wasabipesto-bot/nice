# XII-13 range A: the class-restricted prober of Theorem R(a) on 3,700,000 ≤ M < 10,819,336 (2026-12-14, 19:04–20:17 UTC)

**Result.** The run covered every prime 3,700,000 ≤ M < 10,819,336: 451,955 primes, first 3,700,001, last 10,819,331.
It probed every digit of the classes of Theorem R(a): 146,408,090 digits with 3 ∤ x, plus 3,221,664 digits with
3 | x on the 268,525 primes M < 7,875,024. That is 299,259,508 digit-ends, each decided by an exhibited collision
inside its window of length E = ⌈7m/100⌉. **No digit-end is undecided.** By Theorem R, under (H), **no base 3M + 1 with
M prime in this range has a nice two-run number.** This run and the bridge of R(c) together give the following:
under (H), the family is closed for every prime M ≥ 3,700,000. Only the all-digit range 333,334 ≤ M < 3,700,000
remains (§1.4).

The run used the author's programs unmodified, with parameters only. The sha256 of every program equals that of the
author's copy on eventeo (`sha256.programs`). Only the cut and the range are parameters.

## 1. What the run has to establish, and why it closes the range

### 1.1 The statement to compute

Notation as in `../PROOF.md` §0: b = 3M + 1, m = 3M, L = ⌈b/5⌉, E = ⌈7m/100⌉. J and K are the low and high ends of
[C12]. For every prime M with 3,700,000 ≤ M < 10,819,336:

- **(R-A1)** Take every digit x, 0 < x < m, with 3 ∤ x, in one of the 158 classes (q⁰; ±τ) of 3 ∤ x listed by
  Proposition A at M₀ = 3,700,000. Both signs count. The class condition is q⁰·(x³ mod m) = a·m ± τ with gcd(a, q⁰) = 1.
  The classes are q⁰ = 1: 88 values |τ| ≤ 149; q⁰ = 2: 37 values ≤ 139; q⁰ = 4: 21 values ≤ 61; q⁰ = 5: 12 values ≤ 22.
  The list is in `classes158.txt`. It was produced by `lib13.table1` and is asserted equal to the checker's own
  recomputation `../check2/mylists.py` (`classes_dump.py`). Every such digit must have **J(x) ≤ E − 1 and
  K(x) ≤ E − 1**.
- **(R-A3)** The same holds for every digit x = 3x′ of the classes (2; ±1), (2; ±3), (2; ±5), (3; ±1), (3; ±2) and
  (3; ±4), for **M < 7,875,024**.
  - Theorem R(a) needs these only below the class's own threshold M_A: 7,875,024; 7,209,225; 5,461,959; 7,093,566;
    3,511,365; 4,920,412.
  - The run takes all six classes on the whole range M < 7,875,024. That is a superset; (3; ±2) is in fact never needed
    here.

A digit-end counts as decided only when the prober exhibits a cube digit equal to a square digit inside the window
of length C = E. In the low end, that means a cube position j = −k − 1 ∈ [0, E − 1] and a square position p ∈ [2, E − 1].
In the high end, it means a cube digit k + 1 ∈ [3, E − 4] and a square digit j ∈ [2, E − 3]. By "windows of an end"
(PROOF §1), such a collision proves the end is ≤ E − 1. Theorem R needs only the end on the digit's own side: K(a) for
the first digit, J(c) for the second. The run proves both ends, which is more than needed.

### 1.2 Why this closes the range

Theorem R (PROOF §10, checked in `../CHECK.md`) says: let M ≥ 3,700,000 be prime and assume (H) for M. If
n = [a]^u [c]^v is nice in base 3M + 1, then n has a digit x with its own end ≥ E (x = a with K(a) ≥ E, or x = c with
J(c) ≥ E). That digit lies in one of the 158 classes of (R-A1), or it has 3 | x, M < 7,875,024, and lies in one of the
six classes of (R-A3) below that class's M_A. (R-A1) and (R-A3) say that no such digit exists. So under (H), no nice
two-run number exists for any prime M in the range.

The proof of Theorem R in this range uses the following, and nothing else:

1. **(H)** for M: every 𝒦₃ = (1; ±1) digit has J, K ≤ L − E. This is Theorem E of `PUSH24/XII12` (M ≥ 631, bound
   ⌈13m/100⌉ − 1 ≤ L − E), checked once there. It is the one hypothesis.
2. **Proposition A at M₀ = 3,700,000** (Lemmas 1–6, Computation T; the list is valid for every M ≥ M₀). Every digit with
   an end ≥ E, with M ∤ x, lies in a listed class: 158 classes for 3 ∤ x, and 12 for 3 | x. Of the 12, six are in 𝒮
   and six are those of (R-A3).
   - **No profile condition is used here.** Theorems B and A1, Computation X and X₂ are not needed in this range, because
     every listed class of 3 ∤ x is probed in full.
3. **Theorem A3 at the bar 7/100** for the six 3 | x classes, but only where M ≥ the class's M_A. Inside this run that
   is the range M ≥ 7,875,024. Below 7,875,024 the run probes all six classes anyway.
4. **(S1) for 𝒮.** Three facts give every 𝒮 digit both ends ≤ L − E:
   - Theorem A3 at the bar 13/100 for (1; ±t), 2 ≤ t ≤ 6, from M_S1 = 2,276,752. It gives ends ≤ ⌈13m/100⌉ − 1, which
     is ≤ L − E.
   - Lemma E for 3 and m − 3.
   - (H) for 𝒦₃.
5. **(S3): Theorem D** from M_D = 2,000,000. No word [a]^u [c]^v with a ≠ c in 𝒮 and min(u, v) ≥ E is nice. It rests on
   XII-8's checked Theorem 2 and Lemma 5.
6. **The T0 digits** {m, M, 2M} have runs ≤ 7, by K(m) = 2, J(m) ≤ 1 and [X8.2c]. J(0) = 0. [C12] gives u + v = L,
   u ≤ K(a) and v ≤ J(c).

**Do digits of 𝒮 with ends between 7m/100 and 13m/100 need separate treatment here? No.** The argument "the words" of
§10 handles them:

- An 𝒮 digit's run is ≤ L − E by item 4.
- If the other digit of the word is outside 𝒮, its run is ≤ E − 1. For T0 digits this follows from item 6. For other
  digits it follows from Proposition A plus this run (or A3 at 7/100 above M_A). Then u + v ≤ L − 1 < L, a contradiction.
- If both digits are in 𝒮, both runs are ≥ E, and Theorem D (item 5) kills the word.
- So the 𝒮 classes (1; ±t), t ≤ 6, including 𝒦₃, are never probed at 7/100, and they need not be.
- The digits 1, 2, m − 1 and m − 2 lie in the listed classes (1; ±1) and (1; ±8), so the run probed them directly. All
  were decided, and Lemma E covers them in any case.

**The run as designed therefore closes 3,700,000 ≤ M < 10,819,336 by itself, given items 1–6.** Nothing else is left in
this range.

### 1.3 Thresholds checked against the range

- Proposition A list at 3,700,000: needs M ≥ 3,700,000. ✓
- Theorem A3 at 13/100: needs M ≥ 2,276,752. ✓
- Theorem D: needs M ≥ 2,000,000. ✓
- Theorem A3 at 7/100 above 7,875,024: holds for all six classes, since 7,875,024 is the largest M_A. ✓
- Lemma E: needs m ≥ 10⁴. ✓
- The upper end of the range, 10,819,336, is where Theorem R(c) and the bridge (`../bridgeB.out`, run 18:23–18:27
  UTC) take over.

### 1.4 What remains for the family b = 3M + 1, M prime

| range of M (prime) | status |
|---|---|
| M ≤ 333,333 | closed: exact runs of XII-6 (`run1e6`), no hypothesis |
| 333,334 ≤ M < 3,700,000 (234,732 primes) | **open**: all digits, `bridge.c` of XII-6, about 232 core-hours |
| 3,700,000 ≤ M < 10,819,336 | **closed under (H)**: this run |
| 10,819,336 ≤ M < 44,184,955 | closed under (H): Theorem R(c), Computation X₂, bridge run |
| M ≥ 44,184,955 | closed under (H): Theorem C |

## 2. The run

The run was made on eventeo under `~/research/xii13rangeA/`. Each slice ran as a single process at a time, under
`nice -n 10` and `timeout`. The harness serialized the calls, so no two processes ever ran together.

`slice.sh MODE LO HI` is resumable: a slice whose `.sum` has aggregator exit 0 is skipped on re-run. Each slice runs
four steps:

1. `mkdig3.py MODE LO HI` writes the list file.
2. `probe3 run 7 100` reads it and writes the S/U lines.
3. `bridgeB_agg.py LO HI` checks the output. It runs its own sieve and checks: one S line per prime, in order, the cut
   C = ⌈7m/100⌉, no U line, and PROBE-END present.
4. The list file is deleted. Its FNV-1a hash is kept in every S line as `chk=`, and its sha256 prefix in the `.sum`.

The modes:

- `t1all` (158 classes, list at 3,700,000; the default M0) ran on 15 slices of 500,000 values of M, 19:05:53–19:59:21
  UTC. CPU time: lists 1,583 s, probe 1,396 s.
- `t3s2` (the six 3 | x classes) ran on 2 slices over [3,700,000, 7,875,024), 19:59–20:00 UTC. CPU time: lists 35 s,
  probe 16 s.
- Total: about 50 minutes of CPU on a machine at load 7–8. The author's estimate was 1.1 core-hours.

The per-slice summaries are in `slices/*.sum`. `merged.summary` holds the aggregator rerun over the concatenated S
lines of all slices. The merged S lines are in `merged.t1all.out.gz` and `merged.t3s2.out.gz`.

| mode | range of M | primes | digits | digit-ends undecided | cube digits computed | FNV-1a of S lines | sha256 of merged S lines |
|---|---|---|---|---|---|---|---|
| t1all | [3,700,000, 10,819,336) | 451,955 | 146,408,090 | **0** | 12,627,912,469 | c2fb71e537c91445 | c1c26174…390c1422 |
| t3s2 | [3,700,000, 7,875,024) | 268,525 | 3,221,664 | **0** | 47,330,194 | 5e95bcfd29e1f5e0 | 67f5b612…82163a38 |

Every prime had at least one digit. Per prime, t1all gave from 316 to about 600 digits (324 on average).

## 3. Independent verification

`ver.c` was written from the definitions in PROOF §0 and [C12]. It shares no code with `lib13.py`, `mkdig3.py` or
`probe3.c`. It ran on eventeo, 20:01–20:14 UTC, in about 11 minutes of CPU. Its input is `ver.in` and its output
`ver.out`.

1. **Primes.**
   - `ver sieve` is an odd-only segmented sieve, with its small primes found by trial division. On [3,700,000,
     10,819,336) it finds **451,955 primes, first 3,700,001, last 10,819,331**. On [3,700,000, 7,875,024) it finds
     **268,525 primes, first 3,700,001, last 7,875,017**.
   - Both counts equal the run's S-line counts. The first and last S lines are b = 11,100,004 and b = 32,457,994; for
     t3s2 the last is b = 23,625,052.
2. **Digit lists.** 3,020 primes were checked: every 150th of the range plus the first three, the last three and
   M = 7,875,017, the last prime of t3s2. For each, `ver` enumerated the class digits by brute force over every
   residue r mod M. It used no cube-root algorithm.
   - For 3 ∤ x: every r with r³ ≡ τ/q⁰ (mod M), each lift x = r + iM with 3 ∤ x, tested exactly against
     q⁰·(x³ mod m) = a·m + τ with gcd(a, q⁰) = 1.
   - For 3 | x: every x′ with q⁰·(3x′³ mod M) = M·a + t and gcd(a, q⁰) = 1.
   - `ver` hashed each sorted list as `probe3` does and compared count and hash with the `chk=` and `n=` of that base's
     S line. So the comparison is against what the prober actually read.
   - **980,634 digits (t1) and 21,606 digits (t3), 0 mismatches.**
3. **Exact ends.** On 1,513 of those primes, including the first three, the last three and 7,875,017, `ver` computed
   J and K exactly from the definitions for every listed digit: 501,004 digits, **1,002,008 digit-ends**, with no cap
   below L − 1.
   - J uses the carries of Σ x²(j + 1)bʲ and Σ x³C(j + 2, 2)bʲ (the b-adic x²/m² and −x³/m³).
   - K uses long division of (x/m)² and (x/m)³, with the leading zeros z₂ and z₃ and the convention K ≥ 7.
   - All arithmetic is in 128-bit integers.
   - The two routines were cross-tested against `lib13.J_exact` and `K_exact` on 124 digits of four small bases:
     0 differences.
   - **Ends ≥ E: 0.** The largest end found is 0.00097·m (b = 13,521,154, x = 10,641,973, low end, J = 13,109; the cut
     there is E = 946,481).
   - At the ends of the range: M = 3,700,001 has max(J, K) = 8,970 (cut 777,001); M = 7,875,017 has 11,162 (cut
     1,653,754); M = 10,819,331 has 15,185 (cut 2,272,060).
4. **Witnesses** (the author's checker, on samples). `probe3 run 7 100 w | probe_check3.py wit` ran on 100 values of M
   at 15 points of the range for t1all, and 5 points for t3s2. The checker re-derives each witness from the modular
   forms of the definitions, with big integers.
   - **74,912 witnesses, 0 wrong, 0 undecided** (`wsample.t1.check`, `wsample.t3.check`).

**Undecided digit-ends, or digits with an end ≥ E: none.** Nothing has to be excluded in another way.

## 4. Remarks

- Every listed digit's ends are tiny: at most 0.001·m, of order √m, against a cut of 0.07·m. The prober's witnesses
  often use a square position far inside the window (largest position/C = 1.0000 in the witness samples). This is
  allowed: a collision anywhere inside the window proves the bound. The exact ends are far smaller.
- Two Bash calls were sent in parallel once. The harness ran them one after the other, so at most one process of mine
  ran at any time.

## Files

- `README.md`: this file.
- `slice.sh`: the slice driver.
- `slices/*.sum`: per-slice summaries.
- `merged.summary`: merged summary, own sieve, verification and witness totals.
- `merged.t1all.out.gz`, `merged.t3s2.out.gz`: all S lines.
- `sha256.programs`: hashes of the author's programs.
- `classes158.txt`, `classes_dump.py`: the class list and its two-way check.
- `ver.c`, `ver.in`, `ver.out`: the independent verification.
- `wsample.t1.check`, `wsample.t3.check`: witness re-checks.
- On eventeo, `~/research/xii13rangeA/` holds the same files, plus the raw per-slice `out/*.out`.
