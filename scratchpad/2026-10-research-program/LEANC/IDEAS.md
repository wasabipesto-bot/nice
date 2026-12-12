# LEANC: opportunities noted by the runners (not pursued)

## Runner A-1 (package A, WeylTop), 2026-12-11

1. **A redundant hypothesis.** In Theorem A, `δ ≤ 1` follows from the others: every term has modulus 1, so
   `δM ≤ |S| ≤ M`. The statement could drop it at no cost.
2. **A shorter argument in §1.1.** The induction step needs `f_{d−1} ≥ d − 1`; the written proof gets it
   from Lemma 1.5(c). It follows from the first entry of the maximum alone (`f_d ≥ 2f_{d−1} + 4`, so
   `f_d ≥ d` by induction from `f_1 = 1`), with no closed form (`le_expF`).
3. **Slack at d = 1.** The geometric sum gives `|S|·‖γ₁‖ ≤ 1/2`, so the d = 1 conclusion holds with
   `2^{-1}` in place of `2^{c_1} = 1`. With integer exponents this cannot be recorded as `c_1 = −1`; it
   could if the exponents of c were allowed to be integers, and it would propagate through the recursion.
4. **Lemma 1.2 needs only ε ≥ 0** (written: ε > 0); the ν = 0 case is trivial.
5. **Lemmas of general use that are not in Mathlib** (all in `LEANC/weyl-top/WeylTop/`):
   van der Corput's inequality for finite sums in the form `|S|² ≤ M + 2Σ_h|S_h|` (`van_der_corput`,
   with the identity `norm_sq_sum_eq` and the reindexing `sum_pairs_reindex`); the chord bound
   `4‖x‖ ≤ |e(x) − 1|`; Dirichlet in the form `‖Qγ‖ ≤ 1/(N+1)` with ‖·‖ the distance to ℤ; the count of an
   arithmetic progression within ε of ℤ (`card_ap_near_int`) and of integers in a window (`card_int_le`);
   the Vinogradov-type lemma itself; the differencing of a polynomial given by a coefficient function.
6. **Generalisation, not free:** the proof gives only the top coefficient; all coefficients (or several
   variables) would need the usual downward induction on coefficients, which this argument does not supply.
7. **Unclear points in the written proof:** none found; every step went through as written, including the
   exact constants (the only rearrangement: the main case is stated as `M^{d−1} ≥ X₂^{d−1}`, avoiding a
   real root).

## Blueprint runner (blueprint for B and C), 2026-12-11

1. **W_low can be about four times smaller.** Lemma 3.2 proves |φ₁| ≤ 0.8287 but the proof then uses only
   ρ = 0.96, hence c_ρ = 17Y. With ρ = 0.8287 one has ρ⁴ ≤ 1/2 (0.4716), so c_ρ = 4Y suffices and
   W_low = 2D + (K₁ + 2)⌈4Y·L⌉. (The elementary bound of BLUEPRINT D2 gives 0.889 at distance 0.488/b: c_ρ = 6Y.)
2. **A lower threshold on the base at the price of a larger D.** (K) is used as G^(g/κ) ≤ b with κ = 1/3; the
   same proof works for any κ < 1 with m₀ of size (1.2A + …)/(1 − κ). κ = 1/2 gives the threshold
   x = 2g·ln(x + 4), which is e^91.1 = 2^131.4 for d = 2 instead of 2^218.4; κ → 1 tends to e^37.2 = 2^53.6. The crude
   package uses κ = 1/2 (with G = ⌊log₂ b⌋ + 5 its closed-form threshold 2^(2g(2⌈log₂g⌉+3)) is 2^220, 2^1380,
   2^8284 for d = 2, 3, 4).
3. **The comparison (Proposition 7.5) needs only b ≥ 10**, not b ≥ 128 or b ≥ B₀: (τ) holds with τ = 1/(b + 1)
   and slack b⁻³ from b = 10 on, and ρ = 24/25 from b = 10 on. Large b is needed only for (K) and for
   2^(2a+c+4) ≤ b. In the same place D ≥ K₂ + 2 suffices (written: K₂ + 4).
4. **The arc-mass lemma holds with the constant 2** (the written text notes "in fact at most 1·2" and keeps
   4): E_small and E_big halve, E_add could be b^(−1.2A−3/2) instead of 2b^(−1.2A−3/2).
5. **Lemma 10.1 has a two-line proof without derivatives** (P(m) − P(n) ≥ (m − n)m^(d−2)(m − H(d − 1)²)), and it
   holds for m ≥ max(2H + 1, H(d − 1)²), weaker than m ≥ (dH)².
6. **Theorem B (i) is really a statement about any two-sided bound for U_N on [s − 2D(b − 1), s]**
   (`core_B`: error (Hi − Lo)/Lo). Any sharper local limit theorem (an Edgeworth term, a wider window) can be
   plugged in without touching §§2–7; and with the elementary bounds of D6 one gets a Theorem C with no
   analysis at all (window 0.35 σ).
7. **Lemma 7.3 needs no integral and no sup over all θ**: the comparison is needed only at the w(b − 1) + 1
   points θ = k/(w(b − 1) + 1).
8. **Hypothesis a′ ≤ log₂ b**: not needed when the range condition is assumed directly (the crude theorem
   assumes w ≥ 10¹²D² and has no such hypothesis); this is the written Remark, made visible.
9. **Lemmas of general use absent from Mathlib:** the product formula for the discrete Fourier transform of a
   digit-product function (and Σ_N ∏_i f_i(digit_i N) = ∏_i Σ_a f_i(a), seven lines from
   `finFunctionFinEquiv`); `(Nat.digits b N).sum = Σ_{i<w} N / b^i % b` for N < b^w; |∏x_i − ∏y_i| ≤ Σ|x_i − y_i|
   for |x_i|, |y_i| ≤ 1; the elementary bound |Σ_{a<b} e(at)| ≤ b − (b − 1)³‖t‖²/2 for ‖t‖ ≤ 1/b; symmetric
   unimodality of a sum of uniform digits, sup U_N ≤ 13/(b√N), and a local limit theorem for it; the
   separation |r − r′| ≥ 1/Q² of rationals with denominators ≤ Q; "δ | b^i and δ < 2^n imply δ | b^n".
10. **Places where the written proof is thinner than a formal proof needs** (no error found): Lemma 4.1 (a)
    speaks of arcs of ℝ/ℤ while Lemma 5.1 delivers |α − r| in ℝ (the Lean statement uses the latter); the
    small-sum step needs T_j → ∞ and the finiteness of the set of h (used silently); Lemma 7.3 uses that the
    model is a trigonometric polynomial with frequencies in [0, w(b − 1)] (true, not stated); §9.2 uses
    U_w = U_{2D} ∗ U_N and 0 ≤ Σ^edge ≤ 2D(b − 1) for padded digits (stated in one clause each).
11. Several rounded intermediate constants of §9.3 have room: the final 25 and 0.43 survive with
    ε_U·e^u ≤ 1.41·10⁻⁴ instead of 1.03·10⁻⁴, and b²/(b² − 1) ≤ 1 + 10⁻⁸ instead of 1 + 10⁻¹³¹.

## Runner U1, 2026-12-11 (D6 in Lean)

1. **D6.5's window is wider than used.** The proof needs only z(x₀)² ≤ V/4 (V = N(b² − 1)/3), not
   4|z(x₀)| ≤ bR: that is |x₀ − S/2| ≤ 0.5σ (σ² = N(b² − 1)/12) against the hypothesis's ≈ 0.43σ. More
   generally the same Paley–Zygmund step with threshold θV (0 < θ < 1) gives mass ≥ (1 − θ)²/3 outside
   {z² ≤ θV}, hence U_N ≥ c(θ)/(bR) on |z|² ≤ θV for every fixed θ < 1 (explicit c(θ) > 0, Chebyshev cut at a larger t),
   i.e. any fixed fraction of σ below 1; not beyond σ by this argument. The Lean lemma `mass_far` is the
   θ = 1/4 case and generalises verbatim.
2. **Constants with room, at no cost:** in D6.6 Σ 1/j² ≤ π²/6 instead of 2 gives 1 + 25π²/27 + ½ ≈ 10.6
   (≤ 11 instead of 13); in D6.7 R′ = ⌊R/2⌋ ≥ R/3 is the lossy step (R′ ≥ (R − 1)/2), and the Lipschitz
   bound 2m₁m₂ applies to any split, so 3042 can drop to ≈ 4·13²·(1 + o(1)) = 676 + o(1) for large R.
   None of this matters for the crude theorem.
3. **Lemmas of general use absent from Mathlib, now in Lean** (`DigitSumCrude`): symmetric unimodality of
   the law of a sum of i.i.d. uniform digits (`U_unimodal`), its total variation ≤ 2·max (`U_tv`), the
   Paley–Zygmund-type lower mass bound from the second and fourth moments for arbitrary finite weights
   (`mass_far`), and the counting bound for integers with |2y − c| < t (`card_window`).

## Runner C1, 2026-12-11

- **The comparison needs `b ≥ 10` only in "no J*"** (`mid_none`: ρ = 24/25 and (τ)); every other step of
  Proposition 7.5 and Lemma 7.3 goes through with `3 ≤ b` (and Lemma 5.1, the arc lemma with `2 ≤ b`).
- **D4 needs neither `Nat.find` nor a minimum over h**: for one frequency, `z < 1/T(0)` and `1/T(J) ≤ z`
  give `z ≤ Σ_{j<J} [1/T(j+1) ≤ z]/T(j)` by a three-line induction on `J`; one `J` for all h is
  `max ⌈1/|Z(h)|⌉`, since `T(j) ≥ j`.
- **`core_B` gets `Lo ≤ Hi`, `0 ≤ Esmall`, `0 ≤ Ebig` for free** (from `hflat 0`, `hsmall 0`), so the
  packages need not supply them.
- **The edge positions are symmetric under i ↦ w − 1 − i** ([0, D) ∪ [w − D, w) and [D, w − D) are fixed
  sets), which makes the passage from position index to the digit index of h a bijection of the edge set
  onto itself (`Finset.prod_nbij'`), not a reflection of the whole range.
- **A small general lemma absent from Mathlib:** a product of factors in [0, 1] with one factor ≤ ρ in each
  of n disjoint consecutive blocks is ≤ ρⁿ (`prod_le_pow_of_blocks`, 25 lines).

- **C2, 2026-12-11.** D3 (arc lemma) holds with constant **1** instead of 2, by a shorter argument than D3 (b)–(c):
  on the arc set the map `h ↦ (⌊h/b^(w−p)⌋, h mod b^s)` is injective (same prefix ⇒ `|h − h'| ≤ 2V < b^s`, same
  residue ⇒ equal), so `Σ ≤ (Σ_π A)(Σ_l B) ≤ G^(p+s)`; no `T_π`, no `G ≥ 1`, no `g ≤ 1` needed in (c). The written
  Lemma 4.1 (constant 4) can be stated with 1 at no cost; this halves the "Ebig" leading constant 2·G^(p+s) and the
  level-mass term if anyone wants sharper constants (not done: statements unchanged).
- **C3, 2026-12-11.** (1) `Model` does not need `Smooth`: Lemma 7.2's χ_J identity uses only `(b − 1) | s_P(n) − P(n)`
  (Lemma 7.1), not the periodicity of x_J, so the import `Model → Smooth` (C0 deviation 1) is only for the
  definition `xJ`; moving `xJ` into `Basic` would remove the coupling of C3 and C5. (2) `sum_U_mul` holds for
  weights in any `AddCommMonoid` (`sum_card_smul`): one lemma serves the real and the complex version.
  (3) D1 (ii) is cleaner per `t` (`chiMod_term`) and the shift `y = v − Σ^edge` is a sum over a superset of the
  support (`sum_U_shift`); no case split on the window.
- **C4, 2026-12-11.** (1) D9 / Lemma 3.1 (b) needs no parity cases: `γ(min(j, b − j)) ≤ γ(j) + γ(b − j)` and the two
  sums are `2 + H_{b−2}/2` and `1 + H_{b−1}/2`, so `Σ_a g_c(a) ≤ 3 + H_{b−1} ≤ 4 + ln b` in a dozen lines.
  (2) Lemma 3.3 holds with `π(b − 1)` in place of `πb` (`Σ_{a<b} a = b(b − 1)/2`); not used. (3) Lemma 3.1 (a) reduces to
  one general fact worth a name: if `x − n₀ ∈ (lo, hi)` with `δ ≤ lo`, `hi ≤ 1 − δ` then `‖x‖ ≥ δ` (no case on the
  nearest integer beyond `n ≤ 0` / `n ≥ 1`).
- **C5a, 2026-12-11.** (1) Lemma 10.1 needs less than `m ≥ (dH)²`: (b) needs only `m ≥ 2H + 1`, (a) only
  `m ≥ d(d − 1)H` (counting the vanishing `i = 0` term; `H(d − 1)²` with D7's count). Not used: statements unchanged.
  (2) Lemma 9.1 is Mathlib's `Nat.count_modEq_card` (`count = M/q + [v % q < M % q]`) plus a fibre sum over
  residues; no case `b = 2` needed.
- **C5b, 2026-12-11.** (1) Lemma 6.1 (c)'s recurrence needs no "z′ nearest integer" case split on |bη| ≤ 1/2: compare
  `round(bz)` with `b·round(z)`; if equal, ‖bz‖ = b‖z‖ at once; if not, `1 ≤ |round(bz) − b·round z| ≤ ‖bz‖ + b‖z‖ < (b+1)τ ≤ 1`.
  (2) Lemma 6.1 (b)'s first half needs no prime factorisation: `den(y) ∣ b^i` and `gcd(b^i, b − 1) = 1` give
  `gcd(den y, b − 1) = 1`, then `den(y) ∣ den(r)(b − 1)` gives `den(y) ∣ den(r)`. (3) Lemma 5.1 uses `Q ≥ 1` only to drop
  `Q` from `‖Qℓα‖/(Qℓ)`; the arc radius could be `V_T/Q` at no cost (not used).

- X0 (2026-12-11): §10.2 needs only a′ ≤ log₂ w (it uses a′ ≤ 1.4427·ln w), not a′ ≤ log₂ b; stating the range
  lemma that way (`range_alpha`) makes the Remark of §0.4 (large leading coefficients, (α) replaced by
  w ≥ max(b, 2^{a′})) a corollary with no second proof. Also the limit sentence of Theorem C holds for every b ≥ 2
  (D(A) = O_b(log w)), not only b ≥ B₀(d) (`theoremC_tendsto` is stated so).

## Runner C6 (2026-12-11)

- §5.3: p_{T₀} ≤ 2K₁ + 1 and s_{T₀} ≤ K₂ + 1 (from 2 ≤ b and 2V + 1 ≤ 4V ≤ b^K₂) suffice everywhere; the bounds
  2K₁ − 1, K₂ and the facts 2^(2a+1) ≤ b, 2^(c+3) ≤ b are not needed (only 2^a ≤ b and 2^(c+1)·4 ≤ b).
- §5.4: the step "U_w(s) ≥ Lo" is inside `core_B`'s proof but not exported; a public `U_ge_of_flat` in
  `Core/Generic` would save the crude and exact packages a copy (the crude package now has one in `Crude/Main`).
- The crude error constant has slack: the Lean proof gives |ϑ| ≤ 324490·D/√w (blueprint: 4·10⁵).

## Runner X1 (2026-12-11)

- Lemma 8.1 (b), lower bound: the written double series and D8's `Real.abs_log_sub_add_sum_range_le` are both
  avoidable: e^{−u−(2/3)u²} ≤ 1 − u for 0 ≤ u ≤ 1/4 follows from e^t ≥ 1 + t + t²/2 and the polynomial
  (1 − u)(1 + t + t²/2) − 1 = u²(1/6 − u/2 − 4u²/9 − 2u³/9) ≥ 0 (t = u + 2u²/3). One line of `nlinarith`.
- Lemma 8.1 end (N21): the monotonicity argument by logarithmic derivatives is unnecessary: 2^{−N} ≤ e^{−0.4111N}
  (ln 2 > 0.4111) and e^{0.4111N} ≥ (0.4111N)⁸/8! ≥ 304N² for N ≥ 64 give N·(ε_U* − 0.2001/N) ≤ 3N²e^{−0.4111N}
  ≤ 0.0099. The written proof could say this in two lines.
- 𝒟 is a trigonometric polynomial on [−1/2, 1/2] (𝒟 = Σ_y U_1(y)cos(2πθ(y − c_1))): continuity at 0 and every
  integrability side goal come for free; no removable-singularity argument is needed.

## Runner X2, 2026-12-11

- Lemma 7.4 (a): x₀(g) exists by the intermediate value theorem on [3g − 4, e^g − 4] (φ_g(e^g − 4) = e^g − 4 − 3g² ≥ 0
  from e^g ≥ g⁴/24, g ≥ 10); no limit φ_g(x)/x → 1 and no derivative are needed (monotonicity from ln t < t − 1).
- Proposition 7.5, small sums: 2^{1/3} need not appear: from X³ ≤ 2T and 1.26³ ≥ 2 one gets X ≤ 1.26·T^{1/3} directly;
  with r = 2^{−2/3} ≤ 0.63 (0.63³ ≥ 1/4) the constant is 2·1.26/0.37 ≤ 6.82 (core's factor 2; written 4·…≤13.62).
- Lemma 7.4 (c) 6 needs far less than log_b(2π) ≤ 0.05: τ₁ ≤ a′ + 1 and log_b(2π) ≤ 1 suffice (K₁ ≥ a′ + 1).
- Lemma 7.4 (c) 3 is not used by the formalisation (the core's `G_pow_le` does its work); it was proved anyway, by
  multiplying the two clog bounds in ℕ (b^{p−1}·b^{s−1} < 2Q²·4V ≤ b^{1+2a′+κ₀}T^g) and taking one logarithm.

## Runner X3, 2026-12-11 (Theorem B, §9.3–§9.4)

- §9.3 needs neither D ≥ 60 nor b²/(b² − 1) ≤ 1 + 10⁻¹³¹: with only D ≥ 1 (so w ≥ 10⁶, w/N ≤ 1/0.99999) and
  b² ≥ 10⁵, one exponent κ = 0.6535 bounds both u (at N = w − 2D) and u_w (at N = w): 6·0.1089/0.99999² ≤ 0.6535.
  Then ε_U·e^u ≤ 0.2101·w^{−1/3} directly (w^{0.6535}/w = w^{−0.3465} ≤ w^{−1/3}), with no evaluation at 3.6·10⁹;
  ν₊ ≤ 12.001λ, ν₋ ≤ 12.008λ, denominator ≥ 0.98589, and 25, 0.43 still follow with room (24.16/0.9859 ≤ 24.51).
- §9.4: "(w − κ₀ − a′)/d ≥ 6·10⁶" is more than needed; M ≥ b² follows in ℕ from w ≥ a′ + κ₀ + 2d + 2 alone (as the
  crude `m_large`), and gives η_I ≤ 1/b ≤ 10⁻³. The bound 0.21/w ≤ 0.01·w^{−0.6535} needs only w ≥ 10⁶.

## Runner X4 (2026-12-11)

- §10.2 needs much less than written: g ≤ ln b/3 (from (K) with ln(ln b + 4) ≥ 1) and A = ln w/ln b ≤ x/151 already
  give D ≤ 0.06x³ and W_low ≤ 0.2x⁴; the monotonicity of Λ(x) can be replaced by e^{x/2} ≥ (x/2)¹⁰/10!. The
  written bound A ≤ x throws away the factor ln b > 151.
- §10.3 for fixed b holds for every b ≥ 2 (no B₀), any a′, with D ≤ K₀(1 + ln w): the error bound is
  ≤ K·w^{−0.0465}; a clean general fact "polylog(w)/√w ≤ K·w^{−c}" via `Real.log_le_rpow_div` made it short.
- Theorem C with (α) stated as "w ≥ b and a′ ≤ log₂ w" (`theoremC_core`) contains both Theorem C and the Remark;
  the written statement could be phrased that way.
- 2026-12-11 (runner X7): the headline corollaries need nothing beyond `theoremC_tendsto` read at C = 0: the bound's
  term 0.43·w^{−1/3} alone forces w → ∞, so a separate "w → ∞" lemma is unnecessary. A statement of Theorem C with
  a′ := ℓ.toNat built in (no a′ at all, (α) as w ≥ max(b, 2^ℓ)) would be a simpler public form; ⌈log_b ℓ⌉ is sharper
  but needs `Nat.clog`.

- X5, 2026-12-11: for the §11 thresholds, the sign test of x − 3g·ln(x + 4) at two rationals reduces to e^{n+r}
  bounds with ~130-digit rationals (d = 6 included); log₂ 10 to 3·10⁻⁶ needs only 2621/789 and 1166/351
  (≈790-digit comparisons), not the 4004-digit pair 13301/4004 that the blueprint (N38) proposed. For d = 5 the
  upper bound x₀(1030) ≤ 32060.29 is the tightest (φ margin 1.5·10⁻⁷ relative: x₀ sits just below 32060.29);
  with only 7 Taylor terms the certificate margin is 2·10⁻⁹, so use ≥ 9 terms. Nothing false.

## Blueprint T (PUSH24 line T, lower base thresholds), 2026-12-12; details in `PUSH24/T/BLUEPRINT-T.md`

1. **The Vinogradov-type lemma loses a factor q and a square of η.** With the approximation qβ ≈ z in lowest
   terms, the good h are counted by the integer m = q·n_h − h·z nearest to hν (ν = qβ − z): at most ε/ν for
   m = 0 and 2ε/ν + 1 for each of the ≤ Hν + 1/2 other values. Result: ‖qβ‖ ≤ 4ε/(ηH) (written 64ε/(η²H)) and
   only ηH ≥ 2 is needed (written H ≥ 64/η²). In the recursion: f_d = 2f + 2e + 2 in the main case (written
   2f + 4e + 4). (§1.3, §1.5.)
2. **Degree 2 directly:** `InvTop 2 3 2 13 4` (written (6, 2, 16, 6)) from Σ_h min(M, 1/(2‖2γ₂h‖)), Dirichlet
   with N = 4M, and min(x, y) ≤ √(xy) on the class q | h, which avoids the logarithm of the classical
   argument; it also gives the joint bound Q·‖Qγ₂‖ ≤ 2⁶δ⁻⁴M⁻² for M ≥ 2⁸δ⁻³. With cube roots: f = 3. (§1.4, §1.9.)
3. **New exponents** (25, 10, 39, 14) and (117, 42, 141, 50) for d = 3, 4: g = 2e + f = 8, 34, 134 against
   10, 46, 218. e_d is unchanged; reducing it needs a bilinear Vinogradov lemma with a weighted hypothesis
   (Σ_h 1/q_h), which I could not prove (§1.9.4).
4. **Lemma 5.1 throws away a factor Q in the arc radius** (C5b's remark, now used): |α − r| ≤ V_T/(Q·b^w) with
   the same Q that bounds the denominator; in dyadic classes of Q the envelope mass is T^(e+f), not
   T^(2e+f) (g = 6, 24, 92). It cannot be had through `CoreHyp`: `big_sum` asks for the whole structure and the
   field `hsmall` is unsatisfiable when (2e + f)·ln G ≥ ln b. A core split into `CoreHypBig` (structural
   fields) and a separate small-frequency hypothesis would have made this a new instance instead of a copy:
   worth doing if the core is ever revised. (§1.6, §3.4.)
5. **The threshold is one inequality**, κ = g·ln(ln b + 4)/ln b < 1; with κ = 1 − 1/k and levels (b^m·2^j)^k the
   whole of Lemma 7.4 is natural-number arithmetic for every k (the crude package is k = 2). (§1.2, §2.2.)
6. **The floor of the method**: (L¹ norm of one digit's kernel)^(2d) < b, i.e. ln b ≳ 7.8, 14.5, 22.3 for
   d = 2, 3, 4 with ideal inputs (true large-value count T^(2d), kernel norm (2/π) ln b + O(1)). Bases 2 and
   10 need cancellation over h. (§1.8.)
7. `epsB_le` and `main_lower` of the exact package are generic in D but stated under `HypB`; generic
   statements (`epsB_le_gen`, `main_lower_gen`: b ≥ 1000, D ≥ 4, 2D ≤ w, N′ ≥ 64) would serve any further
   parameter family. `G_pow_le` hides the natural-number fact b^n < T^g that every package wants.

- W1 (2026-12-12, digitsum-low `vinogradov2`): the hypothesis η ≤ 1 of Lemma V′ is never used in the proof (only 0 < η, ε ≤ η/16, ηH ≥ 2); and |ν| ≤ η/8 (not strict) suffices. `coprime_approx` (Dirichlet in lowest terms) and `distInt_neg` are general facts worth one shared home (WeylLow re-proves `distInt_neg` privately because it does not import digitsum-crude).

- W2 (2026-12-12, digitsum-low `quad_main`): the class sum (i) of BLUEPRINT-T §1.4 needs no ⌊q/2⌋ bookkeeping: 1/min(ρ, q−ρ) ≤ 1/ρ + 1/(q−ρ) gives 2H_{q−1} ≤ 2(1 + ln 4M), and Claim R still holds with ln 4M (213.5 ≤ 256 at u = t = 1). Writing (1) as w_h·‖βh‖ ≤ 1/2 instead of w_h ≤ min(M, 1/(2‖βh‖)) removes the ‖βh‖ = 0 case everywhere.
