# PR 212, referee A: FIRST (written 03:26 UTC by `date -u`, after reading NOTES §1 only, before any proof)

**Claim in my words.** There is an absolute w ∈ (0, 1/25] such that for every prime p ≥ p₀ (ineffective) and every Q
with p⁸ ≤ Q ≤ p⁹, p ∤ Q, 10 | b = pQ, s = b/10, with H₀ = 4/w, C₀ = 4 log(2048 H₀), m = ⌈C₀ s/log p⌉, J = 4000m,
I = {d ∈ [0, b): |d/b − 1/2| ≤ w/2}: #{η ∈ [0, p^s): A(η) ∧ B(η)} ≥ p^(s−1)/(20H₀)^s, where with y = Q^s η,
A(η) = the 2s low digits (positions 0..s−1 of y² and of y³) are pairwise distinct, nonzero and ∉ I (this forces p ∤ η),
B(η) = every digit of y³ at positions 2s ≤ j ≤ 3s − J − 1 is in I. Since y < b^s, y³ < b^(3s): the pinned window
W(y) = digits 2s..3s−1 = the s leading base-b digits of (η/p^s)³; B fixes its s − J LOW-index (least significant)
entries; the top J are free. Hence E(y) ∩ (first s − J entries of W) = ∅. It is NOT V (item 9): one hit at the
top J positions fails the join.

**Sizes.** C₀ ≥ 4 log(204800) ≈ 48.9, so J ≈ 1.96·10⁵ s/log p: J < s needs log p > 2·10⁵, and 10000m ≤ s needs
log p ≳ 4.9·10⁵. Random model: P(A) = exp(−Θ(s)), P(B) ≈ w^(s−J); claimed fraction (w/80)^s/p: consistent in shape.
Nothing is testable at the theorem's parameters; small splits test only formulas.

**What would refute it.** A structural correlation: η whose low words are good forcing window digits outside I
(or the reverse) on a set of relative density ≫ the claimed one; an error term in §5 that is small absolutely but not
relative to P(A)·w^(s−J) = exp(−O(s))·p^(−o(s)); or an input (C4.36) used outside its checked range.

**Where I expect it to be weakest.**
1. §5 (point (d)): A depends on η mod p^s through a tree built from the LOW p-adic digits; B depends on η/p^s, i.e.
   window digit j from the top needs ≈ (j+1)·log b/log p ≈ 9–10(j+1) TOP p-adic digits of η; the deep window
   positions (near 2s) need all of η. A and B share every variable; the joint law must come from an exponential-sum
   estimate on the low-word set with error relative to P(A), and the number of Fourier modes of the s − J interval
   tests is (O(1/w)·log)^(s): the saving must be p^(−c·s)-type to beat it. Watch the normalisation direction.
2. C4.36 was checked for p⁶ ≤ R ≤ p⁷ (n = 800, m = i/100). Here Q ≤ p⁹, b ≤ p¹⁰. On C4.36's constants: §3.1 exponent
   20/100 + 1/100 − 1/2 + 1/4 = −0.04 > −1/20 (the TV bound p^(−i/20) fails as written), and §4's top-80 estimate
   p^800/(R·b^80) ≥ p^800/(p⁹·p^800) < 1 fails. So every place where R's range enters must be redone with new constants.
3. The reserved interval: the offset process must also avoid I (a new alphabet); the bins' available fraction drops by w.
4. §6: from smooth tests to sharp interval indicators for s − J digits: leakage per digit, product of s − J factors;
   whether J = O(s/log p) suffices for the boundary terms.
5. Conditional application: pigeonhole costs (b − 1)4^b, 2^b against b^Ω(s) = p^Ω(s): fine in size; but the left
   count of C4.38 is for H outside a prescribed set of size ≤ 3s: C4.38 was checked with alphabet z ≥ 7s (b − 3s = 7s:
   exactly at the boundary; zero digit?).
