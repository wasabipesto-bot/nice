# PR 38 (eight-24), referee A: first notes (09:27 UTC 2026-12-15)

Order breach, recorded: the first `cat PROOF.md` showed the whole file at once, so this note was written after the
proof had been seen (not studied). The content below is from the statement and XII-14 only.

**Statement.** For every prime P ≥ 400,000, m = 8P, b = m + 1, and every digit 1 ≤ x ≤ m − 1 with gcd(x², m) = 4 and
x³ ≡ 24 or x³ ≡ −24 (mod 4m) (i.e. x = 2y, y odd, y³ ≡ ±3 (mod 4P); at most 6 digits), both ends satisfy
J(x) < min(13m/100, m/12 + 12·P^{3/4}) and K(x) < the same. (13m/100 = 1.04P; m/12 = 2P/3.)

**What would refute it.** One prime P ≥ 400,000 and one class digit with J or K ≥ the bound.

**Exact tests.** Compute J, K by the [C12] definitions for every class digit at several primes P near 400,000
(and some smaller primes for the law, P ≈ 10⁴–10⁵), both signs; compare with the data of XII-14 KT-0 (class
(4,1,24) at d = 8: largest end 0.08095·m < m/12, at m = 310,136).

**Where the bar is.** The class ±24 lies INSIDE 𝒦₈ = {gcd(x²,m)=4, x³ ≡ ±8, ±24 mod 4m}. Corollary 8 (b) already
excludes pairs with both digits in 𝒦₈ (via [X8.4]); (c) needs only an outside digit with an end ≥ L − m/8 − 1,029,
where the partner's end is bounded by (a), m/8 + 1,029, uniformly. A sharper bound for ±24 digits improves the
partner bound only when the partner is in the ±24 class; the ±8 class keeps m/8 (digit m − 2, K = P + 7). So I
expect: this theorem does not touch (O8) as stated; it could only lower the bar of (O8) for the sub-case "partner in
±24 class", which does not remove the need for (O8) at the ±8 partner bar.

**Weak points expected.** (i) the exact digit formulas of the square and cube labels at both ends (XII-5 Lemmas 1–2),
especially index ranges and the lift at u_p < σ; (ii) the Fourier count modulo 2P with the second main term and its
sign; (iii) the Gauss-sum bound for h ≠ 0, P (h·Y/2 mod P; h ≡ 0 mod P but ≠ P impossible since N = 2P — fine);
(iv) the overlap estimate constants and the separation argument (ν³ ≡ 9r³ mod P); (v) the numeric margins in §3.
