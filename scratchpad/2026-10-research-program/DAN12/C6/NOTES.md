# C6 prover notes

## Outcome

`PROOF.md` proves the target theorem with **θ = 0.635** (1 − 1/e = 0.63212) for all b ≥ B with b mod 5 ≠ 1, with no
condition mod 4, hence `conj6`. B is effective (defined by the explicit conditions (B1)–(B6), §7.5) but is not
computed; it is of the order of 2^16000 because of the crude explicit divisor bound. Nothing is cited: the proof is
self-contained. `check.py` (run `python3 -I check.py`, exit 0, output in `check_out.txt`) checks 12 lemmas.

## What changed from SKETCH.md, and why

1. **No free prefix.** The sketch frees the lowest K·b/ln b digits of a so that low-level genericity conditions
   do not exhaust the greedy tree. Not needed: a condition "d | F(a)" with d | b^∞ removes at most
   3H*(b^s/d + 1) of the a < b^s, whatever d is, while the tree has ≥ (η₀b)^{s−1} elements (Lemmas 2.4, 5.3). So
   a single depth parameter λ = O(b/log b) suffices. Only a₀ = b − 1 is fixed.
2. **Genericity stated as b-adic gcd bounds, union over divisors.** For composite b a condition "F ≢ 0 mod b^k" does
   not bound den(F/b^k) (a high power of 2 alone can collapse it). The conditions are gcd(A + aB, b^∞) ≤ b^λ for a
   finite list 𝓛 of linear forms, enforced by a union over the divisors d of b^∞ in (b^λ, b^{λ+1}]. Per-prime
   conditions would have cost a factor ω(b) in λ.
3. **Weyl proved here for exact rational leading coefficients** (Lemmas 3.1–3.6), not cited in major-arc form. The
   case analysis uses only den(α_k): all coefficients are rationals with b-power denominators, so "minor arc"
   is simply "denominator in a range", and the major-arc reduction is the substitution x = Qz + ρ, which makes the
   higher coefficients integral. The only X^ε loss is the divisor bound, made explicit (Lemma 3.2).
4. **Smoothing by Fejér kernels by hand** (Proposition 4.5) instead of Erdős–Turán–Koksma (I could not confirm the
   exact constants of the textbook statement from a web search, so I avoided it).
5. **Windows**: a four-level ladder D₀ < … < D₄ with D_{i+1} ≈ 16D_i·log₂ b (polylog), chosen by pigeonhole per
   configuration; the gap ≥ D_{i+1} > log₂ H_i makes the top frequency control gcd(N_e, b^∞) (Lemma 4.2).
6. **s is slightly below b/10**: s ≈ 0.0995b (δ = 10⁻³). The linear case (both higher coefficients integral after
   reduction) needs the linear coefficient's denominator b^{μ−s} < X ≈ b^{L−s}; with μ up to 2s + O(δT₀) this
   forces s < L/2 by a δ-margin. The greedy is then never near its limit (≥ 5δ·b choices per step).
7. **Discarded positions**: per power, the bottom ⌈λ + 5δT₀⌉ + 2 positions above the controlled block, and the top
   4δT₀ + O(1) (square) / δT₀ + O(1) (cube): in total 15δ(L − s) + 2λ + 19 ≈ 0.0015b + O(b/log b).
8. **Order 4 Bonferroni kept**: the limit is 0.637984 (vs the sketch's 0.638613 at δ = 0); worst case under
   (B2),(B5) 0.637857 ≥ 0.6378 > θ = 0.635. Raising the order or refining the greedy was not needed.

## The three weakest steps (what a hostile referee would attack)

1. **Lemma 5.3 + Corollary 5.4 (genericity).** The argument needs that every F that occurs in §6 belongs to 𝓛 or is
   trivially controlled, and that (∗) min(gcd(A, b^∞), gcd(B, b^∞)) ≤ 3H* holds for each pair. Both rest on Lemma 4.2
   (the top window of the power with the larger μ has frequency < H_i and the others are ≥ D_{i+1} positions lower).
   Attack: a configuration whose windows depend on a through T₀ — answered by building 𝓛 over all positions
   in [0, 3L), independent of a. The count uses ω(b) ≤ log₂ b and λ ≤ b, both stated.
2. **Proposition 6.2, Case 2 upper bound when the cube carries the top window.** It needs μ₃ − 2s ≤ (2 − 4δ)T₀ when
   den(α₃) < X^δ, which uses den(α₃) ≥ b^{μ₃−3s}/H* (Lemma 4.2) and s ≤ T₀ (Lemma 6.1) and (B3). Each piece is
   short but the case split (μ = μ₂ versus μ = μ₃, μ₃ ≤ 3s versus > 3s) is where an error would hide.
3. **Proposition 4.5 (smoothing bookkeeping).** Union of K ≤ b^{12D_i} boxes; the additive τ₀ loss in the lower
   bound must be multiplied by K and compared with b^{−j}; H_i = b^{16D_i+24} and ρ = b^{−3D_i−10} were chosen so that
   Kτ₀ ≤ b^{−14}. A referee should recheck the exponents (I did twice).

Also soft: (B4)/(B5) are stated as "eventually true" with reasons, not with a computed B; B ≈ 2^16000 is an estimate.

## What I could not or did not verify

- Proposition 6.2 and the genericity lemma cannot be tested numerically at the real parameters (b ~ 2^16000); the
  checks cover their ingredients (Lemma 4.2's gcd claim, Lemma 5.2, the phase identity, Weyl bounds on small cases).
- No one else has read the proof. The implication to `conj6` was checked by reading the Lean definitions, not by Lean.
- I did not try to make B small or to push θ up (the probe suggests ~0.66 is the truth for s near L).

## Timeline (UTC, 2026-12-02)

- 14:56 read brief, sketch, probe, Lean files.
- 14:57–15:30 design: decided on self-proved Weyl, Fejér smoothing, union-over-divisors genericity; found the
  composite-b valuation issue and that the free prefix is unnecessary.
- 15:30 check.py written; two of my own check assertions were wrong (n₀ − 1 total length at t = 0; I_b's right end
  can equal b^L for t = 3) and were corrected — the proof's Lemma 1.1 statement was already right (end exclusive).
- 15:31–15:37 PROOF.md §0–§7 written; Lemma 1.1 length bound corrected to b^{L−1} − 1.
- 15:38 check.py §7 aligned with §7.4 of the proof; all 12 checks pass. NOTES.md written.
