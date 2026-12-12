# XII-2 round 2: independent check of Theorem M2 (started 2026-12-12 06:25 UTC, finished 07:10 UTC)

## Verdict

**Sound, given [C12], Theorem M (checked in `CHECK.md`) and the certificate.** I found no ERROR and no GAP; there are
two SLIPs, neither of which affects any step.

"Every base, no residual range" does follow:
- **𝓔 is fully covered.** Every element of 𝓔 is killed either by Lemma T or by the M = 2P analysis. I proved this in
  general and also checked it by enumerating 𝓔 up to 10⁷.
- **All six ordered digit pairs for M = 2P are covered.** The ω–ω pair in both orders goes to Lemma Ω; m − 2 with
  each ω-digit, in both orders, goes to R6/R7/R. Pairs containing a p-even digit are already dead by Theorem M: none
  of them passes the ends in my word runs.
- **Every finite range is covered.**
  - Lemma T needs M ≥ 1,000, and 𝓔 starts at 25,000.
  - Lemmas Ω, R6 and the §3 constants need P ≥ 12,500, i.e. b ≥ 100,001. b = 100,001 has no nice numbers.
  - Lemma B is only needed where (10) holds. For box L that is P ≥ 195,725 (my bisection), and the certificate
    covers [12,500, 200,000).
- **The certificate tests exactly what Lemma R uses.** For every shift C₀ there must be a box point with
  V⁻¹(z̄ − C₀) ∈ 𝓘, which is the same as the largest cyclic gap of {V⁻¹z̄} being ≤ #(𝓘 ∩ ℤ). Its k and z bounds are
  the strict ones of R0 and the box floors.
- **Lemma 6 is not used.** Nothing that was only measured is used as proof, apart from `cert.py`, which is exact.

## The theorem as I would sign it

**Theorem M2.** In every base b, no nice two-run number [a]^u[c]^v has both digits a ≠ c in F(m). Here F(m) is the
set of x = 2r with 0 < r < 2M and r³ ≡ t (mod 2M) for some t ∈ {±1, ±2}, where M = m/4 and 4 | m.

It rests on:
- **[C12].** The reduction, plus the computation for b ≤ 100,000. For words with both digits in F(m), I verified
  that computation independently to b = 100,001.
- **The finite computation `cert.py`** over the 8,252 primes P ≡ 1 (mod 3) in [12,500, 200,000). I reproduced it
  independently.

## Logical chain

1. Theorem M: b > 100,001, M ∈ 𝓔, t = ±1, and the parity statement.
2. Corollary T: M = 2P.
   - Q composite: Lemma T with D the least prime of Q.
   - Q prime and e ≥ 3: Lemma T with D = Q and H = 2^e. Since 2^e > √M/8 ≥ 19.76 and e is odd, H ≥ 32.
   - What remains is e = 1, Q = P.
3. Theorem M's Corollary leaves three digits.
4. The ω–ω pair: Lemma Ω, using Sq, Λ and Cov3.
5. The R1 pairs:
   - R0 gives m − 2's square and cube digits.
   - R6 (using Sq, Cov2, Cov3 and the circular case) gives (6).
   - R7 gives (7).
   - Lemma R uses the box floors and B′. B′ comes from the certificate below P = 200,000 and from Lemma B above it.

## Classification of 𝓔 by killing lemma (`check2b/classE.py`, my own sieve, M ∈ [25,000, 10⁷])

297,712 elements, **0 killed by nothing**.

| killed by | shape of M | count |
|---|---|---|
| Lemma T | v₂ = 1, Q = pq | 122,174 |
| Lemma T | v₂ = 5, Q = pq | 18 |
| Lemma T | v₂ ≥ 3, Q prime (v₂ = 5, 7, 9, 11, 13) | 85, 485, 1,097, 317, 82 |
| Ω + R, with the certificate | M = 2P, 12,500 ≤ P < 200,000 | 8,252 |
| Ω + R, with Lemma B | M = 2P, P ≥ 200,000 | 165,202 |

The smallest values Lemma T actually uses are H = 32 and D = 23.

The same holds in general:
- In 𝓔, every odd prime factor is ≥ 23 and Q is squarefree.
- If Q is composite, H ≥ 2·29.
- If Q is prime and e ≥ 3, the bound 2^e > √M/8 with e odd forces 2^e ≥ 32.
- Q = 1 is excluded by condition (c) of 𝓔.

## Re-derivations

### Lemma B (attacked first)

- **Tents.** Their coefficients are ≥ 0 after centring and sum to 1. Since l_I < 1, each parity class of the
  coefficients sums to 1/2.
- **Splitting the shift.** Φ̂ is aliased through μ ≡ n₂V⁻¹ + n₃, so Σ|Φ̂| ≤ 1.
- **CRT step.** e(x/2P) = e(x/2)·e(x·2̄/P) for an integer polynomial x(k).
  - The mod-2 factor is (−1)^{μc}(1 + (−1)^{n₁+μ}), using that a is even.
  - The mod-P factor is a Gauss sum of modulus √P, with leading coefficient −μ·2̄ ≢ 0.
  - So the non-degenerate part is ≤ √P.
- **Degenerate part.** μ ∈ {0, P} is exactly μ ≡ 0 (mod P), since M = 2P. Using f ≡ k + c (mod 2), this part is
  (2/M)(Φ_eF_e + Φ_oF_o), which is ≥ (2/M)·min Φ_par·ΣF.
- **Lower bounds.**
  - The Riemann-sum error is ≤ the total variation, 2, which gives M(l_I/2 − 1/P).
  - The layer-cake bound uses arcs of length l(1 − s).
  - ∫₀¹(lu − c)₊ du = (l − c)²/(2l) ≥ l/2 − c.
- **Conclusion.** S ≥ 2P·XYZ − √P, so (10) is right.
- **Margins** (`Bmargin.py`), ratio of the left side of (10) to its right side, smallest box L, |V| = √7:
  - 1.0119 at P = 200,000;
  - 2.376 at P = 10⁶;
  - 7.72 at 10⁷;
  - growing like 0.00247·√P.

  (10) first holds at P = 195,725 for box L (180,508 for |V| = 1).

### Cov2 / Cov3 / Λ

- ωh ∈ Λ, [ωh] ≡ ω_P[h], the index is P, the covering radius is √(P/3), and |[X]| ≤ (2/√3)|X|.
- The errors are (4/3)|V|^{0|1}√P in integer units.
- The tile argument: a tile meeting the eroded box has its lattice point in the box, ℒ(Λ) ⊆ Γ, and covol Γ = 4P.
- Spacing: P(1,1,1) ∈ 𝓛 because the slopes are odd, so g | P(α + β − γ).
- I checked every relation in the table by hand in ℤ[ω]. That includes (−14, 21, −5) and (2, −1, 1) for (C, D),
  and the sign variants of (1 − 2t, N′, 2t) and (−2t, N′, 2t − 1).

### Circular case

- X = 3·0.267344 = 0.80203. The eroded arc is 0.28 − 8/M − 2·0.017889 = 0.2439.
- The hole is 0.0359, shorter than X, so X + (arc minus hole) = X + arc, which covers the circle.
- ℓ is invariant mod M because (0, 0, M) ∈ 𝓛, and g | M.

### Lemma T

- **Walls.** S₀ ≡ 1 − tp (mod H), and the step uses e = e₀ = d, as Lemma S requires.
- **Confinement.** w = (4M + 1)/(HM).
- **Pair count.** N ≥ 2(|I| − 1 − 2D)/H − 1 ≥ 0.455D − 1.0625.
- **Second difference.** It is 2(t/M)(H/2)² = tH/(2D). It lies in (−2w, 2w), whose length is < 1, so it is the
  same η every time, and |η| ≥ 1/D because gcd(H/2, D) = 1.
- **The identity.** y_{2n} − 2y_n + y₀ = n²η.
- **The final inequality.** 0.05176D² − 0.9508D + 2.37 > 0 has its larger root at 15.4.

### Sq, Ω, R0, R6, R7, R

- **The h_e.** Their zero sums and the four H′ give the slopes and intercepts of the table.
- **Lemma Sq.**
  - φ₀ = (H(ℓ+1) − E)/m − H/m².
  - |ε| ≤ 12b⁻⁴ under the "3 above the lowest exponent" condition. For the downward segments, 𝓘 leaves ≥ 0.0029M,
    which is ≥ 4 once M ≥ 1,380.
- **Collision criterion.** |κ| ≤ 2/M, and the arc length is 1 − ρ − 8/M.
- **Ω, (4).** r ≡ 5t (mod 8), so B* = ε/P + 8κ.
- **Ω, (5).** r_a² + r_c² + 1 is P times an odd number.
- **Ω, case analysis.** ‖1.5 − Δ‖ ≤ 0.71 for Δ ∈ (0.79, 2], and the ρ bounds follow.
- **R0, square digits.** (x/m)² = 1 − 4/b + Σ 4(n − 2)b⁻ⁿ, and b-adically 9 + Σ(4k + 8)bᵏ.
- **R0, cube digits.** q ≡ −k² + 4k (mod M). W′ = 2 + (3 − 2k)/M − 1/(2M²) lies in (1.42, 1.70), and W″ in
  (2.30, 2.58).
- **Box floors.**
  - H1: (1.425, 1.9851).
  - H2: (2.03, 2.601).
  - L: (3.015, 3.541).
- **R7.** The sum is ∓1/M, the window is (5.01, 9.09), and the bounds 1.2199, 1.9467, 2.4849, 3.03 follow.
- **R, floors.**
  - x ≤ 1.70 with H1: (1.2249, 1.9851).
  - x > 1.70 with H2: (2.31, 2.847).
  - y with L: (3.1999, 3.99).

## Findings

No ERROR. No GAP.

**SLIP 1 (R6 step 2).** "The cell coordinates stay ≥ 0.005 from ℤ."
- With the quoted Z-box (0.253, 0.289), the lower end gives d + Z/M = 4.003, which is 0.003 from ℤ.
- The statement is true with the range Cov2 actually guarantees around Z* = 0.271, namely Z/M ≥ 0.2552. Only
  > 12b⁻³ is needed anyway.

**SLIP 2 (collision criterion and the circular case).**
- The criterion asks for Z₂ ∈ [2, M − 3].
- The circular case's hole guarantees only Z₂ ∈ [2, M − 2].
- The criterion actually needs only Z₂ ∈ [1, M − 2], so that Z₁ = Z₂ + σ is a reduced residue. No consequence.

## Experiments

All are my own code from the definitions, in `check2b/`, run one process at a time.

| id | what | range | result |
|---|---|---|---|
| E | Classification of 𝓔 (`classE.py`) | M ≤ 10⁷ | 297,712 elements, all covered (table above) |
| C | **Independent certificate** (`cert2.py`, details below the table) | [12,500, 200,000) | **8,252 primes, 0 failures**, worst certified gap 0.2869M (bound ≈ 0.288M), ≤ 96 points. Full-set gaps on 3,708 cases: worst **0.0103M**, a 28× margin. Normal form vs the true cube digit: 0 mismatches. Samples [200,000, 215,000) (602 primes) and [992,000, 10⁶) (284 primes): 0 failures, full-set worst gap 0.0011M and 0.0002M. |
| I | Ω steps 1–4 and R6/R7 arithmetic (`intercepts.py`): slope sets, (4), (5), the ω–ω pair ρ ≤ 0.8, the R1 sums, (6) ⇒ (7) | **every core prime in [12,500, 10⁷)**: 331,458 | **0 failures.** Worst ω–ω min-ρ is 0.7499. (6) holds for 65,748 R1 pairs; for those, x ∈ [1.344, 1.912] and y ∈ [2.488, 2.968], inside R7's bounds. |
| V | Brute-force test of the covering conclusions (`covtest.py`) for the real slopes, random shifts, minimal arcs and arcs placed at the Z-wrap: existence of j, k ∈ 𝓘 and z in the arc; also R6 class-0 | 60 primes from 12,511, plus 4 primes near 500,000 | 362,400 covering tests, 0 failures; 21,744 class-0 tests, 0 failures |
| T | Lemma T (`Ttest.py`): longest window of distinct cube digits (the definitions), over [−2M, 2M] plus a random far window, vs 0.29M; the inequality chain | 40 (D, H) cases incl. (23, 44), (27, 38), (31, 32), (999, 32), (23, 1024), M ≤ 30,000, 366 digits; chain for odd D ≤ 10⁵ and even H ≤ 2,000 | 0 failures. Worst window is 0.070M. |
| K | Composite M ∈ 𝓔 (`composite.py`), J and K of every t = ±1 digit | 80 sampled M in [25,000, 200,000) (40 with Q = pq, 40 with Q prime and v₂ ≥ 3), 582 digits | All J, K < 0.29M (max J/M = 0.031). 0 end-passing pairs. |
| W | **Actual words** (`words.py`) | details below the table | details below the table |
| A | The author's `cert.py` on both ranges and `check2.py`, rerun unchanged | — | `cert.py` output **identical**. `check2.py` output identical except timings and the hand-added exit line. ALL PASS. |

**Details for C (`cert2.py`).** Its independence from `cert.py` is in four places:
- the family comes from CRT using √−3, not from a generator;
- the slopes come from the actual digits' h_e;
- only the boxes each orientation needs are tested;
- the subsets are taken in decreasing k.

**Details for W (`words.py`).** These are actual words for core bases b = 8P + 1. Each word gets exact n² and n³,
a test of niceness, and a test of the specific collision the proof predicts. Every word was not nice, and every
predicted collision was present.

| run | words tested | outcome |
|---|---|---|
| All end-passing family pairs, every core prime in [12,500, 19,000) (336 bases) | 178 end-passing pairs, none with a p-even digit. Words: every digit-sum-passing u (41, at most 2 per pair) and both extreme u: 397 words. | 0 nice. 749 predicted R1 collisions, all present. 2 ω–ω words, collisions present. |
| ω–ω and R1 pairs at forced u (both ends at 0.2935M and L/2, ends ignored), every 20th core prime from 12,500 (23 bases) | 456 words; 210 ω–ω segment pairs with ρ ≤ 0.8 | All 210 collide. 511 R1 checks, all present. |
| All R1 pairs satisfying (6), every core prime in [12,500, 23,677) | 398 words | Box collision present in all 398. |

## What I did not check

- **[C12]'s computation**, beyond the family words already checked to 100,001 in `CHECK.md`. The C12 reduction was
  re-derived there.
- **Lemma B′ by my own code on all of [200,000, 10⁶).** My code ran on two samples of that range, and the author's
  cert reproduced over the whole of it. Neither is needed for the theorem: Lemma B covers it.
- **Words for core primes above 23,677.**
- **Lemma T's window statement for M > 30,000.** Above that I checked only its consequences for J and K, on 80 M.
- **The density and Lemma 1 type questions in NOTES2 "What remains".** These are outside the theorem.
- **The XII2 `__pycache__`.** Rerunning `check2.py` may have refreshed it. Nothing else outside `check2b/` and this
  report was written, except the PLAN.md line.
