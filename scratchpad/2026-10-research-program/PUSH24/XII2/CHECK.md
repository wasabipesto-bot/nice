# XII-2 independent check (started 2026-12-12 04:30 UTC, finished 05:05 UTC)

## Verdict

**Sound, given the two cited [C12] inputs. No ERROR, no GAP that affects the theorem. Five SLIPs.**
Theorem M follows from lemmas that are fully proved in `PROOF.md`: Lemma 5, Corollary 1, N, P, S, C, E, W, Q, 7, 8,
plus [C12]. It does **not** use Lemma 6. That lemma, with its Step 2 gap, appears only in §5's last sentence and in
§6, both describing what remains open on 𝓔. Lemmas 1, 2 and 4 are not used either. Nothing that was only measured
is used as if it were proved. The one place that leans on a check (Theorem M's "inequalities are checked in H")
has a written reason, but that reason is too weak for case 3 (SLIP 2). The correct one-line argument is supplied below.

I re-derived Lemma S's constant term and Lemma W's +6 line by line and found nothing wrong. I also attacked both
by exact search (below) and found no counterexample. The 2D step in Lemma S is genuinely needed: with step D,
about 50 % of my tests fail the identity. With step 2D, 0 tests fail.

## The theorem as I would sign it

Let b be a base, m = b − 1, 4 | m, M = m/4. Let F(m) be the set of x = 2r with 0 < r < 2M and
r³ ≡ t (mod 2M) for some t ∈ {±1, ±2}, and put p = (r³ − t)/(2M).

Let 𝓔 be the set of M ≥ 25,000 such that, with e = v₂(M) and Q = M/2^e:
- e is odd;
- Q is squarefree and every prime factor of Q exceeds √M/8;
- some prime factor of Q is ≡ 1 (mod 3);
- if e ≥ 3, then 2^e > √M/8.

**Theorem M.** Suppose n = [a]^u[c]^v is nice in base b, with a ≠ c both in F(m). Then:
- b > 100,001 and M ∈ 𝓔;
- t_a, t_c ∈ {±1};
- if v₂(M) = 1, then p_a and p_c are both odd, so 2 ∉ {a, c} and a + c ≠ m;
- if v₂(M) ≥ 3, then p_a and p_c are both even, and 2, m − 2 ∉ {a, c}.

**Corollary.** If M = 2P with P prime, exactly three digits are admissible: m − 2 and one member of each of the
other two complementary pairs. Each ordered pair has at most 2 values of u that pass the digit-sum congruence.

The proof is conditional on [C12]:
- **The reduction** (u + v = ⌈b/5⌉, v ≤ J(c), u ≤ K(a)). I re-derived it, including the forced-digit ranges
  u − 3 and u − 4.
- **The computation for b ≤ 100,000.** It has a single implementation (C12 NOTES, "not verified": no second
  implementation above b = 400). **For words with both digits in F(m), I have now verified it independently through
  b = 100,001** (experiment T below).

The threshold is effective. The claimed "b > 100,001" is true but cites [C12] one base too far (SLIP 1).

## Logical chain (my reading)

| step | what it uses | what it gives |
|---|---|---|
| b ≤ 100,001 | [C12] computation (actually b ≤ 100,000; see SLIP 1) | M ≥ 25,000 |
| v₂(M) odd, t = ±1 | Lemma 5 → Corollary 1 | condition (a) |
| run bounds | N(i)–(iii) → P → S → C → E → W | D = 1 row: J ≤ M/2 + √M + 5, K ≤ M/2 + √M + 11 |
| case 1 | Lemma W, rows with odd d ≤ √M/8 | prime factors of Q exceed √M/8 |
| case 2 | Lemma Q | Q squarefree |
| case 3 | Lemma W, union row and D = 2, 2^e rows | parity statement, and condition (d) |
| case 4 | Lemma 7 + Lemma 8 | condition (c) |
| Corollary | Theorem M; the mod-P digit sum; the u-range < P (uses the D = 1 bounds) | 3 digits, ≤ 12 words per base |

Every case of the analysis is covered:
- **Odd M, and v₂(M) even:** Lemma 5.
- **t = ±2:** Corollary 1. This needs both digits in F(m), which is the hypothesis.
- **Both run orders:** the pairs are ordered; a is the high digit.
- **All run lengths:** u + v = L from [C12], and v ≥ 1, u ≥ 1 are free.
- **Q = 1 (M a power of 2):** case 4.
- **3 | M:** case 1 (3 ≤ √M/8).
- **Small M:** [C12].

## Findings (most serious first)

No ERROR. No GAP that the theorem depends on.

**SLIP 1 (§5, first line of the proof of Theorem M): "If b ≤ 100,001 then n = 69 by [C12]".**
- The C12 run covers 2 ≤ b < 100,001: `run.sh` loops with `b < hi`, the last chunk is `c_0099002_0100001` and its
  last base line is 100000. C12's own NOTES say "every base ≤ 100,000".
- Harmless: b = 100,001 ≡ 1 (mod 5), so no length L works and no nice number of any kind exists in that base.
  Independently, M = 25,000 = 2³·5⁵ is killed by case 1 (d = 5 ≤ 19.76).
- Fix: cite [C12] for b ≤ 100,000 and add "b = 100,001 ≡ 1 mod 5 has no nice numbers".

**SLIP 2 (§5, proof of Theorem M, the parenthesis on the inequalities):** "follow from 0.8M − M/2 − √M − 11 > 0.25M".
- That reason covers a bounded run of length < 0.25M. Case 3's bounded run is M/4 + √M + 15, which is more than
  0.25M, so the stated reason does not cover case 3.
- The needed inequality is still true: (M/4 + √M + 15) + (M/2 + √M + 11) < (4M + 1)/5 ⟺ 0.05M > 2√M + 25.8. This
  holds for M ≥ 1,800, since the left minus right side is increasing once √M > 20.
- Check of every case's inequality, exactly as stated, on every M in [25,000, 10⁶]: 0 failures.
- Every case's inequality has the form cM > α√M + β with c > 0, so each holds for all larger M. For case 1 the
  bound is convex in d, so checking d = 3 and d = √M/8 is enough.

**SLIP 3 (Lemma 8, "digits 0, 4, 8, 12, … and 0, 0, 8, 24, … (all < b here)").**
- The coefficients 4(n − 1) and 8·C(n − 1, 2) are not all < b. Only the first three positions are used. Their
  exactness needs the carry from the tail to be < 1 unit:
  - square: 4·Σ_{j≥1} (j + 2) b^(−j) ≈ 12/b;
  - cube: 8·Σ_{j≥1} C(j + 2, 2) b^(−j) ≈ 24/b;
  - both are < 1 for b > 50.
- The low end has no carry at positions 0–1.
- Statement verified for every b in [51, 100,001]: 99,951 bases, 0 failures.

**SLIP 4 (§5, "what the theorem says in words").**
- "In practice Q prime": in [25,000, 10⁶], 16,074 of the 36,820 M in 𝓔 (44 %) have v₂ = 1 and Q a product of two
  primes.
- "m = 2^(e+2)·P with e ≥ 3": 18 M in 𝓔 have v₂ = 5 and Q a product of two primes. These can exist only for
  M < 8⁶ = 262,144.
- Neither statement is part of the theorem.

**SLIP 5 (`check.py`).** Part D is labelled "Lemmas N3-N5", names that do not occur in PROOF.md (they are S, C, E).
`check.out` has a hand-added "exit 0" line.

**Remark, not a defect.** The density-0 claim for 𝓔 is marked as unproved and is not used.

## Re-derivations (by hand, every line)

**§0, family.** x³ = 8r³ = 8t + 16Mp = 4pm + 8t. For t = ±1, r is odd. The t = ±2 case is impossible for even M,
since an odd cube is odd and an even cube is ≡ 0 (mod 8).

**Lemma 5.**
- Σ digits = m(m + 1)/2 ≡ m/2 (mod m), and m/2 ≡ 2^(e−1) (mod 2^e) because d is odd.
- n is even (b is odd, the digits are even), so v₂(n²(n + 1)) = 2v₂(n).
- 2v₂(n) ≥ e would give 0 ≢ 2^(e−1), so 2v₂(n) = e − 1.

**Lemma N.**
- (i), high end: b^s ≡ 1 + sm + C(s,2)m² (mod m³).
- (i), low end: the purely periodic expansion argument, and the induction for b^(−s) ≡ 1 − sm + C(s+1,2)m², with
  C(−j−1, 2) = C(j+2, 2).
- (ii) and (iii): expanded term by term; both match. The F/m term is 2pk(k−1) + tk(k−1)/M, plus k(p/M + t/(2M²)),
  plus p/(4M²) + t/(8M³).

**Lemma P.**
- F(k₁) − F(k₂) ≡ 2te/M (mod m), because 4(q₁ − q₂) ≡ 0 (mod 4M = m).
- λ = 2eb/(Mm) = e(4M + 1)/(2M²).
- The floor argument is correct for both signs, including D₂ = b − 1.

**Walls and Lemma S.**
- q(k₁) − q(k₂) = e(t(S − 1) + p) = (e/D)·l·M, with l = D(t(S − 1) + p)/M ∈ ℤ.
- The e-dependent part of the ψ numerator: tS + t + p = lM/D + 2t, so it is te²/4 − elM/(2D) − te. Divided by M
  this gives t(e² − 4e)/(4M) − le/(2D).
- The second term gives −te/(4M²).
- l(e − e₀)/(2D) ∈ ℤ requires 2D | e − e₀, which is exactly the stated progression.
- The author's worry (step D with D even) does not arise. A step of D does break the identity: my NEG test fails
  in 308,116 of 617,874 cases, as it should.

**Lemma C.** For no collision, both ψ lie in [1 − λ(E), 1) (or in [0, λ(E))), because λ increases in e. Then
‖Θ‖ < λ(E). Also G = (E − e₀)(E + e₀ − 4).

**Lemma E.**
- G(E) = (E − 2)² − (e₀ − 2)², and one step adds 2D(2E − 2D − 4) < 4DE.
- For w ≥ 2: E′ = E − 2D ≥ 3 and |e₀ − 2| ≤ max(1, 2D − 2), so E < √M + 4D + 1.
- The interval [1/4 − E/(4M²), 1/4 + DE/M) gives ‖Θ‖ ≥ 0.2499 > 0.1554 ≥ λ(E) under M ≥ 400 and D ≤ √M/8.
- Constants checked: 1.55·4.0025/40 = 0.1551, and DE/M ≤ 0.19375.

**Lemma W.**
- Table rows: each wall set is one class mod σ as stated. For the union row, 1 − tp is odd, M/2 is odd, so the
  D = 2 walls are 1 − tp + M/2 + Mℤ.
- Interval count: 2|I| − 1 − 2Ē ≥ σ.
- |I| < (σ + 1)/2 + Ē ⟹ |I| ≤ σ/2 + Ē, for both parities of σ.
- **+6:** high-end digit j ↔ D(j − 1). The forced cube digits j = z₃ + 1 … u − 4 are positions k = z₃ … u − 5,
  that is u − 4 − z₃ ≥ u − 6 positions, since z₃ ≤ 2 (8b³ > m³). The range u − 4 comes from [C12]. I re-derived
  it:
  - |δ| < b^(−u) for both signs of a − c;
  - the cube moves by less than 4b^(−u);
  - the distance from the integers is ≥ 1/m³;
  - 4m³ < b⁴.
  I also tested it on 146 random real words with a < m: 0 mismatches. The 2 mismatches in that sample are both
  a = m, which C12 excludes and which is never a family digit.

**Lemma Q.**
- q(i₀ + jM/s) ≡ q(i₀) (mod M) when s² | M and s | 2ti₀ + p − t.
- W moves by 2t/s per step. For 4 values, the arc length is 6/s < 1/2.
- At most 2 floors if the arc does not wrap, at most 3 ({m − 1, m}, {0}) if it does.

**Lemma 7.** The cube map on (ℤ/2M)^× is injective iff 3 ∤ φ(2M).

**Theorem M, cases 1–4 and the parity.**
- Case 1 at d = 3 and d = √M/8: M/3 + 2√M + 32 and 11√M + 8, both < 0.8M.
- Parity of p_{m−2}: p = 4M² − 6M + 3.
- p + p′ = 4M² − 6Mr + 3r², which is odd.

**Corollary.**
- n²(n + 1) ≡ 0 (mod P).
- a ≡ c (mod P) with t_a = t_c forces r_a ≡ r_c (mod 4P).
- a ≡ c (mod P) with t_a = −t_c gives 1 ≡ −1 (mod P).
- The u-range has length ≤ 0.2M + 2√M + 15.8 < P.

## Experiments

All exact, standard library, my own code in `check2/` (`lib2.py`). The digits are computed from the definitions:
- high end: long division;
- low end: b-adic iteration;
- the cube digit at any integer position: D(k) = ⌊b·{b^k x³/m³}⌋ with b^k mod m³, and ψ(k) = (b^(k+1)x³ mod m³)/m³.

That formula was itself checked against long division and the b-adic iteration: 24,000 positions, 0 mismatches
(`t0.py`). No normal form, no author code.

| id | what | range | result |
|---|---|---|---|
| T | **Theorem M directly.** Family by brute force, J, K of every family digit, every ordered end-passing pair, every word, the full digit-sum congruence, full niceness test (`exp_thm.py`, `thm_*.out`) | every b ≡ 1 mod 4, b mod 5 ≠ 1, 11 ≤ b ≤ 100,001: 19,998 bases | 170,164 family digits; 3,609 end-passing pairs; 3,394,989 end-passing words; 117 words pass the digit sum; **0 nice**. No word passes the digit sum when v₂(m) is even. For b ≥ 1,601: 406 end-passing pairs with v₂(m) odd ≥ 3, all in 𝓔 (threshold dropped), all with the predicted parity and t = ±1, all M = 2P (354 distinct M); 397 contain m − 2, 9 are ω–ω pairs. **The author's 92 for 1,601–20,001 is reproduced exactly.** The 42 shape violations are all at b ≤ 345 (M < 400, outside the lemmas). F(m) equals the dialogue's description (x³ = Pm + τ, τ ∈ {±8, ±16}, 4 \| P, gcd(x², m) = 4) for every b ≤ 3,000. |
| S | **Lemmas P, S, C, E from ψ and D themselves** (`exp_walls.py`): q-shift, sweep identity, Lemma P's implication, the collision at e₀ or E, (★), the E and G bounds | b 1,601–40,001; every family digit with t = ±1; **every divisor D of M** (not only small); 1,682,042 walls; 11.8 M (e, wall) identity tests | **0 failures.** Collision rate when D > √M/8 (outside Lemma E): 373,126 of 1,256,676 walls have no collision, as expected. Lemma C's implication itself (‖Θ‖ ≥ λ ⇒ collision) has 0 counterexamples even for large D. NEG (step D instead of 2D): 308,116 of 617,874 fail, so the 2D is needed and used. |
| W | **Lemma W on arbitrary windows.** Longest run of distinct D(k) on k ∈ [−2M, 2M], plus a random far window of 4M, against σ/2 + √M + 4D + 1 and against σ/2 + Ē, every applicable row; J, K against the D = 1 consequences; K − 6 ≤ window (`exp_misc.py W`) | every b ≡ 1 mod 4, 1,601–20,001: 30,830 digits, 93,503 (digit, row) tests | **0 failures.** Max (window − σ/2)/√M = 0.355 (b = 12,713, D = 7). The lemma allows ≥ 1. |
| Q | **Lemma Q.** Windows < 4M/s (`exp_Q.py`, plus 534 tests inside W) | M = s²k, s ∈ {13 … 61}, M ≤ 60,000: 2,462 digits | **0 failures.** Max window/(4M/s) = 0.496. |
| 8 | **Lemma 8** | every b in 51–100,001 | 0 failures |
| 7 | **Corollary 1** (M even ⇒ no t = ±2), **Lemma 7**, **Lemma 5** (exhaustive over even residues, b ≤ 3,000), **the M = 2P corollary** (6 roots, exactly 3 with p odd, m − 2 among them, one per complementary pair, all distinct mod P) | 4 \| m, b ≤ 40,001 | 0 failures. 3,375 Lemma-7 bases; 2,762 residues; 330 M = 2P bases. Digit-sum-passing u per pair is ≤ 2 in every pair with M = 2P (one pair at b = 73, M = 18, has 8; 9 is not prime). |
| D | **Density of 𝓔** with an independent sieve | M ∈ [25,000, 10⁶] | **36,820 of 975,001 = 3.78 %**, of which 19,997 are M = 2P. The author's numbers are reproduced. By (v₂, ω(Q)): (1,1) 19,997; (1,2) 16,074; (5,1) 85; (5,2) 18; (7,1) 467; (9,1) 139; (11,1) 40. |
| A | **The author's `check.py`**, rerun unchanged (04:46–04:48 UTC) | — | Output identical to `check.out` except timings and the hand-added final "exit 0" line. ALL PASS. |

## What I did not check

- **The [C12] computation for words with a digit outside F(m)** (not needed for Theorem M). I did not re-run C12's
  `halfblock.c`.
- **Lemmas 1, 2, 4, 6 of the dialogue.** They are not used. The Step 2 gap in Lemma 6 is real as described: it is
  an equidistribution claim. It is irrelevant to Theorem M.
- **The density-0 argument for 𝓔** (unproved, not used).
- **The kill-test and the R1/R2 re-checks in `KILLTEST.md`**: not re-run.
- **Windows beyond [−2M, 2M]** plus one random window per digit. D(k) has period m², so Lemma W "for every I" was
  sampled, not exhausted; the written proof covers it.
- **Process deviations.** One step ran three single-threaded processes in parallel (the W test on 6,000–20,001),
  not one at a time. Rerunning `check.py` refreshed `__pycache__/` in `XII2/`; no other file outside `check2/`
  and this report was written, except the one-line PLAN.md entry.
