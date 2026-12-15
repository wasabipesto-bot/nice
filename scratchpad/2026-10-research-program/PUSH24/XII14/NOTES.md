# XII-14 notes (conjecture 12, one theorem for every cofactor d: b − 1 = d·P)

## Where I am (update at every step)

- 2026-12-15 03:27 UTC: KT-0 lists A, B, C done (512 bases, 63 cofactors d ≤ 144; `kt_all.summary`). No proof
  written yet. Shape seen in the data: (i) no digit with gcd(x², m) = 1 has an end ≥ m/25; (ii) for d ≥ 25 no digit
  at all has an end ≥ m/25; (iii) for d ≥ 6 the largest end is ≤ P + 7 (P = m/d), attained by x = m − 2 at
  d = 8, 16, 24; (iv) end-passing pairs only for d = 4, 8 (and the known 3, 9). Next: find the mechanism of the wall
  at P (small brute-force bases), then state the theorem and write `PROOF.md`. eventeo core-hours used: 0.40.

## Compute tally (eventeo, `~/research/xii14/`, limit 6 core-hours)

| when (UTC) | what | processes | wall | core-hours |
|---|---|---|---|---|
| 02:54 | compile + validation (3 small bases) | 1 | ~10 s | 0.003 |
| 02:55–02:59 | KT-0 list A (200 bases) | 2 | 234 s | 0.130 |
| 03:16–03:24 | KT-0 lists B + C (312 bases) | 2 | 474 s | 0.263 |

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

### 03:10–03:27 UTC. KT-0 lists B and C; the director's note on XII-8

- Director's note (03:2x UTC): third reading `PUSH24/XII8/CHECK-C.md`: Theorem 2 of XII-8 holds for any cofactor G
  (M prime, G | a³, a²c, ac², c³); M ∤ G not needed. Verified by me before use: in Corollary 4′, ℓ = m/gcd(h, m) and
  M ∤ h give v_M(ℓ) = v_M(m) ≥ 1, so M | ℓ; M ∤ X gives M ∤ e₀ = gcd(ℓ, X), so M | r = ℓ/e₀ and r ≥ M ≥ T. In Lemma
  5(a), gcd(X, GM) = G·gcd(X/G, M) = G whenever G | X and M ∤ X. Both without M ∤ G. (For P > d it is moot here.)
  Lemmas 6, 7, A, Computation T, Lemma 8 are per-G: agreed, that is what a uniform theorem has to replace.
- List B: 43 cofactors (1, 3, 9, 15, 20, …, 144), 4 primes each, m ≈ 3·10⁵ … 2.4·10⁶. List C: d ∈ {7, 12, 16, 11, 13,
  4, 8}, 20 primes each, m ≈ 1.5·10⁵ … 1.1·10⁶. Run 03:16–03:24 UTC (474 s wall, two processes).
  `kt_all.meta.txt`, `kt_BC.*.out`, `kt_all.summary`.
- Largest end/m per cofactor (all bases of A, B, C): d=3: 0.060 (4 bases only); 4: 0.12505; 5: 0.0797; 6: 0.0901;
  7: 0.0625; 8: 0.12506; 9: 0.1003; 10: 0.0798; 11: 0.0562; 12: 0.0793; 13: 0.0517; 16: 0.06256; 17: 0.0406;
  19: 0.0420; 21: 0.0469; 24: 0.04174; **every other d tested (1, 2, 15, 20, 23, and all 39 cofactors from 25 to 144): no
  digit with an end ≥ m/25.** End-passing pairs: d = 4 (20 pairs), d = 8 (13 pairs), none elsewhere.
- Every digit-end ≥ m/25 in the 512 bases has g = gcd(x², m) > 1 (classes (g; q; τ), q ∈ {1, 2}).
