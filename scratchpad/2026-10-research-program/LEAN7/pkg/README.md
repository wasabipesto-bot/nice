# Conj7: a Lean proof of `Niceness.conj7`

`Conj7.conj7_holds : Niceness.conj7` proves conjecture 7 ("pandigital splits have no Fourier
structure beyond the digit sum") exactly as stated in `conjectures/lean/NicenessConjectures/Statements.lean`
of danstoyell/nice_numbers_research at commit `7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c`. That
package is a Lake git dependency pinned to this commit (`subDir = "conjectures/lean"`); the
statement is imported, not restated.

## Build

```
lake exe cache get   # Mathlib v4.36.0 prebuilt cache
lake build           # Conj7.Check prints the statement and the axioms
```
Expected: `Conj7.conj7_holds : Niceness.conj7` and
`'Conj7.conj7_holds' depends on axioms: [propext, Classical.choice, Quot.sound]`.
Toolchain `leanprover/lean4:v4.36.0`, Mathlib `v4.36.0` (same revision as the dependency).
The build also prints two harmless "consider adding `module`" warnings from the dependency.

Independent replay: `lake env leanchecker <module>` (the kernel replayer shipped with the toolchain) re-checks
every module of `Conj7` and of the dependency with exit 0.

## Constants

c₀ = 100, C = 1024. Far pairs: phase difference at circular distance ≥ 4/b. Pair factor
φ = 7/8; at most cap = ⌊(b−2)/32⌋ pairs are used. Result, for b > 100: |F| ≤ (15/16)^{min(|L|, cap)} ≤ exp(−out/1024).
For b ≤ 100 the arc of length 100/b covers the circle, so out = 0 and the claim is |F| ≤ 1.

## Outline against PROOF.md (DAN12/C7, v2)

| file | content | PROOF.md |
|---|---|---|
| `Basic` | `ee`, the pair factor `|(e(A)+e(B))/2| ≤ 3/4 + Re e(A−B)/4`, the geometric sum ≤ b/8 off the main lobe, the dense-set bound | Lemma 4, Lemma 5 (crude) |
| `Bridge` | `splits b s c` ↔ embeddings `Fin b ↪ Fin b` with nonzero leading digits; `splitFourier` and `phasesOutside` rewritten over them | §0 |
| `Peel` | swap identity over all pairs at once (A); summing out free coordinates (B); revealing pairs one at a time (C) | Lemmas 2, 3 |
| `Slice` | split by the position of the digit 0; one slice ↔ `Fin n ↪ Fin n`; slice bound n!·(7/8)^m | Lemma 1, Theorem 1 |
| `Matching` | disjoint far pairs with the unmatched positions in one arc; slice pair lists and orderings | Lemma 6 (crude) |
| `Main` | averaging over slices, `F_bound`, small bases (b ≤ 100: arc ≥ 1, nothing outside), `conj7_holds` | Theorem 1, Theorem A |

## Differences from the written proof, and why

- Crude constants (c₀ = 100, C = 1024 instead of (2, 87)): the conjecture is existential in
  both, and large c₀ makes every base b ≤ 100 trivial and allows crude bounds.
- No main-lobe analysis (Lemma 5 b, c): far pairs are at distance ≥ 4/b, where the whole
  geometric sum is ≤ b/8 by |e(Δ)−1| ≥ 4‖Δ‖ (Jordan's inequality).
- No Cauchy–Schwarz or cosines: |1+z|/2 ≤ 3/4 + Re z/4 on the unit circle gives φ = 7/8 directly.
- Lemma 6 without the diameter argument: the unmatched phases are pairwise within 4/b, hence
  inside an arc of length 8/b around any one of them.
- No probability: finite sums over embeddings, peeled coordinate by coordinate.
