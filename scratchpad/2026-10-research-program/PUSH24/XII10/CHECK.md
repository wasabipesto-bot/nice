# XII-10 independent check (check2), 2026-12-14 12:49–14:07 UTC

Checker: Opus, working alone (no subagents, no Lean, no network). Read: `PROOF.md` (all), `SKETCH.md` §4, `thresholds.out`,
`probe.c`, `exc.c`, `compX.sh`, `bridge_run.sh`, `bridge_merge.py`, `mkdig.py`; the cited inputs `XII9/PROOF.md` §0–3, §4
(application), §5, §6, §10; `XII8/PROOF.md` Theorem 2 (statement and proof), Lemma 5, Lemma 6; the format of `XII9/CHECK.md`.
I did not read `lib10.py`, `thresholds.py`, `check.py`, `probe_check.py` or `exc_digits.py` before writing my own code.
My files: `check2/` (`nums.py` + `nums.out`, `myends.c`, `mycheck.py`, `mylists.py`, `myfac.c`, `nearfac.c`, `near.py`,
`lem9.c`, `thD.py`, job scripts `jobA–E.sh`, `jobC.sh`, and the outputs copied back under `check2/out/`). Computation ran on
eventeo under `~/research/xii10check/` (`author/` = the author's prober and scripts, run unmodified; `mine/` = my code), at most
two processes of mine, `nice -n 10`, `timeout`; on ivory only checks of a few seconds (`nums.py`, the self-tests).

## Verdict

**No ERROR found. Theorems A, B, C and D hold as stated, and the bridge has now been run and verified: together with
XII-9's Corollary 5, every base b = 9M + 1 with M prime and M ≥ 10⁶ has no nice two-run number.** I re-derived every
lemma line by line, including the two places the author names (Lemmas 3–4: all three values of κ, both values of ε, the
carry window z ∈ [Λ − 3, Λ + 1], the excluded z ∈ {0, 1, M − 2, M − 1}; Theorem 1w and Lemma 9) and Theorem D's integrality
step, and I re-proved [X7.R] (Lemma R) myself since this is its first use. Every computed constant was reproduced by my own
code from the formulas (identical to the printed digits): the lists at M₀ = 1,777,778, the five thresholds M_A and 311,261,
the 16 totals of Theorem B (largest 0.46518), the two bounds of Theorem D (0.41011; family 0.27397 ≤ 0.27403). Computation X
was re-done by independent code (same 30,213 triples, 25,037 primes, 150,870 digits; all 301,740 witnesses correct by my own
digit formulas). Findings: two SLIPs, two GAPs of wording (none affects a statement).

## The statements as I would sign them

Setting: b = 9M + 1, m = 9M, M prime, L = ⌈b/5⌉, E = ⌈177m/2000⌉, J, K the ends of [C12]. Inputs taken as given (each
checked elsewhere): [C12], [N], [X5.1–5.5], [X7.1-proof], [X8.2] (XII-8 Theorem 2), [X8.5] (XII-8 Lemma 5), [X8.2c],
[X8.4], and XII-9's Proposition A, Theorem W, Theorem 4 (re-run at M₀ = 1,777,778, which their proofs allow: M₀ enters only
through the lists).

- **Theorem A** (3 | x). For a prime M ≥ M_A every digit of the class has J(x) ≤ E − 1 and K(x) ≤ E − 1, with
  M_A = 1,552,263 (2; ±3), 16,161,395 (4; ±1), 388,061 (4; ±3), 271,314 (6; ±3), 136,820 (8; ±1) except the two digits
  (m ± 3)/2, which need 311,261. As stated. Chain: Lemma 1, 1′, 2 (digits mod 9 and M) → Lemma 3 (exact digit on the arc) →
  Lemma 4 (rectangle for every phase; a proof, not a sample) → Proposition 5 ([X7.R] + at most 8 excluded pairs) → Lemma 6
  (Fourier count of the squares) + Lemma 7 (profile by integrality, M ≥ M_I) → (★) at M_A, monotone above.
- **Theorem B** (3 ∤ x, the 16 classes (2; ±τ), τ ∈ {7, 11, 25, 29, 43, 47, 61, 65}, (4; ±τ), τ ∈ {5, 13, 23, 31, 41, 49,
  59, 67}). For every prime M ≥ 1,777,778 every digit of these classes has J, K ≤ E − 1: (a) by Theorem 1w with Hann weights,
  Lemmas 8, 9 and [X9.3] when |ν_M(r)| ≥ N_r for r ≤ 12 (bound 0.46518 < ½ at M₀, non-increasing in M); (b) otherwise the
  digit is one of the 150,870 digits at the 25,037 primes listed (all ≤ 18,049,792,417), each with an exhibited collision in
  both windows. As stated. The list is complete because such a digit forces M | q⁰²ν³ − r³τ² ≠ 0, |·| < 1.9·10¹⁰, and every
  prime ≥ 1,777,778 dividing one of these 129,152 integers was found (twice: `exc.c`, and my own full factorisation).
- **Theorem D.** M ≥ 4,775,437 prime; a ≠ c in 𝒞₄ ∪ 𝒦₉, not both in 𝒦₉; u + v = L, min(u, v) ≥ 4m/45 − 3.8. Then
  [a]^u [c]^v is not nice. As stated. The hypotheses of [X8.2] hold for every such pair, both orientations, every split
  (27 | a³, a²c, ac², c³; m ∤ a², c² since gcd(x², m) = 9; T₁ ≤ L/4 < M; the designated segment is X₇ for every split, or
  X₅ (u ≥ v) / X₃ (u < v) when a + c = m; M ∤ X; 9 | X; θ = 4/45 − 3.8/m meets [X8.5]). The integrality step is correct:
  d_j(X₇) < 486 forces jX′ ≡ η (mod M), |η| ≤ 17, hence the congruence 27j³q_a t_c ≡ q_c(q_aη + 2jt_a)³, whose two sides
  sum to at most 4,775,436 < M in absolute value, so it is an equation of integers; (4, 2) and (2, 4) are impossible by
  2-adic valuation, (4, 4) gives c = a or a + c = m. (Only pairs inside 𝒞₄ ∪ 𝒦₉ are claimed, and only those are used.)
- **Theorem C.** For every prime M ≥ 4,775,437 the base 9M + 1 has no nice two-run number; for 1,777,778 ≤ M < 4,775,437 a
  nice word must contain a (4; ±1) digit with an end ≥ E on its side. As stated.

## Theorem C assembled case by case (my own write-up)

Let M ≥ 1,777,778 be prime and n = [a]^u [c]^v nice (a ≠ c, u + v = L, u ≤ K(a), v ≤ J(c) by [C12]).
1. XII-9 Theorem 4 at M₀ = 1,777,778 (its own case analysis: both digits in 𝒦₉ → [X8.4], m ≥ 949,000; a digit jM, 0 or m →
   run ≤ 13; a digit outside every list or in an odd class → not long (Proposition A, walls: 900q|τ| ≤ 265,500 ≤ M₀,
   bound ≤ 0.05624·m); a non-long digit has run ≤ E − 1 and then the other run is > m/9 + 4, impossible for 𝒦₉ by [X8.2c]
   and for a non-long digit since 2E − 2 < L) gives a long digit x ∈ ℛ′(m) = the 5 classes of Theorem A ∪ the 16 of Theorem B.
   ℛ′ is right: my own S₉/S₁ code gives the same 17 classes with 3 | x and 49 with 3 ∤ x at 1,777,778; the even ones with
   3 ∤ x are exactly the 16; the other 11 of XII-9's 27 have S₁ = 0.2375 (2; 79), 0.2218 (2; 83), 0.1733 (2; 97), 0.2104 (4; 77),
   0.1818 (4; 85), 0.2084, 0.2035, 0.2023, 0.1884, 0.1862, 0.1650 ((8; 1, 17, 19, 35, 37, 53)), all below ½ − Ē₁ = 0.247468;
   the smallest listed one is (4; 67) at 0.25364 (margin 0.006).
2. Theorem B excludes the 16 classes; Theorem A excludes (2; ±3), (4; ±3), (6; ±3), (8; ±1) (all M_A ≤ 1,552,263, and 311,261
   for (m ± 3)/2). So x ∈ 𝒞₄, and M < 16,161,395 (else Theorem A excludes it too: this is "from the ends alone").
3. gcd(x², m) = 9, so the run of x is ≤ m/9 + 4 ([X8.2c]: u ≤ m/9 + 4 if x = a, v ≤ m/9 + 3 if x = c); the other digit y has
   run ≥ (m + 1)/5 − m/9 − 4 = 4m/45 − 3.8 > E (m > 12,343). So y is long; y ∉ {0, m}, M ∤ y (runs ≤ 13); by Proposition A
   and the walls y is in 𝒦₉ or ℛ′, and by Theorems A, B y ∈ 𝒦₉ ∪ 𝒞₄. Then the run of x is ≥ 4m/45 − 3.8 as well.
4. Pairs: (𝒞₄, 𝒞₄) generic or a + c = m, (𝒞₄, 𝒦₉), (𝒦₉, 𝒞₄), any split with both runs ≥ 4m/45 − 3.8: Theorem D for
   M ≥ 4,775,437. (𝒦₉, 𝒦₉) cannot occur here (x ∈ 𝒞₄); a + c = m with one digit in 𝒦₉ forces both in 𝒦₉.
No case is missing. "No digit of the class has a long end" suffices in step 2 because Theorem 4 only produces long digits.

## Findings

**ERROR: none.**

**GAP 1 (wording, Theorem A step 2, §4).** For x = (m ± 3)/2 the text derives "|ν_M(r)| ≥ (M − 3)/4" for i·s′ alone; for
r = 4k + i the residue is k + i·s′ with k ≤ 9, so the bound is (M − 3)/4 − 9, which is still ≥ M/5 for M ≥ 200: the
profile used (M/5, and in the code the weaker sin(π/8)) is right. My own ε̄_S with sin(π/5) gives the same 311,261.

**GAP 2 (Theorem B(b), "exist for exactly 25,037 primes").** What is proved and computed is: the exceptional digits lie at
these 25,037 primes, and at each of them the listed digits (150,870) are all of them. Both directions were recomputed
(my per-prime enumeration from cube roots gives exactly the 150,870; 200 random primes ≥ 1,777,778 outside the list have none).

**SLIP 1 (Lemma 8(c)).** "1.0007·(m/ℓ)³ ≤ 8.005": 1.0007·8 = 8.0056. The true factor (1 − (0.0111π)²/6)⁻³ = 1.00061 gives
8.0049 < 8.005, so the envelope holds; measured tails are ≤ 0.7092 of τ_j(12) at three primes ≥ 1,777,781.
**SLIP 2 (`compX.sh` deletes the witness file).** The witnesses that make Theorem B(b) a proof are not kept (only their
FNV checksum `wchk`); they are regenerated deterministically by `probe run w` (I did, and the S lines came out byte-identical
to `exc_probe.S.out`). Keep them, or say that `wchk` plus the deterministic prober is the record.

Also noted, not a finding: 22 of the 301,740 witnesses are digits x with b | x² (e.g. b = 16,430,320, x = 69,620), where
digit 0 of the b-adic x²/m² carries; the witness positions there are a cube digit 0 and a square digit 0. My first witness
checker flagged them because I had not implemented the carry; with the carry implemented (validated against big-integer
b-adic expansions on bases with b | x²) all 22 are correct, as is [X5.1]'s form used by the prober.

## The consequence for conjecture 12 (bases b = 9M + 1, M prime)

Closed (no nice two-run number):
- **M ≥ 4,775,437:** Theorem C (Theorems A, B, D; for M ≥ 16,161,395 Theorems A, B alone).
- **1,777,778 ≤ M < 4,775,437 (200,353 primes):** Theorem C's second statement + **the bridge, run here** (`probe.c`
  unmodified, `bridge_run.sh 1777778 4775437 100000 c41`, 12:56:28–12:56:47 UTC): every (4; ±1) digit (400,526 digits at
  133,555 of the bases; the other bases have none) has an exhibited collision in both windows, so J, K ≤ E − 1. Hence no
  (4; ±1) digit is long and Theorem C's alternative is empty.
- **10⁶ ≤ M ≤ 1,777,777 (55,010 primes):** XII-9 Corollary 5 (checked there).
- **M ≤ 111,111 (b ≤ 10⁶):** XII-6 `run1e6`, all digits.

Not closed: **the primes 111,119 ≤ M ≤ 999,983 (67,954 bases, XII-9 §10): not run by anyone.**

## Audit of the computations

1. **Lists at M₀ = 1,777,778** (part of Theorems B, C): reproduced by `nums.py` (own S₉, S₁, Ē): thresholds 0.415823,
   0.247468; 17 + 49 classes; even 3 ∤ x = the 16. At 10⁶ my code also gives XII-9's 17 + 78.
2. **Theorem A thresholds** (`nums.py`, own ε̄_S, own bisection on (★) with ℓ(M₀)): M_I and M_A exactly as printed for all
   five classes and 311,261; ℓ = 0.2710553, 0.0868436, 0.3855110, 0.4236626, 0.2934068; ε̄_S = 0.00607, 0.00419, 0.01089, 0.01803,
   0.03290; (★) holds at 5 points above each M_A up to 10⁹.
3. **Theorem B certificate** (own implementation of ērr_j, ērr⁽²⁾, Ξ, the cube factors, w̄_j): err₀ = 0.05914, err⁽²⁾ = 0.06518,
   Ξ = 1.20331, non-resonant 0.45808, totals identical to `thresholds.out` §3 (largest 0.46518 for (2; ±7)); 0.4623 at
   1.8·10⁶, 0.2802 at 5·10⁶, 0.0132 at 10¹⁰.
4. **Theorem D bounds:** 0.41011 (c_G = 101.25023, E = 0.04118) and family 0.27397 (author 0.27403) at 4,775,437, decreasing at
   5·10⁶, 10⁷, 10⁸, 10¹⁰; the integer equation has solutions only for (q_a, q_c) ∈ {(4, 4), (2, 2)} (exhaustive, j ≤ 17,
   |η| ≤ 17); the bound 4,775,436 recomputed.
5. **Computation X:** my `myfac.c` (full factorisation by odd trial division, all prime factors reported) → 129,152 integers,
   max |D| = 18,101,861,897, **the same 30,213 (q⁰, τ, r, ν, P) and 25,037 primes** (largest 18,049,792,417); my `mylists.py exc`
   (own Cantor–Zassenhaus cube roots, every class digit, own ν_M(r)) at all 25,037 primes → **the same 150,870 digits**;
   200 random primes in [1.78·10⁶, 1.9·10¹⁰] outside the list → 0 exceptional digits. The prober's S lines regenerated
   byte-identical; **all 301,740 witnesses (150,870 L + 150,870 H) correct** by my own digit formulas (b-adic digit k of −A/D
   = ⌊b·(A·b^−(k+1) mod D)/D⌋, real digit j = ⌊b·(A·b^(j−1) mod D)/D⌋, x²/m² = 1 − (m² − x²)/m² with the carry), positions
   inside the windows; the formulas were validated against big-integer expansions (`mycheck.py selftest`).
6. **The bridge** (run here, outputs `check2/out/br_c41.tar.gz`): 30 chunks, all end with PROBE-END, 200,353 S lines,
   400,526 digits, 0 undecided, 2,462,997 cube digits computed; the author's `bridge_merge.py` says VERIFIED. Independently:
   my own sieve and cube-root lists for **all 200,353 primes** give S lines (C, n, und, chk) byte-identical to the run;
   **all 801,052 witnesses** of a witness run on my lists are correct by my formulas; my own exact-end program `myends.c`
   (written from the definitions of J, K, validated against brute big integers on 5,694 digits of 20 small bases) on
   **5,000 primes** (the first 600, the last 600, 3,800 random; 9,928 digits): no end ≥ E; largest J = 0.0382·m,
   K = 0.0381·m (E ≈ 0.0885·m).

## Experiments

- **Lemma 9 / Lemma 8 at exact values** (`lem9.c`, exact closed form of φ̃ checked against direct sums to 10⁻¹²):
  25 primes 20,011–350,003, 80 digits each (40 class digits + 40 random units), three progressions (low/high a_i, b_j),
  every j ∈ {0, …, 17} \ {9}: **108,000 comparisons**, largest |sum − main|/bound 0.4286 (φ² sums: 0.4078); at 1,777,781,
  2,000,003, 4,775,447 (true size, T up to 1.9·10⁶): 2,592 more, largest 0.0408; Lemma 8(b) c − h ≤ 8.9·10⁻⁸ and c₂ − h₂
  ≤ 4.9·10⁻⁸ (bound 2·10⁻⁵), tails ≤ 0.7092 of τ_j(12) and 0.1367 of τ⁽²⁾(12).
- **Digits just outside the exceptional set** (`nearfac.c`, `near.py`: primes 1,777,778 ≤ M ≤ 2·10⁷ dividing
  q⁰²ν³ − r³τ² with N_r ≤ |ν| < N_r + 30): 948 primes, 5,754 class digits with min_r |ν_M(r)|/N_r ∈ [1, 1.65); exact ends
  all ≤ 0.00053·m. Lemma 9 at true size on three of these primes: largest ratio 0.3331 (φ²: 0.5011).
- **Theorem D on real pairs** (`thD.py`): 3,459 primes (2,342 in [4,775,437, 2·10⁷), 115 in [2·10⁷, 6·10⁷), 1,002 in
  [1,777,778, 4,775,437)), 79,930 ordered pairs of 𝒞₄ ∪ 𝒦₉ (7,130 with a + c = m): least d_j(X₇) = 10,557 (≫ 486; also
  below M₁, so the integrality threshold is not where the truth is); exact resonant sum at 43 values of T₁ in [0.4M, 0.45M]:
  generic ≤ 0.00003, family ≤ 0.21886 (bound 0.23285).
- **Counterexample search above M₁** (`myends.c`, every digit of XII-9's ℛ(m) found by a full scan of [1, m) and classified
  from the definitions; the class lists agree with the author's `mkdig r9old` at three bases): 270 primes in
  [4,775,437, 15,961,201] (the first 170 primes ≥ M₁ and 100 random up to 1.6·10⁷), 49,278 digits: **no end ≥ E**; largest
  end/m by class: (2; ±3) 0.06175, (4; ±1) 0.03685, (4; ±3) 0.01265, every other class ≤ 0.00044.
  Further 34 primes from 16,725,539 to 240,209,369 (four in each of seven bands up to 9.1·10⁷, six from 1.0·10⁸ to 2.4·10⁸),
  6,000 digits: no end ≥ E; largest (2; ±3) 0.05798, (4; ±1) 0.0368, (4; ±3) 0.01228. In all: **304 primes, 55,278 digits.**
  So no (4; ±1) digit with a long end exists in the tested range, and Theorem D's word construction was never triggered.

## What I did not check

- The cited inputs [C12], [N], [X5.n], [X7.1], [X8.2], [X8.4], [X8.5] and XII-9's Proposition A / Theorem W / Theorem 4
  beyond their statements and the hypotheses used (each has its own check). I re-proved [X7.R] only.
- Lemma 8(d)'s Taylor constants (|g⁗| ≤ 1 on |u| ≤ 0.012, 10¹¹ on [0.0109, 0.9891]) only roughly by hand; measured c₂
  tails are 0.137 of the bound.
- The range 111,119 ≤ M ≤ 999,983 (not run by anyone); nothing below 10⁶ was run by me.
- One deviation from the two-process rule: a 3.6-second timing run of `myends2` on eventeo overlapped my two running jobs.
