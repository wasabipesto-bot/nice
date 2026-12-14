# PR 14 (`contrib/lumen/bounded-runs/`): referee A

Started 23:20:56 UTC, report written about 23:27 UTC, 2026-12-14. Working files are in `contrib-checks/pr14/A/`. `FIRST.md` was written before I read the proof.

## Verdict

**PROVED AS STATED.** That is at the level of rigour already accepted for the two-run continuity proof (`pr2/CHECK-A.md`, `-B.md`, `pr9/REVIEW.md`). The new steps are §2 (arbitrary prefix and many junctions), §3 (three block types), §4.1 (the background marginal) and (8) (the endgame with a background). I re-derived each of them and found no gap. Only small expository slips remain (listed below).

## Statement that may be recorded

For every k ≥ 1 there are ε, δ > 0 and B with this property. Let b ≥ B, and let n be a root of base-b length exactly ⌈b/5⌉ whose k longest maximal constant runs cover at least (1 − ε) of its digits; the other digits are arbitrary, including a prefix. Then the square and cube of n together use at most (1 − δ)b distinct digits. No constants are given.

**Consequence.** For b ≥ B_k, a nice root has more than k runs, and its k longest runs leave more than ε_k L of its digits uncovered. This follows because a nice root has 5L − 3 ≤ b ≤ 5L and D = b, so L = ⌈b/5⌉. The consequence is vacuous for b ≡ 1 (mod 5), where no root is nice.

## Points attacked

1. **Leading gap and unselected prefix (§2, (3)).**
   - The identity mn = Σ_{j=0}^{L}(a_{j+1} − a_j)b^{L−j} holds, with a_0 = a_{L+1} = 0.
   - The top-cluster coefficient telescopes to (a_{t+1} − a_0)^p = x^p. Here x is the first **retained** digit; it is not the leading digit of the word.
   - The next potential high-end index is ≥ t + l, so the top gap has width ≥ l − (p − 1)t, which is long.
   - Short runs that collapse in the limit only enlarge the prefix. Since t = o(m), the end with bounded gcd survives: gcd(x³, m) divides gcd(x², m)², and the square's period bound keeps gcd(x², m) bounded.
   - The error estimate is right: Σ|Z_e| ≤ ((L+1)m)^p ≤ b^{2p}, and the terms at least 2p + 1 positions lower contribute at most 1/(m^p b), which is below 1/m^p.
2. **§4.1 + §5, the background.**
   - (6) is correct: jX is a multiple of g, and m | jX forces q | j.
   - A background X is therefore *free*: dist(jX, mℤ) ≥ g → ∞ for every fixed j ≠ 0.
   - The h = 0 geometric sum is ≤ m/(2g).
   - For h ≠ 0, a bounded order would give q | 4KhR, which is impossible.
   - P(i + 2R) − P(i) ≡ 0 (mod R) holds: C(n − 2R, 2) − C(n, 2) = −2Rn + 2R² + R.
   - Given (ℓ, Y), ⌊w + Y⌋ mod R is uniform, so z is uniform on [0, R] with density α.
   - The background is used **only** in the first identity of (8). There it counts all positions, so no hit law against the linear images is needed.
   - Subtracting it leaves Q + ρ|J| = c|J| and ρQ = 0, with c = 1 − θ > 0.
   - The bounds 0 < ∫f < cR hold: the cube's top gap gives the lower bound, and the square's top gap gives positive linear mass.
   - The IVT step on f/c is valid.
3. **§6.**
   - I checked it exactly (`A/sec6_test.py`, output in `.out`): gcd(X, m) = q + 1, the order is q and gcd(t, m) = 1, with q even as required.
   - The average of e((1+t)d/m) over i < m/5 is 0.75111 − 0.55129i at q = 32, 0.75649 − 0.54997i at q = 128 and 0.756804 − 0.549875i at q = 512. The prediction 5∫₀^{1/5}e(−x)dx is 0.756827 − 0.549867i.
   - The pointwise error stays below 1/(q + 1) every time.
   - The marginal total-variation distance (7 × 4 cells) is 0.0836, 0.0083 and 0.0015.
   - The proof never uses the stronger joint statement: (8)'s second identity and §5's free-address step concern only the cubes with bounded gcd.
4. **Compactness.**
   - The sequence form is equivalent to the theorem (ε = δ = 1/j, B = j).
   - All extractions are finite in number, because the clusters, gaps and blocks are bounded in terms of k and p.
   - Each gcd and order is either constant or diverging along the final subsequence. They are not both constant, since gq = m.
   - No quantity is assumed bounded uniformly without an extraction.

## Slips (none affects the proof)

- §2 does not say that a run of the selected k may have limit 0 and fall into the prefix. The text handles this ("discard"), but the theorem's C_k counts it.
- §4.1 writes "unnormalized geometric sum … at most m/(2g)". This is per class, which is what is needed.

## Recomputed and tested

`A/model_test.py`: 144 words, b ∈ {101, …, 1001}, k = 1–4. 75 of them have a prefix with the first retained digit 0.
- The telescoping and the sparse powers are exact.
- 44,054 model positions on trimmed gaps: 3,729 disagree, **all** at zero phase with an actual digit of 0 or m.
- The top-gap X equals x^p in 214 cases. In the 10 others the first interval was too short for its gap to be the top gap, as the extra diagnostic confirmed.

**Not checked:** the Weyl/Stone–Weierstrass passages and the inherited §§3–4 of continuity, beyond confirming that they are the same steps with the same hypotheses (bounded gcd, consecutive long interval, model (2)). Already accepted in PR 2/9.

## Lean

- **Scan:** the only hits are `#print axioms` lines; there is no `sorry`, `axiom`, `native_decide` and so on. The file hashes match the clone.
- **Build:** compiled on eventeo in `~/research/contrib-check-pr14-a/` (mathlib `fc4f59e5…`, Lean 4.36.0, `-DwarningAsError=true`):
  - `Continuity` exit 0 (7 s);
  - `Projection` exit 0 (3 s);
  - my `AxiomsCheck` exit 0.
- **Axioms:** `top_sum`, `remove_background`, `obstruction_with_background` and `obstruction` use [propext, Classical.choice, Quot.sound]; `separated` and `far` use [propext, Quot.sound].
- **What it proves:** the telescoping sum; (6) for |j| < q; and the scalar reduction "limit identities with a background of mass (1 − c)·length ⇒ `LocalLaw`", which feeds the unchanged conditional `obstruction`.
- **What it does not prove:** the empirical limits, the clustering, or the theorem.

## Rule breaches

None. No contributed script was run, and nothing was written under /tmp. Nothing of mine is left running on ivory or eventeo.
