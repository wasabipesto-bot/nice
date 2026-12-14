# C6M sketch: conjecture 6, constructive form, for b = 2ᵏ with 2ᵏ − 1 prime

Written 2026-12-14 13:00–13:12 UTC. Kill rules fixed in `killtests.py` before its first run (k = 13 at 13:01 UTC on
ivory; k = 17, 19 and the composite contrasts k = 15, 21 on eventeo, 13:04–13:06 UTC). Outputs: `kill_13.out`,
`kill_17_19.out`, `kill_contrast.out`.

**Not the conjecture.** The conjecture asks for every large b ∈ 𝓑 = {2ᵏ : k ≥ 3, 4 ∤ k}; this covers only the k
with 2ᵏ − 1 prime, and it is not known whether there are infinitely many.

## The root (one member, fixed)

b = 2ᵏ, p = b − 1 (prime), k odd ≥ 13, L = ⌊(b+3)/5⌋, E = L − 3,
h = ⌈7p/30⌉ + 4, d = ⌊p/10⌋ − 4 (the member dh = dd = 4 of the outside answer's 64; it is the default of its code),
A, B, C, J, T as in answer 1 (12)–(14) (re-derived here, PROOF §2.3), U = ⌊b^{1/5}⌋ (k ≡ 1 mod 4) or ⌊b^{2/5}⌋
(k ≡ 3 mod 4), H = h + pJ + p²U, τ = d + pT, **n_k = H·b^E + (b^E − 1)/p + τ**.

With p = 2ᵏ − 1 and k odd, p ≡ 1 (mod 30) when k ≡ 1 (mod 4) and p ≡ 7 (mod 30) when k ≡ 3; writing p = 30q + 1
or 30q + 7, all parameters except J, T, K are linear in q (case A: h = 7q+5, d = 3q−4, E = 6q−2; case B: h = 7q+6,
d = 3q−4, E = 6q−1). Every range condition is then a linear inequality in q.

## Lemmas and what each bounds (with the kill rule)

| # | lemma | quantity tested | kill rule | k = 13 | 17 | 19 |
|---|---|---|---|---|---|---|
| L1 | n_k ∈ I_b | ℓ(n²) + ℓ(n³) = b | ≠ b | ok | ok | ok |
| L2 | gap digit formulas on clean ranges r ≤ E−1−w (w = 7 square, 11 cube): square 2h + r and 2d + E − r; cube y + [y + ζ ≥ p] with y quadratic, ζ linear | mismatches against exact big-integer digits | any | 0 | 0 | 0 |
| L3 | vertex form y_i = K + a_i X_i², a = (½, −1, ½), common K | equality | any | ok | ok | ok |
| L4 | square clean digits = two disjoint intervals, 2(E − 7) values | |S₀| | ≠ 2(E−7) | ok | ok | ok |
| L5 | three cube strings jointly injective before carries | repeats | any | 0 | 0 | 0 |
| L6 | |C₀ \ S₀| = Σ P_i − Σ N_ij exactly | identity | fails | ok | ok | ok |
| L7 | P_i: #{r : y_i(r) ∈ S₀′} = |R||S₀′|/p ± 2λ(λ + |R|/p)√p | deviation vs proved bound | outside | 0.3, −13.7, 21.3 vs 6,333 | ≤ 92 vs 42,718 | ≤ 134 vs 106,199 |
| L8 | N_ij = |Ω_ij|(p − ε)/p³ ± 4√p Σ_π T(ι_π) | deviation vs proved bound | outside | ≤ 3.1 vs ≥ 7.8·10⁴ | ≤ 14.2 vs ≥ 6.7·10⁵ | ≤ 35 vs ≥ 1.9·10⁶ |
| L9 | 13 progressions in the region decomposition | count | > 13 | 13 | 13 | 13 |
| L10 | main term M(q) ≥ (847/1125)p − 34 | M − (847/1125)p | < −34 | −32.70 | −32.64 | −33.06 |
| L11 | D_clean = |S₀ ∪ C₀| ≥ 3b/4 (needed only for k = 31) | | (report) | 0.74854 b (fails; exact D = 0.75098 b) | 0.75266 b | 0.75269 b |

Collision main term Σ N main against (8/1125)p: 58.54 / 58.25, 932.38 / 932.06, 3728.48 / 3728.26. Measured
deviations are 0.01–0.25 √p; the proved bounds are 10³–10⁴ times larger (worst-case Weil with Fourier completion).

**Contrast (composite p):** k = 15: 10,855 pre-carry repeats among 19,620 cube positions, D = 0.5696 b; k = 21:
815,481 repeats among 1,258,251, D = 0.5339 b. The formulas L2 still hold there (0 mismatches): only injectivity
(L5, which uses (−2/p) = −1 and primality) fails.

No lemma was contradicted. Route: PROOF.md. Error budget: λ_p ≤ 0.6366·(ln((p−1)/2) + 0.5773) + 0.2223; total
error 6λ(λ + 0.2)√p + 52√p·T(0.1) with T(ι) = (λ+ι)(λ² + 0.4λ + 0.04(λ+ι)); margin (13/4500)p − 34.75. First k
with margin > error: k = 57 (ratio 1.27); k = 61: ratio 4.15. k = 31 by the bitmap (`bitmap31.c`).
