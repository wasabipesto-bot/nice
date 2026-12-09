# Theorem S₃ˣ: the local limit theorem for the digit sum of n³ over an interval (all n ≤ m)

Written 2026-12-09 (started 06:11 UTC, this text 06:14 UTC). Cites `PROOF.md` as **S3**, `PROOF-PRIMES.md` as **SP**,
`../C10/PROOF.md` as **C10**, `../C10S/PROOF.md` as **C10S**, by section and lemma number. Machine checks: `check_nx.py`
(`timeout 300 nice -n 19 python3 -I -u check_nx.py`, output `check_nx_out.txt`, exit 0, 20 s), sections cited as [§x].

**Revision of 2026-12-09 06:22 UTC** (the director, after an independent checker; the prover's text is `PROOF-NX-v1.md`): two
cosmetic corrections (item 5 of §3; point 4 of §5). No statement changed. Readers of this file: the director
(line by line) and one independent checker with experiments ("no error found"); no outside referee for this
file (its route was the outside referee's own suggestion).

**Result.** **Proved.** The suggested route works as stated, with no change of D, W_low or any constant of the
conclusion: padding to w digits leaves §2 of S3 exact; the transfer lemma loses a factor b^{κ₀} in V (κ₀ = 1 for
[1, m], κ₀ = 4 for a sub-interval of relative length ≥ 1/b), which costs κ₀ units in K₂ and in s₀; D, defined in
S3, already has slack for κ₀ ≤ 10 (with equality D = K₁ + K₂ + κ₀ + 2 at A = 1, κ₀ = 10).

## 0. Statements

Notation of S3 §0 and SP §0 (digit_i, s₃, R(s), U_N, c_N, σ_N, ε_U*, the parameters a, m₀, K₁, K₂, D, c₁ of A, W_low(A, b),
B₀ = 2^{15598.648…}, L = log₂ b). For integers 0 ≤ m₁ < m₂ put I := {m₁ + 1, …, m₂}, M := m₂ − m₁, and

  w := the number of base-b digits of m₂³ (so b^{w−1} ≤ m₂³ < b^w),

s₃(n) := Σ_{i<w} digit_i(n³) (= the base-b digit sum of n³: every n ∈ I has n³ ≤ m₂³ < b^w, and the positions
i < w above the top digit of n³ are zeros), n uniform on I, ν_I(s) := P_{n∈I}(n³ ≡ s mod b − 1).
For I = {1, …, m} (m₁ = 0, m₂ = m) write ν_m. **Choice:** n ∈ {1, …, m}.

**Theorem S₃ˣ.** Let p be prime, b = pʲ ≥ B₀, A ≥ 1, κ₀ ∈ {1, …, 10} an integer, I as above with

  M³ ≥ b^{w−κ₀}                                                                                     (S)

and W_low(A, b) ≤ w ≤ b^A. Then Theorem S₃ᵖ (SP §0: the general form, (ii) and (iii)) holds verbatim for n uniform on
I, with ν_I in place of ν, and in (iii) with the bracket (b − 1)ν_I(s) ∈ [R(s)(1 − η_I), R(s)(1 + η_I)],
η_I := (b − 1)/M < b^{1−(w−κ₀)/3}. In particular, with N := w − 2D, X := D(b − 1), y₀, u, ν₊, ν₋, ε_U as in S3 §0: if
e^{−ν₋} > ε_U e^u,

  |P_{n∈I}(s₃(n) = s) − (b − 1)ν_I(s)U_w(s)| ≤ ε(b, w, s)·(b − 1)ν_I(s)U_w(s) + 2b^{−1.2A−3/2},

and if |s − c_w| ≤ C·b√w, 0 ≤ C ≤ 0.33√(ln w), λ := (C + 1)D/√w ≤ 10⁻³, then P(s₃ = s) = 0 for s not a cube residue
mod b − 1, and otherwise P_{n∈I}(s₃(n) = s) = (b − 1)ν_I(s)U_w(s)(1 + ϑ) with
|ϑ| ≤ 25λ + 0.43w^{−1/3} + 1.48·b^{−1.2A−1/2}w^{1.1535} (≤ … + 1.48b^{−1/2}).

(S) holds with **κ₀ = 1 for I = {1, …, m}** (M³ = m³ ≥ b^{w−1}) and with **κ₀ = 4 whenever M ≥ m₂/b**
(M³ ≥ m₂³b^{−3} ≥ b^{w−4}) [§2: exact integers, 3240 cases, m₂ at both ends of every length class].

**Corollary Fˣ (all n ≤ m, fixed base).** Let b = pʲ ≥ B₀, m ≥ 1, w := the number of base-b digits of m³,
A := max(1, log_b w), D := D(A) (D = 1874 if w ≤ b, D ≤ 563·log_b w + 1563 if w ≥ b), 0 ≤ C ≤ 0.33√(ln w),
|s − w(b − 1)/2| ≤ C·b√w. Assume (α) w ≥ b, or (β) W_low(1, b) ≤ w < b and 1874(C + 1)/√w ≤ 10⁻³. Then
#{n ≤ m : s₃(n) = s} = 0 if s is not a cube residue mod b − 1, and otherwise

  #{1 ≤ n ≤ m : s₃(n) = s} = m·(b − 1)·ν_m(s)·U_w(s)·(1 + ϑ),
  |ϑ| ≤ 25(C + 1)D/√w + 0.43·w^{−1/3} + 1.48·b^{−1/2}·w^{−0.0465},

  (b − 1)ν_m(s) = R(s)(1 + η),  |η| ≤ (b − 1)/m < b^{(4−w)/3}.

For fixed b, ϑ → 0 and η → 0 as m → ∞ (w ≥ 3 log_b m), uniformly in C in the range. The same holds for
I = {m₁ + 1, …, m₂} with M ≥ m₂/b (w from m₂³), with M for m and |η| ≤ (b − 1)/M < b^{(7−w)/3}.

*Proof of the Corollary.* SP §4's deduction of Corollary F from Theorem S₃ᵖ uses only the hypotheses
W_low(A, b) ≤ w ≤ b^A, λ ≤ 10⁻³ and the conclusions (ii), (iii) (its steps (1)–(4) concern D, W_low, λ and the
exponent 1.1535 − 1.2 = −0.0465, all unchanged here); Theorem S₃ˣ has the same hypotheses on w and the same
conclusions, so the deduction applies verbatim with κ₀ = 1. Multiply by #I = m. The bound on η is (iii)'s bracket. ∎

## 1. What is used unchanged (and why the hypotheses hold)

- **S3 Lemma 2.0** (s₃ ≡ n³ mod b − 1): n³ = Σ_{i<w} digit_i(n³)bⁱ for every n ∈ I (n³ < b^w); leading zeros
  contribute 0 to both sides. Nothing uses digit_{w−1}(n³) ≠ 0.
- **C10 Lemma 2.1**: arbitrary local functions on all N ∈ [0, b^w); the padded string of n³ is such an N.
- **S3 §2** (χ, F_J, χ_J, Lemma 2.2, (2.1)), with Z(h) := E_{n∈I} e(αn³) and Σ^edge(n) the sum of the padded digits
  at positions 𝓔 = [0, D) ∪ [w − D, w): the proofs use only n³ < b^w (so F(n³) = e(θs₃(n)) and F_J(n³) =
  μ_J^{M′}e((θ − x_J)Σ^edge(n))e(Jn³/(b − 1))), Lemma 2.0, (bⁱ − 1)x_J ∈ ℤ, the 1-periodicity of μ and the orthogonality
  of e(J·/(b − 1)). The law of n is arbitrary in all of these. [§1: χ = Σ_h F̂_θZ, χ_J = Σ_h F̂_{θ,J}Z for every J, and
  Lemma 2.2 for every s ∈ [0, w(b − 1)], exactly (error ≤ 4.5·10⁻¹³) at b = 7, 8, 5 for I = {1..20}, {1..11}, {1..19},
  {7..20}, with D = 1, 2; in each case 7–14 of the cubes are padded.]
- **SP Lemmas 3.1ᵖ, 3.2ᵖ, 6.3ᵖ, S3 Lemmas 3.3*, 5.1*, 6.4, U*, 8.2**: statements about φ₁, rationals, digits of
  h and U_N; Z does not occur.
- **SP §2.5** (the standing hypotheses) except the four lines on V, s₀, p_T + s_T and the kernel separation, replaced
  in §3.

## 2. The transfer lemma for an interval

**Lemma 4.6ˣ.** Let b ≥ 2, w ≥ 1, 0 ≤ m₁ < m₂, M = m₂ − m₁, κ₀ ≥ 0 real with M³ ≥ b^{w−κ₀}, T ≥ 1, h ∈ [0, b^w),
α = h/b^w. If |Z(h)| ≥ 1/T, Z(h) = E_{n∈I}e(αn³), there is a rational r with denominator ≤ Q_T := 2²⁴⁰T⁷⁸ and
|α − r| ≤ V^x_T·b^{−w}, **V^x_T := 2⁷¹¹T²³²b^{κ₀}**. So h ∈ 𝒜(w, Q_T, V^x_T).

*Proof.* With n = m₁ + 1 + t, 0 ≤ t < M: αn³ = P(t) := αt³ + 3α(m₁ + 1)t² + 3α(m₁ + 1)²t + α(m₁ + 1)³, a real cubic
with γ₃ = α, and |Σ_{0≤t<M}e(P(t))| = M|Z(h)| ≥ M/T. C10 Proposition 4.5 (any real coefficients, any integer M ≥ 1)
with δ = 1/T ∈ (0, 1]: some integer 1 ≤ Q ≤ 2²⁴⁰T⁷⁸ has ‖Qα‖ ≤ 2⁷¹¹T²³²M^{−3} ≤ 2⁷¹¹T²³²b^{κ₀−w}. With a the integer
nearest Qα and r := a/Q: |α − r| = ‖Qα‖/Q ≤ ‖Qα‖. ∎

*Against S3 Lemma 4.6.* S3 had M_w³ ≥ b^w/8 (𝓘_w has length ≥ b^{w/3}/2), hence 2⁷¹⁴T²³²; here the length is only
≥ b^{(w−κ₀)/3}: V gains the factor b^{κ₀}/8. Q_T is unchanged. Extreme case of (S): m₂ the least integer with m₂³ ≥
b^{w−1} (exact Newton cube root, [§2]) and, for κ₀ = 4, M = ⌈m₂/b⌉.

## 3. The changed standing hypotheses and the comparison

Put **K₂ˣ := K₂ + κ₀ = 232m₀ + 1 + κ₀**, s₀ˣ := ⌈log_b(2V^x_{T₀} + 1)⌉, T₀ = b^{m₀}. With L ≥ log₂ B₀ > 15598.64
(SP §2.5), each inequality in the form used, then its extreme point:

1. V^x_{T₀} = 2⁷¹¹b^{232m₀+κ₀} ≤ b^{K₂ˣ} ⟺ 711 ≤ L. Q_{T₀} ≤ b^{K₁} unchanged (240 ≤ L).
2. s₀ˣ ≤ 232m₀ + κ₀ + 1: 2V + 1 ≤ 3V ≤ 4V (V ≥ 1), so log_b(2V + 1) ≤ 713/L + 232m₀ + κ₀ with 0 < 713/L ≤ 1, and
   232m₀ + κ₀ is an integer. p₀ = 156m₀ + 1 (SP §2.5, unchanged).
3. s₀ˣ ≤ D: D − (232m₀ + κ₀ + 1) = 79m₀ + 3a + 4 − κ₀ ≥ 474 + 3 + 4 − 10 > 0 (extreme A = 1, m₀ = 6, a = 1, κ₀ = 10).
   p₀ + s₀ˣ ≤ 388m₀ + κ₀ + 2 ≤ 2D: 2D − 388m₀ − κ₀ − 2 = 234m₀ + 6a + 8 − κ₀ > 0. So the edge envelope satisfies
   S3 Lemma 5.1*(a) (prefix positions 0..p₀ − 1 ⊂ [0, D), suffix positions [w − s₀ˣ, w) ⊂ [w − D, w)).
4. For every T ≥ 1: p_T + s_T^x ≤ (481/L + 156 log_b T + 1) + (713/L + κ₀ + 232 log_b T + 1) ≤ 3 + κ₀ + 388 log_b T
   (1194 ≤ L).
5. **Kernel separation** D ≥ K₁ + K₂ˣ + 2 ⟺ κ₀ ≤ D − K₁ − K₂ − 2 = 3a + m₀ + 1; the right side is ≥ 3 + 6 + 1 = 10,
   with **equality at A = 1** (a = 1, m₀ = 6): the extreme of this sufficient condition, and why κ₀ ≤ 10 is assumed
   (its only use, b^{D+K₂ˣ−w} ≤ b^{−K₁−2}, needs just w ≥ D + K₁ + K₂ˣ + 2, so a larger κ₀ could be allowed).
6. **(τ)**: D ≥ K₂ˣ + 4 ⟺ κ₀ ≤ K₁ + 3a + m₀ − 1 (≥ 477). D ≥ K₁ + 1 unchanged.
   [§P: items 1–6 over A ∈ {1, …, 10⁹}, L ∈ {log₂ B₀, …, 10⁹}, κ₀ = 1, …, 10; least margin of item 5 is 0.]

**7.1ˣ (small sums).** S3 §7.1 with Lemma 4.6ˣ at T = T_{j+1} and item 4: G^{p+s} ≤ G^{3+κ₀}T_{j+1}^κ (κ ≤ 1/3 by (K)),
so Σ_j ≤ 13.62·b·G^{3+κ₀}·b^{−2m₀/3} =: E_smallˣ (4·2^{1/3}/(1 − 2^{−2/3}) = 13.6193… ≤ 13.62, rounded up). With
G ≤ b^{1/1164} and 2m₀/3 ≥ 1.2A + 8/3: E_smallˣ ≤ 13.62·b^{1 + (3+κ₀)/1164 − 1.2A − 8/3}, and
1 + 13/1164 − 8/3 = −1.655499… ≤ −1.6554 (rounded up: safe for an upper bound of the exponent); log_b 13.62 ≤ 3.77/15598 ≤
0.0003, so E_smallˣ ≤ b^{−1.2A−1.655} ≤ b^{−1.2A−3/2}. Extreme: κ₀ = 10, b = B₀, m₀ = 1.8A + 4 exactly. [§P: margin 0.155.]

**7.2ˣ (large sums).** S3 §7.2 with K₂ˣ for K₂: h ∈ 𝓗_big gives r with denominator ≤ b^{K₁} and |α − r| ≤ b^{K₂ˣ−w}, so
|bⁱ(α − r)| ≤ b^{K₂ˣ−D−1} for i ∈ 𝓜.
- *Non-p-adic model terms:* ‖b^D(α − x_J)‖ ≥ b^{−K₁−1} − b^{D+K₂ˣ−w} ≥ b^{−K₁−1} − b^{−K₁−2} ≥ b^{−K₁−1}/2, using
  w − D ≥ D ≥ K₁ + K₂ˣ + 2 (item 5); together ≤ b^{K₁+2−M′} as in S3.
- *Case J*:* telescoping, |Mid − μ_{J*}^{M′}Mid_{J*}| ≤ 2πw·b^{K₂ˣ−D}.
- *Case no J*:* (τ) needs b^{K₂ˣ−D−1} ≤ b^{−5}, i.e. item 6; then ρ^{N_ρ} as in S3 (N_ρ depends on M′ = w − 2D only).

η′ˣ := 2πw b^{K₂ˣ−D} + ρ^{N_ρ} + b^{K₁+2−M′}, E_bigˣ := 4G^{p₀+s₀ˣ}η′ˣ. Each term of η′ˣ is ≤ b^{−m₀/3−1.2A−2}:
(i) 2πw b^{K₂ˣ−D} ≤ b^{1+A+K₂ˣ−D} (2π ≤ b, w ≤ b^A), and D − K₂ˣ = 79m₀ + 3a + 4 − κ₀ ≥ 2.2A + m₀/3 + 3 ⟸
78.66m₀ + 3a + 1 ≥ 2.2A + κ₀, true as m₀ ≥ 6 and 3a ≥ 3A (left ≥ 471.9 + 3A, right ≤ 2.2A + 10) [§P: least margin
463.8]; (ii), (iii) are S3's, unchanged (they do not involve K₂). Then
E_bigˣ ≤ 4·b^{(388m₀+κ₀+2)/1164}·3b^{−m₀/3−1.2A−2} = 12·b^{(κ₀+2)/1164−1.2A−2} ≤ 12·b^{0.0104−1.2A−2} ≤ b^{−1.2A−3/2}
(12/1164 = 0.010309…, rounded up to 0.0104; 12 ≤ b^{0.0003}). [§P: margin 0.489.]

**Proposition 7.3ˣ.** Under the hypotheses of Theorem S₃ˣ, sup_θ|χ(θ) − χ_mod(θ)| ≤ E_smallˣ + E_bigˣ ≤ 2b^{−1.2A−3/2}
= E_add (S3's value, unchanged).

## 4. Inversion, the main term, (ii) and (iii)

*General form.* (2.1) holds with ω_s := the law of Σ^edge(n) given n³ ≡ s (mod b − 1), n ∈ I. This law (now
including the padded zeros in the top D positions, which for I = {1..m} carry most of the mass when m³ is near
b^{w−1}: 83 % of the n ≤ m have padded cubes at m³/b^{w−1} = 1.728, [§5]) is a probability on [0, 2D(b − 1)], and
S3 Lemma 8.2 allows any such law. The proof of S3 §8 then gives the first display. (ii) is S3 §8.4 verbatim: it
involves only w, D, C, λ, b.

*(iii), the change.* Among M consecutive integers, each residue class mod b − 1 has ⌊M/(b − 1)⌋ or ⌈M/(b − 1)⌉
members, i.e. M/(b − 1) + ξ_c with |ξ_c| < 1; summing over the R(s) classes c with c³ ≡ s:
(b − 1)ν_I(s) = R(s) + (b − 1)Σ_c ξ_c/M ∈ R(s)[1 − η_I, 1 + η_I], η_I = (b − 1)/M < b/M ≤ b^{1−(w−κ₀)/3} by (S).
[§3: exact, b = 7, 8, 67, 125, 128, five intervals each, including sub-intervals.] Under (ii), λ ≤ 10⁻³ forces
w ≥ 10⁶D² ≥ 3.5·10¹², so η_I ≤ b^{1−(w−10)/3} < 10^{−10¹²} and (b − 1)ν_I(s) ≥ 0.999 when R(s) ≥ 1 — the only use of
the bracket in S3 §8.5. The rest of S3 §8.5 (U_w(s) ≥ …, the lower bound (b − 1)ν_I(s)U_w(s) ≥ 1.36b^{−1}w^{−1.1535},
and E_add ≤ 1.48b^{−1.2A−1/2}w^{1.1535}·main) is unchanged: it uses (b − 1)ν ≥ 0.999, Lemma U* with N = w, w ≥ 6600
and w ≤ b^A only. ∎ (Theorem S₃ˣ.)

## 5. The brief's points

1. **Model and inversion for padded strings:** nothing uses a non-zero top digit (§1); [§1] verifies the identities
   exactly with padded cubes present.
2. **Length of the interval:** Lemma 4.6ˣ needs only M³ ≥ b^{w−κ₀}: exactly m³ ≥ b^{w−1} for [1, m] (definition of w),
   M³ ≥ b^{w−4} for M ≥ m₂/b. S3's "b^{w/3} ≥ 4, b^{−1/3} ≤ 1/4" is no longer needed.
3. **ν_I vs R(s)/(b − 1):** |(b − 1)ν_I(s)/R(s) − 1| ≤ (b − 1)/M (§4). The additive error is compared with the main
   term through (b − 1)ν_I(s) ≥ 0.999, valid under (ii).
4. **The centre.** c_w = w(b − 1)/2; the literature's c* := (3/2)(b − 1)log_b m. Since b^{w−1} ≤ m³ < b^w,
   3 log_b m ∈ [w − 1, w), so 0 < c_w − c* ≤ (b − 1)/2 [§4]. Hence, for C ≥ 1/(2√w), |s − c*| ≤ (C − 1/(2√w))·b√w implies
   |s − c_w| ≤ Cb√w ((b − 1)/2 < b√w/(2√w)): the window around c* with C reduced by 1/(2√w) ≤ 2.7·10⁻⁷ (w ≥ 3.5·10¹²)
   is covered. The theorem's main term is U_w(s), not a Gaussian centred at c*; nothing is claimed about the latter.
5. **Least m covered.** For b ≥ B₀ the Corollary covers exactly the w with w ≥ w_min(b, C) :=
   max(W_low(1, b), ⌈3.511876·10¹²(C + 1)²⌉) (1874²·10⁶ = 3.511876·10¹²; condition (β) for w < b, (α) beyond; note
   w_min < b as b ≥ B₀ > 10⁴⁶⁹⁵), i.e. all m ≥ ⌈b^{(w_min−1)/3}⌉. W_low(1, b) = 3748 + 471⌈88.4·log₂ b⌉ ≥ 6.49·10⁸; it
   exceeds 3.5·10¹² only when log₂ b > 8.4·10⁷. For W_low(1, b) ≤ w < w_min only the general form (first display of
   Theorem S₃ˣ, A = 1) is proved.
6. **Sub-intervals [m₁, m₂) with m₂ − m₁ ≥ m₂/b:** covered with κ₀ = 4, same constants, η ≤ b^{(7−w)/3} (§0).
   More generally any M ≥ b^{(w−10)/3}.

## 6. The sanity check [§5] (small bases: no claim)

Exact law of s₃ on [1, m] for b = 7, 8 (w = 6…21, m up to 1.9·10⁶) and b = 67 (w = 9 exact; w = 30, 60, 120 sampled,
4·10⁵ n, sampling floor 0.015–0.021), two positions inside the length class (m³/b^{w−1} ≈ 1.73 and 5.83), against
(b − 1)ν_m(s)U_w(s) with exact ν_m and U_w. TV decreases in w in all six series: b = 7: 0.55 → 0.27 and 0.40 → 0.19;
b = 8: 0.58 → 0.34 and 0.43 → 0.26; b = 67: 0.35 → 0.10 and 0.30 → 0.089. √w·TV ≈ 0.8–1.5, roughly constant (the
1/√w edge effect). It is larger than on 𝓘_w (S3 §11: 0.55 at b = 8) and larger nearer the start of the length class,
where most cubes are padded and the top edge digits are mostly 0: the mean shift that the edge law ω_s absorbs.

## 7. What is cited

S3: Lemmas 2.0, 2.2, (2.1), 3.3*, 5.1*, 6.4, U*, 8.2, §§7.1–7.2 (as modified in §3), §8.4, §8.5 (as modified in §4).
SP: §0 (B₀, W_low(A, b)), Lemmas 3.1ᵖ, 3.2ᵖ, 6.3ᵖ, §2.5, §4 (Corollary F's deduction). C10: Lemma 2.1, Proposition
4.5. Standard: residue-class counts in an interval.
