# PR 126, referee A: before reading the Lean proofs (2026-12-20 14:16 UTC)

Source: `PUSH24/XII15/PROOF.md` §4 (and §0 for g, d, R, X; §3 for Lemma C).

Statements, as I read them, with every quantifier:

- Data: m ≥ 2, digit 1 ≤ x ≤ m − 1, X = x³, g = gcd(x², m), d = gcd(x³, m), R any integer with R·x² ≡ g (mod m)
  (the paper derives R·s ≡ g from R·(s/g) ≡ 1 (mod m/g)), Q ≥ 1.
- r_Q(v) = m / gcd(m, Q²(l + nR)X) for v = (l, n) ∈ ℤ² (r_Q(0) = 1). It is the reduced denominator of
  θ_Q(v) = Q²(l + nR)X/m mod 1.
- Small: v ≠ 0 and r_Q(v) < (m/d)^{1/2}/(Q|v|₂). The paper defines "small" only for v ≠ 0.
- (i) v, v′ independent ⟹ (m/d) | r(v) r(v′) Q² det(v, v′); hence r r′ ≥ m/(dQ²|v||v′|) (Hadamard, det ≠ 0).
  (Divisibility holds for all v, v′, independence needed only for the inequality.)
- (ii) l ≠ 0 ⟹ r((l,0)) ≥ m/(dQ²|l|); n ≠ 0 ⟹ r((0,n)) ≥ m/(g²Q²|n|). The second needs R x² ≡ g (uses
  R X ≡ g x); it does NOT need gcd(s/g, M) = 1 beyond that.
- (iii) any two small vectors are linearly dependent; if m ≥ Q² max(d, g⁴/d) then no small vector is on an axis,
  hence (if a small vector exists) the line they span is not an axis; if none exists any non-axis line serves.
- (iv) v ≠ 0 not small ⟹ r(v)^{−1/2} ≤ √Q (d/m)^{1/4} |v|^{1/2}. For v = 0 (if allowed) r = 1 and the RHS is 0: false.
- Corollary D: Σ|c(v)| < ∞, ℓ a line through 0 containing all small vectors, φ_v(k) = θ_v C(k,2) + β_v k + γ_v with
  θ_v ≡ θ_Q(v) mod 1. Then for every T ≥ 1 and centre k₀:
  |Σ_{v∉ℓ} c(v) E_T e(φ_v)| ≤ √Q (d/m)^{1/4} Σ_{v≠0}|c(v)||v|^{1/2} + (√m/T) Σ_{v≠0}|c(v)|.
  If Σ|c||v|^{1/2} = ∞ the paper's statement is trivial. A Lean `tsum` of a non-summable family is 0, so a Lean
  statement MUST assume summability of |c||v|^{1/2} (or state the finite case); that assumption costs nothing in
  content, provided Σ|c| < ∞ (or its consequence for the left side) is the only other one.

What would refute: an (m, x, Q, R) with det-divisibility failing, an axis bound failing, two independent small
vectors. Weak points to watch in the formalisation: which congruence on R is assumed (R x² ≡ g vs R s ≡ g, same
thing mod m; vs R(s/g) ≡ 1 mod M); whether g, d are defined by gcd of the right things (x² vs s); real vs
natural division in "m/d", "(m/d)^{1/2}"; whether `Small` requires v ≠ 0; whether "line" lets ℓ be anything; the
centre / Fejér weight conventions inherited from 124; whether the infinite corollary assumes more than
summability of the two norms (e.g. summability of the left side, which follows anyway).
