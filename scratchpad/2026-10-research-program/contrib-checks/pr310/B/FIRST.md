# PR 310, referee B: FIRST (written from the recorded text and the definitions, before the contributed argument)

## What the record says (C4.37, TRANSFER.md §3, fourth paragraph and display (6))

Setting (§1): b, c, γ with 100γ < min(c, 1 − 4c); T ≤ i ≤ d; m = ⌊ci⌋, r = i − m, R_* = b^r, β = R_*/N > 0,
D = ⌈b^(m+γi)⌉, w ≍ b^(−m−3γi); I = [1/2, 3/4) cut into ⌈|I|b^(m+3γi)⌉ half-open intervals J of length w;
t = (j + ξ)/N uniform on the grid points of I; z(t) = R_*(t², t³) mod 1; "averages are over grid points".
§3, third paragraph: H = ⌊b^(−γi)/β⌋ ≫ b^(4γi); A(t, z) = H^(−1)Σ_{h<H} F(z + hβP′(t)), P′ = (2t, 3t²); F the
convolution, ‖F‖∞ ≤ 2, ‖∇F‖∞ ≪ D, degree ≤ D (so |A|² has degree ≤ 2D and sup ≤ 4).

Fourth paragraph, sentence by sentence:
1. "Cauchy–Schwarz": |E_t G(t)A(t, z(t))|² ≤ E_t|G|²·E_t|A(t, z(t))|² ≤ E_t|A(t, z(t))|² for |G| ≤ 1; both
   means over the same grid points of I (G depends on t only; nothing more is used of it).
2. "Freezing t in its first argument on each J costs O(DHβw) = O(b^(−3γi)) by the gradient bound": for t ∈ J
   replace A(t, z(t)) by A(t_J, z(t)), t_J ∈ J fixed, spatial argument z(t) UNCHANGED; implied constant absolute
   (given the gradient constant of F), uniform in all parameters; DHβw ≤ 2b^(m+γi)·b^(−γi)·b^(−m−3γi)
   = O(b^(−3γi)) uses Hβ ≤ b^(−γi) (from the floor) and Dw ≪ b^(−2γi).
3. "Apply (4)": the family g_J = |A(t_J, ·)|²/4 (degree ≤ 2D, sup ≤ 1), giving
   |E_t|A(t_J(t), z(t))|² − Σ_J Pr(J)·∫|A(t_J, z)|²dz| ≪ b^(−5γi); Pr(J) the share of grid points in J.
4. "Unfreeze t with continuous uniform measure on each J at the same cost": replace ∫|A(t_J, z)|²dz by
   (1/|J|)∫_J∫|A(t, z)|²dz dt; same gradient bound, cost O(DHβw).
5. "Replacing Pr(J) by w/|I| costs O(1/(Nw)) in total": Pr(J) = (Nw + O(1))/(N|I| + O(1)); summed over J against
   values ≤ 4 the cost is O(#J/(N|I|)) = O(1/(Nw)). Here the SAMPLE is replaced by an INTEGRAL over I.
6. Display (6): (1/|I|)∫_I∫|A|²dz dt = Σ_k|F̂(k)|²·(1/|I|)∫_I|p_k(t)|²dt, p_k(t) = H^(−1)Σ_h e(hβk·P′(t))
   (Parseval at fixed t, then Fubini). Implied constants of the paragraph: absolute (depending on c, γ only through
   the parameter relations), for b large.

## The cost of moving the time, my own derivation

At fixed z: A(t, z) − A(u, z) = H^(−1)Σ_h [F(z + hβP′(t)) − F(z + hβP′(u))]; displacement
hβ(2(t − u), 3(t² − u²)) = hβ(t − u)·(2, 3(t + u)). With the ℓ¹ Lipschitz bound |F(x) − F(y)| ≤ 8πD·|x − y|₁:
|A(t, z) − A(u, z)| ≤ 8πD|β||t − u|(2 + 3|t + u|)·H^(−1)Σ_{h<H}h = 8πD|β||t − u|(2 + 3|t + u|)(H − 1)/2.
With |t + u| ≤ 2 (t, u ∈ [0, 1]): ≤ 64πD|β|H|t − u| (generous: (H − 1)/2 ≤ H and 2 + 3|t + u| ≤ 8).
On the sample (t, u ∈ [1/2, 3/4)): 2 + 3|t + u| < 6.5, so the sharp constant is 26π·D·(H − 1)·|β|·|t − u|.
Power: ||A(t)|² − |A(u)|²| ≤ (|A(t)| + |A(u)|)·|A(t) − A(u)| ≤ 4·64πDH|β|w = 256πDH|β|w (|A| ≤ 2 needs
|F| ≤ 2; at H = 0 A = 0). Spatial mean (diagonal Σ|a_k|²|p_k(t)|² = grid mean of |A(t, ·)|² on any grid of order
q > 2D, C4.89): mean of a pointwise difference, the same bound, no sum over frequencies. Expected measured ratio
change/(D·H·|β|·w) ≤ 4·26π·(H − 1)/H ≈ 104π for the power, well under 256π (room about 2.5).
At the record's parameters: cost ≤ 256π·b^(−γi)·Dw ≤ 512π·b^(−3γi) using D ≤ 2b^(m+γi), w ≤ b^(−m−3γi).

## Staying on the sample (what replaces steps 4 and 5)

Cells s = 0..M−1, cell s = [1/2 + sw, 1/2 + (s + 1)w), w = 1/(4M); tag(t) = 1/2 + ⌊(t − 1/2)/w⌋·w, so
0 ≤ t − tag(t) < w. Freezing at τ_s = left endpoint of cell s. The count-weighted target of (4) is
Σ_s (n_s/n)·diag(τ_s) = (1/n)Σ_j diag(tag(t_j)) EXACTLY (regroup the sample by cells; no condition on the counts,
empty cells contribute nothing). Unfreezing on the sample: |E_j diag(tag t_j) − E_j diag(t_j)| ≤ cost. And
E_j diag(t_j) = Σ_k|a_k|²·ρ_k, ρ_k = E_j|p_k(t_j)|² (exchange of finite sums). End statement on the sample:
|E_j|A(t_j, Z_j)|² − Σ_k|a_k|²ρ_k| ≤ 2·cost + (bound of (4)) ≤ (1024π + 4)b^(−3γi); with C–S in front,
|E_j G_j A(t_j, Z_j)|² ≤ Σ_k|a_k|²ρ_k + (1024π + 4)b^(−3γi). It differs from (6): ρ_k is a sample mean, not
(1/|I|)∫_I; no Pr(J) → w/|I| step, no O(1/(Nw)) term; it bounds nothing about ρ_k (decay is the sixth paragraph).

## Hypotheses each step needs (else it must fail)

Lipschitz of F (without it the motion cost is unbounded); |F| ≤ 2 (the factor 4 = sup of |A(t)| + |A(u)|);
|t + u| bounded (times in [0, 1]); tag in the SAME half-open cell, |t − tag| ≤ w; the spatial point Z_j that of
the ORIGINAL time in both raw and frozen (moving Z with the time costs R_*·O(w)·D, not small); the target weighted
by actual counts (equal weights 1/M differ by O(1/(Nw)) with unequal counts); grid order q > 2D for the diagonal;
|G| ≤ 1 (|G| ≤ 2 multiplies the right side by 4); G a function of the time only is not needed for C–S itself.

## Degenerate cases (expected)

H = 1: A = F(z), no motion, cost term positive but change zero (ratio 0). H = 0: Lean's 1/0 = 0, A = 0, p_k = 0,
every side 0. β = 0: A = F, change 0. β < 0: |β| in the cost; the bound symmetric. t on a left endpoint: tag = t.
Unequal counts and one-point cells: the tagged identity is exact regardless. Empty window: Lean's mean is 0 on
both sides (0 ≤ bound). D = 0: F constant, Regular 0 F forces constancy, cost 0, changes 0.

## Where I expect a formal statement to fall short

`Regular` is assumed, not derived from the record's F; the cost is stated with 256π, |t + u| ≤ 2 room; the end
statement is sampled, not (6); `frozen` carries the record's hypotheses so `on_sample` has range b ≥ 500,010; the
record's H = ⌊b^(−γi)/β⌋ is replaced by the hypotheses H ≥ 1, H|β| ≤ b^(−γi).
