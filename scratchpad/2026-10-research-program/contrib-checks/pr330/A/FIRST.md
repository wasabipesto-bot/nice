# pr330, referee A: FIRST (written before the contributed proofs were read; only the assignment's list of statements, claim 329, the recorded text and the statements of C4.91/C4.92/`mem_radius` read)

## What C4.37 §3 says about the continuous responses (after display (6))

Display (6): (1/|I|)∫_I∫|A(t,z)|² dz dt = Σ_k |F̂(k)|²·(1/|I|)∫_I |H^(−1)Σ_(h<H) e(hβ k·P′(t))|² dt, with
I = [1/2, 3/4), |I| = 1/4 (so 1/|I| = 4), P(t) = (t², t³), k·P′(t) = 2ut + 3vt² for k = (u, v), H = ⌊b^(−γi)/β⌋,
β = R_*/N = b^(i−m)/N, m = ⌊ci⌋. The record bounds each continuous response Q(k) at K′ = |k|∞ > b^(m/3) (strict):
with a = b^(−γi), the part of I where |(k·P′)′(t)| = |2u + 6vt| < aK′ has length O(a); on the at most two
remaining intervals change variables to βk·P′(t) (range of length O(βK′); the Fejér square has mean 1/H per
period): Q(k) = O(a + (1 + βK′)/(aβK′H)) = O(b^(−γi)), using Hβ ≥ b^(−γi)/2 and m ≥ 100γi − 1. The implied
constant is absolute (no dependence on b, i, k); it is asserted for every b, i in the Transfer's range; there is
no upper cutoff on K′ in the sentence (the sum over k in (6) is over all k in the support of F̂, |k|∞ ≤ D). The
low box |k|∞ ≤ b^(m/3) (closed) goes to the fifth paragraph.

## What must be shown to do that work

For every integer pair k with K = max(|u|, |v|) > ⌊b^(m/3)⌋ … precisely: every k NOT in the low box of C4.92
(height > b^(m/3) as a real, `mem_radius`), H = the record's floor, β = b^(i−m)/N at the record's parameters:
4∫_[1/2,3/4) |H^(−1)Σ_(h<H) e(hβ(2ut + 3vt²))|² dt ≤ (explicit)·b^(−γi) or better, with the same phase, the 2π
convention e(x) = exp(2πix), the normalisation H^(−1) inside the square, the factor 4, the half-open interval
(endpoints immaterial for a Lebesgue integral). Must hold for v = 0 (linear phase), u = 0, mixed signs with the
vertex −u/(3v) inside I (stationary point of 2u+6vt), H = 1 only if excluded or trivially true (Q = 1 then).
Valid for all K above the radius, not only K ≤ D.

## Where a proof by averaging C4.91 over an auxiliary grid is weakest (what I test first)

1. The window count: for N′ = 4n, shift x, the indices j with (j + x)/N′ ∈ [1/2, 3/4) are ⌈2n − x⌉ … ⌈3n − x⌉−1;
   for 0 ≤ x < 1 that is j = 2n … 3n−1 (n points) except x = 0 gives ⌈2n⌉ = 2n, ⌈3n⌉ = 3n: the same. At x = 1,
   j = 2n−1 … 3n−2: still n points; only a null set anyway. Check exactly.
2. ∫₀¹ (1/n)Σ_(j=2n)^(3n−1) f((j + x)/(4n)) dx = (1/n)·4n∫_(1/2)^(3/4) f = 4∫ f: change of variables t = (j+x)/4n,
   dt = dx/4n, intervals [j/4n, (j+1)/4n) abutting to cover [1/2, 3/4). Check the factor and the abutment.
3. C4.91 hypotheses: N ≥ 8 and 16HβK ≤ N (non-strict, as printed), any real ξ. With N′ = 4n and n > max(2, 4HβK):
   4n > 8 and 4n > 16HβK, so both hold (strictly). Also the choice of n must not make β depend on n (claim rule).
   n must be a natural number: need existence (Archimedean ceiling + 1).
4. Measurability/integrability of x ↦ L_n(x) and of the integrand (continuous: fine) and the passage of a pointwise
   bound on [0,1) to the integral over [0,1] (or [0,1) : same measure).
5. `rate`: 1/H ≤ 2G·β ≤ 2/G⁴ from 2GHβ ≥ 1 (`steps_lower`) and G⁵β ≤ 1; HβK ≥ K/(2G) ≥ G^13 for K ≥ 2G^14;
   832/√(HβK) ≤ 832/G^(6.5) ≤ 1/G⁴ iff 832 ≤ G^(2.5), i.e. 832² ≤ G⁵: at G = 16, 692,224 ≤ 1,048,576. Check edges
   and that the floor H is at least 1.
6. `radius_gap`: need 2G^14 ≤ K for every K > b^(m/3) (strict). Need b^(m/3) ≥ 2b^(14γi); m = ⌊ci⌋ > ci − 1,
   ci > 100γi ≥ 10,000 ⇒ m/3 > (100γi − 1)/3; need (100γi − 1)/3 ≥ 14γi + log_b 2, i.e. 58γi ≥ 1 + 3 log_b 2:
   fine for γi ≥ 100, b ≥ 2. Check the strictness m > ci − 1 and the use of K > b^(m/3) ≥ 2G^14.
7. Boundary: a k with height exactly ⌊b^(m/3)⌋ + something: C4.92's low box is height ≤ b^(m/3) (real), the
   complement is height > b^(m/3): every k in exactly one. Check `high`'s hypothesis is the complement.
