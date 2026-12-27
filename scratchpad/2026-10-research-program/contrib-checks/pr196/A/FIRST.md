# PR 196, referee A: before the line-by-line reading

(Method note: `NOTES.md` was opened in one read, so the proof text was on screen before this file was written.
The statement below is written from §1 alone, and the plan was fixed before the line-by-line check.)

**Statement in my words.** For all integers b ≥ 2, s ≥ 1, e ∈ {0, 1}, put L = 2s + e and B = b^s. Let
X ⊆ [0, b^e·B) and Y ⊆ [0, B) be finite sets with m = |X| and n = |Y|. Suppose that for every y ∈ Y there is a
digit f(y) ∈ [0, b) such that, for every x ∈ X, the base-b digits of (xB + y)³ at positions L, …, L + s − 1 all
differ from f(y). Then mn ≤ b^(e+2)·B·τ(B)·(122·b⁵)^(1+⌈log₂ s⌉).
Application: on valid pinned lists (x ∈ [U/b, U) with U = b^(s+e), y < B, s = ⌊L/2⌋, L = ⌊(b+3)/5⌋), every
all-pass rectangle meets the hypothesis with f(y) = y² mod b. When b = p^a, mn ≤ 122·b⁹·B.

**What would refute it.** A rectangle meeting the hypothesis with mn above the bound. The bound is at least
b^e·B² (the trivial bound) unless B > b²·τ(B)·A^q, so a counterexample needs large s. Exact search at tiny
parameters cannot reach that range. For the application: a pinned all-pass rectangle in which y² mod b is not a
forced digit or lies in the window.

**Small exact tests.** The one-step identity (the cube's residue mod N is affine in j along x ≡ r mod FH), the
common offset after T rows, the covariance bound h(M − h)/N² ≤ 1/(4D²), the root count of v² ≡ 1, the sum of
D_zu^(−2), the whole inequality Σ_j V(j) ≤ T·n′·18b²/4, the iteration schedule (C | K at every step, number of
steps ≤ q, final (dH_*)² ≥ B·b^(s−e−1)), and the thresholds in s and b where (1) is nontrivial.

**Where a proof of this shape is weakest.** The claim that the pairwise phase differences have period T while
single phases do not. The charge of rows outside one period. Divisibility C | dH at later steps. The prefix
count at the end. The step count q, and both parities.
