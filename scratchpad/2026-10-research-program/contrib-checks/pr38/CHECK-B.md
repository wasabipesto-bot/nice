# PR 38 (`eight-24`, issue 37): referee B

Read the foundations first (XII-14 §§0, 1, 6; XII-10 §§0, 10; XII-2 §0; XII-5 Lemma 1), then I computed the true ends
of the class, and only after that read the proof. I did not compile anything. Working files are in `pr38/B/`
(`FIRST.md` was written before the proof was read).

## Verdict

**PROVED, WITH THE GAPS FILLED BELOW.** There is no real gap. There are two slips in the overlap estimate (2). Neither
changes a constant that is used: the margins still hold when recomputed exactly with the corrections.

## Statement that may be recorded

Let P ≥ 400,000 be prime, m = 8P, b = m + 1. Every digit 1 ≤ x < m with gcd(x², m) = 4 and x³ ≡ ±24 (mod 4m) has
J(x), K(x) < min(13m/100, m/12 + 12·P^{3/4}). Here x = 2y with y³ ≡ ±3 (mod 4P), so each base has at most six such
digits. The second term is the smaller one from P ≥ 1,067,427. It is below XII-14 Cor 8(a)'s m/8 + 1,029 from
P ≥ 1,667,234 (my exact search). No lower bound is claimed. The data below show that m/12 is the true leading term.

## What it gives towards (O8), and the cofactor-eight picture

- **(O8) concerns digits outside 𝒦₈. This PR bounds digits inside 𝒦₈, in the τ = ±24 part, so it settles no part
  of (O8).**
  - For P ≥ P₀(8) ≈ 1.892·10⁶, XII-14 Cor 8(b) already excludes nice words with both digits in 𝒦₈. It does so through
    Prop E (every end ≤ m/8 + 1,029 ≤ 0.13m) and [X8.4]. So the "0.13·m bar" of XII-10 §10 (the bar Theorem 3 of
    XII-8 needs) is already met there, and the 13m/100 half of this theorem adds nothing for P ≥ P₀(8).
  - What is new is m/12 + 12P^{3/4}. It sharpens the bar of Cor 8(c) only for words whose 𝒦₈ partner is a ±24 digit:
    the outside digit then needs an end ≥ L − m/12 − 12P^{3/4} ≈ 0.117m, instead of L − m/8 − 1,029 ≈ 0.075m.
  - The bar does not move when the partner is a ±8 digit: x = m − 2 has K = P + 7 = m/8 + 7. It also does not move
    when both digits are outside 𝒦₈.
  - For 400,000 ≤ P < P₀(8), the 0.13m bound covers only the ±24 part of what [X8.4] needs. Corollary 8 is not
    available there in any case.
- **PRs 36 and 38 together.** This rests on PR 36's stated theorem, which I did not check: outside 𝒦₈ (the same set
  as in XII-14), both ends < .5999P for P ≥ 2·10⁸.
  - .5999P < L − P − 1,029 holds for P > 10,288,000. So Cor 8(c), whose hypothesis P ≥ P₀(8) is met, gives "no nice
    two-run number in 8P + 1 for every prime P ≥ 2·10⁸" **from PR 36 alone**. PR 38 is not needed for it, and does
    not change it.
  - Still open for d = 8: (O8) for P₀(8) ≤ P < 2·10⁸, and P < P₀(8) above the exact computation. Bases ≤ 10⁶ cover
    P ≤ 124,999. The 1.6·10⁷ run, once finished, would cover P ≤ 1,999,999 > P₀(8).

## The proof, step by step

- **§1 Lemma (count modulo N = 2P with two main terms).** Rederived in full, and holds.
  - h = 0 gives H²·S²R·M₀/N.
  - h = P gives (−1)^{ak+C₀}, because k(k−1) is even. This term is zero for a odd, because H is even: the alternating
    sum of the triangle is |Σ_{j<H}(−1)^j|² = 0. For a even it is (−1)^{C₀}H²·S²R·M₁/N.
  - For h ≠ 0, P: shifting k by P multiplies the summand by (−1)^{ha+ξ}, using P(2k + P − 1)Y ≡ 0 (mod 2P) since P is
    odd. By CRT the surviving parity is 2 × (Gauss sum mod P with leading coefficient 2̄·hY, nonzero since P ∤ hY),
    so its modulus is ≤ 2√P.
  - The half-mass identity Σ_ξ(−1)^ξ H²D_H(ξ/N) = N·(H − P)₊ = 0 gives |T(h)| ≤ H√P.
  - The square side contributes Σ_h|V(h)| ≤ NRS, because s′ is a unit mod N. Hence |W − main| ≤ √P·HSR, and (1)
    follows.
- **(2), slip 1.** For 1 ≤ |r| ≤ J, the argument whose distance is ≥ 1/4 gives D_S ≤ 1/(S² sin²(π/4)) = **2/S²**, not
  1/S². The corrected line is M₀ − |M₁| ≥ R/N − (N/(3.14SV))² − 2/S² − 2N²/(3.14²RSJ²). The effect is below 10⁻¹⁰
  in both uses.
- **(2), slip 2.** The bound b_r ≤ N/(3.14²RJ²) for |r| > .001N uses sin πt ≥ 2t. This needs J ≤ (2/3.14)·.001N ≈
  .000637N, not J ≤ .001N. Both uses satisfy it: J = 33 ≤ 509, and J = ⌊t⌋ ≤ .000637·2t⁴.
- **The rest of (2) holds.** The separation of rs′ from Pℤ: a distance ≥ 1/4 for one of rs′ and rs′ + P; b₀ = R/N;
  Σ b_r = 1; Σ_r D_S(rs′/N) = N/S.
- **§3 separation.** ν ≡ rs′ (mod P) gives ν³ ≡ 9r³. Since |ν³ − 9r³| ≤ V³ + 9J³ < P, this forces ν³ = 9r³, which
  is impossible by 3-adic valuation. Correct.
- **§2 coordinates.**
  - The square labels follow exactly from XII-5 Lemma 1(a), (b) with s = 4σ: the low end is the 0-based digit p, the
    high end is the 1-based digit p. Positions p ≥ 2 avoid the b | x² exception, and z₂ ≤ 1 always, since x²b² > m².
  - F(k) = 4Q(k) + ρ + 1 − σ/N + d(k) checks out.
  - The window for k₀ and C₀, d⁻ and d⁺, the arc (3), and the floor argument (B′ ∈ (−1, 5), the lift, strict
    0 < ·< 1, and G ∈ [0, m) from the legality of the label) are all correct.
  - The cube ranges are −E…−1 (low) and 2…E−5 (high), using z₃ ≤ 2.
- **§3 sizes.**
  - My own exact rational recomputation (`B/margins.py`, `margins.out`) uses the 2/S² correction and the worst cases
    P = 400,000 and t = 25 (with J = t − 1).
  - Fixed case: M₀ − |M₁| ≥ .13340, and the left side of (1) is ≥ 1.0223 > 1. The span is ≤ .71990. Arc − 2R ≥ 231.
    The square support fits with 79 positions to spare.
  - Sublinear case: t·err ≤ .4521 < .454, t·gap ≥ 4.045, and the left side of (1) is ≥ 1.0112 > 1. Arc − 2R ≥ 123.
  - All quantities are monotone in P.
- **Lean `Class24.lean`.** Read in full. The scan has no hits apart from `#print axioms hit`.
  - It states only §2's label identity: under the scaled margins 16P ≤ 4(z̃ − σ)P + drift ≤ 8P² − 16P and
    |drift| < 8P², cube label D(k) = 4z + ρ + [z ≥ σ].
  - It does not state the square labels, the Lemma, (2), or the theorem.
  - Not compiled (I am referee B).

## Exact tests (my own code, `pr38/B/`; runs on eventeo `~/research/contrib-check-pr38-b/`)

- **J/K code validated** against XII-14 KT-0 data: b = 120,045, x = 120,042, J = 15,003, K = 15,012; b = 310,137,
  x = 84,478, J = 25,106; two more digits also agree.
- **True ends of every class digit** (`run1`–`run4.out`): 720 primes from 400,009 to 409,609, 100 primes from
  10⁶, and 25 from 4·10⁶ (845 primes). That is 3,220 digit-ends, both signs and both ends.
  - No end reaches the claimed bound.
  - The largest end is 0.08294m, at P ≈ 4.0·10⁵ with K = m/12 − 1.98√P.
  - No end exceeds m/12: the leading term is attained up to O(√P), and the remainder 12P^{3/4} is ample.
- **Square labels** (`labels*.py`): exact against the digits, with 0 mismatches. This covers p = 2…L for all 6 digits
  at P = 400,051, both ends, and p ≤ 2,900 for 22 more digits.
- **NOTES counterexample reproduced exactly** (`lemma_test.out`): W = 0, S²RM₀ = S²RM₁ = 5,407,257,903, and the
  one-term main term 2.70·10¹³ is greater than the error bound 8.35·10¹². The frequency-P term is necessary.
- **Lemma** on 399 random configurations (both parities of a, random centres): (W − main)² ≤ 0.115·P(HSR)². No
  failure.
- **End-to-end construction** (`rect.py`, `rect.out`): 80 rectangles at P = 400,031 (exact on ivory), 400,051,
  400,069, 400,109 and 1,000,003. Every class digit was covered, both ends, fixed and sublinear choices; the run at
  10⁶ stopped at its time limit.
  - Every rectangle had W > 0 and satisfied the Lemma's inequality.
  - The proof's k₀, C₀, arc and z₀ all fit.
  - Every counted pair (≥ 5,400 per rectangle) is a true collision D(k) = y_p, with 0 bad pairs.

## Not checked

- PR 36's proof.
- XII-5 Lemmas 1–2 and [X8.4], which are cited, not re-proved.
- Lean compilation.
- Ends for P > 4·10⁶.

## Rule breaches

None. Nothing ran in /tmp, all compute was on eventeo with one niced process at a time (light checks on ivory under
the ivory rules), and nothing is left running.
