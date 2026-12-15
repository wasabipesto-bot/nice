# XII-14 notes (conjecture 12, one theorem for every cofactor d: b − 1 = d·P)

## Where I am (update at every step)

- 2026-12-15 02:50 UTC: started. Reading IVORY-RULES, XII8/PROOF.md (the middle theorem), XII12/XII13 (d = 3),
  XII9/XII10 (d = 9). Nothing computed yet. eventeo core-hours used: 0.

## Compute tally (eventeo, `~/research/xii14/`, limit 6 core-hours)

| when (UTC) | what | processes | wall | core-hours |
|---|---|---|---|---|

## Log

### 02:50–03:02 UTC. Setup and KT-0 list A (first data, before any theory)

- Tools: `bridge.c` (XII-6, sha256 20209ec8…) and `ends.c` (XII-9, sha256 ffec99b3…) copied unchanged; compiled on
  eventeo (`cc -O2`); validated there on b = 12013, 20029, 28001 (`sievetest` 1/25: 0 errors; `ends` = `brutelist`).
- `mkbases14.py A …`: d ∈ {2, 4, 5, 6, 7, 8, 10, 12, 11, 13, 16, 17, 19, 21, 24, 27, 28, 32, 36, 49}, ten primes P
  per d with m = dP ≈ 1.2·10⁵ … 2.4·10⁶ (200 bases, `kt_A.meta.txt`). Run 02:55–02:59 UTC, two processes, 234 s wall.
  Output `kt_A.0.out`, `kt_A.1.out`; `kt_classify14.py` → every digit with an end ≥ m/25, label
  (g = gcd(x², m); q; |τ|) with q·x³ ≡ τ (mod g·m).
- First reading (10 bases per d only): largest end/m by d: d=2: none ≥ 0.04; d=4: 0.1250 (class (4;1;8), killed by
  the 2-adic lemma); d=7: 0.0625; d=8: 0.1251 (class (4;1;8)); d=11: 0.044; d=12: 0.079 (class (3;1;9)); d=13: 0.050;
  d=16: 0.0626; d=17, 19: 0.04; d=24: 0.0417; d=27, 28, 32, 36, 49: none ≥ 0.04. End-passing pairs only for d = 4
  (6 pairs) and d = 8 (1 pair), all with both digits in (4;1;·).
