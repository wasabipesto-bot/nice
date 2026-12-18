# PR 74 (`two-pair`), referee A: first notes (written 2026-12-18 after reading the Lean statements, before the tests)

The contribution is Lean only; there is no written proof to read "before". These notes fix what each statement must be.

Paper (XII16 §§0, 1, 3): m ≥ 2, b = m + 1, X = x³, relation qX = mζ + τ (q ≥ 1, τ ≠ 0), D | m, N = m/D,
E(s) = τ(s − 1) + 2ζ; wall type I (s even, N | E(s)), type H (qD odd, s odd, 2N | E(s)); ε = D|τ|b/m².
Z(k) = ⌊b{F(k)/m}⌋ for every integer k, F(k) = X·C(k,2) + Xk/m + X/m².

- Lemma 1: ∀ wall s, ∀ j ≥ 1 of the type's parity: φ(k⁺) ≡ φ(k⁻) + jDτ/m² (mod 1).
- Lemma 2: ∀ k, k′, j ≥ 1 with φ(k′) ≡ φ(k) + jDτ/m², jε < 1: Z(k′) ≠ Z(k) ⇒ {u} ≥ 1 − jε (τ > 0), {u} < jε (τ < 0).
- Lemma 3: ∀ wall, j₁ < j₂ of the parity: u₁ − u₂ ≡ H/2 − Ω + nσε (mod 1); H even if (I, n even) or (H, p even).
- Proposition 4: + j₂ε < 1, ‖Ω − H/2‖ ≥ pε (non-strict) ⇒ one of the two pairs collides; tests: H even and
  ‖Ω‖ ≥ pε; ‖2Ω‖ ≥ 2pε.

What would make the Lean differ: a hypothesis not implied by the paper's (e.g. positivity of τ, i < j, a strict
separation, jε < 1 imposed in a form stronger than the paper's), a conclusion weaker (e.g. only mod-T equality of
phases without the label, only one sign of τ, only one wall type), a digit not equal to Z at negative k (truncating
rather than Euclidean division), a scale that does not divide the phase correctly, or hypotheses that cannot hold
together (vacuous). Tests: random walls of both types and both signs at small and large m, exact Fractions against
the integer dictionary; the q·D = 2 counterexample of XII16 §0 item 2 (b = 70, x = 7, q = 2, τ = −4, D = 1, c = 3);
the abstract two-miss lemma exhaustively at small T including the boundary ‖C/T‖ = pε.
Weakest expected point: the dictionary (digit = Z at negative k; δ/T = σε), and whether the "far" predicate is ≥.
