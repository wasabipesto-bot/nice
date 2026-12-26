# PR 186, referee B: the statement before the proof (written 2026-12-26, after reading only the "Result"
section of NOTES.md, the five theorem headers and the definitions they use; the proof not yet read)

## The statement in my words

Fix integers b ≥ 2, s ≥ 0, B = b^s, R = b·B³, H = R^(1/6) = b^(1/6)·√B. For all finite sets X ⊂ [B, bB) and
Y ⊂ [0, B) of integers with m = |X|, n = |Y|: IF for every y ∈ Y and all x, u ∈ X,
W(x, y) = W(u, y), where W(x, y) = ⌊(xB + y)³/(bB²)⌋ mod B, AND (m ≤ 100H or n ≥ 11H), THEN mn ≤ 1000·b^(1/3)·B,
i.e. (mn)³ ≤ 1000³·b·B³ (the Lean form; exact on naturals, no rounding).

- `windows`: the same with B any integer ≥ b (not a power of b), X ⊂ [0, bB), and only the alternative m ≤ 100H
  (as m⁶ ≤ 10000³·b·B³ = 100⁶R).
- `rectangle`: B = b^s, X ⊂ [B, bB), m ≤ 100H; includes s = 0.
- `extended`: B = b^s, X ⊂ [B, bB), `Covered R m n` := m⁶ ≤ 100⁶R ∨ 11⁶R ≤ n⁶ ∨ m ≤ 9n.
- `lists`: the same for duplicate-free lists, the hypothesis being equality of the s digits of (xB + y)³ at
  positions 2s + 1 + i, i < s (implies equality of W; W = ⌊(xB+y)³/b^(2s+1)⌋ mod b^s).
- `oddLength`: L = ⌊(b+3)/5⌋, s = ⌊L/2⌋, hypothesis L = 2s + 1 (holds iff b mod 10 ∈ {2,...,6}); X ⊂ [b^(L−s−1),
  b^(L−s)) = [B, bB); the digit lists at b^(L+i). This is the pinned `JoinInput` plus equality of `joinWindow`.

Quantifier check: the Lean hypothesis hw is ∀ x u ∈ X, ∀ y ∈ Y, window x y = window u y: exactly (W*) at e = 1
("for each y the window is constant on X"). W is the window of `W3/C4-PROVE.md` §1 at e = 1 (b^L = bB²).

## Redundancy of "m ≤ 9n"

If m > 100H and n < 11H then 9n < 99H < m, so m ≤ 9n implies one of the first two. Exact on naturals too:
m ≤ 9n, n⁶ < 11⁶R gives m⁶ ≤ 9⁶n⁶ < 99⁶R < 100⁶R. Redundant, harmless.

## Where it is not vacuous

Trivially mn ≤ (b−1)B·B. Non-vacuous overall iff (b−1)B > 1000·b^(1/3). Per alternative: violating
mn > 1000 b^(1/3) B needs m > 1000 b^(1/3) (n ≤ B) and n > 1000 b^(1/3)B/m.
- range m ≤ 100H: needs n > 10H, so B ≥ 100 b^(1/3) besides the above. Smallest (b, s): (2, 11), (3, 6), (4, 5),
  (5, 4), (6, 4), (7..13, 3), (16, 2) (b = 14, 15 fail B ≥ 100 b^(1/3) at s = 2), s = 1 only for b ≥ 1000.
- range n ≥ 11H: needs B ≥ 11H, i.e. B ≥ 121 b^(1/3); similar list.
- n = 1 and m = 1 (allowed: no minimum cardinality): in the covered range trivially true (m = 1: n ≤ B; n = 1 and
  m ≤ 100H: 100H ≤ 1000 b^(1/3) B). n = 1 with m ≤ 9 likewise.

## What would refute it

One rectangle in the covered range with mn > 1000 b^(1/3) B. A rectangle in the UNCOVERED range (m > 100H, n < 11H)
with mn > 1000 b^(1/3) B refutes nothing here but shows the restriction is needed. I expect one: Y = {0},
X = {x ∈ [B, bB) : b | x³}; then (xB)³/(bB²) = (x³/b)·B ≡ 0 (mod B), so W(x, 0) = 0 on X. At b = c³ (s ≥ 1) this
gives m = (b − 1)B/c, n = 1, mn/(b^(1/3)B) = (c³ − 1)/c², above 1000 for c ≥ 1001; at s = 0 any X ⊂ [1, b) with
b − 1 > 1000 b^(1/3). So the unrestricted bound without |Y| ≥ 2 is false; the record's C4.23/25/26/27 all carry
|Y| ≥ 2. To test: that this family is in the uncovered range, and that nothing of the kind exists in the covered one.

## Small exact cases

- (W*) rectangles at the smallest non-vacuous (b, s) (power case) and at non-power B ≥ b with X ⊂ [0, bB) (`windows`
  claims this more general form: a broader target, so a likelier place to break).
- Finite steps of the guide (to be listed after reading): the strip inequality, the determinant test and its two
  consequences, the rank averaging: each on exact integers, with mutants that must fail.

## Where a proof of this shape is weakest

- The general-B form of `windows`: arguments written for B = b^s (b | B, B ≡ 0 mod b) may use divisibility.
- X ⊂ [0, bB) including x < B (small prefixes; x = 0).
- Integer rounding in sixth-power tests; the passage from "a violating rectangle" to "a violating sub-rectangle
  of controlled size" (the `reduce` / smallest-violating-subset step), which is where a counting step could be
  hidden in a hypothesis.
- Whether any Lean hypothesis (in the auxiliary files) assumes a geometric fact rather than proving it: the
  kernel would accept a proof from an assumption that the five main theorems do not carry, but only if it is a
  hypothesis of the main theorem; so the danger is only in the main theorems' own hypotheses.
