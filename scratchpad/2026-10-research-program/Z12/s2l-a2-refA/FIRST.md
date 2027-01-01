# S2L-A2 referee A: own passage from the top coefficient to the pair (t₂, t₃), written before reading W1–W6

Read at this point: Theorem A's statement (§0.2 of the cited proof), the A2 report up to and including its W0 set-up
(n = X₀ + (b − 1)m, γ₃ = (b − 1)³t₃, γ₂ = (b − 1)²(t₂ + 3X₀t₃), δ ≥ 1/(4τ), X₀ ≤ n_max ≤ 2|J| ≤ 4(b − 1)M,
D_j ≤ b·n_max^j), and the statement of Lemma W (box if 2^919·b⁴·τ^182 ≤ B). W1–W6 are unread.

Theorem A: |Σ_{0≤m<M} e(P(m))| ≥ δM ⇒ ∃ 1 ≤ Q ≤ 2^(a_d)δ^(−e_d), ‖Qγ_d‖ ≤ 2^(c_d)δ^(−f_d)M^(−d);
(a, e, c, f) = (31, 10, 74, 26) at d = 3 and (6, 2, 16, 6) at d = 2.

## Derivation

**Step 1 (cubic, d = 3).** S_c = Σ_{m<M} e(P(m)), |S_c| = δM. So 1 ≤ Q₃ ≤ 2^31δ^(−10) and Q₃γ₃ = a + ε₃ with a ∈ ℤ,
|ε₃| ≤ 2^74δ^(−26)M^(−3).

**Step 2 (classes mod Q₃ in m).** For m = s + Q₃m″ the rational part (a/Q₃)m³ = (a/Q₃)(s + Q₃m″)³ equals
(a/Q₃)s³ + integer·m″ + integer·m″² + integer·m″³, since every term with m″ carries Q₃^j/Q₃ ∈ ℤ (j ≥ 1). So modulo 1,
P(s + Q₃m″) = const + R_s(m″) + ψ(m″), with ψ(m″) := (ε₃/Q₃)(s + Q₃m″)³ and R_s a real quadratic in m″ whose m″²
coefficient is Q₃²γ₂ (the γ₁, γ₀ terms are of lower degree). There are Q₃ classes, of sizes K_s ≤ ⌈M/Q₃⌉ ≤ 2M/Q₃
(needs Q₃ ≤ M). Σ_s |S_s| ≥ δM ⇒ some s has |S_s| ≥ δM/Q₃.

**Step 3 (remove ψ by partial summation).** ψ is a function of m = s + Q₃m″ ∈ [0, M), monotone there, with total
variation ≤ |ε₃|M³/Q₃ =: V ≤ 2^74δ^(−26). With Z_k := Σ_{m″<k} e(R_s(m″)), Abel summation gives
|S_s| ≤ max_k |Z_k|·(1 + 2πV). So some k ≤ K_s has |Z_k| ≥ Y := δM/(Q₃(1 + 2πV)). Since 1 + 2πV ≤ (1 + 2π)2^74δ^(−26)
(as 2^74δ^(−26) ≥ 1), Y ≥ δ^27M/(7.29·2^74·Q₃). And δ′ := |Z_k|/k ≥ Y/K_s ≥ δ^27/(2·7.29·2^74) ≥ 2^(−78)δ^27.

**Step 4 (quadratic, d = 2).** Theorem A on Z_k (length k, density δ′) gives 1 ≤ Q₂ ≤ 2^6δ′^(−2) ≤ 2^162δ^(−54)
and ‖Q₂Q₃²γ₂‖ ≤ 2^16δ′^(−6)k^(−2). The delicate point is that k may be much smaller than K_s. Write
δ′^(−6)k^(−2) = δ′^(−4)(δ′k)^(−2) = δ′^(−4)|Z_k|^(−2) ≤ δ′^(−4)Y^(−2). Then
‖Q₂Q₃²γ₂‖ ≤ 2^16·2^312δ^(−108)·(7.29·2^74)²Q₃²δ^(−54)M^(−2) ≤ 2^(16+312+154)·Q₃²·δ^(−162)M^(−2)
  ≤ 2^482·2^62δ^(−20)·δ^(−162)M^(−2) = 2^544·δ^(−182)·M^(−2)   (using Q₃² ≤ 2^62δ^(−20)).
If instead one keeps k^(−2) ≤ Y^(−2) with δ′^(−6), the exponent becomes δ^(−236). So the economy δ′k = |Z_k| is what
gives 182, and I expect the report's 182 to come from exactly this.

**Step 5 (the pair, exact identity).** Put q := Q₂Q₃²(b − 1)³. Then
  q·t₃ = Q₂Q₃·(Q₃γ₃) = Q₂Q₃(a + ε₃),   so ‖q t₃‖ ≤ Q₂Q₃|ε₃|;
  q·t₂ = (b − 1)·Q₂Q₃²γ₂ − 3X₀·Q₂Q₃·(Q₃γ₃) = (b − 1)·Q₂Q₃²γ₂ − 3X₀Q₂Q₃a − 3X₀Q₂Q₃ε₃,
  so ‖q t₂‖ ≤ (b − 1)‖Q₂Q₃²γ₂‖ + 3X₀Q₂Q₃|ε₃|.
Also q ≤ 2^162δ^(−54)·2^62δ^(−20)·(b − 1)³ = 2^224·δ^(−74)(b − 1)³.

**Step 6 (into a box).** r_j := u_j/q with u_j nearest to q t_j. The pair (r₂, r₃) has lcd ≤ q, and A1 Lemma 2 makes
every rational pair of lcd ≤ B a box centre. Offsets D_j‖t_j − r_j‖ = D_j‖q t_j‖/q, with D₃ ≤ b n_max³ ≤ 64b(b−1)³M³ and
D₂ ≤ 16b(b−1)²M²:
  D₃‖qt₃‖/q ≤ 64b(b−1)³M³·Q₂Q₃|ε₃|/(Q₂Q₃²(b−1)³) = 64bM³|ε₃|/Q₃ ≤ 2^80·b·δ^(−26);
  D₂‖qt₂‖/q ≤ 16b(b−1)²M²·[(b−1)·2^544δ^(−182)M^(−2) + 12(b−1)M·Q₂Q₃·2^74δ^(−26)M^(−3)]/(Q₂Q₃²(b−1)³)
            ≤ 2^548·b·δ^(−182) + 192·2^74·b·δ^(−26) ≤ 2^549·b·δ^(−182).
With δ ≥ 1/(4τ): q ≤ 2^372·b³τ^74, offset₃ ≤ 2^132·b·τ^26, offset₂ ≤ 2^913·b·τ^182.
**My sufficient condition:** max(2^372b³τ^74, 2^913bτ^182) ≤ B, implied by 2^913·b³·τ^182 ≤ B. The report's
2^919·b⁴·τ^182 ≤ B is stronger, so it is sufficient if its steps are as mine. Also needed: Q₃ ≤ M (for K_s ≤ 2M/Q₃),
i.e. M ≥ 2^31δ^(−10), which the short-class condition (b10) should give (M ≥ 4B).

## Where I expect delicacy

1. The δ′k = |Z_k| economy in Step 4, and whether k ≥ 1 is guaranteed (yes: |Z_k| ≥ Y > 0 forces k ≥ 1).
2. The sign/centring: γ₂ involves t₂ + 3X₀t₃ with X₀ ~ n_max/3, not small. The identity in Step 5 must carry
   3X₀Q₂Q₃ε₃, and X₀|ε₃| is controlled only because X₀ ≤ 4(b − 1)M. This is what would fail if the classes were not
   expanded about a point of the band (or if n_max/|J| were unbounded, i.e. without Lemma B(iii)).
3. Theorem A needs δ ≤ 1 and applies to sums starting at m = 0: the initial segment Z_k is of that form.
4. The box cover: a rational pair with lcd ≤ B is a centre (A1 Lemma 2, refereed), and "offset ≤ B mod D_j" is what the
   box needs. The frequency is then in the box even if it lies on the box edge (|k_j − D_jr_j| = B is included).
5. The consequence |N(k)| < |J|/τ sums over at most b − 1 admissible classes: (b − 1)|J|/(bτ) < |J|/τ.
