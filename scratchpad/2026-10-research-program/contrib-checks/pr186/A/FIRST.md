# PR 186, referee A: the statement before the proof

(The notes hold statement and guide in one file; the statement and the six Lean statements were read and this file
written before the guide was checked line by line.)

**Statement.** For all integers b ≥ 2, s ≥ 0, with B = b^s, R = b·B³, H = R^(1/6): for all finite sets X ⊂ [B, bB),
Y ⊂ [0, B) of integers with m = |X|, n = |Y|, IF for all x, u ∈ X and all y ∈ Y,
⌊(xB+y)³/(bB²)⌋ mod B = ⌊(uB+y)³/(bB²)⌋ mod B, AND (m⁶ ≤ 100⁶R or 11⁶R ≤ n⁶ or m ≤ 9n), THEN (mn)³ ≤ 1000³·R.
The window is the record's W at e = 1 (b^L = b·B² when L = 2s+1).

**What refutes it.** One rectangle with equal windows column by column, Covered, and (mn)³ > 10⁹·b·B³. Trivially
mn ≤ (b−1)·B², so a refutation needs B > 1000·b^(1/3)/(b−1): only s large enough (b = 2: B > 794, s ≥ 10).

**Small tests.** The window lemma (equal windows give |Ay² + Ly + C − qBz| ≤ q) on exact small (b, s); the rank
averaging with holes; the exact constants of the guide. A data refutation is out of reach of exhaustive search at
non-vacuous sizes (B ≥ 1000·b^(1/3)/(b−1)); referee B's task.

**Where a proof of this shape is weakest.** The translation, not the arithmetic (the kernel checks that): a
truncated subtraction or a rounding division in a hypothesis; a window defined with the wrong divisor or modulus;
a hypothesis that is a counting step in disguise (here the only extra hypothesis is `Covered`, a size condition);
the uncovered range m > 100H, n < 11H, which is exactly the hard part (few columns, many prefixes).
