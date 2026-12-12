# PUSH24 line III: conjecture 3, first assessment — SKETCH (written before the computations)

Opened 2026-12-12 02:18 UTC. Explorer, alone; Python on ivory only (`nice -n 19 timeout 300 python3 -I`).

## The statement as I read it (to be checked against `Statements.lean`, `Basic.lean`)

b ∈ ℬ = {2^k : k ≥ 3, 4 ∤ k}, L = ⌊(b+3)/5⌋, A_b = {n : ℓ(n²)+ℓ(n³) = b, n²+n³ ≡ b(b−1)/2 mod b−1}.
Exterior word X(n) = all ℓ(n²) digits of n² followed by the digits of n³ at positions i < L or 2L ≤ i < ℓ(n³)
(b − L letters); middle word M(n) = digits of n³ at positions L … 2L−1 (L letters).
conj3: ∃B ∀b ∈ ℬ, b ≥ B: e^(−0.85b)·|A_b| ≤ #{n ∈ A_b : X(n) has no repeat ∧ every letter of M(n) ∉ X(n)}.
Uniform model: P = b!·L^L/(L!·b^b) = e^(−0.8b + O(log b)); 0.85 = 0.8 + a margin e^(−0.05b).

## What I will compute (exact unless marked)

1. **Exact counts at every admissible b ≤ 29** (and b = 8, the only member of ℬ in reach): |I_b|, |A_b|, the
   number with exterior distinct (E1), the full event (E), on I_b and on A_b, against the uniform model; by a
   low-end pruned enumeration (the low L digits of n² and n³ are exterior and depend on n mod b^k digit by digit,
   so the pruning is exact). b = 32 is out of exhaustive reach in Python (≈ 10^8 tree nodes); there the model
   expects ≪ 1 hit, so it would not calibrate the constant anyway.
2. **Stage calibration at b = 32, 64, 128, 512 (sampled, fixed seed)**: n uniform in A_b; mean number of equal
   pairs among exterior letters vs the model C(b−L, 2)/b, split by position class (edge/middle regime); mean
   number of middle letters that hit the exterior set vs L·|X|/b. If these agree to 1 + O(1/b), the exponent
   0.8 is right and 0.85 is generous by e^(0.05b) (heuristic; stated as such).
3. **The prescription tree, exactly**: at the low end, the exact proportion of residues mod b^k whose low k
   digits of n² and n³ are 2k distinct values (exact by tree count for small k, by sequential importance sampling
   beyond), against the model ∏(1 − i/b) and against the worst-case bound ∏(1 − (10i+5)/b) of D4.10. Rate as a
   function of s/b; the top-end analogue argued (not computed exactly).
4. **The middle event given the exterior**: decide whether, with the exterior letter set fixed, "middle ⊂
   leftover" is a digit-product function on cube positions L…2L−1 (I expect yes), compute the Fourier ℓ¹ mass of
   the indicator of a leftover set of density L/b ≈ 1/5 (interval vs random set), and compare with the saving the
   cubic Weyl sums give (b^(−L/4) at best uniformly) and with the main term (1/5)^L.

## Decision rule (kill criterion of the line, from PLAN.md)

Verdict (iii) if the statement needs exponentially rare joint events on a number of digits growing with b with no
handle; (ii) if a weaker statement is provable with the tools here (state it with what is proved and what is
sketched); (i) only if every step has a tool.
