# Line E log

- 2026-12-11 02:11 UTC: started; read PLAN, BLUEPRINT-6 §0–§2, §4, IDEAS (blueprint 6), Lean statements
  `joint_count`, `exists_prefix`, `card_res_le`, `resW`, `sum_resW_le`, `es_res`, `Res`, `numE`.
- 02:20 UTC: SKETCH.md written. Key observations before proving: (a) `es_res` needs gcd(n₀, b) = 1 only in
  the case μ < 2s + λ, where it cancels n₀; keeping the factor gives Res⁺ with no coprimality (non-coprime
  low parts are a positive proportion 1 − φ(b)/b, so this is needed for "almost every root"); (b) low parts
  divisible by b^(λ+1) are genuine exceptions (digits s..s+λ of n² constant in x); (c) the inverse theorem's
  polynomial loss in δ means j may grow up to ≈ b/(10⁴ log₂ b).
