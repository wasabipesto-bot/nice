# `conj6`: a Lean 4 proof of `Niceness.conj6`

This package proves conjecture 6 of `danstoyell/nice_numbers_research` (its statement imported unchanged) in Lean 4
with Mathlib. It follows the design `LEAN610/BLUEPRINT-6.md`: the first half (prescribing low digits, Bonferroni) is that of the written proof `DAN12/C6/PROOF.md`; the equidistribution half is a different argument, designed for this formalisation (see "Departures" below).
There is no `sorry`, no `native_decide` and no added axiom. `#print axioms Conj6.conj6_holds` and
`#print axioms Conj6.T6_holds` print `[propext, Classical.choice, Quot.sound]`.

## Building

- Lean `leanprover/lean4:v4.36.0` (`lean-toolchain`), Mathlib `v4.36.0`.
- Two path dependencies must be checked out next to this directory: `../weyl-top` (library `WeylTop`, Theorem A)
  and `../digitsum-crude` (libraries `DigitSumCore`, `DigitSumCrude`; only `DigitSumCore` is imported).
- His repository is a pinned git dependency: `niceness-conjectures` = `danstoyell/nice_numbers_research` at commit
  `7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c`, `subDir = "conjectures/lean"` (`lakefile.toml`, `lake-manifest.json`).
- In a clean checkout run `lake exe cache get` first (it fetches Mathlib's prebuilt cache and his repository at the pinned commit). `lake build` builds the library `Conj6`. Then `lake env lean Check.lean` prints the axioms of `conj6_holds`, `T6_holds`
  and the main intermediate theorems. On the build machine `.lake/packages` links to `../digitsum-crude/.lake/packages`
  (the Mathlib cache is shared), so the Mathlib family is never fetched or rebuilt. Do not run `lake update`.
- Expected warnings: Mathlib's notes about the module system, unused section variables (`[DecidableEq ι]`) in `Phase`
  and `Resonance`, and the linter note "exponent … exceeds the threshold 256" at `b ^ 309` (`Phase`) and `b ^ 800`
  (`Resonance`). These numerals are never evaluated.

## The final theorem

```lean
theorem Conj6.conj6_holds : Niceness.conj6
```

His statement (`NicenessConjectures/Statements.lean`), imported unchanged at commit
`7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c`:

```lean
/-- Some fixed `θ > 1 - 1/e` such that every sufficiently large admissible base
has a root in I_b using at least `θb` distinct digit values. -/
def conj6 : Prop :=
  ∃ θ : ℝ, 1 - Real.exp (-1) < θ ∧ ∃ B : ℕ, ∀ b : ℕ, B ≤ b → Admissible b →
    ∃ n ∈ I b, θ * b ≤ distinctLetters b n
```

Nothing in this package defines a name in namespace `Niceness`, restates one of his definitions or opens `Niceness`.
Only `Bridge` imports his package; `Main` reaches it through `Bridge`. `conj6_holds` is `conj6_of_T6 T6_holds`.

## The main theorem in ordinary mathematics

`Conj6.T6` (in `Bridge`), proved as `Conj6.T6_holds` (in `Main`): **for every base b ≥ 2^100 with b mod 5 ≠ 1 there
are a natural number n and lengths ℓ₂ + ℓ₃ = b with b^(ℓ₂−1) ≤ n² < b^ℓ₂ and b^(ℓ₃−1) ≤ n³ < b^ℓ₃ (so n² and n³ have
ℓ₂ and ℓ₃ base-b digits), such that the base-b digits of n² and n³ take at least 0.633·b distinct values.** Formally
the count is over two sets of positions P₂, P₃ below the lengths, so it is a lower bound for his `distinctLetters`.

The bridge `conj6_of_T6` gives `conj6` with θ = 633/1000 (> 1 − 1/e = 0.63212…, `theta_ok`) and B = 2^100: his
`Admissible b` adds b mod 4 ≠ 3, which is not used, and n is in `I b` because the lengths add up to b (`mem_I`).

**Constants.** The proof takes **θ = 633/1000 and B = 2^100**. The written proof has θ = 0.635 and B about 2^16000.
The formal B is far smaller because the equidistribution half is a different proof (D2–D4 below) whose losses are
polynomial in b instead of a divisor bound. The formal θ is smaller because `numerics` proves 0.637·b with crude
interval arithmetic and the last step keeps a margin; the method itself gives 0.6386·b − O(log b)
(BLUEPRINT-6 §2.3).

## Module outline against the written proof

| module | lines | contents | `PROOF.md` | blueprint |
|---|---|---|---|---|
| `Bridge` | 123 | `T6`, `len_eq`, `mem_I`, `card_le_distinctLetters`, `theta_ok`, `conj6_of_T6` | §0 (i)–(iv), §7.1 | §1 |
| `Params` | 115 | ℓ, λ, κ, L, s, T₀, the good positions, P₂, P₃; `params_ok`, `good_spec`, `numerics` | §7.2, §7.4, §7.5 | §2.1, §5.11 |
| `Lead` | 103 | `lead_ok`: one leading digit c₀ and the lengths ℓ₂, ℓ₃ for all roots c₀·b^(L−1) ≤ n < (c₀+1)·b^(L−1) | replaces Lemma 1.1, Cor. 1.2 | D1, §5.1 |
| `Digits` | 56 | digit recursion and congruence (`digit_step`, `digit_pow_congr`, `root_mod`) | Lemma 2.1 | §5.2 |
| `LinCong` | 157 | counting solutions of linear congruences modulo b^λ | replaces Lemma 5.2 | D4.6, §5.3 |
| `Greedy` | 185 | the greedy completion of a prefix: 2(s−λ) distinct controlled digits | §2, Lemma 2.2 (existence only) | D4.10, §5.4 |
| `Fourier` | 398 | exact finite Fourier expansion of joint digit events, weights, ℓ¹ bound b² | replaces §4.2–4.5 | D3, §5.5 |
| `ExpSum` | 377 | cubic exponential sums with rational coefficients from `WeylTop.invTop` (`es_chain`) | replaces §3 (Lemmas 3.1–3.6, Cor. 3.7) | D2, §5.6 |
| `Phase` | 293 | the phase as a cubic in x, resonance `Res`, `es_res`: ¬Res ⇒ \|S\| < b⁻¹⁴X | Lemma 4.1 | D4.1–D4.4, §5.7 |
| `Resonance` | 267 | few prefixes resonate (`card_res_le`); the prefix by averaging (`exists_prefix`) | replaces §5 and Lemma 2.4 | D4.5–D4.8, §5.8 |
| `Equi` | 162 | joint equidistribution of 1–4 good digits (`joint_count`, error 2b⁻⁶) | Prop. 6.2 | D4.9, §5.9 |
| `Bonferroni` | 159 | order-4 Bonferroni for the number of values hit | §7.3 | §5.10 |
| `Main` | 361 | `root_spec`, `count_ge`, the real inequality `bracket_ge`, `T6_holds`, `conj6_holds` | §7.6 | §5.12 |

`Check.lean` at the package root holds the `#print axioms` lines and is not part of the library.

## Departures from the written proof (each proved in full in BLUEPRINT-6 §4)

The digit half (the greedy control of the low digits, Bonferroni, the final count) follows the written proof. **The
equidistribution half is a different proof from the written one** (D2–D4): it was designed for this formalisation
and checked independently on paper (`LEAN610/BLUEPRINT-6-CHECK.md`) before it was formalised.

- **D1.** Every root has one fixed leading digit c₀ and the form c₀·b^(L−1) + x·b^s + a with x < b^T₀, so its lengths
  are constant and x runs over all of `range (b^T₀)`. There are no real roots b^(L−1/2), no Lemma 1.1, no Cor. 1.2.
- **D2.** A cubic phase with rational coefficients whose sum over x < X is ≥ δX has all three denominators cleared by
  one integer Q ≤ b^365, from `WeylTop.invTop` in degrees 3 and 2. There is no divisor bound and δ = b⁻¹⁴.
- **D3.** The indicator of a digit value is expanded exactly on ℤ/b^(t+1); its coefficients have ℓ¹ norm ≤ b² and
  vanish at non-zero frequencies divisible by b. There is no Fejér kernel, no box and no window ladder.
- **D4.** The lowest λ = 800(⌊log₂ b⌋+1) digits of the low part are a free prefix, every resonance is a congruence
  modulo b^λ on it, and the prefix is chosen by averaging the resonant weight over all prefixes. There is no finite
  list of resonances, no tree count and no gcd(·, b^∞).

## What is reused

- **`WeylTop`** (`../weyl-top`, Theorem A): `invTop` (degrees 3 and 2), `linear_sum_bound`, `ee`, `distInt`, `weyl`
  and the lemmas of `WeylTop/Basic.lean`.
- **`DigitSumCore`** (`../digitsum-crude`), unchanged: `DigitSum.digit`, `digit_lt`, `sum_ee_div`,
  `norm_geom_ee_le`, `distInt_rat_ge`, `distInt_eq_abs`. Nothing else of the core is used.

## Not addressed

`Niceness.conj6constructive` (a fixed polynomial-time program that outputs a root using 3b/4 distinct values for
b in ℬ) is not addressed by this package.
