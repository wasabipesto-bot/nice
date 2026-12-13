# XII-5 independent check (2026-12-13, 14:07–14:47 UTC)

Checker: an Opus agent working alone. I read PROOF.md cold, re-derived every lemma, and wrote my own code
(`check2/`; standard library only, every run under 300 s). I did not use the author's `lib5.py` or `check.py`.

## Verdict

**No ERROR and no GAP found.** Theorem C, Corollaries P and P′ and Corollary E hold as stated for the
headline α values (1/8, 1/10, 3/40, 1/14). Every lemma re-derives line by line, and every constant reproduces
exactly. There are **two SLIPs**, both in the side remarks of §5 for α < 1/14 (α = 1/20 and 1/30 are in the table).
Neither touches the statement.

## The statements as I would sign them

Setting. b ≥ 3, m = b − 1, 1 ≤ x < m, X = x³, s = x² mod m, g = gcd(x², m), d = gcd(X, m). J and K are as in
XII2 §0 / C12 (both capped at L − 1). Let E = ⌈αm⌉ and T = ⌊(E − 5)/2⌋ ≥ t = (αm − 6)/2. Let n₂ = ⌈T/2⌉,
ε_b = Σ_{2m≤|h|<2b} F(h/b) < 8/b³ and δ_T = (1/2 − ε_b)/(b/n₂ − 1/2) ≥ δ(α, m). The minorant is
f = sinc²(2z)/(1 − 4z²) and F = f̂ = (2 − |t| + sin π|t|/π)/4 on [−2, 2].
U(h) = Σ_κ w_T(κ)e(hF(k₀+κ)/m) uses the Fejér weights w_T. For 1 ≤ h < 2m: h/m = p/ℓ in lowest terms,
e₀ = gcd(ℓ, X), r = ℓ/e₀ and η = [r even]/2.

**Theorem C**, as written (PROOF.md lines 34–45), for α ∈ {1/8, 1/10, 3/40, 1/14}. It holds for every α ∈ (0, 1/5)
in the form "q·x³ ≡ τ (mod m), τ ∈ ℤ \ {0}". The extra claim "τ ≢ 0 (mod m)" in the proof (line 222) is proved
only for α ≥ 1/14 (SLIP 1).

**Corollary P** (m/g prime ⇒ r = 1, e₀ | g, q < 2e₀, |τ″| ≤ H), **Corollary P′** (prime m ≥ 22,026,351 ⇒
|τ| ≤ 13 at 3/40; ≥ 6,880,923 ⇒ |τ| ≤ 10 at 1/10) and **Corollary E**: as written.

Corollary E does follow for every end-passing pair:
- If both ends are ≥ 3m/40, both digits are in 𝒞(3/40), whatever the length of the longer end.
- Otherwise the other end is ≥ L − ⌈3m/40⌉ + 1 ≥ m/8 + 1/5. This covers c = 0 (J = 0), c = m (J ≤ 1) and
  a = m (K = 2), where the long digit is automatically < m and nonzero.
- The longer end is ≥ L/2 ≥ (m + 1)/10, so its digit is in 𝒞(1/10).

## Findings

**SLIP 1 (§5, "τ′ ≠ 0", line 222: "Also |τ| ≤ 2|τ′| < m, so τ ≢ 0 (mod m)").** The theorem is stated for every
α ∈ (0, 1/5), but this inequality is justified only by d ≤ 27, which holds for α ≥ 1/14. With the correct
α-dependent bound on d (d | g·Π p^⌊v_p(g)/2⌋):
- α = 1/20: g ≤ 20 and d ≤ 64. The worst-case 2·H·d·(R − 1)^{3/4} = 4.12·10⁷ exceeds B₁ = 4.045·10⁷.
- α = 1/30: g ≤ 30 and d ≤ 125. The worst case is 2.73·10⁸, above B₁ = 2.06·10⁸.

So "τ ≢ 0 (mod m)" is not proved for those α in the even-r case. The odd-r case still holds.
- For α ∈ {1/8, 1/10, 3/40, 1/14} it holds: d ≤ 16, 27, 27, 27, giving 6.5·10⁵, 2.15·10⁶, 5.12·10⁶ and
  5.94·10⁶, each below its B₁. Note that at α = 1/8 it needs d ≤ 16 (from g ≤ 8); d ≤ 27 would not be enough
  (1.1·10⁶ > B₁).
- The statement's τ ≠ 0 (as an integer) is unaffected.

**SLIP 2 (same line: "m ≥ B₁ > 8·27² ≥ 8d² (d ≤ 27 below)").** This also cites d ≤ 27 for general α. The needed
m > 8d² holds for every α in the table (8·125² = 1.25·10⁵ ≪ B₁(1/30)), but the general-α bound is not written.

**Remark, not a finding against PROOF.md.** The brief's "|U(h)| ≥ T/(4m − T)" comes from SKETCH.md ("≈"). What is
proved is |U(h)| ≥ δ_T ≥ T(1 − 16/b³)/(4b − T), which is slightly smaller than T/(4m − T). PROOF.md uses δ_T
throughout, correctly.

## Re-derivations (all agree with PROOF.md)

- **Lemma 3.** sinc(2z) is the transform of ½·1_[−1,1], and sinc(2z)/(1 − 4z²) is the transform of
  ((1 + cos πt)/2)·1_[−1,1]. The convolution gives F as stated: F(0) = 1/2, F(1) = 1/4, F′ = (cos πt − 1)/4 ≤ 0,
  ∫F = f(0) = 1, and f ≤ 0 for |z| ≥ 1/2.
  - Numerically (Simpson, |z| ≤ 400): F matches the formula within 3.4·10⁻¹¹ at 8 values of t.
  - The largest value of f on a grid with |z| > 1/2 is −2·10⁻⁴³.
  - max_{b ≤ 10⁵} ε_b·b³ = 7.44 < 8.
- **Periodisation.** Poisson summation and the sign argument are correct (|z| ≤ b − 1/2 ⇒ every shifted term has
  |argument| ≥ 1/2). It uses only square–cube distinctness.
- **Lemma 4.** Both parities of T check out, and ε is fixed on I × J.
- **Lemma 5.** Σ_h F(h/b)|P|² = b/n₂ is an identity, by Poisson and the distinctness of the a_i in [0, m) ⊂ [0, b).
  Cauchy–Schwarz then gives b/n₂. Equality happens exactly when |P| = |Q| on supp F. That happens when the selected
  a-set and b-set are translates of each other, which is typical for APs, so the bound is attained (my ratio:
  1.000000000000008).
- **Lemma 6.** The h = 0 term is F(0)/b; after multiplying by b it is 1/2. The truncation 2m ≤ |h| < 2b costs ε_b.
- **Lemma 7.** ψ(k + r) − ψ(k) = ak + a(r − 1)/2, with a odd when r is even. The differencing gives |rc_t|² = r.
- **Lemma 8.** (i) T²Σ_{r|κ}w_T = T(2N + 1) − rN(N + 1) ≤ T²/r + r/4. (ii) The csc² identity, with rz = η + rβ.
- **§4.** hφ(k) = (a/r)C(k, 2) + βk + const holds exactly, with a = pX/e₀ and gcd(a, r) = 1.
  r | m/d holds prime by prime, and e₀ | d.
- **§5.**
  - The monotonicity is correct: (t²/m^{3/2})' > 0 ⇔ αm > −18, and (4b − t)/m decreases.
  - δ and t increase in m; m/t and B_T decrease. B_T decreases on [1, 2T/√3) ⊃ [1, T).
  - The arcsin step is correct.
  - The even-r reduction 2pX ≡ 2τ′ (mod m) is correct, and so is the τ′ ≠ 0 argument (m < 2d², resp. 8d²).
  - d | g·Π p^⌊v_p(g)/2⌋ is correct.
- **Corollary P.** P′ = m/g ∤ x ⇒ d = g ⇒ r ∈ {1, P′}, and r = P′ ≥ R is excluded.
- **Corollary P′.** U(m) = D_T(X/m), v = 2F(m/b)|V(m)| ≤ (1 + 2/b)/2, and the monotone threshold argument is
  correct.
- **Lemma 9.** The subgroup identity and the residue count (c_g, N_k) re-derive.

## Experiments (`PUSH24/XII5/check2/`, my code)

| test | result |
|---|---|
| constants (`consts.py`, exact rational B₁ condition, bisection; grid of 2,000 m above B₁ and 2–1000×B₁) | B₁ = 1,016,260 / 2,496,644 / 7,940,196 / 9,660,004 / 40,450,084 / 205,636,324; R = 3,978 / 6,250 / 11,174 / 12,330 / 25,290 / 57,130; H = 40.506 / 56.657 / 87.317 / 93.962 / 160.60 / 295.30; condition fails at B₁ − 1, holds on the grid: **all reproduce** |
| P′ thresholds (`pprime.py`) | 22,026,351 (3/40), 6,880,923 (1/10) reproduce; 2,782,508 at 1/8 (|τ| ≤ 8). The margin at the threshold is about 10⁻⁸ relative (double precision), because the bound tends to 4/π² |
| digit formulas (`selftest.py`, `lemma1.py`) | my fast forms vs exact b-adic iteration / long division: 240,000 digits, 0 mismatches. PROOF Lemma 1(a,b) exactly as stated, every x, every m ≤ 400: 1,835,377 digits, 0 mismatches, 574 carry cases, carry never past position 1 |
| carry example | b = 9, x = 3: x²/m² = 9/64 has 9-adic digits 0, 1, 2, 3, …, and −ρ has 8, 0, 2, 3, …. The AP form A + l₁ gives 0 at k = 1 but the digit is 1 |
| probe soundness | 33,747 (x, E₀) tests on 11 bases against exact J, K: 0 lost |
| enumeration vs author (`enum2.py`, every base m = 100…6,000, ends ≥ ⌈3m/40⌉) | 30,806 rows, **identical** to `enum_101_30001.out` (0 differences) |
| Lemmas 4–8 on real long ends (`lemmas.py`; 78 ends with end ≥ m/30, m = 400–4,004, exact digits, every h) | median split sign and form: all pass. Mass ratio max 1.000000000000008 (attained). Signed periodised sum max −8·10⁻⁶ (≤ 0). Σ_{0<\|h\|<2m}F\|V\|\|U\| ≥ 4.88·(1/2 − ε_b). **min max\|U\|/δ_T = 35.0**. \|U\|/A_T(r) ≤ 0.999997. \|U\|/cosecant bound ≤ 1.0000000 (attained). On 260,164 frequencies with \|U\| ≥ δ_T, \|τ′\| / (e₀m·arcsin(u_r)/π) ≤ 0.981 |
| Lemma 9 (`lemma9.py`) | identity on 839,176 h: 0 failures; subgroup mass on 296 random APs: max ratio 1.0000000 (attained) |

**Strict r = 1 form (Corollary P form, all m ≤ 6,000).** The test is whether every long digit (end ≥ ⌈3m/40⌉) has
e₀ | d, q < 2e₀ and |τ″| ≤ H:
- At H = 87 it fails up to m = 1,685 and never after. By subset: prime m last fails at 1,201; m/g prime with g > 1
  at 1,126; m/g composite at 1,685.
- At H = 13 it fails last at 1,685 (prime m: 1,423).
- The largest needed |τ″| per 1000-window above 2,000 is 9, 9, 8, 6.
- **Prime m have no end ≥ 3m/40 at all above m = 1,423** in this range.
- So in the strict prime form B₁(3/40) is conservative by a factor of about 5,600 (vs 1,423), and about 4,700
  over all m (vs 1,685). This agrees with NOTES.md.

**Above the thresholds (full bases, every digit):**

| m | type | digits with an end ≥ ⌈3m/40⌉ |
|---|---|---|
| 100,003 | prime | none |
| 1,016,263 | prime, > B₁(1/8) | none |
| 1,016,284 = 4P | > B₁(1/8) | x = m − 2: J = 127,033, **K = 127,042 = m/8 + 6.5**; x = 29,442 (J 83,170) and 537,586 (K 101,874); all (g, e₀, q, τ″) = (4, 4, 1, ±2), so they are in 𝒞(1/8) with \|τ″\| = 2 ≤ 40 |
| 1,016,268, 1,016,400, 1,020,004, 1,028,160 | composite | none |
| 7,940,197 | prime, > B₁(3/40) | none |
| 7,940,204 = 4P | > B₁(3/40) | x = m − 2: J = 992,523, **K = 992,532 = m/8 + 6.5**; (4, 4, 1, −2) |
| 7,940,223 = 9P | | x = 2,727,048: J = 871,137 (0.110m), class (9, 9, 2, −3), i.e. 2x³ ≡ −27 |
| 7,983,360 = 2⁸3⁴·5·7·11 | | none |

No counterexample. The digit x = m − 2 has K = m/8 + 6.5 at both 10⁶ and 7.9·10⁶. So ends above m/8 persist at
every size tested, the second branch of Corollary E is populated asymptotically for this family, and the
"partner ≥ 3m/40" shortcut stays false.

## Not checked

- §7's composite worked example (J1: cutoffs 225/500/360/1,680) and the survey table (J2).
- Proposition D numerically, beyond its ingredients (Lemma 9 and the inversion).
- §8's closure table, which cites XII2 / M2 / M3 / MixGF.
- [C12] and [N] as inputs. I re-derived the digit formulas only through my exact digit tests.
- Theorem C at α = 1/10 and 1/8 for composite m with r > 1, which is vacuous in every tested base (all long
  digits had r = 1).
- No base between 10⁵ and 10⁶ apart from 100,003, and no base above 8·10⁶.
