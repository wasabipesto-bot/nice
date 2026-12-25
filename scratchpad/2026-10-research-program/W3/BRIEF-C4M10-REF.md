# Brief for the referee of `W3/C4-M10.md` (conjecture 4, e = 1: your b = 21 family derived: Lemma T, Lemma F3a, Theorem F3; three columns in (B/t)ℤ: Lemma T3; a second family; (MC) false)

Written by the director, 2026-12-25. Program directory P = `~/projects/nice/scratchpad/2026-10-research-program`.
**Your report: `W3/C4-M10-REFEREE.md`; your files: `W3/c4m10-ref/`** (names fixed). You edit nothing else. Rules,
coverage statement and hand-back exactly as in `W3/BRIEF-C4M-REF.md` and `W3/BRIEF-C4M9-REF.md` (M4 folder
`~/claude/w3-c4m-ref/`, at most two processes; the PIDs of the programs themselves recorded at the start; no
computation on ivory, text extraction included; no waiting call: runs detached with a marker and a due time;
one look when due; keep the runs to minutes).

For your information: your report on `W3/C4-M9.md` is recorded and public (entry C4.12, with your finding first
and two dated corrections in C4.11). The author was given your family to derive.

## What is claimed (the report is the authority; read it whole)

- **Dated notes in `W3/C4-M9.md`** (13:26 UTC): the two refuted [C] sentences; the 5-column triple at b = 21.
- **[P] Lemma T:** at a column kB/t (t | B, 0 ≤ k < t) the window is ⌊B·R/M⌋ with R = (tx + k)³ mod M, M = t³b, at every
  s ≥ 1; equal windows ⇔ equal R when B ≥ M.
- **[P] Lemma F3a:** the two congruences at the columns B/3, 2B/3 hold iff x′ ≡ x (mod 3^(a+1)) (3^a ∥ b) and, at each
  p^e ∥ b with p ≠ 3, x′ ≡ x, or (only for p ≡ 1 (mod 3) with 3x + 1 a primitive cube root of unity modulo p^e)
  x′ ≡ −1 − x.
- **[P] Theorem F3:** for 3 | b, s ≥ 2, ℓ ≥ 1 primes ≡ 1 (mod 3) dividing b: (a) X₀ × {B/3, 2B/3} is (W\*); (b) X₀ is
  2^ℓ classes mod 3b, meeting 2^ℓ classes mod b and 2^ℓ fibres; (c) |X₀||Y| = (4/3)·2^(ℓ−1)·(1 − 1/b)·b^s exactly;
  (d) for B ≥ 27b it is the largest X with these two columns, and with ℓ = 0 every such X lies in one fibre.
  The supremum of the ratio to b^(s+1/3) over the family is 0.46027 at b = 21 and the ratio tends to 0; (MF)
  needs C ≥ 0.4602.
- **[P] Lemma T3:** three columns k_iB/t with B ≥ t³b force t²b | 3Π(x′ − x), Π the product of the differences of
  the k_i. **[P]** (§5) at a prime base no column shared across fibres is a multiple of B/t with t < √B.
- **[C]:** b = 273, s = 2: 99,008 × 2 = 2.6569·b^s from all windows, four fibres, |Y(X)| = 2; by residues up to
  b = 160797. Search over columns in (B/t)ℤ (b ≤ 42 and 48, 60, 72, 96 at s = 2; exact only for two or three
  columns): the t = 3 family is the largest where it exists, otherwise at most 0.59·b^s. **A second family, not
  derived:** the columns (B/9)·{1, 3, 5, 7} at 12 | b, about (16/27)(1 − 1/b)·b^s when 24 | b. Columns near B/3
  carry nothing. **(MC) is false as stated** (b = 14: 14 × 2 with {45, 98}; b = 21: 15 × 2 with {1, 294}); (MC′)
  fits six bases.
- **[J], not proved:** the two-column count at general t and at the primes of t (§4), the density reading.

## What you do

1. The notes in `W3/C4-M9.md` at their places, and that nothing else of the text you refereed changed.
2. **Every [P] statement step by step**, with verdict and the sentence the record may state. Attend to:
   - **Lemma T:** the identity n³/N = B·u³/M; the range of k (k = 0 included?); "at every s"; the converse and its
     hypothesis; what remains true at b = 21, s = 2, where B < 27b.
   - **Lemma F3a:** the prime 3 (both valuation claims "≡ 3 (mod 9)", the step from u to x and the modulus
     3^(a+1)); p = 2; the case p | 2u + 1; the Hensel step; "exactly two solutions"; that p^e and not only p is
     handled in each step.
   - **Theorem F3:** (a) at s = 2; (b) the count of classes and that the 2^ℓ classes lie in 2^ℓ different fibres
     (the unit claims); (c) the exact count and its hypothesis; (d) exactly what is proved and under which
     hypothesis, and the sentence on ℓ = 0; the supremum argument (monotone in ℓ and in b) and "C ≥ 0.4602".
   - **Lemma T3:** the weights and the identity for Σλ_ik_i²; the consequences drawn (one class modulo L; "if b | L
     then one fibre"; the bound on |X|); the sentence that this does not bound |X| uniformly in t.
   - The [P] claim of §5 at prime bases against Lemma X of `W3/C4-M9.md`.
3. **Your own programs from the pinned definitions (none of the author's code):**
   - Theorem F3 from the windows at several family bases of your choice, among them one with 9 | b, one with a
     square of a prime ≡ 1 (mod 3), and b = 273; |X₀|, the fibres, and Y(X₀) (exactly two columns?). Part (d) by
     an exhaustive count at one set with B ≥ 27b. Lemma T and Lemma T3 on every case at some sets; one mutation
     test each.
   - **The data that matter most: rectangles with all columns in (B/t)ℤ and FOUR OR MORE columns**, where the
     author's search is not exhaustive: an exact search at the bases you reach (24 and 48 among them): is 82 × 4
     the largest at b = 24? Does any base or t give more than the t = 3 family, or a product that grows faster
     than b^s times a bounded factor? Try bases the author did not: with 24 | b and a prime ≡ 1 (mod 3) (b = 168),
     and larger t. **A rectangle above b^(s+1/3), or a ratio to b^(s+1/3) that grows with b, is to be reported
     first.**
   - The second family: confirm its size at two bases; if its mechanism is short, state it (not required).
   - The two counterexamples to (MC), and one of the (MC′) rows.
4. Not your task: proving (MF), (MC′) or the [J] counts of §4. If a [J] is wrong, say so.
