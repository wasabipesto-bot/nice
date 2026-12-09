# Theorem S₃ for prime-power bases, and Corollary F (fixed base)

Written 2026-12-09 (started 05:46 UTC, this text 06:01 UTC). Extends `PROOF.md` (cited as **S3**, by section and lemma
number), `../C10/PROOF.md` (**C10**) and `../C10S/PROOF.md` (**C10S**), and checks `FIXED-BASE.md` (**FB**). Machine
checks: `check_primes.py` (`timeout 300 nice -n 19 python3 -I -u check_primes.py`, output `check_primes_out.txt`,
exit 0, 148 s). Sections of the script are cited as [§x].

**Revision of 2026-12-09 06:19 UTC** (the director, after the outside referee and the independent checker; the prover's text is
`PROOF-PRIMES-v1.md`): two justifications in §4 corrected (item 6: the reason for (iii); step (3): the logarithmic
derivative of the majorant of λ, which was mis-stated); three cosmetic clarifications. No statement changed.

**Result.** (1) **Proved**: Theorem S₃, its parts (ii), (iii) and Corollary S₃ hold for every prime power b = pʲ ≥ B₀
with the same parameters and constants; the only changes are k ↦ log₂ b (real) in W_low, G := ln b + 4, k ≥ k₀ ↦
b ≥ B₀, "dyadic" ↦ "denominator a power of p". (2) **FB stands**, with one correction to its parenthetical remark
(w < b needs λ ≤ 10⁻³ as an extra hypothesis) and one to the definition of B₀ (§0). Nothing in the proof of S3 fails
when A grows with w (§4, item by item).

## 0. Statements

Notation as in S3 §0 (digit_i, 𝓘_w, M_w, s₃, ν, R, U_N, c_N, σ_N, ε_U*), for an integer base b ≥ 2. Parameters from
A ≥ 1 exactly as in S3 §0: a = ⌈A⌉, m₀ = ⌈1.8A⌉ + 4, K₁ = 78m₀ + 1, K₂ = 232m₀ + 1, D = 311m₀ + 3a + 5,
c₁ = 17(m₀/3 + 1.2A + 2). New: with **L := log₂ b** (a real number),

  W_low(A, b) := 2D + (K₁ + 2)·⌈c₁·log₂ b⌉,   G := ln b + 4

(for b = 2ᵏ these are S3's W_low(A, k) and G = k ln 2 + 4).

**B₀.** Let f(x) := x − 1164 ln(x + 4) (x > −4). f′(x) = 1 − 1164/(x + 4) is < 0 on (−4, 1160) and > 0 on (1160, ∞);
f(ln 2) < 0 and f(1160) < 0, f(x) → ∞. So f has exactly one zero x₀ > ln 2, and for real B ≥ 2:
1164·ln(ln B + 4) ≤ ln B ⟺ B ≥ B₀ := e^{x₀}. Numerically x₀ = 10812.1591…, i.e.

  **B₀ = e^{10812.159…} = 2^{15598.648…} ≈ 10^{4695.66}**,  and 2^{15598.64} < B₀ < 2^{15598.65}

([§P]: f(15598.64·ln 2) = −0.0052 < 0 < f(15598.65·ln 2) = +0.0010; float error ≤ 10⁻⁹). For b = 2ᵏ: b ≥ B₀ ⟺ k ≥ 15599 = k₀.
*Correction to the brief's wording:* "the least real B₀ with 1164 ln(ln B₀ + 4) ≤ ln B₀" does not exist as written:
the inequality also holds on (e^{−4}, e^{−3.0026}] (there ln(ln B + 4) → −∞). B₀ is the least such B **≥ 2**.

**Theorem S₃ᵖ.** Let p be prime, j ≥ 1, b = pʲ ≥ B₀, A ≥ 1 real, and w an integer with W_low(A, b) ≤ w ≤ b^A. Then
the statement of S3 §0 (Theorem S₃, with (ii) and (iii)) holds verbatim: with N := w − 2D, X := D(b − 1) and y₀, u, ν₊,
ν₋, ε_U as there, if e^{−ν₋} > ε_U e^u then

  |P(s₃(n) = s) − (b − 1)ν(s)U_w(s)| ≤ ε(b, w, s)·(b − 1)ν(s)U_w(s) + E_add,  E_add := 2b^{−1.2A−3/2};

(ii) if |s − c_w| ≤ C·b√w, 0 ≤ C ≤ 0.33√(ln w) and λ := (C + 1)D/√w ≤ 10⁻³, the hypothesis holds and
ε(b, w, s) ≤ 25λ + 0.43w^{−1/3};
(iii) under (ii): P(s₃ = s) = 0 = ν(s) if s is not a cube residue mod b − 1; otherwise
(b − 1)ν(s) ∈ [R(s)(1 − 2b^{1−w/3}), R(s)(1 + 2b^{1−w/3})], (b − 1)ν(s)U_w(s) ≥ 1.36·b^{−1}w^{−1.1535},
E_add ≤ 1.48·b^{−1.2A−1/2}w^{1.1535}·(b − 1)ν(s)U_w(s) ≤ 1.48·b^{−1/2}·(b − 1)ν(s)U_w(s), and

  P(s₃(n) = s) = (b − 1)ν(s)U_w(s)(1 + ϑ),  |ϑ| ≤ 25(C + 1)D/√w + 0.43w^{−1/3} + 1.48·b^{−1.2A−1/2}w^{1.1535}.

(The middle form of the E_add bound is S3 §8.5's intermediate step; S3's statement keeps only its consequence 1.48b^{−1/2}.)

**Corollary S₃ᵖ.** S3's Corollary S₃ holds for b = pʲ ≥ B₀ with k := log₂ b (real) throughout: if
max(B₀, (3 ln N_w)^{1/A}) ≤ b ≤ 2^{√(3 log₂ N_w/c₃(A))}, N_w := b^{w/3}, then W_low(A, b) ≤ w ≤ b^A. *Proof.* S3's
proof verbatim: W_low ≤ 2D + (K₁ + 2)(c₁L + 1) ≤ c₃(A)·L (L ≥ 1), and w = 3 log₂ N_w/L ≥ c₃L ⟺ L² ≤ 3 log₂ N_w/c₃;
w = 3 ln N_w/ln b ≤ 3 ln N_w ≤ b^A. ∎

**Corollary F (fixed base).** Let b = pʲ ≥ B₀ (b = 2ᵏ, k ≥ 15599, included), w an integer, A := max(1, log_b w) and
D := D(A); so D = 1874 if w ≤ b and **D ≤ 562.8·log_b w + 1563 ≤ 563·log_b w + 1563 if w ≥ b**. Let 0 ≤ C ≤ 0.33√(ln w)
and |s − c_w| ≤ C·b√w. Assume either (α) w ≥ b, or (β) W_low(1, b) ≤ w < b and 1874(C + 1)/√w ≤ 10⁻³. Then
P(s₃(n) = s) = 0 if s is not a cube residue mod b − 1, and otherwise

  P(s₃(n) = s) = (b − 1)ν(s)U_w(s)(1 + ϑ),  |ϑ| ≤ 25(C + 1)D/√w + 0.43·w^{−1/3} + 1.48·b^{−1/2}·w^{−0.0465}.

For fixed b the bound tends to 0 as w → ∞, uniformly in 0 ≤ C ≤ 0.33√(ln w) (as (0.33√ln w + 1)(563 log_b w + 1563)/√w → 0).
Proof in §4.

## 1. Audit of `PROOF.md` for b = pʲ: what is used unchanged

Each item below is used verbatim; the line says why its hypotheses hold for every integer b ≥ B₀ (in particular b = pʲ).

- **S3 Lemma 2.0** (s₃ ≡ n³ mod b − 1): b ≡ 1 mod b − 1, any b ≥ 2.
- **C10 Lemma 2.1** (DFT of a digit-product function): N ↔ (d₀,…,d_{w−1}) is a bijection for any base; finite Fourier
  inversion on ℤ/b^wℤ. The cell statement bⁱα ∈ [a_{i+1}/b, (a_{i+1}+1)/b) (C10 §2) is base-free.
- **S3 §2** (χ, the model F_J, χ_J, Lemma 2.2, (2.1)): uses only (bⁱ − 1)x_J ∈ ℤ (b ≡ 1 mod b − 1), the 1-periodicity
  of μ, and Σ_{J<b−1} e(Jm/(b − 1)) = (b − 1)·1[(b − 1) | m]. Any b ≥ 2. [§1: the expansions of χ, χ_J and the identity
  of Lemma 2.2 at b = 5, 7, 9, error ≤ 1.6·10⁻¹³.]
- **S3 Lemma 3.3*** (Lipschitz): (1/b)Σ_{d<b}2πd = π(b − 1). Any b. [§6]
- **C10 §4, Proposition 4.5**: no base appears. **S3 Lemma 4.6**: uses b ≥ 64 only (b^{−1/3} ≤ 1/4, b^{w/3} ≥ 4);
  N₁ = ⌈b^{(w−1)/3}⌉, N₂ = ⌈b^{w/3}⌉ are ceilings of reals for any b. [§4: 8M_w³ ≥ b^w exactly for
  b ∈ {67, 81, 125, 127, 243, 257, 343, 1021, 3²⁰, 65537}, w ≤ 60, integer Newton cube roots.]
- **C10 Lemma 5.1's counting and S3 Lemma 5.1***: uses b^p ≥ 2Q², 2V < b^s, p + s ≤ w and the spacing 1/Q² of
  rationals; any integer b ≥ 2. [§3: brute force at b = 3, 5, 7, 9, including "≤ 4 strings per prefix".]
- **S3 Lemma 6.4** (Dirichlet kernel): expanding ∏φ₁(b^{D′+l}y) runs d = Σd_{D′+l}b^l once over [0, b^L); any b. [§6]
- **S3 §7.1, §7.2 and Proposition 7.3***: used verbatim once the standing hypotheses (§2.5 below), Lemma 3.1ᵖ, Lemma
  3.2ᵖ and Lemma 6.3ᵖ replace their b = 2ᵏ versions; I re-read every line: the base enters only through those four.
  In particular "τ = 0.84/b ≤ 1/(b + 1)" (b ≥ 5.25) and (τ) of C10S §7.2′ ("0.84 − b^{−4} − b/(2(b − 1)) ≥ 1/3,
  increasing in b, 0.336063 at b = 128") are statements about the real number b ≥ 128.
- **C10S Lemma U (b), (c), (e) and the first estimate of (d)**, as used in S3 Lemma U*: (b) is the product formula
  for sin, valid for 0 < |θ| < 1/b and any integer b; (c), (e) use b ≥ 64 and N ≥ 4 only; (d)'s first estimate uses
  log 𝒟 ≤ −ζ(2)(b² − 1)θ² and π²(1 − b^{−2})/24 ≥ 0.4111 (b ≥ 64).
- **S3 Lemma 8.2, the proof of the Theorem, §8.4, §8.5**: b enters only through b ≥ 64, b/(b + 1) ≤ 1,
  b²/(b² − 1) ≤ 1 + 10^{−9000} (b ≥ B₀ > 10^{4695}), M_w ≥ b^{w/3}/2 (Lemma 4.6), and the count of n ∈ 𝓘_w per class
  mod b − 1 (consecutive integers). [§8: exact ε(b, w, s) ≤ 0.717·(25λ + 0.43w^{−1/3}) at 67 extreme cases with D up
  to 5.6·10¹¹; §9: (b − 1)ν(s) ∈ R(s)[1 ∓ (b − 1)/M_w] in exact integers for b = 67, 81, 125, 127, 343.]

**Places that use b = 2ᵏ (all of them; nothing else found):** (1) Lemma 3.1*'s count (b even) and G = k ln 2 + 4;
(2) C10 Lemma 3.2 (cited "at θ_C10 = 0"; C10 proves it for b = 2ᵏ via half-sums); (3) Lemma 6.3 (via C10 Lemma 6.2(a),
first half of 6.2(b), C10S Lemma 6.2′; and the oddness of b − 1 in (d)); (4) the word "even" in Lemma U*'s statement;
(5) k as an integer in §0 (W_low), §7's standing hypotheses and §9 ((K), k ≥ 714, 716, 1197). §2 replaces each.

## 2. The changed lemmas

### 2.1 Lemma 3.1ᵖ (envelope, any parity)

With γ, m″, a_c, g_c as in S3 Lemma 3.1*: let b ≥ 5 be an integer. If t ∈ [a/b, (a + 1)/b) (mod 1) then
|φ₁(t − c)| ≤ g_c(a), and for |μ| ≤ 1, |μφ₁(t − c)| ≤ g_c(a). Σ_a g_c(a) = G_* with

  G_* = 3 + H_{b/2−2} + 1/(b − 2) (b even, b ≥ 64),  G_* = 3 + H_{(b−3)/2} (b odd),

and 1 ≤ G_* ≤ ln b + 3.33 ≤ G = ln b + 4 for every integer b ≥ 64.

*Proof.* The pointwise part is S3's proof verbatim: t − c ≡ j/b + ξ (mod 1), |ξ| < 1/b, j = (a − a_c) mod b, and
‖j/b‖ = min(j, b − j)/b = m″(j)/b for every integer b, so ‖t − c‖ > (m″(j) − 1)/b and |φ₁(t − c)| ≤ 1/(2b‖t − c‖) <
1/(2(m″(j) − 1)) = γ(m″(j)) when m″(j) ≥ 2; |φ₁| ≤ 1 otherwise. a ↦ j is a bijection of {0,…,b − 1}. *Count, b odd:*
m″(j) = 0 for j = 0 only; for 1 ≤ l ≤ (b − 1)/2, m″(j) = l exactly for j = l and j = b − l (distinct since b is odd);
that is 1 + (b − 1) = b values. So G_* = γ(0) + 2γ(1) + 2Σ_{l=2}^{(b−1)/2} 1/(2(l − 1)) = 3 + H_{(b−3)/2}. With
H_n ≤ 1 + ln n (n = (b − 3)/2 ≥ 1, i.e. b ≥ 5): G_* ≤ 4 + ln((b − 3)/2) < 4 − ln 2 + ln b = ln b + 3.30685… ≤ ln b + 3.31
(rounded up: the safe direction for an upper bound). *b even:* S3. G_* ≥ γ(0) = 1. ∎
[§2: G_* exact for b ∈ {5, 7, 9, 27, 67, 81, 125, 127, 243, 257, 343, 1021}; pointwise envelope at 3000 random (t, c)
per base in exact rationals with cell ends included, max |φ₁|/g = 1.0000 (ratio → 1 at the cell ends).]

### 2.2 Lemma 3.2ᵖ (ρ, any parity)

Let b ≥ 64 be an integer. If ‖t‖ ≥ 1/(3b) then |φ₁(t)| ≤ 0.8287 ≤ ρ := 0.96; hence for |μ| ≤ 1, |μφ₁(t)| ≤ ρ.

*Proof.* |φ₁(t)| = |sin πbt|/(b|sin πt|) (geometric sum; any integer b), even and 1-periodic, so take
t ∈ [1/(3b), 1/2], x := bt ≥ 1/3. *Case x ≥ 2:* sin πt ≥ 2t on [0, 1/2], so |φ₁| ≤ 1/(2bt) = 1/(2x) ≤ 1/4.
*Case 1/3 ≤ x ≤ 2:* t ≤ 2/b ≤ 1/32, so sin πt ≥ πt(1 − (πt)²/6) ≥ πt(1 − (π/32)²/6) = 0.998394…·πt ≥ 0.998πt
(0.998 rounded down: safe for a lower bound of sin), and |φ₁| ≤ |sin πx|/(0.998πx). For x ∈ [1/3, 1], sin(πx)/(πx) is
decreasing (y ↦ sin y/y decreases on (0, π]), so |φ₁| ≤ sin(π/3)/(0.998·π/3) = 0.828651… ≤ 0.8287 (rounded up:
safe). For x ∈ [1, 2], |φ₁| ≤ 1/(0.998πx) ≤ 0.319. Extreme points: x = 1/3 gives the largest bound, 0.8287 (a bound, not an attained value); at x = 2 the two
cases give 0.160 and 0.25. ∎ (C10 Lemma 3.2's proof also works for odd b, but goes through ψ, defined from the
half-sums; this direct proof avoids it.) [§2: sup of |φ₁| on ‖t‖ ≥ 1/(3b) over a fine grid: 0.82699–0.82703 for
b = 67, …, 1021.]

S3 uses ρ = 0.96 (via c₁: 17·ln(1/0.96) ≥ ln 2); I keep it, so **every constant of S3 is unchanged**.

### 2.3 Lemma 6.3ᵖ (dichotomy, uniform in J)

Call a rational **p-adic** if its reduced denominator is a power of p (1 included). Let b = pʲ ≥ 3, K ≥ 0 an integer, r rational
with reduced denominator q ≤ b^K, J ∈ {0,…,b − 2}, x_J = J/(b − 1), and y := r − x_J.
(a) bⁱr − x_J ≡ bⁱy (mod 1) for every i ≥ 0; den(y) divides q(b − 1), so den(y) ≤ b^K(b − 1) < b^{K+1}.
(b) If y is p-adic, bⁱr ≡ x_J (mod 1) for every i ≥ K + 1.
(c) Otherwise ‖bⁱr − x_J‖ ≥ 1/den(y) > b^{−K−1} for **every** i ≥ 0, and for every 0 < τ ≤ 1/(b + 1), among any K + 2
consecutive integers i ≥ 0 there is one with ‖bⁱr − x_J‖ ≥ τ.
(d) y is p-adic for at most one J; such a J (called J*) exists iff (b − 1)r is p-adic.

*Proof.* (a) (bⁱ − 1)x_J = J(bⁱ − 1)/(b − 1) ∈ ℤ. y = (r_num(b − 1) − Jq)/(q(b − 1)).
(b) den(y) = p^v < b^{K+1} = p^{j(K+1)} gives v ≤ j(K + 1) − 1 < ji for i ≥ K + 1, so p^v | bⁱ, bⁱy ∈ ℤ, and by (a)
bⁱr − x_J ∈ ℤ.
(c) Write den(y) = p^v·q₀ with p ∤ q₀; y not p-adic means q₀ ≥ 2. For i ≥ 0, den(bⁱy) = den(y)/gcd(den(y), bⁱ) is a
multiple of q₀ (bⁱ is a power of p), so bⁱy ∉ ℤ, and a non-integer rational z has ‖z‖ ≥ 1/den(z) ≥ 1/den(y) (den(bⁱy) |
den(y)). With (a): ‖bⁱr − x_J‖ = ‖bⁱy‖ ≥ 1/den(y) > b^{−K−1}. *Recurrence* (C10S Lemma 6.2′'s argument, which uses
only this lower bound and τ ≤ 1/(b + 1)): let z be real with ‖z‖ < τ, z = m + η, m ∈ ℤ, |η| = ‖z‖; then bz = bm + bη,
|bη| < bτ ≤ b/(b + 1) < 1. If |bη| ≤ 1/2, ‖bz‖ = b‖z‖; if 1/2 < |bη| < 1, ‖bz‖ = 1 − b|η| > 1 − bτ ≥ τ (as τ(b + 1) ≤ 1).
So ‖z‖ < τ and ‖bz‖ < τ imply ‖bz‖ = b‖z‖. If ‖bⁱy‖ < τ for the K + 2 indices i, …, i + K + 1, then
‖b^{i+K+1}y‖ = b^{K+1}‖bⁱy‖ ≥ b^{K+1}/den(y) > 1, contradicting ‖·‖ ≤ 1/2.
(d) If y_J and y_{J′} are p-adic, so is their difference (J′ − J)/(b − 1), whose reduced denominator divides b − 1;
gcd(p, b − 1) = 1 (b ≡ 0 mod p), so that denominator is 1, (J′ − J)/(b − 1) ∈ ℤ and J = J′ (|J − J′| < b − 1). If y_J = d′
is p-adic, (b − 1)r = J + (b − 1)d′ is p-adic. Conversely, if (b − 1)r = m/p^v (m ∈ ℤ), p is invertible mod b − 1, so
some J ∈ {0,…,b − 2} has p^vJ ≡ m (mod b − 1), and y_J = (m − p^vJ)/(p^v(b − 1)) = (integer)/p^v is p-adic. ∎
[§5: every reduced r with q ≤ b^K and every J, exhaustively for (b, K) = (3, 1…4), (5, 1), (5, 2), (7, 1), (7, 2), (9, 1),
(9, 2), (11, 1), (13, 1), (25, 1), (27, 1), (49, 1), (4, 3), (8, 2), at the extreme τ = 1/(b + 1); sampled for
b ∈ {67, 81, 125, 127, 243, 257, 343, 1021} (K = 1) and 81, 125 (K = 2) with constructed J*-cases and r = 1/(b + 1).
Observed: stabilisation index ≤ K (≤ K + 1 claimed), longest run below τ ≤ K (≤ K + 1 claimed).]

S3 §7.2 uses Lemma 6.3 only with K = K₁ at indices i ∈ 𝓜 (i ≥ D ≥ K₁ + 1) and with τ = 0.84/b; Lemma 6.3ᵖ gives
exactly the same conclusions there, with "dyadic" read as "p-adic", so S3 §7.2 is unchanged. (For b = 2ᵏ, Lemma 6.3ᵖ
is S3 Lemma 6.3, slightly strengthened: i ≥ 0 in (c).)

### 2.4 Lemma U* without "even"

S3 Lemma U* holds for every integer b ≥ 64: its proof never uses the parity (S3 says so: "removes its parity
hypothesis"; the statement's word "even" is a leftover). Check: for a uniform digit d, E e(θ(d − (b − 1)/2)) =
e(−θ(b − 1)/2)(e(bθ) − 1)/(b(e(θ) − 1)) = sin(πbθ)/(b sin πθ) = 𝒟(θ) for every integer b; Y_N − x is an integer, so
U_N(x) = ∫_{−1/2}^{1/2} E e(θ(Y_N − x))dθ = ∫𝒟^N cos(2πθy)dθ (𝒟 real and even; y = x − c_N need not be an integer). The
rest is base-free by §1. [§7: every x, b = 67 (N = 4…40, 64, 65, 101), 81, 125, 127, 243, 343, 1021, 65; N·error ∈
[0.140, 0.155] against N·ε_U* ≥ 0.2001.]

### 2.5 The standing hypotheses of S3 §7 with L = log₂ b

For b ≥ B₀: L > 15598.64, so L ≥ 1197 ≥ 716 ≥ 714 ≥ 481 ≥ 240, b ≥ 128, and (K): G = ln b + 4 ≤ b^{1/1164}. Then:
- Q_{T₀} = 2²⁴⁰b^{78m₀} ≤ b^{78m₀+1} = b^{K₁} (2²⁴⁰ ≤ b), V_{T₀} = 2⁷¹⁴b^{232m₀} ≤ b^{K₂} (2⁷¹⁴ ≤ b);
- p₀ = ⌈481/L + 156m₀⌉ ≤ 156m₀ + 1 (0 < 481/L ≤ 1), s₀ ≤ ⌈716/L + 232m₀⌉ ≤ 232m₀ + 1 (2V + 1 ≤ 3V ≤ 2⁷¹⁶b^{232m₀});
- for every T ≥ 1: p_T + s_T ≤ (481 + 716)/L + 388 log_b T + 2 ≤ 3 + 388 log_b T (L ≥ 1197);
- D ≥ K₁ + K₂ + 2, D ≥ K₂ + 4, D ≥ K₁ + 1 (identities in A); M′ = w − 2D ≥ (K₁ + 2)⌈c₁L⌉ (from W_low(A, b) ≤ w).
- 7.2(ii): N_ρ = ⌊M′/(K₁ + 2)⌋ ≥ ⌈c₁L⌉, so ρ^{N_ρ} ≤ exp(−0.04082·c₁L) ≤ exp(−ln 2·(m₀/3 + 1.2A + 2)L) =
  b^{−(m₀/3+1.2A+2)} (17·0.04082 = 0.69394 ≥ ln 2; 0.04082 ≤ ln(1/0.96) = 0.0408219…, rounded down: safe).
- 7.2(iii): M′ ≥ (K₁ + 2)c₁L ≥ K₁ + 4 + m₀/3 + 1.2A.
These are S3's lines with k ↦ L; the integrality of k is never used. [§P: all of them, A ∈ [1, 10⁹], L ∈ [log₂ B₀, 10⁹].]

## 3. Proof of Theorem S₃ᵖ

S3 §§2–8 verbatim, with: Lemma 3.1ᵖ for 3.1* (same G_* ≤ ln b + 3.33 ≤ G, now G := ln b + 4); Lemma 3.2ᵖ for C10
Lemma 3.2 at θ_C10 = 0 (same ρ = 0.96); Lemma 6.3ᵖ for 6.3 (K = K₁; "dyadic" ↦ "p-adic"; J* from (d)); Lemma U* without
"even"; §2.5 for the standing hypotheses. In detail: §7.1 holds as written (b products, each of the form of Lemma
5.1*(b) with envelopes of sum G_* ≤ G; κ = 388 ln G/ln b ≤ 1/3 by (K)); E_small ≤ 13.62·bG³b^{−2m₀/3} ≤ b^{−1.2A−3/2}
(13.62 ≤ b^{0.164}, G³ ≤ b^{3/1164}, 1 + 0.002578 − 2/3·m₀ ≤ −1.2A − 1.664); §7.2: non-p-adic model terms ≤ b^{K₁+2−M′}
by Lemma 6.3ᵖ(c) at i = D and Lemma 6.4; the J* case by Lemma 6.3ᵖ(a), (b) and Lemma 3.3*, ≤ 2πw·b^{K₂−D}; the no-J*
case by Lemma 6.3ᵖ(c) with τ = 0.84/b, (τ), and Lemma 3.2ᵖ, ≤ ρ^{N_ρ}; Proposition 7.3*'s numbers (i)–(iii) as in §2.5
and S3 §7. §8 unchanged (§1). The intermediate bound E_add/((b − 1)ν(s)U_w(s)) ≤ (2/1.36)b^{−1.2A−1/2}w^{1.1535} ≤
1.48·b^{−1.2A−1/2}w^{1.1535} (2/1.36 = 1.4706, rounded up) is S3 §8.5's first inequality; the second, ≤ 1.48b^{−1/2},
uses w ≤ b^A (1.1535A − 1.2A ≤ 0). ∎

## 4. Corollary F: A = log_b w, uniformity in A

**The question** is whether any step of S3 uses A bounded, or a constant depending on A in a way the statement does not
show. I list every place where A, m₀, K₁, K₂, D, c₁ enter, with its form and its extreme points (A = 1 and A → ∞; b = B₀
and b → ∞). [§P runs each at A ∈ {1, 1.0001, 1.3, …, 10⁹}, L ∈ {log₂ B₀, …, 10⁹}; §F at 3427 values of A in [1, 10⁹].]

1. *k₀ / B₀ and (K)* (κ ≤ 1/3): G ≤ b^{1/1164}; no A. *Lemma 4.6, Lemma 5.1*, Lemma 6.4, Proposition 4.5*: valid for
   every T ≥ 1, every Q, V, w; no A.
2. *Q_{T₀} ≤ b^{K₁}, V_{T₀} ≤ b^{K₂}, p₀ ≤ 156m₀ + 1, s₀ ≤ 232m₀ + 1*: the slack (2²⁴⁰ ≤ b etc.) does not involve A.
   p₀, s₀ ≤ D and p₀ + s₀ ≤ 388m₀ + 2 ≤ 2D ≤ w for every A (D = 311m₀ + 3a + 5).
3. *E_small ≤ b^{−1.2A−3/2}*: exponent 1 + 3/1164 + log_b 13.62 − 2m₀/3 ≤ 1.0026 + 0.0004 − 1.2A − 8/3 ≤ −1.2A − 1.66;
   the margin 0.16 is the same for every A (m₀ ≥ 1.8A + 4 exactly; at A = 1, m₀ = 6 and the margin is larger).
4. *(i)* 2πw·b^{K₂−D} ≤ 2πb^{A+K₂−D} uses **w ≤ b^A** (equality when A = log_b w). Need
   D − K₂ ≥ 2.2A + m₀/3 + 2 + log_b 2π; D − K₂ = K₁ + 3a + m₀ + 3 ≥ 78m₀ + 3A + m₀ + 4 ≥ 2.2A + m₀/3 + 3: margin grows
   with A.
5. *(ii)* ρ^{N_ρ} ≤ b^{−(m₀/3+1.2A+2)} from N_ρ ≥ ⌈c₁L⌉, i.e. from **W_low(A, b) ≤ w**; the constant 17 in c₁ is
   A-free.
6. *(iii)* M′ ≥ K₁ + 4 + m₀/3 + 1.2A: from M′ ≥ (K₁ + 2)⌈c₁L⌉ and c₁L ≥ y := 2 + m₀/3 + 1.2A ≥ 2 (c₁ = 17y, L ≥ 1), since
   (K₁ + 2)y ≥ K₁ + 2 + y for y ≥ (K₁ + 2)/(K₁ + 1); true for every A.
7. *E_big* = 4G^{p₀+s₀}η′ ≤ 4b^{m₀/3+1/582}·3b^{−m₀/3−1.2A−2} = 12b^{1/582−1.2A−2} ≤ b^{−1.2A−3/2}: the growth
   G^{388m₀} of the edge mass is cancelled by η′ exactly, for every A.
8. *(τ)* needs D ≥ K₂ + 4: identity. *§8.4* needs λ ≤ 10⁻³ (then D² ≤ 10⁻⁶w, 2D/w ≤ 2·10⁻⁹, w ≥ 3.5·10¹²) and
   C ≤ 0.33√(ln w): no A elsewhere. *§8.5*: b^{1−w/3}, w ≥ 6600, and w ≤ b^A in the last step only.

So the proof of S3 never uses A bounded: A enters only through the two hypotheses W_low(A, b) ≤ w ≤ b^A and through
the explicit D. **The deduction of FB is correct.** Its four steps, re-checked with L = log₂ b for b = pʲ:

*(1) Sizes.* m₀ ≤ 1.8A + 5; D ≤ 311(1.8A + 5) + 3(A + 1) + 5 = 562.8A + 1563 ≤ 2125.8A; K₁ + 2 = 78m₀ + 3 ≤ 140.4A + 393 ≤
533.4A ≤ 534A; c₁ ≤ 17(1.8A + 11/3) = 30.6A + 62.33… ≤ 92.94A ≤ 93A. All at their extreme A = 1 (for A ≥ 1 the ratios
(αA + β)/A decrease). Upper bounds, rounded up.
*(2) W_low(A, b) ≤ w.* W_low ≤ 2·2125.8A + 534A(93AL + 1) = 4785.6A + 49662A²L ≤ 5·10⁴A²L (4785.6 ≤ 338AL, as L ≥ 15).
And ln(5·10⁴A²L) ≤ AL ln 2 = ln w: at A = 1, ln(5·10⁴·L) ≤ 20.6 + ln(L/15598) ≪ L ln 2 for L ≥ 15598 (the
difference L ln 2 − ln L is increasing); d/dA[AL ln 2 − 2 ln A] = L ln 2 − 2/A > 0.
*(3) λ ≤ 10⁻³.* λ = (C + 1)D/√w ≤ (0.33√(ln w) + 1)(562.8A + 1563)·w^{−1/2}; with x := ln w ≥ ln b ≥ 10812 and A ≤ x:
λ ≤ (0.33√x + 1)·2125.8x·e^{−x/2}, decreasing for x ≥ 4 (logarithmic derivative ≤ 1/(2x) + 1/x − 1/2 = 3/(2x) − 1/2 < 0: the factor 0.33√x + 1
contributes 0.165x^{−1/2}/(0.33√x + 1) ≤ 1/(2x)), and
< 10^{−2338} at x = 10812 (e^{−5406} < 10^{−2347.7}, the prefactor < 10^{8.95}). [§F, with A in place of x: max over
the grid 10^{−2343}.]
*(4) The conclusion.* (ii) gives ε ≤ 25λ + 0.43w^{−1/3}; (iii)'s intermediate bound with b^{−1.2A} = w^{−1.2}:
1.48b^{−1/2}w^{1.1535−1.2} = 1.48b^{−1/2}w^{−0.0465}.

**Corrections to FB.**
- *The parenthetical* "(For W_low(1, k) ≤ w < b the same holds with A = 1, by the Theorem as stated.)" is **incomplete**:
  with A = 1 the hypothesis λ = (C + 1)·1874/√w ≤ 10⁻³ of (ii) is **not** automatic there. At b = 2^15599, w = W_low(1, b) =
  649,490,140 and C = 0, λ = 0.0735 [§F, there at B₀]; (ii) needs w ≥ 3.51·10¹²(C + 1)². With that extra hypothesis (β) the bound holds,
  including the third term: for w < b, A = 1, 1.48b^{−1.7}w^{1.1535} = 1.48b^{−1/2}w^{−0.0465}·(w/b)^{1.2} ≤
  1.48b^{−1/2}w^{−0.0465}. Without it, only the general form (Theorem, first display) is available. Corollary F above
  states this.
- *B₀ / k₀*: FB's "k ≥ 15599" is right for b = 2ᵏ; for general b the threshold is b ≥ B₀ = 2^{15598.648…} (§0).
- Everything else in FB's statement and proof stands as written (its "λ ≤ (0.33√(kA) + 1)·2126A·2^{−kA/2}" and its
  monotonicity claim are correct; for b = pʲ replace k by log₂ b).

## 5. Remarks (not proofs)

**(a) A general integer base.** Lemma 6.3ᵖ(a), (c), (d) hold for every b (with "b-smooth" for "p-adic": (c) needs only
den(bⁱy) ≥ q₀ ≥ 2 for the part q₀ of den(y) coprime to b; (d) needs gcd(b, b − 1) = 1). Part (b) fails: a b-smooth
denominator q′ < b^{K+1} divides bⁱ only for i ≥ max_ℓ ⌈v_ℓ/e_ℓ⌉ (b = ∏ℓ^{e_ℓ}, q′ = ∏ℓ^{v_ℓ}), which can be as large as
about (K + 1)·log₂ b (b = 10, K = 1, r = 1/8: index 3 > K + 1 [§5]). So the low edge must cover the stabilisation index:
D ≥ (K₁ + 1)⌈log₂ b⌉ + K₂ + 3 or so, i.e. D ≍ m₀·log₂ b, and every bound in which D appears (the J* case, D − K₂ in (i),
W_low, λ = (C + 1)D/√w) must be re-derived. For a fixed base the error term would become O((C + 1)·log_b w·log₂ b/√w).
Not checked.

**(b) From 𝓘_w to n ≤ x.** Write [1, x] as the union of the complete 𝓘_w, w < w_x, and 𝓘_{w_x} ∩ [1, x]. Needed:
(1) Lemma 4.6 for a sub-interval of 𝓘_w of length M′′: Proposition 4.5 gives ‖Qα‖ ≤ 2⁷¹¹T²³²M′′^{−3}, a loss
(b^{w/3}/M′′)³ in V, absorbed into K₂ (and D) when M′′ ≥ b^{w/3−m₁}; shorter pieces have weight ≤ b^{−m₁} and go into
E_add (m₁ ≈ 1.2A + 2). (2) ν(s) and the edge law of the sub-interval (Lemma 8.2 allows any edge law). (3) The sum:
P_{n≤x}(s₃ = s) = Σ_w π_w·P_w(s), π_w ∝ #(𝓘_w ∩ [1, x]) decaying like b^{−(w_x−w)/3}; the blocks w < W_low carry
weight b^{−(w_x−W_low)/3}. The main term is then a mixture Σ_w π_w(b − 1)ν_w(s)U_w(s), not one Gaussian; since
c_w − c_{w−1} = (b − 1)/2 ≪ σ_w, it is (b − 1)ν(s)U_{w_x}(s)(1 + O((C + 1)/√w_x)) only if the ν_w agree. Not done.

## 6. The checks

`check_primes.py`, 12 sections, exit 0 (`check_primes_out.txt`): [§P] B₀, (K), §2.5, (i)–(iii), E_small, E_big on
A ∈ [1, 10⁹]; [§F] FB steps (1)–(4) and the counterexample to its parenthetical; [§1] Lemma 2.2 at b = 5, 7, 9;
[§2] Lemmas 3.1ᵖ, 3.2ᵖ; [§3] Lemma 5.1*; [§4] Lemma 4.6's size; [§5] Lemma 6.3ᵖ and the b = 10 failure of (b);
[§6] Lemmas 6.4, 3.3*; [§7] Lemma U* at odd b; [§8] §8.4's ε at extreme parameters with D up to 5.6·10¹¹; [§9] ν(s);
[§10] sampling, 2·10⁶ n per case, TV(sample, R(s)·Gaussian): b = 67: 0.049 (w = 30) → 0.025 (w = 120); b = 127:
0.051 → 0.026 (without the cube-residue factor 0.857); b = 125: 0.079 → 0.040 (without: 0.735); sampling floor
0.003–0.009. TV halves when w is multiplied by 4, the 1/√w edge effect. b = 125 = 5³ is worse at both w: the low digits of
n³ are not uniform (5 | n ⟹ 125 | n³), an edge effect the edge law ω_s absorbs. These bases are far below B₀: no claim.

## 7. What is cited

S3: Lemmas 2.0, 2.2, 3.3*, 4.6, 5.1*, 6.4, U* (proof), 8.2, §§7–8 (with the replacements of §3), Corollary S₃'s proof.
C10: Lemma 2.1, §4 (Proposition 4.5), Lemma 5.1's counting, the telescoping inequality. C10S: Lemma U (b), (c), (e),
first estimate of (d), §8.3's computation, (τ) of §7.2′, the recurrence of Lemma 6.2′ (re-proved in 2.3). No longer
cited: C10 Lemma 3.2, C10 Lemma 6.2, C10S Lemma 6.2′ as statements (replaced by 3.2ᵖ, 6.3ᵖ). Standard: H_n ≤ 1 + ln n,
|sin πt| ≥ 2‖t‖, sin y ≥ y − y³/6 (y ≥ 0), sin y/y decreasing on (0, π].
