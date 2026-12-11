# digitsum-crude: Theorem C with crude constants, in Lean 4 + Mathlib

Libraries `DigitSumCore` (the generic Theorem B, shared with `digitsum-exact`) and `DigitSumCrude` (the crude
constants, sums of uniform digits without integrals, and the crude Theorem C). No `sorry`, no `axiom`,
no `native_decide`. Written against `DAN12/C10U/PROOF.md` (the written proof) and `LEANC/BLUEPRINT.md`
(the blueprint: the authority for every definition and statement).

## Build

Lean `v4.36.0`, Mathlib `v4.36.0` (pinned in `lake-manifest.json`), package A (`WeylTop`, Theorem A) by path
`../weyl-top`.

```
lake exe cache get          # once, only if .lake/packages is empty
lake build                  # whole package (about 18 300 jobs, almost all Mathlib replays)
lake env lean Check.lean    # axioms of the main statements
```

`Check.lean` prints `[propext, Classical.choice, Quot.sound]` for `compare`, `inversion`, `core_main`, `core_B`,
`core_rel`, `crude_coreHyp`, `crude_Eadd`, `U_flat`, `crude_C`, `crude_C_tendsto`.

## The crude Theorem C

**In ordinary mathematics.** Let d ≥ 2 and (a, e, c, f) = (a_d, e_d, c_d, f_d) the exponents of Theorem A, g := 2e + f.
Let b be an integer with b ≥ 2^(2g(2⌈log₂ g⌉ + 3)) and b ≥ 2^(2a + c + 4). Let P ∈ ℤ[X] have degree d, leading
coefficient ℓ ≥ 1 and P(n) ≥ 0 for all integers n ≥ 0; a′ ≥ 0 with ℓ ≤ b^a′; H ≥ 1 with |γ_i| ≤ H for all
coefficients γ_i, i < d; m ≥ (dH)²; w the number of base-b digits of P(m); A := max(1, ⌈log_b w⌉);
D := 2g(⌊log₂ b⌋ + 2)(a′ + A + 5); and assume w ≥ 10¹²D². Let s be an integer with |s − w(b − 1)/2| ≤ b√w/10.
Then for I = {m₁, …, m₁ + m − 1}, m₁ ∈ {0, 1}:
(b − 1)ν_I(s) = R_P(s)(1 + η) with |η| ≤ (b − 1)/m; if R_P(s) = 0 then no n ∈ I has s_b(P(n)) = s; otherwise

  #{n ∈ I : s_b(P(n)) = s} = m·(b − 1)·ν_I(s)·U_w(s)·(1 + ϑ),  |ϑ| ≤ 4·10⁵·D/√w.

And (`crude_C_tendsto`): for fixed d, b ≥ 2, P, a′ and every ε > 0 there is m₀ such that for all m ≥ m₀ the
hypothesis w ≥ 10¹²D² holds and 4·10⁵·D/√w ≤ ε and (b − 1)/m ≤ ε.

Here ν_I(s) is the proportion of n ∈ I with P(n) ≡ s (mod b − 1), R_P(s) the number of residues x mod b − 1 with
P(x) ≡ s, and U_w(s) the probability that w independent uniform digits 0, …, b − 1 sum to s.

**In Lean** (`DigitSumCrude/Main.lean`; verbatim BLUEPRINT Appendix B):

```lean
theorem crude_C (d : ℕ) (hd : 2 ≤ d) (b : ℕ)
    (hb1 : 2 ^ (2 * gE d * (2 * Nat.clog 2 (gE d) + 3)) ≤ b)
    (hb2 : 2 ^ (2 * expA d + expC d + 4) ≤ b)
    (P : ℤ[X]) (hdeg : P.natDegree = d) (hlead : 0 < P.leadingCoeff)
    (hpos : ∀ n : ℕ, 0 ≤ P.eval (n : ℤ))
    (a' : ℕ) (ha' : P.leadingCoeff ≤ (b : ℤ) ^ a')
    (H : ℕ) (hH1 : 1 ≤ H) (hH : ∀ i < d, |P.coeff i| ≤ H)
    (m : ℕ) (hm : (d * H) ^ 2 ≤ m) (m₁ : ℕ) (hm₁ : m₁ ≤ 1)
    (w : ℕ) (hw : w = (Nat.digits b (P.eval (m : ℤ)).toNat).length)
    (D : ℕ) (hD : D = Dcr d b a' (max 1 (Nat.clog b w))) (hwD : 10 ^ 12 * D ^ 2 ≤ w)
    (s : ℤ) (hs : 25 * (2 * s - w * ((b : ℤ) - 1)) ^ 2 ≤ (b : ℤ) ^ 2 * w) :
    let count := ((Ico m₁ (m₁ + m)).filter fun n : ℕ =>
      ((Nat.digits b (P.eval (n : ℤ)).toNat).sum : ℤ) = s).card
    (∃ η : ℝ, |η| ≤ ((b : ℝ) - 1) / m ∧
        ((b : ℝ) - 1) * nu b P m₁ m s = RP b P s * (1 + η)) ∧
    (RP b P s = 0 → count = 0) ∧
    (RP b P s ≠ 0 → ∃ ϑ : ℝ, |ϑ| ≤ 4 * 10 ^ 5 * D / Real.sqrt w ∧
        (count : ℝ) = m * ((b : ℝ) - 1) * nu b P m₁ m s * U b w s * (1 + ϑ))
```

`gE d = 2 * expE d + expF d` (`DigitSumCore/Exponents.lean`), `expA … expF` are package A's;
`Dcr d b a' A = 2 * gE d * (Nat.log 2 b + 2) * (a' + A + 5)`; `nu`, `RP` (`DigitSumCore/Basic.lean`) and `U`
(`DigitSumCore/Uniform.lean`, a literal count of digit strings) are as in BLUEPRINT §2.

## Outline against the written proof and the blueprint

| written proof (PROOF.md) | blueprint | Lean |
|---|---|---|
| Theorem A (§1) | package A | `WeylTop.invTop`, used as the hypothesis `InvTop` of the core |
| digit products, Lemma 2.1 | §3.3, D1 | `Core/Fourier` |
| local factor, Lemmas 3.1–3.5 | §3.4–3.5, D2, D9 | `Core/Phi`, `Core/Envelope` |
| arcs, Lemma 4.1 | §3.6, D3 | `Core/Arc` |
| transfer, Lemma 5.1 | §3.7 | `Core/Transfer` |
| rationals vs J/(b−1), Lemma 6.1 | §3.8, D5 | `Core/Smooth` |
| model, Lemmas 7.1–7.3 | §3.9–3.10, D1 | `Core/Uniform`, `Core/Model` |
| comparison, Prop. 7.5 | §3.11, D4 | `Core/Compare` (`compare`) |
| residue law, Lemma 9.1 | §3.12 | `Core/Residue` (`nu_bracket`, `RP_zero`) |
| Theorem B (i), generic | §3.13 | `Core/Generic` (`core_main`, `core_B`, `core_rel`) |
| Lemma 10.1 | §3.14, D7 | `Core/PolySize` (`poly_size`, `poly_mono`, `polyData_C`, `count_eq`) |
| sums of uniform digits (§8, replaced) | D6 | `Crude/Unimodal`, `Moments`, `MaxLip`, `Flat` (`U_flat`) |
| parameters, §7.2 / §0.3 (replaced by crude ones) | §5.2, §5.3 | `Crude/Params` (`crude_threshold`, `crude_coreHyp`, `crude_Eadd`) |
| Theorem C, §10.1 | §5.4 | `Crude/Main` (`crude_C`) |
| the limit, §10.3 | §5.5 | `Crude/Main` (`crude_C_tendsto`) |

Proof of `crude_C` (§5.4): `polyData_C` gives `PolyData` with κ₀ = 1, `count_eq` turns the count into m·Pr;
A = max(1, ⌈log_b w⌉) gives w ≤ b^A and W ≤ D² ≤ w, so `crude_coreHyp` and `crude_Eadd` apply
(E_small + E_big ≤ b^(−A−2)); `U_flat` at N = w − 2D gives the flatness pair (R = ⌊√N⌋ ≥ 0.9√w, √w ≥ 10⁶D);
`m_large` gives m ≥ 2b, so (b − 1)ν ≥ 1/2 by `nu_bracket`; `core_rel` with mlow = 1/(96bR) gives
|ϑ| ≤ 324480·D/√w + 10·D/√w.

## Departures from the written proof (BLUEPRINT §4)

- **D1** Lemma 7.3 by a finite Fourier transform over residues mod w(b − 1) + 1: no law ω_s, no integral.
- **D2** One elementary bound replaces Lemmas 3.2 and 6.2: ρ = 24/25 and τ = 1/(b + 1) for every b ≥ 10.
- **D3** The arc lemma with |α − r| (not ‖α − r‖) and constant 2 (the Lean proof gives 1).
- **D4** Small frequencies by finitely many shells with natural-number levels T(j); no infinite series.
- **D5** Stabilisation index K·(⌊log₂ b⌋ + 1) instead of ⌈λ_b K⌉ (crude package only).
- **D6** Sums of uniform digits by symmetry, unimodality, moments, Fourier maximum and Lipschitz bound, without
  integrals (crude package only): replaces the local limit theorem of §8.
- **D7** Lemma 10.1 without a derivative (two-sided bounds on m^i − n^i).
- **D8** The bounds for log 𝒟 through finite Euler products (exact package only; not used here).
- **D9** The envelope sum Σ_a g_c(a) ≤ ln b + 4 without parity cases.

## What the crude theorem does NOT give, compared with the written Theorem C

- **Narrower window:** |s − w(b − 1)/2| ≤ b√w/10 (about 0.35 standard deviations), against
  C·b·√w with 0 ≤ C ≤ 0.33√(ln w) in the written theorem; no Gaussian form of U_w(s).
- **A different error term** (larger for moderate w, smaller for very large w, so the two are not comparable): |ϑ| ≤ 4·10⁵·D/√w with D = 2g(⌊log₂ b⌋ + 2)(a′ + A + 5), against
  25(C + 1)D/√w + 0.43w^(−1/3) + 1.48b^(−1/2)w^(−0.0465) with the written D (≈ 67.6A + 190 at d = 3).
- **Thresholds:** b ≥ 2^(2g(2⌈log₂ g⌉ + 3)) and b ≥ 2^(2a+c+4) (2^220, 2^1380, 2^8284 for d = 2, 3, 4), against
  B₀(d) (2^218.4, 2^1365.1, 2^8152.3); and the range hypothesis w ≥ 10¹²D² against (α) w ≥ b or (β).
  In exchange no a′ ≤ log₂ b is needed and nothing depends on the local limit theorem.
