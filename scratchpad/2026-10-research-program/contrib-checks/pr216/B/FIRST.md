# PR 216 (`markers`), referee B: FIRST.md (written before the proofs, after §1 of NOTES only)

Written 2026-12-28 03:27 UTC (`date -u` 03:26:28 in the call before).

## The pinned join, clause by clause (my reading of `Statements.lean`, `Basic.lean`)
L = ⌊(b+3)/5⌋, s = ⌊L/2⌋, B = b^s, n = xB + y. For b = 10s: L = 2s. `JoinPasses b x y` is the conjunction of
- (J1) n ∈ A_b: n < b^rootBound, len(n²) + len(n³) = b, and n² + n³ ≡ b(b−1)/2 (mod b−1) (for b even: ≡ 0, i.e.
  n ≡ 0 or n ≡ −1 when b − 1 is prime; in general n²(n+1) ≡ 0). Since B ≡ 1 (mod b−1), n ≡ x + y.
- (J2) F = E(y) ++ D(x) has no repeat, where E(y) = low s digits of n² then of n³ (= those of y², y³: n ≡ y mod B),
  zeros included, and D(x) = commonTop((xB)², (xB+B−1)², s) ++ commonTop((xB)³, (xB+B−1)³, s), each possibly
  shorter than s (empty if the endpoint lengths differ). So (J2) ⟺ E nodup, D nodup, set E ∩ set D = ∅.
- (J3) no letter of F lies in W(x, y) = digits L, …, L+s−1 of n³. W depends on x and y jointly in general; on the
  translated progression x = p^s·h + p^(2s)·t, y = Q^s·η (b = pQ) it should depend on (h, y) only.
- `JoinInput`: X, Y without repeats, b^(L−s−1) ≤ x < b^(L−s), y < B.

**"Fails at a shared marker"** (my definition): (J1) and (J3) hold, E(y) and D(x) are each repetition-free, and
set E(y) ∩ set D(x) is nonempty and consists of marker digits only (= {a_j : j ∈ A ∩ C}). **Passes**: (J1), (J2),
(J3). For (1) with all 4^d pairs: every non-marker letter of every D(f(A)) avoids every non-marker letter of every
E(g(C)); markers appear in D(f(A)) exactly for j ∈ A and in E(g(C)) exactly for j ∈ C; the window of every one of
the 4^d pairs avoids D ∪ E of that pair (the notes say: lies in a third alphabet). Note that a shared letter in
D ∩ E that is NOT a marker would make a disjoint pair fail: (⇐) needs the non-marker alphabets of all images
disjoint, uniformly over the 2^d rows and 2^d columns, not just pairwise "typical".

## Where I expect a proof of this shape to break
1. §4 (named first): after the shift h is fixed, the window W_h(y) and the low set E(y) are both functions of y;
   a count of eligible suffixes y can be large while the number of DISTINCT low sets (or of the marker patterns
   they realise) is small. The 2^d column patterns need ≥ 2^d distinct marker-intersections, i.e. shattering of
   a d-set by the family of low sets restricted to markers; a count of suffixes does not give that.
2. Shattering (§7): Sauer–Shelah gives a shattered set of size d from |family| > Σ_{i<d} C(m, i); the dimension
   d = b/10⁷ must follow from the stated counts with the right ground-set size m (≈ b), and the two sides must be
   shattered by the SAME marker set: two independent applications give two different shattered sets unless the
   second is run inside the first.
3. Uniformity: the non-marker letters of all rows must avoid those of all columns and all windows simultaneously.
4. Conditional inputs: PR 212's low-word argument "with changes", PR 214's progression (both unchecked today).

## Plan for point (g) (my own code, my own transcription of the pinned definitions; Python stdlib)
- Base 20 (L = 4, s = 2, B = 400, x ∈ [20, 400), y < 400): the four pairs of X = (283, 321), Y = (135, 268) clause by
  clause (J1)–(J3), E, D, W, and the marker 12.
- Two-marker search at small bases (b = 20, 30 exhaustively or nearly; b = 40, 60 on the progression): rows and
  columns typed by their intersection with a marker pair {a1, a2}; four rows, four columns, all 16 pairs with the
  pass pattern [A ∩ C = ∅], valid lists; once restricted to x ≡ p^s·h (mod p^(2s)) with one h and y ∈ Q^s·ℤ, once
  without. Also check whether the window is a function of (h, y) on the progression (mutant: x off the progression).
- Mutants that must fail: a pair with a non-marker shared letter; a window letter forced into D; x off the
  progression; a wrong residue; a cap > s.
- `realize`: build an instance of its hypotheses from the search if they are finite and concrete.
