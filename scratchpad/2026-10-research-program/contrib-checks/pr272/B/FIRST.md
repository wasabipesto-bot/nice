# FIRST.md, referee B of pull request 272 (written before reading the contributed argument beyond its statement)

Sources: (Y0) of `W3/C4-AP.md` §1.1; C4.36 §1, §2 (the measure), §7 last paragraph (`offset-words/NOTES.md`);
EXPERIMENTS C4.36, C4.67, C4.68. The statement of claim 271 as the assignment of 2026-12-30b paraphrases it.

## (Y0), word for word (C4-AP §1.1)

"Let b = P·R with gcd(P, R) = 1, P ≥ 3, L = ⌊(b+3)/5⌋, s = ⌊L/2⌋. Is there an integer η prime to P such that, with
y = R^s·η, the s lowest base-b digits of y² and the s lowest base-b digits of y³ are 2s pairwise distinct nonzero digits?
Wanted: infinitely many b with P < b^(1/6) (e.g. P = 3, b = 3R, 3 ∤ R)."

## The set of good classes (my definition, from the text)

p prime, R ≥ 1 with gcd(p, R) = 1, b = pR, s ≥ 1. For an integer η put y = R^s·η and, for j < 2s,
letter(j) = ⌊y^e / b^⌊j/2⌋⌋ mod b with e = 2 (j even) or 3 (j odd): the order of C4.36 §2 (square first, units first;
position k of the square is j = 2k, of the cube j = 2k + 1). η is good iff p ∤ η and the 2s letters are nonzero and
pairwise distinct (every pair i < j, the cross-word pairs and the last cube digit j = 2s − 1 included; leading zeros of
padding are digits and count as zero). G_s = {0 ≤ η < p^s good}. Well defined on classes mod p^s: y^e mod b^s =
R^s·(R^(s(e−1))·η^e mod p^s) depends on η mod p^s only (e ≥ 1, b^s = R^s·p^s). Order is immaterial for goodness (a set
property) but fixes which letter "kills" first.

## The measure (C4.36 §2) and the passage to classes

Roots y = 2 + p·a, 0 ≤ a < p^(i−1), equiprobable, denominator p^(i−1) at every depth (i = 1: one root). Words
V_{e,i} = R^i·(v_i·y^e mod p^i), v_i·R^i ≡ 1 mod p^i; any representative v_i gives the same word. Letters read in the
order above; bins = offset (letter mod R), p letters each, zero removed from bin 0 (m_0 = p − 1, m_c = p otherwise).
Retained: 2i letters distinct, nonzero, k_c ≤ ⌊p/2⌋ in every bin. Weight ∏_c F_c(k_c), F = p^k/(m_c)_k (k ≤ ⌊p/2⌋), 0
above; 0 on non-retained. ν_i1 = p^(−(i−1))·Σ_a weight(a). The weight depends only on the final bin counts.

Weight bound I expect (the record has 3^(2s)): for k ≤ ⌊p/2⌋ and m ≥ p − 1, p^k/(m)_k ≤ ∏_{j<k} p/(p − 1 − j), and
p − 1 − j ≥ p − ⌊p/2⌋ ≥ p/2 for j ≤ k − 1 ≤ ⌊p/2⌋ − 1, so each factor ≤ 2 and F_c(k) ≤ 2^k; Σ_c k_c = 2s, weight ≤ 4^s.
(Tight at the zero bin: p = 5, k = 2, m = 4: 25/12 ≤ 4.)

Count: Σ_a weight(a) = p^(s−1)·ν_s1 and weight ≤ 4^s·[a retained], so #retained ≥ ν_s1·p^(s−1)/4^s. With ν_s1 ≥ 5/8
(the claim says this comes from pull request 270): #retained ≥ 5p^(s−1)/(8·4^s). A retained a is legal (letters
distinct, nonzero); a legal path over the cap has weight 0 and is simply not counted (lower bound only).

Roots to classes: η(a) = v_s·(2 + pa) mod p^s. Then R^s·η ≡ y mod p^s, so (R^sη)^e ≡ y^e mod p^s and ≡ 0 mod R^s, hence
(R^sη)^e ≡ V_{e,s} mod b^s, and V_{e,s} ∈ [0, b^s): the s low digits of (R^sη)^e are exactly the word. η is a unit
(y ≡ 2, v_s a unit). Injective: y ↦ v_s·y is a bijection mod p^s and the y = 2 + pa, a < p^(s−1), are distinct mod p^s.
Image: the units η with R^s·η ≡ 2 mod p (a 1/(p − 1) slice). Hence |G_s| ≥ #retained, i.e.

    5·p^(s−1) ≤ 8·4^s·|G_s|,   and 5/(8·4^s) ≥ 1/(2·9^s) (10·9^s ≥ 8·4^s), so |G_s| ≥ p^(s−1)/(2·9^s) > 0.

Constants I expect: 4^s (not 9^s), 5/8 from 270, the 1/(2·9^s) of C4.36 §1 recovered with room.

## The depth

L = ⌊(b + 3)/5⌋, s = ⌊L/2⌋. Expect s ≥ 1 iff b ≥ 7 and 8s ≤ b from b ≥ 8 (b = 7: s = 1, 8 > 7); to be checked for
every 8 ≤ b ≤ 10000. Also needed by 270: s ≥ 1 and 8s ≤ pR.

## What (Y0) asks against what the end statements can give

(Y0) needs P ≥ 3 and gcd(P, R) = 1 and ONE η at the (Y0) depth; "wanted": infinitely many b with P < b^(1/6). With
p^6 ≤ R ≤ p^7: b ≥ p^7 so P = p ≤ b^(1/7) < b^(1/6); p > B and b > B for every B gives infinitely many b. The
coefficient condition (log p ≥ 100·coeff 800 4 ≈ 1.83·10^777) only asks for primes beyond a bound: infinitely many.
For C4.36 §8 / Theorem TZ one needs in addition: b = P₁P₂Q three-part (pairwise coprime, P₁ = p, P₂, Q ≥ 2, each a
product of full prime-power parts of b), the size exponents positive (π₁ < min(q/2, 1/3 − q/2)), Lemma TZ, and (X)
(open). A count for every R coprime to p with R² ≤ p^15 covers §8's R = 2^α·5^γ ∈ [p^(13/2), 10p^(13/2)) directly
for large p; a family R = p^6 + 1 = (p² + 1)(p⁴ − p² + 1) is even with an odd part > 1, but its splits need not meet
the size conditions.

## Where I expect a formal statement to fall short

1. `good`/`letter`: the order of letters, whether all pairs (cross-word, last cube digit) are tested, zero tested,
   coprimality of η to p required, natural-number truncation.
2. `clean_count`: whether the 5/8 is on the same object (same v at depth s, the full denominator p^(s−1), the actual
   capped weight); a weight taken as one; a capped path counted wrongly.
3. The injection and `actual`: whether the representative and the range [0, b^s) are right; s = 1.
4. The end statements: hidden hypotheses (inverses as hypotheses rather than constructed; an R or s range nothing
   satisfies together); `unbounded` vacuous (e.g. b > B but p fixed, or R not coprime to p).
5. Whether (Y0)'s P ≥ 3 is met by p > 3 only (fine: P = p prime > 3), and the depth exactly ⌊⌊(b+3)/5⌋/2⌋.

What would refute: a case (p, R, s) with ν_s1 ≥ 5/8 and 5p^(s−1) > 8·4^s·|G_s|; a retained root whose η is not good;
two roots with the same η; a path weight > 4^s; a b ≥ 8 with s = 0 or 8s > b.
