# Theorem S₃ in a fixed base: the parameter A may grow with the number of digits

> **Status, 2026-12-09 06:19 UTC:** confirmed by the prover of `PROOF-PRIMES.md` (§4, which re-derives it for prime-power bases),
> by the outside referee (`../../ADVISOR/2026-12-09-c10f-referee.md`: "no hidden deterioration") and by an
> independent checker ("no error found"). **One correction:** the parenthetical on W_low(1, k) ≤ w < b is incomplete;
> there the condition 1874(C + 1)/√w ≤ 10⁻³ (that is, w ≥ 3.511876·10¹²·(C + 1)²) is needed as well. The statement of record
> is Corollary F in `PROOF-PRIMES.md` and, for all n ≤ m, Corollary Fˣ in `PROOF-NX.md`.

Director's note, 2026-12-09 05:45 UTC. A deduction from `PROOF.md` (Theorem S₃, 2026-12-08), not yet checked by anyone else.
**Kill criterion, written first:** the fixed-base statement is not claimed if (a) a reader finds a step of
`PROOF.md` whose constants or hypotheses fail when A grows like log_b w (the theorem is stated "for every real
A ≥ 1" with all parameters explicit in A, and that is exactly what must be re-read), or (b) the literature search
shows the fixed-base local limit theorem for cubes already proved. In case (b) the result is reported as a
different proof with explicit constants.

## What I under-read yesterday

Theorem S₃ holds for **every real A ≥ 1**, every b = 2ᵏ with k ≥ k₀ = 15599 (a condition that does not involve A), and
every w with W_low(A, k) ≤ w ≤ b^A. Yesterday's corollary fixed A and read this as "bases at least (log N)^(1/A)". But
nothing fixes A. For a **fixed base** b and w ≥ b, take A := log_b w, so that w = b^A.

## Corollary F (fixed base)

Let b = 2ᵏ with k ≥ 15599, w ≥ b an integer, A := log_b w ≥ 1, and D, m₀, K₁, c₁, W_low as in `PROOF.md` §0 for this A.
Let 0 ≤ C ≤ 0.33·√(ln w) and let s be an integer with |s − w(b − 1)/2| ≤ C·b·√w. Then P(s₃(n) = s) = 0 if s is not a
cube residue modulo b − 1, and otherwise

  |P_{n∈𝓘_w}(s₃(n) = s) / ((b − 1)·ν(s)·U_w(s)) − 1| ≤ 25(C + 1)·D/√w + 0.43·w^(−1/3) + 1.48·b^(−1/2)·w^(−0.0465),

with D ≤ 563·log_b w + 1563. For fixed b and C the right side tends to 0 as w → ∞: **a local limit theorem for the
sum of the base-b digits of n³, n uniform on the integers whose cube has w digits, in the fixed base b.** (For
W_low(1, k) ≤ w < b the same holds with A = 1, by the Theorem as stated.)

*Proof.* (1) *Sizes.* m₀ = ⌈1.8A⌉ + 4 ≤ 1.8A + 5; D = 311m₀ + 3⌈A⌉ + 5 ≤ 311(1.8A + 5) + 3(A + 1) + 5 = 562.8A + 1563;
K₁ + 2 = 78m₀ + 3 ≤ 140.4A + 393 ≤ 534A; c₁ = 17(m₀/3 + 1.2A + 2) ≤ 17(1.8A + 3.667) ≤ 30.6A + 62.4 ≤ 93A (A ≥ 1).
(2) *The hypothesis W_low(A, k) ≤ w ≤ b^A.* w = b^A. W_low = 2D + (K₁ + 2)⌈c₁k⌉ ≤ 2·2126A + 534A·(93Ak + 1) ≤ 5·10⁴·A²k,
and 5·10⁴·A²k ≤ 2^(kA) = w for every A ≥ 1 when k ≥ 15599 (at A = 1: 7.8·10⁸ ≤ 2^15599; the ratio of the two sides
is increasing in A since d/dA[kA·ln 2 − 2 ln A] = k·ln 2 − 2/A > 0).
(3) *The hypotheses of (ii).* λ = (C + 1)D/√w ≤ (0.33√(ln w) + 1)(562.8A + 1563)/√w. With w = 2^(kA) ≥ 2^15599:
√(ln w) ≤ √(kA), so λ ≤ (0.33√(kA) + 1)·2126A·2^(−kA/2) ≤ 10⁻³ (at A = 1, k = 15599 the left side is below 10^(−2300),
and it decreases in A and in k).
(4) *The conclusion.* Theorem S₃ (ii) gives ε ≤ 25λ + 0.43w^(−1/3). Theorem S₃ (iii), from its proof (`PROOF.md`
§8.5): for a cube residue s, E_add/((b − 1)ν(s)U_w(s)) ≤ 1.48·b^(−1.2A − 1/2)·w^1.1535, and b^(−1.2A) = w^(−1.2), so this is
1.48·b^(−1/2)·w^(−0.0465). (The Theorem's statement bounds it by 1.48·b^(−1/2), dropping the factor that matters
here.) ∎

## What this would mean, if it stands

Drmota, Mauduit and Rivat (J. London Math. Soc. 84 (2011)) prove, for a prime base q ≥ q₀(d) coprime to the
leading coefficient, a bound for Σ e(α·s_q(P(n))) that is not uniform in α, and state as **Problem 2** the number
of n ≤ x with s_q(P(n)) = k for k near the mean, "open for d ≥ 3" (quoted in `../../L7/2026-12-06.md`). Corollary F
is such a statement for P = X³ in the fixed bases 2ᵏ, k ≥ 15599, along n whose cube has exactly w digits. It is not
their setting (they take primes; we take powers of two), and their problem counts n ≤ x for every x.

## To do before any claim

1. A reader checks the uniformity in A (referee and independent checker).
2. The literature: the exact wording and setting of Problem 2; anything since 2011.
3. Prime bases (their setting): the proof uses b = 2ᵏ only through "dyadic" rationals; for a prime power b = pʲ the
   same dichotomy holds with "denominator a power of p". A prover extends it (`BRIEF-PRIMES.md`).
4. n ≤ x for every x (sub-intervals and several lengths): a corollary by summation, if the transfer lemma is
   stated for sub-intervals.
