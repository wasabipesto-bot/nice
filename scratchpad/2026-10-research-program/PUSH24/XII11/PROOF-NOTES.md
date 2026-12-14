# XII-11 proof notes: what the cover check certifies, re-derived (2026-12-14)

Sources: the liaison's log `ADVISOR/2026-12-14-c12smooth.md` and the answers `…astra63-1/2.txt` (Lemma 1; Lemmas 1A,
1B, Theorem 2, refinement (16)). Everything below is re-derived here line by line; nothing is taken from the answers
without proof. Cited inputs: **[N]** the closed form of the cube digits (`PUSH24/XII2/PROOF.md` Lemma N(i), proved
there; re-checked here by the 6·10⁴ digit comparisons of `cover lemma`'s self-test against `bridge.c`, itself validated
against the definitional digits), and **[C12]** the reduction of a nice two-run number to the two ends J, K
(`DAN12/C12`, as stated in `XII2/PROOF.md` §0).

## 0. Setting

b ≥ 3 with b ≢ 1 (mod 5), m = b − 1 (so 5 ∤ m), L = ⌈b/5⌉, h = ⌈L/2⌉. Digit x, 1 ≤ x ≤ m − 1, X = x³,
g = gcd(x², m), d = gcd(X, m), n = m/d, Y = X/d. Then gcd(Y, n) = 1 (gcd(X/d, m/d) = 1 for d = gcd(X, m)).

For an integer k put Φ(k) = (X/m)·k(k−1)/2 + Xk/m² + X/m³ and **C(k) = ⌊b{Φ(k)}⌋**, ψ(k) = {bΦ(k)} = {b{Φ(k)}}.
**[N]**: digit j ≥ 1 after the point of (x/m)³ is C(j − 1); digit j ≥ 0 of the b-adic −x³/m³ is C(−j − 1).
So the high end is positions k ≥ 0, the low end positions k ≤ −1.

**[C12]**: if n = [a]^u[c]^v is nice then u + v = L, u ≤ K(a), v ≤ J(c), where J(c) = largest v ≤ L − 1 with the low
v digits of c²/m² and of −c³/m³ forming 2v distinct values, and K(a) = largest u ≤ L − 1 with the forced digits
(square digits z₂+1…u−3 of (a/m)², cube digits z₃+1…u−4 of (a/m)³, z₂ ≤ 1 and z₃ ≤ 2 the numbers of leading zeros)
distinct, K ≥ 7 by convention.

**Lemma 0 (ends from a collision window).** Suppose every set of N consecutive integers contains k ≠ k′ with
C(k) = C(k′) (N ≥ 1). Then J(x) ≤ N − 1 and K(x) ≤ max(7, N + 5).
*Proof.* J: v ≤ J(x) needs C(−1), …, C(−v) distinct; v ≥ N would contain N consecutive positions. K: u ≤ K(x)
with u ≥ 8 needs C(z₃), …, C(u − 5) distinct, which are u − 4 − z₃ ≥ u − 6 consecutive positions; so u − 6 ≤ N − 1.
(z₃ ≤ 2 since (x/m)³ ≥ m⁻³ > b⁻³; z₂ ≤ 1 likewise.) ∎

**Lemma 0′ (digits with g ≥ 11).** If m > 429 and g ≥ 11 then J(x) < h and K(x) < h.
*Proof.* The square digits of (x/m)² at index j ≥ 1 are ⌊b{x²/m² + (j−1)x²/m}⌋, periodic in j with period m/g; the
low square digits at positions k ≥ k₀ + 1 (k₀ ≤ 1, else two zeros already collide) are ⌊…(α₀ + (k+1)s) mod m…⌋ with
s = x² mod m (`XII6/bridge.c`, `SKETCH.md` there), also of period m/g. Distinctness of v square digits forces
J ≤ m/g + 2 and K ≤ m/g + z₂ + 3 ≤ m/g + 4 ≤ m/11 + 4 < (m+1)/10 ≤ h when m > 429. g = 10 cannot occur
because 5 ∤ m. ∎ (g ≤ 9 means g ∈ {1, 2, 3, 4, 6, 7, 8, 9}; then x is prime to every prime of m other than
2, 3, 7.)

**Consequence used throughout.** If every digit with g ≤ 9 has both ends < h, every digit has both ends < h, so no
pair a ≠ c has K(a) + J(c) ≥ L (that needs an end ≥ h, as 2(h − 1) ≤ L − 1), and by [C12] base b has no nice two-run
number. With N = h − 6 Lemma 0 gives J ≤ h − 7 and K ≤ h − 1 (h ≥ 8 for b ≥ 80).

## 1. Lemma 1A (reflection progression, arbitrary displacement) — proved

Let t ≥ 1, E = gcd(tX, m), Λ = m/E (the liaison's L; renamed to avoid the clash with L = ⌈b/5⌉),
B = tX/E (so gcd(B, Λ) = 1), w = B(t−1)/2 + B/m, A ∈ ℤ a nearest integer to w, ε = w − A, ρ = b|ε|/Λ,
γ = ‖XΛ/E‖ (distance to ℤ). Let k₀ satisfy Bk₀ + A ≡ 0 (mod Λ) (one class mod Λ) and k_i = k₀ + iΛ.

**Statement.** If S ≥ 3, γ > 0, 2ρ < 1 − γ and 2ρ ≤ H_S·γ with H_S = ⌊(S−1)²/4⌋, then C(k_i) = C(k_i + t) for some
0 ≤ i ≤ S − 1. If ε = 0, C(k) = C(k + t) for every k of the class. Every interval of N ≥ SΛ + t consecutive
integers contains such k_i, …, k_i + t for S consecutive values of i, hence a collision.

*Proof.* (i) Φ(k+t) − Φ(k) = (X/m)(tk + t(t−1)/2) + tX/m² = (tX/m)(k + (t−1)/2 + 1/m) = (Bk + w)/Λ, since
tX/m = B/Λ. On the class, (Bk + A)/Λ ∈ ℤ, so Φ(k+t) ≡ Φ(k) + ε/Λ (mod 1).
(ii) One pair. Put y = {Φ(k)}, δ = ε/Λ, by = c + ψ with c = C(k), ψ = ψ(k). If ε ≥ 0 and ψ + bδ < 1: y + δ <
(c + 1)/b ≤ 1, so {Φ(k+t)} = y + δ and C(k+t) = ⌊c + ψ + bδ⌋ = c. If ε < 0 and ψ + bδ ≥ 0: y + δ ≥ c/b ≥ 0, same
conclusion. Hence **no collision at k ⇒ ψ(k) ∈ I**, where I = [1 − ρ, 1) if ε > 0 and I = [0, ρ) if ε < 0 (the same
interval for the whole class). If ε = 0 the first case always applies.
(iii) Suppose no collision for i = 0…S−1 and let y_i = ψ(k_i) ∈ I (half-open, length ρ, so |y_i − y_j| < ρ).
Second differences: bΦ(k + 2Λ) − 2bΦ(k + Λ) + bΦ(k) = b(X/m)Λ² = XΛ² + XΛ²/m ≡ XΛ/E (mod 1) (Λ/m = 1/E). So
Δ²y_i := y_{i+2} − 2y_{i+1} + y_i ≡ XΛ/E (mod 1) and |Δ²y_i| < 2ρ. Every real number ≡ XΛ/E (mod 1) has absolute
value ≥ γ, and all but the nearest representative have absolute value ≥ 1 − γ > 2ρ. If 2ρ ≤ γ no representative
is allowed: contradiction. Otherwise γ < 2ρ < 1 − γ forces γ < 1/2, the nearest representative c₂ is unique
(|c₂| = γ), and Δ²y_i = c₂ for all i: y_i = y₀ + iδ₁ + c₂·i(i−1)/2.
For S = 2h′+1: y₀ + y_{2h′} − 2y_{h′} = c₂h′²; for S = 2h′+2: y₀ + y_{2h′+1} − y_{h′} − y_{h′+1} = c₂(h′² + h′).
Both equal c₂·H_S, and the left sides are sums of two differences of y's, so |c₂|H_S < 2ρ, i.e. H_S γ < 2ρ,
contrary to the hypothesis. (iv) An interval [P, P + N − 1] contains a class member k₀ ≤ P + Λ − 1; the S pairs
use positions up to k₀ + (S−1)Λ + t ≤ P + SΛ + t − 1 ≤ P + N − 1. ∎

(The liaison's Lemma 1, t = Dj with gcd(jX, M) = 1 and m = DM, is the case E = D, Λ = M, H_{2h+1} = h².
The liaison's form "2ρ < min(1 − γ, H_Sγ)" with strict second inequality is slightly weaker than what is proved.)

**Exact tests (`cover lemma`, `lemma.out`):** instances built from random digits and either random t or Theorem-2
style t = aj with a good Dirichlet j; the hypotheses checked in exact integers; S taken minimal; then the longest
run of consecutive non-colliding pairs along W = max(2000, 50S) class members must be < S. See NOTES.md for the counts
(zero failures; in a sizeable fraction of instances a run of exactly S − 1 occurs, so the bound is attained and the
test is sharp).

## 2. Lemma 1B (zero curvature) — proved, not used by the cover check

Same data with γ = 0, S ≥ 2, ρ < 1/2, and λ = ‖b(Φ(k₀ + Λ) − Φ(k₀))‖ (independent of the class member, since the
second difference is ≡ 0). If (S − 1)λ ≥ ρ then some pair collides.
*Proof.* As in (iii), first differences y_{i+1} − y_i are all ≡ the same value (mod 1) and lie in (−ρ, ρ) with
2ρ < 1, so they are equal to one real δ₁ with |δ₁| ≥ λ. Then ρ > |y_{S−1} − y₀| = (S − 1)|δ₁| ≥ (S − 1)λ. ∎
λ depends on the digit and the class, so 1B gives no all-digit certificate; it is not implemented here.

## 3. Theorem 2 (adaptive-divisor cover) with the cube-residue refinement — proved

Fix the class value d (all digits x with gcd(x³, m) = d), n = m/d, a parity π, and the set 𝒟_π of divisors
a ≥ 2 of n with a ≡ π (mod 2). For a ∈ 𝒟_π put D = da, M = m/D = n/a, r = r_a = a/gcd(a, M), M′ = M/gcd(a, M).

**Normalisation.** For t = aj with gcd(j, M) = 1: tX = ajdY and m = daM, so E = da·gcd(jY, M) = D (gcd(Y, M) = 1
since M | n), Λ = M, B = jY, and w = jY(aj − 1)/2 + jY/m ≡ j·α_π (mod 1) with α_π = Y/m + Y(a−1)/2, because
jY(aj−1)/2 − jY(a−1)/2 = aY·j(j−1)/2 ∈ ℤ. α_π (mod 1) depends only on π: for odd a it is Y/m; for even a, n is
even, Y is odd, and Y(a−1)/2 ≡ 1/2. So ρ = (bD/m)‖jα_π‖ and γ = ‖YM/a‖ = ‖YM′/r‖.

**Curvature bound.** gcd(M′, r) = 1 (for p | r, v_p(a) > v_p(M), so v_p(M′) = 0). Y is a unit mod r, so
γ = v/r with v ≡ ±YM′ (mod r) a unit, v ≥ 1 when r > 1. **Refinement:** if moreover gcd(r, d) = 1, then x is a unit
mod r and x³ = dY ≡ d·v·M′⁻¹ (mod r) (sign absorbed: −1 is a cube), so v belongs to
U_a = {v : 1 ≤ v ≤ r/2, gcd(v, r) = 1, d·v·M′⁻¹ is the cube of a unit mod r}. Hence γ ≥ u_a/r with
u_a = min U_a (computed as: the least v ≤ 64 in U_a, else 65, capped at ⌊r/2⌋; u_a = 1 if gcd(r, d) > 1 or r ≤ 2).
A unit c mod r is a cube iff it is one modulo each p^k ‖ r: always for p = 2 and for p ≡ 2 (mod 3) (cubing is a
bijection of the unit group, whose order is prime to 3), and for 3^1; for 3^k with k ≥ 2 iff c^{2·3^{k−2}} ≡ 1;
for p ≡ 1 (mod 3) iff c^{φ(p^k)/3} ≡ 1 (cyclic unit groups, the cubes being the index-3 subgroup).

**Statement.** Let N ≥ 1 and J ≥ 1. Suppose that for every j ≤ J there is a ∈ 𝒟_π with gcd(j, M) = 1, r > 1,
S = ⌊(N − aj)/M⌋ ≥ 3, H = ⌊(S−1)²/4⌋ and
  (★) J + 1 > (b/m)·max(4D, 2D·r/(H·u_a)).
Then every digit x with gcd(x³, m) = d has a collision C(k) = C(k′) in every N consecutive positions.
*Proof.* Dirichlet (pigeonhole on the J + 1 points {iα_π}, 0 ≤ i ≤ J, of the circle; two lie within 1/(J+1)): some
1 ≤ j ≤ J has ‖jα_π‖ ≤ 1/(J+1). Take a for this j and t = aj. Then ρ ≤ bD/(m(J+1)) < 1/4 by (★), so 2ρ < 1/2 ≤
1 − γ; and 2ρ ≤ 2bD/(m(J+1)) < H·u_a/r ≤ Hγ by (★); γ ≥ u_a/r > 0; S ≥ 3 and N ≥ SM + aj. Lemma 1A. ∎

**The cover check (the finite computation, `cover.c: cover_par`).** For each class d occurring among the digits with
g ≤ 9 and each parity π: for j = 1, 2, …, need(j) = min over the a ∈ 𝒟_π admissible at j (gcd(j, M) = 1, r > 1,
S ≥ 3) of ⌊b·max(4DHu_a, 2Dr)/(mHu_a)⌋ (the least J satisfying (★) for that a, j); stop with **pass** at the first
j with max(need(1), …, need(j)) ≤ j (then (★) holds for all j ≤ J := j), with **fail** if need(j) = ∞ (no admissible
a; then no larger J can work either). Exact integer arithmetic. The class is **certified** if one parity passes.
Classes: the digits with g ≤ 9 split by (v₂(x), v₃(x), v₇(x)) capped at ⌈v_p(m)/2⌉ (x prime to the other primes of
m); this fixes g and d; counts by CRT.

**What a pass certifies, exactly.** For every digit x (any g) with gcd(x³, m) = d: a cube–cube collision in every N
consecutive positions, at both ends and at every translate; hence J(x) ≤ N − 1, K(x) ≤ N + 5. With N = h − 6 both
ends are < h. **If every g ≤ 9 class of base b is certified at N = h − 6, base b has no nice two-run number**
(Lemma 0, 0′, [C12]). If not, what remains for base b is exactly the digits of the uncertified classes: either show
both their ends < h (the exact sieve of `bridge.c` restricted to them: `cover run`'s TREAT status) or treat their
pairs as `bridge.c` does.

**Independent checks of the implementation:** `val_cover.py` (Python, exact rationals, classes from the digits
themselves, u_a by enumerating x mod rd instead of the cube criterion) agrees with `cover one` on 200 bases at
N = h − 6 and at N = ⌈m/15⌉ (2,280 class–parity decisions, 244 passes, 0 mismatches), and the bound u_a was checked
against the true minimum over the class digits for 3,880 (a, class) pairs: never larger. The liaison's example
m = 9,500,618: both classes pass with J = 1,544 (9,264 steps each), as predicted in answer 2 §8.

## 4. What I could not prove / did not use

- Nothing in §1–§3 is unproved; the inputs [N] and [C12] are cited (both proved elsewhere in the program).
- The liaison's Corollary 3 (one divisor in a window, M rough) and Corollary 4 (m = F p₁p₂p₃) are special cases of
  Theorem 2 in principle; I did not re-derive their numerical thresholds and they are not used.
- Lemma 2A/2B (square–cube) and the §6 reduction of answer 3 are not used.
- **Why the check is limited (heuristic, not a theorem):** with j ≈ J ≥ 4bD/m ≈ 4da and t = aj ≤ N ≈ m/10 one needs
  roughly a ≤ √(τm/(40d)) (τ = aJ/N < 1), while S ≥ 3 needs a ≳ 30/(d(1 − τ)); and every j ≤ J must be prime to M
  for some admissible a, so some admissible a must absorb the full power of every prime of m below J that divides a
  j ≤ J — in effect the part of m made of primes < J must fit inside a ≲ √(m/80). Bases whose prime factors sit
  between about m^{1/2}/9 and m^{2/3} (most of the R13-23 class at 10⁷) cannot pass. This window grows like √m.
