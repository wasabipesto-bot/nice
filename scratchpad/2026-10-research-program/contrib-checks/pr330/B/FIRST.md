# FIRST.md (referee B, pull request 330), written before reading the contributed proofs

Read so far: `TRANSFER.md` §1 and §3 (recorded text of C4.37), the entries C4.91 and C4.92 of `EXPERIMENTS.md`,
the Lean sources of `HighLag.estimate`, `HighLag.saving`, `HighLag.response`, `HighLag.W`, `NearVertex.window`,
`mem_window`, `Translated.steps`, `steps_lower`, `Params`, `record_params`, `match_response`, `Translate.pulse`,
`slope`, `Sampled.realAvg`, `Parent.radius`, `mem_radius`, `ShellEnergy.box`, `height`, and of the five
contributed modules the STATEMENT lines only (no proof body, no NOTES, no check.py).

## 1. The record's continuous response and what the record needs of it

Display (6) of §3: (1/|I|)∫_I∫|A|² dz dt = Σ_k |F̂(k)|²·Q_k with |I| = 1/4 and
Q_k = 4∫_[1/2,3/4) |H^(−1) Σ_(h<H) e(hβ k·P′(t))|² dt, k·P′(t) = 2k₁t + 3k₂t². H = ⌊b^(−γi)/β⌋, β = R_*/N,
R_* = b^(i−m), m = ⌊ci⌋. The sixth paragraph: for K′ = |k|∞ > b^(m/3) (strict), "each integral average is
O(a + (1 + βK′)/(aβK′H)) = O(b^(−γi))" with a = b^(−γi); with Σ|F̂|² ≤ 4 the high part is O(b^(−γi)) and its square
root b^(−γi/2) fits in (5). So the record needs, for every k with b^(m/3) < |k|∞ (and in the sum only |k|∞ ≤ D occur),
Q_k ≤ C·b^(−γi) with C depending at most on c, γ, for b large. The record's argument is a change of variables on the
set where |2u + 6vt| ≥ aK′ (length of the rest O(a)). Nothing in the record needs a bound for K′ ≤ b^(m/3).

## 2. From a sampled bound valid for every shift to the integral (my own derivation)

Let f be continuous on ℝ (here f(t) = |H^(−1)Σ_(h<H) e(hβ(2ut + 3vt²))|², continuous, 0 ≤ f ≤ 1). Take N′ = 4n with n
a positive integer. For a real shift x the window of C4.91 is W(N′, x) = {j ∈ ℤ : 1/2 ≤ (j + x)/N′ < 3/4}
= Ico ⌈2n − x⌉ ⌈3n − x⌉. For 0 ≤ x < 1: ⌈2n − x⌉ = 2n (x = 0 gives 2n; 0 < x < 1 gives 2n − x ∈ (2n − 1, 2n)), and
likewise ⌈3n − x⌉ = 3n, so W = {2n, …, 3n − 1}, exactly n indices. At x = 1 the window is {2n − 1, …, 3n − 2} (still
n indices) and the POINT set {(j + 1)/4n} equals the point set at x = 0, so the mean at x = 1 equals the mean at x = 0;
in any case {1} is null, so the value at x = 1 does not matter for the integral. Write
L_n(x) = n^(−1) Σ_(j=2n)^(3n−1) f((j + x)/(4n)) (the sample mean for 0 ≤ x < 1). Then
∫₀¹ L_n(x) dx = n^(−1) Σ_j ∫₀¹ f((j + x)/(4n)) dx = n^(−1) Σ_j 4n ∫_(j/4n)^((j+1)/4n) f(s) ds = 4∫_(1/2)^(3/4) f,
substituting s = (j + x)/(4n), ds = dx/(4n); the n intervals [j/4n, (j+1)/4n), j = 2n … 3n − 1, abut and tile
[1/2, 3/4). If L_n(x) ≤ B for every x ∈ [0, 1) then 4∫f = ∫₀¹ L_n ≤ B (L_n continuous, so integrable; the endpoint
is null). If N′ is not a multiple of four the window's size depends on x and the points do not tile exactly: the
identity then needs a different weighting (mutant: N′ = 4n + 1).

Which N′ does C4.91 allow: `estimate` needs N ≥ 8, β > 0, K > 0, H > 0, 16·(HβK) ≤ N, for every real ξ. With
N′ = 4n: n ≥ 2 and n ≥ 4HβK. Any integer n ≥ max(2, 4HβK) works; n > max(2, 4HβK) works with room. Because n is free
(auxiliary), the step condition 16HβK ≤ N of C4.91 disappears from the continuous statement: that is the whole
gain. Fixed n = 2 works only when HβK ≤ 1/2 (mutant).
Expected continuous statements then: for H ≥ 1, β > 0, K = max(|u|, |v|) > 0: Q ≤ 1/H + 832/√(HβK); with a > 0,
aH ≥ 1, a²HβK ≥ 1: 1/H ≤ a and 832/√(HβK) ≤ 832a, so Q ≤ 833a.

## 3. Rate and gap at the record's scales

G = b^(γi), β = b^(i−m)/N, H = ⌊G^(−1)/β⌋. From `record_params`: G ≥ 16, N ≥ 8, β > 0, G⁵β ≤ 1 (and 16D ≤ N).
`steps_lower`: 2G·Hβ ≥ 1 (H ≥ 1/(Gβ) − 1 and Gβ ≤ G^(−4) ≤ 1/2). Hence 1/H ≤ 2Gβ ≤ 2G^(−4). For K ≥ 2G^14:
HβK ≥ K/(2G) ≥ G^13, √(HβK) ≥ G^6.5, 832/√(HβK) ≤ 832·G^(−6.5) ≤ G^(−4) iff G⁵ ≥ 832² = 692,224; 16⁵ = 1,048,576.
So Q ≤ 3G^(−4) = 3b^(−4γi). Smallest K for which the arithmetic works from the bound alone (worst case 1/H = 2G^(−4),
Hβ = 1/(2G)): 832/√(HβK) ≤ G^(−4) needs K ≥ 2·832²·G^9 ≈ 1.38·10^6·G^9, well below 2G^14 once G⁵ ≥ 692,224.
Gap: 2G^14 ≤ b^(m/3) ⟸ 1 + 14γi ≤ m/3 (2 ≤ b) ⟸ m ≥ 3 + 42γi; m = ⌊ci⌋ > ci − 1 > 100γi − 1, and
100γi − 1 ≥ 3 + 42γi iff γi ≥ 2/29; γi ≥ 100 gives a margin of 5796 in m. At γi = 100: 1401 ≤ m/3 with m ≥ 10000.
The record needs O(b^(−γi)); 3b^(−4γi) is stronger (explicit constant, exponent 4). High set: |k|∞ > b^(m/3), real
radius; `mem_radius` splits ℤ² exactly into box(⌊b^(m/3)⌋ + 1) = {|k|∞ ≤ b^(m/3)} and its complement. Range of a
statement with the record's hypotheses but without d ≤ b/10: b ≥ 2 and γi ≥ 100 with γ < 1/500, so i ≥ 50,001. At
b = 2, γi = 100: 3·2^(−400) ≈ 1.16·10^(−120) against the trivial bound 1.

## 4. Degenerate cases

H = 1: f ≡ 1, Q = 1; the bound reads 1 ≤ 1 + 832/√(βK): true; `decay` needs a ≥ 1: 833a ≥ 1 true. At the record's
scales H ≥ G³ so H = 1 never occurs. H = 0: Lean's division gives pulse 0, Q = 0 (excluded by H > 0 anyway).
K = 0 (k = 0): f ≡ 1, Q = 1, while Lean's 832/√0 = 0 makes the bound 1/H: FALSE for H ≥ 2, so K > 0 is needed.
β ≤ 0: Lean's √ of a negative is 0; at β < 0 the bound would read 1/H, false in general (the same as C4.91).
Stationary phase inside the window: k = (−2, 1): 2ut + 3vt² = −4t + 3t², derivative 6t − 4 = 0 at t = 2/3 ∈ [1/2, 3/4);
C4.91 covers it (curved case, K ≤ 10|v|), so the continuous bound must hold there; expected size of Q there
≍ 1/H + 1/√(HβK) (the stuck interval has length ≍ (βK)^(−1/2)... times the Fejér mass), consistent with the bound.

## 5. Where I expect a proof of this shape to be weakest

(a) `indices`/`exactly`: the ceiling arithmetic at x = 0 and the cast of 4n (N′ real); the mean over `W` vs the
explicit sum (division by #W = n; n = 0 gives 0 = 0). (b) `average`: the interval integral ∫ over (0..1) against
the set integral over Ico [1/2, 3/4); integrability; the strip substitution and its factor 4n. (c) `pulse_transfer`:
`HighLag.response` at (k.1, k.2) vs `Sampled.realAvg` of ‖pulse‖² (`match_response` direction), the shift range
[0, 1) vs "every real ξ". (d) The glue: K given as max |k.i| cast to ℝ (the same as C4.91's hk). (e) `high`: the
strict K > b^(m/3) through `mem_radius`, β = level/N, G = b^(γi) as a real power, 3G^(−4) = 3b^(−4γi) as rpow.
