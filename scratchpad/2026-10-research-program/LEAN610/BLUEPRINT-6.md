# BLUEPRINT-6: `Niceness.conj6` in Lean (package `conj6`)

Written 2026-12-11 from 22:46 UTC by the second blueprint designer (the first one's run was cut off; what it left
and what was kept: `BLUEPRINT-6-NOTES.md` §1). The mathematics is `DAN12/C6/PROOF.md` (cited "PROOF §x"), with
the departures of §4 below, each proved here in full. Checks behind this file: `LEAN610/blueprint6_check.py`
(output `blueprint6_check_out.txt`, cited [bc §n]) and the scratch Lake package `~/research/leanc/scratch-6/`
on eventeo (what compiled there: NOTES §4). Lean 4 v4.36.0, Mathlib v4.36.0 (rev fc4f59e5). Mathlib names in
`code font` were checked with `#check` in that Mathlib unless marked (to prove). Difficulty: ★ routine, ★★ needs
care, ★★★ long or risky.

**State of this file:** see the last section ("What is finished, what is missing"); the file is grown section by
section and is consistent at every save.

## 0. Verdict

1. **The bridge holds, and is already proved in Lean.** The written theorem (in the form T6 of §1.2) implies
   his `conj6` through his definitions: `Conj6.conj6_of_T6 : T6 → Niceness.conj6` compiles without `sorry`
   in `scratch-6/Scratch6/Bridge.lean` (120 lines, first designer's draft, re-read and rebuilt). θ = 633/1000.
2. **The Lean proof should not follow the written route for the equidistribution.** The written route (Weyl
   differencing + an explicit divisor bound, Fejér smoothing of boxes in 𝕋^d, a four-level window ladder, a
   finite list of resonances against a greedy tree of density e^{−cb}) is replaced by four departures, all
   proved in §4:
   - **D1 (roots with one leading digit).** n = c₀·b^{L−1} + x·b^s + a with x < b^{T₀}, T₀ = L − 1 − s: the
     x-range is exactly `range (b^T₀)`, the lengths ℓ(n²), ℓ(n³) are constant on it. No real roots b^{L−1/2},
     no Lemma 1.1, no Corollary 1.2.
   - **D2 (exponential sums from `WeylTop`).** A cubic phase with *rational* coefficients, summed over
     x < X with |S| ≥ δX, forces an integer 1 ≤ Q ≤ 2^68 δ^−22 that clears all three denominators
     (`WeylTop.invTop` for d = 3 and d = 2, `WeylTop.linear_sum_bound`, and `DigitSum.distInt_rat_ge`:
     a rational is either an integer or at distance ≥ 1/denominator from ℤ). No divisor bound (so no
     constant `(16000/ln 2)^{π(2^16000)}`), no Lemmas 3.1–3.5, and δ = b^−14 is polynomial in b, so only
     O(1) positions are discarded at the top of each power instead of 5δT₀.
   - **D3 (exact finite Fourier expansion, no smoothing, no windows).** The indicator of "digit t of m is c"
     is expanded exactly on ℤ/b^{t+1}; its coefficients have ℓ¹ norm ≤ b², and **vanish at every non-zero
     frequency divisible by b**. A joint event on j ≤ 4 positions is the product of j such expansions. No
     Fejér kernel, no integrals, no boxes, no window ladder, no Lemma 4.2: the only arithmetic fact about a
     frequency vector that is used is that its top non-zero frequency is not divisible by b.
   - **D4 (a free prefix; the low part chosen by averaging).** The lowest λ = 800(⌊log₂ b⌋+1) digits of a are
     free (subject to a ≡ −1 mod b), the greedy construction controls only positions λ ≤ i < s (existence of
     one completion is all that is needed), and every resonance is a congruence modulo b^λ on the prefix.
     The prefix is chosen by averaging the total weight of resonant frequency vectors over all b^{λ−1}
     prefixes: no finite list 𝓛, no tree count, no gcd(·, b^∞), no count of divisors of b^∞, and λ is
     O(log b) instead of O(b/log b).
3. **Constants (all chosen for the shortest proof):** θ = 633/1000; **B = 2^100** (the written B ≈ 2^16000);
   δ = b^−14; κ = 365; λ = 800(⌊log₂ b⌋ + 1); s = ⌊(L − 1 − λ − κ)/2⌋; 2(s − λ) controlled values;
   g = 5L − 2s − 2λ − 2κ − 7 good positions. The method gives 0.6383·b − O(1) (§5.4), so θ = 633/1000
   leaves a margin of 0.005·b for crude estimates; [bc §9].
4. **Size:** 13 modules, ≈ 3,100 lines, 6–7 relay legs after the skeleton (§6). Reused: `WeylTop.invTop`,
   `WeylTop.expo_table`, `WeylTop.linear_sum_bound`, the `distInt`/`ee` lemmas, `DigitSum.sum_ee_div`,
   `DigitSum.norm_geom_ee_le`, `DigitSum.distInt_rat_ge`, `DigitSum.distInt_eq_abs`, `DigitSum.digit`.
   Nothing else of the core (φ, envelope, arcs, `Smooth`, `Uniform`) is used.

## 1. The bridge (compiled; no `sorry`)

### 1.1 His definitions, read literally (`Basic.lean`, `Statements.lean` at `7eb2feab`)

```lean
def len (b x : ℕ) : ℕ := (Nat.digits b x).length
def word (b e₁ e₂ n : ℕ) : List ℕ := Nat.digits b (n ^ e₁) ++ Nat.digits b (n ^ e₂)
def distinctLetters (b n : ℕ) : ℕ := (word b 2 3 n).toFinset.card
def Admissible (b : ℕ) : Prop := b % 5 ≠ 1 ∧ b % 4 ≠ 3
def rootBound (b e₁ e₂ : ℕ) : ℕ := (b - 2) / (e₁ + e₂) + 1
def lengthRoots (b e₁ e₂ : ℕ) : Finset ℕ :=
  (Finset.range (b ^ rootBound b e₁ e₂)).filter (fun n => len b (n ^ e₁) + len b (n ^ e₂) = b)
abbrev I (b : ℕ) : Finset ℕ := lengthRoots b 2 3
def conj6 : Prop := ∃ θ : ℝ, 1 - Real.exp (-1) < θ ∧ ∃ B : ℕ, ∀ b : ℕ, B ≤ b → Admissible b →
    ∃ n ∈ I b, θ * b ≤ distinctLetters b n
```

Points checked (each is a lemma of `Bridge.lean`):

| question | answer | lemma |
|---|---|---|
| What is "ℓ(n²) + ℓ(n³) = b"? | `len b (n^2) + len b (n^3) = b`, `len` = length of `Nat.digits` (no leading zeros; `len b 0 = 0`). For b ≥ 2: `len b x = ℓ` iff `b^ℓ ≤ b·x ∧ x < b^ℓ` (this form has no subtraction and forces x ≠ 0, ℓ ≠ 0). | `len_eq` |
| Is the constructed n in `I b`? | `I b` also asks n < b^(rootBound b 2 3) = b^((b−2)/5+1). For **every** n with the length equation this holds (ℓ(n^e) ≥ e(ℓ(n)−1)+1 gives 5(ℓ(n)−1)+2 ≤ b). So the range costs nothing and the bridge never needs to know L. | `mem_I` |
| Which digits does `distinctLetters` count? | The distinct values in `digits(n²) ++ digits(n³)`: exactly the digits `n^e / b^i % b` at positions i < `len b (n^e)`. Zeros above the top digit are *not* letters; a count over positions below the lengths is a lower bound. | `digit_mem_digits`, `card_le_distinctLetters` |
| `Admissible`? | Only `b % 5 ≠ 1` is used (the first conjunct). | in `conj6_of_T6` |
| Casts | `θ * b ≤ distinctLetters b n` is in ℝ with θ = 633/1000: from `633 * b ≤ 1000 * D` in ℕ by `exact_mod_cast` and `linarith`. | in `conj6_of_T6` |
| θ > 1 − e⁻¹ | `Real.exp_one_lt_d9 : Real.exp 1 < 2.7182818286`, `Real.exp_neg`, so e⁻¹ > 367/1000. | `theta_ok` |
| small b, b not admissible, empty sets | B is replaced by `max B 2`; bases with b % 5 = 1 are never asked for (for them `I b = ∅`: the hypothesis `Admissible b` excludes them). | in `conj6_of_T6` |

### 1.2 T6, the theorem in convenient terms, and the bridge theorem (verbatim, compiled)

```lean
namespace Conj6
/-- `ℓ₂`, `ℓ₃`: the digit lengths of `n²`, `n³`; `P₂`, `P₃`: sets of digit positions. -/
def T6 : Prop :=
  ∃ B : ℕ, ∀ b : ℕ, B ≤ b → b % 5 ≠ 1 →
    ∃ n ℓ₂ ℓ₃ : ℕ, ℓ₂ + ℓ₃ = b ∧
      b ^ ℓ₂ ≤ b * n ^ 2 ∧ n ^ 2 < b ^ ℓ₂ ∧ b ^ ℓ₃ ≤ b * n ^ 3 ∧ n ^ 3 < b ^ ℓ₃ ∧
      ∃ P₂ P₃ : Finset ℕ, (∀ i ∈ P₂, i < ℓ₂) ∧ (∀ i ∈ P₃, i < ℓ₃) ∧
        633 * b ≤ 1000 *
          (P₂.image (fun i => n ^ 2 / b ^ i % b) ∪ P₃.image (fun i => n ^ 3 / b ^ i % b)).card

theorem len_eq {b x ℓ : ℕ} (hb : 2 ≤ b) (h1 : b ^ ℓ ≤ b * x) (h2 : x < b ^ ℓ) : Niceness.len b x = ℓ
theorem digit_mem_digits {b x i : ℕ} (hb : 2 ≤ b) (hi : i < (Nat.digits b x).length) :
    x / b ^ i % b ∈ Nat.digits b x
theorem mem_I {b n : ℕ} (hb : 2 ≤ b) (h : Niceness.len b (n ^ 2) + Niceness.len b (n ^ 3) = b) :
    n ∈ Niceness.I b
theorem card_le_distinctLetters {b n ℓ₂ ℓ₃ : ℕ} (hb : 2 ≤ b)
    (h2 : Niceness.len b (n ^ 2) = ℓ₂) (h3 : Niceness.len b (n ^ 3) = ℓ₃)
    (P₂ P₃ : Finset ℕ) (hP₂ : ∀ i ∈ P₂, i < ℓ₂) (hP₃ : ∀ i ∈ P₃, i < ℓ₃) :
    (P₂.image (fun i => n ^ 2 / b ^ i % b) ∪ P₃.image (fun i => n ^ 3 / b ^ i % b)).card
      ≤ Niceness.distinctLetters b n
theorem theta_ok : 1 - Real.exp (-1) < (633 / 1000 : ℝ)
theorem conj6_of_T6 (h : T6) : Niceness.conj6
theorem T6_holds : T6            -- the whole package
theorem conj6_holds : Niceness.conj6 := conj6_of_T6 T6_holds
end Conj6
```

All of these except `T6_holds` are proved in `scratch-6/Scratch6/Bridge.lean` (the file is to be copied into
the package as `Conj6/Bridge.lean` unchanged). Mathlib used: `Nat.length_digits`, `Nat.log_eq_of_pow_le_of_lt_pow`,
`Nat.getD_digits`, `List.getD_eq_getElem`, `List.getElem_mem`, `Nat.lt_base_pow_length_digits`, `Nat.pow_log_le_self`,
`Nat.le_log_of_pow_le`, `List.mem_toFinset`, `List.mem_append`, `Real.exp_one_lt_d9`, `Real.exp_neg`,
`lt_inv_comm₀`.

**Proof on paper that T6 ⇒ `conj6`.** Take θ = 633/1000 (`theta_ok`) and the threshold max(B, 2). Let b ≥ max(B, 2)
be admissible; then b % 5 ≠ 1, and T6 gives n, ℓ₂, ℓ₃, P₂, P₃. By `len_eq`, `len b (n²) = ℓ₂` and
`len b (n³) = ℓ₃`, so the length equation holds and `mem_I` gives n ∈ `I b`. By `card_le_distinctLetters` the
count in T6 is ≤ `distinctLetters b n`, so 633·b ≤ 1000·`distinctLetters b n` in ℕ, hence θ·b ≤ `distinctLetters b n`
in ℝ. ∎

**What the written theorem proves versus T6.** The written theorem (PROOF §0) gives, for b ≥ B with b mod 5 ≠ 1,
an n with ℓ(n²) + ℓ(n³) = b and ≥ 0.635·b distinct values among digits at positions below the lengths (§7.1 of
the proof checks that the counted positions are real digit positions). T6 is that statement with 0.633 in place
of 0.635 and with the lengths named. So the written theorem implies T6, hence `conj6`. The design below proves
T6 directly, by a shorter route.

