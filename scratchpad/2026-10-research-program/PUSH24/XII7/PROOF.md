# XII-7: the resonant certificate, and conjecture 12 for every prime m ≥ 6,880,923 (2026-12-13, 14:47–16:26 UTC)

Everything below is proved here line by line except the inputs marked **[C12]** (the reduction to the two ends,
`DAN12/C12/SKETCH.md`) and **[X5.n]** (Lemma n of `PUSH24/XII5/PROOF.md`; exact statements and the hypotheses I
checked are in §1). Every lemma has a test in `check.py` (part letters in brackets; output `check.out`). Nothing is
in Lean. One finite computation is part of Theorem P (`gap.py`, output `gap_6880923_14287922.out`).

## 0. Setting and results

b ≥ 3, m = b − 1, L = ⌈b/5⌉, e(z) = exp(2πiz), ‖z‖ = distance to ℤ. A digit is 1 ≤ x ≤ m − 1; s = x² mod m,
x² = q₂m + s, X = x³, d = gcd(X, m). J(x), K(x) are the low and high ends of [C12] (definitions:
`PUSH24/XII2/PROOF.md` §0). f(z) = sinc²(2z)/(1 − 4z²) and F = f̂ are the minorant pair of [X5.3].

**Theorem 1 (resonant certificate).** Let m = G·M with M prime, let M ∤ x, let E ≥ 7, T = ⌊(E − 5)/2⌋ with
1 ≤ T ≤ M, and suppose J(x) ≥ E or K(x) ≥ E. With the windows and weights of §1 (square digits y_p with law v,
cube phases φ(k₀ + κ) with Fejér law w_T, n₂ = ⌈T/2⌉) and ρ = √(m/d)/T:

  Σ_p v_p Σ_κ w_T(κ) · Σ_{n∈ℤ} f(b·φ(k₀+κ) − y_p − ½ − n·b/M) ≤ (M/b)·[ρ·(b/n₂ − ½) + π²/(12b³)].

In words: the minorant, summed over all digits congruent to the cube digit modulo G (with the drift b/M = G(1 + 1/m)
per step), has small average over (square digit, cube position). The frequencies in Mℤ are evaluated exactly; all
others are bounded by complete Gauss sums modulo the prime M. This holds for every class at once.

**Corollary P1 (prime m).** If m is prime, 1 ≤ x ≤ m − 1 and J(x) ≥ E or K(x) ≥ E (E ≥ 7, T = ⌊(E − 5)/2⌋ ≥ 1), then

  D_T(X/m) · |P₁| · |Q₁| ≥ κ(m, T) := [1 − (√m/T)(4b/T − 1) − 3π²/(2b³)] / (1 + 2/b),

where D_T(z) = (sin πTz / (T sin πz))², and P₁, Q₁ are the means of e(a/b) over the two half-samples of the square
progression (§1). The left side is at most 1.

**Theorem P.** Let m be prime, m ≥ 6,880,923. Then every digit 1 ≤ x ≤ m − 1 has J(x) < m/10 and K(x) < m/10.
Consequently **base b = m + 1 has no nice two-run number.**
- For m ≥ **B_P = 14,287,922** the proof is analytic (§3).
- For 6,880,923 ≤ m < B_P (458,509 primes) Corollary P1 leaves the digits with x³ ≡ τ (mod m), 0 < |τ| ≤ 10, and for
  these a collision inside both ends of length ⌈m/10⌉ is exhibited by exact computation (§4; 11,917,354 digits,
  `check.out` part K).

What Theorem P leaves for prime m: the bases with m < 6,880,923. That is inside the reach (8·10⁶) of the compiled
all-digit program of `PUSH24/XII6`; nothing class-specific remains for prime m.

**Not proved here:** anything for G ≥ 2 beyond Theorem 1 itself. §5 states exactly why Theorem 1 with this minorant
cannot close the coset-separated classes, and what the data say the true bound is.

## 1. Inputs from XII5 (cited; hypotheses checked)

Fix 1 ≤ x ≤ m − 1 and E ≥ 7 with J(x) ≥ E or K(x) ≥ E; T = ⌊(E − 5)/2⌋ ≥ 1.

- **[X5.1] digit forms.** Square digits of the end are y ≡ A + l (mod b) with l = [l₀ + p·s]_m ∈ [0, m) at position p
  (low end: A = s + 1, positions p ≥ 2; high end: A = −s). Cube digits are ⌊b·{φ(k)}⌋ with
  φ(k) = F_x(k)/m, F_x(k) = X·C(k,2) + X·k/m + X/m² (high end: digit j is k = j − 1; low end: digit j is k = −j − 1).
  I write F_x for XII5's F to keep F for the transform. Note **m·φ(k) = F_x(k) ≡ Ω_k (mod 1), Ω_k := X(km + 1)/m²**,
  because X·C(k,2) ∈ ℤ.
- **[X5.2] windows.** There are 2T − 1 consecutive square positions P = {k_c − T + 1, …, k_c + T − 1} with digits
  y_p ≡ A + l_p (mod b), l_p = [l + ps]_m, and 2T − 1 consecutive integers Q = {k₀ − T + 1, …, k₀ + T − 1} of cube
  positions, such that all 2(2T − 1) digits are pairwise distinct.
- **[X5.3] minorant.** f(0) = 1, f(n) = 0 for integers n ≠ 0, f ≤ 0 on |z| ≥ ½, f ≤ 1; F(t) = (2 − |t| + sin(π|t|)/π)/4
  on |t| ≤ 2 and 0 outside; F ≥ 0, F(0) = ½, F nonincreasing on [0, 2]; F(2 − a) ≤ π²a³/24 for 0 < a ≤ 1.
  Periodisation: Ψ_y(φ) := Σ_ν f(b(φ − ν) − y − ½) = (1/b)·Σ_h F(h/b)·e(h(φ − (y + ½)/b)) (finite sum, |h| < 2b), and
  Ψ_y(φ) ≤ 0 whenever 0 ≤ y < b and ⌊b{φ}⌋ ≠ y.
- **[X5.4] median split.** With a_i = l_{k_c+i}, b_j = [js]_m (0 ≤ i, j < T) and n₂ = ⌈T/2⌉ there are
  I, J ⊂ {0, …, T − 1}, |I| = |J| = n₂, and ε ∈ {0, 1} with y_{k_c+i−j} ≡ A + εm + a_i − b_j (mod b) on I × J. The a_i are
  distinct elements of [0, m); so are the b_j. v := the law of p = k_c + i − j for (i, j) uniform on I × J.
- Notation: w_T(κ) = (T − |κ|)₊/T², V(h) = Σ_p v_p e(−h·y_p/b), U(h) = Σ_κ w_T(κ)·e(h·φ(k₀ + κ)). Then
  |V(h)| = |P(h)|·|Q(h)|, P(h) = n₂⁻¹Σ_{i∈I} e(−h·a_i/b), Q(h) = n₂⁻¹Σ_{j∈J} e(−h·b_j/b).
- **[X5.5] mass.** Σ_{h∈ℤ} F(h/b)·|V(h)| ≤ b/n₂.
- **[X5.8(i)] Gauss bound.** For 1 ≤ h ≤ 2m − 1 write h/m = p/ℓ in lowest terms, e₀ = gcd(ℓ, X), r = ℓ/e₀ (then
  r | m/d). If r ≥ T then |U(h)| ≤ √r/T. Also |U(−h)| = |U(h)|.

All of these are stated in XII5 for every 1 ≤ x < m, every m, with no size condition; the only hypothesis is the
existence of the end of length E ≥ 7. [C1–C4 re-test [X5.4], [X5.5], [X5.8(i)] and Ψ ≤ 0 on real ends.]

## 2. Theorem 1

*Proof.* By [X5.2] every pair (p ∈ P, k ∈ Q) has y_p ≠ ⌊b{φ(k)}⌋, so Ψ_{y_p}(φ(k)) ≤ 0 by [X5.3]. Average over p ~ v
and k = k₀ + κ, κ ~ w_T, and expand:

  0 ≥ (1/b)·Σ_{|h|<2b} F(h/b)·e(−h/(2b))·V(h)·U(h).  (1)

The terms h and −h are complex conjugates, so the sum over any symmetric set of h is real.

*Non-resonant h.* Let 1 ≤ |h| ≤ 2m − 1 with M ∤ h. Then ℓ = m/gcd(h, m) is divisible by M (v_M(ℓ) = v_M(m) ≥ 1), and
M ∤ e₀ because e₀ | X and M ∤ x. So M | r, r ≥ M ≥ T, and by [X5.8(i)] |U(h)| ≤ √r/T ≤ √(m/d)/T = ρ. The remaining
non-multiples of M with |h| < 2b are h = ±(2m + 1) (2m is a multiple of M, and 2m + 1 ≡ 1 mod M); for them
|V|, |U| ≤ 1 and F((2m + 1)/b) = F(2 − 1/b) ≤ π²/(24b³). Hence, with [X5.5] and F(0)·|V(0)| = ½,

  |Σ_{M∤h} F(h/b)e(−h/(2b))V(h)U(h)| ≤ ρ·(b/n₂ − ½ − Σ_{h∈Mℤ, h≠0} F(h/b)|V(h)|) + π²/(12b³) ≤ ρ·(b/n₂ − ½) + π²/(12b³).

*Resonant h.* By (1), Σ_{h∈Mℤ} F(h/b)e(−h/(2b))V(h)U(h) ≤ ρ(b/n₂ − ½) + π²/(12b³). This is form (i). For the form in
the statement, fix y and put g(u) = f(bu − y − ½), so ĝ(ξ) = (1/b)F(ξ/b)e(−ξ(y + ½)/b) (compact support; g is smooth and
O(u⁻⁴)). Poisson summation over the lattice (1/M)ℤ gives, for every real φ,

  Σ_{h∈Mℤ} (1/b)·F(h/b)·e(h(φ − (y + ½)/b)) = (1/M)·Σ_{n∈ℤ} g(φ + n/M) = (1/M)·Σ_{n∈ℤ} f(bφ − y − ½ − n·b/M)  (2)

(n ↦ −n). Averaging (2) over (p, κ) gives (1/b)·Σ_{h∈Mℤ} F(h/b)e(−h/(2b))V(h)U(h) on the left. Multiply by M. ∎
[B: identity (2), 300 random (b, M, φ, y), error < 10⁻⁹. C5: both forms of the left side agree on real ends;
C6: the inequality on real ends.]

*Remarks.* (a) M | G is allowed (then Mℤ contains more frequencies; they are all treated exactly). (b) The proof
uses only that every h ∉ Mℤ has r_h ≥ T; so M may be replaced by any divisor of m coprime to x all of whose prime
factors are ≥ T. (c) The same proof applies to **any** window of an arithmetic-progression square segment and any
window of a quadratic cube segment of n², n³ whose digits are pairwise distinct (the middle segments of
`PUSH24/XII/NOTES.md` Lemma M have exactly these forms); only the ends are used here. What that would give for
pairs is in `NOTES.md` §4 (a plan with data, `mid.out`; not proved).

## 3. Prime m

### 3.1 Corollary P1

*Proof.* G = 1, M = m, d = 1, ρ = √m/T, and T ≤ m. The resonant set is {0, ±m, ±2m}. V(0) = U(0) = 1 and F(0) = ½;
|F(2m/b)·V·U| ≤ F(2 − 2/b) ≤ π²(2/b)³/24 = π²/(3b³). So form (i) of Theorem 1 gives

  ½ − 2F(m/b)·|V(m)|·|U(m)| − 2π²/(3b³) ≤ ρ(b/n₂ − ½) + π²/(12b³).

F(m/b) = F(1 − 1/b) = (1 + 1/b + sin(π/b)/π)/4 ≤ (1 + 2/b)/4. n₂ ≥ T/2 gives 2ρ(b/n₂ − ½) ≤ (√m/T)(4b/T − 1). Hence
|V(m)|·|U(m)| ≥ κ(m, T). Finally m·φ(k) ≡ Ω_k = X(km + 1)/m² (mod 1) [X5.1], so
U(m) = e(Ω_{k₀})·Σ_κ w_T(κ)e(κX/m) = e(Ω_{k₀})·D_T(X/m), and m/b = 1 − 1/b with a_i, b_j ∈ ℤ gives
|P(m)| = |n₂⁻¹Σ_{i∈I} e(a_i/b)| =: |P₁|, |Q(m)| = |n₂⁻¹Σ_{j∈J} e(b_j/b)| =: |Q₁|. ∎
[D: on real ends of prime bases, the five resonant terms computed from the definitions equal
½ − 2F(m/b)·E cos 2π(Ω_k + (y_p + ½)/b) + 2F(2m/b)·E cos 4π(Ω_k + (y_p + ½)/b) to 10⁻¹⁰, and the inequality holds.]

So the three resonant frequencies of a prime m combine to E sin²π(Ω_k + (y_p + ½)/b) up to O(1/b): a long end forces
the slow phase Ω_k of the cube and the circle positions y_p/b of the squares to be locked. XII5 (Corollary P′) used
only |U(m)|; the factor |P₁||Q₁| is what closes the classes.

**Monotonicity.** κ(m, T) is increasing in T for T < 8b, and κ(m) := κ(m, t(m)), t(m) = (m/10 − 6)/2, is increasing
in m wherever it is positive (√m/t and 4b/t − 1 are positive and decreasing in m; 3π²/(2b³) decreases; 1/(1 + 2/b)
increases). With E = ⌈m/10⌉ one has T ≥ t(m), so κ(m, T) ≥ κ(m). [J1]

### 3.2 Lemma H (half of a sample)

**Lemma H.** Let θ₀, …, θ_{T−1} be real, S_h = Σ_{j<T} e(hθ_j), and J ⊂ {0, …, T − 1}. Then

  |Σ_{j∈J} e(θ_j)| ≤ (√2/4)·T + ½·|S₁| + (√2/8)·|S₂|.

*Proof.* Let c(t) = (cos 2πt + β)²/(4β) with β = 1/√2. Then c(t) ≥ 0 and c(t) − cos 2πt = (cos 2πt − β)²/(4β) ≥ 0, and
c(t) = √2/4 + ½cos 2πt + (√2/8)cos 4πt (as cos² = ½ + ½cos 4πt and (½ + β²)/(4β) = 1/(4β)). Choose ψ with
Σ_J e(θ_j) = |Σ_J e(θ_j)|·e(ψ). Then |Σ_J e(θ_j)| = Σ_J cos 2π(θ_j − ψ) ≤ Σ_J c(θ_j − ψ) ≤ Σ_{j<T} c(θ_j − ψ)
= (√2/4)T + ½Re(e(−ψ)S₁) + (√2/8)Re(e(−2ψ)S₂). ∎ [E: 503 random and structured samples, the best subsets of three sizes
for 32 directions and random subsets; the bound is never exceeded and is attained to 10⁻⁹ by four equal clusters.]

**Lemma S (the progression's sums).** For a_i = [l + (k_c + i)s]_m and h ≥ 1:
|Σ_{i<T} e(h·a_i/b)| ≤ 1/(2‖hs/m‖) + 2πhT/b. The same holds for b_j = [js]_m.
*Proof.* a_i/b = a_i/m − a_i/(mb) and e(h·a_i/m) = e(h(l + (k_c + i)s)/m). So the sum is
Σ_i e(h(l + (k_c+i)s)/m)·e(−h·a_i/(mb)); replacing the last factor by 1 costs at most Σ_i 2πh·a_i/(mb) ≤ 2πhT/b, and
|Σ_{i<T} e(i·hs/m)| = |sin(πThs/m)/sin(πhs/m)| ≤ 1/(2‖hs/m‖). ∎ [F: 3,000 random (m, s, l, T, h).]

**Corollary V.** If ‖s/m‖ ≥ Λ/T and ‖2s/m‖ ≥ Λ/T, then
|P₁|, |Q₁| ≤ √2/2 + (1 + √2/4)/(2Λ) + π(2 + √2)/b, and |P₁||Q₁| ≤ ν(Λ, b) := the square of that bound.
*Proof.* Lemma H with θ_i = a_i/b, divided by n₂ ≥ T/2: |P₁| ≤ √2/2 + |S₁|/T + (√2/4)|S₂|/T, and by Lemma S
|S_h|/T ≤ 1/(2Λ) + 2πh/b. ∎

### 3.3 Lemma D (the Fejér kernel)

**Lemma D.** Let T ≥ 2 be an integer. (a) If ‖z‖ ≥ 1/T then D_T(z) ≤ ¼. (b) D_T is nonincreasing in ‖z‖ on
[0, 1/T]. (c) If 0 < t ≤ T (t real) and 0 < z ≤ 1/T then D_T(z) ≤ D_t(z) := (sin πtz/(t sin πz))².
*Proof.* (a) |sin πTz| ≤ 1 and T·sin π‖z‖ ≥ 2T‖z‖ ≥ 2. (b) For 0 < z < 1/T the derivative of sin(πTz)/sin(πz) has the
sign of T·cos(πTz)·sin(πz) − sin(πTz)·cos(πz). For πTz < π/2 this is negative because tan(Ty) ≥ T·tan y (convexity
of tan on [0, π/2)); for πTz ≥ π/2 the first term is ≤ 0 and the second is positive. (c) y ↦ sin(y)/y decreases on
(0, π], and πtz ≤ πTz ≤ π. ∎ [G]

### 3.4 Lemma Z (two small residues determine the digit)

**Lemma Z.** Let m be an odd prime, 1 ≤ x ≤ m − 1, h ∈ {1, 2}, hs ≡ σ and X ≡ τ (mod m) with integers σ, τ such that
|σ|³ + h³τ² < m. Then τ = t₀³ for an integer t₀ ≠ 0 and x ≡ t₀ (mod m).
*Proof.* s ≡ x², so (hs)³ ≡ h³X² ≡ h³τ² and m | σ³ − h³τ², whose absolute value is < m: σ³ = h³τ². τ ≠ 0 since m ∤ X.
(σ/h)³ = τ² is an integer, so σ′ = σ/h is an integer (a rational root of Y³ − τ²), σ′ > 0, and σ′³ = τ² forces
3 | v_p(τ) for every prime p: τ = t₀³, σ′ = t₀². Then hs ≡ ht₀², so s ≡ t₀² (h is invertible), and x·s ≡ X ≡ t₀³ gives
x·t₀² ≡ t₀³, x ≡ t₀ (0 < |t₀| ≤ |τ| < m). ∎ [H: every prime m < 4,000, every x, h, with σ, τ the centred residues.]

### 3.5 Lemma X (the digits 1 and m − 1)

**Lemma X.** For b ≥ 9: J(1) = 0, K(1) = 7, J(m − 1) ≤ 1, K(m − 1) = 7.
*Proof.* (K = 7 means: the forced digits for u = 8 are not distinct.) Identities in ℤ[b], m = b − 1:
- b⁵ = m²(b³ + 2b² + 3b + 4) + (5b − 4), 0 ≤ 5b − 4 < m² for b ≥ 7: (1/m)² begins 0, 1, 2, 3, 4;
- b⁴ = m³(b + 3) + (6b² − 8b + 3), and 6b² − 8b + 3 < m³ for b ≥ 8: (1/m)³ begins 0, 0, 1, 3.
  So z₂ = 1, z₃ = 2; forced digits at u = 8: square digits 2–5 = (1, 2, 3, 4), cube digits 3–4 = (1, 3): 1 repeats.
- b⁵(m − 1)² = m²(b⁵ − 2b⁴ − b³ + b + 2) + (3b − 2), 0 < 3b − 2 < m² for b ≥ 5, and
  b⁵ − 2b⁴ − b³ + b + 2 = (b − 3)b⁴ + (b − 1)b³ + 0·b² + 1·b + 2: ((m − 1)/m)² begins m − 2, m, 0, 1, 2;
- b⁵(m − 1)³ = m³(b⁵ − 3b⁴ + 2b² + 3b + 3) + (2b² − 6b + 3), 0 < 2b² − 6b + 3 < m³ for b ≥ 5:
  ((m − 1)/m)³ begins m − 2, 0, 2, 3, 3. So z₂ = z₃ = 0; forced digits at u = 8: square digits 1–5, cube digits 1–4:
  m − 2, 0 and 2 repeat.
- Low end, x = 1: 1/m² ≡ 1 and −1/m³ ≡ 1 (mod b) (m ≡ −1): the two lowest digits are equal, J(1) = 0.
- Low end, x = m − 1 = b − 2: x² ≡ 4 − 4b and m⁻² ≡ 1 + 2b (mod b²), so x²/m² ≡ 4 + 4b (mod b²): the two lowest square
  digits are both 4, J(m − 1) ≤ 1. ∎
[I: the four polynomial identities and the congruence for every b in [9, 200,000] and 2,000 random b ≤ 10¹² (exact
integers; they are polynomial identities of degree ≤ 8); J and K from the C12 definitions
(`lib5.J_exact`, `K_exact`) for every b in [41, 4,000].]

### 3.6 Theorem P for m ≥ B_P

Constants (all at α = 1/10): t(m) = (m/10 − 6)/2; κ(m) = κ(m, t(m)); Λ*(m) := (m − 392)^{1/3}·t(m)/m;
ν(Λ, b) as in Corollary V. **B_P = 14,287,922 is the least m with**

  (C1) κ(m) > ¼, (C2) D_{t(m)}(8/m) < κ(m), (C3) ν(Λ*(m), m + 1) < κ(m).

At m = B_P: κ = 0.58200, D_t(8/m) = 0.57279, Λ* = 12.1326, ν = 0.58200 (C3 is the binding condition). All three
persist for m ≥ B_P: κ increases (§3.1); D_{t(m)}(8/m) = sinc²(8t/m)·(y/sin y)² with y = 8π/m decreases (8t/m =
0.4 − 24/m increases and stays < 1; y/sin y decreases as y ↓ 0); Λ* increases and ν decreases in Λ and in b. [J2]

*Proof of Theorem P for prime m ≥ B_P.* Suppose 1 ≤ x ≤ m − 1 has J(x) ≥ m/10 or K(x) ≥ m/10. Put E = ⌈m/10⌉,
T = ⌊(E − 5)/2⌋ ≥ t(m). Corollary P1 and §3.1: D_T(X/m)·|P₁||Q₁| ≥ κ(m).

1. *τ is tiny.* D_T(X/m) ≥ κ(m) > ¼, so ‖X/m‖ < 1/T by Lemma D(a). Let τ be the centred residue of X mod m;
   τ ≠ 0. If |τ| ≥ 8 then 8/m ≤ ‖X/m‖ < 1/T and Lemma D(b), (c) give D_T(X/m) ≤ D_T(8/m) ≤ D_t(8/m) < κ(m) (C2),
   a contradiction. So 1 ≤ |τ| ≤ 7.
2. *s is small.* Put Λ = Λ*(m). If ‖s/m‖ ≥ Λ/T and ‖2s/m‖ ≥ Λ/T, Corollary V gives |P₁||Q₁| ≤ ν(Λ, b) < κ(m) (C3), a
   contradiction since D_T ≤ 1. So for some h ∈ {1, 2} the centred residue σ of hs has |σ| < Λm/T ≤ Λ*·m/t, hence
   |σ|³ + h³τ² < (m − 392) + 8·49 = m.
3. *The digit.* Lemma Z: τ = t₀³ with |t₀|³ ≤ 7, so t₀ = ±1 and x ∈ {1, m − 1}.
4. Lemma X: J(x) ≤ 1 and K(x) = 7, contradicting an end ≥ m/10. ∎

### 3.7 From ends to conjecture 12

*Proof of the last sentence of Theorem P.* Let n = [a]^u[c]^v be nice in base b = m + 1. By [C12]
u ≤ K(a), v ≤ J(c), u + v = L ≥ (m + 1)/5. Recall J(0) = 0, J(m) ≤ 1, K(m) = 2 (`PUSH24/XII5/PROOF.md` §0).
If a = m: v ≥ L − 2 > m/10, so c ∉ {0, m} and J(c) > m/10 with 1 ≤ c ≤ m − 1. If c = 0: v ≤ 0. If c = m: u ≥ L − 1 > m/10
with 1 ≤ a ≤ m − 1. Otherwise 1 ≤ a, c ≤ m − 1 and max(K(a), J(c)) ≥ L/2 > m/10. Each case contradicts the first
sentence. ∎

## 4. The primes 6,880,923 ≤ m < B_P

**Lemma G1 (classification from P1).** If m ≥ 6,880,923 is prime and 1 ≤ x ≤ m − 1 has an end ≥ m/10, then
x³ ≡ τ (mod m) with 1 ≤ |τ| ≤ 10. (This is Corollary P′ of XII5 at α = 1/10, re-derived.)
*Proof.* As in step 1 of §3.6: κ(6,880,923) = 0.39766 > ¼ and D_{t}(11/m) = 0.32676 < κ at m = 6,880,923; both persist
for larger m (same monotonicity, 11t/m = 0.55 − 33/m < 1). ∎ [J3]

**Computation G2.** For every prime m with 6,880,923 ≤ m < 14,287,922 and every x ∉ {1, m − 1} with
x³ ≡ τ (mod m), 1 ≤ |τ| ≤ 12 (a superset of Lemma G1's list), `gap.py` exhibits a cube digit equal to a square digit
inside the low window (cube positions 0 … E₀ − 1, square positions 0 and 2 … E₀ − 1) and inside the forced high
window for u = E₀ = ⌈m/10⌉. Hence J(x) < m/10 and K(x) < m/10. x ∈ {1, m − 1} is Lemma X.
- Cube roots: for m ≡ 2 (mod 3), x = τ^((2m−1)/3); for m ≡ 1 (mod 3), the Tonelli–Shanks analogue in the 3-Sylow
  subgroup, then × ω, ω² (`lib7.CubeRoots`). `gap.py` does not re-verify the roots; `check.py` K3 runs the same root
  finder on **every** prime of the range, checks x³ ≡ τ for every root and that the number of roots is the one given by
  Euler's criterion (1, or 0/3), and recovers the same number of digits as the gap file.
- The probe is `lib7.probe_fast`: the same tests as `lib5.sieve_low` / `sieve_high` of XII5 (which only report an
  exhibited collision), with the cube residue updated incrementally.
- Result (`gap_6880923_14287922.out`, summarised by `check.py` K1): 458,509 primes, 11,917,354 digits, no digit
  left undecided. The number of cube positions examined for one digit is typically 10–40, about 1.3·√m for
  x = m − 2, and at most 6,762 (m = 6,945,749, x = m − 66,150, x³ ≡ −6).
- Runs 3 and 4 of `gap.py` overlapped for about 10 s and wrote four blocks twice (identical lines);
  `gap_raw_with_duplicates.out` is the raw file, `gap_6880923_14287922.out` the same without the repeated lines
  (`gap_runs.log`).
[K1: the block lines are contiguous over the whole range and the prime count equals an independent sieve's;
K2: 1,200 random primes of the range (150 per million; 30,792 digits) are redone with XII5's own `sieve_low` /
`sieve_high`; K3: as above.]

*Proof of Theorem P for 6,880,923 ≤ m < B_P.* Lemma G1, then G2 and Lemma X. ∎

## 5. G ≥ 2: what the certificate says, and why it does not close the classes

Take m = g·M, M prime, gcd(x², m) = g, G = g. Then g | X and the cube digit obeys **D_k ≡ ⌊Ω_k + ξ_k⌋ (mod g)**,
ξ_k = {φ(k)} (from D = ⌊f + f/m⌋, f = F_x(k) mod m, F_x(k) ≡ Ω_k mod g because g | X·C(k,2)); the square digits obey
y_p ≡ ρ₀ − [wrap], ρ₀ = (A + l) mod g. Writing λ_p = (A + l_p)/b for the unwrapped square position, the inner sum of
Theorem 1 is, up to O(1/m) in the argument of f,

  Σ_n f(Ω_k + λ_p − ρ₀ − ½ − n·g) =: Φ_g(Ω_k + λ_p − ρ₀),

the g-periodisation of f(· − ½): a bump on (0, 1) with ∫₀¹Φ_g = 0.530, and **negative lobes** on the other cosets
(∫₁²Φ₂ = −0.030; ∫₁²Φ_g = −0.015 for g = 3, 4). Theorem 1 says the law π of (Ω_k + λ_p − ρ₀) mod g satisfies
∫Φ_g dπ ≤ (M/b)·ρ·b/n₂. [C7: the identity on real ends with G = g ∈ {2, 3, 4, 5, 9}, error ≤ 2.2/m. C8: the numbers
of this section.]

- For g = 1 the bump is everything (Φ₁ = ½ − 2F cos + …) and the certificate is sharp: §3.
- For g ≥ 2 a law π supported off (0, 1) passes. If the squares are spread over the circle, λ_p fills an interval of
  length 1, so π covers an arc of length 1 + (drift of Ω_k mod g over the window); it fits beside the bump when
  drift ≤ g − 2, and with q clusters when drift ≤ g − 2q: **this is the law N·|τ|/m ≲ g − 2q of `SKETCH.md` §1**.
- But the certificate cannot prove that law sharply, for two reasons that are measured in C8:
  1. *The minorant.* Any f with f ≤ 0 off (−½, ½), f(0) ≤ 1 and F = f̂ ≥ 0 has ∫f ≤ ½ (Poisson on ½ℤ:
     f(0) ≥ Σ_n f(n/2) = 2Σ_k F(2k) ≥ 2F(0)); so the bump vanishes at its ends and the neighbours are negative. A unit
     arc that overlaps the bump by w still has ∫Φ_g dπ ≤ 0 for w ≤ 0.168 (g = 2), 0.142 (g = 3), 0.141 (g = 4).
  2. *The triangular weight in k.* Theorem 1 weights the cube positions by w_T, so a drift of full width
     D = (2T − 1)·|τ|/m ≈ N·|τ|/m is seen through a triangle. With the arc centred in the free region the value stays
     ≤ 0 up to **D₀ = 0.81 (g = 2), 1.93 (g = 3), 2.94 (g = 4)**, against the sharp g − 2 = 0, 1, 2.
  So for q = 1 Theorem 1 gives at best N·|τ|/m ≤ D₀(g) ≈ g − 1.1 (plus the error term). It does not exclude g = 2 with
  |τ| ≤ 10 at N = 3m/40, and for the G3 core (g = 3, τ = ±9) it allows N up to 0.214·m where the truth is m/9.

**Conclusion for G ≥ 2.** The uniform statement that is true and provable by the certificate is the lossy law. The
sharp law needs exact counting instead of a minorant. The counting inequality is §6; its application to digits
(the bookkeeping of "clean rectangles", `NOTES.md` §5) is **not** done here.

## 6. Lemma R (exact counting on a rectangle): proved and tested, not yet applied

**Lemma R.** Let M be an odd prime, Q(t) = α·C(t,2) + βt + γ with integers α, β, γ and M ∤ α, and let s, c be integers
with M ∤ s. Let 1 ≤ T₁, T₂, T₃ ≤ M and t₀, p₀, y₀ ∈ ℤ, and put w₁(t) = (T₁ − |t − t₀|)₊, w₂(p) = (T₂ − |p − p₀|)₊ on ℤ and
w₃(y) = Σ_{y′≡y (mod M)} (T₃ − |y′ − y₀|)₊ on ℤ/M. Then

  | Σ_{t,p} w₁(t)·w₂(p)·w₃(Q(t))·[Q(t) ≡ c + ps (mod M)] − (T₁²/M)·Σ_p w₂(p)·w₃(c + ps) | ≤ √M·T₁·T₂·T₃.

*Proof.* Write e_M(z) = e(z/M). For a triangle of half-width T ≤ M the periodised weight has transform
ŵ(ξ) = Σ_y w(y)e_M(−ξy) = e_M(−ξ·centre)·|Σ_{j<T} e_M(ξj)|², so |ŵ(ξ)| = Σ_{|κ|<T}(T − |κ|)e_M(κξ) ≥ 0 and
(1/M)Σ_{ξ mod M}|ŵ(ξ)| = Σ_{|κ|<T, M|κ}(T − |κ|) = T. Expand [Q ≡ c + ps] = (1/M)Σ_u e_M(u(Q(t) − c − ps)) and
w₃(Q(t)) = (1/M)Σ_r ŵ₃(r)e_M(rQ(t)):

  the count = (1/M²)·Σ_{u,r} ŵ₃(r)·[Σ_t w₁(t)e_M((u + r)Q(t))]·[Σ_p w₂(p)e_M(−u(c + ps))].

The terms with u + r ≡ 0 give T₁²·(1/M)Σ_p w₂(p)·(1/M)Σ_r ŵ₃(r)e_M(r(c + ps)) = (T₁²/M)Σ_p w₂(p)w₃(c + ps). For
a = u + r ≢ 0: t ↦ e_M(aQ(t)) has period M (C(t + M, 2) ≡ C(t, 2) mod M for odd M), so
Σ_t w₁(t)e_M(aQ(t)) = (1/M)Σ_ξ ŵ₁(ξ)·Σ_{t mod M} e_M(aQ(t) + ξt), and the complete sum is a quadratic Gauss sum with
leading coefficient aα/2 ≢ 0, of modulus √M; so the t-sum is at most √M·T₁. The p-sum has modulus
|ŵ₂(us)|. Hence the remaining terms are at most
√M·T₁·[(1/M)Σ_r|ŵ₃(r)|]·[(1/M)Σ_u|ŵ₂(us)|] = √M·T₁·T₃·T₂ (u ↦ us permutes the residues). ∎
[R: 400 random (M, Q, s, c, T₁, T₂, T₃) by brute force.]

So a rectangle (window of cube positions) × (window of square positions) × (arc of digit values) on which both digit
sequences are exact polynomials modulo M contains a collision as soon as
(T₁²/M)·Σ_p w₂(p)w₃(c + ps) > √M·T₁T₂T₃, i.e. T₁T₂·μ > M^{3/2} with μ ∈ [0, 1] the mean height of the arc's triangle at
the square digits. No logarithm and no minorant loss.
