# Brief for leg 13 of the line `W3/C4-M*.md` (conjecture 4, e = 1: second differences; three columns confine the prefixes, three prefixes confine the columns; an unconditional trade-off)

Written by the director, 2026-12-25. Program directory P = `~/projects/nice/scratchpad/2026-10-research-program`.
Your leg 12 is refereed (no finding) and recorded as entry C4.15. Read first, whole: `W3/C4-M12-REFEREE.md` (its
§6 (ii) is the referee's opinion on what to aim at).

**Your report for this leg: `W3/C4-M13.md`; your files: `W3/c4m13/`** (names fixed). Rules, M4 folder and hand-back
as in `W3/BRIEF-C4M.md` (at most two processes of yours on the M4, the busy count read first; the PIDs of the
programs themselves recorded at the start; one look at a run when due; no waiting call; nothing computed on
ivory, a fit included).

## The idea (mine; I checked the two identities by hand, nothing else: verify, correct, or discard with the reason)

The window is the integer part of a cubic in n = xB + y. Leg 11 and leg 12 used FIRST differences (two prefixes,
two columns: the pair phase). **Second differences kill the quadratic part and leave a linear congruence, and
they need no hypothesis on fibres and no primality.** Write T(x, y) = n³/N, N = bB².

- **Identity 1 (three columns, two prefixes).** For x, x′ = x + d and a common column y, T(x′, y) − T(x, y) lies in
  Bℤ + (−1, 1), and as a function of y it is a quadratic with leading coefficient 3d/(bB). For three common
  columns y₁ < y₂ < y₃ with δ₁ = y₂ − y₁, δ₂ = y₃ − y₁, the combination with the integer weights δ₂ − δ₁, −δ₂, δ₁ gives
  **3d·δ₁δ₂(δ₂ − δ₁) ∈ bB²·ℤ + (−2δ₂·bB, 2δ₂·bB).**
- **Identity 2 (three prefixes, two columns).** For a (W\*) rectangle, two columns y < y′ = y + δ and x ∈ X,
  T(x, y′) − T(x, y) lies in c + Bℤ + (−1, 1) with c independent of x, and as a function of x it is a quadratic
  with leading coefficient 3δ/b. For three prefixes x₁ < x₂ < x₃ of X with γ₁ = x₂ − x₁, γ₂ = x₃ − x₁:
  **3δ·γ₁γ₂(γ₂ − γ₁) ∈ bB·ℤ + (−2γ₂·b, 2γ₂·b).**

Consequences I expect (unchecked):

- **Lemma Y3 (three prefixes confine the columns).** With gaps g₁ = γ₁, g₂ = γ₂ − γ₁: every difference δ of two
  columns lies within 2b/(3g₁g₂) of a multiple of Λ = bB/(3g₁g₂(g₁ + g₂)). So
  |Y| ≤ (3g₁g₂(g₁ + g₂)/b + 2)·(4b/(3g₁g₂) + 1), about 4(g₁ + g₂) + 8b/(3g₁g₂) + 3g₁g₂(g₁ + g₂)/b + 2. For gaps of
  the order b^(1/3) this is C·b^(1/3): **three prefixes with both gaps of order b^(1/3) share at most C·b^(1/3)
  columns, whatever their fibres.** This is the first place where b^(1/3) would come out of a proof on the
  column side at e = 1.
- **Lemma X3 (three columns confine the prefixes).** With column gaps h₁ = δ₁, h₂ = δ₂ − δ₁: every difference d of
  two prefixes lies within 2bB/(3h₁h₂) of a multiple of Λ′ = bB²/(3h₁h₂(h₁ + h₂)); so
  |X| ≤ (3h₁h₂(h₁ + h₂)/B + 2)·(4bB/(3h₁h₂) + 1). For three columns with gaps of order B^(1/3) this is
  C·b·B^(1/3) = C·b^(s/3+1), below Theorem S2's 30·b^s for s ≥ 2. Lemma RUN's cap is the case of a run.
- **A trade-off without (NF).** Sort X and take x_(i), x_(i+j), x_(i+2j) (gaps at least j); sort Y likewise.
  Combining Lemma Y3 on a well-chosen triple of X, Lemma X3 on a well-chosen triple of Y, Theorem S2 and the
  trivial bounds, I get in a sketch |X||Y| ≤ C·b^(s+1/2) at prime bases (Proposition U has b^(s+4/3)), and
  b^(s+7/15) with one more step; and (MF) with b^(s+1/3) whenever X lies in an interval of length C·B, or
  contains 2⌈b^(1/3)⌉ + 1 elements within C·b^(1/3) of each other. The wrap-around cases (the multiples of Λ, Λ′)
  are where the sketch may fail, and they are where the large families at composite bases live (C4.13).

## What I ask

1. **[P] The two identities and Lemmas Y3, X3 with exact constants**, at every base b ≥ 2 and every s ≥ 1 if
   they hold there (say exactly what is used). The exact count of integers in the clusters; the cases where
   Λ or Λ′ is below the cluster width (then the lemma says nothing: say so).
2. **[P] The best unconditional bound for |X||Y| that S2, F1, C2′ and the two lemmas give at prime bases,
   s ≥ 2**, with the proof written out: which exponent θ in C·b^(s+θ) can you PROVE (my sketch: 1/2; aim lower),
   and exactly which rectangles are left between your θ and 1/3 (sizes of |X|, |Y|, gaps). Do not claim (MF).
3. **[P] or [J] The uniformity in s**: none of the constants may depend on s (the pinned parameters have s of
   the order b/10): check each step for it.
4. **[P] if it comes out: composite bases.** The identities do not use primality. What do Lemmas Y3, X3 give
   there, and are they consistent with the families of C4.13 (the 280 × 2 at b = 21; the four columns
   (B/9)·{1, 3, 5, 7} at 12 | b)? A bound at composite bases with any exponent below the trivial one is new.
5. **[C] Tests from the pinned definition, your own programs:** both identities on every (pair, triple of
   columns) and every (triple of prefixes, pair of columns) at small sets (exhaustive where minutes allow,
   prime and composite bases, s = 1, 2, 3); Lemmas Y3 and X3 against the true |Y| of every triple of prefixes
   and the true |X| for triples of columns at small sets (how sharp are they? where is equality approached?);
   the record triples of leg 12 (they must satisfy Y3 trivially: say the numbers); one mutation test each.
6. **Third differences, if cheap [J]:** three prefixes and three columns together give a condition with no
   unknown phase at all. Say in a paragraph what it is and whether it adds anything.

**A failure of an identity or of a lemma on exact data, or a rectangle above 30·b^(s+1/3) at a prime base:
report it first.** A proved unconditional bound with θ < 4/3 is a result even if (MF) stays open.

## Standards

As in `W3/BRIEF-C4M12.md`. Label [P], [C], [J] strictly; a sketch of mine that you could not prove stays [J] with
the exact place where it breaks. Test with the constants you prove. A claimed proof goes to the referee
before it is recorded. Times only from `date -u` in the same call.
