# Line E log

- 2026-12-12 02:11 UTC: started; read PLAN, BLUEPRINT-6 §0–§2, §4, IDEAS (blueprint 6), Lean statements
  `joint_count`, `exists_prefix`, `card_res_le`, `resW`, `sum_resW_le`, `es_res`, `Res`, `numE`.
- 02:20 UTC: SKETCH.md written. Key observations before proving: (a) `es_res` needs gcd(n₀, b) = 1 only in
  the case μ < 2s + λ, where it cancels n₀; keeping the factor gives Res⁺ with no coprimality (non-coprime
  low parts are a positive proportion 1 − φ(b)/b, so this is needed for "almost every root"); (b) low parts
  divisible by b^(λ+1) are genuine exceptions (digits s..s+λ of n² constant in x); (c) the inverse theorem's
  polynomial loss in δ means j may grow up to ≈ b/(10⁴ log₂ b).
- 02:20–02:22 UTC: probes. `probe.py` (exact joint counts, j = 5, 6, b ∈ {5,6,7,10}): coprime low parts χ²/df
  0.83–1.02; b | a widens the low edge (χ²/df 150 at s+2); b³ | a breaks positions well inside (up to 1,440);
  position s of n² for even b takes only one parity class (now Proposition E3.2). `probe_occ.py` (20,000 roots
  of I_b, b = 40…203): missing-value count of the middle digits matches the occupancy model in mean and
  variance; all digits: mean 4–8 s.e. above the model (edges).
- 02:23–02:30 UTC: check.py written and passed (exit 0, 93 s): Lemma P algebra (19k hits, n₀ often ≡ 0 mod b),
  Lemma C (bound attained), Lemma R (max log Π_b/log b = 1.7716 at b = 2), Lemma B, F, M1 (Reed–Solomon codes =
  exactly k-wise uniform), Prop. M error-free case, N1–N8 at extremes, I_b case table.
- 02:24–02:40 UTC: PROOF.md written. Kill criteria: neither triggered. (1) non-coprime low parts handled by
  Res⁺ + gcd split + Rankin, total exception b^−σ; (2) E2 needs j ≈ 2(e²q + ρ ln b), E1 allows j ≈ b/(10⁴ log₂ b).
  Open: the model's occupancy CLT (input, not proved); positions [s, s+λ); exponentially rare events.
