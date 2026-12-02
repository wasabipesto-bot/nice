# Conjecture 6 (weak form): a proof plan

Director's sketch, 2026-12-02. Not a proof. The prover's job (`BRIEF-PROVER.md`) is to turn it into one or to find
where it breaks.

## Statement

Dan Stoyell's conjecture 6 (his `Statements.lean` at `7eb2feab`, `conj6`):

    ∃ θ > 1 − 1/e, ∃ B, ∀ b ≥ B, Admissible b → ∃ n ∈ I b, θ·b ≤ distinctLetters b n

`I b` = roots n with ℓ(n²) + ℓ(n³) = b (digit counts in base b); `distinctLetters b n` = number of distinct digit
values among the digits of n² and n³ together; `Admissible b` = b mod 5 ≠ 1 and b mod 4 ≠ 3. A uniformly random
root has (1 − 1/e)b distinct values on average, so the claim is a constant-factor gain over random, in every large
base. (His constructive form, `conj6constructive`, asks for a polynomial-time program reaching 3b/4 for b = 2ᵏ: not
addressed here.)

**Target theorem.** There are θ > 1 − 1/e and B such that for every b ≥ B with b mod 5 ≠ 1 there is n with
ℓ(n²) + ℓ(n³) = b and at least θb distinct digit values among the digits of n² and n³. (Stronger than `conj6`: the
condition mod 4 is not needed.) Expected value of θ from this method: about 0.638 uniformly in b, more when
gcd(b, 6) = 1.

## Idea

Write L = ⌊(b+3)/5⌋ (the number of digits of a root), s ≈ L/2, n = x·bˢ + a with 0 ≤ a < bˢ.

1. **Low digits are controlled exactly, digit by digit.** For k ≥ 1, if a′ = n mod bᵏ and d is digit k of n, then
   digit k of n² is (c₂ + 2a₀d) mod b and digit k of n³ is (c₃ + 3a₀²d) mod b, where a₀ = n mod b and c₂, c₃ depend
   only on a′. Take a₀ = b − 1 (so digit 0 of n² is 1 and of n³ is b − 1). As d runs over 0…b−1 the square's digit
   takes each value of a coset of gcd(2, b)·ℤ/b exactly gcd(2, b) times, the cube's digit each value of a coset of
   gcd(3, b)·ℤ/b exactly gcd(3, b) times, and the two digits coincide for at most gcd(5, b) values of d
   ((2a₀ − 3a₀²)d ≡ const, 2a₀ − 3a₀² ≡ −5). So if U is the set of values already used (|U| = 2k), the number of d
   for which both new digits are new and different is at least b − 2|U| − 3|U| − 5 = b − 10k − 5. Hence a greedy
   choice gives a with **the low s digits of a² and a³ all distinct, 2s values**, for every s ≤ b/10 − 1, and with
   at least ηb choices at each step if s ≤ (1 − η)b/10. (For gcd(b, 6) = 1 the bound is b − 4k − 5 and s can go
   almost to L; that only improves θ.)

2. **The other b − 2s digits are free and should be jointly equidistributed as x varies.** For fixed a, the digits
   of n² at positions ≥ s and of n³ at positions ≥ s are digits of the polynomials
   n² = x²b²ˢ + 2a·x·bˢ + a², n³ = x³b³ˢ + 3a·x²b²ˢ + 3a²·x·bˢ + a³ in x, where x runs over an interval of length
   X ≥ b^(L−s−2) (those x for which n ∈ I_b). X is exponentially large in b, so any power saving X^(−c) in an
   exponential sum beats every polynomial-in-b loss.

3. **Bonferroni.** Let S be the 2s controlled values, c_v the number of uncontrolled "good" positions (see 5) whose
   digit is v. Then distinct ≥ |S| + Σ_{v∉S} 1[c_v ≥ 1] ≥ |S| + Σ_{v∉S} (c_v − C(c_v,2) + C(c_v,3) − C(c_v,4)).
   Averaging over x, E C(c_v, j) = Σ over j-sets of good positions of P(all j digits equal v). If every such
   probability is b^(−j)(1 + o(1)) uniformly (j ≤ 4), then with u = (b − 2s)/b → 0.8:
   E distinct ≥ b·(1 − u + u² − u³/2 + u⁴/6 − u⁵/24) − o(b) = 0.6386·b − o(b) > 0.6321·b.
   So some x does at least as well. (Margin 0.0065·b: every loss must be o(b) or a small explicit constant times b.
   Order 6 gives 0.6405; refining step 1 for 6 | b gives |S| = 2b/9 and 0.641.)

4. **Equidistribution of j ≤ 4 digits.** A joint digit event at positions of n² and n³ is detected by exponential
   sums Σ_x e(P(x)) with P(x) = α₃x³ + α₂x² + α₁x,
   α₃ = b³ˢE₃, α₂ = b²ˢ(E₂ + 3aE₃), α₁ = bˢ(2aE₂ + 3a²E₃),
   E₂ = N₂/b^(I₂+1), E₃ = N₃/b^(I₃+1), where I₂, I₃ are (top) positions in n², n³ and N₂, N₃ are integers of size
   b^O(1), not both zero. (Adjacent or close positions must be grouped into windows so that N ≠ 0: choose the
   grouping scale by pigeonhole among G, G², …, so that windows are short compared with the gaps between them.)
   By Weyl's inequality in its major-arc form for degree ≤ 3 (if |Σ_{x≤X} e(P(x))| ≥ X/Q then there is q ≤ Q^C with
   ‖qα_j‖ ≤ Q^C·X^(−j) for j = 1, 2, 3), it suffices that the coefficient vector is never "major" for Q = b^C.
   - N₃ ≠ 0 and 3s + C′ < I₃ + 1 < ℓ(n³) − C′: α₃ = N₃/b^(I₃+1−3s) is a rational with denominator a large power of
     b, far from every rational of denominator ≤ Q^C at scale X^(−3). Fine.
   - N₃ = 0, N₂ ≠ 0 and 2s + C′ < I₂ + 1 < ℓ(n²) − C′: the same through α₂.
   - Lower positions (the leading coefficients become integers or have small denominators): the decision passes to
     α₂ and α₁, which contain a and a². E.g. for positions in [s, 2s) of both powers, n² ≡ a² + 2a·x·bˢ and
     n³ ≡ a³ + 3a²·x·bˢ (mod b²ˢ): the two digit strings are those of y and of (3a/2)·y, perfectly correlated if
     a ≡ 2/3 modulo a power of b. So **a must be generic**: for every bounded (q, N₂, N₃) and every pair of levels,
     q·a·(2N₂b^(M−m₁) + 3aN₃b^(M−m₁′)) ≢ 0 (mod b^M) (and the analogous inequalities at scale 1/X, 1/X² when the
     period is longer than X). Each such condition excludes a set of a of density b^(−M+O(1)).

5. **Making a generic and greedy at once.** The greedy tree of step 1 has density about e^(−cb) among all a, so
   conditions at small levels M could in principle exclude all of it. Remedy: choose the lowest M₁ = K·b/ln b digits
   of a freely (generic, no distinctness asked; this gives up 2M₁ = o(b) controlled digits) and run the greedy only
   above M₁. Conditions at levels M ≤ M₁ then exclude a fraction b^(−M+O(1)) of the free prefixes, summable from
   M₀ = O(1) on; conditions at levels M > M₁ exclude at most b^(O(1)−M)·η^(−s) ≤ e^(−Kb+cb) of the tree. Positions
   within O(1) of the regime boundaries (the lowest uncontrolled positions s … s+M₀, the top O(1) positions of each
   power, and wherever a denominator is a small power of b) are declared **bad positions** and simply not counted:
   O(1) of them, or at worst o(b).

## What the probe shows (`probe.py`, `probe.out`)

Random greedy a with s = ⌊L/2⌋, random free part, 2,000 samples: mean distinct = 0.649b, 0.649b, 0.643b, 0.642b,
0.642b, 0.638b at b = 20, 30, 40, 50, 60, 64, against the formula's 0.648, 0.645, 0.644, 0.643, 0.643, 0.642 and
random roots' 0.633–0.635. With s as large as the greedy reaches (L − 2 in every case tried, also at b = 60):
0.659b–0.663b at b = 49, 60, 64, 85, on the formula. So no hidden correlation shows at these sizes, and the
worst-case bound of step 1 is far from tight.

## Where it could break

- The major-arc form of Weyl's inequality for cubics with the uniformity needed (q and the approximations in terms
  of Q only): cite precisely (Baker, *Diophantine Inequalities*, Thm 5.1 / Lemma 4.3 style; Green–Tao "The
  quantitative behaviour of polynomial orbits on nilmanifolds" Prop. 4.3; Vaughan, *The Hardy–Littlewood method*,
  Lemma 2.4 with a major-arc complement). The hypothesis ranges must hold with X = b^F, Q = b^C.
- From exponential sums to digit probabilities with relative error o(1) at probability b^(−4): needs smoothing with
  trigonometric polynomials of degree b^O(1) and an honest count of the terms, including the window grouping.
- The x-interval: n ∈ I_b is an interval of n; its intersection with n ≡ a (mod bˢ) is an interval of x of length
  ≥ b^(L−s−2). Digit positions near the top of n² and n³ are not equidistributed (leading digits): bad positions.
- The case analysis of step 4 must be exhaustive: every (I₂, I₃, N₂, N₃) not involving a bad position must be
  shown minor, under explicit genericity conditions on a, and the excluded a must be counted against the tree.
- Small primes: b even makes 2a₀d two-to-one, 3 | b makes 3a₀²d three-to-one; 5 | b gives up to 5 coincidences.
  The lowest uncontrolled digit of n² (position s) takes only half the values when b is even: a bad position.
- The margin is 0.0065·b at s = b/10 with order-4 Bonferroni. If the losses cannot be kept below it, go to order 6
  or refine step 1.
