# PR 162 referee A: statement before the proof

Objects (NOTES "Result"): b ≥ 3 integer; for 1 ≤ d ≤ ⌊b/2⌋, T_d(b) = #{0 ≤ v < b^d : the d low base-b digits of v² and
the d low digits of v³ (zero padded) are 2d pairwise distinct values}. M_d = (b)_(2d)/b^d, ρ_d = T_d/M_d, τ = divisor
count, c(b) = max{t : t² | b}, D = ⌈ln b⌉. Same T_d and M_d as our TL entries (TL.1: M_k = (b)_(2k)/b^k) and P2.

Claim (1): there exist an absolute C and b₀ such that for every integer b ≥ b₀ and every 1 ≤ d ≤ ⌊b/2⌋,
|ρ_d − 1| ≤ C·D²·τ(b)²·c(b)/b. Not effective (no b₀, no C). Uniform in d and in the shape of b.
Second claim: for b ≥ b₀' and D ≤ d ≤ ⌊b/2⌋, |ρ_d − ρ_D| ≤ b^(−10).
Corollary: for b large, T_(i+1) ≤ (b − 2i)·T_i for every D ≤ i with 2i < b (i + 1 ≤ ⌊b/2⌋ needed for ρ_(i+1)).

What would refute it: one exact family where |ρ_d − 1|·b/(D²τ²c) grows. Depth one is exact:
T_1 = b − #{v : v²(v − 1) ≡ 0 mod b} = b − ∏_(p^a‖b)(1 + p^⌊a/2⌋), so ρ_1 − 1 = (1 − ∏(1 + p^⌊a/2⌋))/(b − 1),
which is ≤ τ(b)·c(b)/b in size: consistent at d = 1 for every shape. The second claim is much stronger than (1):
at b = 2q the data of TL.1 show ρ_k flat from k ≈ 3 with b·(ρ_k − ρ_(k−1)) of order 10^(−2)…1 at small b, so an
error b^(−10) between ρ_D and ρ_d for all d up to b/2 is a strong statement (geometric decay in d needed).

Corollary test: Conjecture T at level i reads ρ_(i+1)/ρ_i ≤ (b − 2i)·M_i/M_(i+1) = (b − 2i)b/((b − 2i)(b − 2i − 1))
= b/(b − 2i − 1). So it needs ρ_(i+1) − ρ_i ≤ ρ_i·(2i + 1)/(b − 2i − 1): slack ≈ (2i+1)/b. With the second claim
|ρ_(i+1) − ρ_i| ≤ 2b^(−10) for i ≥ D this is immediate. So the corollary hinges ENTIRELY on |ρ_d − ρ_D| ≤ b^(−10),
not on (1). That is where to look.

Small exact cases: T_1 formula at every shape; T_2, T_3 at small composite bases; prime powers and 12, 30, 60.
The statement is asymptotic, so small cases can only test lemmas and identities, not the theorem.

Expected weak points: (i) the b^(−10) increment claim: errors must decay exponentially in d with no polynomial
loss from the number of modes (τ(b)^O(d)? D-dependence?); (ii) bases all of whose primary factors are small
(primorials, 2^i3^j): "one larger primary factor" may be only ~ln b, so an exponential in the depth from it is
(ln b)^(−Θ(d)) only if the per-step contraction is a constant < 1 — and the mode count may grow like τ(b)^d;
(iii) prime powers p^a, a large: c(b) ≈ √b, the projection on whole primary factors keeps the whole base;
(iv) saturation d = b/2 (b even): every digit used; (v) Proposition TV used outside its range (TL.2 used it at 2q).
