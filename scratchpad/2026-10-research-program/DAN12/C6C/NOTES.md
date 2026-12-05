# C6C probe: explicit root families in bases 2ᵏ (2026-12-05 06:58 UTC)

**1. Negative.** No family holds 0.75·b at every k. At k ≤ 7 some do, as do random roots; from k = 9 none (best 0.717). At k = 13 / 14: **E 0.697 / 0.683**, B 0.691 / 0.681, A 0.684 / 0.680, R 0.647 / 0.643. Kill criterion (0.76) fails by ~0.07: park the line.

**2. The winners are not arithmetically special.** At k ≥ 9 they are repdigits P(bᴸ−1)/m with a few low digits changed, or are period-2 (D0). C's best is an A member. What they share is a *perfect square*: both windows distinct and disjoint, giving 0.4b. Their cube windows are random-like, both inside a window (distinct/L ≈ 0.90, against 0.906 for random) and across windows. That gives 0.4 + 0.6(1 − 0.8187³) = 0.671. P/m, P² and P³ mod m show no pattern. Powers of two win at k = 6, 9, 13 but rank 58/70, 29/33 and 499/518 at k = 10, 11, 14.

**Conjecture (from k ≤ 13):** in A, cov = b(1 − (1−|S|/b)Π(1−|Cᵢ|/b)) + O(√b) with |Cᵢ| ≈ 0.906L, so max_A cov/b ≤ 1 − 0.6·0.8³ = 0.693 and the maximum falls toward 0.671. **Held-out k = 14, 15, 17, 18:** the best A is 0.680, 0.675, 0.673, 0.673; the cube distinct/L is 0.90–0.91; the mean residual is −0.02 to −0.36√b. The conjecture holds, though the model is loose on degenerate members (+17.5√b at k = 18).

## Best cov/b; [largest of N normal draws with the family's mean and sd]
| family | k=5 | k=6 | k=7 | k=9 | k=10 | k=11 | k=13 | k=14 |
|---|---|---|---|---|---|---|---|---|
| A | 0.719 [0.778] | 0.734 [0.739] | 0.727 [0.737] | 0.684 [0.739] | 0.691 [0.818] | 0.685 [0.752] | 0.684 [0.762] | 0.680 [0.796] |
| B | 0.812 [0.896] | 0.797 [0.879] | 0.758 [0.834] | 0.705 [0.740] | 0.706 [0.733] | 0.695 [0.754] | 0.691 [0.752] | 0.681 [0.728] |
| C | 0.781 [0.781] | 0.734 [0.751] | 0.742 [0.724] | 0.674 [0.684] | 0.689 [0.675] | 0.678 [0.662] | 0.647 [0.648] | 0.678 [0.647] |
| D0 | 0.688 [0.667] | 0.688 [0.686] | 0.711 [0.702] | 0.689 [0.699] | 0.688 [0.750] | 0.669 [0.682] | 0.681 [0.693] | 0.676 [0.781] |
| D1 | 0.750 [0.774] | 0.750 [0.755] | 0.719 [0.737] | 0.686 [0.720] | 0.687 [0.717] | 0.675 [0.709] | 0.673 [0.711] | 0.668 [0.707] |
| D2 | 0.750 [0.761] | 0.766 [0.759] | 0.719 [0.732] | 0.688 [0.699] | 0.686 [0.700] | 0.676 [0.694] | 0.665 [0.690] | 0.672 [0.688] |
| D3 | 0.750 [0.765] | 0.734 [0.758] | 0.727 [0.731] | 0.684 [0.698] | 0.679 [0.695] | 0.675 [0.687] | 0.659 [0.685] | 0.657 [0.681] |
| D4 | 0.750 [0.822] | 0.750 [0.791] | 0.750 [0.766] | 0.691 [0.742] | 0.695 [0.729] | 0.680 [0.728] | 0.681 [0.725] | 0.674 [0.717] |
| R | 0.844 [0.860] | 0.781 [0.791] | 0.734 [0.744] | 0.689 [0.688] | 0.678 [0.672] | 0.664 [0.660] | 0.647 [0.646] | 0.643 [0.642] |
| E | 0.812 [0.807] | 0.766 [0.775] | 0.758 [0.773] | 0.717 [0.807] | 0.706 [0.917] | 0.699 [0.812] | 0.697 [0.804] | 0.683 [0.879] |

Low tails inflate the brackets for A, B, D0, D4 and E. Against 0.671 they gain only 0.01–0.03 at k ≥ 13. Full statistics: `report.out`.

## Sizes (roots only)
| fam | 5 | 6 | 7 | 9 | 10 | 11 | 13 | 14 |
|---|---|---|---|---|---|---|---|---|
| A | 15 | 40 | 30 | 35 | 350 | 165 | 100 | 2590 |
| B | 532 | 6048 | 19201 | 4284 | 722160 | 431904 | 622440 | 11597040 |
| C | 65 | 496 | 790 | 3570 | 71124 | 66609 | 156910 | 203537 |
| D0 (b+1) | 2 | 8 | 6 | 7 | 69 | 33 | 19 | 517 |
| D1 (b²+1) | 69 | 512 | 803 | 3584 | 71264 | 66674 | 156948 | 200000 |
| D2 (b²+b+1) | 71 | 520 | 809 | 3591 | 71333 | 66707 | 156967 | 200000 |
| D3 (b²−b+1) | 67 | 504 | 796 | 3577 | 71194 | 66641 | 156929 | 200000 |
| D4 (m(b+1)) | 70 | 512 | 803 | 3584 | 71264 | 66674 | 156949 | 200000 |
| E | 195 | 1032 | 1542 | 7175 | 143430 | 135201 | 327700 | 16974342 |

The root interval is narrow, so A has 3–518 P, and B uses all of them when there are fewer than 60. C and D take every root-interval P; at k = 14 the set is sampled (200k, seeded). **Own family E:** n = P(bᴸ−1)/m + t, |t| ≤ b. Reason: t shifts the cube's linear term by 3tP² and leaves the square intact, and B's k = 9 and 11 winners have this shape. It gains 0.003–0.013 over A.

## Windows of the k = 14 winners (all k: `report.out`)
```
win = distinct in sL sH c0 c1 c2; inter = sL·sH sL·c0 sL·c1 sL·c2 sH·c0 sH·c1 sH·c2 c0·c1 c0·c2 c1·c2
    k=14 A [200, -1] cov=11143 (0.680) win=[3277, 3277, 2993, 3009, 2987] inter=[0, 604, 599, 602, 559, 560, 567, 520, 538, 505]
    k=14 A [244, -2] cov=11112 (0.678) win=[3277, 3277, 2981, 3006, 2965] inter=[0, 568, 598, 574, 579, 575, 587, 521, 506, 555]
    k=14 A [370, 0] cov=11110 (0.678) win=[3277, 3277, 2994, 2995, 2952] inter=[0, 585, 601, 549, 581, 555, 580, 552, 540, 539]
    k=14 B [200, 480, 3256] cov=11152 (0.681) win=[3268, 3274, 2993, 2993, 2988] inter=[15, 565, 600, 577, 584, 561, 567, 525, 508, 534]
    k=14 C [268402689, 6061710] cov=11110 (0.678) win=[3277, 3277, 2994, 2995, 2952] inter=[0, 585, 601, 549, 581, 555, 580, 552, 540, 539]
    k=14 D0 [16385, 253] cov=11076 (0.676) win=[3277, 3277, 2993, 3006, 2979] inter=[0, 569, 579, 591, 598, 584, 608, 530, 550, 529]
    k=14 D1 [268435457, 3975537] cov=10948 (0.668) win=[3271, 3186, 2984, 3016, 2970] inter=[81, 593, 620, 571, 605, 571, 591, 530, 532, 547]
    k=14 D2 [268451841, 2954229] cov=11003 (0.672) win=[3277, 3208, 3006, 2968, 2964] inter=[67, 594, 577, 578, 558, 545, 605, 548, 547, 526]
    k=14 D3 [268419073, 10019814] cov=10769 (0.657) win=[3038, 3026, 2979, 2992, 2984] inter=[51, 533, 555, 505, 588, 544, 533, 550, 539, 527]
    k=14 D4 [268435455, 6207996] cov=11040 (0.674) win=[3234, 3277, 2983, 2975, 2972] inter=[0, 579, 576, 573, 577, 618, 567, 513, 543, 516]
    k=14 R random cov=10530 (0.643) win=[2974, 2974, 2988, 2974, 2978] inter=[527, 515, 558, 492, 514, 535, 535, 520, 495, 516]
    k=14 E [431, -5874] cov=11197 (0.683) win=[3275, 3277, 2988, 2983, 2994] inter=[0, 541, 599, 554, 559, 567, 571, 521, 543, 526]
```

| A extras | k = 13 | k = 14 |
|---|---|---|
| squares with no repeated digit | 15 / 100 | 496 / 2590 |
| best cov among them | 0.673 | 0.680 |
| cube distinct count among them (min/median/max) | 3609/3669/3730 of 4915 | 7018/7401/7504 of 9830 |
| cube windows pairwise disjoint | 0 | 0 (0 at every k) |

## Checks
- cov and the window numbers against a divmod loop, 200 roots per base: 0 mismatches.
- Root filter against a direct digit count, 50 n per base: 0 mismatches.
- Incremental updates asserted at checkpoints.
- b = 8: n = 20 reaches 6 (620₈, 17500₈).
- b = 32: n = 2047783347 reaches 24.

## Not verified / incidents
- Only A–E tried. The O(√b) term is empirical (at k = 18, 400 P with e = 0).
- **Process cap exceeded once:** four processes for about 5 s near 05:52 UTC.
- The 30-minute harness limit killed one B run and one conj run; both were re-run.
- Nothing ran on mayalaran.
