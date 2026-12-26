# Referee B, pull request 184: the statement before the proof

(Formed from §1 of NOTES.md alone, before reading §§2–6; written to this file after the first read of the proof,
unchanged in content.)

**Words as reals.** n in one class mod d = b − 1 of I_b ⊂ [N/b, N) (or A_b, a union of such classes). Since
n³ < N³ and n² < N²:
- cube word = ⌊b^A·{n³/N²}⌋ (positions 2L−A … 2L−1 are the top A digits of n³ mod N²);
- square word = ⌊b^(C+Z)·{n²/(N·b^Z)}⌋ (positions L−C … L+Z−1);
- root word = n mod b^(K₀).
The claim: for fixed a, c, z, κ ≥ 0 with V = a+c+z+κ < min(2/3, 1−c, (6−4a)/7) there is η > 0 (depending only on
a, c, z, κ) and b₀ such that for every admissible b ≥ b₀, every class (and A_b), sup over subsets S of the word
space |P_class(S) − P_unif(S)| ≤ N^(−η). Quantifiers: η and b₀ before the class; nothing depends on b except N.

**Smallest parameters.** c = z = κ = 0: {n³/N²} is equidistributed at resolution N^(−a), in total variation, with
a power saving, for a < 6/11. a = c = z = 0: n mod b^(K₀) uniform on a class (CRT, d and b^(K₀) coprime) — trivial
for κ < 2/3 (error D/N per word). a = 0, c > 0: the middle square word, a quadratic Weyl problem with real
coefficient k/(N·b^Z), needs 2c + z + κ < 1 by the second-derivative test (implied by V < 1 − c).

**What refutes it.** One admissible sequence of bases and classes with TV ≥ N^(−o(1)) — not visible at computable
bases (no η, no b₀). What can be refuted in finite terms: the exponential-sum inputs. By Parseval and Cauchy–Schwarz
the theorem needs Σ over the N^(V) nonzero frequencies (v, k, l) of |E_class e(v n³/N² + k n²/(N b^Z) + l n/D)|² ≤
N^(−η'), i.e. essentially |S(v)|/N ≤ N^(−3/7)|v|^(2/7) (the exponent pair (2/7, 4/7) for F = vN) for the cube
frequencies; that gives a < 6/11 exactly: N^(a) · N^(−6/7) · N^(4a/7) < 1 ⇔ 11a < 6. So the claim is plausible
from classical exponent pairs, provided (i) the phase v x³/N² + r x²/N + θx is handled where x³ has vanishing fourth
derivative (the B-process must come first: the dual of x³ is m^(3/2)), (ii) the square twist can create a zero of
curvature inside [N/b, N), (iii) the cell boundaries (digits are floors, not characters) are paid for.

**Reasons it could fail, examined.** Top digit of the band (position 2L−1): a middle digit of n³ < N³, no Benford
bias; position L+Z−1 of the square likewise for z < 2/3. Even base: no parity enters real-variable sums; the Gauss
mean √(2/b) for the consequence holds for even b (|G|²/b² = #{h : 2h ≡ 0}/b ≤ 2/b). Short class: the shortest I_b
(b = 5L−3) is [b^(L−1), b^(L−2/3)), ≈ 0.83 N/b long, each class ≥ N^(1−o(1)); b = N^(o(1)) since log N ≈ (b/5)·log b.
Root word: on A_b only classes mod b−1 enter (A_b = {n ∈ I_b : n²(n+1) ≡ b(b−1)/2 mod b−1}), coprime to b^(K₀).
EX.11 (prime-power main term q^(−1/3) for e(a n³/q)): at a = v, q = N²/gcd(v, N²) its main term is
≈ N^(−2/3)·|v|^(1/3) ≤ N^(−3/7)|v|^(2/7) for |v| ≤ N^5, so no contradiction. Weakest expected place: the
transformation step (endpoints, stationary points near the ends, the zero of curvature) and the uniformity in r.
