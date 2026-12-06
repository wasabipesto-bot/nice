# A ladder toward niceness: exact balance among 2ʲ blocks of the alphabet (extending conjecture 10)

Director's notes, 2026-12-06 05:47 UTC. Not a proof. A statement, why I think the conjecture-10 proof reaches it, what I am not
sure of, and a kill criterion written before the probe and before any prover.

## Statement aimed at

Let b = 2ᵏ (4 ∤ k), A_b the roots with the digit-sum congruence, and split the alphabet {0, …, b − 1} into 2ʲ
blocks of b/2ʲ consecutive labels (a digit's block is its top j bits). Call n **balanced at level j** if each
block receives exactly b/2ʲ of the b digits of n² and n³.

**Theorem J (aim).** For every fixed j ≥ 1 (and, if the constants allow, for j up to c·log b), as k → ∞:

  P_{n ∈ A_b}(n balanced at level j) = (1 + o(1))·M_j(b),  M_j(b) = b! / ((b/2ʲ)!^(2ʲ) · 2^(jb)),

the multinomial point probability for b independent uniform digits.

- j = 1 is Dan Stoyell's conjecture 10 (proved here, `../C10/PROOF.md`).
- j = k would be niceness itself, with M_k(b) = b!/bᵇ, the main factor of the project's odds model. The theorem
  would prove the model's central assumption (digits of n² and n³ behave as independent uniform digits for the
  purpose of exact-balance events) at every coarse level of the alphabet. It says nothing at j = k.

## Why the conjecture-10 proof should reach it

That proof compares the characteristic function of S (the count below b/2) with a model in which every digit
outside 705 positions at each end of each power is an independent fair bit, with an additive error
O((log b)²⁸·b⁻²) uniform in the angle, and then inverts. For level j:

1. The statistic is the vector of 2ʲ block counts; its characteristic function at angles (θ_c) is again the mean
   of a product over digit positions of f(d) = e(θ_{block(d)}), a function of the top j bits of d.
2. The exact Fourier product formula (Lemma 2.1) is for arbitrary f. The envelope (Lemma 3.1) becomes
   |φ(t)| ≤ min(1, 2ʲ/(b‖t‖)·const): f is constant on 2ʲ intervals, so its transform is a sum of 2ʲ geometric
   sums. The L¹ norm per position grows from G ≈ 2 ln b to at most about 2ʲ·G: still X^o(1) in total for fixed j.
3. The inverse theorem (§4) and the transfer to arcs (§6) do not see f.
4. On dyadic arcs every middle factor is within 2πb·‖t‖ of the mean of f (Lemma 3.3 is for arbitrary f).
5. On non-dyadic arcs Lemma 3.2 (|φ| ≤ 0.96 when ‖t‖ ≥ 1/(3b)) must be replaced: for f constant on blocks of
   length b/2ʲ the bound |φ(t)| ≤ ρ_j < 1 should hold once ‖t‖ ≥ c·2ʲ/b, but **not for every angle vector**: if
   all θ_c are equal, f is constant and φ is a delta. The right statement bounds |φ(t)| by ρ_j uniformly for
   t away from 0, which is true for any f with |f| ≤ 1 (|φ(t)| ≤ the transform of |f|... to be proved, not
   assumed). This is the step I am least sure of.
6. Inversion: a local limit theorem for a sum of independent uniform symbols in 2ʲ cells (lattice ℤ^(2ʲ−1)), with
   the edge digits moving the target by at most their number. The point probability is of order
   b^(−(2ʲ−1)/2), so the additive error must be below that: the threshold on Weyl sums becomes b^(−C·2ʲ) instead
   of b⁻³, the arcs' denominators and the number of edge positions grow with 2ʲ, and the edge count E_j must stay
   far below the fluctuation √(b/2ʲ) of a block count. My estimate: fine for fixed j; for growing j it needs
   2^(3j/2) ≪ √b, that is 2ʲ ≪ b^(1/3).

## Kill criterion (fixed before the probe and the prover)

The attempt ends as "not proved" if (a) sampling at b = 32 … 2048 shows a departure of the block counts from the
multinomial model at j = 2 or 3 that does not shrink as b grows; or (b) the prover cannot establish step 5 or
step 6 for every fixed j. A precise statement of what does hold (for example j = 2 only, or balance up to a
bounded defect) is then the result. A theorem for fixed j counts as success; growing j is a bonus.
