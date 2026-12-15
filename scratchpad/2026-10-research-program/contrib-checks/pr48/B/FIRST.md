# PR 48 (ternary-ends), referee B: before reading the proof

Written after reading only the statement (PROOF.md head) and the cited foundations (XII2 §0, XII5 §0–1, XII8 §0–1).

## Statement in my words

For every integer e ≥ 16, put m = 3^e, b = m + 1. There is no integer n whose base-b digit string is
[a]^u [c]^v (u, v ≥ 1, a ≠ c, a ≠ 0, digits in [0, m]) such that the base-b digits of n² and n³ together are
0, 1, …, m each exactly once. Split: e ≥ 19 by the written argument (§§1–5), e ∈ {16, 17, 18} by exhaustive
computation (§6). By [C12] any such n has u + v = L = ⌈b/5⌉, u ≤ K(a), v ≤ J(c).

## What would refute it

A single (e ≥ 16, a, c, u, v) giving a nice word. For the written part: any step whose
inequality fails at some e ≥ 19, or a residue set (§4 table / local test) that misses a case.

## Elementary necessary condition (mine, used as prefilter and for intuition)

b ≡ 1 (mod m), so N ≡ digit sum (mod m). Digits 0..m once each sum to m(m+1)/2 ≡ 0 (mod m) since m is odd.
So n²(n + 1) ≡ 0 (mod 3^e), and n ≡ u·a + v·c (mod m). As gcd(n, n+1) = 1: 3^⌈e/2⌉ | n or 3^e | n + 1.

## Small exact tests planned

- Full exact search (all a ≠ c, a ≠ 0, all splits u + v = L — and also, at the smallest e, all u + v giving the right
  total length) for e = 1 … as far as cheap: expect the positive control 69 = [6][9] in base 10 (e = 2).
- Positive controls of the assignment: J(x) = m/9 + 1 at x = 2m/3 ± 3 for e = 7 … 12, exact b-adic digits.
- Intermediate claims (units have short ends; both run digits have v₃ = 1; the mod-9 mismatch of the quotients;
  residue table of §4; local test tables) at the largest e I can afford, by direct digit computation.

## Where I expect weakness

- Dividing a centre/wall congruence by 27 or 3^k: the inverse of a coefficient mod 3^(e−k) exists only if the
  coefficient is prime to 3; a hidden factor 3 would lose information or make a step false.
- XII8 Lemmas 1–3 are stated for m = G·M, M prime; (a),(b),(d) and Lemma 2 never use primality, Lemma 3(c) needs
  only G | Y_f. Corollary 4′ (the exponential-sum bound) does use M prime: if the contribution uses anything
  past Lemma 3 it is uncovered.
- The digit-sum argument: whether the mod-9 mismatch is derived from n²(n+1) ≡ 0 (mod 3^e) correctly, including
  the case 3^e | n + 1.
- Uniformity in e: constants like .0888m + m/9 + 4 < m/5 need m large; lower-order terms (+4, +7, √m) must be checked
  at e = 19 exactly.
- Positive controls: a long low end at x = 2m/3 ± 3 (v₃(x) = 1) must be excluded by the other run, not by length.
