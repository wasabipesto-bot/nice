# XII-15 experiment 1: end-passing pairs, how they are excluded, and the cross-end gap test (2026-12-16, 01:40–02:40 UTC)

**Verdict.** The kill criterion for the gap test is not met. Every end-passing pair in every split is excluded by a
collision between the two ends, early (within about √m positions from the ends; at most 17·√m). The gap test (65) never
predicts a collision that is not there. But it predicts almost nothing: on real data it fires only at m ≤ 1,432. For every
pair with m ≥ 1,433 its residue set is a single point (G = h), so its margin is about +2.4. The second clause of the
criterion ("a pair not of slow-coset type") is met literally, but only at small m: 23 pairs, all with m ≤ 1,432. None
occurs for 1,433 ≤ m ≤ 10⁶.

## 1. Criterion used (exactly [C12], XII2 PROOF.md §0)

- b = m + 1, L = ⌈b/5⌉; n = [a]^u [c]^v, u + v = L, u, v ≥ 1, a ≠ c, 1 ≤ a, c ≤ m.
- J(c): the largest v ≤ L − 1 with the low v digits of c²/m² and of −c³/m³ (b-adic) 2v distinct values.
- K(a): the largest u ≤ L − 1 with the forced high digits distinct: square digits z₂+1 … u−3 of (a/m)², cube digits
  z₃+1 … u−4 of (a/m)³ (z₂, z₃ the leading zeros); K = 7 if they repeat at u = 8; K(m) = 2.
- **End-passing ordered pair:** K(a) + J(c) ≥ L. Admissible splits: max(1, L − J(c)) ≤ u ≤ min(K(a), L − 1).
  Both orientations are separate ordered pairs.
- Bases b ≡ 1 (mod 5) are skipped, as in the bridge: they have no nice number of any length.

## 2. Code and checks

- `c12pairs.c` (own code). All four digit streams come from phases mod m² and m³. There are no big integers, and it
  works to m < 2³².
  - Exact full digits of n² and n³ come from the block convolution of the digits of n.
  - `val_digits.py` checks against Python big integers: 600 random (b, x) stream tests (b ≤ 1.6·10⁷);
    280 full words (n², n³) and their forced digits; 287 exact J, K by definition. **0 mismatches** (`val_digits.out`).
- Pair lists:
  - b ≤ 20,000: my exhaustive run (`brute`, every digit). It is byte-identical to the XII6 bridge P lines
    (149,941 pairs for 101–3,000; 943 for 3,001–20,000).
  - 20,001 ≤ b ≤ 10⁶ + 1: the pairs are the bridge's P lines (XII6 `val/`, `run1e6/`). Every end of every pair was
    recomputed by my code; **0 disagreements**.
  - Every end ≥ h in these pairs is an E line of `XII11/data/elines_1001_1e6.txt` with the same value (0 failures).
  - The partner search (ends < h) above 20,000 relies on the bridge's validated sieve. My exhaustive run on 33 sampled
    bases (24 with pairs and 9 with long ends but no pair, 1.0·10⁵–10⁶) gives **identical** pair lists (45 pairs).
- **What counts as "covered".** A split is covered when some forced high digit of a (square or cube) equals some low digit
  of c (square or cube), at positions that both lie inside that split. Uncovered splits get the full n², n³ digits and a
  classification:
  - (a) collision within one end region;
  - (b) cross-end, including the unforced top digits;
  - (c) involving the middle.
  None was needed.

## 3. Ranges covered

| range | pairs | bases | splits | uncovered splits |
|---|---|---|---|---|
| 1,001 ≤ m ≤ 10⁶, every base (b ≢ 1 mod 5) | 28,301 | 16,053 | 252,572,358 | **0** |
| family m = 4P, every member m ≤ 10⁸ (both orientations) | 349 passing (of 353 ordered pairs tested + reverses) | 349 | 503,256,978 | **0** |
| family, every 30th member 10⁸ < m ≤ 10⁹ | 20 passing | 20 | 453,331,815 | **0** |

- The family is generalised from the report: every odd z with 7 | z² + z + 1, P = (z² + z + 1)/7 prime, b ≢ 1 (mod 5),
  a = 2z, c = m − 2. The report's z ≡ 25 (mod 70) is one residue class of it. All members satisfy a³ ≡ 8, c³ ≡ −8 (mod 4m).
- The family pair (2z, m − 2) is end-passing for every member with m ≥ 2,452. K(a)/m → 1/8 from below (0.12493 at
  9.5·10⁸), J(c) = m/8, and the excess (K + J − L)/m → 0.05.
- The reverse pair (m − 2, 2z) never passes: J(2z) is small.

## 4. Families (1,001 ≤ m ≤ 10⁶)

Class of a digit: (g, d, |τ|, Q), with g = gcd(x², m), d = gcd(x³, m), and primitive Q·x³ = g·m·A + τ (Q ≤ 30, least Q|τ|).
Shape: m = G·P with P the largest prime factor (always > √m here).

| (g_a,d_a,\|τ_a\|,Q_a ; g_c,d_c,\|τ_c\|,Q_c) | 10³–3.2·10³ | –10⁴ | –3.2·10⁴ | –10⁵ | –3.2·10⁵ | –10⁶ |
|---|---|---|---|---|---|---|
| (4,4,8,1 ; 4,4,8,1) | 61 | 154 | 413 | 1096 | 3051 | 8689 |
| (4,4,16,1 ; 4,4,8,1) | 29 | 51 | 162 | 395 | 997 | 2633 |
| (4,4,8,1 ; 4,4,16,1) | 22 | 43 | 104 | 309 | 845 | 2438 |
| (4,8,8,1 ; 4,8,8,1) | 16 | 37 | 88 | 272 | 715 | 2132 |
| (4,4,8,1 ; 4,4,24,1) | 16 | 31 | 46 | 115 | 222 | 674 |
| (4,4,24,1 ; 4,4,8,1) | 12 | 14 | 40 | 113 | 232 | 658 |
| (4,8,8,1 ; 4,8,24,1) | 4 | 9 | 16 | 31 | 55 | 194 |
| (4,4,16,1 ; 4,4,16,1) | 3 | 9 | 15 | 20 | 67 | 169 |
| (4,8,24,1 ; 4,8,8,1) | 4 | 8 | 10 | 26 | 46 | 151 |
| (3,3,9,1 ; 3,3,9,1) | 7 | 5 | 8 | 23 | 43 | 105 |
| (9,9,27,2 ; 9,9,27,2) | 0 | 0 | 3 | 10 | 30 | 78 |
| (4,4,16,1 ; 4,4,24,1) and reverse | 5 | 5 | 4 | 3 | 2 | 9 |
| (4,8,16,2 ; 4,8,8,1) | 25 | 60 | 52 | 0 | 0 | 0 |
| 31 other classes (unit digits, τ = 32, 40, 64, Q = 2 …) | 76 | 3 | 1 | 0 | 0 | 0 |

- **Finitely many families.** No class appears for the first time above m = 31,622. Above m = 31,622 there are exactly
  12 classes. All are same-prime pairs:
  - (4,4) with m = 4P or 8P (d = 8 means m = 8P);
  - (3,3) with m = 3P or 6P;
  - (9,9) with m = 9P.
- **No pair mixes two different primes** (3/4, 3/8, 4/7 …) at any m. The exceptions are unit-digit pairs at
  m ≤ 1,432. The 4/8 pairs (g = 8, τ = 64) occur only at m < 3,163.
- Shapes of m: G = 4: 24,009; G = 8: 3,964; G = 3: 178; G = 9: 121; G = 6: 29.
- **m − 2 is one of the two digits in 25,467 of the 28,301 pairs.**
  - c = m − 2: 13,027; a = m − 2: 12,440; neither: 2,834.
  - "Neither" is mostly (4,4) with |τ| ∈ {8, 16, 24}, all (3,3) pairs and all (9,9) pairs.
- **Partner ends.** The shorter end of a pair is ≥ 0.075·m for every m ≥ 10⁵. The smallest overall is 0.0563·m (m = 1,101).
- Full table with m − 2 roles: `detail_1001_1e6.txt`; all classes by bin: `detail2_classes.txt`.

## 5. How each family is excluded

- **Always (b), a collision between the two ends, for every pair and every split.** (a) and (c) were never needed, and
  no word survived. 670 splits pass the digit-sum congruence; all are excluded the same way.
- **Depth of the first collision.** Take each split's first collision (least max(i, k + 1)). The deepest of these per
  pair, divided by √m, has median 0.42 and maximum 17.2 (b = 583,109: a = 574,434, c = 583,106, depth 13,113).
- **Types of the deepest first collision** (a high, c low):
  - cube–cube 8,700; cube–square 7,084; square–cube 7,032; square–square 5,485.
- **Family m = 4P.**
  - The deepest first collision is ≤ 1.23·√m to 10⁸ and ≤ 0.98·√m in the sample to 10⁹ (depth ≤ 27,909 at m = 8.8·10⁸).
  - It is a cube digit of a = 2z against a square digit of c = m − 2 in 367 of 369 members. That is the report's
    collision type.
  - It always sits much earlier than the report's explicit collision (14(z − 1) at position ≈ 3.5z).
  - **Every split of every member has a collision of exactly the lemma type** (a high cube vs c low square, and also
    a high square vs c low cube).

## 6. The gap test (Lemma 7), exactly as stated

- **Inputs.** h = g_target. ℛ = {Q a³·C(j,2) + g_a·A·j mod hQ : 0 ≤ j < 2hQ}/Q, and G is its largest circular gap.
- **Margin (65), per split:** G − α|τ_src|/Q_src − 2hβ.
  - Orientation 1: source = a's high cube, α = u/m; target = c's low square, β = v/m.
  - Orientation 2: source = c's low cube, α = v/m; target = a's high square, β = u/m.
- A negative margin predicts a collision of the lemma type.

| | orientation 1 | orientation 2 |
|---|---|---|
| splits with margin < 0 | 76 (19 pairs) | 72 (21 pairs) |
| … without a lemma-type collision | **0** | **0** |
| splits with a lemma-type collision but margin ≥ 0 (not predicted) | 164,968,609 | 153,836,795 |
| smallest per-pair margin | −5.098 (m = 1,101) | −1.881 (m = 1,432) |
| 1 % quantile / median of per-pair minimum margin | 1.050 / 2.400 | 1.070 / 2.400 |
| m range of negative margins | 1,084 – 1,432 | 1,084 – 1,432 |

- **(65) is confirmed wherever it fires.** It fires only at m ≤ 1,432, and only on pairs with a unit digit or similar
  small-m classes.
- **Above m = 1,432 it never fires.** For same-prime pairs ℛ collapses to one point. The pairs above 1,432 split as:
  - (4,4) and (8,4): G = 4 = h, margin ≈ 4 − 0.8 − 0.8;
  - (3,3): G = 3;
  - (9,9): G = 4.5 at h = 9.

  So the test removes none of the families that actually occur, as the report itself warned. Same distribution in the
  family to 10⁹: G = 4, minimum margin 2.398–2.400.
- **(66), with "+2", for targets whose τ/Q is not a rational cube.**
  - Negative margin66 occurs at 14,820 splits (orientation 1) and 9,397 splits (orientation 2). Without a lemma-type
    collision at the split: 0 in orientation 1, **102** in orientation 2.
  - The 102 come from two pairs:
    - b = 347,224, a = 136,290, c = 73,740, class (3,3,9,1 ; 3,3,9,1), G = 3: 99 of 245 negative splits, margin66
      −0.0063;
    - b = 1,005, a = 904, c = 762: 3 splits, margin66 −0.056.
  - Both are inside the boundary layer. For (3,3) the condition reads v > m/9, and these c have J ≈ m/9 + O(√m).
  - Both splits still have other cross-end collisions. **(66) fails as an exact statement at these 102 splits**, but
    not "clearly".
- **Unit-digit check.** 20 pairs contain a unit digit (g = 1), all with m ≤ 1,432 and unit ends 0.056–0.08·m.
  - None has the predicted hard shape X = ±1 + mA/Q (|τ| = 1 never occurs).
  - (65) predicted a collision for each of them, and it was there.
  - No unit digit occurs in any pair with m ≥ 1,433. So the turn-2 prediction 2 (Q ≤ 44, |τ| ≤ 1000, drifting grid in
    (−0.08, 0.08)) has no test case in this data. I did not test it separately on non-pair unit digits.

## 7. Unexpected

- **Pairs outside (S) at small m.** 23 pairs have a digit outside (S) (g ∈ {3,4,7,8,9}, Q ≤ 4, 0 < |τ| ≤ 8d), all with
  m ≤ 1,432:
  - 20 have a unit digit;
  - 2 are (4,4) with |τ| = 40;
  - 1 is (3,3) with |τ| = 27, Q = 1.

  Their short ends are 0.056–0.08·m, below the m/10 bar at which (S) was confirmed. This literally meets the kill clause
  "end-passing pair not of slow-coset type", but only in the small-m layer.
- **The gap test sees nothing.** The exclusion that actually works is early and uses the phases. The residue-set gap
  test sees none of it for the families that occur. Collisions of the lemma's own type cover 65 % (orientation 1) and
  61 % (orientation 2) of all splits, and 100 % of the family's splits.

## 8. Not computed

- The pair runs from 10⁶ to 1.6·10⁷: the bridge's run to 1.6·10⁷ is not on ivory or eventeo in P-line form, and I did
  not recompute it.
- The partner search above b = 20,000 is the bridge's, checked by my exhaustive run on 33 bases only.
- Family members between 10⁸ and 10⁹ were sampled (every 30th, 20 members), not all. None beyond 10⁹ (memory).
- The turn-2 unit-digit prediction outside pairs.
- Bases b ≡ 1 (mod 5) were skipped.

## Files (all here)

- Code: `c12pairs.c` (binary `c12pairs`), `val_digits.py` → `val_digits.out`, `family.py`, `run.sh` (the eventeo job),
  `summarize.py`, `detail.py`, `detail2.py`.
- Analysis: `an_1001_1e6.out.gz` (one R line per pair; gunzip before `detail*.py`), `summary_1001_1e6.txt`,
  `detail_1001_1e6.txt`, `detail2_classes.txt`.
- Pair lists: `brute_101_3001.out.gz`, `brute_3001_20001.out`, `pairs_20001_100001.txt`, `pairs_100001_1e6.txt`.
- Partner check: `partner_sample.out` (bases in `partner_sample_bases.txt`).
- Family: `fam_lo_an.out`, `fam_2e6_1e8_an.out`, `fam_to_1e8_an.out`, `fam_1e8_1e9_an.out`, `summary_family_1e8.txt`,
  `summary_family_1e8_1e9.txt`.
- Job log: `eventeo_progress.txt`.
- eventeo `~/research/xii15-exp/` holds the same files (nothing larger).
- Runs: eventeo, one process, `nice -n 15`, `ulimit -v 2000000`, 01:49–02:37 UTC; short checks on ivory under the
  ivory rules.
