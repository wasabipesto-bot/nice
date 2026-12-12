# X4 sketch: counting without visiting, per subtree, through the digit expansion (2026-12-12 02:55 UTC)

**Idea.** Earlier rounds closed *global* counting (Ryser/Walsh over all n: 2^b terms, BX.3, `BX/a2-digitsets` I3).
The new tool (BLUEPRINT-6 D3) expands any product of single-digit indicators exactly in additive characters,
and its transform factorises digit-wise: for F(m) = ∏_t f_t(digit_t(m)) on ℤ/b^w,
F̂(A) = ∏_t φ_t(A·b^t/b^w), φ_t(θ) = b^−1 Σ_d f_t(d) e(−dθ). So the transform itself is free; the cost is in the
exponential sums S(A,B) = Σ_{n in subtree} e(A n²/N₂ + B n³/N₃). Apply it *locally*: a subtree of the search
(n ≡ n₀ mod b^s, n in a leading-digit interval) has certified digits U; a nice n in it needs every uncertified
digit in C = complement of U (a product event), and exactly C (2^|C| product events by inclusion–exclusion
over C only, not 2^b). The hope: a certificate "this subtree holds no nice number" from (i) the term A = B = 0
plus bounds on the others (Weyl / inverse theorem, D2/D4), or (ii) a few exactly computed "structured" terms
(resonant frequencies, frequencies with b-power structure; F5 says multiples of b vanish) plus a tail bound,
or (iii) a majorant with small Fourier support, at cost below X (the number of n in the subtree).

**Success** would be: a certified exclusion of a subtree at cost (number of frequencies touched × cost per
sum) clearly below X, on exact small-base data, for subtrees that the trees do not already discard; better,
a family of such certificates that is not a node of the low or the high tree.

**Kill criterion.** The idea is dead if either (a) a proof shows every absolute-value certificate is ≥ 1 (so
it never certifies emptiness), and (b) at bases 10–16 the smallest truncation that certifies (exact kept
terms + exact tail moduli, the most favourable case for any method) needs ≥ X frequencies on the typical
empty subtree, or the only cheap frequency families reproduce tree nodes.

Planned: E1 exact expansion per subtree at b = 10…14 (square-only and cube-only product events, full
frequency range), the certificate T, the greedy truncation size k*, against X and the true count; E2 the
"structured" families (subgroups b^j | A, low |A|) and what certificates they give.
