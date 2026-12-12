# `conj10`: a Lean 4 proof of `Niceness.conj10`

This package proves conjecture 10 of `danstoyell/nice_numbers_research` (its statement imported unchanged) in Lean 4
with Mathlib. It formalises the written proof `DAN12/C10/PROOF.md`, following the design `LEAN610/BLUEPRINT-10.md`.
There is no `sorry`, no `native_decide` and no added axiom. `#print axioms Conj10.conj10_holds` prints
`[propext, Classical.choice, Quot.sound]`.

## Building

- Lean `leanprover/lean4:v4.36.0` (`lean-toolchain`), Mathlib `v4.36.0`.
- Two path dependencies must be checked out next to this directory: `../weyl-top` (library `WeylTop`, Theorem A)
  and `../digitsum-crude` (libraries `DigitSumCore`, `DigitSumCrude`).
- His repository is a pinned git dependency: `niceness-conjectures` = `danstoyell/nice_numbers_research` at commit
  `7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c`, `subDir = "conjectures/lean"` (`lakefile.toml`, `lake-manifest.json`).
- `lake build` builds the library `Conj10`. Then `lake env lean Check.lean` prints the axioms of `conj10_holds` and
  the main intermediate theorems. On the build machine `.lake/packages` links to `../digitsum-crude/.lake/packages`
  (the Mathlib cache is shared), so the Mathlib family is never fetched or rebuilt. Do not run `lake update`.
- Expected warnings: Mathlib's notes about the module system, and the linter note "exponent … exceeds the threshold
  256" at `2 ^ 80000` (`Main`) and `2 ^ 1227`, `b ^ 1013`, `b ^ 1396` (`Params`). These numerals are never evaluated.

## The final theorem

```lean
theorem Conj10.conj10_holds : Niceness.conj10
```

His statement (`NicenessConjectures/Statements.lean`), imported unchanged at commit
`7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c`:

```lean
/-- An absolute `c > 0` such that, for all sufficiently large `b ∈ ℬ`, at least
`c·|A_b|/√b` roots in A_b have exactly `b/2` output digits below `b/2`. -/
def conj10 : Prop :=
  ∃ c : ℝ, 0 < c ∧ ∃ B : ℕ, ∀ b ∈ powTwoFamily, B ≤ b →
    c * (A b).card / Real.sqrt b ≤ ((A b).filter (fun n => lowHalfCount b n = b / 2)).card
```

Nothing in this package defines a name in namespace `Niceness`, restates one of his definitions or opens `Niceness`.
Only `Bridge` imports his package. `Main` reaches it through `Bridge`.

**Constants.** The proof takes **c = 1/8 and B = 2^80000**. The written proof has c = 0.79 and B = 2^36369. The
formal constants are weaker because of choices made for convenience:
- c = 1/8 comes from the elementary binomial bound C(2m, x) ≥ 4ᵐ/(4√m) (D8) instead of the Wallis asymptotics.
  The last step then loses a factor 2.
- k ≥ 80000 comes from the crude package's threshold lemma at g = 1600: (k+5)^3200 ≤ 2ᵏ gives G¹⁶⁰⁰ ≤ b.

## The main theorem in ordinary mathematics

`Conj10.main10` (T₁₀) is stated as follows. Let b = 2ᵏ with k ≥ 80000. Let w₂, w₃, N₁, M be natural numbers with:
- w₂ + w₃ = b, b ≤ 3w₂, b ≤ 3w₃;
- 1 ≤ M and N₁ ≤ M + 1;
- n² < b^{w₂} and n³ < b^{w₃} for N₁ ≤ n < N₁ + M;
- b^{w₂} ≤ b²M² and b^{w₃} ≤ b²M³.

These conditions are the structure `Setup`. For n = N₁ + t let S(n) be the number of the w₂ low base-b digits of n²
and the w₃ low digits of n³ that are < b/2. Then

  #{t < M : (b − 1) | n² + n³ and S(n) = b/2} ≥ #{t < M : (b − 1) | n² + n³} / (8√b).

The bridge (`I_structure` and the lemmas of `Bridge`) shows that for b = 2ᵏ with 4 ∤ k the set I_b is an interval
{N₁, …, N₁ + M − 1} with constant lengths w₂ = ⌊(2b+3)/5⌋ and w₃ = b − w₂. It also shows that A_b is the set of its
elements with (b − 1) | n² + n³, and that `lowHalfCount` is S. `conj10_holds` follows from these facts and `main10`.

## Module outline against the written proof

| module | lines | contents | `PROOF.md` | blueprint |
|---|---|---|---|---|
| `Basic` | 84 | `lowc`, `lowcE`, `Setup`, `Scnt`, `Sedge`, `Cong` | §0 notation | §6.1 |
| `Bridge` | 294 | his definitions → `Setup`, `Cong`, `Scnt`; `I_structure` | §0 (i)–(v), Lemma 1.1 | §1, §6.2, D1 |
| `Weyl2` | 418 | `InvTwo`, `invTwo : InvTwo 257 84 707 232` (γ₃ and γ₂ of a cubic Weyl sum) | §4 (Prop. 4.5) | §6.3, D3 |
| `Local` | 205 | local factor of the low-half indicator, envelope, ρ = 24/25, Lipschitz | §3 (Lemmas 3.1–3.3) | §6.4, D4 |
| `Expand` | 191 | Fourier expansion of the two digit products, congruence by characters, `chi_sub10` | §2, Lemma 1.2 | §6.5, D2.1 |
| `Transfer` | 159 | a large Z puts both frequencies on major arcs (`transfer10`) | Lemma 6.1 | §6.6, D2.2 |
| `Compare` | 602 | small frequencies (shells), large frequencies (dyadic/non-dyadic), `compare10`, `chi_compare` | §5–§7, Lemma 6.2, Prop. 7.3 | §6.7, D5, D6 |
| `Invert` | 117 | `qmod10`, finite Fourier inversion (`inversion10`) | §8 (first half) | §6.8, D7 |
| `Binom` | 120 | C(2m,m)²·4m ≥ 16ᵐ, C(2m,x) ≥ 4ᵐ/(4√m) near the centre | Lemmas 8.1, 8.2 | §6.9, D8 |
| `Params` | 286 | G, the levels Tⱼ, `hyp10` (all hypotheses of the comparison), `eadd10` (E_small + E_big ≤ b⁻²) | §9 | §5, §6.10 |
| `Main` | 195 | \|A\| ≥ M/(2b), the binomial window, `final_arith`, `main10`, `conj10_holds` | §8 (end), §0 | §5.2, §5.7, §6.11 |

`Check.lean` at the package root holds the `#print axioms` lines and is not part of the library.

## Departures from the written proof (each proved in full in BLUEPRINT-10 §4)

- **D1.** I_b is described through sixth powers of natural numbers, b^u ≤ n⁶ < b^v, with no real roots.
- **D2.** The congruence modulo b − 1 is expanded into additive characters, and the Weyl sums run over all of I_b.
  There are no residue classes and no Lemma 1.2.
- **D3.** The two-coefficient inverse theorem is deduced from `WeylTop.invTop` in degrees 3 and 2, by a finite Fourier
  expansion and Abel summation. The exponents are (257, 84, 707, 232) instead of (240, 78, 711, 232).
- **D4.** The local factor of the low-half indicator is the uniform local factor of base b/2 times a factor of
  modulus ≤ 1. So Lemmas 3.1–3.3 come from the core's lemmas on `phi`.
- **D5.** The dyadic/non-dyadic split (Lemma 6.2) is the core's `BSmooth` dichotomy at J = 0.
- **D6.** Small frequencies use natural-number levels Tⱼ = (b³2ʲ)² and one abstract shell lemma (`shells_abs`).
- **D7.** There is no integral over θ: the point probability comes from the finite Fourier transform on ℤ/(b + 1).
- **D8.** There is no Wallis product. Instead, C(2m,m)²·4m ≥ 16ᵐ and C(2m,m+y)·m ≥ C(2m,m)·(m − y²) are proved by
  induction.

## What is reused

- **`WeylTop`** (`../weyl-top`, Theorem A): `invTop` in degrees 3 and 2, `expo_table`, `ee`, `distInt`, `weyl` and the
  lemmas of `WeylTop/Basic.lean`.
- **`DigitSumCore`** (`../digitsum-crude`), unchanged:
  - the digit-product inversion and orthogonality (`digitProd_inversion`, `sum_ee_div`), coefficient extraction
    (`coeff_extract`);
  - the cell lemma, the arc-mass lemmas (`arc_mass`, `arc_mass_full`), `InArc`, `QT`, `VT`, `pT`, `sT`;
  - the lemmas on `distInt`;
  - the b-smooth dichotomy (`BSmooth`, `StabIndex`, `smooth_stab`, `not_smooth_recur`);
  - `norm_prod_sub_prod_le`, `rho_pow`, `G_pow_le`, `count_res_bound`;
  - through D4 in base b/2: `norm_phi_le_env`, `sum_env_le`, `norm_phi_le_rho`, `norm_phi_le_one`, `phi_add_int`.
- **`DigitSumCrude.Params`**: `threshold_nat` and `crude_threshold` (for G¹⁶⁰⁰ ≤ b), `log_le_G`,
  `four_mul_le_two_pow`.
- **Restated here** because they are `private` in the core: `norm_ee_sub_le`, `shell_point'`,
  `prod_le_pow_of_blocks'`, `range_split'`, `disj_split'`.
- **Redone rather than generalised:** the core's `Transfer`, `Model` and `Compare`. They are stated for a single
  polynomial, while here the frequency is a pair (h₂, h₃).
