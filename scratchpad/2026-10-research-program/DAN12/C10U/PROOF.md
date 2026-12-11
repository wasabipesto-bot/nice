# The base-b digit sum of P(n): a local limit theorem, proved in one document

Written 2026-12-11 (started 14:53 UTC). A consolidation of seven earlier files (named only in Appendix B): every
lemma is stated once, in the generality the theorems need, with its final constants, and proved here. Nothing is
cited except the classical facts listed in Appendix A. Machine checks: `check.py` (run
`timeout 300 nice -n 19 python3 -I -u check.py > check_out.txt`), sections cited as [§x]; these bracketed
labels point to numerical or exact machine checks and are evidence only, never a premise of a proof. Departures from
the sources and the doubtful points: `NOTES.md`.

**Revision of 2026-12-11 15:20 UTC** (the director, after his own reading, two independent checkers who saw only this
document, and an outside referee; the first version is `PROOF-v1.md`). No reader found a mathematical error or a
gap in Theorems A, B, C. Repaired: four sentences that were false as written although nothing depended on them
(the sum of a product envelope in §7.3; the value of 𝒟 at non-zero integers and an "=" for "≤" in Lemma 8.1; the
sign of a derivative below 7 in §10.2); the symbol c₁ for the parameter 17Y, which collided with the recursion of
Theorem A, is now c_ρ; "b-smooth" is defined for integers; laws are on integer points; several rounded values
restated as inequalities; the description of the 2011 problem now quotes it; the remark on large leading
coefficients now gives an explicit range.

## 0. Statements, notation, outline

### 0.1 Notation

- e(x) := exp(2πix). ‖x‖ := the distance from the real number x to the nearest integer; ‖x + y‖ ≤ ‖x‖ + ‖y‖ and
  ‖mx‖ ≤ |m|·‖x‖ for m ∈ ℤ; ‖x‖ = ‖−x‖ = ‖x + 1‖.
- For an integer b ≥ 2 and an integer N ≥ 0: digit_i(N) := ⌊N/bⁱ⌋ mod b (i ≥ 0), and s_b(N) := Σ_{i≥0} digit_i(N), the
  base-b digit sum. "N has w digits" means b^{w−1} ≤ N < b^w (w ≥ 1).
- For a rational r, den(r) is its reduced denominator (den(r) = 1 iff r ∈ ℤ). A rational is **b-smooth** if every
  prime dividing den(r) divides b; a positive integer is called b-smooth if every prime dividing it divides b (so a
  rational is b-smooth iff its reduced denominator is a b-smooth integer). A non-integer rational z has ‖z‖ ≥ 1/den(z).
- U_N(x) := the probability that N independent digits, each uniform on {0, …, b − 1}, sum to the integer x
  (U_0(x) = 1[x = 0]); c_N := N(b − 1)/2 and σ_N² := N(b² − 1)/12 are the mean and variance of that sum.
- ε_U*(N) := 0.2001/N + (1 + 0.7237√N)·e^{−0.4111N} + 0.7237√N·2^{1−N}/(N − 1) for integers N ≥ 4 (the range of Lemma 8.1;
  only N ≥ 64 is used).
- L := log₂ b (a real number), and λ_b := max over primes p | b of ln b/(v_p(b)·ln p), v_p(b) the exponent of p in b.
  Since p^{v_p(b)} ≤ b and v_p(b) ≥ 1, p ≥ 2: 1 ≤ λ_b ≤ L; λ_b = 1 iff b is a prime power.
- H_n := Σ_{i=1}^n 1/i (H₀ := 0). #X is the size of a finite set X; for a finite non-empty set I and a function F,
  E_{n∈I}F(n) := (1/#I)Σ_{n∈I}F(n), and Pr_{n∈I} likewise. **Pr** is used for probabilities because P is the
  polynomial.
- For a polynomial P ∈ ℤ[X] and an integer b ≥ 2: R_P(s) := #{x ∈ ℤ/(b − 1)ℤ : P(x) ≡ s (mod b − 1)} (well defined
  since P has integer coefficients), and for a finite set I of integers ν_I(s) := Pr_{n∈I}(P(n) ≡ s (mod b − 1)).
- The letters a, e, c, f (with or without the index d) always denote the four integer exponents of Theorem A. Euler's
  number occurs only as the base of a power e^{…}; e(x) = exp(2πix) always carries its argument; c_N, c_w with an
  index that is a number of digits denote the centre N(b − 1)/2, never an exponent of Theorem A. In Lemma 2.1,
  φ_i is the local transform at position i; the function φ₁ of §3 is the special case f ≡ 1 and is not "φ_i at i = 1".
- Real numbers written with finitely many digits are rounded in the direction stated at each place; a constant on
  the larger side of "≤" is rounded up, on the smaller side down, unless said otherwise.

### 0.2 Theorem A (an inverse theorem for the top coefficient of a Weyl sum)

Define integers (a_d, e_d, c_d, f_d) for d ≥ 1: at d = 1 they are (0, 0, 0, 1), and for d ≥ 2, from
(a, e, c, f) := (a_{d−1}, e_{d−1}, c_{d−1}, f_{d−1}) (the constant c_ρ := 17Y of §0.3 is unrelated to the c of this recursion):

  e_d := 4e + 2,   a_d := 2a + 6e + 5 + ⌈log₂ d⌉,
  f_d := max(2f + 4e + 4, d(4e + 4) − e_d, ⌈d(2f + 2e + 2)/(d − 1)⌉ − e_d),
  c_d := max(2a + 6e + 3f + c + 11, d(2a + 6e + 11) − a_d, ⌈d(a + 3e + c + 3f + 6)/(d − 1)⌉ − a_d).

**Theorem A.** Let d ≥ 1, P(m) = γ_d m^d + … + γ₁m + γ₀ a polynomial with real coefficients (γ_d = 0 allowed),
M ≥ 1 an integer and 0 < δ ≤ 1. If |Σ_{0≤m<M} e(P(m))| ≥ δM, then some integer 1 ≤ Q ≤ 2^{a_d}δ^{−e_d} has

  ‖Qγ_d‖ ≤ 2^{c_d}·δ^{−f_d}·M^{−d}.

Moreover e_d = (2/3)(4^{d−1} − 1) and f_d = (d − 1)e_d + 2d for d ≥ 2; and with g_d := 2e_d + f_d, for every d ≥ 2:
g_d ≥ 10, f_d ≥ e_d, f_d ≥ d, e_d + f_d ≥ 8. The values for d ≤ 6 [§A]:

| d | a_d | e_d | c_d | f_d | g_d = 2e_d + f_d | 2a_d + c_d + 4 |
|---|---|---|---|---|---|---|
| 1 | 0 | 0 | 0 | 1 | 1 | 4 |
| 2 | 6 | 2 | 16 | 6 | 10 | 32 |
| 3 | 31 | 10 | 74 | 26 | 46 | 140 |
| 4 | 129 | 42 | 403 | 134 | 218 | 665 |
| 5 | 518 | 170 | 2087 | 690 | 1030 | 3127 |
| 6 | 2064 | 682 | 10338 | 3422 | 4786 | 14470 |

### 0.3 Theorem B (the local limit theorem on an interval)

Let d ≥ 2 and (a, e, c, f) := (a_d, e_d, c_d, f_d), g := 2e + f. Let x₀(g) be the unique zero of
x ↦ x − 3g·ln(x + 4) on (3g − 4, ∞) (Lemma 7.4(a)), and

  **B₀(d) := max(e^{x₀(g)}, 2^{2a+c+4}, e^{40}).**

For an integer b ≥ 2 and reals A ≥ 1, integers a′ ≥ 0 and κ₀ ∈ {1, …, g}, the **parameters** are

  m₀ := ⌈1.8A + (2a′ + κ₀)/(2g)⌉ + 4,   K₁ := e·m₀ + a′ + 1,   K₂ := f·m₀ + κ₀ + 1,
  τ₁ := (2a′ + κ₀ + 2)/(3g),   Y := m₀/3 + 1.2A + 2 + τ₁,   c_ρ := 17Y,
  **D := ⌈λ_b·K₁⌉ + K₂ + a′ + ⌈2.2A + m₀/3⌉ + 4**,   W_low := 2D + (K₁ + 2)·⌈c_ρL⌉.

(For a prime power b, λ_b = 1 and D = K₁ + K₂ + a′ + ⌈2.2A + m₀/3⌉ + 4.) Given w, put N := w − 2D, X := D(b − 1),
and for an integer s

  y₀ := s − c_w,  u := y₀²/(2σ_N²),  ν₊ := |y₀|X/σ_N²,  ν₋ := (2|y₀|X + X²)/(2σ_N²),  ε_U := ε_U*(N),
  ε(b, w, s) := (e^{ν₊} − e^{−ν₋} + 2ε_U·e^{u}) / (e^{−ν₋} − ε_U·e^{u}).

**Theorem B.** Let d ≥ 2, b ≥ B₀(d) an **integer**, P ∈ ℤ[X] of degree d with leading coefficient ℓ, 1 ≤ ℓ ≤ b^{a′}
(a′ ≥ 0 an integer), I = {m₁, m₁ + 1, …, m₁ + M − 1} a set of M ≥ 1 consecutive integers, w ≥ 1 an integer with
0 ≤ P(n) < b^w for every n ∈ I, κ₀ ∈ {1, …, g} with

  2ℓM^d ≥ b^{w−κ₀},                                                                                    (S)

A ≥ 1 real, and W_low ≤ w ≤ b^A (all parameters formed with these b, A, a′, κ₀). For n uniform on I put
s_P(n) := Σ_{i<w} digit_i(P(n)) (= s_b(P(n)), as P(n) < b^w). Then:

(i) if e^{−ν₋} > ε_U·e^u, then |Pr_{n∈I}(s_P(n) = s) − (b − 1)ν_I(s)U_w(s)| ≤ ε(b, w, s)·(b − 1)ν_I(s)U_w(s) +
2b^{−1.2A−3/2};

(ii) if |s − c_w| ≤ C·b·√w with 0 ≤ C ≤ 0.33√(ln w), and λ := (C + 1)D/√w ≤ 10^{−3}, then the hypothesis of (i)
holds and ε(b, w, s) ≤ 25λ + 0.43·w^{−1/3};

(iii) (b − 1)ν_I(s) ∈ [R_P(s)(1 − η_I), R_P(s)(1 + η_I)] with η_I := (b − 1)/M < 2b^{1−(w−κ₀−a′)/d}; and under the
hypotheses of (ii): if R_P(s) = 0 then Pr_{n∈I}(s_P(n) = s) = 0 = ν_I(s); otherwise
(b − 1)ν_I(s)U_w(s) ≥ 1.36·b^{−1}w^{−1.1535} and

  Pr_{n∈I}(s_P(n) = s) = (b − 1)ν_I(s)U_w(s)·(1 + ϑ),  |ϑ| ≤ 25λ + 0.43·w^{−1/3} + 1.48·b^{−1.2A−1/2}w^{1.1535},

and 1.48·b^{−1.2A−1/2}w^{1.1535} ≤ 1.48·b^{−1/2}.

### 0.4 Theorem C (all 0 ≤ n < m in a fixed base: the final statement)

**Theorem C.** Let d ≥ 2, b ≥ B₀(d) an integer, P ∈ ℤ[X] of degree d with leading coefficient ℓ ≥ 1 and P(n) ≥ 0
for every integer n ≥ 0, a′ ≥ 0 an integer with ℓ ≤ b^{a′} and a′ ≤ log₂ b, H := max(1, |γ₀|, …, |γ_{d−1}|) (γ_i the
coefficients of P), m ≥ (dH)² an integer, w := the number of base-b digits of P(m), A := max(1, log_b w), and
D := D(A), W_low := W_low(A) the parameters of §0.3 with κ₀ = 1 (D(1), W_low(1) those with A = 1). Let
0 ≤ C ≤ 0.33√(ln w) and s an integer with |s − w(b − 1)/2| ≤ C·b·√w. Assume

  (α) w ≥ b,  or  (β) W_low(1) ≤ w < b and (C + 1)·D(1)/√w ≤ 10^{−3}.

Then #{0 ≤ n < m : s_b(P(n)) = s} = 0 if R_P(s) = 0, and otherwise

  #{0 ≤ n < m : s_b(P(n)) = s} = m·(b − 1)·ν_m(s)·U_w(s)·(1 + ϑ),   (b − 1)ν_m(s) = R_P(s)·(1 + η),
  |ϑ| ≤ 25(C + 1)D/√w + 0.43·w^{−1/3} + 1.48·b^{−1/2}·w^{−0.0465},   |η| ≤ (b − 1)/m,

where ν_m := ν_{{0,…,m−1}}. The same holds for {1, …, m} in place of {0, …, m − 1} (with ν over {1, …, m}). For fixed b
and P, ϑ → 0 and η → 0 as m → ∞, uniformly in 0 ≤ C ≤ 0.33√(ln w).

U_w(s) is a Gaussian up to a relative error that vanishes in the window (Lemma 8.1 with N = w, every integer b ≥ 64):

  U_w(s) = (1/(σ_w√(2π)))·(e^{−(s−c_w)²/(2σ_w²)} + r),  |r| ≤ ε_U*(w) ≤ 0.21/w  (w ≥ 64),

and in the window of Theorem C, e^{−(s−c_w)²/(2σ_w²)} ≥ w^{−0.6534001} (§9.4), so U_w(s) =
e^{−(s−c_w)²/(2σ_w²)}/(σ_w√(2π))·(1 + r′) with |r′| ≤ 0.21·w^{−0.3465999}.

**Numbers** (§11). B₀(2) ≤ e^{151.38} ≈ 2^{218.40}, B₀(3) ≤ e^{946.23} ≈ 2^{1365.12}, B₀(4) ≤ e^{5650.73} ≈ 2^{8152.28}: the
exponents are x₀(g_d) = 151.3753…, 946.2243…, 5650.7209… **rounded up** to 0.01 (so "b ≥ e^{151.38}" is a sufficient
condition), and in each case the maximum defining B₀(d) is e^{x₀(g)}. At d = 3, a′ = 0, κ₀ = 1, A = 1: m₀ = 6,
K₁ = 61, K₂ = 158, c_ρ = 88.4 + 17/46 = 88.7695…; **D = 228 for every prime power b and D = 370 for every power of ten**
(λ_b = log₂ 10); W_low = 2D + 63·⌈c_ρ·log₂ b⌉, e.g. 7,639,836 at b = 2^{1366} and 7,636,277 at b = 10^{411} (the least
power of 2, resp. of 10, that is ≥ e^{946.23}); (β)'s condition λ ≤ 10^{−3} needs w ≥ 10⁶D²(C + 1)², i.e.
w ≥ 5.1984·10¹⁰(C + 1)² (prime power), 1.369·10¹¹(C + 1)² (power of ten).

**Remark (large leading coefficients).** The hypothesis a′ ≤ log₂ b of Theorem C is used in one place only: in
case (α), §10.2 uses a′ ≤ 1.4427·ln w, which follows from a′ ≤ log₂ b ≤ log₂ w. Case (β) does not use it. So, with the
same proof, **Theorem C holds for every integer a′ ≥ 0 with ℓ ≤ b^{a′} when (α) is replaced by w ≥ max(b, 2^{a′})**
(then a′ ≤ log₂ w = ln w/ln 2 ≤ 1.4427·ln w), and (β) needs no condition on a′. In particular, for every P and every
integer b ≥ B₀(d), with a′ := ⌈log_b ℓ⌉, the conclusion of Theorem C holds for all m ≥ (dH)² whose w is at least
max(b, 2^{a′}).

### 0.5 Outline

χ(θ) := E_{n∈I} e(θ·s_P(n)) is written exactly, by the product formula for digit-product functions (§2), as
Σ_h F̂_θ(h)Z(h) with Z(h) := E_{n∈I} e(hP(n)/b^w). A model χ_mod = Σ_{J<b−1} χ_J keeps the digits at the 2D "edge"
positions (the D lowest and the D highest of the w) and replaces the w − 2D middle digits by independent uniform
digits, twisted by e(J·/(b − 1)) so that the residue of P(n) mod b − 1 is kept; its Fourier coefficients are exact and
its inverse transform is
(b − 1)·E[1[P(n) ≡ s]·U_{w−2D}(s − edge sum)] (§7). The difference χ − χ_mod is bounded uniformly in θ (Proposition
7.5): frequencies h with |Z(h)| small are handled in L¹ by an envelope (§3) and the arc-mass lemma (§4), since by
Theorem A and the transfer lemma (§5) every h with |Z(h)| ≥ 1/T is within V_T·b^{−w} of a rational of denominator
≤ Q_T; frequencies with |Z(h)| large are near such a rational r, and the dichotomy of §6 (is r − J/(b − 1) b-smooth or
not?) shows that the true and the model middle products agree up to b^{−Y}. Inverting (§9) gives the probability up to
2b^{−1.2A−3/2}, and the main term is compared with (b − 1)ν_I(s)U_w(s) by the explicit local limit theorem for sums of
uniform digits (§8). Theorem C (§10) is Theorem B with I = {0, …, m − 1}, κ₀ = 1, A = max(1, log_b w).

### 0.6 What is classical and what is not new

- The statement of Theorem A **without explicit exponents** is known: it is the one-dimensional case of Exercise 21
  of T. Tao, *254B Notes 1: Equidistribution of polynomial sequences in tori* (2010; §1.1 of *Higher order Fourier
  analysis*, AMS 2012), with q ≪ δ^{−O(1)} and ‖qα_d‖ ≪ δ^{−O(1)}N^{−d}, and it is proved there by the same route
  (van der Corput's inequality, a Vinogradov-type lemma, induction on the degree). What is done in §1 is the
  bookkeeping: every exponent and constant, for every M ≥ 1 and every 0 < δ ≤ 1, which §§5–9 need.
- The problem addressed by Theorems B and C is posed by M. Drmota, C. Mauduit and J. Rivat, *The sum-of-digits
  function of polynomial sequences*, J. London Math. Soc. 84 (2011). As we read their text (the authors' preprint,
  read on 2026-12-09; formulas restored from a machine extraction): for a prime q ≥ q₀(d) not dividing the leading
  coefficient they prove Σ_{n<x} e(α·s_q(P(n))) ≪ x^{1−σ} with a constant depending on α (their Theorem 1, with
  q₀(d) ≤ exp(67d³(log d)²)) and the distribution of s_q(P(n)) in residue classes (their Theorems 2, 3); and they
  state: "Problem 2. For any integer valued polynomial P of degree d and for any integer k close to
  ((q − 1)/2)·d·log_q x, give the number of integers n ≤ x such that s_q(P(n)) = k. […] as the estimate (2.1) is
  not uniform in α Problem 2 remains open for d ≥ 3." Theorem C gives that number **for polynomials with integer
  coefficients, for integer bases b ≥ B₀(d), and for k in the central window** |k − c_w| ≤ 0.33√(ln w)·b√w, where
  c_w = w(b − 1)/2 and w, the digit length of P(m), is d·log_b m + O(1), so that c_w differs from their centre by a
  bounded multiple of b. The uniform relative asymptotic of Theorem C is not claimed for b < B₀(d), for k outside
  that window, or for integer-valued polynomials with rational coefficients (Theorem B (i) and the residue
  statements hold as stated without the window). Whether this was known after 2011 we could not determine: two
  literature searches found nothing, which is not a determination of priority.
- Classical facts used are listed in Appendix A (Dirichlet's pigeonhole principle, finite Fourier inversion, the
  product formula for the sine and the values ζ(2) = π²/6, ζ(4) = π⁴/90, two Gaussian integrals, H_n ≤ 1 + ln n,
  |sin πx| ≥ 2‖x‖, sin y ≥ y − y³/6 for y ≥ 0, counting residues in an interval).

---

## 1. Exponential sums; proof of Theorem A

All sums "over [0, M)" are over the integers 0 ≤ m < M; M ≥ 1 is an integer (a number of terms) throughout.

**Lemma 1.1 (Dirichlet).** For real γ and an integer N ≥ 1 some integer 1 ≤ Q ≤ N has ‖Qγ‖ ≤ 1/(N + 1).

*Proof.* Write {x} := x − ⌊x⌋. The N + 2 numbers {jγ} (0 ≤ j ≤ N) and 1 lie in [0, 1], which is the union of the
N + 1 closed intervals [i/(N + 1), (i + 1)/(N + 1)], 0 ≤ i ≤ N; by the pigeonhole principle two of the N + 2 numbers
lie in one interval. If they are {jγ} and {j′γ} with j > j′, Q := j − j′ ∈ [1, N] has ‖Qγ‖ ≤ |{jγ} − {j′γ}| ≤
1/(N + 1). If they are 1 and {jγ}, then j ≠ 0 (the number {0·γ} = 0 and the number 1 are at distance 1 > 1/(N + 1)),
and Q := j has ‖Qγ‖ ≤ 1 − {jγ} ≤ 1/(N + 1). ∎

**Lemma 1.2 (Vinogradov-type lemma).** Let β ∈ ℝ, H ≥ 1 an integer, 0 < η ≤ 1, 0 < ε ≤ η/16 and H ≥ 64/η². If at
least ηH integers h ∈ [1, H] satisfy ‖hβ‖ ≤ ε, then some integer 1 ≤ q ≤ 8/η has ‖qβ‖ ≤ 8qε/(ηH) ≤ 64ε/(η²H).

*Proof.* Let Q₁ := ⌊8/η⌋ ≥ 8. Lemma 1.1 with N = Q₁ gives 1 ≤ q ≤ Q₁ ≤ 8/η with ‖qβ‖ ≤ 1/(Q₁ + 1) < η/8
(Q₁ + 1 > 8/η). Write qβ = z + ν with z ∈ ℤ and |ν| = ‖qβ‖ < η/8. If ν = 0 the claim holds. Otherwise split [1, H]
into the q residue classes j mod q (j = 1, …, q). In class j the elements are h = j + qu with u running over a set T_j
of consecutive integers, Σ_j #T_j = H, and hβ = jβ + uqβ ≡ jβ + uν (mod 1). The real numbers jβ + uν (u ∈ T_j) lie in
a closed real interval of length λ_j ≤ |ν|·#T_j. A good h (‖hβ‖ ≤ ε) in class j has jβ + uν ∈ [z′ − ε, z′ + ε] for
some integer z′; the integers z′ whose window [z′ − ε, z′ + ε] meets that interval lie in an interval of length
λ_j + 2ε, so there are at most λ_j + 2ε + 1 ≤ λ_j + 2 of them (ε ≤ 1/16); and for each z′ at most 2ε/|ν| + 1 values
of u have jβ + uν ∈ [z′ − ε, z′ + ε] (these u form an interval of length 2ε/|ν|). So the number of good h is at most

  Σ_j (λ_j + 2)(2ε/|ν| + 1) ≤ (|ν|H + 2q)(2ε/|ν| + 1) = 2εH + |ν|H + 4qε/|ν| + 2q.

Here 2εH ≤ ηH/8, |ν|H < ηH/8 and 2q ≤ 16/η ≤ ηH/4 (the last because H ≥ 64/η²), so these three terms total less than
ηH/2. If also 4qε/|ν| < ηH/2, the number of good h would be < ηH, contrary to the hypothesis. Hence
4qε/|ν| ≥ ηH/2, i.e. ‖qβ‖ = |ν| ≤ 8qε/(ηH), and q ≤ 8/η gives ≤ 64ε/(η²H). ∎

**Lemma 1.3 (van der Corput's inequality).** For a real function P on [0, M) and S := Σ_{0≤m<M} e(P(m)):

  |S|² ≤ M + 2Σ_{h=1}^{M−1}|S_h|,   S_h := Σ_{0≤m<M−h} e(P(m + h) − P(m)).

*Proof.* |S|² = Σ_{0≤m,m′<M} e(P(m′) − P(m)). The M pairs with m′ = m give M. The pairs with m′ − m = h ∈ [1, M − 1]
give S_h; those with m − m′ = h give the complex conjugate of S_h. So |S|² = M + 2 Re Σ_{h=1}^{M−1} S_h. ∎

**Lemma 1.4 (differencing).** If P(m) = Σ_{i≤d} γ_i m^i (real, d ≥ 1) and h is real, then
Δ_hP(m) := P(m + h) − P(m) is a polynomial in m of degree ≤ d − 1 whose coefficient of m^{d−1} is d·γ_d·h.

*Proof.* Δ_hP(m) = Σ_i γ_i((m + h)^i − m^i). For i = d the binomial theorem gives γ_d(d·h·m^{d−1} + lower terms); for
i < d the term has degree ≤ i − 1 ≤ d − 2. ∎ [§A2: exact, random rational P of degree 4, 5.]

### 1.1 Proof of Theorem A

*d = 1.* If γ₁ ∈ ℤ, Q = 1 works (‖γ₁‖ = 0). Otherwise the geometric sum gives
|Σ_{m<M} e(γ₁m + γ₀)| = |sin(πMγ₁)|/|sin(πγ₁)| ≤ 1/(2‖γ₁‖) (Appendix A, (A6)), so δM ≤ 1/(2‖γ₁‖), and Q = 1 ≤ 2⁰δ⁰
has ‖Qγ₁‖ ≤ (1/2)δ^{−1}M^{−1} ≤ 2⁰δ^{−1}M^{−1}. So Theorem A holds for d = 1 with (0, 0, 0, 1).

*Induction step.* Let d ≥ 2 and assume Theorem A for d − 1 with (a, e, c, f) := (a_{d−1}, e_{d−1}, c_{d−1}, f_{d−1}),
and assume f ≥ d − 1 (true for d − 1 = 1, f₁ = 1; for d − 1 ≥ 2 by Lemma 1.5(c) below, proved from the recursion
alone). Let P, M, δ be as in Theorem A for d and put

  X₁ := 2^{2a+6e+11}·δ^{−(4e+4)},   X₂ := (2^{a+3e+c+3f+6}·δ^{−(2e+2f+2)})^{1/(d−1)}.

**Main case: M ≥ X₁ and M ≥ X₂.** As δ ≤ 1 and a, e ≥ 0: M ≥ 2¹¹, δ²M ≥ 2¹¹δ^{−2} ≥ 4, M − 1 ≥ M/2 and
H := M − 1 ≥ M/2 ≥ 2^{2a+6e+10}δ^{−(4e+4)}.

*Step 1 (differencing).* Let 𝒢 := {1 ≤ h ≤ M − 1 : |S_h| ≥ δ²M/8} with S_h as in Lemma 1.3. Terms h ∉ 𝒢 contribute
< δ²M/8 each and terms h ∈ 𝒢 at most M − h ≤ M, so Lemma 1.3 gives δ²M² ≤ |S|² ≤ M + 2(M − 1)δ²M/8 + 2M·#𝒢 ≤
M + δ²M²/4 + 2M·#𝒢, hence #𝒢 ≥ (3δ²M/4 − 1)/2 ≥ δ²M/4 (the last step is δ²M ≥ 4). For h ∈ 𝒢 put M_h := M − h
(an integer ≥ 1; M_h ≥ |S_h| > 0) and δ_h := |S_h|/M_h ∈ (0, 1]; δ_h ≥ (δ²M/8)/M = δ²/8. S_h is the Weyl sum of the
polynomial m ↦ Δ_hP(m) over [0, M_h), which by Lemma 1.4 has degree ≤ d − 1 and coefficient dγ_dh at m^{d−1}. Theorem A
for d − 1 gives an integer q_h with

  1 ≤ q_h ≤ 2^a δ_h^{−e} ≤ 2^{a+3e}δ^{−2e} =: Q₀,
  ‖q_h·dγ_d h‖ ≤ 2^c δ_h^{−f} M_h^{−(d−1)} = 2^c M_h^{f−(d−1)}|S_h|^{−f} ≤ 2^c M^{f−(d−1)}(8/(δ²M))^f = 2^{c+3f}δ^{−2f}M^{−(d−1)} =: ε,

using M_h ≤ M with f − (d − 1) ≥ 0, and |S_h| ≥ δ²M/8.

*Step 2 (pigeonhole).* The integers q_h lie in [1, Q₀], so they take at most ⌊Q₀⌋ ≤ Q₀ values (Q₀ ≥ 1); one value
q₀ is taken for at least #𝒢/Q₀ ≥ δ²M/(4Q₀) = ηM ≥ ηH values h ∈ 𝒢, where η := 2^{−(a+3e+2)}δ^{2e+2} ∈ (0, 1]. Each
such h satisfies ‖hβ‖ ≤ ε for β := dq₀γ_d.

*Step 3 (Lemma 1.2).* Its hypotheses: ε ≤ η/16 ⟺ 2^{c+3f}δ^{−2f}M^{−(d−1)} ≤ 2^{−(a+3e+6)}δ^{2e+2} ⟺
M^{d−1} ≥ 2^{a+3e+c+3f+6}δ^{−(2e+2f+2)} = X₂^{d−1}, true; H ≥ 64/η² = 2^{2a+6e+10}δ^{−(4e+4)}, true (above). So some
integer 1 ≤ q₁ ≤ 8/η = 2^{a+3e+5}δ^{−(2e+2)} has, with 1/H ≤ 2/M,

  ‖q₁β‖ ≤ 64ε/(η²H) ≤ 2⁶·2^{c+3f}δ^{−2f}M^{−(d−1)}·2^{2a+6e+4}δ^{−(4e+4)}·2M^{−1} = 2^{2a+6e+3f+c+11}δ^{−(2f+4e+4)}M^{−d}.

Put Q := dq₀q₁. Then 1 ≤ Q ≤ d·2^{a+3e}δ^{−2e}·2^{a+3e+5}δ^{−(2e+2)} ≤ 2^{2a+6e+5+⌈log₂ d⌉}δ^{−(4e+2)} = 2^{a_d}δ^{−e_d},
and ‖Qγ_d‖ = ‖q₁β‖ ≤ 2^{c_d}δ^{−f_d}M^{−d}, because c_d ≥ 2a + 6e + 3f + c + 11 and f_d ≥ 2f + 4e + 4 (first entries
of the maxima) and δ ≤ 1.

**Small M: M < X₁ or M < X₂.** Lemma 1.1 with N := ⌊2^{a_d}δ^{−e_d}⌋ ≥ 1 gives 1 ≤ Q ≤ N ≤ 2^{a_d}δ^{−e_d} with
‖Qγ_d‖ ≤ 1/(N + 1) < 2^{−a_d}δ^{e_d}. This is ≤ 2^{c_d}δ^{−f_d}M^{−d} whenever M^d ≤ 2^{a_d+c_d}δ^{−(e_d+f_d)}, and
that holds: if M < X₁, then M^d < 2^{d(2a+6e+11)}δ^{−d(4e+4)} ≤ 2^{a_d+c_d}δ^{−(e_d+f_d)}, because
a_d + c_d ≥ d(2a + 6e + 11) and e_d + f_d ≥ d(4e + 4) (second entries of the maxima) and δ ≤ 1; if M < X₂, then
M^d < X₂^d = 2^{d(a+3e+c+3f+6)/(d−1)}δ^{−d(2e+2f+2)/(d−1)} ≤ 2^{a_d+c_d}δ^{−(e_d+f_d)} by the third entries
(c_d + a_d ≥ ⌈d(a + 3e + c + 3f + 6)/(d − 1)⌉ and f_d + e_d ≥ ⌈d(2f + 2e + 2)/(d − 1)⌉). ∎

[§A re-verifies every exponent identity and inequality of the induction step, d = 2, …, 6, in exact integers and
Fractions.]

**Lemma 1.5 (the exponents).** (a) e_d = (2/3)(4^{d−1} − 1) for d ≥ 1. (b) f_d = (d − 1)e_d + 2d for d ≥ 2; in the
maximum defining f_d the second entry is the largest for d ≥ 3, and all three entries equal 6 at d = 2. (c) For every
d ≥ 2: f_d ≥ e_d + 2d ≥ d, f_d ≥ e_d, g_d := 2e_d + f_d = (d + 1)e_d + 2d ≥ 10, e_d + f_d = d·e_d + 2d ≥ 8; and
e_d, f_d, g_d are increasing in d.

*Proof.* (a) e₁ = 0 = (2/3)(4⁰ − 1), and (2/3)(4^{d−1} − 1)·4 + 2 = (2/3)(4^d − 1). (b) The second entry is
d(4e_{d−1} + 4) − e_d = d(e_d + 2) − e_d = (d − 1)e_d + 2d (as 4e_{d−1} + 4 = e_d + 2). At d = 2 (from (0, 0, 0, 1)) the
three entries are 2 + 4 = 6, 2·4 − 2 = 6 and ⌈2·4/1⌉ − 2 = 6, so f₂ = 6 = 1·2 + 4. Let d ≥ 3, e := e_{d−1} ≥ 2, and
assume f_{d−1} = (d − 2)e + 2(d − 1). The first entry is 2f_{d−1} + 4e + 4 = 2de + 4d; the second is
(d − 1)(4e + 2) + 2d = (4d − 4)e + 4d − 2; second minus first = (2d − 4)e − 2 ≥ 2·2 − 2 > 0. For the third,
d(2f_{d−1} + 2e + 2)/(d − 1) ≤ d(4e + 4) ⟺ 2f_{d−1} + 2e + 2 ≤ (d − 1)(4e + 4) ⟺ (2d − 2)e + 4d − 2 ≤
(4d − 4)e + 4d − 4 ⟺ (2d − 2)e ≥ 2, true; as d(4e + 4) is an integer, the ceiling is ≤ d(4e + 4) too, so the third
entry is ≤ the second. Induction. (c) f_d = (d − 1)e_d + 2d ≥ e_d + 2d for d ≥ 2. g_d = 2e_d + f_d = (d + 1)e_d + 2d,
e_d + f_d = de_d + 2d; at d = 2 these are 10 and 8, and e_d (by (a)), hence f_d, g_d, e_d + f_d, increase with d. ∎

Lemma 1.5 uses only the recursion, so its use in the induction step (f_{d−1} ≥ d − 1) is not circular. [§A: the
recursion and the closed forms in exact integers for d ≤ 6; the table of §0.2.]

---

## 2. Digit-product functions

In §§2–4, b ≥ 2 and w ≥ 1 are integers. For 0 ≤ h < b^w let a₁(h), …, a_w(h) ∈ {0, …, b − 1} be the digits of h
read from the most significant one, h = Σ_{j=1}^{w} a_j(h)b^{w−j} (so a_j(h) = digit_{w−j}(h)), and α := h/b^w =
Σ_{j=1}^{w} a_j(h)b^{−j}: the a_j(h) are the **fractional digits** of α.

**Lemma 2.1 (product formula).** Let f₀, …, f_{w−1} : {0, …, b − 1} → ℂ be arbitrary and F(N) := ∏_{i<w} f_i(digit_i N)
for 0 ≤ N < b^w. For h ∈ ℤ put α := h/b^w and F̂(h) := b^{−w}Σ_{0≤N<b^w} F(N)e(−hN/b^w). Then

  F̂(h) = ∏_{i<w} φ_i(bⁱα),  φ_i(t) := (1/b)Σ_{0≤d<b} f_i(d)e(−dt),

and F(N) = Σ_{0≤h<b^w} F̂(h)e(hN/b^w) for every integer 0 ≤ N < b^w.

*Proof.* N ↦ (digit₀N, …, digit_{w−1}N) is a bijection from [0, b^w) onto {0, …, b − 1}^w with N = Σ_i digit_i(N)bⁱ,
and e(−hN/b^w) = ∏_{i<w} e(−digit_i(N)·bⁱα). So the sum over N is the product over i of the sums over d_i := digit_i N,
which are b·φ_i(bⁱα). The second formula is finite Fourier inversion on ℤ/b^wℤ (Appendix A, (A2)). ∎
[§2: direct transform against the product, b = 3, 4, 6, 10, w = 2, 3, random f_i.]

**Lemma 2.2 (cells).** For 0 ≤ h < b^w and 0 ≤ i < w, bⁱα ≡ t (mod 1) for some t ∈ [a_{i+1}(h)/b, (a_{i+1}(h) + 1)/b).

*Proof.* bⁱα = Σ_{j≤i} a_jb^{i−j} + a_{i+1}/b + Σ_{j=i+2}^{w} a_jb^{i−j}; the first sum is an integer, and the last lies
in [0, (b − 1)Σ_{j≥i+2}b^{i−j}) = [0, 1/b) (a finite sum, so the upper end is not attained). ∎

So in a product ∏_{i<w}ψ_i(bⁱα − c_i) (any centres c_i) the factor at position i is governed by the fractional digit
a_{i+1}(h): the low positions of N correspond to the leading digits of α, the high positions to its trailing digits.

---

## 3. The local factor φ₁

For an integer b ≥ 2 let

  φ₁(t) := (1/b)Σ_{0≤d<b} e(−dt),   μ(y) := (1/b)Σ_{0≤d<b} e(yd) = φ₁(−y).

φ₁ is 1-periodic, φ₁(0) = 1, |φ₁| ≤ 1, and for t ∉ ℤ the geometric sum gives |φ₁(t)| = |sin(πbt)|/(b·|sin(πt)|) ≤
min(1, 1/(2b‖t‖)) (Appendix A, (A6)). μ(y) is the characteristic function of a uniform digit: μ(y)^k = E e(y·Y_k) for
Y_k a sum of k independent uniform digits.

**Lemma 3.1 (envelope for any centre).** Let b ≥ 64 be an integer. Put γ(0) = γ(1) := 1, γ(j) := 1/(2(j − 1)) for
j ≥ 2, m″(j) := min(j, b − j) for j ∈ {0, …, b − 1}, and for c ∈ ℝ let a_c := ⌊b·(c − ⌊c⌋)⌋ ∈ {0, …, b − 1} (the cell
of c mod 1) and g_c(a) := γ(m″((a − a_c) mod b)) for a ∈ {0, …, b − 1}. Then:
(a) if t ≡ t′ (mod 1) with t′ ∈ [a/b, (a + 1)/b), then |φ₁(t − c)| ≤ g_c(a), and |μ′φ₁(t − c)| ≤ g_c(a) for every
complex μ′ with |μ′| ≤ 1;
(b) 0 ≤ g_c ≤ 1, and G_* := Σ_{a<b} g_c(a) does not depend on c: G_* = 3 + H_{b/2−2} + 1/(b − 2) if b is even,
G_* = 3 + H_{(b−3)/2} if b is odd; and 1 ≤ G_* ≤ ln b + 3.33 ≤ G := ln b + 4.

*Proof.* (a) Take representatives t′ ∈ [a/b, (a + 1)/b) and c′ ∈ [a_c/b, (a_c + 1)/b) of t and c mod 1. Then
t′ − c′ ∈ ((a − a_c − 1)/b, (a − a_c + 1)/b), so t − c ≡ j/b + ξ (mod 1) with j := (a − a_c) mod b and |ξ| < 1/b.
‖j/b‖ = m″(j)/b, so ‖t − c‖ ≥ m″(j)/b − |ξ| > (m″(j) − 1)/b. If m″(j) ≥ 2, then t − c ∉ ℤ and
|φ₁(t − c)| ≤ 1/(2b‖t − c‖) < 1/(2(m″(j) − 1)) = γ(m″(j)); if m″(j) ≤ 1, |φ₁| ≤ 1 = γ(m″(j)). The factor μ′ only
decreases the modulus.
(b) γ takes values in (0, 1]. a ↦ (a − a_c) mod b is a bijection of {0, …, b − 1}, so G_* = Σ_{j<b} γ(m″(j)).
*b even:* m″(j) = 0 for j = 0 only, = b/2 for j = b/2 only, and = l for exactly two j (j = l, b − l) when
1 ≤ l ≤ b/2 − 1. So G_* = 1 + 2 + 2Σ_{l=2}^{b/2−1} 1/(2(l − 1)) + 1/(2(b/2 − 1)) = 3 + H_{b/2−2} + 1/(b − 2), and by
H_n ≤ 1 + ln n (Appendix A, (A8); n = b/2 − 2 ≥ 1): G_* ≤ 4 + ln(b/2) + 1/62 = ln b + 3.3229… ≤ ln b + 3.33.
*b odd:* m″(j) = 0 for j = 0 only and = l for exactly two j when 1 ≤ l ≤ (b − 1)/2 (j = l and b − l, distinct as b is
odd). So G_* = 1 + 2 + 2Σ_{l=2}^{(b−1)/2} 1/(2(l − 1)) = 3 + H_{(b−3)/2} ≤ 4 + ln((b − 3)/2) < ln b + 4 − ln 2 =
ln b + 3.3069… ≤ ln b + 3.33. In both cases G_* ≥ γ(0) = 1. ∎ [§3: G_* exact for b ∈ {64, 65, 67, 81, 100, 125, 128,
1000, 1021}; the pointwise bound at random (t, c), cell ends included.]

**Lemma 3.2 (the bound ρ).** Let b ≥ 64 be an integer and ρ := 0.96. If ‖t‖ ≥ 1/(3b), then |φ₁(t)| ≤ 0.8287 ≤ ρ;
hence |μ′φ₁(t)| ≤ ρ for |μ′| ≤ 1.

*Proof.* |φ₁| is even and 1-periodic, so take t ∈ [1/(3b), 1/2] and x := bt ∈ [1/3, b/2].
*Case x ≥ 2.* sin(πt) ≥ 2t on [0, 1/2] (Appendix A, (A6)), so |φ₁(t)| ≤ 1/(b·2t) = 1/(2x) ≤ 1/4.
*Case 1/3 ≤ x ≤ 2.* Then 0 < t ≤ 2/b ≤ 1/32, and sin y ≥ y − y³/6 (y ≥ 0) gives sin(πt) ≥ πt(1 − (π/32)²/6) =
0.998393…·πt ≥ 0.998·πt (rounded down: safe for a lower bound). So |φ₁(t)| ≤ |sin(πx)|/(0.998·πx). For x ∈ [1/3, 1]:
the function y ↦ sin y/y is decreasing on (0, π], since its derivative is (y cos y − sin y)/y² and k(y) := y cos y − sin y
has k(0) = 0 and k′(y) = −y sin y < 0 on (0, π), so k < 0 on (0, π]; hence sin(πx)/(πx) ≤ sin(π/3)/(π/3) = 0.826993…,
and |φ₁(t)| ≤ 0.826993…/0.998 = 0.828650… ≤ 0.8287 (rounded up). For x ∈ [1, 2]: |φ₁(t)| ≤ 1/(0.998π·1) = 0.31895… .
The largest of the bounds is 0.8287, at the extreme x = 1/3 (a bound, not an attained value). ∎ [§3: the supremum of
|φ₁| on ‖t‖ ≥ 1/(3b) on a fine grid is 0.82699–0.82703 for b = 64, 67, 100, 1021.]

**Lemma 3.3 (Lipschitz).** For every integer b ≥ 2 and real x, y: |φ₁(x) − φ₁(y)| ≤ π(b − 1)|x − y| ≤ πb|x − y|.

*Proof.* |e(−dx) − e(−dy)| ≤ 2πd|x − y| (Appendix A, (A7)), and (1/b)Σ_{d<b}2πd = π(b − 1). ∎

**Lemma 3.4 (Dirichlet kernel).** For an integer b ≥ 2, integers D′ ≥ 0, k ≥ 1 and real y,

  ∏_{i=D′}^{D′+k−1} φ₁(bⁱy) = b^{−k}Σ_{0≤d<b^k} e(−d·b^{D′}y),

and its modulus is ≤ min(1, 1/(2b^k‖b^{D′}y‖)) (the second entry read as +∞ when b^{D′}y ∈ ℤ).

*Proof.* Expanding the product, the exponent is −Σ_{l<k} d_{D′+l}b^{D′+l}y = −b^{D′}y·Σ_l d_{D′+l}b^l, and
d := Σ_{l<k} d_{D′+l}b^l runs once over [0, b^k). For z ∉ ℤ, |Σ_{d<b^k}e(−dz)| = |sin(πb^kz)|/|sin(πz)| ≤ 1/(2‖z‖)
(A6); the modulus is ≤ 1 trivially. ∎ [§3.]

**Lemma 3.5 (telescoping).** For complex x₁, …, x_n, y₁, …, y_n of modulus ≤ 1, |∏x_i − ∏y_i| ≤ Σ|x_i − y_i|.

*Proof.* ∏_i x_i − ∏_i y_i = Σ_{k=1}^n x₁⋯x_{k−1}(x_k − y_k)y_{k+1}⋯y_n, and every product of the x's and y's has
modulus ≤ 1. ∎

---

## 4. Arc sets and the arc-mass lemma

For an integer b ≥ 2, an integer w ≥ 1 and reals Q ≥ 1, V ≥ 0 let

  𝒜(w, Q, V) := {h ∈ ℤ ∩ [0, b^w) : ‖h/b^w − r‖ ≤ V·b^{−w} for some rational r with den(r) ≤ Q},
  p := ⌈log_b(2Q²)⌉ (≥ 1),   s := ⌈log_b(2V + 1)⌉ (≥ 0).

**Lemma 4.1 (arc mass, position-dependent envelopes).** Let G ≥ 1 and g^{(1)}, …, g^{(w)} : {0, …, b − 1} → [0, 1]
with Σ_a g^{(j)}(a) ≤ G for every j. Write 𝒜 := 𝒜(w, Q, V) and a_j := a_j(h).
(a) If p + s ≤ w and ω : 𝒜 → [0, ∞) satisfies ω(h) ≤ ∏_{j≤p} g^{(j)}(a_j)·∏_{j>w−s} g^{(j)}(a_j) for every h ∈ 𝒜, then
Σ_{h∈𝒜} ω(h) ≤ 4G^{p+s}.
(b) Always Σ_{h∈𝒜} ∏_{j=1}^{w} g^{(j)}(a_j) ≤ 4G^{p+s}.

*Proof.* (a) Group the h ∈ 𝒜 by their prefix π := (a₁, …, a_p) (p ≤ w), read also as the integer Σ_{j≤p}a_jb^{p−j}.
For such h, α := h/b^w lies in C_π := [π/b^p, (π + 1)/b^p), and some rational r with den(r) ≤ Q satisfies
‖α − r‖ ≤ Vb^{−w}; so r mod 1 lies in the arc C_π⁺ of ℝ/ℤ obtained by widening C_π by Vb^{−w} on each side, of length
b^{−p} + 2Vb^{−w}. Since 2V + 1 ≤ b^s, 2V < b^s and 2Vb^{−w} < b^{s−w} ≤ b^{−p} (p + s ≤ w); so the length is
< 2b^{−p} ≤ 1/Q² (b^p ≥ 2Q²). Two distinct points a/q, a′/q′ of ℝ/ℤ with q, q′ ≤ Q satisfy
‖a/q − a′/q′‖ = ‖(aq′ − a′q)/(qq′)‖ ≥ 1/(qq′) ≥ 1/Q²; an arc of length < 1/Q² therefore contains at most one of them,
in particular at most 2. For each such r, the α with ‖α − r‖ ≤ Vb^{−w} form an arc of length 2Vb^{−w} < b^{s−w}, which
meets at most 2 of the cells [ub^{s−w}, (u + 1)b^{s−w}) (u = 0, …, b^{w−s} − 1) of ℝ/ℤ; and the cell containing α
determines (a₁, …, a_{w−s}) (it is u = ⌊αb^{w−s}⌋ = Σ_{j≤w−s}a_jb^{w−s−j}). So the h ∈ 𝒜 with prefix π have
(a₁, …, a_{w−s}) among at most 2·2 = 4 strings (in fact at most 1·2 = 2; the weaker count 4 is kept, as it is the
constant used throughout), and (a_{w−s+1}, …, a_w) is arbitrary. The positions j ≤ p and j > w − s
are disjoint (p ≤ w − s), hence

  Σ_{h∈𝒜, prefix π} ω(h) ≤ 4·∏_{j≤p} g^{(j)}(π_j)·∏_{j>w−s} Σ_{a<b} g^{(j)}(a) ≤ 4·∏_{j≤p} g^{(j)}(π_j)·G^s,

and summing over π, Σ_π ∏_{j≤p} g^{(j)}(π_j) = ∏_{j≤p}Σ_a g^{(j)}(a) ≤ G^p.
(b) If p + s ≤ w apply (a) with ω := ∏_{j=1}^w g^{(j)}(a_j) (the factors at positions p < j ≤ w − s are ≤ 1).
Otherwise Σ over all 0 ≤ h < b^w of ∏_j g^{(j)}(a_j(h)) = ∏_{j≤w}Σ_a g^{(j)}(a) ≤ G^w ≤ G^{p+s} ≤ 4G^{p+s} (G ≥ 1). ∎
[§4: brute force over all h for (b, w, Q, V) with b = 3, 4, 6, 8, 10, random envelopes, both parts, including the
"≤ 4 strings per prefix" count.]

---

## 5. The transfer lemma

Fix d ≥ 1 and (a, e, c, f) := (a_d, e_d, c_d, f_d) of Theorem A.

**Lemma 5.1 (transfer).** Let b ≥ 2 and w ≥ 1 be integers, P ∈ ℤ[X] of degree d with leading coefficient ℓ,
1 ≤ ℓ ≤ b^{a′} (a′ ≥ 0), I = {m₁, …, m₁ + M − 1} (M ≥ 1), κ₀ ≥ 0 real with 2ℓM^d ≥ b^{w−κ₀}, T ≥ 1, h ∈ ℤ ∩ [0, b^w),
α := h/b^w and Z(h) := E_{n∈I} e(αP(n)). If |Z(h)| ≥ 1/T, there is a rational r with

  den(r) ≤ Q_T := 2^a·b^{a′}·T^e   and   |α − r| ≤ V_T·b^{−w},  V_T := 2^{c+1}·b^{κ₀}·T^f.

In particular h ∈ 𝒜(w, Q_T, V_T).

*Proof.* With n = m₁ + t, 0 ≤ t < M, t ↦ αP(m₁ + t) is a real polynomial in t of degree ≤ d whose coefficient of t^d is
αℓ (the coefficient of t^d in P(m₁ + t) is ℓ). |Σ_{0≤t<M} e(αP(m₁ + t))| = M|Z(h)| ≥ M/T. Theorem A with δ := 1/T ∈ (0, 1]
and γ_d := αℓ gives an integer 1 ≤ Q ≤ 2^aT^e with ‖Qℓα‖ ≤ 2^cT^fM^{−d}. Let z be an integer nearest to Qℓα and
r := z/(Qℓ); den(r) divides Qℓ ≤ 2^aT^e·b^{a′}. And |α − r| = ‖Qℓα‖/(Qℓ) ≤ 2^cT^f/(ℓM^d) ≤ 2^cT^f·2b^{κ₀−w}, the last
step by 1/(ℓM^d) ≤ 2b^{κ₀−w}. ∎

Only the top coefficient of the Weyl polynomial is used; the lower coefficients of P never enter the analytic part.

---

## 6. Rationals against the points J/(b − 1)

For an integer b ≥ 3 and J ∈ {0, …, b − 2} put x_J := J/(b − 1). Since bⁱ ≡ 1 (mod b − 1), (bⁱ − 1)x_J ∈ ℤ for every
i ≥ 0: the points x_J are fixed by t ↦ bt mod 1.

**Lemma 6.1 (the b-smooth dichotomy).** Let b ≥ 3 be an integer, K ≥ 0 an integer, r a rational with
den(r) ≤ b^K, J ∈ {0, …, b − 2}, and y := r − x_J.
(a) bⁱr − x_J ≡ bⁱy (mod 1) for every integer i ≥ 0; den(y) divides den(r)·(b − 1), so den(y) < b^{K+1}.
(b) If y is b-smooth, then den(y) divides den(r), and bⁱr ≡ x_J (mod 1) for every integer i ≥ λ_b·K.
(c) If y is not b-smooth, then ‖bⁱr − x_J‖ ≥ 1/den(y) > b^{−K−1} for every integer i ≥ 0; and for every real
0 < τ ≤ 1/(b + 1), among any K + 2 consecutive integers i ≥ 0 there is one with ‖bⁱr − x_J‖ ≥ τ.
(d) y is b-smooth for at most one J ∈ {0, …, b − 2}; such a J (called J*) exists iff (b − 1)r is b-smooth.

*Proof.* (a) bⁱr − x_J = bⁱy + (bⁱ − 1)x_J ≡ bⁱy. With r = v/q in lowest terms, y = (v(b − 1) − Jq)/(q(b − 1)), so
den(y) | q(b − 1) ≤ b^K(b − 1) < b^{K+1}.
(b) Let δ := den(y). Every prime of δ divides b, and gcd(b, b − 1) = 1, so gcd(δ, b − 1) = 1 and (by (a)) δ | q; hence
δ ≤ b^K. Let p | δ (so p | b) and v := v_p(δ). Then p^v ≤ δ ≤ b^K, so v ≤ K·ln b/ln p. For an integer i ≥ λ_bK,
v_p(bⁱ) = i·v_p(b) ≥ λ_bK·v_p(b) ≥ (ln b/(v_p(b)·ln p))·K·v_p(b) = K ln b/ln p ≥ v. This holds for every prime p | δ, so
δ | bⁱ, bⁱy ∈ ℤ, and by (a) bⁱr − x_J ∈ ℤ.
(c) Write δ := den(y) = σ·q₀ with σ := ∏_{p | b} p^{v_p(δ)} (a b-smooth integer) and gcd(q₀, b) = 1; y not b-smooth means q₀ ≥ 2. For i ≥ 0,
den(bⁱy) = δ/gcd(δ, bⁱ), and gcd(δ, bⁱ) is a b-smooth integer dividing δ = σq₀ with gcd(q₀, b) = 1, hence divides σ; so den(bⁱy) is a multiple of
q₀ ≥ 2, bⁱy ∉ ℤ, and ‖bⁱy‖ ≥ 1/den(bⁱy) ≥ 1/δ > b^{−K−1} (den(bⁱy) | δ; (a)). By (a), ‖bⁱr − x_J‖ = ‖bⁱy‖.
*Recurrence.* Let z be real with ‖z‖ < τ; write z = z′ + η with z′ ∈ ℤ and |η| = ‖z‖. Then bz = bz′ + bη with
|bη| < bτ ≤ b/(b + 1) < 1. If |bη| ≤ 1/2, ‖bz‖ = b‖z‖; if 1/2 < |bη| < 1, ‖bz‖ = 1 − b|η| > 1 − bτ ≥ τ (τ(b + 1) ≤ 1).
So ‖z‖ < τ and ‖bz‖ < τ imply ‖bz‖ = b‖z‖. If ‖b^{i′}y‖ < τ for the K + 2 indices i′ = i, …, i + K + 1, then
‖b^{i+K+1}y‖ = b^{K+1}‖bⁱy‖ ≥ b^{K+1}/δ > 1, contradicting ‖·‖ ≤ 1/2.
(d) If y_J := r − x_J and y_{J′} are b-smooth, so is y_J − y_{J′} = (J′ − J)/(b − 1) (the denominator of a difference
divides the lcm of the denominators). Its reduced denominator divides b − 1, which is coprime to b; being b-smooth it is
1, so (J′ − J)/(b − 1) ∈ ℤ and J = J′ (|J − J′| < b − 1). If y_J is b-smooth, (b − 1)r = J + (b − 1)y_J is b-smooth.
Conversely let (b − 1)r be b-smooth and write it t/σ in lowest terms, so σ is a b-smooth integer. gcd(σ, b − 1) = 1, so σ is invertible modulo b − 1 and
some J ∈ {0, …, b − 2} has σJ ≡ t (mod b − 1); then y_J = (t − σJ)/(σ(b − 1)) = (an integer)/σ is b-smooth. ∎
[§6: every reduced r with den(r) ≤ b^K and every J, for b ∈ {3, 4, 5, 6, 7, 8, 9, 10, 12, 15, 30} and small K, with
the exact stabilisation index against ⌈λ_bK⌉ and the extreme τ = 1/(b + 1).]

For a prime power b = p^j, b-smooth means "denominator a power of p", λ_b = 1, and (b) holds for i ≥ K.

**Lemma 6.2 (the threshold inequality (τ)).** For real b ≥ 128:

  0.84/b − b^{−5} − 1/(2(b − 1)) ≥ 1/(3b),                                                              (τ)

and 0.84/b ≤ 1/(b + 1).

*Proof.* Multiplying by b, (τ) is k(b) := 0.84 − b^{−4} − b/(2(b − 1)) ≥ 1/3. Here b/(2(b − 1)) = 1/2 + 1/(2(b − 1))
is decreasing and −b^{−4} increasing on b > 1, so k is increasing; k(128) = 0.84 − 3.73·10^{−9} − 0.5039370… =
0.336062… ≥ 0.333334. (At b = 64 it fails: k(64) = 0.33206….) The second claim is 0.84(b + 1) ≤ b ⟺ b ≥ 5.25. ∎ [§6.]

---

## 7. The characteristic function, the model, the comparison

**Standing hypotheses of §§7 and 9.** d ≥ 2, (a, e, c, f) = (a_d, e_d, c_d, f_d), g = 2e + f; b ≥ B₀(d) an integer;
P, ℓ, a′, I = {m₁, …, m₁ + M − 1}, w, κ₀, (S), A as in Theorem B, with W_low ≤ w ≤ b^A; the parameters m₀, K₁, K₂, τ₁,
Y, c_ρ, D, W_low of §0.3. Put

  D₁ := K₁ + K₂ + a′ + ⌈2.2A + m₀/3⌉ + 4,  so that  D = D₁ + ⌈λ_bK₁⌉ − K₁ ≥ D₁

(λ_b ≥ 1 and K₁ ∈ ℤ give ⌈λ_bK₁⌉ ≥ K₁). The **edge** positions are 𝓔 := [0, D) ∪ [w − D, w), the **middle** positions
𝓜 := [D, w − D) (integers; 2D ≤ w by Lemma 7.4), M′ := #𝓜 = w − 2D (= N of §0.3). For n ∈ I let
Σ^edge(n) := Σ_{i∈𝓔} digit_i(P(n)) ∈ [0, 2D(b − 1)]. Lemmas 7.1–7.3 use only 0 ≤ P(n) < b^w on I, b ≥ 3 and 2D ≤ w.

### 7.1 Residue law, characteristic function, model

**Lemma 7.1 (residue law).** For n ∈ I, s_P(n) ≡ P(n) (mod b − 1). Hence Pr_{n∈I}(s_P(n) = s) = 0 = ν_I(s) if
R_P(s) = 0.

*Proof.* P(n) = Σ_{i<w} digit_i(P(n))bⁱ (as 0 ≤ P(n) < b^w; leading zero digits contribute 0 to both sides) and
bⁱ ≡ 1 (mod b − 1). If R_P(s) = 0, no residue x has P(x) ≡ s (P(n) mod b − 1 depends on n mod b − 1 only, P ∈ ℤ[X]),
so ν_I(s) = 0, and s_P(n) ≡ P(n) ≢ s for every n. ∎

For θ ∈ ℝ put χ(θ) := E_{n∈I} e(θ·s_P(n)), and for 0 ≤ h < b^w, α := h/b^w and Z(h) := E_{n∈I} e(αP(n)). For
J ∈ {0, …, b − 2} put μ_J := μ(θ − x_J) = φ₁(x_J − θ) (|μ_J| ≤ 1).

**Lemma 7.2 (exact expansions).** For every θ ∈ ℝ:

  χ(θ) = Σ_{0≤h<b^w} F̂_θ(h)Z(h),   F̂_θ(h) := ∏_{i<w} φ₁(bⁱα − θ);

and for every J, χ_J(θ) := μ_J^{M′}·E_{n∈I}[e((θ − x_J)Σ^edge(n))·e(J·P(n)/(b − 1))] satisfies

  χ_J(θ) = Σ_{0≤h<b^w} F̂_{θ,J}(h)Z(h),   F̂_{θ,J}(h) := ∏_{i∈𝓔} φ₁(bⁱα − θ)·∏_{i∈𝓜} μ_J·φ₁(bⁱα − x_J).

Put χ_mod := Σ_{J=0}^{b−2} χ_J.

*Proof.* With f_i(d) := e(θd) for every i, F(N) := ∏_{i<w} f_i(digit_i N) = e(θ·Σ_{i<w}digit_i N), so F(P(n)) =
e(θs_P(n)). The local transform is (1/b)Σ_d e(θd)e(−dt) = φ₁(t − θ). Lemma 2.1 gives F(N) = Σ_h F̂_θ(h)e(hN/b^w) for
N = P(n) ∈ [0, b^w); average over n ∈ I. For χ_J take f_i(d) := e(θd) for i ∈ 𝓔 and f_i(d) := μ_Je(x_Jd) for i ∈ 𝓜;
the latter has transform (1/b)Σ_d μ_Je(x_Jd)e(−dt) = μ_Jφ₁(t − x_J). For N = P(n), the middle digits sum to
s_P(n) − Σ^edge(n) ≡ P(n) − Σ^edge(n) (mod b − 1) (Lemma 7.1), and e(x_J·k) depends only on k mod b − 1, so

  F_J(P(n)) = e(θΣ^edge(n))·μ_J^{M′}·e(x_J(P(n) − Σ^edge(n))) = μ_J^{M′}e((θ − x_J)Σ^edge(n))·e(JP(n)/(b − 1)).

Lemma 2.1 and averaging over n give the second expansion. ∎

(No window in θ: every J is summed at every θ. The model keeps the edge digits of P(n) and its residue mod b − 1, and
replaces the middle digits by independent uniform digits; see Lemma 7.3.)

**Lemma 7.3 (exact inversion).** For every integer s,

  ∫₀¹ χ_mod(θ)e(−θs)dθ = (b − 1)·E_{n∈I}[1[P(n) ≡ s (mod b − 1)]·U_{M′}(s − Σ^edge(n))],

and consequently, with ω_s the law of Σ^edge(n) for n uniform on {n ∈ I : P(n) ≡ s (mod b − 1)} (any probability
on the integers of [0, 2D(b − 1)] if that set is empty),

  |Pr_{n∈I}(s_P(n) = s) − (b − 1)ν_I(s)·Σ_v ω_s(v)U_{M′}(s − v)| ≤ sup_{θ∈ℝ}|χ(θ) − χ_mod(θ)|.                 (7.1)

*Proof.* μ is 1-periodic and Σ^edge(n), s are integers, so θ ↦ χ_J(θ)e(−θs) is 1-periodic; substitute θ = x_J + φ:

  ∫₀¹ χ_J(θ)e(−θs)dθ = e(−x_Js)·E_n[e(JP(n)/(b − 1))·∫₀¹ μ(φ)^{M′}e(φ(Σ^edge(n) − s))dφ].

For an integer v, μ(φ)^{M′}e(φ(v − s)) = E e(φ(Y_{M′} + v − s)) with Y_{M′} a sum of M′ uniform digits, and
Y_{M′} + v − s is an integer, so the inner integral is Pr(Y_{M′} = s − v) = U_{M′}(s − v) (Appendix A, (A3)). Summing
over J, e(−x_Js)e(JP(n)/(b − 1)) = e(J(P(n) − s)/(b − 1)) and Σ_{J<b−1} e(J(P(n) − s)/(b − 1)) = (b − 1)·1[P(n) ≡ s]
(A2). For (7.1): s_P is integer-valued, so Pr(s_P(n) = s) = ∫₀¹χ(θ)e(−θs)dθ (A3); subtract, and write
E_n[1[P(n) ≡ s]U_{M′}(s − Σ^edge(n))] = ν_I(s)Σ_vω_s(v)U_{M′}(s − v). ∎
[§7: the expansions of χ and of every χ_J, and the identity of Lemma 7.3 for every s, to within 10⁻¹⁰ in floating
point, for P = n² + n + 1 (b = 5), 2n³ − n + 3 (b = 7), n⁴ + 3 (b = 8), 3n² + 2 (b = 9), n³ + 2n (b = 6),
n² + 1 (b = 10), with padded values present.]

### 7.2 The threshold B₀ and the standing inequalities

**Lemma 7.4.** (a) Let g ≥ 10 be real and φ_g(x) := x − 3g·ln(x + 4) (x > −4). φ_g′(x) = 1 − 3g/(x + 4) is < 0 on
(−4, 3g − 4) and > 0 on (3g − 4, ∞); φ_g(3g − 4) < 0 and φ_g(x) → ∞ (x → ∞); so φ_g has exactly one zero x₀(g) on
(3g − 4, ∞), φ_g ≥ 0 on [x₀(g), ∞), and **x₀(g) > 151**.
(b) Under the standing hypotheses (b ≥ B₀(d)): with G := ln b + 4,
  (K) G ≤ b^{1/(3g)}, equivalently g ≤ ln b/(3 ln(ln b + 4));
  L ≥ 2a + c + 4; ln b > 151 (in particular ln b ≥ 40, b ≥ 128, 2π ≤ b, 12 ≤ b^{1/2}, 13.62 ≤ b^{1/15}, and
  b² − 1 ≥ 10^{131}).
(c) With T₀ := b^{m₀} and, for T ≥ 1, Q_T, V_T as in Lemma 5.1, p_T := ⌈log_b(2Q_T²)⌉, s_T := ⌈log_b(2V_T + 1)⌉,
p₀ := p_{T₀}, s₀ := s_{T₀}:
  1. Q_{T₀} ≤ b^{K₁} and V_{T₀} ≤ b^{K₂};
  2. p₀ = 2K₁ − 1, s₀ ≤ K₂, and p₀ + s₀ ≤ g·m₀ + 2a′ + κ₀ + 2;
  3. for every T ≥ 1: p_T + s_T ≤ 3 + 2a′ + κ₀ + g·log_b T;
  4. p₀ ≤ D, s₀ ≤ D, p₀ + s₀ ≤ 2D ≤ w;
  5. D ≥ K₁ + K₂ + 2, D ≥ K₂ + 4, D ≥ K₁ + 1 and D ≥ ⌈λ_bK₁⌉;
  6. D − K₂ ≥ A + Y + log_b(2π);
  7. 2m₀/3 ≥ 1.2A + (2a′ + κ₀)/(3g) + 8/3;
  8. M′ = w − 2D ≥ (K₁ + 2)⌈c_ρL⌉, hence N_ρ := ⌊M′/(K₁ + 2)⌋ ≥ ⌈c_ρL⌉, M′ ≥ K₁ + 2 + Y and M′ ≥ 64.

*Proof.* (a) The sign of φ_g′ is that of x + 4 − 3g. φ_g(3g − 4) = 3g − 4 − 3g·ln(3g) < 0 as ln(3g) ≥ ln 30 > 1;
φ_g(x)/x → 1. Hence φ_g decreases on (−4, 3g − 4], increases on [3g − 4, ∞) from a negative value to +∞, and has
exactly one zero x₀(g) there, with φ_g < 0 on [3g − 4, x₀(g)) and φ_g ≥ 0 on [x₀(g), ∞). Since ln(x + 4) > 0 for
x > −3, φ_g(151) ≤ φ₁₀(151) = 151 − 30 ln 155 = −0.3027… < 0 (g ≥ 10). If 151 ≤ 3g − 4, then x₀(g) > 3g − 4 ≥ 151;
otherwise 151 ∈ (3g − 4, ∞) and φ_g(151) < 0 gives 151 < x₀(g).
(b) g ≥ 10 by Lemma 1.5(c). b ≥ e^{x₀(g)} means ln b ≥ x₀(g) > 3g − 4, so φ_g(ln b) ≥ 0 by (a), i.e.
3g·ln(ln b + 4) ≤ ln b, which is (K). b ≥ 2^{2a+c+4} is L ≥ 2a + c + 4. ln b ≥ x₀(g) > 151. Then b ≥ e^{151} > 128,
2π ≤ b, 12 ≤ e^{75} ≤ b^{1/2}, 13.62^{15} = e^{39.17…} ≤ b (15·ln 13.62 = 39.1731…), and b² − 1 ≥ e^{302} − 1 ≥ 10^{131}.
(c) 1. Q_{T₀} = 2^a b^{a′}b^{em₀} ≤ b^{em₀+a′+1} = b^{K₁} as 2^a ≤ b (a ≤ L); V_{T₀} = 2^{c+1}b^{κ₀+fm₀} ≤ b^{K₂} as
c + 1 ≤ L.
2. log_b(2Q_{T₀}²) = (2a + 1)/L + 2a′ + 2em₀ with 0 < (2a + 1)/L ≤ 1 (L ≥ 2a + c + 4), and 2a′ + 2em₀ ∈ ℤ, so
p₀ = 2em₀ + 2a′ + 1 = 2K₁ − 1. V_{T₀} ≥ 1, so 2V_{T₀} + 1 ≤ 4V_{T₀} = 2^{c+3}b^{κ₀+fm₀}; log_b of this is
(c + 3)/L + κ₀ + fm₀ with 0 < (c + 3)/L ≤ 1 and κ₀ + fm₀ ∈ ℤ, so s₀ ≤ fm₀ + κ₀ + 1 = K₂. Adding:
p₀ + s₀ ≤ (2e + f)m₀ + 2a′ + κ₀ + 2.
3. p_T ≤ log_b(2Q_T²) + 1 = (2a + 1)/L + 2a′ + 2e·log_b T + 1, and s_T ≤ log_b(4V_T) + 1 = (c + 3)/L + κ₀ + f·log_b T + 1
(V_T ≥ 1); the sum is 2 + (2a + c + 4)/L + 2a′ + κ₀ + g·log_b T ≤ 3 + 2a′ + κ₀ + g·log_b T.
4. D ≥ D₁ ≥ K₁ + K₂ + a′ ≥ 2K₁ − 1 = p₀, because K₂ + a′ − (K₁ − 1) = (f − e)m₀ + κ₀ + 1 > 0 (f ≥ e, Lemma 1.5(c));
s₀ ≤ K₂ ≤ D; and 2D ≤ W_low ≤ w.
5. D − K₁ − K₂ ≥ D₁ − K₁ − K₂ = a′ + ⌈2.2A + m₀/3⌉ + 4 ≥ 0 + ⌈2.2 + 2⌉ + 4 = 9 (A ≥ 1, m₀ ≥ 6), which gives the
first three; and D = ⌈λ_bK₁⌉ + K₂ + a′ + ⌈2.2A + m₀/3⌉ + 4 ≥ ⌈λ_bK₁⌉.
6. D − K₂ = ⌈λ_bK₁⌉ + a′ + ⌈2.2A + m₀/3⌉ + 4 ≥ K₁ + a′ + 2.2A + m₀/3 + 4, while A + Y + log_b(2π) =
2.2A + m₀/3 + 2 + τ₁ + log_b(2π). So it suffices that K₁ + a′ + 2 ≥ τ₁ + log_b(2π). Now
τ₁ = (2a′ + κ₀ + 2)/(3g) ≤ (2a′ + g + 2)/(3g) ≤ a′/15 + 1/3 + 1/15 = a′/15 + 0.4 (κ₀ ≤ g, g ≥ 10) and
log_b(2π) = ln(2π)/ln b ≤ 1.8379/151 ≤ 0.05; and K₁ + a′ + 2 ≥ a′ + 3.
7. m₀ ≥ 1.8A + (2a′ + κ₀)/(2g) + 4; multiply by 2/3.
8. W_low ≤ w gives M′ = w − 2D ≥ (K₁ + 2)⌈c_ρL⌉, so N_ρ ≥ ⌈c_ρL⌉. With x := K₁ + 2 ≥ 3 and y := c_ρL ≥ 17Y ≥ Y ≥ 2
(L ≥ 1): M′ ≥ xy ≥ x + y ≥ K₁ + 2 + Y, because xy − x − y = (x − 1)(y − 1) − 1 ≥ 2·1 − 1 > 0. And M′ ≥ 3·17·Y·L ≥
51·5.2·217 > 64 (Y ≥ 2 + 1.2 + 2, L > 151/ln 2 > 217). ∎
[§7.4: (b), (c) at extreme parameter sets: d = 2, …, 6, ln b from x₀(g_d) to 10⁷, A ∈ [1, 10⁹], a′ ∈ {0, 1, 2, 10,
1000, ⌊L⌋}, κ₀ ∈ {1, 2, d + 1, g}, λ_b ∈ {1, 2, L/3, L}; least margins printed.]

### 7.3 The comparison

**Envelopes.** By Lemma 2.2 the factor at position i of F̂_θ(h) and of F̂_{θ,J}(h) has the form μ′φ₁(t − c) with
t ≡ bⁱα in the cell a_{i+1}(h), |μ′| ≤ 1, and centre c = θ (all positions of F̂_θ and the edge positions of
F̂_{θ,J}) or c = x_J (middle positions of F̂_{θ,J}). By Lemma 3.1(a),

  |F̂_θ(h)| ≤ Γ_θ(h) := ∏_{j=1}^{w} g_θ(a_j),   |F̂_{θ,J}(h)| ≤ Γ_{θ,J}(h) := ∏_{j−1∈𝓔} g_θ(a_j)·∏_{j−1∈𝓜} g_{x_J}(a_j),

with a_j = a_j(h), and both share the edge product, of modulus ≤ Γ^edge_θ(h) := ∏_{j−1∈𝓔} g_θ(a_j). Every one-digit envelope g_θ, g_{x_J} is
[0, 1]-valued with sum G_* ≤ G over a ∈ {0, …, b − 1} (Lemma 3.1(b)); the products Γ are products of such factors. Put Δ_θ(h) := F̂_θ(h) − Σ_J F̂_{θ,J}(h), so that by Lemma 7.2
χ(θ) − χ_mod(θ) = Σ_h Δ_θ(h)Z(h), and |Δ_θ(h)| ≤ Γ_θ(h) + Σ_J Γ_{θ,J}(h).

**Proposition 7.5 (comparison).** Under the standing hypotheses,

  sup_{θ∈ℝ} |χ(θ) − χ_mod(θ)| ≤ E_small + E_big ≤ 2b^{−1.2A−3/2} =: E_add,

with E_small := 13.62·b·G^{3+2a′+κ₀}·b^{−2m₀/3} and E_big := 4G^{p₀+s₀}·η′, η′ := 2πw·b^{K₂−D} + ρ^{N_ρ} + b^{K₁+2−M′}.

*Proof.* Fix θ. Every h with Z(h) ≠ 0 lies either in 𝓗_big := {h : |Z(h)| ≥ 1/T₀} or in exactly one
𝓗_j := {h : 1/T_{j+1} ≤ |Z(h)| < 1/T_j}, j ≥ 0, T_j := T₀2^j; the h with Z(h) = 0 contribute nothing.

*Small sums.* For h ∈ 𝓗_j, Lemma 5.1 with T = T_{j+1} (its hypothesis 2ℓM^d ≥ b^{w−κ₀} is (S)) gives
h ∈ 𝒜(w, Q_{T_{j+1}}, V_{T_{j+1}}). Each of the b products Γ_θ, Γ_{θ,J} (J = 0, …, b − 2) is of the form of Lemma 4.1(b),
so with p = p_{T_{j+1}}, s = s_{T_{j+1}}, item 3 of Lemma 7.4, and G^{g·log_b T} = T^κ, κ := g·ln G/ln b ≤ 1/3 by (K):

  Σ_{h∈𝓗_j}|Δ_θ(h)Z(h)| ≤ (1/T_j)·b·4G^{p+s} ≤ (4b/T_j)·G^{3+2a′+κ₀}·T_{j+1}^{1/3} = 4·2^{1/3}·b·G^{3+2a′+κ₀}·T_j^{−2/3}.

Summing over j ≥ 0 (T_j^{−2/3} = T₀^{−2/3}2^{−2j/3}): the total is ≤ (4·2^{1/3}/(1 − 2^{−2/3}))·b·G^{3+2a′+κ₀}·T₀^{−2/3}
≤ E_small, as 4·2^{1/3}/(1 − 2^{−2/3}) = 13.6193… ≤ 13.62 (rounded up). (Lemma 4.1(b) covers T so large that
p_T + s_T > w, so no separate treatment of large T is needed.) By (K) and item 7,

  E_small ≤ 13.62·b^{1 + (3+2a′+κ₀)/(3g) − 2m₀/3} ≤ 13.62·b^{−1.2A − 5/3 + 1/g} ≤ b^{−1.2A−3/2},

the last step because log_b 13.62 ≤ 1/15 ≤ 1/6 − 1/g (Lemma 7.4(b); g ≥ 10). Extreme: g = 10, b = B₀(2) [§7.4].

*Large sums.* Let h ∈ 𝓗_big. Lemma 5.1 with T = T₀ and item 1 give a rational r with den(r) ≤ b^{K₁} and
|α − r| ≤ b^{K₂−w}; hence for i ∈ 𝓜 (i ≤ w − D − 1), |bⁱ(α − r)| ≤ b^{K₂−D−1}. Write F̂_θ(h) = Edge·Mid and
F̂_{θ,J}(h) = Edge·μ_J^{M′}Mid_J with Edge := ∏_{i∈𝓔}φ₁(bⁱα − θ) (|Edge| ≤ Γ^edge_θ(h)), Mid := ∏_{i∈𝓜}φ₁(bⁱα − θ),
Mid_J := ∏_{i∈𝓜}φ₁(bⁱα − x_J). Apply Lemma 6.1 with K := K₁ and y_J := r − x_J.

– *Model terms with y_J not b-smooth.* By Lemma 6.1(c) at i = D, ‖b^Dr − x_J‖ = ‖b^D y_J‖ > b^{−K₁−1}. As
b^Dx_J ≡ x_J, ‖b^D(α − x_J)‖ ≥ ‖b^Dy_J‖ − |b^D(α − r)| ≥ b^{−K₁−1} − b^{D+K₂−w} ≥ b^{−K₁−1} − b^{−K₁−2} ≥ b^{−K₁−1}/2,
using w − D ≥ D ≥ K₁ + K₂ + 2 (items 4, 5). Since bⁱx_J ≡ x_J and φ₁ is 1-periodic,
Mid_J = ∏_{i=D}^{w−D−1}φ₁(bⁱ(α − x_J)), so by Lemma 3.4 (D′ = D, k = M′), |μ_J^{M′}Mid_J| ≤ |Mid_J| ≤
1/(2b^{M′}·b^{−K₁−1}/2) = b^{K₁+1−M′}. There are at most b − 1 such J; together they contribute ≤ b^{K₁+2−M′}.

– *Case a J* exists* (Lemma 6.1(d); all other J are in the previous case). For i ∈ 𝓜, i ≥ D ≥ ⌈λ_bK₁⌉ (item 5), so
by Lemma 6.1(a), (b) bⁱr ≡ x_{J*} and bⁱα − x_{J*} ≡ u_i := bⁱ(α − r) (mod 1), |u_i| ≤ b^{K₂−D−1}. With
θ″ := θ − x_{J*}: φ₁(bⁱα − θ) = φ₁(u_i − θ″) and μ_{J*}φ₁(bⁱα − x_{J*}) = φ₁(−θ″)φ₁(u_i). By Lemma 3.3,
|φ₁(u_i − θ″) − φ₁(−θ″)| ≤ πb|u_i| and |φ₁(−θ″)φ₁(u_i) − φ₁(−θ″)| ≤ |φ₁(u_i) − φ₁(0)| ≤ πb|u_i|, so the two factors
differ by ≤ 2πb^{K₂−D}. All factors have modulus ≤ 1, so by Lemma 3.5 over the M′ ≤ w middle positions,
|Mid − μ_{J*}^{M′}Mid_{J*}| ≤ 2πw·b^{K₂−D}. (This holds for every θ: no window.)

– *Case no J* exists.* Choose J with ‖θ − x_J‖ ≤ 1/(2(b − 1)) (the points x_J have spacing 1/(b − 1) on ℝ/ℤ) and
write θ = x_J + θ′ + (an integer), |θ′| ≤ 1/(2(b − 1)). y_J is not b-smooth. By Lemma 6.1(c) with τ := 0.84/b
(≤ 1/(b + 1), Lemma 6.2), every K₁ + 2 consecutive indices of 𝓜 contain an i with ‖bⁱr − x_J‖ ≥ 0.84/b. Since
bⁱα − θ ≡ bⁱ(α − r) + (bⁱr − x_J) − θ′ (mod 1) and |bⁱ(α − r)| ≤ b^{K₂−D−1} ≤ b^{−5} (D ≥ K₂ + 4, item 5),

  ‖bⁱα − θ‖ ≥ 0.84/b − b^{−5} − 1/(2(b − 1)) ≥ 1/(3b)

by (τ) (Lemma 6.2; b ≥ 128). So |φ₁(bⁱα − θ)| ≤ ρ (Lemma 3.2). 𝓜 contains N_ρ = ⌊M′/(K₁ + 2)⌋ disjoint blocks of K₁ + 2
consecutive indices, so |Mid| ≤ ρ^{N_ρ}; all b − 1 model terms are in the first case.

In both cases |Mid − Σ_J μ_J^{M′}Mid_J| ≤ η′, so |Δ_θ(h)| ≤ η′·Γ^edge_θ(h) on 𝓗_big ⊂ 𝒜(w, Q_{T₀}, V_{T₀}). Γ^edge_θ
satisfies the hypothesis of Lemma 4.1(a) with p = p₀, s = s₀: p₀ + s₀ ≤ w; the prefix digits a₁, …, a_{p₀} belong to
positions 0, …, p₀ − 1 ⊂ [0, D) and the suffix digits a_{w−s₀+1}, …, a_w to positions [w − s₀, w) ⊂ [w − D, w)
(item 4), all in 𝓔; the remaining factors of Γ^edge are ≤ 1. With |Z| ≤ 1,

  Σ_{h∈𝓗_big}|Δ_θ(h)Z(h)| ≤ 4G^{p₀+s₀}·η′ = E_big.

*Each term of η′ is ≤ b^{−Y}.* (i) 2πw·b^{K₂−D} ≤ b^{log_b(2π) + A + K₂ − D} ≤ b^{−Y} (w ≤ b^A; item 6). (ii) By item 8,
N_ρ ≥ c_ρL = 17Y·L, so ρ^{N_ρ} ≤ exp(−ln(1/0.96)·17Y·L) ≤ exp(−0.04082·17·Y·L) ≤ exp(−ln 2·Y·L) = b^{−Y}, because
ln(1/0.96) = 0.040821… ≥ 0.04082 (rounded down) and 17·0.04082 = 0.69394 ≥ ln 2 = 0.693147… . (iii) M′ ≥ K₁ + 2 + Y
(item 8). Hence η′ ≤ 3b^{−Y}, and with item 2 and (K),

  E_big ≤ 4·b^{(g·m₀+2a′+κ₀+2)/(3g)}·3b^{−Y} = 12·b^{m₀/3 + τ₁ − Y} = 12·b^{−1.2A−2} ≤ b^{−1.2A−3/2}   (12 ≤ b^{1/2}).

All bounds are uniform in θ; adding gives the Proposition. ∎

(τ₁ is part of Y so that the growth G^{2a′+κ₀} of the edge mass is cancelled for every a′ and κ₀.)

---

## 8. Sums of uniform digits

**Lemma 8.1 (explicit local limit theorem for uniform digits, uniform in b).** Let b ≥ 64 and N ≥ 4 be integers. For
every integer x, with y := x − c_N,

  |σ_N√(2π)·U_N(x) − e^{−y²/(2σ_N²)}| ≤ ε_U*(N) = 0.2001/N + (1 + 0.7237√N)e^{−0.4111N} + 0.7237√N·2^{1−N}/(N − 1),

and ε_U*(N) ≤ 0.21/N for N ≥ 64.

*Proof.* (a) *Fourier.* For |θ| ≤ 1/2 let 𝒟(θ) := sin(πbθ)/(b·sin(πθ)) if θ ≠ 0 and 𝒟(0) := 1. For a uniform digit d and
0 < |θ| ≤ 1/2, E e(θ(d − (b − 1)/2)) = e(−θ(b − 1)/2)·(e(bθ) − 1)/(b(e(θ) − 1)) = 𝒟(θ), and at θ = 0 both sides are 1 (at
other integers θ the left side is (−1)^{θ(b−1)}, which is why 𝒟 is used on [−1/2, 1/2] only), using
e(bθ) − 1 = e(bθ/2)·2i·sin(πbθ) and e(θ) − 1 = e(θ/2)·2i·sin(πθ); so 𝒟 is real and even. For Y_N the sum of N
independent uniform digits, E e(θ(Y_N − x)) = 𝒟(θ)^N·e(−θy) for |θ| ≤ 1/2 (y need not be an integer), and Y_N − x is an integer, so
by (A3) U_N(x) = ∫_{−1/2}^{1/2}𝒟(θ)^N e(−θy)dθ = ∫_{−1/2}^{1/2}𝒟(θ)^N cos(2πθy)dθ =: I(y) (𝒟^N is even). Put
a := π²N(b² − 1)/6 = 2π²σ_N². By (A5), Γ(y) := ∫_ℝ e^{−aθ²}cos(2πθy)dθ = √(π/a)·e^{−π²y²/a}, and
√(π/a) = 1/(σ_N√(2π)), π²y²/a = y²/(2σ_N²). So the claim is σ_N√(2π)·|I(y) − Γ(y)| ≤ ε_U*(N). With θ₀ := 1/(2b),

  |I(y) − Γ(y)| ≤ T₁ + T₂ + T₃,  T₁ := ∫_{|θ|≤θ₀}|𝒟^N − e^{−aθ²}|dθ,  T₂ := ∫_{θ₀<|θ|≤1/2}|𝒟|^N dθ,
  T₃ := ∫_{|θ|>θ₀} e^{−aθ²}dθ,

since I − Γ = ∫_{|θ|≤θ₀}(𝒟^N − e^{−aθ²})cos + ∫_{θ₀<|θ|≤1/2}𝒟^N cos − ∫_{|θ|>θ₀}e^{−aθ²}cos and |cos| ≤ 1.

(b) *𝒟 near 0.* For |z| < 1, the product formula (A4) gives log(sin(πz)/(πz)) = Σ_{n≥1}log(1 − z²/n²) =
−Σ_{n≥1}Σ_{j≥1} z^{2j}/(j·n^{2j}) = −Σ_{j≥1}ζ(2j)z^{2j}/j (the double series is dominated termwise by Σ_n Σ_j |z|^{2j}/(j·n^{2j}) = Σ_j ζ(2j)|z|^{2j}/j ≤
ζ(2)Σ_j |z|^{2j}/j < ∞, so it converges absolutely and may be summed in either order). For
0 < |θ| < 1/b, 𝒟(θ) = [sin(πbθ)/(πbθ)]/[sin(πθ)/(πθ)] with both brackets positive (|bθ|, |θ| < 1), so 𝒟(θ) > 0 and

  log 𝒟(θ) = −Σ_{j≥1} ζ(2j)(b^{2j} − 1)θ^{2j}/j.

Every term is ≥ 0 before the minus sign, so **log 𝒟(θ) ≤ −ζ(2)(b² − 1)θ²**, i.e. 𝒟^N ≤ e^{−aθ²} (Nζ(2)(b² − 1) = a,
ζ(2) = π²/6). With x := b|θ|: for j ≥ 2, ζ(2j) ≤ ζ(4), 1/j ≤ 1/2 and (b^{2j} − 1)θ^{2j} ≤ x^{2j}; so for x ≤ 1/2,
Σ_{j≥2} ≤ (ζ(4)/2)·x⁴/(1 − x²) ≤ (2ζ(4)/3)x⁴ =: c₄x⁴, and **log 𝒟(θ) ≥ −ζ(2)(b² − 1)θ² − c₄x⁴**.

(c) *T₁.* On 0 < |θ| ≤ θ₀ (x ≤ 1/2): 0 ≤ e^{−aθ²} − 𝒟^N ≤ e^{−aθ²}(1 − e^{−c₄Nx⁴}) ≤ e^{−aθ²}·c₄Nb⁴θ⁴. Hence
T₁ ≤ c₄Nb⁴∫_ℝθ⁴e^{−aθ²}dθ = c₄Nb⁴·(3/4)√π·a^{−5/2} (A5), and σ_N√(2π) = √(a/π) gives

  σ_N√(2π)·T₁ ≤ (3/4)c₄Nb⁴/a² = (3/4)(2ζ(4)/3)·36Nb⁴/(π⁴N²(b² − 1)²) = (1/5)·(b²/(b² − 1))²/N ≤ 0.2001/N

(ζ(4) = π⁴/90; for b ≥ 64, (b²/(b² − 1))² ≤ (4096/4095)² and 0.2·(4096/4095)² = 0.200097… ≤ 0.2001).

(d) *T₂.* On θ₀ ≤ |θ| < 1/b: 0 < 𝒟 ≤ exp(−ζ(2)(b² − 1)θ₀²) = exp(−π²(1 − b^{−2})/24) ≤ e^{−0.4111}, as
π²(1 − 1/4096)/24 = 0.411133… ≥ 0.4111 (b ≥ 64); this set has total length 2(1/b − θ₀) = 1/b. On 1/b ≤ |θ| ≤ 1/2:
|𝒟(θ)| ≤ 1/(2b|θ|) (|sin πbθ| ≤ 1, |sin πθ| ≥ 2|θ|, (A6)), and 2∫_{1/b}^{∞}(2bθ)^{−N}dθ = 2^{1−N}/(b(N − 1)). So
T₂ ≤ b^{−1}(e^{−0.4111N} + 2^{1−N}/(N − 1)), and since σ_N√(2π) = √(πN(b² − 1)/6) ≤ √(π/6)·b√N ≤ 0.7237·b√N
(√(π/6) = 0.72360…),

  σ_N√(2π)·T₂ ≤ 0.7237√N·(e^{−0.4111N} + 2^{1−N}/(N − 1)).

(e) *T₃.* T₃ = 2∫_{θ₀}^{∞}e^{−aθ²}dθ ≤ 2∫_{θ₀}^{∞}(θ/θ₀)e^{−aθ²}dθ = e^{−aθ₀²}/(aθ₀), so σ_N√(2π)·T₃ ≤
√(a/π)·e^{−aθ₀²}/(aθ₀) = e^{−aθ₀²}/(√π·√(aθ₀²)). Here aθ₀² = π²N(b² − 1)/(24b²) ≥ 0.4111N ≥ 1.6444 (N ≥ 4), so
√π·√(aθ₀²) ≥ 1.77·1.28 > 1 and σ_N√(2π)·T₃ ≤ e^{−0.4111N}.

Adding (c), (d), (e) gives ε_U*(N). *N ≥ 64:* k₁(N) := N(1 + 0.7237√N)e^{−0.4111N} has logarithmic derivative
1/N + 0.36185N^{−1/2}/(1 + 0.7237√N) − 0.4111 ≤ 1/N + 1/(2N) − 0.4111 < 0, and k₂(N) := N·0.7237√N·2^{1−N}/(N − 1)
has logarithmic derivative 1.5/N − 1/(N − 1) − ln 2 < 0, for N ≥ 64; at N = 64, k₁ < 1.7·10^{−9} and k₂ < 6.5·10^{−19}, so
k₁ + k₂ < 10^{−8} ≤ 0.0099. So N·ε_U*(N) ≤ 0.2001 + 0.0099 = 0.21. ∎ [§8: the inequality for every x against exact
distributions, b = 64 (N = 4, …, 40, 64, 65, 127), 65, 67, 100, 127, 128, 1000, 4096 (N = 4, …, 16), 2¹⁵ (N = 4, 5, 6);
observed N·error ∈ [0.14, 0.155].]

**The Gaussian form of U_w.** Lemma 8.1 with N = w says U_w(s) = (e^{−(s−c_w)²/(2σ_w²)} + r)/(σ_w√(2π)) with
|r| ≤ ε_U*(w) ≤ 0.21/w (w ≥ 64): this is the form quoted after Theorem C.

**Lemma 8.2 (edge average).** Let b ≥ 64, E′ ≥ 1 and N ≥ 4 be integers, X := E′(b − 1)/2, s an integer,
y₀ := s − c_{N+E′}, ω any probability on {0, 1, …, E′(b − 1)}, and u := y₀²/(2σ_N²), ν₊ := |y₀|X/σ_N²,
ν₋ := (2|y₀|X + X²)/(2σ_N²), ε := ε_U*(N), g₀ := e^{−u}. Then

  σ_N√(2π)·Σ_v ω(v)U_N(s − v) ∈ [g₀e^{−ν₋} − ε, g₀e^{ν₊} + ε].

If e^{−ν₋} > ε·e^u, then for any two such laws ω, ω′ the ratio R := Σ_vω(v)U_N(s − v)/Σ_vω′(v)U_N(s − v) satisfies

  |R − 1| ≤ (e^{ν₊} − e^{−ν₋} + 2ε·e^u)/(e^{−ν₋} − ε·e^u).                                                  (8.1)

*Proof.* c_{N+E′} − c_N = X, so s − v = c_N + y with y := y₀ + X − v and |y − y₀| = |X − v| ≤ X (0 ≤ v ≤ 2X). Then
y² ≤ (|y₀| + X)² = y₀² + 2|y₀|X + X², and y² ≥ y₀² − 2|y₀|X (if |y₀| ≥ X, y² ≥ (|y₀| − X)²; otherwise the right side
is ≤ 0). So e^{−y²/(2σ_N²)} ∈ [g₀e^{−ν₋}, g₀e^{ν₊}]. Lemma 8.1 for each term and averaging over ω give the first claim.
Both sums then lie in [Lo, Hi]/(σ_N√(2π)) with Lo := g₀e^{−ν₋} − ε > 0 (the hypothesis) and Hi := g₀e^{ν₊} + ε, so
R − 1 ≤ Hi/Lo − 1 = (Hi − Lo)/Lo and 1 − R ≤ 1 − Lo/Hi = (Hi − Lo)/Hi ≤ (Hi − Lo)/Lo; dividing numerator and
denominator of (Hi − Lo)/Lo by g₀ = e^{−u} gives (8.1). ∎ [§8: (8.1) at the extreme configurations of random
parameter sets.]

---

## 9. Proof of Theorem B

Assume the standing hypotheses of §7. Then M′ = N = w − 2D ≥ 64 (Lemma 7.4, item 8), b ≥ 128, and ln b > 151.

### 9.1 The residue law

**Lemma 9.1.** For every integer b ≥ 2, P ∈ ℤ[X], a set I of M ≥ 1 consecutive integers and every s:
(b − 1)ν_I(s) ∈ [R_P(s)(1 − (b − 1)/M), R_P(s)(1 + (b − 1)/M)].

*Proof.* Among M consecutive integers each residue class c mod b − 1 has ⌊M/(b − 1)⌋ or ⌈M/(b − 1)⌉ members (A9),
i.e. M/(b − 1) + ξ_c with |ξ_c| < 1. The n ∈ I with P(n) ≡ s are those in the R_P(s) classes c with P(c) ≡ s, so
(b − 1)ν_I(s) = ((b − 1)/M)·Σ_c(M/(b − 1) + ξ_c) = R_P(s) + ((b − 1)/M)Σ_cξ_c, and |Σ_cξ_c| ≤ R_P(s). ∎ [§9: exact,
b ∈ {5, …, 125} including composite b, several P including non-monic ones and P = (b − 1)X².]

Under (S) and ℓ ≤ b^{a′}: M^d ≥ b^{w−κ₀}/(2ℓ) ≥ b^{w−κ₀−a′}/2, so η_I := (b − 1)/M < b/M ≤
2^{1/d}b^{1−(w−κ₀−a′)/d} ≤ 2b^{1−(w−κ₀−a′)/d}. This is the bracket of (iii).

### 9.2 Proof of (i)

By (7.1) and Proposition 7.5,

  |Pr_{n∈I}(s_P(n) = s) − (b − 1)ν_I(s)·Σ_v ω_s(v)U_N(s − v)| ≤ 2b^{−1.2A−3/2},

with ω_s a probability on the integers of [0, 2D(b − 1)] (padded zero digits of P(n) included). The w digits of a uniform w-digit
string split into the 2D edge and the N middle digits, so U_w(s) = Σ_v U_{2D}(v)U_N(s − v). Apply Lemma 8.2 with
E′ := 2D (so X = D(b − 1), c_{N+E′} = c_w and y₀, u, ν₊, ν₋ are those of §0.3), ε = ε_U*(N), ω := ω_s and ω′ := U_{2D}:
under e^{−ν₋} > ε_U e^u, |Σ_vω_s(v)U_N(s − v) − U_w(s)| ≤ ε(b, w, s)·U_w(s). Multiply by (b − 1)ν_I(s) and add. (If
ν_I(s) = 0 both main terms vanish.) ∎

### 9.3 Proof of (ii)

Let 0 ≤ C ≤ 0.33√(ln w), |y₀| ≤ C·b√w and λ = (C + 1)D/√w ≤ 10^{−3}.

*The sizes.* D ≥ D₁ ≥ (e + f)m₀ + 2 + κ₀ + 2a′ + ⌈2.2A + m₀/3⌉ + 4 ≥ 8·6 + 2 + 1 + 0 + 5 + 4 = 60 (e + f ≥ 8 by Lemma
1.5(c), m₀ ≥ 6, κ₀ ≥ 1). λ ≤ 10^{−3} gives √w ≥ 10³(C + 1)D ≥ 10³D, so w ≥ 10⁶D² ≥ 3.6·10⁹ and
2D/w ≤ 2/(10⁶D) ≤ 1/(3·10⁷); r := w/N = 1/(1 − 2D/w) ≤ 1/(1 − 1/(3·10⁷)) = 1.0000000333… ≤ 1.0000000334. By Lemma
7.4(b), b²/(b² − 1) = 1 + 1/(b² − 1) ≤ 1 + 10^{−131}. And σ_N² = N(b² − 1)/12 = w(b² − 1)/(12r). Also
D²/w ≤ λ²/(C + 1)² ≤ λ² ≤ 10^{−3}λ.

– u = 6r·y₀²/(w(b² − 1)) ≤ 6r·C²·b²/(b² − 1) ≤ 6.0000003·C² ≤ 6.0000003·0.1089·ln w ≤ 0.6534001·ln w
  (6·1.0000000334·(1 + 10^{−131}) = 6.0000002… ≤ 6.0000003; 6.0000003·0.1089 = 0.65340003… ≤ 0.6534001), so
  e^u ≤ w^{0.6534001}.
– ν₊ = |y₀|·D(b − 1)·12r/(w(b² − 1)) = 12r|y₀|D/(w(b + 1)) ≤ 12r·C·D·b/((b + 1)√w) ≤ 12rλ ≤ 12.0000006λ ≤ 0.0121.
– X²/(2σ_N²) = 6rD²(b − 1)/(w(b + 1)) ≤ 6r·D²/w ≤ 6.0000003·10^{−3}λ ≤ 0.0061λ; ν₋ = ν₊ + X²/(2σ_N²) ≤
  12.0062λ ≤ 0.0121.
– ε_U = ε_U*(N) ≤ 0.21/N = 0.21r/w ≤ 0.2100001/w (N ≥ 64; Lemma 8.1), so ε_U·e^u ≤ 0.2100001·w^{−0.3465999} ≤
  0.2100001·w^{−1/3} (w ≥ 1), and ≤ 0.2100001·(3.6·10⁹)^{−0.3465999} = 1.0233…·10^{−4} ≤ 1.03·10^{−4}.

*The quotient.* Using e^x − 1 ≤ xe^x and 1 − e^{−x} ≤ x (x ≥ 0; (A7)), the numerator of ε(b, w, s) is
≤ ν₊e^{ν₊} + ν₋ + 2ε_Ue^u ≤ 12.0000006·e^{0.0121}λ + 12.0062λ + 0.4200002·w^{−1/3} ≤ 24.1523λ + 0.4200002·w^{−1/3}
(e^{0.0121} = 1.012173…; 12.0000006·1.012174 + 12.0062 = 24.15228… ≤ 24.1523). The denominator is
≥ 1 − ν₋ − ε_Ue^u ≥ 1 − 0.0121 − 0.000103 = 0.987797 ≥ 0.98779 > 0, so the hypothesis of (i) holds, and

  ε(b, w, s) ≤ (24.1523/0.98779)λ + (0.4200002/0.98779)w^{−1/3} ≤ 24.451λ + 0.4252w^{−1/3} ≤ 25λ + 0.43w^{−1/3}. ∎

[§9: the exact ε(b, w, s) at extreme cases, D from 60 to 10¹², λ = 10^{−3} and smaller, C = 0, 1, 2 and the largest
C allowed: at most 0.72 times 25λ + 0.43w^{−1/3}.]

### 9.4 Proof of (iii)

The bracket is Lemma 9.1 with the bound on η_I of §9.1. If R_P(s) = 0, Lemma 7.1. Let R_P(s) ≥ 1 and assume (ii)'s
hypotheses.

*(b − 1)ν_I(s) ≥ 0.999.* D ≥ D₁ ≥ K₂ + a′ = fm₀ + κ₀ + 1 + a′ ≥ 6d + κ₀ + a′ (m₀ ≥ 6, f ≥ d), and w ≥ 10⁶D², so
w − κ₀ − a′ ≥ w − D ≥ 10⁶D² − D ≥ 10⁶D ≥ 6·10⁶d, i.e. (w − κ₀ − a′)/d ≥ 6·10⁶; hence η_I < 2b^{1−6·10⁶} ≤ 10^{−3} and
(b − 1)ν_I(s) ≥ R_P(s)(1 − 10^{−3}) ≥ 0.999.

*The main term from below.* Lemma 8.1 with N = w (w ≥ 3.6·10⁹ ≥ 64): y₀²/(2σ_w²) = 6y₀²/(w(b² − 1)) ≤
6C²b²/(b² − 1) ≤ 6.0000001·C² ≤ 6.0000001·0.1089·ln w ≤ 0.6534001·ln w (6b²/(b² − 1) ≤ 6 + 6·10^{−131}; it would
suffice that b² ≥ 6·10⁷ + 1), so σ_w√(2π)U_w(s) ≥ w^{−0.6534001} − 0.21/w ≥ 0.99·w^{−0.6534001}, the last step because
0.21/w ≤ 0.01·w^{−0.6534001} ⟺ w^{0.3465999} ≥ 21 ⟺ w ≥ 21^{1/0.3465999} = 6528.7…, true for w ≥ 6600 (here
w ≥ 3.6·10⁹). With σ_w√(2π) ≤ 0.7237·b√w (Lemma 8.1(d)):

  (b − 1)ν_I(s)U_w(s) ≥ 0.999·0.99/0.7237·b^{−1}w^{−1/2−0.6534001} ≥ 1.36·b^{−1}w^{−1.1535}

(0.999·0.99/0.7237 = 1.3666… ≥ 1.36; w^{−1.1534001} ≥ w^{−1.1535}).

*The additive error.* E_add/((b − 1)ν_I(s)U_w(s)) ≤ (2/1.36)·b^{−1.2A−3/2+1}w^{1.1535} ≤ 1.48·b^{−1.2A−1/2}w^{1.1535}
(2/1.36 = 1.4705…, rounded up), and with w ≤ b^A this is ≤ 1.48·b^{−1/2}·b^{(1.1535−1.2)A} ≤ 1.48·b^{−1/2}.

*Conclusion.* By (i) and (ii), |Pr(s_P(n) = s) − (b − 1)ν_IU_w| ≤ (25λ + 0.43w^{−1/3})·(b − 1)ν_IU_w + E_add, and
dividing by (b − 1)ν_I(s)U_w(s) > 0 gives |ϑ| ≤ 25λ + 0.43w^{−1/3} + 1.48·b^{−1.2A−1/2}w^{1.1535}. ∎ (Theorem B.)

---

## 10. Proof of Theorem C

**Lemma 10.1 (the size of P on [0, m]).** Let P ∈ ℤ[X] have degree d ≥ 2, leading coefficient ℓ ≥ 1 and
H := max(1, |γ₀|, …, |γ_{d−1}|), and let m ≥ (dH)² be an integer. Then (a) P(n) ≤ P(m) for every integer 0 ≤ n ≤ m;
(b) ℓm^d/2 ≤ P(m) < 2ℓm^d.

*Proof.* (b) m ≥ 4H² ≥ 2H + 1 (4H² − 2H − 1 ≥ 1 for H ≥ 1), so m − 1 ≥ 2H ≥ 2H/ℓ, and
|P(m) − ℓm^d| ≤ HΣ_{i<d}m^i = H(m^d − 1)/(m − 1) < Hm^d/(m − 1) ≤ ℓm^d/2. Hence ℓm^d/2 < P(m) < (3/2)ℓm^d.
(a) For real x ≥ 1, P′(x) ≥ dℓx^{d−1} − HΣ_{i=1}^{d−1}i·x^{i−1} ≥ dℓx^{d−1} − H·(d(d − 1)/2)·x^{d−2} =
x^{d−2}(dℓx − Hd(d − 1)/2) > 0 when x > H(d − 1)/2. So P is increasing on [x₁, ∞), x₁ := max(1, H(d − 1)/2), and
x₁ ≤ dH/2 (dH ≥ 2). For x₁ ≤ n ≤ m, P(n) ≤ P(m). For 0 ≤ n < x₁: every n^i (i ≤ d − 1) is ≤ x₁^{d−1} and
n^d ≤ x₁^d, so P(n) ≤ ℓx₁^d + Hd·x₁^{d−1} ≤ ℓ(1 + dH)x₁^d ≤ ℓ(1 + dH)(dH)^d/2^d ≤ ℓ(dH)^{d+1}/2^{d−1} ≤
ℓ(dH)^{d+1}/2 (1 + dH ≤ 2dH; d ≥ 2), while P(m) ≥ ℓm^d/2 ≥ ℓ(dH)^{2d}/2 ≥ ℓ(dH)^{d+1}/2 (dH ≥ 2, 2d ≥ d + 1). ∎
[§10: 10⁴ pairs (P, m), d = 2, …, 5, H ≤ 30, ℓ ≤ 6, exact.]

### 10.1 Reduction to Theorem B

Let the hypotheses of Theorem C hold. P(m) ≥ ℓm^d/2 ≥ 8, so w ≥ 1 and b^{w−1} ≤ P(m) < b^w. Let I := {0, …, m − 1} or
{1, …, m}; M := m. For n ∈ I, 0 ≤ P(n) (hypothesis) and P(n) ≤ P(m) < b^w (Lemma 10.1(a)); and
2ℓm^d > P(m) ≥ b^{w−1} (Lemma 10.1(b)): **(S) holds with κ₀ = 1**. Apply Theorem B with κ₀ = 1, A := max(1, log_b w)
(so w ≤ b^A), C and s as given (c_w = w(b − 1)/2), and multiply the probability by #I = m. Theorem B (iii) gives the
zero case and the bracket (b − 1)ν_m(s) = R_P(s)(1 + η) with |η| ≤ (b − 1)/m (Lemma 9.1), and

  |ϑ| ≤ 25(C + 1)D/√w + 0.43w^{−1/3} + 1.48·b^{−1.2A−1/2}w^{1.1535}.

It remains to check, in each case, W_low ≤ w and λ = (C + 1)D/√w ≤ 10^{−3}, and to bound the last term.

*Case (β)* (W_low(1) ≤ w < b, so A = 1): both conditions are hypotheses, and 1.48·b^{−1.7}w^{1.1535} =
1.48·b^{−1/2}w^{−0.0465}·(w/b)^{1.2} ≤ 1.48·b^{−1/2}w^{−0.0465}.

*Case (α)* (w ≥ b, A = log_b w ≥ 1): b^{−1.2A} = w^{−1.2}, so the last term is 1.48·b^{−1/2}w^{1.1535−1.2} =
1.48·b^{−1/2}w^{−0.0465}. The range conditions are §10.2.

### 10.2 The range conditions when w ≥ b

Put x := ln w ≥ ln b > 151 (Lemma 7.4(b)). Bounds used: A = x/ln b ≤ x; a′ ≤ L = ln b/ln 2 ≤ 1.4427x; λ_b ≤ L ≤
1.4427x; 1 ≤ x/151; κ₀ = 1; e ≤ g/2 and e + f ≤ g; g ≥ 10; and from (K), g ≤ ln b/(3 ln(ln b + 4)) ≤ ln b/15 ≤ x/15
(ln(ln b + 4) ≥ ln 155 = 5.04… ≥ 5).

– m₀ ≤ 1.8A + (2a′ + 1)/(2g) + 5 ≤ 1.8A + a′/g + 5.05 (1/(2g) ≤ 0.05).
– D₁ = (e + f)m₀ + 2a′ + 3 + ⌈2.2A + m₀/3⌉ + 4 ≤ (e + f + 1/3)m₀ + 2a′ + 2.2A + 8, and e + f + 1/3 ≤ g + g/30 ≤ 1.034g,
  so D₁ ≤ 1.034g(1.8A + a′/g + 5.05) + 2a′ + 2.2A + 8 ≤ (1.8612g + 2.2)A + 3.034a′ + 5.2217g + 8
  ≤ (1.8612g + 2.2)x + 4.3772x + (5.2217g + 8)x/151 ≤ (1.9g + 6.7)x ≤ 2.57g·x (6.7 ≤ 0.67g).
– K₁ + 2 = em₀ + a′ + 3 ≤ (g/2)(1.8A + a′/g + 5.05) + a′ + 3 = 0.9gA + 1.5a′ + 2.525g + 3
  ≤ 0.9gx + 2.1641x + (2.525g + 3)x/151 ≤ (0.92g + 2.2)x ≤ 1.14g·x (2.2 ≤ 0.22g).
– D = D₁ + ⌈λ_bK₁⌉ − K₁ ≤ D₁ + λ_bK₁ (⌈λ_bK₁⌉ ≤ λ_bK₁ + 1 and λ_bK₁ + 1 − K₁ ≤ λ_bK₁ as K₁ ≥ 1)
  ≤ 2.57g·x + 1.4427x·1.14g·x ≤ 2.57g·x + 1.645g·x² ≤ (2.57/151 + 1.645)g·x² ≤ 1.663g·x² ≤ 0.111x³
  (1.4427·1.14 = 1.644678 ≤ 1.645; 2.57/151 = 0.01702; 1.663/15 = 0.11087). Also D ≤ (1.9g + 6.7)x + 1.645g·x².
– λ = (C + 1)D/√w ≤ (0.33√x + 1)·0.111x³·e^{−x/2} =: Λ(x). Its logarithmic derivative is
  0.165/(√x(0.33√x + 1)) + 3/x − 1/2 ≤ 1/(2x) + 3/x − 1/2 = 7/(2x) − 1/2, and this upper bound is negative for x > 7; so Λ is
  decreasing on x > 7, and on x ≥ 151, Λ(x) ≤ Λ(151) = 5.0551…·0.111·3,442,951·e^{−75.5} ≤ 1.94·10⁶·1.7·10^{−33} <
  10^{−26} ≤ 10^{−3}.
– c_ρ = 17Y with Y = m₀/3 + 1.2A + 2 + τ₁ ≤ (0.6A + a′/(3g) + 1.6834) + 1.2A + 2 + (a′/15 + 0.1) ≤ 1.8A + 0.1a′ + 3.784
  (τ₁ = (2a′ + 3)/(3g) ≤ a′/15 + 0.1; a′/(3g) ≤ a′/30), so c_ρ ≤ 17(1.8x + 0.1443x + 3.784x/151) ≤ 33.48x, and
  ⌈c_ρL⌉ ≤ c_ρL + 1 ≤ 33.48·1.4427x² + 1 ≤ 48.4x² (1 ≤ x²/22801 for x ≥ 151, and 33.48·1.4427 + 1/22801 <
  48.3017 ≤ 48.4).
– W_low = 2D + (K₁ + 2)⌈c_ρL⌉ ≤ 0.222x³ + 1.14g·x·48.4x² ≤ 0.222x³ + 55.2g·x³ ≤ 0.0015x⁴ + 3.68x⁴ ≤ 4x⁴
  (0.222/151 = 0.00147; 55.2/15 = 3.68), and 4x⁴ ≤ e^x = w for x ≥ 151: k(x) := x − ln 4 − 4 ln x has
  k′(x) = 1 − 4/x > 0 for x > 4, and k(151) = 151 − 1.3863 − 20.069 = 129.5 > 0.

So W_low ≤ w ≤ b^A and λ ≤ 10^{−3}: Theorem B applies. [§10: the exact parameters on a grid (d = 2, …, 6, ln b from
x₀(g_d) to 10⁷, A from 1 to 10⁶ with w = b^A, a′ ∈ {0, 1, 7, ⌊L⌋}, λ_b ∈ {1, 2, L/3, L}): ln(W_low/w) and
ln(λ/10^{−3}) far below 0; D ≤ (1.9g + 6.7)x + 1.645g·x² with room.]

### 10.3 The limit

For fixed b and P, P(m) ≥ ℓm^d/2 → ∞, so w → ∞; once w ≥ b, case (α) applies with D ≤ 0.111(ln w)³ (§10.2), so
25(C + 1)D/√w ≤ 25(0.33√(ln w) + 1)·0.111(ln w)³/√w → 0 uniformly in 0 ≤ C ≤ 0.33√(ln w); 0.43w^{−1/3} → 0 and
1.48b^{−1/2}w^{−0.0465} → 0; and |η| ≤ (b − 1)/m → 0. (For fixed b, λ_b and L are constants, and by
§10.2 D ≤ D₁ + λ_bK₁ with D₁ ≤ (1.9g + 6.7)·ln w and K₁ ≤ 1.14g·ln w, so D ≤ (1.9g + 6.7 + 1.14g·λ_b)·ln w = O_b(ln w);
the bound with (ln w)³ is the one uniform in b.) ∎ (Theorem C.)

---

## 11. Numbers

**Thresholds** [§11]. x₀(g) is computed by bisection in 50-digit decimal arithmetic and **rounded up** to 0.01 (the
safe direction: b ≥ e^{x̄₀} implies b ≥ e^{x₀}); φ_g(x̄₀) > 0 > φ_g(x̄₀ − 0.01) is verified. In every case
e^{x₀(g)} > 2^{2a+c+4} and x₀ > 40, so B₀(d) = e^{x₀(g_d)}. The base-2 exponents are approximations of the rounded
values, not thresholds.

| d | g_d | x₀(g_d) | B₀(d) ≤ | ≈ | 2a + c + 4 |
|---|---|---|---|---|---|
| 2 | 10 | 151.3753… | e^{151.38} | 2^{218.40} | 32 |
| 3 | 46 | 946.2243… | e^{946.23} | 2^{1365.12} | 140 |
| 4 | 218 | 5650.7209… | e^{5650.73} | 2^{8152.28} | 665 |
| 5 | 1030 | 32060.2894… | e^{32060.29} | 2^{46253.22} | 3127 |
| 6 | 4786 | 173188.4765… | e^{173188.48} | 2^{249858.16} | 14470 |

**Parameters at A = 1, a′ = 0, κ₀ = 1, prime-power b** (λ_b = 1); m₀ = 6 in each case:

| d | K₁ | K₂ | D(1) | K₁ + 2 | c_ρ(1) | 10⁶D(1)² ((ii) needs w ≥ this·(C + 1)²) |
|---|---|---|---|---|---|---|
| 2 | 13 | 38 | 60 | 15 | 90.1 | 3.6·10⁹ |
| 3 | 61 | 158 | 228 | 63 | 88.7695… (= 88.4 + 17/46) | 5.1984·10¹⁰ |
| 4 | 253 | 806 | 1068 | 255 | 88.4779… | 1.140624·10¹² ≤ 1.141·10¹² |

**d = 3, a′ = 0, κ₀ = 1, composite b.** D(1) = 167 + ⌈61λ_b⌉: 228 for prime powers, 370 for b = 10^j
(λ_b = log₂ 10 = 3.3219…, 61λ_b = 202.63…), and 167 + ⌈61·log₂ b⌉ in the worst family b ≡ 2 (mod 4) (λ_b = L
exactly then). W_low(1) = 2D(1) + 63·⌈c_ρ(1)·log₂ b⌉: 7,639,836 at b = 2^{1366} and 7,636,277 at b = 10^{411}, the least
power of 2, resp. of 10, above e^{946.23} (ln 2^{1365} = 946.15 < 946.2243 ≤ ln 2^{1366} = 946.84; ln 10^{410} =
944.06, ln 10^{411} = 946.36). (Formally, putting the real number L = 946.23/ln 2 and D = 228 into the formula gives 7,634,922; e^{946.23} is not an
integer base, so this is not an instance of the theorem.)

**d = 3, a′ = 0, κ₀ = 1, prime power, every A ≥ 1.** m₀ ≤ 1.8A + 1/92 + 5, K₁ + K₂ = 36m₀ + 3, so
D(A) = 36m₀ + 3 + ⌈2.2A + m₀/3⌉ + 4 ≤ (36 + 1/3)(1.8A + 5.0109) + 2.2A + 8 ≤ 67.6A + 190.1. Theorem C's error is then

  |ϑ| ≤ 5700(C + 1)/√w + 0.43w^{−1/3} + 1.48b^{−1/2}w^{−0.0465}  (case (β), w < b),
  |ϑ| ≤ 25(C + 1)(67.6·log_b w + 190.1)/√w + 0.43w^{−1/3} + 1.48b^{−1/2}w^{−0.0465}  (case (α), w ≥ b).

[§11 recomputes every entry of these tables in exact arithmetic, and D(A) ≤ 67.6A + 190.1 on A ∈ [1, 101] in steps
of 1/50.]

---

## Appendix A. The classical facts used

(A0) *Prerequisites not listed one by one.* Undergraduate algebra, analysis and probability: the binomial theorem;
division with remainder (the base-b expansion is a bijection); expectations of products of independent variables,
finite conditioning and convolution; Σ_{d<b} d and Σ_{d<b} d² (the mean and variance of a uniform digit); the sign of
a derivative as a test of monotonicity, the intermediate value theorem, and that a power of x outgrows a power of ln x.
(A1) *Pigeonhole principle.* If more than k objects lie in k boxes, two share a box.
(A2) *Finite Fourier inversion and orthogonality.* For an integer n ≥ 1 and F : ℤ/nℤ → ℂ with
F̂(h) := n^{−1}Σ_{x} F(x)e(−hx/n): F(x) = Σ_{h mod n}F̂(h)e(hx/n). Σ_{J=0}^{n−1} e(Jk/n) = n·1[n | k] for k ∈ ℤ.
(A3) *Fourier inversion on ℤ.* For an integer-valued random variable Z (finitely many values) and an integer x,
Pr(Z = x) = ∫_{t}^{t+1} E e(θZ)·e(−θx)dθ for every real t (∫₀¹e(kθ)dθ = 1[k = 0] for k ∈ ℤ).
(A4) *Sine product and ζ.* sin(πz) = πz∏_{n≥1}(1 − z²/n²) (z ∈ ℂ); ζ(2) = π²/6, ζ(4) = π⁴/90, and ζ(2j) is
decreasing in j; log(1 − t) = −Σ_{j≥1}t^j/j for |t| < 1.
(A5) *Gaussian integrals.* For a > 0 and real y: ∫_ℝ e^{−aθ²}cos(2πθy)dθ = √(π/a)·e^{−π²y²/a} and
∫_ℝ θ⁴e^{−aθ²}dθ = (3/4)√π·a^{−5/2}.
(A6) *Sine and geometric sums.* |sin πx| ≥ 2‖x‖ for real x (concavity of sin on [0, π/2] gives sin πx ≥ 2x on
[0, 1/2]; then symmetry and periodicity of |sin πx|). For x ∉ ℤ and an integer k ≥ 1:
|Σ_{0≤m<k} e(mx)| = |sin(πkx)|/|sin(πx)| ≤ 1/|sin(πx)| ≤ 1/(2‖x‖).
(A7) *Elementary inequalities.* sin y ≥ y − y³/6 for y ≥ 0; |e(x) − e(y)| ≤ 2π|x − y| for real x, y; and for x ≥ 0,
e^x − 1 ≤ xe^x and 0 ≤ 1 − e^{−x} ≤ x.
(A8) *Harmonic numbers.* H_n ≤ 1 + ln n for n ≥ 1.
(A9) *Residues in an interval.* Among M consecutive integers each residue class modulo q ≥ 1 has ⌊M/q⌋ or ⌈M/q⌉
members.
(A10) *Arithmetic.* Unique factorisation; gcd(b, b − 1) = 1; for rationals, den(r ± r′) divides lcm(den r, den r′)
and den(kr) divides den(r) for k ∈ ℤ; ‖a/q − a′/q′‖ ≥ 1/(qq′) when a/q − a′/q′ ∉ ℤ (integers a, a′, positive integers q, q′);
an integer coprime to n ≥ 1 is invertible modulo n.

Nothing else is cited: Theorem A is proved in §1 (Tao's exercise and Green–Tao are mentioned for orientation only);
no divisor bound, no Erdős–Turán inequality, no smoothing.

---

## Appendix B. Provenance, and the differences from the sources

**Sources.** C10 = `../C10/PROOF.md`; C10S = `../C10S/PROOF.md`; S3 = `../C10S3/PROOF.md`; SP = `../C10S3/PROOF-PRIMES.md`;
NX = `../C10S3/PROOF-NX.md`; D = `../C10D/PROOF.md`; AB = `../C10D/PROOF-ALLBASES.md`.

| Here | From |
|---|---|
| Lemma 1.1 | D I.1 Lemma D (= the first step of C10 Lemma 4.1) |
| Lemma 1.2 | C10 Lemma 4.1 |
| Lemma 1.3 | C10 Lemma 4.2 (proof written out; C10 cited an earlier file) |
| Lemma 1.4, Theorem A, Lemma 1.5 | D Part I (Proposition W_d, Table I, closed forms) |
| Lemma 2.1, 2.2 | C10 Lemma 2.1 and the cell remark of C10 §2 |
| Lemma 3.1 | S3 Lemma 3.1* (even b) and SP Lemma 3.1ᵖ (odd b) |
| Lemma 3.2 | SP Lemma 3.2ᵖ (replacing C10 Lemma 3.2) |
| Lemma 3.3, 3.4 | S3 Lemmas 3.3*, 6.4 |
| Lemma 3.5 | the telescoping inequality of C10 §7.2 |
| Lemma 4.1 | C10 Lemma 5.1's counting with S3 Lemma 5.1*'s position-dependent envelopes |
| Lemma 5.1 | D Lemma 4.6^P (from S3 Lemma 4.6 and NX Lemma 4.6ˣ) |
| Lemma 6.1 | AB Lemma 6.3^b (from S3 Lemma 6.3, SP Lemma 6.3ᵖ; the recurrence from C10S Lemma 6.2′) |
| Lemma 6.2 | (τ) of C10S §7.2′ |
| §7.1 (Lemmas 7.1–7.3) | S3 §2, NX §1 (padding), D II.2 (Lemma 2.0^P) |
| Lemma 7.4 | D II.0 (B₀), D II.4 items 1–7, AB §2.2; SP §0 for the shape of B₀ |
| Proposition 7.5 | S3 §7 as modified by D II.5 and AB §2.3 |
| Lemma 8.1 | S3 Lemma U* (from C10S Lemma U), SP §2.4 (any parity) |
| Lemma 8.2 | S3 Lemma 8.2 (from C10S §8.3) |
| §9 | D II.6, S3 "Proof of the Theorem", §8.4, §8.5, NX §4; Lemma 9.1 = D Lemma ν^P |
| §10 | D II.7 (Lemma m₀(P), Corollary S_P), AB §3 |
| §11 | D II.0 numbers, AB §0 numbers |

**Differences from the sources** (none changes a statement of the sources' final theorem, D Corollary S_P with AB's D_b):
1. One document, one D. The edge size is AB's D_b throughout (written D); the prime-power D of D is D₁ here.
2. Lemma 4.1(a): an arc of length < 1/Q² contains at most **one** rational of denominator ≤ Q (C10 says two); the
   constant 4 is kept.
3. Lemma 7.4(a) proves x₀(g) > 151 for every g ≥ 10 (D uses "x₀(g) ≥ 151" from its table), and Lemma 7.4(b) derives
   b² − 1 ≥ 10^{131} from it; D II.6 (ii) used b²/(b² − 1) ≤ 1 + 10^{−100} without saying why (it does not follow from
   ln b ≥ 40 alone). See NOTES.
4. Lemma 7.4 item 5: D − K₁ − K₂ ≥ 9 (D: ≥ 7; both true). Item 8 collects the uses of W_low ≤ w (D: inside 7.2^P).
5. §10.2: the monotonicity of the bound for λ is stated for x > 7 (AB), not "x ≥ 4"; only x ≥ 151 is used.
6. §9.4 states the two numerical facts of S3 §8.5 with the hypotheses they need here (b² ≥ 6·10⁷ + 1, w ≥ 6600).
7. The second-coefficient conclusion of C10 Proposition 4.5, its degree-2 and degree-3 propositions, and the
   b = 2ᵏ-specific lemmas of C10/C10S (Lemma 1.1–1.2 on I_b, Lemma 6.2, Lemma 3.2 via half-sums, Lemma U with the
   factor b, Theorem S) are not used and not reproduced.
