# XII-14 notes (conjecture 12, one theorem for every cofactor d: b − 1 = d·P)

## Where I am (update at every step)

- 2026-12-15 03:31 UTC: **the theorem is found; proof being written.** Mechanism (from `wallprobe.py`: the
  digit m − 2 at d = 16 dies at cube positions P + 2, P + 4): a *reflection wall* with period P. Statement to prove
  (`PROOF.md`): Lemma W: if q·x³ ≡ τ (mod m), τ ≠ 0, m = dP, qd ≥ 4, 6|τ|qd² ≤ m, then any P + 4qd consecutive cube
  positions contain two equal cube digits (pairs (k₁, k₁ + 2qd), (k₁ − qd, k₁ + 3qd) with P | τ(2k₁ + 2qd − 1) + 2ζ,
  ζ = (qx³ − τ)/m). With Theorem C of XII-5 at α = 1/10 (q < 108d, |τ| < 3060·d^{3/4} when P > 6250): **Theorem U:
  for every d ≥ 11 and prime P ≥ 2·10⁶·d^{11/4}, every digit of base dP + 1 has both ends < m/10; no nice two-run
  number.** Open after it: d = 4, 7, 8 (P = m/d ≥ m/10: the wall is above the bar). Kill tests fixed below
  (log 03:31) BEFORE the proof text. Next: `check.py` (Lemma W on exact digits), then `PROOF.md` section by section.
  eventeo core-hours used: 0.40.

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

### 03:27–03:31 UTC. The mechanism, the statement, and the kill tests (fixed before the proof is written)

- `wallprobe.py` (ivory, seconds, small bases): at d = 16, P = 211 the digit m − 2 dies by the cube digits at
  positions P + 2 and P + 4 (a reflection about a vertex of the slow parabola, recurring with period P), not by a
  translation k ↦ k + P. (The script's last printed column is wrong, a stale variable; not used.)
- Tried first and dropped: *translation walls* k ↦ k + jP. They need j·x³ ≡ ρ (mod m) with |ρ| < d/2 and a
  solvability condition gcd(ρ, d) | ζ; both fail for most classes (e.g. x = m − 2 at d = 24), and the bound jP grows
  with the class. Reflection walls need neither and give P + 4qd.
- Also considered and dropped as a route to "every d": (a) the certificate with |V| ≤ mass alone (Theorem C) cannot
  bound the multiplier q below ~d, so it cannot by itself exclude anything; (b) a sub-progression certificate (cube
  positions k ≡ k₁ mod 2d, which makes every resonant |U(jP)| an exact Fejér kernel in 2jX/m and shows all resonant
  j < 2d are multiples of one convergent denominator of 2X/m): it only re-proves a classification; (c) controlling
  the square side V(jP) (joint equidistribution of position mod d and the half-sample): this is what d = 3, 9 did
  class by class; it is not needed for d ≥ 11.
- **Why d ≥ 11 is easy and d ≤ 10 is not:** every digit with a long end is slow (Theorem C), every slow digit has a
  wall at P + O(qd) = m/d + O(d²), and m/d < m/10 exactly when d ≥ 11. For d ≤ 10 the wall is above the bar m/10
  and the ends must be bounded by the sharp coset law instead (class-specific: d = 1, 3, 9 done elsewhere;
  d = 2, 5, 6, 10 vacuous; d = 4, 7, 8 open).

**Kill tests for Lemma W and Theorem U (fixed 03:31 UTC, before `PROOF.md`; an earlier version of this line said 03:50, written without reading the clock: my error):**
- KT-W1 (exact digits). For (d, P, x, q, τ) satisfying the hypotheses of Lemma W and every solution k₁ in a range
  of both signs: D(k₁) = D(k₁ + 2qd) or D(k₁ − qd) = D(k₁ + 3qd), with D(k) the cube digit computed from big
  integers. **Kill:** one k₁ with both pairs unequal. To be run on (i) every digit of several small bases with every
  q ≤ 12 for which the hypotheses hold, (ii) constructed class digits at sizes inside the range of Theorem U
  (P ≥ P₀(d)), (iii) cases at the edge 6|τ|qd² ≈ m.
- KT-W2 (data). In the 512 bases of KT-0: every listed digit-end whose class (q, τ) satisfies the hypotheses of
  Lemma W has end ≤ P + 4qd + 5. **Kill:** one longer end.
- KT-W3 (the digit formula). D(k) against the digits of (x/m)³ and −x³/m³ obtained by long division.
- KT-U (the conclusion, outside its range only: the all-digit program stops at b = 1.6·10⁷ and P₀(11) = 1.45·10⁹):
  in the KT-0 data no base with d ≥ 11 has a digit with an end ≥ m/10 (largest 0.0793·m, d = 12). **Kill:** such a
  digit at any size would not refute Theorem U below P₀ but would say the threshold is real; a digit with an end
  > P + 4qd + 5 in its class would refute Lemma W.
