# Conjecture 10 (exact balance between the alphabet halves): where a proof could come from

Director's notes, 2026-12-03. Not a proof and not yet a plan a prover can simply execute: one exact lemma, one
numerical confirmation, the obstacle, and a possible way round it.

## Statement

Dan Stoyell's `conj10` (his `Statements.lean` at `7eb2feab`): there is c > 0 such that for every large
b = 2ᵏ (k ≥ 3, 4 ∤ k) at least c·|A_b|/√b of the roots n ∈ A_b have exactly b/2 of the b digits of n² and n³ below
b/2. For b = 2ᵏ a digit is below b/2 exactly when the top bit of its k-bit block is 0, so with
S(n) = number of digits below b/2 the claim is a **local limit lower bound**: P(S = b/2) ≥ c/√b. His note: it
"needs a local limit theorem for cube digits", whose fixed-base analogue is an open problem
(Drmota–Mauduit–Rivat).

## What the numbers say (`coins.py`, `coins.out`)

Sampling roots of A_b: P(S = b/2)·√(πb/2) = 0.94, 0.95, 0.995, 0.997 at b = 32, 64, 128, 512; variance of S is
0.99–1.00 of b/4; the mean is b/2 + 0.6…1.0. So the conjecture is true numerically with c → √(2/π) = 0.80, the
value for b independent fair bits.

## An exact lemma (new here; checked exhaustively at b = 8, 16, 32, 64)

**Lemma (exact coins).** Let b = 2ᵏ, m ≥ 2, and let n run over the odd numbers below bᵐ. The 2(m − 1) bits
"digit i of n² is ≥ b/2" and "digit i of n³ is ≥ b/2", 1 ≤ i ≤ m − 1, are independent fair bits, exactly.

*Why.* By the digit recursion of the conjecture-6 proof (`../C6/PROOF.md`, Lemma 2.1), with a′ = n mod bⁱ and
d = digit i of n: digit i of n² is (c₂ + 2a₀d) mod b and digit i of n³ is (c₃ + 3a₀²d) mod b, c₂, c₃ depending on
a′ only, a₀ odd. The top bit of (c₂ + 2a₀d) depends on d mod b/2 and is fair in it; adding b/2 to d leaves it
unchanged and flips the top bit of (c₃ + 3a₀²d), since 3a₀²·(b/2) ≡ b/2 (mod b). So given the lower digits of n,
the two bits at position i are independent fair bits of the fresh digit d.

So the **lower L − 1 digits of each power** (2L of the 5L = b output digits) contribute an exactly binomial count,
as a function of the digits of n. Nothing analytic is needed for them. What is left is the 3L upper digits
(positions ≥ L of n² and n³) and their dependence on the lower ones.

## What Weyl sums give, and why it is more than in a fixed base

For a function of the digits that is a product over positions, F(N) = ∏ᵢ fᵢ(digit i of N) on N mod b^w, the
discrete Fourier transform is exactly the product F̂(h) = ∏ᵢ φᵢ(h/b^(i+1)), φᵢ(t) = (1/b)Σ_d fᵢ(d)e(−td): no
smoothing is needed. For fᵢ(d) = e(θ·[d < b/2]) the off-zero mass per position is about (2/π)|sin πθ|·ln b, so
the whole L¹ norm is at most exp(b·ln(C ln b)). The range of n is X = b^L = exp((b/5)·ln b). **In a growing base
the L¹ norm of a digit-product function is X^o(1)**, because there are only about 5·log_b X digit positions. A
power saving X^(−δ) with fixed δ therefore beats it for large b; this is what fails in a fixed base. So for every
frequency whose top active position is inside the Weyl range (the conjecture-6 case analysis, with no fixed low
part and hence no genericity conditions: the phase is h·n²/b^w + h′·n³/b^(w′)), the characteristic function of S
restricted to those positions factorises with an error like exp(−c·b·ln b), for every θ, including θ = 1/2
(parity).

## The obstacle

The digits within about δ·L positions of the top of each power are leading digits of a smooth function of n:
digit number j from the top winds only about b^j times over the range, the available saving is b^(−j), not a
power of X, and it does not beat the L¹ norm unless j ≳ b·ln ln b/ln b. Fixing the top digits of n freezes those
digits but shortens the range, and the band reappears just below the frozen ones: at every scale there is a band
of positions that are neither frozen nor controlled. Its digits number far more than √b, so they cannot be
ignored in a local statement.

## A possible way round (to be tried; may fail)

A recursion over scales. On an interval of n with its top J digits fixed, S = (frozen, constant) + (band) +
(controlled), and the controlled part has a local limit theorem on that interval with exponentially small error.
Split the interval into the sub-intervals on which the band is frozen: on each, the same decomposition holds one
level down. Induct on the claim "for every interval at this level and every m within C standard deviations of its
mean, P(S = m) ≥ c/σ": the level above is an average over sub-intervals, the band's count is an explicit
near-binomial function of the sub-interval (digits of a linear sweep), and Hoeffding keeps the means of the
sub-intervals within the window for most of them. With δ fixed the number of levels is about 1/δ and the
constants lose a bounded factor per level. The recursion cannot go below intervals of length about
exp(b·ln ln b/δ) (the saving must still beat the L¹ norm), and what happens at that bottom level is the open
point: there the lower digits are exact coins, but the band still has more than √b positions.

## Kill criterion (written before any attempt at a proof)

The attempt ends as "not proved" if the bottom level of the recursion cannot be closed with the exact-coin lemma
plus bounds of Weyl type, or if an outside reader shows the recursion's induction step is unsound. A precise
statement of the gap is then the result. Partial results worth stating on their own if they survive: the
exact-coin lemma; the local limit theorem for the count restricted to positions below the top band (every θ);
the mesoscopic statement P(|S − b/2| ≤ w) for windows w ≫ band effects.
