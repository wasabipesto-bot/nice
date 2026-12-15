# PR 20 referee B — foundations and first reading (written before reading the proof beyond its statement)

Started 05:00 UTC (`date -u` 05:00:36).

## A. What the earlier results prove (read by me: V2 §§0–9, c5-interior §§1–3, pr18/CHECK-B, F5B NOTES)

- **V2 Theorem C** (`PUSH24/V2/PROOF.md`, three AI referees): b ≥ 20 with IC(b) ⇒ ∃K(b) ∀k ≥ K(b), KFeasible b k ⇒ ∃n, N(n) = k·1.
  Prop IC: b ≥ 216 or b − 1 ≥ 19 prime. Theorem A: conj5 with b₀ = 216.
- **c5-interior** (PR 18, checked twice): new marginals satisfy everything V2 asks of marginals for every b ≥ 20 ⇒
  V2's Theorem C without IC, i.e. every b ≥ 20 (written, conditional on V2).
- **Lean**: `Conj5.conj5_holds` (b₀ = 4096, audited), `F5B.theoremA` (every b ≥ 216, audited).
- So `Niceness.conj5` is already proved; the only thing a new theorem can add is the bases **2 ≤ b ≤ 19**
  (and an independent route for b ≥ 20).

## B. Where V2 uses "b large" (my reading; consistent with pr18/CHECK-B List 2)

- d := p or 2p, P := d³; cube bulk law ω_{k′}(δ) on cosets of ℤ/d²; nondegenerate only if p ∤ δ. At b = 2 (p = 1,
  d = 1) every δ ≡ 0: the cube bulk is constant 0 or p, there is no near-uniform cube law at all; ℤ/p is trivial,
  the square residues carry no information. **V2's mechanism is void at b = 2**, degenerate at b = 3 (p = 2).
- Lemma 2.7/2.9 (lattice generators d_p uses e_{b−5}, e_{b−6}; collision integer X = p⁶ has second digit b − 6 ≥ 1):
  b ≥ 7. For b ≤ 6 the switch d_p (the generator moving the first moment mod p) does not exist as written.
- Lemma 4.1 (strings): p ≥ 3 (division by p − 2).
- Lemma 5.1: p ≥ 19 (separation, z < 2t₁, 3z ≤ 0.82 — the last from p ≥ 16).
- Marginals (IC / c5-interior): need Ā_c = (5/b − 3u_c)/2 ≥ 1/(2(p−1)) etc.; c5-interior's (p−1)Q ≥ 3/2 iff p ≥ 19.
  More basically the target requires S = (5/b·1 − 3u)/2 to be a probability vector inside the hull reachable
  by the square: needs u_c ≤ 5/(3b) for every c, i.e. the cube's bulk law close to uniform; for small b the cube
  law of V2 is far from uniform.
- Lemma 7.3 last line: p ≥ 9 (2p² + 5p + 25 ≤ 3p²).
- Lemma 8.1 (leading coefficients of every length class with d² | A): written proof b ≥ 20 (needs an interval
  of length b^j(b^{1/6} − 1) to contain a multiple of d²; with a large d this needs j large relative to log d).
- Lemma 3.6 signs (K₀ = 2): p ≥ 2; the square digit for residue 0 is 0 or p by sign.

## C. What the new theorem must add

For each b in 2..19 (or uniformly): a near-uniform cube bulk law (V2's needs d | p-structure that fails),
reachable square marginals with all target entries, an invertible Jacobian with a bound fixed before m, generators of
the lattice Λ = {Σv = 0, Σ c v_c ≡ 0 mod p} realised by switches (V2's d_p needs b ≥ 7), length classes with
leading coefficients divisible by the new denominator, and the residue class mod p of n. All of these with the order
of choices kept: denominator and marginals fixed before m, m before B_*, switches from B_*, V₀ last.

## D. The statement (read only §0 statement)

For every b ≥ 2 ∃K_b ∀k ≥ K_b: KFeasible b k ⇒ ∃n ≥ 1, N(n) = k·1 (digits of n² then n³, Lean `word b 2 3 n`).
This uses the pinned KFeasible directly (not the criterion), so it is literally conj5's inner clause for every b ≥ 2;
with b₀ = 2 it implies `Niceness.conj5`. Refutation: one b (necessarily ≤ 19 given the above) and infinitely many
feasible k with no k-nice n — not testable by computation (K_b unevaluated). Testable: (1) KFeasible vs the PR's
criterion "kb ≢ 1 (mod 5), k even if b ≡ 3 (mod 4)" for b = 2..30, k ≤ a few hundred; (2) the local lemmas
(repunit square words, cube grid, switch counts) at small b and small L by exact arithmetic; (3) every numerical
table.

Expected weakest points: the cube law at small b (uniformity must come from somewhere new: the PR says a long
repunit denominator d and "complete grid"); whether "boundedly many transitions per state" is bounded
independently of m (if it grows with m, the comparison error is not O(1)·m^0 and the Jacobian argument fails);
binary: the lattice is just {Σv = 0} (p = 1) so one generator e_1 − e_0 suffices, but the switch must realise it;
whether the error budget (6/L in square purity) is fixed before m and is small enough against the Jacobian's ι, and
whether L (hence d, P) is fixed before m; Lemma 8.1 with a huge d.
