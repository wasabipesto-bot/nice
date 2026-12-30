**(Y0).** Let b = P·R with gcd(P, R) = 1, P ≥ 3, L = ⌊(b+3)/5⌋, s = ⌊L/2⌋. Is there an integer η prime to P such that, with
y = R^s·η, the s lowest base-b digits of y² and the s lowest base-b digits of y³ are 2s pairwise distinct nonzero digits?
Wanted: infinitely many b with P < b^(1/6) (e.g. P = 3, b = 3R, 3 ∤ R). Known: true for b = 2P, P prime ≥ 5 (Lemma G);
found by computer at every base where a search finished (P = 3 up to b = 7872, §4 (c), (d)).

# FIRST (referee A, pull request 272), written before reading the notes' proof section and the Lean sources

Read so far: the brief, the assignments, W3/C4-AP §1.1 and §§2.2–2.3, C4.36 §§1, 2, 7, 8, the entries C4.36, C4.67,
C4.68, and the first 45 lines of the notes (the count, the table, the three end statements in words).

## The statements, from the record, with every quantifier

1. **Count (C4.36 §1 / §7).** For p prime, R > 0, gcd(p, R) = 1, b = pR, s ≥ 1: let G_s = {η : 0 ≤ η < p^s, p ∤ η,
   the 2s digits ⌊(R^sη)^2/b^j⌋ mod b and ⌊(R^sη)^3/b^j⌋ mod b (0 ≤ j < s) are pairwise distinct and nonzero}.
   Claim: 5p^(s−1) ≤ 8·4^s·|G_s| under the arithmetic hypotheses (8s ≤ b, 100·coeff(n,4) ≤ log p, a row).
   Expected route: ν_s1 (the unnormalised weighted mass of C4.67, denominator p^(s−1), a₀ = 2) ≥ 5/8 from pull
   request 270; each root index carries weight ≤ 4^s (Bins.falling: p^k ≤ 2^k·(m)_k for m ≥ p − 1, k ≤ ⌊p/2⌋; bin
   counts summing to 2s), zero off the retained set; so ≥ 5p^(s−1)/(8·4^s) retained indices a < p^(s−1); then
   a ↦ η = v_s·(2 + pa) mod p^s is injective into units and lands in G_s.
2. **(Y0) at the pinned depth.** s = ⌊⌊(b+3)/5⌋/2⌋ needs 1 ≤ s and 8s ≤ b (true for b ≥ 8; to check every b in
   [8, 10000]); 5/(8·4^s) ≥ 1/(2·9^s) ⟺ 5·9^s ≥ 4·4^s; nonemptiness of G_s from a positive lower bound.
3. **(Y0) infinitely often with P < b^(1/6).** P = p, R = p^6 + 1: gcd = 1, b = p^7 + p, p^6 < b, R² = p^12 + 2p^6 + 1 ≤
   p^15. For every B a prime p > max(B, exp(100·coeff(800,4))). Then b > B, so infinitely many b. P < b^(1/6) ⟺ P^6 < b.

## What would refute or weaken it

- A path word that is not the actual digit string of (R^sη)^e: wrong order of letters (square/cube interleaving),
  wrong inverse (v_s not ≡ R^(−s) mod p^s), wrong root (y ≡ 2 mod p vs 2 + pa), the last cube digit or zeros of
  padding not read; repeats tested inside each word only.
- A denominator p^s instead of p^(s−1) (loses a factor p), or a weight bound that ignores the zero bin (m = p − 1).
- The weight bound needs k ≤ ⌊p/2⌋ per bin: true on retained paths by the cap; a path over the cap has weight 0
  in the record's F (harmless: it is merely not counted).
- A hypothesis of `fixed`/`growing` of 270 (inverses at every index, a₀ = 2 unit below p, d₀ ≤ s, 8s ≤ pR) not
  discharged in 272 but left as an extra hypothesis, or discharged only for one choice of v.
- `unbounded`: if it fixes R = p^6 + 1, the bases are not three-part; C4.36 §8 / Theorem TZ need b = P₁P₂Q with
  P₂, Q ≥ 2 pairwise coprime and size conditions (P₁ < b^(1/6) and the exponents positive): a pure-(Y0) statement at
  R = p^6 + 1 answers (Y0)'s "wanted" literally (P < b^(1/6), infinitely many b) but is not the TZ3 application.
  `fixed_count` with R = P₂Q (2^α·5^γ, R ≤ p^7) would cover §8's bases directly if its hypotheses allow every such R.
- Thresholds: log p ≥ 100·coeff(800,4) ≈ 1.83·10^777: nothing reachable.

## Small exact cases

G_s by direct division at p = 5, 7, 11, 13, R = 1..4, s = 1..4; the image of retained root indices inside G_s
(restricted slice R^sη ≡ 2 mod p); the mass ν_s1 exactly and the inequality where ν ≥ 5/8; weight ≤ 4^s on every
path; the two floors for 8 ≤ b ≤ 10000; 5·9^s ≥ 4·4^s; mutants (p^s denominator, 2^s weight, last cube digit not
read, zero allowed, repeats within words, η not prime to p, square/cube swapped).

## Where I expect the formal statements to fall short

(i) the identification of `Tail.total`'s path letters with the actual digits (inverse representatives, order);
(ii) the hypotheses of 270's `fixed`/`growing` and how 272 supplies the inverses v (which v; independence of v);
(iii) `unbounded` versus TZ3 (three-part shape, size exponents); (iv) the count is a lower bound for the restricted
slice only (R^sη ≡ 2 mod p), which is fine for a lower bound; (v) the huge threshold.
