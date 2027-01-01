# FIRST.md (referee B, pull request 342), written 2027-01-01 18:05 UTC before reading the contributed notes or Lean

Sources used: `cube-lifts/NOTES.md` §5 lines 265-326 (step (3), display (8)); entry C4.97 and `uniform-transfer`
(`UTBound.bound`, `UTRecord.uniform`, `UTRate.startBase`); claim issue 341. Nothing of `grid-size/` read yet.

## What the record needs (C4.41 §5 (3) and (8))

Setting: b = pQ = 10s, Q ≥ p^(7+δ), δ > 0, M = p^(2s), N = B/((b−1)M) with B = b^s (the grid x/B, x ≡ x₀ mod
(b−1)M; so N = b^s/((b−1)p^(2s)), real, in general not an integer). The estimate used is C4.97's display (1)
at depth d = s (the record: "through s"), which needs, word for word from `UTBound.bound`:
  (R1) 2 ≤ b;  (R2) 0 < c, 0 < γ, 100γ < min(c, 1 − 4c);  (R3) T = ⌈100/γ⌉ ≤ d = s;  (R4) d ≤ b/10 (natural
  division: s ≤ 10s/10 = s, holds with equality);  (R5) b^((1−c+6γ)s) ≤ N (real power);  (R6) startBase γ =
  ⌈16^(4/γ)⌉ ≤ b;  and 3b ≤ 4#Z, which C4.41 §5 (2) replaces by #Z ≥ 7s on [1/2, 199/200): NOT delivered by C4.97
  (its window is [1/2, 3/4)); this is the analytic part outside the claim.
Step (3) writes ε = 1/8 − 1/(8+δ) = δ/(8(8+δ)) (exact: 1/8 − 1/(8+δ) = (8+δ−8)/(8(8+δ))). So 0 < ε < 1/8 for all
δ > 0, ε → 1/8 as δ → ∞; no upper limit on δ is needed for ε > 0.

(a) p ≤ b^(1/8−ε): from b = pQ ≥ p·p^(7+δ) = p^(8+δ), p ≤ b^(1/(8+δ)) and 1/(8+δ) = 1/8 − ε exactly. (Needs p ≥ 1
real powers; p ≥ 2 natural.) This uses only Q ≥ p^(7+δ); no constant depends on p.
(b) N ≥ b^((3/4+ε)s): N = b^s/((b−1)p^(2s)) ≥ b^s/((b−1)·b^((1/4−2ε)s)) = b^((3/4+2ε)s)/(b−1) > b^((3/4+2ε)s − 1).
So N ≥ b^((3/4+ε)s) as soon as b^(εs) ≥ b − 1, in particular when εs ≥ 1 (then b^(εs) ≥ b > b − 1). Explicit
size: s ≥ 1/ε = 8(8+δ)/δ. The loss b − 1 is paid by ONE unit of εs; with b − 1 replaced by b the same holds.
(c) Choice of c, γ: any c, γ with (R2) and 1 − c + 6γ ≤ 3/4 + ε (the record writes <) gives (R5) from (b),
since b ≥ 1 and the exponent comparison is monotone. A natural explicit choice: c = 1/4 − ε/2, γ = ε/100. Then
1 − 4c = 2ε; min(c, 2ε) = 2ε iff ε ≤ 1/10 (exactly: δ/(8(8+δ)) ≤ 1/10 iff 10δ ≤ 64 + 8δ iff
δ ≤ 32), else = c = 1/4 − ε/2 ∈ (3/16, 1/5). In both cases 100γ = ε < min: ε < 2ε and ε < 1/8 < 3/16 ≤ c.
1 − c + 6γ = 3/4 + ε/2 + 6ε/100 = 3/4 + (14/25)ε = 3/4 + 0.56ε < 3/4 + ε (strict, for every ε > 0). 0 < c < 1/4.
So the coordinator's "0.56ε" is what I get for this choice.
(d) Depth: T = ⌈100/γ⌉ = ⌈10⁴/ε⌉ = ⌈8·10⁴(8+δ)/δ⌉ ≤ s. This implies εs ≥ 10⁴ ≥ 1, so (b) needs nothing beyond
the depth condition. T is "fixed" in the record only in the sense of independent of b; it grows like 6.4·10⁵/δ.
(e) startBase γ = ⌈16^(400/ε)⌉ = ⌈16^(3.2·10⁶(8+δ)/δ)⌉ ≤ b = 10s. This is the binding size: it forces
s ≥ startBase/10, far beyond T.
(f) The floor (8): L = ⌊c_δ N 4^(−s)⌋ > 0 iff c_δ N ≥ 4^s. With 340's form rowsNeeded = ⌊αN/(8·4^s)⌋ it is
αN ≥ 8·4^s. From (b): N ≥ b^((3/4+ε)s) ≥ b^(3s/4). If b ≥ 16 then b^(3/4) ≥ 8, N ≥ 8^s, and αN/(8·4^s) ≥
α·2^s/8 ≥ 1 once 2^s ≥ 8/α, e.g. s ≥ ⌈8/α⌉ (2^s ≥ s + 1 > s). Explicit inequality: α·b^((3/4+ε)s) ≥ 8·4^s.
No hidden asymptotic needed if b ≥ 16 is available; b = 10s with s ≥ T ≥ 10⁴/ε ≥ 8·10⁴ gives b ≥ 8·10⁵ without
startBase. Without (b) (i.e. without N ≥ b^(3s/4)) the floor can be 0: e.g. δ = 0 is not allowed (ε = 0).
(g) Density of the record: (z)_(2s)/b^(2s) ≥ 4^(−s) for z ≥ 7s, b = 10s (each factor (7s − j)/(10s) ≥ 1/2 for
j < 2s); C4.41 writes c_δ N (7s)_(2s)/b^(2s) ≥ c_δ N 4^(−s). 340's L = ⌊δ'N/(8·4^s)⌋ carries an extra 1/8.

## Sizes at the two points (my arithmetic, to be checked by program)
δ = 1: ε = 1/72; c = 1/4 − 1/144 = 35/144; γ = 1/7200; T = 720,000 (exact, 100/γ integral); 1 − c + 6γ =
3/4 + 0.56/72 = 3/4 + 7/900; startBase = 16^28800 = 2^115200 (exact integer, ceiling trivial); s ≥ 2^115200/10.
δ = 1/64: ε = 1/4104; c = 1/4 − 1/8208; γ = 1/410400; T = 41,040,000; startBase = 16^1641600 = 2^6566400.

## Where I expect a formal statement to be weakest
- (c) `grid` vs 338's `density`: ℕ-subtraction b − 1 and casts (ℕ→ℝ before or after subtracting); b^s as a real
  power vs a natural power; whether `GSLink` proves them equal or merely assumes.
- (d) the floor: whether positivity silently needs b ≥ 16 (or b ≥ something) that `sizes` does not state, or
  uses N ≥ b^((3/4+ε)s) with b ≥ 1 only; whether `rows` is literally 340's `rowsNeeded` (argument order, 8, 4^s).
- (e) `prefix_rows`: whether it concludes `prefixCount` with L = rows, and whether L ≥ 1 (needed by `from_counts`)
  is delivered inside it or only by a separate `floor_bound` not composed; whether the size hypotheses (δ' ≤
  share/p_T with δ' here the 340 density parameter) are consistent with the chosen γ, T; whether the two analytic
  hypotheses (start, increments on the wide window for all 7s-digit alphabets and all ξ) are all that is added.
- Hypotheses that may be vacuous: Q ≥ p^(7+δ) as a real power with b = pQ = 10s; T ≤ s with b = 10s ≥ startBase.
  These are jointly satisfiable (p = 2, Q = 5s, s ≥ 2^115200/10 at δ = 1), but only far beyond computation.
