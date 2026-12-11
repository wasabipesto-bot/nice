# C10B: the digit-sum local limit theorem in every integer base b ≥ B₀(d)

Written 2026-12-11 by the program director (not by a prover agent), to be read by an independent checker. Cites
`PROOF.md` in this directory as **D** (Parts I, II; Theorem S_P, Corollary S_P), `../C10S3/PROOF-PRIMES.md` as **SP**,
`../C10S3/PROOF.md` as **S3**, `../C10S3/PROOF-NX.md` as **NX**, `../C10/PROOF.md` as **C10**, `../C10S/PROOF.md` as
**C10S**. Machine checks: `check_allbases.py` (output `check_allbases_out.txt`), sections cited as [§L], [§C].

**Result.** Theorem S_P and Corollary S_P of D hold for **every integer base b ≥ B₀(d)**, not only prime powers, with
the same thresholds B₀(d) and the same statement, except that the number of edge positions D is replaced by

  D_b := D + ⌈λ_b·K₁⌉ − K₁,   λ_b := max_{p prime, p | b} ln b/(v_p(b)·ln p)

(v_p(b) the exponent of p in b). λ_b = 1 exactly when b is a prime power, and then D_b = D and nothing changes;
always 1 ≤ λ_b ≤ log₂ b, with equality on the right exactly when b ≡ 2 (mod 4), e.g. b = 2p.

## 0. Notation and statements

Everything is as in D II.0: the input W(d; a, e, c, f) (with g = 2e + f ≥ 10, f ≥ e, f ≥ d, e + f ≥ 8), the parameters
m₀, K₁, K₂, τ₁, Y, c₁, D as functions of (d, a, e, c, f, A, a′, κ₀), x₀(g), B₀ := max(e^{x₀(g)}, 2^{2a+c+4}, e^{40}),
L := log₂ b. New:

  D_b := D + ⌈λ_bK₁⌉ − K₁,   W_low,b := 2D_b + (K₁ + 2)·⌈c₁L⌉.

Since λ_b ≥ 1 and K₁ is an integer, ⌈λ_bK₁⌉ ≥ K₁, so **D_b ≥ D**, and D_b ≥ ⌈λ_bK₁⌉ because D ≥ K₁.

**Theorem S_P^b (interval form, every base).** Assume W(d; a, e, c, f). Let b ≥ B₀ be an integer. Let P, ℓ, a′, I, M, w, κ₀,
(S), A, s_P, ν_I, R_P be as in Theorem S_P of D, with W_low,b ≤ w ≤ b^A in place of W_low ≤ w ≤ b^A. Then conclusions
(i), (ii), (iii) of Theorem S_P hold with D_b in place of D throughout (in N = w − 2D_b, X = D_b(b − 1),
λ = (C + 1)D_b/√w).

**Corollary S_P^b (all 0 ≤ n < m, fixed base, every base).** Let d ≥ 2, (a, e, c, f) = (a_d, e_d, c_d, f_d) from Table I
of D, b ≥ B₀(d) an integer, and P, ℓ, a′ (ℓ ≤ b^{a′}, a′ ≤ log₂ b), H, m ≥ (dH)², w (the number of base-b digits of P(m)),
A = max(1, log_b w), C, s as in Corollary S_P of D; D_b := D_b(A) with κ₀ = 1. Assume (α) w ≥ b, or (β)
W_low,b(1, b) ≤ w < b and (C + 1)D_b(1)/√w ≤ 10^{−3}. Then #{0 ≤ n < m : s_b(P(n)) = s} = 0 if R_P(s) = 0, and otherwise

  #{0 ≤ n < m : s_b(P(n)) = s} = m·(b − 1)·ν_m(s)·U_w(s)·(1 + ϑ),  (b − 1)ν_m(s) = R_P(s)(1 + η),
  |ϑ| ≤ 25(C + 1)D_b/√w + 0.43·w^{−1/3} + 1.48·b^{−1/2}·w^{−0.0465},  |η| ≤ (b − 1)/m.

For w ≥ b: D_b ≤ D + (λ_b − 1)K₁ + 1 ≤ (1.9g + 6.7)·ln w + 1.645·g·(ln w)² (§3). For fixed b and P, ϑ → 0 and η → 0 as
m → ∞.

**Numbers at d = 3, a′ = 0, κ₀ = 1, A = 1** (K₁ = 61, D = 228): D_b = 167 + ⌈61λ_b⌉. Prime powers: 228. b = 10ʲ:
λ_b = log₂ 10 = 3.3219…, D_b = 370. In the worst family, b ≡ 2 (mod 4), λ_b = log₂ b and D_b = 167 + ⌈61·log₂ b⌉ grows with the base: 83,440 at
b = e^{946.23} (L = 1365.12), 83,439 at the exact threshold.

## 1. Lemma 6.3^b (the dichotomy for a general base)

Call a rational **b-smooth** if every prime dividing its reduced denominator divides b (denominator 1 included).

**Lemma 6.3^b.** Let b ≥ 3 be an integer, K ≥ 0 an integer, r a rational with reduced denominator q ≤ b^K,
J ∈ {0, …, b − 2}, x_J := J/(b − 1), y := r − x_J.
(a) bⁱr − x_J ≡ bⁱy (mod 1) for every integer i ≥ 0; den(y) divides q(b − 1), so den(y) ≤ b^K(b − 1) < b^{K+1}.
(b) If y is b-smooth, then den(y) divides q, and bⁱr ≡ x_J (mod 1) for every integer i ≥ λ_bK.
(c) If y is not b-smooth, ‖bⁱr − x_J‖ ≥ 1/den(y) > b^{−K−1} for every i ≥ 0, and for every 0 < τ ≤ 1/(b + 1), among any
K + 2 consecutive integers i ≥ 0 there is one with ‖bⁱr − x_J‖ ≥ τ.
(d) y is b-smooth for at most one J; such a J (called J*) exists if and only if (b − 1)r is b-smooth.

*Proof.* (a) (bⁱ − 1)x_J = J(bⁱ − 1)/(b − 1) ∈ ℤ, so bⁱr − x_J = bⁱy + (bⁱ − 1)x_J ≡ bⁱy. With r = u/q,
y = (u(b − 1) − Jq)/(q(b − 1)).

(b) Let δ := den(y). By (a), δ | q(b − 1). Every prime of δ divides b, and gcd(b, b − 1) = 1, so gcd(δ, b − 1) = 1 and
δ | q; hence δ ≤ b^K. Let p | b and v := v_p(δ). Then p^v ≤ δ ≤ b^K, so v ≤ K·ln b/ln p. For an integer i ≥ λ_bK,
v_p(bⁱ) = i·v_p(b) ≥ λ_bK·v_p(b) ≥ (ln b/(v_p(b) ln p))·K·v_p(b) = K ln b/ln p ≥ v. This holds for every prime p of δ
(all of them divide b), so δ | bⁱ, bⁱy ∈ ℤ, and by (a) bⁱr − x_J ∈ ℤ.

(c) Write δ = den(y) = s·q₀ with s b-smooth and gcd(q₀, b) = 1; y not b-smooth means q₀ ≥ 2. For i ≥ 0,
den(bⁱy) = δ/gcd(δ, bⁱ), and gcd(δ, bⁱ) divides s (it is b-smooth and divides δ = s·q₀ with gcd(q₀, b) = 1), so
den(bⁱy) is a multiple of q₀ ≥ 2: bⁱy ∉ ℤ. A non-integer rational z has ‖z‖ ≥ 1/den(z), and den(bⁱy) | δ, so
‖bⁱy‖ ≥ 1/δ > b^{−K−1} by (a). With (a), ‖bⁱr − x_J‖ = ‖bⁱy‖. The recurrence is the argument of SP Lemma 6.3ᵖ(c)
word for word (it uses only this lower bound, valid for every i ≥ 0, and τ ≤ 1/(b + 1)): for real z with ‖z‖ < τ,
write z = m + η, m ∈ ℤ, |η| = ‖z‖; then |bη| < bτ ≤ b/(b + 1) < 1; if |bη| ≤ 1/2, ‖bz‖ = b‖z‖; if 1/2 < |bη| < 1,
‖bz‖ = 1 − b|η| > 1 − bτ ≥ τ. So ‖z‖ < τ and ‖bz‖ < τ imply ‖bz‖ = b‖z‖. If ‖bⁱy‖ < τ at the K + 2 indices
i, …, i + K + 1, then ‖b^{i+K+1}y‖ = b^{K+1}‖bⁱy‖ ≥ b^{K+1}/δ > 1, contradicting ‖·‖ ≤ 1/2.

(d) If y_J and y_{J′} are b-smooth, so is y_J − y_{J′} = (J′ − J)/(b − 1) (the denominator of a difference divides the
least common multiple of the denominators). Its reduced denominator divides b − 1, which is coprime to b; being
b-smooth it is 1, so (J′ − J)/(b − 1) ∈ ℤ and J = J′ (|J − J′| < b − 1). If y_J is b-smooth then
(b − 1)r = J + (b − 1)y_J is b-smooth. Conversely let (b − 1)r = t/σ in lowest terms with σ b-smooth. gcd(σ, b − 1) = 1,
so σ is invertible modulo b − 1 and some J ∈ {0, …, b − 2} has σJ ≡ t (mod b − 1); then
y_J = (t − σJ)/(σ(b − 1)) = (an integer)/σ is b-smooth. ∎

[§L: brute force over every reduced r with q ≤ b^K and every J at (b, K) = (6, 1…3), (10, 1), (10, 2), (12, 1), (12, 2),
(14, 1), (15, 1), (18, 1), (20, 1), (21, 1), (24, 1), (30, 1), (36, 1), (8, 2), (9, 2), and on every third to eleventh
denominator at (15, 2), (72, 1), (100, 1), (210, 1): (a); (b) with the exact stabilisation index, which never exceeds
⌈λ_bK⌉ and equals it at (36, 1), (8, 2), (9, 2); (c) at every index up to 3K + 11 with the extreme τ = 1/(b + 1), longest
run below τ at most K (K + 1 allowed); (d). 600,000 pairs (r, J).]

*Against SP Lemma 6.3ᵖ.* For b = pʲ: b-smooth = p-adic, λ_b = ln b/(j ln p) = 1, and (b) gives i ≥ K (SP has i ≥ K + 1).
The only loss for a composite base is the index in (b): λ_bK instead of K. The bound is sharp in order: for b = 2p
(p an odd prime) and r = 1/2^v with 2^v ≤ b^K < 2^{v+1}, y₀ = r is b-smooth and bⁱr ∈ ℤ only from i = v = ⌊K log₂ b⌋.

## 2. Proof of Theorem S_P^b

The proof of Theorem S_P in D (II.1–II.6) is repeated with D_b for D and Lemma 6.3^b for SP Lemma 6.3ᵖ. Three things
have to be checked: that no other step uses a prime power; that every inequality in which D occurs holds for D_b; and
the one place where the stabilisation index enters.

**2.1 Where "b = pʲ" is used in D, SP, S3, NX.** Only in SP Lemma 6.3ᵖ, hence only in step 7.2 of the comparison.
Item by item (D II.1's table): C10 Lemma 2.1 (any base); S3 §2 with D's Lemma 2.0^P and the exact inversion (b ≡ 1 mod
b − 1, orthogonality of e(J·/(b − 1)): any integer b ≥ 2); SP Lemmas 3.1ᵖ, 3.2ᵖ (stated for every integer b ≥ 5,
resp. ≥ 64; the envelope sum G_* ≤ ln b + 3.33 has an even and an odd case and no other); S3 Lemma 3.3* (φ₁ only);
S3 Lemma 5.1* (digits of h and spacing of rationals: SP §1, "any integer b ≥ 2"); S3 Lemma 6.4 (any b); C10S (τ) (a
statement about the real number b ≥ 128); S3 Lemma U*, 8.2 and SP §2.4 (every integer b ≥ 64); D's Lemma ν^P,
Lemma 4.6^P (b ≥ 2), Lemma m₀(P) (no base); D II.4 ((K), L ≥ 2a + c + 4, ln b ≥ 40: real conditions on b). SP's
definition of B₀ is a real inequality. So Theorem S_P^b needs only: b an integer, b ≥ B₀.

**2.2 The inequalities with D.** D occurs in D II.4 items 4, 5, 6, in 7.2^P, and in II.6. Each holds for every
D′ ≥ D provided w ≥ W′ := 2D′ + (K₁ + 2)⌈c₁L⌉; take D′ = D_b:
- item 4: p₀ = 2K₁ − 1 ≤ D ≤ D_b, s₀ ≤ K₂ ≤ D_b, p₀ + s₀ ≤ 2D_b ≤ W_low,b ≤ w;
- item 5: D_b − K₁ − K₂ ≥ D − K₁ − K₂ ≥ 7 gives the kernel separation D_b ≥ K₁ + K₂ + 2, (τ): D_b ≥ K₂ + 4, and
  D_b ≥ K₁ + 1;
- item 6: D_b − K₂ ≥ D − K₂ ≥ A + Y + log_b 2π;
- 7.2^P: the middle is 𝓜 = [D_b, w − D_b), M′ = w − 2D_b ≥ (K₁ + 2)⌈c₁L⌉ (the same lower bound as in D, by the
  definition of W_low,b); for i ∈ 𝓜, |bⁱ(α − r)| ≤ b^{w−D_b−1}·b^{K₂−w} = b^{K₂−D_b−1}; ‖b^{D_b}(α − x_J)‖ ≥ b^{−K₁−1} −
  b^{D_b+K₂−w} ≥ b^{−K₁−1}/2 because w − D_b ≥ D_b ≥ K₁ + K₂ + 2; the three bounds 2πw·b^{K₂−D_b} ≤ b^{−Y} (item 6),
  ρ^{N_ρ} ≤ b^{−Y} (N_ρ = ⌊M′/(K₁ + 2)⌋ ≥ ⌈c₁L⌉), b^{K₁+2−M′} ≤ b^{−Y} (M′ ≥ (K₁ + 2)·17Y) are as in D; E_big and E_small
  do not contain D;
- II.6 (i): S3 Lemma 8.2 with E′ = 2D_b (it is stated for every E′ ≥ 1) and N = M′ = w − 2D_b ≥ 64;
- II.6 (ii): the computation of D uses only D ≥ 60 and λ = (C + 1)D/√w ≤ 10^{−3} (through w ≥ 10⁶D², 2D/w ≤ 2/(10⁶D),
  D²/w ≤ 10^{−3}λ); with D_b ≥ D ≥ 60 and λ := (C + 1)D_b/√w ≤ 10^{−3} it is the same computation;
- II.6 (iii): D_b ≥ D ≥ κ₀ + a′ + 6d and w ≥ 10⁶D_b², so w − κ₀ − a′ ≥ w − D_b ≥ 10⁶D_b ≥ 6·10⁶d as in D.

**2.3 The stabilisation index.** In 7.2^P, for h ∈ 𝓗_big Lemma 4.6^P gives a rational r of denominator ≤ b^{K₁}. Apply
Lemma 6.3^b with K := K₁ (an integer ≥ 1):
- *Model terms with y_J not b-smooth:* part (c) at the index i = D_b (any index ≥ 0 is allowed), as above.
- *Case J* exists* (part (d)): for i ∈ 𝓜, i ≥ D_b ≥ ⌈λ_bK₁⌉ ≥ λ_bK₁, so by (a) and (b) bⁱα − x_{J*} ≡ bⁱ(α − r) =: uᵢ
  (mod 1) with |uᵢ| ≤ b^{K₂−D_b−1}; the telescoping of D 7.2^P (S3 §7.2) then gives |Mid − μ_{J*}^{M′}Mid_{J*}| ≤ 2πw·b^{K₂−D_b}.
  **This is the only place where D_b ≥ λ_bK₁ is needed.**
- *Case no J*:* the J nearest to θ has y_J not b-smooth; part (c) with τ = 0.84/b ≤ 1/(b + 1), (τ), and SP Lemma 3.2ᵖ
  give |Mid| ≤ ρ^{N_ρ} as in D.
For J ≠ J* in the first case, y_J is not b-smooth by (d), so the first bullet covers them. Hence
|Mid − Σ_J μ_J^{M′}Mid_J| ≤ η′ with the same η′ (D_b for D), and Proposition 7.3^P holds: sup_θ|χ − χ_mod| ≤ 2b^{−1.2A−3/2}.
The rest of the proof of Theorem S_P (II.6) is unchanged by 2.2. ∎

## 3. Proof of Corollary S_P^b

As in D II.7: Lemma m₀(P) gives 0 ≤ P(n) ≤ P(m) < b^w on {0, …, m − 1} and on {1, …, m}, and (S) with M = m, κ₀ = 1.
Apply Theorem S_P^b with A := max(1, log_b w). It remains to check W_low,b(A, b) ≤ w ≤ b^A and λ ≤ 10^{−3}.

*Case (β)* (w < b, A = 1): both are hypotheses; the third error term is as in D.

*Case (α)* (w ≥ b, A = log_b w). Put x := ln w ≥ ln b ≥ x₀(g) ≥ 151. From D II.7 (same hypotheses): D ≤ (1.9g + 6.7)x ≤
2.57g·x, K₁ + 2 ≤ 1.14g·x, c₁L + 1 ≤ 48.4x², g ≤ x/15. New: λ_b ≤ log₂ b = ln b/ln 2 ≤ 1.4427x (v_p(b) ≥ 1 and p ≥ 2), and
⌈λ_bK₁⌉ − K₁ ≤ (λ_b − 1)K₁ + 1 ≤ λ_bK₁ (K₁ ≥ 1), so
- D_b ≤ D + λ_bK₁ ≤ (1.9g + 6.7)x + 1.4427x·1.14g·x ≤ (1.9g + 6.7)x + 1.645g·x² (1.4427·1.14 = 1.64468);
  and ≤ 2.57g·x + 1.645g·x² ≤ 1.663g·x² (2.57/151 = 0.01702) ≤ 0.111x³ (1.663/15 = 0.11087).
- λ = (C + 1)D_b/√w ≤ (0.33√x + 1)·0.111x³·e^{−x/2}. Its logarithmic derivative is
  0.165/(√x(0.33√x + 1)) + 3/x − 1/2 ≤ 1/(2x) + 3/x − 1/2 = 7/(2x) − 1/2 < 0 for x > 7, so on x ≥ 151 it is at most its
  value at 151: 5.0551·0.111·3,442,951·e^{−75.5} ≤ 1.94·10⁶·1.63·10^{−33} < 10^{−26}. So λ ≤ 10^{−3}.
- W_low,b = 2D_b + (K₁ + 2)⌈c₁L⌉ ≤ 0.222x³ + 1.14g·x·48.4x² ≤ 0.222x³ + 55.2g·x³ ≤ 0.0015x⁴ + 3.68x⁴ ≤ 4x⁴ ≤ e^x = w
  (0.222/151 = 0.00147; 55.2/15 = 3.68; x − ln 4 − 4 ln x is increasing for x > 4 and positive at 151: 151 − 21.46).
The error bound and its limit are as in D. For fixed b, λ_b is a constant and D_b ≤ D + (λ_b − 1)K₁ + 1 = O_b(ln w),
as D and K₁ are O(ln w); the bound with (ln w)² above is the one that is uniform in b. Either way
25(C + 1)D_b/√w ≤ 25(0.33√x + 1)·0.111x³e^{−x/2} → 0. ∎

[§C: the exact parameters on a grid (d = 2…6; ln b from x₀(g_d) to 10⁷; A from 1 to 10⁶ with w = b^A; a′ ∈ {0, 1, 7, ⌊L⌋};
λ_b ∈ {1, 2, L/3, L}): D_b/((1.9g + 6.7)x + 1.645g·x²) ≤ 0.159, ln(λ/10^{−3}) ≤ −56, ln(W_low,b/w) ≤ −134.]

## 4. What this is and is not

- With D's Part I, the Corollary is: for every d ≥ 2, every P ∈ ℤ[X] of degree d with positive leading coefficient and
  P ≥ 0 on ℕ, and **every integer base b ≥ B₀(d)** (e^{151.38}, e^{946.23}, e^{5650.73} for d = 2, 3, 4), the number of
  0 ≤ n < m with s_b(P(n)) = s is m·R_P(s)·U_w(s)·(1 + o(1)) in the central window, as m → ∞.
- The price of a composite base is in the error term (and in W_low,b) only: D_b/D ≤ 1 + ((λ_b − 1)K₁ + 1)/D; at d = 3,
  A = 1, a′ = 0 that is 1 + (61(λ_b − 1) + 1)/228 ≤ 0.268·λ_b + 0.74.
- Not covered, as before: bases below B₀(d); the tails; integer-valued polynomials with rational coefficients.
- Readers (as of 2026-12-11 06:07 UTC): its author, and one independent checker that saw only the proofs (no error found; three
  wording slips, repaired here; the first version is `PROOF-ALLBASES-v1.md`). Lemma 6.3^b was brute-forced by two
  independent programs (the author's, 600,000 pairs; the checker's, up to 37 million pairs per base, bases up to
  2310), with no violation; the checker's exact least index is max_p ⌈⌊K·log_p b⌋/v_p(b)⌉ ≤ ⌈λ_bK⌉. No outside referee.

## 5. What is cited

D (Theorem S_P and its proof, II.1–II.7, Lemmas 2.0^P, ν^P, 4.6^P, m₀(P)); SP Lemma 6.3ᵖ (the recurrence argument of
its part (c), reproduced), Lemmas 3.1ᵖ, 3.2ᵖ, §1, §2.4; S3 Lemmas 3.3*, 5.1*, 6.4, U*, 8.2, §7.2; C10 Lemma 2.1;
C10S (τ). Standard: unique factorisation; gcd(b, b − 1) = 1.
