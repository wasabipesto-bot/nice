# XII-2 round 3 kill test: exact enumeration of the two families (2026-12-12 08:54 UTC)

**Outcome: no nice word, and no word that contradicts a proved lemma.** No word escapes every adapted lemma *that I
have proved*. But for the open sub-cases there is no adapted lemma to escape: G3 with M ∈ {P, 2P}; τ = ±24 partners
of m − 2. So the kill test cannot kill those cases; it only measures them.

## What was run

`kt3.py` (outputs `kt3_*.out`, summary `kt3_analyse.out`). For every base with b mod 5 ≠ 1, families are found by
brute force from the definitions (SKETCH3):
- G3(m) (3 ∥ m): **every base up to 60,000**;
- G4′(m) and F(m) (4 | m): every base up to 30,000. Bases 2–3,000 were run in "both" mode, 3,001–12,000 too, then
  12,001–30,000 in g4 mode. One chunk timed out after b = 24,537 and was completed by `kt3_g4_24538_25000.out`.

J and K come from `xlib` (b-adic inverse and long division, validated in round 1). For every ordered pair a ≠ c with at
least one digit in G3 or G4′:
- end-passing means K(a) + J(c) ≥ L;
- every word u is tested against the digit-sum congruence;
- survivors get a full niceness test with big integers.

Not covered: mixed G3–F pairs above b = 12,000 (the g3-mode runs do not list F digits).

## Numbers

| pair type | distinct end-passing pairs | largest base | digit-sum survivors (words) | nice |
|---|---|---|---|---|
| G3–G3 | 66 | 57,262 | 10 | 0 |
| G4′–F (G4′ high) | 487 | 28,649 | 16 | 0 |
| F–G4′ (F high) | 488 | 29,397 | 32 | 0 |
| G4′–G4′ | 481 | 489 | 22 | 0 |
| G3–G4′, G4′–G3, F–G3 | 4, 8, 4 | ≤ 277 | 0, 2, 1 | 0 |

**G3–G3.**
- Shape of M = m/3: 49 have M = P, 15 have M = 2P (P prime), plus M = 44 and M = 256 (b ≤ 800).
- **Every one of the 66 pairs has M in 𝓔₃**: none of Theorem M3's closure conditions holds for its M, exactly as
  the theorem predicts (`check3.out`, part M).
- The digit-sum survivors are not nice.
- The closure conditions apply at every M. Theorem M3's hypothesis M ≥ 33,334 is needed only to bring in [C12], so
  this is a genuine test of the lemmas at small M too.

**G4′.**
- Every digit-sum survivor with both digits even has v₂(m) odd ≥ 3, as Lemma 5 requires (0 violations).
- Above b = 3,000 every end-passing pair is mixed with an F digit, almost always m − 2. Two kinds remain:
  1. (high m/2 − 2, low m − 2): τ = −8, P ≡ 2 (mod 4), v₂(m) = 3, 182 pairs in total. **Lemma H(d) proves a square
     collision in every such word**; check3 H verifies the collision range on all 5,459 words.
  2. m − 2 (either end) with a τ = ±24 digit (4 | P): when v₂(m) = 2 these are killed by Lemma 5; when v₂(m) = 3
     there are 35 pairs above 3,000, with **no proved lemma**.

  There are also a few pairs of m/2 − 2 with an ω-digit of F.
- G4′–G4′ pairs exist only below 490.
- (high m − 2, low m/2 ± 2): end-passing pairs exist only at b ≤ 1,253. There are 43 with m/2 ± 2 ∈ G4′ (9 with
  v₂(m) = 3) and none above 1,253 to 30,000. Pairs with m/2 ± 2 ∈ F(m) are F–F, which `kt3.py` skips; the independent
  check counted 75 in all. All lie inside [C12]'s range. [v1 said "none to 30,000".]

## Kill criterion

No nice word was found. No word contradicts a proved lemma:
- every G3–G3 pair lies in 𝓔₃;
- every G4′ digit-sum survivor satisfies Lemma 5;
- every (m/2 − 2, m − 2) word has the Lemma H collision.

The plan therefore stands for what it covers. The open sub-cases are reported as open in `PROOF3.md`.
