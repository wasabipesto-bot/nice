# PR 248 (deep-window), referee A: FIRST.md

Written 2026-12-29 (11:55 UTC by `date -u`), from our report `W3/C4-FW.md` and C4.55 only, before reading the
contribution's proofs, `NOTES.md` beyond the assignment's summary, or `check.py`.

## The steps, as the record states them (my words, every quantifier)

Setting: b = pQ, p > 5 prime, p ∤ Q, 10 | b, s = b/10, B = b^s, p^6 ≤ Q ≤ p^A; δ ≥ 1 the LEAST integer with
Q^δ·p^(3δ) ≥ b·p^(2s); k = s − δ; m = s − 3δ (zone L = positions 0 … m − 1, zone T = m … s − 1).
Root length of n = xB + y is 2s (rootLen b = 2s when 10 | b), window = digits 2s … 3s − 1 of n³.

- **Lemma W.** For all η, all x ≡ h (mod p^(2s)Q^(2δ)), with 3δ ≤ s, ζ = η + p^s Q^δ x, n = xB + Q^k η = Q^k ζ:
  W := ⌊n³/b^(2s)⌋ mod B = ⌊Q^m ζ³/p^(2s)⌋ mod B; W does not depend on t (x = h + Mt); W mod b^(i+1) is a function of
  (ζ mod p^(2s+i+1), ζ mod Q^max(0, i+1−m)).
- **Fact (a)** digit i's residue mod Q is fixed by W mod Q^(i+1) and digits < i. **Fact (b)** (as repaired): if
  ζ ↦ ζ + p^(2s+i)z leaves W mod Q^(i+1) and ζ mod p^(2s+i) unchanged, digits < i are unchanged and digit i runs
  over the p letters of one bin as z runs over 0 … p − 1 (unit: p ∤ 3ζ).
- **D2.** For i < s: low i + 1 digits of y² and y³ (y = Q^k η) depend only on η mod p^s through Q^δ-twisted η′
  (needs 2k ≥ s for the Q side); E(Q^kη) = E(Q^sη′), η′ ≡ Q^(−δ)η mod p^s.
- **D3.** For i < m the change η ↦ η + p^(2s+i)z sweeps digit i over its bin, lower digits fixed; later steps leave
  W mod b^m fixed. With ≥ L allowed letters per bin each level keeps ≥ L children: no dead end.
- **D4 (repaired).** For i = m + j, changing h by Δ ≡ p^(2s−3δ+j)z (mod p^(2s)), Δ ≡ 0 (mod Q^(2δ)) keeps
  W mod Q^s and digits < i and sweeps digit i over its bin; digits above i may change bin. Exposure in order:
  each zone-T position passes with conditional probability ≥ L/p, product ≥ (L/p)^(3δ).
- **D5.** η < p^s Q^δ ⇒ y < B; u < b − 1 exists for the residue mod b − 1; p ∤ η.
- **D6.** Pr ≥ min_h Pr[PRE] · E_h Pr[SUF⁺] (prefix and suffix private draws independent given public data).

## What would refute it / small exact cases

- A single (p, Q, s, δ, η, x) with W ≠ ⌊Q^mζ³/p^(2s)⌋ mod B; or W depending on t; or a sweep that misses a letter
  of the bin or moves a lower digit; or a zone-T exposure order in which an earlier-exposed digit can be moved
  by a later shift digit (that would break the conditional product).
- Complete cases with b = 10s: p = 2 (Q = 5s, s odd? need gcd(2, 3Q) = 1 so Q odd, s odd), e.g. (2, 45, 9),
  (2, 65, 13), (2, 85, 17); p = 5 needs s ≥ ~66. Here the whole fibre of 2^(3δ) shifts can be enumerated and
  the number passing a given alphabet counted exactly, against L^(3δ) and against c^(3δ) (A's exact count when
  every bin has exactly c allowed letters).

## Where I expect a formal statement to fall short

1. The window definition: whether `joinWindow` really starts at rootLen = 2s for b = 10s (a lemma is needed),
   and whether `passes` requires the low words of square AND cube (and only d = 2, 3) as C4.44 fixes them.
2. Quantifier order in `deep_trial`: the record's D6 needs the suffix chosen knowing only h mod p^(2s−3δ)
   (h_p's low part) and the count of good shifts to be over the top 3δ digits of h_p with h_Q FIXED; if the
   good-shift count is "for all x in the class" that is stronger than needed but fine; if the suffix may depend
   on the full h, D6's exposure argument is not what is proved.
3. Counting vs probability: a count "≥ L^(3δ) of p^(3δ)" gives (L/p)^(3δ) for a uniform shift digit vector, but
   says nothing about C4.44's random public draw, the seed concentration, or the prefix trial.
4. `Bins` as a hypothesis on every bin of a FIXED alphabet A, while the report's T ∖ E(y) depends on y (E(y) is
   fixed by the low words, which D2 keeps): check A is allowed to depend on the low words only.
5. p prime vs gcd(p, 3Q) = 1; p > 5 vs p ≠ 3; 10 | b vs b = 10s.
