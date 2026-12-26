# PR 166, referee A: the statement before reading the proof (written 2026-12-26, after 05:47 UTC)

**Statement in my words.** For all integers b ≥ 2, s ≥ 8, with B = b^s, F = (3/2)^max(0, ω(b) − 2), for every real
S ∈ [1, 32] with B ≥ S^12·b^(19/3), A = 32/S: for all finite X ⊂ [B, bB) ∩ ℤ, Y ⊂ [0, B) ∩ ℤ with |Y| ≥ 2 and |X| ≥ 1
such that for every y ∈ Y the map x ↦ ⌊(xB + y)³/(bB²)⌋ mod B is constant on X: |X|·|Y| ≤ 1000·A·F·b^(1/3)·B.
The object is (W*) at e = 1 of W3/C4-Q.md §1 / C4-M17 (b^L = bB², x ∈ [b^(L−s−1), b^(L−s)) = [B, bB)): same window, same floor.

**What would refute it.** One (W*) rectangle with n ≥ 2 and mn above the bound. Since m ≤ (b − 1)B and n ≤ B, the claim
is empty when 1000AF·b^(1/3) ≥ (b − 1)n; with S = 1, n = 2 that is b up to about 2·10⁶ for n = 2. So no exhaustive data
can test the theorem itself; only its lemmas (the selector gcd identity, (1) with its q and M, the two-column lemma,
the counting lemma) can be tested at small b, s.

**Weakest places expected.** (a) The selector: gcd(bB, Σ c_p u_{y_p}) = G exactly, with the valuation cap v_p(bB)
and the factor 3; the same kind of slip as M17's false identity. (b) Adding ω conditions each within 1/B: the sum is
within Σ c_p / B, and c_p = b/p^{v_p(b)} can be as large as b/2; the combined phase has quadratic coefficient
3Σc_p u/(bB) whose reduced denominator must be computed. (c) Uniformity in b: F must absorb every b-dependence, e.g.
Π(1 + p^(−1/2)) grows without bound with ω, so any γ*_b factor must be in F; 3^ω or 2^ω local fibre factors must be
paid. (d) The two-column rigidity for small m. (e) The assembly's case split covering all m with n ≥ 2, and the
endpoints S = 1, S = 32.
