# PR 116, referee A: first notes (statement before assessment)

Order note: this contribution is Lean only, so the statements were read in the Lean files themselves; the
mathematical target was read in `contrib/lumen/half-353/PROOF.md` §2 (equations (2), (3)) and its use in §3.

**(2), in words.** For every real β, every 0 < η ≤ 1, every natural H ≥ 16/η, every 0 < ε ≤ η/32 (the written
text; zero tolerance would be an extension): if at least ηH of the integers l ∈ [1, H] have ‖lβ‖ ≤ ε, then there
exists an integer q with 1 ≤ q ≤ 8/η and ‖qβ‖ ≤ 16ε/(ηH).

**(3), in words.** For all reals A, B, all integers 1 ≤ N ≤ M, every 0 < d ≤ 1 with M ≥ 2¹⁴d⁻⁴: if
|Σ_{0≤x≤N−1} e(Ax² + Bx)| ≥ dM, then ONE integer q with 1 ≤ q ≤ 32d⁻² satisfies BOTH ‖2qA‖ ≤ 2⁸d⁻⁴M⁻² and
‖2qB‖ ≤ 2¹²d⁻⁴M⁻¹.

**What §3 needs from (3).** Applied to the l-th difference of a real cubic in m, of length N = M − l (so N < M,
possibly N much smaller than M), with d = d_l = |difference sum|/M ∈ [1/(8T²), 1], under M ≥ 2²⁶T⁸ (which gives
M ≥ 2¹⁴ d_l⁻⁴). It needs: the same q for both coefficients (identity 4qlc³α₂ = c(2qB) − (cl+2n₁)(6qlγ₃)); q ≤ 32d⁻²
(both q ≤ 2¹¹T⁴ and d_l ≤ √(32/q)); the constants 2⁸, 2¹² or better; the sum with a constant phase term
(removed by taking the modulus; not part of the statement).

**What would refute a formalisation.** A hidden hypothesis (N = M, N ≥ some size, integrality of A, B, d a
reciprocal, ε > 0 needed where ε = 0 is used), a lower bound using N instead of M, two different q's, a
definition of ‖·‖ or e(·) that differs (e.g. round with a different convention, a missing 2π), weaker
constants, `sorry`/axioms beyond the standard three.

**Where a proof of this shape is weakest.** The linear coefficient (written proof's progression/monotone
representative argument is delicate when N is small relative to q and M); the spacing lemma's "reduce the
fraction" step (the written proof is terse). The Lean files replace both by different arguments; only the
statements and the compile matter for the record.
