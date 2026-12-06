# C10J notes (2026-12-06 06:00 UTC)

**Proved** (PROOF.md, check.py exit 0): for j ≥ 1, m = 2ʲ, b = 2ᵏ, 4 ∤ k and Φ_j(k) = k ln 2 − 2328 ln(m(k ln 2 + 2)) ≥ 0
(⟺ j ≤ k/2328 − log₂(k ln 2 + 2); k₀(j) ≤ 2400j + 36369, k₀(1) as in C10):
|P(balanced)/M_j(b) − 1| ≤ 2(m+2)(932m+32)²/b + 220b^{−m/6−0.4879}. Also (i) sup_θ|χ − χ_mod| ≤ 175b^{−2m/3+0.012},
(ii) every target with |s_c − b/m| ≤ C√b against its multinomial point probability, explicit error.

**Changes against the sketch.** Threshold T₀ = b^m (not b^{C·2ʲ}); D = 233m + 8. ρ_j = 1 − 1/(6m²) from
|φ| ≤ |sin πBt|/(B|sin πt|), uniform in θ: step 5's worry dissolves. The multinomial comparison is an exact
product identity, no Stirling; Robbins is needed only to size M_j(b). The binding range condition is the L¹
bound (j ≲ k/2328), not 8ʲ ≪ b.

**Less sure, most doubtful first.**
1. Everything inherits C10's Proposition 4.5 / Lemma 6.1 constants (78, 232); I checked their statements cover
   the use (T = b^m, any T ≥ 1), not their proofs.
2. Lemma 5.1′ is C10's proof "with g_j": I checked it uses g only via 0 ≤ g ≤ 1, Σg ≥ 1, but did not re-verify
   C10's counting step line by line.
3. ρ_j's margin (0.1774 vs 1/6) is 6 %; analytic and numerical (m ≤ 4096) checks agree.
4. Float checks (lgamma, logs) are tolerance-based; the proofs do not depend on them.
5. The probe at j = 3 is too sparse to test anything; it neither supports nor contradicts.
