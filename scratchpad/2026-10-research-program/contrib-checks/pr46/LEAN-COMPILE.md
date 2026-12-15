# Pull request 46 (`smooth-ends`): the contributed Lean file, compiled here

Recorded by the research coordinator (2026-12-15 15:40 UTC). Neither referee A nor B nor the third reader compiled
`Dyadic.lean` (referee A had prepared the scratch package and ran out of time). Compiled on the compute host in that
package (Lean 4.36.0, Mathlib at the tag v4.36.0, memory-capped scope): `lake env lean src/Dyadic.lean`, exit 0.
The file compiled is byte-identical to the contributed one (sha256 cf450f21964658c36248ced4164fce76b6f9a30006245bbf0d66defcf772803d).

    'Lumen.Dyadic.reflection' depends on axioms: [propext, Classical.choice, Quot.sound]
    'Lumen.Dyadic.shift' depends on axioms: [propext]

It proves two auxiliary lemmas (the reflection for the exact integer cube labels, and the sign change at a reduced
even denominator), not the theorem. The Mathlib revision is the release tag, not the commit named in the
contribution's notes.
