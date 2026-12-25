# Brief for leg 10 of the line `W3/C4-M*.md` (conjecture 4, e = 1: the referee's family at b = 21 derived; rectangles whose columns are multiples of B/t)

Written by the director, 2026-12-25. Program directory P = `~/projects/nice/scratchpad/2026-10-research-program`.
Your leg 9 is refereed and recorded (entry C4.12). Read first, whole: `W3/C4-M9-REFEREE.md` (files `W3/c4m9-ref/`).
Every [P] statement of `W3/C4-M9.md` is confirmed. The referee's own enumeration found what your data (b ≤ 20) could
not show: at b = 21, s = 2 a 280 × 2 rectangle meeting two fibres, X = 442 + {0, 18} + 63ℤ, Y = {B/3, 2B/3},
|X||Y| = 1.270·b^s, and the same structure at b = 39, 42, 57, 63, 93, 105 (1.30 to 1.32·b^s), not at b = 6, 9, 12, 15,
18, 24, 27, 30, 33, 48, 51, 69, 75, 87. Its reading, not derived: 3 | b and b has a prime factor ≡ 1 (mod 3).

**Your report for this leg: `W3/C4-M10.md`; your files: `W3/c4m10/`** (names fixed). Rules, M4 folder and hand-back
as in `W3/BRIEF-C4M.md`.

## Part 1: dated notes in `W3/C4-M9.md` (nothing else of the refereed text changes)

1. Your [C] "≤ 0.155·b^s for b ≥ 15" and "the largest ratio falls with b" for rectangles meeting two fibres: refuted
   at b = 21 by the referee (your data stopped at b = 20). Note at each place it stands.
2. Where you report the largest number of common columns of a triple: the referee has 5 also at b = 21 (one
   triple with the scattered columns {49, 94, 98, 247, 392}); (NF) with c₀ = 5 holds in everything it reached.

## Part 2: the family. Prove it exactly

A lead of mine, **unchecked: verify every step, and say where it is wrong.** At a column y = kB/3 (k = 1, 2; needs
3 | b) the number is n = xB + y = (B/3)·(3x + k), so n³ = (B³/27)·(3x + k)³ and the window of x at this column should
depend only on (3x + k)³ modulo 27b (with the floor and the fractional part of B/(27b) to be handled: for which s
is this exact?). Two prefixes x, x′ then share both columns exactly when, with u = 3x + 1, u′ = 3x′ + 1: u³ ≡ u′³ and
(u + 1)³ ≡ (u′ + 1)³ modulo 27b (or the right modulus). Modulo a prime p | b, p ≠ 3, subtracting gives a quadratic
for u, so u′ ≡ u or u′ ≡ −1 − u; the second with u³ ≡ u′³ gives (2u + 1)(u² + u + 1) ≡ 0: a primitive cube root of
unity modulo p, which exists exactly when p ≡ 1 (mod 3). This would explain the referee's reading. Wanted:

1. **The exact theorem:** for which (b, s) the rectangle X × {B/3, 2B/3} with X meeting at least two fibres exists;
   X as an explicit union of residue classes (which modulus); |X| exactly; how many fibres and how many classes
   modulo b it meets; the part of the prime 3 (9 | b, 27 | b: b = 63 is in the family, b = 9, 27 are not) and of
   prime powers p^a with p ≡ 1 (mod 3) (b = 147); whether Y(X) is exactly the two columns.
2. **The size as a function of b:** if b has k prime factors ≡ 1 (mod 3), I expect about 2^k classes and
   |X||Y| ≈ (4/3)·2^(k−1)·(1 − 1/b)·b^s. This predicts about 2.66·b^s at b = 273 = 3·7·13, which nobody has computed:
   **test it exactly** (and b = 147, 63, 189, 1911 or what you reach, s = 2 and 3).
3. **The consequence for (MF):** the supremum over all bases of this family's ratio to b^(s+1/3) (2^k against
   b^(1/3): bounded? attained where?). A lower bound for the constant C of (MF), stated exactly.

## Part 3: rectangles whose columns are all multiples of B/t

The same substitution works for every t | b^j with t | B: at y = kB/t the number is (B/t)(tx + k), and the window
depends on (tx + k)³ modulo t³b (again: exactly when?). So these columns are periodic in x with a short period.

1. For a set K of at least two values k, the prefixes sharing all columns kB/t, k ∈ K: the exact condition; for
   |K| ≥ 3 the second difference in k should force t(x′ − x)·6 ≡ 0 modulo t³b or nearly, hence few prefixes. State
   and prove the bound on |X||Y| for (W\*) rectangles meeting two fibres with all columns in (B/t)ℤ, as a function
   of t, b, s: **is there any t and base where it beats the t = 3 family, or grows like a power of b?**
2. Enumerate exactly to test: all rectangles with columns in (B/t)ℤ for t | b^2 (say) at the composite bases you
   reach, s = 2, 3; the largest by base, against the theorem.
3. **A family that beats b^(s+1/3), or whose ratio to b^(s+1/3) grows with b, is to be reported first and exactly.**
   Either outcome is a result: a growing family would refute the size bound at e = 1.

## Part 4: what this says about (MF) in general (short; label [J] what is not proved)

- Why prime bases have no such columns (your Lemma X against y = kB/t), and whether columns NEAR kB/3 (y = kB/3 + z,
  small z, or bases with 3 ∤ b) carry an approximate version: data first.
- Is there a statement of the form "a column common to two prefixes in different fibres with |X| large is a
  multiple of B/t with t small" that the data support? If so state it exactly as an open statement, with the
  data: it would reduce (MF) at composite bases to Part 3 plus that statement.

## Standards

As in `W3/BRIEF-C4M9.md`. Test with the constants you prove. Record the PIDs of the programs themselves at the
start. One look at a run when it is due; no repeated looks and no waiting call; if a run is not finished, hand
back with its marker and the time it is due. No computation on ivory (text extraction included). Stop nothing
early without saying which sets are then missing. A claimed proof goes to the referee before it is recorded.
