# C6 variant request (2026-12-14): a stand-in, the p1 sweet-spot family, at b = 2ᵏ

**The algorithm the request refers to could not be located in any public source.** It is not in the
conjectures repository (`danstoyell/nice_numbers_research`, clone at `2c578d2`), not in this program's
conjecture-6 work, and not in the public discussion. The public discussion indicates that the write-up was sent
privately to the conjectures' author. **What was run instead is a stand-in:** the "sweet-spot" rational
family of the conjectures repository's p1 report, with the two edits read as described below. It is believed
to be close for one reason. The request's two intervals, [81, 127] and [115, 181], are exactly the sweet range
of d (d² ∈ [0.4b, b], d odd) at b = 2¹⁴ and b = 2¹⁵, and that family is the one the discussion quotes ("only
1.4–1.9 % of members have a repeat-free square", "about 0.67b").

**Not identified:**
- what "d's first factor" means (whether d is a product, and of what);
- the three cases (115, 163, 163) and the alternative (125, 163);
- the digit-sum check as the algorithm writes it.

The fixed values 125 (k = 14) and 163 (k = 15) were taken from the request. **Neither is a sweet d:** they fail
the order condition. At k = 14 the only sweet d is 121, and at k = 15 they are 149, 167, 173 and 179. 115 lies
in the k = 15 interval and was not used as a fixed value.

## The family as found (quoted)

`attack/p1-structure/REPORT.md` (conjectures repository):
- line 9: "**Best family:** n = (a·b^m + r)/d with d² between 0.4b and b. It makes the square repeat-free for
  free, but the cube stays random."
- lines 42–43: "**Sweet spot** (d² ∈ [0.4b, b], ord_{d²}(b) ≥ 0.4b; …). The square is injective, so it can be
  repeat-free (1.4–1.9% of members)."

`sweet_spot.py`, lines 36–44, gives the sweet d: 5d² ≥ 2b, gcd(d, b) = 1 and 5·ord_{d²}(b) ≥ 2b, for d ≤ √b.
`family_scan.py`, lines 80–92 (`family_A`), gives the members, measured with R = 30·d² (`sweet_spot.py`, line 82):
- m = (number of base-b digits of the top of I_b) − 1;
- a ≥ 1 with gcd(a, d) = 1;
- r ≡ −a·bᵐ (mod d), |r| ≤ 30d²;
- n = (a·bᵐ + r)/d in I_b.

**The digit-sum condition** is the sieve n ∈ A_b, that is n² + n³ ≡ b(b−1)/2 (mod b−1). It comes from open
problem 9 of `attack/h4-typical-coverage/nice_number_handoff.md` (line 185) and `DigitSumOK` in
`conjectures/lean/NicenessConjectures/Basic.lean` (line 72). Conjecture 6 itself asks only for n ∈ I_b
(`conj6constructive`, `Statements.lean`, lines 149–155). For b = 2ᵏ the sieve is n²(n+1) ≡ 0 (mod 2ᵏ − 1).

## Variants run

| | d | sieve n ∈ A_b |
|---|---|---|
| A | one fixed d | yes |
| B | one fixed d | no |
| C | every sweet d | yes |
| D | every sweet d (**the requested variant**) | no |
| E | every d of the interval, without the order condition | yes |
| F | every d of the interval, without the order condition (the request read literally) | no |

- **The fixed d:** 125 at k = 14 and 163 at k = 15 (the request's values). At other k it is the sweet d nearest to
  0.98·√b. That choice is an assumption.
- **Edit (ii)** ("d iterates over the interval") is D, or F if the order condition is dropped too. **Edit (i)**
  ("no digit-sum check") is the step from A to B, C to D and E to F.
- **Candidates** is the exact number of family members in I_b (or in A_b for the sieved variants), counted
  arithmetically: per d and a, the r form an arithmetic progression, and for the sieve one progression modulo
  d(b−1) per allowed residue of n mod b−1.
- **When the count exceeds the run's limit, a sample was evaluated:**
  - sieved variants: a uniform subset without replacement (`random.Random(1214)`);
  - unsieved variants: uniform draws with replacement from the (d, a, r) grid (rejection keeps the draws uniform).

  B and D share the seed, so their samples overlap where D draws the fixed d. At k = 17 they report the same
  witness.
- **Sample sizes** were set by CPU, about 40 minutes per base in total, on eventeo (a slow, oversubscribed
  machine). D(n) costs about 0.7, 4, 10, 25 and 200 ms at k = 11, 13, 14, 15, 17. The runs stop at k = 17, where
  E and F were not run and A–D have 1,800–2,500 members each. k = 18 would cost about 2.5 times as much per
  member.
- **Bases with no sweet d:** k = 5, 6, 9 and 10. There, only E and F exist.

## Validation against the p1 report (`c6v.py validate B`, generic-base digits)

The report's figures come from 3,000-member samples, which hold only about 40–60 members with a repeat-free square.

| b | sweet d | members | P(square repeat-free): here / report | given repeat-free, cube repeats | given repeat-free, square–cube collisions | given repeat-free, deficiency | D/b given repeat-free | mean D/b, all members |
|---:|---|---:|---|---|---|---|---:|---:|
| 104 | 9 | 38,880 (all) | 0.0143 / 0.014 | 14.9 / 16.1 | 18.5 / 18.0 | 33.4 / 34.2 | 0.679 | 0.636 |
| 200 | 11 | 1,094,280 (all) | 0.0152 / 0.018 | 29.9 / 30.9 | 34.9 / 34.5 | 64.9 / 65.4 | 0.676 | 0.638 |
| 500 | 17 | 30,000 sampled | 0.0154 / 0.019 | 74.0 / 73.8 | 88.8 / 87.4 | 162.9 / 161.2 | 0.674 | 0.635 |

The sweet d agree with the report at each base. Every figure is within the noise of the report's samples, and
the coverage of members with a repeat-free square is the report's "about 0.67b". Two further checks:
- The sieve enumeration agrees with filtering the unsieved family by direct test at k = 7 (973 of 62,100,
  identical lists).
- The counts are unchanged by a later speed-up (k = 7, 11, 14).

## Results

D = the number of distinct digit values among the digits of n² and n³. The witness gives n = (a·2^(k·m) + r)/d.
Every maximum witness for k ≤ 15 was re-derived by `verify.py`, which builds n from (k, m, d, a, r) and extracts
digits by shift and mask (a different method from the string slicing of `c6v.py`). It checks the I_b length sum,
D and, for the sieved variants, n ∈ A_b: 38 of 38 match. The k = 17 witnesses were not re-derived; that would be
too slow by that method.

### k = 5 (b = 32, 3b/4 = 24, m = 6)

| | variant | d | candidates | evaluated | mean D/b | max D/b (D) | witness of the max | evaluated with D ≥ 3b/4 |
|---|---|---|---:|---|---:|---:|---|---:|
| A | fixed d, sieve n ∈ A_b | no sweet d | 0 | | | | |
| B | fixed d, no sieve | no sweet d | 0 | | | | |
| C | every sweet d, sieve | no sweet d | 0 | | | | |
| D | every sweet d, no sieve (requested) | no sweet d | 0 | | | | |
| E | every interval d, sieve | 1 d in [5, 5] | 156 | all | 0.6502 | 0.7812 (25) | d=5, a=9, r=79 | 8 |
| F | every interval d, no sieve | 1 d in [5, 5] | 2,400 | all | 0.6414 | 0.8125 (26) | d=5, a=9, r=654 | 116 |

### k = 6 (b = 64, 3b/4 = 48, m = 12)

| | variant | d | candidates | evaluated | mean D/b | max D/b (D) | witness of the max | evaluated with D ≥ 3b/4 |
|---|---|---|---:|---|---:|---:|---|---:|
| A | fixed d, sieve n ∈ A_b | no sweet d | 0 | | | | |
| B | fixed d, no sieve | no sweet d | 0 | | | | |
| C | every sweet d, sieve | no sweet d | 0 | | | | |
| D | every sweet d, no sieve (requested) | no sweet d | 0 | | | | |
| E | every interval d, sieve | 1 d in [7, 7] | 2,560 | all | 0.6250 | 0.7500 (48) | d=7, a=97, r=995 | 1 |
| F | every interval d, no sieve | 1 d in [7, 7] | 20,160 | all | 0.6250 | 0.7656 (49) | d=7, a=59, r=-66 | 15 |

### k = 7 (b = 128, 3b/4 = 96, m = 25)

| | variant | d | candidates | evaluated | mean D/b | max D/b (D) | witness of the max | evaluated with D ≥ 3b/4 |
|---|---|---|---:|---|---:|---:|---|---:|
| A | fixed d, sieve n ∈ A_b | 11 | 657 | all | 0.6447 | 0.7344 (94) | d=11, a=65, r=-3378 | 0 |
| B | fixed d, no sieve | 11 | 41,580 | all | 0.6439 | 0.7734 (99) | d=11, a=115, r=-2690 | 22 |
| C | every sweet d, sieve | 9,11 | 973 | all | 0.6380 | 0.7344 (94) | d=9, a=77, r=-712 | 0 |
| D | every sweet d, no sieve (requested) | 9,11 | 62,100 | all | 0.6383 | 0.7734 (99) | d=11, a=115, r=-2690 | 23 |
| E | every interval d, sieve | 2 d in [9, 11] | 973 | all | 0.6380 | 0.7344 (94) | d=9, a=77, r=-712 | 0 |
| F | every interval d, no sieve | 2 d in [9, 11] | 62,100 | all | 0.6383 | 0.7734 (99) | d=11, a=115, r=-2690 | 23 |

### k = 9 (b = 512, 3b/4 = 384, m = 102)

| | variant | d | candidates | evaluated | mean D/b | max D/b (D) | witness of the max | evaluated with D ≥ 3b/4 |
|---|---|---|---:|---|---:|---:|---|---:|
| A | fixed d, sieve n ∈ A_b | no sweet d | 0 | | | | |
| B | fixed d, no sieve | no sweet d | 0 | | | | |
| C | every sweet d, sieve | no sweet d | 0 | | | | |
| D | every sweet d, no sieve (requested) | no sweet d | 0 | | | | |
| E | every interval d, sieve | 4 d in [15, 21] | 3,368 | all | 0.5166 | 0.6582 (337) | d=17, a=37, r=5129 | 0 |
| F | every interval d, no sieve | 4 d in [15, 21] | 414,120 | all | 0.5159 | 0.6602 (338) | d=17, a=28, r=4821 | 0 |

### k = 10 (b = 1024, 3b/4 = 768, m = 204)

| | variant | d | candidates | evaluated | mean D/b | max D/b (D) | witness of the max | evaluated with D ≥ 3b/4 |
|---|---|---|---:|---|---:|---:|---|---:|
| A | fixed d, sieve n ∈ A_b | no sweet d | 0 | | | | |
| B | fixed d, no sieve | no sweet d | 0 | | | | |
| C | every sweet d, sieve | no sweet d | 0 | | | | |
| D | every sweet d, no sieve (requested) | no sweet d | 0 | | | | |
| E | every interval d, sieve | 6 d in [21, 31] | 114,301 | all | 0.5768 | 0.7139 (731) | d=23, a=1899, r=11245 | 0 |
| F | every interval d, no sieve | 6 d in [21, 31] | 14,557,680 | 300,000 sampled | 0.5774 | 0.7129 (730) | d=23, a=1236, r=-13378 | 0 |

### k = 11 (b = 2048, 3b/4 = 1536, m = 409)

| | variant | d | candidates | evaluated | mean D/b | max D/b (D) | witness of the max | evaluated with D ≥ 3b/4 |
|---|---|---|---:|---|---:|---:|---|---:|
| A | fixed d, sieve n ∈ A_b | 41 | 6,294 | all | 0.6182 | 0.6885 (1410) | d=41, a=1662, r=18808 | 0 |
| B | fixed d, no sieve | 41 | 3,202,920 | 200,000 sampled | 0.6179 | 0.6943 (1422) | d=41, a=653, r=-45488 | 0 |
| C | every sweet d, sieve | 37,41 | 11,373 | all | 0.6274 | 0.6958 (1425) | d=37, a=1552, r=-21792 | 0 |
| D | every sweet d, no sieve (requested) | 37,41 | 5,804,760 | 400,000 sampled | 0.6273 | 0.7002 (1434) | d=37, a=714, r=9226 | 0 |
| E | every interval d, sieve | 9 d in [29, 45] | 38,260 | all | 0.6021 | 0.6973 (1428) | d=29, a=1308, r=-3384 | 0 |
| F | every interval d, no sieve | 9 d in [29, 45] | 19,599,180 | 400,000 sampled | 0.6020 | 0.6992 (1432) | d=37, a=1364, r=26476 | 0 |

### k = 13 (b = 8192, 3b/4 = 6144, m = 1638)

| | variant | d | candidates | evaluated | mean D/b | max D/b (D) | witness of the max | evaluated with D ≥ 3b/4 |
|---|---|---|---:|---|---:|---:|---|---:|
| A | fixed d, sieve n ∈ A_b | 83 | 1,916 | all | 0.6444 | 0.6816 (5584) | d=83, a=1471, r=39484 | 0 |
| B | fixed d, no sieve | 83 | 7,823,580 | 60,000 sampled | 0.6449 | 0.6857 (5617) | d=83, a=683, r=-166821 | 0 |
| C | every sweet d, sieve | 59,61,67,81,83 | 5,054 | all | 0.6332 | 0.6836 (5600) | d=67, a=780, r=-25353 | 0 |
| D | every sweet d, no sieve (requested) | 59,61,67,81,83 | 26,068,380 | 60,000 sampled | 0.6324 | 0.6857 (5617) | d=67, a=1066, r=31433 | 0 |
| E | every interval d, sieve | 16 d in [59, 89] | 22,420 | all | 0.5859 | 0.6836 (5600) | d=67, a=780, r=-25353 | 0 |
| F | every interval d, no sieve | 16 d in [59, 89] | 84,210,840 | 60,000 sampled | 0.5996 | 0.6849 (5611) | d=71, a=1274, r=-110970 | 0 |

### k = 14 (b = 16384, 3b/4 = 12288, m = 3276)

| | variant | d | candidates | evaluated | mean D/b | max D/b (D) | witness of the max | evaluated with D ≥ 3b/4 |
|---|---|---|---:|---|---:|---:|---|---:|
| A | fixed d, sieve n ∈ A_b | 125 (not sweet) | 189,616 | 20,000 sampled | 0.6134 | 0.6672 (10932) | d=125, a=41987, r=-129617 | 0 |
| B | fixed d, no sieve | 125 (not sweet) | 387,810,000 | 20,000 sampled | 0.6137 | 0.6685 (10953) | d=125, a=67836, r=-447726 | 0 |
| C | every sweet d, sieve | 121 | 201,557 | 20,000 sampled | 0.6711 | 0.6812 (11160) | d=121, a=25686, r=-320193 | 0 |
| D | every sweet d, no sieve (requested) | 121 | 412,941,540 | 20,000 sampled | 0.6710 | 0.6813 (11163) | d=121, a=28428, r=168071 | 0 |
| E | every interval d, sieve | 24 d in [81, 127] | 3,477,280 | 20,000 sampled | 0.5480 | 0.6805 (11150) | d=83, a=16338, r=-169329 | 0 |
| F | every interval d, no sieve | 24 d in [81, 127] | 6,657,167,160 | 20,000 sampled | 0.5527 | 0.6816 (11168) | d=83, a=42268, r=-102931 | 0 |

### k = 15 (b = 32768, 3b/4 = 24576, m = 6553)

| | variant | d | candidates | evaluated | mean D/b | max D/b (D) | witness of the max | evaluated with D ≥ 3b/4 |
|---|---|---|---:|---|---:|---:|---|---:|
| A | fixed d, sieve n ∈ A_b | 163 (not sweet) | 57,375 | 8,000 sampled | 0.5892 | 0.6047 (19816) | d=163, a=9325, r=-767810 | 0 |
| B | fixed d, no sieve | 163 (not sweet) | 236,098,980 | 8,000 sampled | 0.5894 | 0.6051 (19827) | d=163, a=13374, r=387250 | 0 |
| C | every sweet d, sieve | 149,167,173,179 | 241,973 | 8,000 sampled | 0.6512 | 0.6767 (22174) | d=167, a=9769, r=584098 | 0 |
| D | every sweet d, no sieve (requested) | 149,167,173,179 | 995,955,780 | 8,000 sampled | 0.6521 | 0.6772 (22189) | d=179, a=26385, r=-584299 | 0 |
| E | every interval d, sieve | 34 d in [115, 181] | 1,348,360 | 8,000 sampled | 0.5356 | 0.6765 (22167) | d=173, a=24830, r=-614636 | 0 |
| F | every interval d, no sieve | 34 d in [115, 181] | 5,527,975,500 | 8,000 sampled | 0.5366 | 0.6763 (22161) | d=167, a=9988, r=-364404 | 0 |

### k = 17 (b = 131072, 3b/4 = 98304, m = 26214)

| | variant | d | candidates | evaluated | mean D/b | max D/b (D) | witness of the max | evaluated with D ≥ 3b/4 |
|---|---|---|---:|---|---:|---:|---|---:|
| A | fixed d, sieve n ∈ A_b | 359 | 5,776 | 1,800 sampled | 0.6709 | 0.6741 (88352) | d=359, a=13465, r=1166174 | 0 |
| B | fixed d, no sieve | 359 | 384,015,120 | 2,500 sampled | 0.6708 | 0.6738 (88310) | d=359, a=2213, r=-3370818 | 0 |
| C | every sweet d, sieve | 269,293,317,347,349,359,361 | 33,581 | 1,800 sampled | 0.6486 | 0.6736 (88295) | d=269, a=751, r=916746 | 0 |
| D | every sweet d, no sieve (requested) | 269,293,317,347,349,359,361 | 2,244,837,660 | 2,500 sampled | 0.6467 | 0.6738 (88310) | d=359, a=2213, r=-3370818 | 0 |
| E | every interval d, sieve | not run | | | | | |
| F | every interval d, no sieve | not run | | | | | |


## Answer to the request (stand-in family)

Letting d range over the sweet interval, and dropping the digit-sum sieve, raises the best coverage only where
the fixed d is a poor choice: by +0.013 at k = 14 (0.669 → 0.681) and +0.072 at k = 15 (0.605 → 0.677), because
125 and 163 are not sweet. Elsewhere the gain is 0.000–0.006. At matched d, dropping the sieve alone adds at most 0.006 for
k ≥ 9, and 0.039 at k = 7. That gain is a selection effect: the sieve keeps about 1 member in 64 at k = 7 and
fewer at larger k. **No candidate reaches 3b/4 at any k ≥ 9.** The best are 0.660 (k = 9), 0.714 (10), 0.700 (11),
0.686 (13), 0.682 (14), 0.677 (15) and 0.674 (17), tending to the report's 0.67. 3/4 is reached only at k = 5, 6
and 7, which already have witnesses.

For context, the best D/b known before this run (`PUBLIC/OPEN.md` 2(b)) were 0.719, 0.706, 0.699, 0.683 and
0.677 at k = 9, 10, 11, 14 and 15. The stand-in beats the known value at k = 10: 0.7139 by variant E (d = 23,
a = 1899, r = 11245, m = 204, n ∈ A_b, verified). It matches or nearly matches at k = 11 and 15, and is below at
k = 9 and 14. None of these is near 3/4.

## Reproduce

The code is beside this file: `c6v.py` (the family and the variants), `batch.sh`, `summ.py`, `tables.py`
(these tables, from `out/`) and `verify.py`. The raw results are `out/k{K}_{V}.json`, with the full histogram of
D per run. On eventeo, in `~/research/c6variant/` (any machine with Python 3 works; the seed is fixed at 1214
in `batch.sh`):

| table | command (the limits used) |
|---|---|
| validation | `python3 -I c6v.py validate 104; python3 -I c6v.py validate 200; python3 -I c6v.py validate 500 30000` |
| k = 5, 6, 7 | `./batch.sh 5 1000000 A B C D E F; ./batch.sh 6 1000000 A B C D E F; ./batch.sh 7 1000000 A B C D E F` |
| k = 9 | `./batch.sh 9 400000 A B C D E; ./batch.sh 9 500000 F` |
| k = 10 | `./batch.sh 10 300000 A B C D E F` |
| k = 11 | `./batch.sh 11 200000 A B C E; ./batch.sh 11 400000 D F` |
| k = 13 | `./batch.sh 13 60000 A B C D E F` |
| k = 14 | `./batch.sh 14 20000 A B C D E F` |
| k = 15 | `./batch.sh 15 8000 A B C D E F` |
| k = 17 | `./batch.sh 17 1800 A C; ./batch.sh 17 2500 B D` |
| witness check | `python3 -I verify.py --json out/k*_*.json` (or `verify.py K M D A R` for one) |

`batch.sh` caps each run at 560 s (`timeout`). Two runs (k = 14 E before the speed-up; k = 17 A and C at 2,500)
hit that cap and were re-run with the limits above.

## Earlier note (the search, 19:08 UTC)

No source states an algorithm with d's first factor 115, 125 or 163, and none has three cases. The numbers appear
only in unrelated places: factor tables in `attack/h4-typical-coverage/nice_number_search.py` (lines 20, 31), and
"base about 125" in `conjectures.tex` (lines 120, 324). The digit-sum sieve appears in open problem 9 of the
handoff, not in conjecture 6.
