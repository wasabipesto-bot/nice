**VERDICT: PROVED WITH A NARROWER STATEMENT.** Theorem 7 holds as the source states it (p = b − 1 prime). Theorem 8 holds as stated (the skeleton 1 − 2X^d + X^s, and 1 − X^s, with a bounded number of corrections pH + p²T of polynomially bounded coefficients, every odd K): D(n) ≤ (0.76 + o(1))·b, after three gaps in the proof of Lemma 2 are filled (§2). The broader summary "O(1) arithmetic square lanes + O(1) genuinely quadratic cube lanes ⇒ D ≤ 0.76b" is **false at the level of words** when b − 1 is composite and "genuinely quadratic" only means "quadratic coefficient ≠ 0 mod p" (counterexample §2.5). It is proved only under Lemma 2's additive-order hypothesis.

# Theorems 7–8 (mixed-lane cap 0.76): referee report

Written 2026-12-22 06:41 UTC by an independent referee (no subagents). Source: `ADVISOR/2026-12-22-wall.astra63-3.txt`
§§1–4 (Lemma 1, Theorem 7, §3.1 carry formula, Lemma 2, Theorem 8). Definitions: `DAN12/README.md`, `C6A/PROOF.md`
§§1–2, `EXPERIMENTS.md` C6M.1. Code and outputs: `WALL/nogo/t78.py` → `t78b.out` (K = 13, 15, 17, 19), `t78c.out`
(K = 21), `word_counterexample.py` → `.out`. The files `ADVISOR/2026-12-22-wall.md` and
`ADVISOR/2026-12-22-wall-tests/` were not read before this report was written.

## 1. The statements

Notation: b = 2^K, p = b − 1, L = ⌊(b + 3)/5⌋, D(n) = number of distinct base-b digit values of n² and n³ together;
e_p(x) = e^{2πix/p}. A *lane* is a set of consecutive digit positions of one power.

- **Arithmetic lane:** the labels (taken in ℤ/p) on the lane are V + tA mod p, t = 0, 1, …, (one AP mod p).
- **Quadratic lane (prime p):** labels Q(t) = at² + ct + d mod p for t in an interval of ≤ p integers, a ≢ 0.
- **Genuinely quadratic (composite p, Lemma 2):** a cube stretch whose digits are the base-b expansion of U/p³
  (§2.2); writing U ≡ A + pV + p²W, the stretch's quadratic coefficient is A/2; *genuine* means: for every fixed
  integer vector (k₀, …, k_C) the additive order of A·(k₀ + Σ k_i h_i) mod p tends to infinity whenever
  k₀ + Σ k_i h_i ≢ 0 (h_i: the multipliers describing the square's label set). "A ≢ 0 mod p" is **not** enough.

**Theorem 7 (as proved).** Let p be an odd prime and C fixed. A word of p + 1 letters in ℤ/p is partitioned, up to o(p)
positions, into at most C arithmetic lanes holding (1 − θ)p + o(p) positions and at most C quadratic lanes holding
θp + o(p) positions. Then the number of distinct letters is ≤ (1 − θ(1 − θ))p + o(p), the o(p) uniform in the lanes'
parameters (it is O_C(√p (log p)^{C+1}) plus the exceptions). With θ = 3/5 (the cube's share): 19/25 = 0.76.

**Theorem 8 (as proved).** Let K → ∞ through odd integers and n = U(b)/p ∈ I_b with
U(X) = (1 − 2X^d + X^s) + pH(X) + p²T(X), 0 < d < s, s = L + O(1), H, T with a bounded number of monomials and
coefficients of size b^{O(1)} (the case "1 − X^s + corrections" likewise). Then D(n) ≤ (0.76 + o(1))·b; more
precisely D(n) ≤ 0.6b + 0.4·|S| + o(b), S the set of digit values of n².

**Not vacuous:** the statement needs members that are roots; the source's Test G member (s = L − 1, d = ⌊2s/5⌋,
high term b^{L−1} or ⌈b^{1/3}⌉b^{L−1}) is a root for every odd K tested (13–21), and the C6M roots (C6M.1,
U = (pH + 1)X^E + (pτ − 1)) are members of the "1 − X^s" variant whenever 2^K − 1 is prime.

**Is 0.76 derived or fitted?** Derived: 0.76 = 1 − θ(1 − θ) at θ = 3/5, i.e. 0.6 + 0.4·0.4 with |S| ≤ 2L ≈ 0.4b. The
measured plateau of sparse rational roots (C6M: 0.75098, 0.75279, 0.75273 at K = 13, 17, 19; C6C.2 limit 847/1125 =
0.75289) is below the cap by 0.007; that residue (collisions inside the cube) is **not** derived by Theorems 7–8.
So "explains the 0.75 plateau" is right only as "caps it at 0.76".

## 2. The proof, checked

### 2.1 Lemma 1 and Theorem 7 (prime p): correct

1_{AP} with unit step has Fourier ℓ¹ mass O(log p) (the step permutes frequencies) ✓; 1_S = 1 − ∏(1 − 1_{S_i}) and the
normalised ℓ¹ norm is submultiplicative under pointwise products ✓ → O_C((log p)^C). Incomplete quadratic Gauss sum
|Σ_{t∈I} e_p(hQ(t))| ≤ √p(1 + log p) for h ≢ 0, |I| ≤ p ✓ (completion; p prime so ha ≢ 0). Expanding gives Lemma 1 ✓.
Theorem 7: quadratic positions landing in S number sθb + o(b), s = |S|/b ≤ 1 − θ + o(1); new letters ≤ θb(1 − s);
D/b ≤ s + θ − sθ, increasing in s ✓. No gap. (Lanes of length > p wrap; split them, still bounded in number.)

### 2.2 The exact carry formulas (§3.1): correct, and verified on 4.5 million digits

Residue of b^tU mod p³ = A + p·v_t + p²·z_t with v_t = (V + tA) mod p, z_t = (W + tV + C(t,2)A + ⌊(V + tA)/p⌋) mod p
(from (1 + p)^t ≡ 1 + tp + C(t,2)p²) ✓. Next digit ⌊(p + 1)(A + pv + p²z)/p³⌋ = z + ⌊z/p + (p+1)v/p² + (p+1)A/p³⌋; the
floor is 0 or 1 because the bracket is ≤ 2 − 1/p² − 1/p³ ✓. Square: d = w + 1[w ≥ p − A], w = (V + tA) mod p ✓.
**Index convention (filled):** for n^e = U^e(b)/p^e and consecutive exponents e_low < e_top of U^e, the digit at
position j is the formula with t = e_top − 1 − j and hi := Σ_{k ≥ e_top} c_k b^{k−e_top} mod p^e, valid for
e_low + O(1) < j < e_top (no shift by e). Low-part perturbation: |lo|/(b^j p^e) < p^{−e} once j − e_low exceeds a constant
(coefficients b^{O(1)}); it can change the floor only when hi·b^t ≡ 0 mod p^e, which needs A ≡ 0 — excluded for every
stretch of Theorem 8 (A is a nonzero bounded integer) ✓. **Numerically:** 0 mismatches between this formula and the
true digits on every macroscopic stretch of 33 members, K = 13–21 (cube: 4,680 … 1,258,215 positions per member;
square likewise; 10 positions excluded at the top of a stretch, 16 at the bottom).

### 2.3 Lemma 2 (composite p): proved after three repairs

The source's sketch: e_p(kz_t) = e(kX_t)·e(−k(v_t + A/p)/p²) with X_t a real quadratic ✓ (re-derived:
X_t ≡ z_t/p + v_t/p² + A/p³ mod 1); the second factor is of bounded variation in v_t/p ✓.

- **Gap G1 (wrong as stated, conclusion true).** "Completion over periods of length r, allowing an arbitrary real
  linear term, gives |Σ e(kX_t + γt)| ≪ (M/r + 1)√r log 2r": completion does not apply with a non-periodic e(γt).
  **Repair:** Weyl differencing removes γ: |Σ_{t<M} e(αt² + βt)|² ≤ M + 2Σ_{0<h<M} min(M, 1/(2‖2αh‖)), and with
  2α = kA/p of additive order r this is ≪ M + M²/r + (M + r) log r. So the sum is o(M) when r → ∞ and r ≤ p, M = Θ(p).
- **Gap G2 (approximation of Boolean combinations).** "Upper and lower polynomial approximation" of a product of
  interval indicators in the correlated variables h₁z/p, …, h_Cz/p is not immediate (products of minorants are not
  minorants). **Repair:** partition ℤ/p into the ≤ 2^C cells cut out by the conditions h_iz ∈ J_i (complements of
  cyclic intervals are cyclic intervals); bound each cell above by the product of Beurling–Selberg majorants
  (degree N, uniformly bounded, mean excess O(1/N) per factor under uniform z), and below by
  1 − Σ_{other cells} (majorants). All frequencies are k₀ + Σk_ih_i with |k_i| ≤ N; zero frequencies (including
  nontrivial combinations ≡ 0) are kept on both sides, so the comparison is with "z uniform, v_t actual" ✓.
- **Gap G3 (the carry cut couples z and v).** The cut z ≥ p − v − O(1) is handled by N strips in v/p, each a
  rectangle up to a boundary set of (empirical) mass O(1/N)·M + o(M); the v-strip indicators are approximated by
  trigonometric polynomials in v_t/p = frac((V + tA)/p), whose phases are linear in t (absorbed in β, G1), and the
  mass near strip ends is o(M) because A has additive order → ∞ ✓.
With these, for each fixed ε: |#{t < M : d_t ∈ S} − M|S|/b| ≤ εM + o(M). Proved.

Regime 2 (all odd K, fixed bounded A ≢ 0, h_i ∈ {±1, ±3^{−1}}): 3·(k₀ + Σk_ih_i) is a bounded integer m′, nonzero
when the frequency is nonzero; additive order of A·m′/3 ≥ p/|Am′| → ∞ ✓. Regime 1 (prime K, A a unit): every prime
factor of 2^K − 1 is ≡ 1 mod 2K, so ≥ 2K + 1 ✓ (not used by Theorem 8).

### 2.4 Theorem 8: correct

Partial sums: u² (2d < s): 1, −3, 1, 3, −1 ✓; (2d > s): 1, −3, −1, 3, −1 ✓; coincidences merge terms ✓. u³ coefficients
1, −6, 12, −8 (3d), 3, −12, 12, 3, −6, 1 (3s): every coefficient except those at 0, 3d, 3s is ≡ 0 mod 3, so every
proper partial sum is ≡ 1 or 2 mod 3, nonzero and bounded ✓ (also under coincidences, since 3s is the unique top
exponent). Corrections pH + p²T leave partial sums mod p unchanged and add boundedly many breakpoints ✓. Square steps
±1, ±3 are units iff 3 ∤ 2^K − 1 iff K odd ✓; the square label set (lanes with the carry cut, plus O(1) labels near
breakpoints) is a bounded Boolean combination of conditions h·d mod p ∈ J, h ∈ {±1, ±3^{−1}} ✓. Stretches shorter than
εb contribute ≤ (number of breakpoints)·εb ✓. Then D ≤ |S| + Σ_stretches (M − M|S|/b) + o(b) = 0.6b + 0.4|S| + o(b)
≤ 0.76b + o(b) ✓.

### 2.5 Trying to break it

- **Composite p, "genuinely quadratic" read as "a ≢ 0 mod p": FALSE at word level.** p = 3q, q prime; arithmetic
  lanes 1 + 3t and 2 + 3t (t < q), quadratic lanes 3t² and 3νt² (1 ≤ t ≤ (q−1)/2, ν a non-residue mod q), plus one
  position for 0: all p letters distinct, θ = 1/3, against the claimed bound 7/9 (`word_counterexample.out`: p = 303,
  3,027, 30,021, D = p each time). Same with 5 | p and θ = 3/5. Whether actual roots realise such lanes is not known;
  Theorems 7 and 8 avoid it (prime p; bounded nonzero A).
- **Block-reset roots (C6A, C6B) escape the hypothesis, as they must.** Their U has s + 3 monomials with
  s = ⌊F/m⌋ ≈ p/(5m), m = μ2^j, m³ ≈ b: about b^{2/3} monomials, so the cube's quadratic stretches have length m ≈ b^{1/3}
  ≪ √p, where Lemma 1/2's error √p log p per stretch exceeds the stretch, and their number makes the summed error
  ≫ b. They reach 0.7578·b (C6A, k = 27, exact) and ≥ 0.9b − o(b) (C6B.1), above 0.76, which would contradict
  Theorem 8 if they were in its class; they are not (unbounded number of corrections). Consistent.
- **The C6M roots are in the class** (bounded corrections, coefficients ≤ b^{O(1)}) and sit at 0.751–0.753 < 0.76 ✓.

## 3. Numerical checks (own code, M4, gmpy2 for the products; `t78.py`)

Members per K ∈ {13, 15, 17, 19, 21}: the source's Test G member; Test F (repunit + (L+1)/2, K ≡ 1 mod 4); three
skeleton members 1 − 2X^d + X^s with random d/s ∈ (1/6, 5/6) and random corrections pH + p²T; two "1 − X^s" members
with random corrections; the C6M root at K = 13, 17, 19 (rebuilt from the formula of C6M.1; D reproduced exactly:
0.75098·b = 6,152; 0.75279·b = 98,670; 0.75273·b = 394,647). 33 members, all roots.

| quantity | result |
|---|---|
| max D/b over the 33 members | 0.75279 (C6M, K = 17); non-C6M members ≤ 0.6899 |
| D/b against the member's cap 0.6 + 0.4·\|S\|/b | below it for all 33; closest C6M (0.7527 vs 0.7600) |
| carry formula vs true digits | 0 mismatches (all stretches, all members, square and cube) |
| cross-lane law, all cube positions of a member: in-S count vs M·\|S\|/b | largest relative deviation per K: 4.3 % (K = 13), 2.0 % (15), 1.9 % (17), 0.34 % (19), 0.28 % (21) |
| worst single stretch \|fraction − \|S\|/b\| | K = 13: ≤ 0.079; 15: ≤ 0.025; 17: ≤ 0.071; 19: ≤ 0.009; 21: ≤ 0.004 |

228 cube stretches measured. Deviations larger than 3 binomial sd occur on 4 stretches (−5.9 sd on a stretch of 1,306
positions, A = +1, K = 17; −4.7 sd, A = −1, K = 17; +3.5 and +3.3 sd) — all on stretches with |A| ≤ 7 that are short
relative to p, where the quadratic phase A·t²/(2p) turns only a few times; this is the finite-size regime, not a
violation of an o(M) statement. Test F's square counts (|S| = 3,275; 52,427 at K = 13, 17) match the source's
prediction F1.

## 4. Not checked

- Theorem 9 (bounded-sparsity cap along prime K) and its gap lemma; the §8 vertex-character compatibility condition;
  the claim in the summary table that a non-reset construction above 0.90 is unknown (a statement about the source).
- No rate for the o(b): the theorems give no finite-K bound, so nothing at any fixed K follows from them.
- K = 23 was not run (not needed for any conclusion).

## 5. Comparison with the consultation log (read after §§1–4 and the tests were written)

`ADVISOR/2026-12-22-wall.md` and `ADVISOR/2026-12-22-wall-tests/t4a–c.out` read at 06:43 UTC. Agreement on every
shared number: Test G member D/b = 0.5812 (K = 13), Test F D/b = 0.6859 / 0.6893 and square labels 3,275 / 52,427
(K = 13, 17), partial sums 1, −5, 7, 10, 2, −10, 2, 5, −1 and 1, −3, 1, 3, −1, stretch shares within a few hundredths
at K = 13 shrinking with K. Disagreements:
(1) The log reads Lemma 2 as "standard completion of quadratic sums"; the completion step with an arbitrary real
linear term is wrong as written (G1), repaired here by Weyl differencing; G2 and G3 were not noted there.
(2) The log accepts Theorem 7 "given the lemma" in the general wording "O(1) quadratic + O(1) arithmetic lanes";
for composite b − 1 with "genuinely quadratic" read as "coefficient ≠ 0 mod p" that wording is false at word level
(§2.5); it stands for prime p and under Lemma 2's additive-order hypothesis.
(3) The log calls Theorems 7–9 "a proved explanation of the 0.75 plateau"; what is proved is a cap of 0.76; the
plateau's actual value (0.7529, 0.007 below the cap) is not derived. Theorem 9 is unchecked in both.
(4) The log did not run the carry-formula reconstruction (G2 of the source); here it was run: 0 mismatches.
