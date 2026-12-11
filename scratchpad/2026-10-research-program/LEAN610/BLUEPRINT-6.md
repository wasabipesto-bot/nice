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
   g = 5L − 2s − 2λ − 2κ − 7 good positions. The method gives 0.638613·b − O(log b) (§2.3), the lemma
   `numerics` proves 0.637·b, so θ = 633/1000 leaves a margin of 0.004·b for crude estimates; [bc §9].
4. **Size:** 14 modules, ≈ 3,400 lines (120 exist), 6–7 relay legs after the skeleton (§6). Reused: `WeylTop.invTop`,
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

## 2. What is proved: constants, parameters, the proof in one page

### 2.1 Constants and parameters (all natural numbers, functions of b alone)

| symbol | Lean | value | role |
|---|---|---|---|
| B | | 2^100 | threshold of T6 (`conj6` gets max(B, 2) = 2^100) |
| θ | | 633/1000 | the method gives 0.638613 − O(log b / b) (§2.3); `numerics` proves 0.637 |
| ℓ | `ell b` | `Nat.log 2 b` | 2^ℓ ≤ b < 2^(ℓ+1) |
| λ | `lam b` | 800(ℓ + 1) | number of free low digits (the prefix); also the depth of every resonance condition; 2^λ > b^800 |
| κ | `kap` | 365 | 2^80·δ^−26 ≤ b^κ; κ + 2 positions are discarded at the top of each power |
| δ | | b^−14 | the exponential sums of non-resonant frequency vectors are < δX |
| L | `LL b` | (b + 3)/5 | number of digits of the root; 5L ≥ b iff b % 5 ≠ 1 |
| s | `ss b` | (L − 1 − λ − κ)/2 | number of digits of the low part a |
| T₀ | `TT b` | L − 1 − s | number of free middle digits; X = b^T₀; T₀ ≥ s + λ + κ |
| c₀ | from `lead_ok` | 1, ⌊√b⌋ − 1, ⌊√b⌋ + 1, b − 1 for (b+3) % 5 = 0, 1, 2, 3 | leading digit of the root |
| n | | c₀·b^(L−1) + x·b^s + a, x < b^T₀, a < b^s | the root; n₀ := c₀·b^(L−1) + a, n = n₀ + x·b^s |
| a′ | | a % b^λ, with a′ % b = b − 1 | the prefix (chosen by averaging, D4) |
| controlled positions | `Ico (lam b) (ss b)` in both powers | 2(s − λ) pairwise distinct values S_a | PROOF §2 |
| good positions 𝒢 | `good b` | (2, t): s+λ ≤ t ≤ 2L−κ−4; (3, t): s+λ ≤ t ≤ 3L−κ−5 | g = 5L − 2s − 2λ − 2κ − 7 of them |
| Λ | | b² | bound for the ℓ¹ norm of the Fourier coefficients of one digit |

Numbers at the least admissible base b = 2^100 + 1 (2^100 ≡ 1 mod 5 is not admissible): λ = 80,800; s/b and
g/b agree with 0.1 and 0.8 to six decimals; the bound proved is 0.638613·b [bc §8, §9]. The discarded
positions are 4λ + 2κ + 7 = O(log b) (the written proof discards 15δ(L − s) + 2λ_written + 19 ≈ 0.0015·b +
O(b/log b)).

### 2.2 The proof in one page (each step is a module of §3; the departures are proved in §4)

Fix b ≥ 2^100 with b % 5 ≠ 1, and the parameters above.

1. **Lead (D1).** For every n with c₀·b^(L−1) ≤ n < (c₀+1)·b^(L−1): b^ℓ₂ ≤ b·n² < b^(ℓ₂+1), b^ℓ₃ ≤ b·n³ <
   b^(ℓ₃+1) with ℓ₂ + ℓ₃ = b, ℓ₂ ≥ 2L − 1, ℓ₃ ≥ 3L − 2. Every n = c₀·b^(L−1) + x·b^s + a (x < b^T₀, a < b^s)
   is in that interval because s + T₀ = L − 1.
2. **Fourier (D3).** For a set J of j ≤ 4 good positions and a digit v < b,
   1[digit_t(n^e) = v ∀(e,t) ∈ J] = Σ_𝐡 (∏ coefficients)·e(Σ_{(e,t)∈J} h_{e,t}·n^e/b^(t+1)), the sum over
   frequency vectors 𝐡 = (h_{e,t}) with h_{e,t} a centred residue modulo b^(t+1). The coefficient of 𝐡 = 0
   is b^−j; the coefficient of 𝐡 has modulus ≤ Wt(𝐡) = ∏ wt_t(h_{e,t}); Σ_𝐡 Wt(𝐡) ≤ Λ^j; and wt_t(h) = 0
   when b | h ≠ 0.
3. **ExpSum (D2) and Phase.** For 𝐡 ≠ 0 the phase is a cubic polynomial in x with rational coefficients
   γ₃ = b^3s·E₃, γ₂ = b^2s·(E₂ + 3n₀E₃), γ₁ = n₀·b^s·(2E₂ + 3n₀E₃) (PROOF Lemma 4.1). If
   |Σ_{x<X} e(phase)| ≥ δX, the chain gives 1 ≤ Q ≤ b^κ with Qγ₃, Qγ₂ ∈ ℤ and, when the top level μ of 𝐡 is
   below 2s + λ, also Qγ₁ ∈ ℤ. With 𝐀 = b^μE₂, 𝐁 = b^μE₃ (integers), that is: b^λ | Q·(c·𝐀 + 3a·𝐁) for
   c = 1 (if μ ≥ 2s + λ) or c = 2 (if μ < 2s + λ). Call this **Res(𝐡, a)**; it depends on a only through
   a′ = a % b^λ. So: ¬Res(𝐡, a) ⇒ |Σ_x e(phase)| < δX.
4. **Resonance (D4).** If Wt(𝐡) ≠ 0 then b ∤ 𝐀 or b ∤ 𝐁 (the top non-zero frequency is not divisible by b),
   hence at most 6·b^2κ·(b/2)^λ of the b^λ prefixes resonate with 𝐡. Averaging the total resonant weight
   Σ_J Σ_{𝐡 ≠ 0} Wt(𝐡)·1[Res(𝐡, a′)] over the b^(λ−1) prefixes a′ ≡ −1 (mod b), and 2^λ ≥ 6·b^758, give a
   prefix a′ for which every J has resonant weight ≤ b^−14.
5. **Greedy (PROOF §2, existence only).** The prefix a′ extends to a < b^s with a % b^λ = a′ whose squares
   and cubes have 2(s − λ) pairwise distinct digits at the positions λ ≤ i < s (at step k at most
   10(k − λ) + 5 < b digits are excluded). These are also the digits of n², n³ at those positions.
6. **Equi.** For that a, every J ⊂ 𝒢 with 1 ≤ #J ≤ 4 and every v < b:
   |#{x < X : all digits of J equal v} − X·b^−#J| ≤ X·(δΛ⁴ + b^−14) ≤ 2X·b^−6.
7. **Bonferroni (PROOF §7.3) and Numerics.** With V = {0,…,b−1} ∖ S_a (b − 2(s−λ) values) and
   ε = 2b^−6: Σ_{x<X} #{v ∈ V : v occurs at a good position} ≥ X·#V·(g/b − C(g,2)/b² + C(g,3)/b³ − C(g,4)/b⁴
   − ε·ΣC(g,j)). Adding the 2(s−λ) controlled values and using 0.1996 ≤ 2(s−λ)/b, 0.7999 ≤ g/b − 2/b − 8/b²,
   g/b ≤ 0.8: the average over x of the number of distinct values at the counted positions is ≥ 0.637·b, so
   some x has 633·b ≤ 1000·(count). That x, with P₂ = `Ico λ s ∪ Icc (s+λ) (2L−κ−4)`,
   P₃ = `Ico λ s ∪ Icc (s+λ) (3L−κ−5)`, is the witness of T6.

### 2.3 How much room each step has (the margin the brief asks about)

The written proof has 0.6378 against 0.6321. Here the bound is f = 2σ + (1 − 2σ)·P₄(γ) with σ = (s−λ)/b,
γ = g/b = 1 − 2σ − ν, ν = (4λ + 2κ + 7 − (5L − b))/b the discarded fraction, P₄(γ) = γ − γ²/2 + γ³/6 − γ⁴/24.
At σ = 0.1, ν = 0 it is 0.638613; along γ = 1 − 2σ − ν, df/dσ = 2 − 2P₄ − 2(1−2σ)P₄′ = +0.208 and
∂f/∂ν = −(1−2σ)P₄′(γ) = −0.348. Since σ = 0.1 − (1.5λ + κ/2 + O(1))/b, the total loss is
(1.70·λ + 0.80·κ + O(1))/b. Losses, in units of b, against the margin 0.638613 − 0.633 = 0.0056:

| step | loss in this design | what it could afford |
|---|---|---|
| free prefix and resonance depth (4λ positions discarded, s − λ smaller by 3λ/2) | 1.70·λ/b < 10⁻²⁴ at b ≥ 2^100 | λ up to ≈ 0.003·b |
| top positions (2κ + 7) and κ in s | 0.80·κ/b < 10⁻²⁷ | κ up to ≈ 0.006·b |
| equidistribution error ε = 2b^−6 on each joint probability | 8/b² in the bracket | any ε with ε·4g⁴ ≤ 10⁻³, i.e. ε ≤ b^−4/4000: δ could be b^−13 |
| C(g,3)/b³ ≥ (γ − 2/b)³/6 | 2/b | — |
| order of Bonferroni | 4 (order 2 gives 0.584 < 0.632: not enough; order 4 is the least that works) | — |
| interval arithmetic in `numerics` (γ ∈ [0.7999, 0.8], 2σ ≥ 0.1996) | 0.0003 | the lemma proves 0.637; 0.633 is needed |

So nothing is tight: the only real constraint is s − λ ≥ 0.0998·b and g ≥ 0.7999·b, which hold from b = 2^100
on with room 10⁻²⁵. `Params` needs one "large b" fact only: 8·10⁸·(ℓ + 1) ≤ b (§5.11).

## 3. Architecture

### 3.1 The package

Directory `~/research/leanc/conj6/` (mirror `LEAN610/conj6/`), Lake package `conj6`, library `Conj6`,
namespace `Conj6`. `lakefile.toml` and `lake-manifest.json`: copy those of `scratch-6` (they build; mathlib
`v4.36.0` = rev fc4f59e5, his package by git at `7eb2feab…` with `subDir = "conjectures/lean"`, `WeylTop` by
path `../weyl-top`, `digitsumCrude` by path `../digitsum-crude`), changing only the package and library names;
`.lake/packages` made of links to `../digitsum-crude/.lake/packages/*` plus Lake's clone of his package, as in
`scratch-6` (NOTES §4). Imports from the other packages: `WeylTop` (`ee`, `distInt`, `weyl`, `InvTop`,
`invTop`, `expo_table`, `linear_sum_bound`, the lemmas of `WeylTop/Basic.lean`), `DigitSumCore.Basic`
(`DigitSum.digit`), `DigitSumCore.Dist` (`distInt_rat_ge`, `distInt_eq_abs`, `distInt_neg`, `norm_geom_ee_le`),
`DigitSumCore.Fourier` (`sum_ee_div`). Nothing of `DigitSumCrude`.

### 3.2 Modules, contents, sizes (lines of Lean, estimated)

| module | contents (PROOF §; departure) | lines | imports | mark |
|---|---|---|---|---|
| `Bridge` | T6, the bridge lemmas, `conj6_of_T6` (exists, proved) | 120 | his `Statements` | done |
| `Lead` | `lead_ok`: leading digit and lengths, four cases (D1; replaces Lemma 1.1, Cor. 1.2) | 170 | Mathlib | ★★ |
| `Digits` | `digit_step` (Lemma 2.1), `digit_pow_congr`, digits of the root below s, `digit_lt` | 150 | Core.Basic | ★ |
| `LinCong` | `card_lin_cong_le`, `gcd_mul_le`, `gcd_pow_le_of_not_dvd` (Lemma 5.2 in the form used) | 170 | Mathlib | ★★ |
| `Greedy` | `greedy_step`, `exists_completion` (Lemmas 2.2, 2.4; existence only, from any prefix) | 260 | Digits, LinCong | ★★ |
| `Fourier` | `cen`, `sum_ee_cen`, `dcoef`, `wt`, `digit_expand`, the four facts on `wt`, `sum_wt_le`; `Freq`, `Wt`, `phase`, `joint_expand`, `sum_Wt_le` (D3; replaces 4.2–4.5) | 420 | Core.Fourier, Core.Dist | ★★ |
| `ExpSum` | `sum_classes`, `exists_class`, `es_stage3`, `es_stage2`, `es_stage1`, `es_chain` (D2; replaces §3) | 380 | WeylTop, Core.Dist | ★★★ |
| `Phase` | `lvl`, `numE`, `Res`, `phase_poly` (Lemma 4.1), `numE_spec`, `es_res` (Prop. 6.2 without cases on denominators) | 380 | Fourier, ExpSum | ★★★ |
| `Resonance` | `numE_not_dvd`, `card_res_le`, `Res_congr`, `resW`, `sum_resW_le`, `exists_prefix` (D4; replaces §5) | 330 | Phase, LinCong | ★★ |
| `Equi` | `joint_count` (Prop. 6.2, conclusion) | 220 | Resonance | ★★ |
| `Bonferroni` | `bonferroni4`, `sum_choose_count`, `bonferroni_count` (§7.3) | 240 | Mathlib | ★★ |
| `Params` | `ell`, `lam`, `kap`, `LL`, `ss`, `TT`, `good`, `P2`, `P3`; `big_b`, `params_ok`, `card_good`, `good_spec`, `numerics` (§7.4, §7.5) | 260 | Mathlib | ★ |
| `Main` | `root_spec`, `count_ge`, `T6_holds`, `conj6_holds` (§7.6) | 280 | everything | ★★ |
| `Check` | `#print axioms conj6_holds` | 10 | Main | |

Total ≈ 3,400 lines (120 exist).

### 3.3 Dependency graph, and what runs in parallel

```
Bridge ───────────────────────────────────────────────────────────────┐
Lead ─────────────────────────────────────────────────────────────────┤
Digits ─┬─ Greedy ────────────────────────────────────────────────────┤
LinCong ┴────────────────┐                                            ├─ Main ─ Check
Fourier ─┬─ Phase ─ Resonance ─ Equi ─────────────────────────────────┤
ExpSum ──┘                                                            │
Bonferroni ───────────────────────────────────────────────────────────┤
Params ───────────────────────────────────────────────────────────────┘
```

After the skeleton (every statement of §5 compiling with `sorry`; most of it exists as
`scratch-6/Scratch6/Defs.lean`), every module depends only on the *statements* of its imports, so any two
modules can be proved at the same time. `Lead`, `Digits`+`LinCong`+`Greedy`, `Bonferroni`, `Params`, `ExpSum`
and `Fourier` have no dependency on one another at all.

## 4. Departures from the written proof, proved in full

Notation: e(t) = exp(2πit) = `WeylTop.ee t`; ‖t‖ = `WeylTop.distInt t`; digit_i(m) = ⌊m/bⁱ⌋ mod b =
`DigitSum.digit b i m`. "x ∈ ℤ" for a real x means ∃ z : ℤ, x = z. All sums are finite.

### D1. Roots with one leading digit (replaces PROOF Lemma 1.1 and Corollary 1.2)

**Statement (`lead_ok`).** Let b ≥ 2^100, b mod 5 ≠ 1, L = ⌊(b+3)/5⌋, t = (b+3) mod 5 ∈ {0,1,2,3}, r = ⌊√b⌋
(`Nat.sqrt b`), and

| t | 5L | c₀ | ℓ₂ | ℓ₃ |
|---|---|---|---|---|
| 0 | b + 3 | 1 | 2L − 1 | 3L − 2 |
| 1 | b + 2 | r − 1 | 2L − 1 | 3L − 1 |
| 2 | b + 1 | r + 1 | 2L | 3L − 1 |
| 3 | b | b − 1 | 2L | 3L |

Then ℓ₂ + ℓ₃ = b, 1 ≤ c₀ < b, ℓ₂ ≥ 2L − 1, ℓ₃ ≥ 3L − 2, and every integer n with
c₀·b^(L−1) ≤ n < (c₀+1)·b^(L−1) satisfies b^ℓ₂ ≤ b·n², n² < b^ℓ₂, b^ℓ₃ ≤ b·n³, n³ < b^ℓ₃.

*Proof.* (t = 4 iff b ≡ 1 mod 5, excluded; 5L = b + 3 − t.) Put e₂ = ℓ₂ − (2L−2) ∈ {1, 2} and e₃ = ℓ₃ − (3L−3)
∈ {1, 2, 3}. Since c₀²·b^(2L−2) ≤ n² < (c₀+1)²·b^(2L−2) and c₀³·b^(3L−3) ≤ n³ < (c₀+1)³·b^(3L−3), the four
inequalities follow from the **reduced inequalities**

  (R) b^(e₂−1) ≤ c₀², (c₀+1)² ≤ b^e₂, b^(e₃−1) ≤ c₀³, (c₀+1)³ ≤ b^e₃.

t = 0 (e₂ = 1, e₃ = 1, c₀ = 1): 1 ≤ 1, 4 ≤ b, 1 ≤ 1, 8 ≤ b.
t = 1 (e₂ = 1, e₃ = 2, c₀ = r − 1): 1 ≤ c₀² (r ≥ 2); (c₀+1)² = r² ≤ b; b ≤ c₀³ because b < (r+1)² ≤ (r−1)³
(for r ≥ 5: r + 1 ≤ 2(r − 1) and 4 ≤ r − 1, so (r+1)² ≤ 4(r−1)² ≤ (r−1)³); (c₀+1)³ = r³ ≤ r²·r ≤ b·b.
t = 2 (e₂ = 2, e₃ = 2, c₀ = r + 1): b < (r+1)² = c₀²; (c₀+1)² = (r+2)² ≤ b² (r + 2 ≤ b); b ≤ c₀² ≤ c₀³;
(c₀+1)³ = (r+2)³ ≤ (2r)³ = 8r·r² ≤ b·b (r ≥ 8, so 8r ≤ r² ≤ b and r + 2 ≤ 2r).
t = 3 (e₂ = 2, e₃ = 3, c₀ = b − 1): b ≤ (b−1)²; (c₀+1)² = b²; b² ≤ (b−1)³ (b ≥ 4: (b−1)³ ≥ 3(b−1)² ≥ b² since
3(b−1)² − b² = 2b² − 6b + 3 > 0); (c₀+1)³ = b³.
The sums: 5L − 3, 5L − 2, 5L − 1, 5L equal b in the four cases. ∎ ([bc §1], 858 bases: (R) for random bases
near 2^100 and 2^300 and for 2^100 + i, i < 40; the four inequalities on the numbers themselves for all b in
64…699 with b mod 5 ≠ 1.)

**Use.** s + T₀ = L − 1, so for x < b^T₀ and a < b^s: 0 ≤ x·b^s + a < b^(L−1), and n = c₀·b^(L−1) + x·b^s + a
lies in the interval. The x-range is `range (b ^ T₀)`, X = b^T₀, for every a: no Corollary 1.2. Positions
t ≤ 2L − 2 of n² and t ≤ 3L − 3 of n³ are below the lengths. (PROOF's I_b is a longer interval; a shorter one
is enough for existence.)

### D2. Exponential sums with rational coefficients, from `WeylTop` (replaces PROOF §3: Lemmas 3.1–3.6, Cor. 3.7)

`WeylTop.invTop d hd : InvTop d (expA d) (expE d) (expC d) (expF d)` and `WeylTop.expo_table` give, for a real
polynomial phase of degree ≤ d summed over m < M with |S| ≥ δM, 0 < δ ≤ 1, M ≥ 1: an integer 1 ≤ Q ≤ 2^a·δ^−e
with ‖Q·γ_d‖ ≤ 2^c·δ^−f·M^−d, where (a, e, c, f) = (6, 2, 16, 6) for d = 2 and (31, 10, 74, 26) for d = 3.
`WeylTop.linear_sum_bound γ₀ γ₁ M : ‖Σ_{m<M} e(γ₀ + γ₁m)‖·‖γ₁‖ ≤ 1/2`. `DigitSum.distInt_rat_ge`: if x·q ∈ ℤ
(q ≥ 1) and x ∉ ℤ then ‖x‖ ≥ 1/q.

**Statement (`es_chain`).** Let γ₀,…,γ₃ be real, X ≥ 1 an integer, 0 < δ ≤ 1, φ(x) = γ₀ + γ₁x + γ₂x² + γ₃x³,
S = Σ_{x<X} e(φ(x)), and suppose |S| ≥ δX. Let M₃, M₂ ≥ 1 be integers such that
 (i) γ₃·M₃ ∈ ℤ and 2^80·δ^−26·M₃ < X³;
 (ii) for every integer Q₃ ≥ 0 with Q₃·γ₃ ∈ ℤ: Q₃²·γ₂·M₂ ∈ ℤ; and 2^80·δ^−26·M₂ < X².
Then there is an integer Q with 1 ≤ Q ≤ 2^68·δ^−22, Q·γ₃ ∈ ℤ, Q·γ₂ ∈ ℤ, and such that for every integer
M₁ ≥ 1 with γ₁·M₁ ∈ ℤ and 2^80·δ^−26·M₁ < X: Q·γ₁ ∈ ℤ.

*Proof.* Write C = 2^80·δ^−26 (≥ 1).
*Classes.* For integers Q ≥ 1 and r < Q let Y_r = #{y ≥ 0 : Qy + r < X}. Then Σ_{r<Q} Y_r = X,
S = Σ_{r<Q} S_r with S_r = Σ_{y<Y_r} e(φ(Qy + r)), and if Q ≤ X then Y_r ≥ ⌊X/Q⌋ ≥ X/(2Q) for every r. If
|S| ≥ δX there is r < Q with Y_r ≥ 1 and |S_r| ≥ δY_r: otherwise |S| ≤ Σ_{r: Y_r ≥ 1}|S_r| < δ·Σ_r Y_r = δX
(the sum is not empty because X ≥ 1). (`sum_classes`, `exists_class`.)
*Stage 1.* `invTop 3` with M = X: 1 ≤ Q₃ ≤ 2^31·δ^−10 and ‖Q₃γ₃‖ ≤ 2^74·δ^−26·X^−3. As (Q₃γ₃)·M₃ ∈ ℤ, either
Q₃γ₃ ∈ ℤ or ‖Q₃γ₃‖ ≥ 1/M₃; the second would give X³ ≤ 2^74·δ^−26·M₃ ≤ C·M₃, against (i). So Q₃γ₃ ∈ ℤ.
*Stage 2.* From (ii), X² > C ≥ (2^31·δ^−10)², so Q₃ ≤ X. For r < Q₃ and an integer y ≥ 0,
φ(Q₃y + r) − (φ(r) + β_r·y + γ₂′·y²) = (γ₃Q₃)·Q₃²·y³ + 3(γ₃Q₃)·Q₃·r·y² + 3(γ₃Q₃)·r²·y ∈ ℤ, where
γ₂′ = Q₃²γ₂ and β_r = 2γ₂Q₃r + γ₁Q₃; so S_r = Σ_{y<Y_r} e(φ(r) + β_r y + γ₂′y²). Take r with Y_r ≥ 1,
|S_r| ≥ δY_r. `invTop 2` with M = Y_r: 1 ≤ Q′ ≤ 2^6·δ^−2 and
‖Q′γ₂′‖ ≤ 2^16·δ^−6·Y_r^−2 ≤ 2^16·δ^−6·(2Q₃/X)² ≤ 2^18·δ^−6·2^62·δ^−20·X^−2 = C·X^−2.
As (Q′γ₂′)·M₂ = Q′·(Q₃²γ₂M₂) ∈ ℤ by (ii), either Q′γ₂′ ∈ ℤ or X² ≤ C·M₂, which (ii) excludes. Put
Q = Q′·Q₃². Then 1 ≤ Q ≤ 2^6·δ^−2·2^62·δ^−20 = 2^68·δ^−22, Qγ₃ = Q′Q₃·(Q₃γ₃) ∈ ℤ, Qγ₂ = Q′γ₂′ ∈ ℤ.
*Stage 3.* Let M₁ be as in the statement. Then Q ≤ 2^68·δ^−22 ≤ C·M₁ < X. For ρ < Q and an integer z ≥ 0,
φ(Qz + ρ) − (φ(ρ) + (Qγ₁)·z) = (Qγ₃)·(Q²z³ + 3Qρz² + 3ρ²z) + (Qγ₂)·(Qz² + 2ρz) ∈ ℤ, so
S_ρ = Σ_{z<Z_ρ} e(φ(ρ) + (Qγ₁)z). Take ρ with Z_ρ ≥ 1 and |S_ρ| ≥ δZ_ρ; `linear_sum_bound` gives
δ·Z_ρ·‖Qγ₁‖ ≤ 1/2, so ‖Qγ₁‖ ≤ 1/(2δZ_ρ) ≤ Q/(δX). As (Qγ₁)·M₁ ∈ ℤ, either Qγ₁ ∈ ℤ or 1/M₁ ≤ Q/(δX), i.e.
X ≤ Q·M₁/δ ≤ 2^68·δ^−23·M₁ ≤ C·M₁, which is excluded. ∎

([bc §5]: the exponent arithmetic 16 + 2 + 2·31 = 80, 6 + 2·10 = 26, 6 + 2·31 = 68, 2 + 2·10 = 22; the two
integer-valued differences on 600 random rational phases; the class sizes.)

**With δ = b^−14 and b ≥ 2^80:** C = 2^80·b^364 ≤ b^365 = b^κ and Q ≤ 2^68·b^308 ≤ b^κ.

**What is lost and gained against PROOF §3.** No divisor bound (Lemma 3.2) and no reciprocal sums (3.1); the
case analysis of Proposition 6.2 on den(α₃), den(α₂) becomes the single chain; δ is b^−14 instead of X^−δ/8,
which is why the top discard is κ + 2 positions instead of 4δT₀ and δT₀.

### D3. Exact finite Fourier expansion of digit events (replaces PROOF §4.2–4.5: windows, boxes, Fejér)

**Centred residues.** For n ≥ 1 let cen(n) = {h ∈ ℤ : −⌊n/2⌋ ≤ h < n − ⌊n/2⌋}: n consecutive integers, a
complete residue system mod n, and |h| ≤ n/2 for h ∈ cen(n). From `DigitSum.sum_ee_div`
(Σ_{k<n} e(kt/n) = n·[n | t]) by the shift h = k − ⌊n/2⌋:

 (F0) Σ_{h∈cen(n)} e(ht/n) = e(−⌊n/2⌋·t/n)·n·[n | t] = n·[n | t]  (t ∈ ℤ; when n | t the prefactor is e(integer) = 1).

**One digit.** Fix b ≥ 2, t ≥ 0, n = b^(t+1), a digit c < b. Put
 dcoef(h) = n^−1·Σ_{k<n, digit_t(k)=c} e(−hk/n),  wt(h) = n^−1·|Σ_{k<b^t} e(−hk/n)|.

 (F1) For every integer m ≥ 0: [digit_t(m) = c] = Σ_{h∈cen(n)} dcoef(h)·e(hm/n).
 *Proof.* The right side is n^−1·Σ_{k<n, digit_t(k)=c} Σ_h e(h(m−k)/n) = Σ_{k<n, digit_t(k)=c} [n | m − k]
 = [digit_t(m mod n) = c] by (F0), and digit_t(m) = digit_t(m mod b^(t+1)). ∎
 (F2) dcoef(0) = 1/b, and |dcoef(h)| = wt(h) for every h. *Proof.* {k < n : digit_t(k) = c} =
 {c·b^t + k′ : k′ < b^t}, so the sum is e(−hcb^t/n)·Σ_{k′<b^t} e(−hk′/n); at h = 0 it is b^t. ∎ (Lean needs
 only `≤`.)
 (F3) 0 ≤ wt(h) ≤ 1/b. (At most b^t terms of modulus 1.)
 (F4) For h ∈ cen(n), h ≠ 0: wt(h) ≤ 1/(2|h|). *Proof.* ‖h/n‖ = |h|/n because |h/n| ≤ 1/2
 (`DigitSum.distInt_eq_abs` with the integer 0), and `DigitSum.norm_geom_ee_le (t := h/n) (k := b^t)` gives
 |Σ_{k<b^t} e(−k·h/n)| ≤ 1/(2‖h/n‖) = n/(2|h|). ∎
 (F5) **For h ∈ cen(n), h ≠ 0, b | h: wt(h) = 0.** *Proof.* h = b·h₁, and
 Σ_{k<b^t} e(−k·bh₁/b^(t+1)) = Σ_{k<b^t} e(k·(−h₁)/b^t) = b^t·[b^t | h₁] (`sum_ee_div` with n = b^t). If
 b^t | h₁ then b^(t+1) | h, so |h| ≥ b^(t+1) > n/2, impossible in cen(n). ∎
 (F6) If t + 1 ≤ b: Σ_{h∈cen(n)} wt(h) ≤ b². *Proof.* wt(0) ≤ 1/b ≤ 1; each value |h| = j ≥ 1 occurs at
 most twice in cen(n) and j ≤ n, so Σ_{h≠0} wt(h) ≤ Σ_{j=1}^{n} 1/j ≤ 1 + ln n (`harmonic_le_one_add_log`)
 = 1 + (t+1)·ln b ≤ 1 + b·(b − 1) (`Real.log_le_sub_one_of_pos`). Total ≤ 2 + b² − b ≤ b². ∎

**Several digits.** Let ι be a finite index set with a map pos : ι → ℕ × ℕ, i ↦ (e_i, t_i) (power, position),
and digits v_i < b. A frequency vector is 𝐡 = (h_i)_{i∈ι} with h_i ∈ cen(b^(t_i+1)); Freq is the set of
them (`Fintype.piFinset`). Put Wt(𝐡) = ∏_i wt_{t_i}(h_i) and phase(𝐡, n) = Σ_i h_i·n^{e_i}/b^(t_i+1).
Multiplying (F1) over i (`Finset.prod_univ_sum`), and e(x)e(y) = e(x + y):

 (F7) [digit_{t_i}(n^{e_i}) = v_i ∀i] = Σ_{𝐡∈Freq} (∏_i dcoef_{t_i,v_i}(h_i))·e(phase(𝐡, n)).
 (F8) Σ_{𝐡∈Freq} Wt(𝐡) = ∏_i Σ_{h∈cen} wt_{t_i}(h) ≤ (b²)^#ι if every t_i + 1 ≤ b.

The term 𝐡 = 0 of (F7) is b^−#ι by (F2), and every other term has modulus ≤ Wt(𝐡).

**What is not needed any more.** No smoothing (the expansion is exact), no truncation of the frequencies (the
weights are summable with total ≤ b²), no boxes, no windows and no ladder D₀ < … < D₄: PROOF needed them to
make the *top* frequency of each power small, so that gcd(N_e, b^∞) is controlled (Lemma 4.2). Here all that
is used about a frequency vector of non-zero weight is (F5): its non-zero frequencies are not divisible by b.
D4 shows that this is enough. ([bc §4]: (F0)–(F6) numerically for b ∈ {2,…,12}, t ≤ 2.)

**Why not the core's product formula.** `DigitSum.digitProd_inversion` expands a product over *all* digits
i < w of one number with a single frequency h < b^w. It could express a joint event of one power (f_i = the
indicator at the chosen positions, 1 elsewhere), but the event here involves two numbers (n², n³), the proof
needs one frequency per chosen position with its own weight (for the ℓ¹ bound and for (F5)), and centred
frequencies (for 1/(2|h|)). The per-digit expansion (F1) costs 40 lines and gives all three directly. From
the core only the orthogonality `sum_ee_div`, the geometric sum `norm_geom_ee_le` and the `distInt` lemmas are
used; from `WeylTop` only `invTop` (d = 2, 3), `expo_table`, `linear_sum_bound` and `Basic.lean` (van der Corput
and the Vinogradov-type lemma are used only inside `invTop`).

### D4. A free prefix; resonances are congruences on the prefix; the prefix is chosen by averaging (replaces PROOF §5, §6 and Lemma 2.4)

Setting: b ≥ 2^100; natural numbers s, T, λ with 1 ≤ λ, s + λ + κ ≤ T (κ = 365); X = b^T; n₀ a natural number
coprime to b; n = n₀ + x·b^s for x < X; δ = b^−14. A configuration is (ι, pos) as in D3 with **pos injective**,
every power e_i ∈ {2, 3}, and every position *good*:
 s + λ ≤ t_i; t_i + κ + 2 ≤ 2s + 2T if e_i = 2; t_i + κ + 2 ≤ 3s + 3T if e_i = 3.

**D4.1 The phase (PROOF Lemma 4.1).** For 𝐡 ∈ Freq put E_e = Σ_{i: e_i=e} h_i/b^(t_i+1) (e = 2, 3). Then
phase(𝐡, n₀ + x·b^s) = E₂n² + E₃n³ = γ₀ + γ₁x + γ₂x² + γ₃x³ with
 γ₃ = b^(3s)·E₃, γ₂ = b^(2s)·(E₂ + 3n₀E₃), γ₁ = b^s·(2n₀E₂ + 3n₀²E₃), γ₀ = n₀²E₂ + n₀³E₃
(expand (n₀ + xb^s)² and (n₀ + xb^s)³; `ring`).

**D4.2 Level and numerators.** For 𝐡 ≠ 0 let μ = lvl(𝐡) = max{t_i + 1 : h_i ≠ 0} and
 𝐀 = numE 2 = Σ_{i: e_i=2} h_i·b^(μ−t_i−1), 𝐁 = numE 3 = Σ_{i: e_i=3} h_i·b^(μ−t_i−1)
(integers: the terms with h_i ≠ 0 have t_i + 1 ≤ μ, the others vanish whatever the truncated exponent is).
Then b^μ·E₂ = 𝐀, b^μ·E₃ = 𝐁, and μ ≥ s + λ + 1.

**D4.3 Resonance.** Res(𝐡, a) :⟺ there are c ∈ {1, 2} and an integer 1 ≤ Q ≤ b^κ with b^λ | Q·(c·𝐀 + 3a·𝐁).
It depends on a only modulo b^λ.

**Proposition D4.4 (`es_res`).** If 𝐡 ∈ Freq, 𝐡 ≠ 0 and ¬Res(𝐡, n₀), then |Σ_{x<X} e(phase(𝐡, n₀ + xb^s))| < δX.

*Proof.* Suppose |S| ≥ δX and apply `es_chain` to the γ of D4.1 with M₃ = b^(3T−κ−1), M₂ = b^(2T−κ−1).
(i) γ₃M₃ = b^(3s+3T−κ−1)·E₃ ∈ ℤ because every cube position has t_i + 1 ≤ 3s + 3T − κ − 1; and
2^80·δ^−26·M₃ = 2^80·b^364·b^(3T−366) < b^(3T) = X³ since 2^80 ≤ b < b².
(ii) γ₂ = b^(2s)E₂ + 3n₀·γ₃/b^s. If Q₃γ₃ = z ∈ ℤ then Q₃²γ₂M₂ = Q₃²·(b^(2s+2T−κ−1)E₂) + 3n₀Q₃z·b^(2T−κ−1−s),
an integer because every square position has t_i + 1 ≤ 2s + 2T − κ − 1 and 2T − κ − 1 ≥ s. And
2^80·δ^−26·M₂ < X² as in (i).
So there is 1 ≤ Q ≤ 2^68·δ^−22 ≤ b^κ with Qγ₃, Qγ₂ ∈ ℤ and the clause for M₁.
*Case μ ≥ 2s + λ.* Qγ₂ = Q·b^(2s)·(𝐀 + 3n₀𝐁)/b^μ ∈ ℤ, so b^μ | Q·b^(2s)·(𝐀 + 3n₀𝐁), so
b^(μ−2s) | Q·(𝐀 + 3n₀𝐁), so b^λ | Q·(1·𝐀 + 3n₀·𝐁): Res(𝐡, n₀) with c = 1.
*Case μ < 2s + λ.* Take M₁ = b^(μ−s) (μ > s). γ₁M₁ = n₀·(2𝐀 + 3n₀𝐁) ∈ ℤ, and
2^80·δ^−26·M₁ ≤ 2^80·b^364·b^(s+λ−1) ≤ b^(s+λ+364) < b^T = X because s + λ + 365 ≤ T. So Qγ₁ ∈ ℤ:
b^(μ−s) | Q·n₀·(2𝐀 + 3n₀𝐁), and since gcd(n₀, b) = 1, b^(μ−s) | Q·(2𝐀 + 3n₀𝐁). As μ − s ≥ λ + 1,
b^λ | Q·(2·𝐀 + 3n₀·𝐁): Res(𝐡, n₀) with c = 2. ∎

(The proposition uses neither the injectivity of pos nor anything about a. [bc §6] checks D4.1, D4.2 and the
two implications on 3,800 random vectors, including composite b. [bc §12], at toy scale only (b ∈ {4, 6, 10},
X ≤ 1296): 331 random frequency vectors for which no Q ≤ 60 clears the denominators all have |S| ≤ 0.08·X, and
a planted resonance has |S| = X and satisfies Res with c = 2, Q = 1.)

**Lemma D4.5 (`numE_not_dvd`).** If pos is injective, 𝐡 ∈ Freq, 𝐡 ≠ 0 and Wt(𝐡) ≠ 0, then b ∤ 𝐀 or b ∤ 𝐁.

*Proof.* Take i* with h_{i*} ≠ 0 and t_{i*} + 1 = μ, and e = e_{i*}. By (F5) and Wt(𝐡) ≠ 0, b ∤ h_{i*}. In
numE e the term of i* is h_{i*}·b⁰. Any other i with e_i = e and h_i ≠ 0 has t_i + 1 ≤ μ and t_i ≠ t_{i*}
(injectivity: same power, different index), so its term is divisible by b. Hence numE e ≡ h_{i*} ≢ 0 (mod b). ∎

**Lemma D4.6 (linear congruences; PROOF Lemma 5.2 in the form used; `card_lin_cong_le`, `gcd_mul_le`,
`gcd_pow_le_of_not_dvd`).** (a) For M ≥ 1 and integers u, v: #{a ∈ [0, M) : M | u + a·v} ≤ gcd(v, M) and
≤ gcd(u, M). (b) gcd(x·y, m) ≤ x·gcd(y, m) for x ≥ 1. (c) If b ∤ N then gcd(N, b^k) ≤ (b/2)^k (natural
division) for every k.

*Proof.* (a) If there is no solution both bounds hold. Let a₀ be one, g = gcd(v, M). If a is another, M | (a − a₀)v,
so (M/g) | (a − a₀)·(v/g) with gcd(M/g, v/g) = 1, so (M/g) | a − a₀: the solutions in [0, M) lie in one residue
class modulo M/g, which has exactly g elements there. And g | M | u + a₀v with g | v gives g | u, so
g | gcd(u, M) and g ≤ gcd(u, M) (≥ 1). (b) gcd(xy, m) | gcd(xy, xm) = x·gcd(y, m). (c) gcd(N, b^(k+1)) divides
gcd(N, b^k)·gcd(N, b) (a general fact: gcd(N, uv) | gcd(N, u)·gcd(N, v)), so by induction
gcd(N, b^k) | gcd(N, b)^k; and gcd(N, b) is a divisor of b other than b, hence ≤ b/2. ∎ ([bc §2].)

**Lemma D4.7 (`card_res_le`).** Under the hypotheses of D4.5, for every λ ≥ 0:
#{a < b^λ : Res(𝐡, a)} ≤ 6·b^(2κ)·(b/2)^λ.

*Proof.* For fixed c ∈ {1, 2} and 1 ≤ Q ≤ b^κ the condition is b^λ | u + a·v with u = Qc𝐀, v = 3Q𝐁. By D4.6 (a),
(b), (c): if b ∤ 𝐀 the number of a is ≤ gcd(Qc𝐀, b^λ) ≤ 2Q·(b/2)^λ; if b ∤ 𝐁 it is ≤ gcd(3Q𝐁, b^λ) ≤
3Q·(b/2)^λ. In both cases ≤ 3·b^κ·(b/2)^λ. There are 2·b^κ pairs (c, Q). ∎ ([bc §7].)

**Proposition D4.8 (`exists_prefix`).** Let b ≥ 2^100, λ ≥ 800(⌊log₂ b⌋ + 1), and let 𝒥 be a family of at most
b⁵ sets J of at most 4 pairs (e, t) with e ∈ {2, 3}, t + 1 ≤ b. For a ∈ ℕ and J ∈ 𝒥 (as the configuration
ι = J, pos = the inclusion) put resW_J(a) = Σ_{𝐡∈Freq(J), 𝐡≠0, Res(𝐡,a)} Wt(𝐡). Then there is a′ < b^λ with
a′ mod b = b − 1 and resW_J(a′) ≤ b^−14 for every J ∈ 𝒥.

*Proof.* For J ∈ 𝒥, by D4.7 (terms with Wt(𝐡) = 0 contribute nothing) and (F8):
Σ_{a<b^λ} resW_J(a) = Σ_{𝐡≠0} Wt(𝐡)·#{a < b^λ : Res(𝐡, a)} ≤ (b²)⁴·6·b^(2κ)·(b/2)^λ.
The set 𝒫 = {a′ < b^λ : a′ mod b = b − 1} has b^(λ−1) elements, resW ≥ 0, so
Σ_{a′∈𝒫} Σ_{J∈𝒥} resW_J(a′) ≤ b⁵·b⁸·6·b^(2κ)·b^λ/2^λ, and some a′ ∈ 𝒫 has
Σ_J resW_J(a′) ≤ 6·b^(2κ+14)/2^λ ≤ b^−14, because 2^λ ≥ (2^(ℓ+1))^800 > b^800 ≥ 6·b^(2κ+28) = 6·b^758. Each
resW_J(a′) is ≤ the sum. ∎

**Proposition D4.9 (`joint_count`; the conclusion of PROOF Proposition 6.2).** In the setting above, let
J be a set of j ≤ 4 good positions with every t + 1 ≤ b, suppose resW_J(n₀) ≤ b^−14, and let v < b. Then
|#{x < X : digit_t(n^e) = v ∀(e,t) ∈ J} − X·b^−j| ≤ 2X·b^−6.

*Proof.* Sum (F7) (all v_i = v) over x < X: the count is Σ_𝐡 (∏ dcoef)·S(𝐡), S(𝐡) = Σ_{x<X} e(phase(𝐡, n)).
The term 𝐡 = 0 is X·b^−j. For 𝐡 ≠ 0: |∏ dcoef| ≤ Wt(𝐡) by (F2); |S(𝐡)| ≤ X always, and |S(𝐡)| < δX if
¬Res(𝐡, n₀) (D4.4). Hence the difference is at most
δX·Σ_𝐡 Wt(𝐡) + X·resW_J(n₀) ≤ X·(b^−14·b⁸ + b^−14) ≤ 2X·b^−6. ∎

**D4.10 The greedy block above a prefix (PROOF Lemmas 2.2, 2.4, existence only; `exists_completion`).** Let
b ≥ 16, 1 ≤ λ ≤ s, 10(s − λ) ≤ b, a′ < b^λ with a′ mod b = b − 1. Then there is a < b^s with a mod b^λ = a′
such that the 2(s − λ) digits digit_i(a²), digit_i(a³), λ ≤ i < s, are pairwise distinct.

*Proof.* Induction on k from λ to s: there is a_k < b^k with a_k mod b^λ = a′ and the 2(k − λ) digits at
positions λ ≤ i < k pairwise distinct; U_k denotes their set. k = λ: a_λ = a′. Step (λ ≤ k < s): a_k ≡ −1 (mod b),
so gcd(a_k, b) = 1. For d < b put m = a_k + d·b^k. By the digit recursion (PROOF Lemma 2.1, k ≥ 1),
digit_k(m²) = (c₂ + 2a_k·d) mod b and digit_k(m³) = (c₃ + 3a_k²·d) mod b with c₂ = ⌊a_k²/b^k⌋, c₃ = ⌊a_k³/b^k⌋.
For u < b, "digit_k(m²) = u" is b | (c₂ − u) + d·2a_k: at most gcd(2a_k, b) ≤ 2 values of d (D4.6 (a), (b));
"digit_k(m³) = u" is b | (c₃ − u) + d·3a_k²: at most gcd(3a_k², b) ≤ 3; "digit_k(m²) = digit_k(m³)" is
b | (c₂ − c₃) + d·(2a_k − 3a_k²): at most gcd(a_k(2 − 3a_k), b) = gcd(3a_k − 2, b) = gcd(5, b) ≤ 5, because
3a_k − 2 + 5 = 3(a_k + 1) ≡ 0 (mod b). So at most 2·#U_k + 3·#U_k + 5 = 10(k − λ) + 5 ≤ 10(s − λ) − 5 < b
values of d are excluded; take another one and a_{k+1} = m. Then a_{k+1} < b^(k+1), a_{k+1} ≡ a_k (mod b^k), so
its digits of the square and cube at positions < k are those of a_k (a digit at position i < k of m^e depends
only on m mod b^k), and the two new digits are distinct and outside U_k. ∎ ([bc §3]: 1,188 runs from random
prefixes, b from 16 to 510; the bound 10(k−λ)+5 is attained.)

**What is lost and gained against PROOF §2, §5, §6.** Lost: 2λ controlled values (positions < λ are not
counted) and no lower bound for the number of low parts (none is needed). Gained: Lemma 2.4's count, the list
𝓛, Lemma 5.3 (divisors of b^∞ in (b^λ, b^(λ+1)], residue classes against a tree of density η₀^s), Corollary 5.4,
the three cases of Proposition 6.2 and Lemma 6.1 are all replaced by D4.4–D4.8; λ drops from ⌈Λ/ln b⌉ ≈
0.55·b/ln b to 800(⌊log₂ b⌋ + 1); and B drops from ≈ 2^16000 to 2^100.

**Why the free prefix is what makes "b ∤ numerator" sufficient.** A resonance is a congruence modulo b^λ on
a. With only b ∤ 𝐀 known, the number of residues a mod b^λ that satisfy it can be as large as (b/2)^λ, a
proportion 2^−λ: far too many to remove from a greedy tree of density ≈ e^(−b/10) (this is why PROOF needs
gcd(N_e, b^∞) ≤ H* for all primes at once, hence windows). But a proportion 2^−λ of *all* prefixes is
negligible as soon as 2^λ ≥ b^(2κ+29), and the greedy block can be built above any prefix.

## 5. Every lemma, module by module

All statements below compile with `sorry` in `scratch-6` (`Scratch6/Defs.lean` for the definitions and main
statements, `Scratch6/Defs2.lean` for the helpers; logs `build-08`, `build-11`), under

```lean
import Mathlib
import NicenessConjectures.Statements
import WeylTop
import DigitSumCore
set_option linter.unusedVariables false
open Finset WeylTop
namespace Conj6
```

Conventions. Frequency vectors are `fq : ι → ℤ` (the character `𝐡` is not a Lean identifier). A configuration
is `{ι : Type*} [Fintype ι] [DecidableEq ι] (pos : ι → ℕ × ℕ)`; `(pos i).1` is the power, `(pos i).2` the
position. `DigitSum.digit b i N = N / b ^ i % b` (argument order: base, position, number), so
`DigitSum.digit b i (n ^ 2)` is definitionally the `n ^ 2 / b ^ i % b` of T6. "x ∈ ℤ" is `∃ z : ℤ, x = z`.
**Theorems whose statement or proof contains `2 ^ 80` (or `2 ^ 74`, `2 ^ 68`, …) in ℝ need two options before
their docstring:** `set_option linter.constructorNameAsVariable false in` and `set_option maxRecDepth 20000 in`;
without them the linter, `positivity` and even the unification of two syntactically equal terms containing
`(2:ℝ) ^ 80` fail with "maximum recursion depth has been reached" (NOTES §4; `es_stage1` was proved this way).
The skeleton leg may instead hide the constants behind `noncomputable def CC (δ : ℝ) : ℝ := 2 ^ 80 * δ⁻¹ ^ 26`
and `QQ δ := 2 ^ 68 * δ⁻¹ ^ 22` with two or three lemmas about them (then change `es_chain`, `es_stage*` and
their use in `es_res` consistently; nothing else sees these constants).
Proved in the scratch package already (copy them): everything in `Bridge.lean`; `int_of_dist_lt`,
`bonferroni4`, `big_ell`, `big_b`, `numerics` (in `Defs2.lean`); `weyl3_eq`, `weyl2_eq`, `inv3`, `inv2` (the
instantiation of `WeylTop.invTop` at d = 3, 2 with the exponents (31, 10, 74, 26) and (6, 2, 16, 6)),
`cen_eq_image`, `sum_ee_cen`, `abs_le_of_mem_cen` (in `Try1.lean`); `es_stage1` (in `Try2.lean`).

### 5.1 `Lead` (D1) ★★

```lean
theorem lead_ok {b : ℕ} (hb : 2 ^ 100 ≤ b) (h5 : b % 5 ≠ 1) :
    ∃ c₀ ℓ₂ ℓ₃ : ℕ, ℓ₂ + ℓ₃ = b ∧ 1 ≤ c₀ ∧ c₀ < b ∧ 2 * LL b - 1 ≤ ℓ₂ ∧ 3 * LL b - 2 ≤ ℓ₃ ∧
      ∀ n : ℕ, c₀ * b ^ (LL b - 1) ≤ n → n < (c₀ + 1) * b ^ (LL b - 1) →
        b ^ ℓ₂ ≤ b * n ^ 2 ∧ n ^ 2 < b ^ ℓ₂ ∧ b ^ ℓ₃ ≤ b * n ^ 3 ∧ n ^ 3 < b ^ ℓ₃
```
(`LL b = (b + 3) / 5`; the module defines it locally or imports `Params`.) Plan: one generic lemma
`lead_reduce (c₀ L e₂ e₃) (hL : 1 ≤ L) (R : b^(e₂-1) ≤ c₀^2 ∧ (c₀+1)^2 ≤ b^e₂ ∧ b^(e₃-1) ≤ c₀^3 ∧ (c₀+1)^3 ≤ b^e₃)
(1 ≤ e₂) (1 ≤ e₃)` giving the four inequalities with ℓ₂ = 2L − 2 + e₂, ℓ₃ = 3L − 3 + e₃ (write n-bounds as
`c₀^2 * (b^(L-1))^2 ≤ n^2` by `Nat.pow_le_pow_left`, then `pow_add`, `pow_mul`, `Nat.mul_le_mul`), then the
four cases by `obtain` on `(b + 3) % 5` (`omega` gives 5L = b + 3 − t and excludes t = 4), with (R) of §4 D1:
`Nat.sqrt_le' : n.sqrt ^ 2 ≤ n`, `Nat.lt_succ_sqrt' : n < n.sqrt.succ ^ 2`, and r ≥ 2^50 from
`Nat.sqrt_le_sqrt` or directly from `Nat.lt_succ_sqrt'` (if r < 8 then b < 81). Polynomial inequalities in
r, b by `nlinarith` with the listed products. Pitfall: natural subtraction in `2 * L - 1`, `r - 1`: introduce
L = L' + 1, r = r' + 1 first.

### 5.2 `Digits` ★

```lean
theorem digit_mod (b i m : ℕ) : DigitSum.digit b i m = DigitSum.digit b i (m % b ^ (i + 1))
theorem digit_pow_congr {b k i : ℕ} (hi : i < k) {m m' : ℕ} (h : m % b ^ k = m' % b ^ k) (e : ℕ) :
    DigitSum.digit b i (m ^ e) = DigitSum.digit b i (m' ^ e)
theorem digit_step {b k : ℕ} (hb : 2 ≤ b) (hk : 1 ≤ k) {a d : ℕ} (ha : a < b ^ k) :
    DigitSum.digit b k ((a + d * b ^ k) ^ 2) = (a ^ 2 / b ^ k + 2 * a * d) % b ∧
      DigitSum.digit b k ((a + d * b ^ k) ^ 3) = (a ^ 3 / b ^ k + 3 * a ^ 2 * d) % b
theorem root_mod {b L s c₀ x a : ℕ} (hs : s ≤ L - 1) (ha : a < b ^ s) :
    (c₀ * b ^ (L - 1) + x * b ^ s + a) % b ^ s = a
```
`digit_mod`: `Nat.mod_mul_right_div_self : m % (n * k) / n = m / n % k` with n = b^i, k = b (`pow_succ`).
`digit_pow_congr`: `digit_mod`, then `Nat.pow_mod` and `Nat.mod_mod_of_dvd` (b^(i+1) ∣ b^k). `digit_step`
(PROOF Lemma 2.1; the hypothesis `ha` is not needed): (a + d·b^k)² = a² + (2ad + d²·b^k)·b^k by `ring`,
`Nat.add_mul_div_right`, and d²·b^k ≡ 0 (mod b) since k ≥ 1 (`Nat.add_mul_mod_self_left` after writing
b^k = b·b^(k−1)); the cube: a³ + (3a²d + 3ad²·b^k + d³·b^(2k))·b^k. `root_mod`: b^s ∣ b^(L−1),
`Nat.add_mul_mod_self_right`, `Nat.mod_eq_of_lt`. Also from the core: `DigitSum.digit_lt (i N) (hb : 0 < b)`.

### 5.3 `LinCong` (D4.6) ★★

```lean
theorem card_lin_cong_le (M : ℕ) (hM : 0 < M) (u v : ℤ) :
    ((range M).filter (fun a : ℕ => (M : ℤ) ∣ u + a * v)).card ≤ Int.gcd v M ∧
      ((range M).filter (fun a : ℕ => (M : ℤ) ∣ u + a * v)).card ≤ Int.gcd u M
theorem int_gcd_mul_le {x : ℕ} (hx : 0 < x) (y : ℤ) (m : ℕ) : Int.gcd ((x : ℤ) * y) m ≤ x * Int.gcd y m
theorem gcd_pow_le_of_not_dvd {b : ℕ} (hb : 2 ≤ b) {N : ℤ} (h : ¬ (b : ℤ) ∣ N) (k : ℕ) :
    Int.gcd N ((b ^ k : ℕ) : ℤ) ≤ (b / 2) ^ k
theorem card_prefix {b lam : ℕ} (hb : 2 ≤ b) (hl : 1 ≤ lam) :
    ((range (b ^ lam)).filter (fun a => a % b = b - 1)).card = b ^ (lam - 1)
```
`card_lin_cong_le`: g := `Int.gcd v M` > 0, M′ := M / g. Two solutions a₁, a₂ give (M:ℤ) ∣ (a₁ − a₂)·v, hence
(M′:ℤ) ∣ a₁ − a₂ (cancel g: `Int.gcd_dvd_left`, `Int.gcd_dvd_right`, coprimality of the quotients
`Int.gcd_div_gcd_div_gcd`, then `Int.dvd_of_dvd_mul_left_of_gcd_one` (to prove if absent: `IsCoprime` and
`IsCoprime.dvd_of_dvd_mul_right`)); so a ↦ a / M′ is injective on the solution set with values in `range g`
(`Finset.card_le_card_of_injOn`; a₁ ≡ a₂ mod M′ and equal quotients give a₁ = a₂ by `Nat.div_add_mod`).
Second bound: if the set is empty, trivial; else g ∣ u (from g ∣ M ∣ u + a₀v and g ∣ v), so g ∣ gcd(u, M) and
`Nat.le_of_dvd`. `int_gcd_mul_le`: `Int.gcd_eq_natAbs`, `Int.natAbs_mul`, gcd(xy, m) ∣ gcd(xy, xm) =
x·gcd(y, m) (`Nat.gcd_mul_left`, `Nat.gcd_dvd_gcd_of_dvd_right`), `Nat.le_of_dvd`. `gcd_pow_le_of_not_dvd`:
induction with `Nat.gcd_mul_right_dvd_mul_gcd k m n : k.gcd (m * n) ∣ k.gcd m * k.gcd n` giving
gcd(N, b^k) ∣ gcd(N, b)^k; gcd(N, b) ∣ b and ≠ b (else b ∣ N), so ≤ b/2 (d ∣ b, d ≠ b ⇒ b = d·q with q ≥ 2;
no Mathlib name found by `exact?`: prove it, 5 lines). `card_prefix`: bijection q ↦ b·q + (b − 1) from
`range (b^(lam−1))` (`Finset.card_bij` or `Finset.card_nbij'`), or `Nat.count_modEq_card`.

### 5.4 `Greedy` (D4.10) ★★

```lean
theorem greedy_step {b k : ℕ} (hb : 16 ≤ b) (hk : 1 ≤ k) {a : ℕ} (ha : a < b ^ k) (h1 : a % b = b - 1)
    (U : Finset ℕ) (hU : ∀ u ∈ U, u < b) (hc : 5 * U.card + 5 < b) :
    ∃ d < b, (a ^ 2 / b ^ k + 2 * a * d) % b ∉ U ∧ (a ^ 3 / b ^ k + 3 * a ^ 2 * d) % b ∉ U ∧
      (a ^ 2 / b ^ k + 2 * a * d) % b ≠ (a ^ 3 / b ^ k + 3 * a ^ 2 * d) % b
theorem exists_completion {b lam s : ℕ} (hb : 16 ≤ b) (hl : 1 ≤ lam) (hls : lam ≤ s)
    (hs : 10 * (s - lam) ≤ b) {a' : ℕ} (ha' : a' < b ^ lam) (h1 : a' % b = b - 1) :
    ∃ a : ℕ, a < b ^ s ∧ a % b ^ lam = a' ∧
      ((Ico lam s).image (fun i => DigitSum.digit b i (a ^ 2)) ∪
        (Ico lam s).image (fun i => DigitSum.digit b i (a ^ 3))).card = 2 * (s - lam)
```
`greedy_step` (PROOF Lemma 2.2): the bad set is contained in
`U.biUnion (fun u => {d < b | (b:ℤ) ∣ (c₂ - u) + d * (2a)}) ∪ U.biUnion (… 3a²) ∪ {d < b | (b:ℤ) ∣ (c₂ - c₃) + d * (2a - 3a²)}`
(translate `x % b = u` for u < b into divisibility in ℤ: `Int.emod_emod_of_dvd`, `Int.natCast_mod`,
`Nat.modEq_iff_dvd`), its cardinality is ≤ 2·#U + 3·#U + 5 by `Finset.card_union_le`, `Finset.card_biUnion_le`,
`card_lin_cong_le` and the three gcd bounds of D4.10 (gcd(a, b) = 1 from a % b = b − 1: `Nat.Coprime`,
`Nat.Coprime.gcd_mul_left_cancel`; gcd(3a − 2, b) ∣ 5 because b ∣ 3(a + 1)); a d outside it exists because
5·#U + 5 < b (`Finset.exists_mem_notMem_of_card_lt_card` on `range b`, to check). Note the hypothesis is
stated as `5 * U.card + 5 < b` with #U = 2(k − lam).
`exists_completion`: induction on k (`Nat.le_induction` from lam to s) of
`∃ a < b^k, a % b^lam = a' ∧ (… Ico lam k …).card = 2 * (k - lam)`; step by `greedy_step` (U = the union of
the two images, elements < b by `DigitSum.digit_lt`), `digit_step`, `digit_pow_congr`,
`Nat.Ico_succ_right_eq_insert_Ico`, `Finset.image_insert`, `Finset.card_insert_of_notMem`.

### 5.5 `Fourier` (D3) ★★

```lean
def cen (n : ℕ) : Finset ℤ := Finset.Ico (-((n / 2 : ℕ) : ℤ)) ((n : ℤ) - ((n / 2 : ℕ) : ℤ))
theorem abs_le_of_mem_cen {n : ℕ} {h : ℤ} (hh : h ∈ cen n) : 2 * |h| ≤ n
theorem sum_ee_cen (n : ℕ) (hn : 0 < n) (t : ℤ) :
    ∑ h ∈ cen n, ee ((h : ℝ) * (t : ℝ) / n) = if (n : ℤ) ∣ t then (n : ℂ) else 0            -- (F0)
noncomputable def dcoef (b t c : ℕ) (h : ℤ) : ℂ :=
  ((b : ℂ) ^ (t + 1))⁻¹ * ∑ k ∈ (range (b ^ (t + 1))).filter (fun k => DigitSum.digit b t k = c),
      ee (-(h : ℝ) * (k : ℝ) / (b : ℝ) ^ (t + 1))
noncomputable def wt (b t : ℕ) (h : ℤ) : ℝ :=
  ((b : ℝ) ^ (t + 1))⁻¹ * ‖∑ k ∈ range (b ^ t), ee (-(h : ℝ) * (k : ℝ) / (b : ℝ) ^ (t + 1))‖
theorem digit_expand {b : ℕ} (hb : 2 ≤ b) (t c m : ℕ) :
    (if DigitSum.digit b t m = c then (1 : ℂ) else 0) =
      ∑ h ∈ cen (b ^ (t + 1)), dcoef b t c h * ee ((h : ℝ) * (m : ℝ) / (b : ℝ) ^ (t + 1))   -- (F1)
theorem dcoef_zero {b : ℕ} (hb : 2 ≤ b) (t : ℕ) {c : ℕ} (hc : c < b) : dcoef b t c 0 = (b : ℂ)⁻¹  -- (F2)
theorem norm_dcoef_le {b : ℕ} (hb : 2 ≤ b) (t : ℕ) {c : ℕ} (hc : c < b) (h : ℤ) :
    ‖dcoef b t c h‖ ≤ wt b t h                                                               -- (F2)
theorem wt_nonneg (b t : ℕ) (h : ℤ) : 0 ≤ wt b t h
theorem wt_le_inv {b : ℕ} (hb : 2 ≤ b) (t : ℕ) (h : ℤ) : wt b t h ≤ (b : ℝ)⁻¹               -- (F3)
theorem wt_le_abs {b : ℕ} (hb : 2 ≤ b) (t : ℕ) {h : ℤ} (hh : h ∈ cen (b ^ (t + 1))) (h0 : h ≠ 0) :
    wt b t h ≤ 1 / (2 * |(h : ℝ)|)                                                           -- (F4)
theorem wt_eq_zero_of_dvd {b : ℕ} (hb : 2 ≤ b) (t : ℕ) {h : ℤ} (hh : h ∈ cen (b ^ (t + 1)))
    (h0 : h ≠ 0) (hd : (b : ℤ) ∣ h) : wt b t h = 0                                           -- (F5)
theorem sum_wt_le {b : ℕ} (hb : 2 ≤ b) {t : ℕ} (ht : t + 1 ≤ b) :
    ∑ h ∈ cen (b ^ (t + 1)), wt b t h ≤ (b : ℝ) ^ 2                                          -- (F6)

def Freq (b : ℕ) (pos : ι → ℕ × ℕ) : Finset (ι → ℤ) :=
  Fintype.piFinset (fun i => cen (b ^ ((pos i).2 + 1)))
noncomputable def Wt (b : ℕ) (pos : ι → ℕ × ℕ) (fq : ι → ℤ) : ℝ := ∏ i, wt b (pos i).2 (fq i)
noncomputable def phase (b : ℕ) (pos : ι → ℕ × ℕ) (fq : ι → ℤ) (n : ℕ) : ℝ :=
  ∑ i, (fq i : ℝ) * (n : ℝ) ^ (pos i).1 / (b : ℝ) ^ ((pos i).2 + 1)
theorem joint_expand {b : ℕ} (hb : 2 ≤ b) (pos : ι → ℕ × ℕ) (v : ι → ℕ) (n : ℕ) :
    (if ∀ i, DigitSum.digit b (pos i).2 (n ^ (pos i).1) = v i then (1 : ℂ) else 0) =
      ∑ fq ∈ Freq b pos, (∏ i, dcoef b (pos i).2 (v i) (fq i)) * ee (phase b pos fq n)       -- (F7)
theorem sum_Wt_le {b : ℕ} (hb : 2 ≤ b) (pos : ι → ℕ × ℕ) (hp : ∀ i, (pos i).2 + 1 ≤ b) :
    ∑ fq ∈ Freq b pos, Wt b pos fq ≤ ((b : ℝ) ^ 2) ^ Fintype.card ι                          -- (F8)
```
Proofs: §4 D3. `sum_ee_cen`: reindex `cen n` as the image of `range n` under k ↦ (k:ℤ) − ⌊n/2⌋
(`Finset.sum_bij'`/`sum_nbij'`, or `Finset.sum_Ico_eq_sum_range` after `Int` ↔ `ℕ`), `ee_add`, `sum_ee_div`,
and `ee_intCast` when n ∣ t. `digit_expand`: unfold `dcoef`, `Finset.mul_sum`, `Finset.sum_comm`, `← ee_add`,
`sum_ee_cen` with t := m − k, then the sum over k is `Finset.sum_ite`-style with the single k = m % n
(`Nat.modEq`/`Int.emod_emod_of_dvd`; the model is `DigitSum.digitProd_inversion`'s proof in
`DigitSumCore/Fourier.lean`), and `digit_mod`. `norm_dcoef_le`: the filter set is the image of `range (b^t)`
under k′ ↦ c·b^t + k′ (digit t of c·b^t + k′ is c for k′ < b^t, c < b: `Nat.add_mul_div_right`), `sum_image`,
factor out `ee (-(h)·c·b^t/n)` of norm 1 (`norm_ee`). `wt_le_abs`: `DigitSum.norm_geom_ee_le`,
`DigitSum.distInt_eq_abs x 0`, `abs_le_of_mem_cen`. `wt_eq_zero_of_dvd`: `sum_ee_div (b^t)` at t := −h₁.
`sum_wt_le`: split off h = 0; bound the rest by `harmonic (b^(t+1))` through |h| (the map h ↦ |h| is at most
2-to-1 on `cen n`; or split `cen n` into negative and positive parts, each ≤ harmonic); `harmonic_eq_sum_Icc`,
`harmonic_le_one_add_log`, `Real.log_pow`, `Real.log_le_sub_one_of_pos`. `joint_expand`:
`Finset.prod_ite`-free route: rewrite the indicator of ∀ as `∏ i, if … then 1 else 0` (`Finset.prod_ite_zero`
or induction), `digit_expand` in each factor, `Finset.prod_univ_sum`, `Finset.prod_mul_distrib`, and
`ee (∑ …) = ∏ ee …` (prove `ee_sum` as in the core's private lemma). `sum_Wt_le`:
`(Finset.prod_univ_sum …).symm`, `Finset.prod_le_pow_card`/`Finset.prod_le_prod` with `sum_wt_le`.

### 5.6 `ExpSum` (D2) ★★★

```lean
theorem sum_classes (F : ℕ → ℂ) (X Q : ℕ) (hQ : 0 < Q) :
    ∑ x ∈ range X, F x = ∑ r ∈ range Q, ∑ y ∈ range ((X + Q - 1 - r) / Q), F (Q * y + r)
theorem exists_class (F : ℕ → ℂ) (X Q : ℕ) (hQ : 0 < Q) (hQX : Q ≤ X) (δ : ℝ) (hδ : 0 < δ)
    (hS : δ * X ≤ ‖∑ x ∈ range X, F x‖) :
    ∃ r < Q, ∃ Y : ℕ, 1 ≤ Y ∧ (X : ℝ) ≤ 2 * Q * Y ∧ δ * Y ≤ ‖∑ y ∈ range Y, F (Q * y + r)‖
theorem int_of_dist_lt (x : ℝ) (M : ℕ) (hM : 0 < M) (h : ∃ z : ℤ, x * M = z)
    (hd : distInt x < 1 / (M : ℝ)) : ∃ z : ℤ, x = z                                  -- proved
theorem es_stage1 (γ : ℕ → ℝ) (X : ℕ) (δ : ℝ) (hδ : 0 < δ) (hδ1 : δ ≤ 1)
    (hS : δ * X ≤ ‖∑ x ∈ range X, ee (γ 0 + γ 1 * x + γ 2 * (x : ℝ) ^ 2 + γ 3 * (x : ℝ) ^ 3)‖)
    (M₃ : ℕ) (hM₃ : 0 < M₃) (h3 : ∃ z : ℤ, γ 3 * M₃ = z)
    (hX3 : 2 ^ 80 * δ⁻¹ ^ 26 * M₃ < (X : ℝ) ^ 3) :
    ∃ Q₃ : ℕ, 1 ≤ Q₃ ∧ (Q₃ : ℝ) ≤ 2 ^ 31 * δ⁻¹ ^ 10 ∧ ∃ z : ℤ, (Q₃ : ℝ) * γ 3 = z
theorem es_stage2 (γ : ℕ → ℝ) (X : ℕ) (δ : ℝ) (hδ : 0 < δ) (hδ1 : δ ≤ 1)
    (hS : …same…)
    (Q₃ : ℕ) (hQ₃ : 1 ≤ Q₃) (hQ₃le : (Q₃ : ℝ) ≤ 2 ^ 31 * δ⁻¹ ^ 10) (hz : ∃ z : ℤ, (Q₃ : ℝ) * γ 3 = z)
    (M₂ : ℕ) (hM₂ : 0 < M₂) (h2 : ∃ z : ℤ, (Q₃ : ℝ) ^ 2 * γ 2 * M₂ = z)
    (hX2 : 2 ^ 80 * δ⁻¹ ^ 26 * M₂ < (X : ℝ) ^ 2) :
    ∃ Q' : ℕ, 1 ≤ Q' ∧ (Q' : ℝ) ≤ 2 ^ 6 * δ⁻¹ ^ 2 ∧ ∃ z : ℤ, (Q' : ℝ) * ((Q₃ : ℝ) ^ 2 * γ 2) = z
theorem es_stage3 (γ : ℕ → ℝ) (X : ℕ) (δ : ℝ) (hδ : 0 < δ) (hδ1 : δ ≤ 1)
    (hS : …same…)
    (Q : ℕ) (hQ : 1 ≤ Q) (hQle : (Q : ℝ) ≤ 2 ^ 68 * δ⁻¹ ^ 22)
    (hz3 : ∃ z : ℤ, (Q : ℝ) * γ 3 = z) (hz2 : ∃ z : ℤ, (Q : ℝ) * γ 2 = z)
    (M₁ : ℕ) (hM₁ : 0 < M₁) (h1 : ∃ z : ℤ, γ 1 * M₁ = z) (hX1 : 2 ^ 80 * δ⁻¹ ^ 26 * M₁ < (X : ℝ)) :
    ∃ z : ℤ, (Q : ℝ) * γ 1 = z
theorem es_chain (γ : ℕ → ℝ) (X : ℕ) (δ : ℝ) (hδ : 0 < δ) (hδ1 : δ ≤ 1)
    (hS : …same…)
    (M₃ M₂ : ℕ) (hM₃ : 0 < M₃) (hM₂ : 0 < M₂)
    (h3 : ∃ z : ℤ, γ 3 * M₃ = z) (hX3 : 2 ^ 80 * δ⁻¹ ^ 26 * M₃ < (X : ℝ) ^ 3)
    (h2 : ∀ Q₃ : ℕ, (∃ z : ℤ, (Q₃ : ℝ) * γ 3 = z) → ∃ z : ℤ, (Q₃ : ℝ) ^ 2 * γ 2 * M₂ = z)
    (hX2 : 2 ^ 80 * δ⁻¹ ^ 26 * M₂ < (X : ℝ) ^ 2) :
    ∃ Q : ℕ, 1 ≤ Q ∧ (Q : ℝ) ≤ 2 ^ 68 * δ⁻¹ ^ 22 ∧ (∃ z : ℤ, (Q : ℝ) * γ 3 = z) ∧
      (∃ z : ℤ, (Q : ℝ) * γ 2 = z) ∧
      ∀ M₁ : ℕ, 0 < M₁ → (∃ z : ℤ, γ 1 * M₁ = z) → 2 ^ 80 * δ⁻¹ ^ 26 * M₁ < (X : ℝ) →
        ∃ z : ℤ, (Q : ℝ) * γ 1 = z
```
Also in this module, proved in `Try1.lean`/`Try2.lean`:
```lean
theorem weyl3_eq (γ : ℕ → ℝ) (X : ℕ) :
    weyl 3 γ X = ∑ x ∈ range X, ee (γ 0 + γ 1 * x + γ 2 * (x : ℝ) ^ 2 + γ 3 * (x : ℝ) ^ 3)
theorem weyl2_eq (γ : ℕ → ℝ) (X : ℕ) :
    weyl 2 γ X = ∑ x ∈ range X, ee (γ 0 + γ 1 * x + γ 2 * (x : ℝ) ^ 2)
theorem inv3 (γ : ℕ → ℝ) (M : ℕ) (hM : 1 ≤ M) (δ : ℝ) (hδ : 0 < δ) (hδ1 : δ ≤ 1)
    (h : δ * M ≤ ‖weyl 3 γ M‖) :
    ∃ Q : ℕ, 1 ≤ Q ∧ (Q : ℝ) ≤ 2 ^ 31 * δ⁻¹ ^ 10 ∧
      distInt (Q * γ 3) ≤ 2 ^ 74 * δ⁻¹ ^ 26 * ((M : ℝ)⁻¹) ^ 3
theorem inv2 (γ : ℕ → ℝ) (M : ℕ) (hM : 1 ≤ M) (δ : ℝ) (hδ : 0 < δ) (hδ1 : δ ≤ 1)
    (h : δ * M ≤ ‖weyl 2 γ M‖) :
    ∃ Q : ℕ, 1 ≤ Q ∧ (Q : ℝ) ≤ 2 ^ 6 * δ⁻¹ ^ 2 ∧
      distInt (Q * γ 2) ≤ 2 ^ 16 * δ⁻¹ ^ 6 * ((M : ℝ)⁻¹) ^ 2
```
(`inv3`: `have h3 := invTop 3 (by norm_num)`, `have ht := expo_table`, `expA 3 = 31` by
`unfold expA; rw [ht.2.2.1]`, etc., `rw … at h3`, `exact h3 γ M hM δ hδ hδ1 h`.) For stage 2 apply `inv2` to
`γ' := fun i => if i = 0 then φ r else if i = 1 then β_r else Q₃ ^ 2 * γ 2` (or `![…]`-free: any function
ℕ → ℝ with the right values at 0, 1, 2).

Proofs: §4 D2. `sum_classes`: `Finset.sum_fiberwise_of_maps_to` with g x = x % Q into `range Q`, then for each
r a bijection y ↦ Q·y + r between `range ((X + Q − 1 − r)/Q)` and `{x < X | x % Q = r}` (`Finset.sum_nbij'`,
inverse x ↦ x / Q; `Nat.div_add_mod`, `Nat.div_lt_iff_lt_mul`, `omega` does most of it once Q·y is named).
`exists_class`: by contradiction with `norm_sum_le` and `Finset.sum_lt_sum`; Y_r ≥ X / Q ≥ 1 and
X ≤ 2·Q·(X/Q) from `Nat.div_add_mod`, `Nat.mod_lt`. `es_stage1`: X ≥ 1 from hX3; `invTop 3 (by norm_num)`
applied to γ, M := X after rewriting the phase as `∑ i ∈ range 4, γ i * x ^ i`
(`simp [Finset.sum_range_succ]`; `weyl` unfolds to it); the exponents by
`have := WeylTop.expo_table` and `simp [WeylTop.expA, WeylTop.expE, WeylTop.expC, WeylTop.expF, this]`
(`expA 3 = (expo 3).1` etc.); then `int_of_dist_lt (Q₃ * γ 3) M₃` and the arithmetic
2^74·δ⁻¹^26·(X⁻¹)^3 < 1/M₃ (`div_lt_div_iff₀`, `pow_le_pow_left₀`, `one_le_inv₀` for δ⁻¹ ≥ 1). `es_stage2`:
`exists_class` with Q := Q₃ (Q₃ ≤ X from hX2: X² > 2^62·δ⁻¹^20 ≥ Q₃², `pow_le_pow_left₀`,
`lt_of_pow_lt_pow_left₀`/`abs_lt_of_sq_lt_sq`), the integer-valued difference (`ee_add`, `ee_intCast`; write
the difference as `((z * (Q₃^2 * y^3 + 3*Q₃*r*y^2 + 3*r^2*y) : ℤ) : ℝ)` and close by `push_cast; ring_nf`
after substituting `hz`), `invTop 2`, `int_of_dist_lt`. `es_stage3`: the same with `linear_sum_bound`.
`es_chain`: assemble (Q := Q' * Q₃ ^ 2; bounds by `mul_le_mul` and `ring_nf`/`norm_num` on
2^6·δ⁻¹^2·(2^31·δ⁻¹^10)^2 = 2^68·δ⁻¹^22).
**Risk** (see §7): the casts ℕ → ℝ → ℂ in the phases, and `δ⁻¹ ^ k` arithmetic. Budget one full leg.

### 5.7 `Phase` (D4.1–D4.4) ★★★

```lean
noncomputable def EE (b : ℕ) (pos : ι → ℕ × ℕ) (fq : ι → ℤ) (e : ℕ) : ℝ :=
  ∑ i, if (pos i).1 = e then (fq i : ℝ) / (b : ℝ) ^ ((pos i).2 + 1) else 0
def lvl (pos : ι → ℕ × ℕ) (fq : ι → ℤ) : ℕ :=
  (univ.filter (fun i => fq i ≠ 0)).sup (fun i => (pos i).2 + 1)
def numE (b : ℕ) (pos : ι → ℕ × ℕ) (fq : ι → ℤ) (e : ℕ) : ℤ :=
  ∑ i, if (pos i).1 = e then fq i * (b : ℤ) ^ (lvl pos fq - ((pos i).2 + 1)) else 0
def Res (b lam : ℕ) (pos : ι → ℕ × ℕ) (fq : ι → ℤ) (a : ℕ) : Prop :=
  ∃ c ∈ ({1, 2} : Finset ℤ), ∃ Q ∈ Icc 1 (b ^ kap),
    ((b : ℤ) ^ lam) ∣ (Q : ℤ) * (c * numE b pos fq 2 + (a : ℤ) * (3 * numE b pos fq 3))
theorem phase_poly (b s : ℕ) (pos : ι → ℕ × ℕ) (hpw : ∀ i, (pos i).1 = 2 ∨ (pos i).1 = 3)
    (fq : ι → ℤ) (n₀ x : ℕ) :
    phase b pos fq (n₀ + x * b ^ s) =
      ((n₀ : ℝ) ^ 2 * EE b pos fq 2 + (n₀ : ℝ) ^ 3 * EE b pos fq 3)
      + (b : ℝ) ^ s * (2 * n₀ * EE b pos fq 2 + 3 * (n₀ : ℝ) ^ 2 * EE b pos fq 3) * x
      + (b : ℝ) ^ (2 * s) * (EE b pos fq 2 + 3 * n₀ * EE b pos fq 3) * (x : ℝ) ^ 2
      + (b : ℝ) ^ (3 * s) * EE b pos fq 3 * (x : ℝ) ^ 3                                -- D4.1
theorem numE_spec {b : ℕ} (hb : 2 ≤ b) (pos : ι → ℕ × ℕ) (fq : ι → ℤ) (e : ℕ) :
    (numE b pos fq e : ℝ) = (b : ℝ) ^ lvl pos fq * EE b pos fq e                       -- D4.2
theorem lvl_ge (pos : ι → ℕ × ℕ) {fq : ι → ℤ} (h0 : fq ≠ 0) {lo : ℕ} (hlo : ∀ i, lo ≤ (pos i).2) :
    lo + 1 ≤ lvl pos fq
theorem EE_denom {b : ℕ} (hb : 2 ≤ b) (pos : ι → ℕ × ℕ) (fq : ι → ℤ) (e U : ℕ)
    (hU : ∀ i, (pos i).1 = e → (pos i).2 + 1 ≤ U) : ∃ z : ℤ, (b : ℝ) ^ U * EE b pos fq e = z
theorem es_res {b s T lam : ℕ} (hb : 2 ^ 80 ≤ b) (pos : ι → ℕ × ℕ)
    (hpw : ∀ i, (pos i).1 = 2 ∨ (pos i).1 = 3)
    (hlo : ∀ i, s + lam ≤ (pos i).2)
    (hhi2 : ∀ i, (pos i).1 = 2 → (pos i).2 + kap + 2 ≤ 2 * s + 2 * T)
    (hhi3 : ∀ i, (pos i).1 = 3 → (pos i).2 + kap + 2 ≤ 3 * s + 3 * T)
    (hT : s + lam + kap ≤ T) (hl : 1 ≤ lam)
    {n₀ : ℕ} (hn₀ : Nat.Coprime n₀ b) {fq : ι → ℤ} (hfq : fq ∈ Freq b pos) (h0 : fq ≠ 0)
    (hres : ¬ Res b lam pos fq n₀) :
    ‖∑ x ∈ range (b ^ T), ee (phase b pos fq (n₀ + x * b ^ s))‖
      < ((b : ℝ) ^ 14)⁻¹ * ((b ^ T : ℕ) : ℝ)                                           -- D4.4
```
`phase_poly`: split the sum over i by the power (`Finset.sum_ite`/`hpw`), `Finset.mul_sum`, then per term
`push_cast; ring` (the cast of `n₀ + x * b ^ s`). `numE_spec`: termwise; for fq i ≠ 0, (pos i).2 + 1 ≤ lvl
(`Finset.le_sup`), so b^(lvl − (t+1)) = b^lvl / b^(t+1) (`pow_sub₀`); for fq i = 0 both sides vanish.
`lvl_ge`: `Function.ne_iff` gives i with fq i ≠ 0, `Finset.le_sup`. `EE_denom`: termwise
b^U / b^(t+1) = b^(U−t−1) (`← pow_sub₀`, `Int.cast_pow`, `Int.cast_sum`). `es_res`: by
contradiction (`not_lt`), `es_chain` with γ := the four coefficients of `phase_poly` (as a function
`![γ₀, γ₁, γ₂, γ₃]` or `fun i => if i = 0 then … `), δ := (b^14)⁻¹ (so δ⁻¹ = b^14, `inv_inv`),
M₃ := b^(3T−κ−1), M₂ := b^(2T−κ−1); the integrality of γ₃M₃ and of Q₃²γ₂M₂ by `EE_denom` with
U := 3s+3T−κ−1 and U := 2s+2T−κ−1 (exponent bookkeeping by `← pow_add` and `omega`); the size conditions
from `hb : 2^80 ≤ b` (2^80·(b^14)^26·b^(3T−κ−1) < (b^T)^3: cast to ℕ with `exact_mod_cast` and prove in ℕ by
`Nat.pow_lt_pow_right`/`calc`); Q ≤ b^κ from Q ≤ 2^68·(b^14)^22 ≤ b^365 (`Nat.cast_le`); then the two cases
of D4.4. Turning `∃ z : ℤ, (Q:ℝ) * γ₂ = z` into `(b:ℤ)^(lvl − 2s) ∣ Q * (numE 2 + 3 * n₀ * numE 3)`: multiply
by b^lvl and use `numE_spec`, then `exact_mod_cast` to an equation in ℤ, e.g.
`(Q:ℤ) * (b:ℤ)^(2*s) * (A + 3*n₀*B) = z * (b:ℤ)^lvl`, and cancel b^(2s) (`mul_left_cancel₀`,
`pow_add`); `Int.pow_dvd_pow_iff`-free: write lvl = 2s + λ + r. The coprimality step:
`IsCoprime.dvd_of_dvd_mul_left` or `Int.dvd_of_dvd_mul_right_of_gcd_one` with
`Nat.Coprime.pow_right`/`Nat.Coprime.symm` (n₀ coprime to b^(μ−s)). **This is the longest proof of the
package; budget a full leg and split it into the lemmas `res_of_g2` (case μ ≥ 2s+λ) and `res_of_g1`.**

### 5.8 `Resonance` (D4.5–D4.8) ★★

```lean
theorem numE_not_dvd {b : ℕ} (hb : 2 ≤ b) (pos : ι → ℕ × ℕ) (hinj : Function.Injective pos)
    (hpw : ∀ i, (pos i).1 = 2 ∨ (pos i).1 = 3) {fq : ι → ℤ} (hfq : fq ∈ Freq b pos) (h0 : fq ≠ 0)
    (hW : Wt b pos fq ≠ 0) : ¬ (b : ℤ) ∣ numE b pos fq 2 ∨ ¬ (b : ℤ) ∣ numE b pos fq 3
theorem Res_congr {b lam : ℕ} (pos : ι → ℕ × ℕ) (fq : ι → ℤ) {a a' : ℕ}
    (h : a % b ^ lam = a' % b ^ lam) : Res b lam pos fq a ↔ Res b lam pos fq a'
open Classical in
theorem card_res_le {b : ℕ} (hb : 2 ≤ b) (lam : ℕ) (pos : ι → ℕ × ℕ) (hinj : Function.Injective pos)
    (hpw : ∀ i, (pos i).1 = 2 ∨ (pos i).1 = 3) {fq : ι → ℤ} (hfq : fq ∈ Freq b pos) (h0 : fq ≠ 0)
    (hW : Wt b pos fq ≠ 0) :
    (((range (b ^ lam)).filter (fun a => Res b lam pos fq a)).card : ℝ)
      ≤ 6 * (b : ℝ) ^ (2 * kap) * ((b : ℝ) / 2) ^ lam
open Classical in
noncomputable def resW (b lam : ℕ) (pos : ι → ℕ × ℕ) (a : ℕ) : ℝ :=
  ∑ fq ∈ (Freq b pos).filter (fun fq => fq ≠ 0 ∧ Res b lam pos fq a), Wt b pos fq
open Classical in
theorem sum_resW_le {b : ℕ} (hb : 2 ≤ b) (lam : ℕ) (pos : ι → ℕ × ℕ) (hinj : Function.Injective pos)
    (hpw : ∀ i, (pos i).1 = 2 ∨ (pos i).1 = 3) (hp : ∀ i, (pos i).2 + 1 ≤ b) :
    ∑ a ∈ range (b ^ lam), resW b lam pos a
      ≤ ((b : ℝ) ^ 2) ^ Fintype.card ι * (6 * (b : ℝ) ^ (2 * kap) * ((b : ℝ) / 2) ^ lam)
theorem exists_prefix {b lam : ℕ} (hb : 2 ^ 100 ≤ b) (hlam : 800 * (Nat.log 2 b + 1) ≤ lam)
    (𝒥 : Finset (Finset (ℕ × ℕ))) (h𝒥 : (𝒥.card : ℝ) ≤ (b : ℝ) ^ 5)
    (hJ : ∀ J ∈ 𝒥, J.card ≤ 4 ∧ ∀ p ∈ J, (p.1 = 2 ∨ p.1 = 3) ∧ p.2 + 1 ≤ b) :
    ∃ a' : ℕ, a' < b ^ lam ∧ a' % b = b - 1 ∧
      ∀ J ∈ 𝒥, resW b lam (fun p : J => (p : ℕ × ℕ)) a' ≤ ((b : ℝ) ^ 14)⁻¹
```
`numE_not_dvd` (D4.5): `Finset.exists_mem_eq_sup` on the non-empty filter gives i*; `wt_eq_zero_of_dvd` and
`Finset.prod_ne_zero_iff` give ¬ b ∣ fq i*; split the sum defining `numE b pos fq (pos i*).1` at i*
(`Finset.add_sum_erase`), every other term is divisible by b
(`Finset.dvd_sum`, `dvd_mul_of_dvd_right`, `dvd_pow_self` with exponent ≠ 0: for fq i ≠ 0, same power,
i ≠ i*, injectivity gives (pos i).2 ≠ (pos i*).2, and (pos i).2 + 1 ≤ lvl). `Res_congr`: (a:ℤ) ≡ a′ mod b^lam
(`Nat.modEq_iff_dvd`, `Int.natCast_dvd_natCast`), `dvd_add`, `Dvd.dvd.mul_left`. `card_res_le` (D4.7): the
filter is contained in the `biUnion` over c ∈ {1,2}, Q ∈ Icc 1 (b^κ) of
`{a < b^lam | (b^lam : ℤ) ∣ Q*c*A + a*(3*Q*B)}`; `Finset.card_biUnion_le`, `card_lin_cong_le`,
`int_gcd_mul_le`, `gcd_pow_le_of_not_dvd`, `Nat.cast_le`; the real bound ((b/2 : ℕ) : ℝ) ≤ (b:ℝ)/2 by
`Nat.cast_div_le`. `sum_resW_le`: `Finset.sum_comm`-style exchange (write `resW` as
`∑ fq ∈ Freq, Wt fq * if (fq ≠ 0 ∧ Res …) then 1 else 0` by `Finset.sum_filter`, then `Finset.sum_comm`,
`Finset.sum_boole`), `card_res_le` when Wt fq ≠ 0 (else the term is 0), `sum_Wt_le`. `exists_prefix` (D4.8):
`Finset.exists_le_of_sum_le` on `𝒫 = (range (b^lam)).filter (· % b = b − 1)` (non-empty, `card_prefix`)
comparing `∑ a′ ∈ 𝒫, ∑ J ∈ 𝒥, resW_J a′` with `∑ a′ ∈ 𝒫, (b^14)⁻¹`; `Finset.sum_le_sum_of_subset_of_nonneg`
(𝒫 ⊆ range), `sum_resW_le` for ι = ↥J (`Fintype.card_coe : Fintype.card ↥J = J.card`,
`Subtype.val_injective`), and the inequality 6·b^(2κ+14)·b^lam / 2^lam ≤ b^(lam−1)·b^−14, proved in ℕ as
`6 * b ^ 759 ≤ 2 ^ lam` from `Nat.lt_pow_succ_log_self : x < 2 ^ (Nat.log 2 x).succ` (so b^800 < 2^lam).
The dependent sum over J ∈ 𝒥 of a term whose type depends on ↥J is unproblematic (the summand is a real).

### 5.9 `Equi` (D4.9) ★★

```lean
theorem joint_count {b s T lam : ℕ} (hb : 2 ^ 100 ≤ b) (J : Finset (ℕ × ℕ)) (hJ4 : J.card ≤ 4)
    (hpw : ∀ p ∈ J, p.1 = 2 ∨ p.1 = 3) (hlo : ∀ p ∈ J, s + lam ≤ p.2)
    (hhi2 : ∀ p ∈ J, p.1 = 2 → p.2 + kap + 2 ≤ 2 * s + 2 * T)
    (hhi3 : ∀ p ∈ J, p.1 = 3 → p.2 + kap + 2 ≤ 3 * s + 3 * T)
    (hpb : ∀ p ∈ J, p.2 + 1 ≤ b) (hT : s + lam + kap ≤ T) (hl : 1 ≤ lam)
    {n₀ : ℕ} (hn₀ : Nat.Coprime n₀ b)
    (hW : resW b lam (fun p : J => (p : ℕ × ℕ)) n₀ ≤ ((b : ℝ) ^ 14)⁻¹) {v : ℕ} (hv : v < b) :
    |(((range (b ^ T)).filter
          (fun x => ∀ p ∈ J, DigitSum.digit b p.2 ((n₀ + x * b ^ s) ^ p.1) = v)).card : ℝ)
        - ((b ^ T : ℕ) : ℝ) * ((b : ℝ)⁻¹) ^ J.card|
      ≤ ((b ^ T : ℕ) : ℝ) * (2 * ((b : ℝ) ^ 6)⁻¹)
```
Proof: §4 D4.9. The count as a complex number: `Finset.sum_boole` backwards, `(∀ p ∈ J, …) ↔ ∀ p : ↥J, …`
(`Subtype.forall`), `joint_expand` with ι = ↥J, `Finset.sum_comm`; isolate fq = 0 (`Finset.sum_erase`-style:
`0 ∈ Freq` because 0 ∈ cen n for n ≥ 1), `dcoef_zero`, `Finset.prod_const`, `Finset.card_univ`,
`Fintype.card_coe`; `norm_sum_le`, `norm_mul`, `Finset.norm_prod_le`/`norm_prod`, `norm_dcoef_le`; for the
exponential sum: `es_res` if ¬Res, else the trivial bound `norm_sum_le` with `norm_ee`. Real part: the count
is real, so |count − main| = ‖(count : ℂ) − main‖ (`Complex.norm_real`/`Complex.ofReal` casts). Finally
(b^14)⁻¹·(b²)^#J + (b^14)⁻¹ ≤ 2·(b^6)⁻¹ since #J ≤ 4 (`pow_le_pow_right₀`, `inv_le_inv₀`).

### 5.10 `Bonferroni` (PROOF §7.3) ★★

```lean
theorem bonferroni4 (c : ℕ) :
    c + c.choose 3 ≤ (if c = 0 then 0 else 1) + c.choose 2 + c.choose 4                  -- proved
theorem sum_choose_count {P : Type*} [DecidableEq P] (G : Finset P) (X : ℕ) (val : P → ℕ → ℕ) (v j : ℕ) :
    ∑ x ∈ range X, ((G.filter (fun p => val p x = v)).card.choose j)
      = ∑ J ∈ G.powersetCard j, ((range X).filter (fun x => ∀ p ∈ J, val p x = v)).card
theorem bonferroni_count {P : Type*} [DecidableEq P] (G : Finset P) (X b : ℕ) (hb : 0 < b)
    (val : P → ℕ → ℕ) (V : Finset ℕ) (ε : ℝ) (hε : 0 ≤ ε)
    (h : ∀ J ∈ G.powerset, 1 ≤ J.card → J.card ≤ 4 → ∀ v ∈ V,
      |(((range X).filter (fun x => ∀ p ∈ J, val p x = v)).card : ℝ) - X * ((b : ℝ)⁻¹) ^ J.card|
        ≤ X * ε) :
    (X : ℝ) * V.card *
        ((G.card : ℝ) / b - (G.card.choose 2 : ℝ) / (b : ℝ) ^ 2 + (G.card.choose 3 : ℝ) / (b : ℝ) ^ 3
          - (G.card.choose 4 : ℝ) / (b : ℝ) ^ 4
          - ε * ((G.card : ℝ) + G.card.choose 2 + G.card.choose 3 + G.card.choose 4))
      ≤ ∑ x ∈ range X, ((V.filter (fun v => ∃ p ∈ G, val p x = v)).card : ℝ)
```
`sum_choose_count`: `← Finset.card_powersetCard`, then `Finset.card_eq_sum_ones`/`Finset.sum_boole` on both
sides and `Finset.sum_comm`; the membership fact `J ∈ powersetCard j (G.filter q) ↔ J ∈ powersetCard j G ∧
∀ p ∈ J, q p` (`Finset.mem_powersetCard`, `Finset.subset_filter`-style: `Finset.subset_iff`,
`Finset.mem_filter`); no Mathlib lemma `powersetCard_filter` exists. `bonferroni_count`: for each x and v,
with c := #(G.filter (val · x = v)): `(V.filter (∃ p ∈ G, …)).card = ∑ v ∈ V, if c_v ≠ 0 then 1 else 0`
(`Finset.card_filter`, `Finset.card_pos`), `bonferroni4` cast to ℝ, sum over x and v, `sum_choose_count`
for j = 1, 2, 3, 4 (`Nat.choose_one_right` for j = 1), the hypothesis `h` on each J ∈ powersetCard j G
(|J| = j), `Finset.card_powersetCard`, `abs_le` to split the two-sided bound; signs: lower bounds for
j = 1, 3, upper bounds for j = 2, 4.

### 5.11 `Params` (PROOF §7.2, §7.4, §7.5) ★

```lean
def ell (b : ℕ) : ℕ := Nat.log 2 b
def lam (b : ℕ) : ℕ := 800 * (ell b + 1)
def kap : ℕ := 365
def LL (b : ℕ) : ℕ := (b + 3) / 5
def ss (b : ℕ) : ℕ := (LL b - 1 - lam b - kap) / 2
def TT (b : ℕ) : ℕ := LL b - 1 - ss b
def good (b : ℕ) : Finset (ℕ × ℕ) :=
  ({2} : Finset ℕ) ×ˢ Icc (ss b + lam b) (2 * LL b - kap - 4) ∪
    ({3} : Finset ℕ) ×ˢ Icc (ss b + lam b) (3 * LL b - kap - 5)
def P2 (b : ℕ) : Finset ℕ := Ico (lam b) (ss b) ∪ Icc (ss b + lam b) (2 * LL b - kap - 4)
def P3 (b : ℕ) : Finset ℕ := Ico (lam b) (ss b) ∪ Icc (ss b + lam b) (3 * LL b - kap - 5)
theorem big_ell (l : ℕ) (hl : 100 ≤ l) : 8 * 10 ^ 8 * (l + 1) ≤ 2 ^ l                    -- proved
theorem big_b {b : ℕ} (hb : 2 ^ 100 ≤ b) : 8 * 10 ^ 8 * (Nat.log 2 b + 1) ≤ b             -- proved
theorem params_ok {b : ℕ} (hb : 2 ^ 100 ≤ b) (h5 : b % 5 ≠ 1) :
    1 ≤ lam b ∧ lam b ≤ ss b ∧ ss b + lam b + kap ≤ TT b ∧ ss b + TT b = LL b - 1 ∧
      10 * (ss b - lam b) ≤ b ∧ b ≤ 5 * LL b ∧ 3 * LL b ≤ b ∧
      (good b).card = 5 * LL b - 2 * ss b - 2 * lam b - 2 * kap - 7 ∧
      1996 * b ≤ 10000 * (2 * (ss b - lam b)) ∧ 2 * (ss b - lam b) ≤ b ∧
      7999 * b + 30000 ≤ 10000 * (good b).card ∧ 10 * (good b).card ≤ 8 * b
theorem numerics {y G β : ℝ} (hy : (1996 : ℝ) / 10000 ≤ y) (hy1 : y ≤ 1)
    (hG : (7999 : ℝ) / 10000 ≤ G - β) (hG1 : G ≤ 8 / 10) (hβ : 0 ≤ β) (hβ1 : β ≤ 1 / 10000) :
    (637 : ℝ) / 1000 ≤ y + (1 - y) * (G - G ^ 2 / 2 + (G - β) ^ 3 / 6 - G ^ 4 / 24 - β)  -- proved
```
`params_ok`: `have h := big_b hb` (so 800·10⁶·(ℓ+1) ≤ b, i.e. 10⁶·lam b ≤ b), unfold everything, and
`omega` (it handles `/ 5`, `/ 2`, `% 5`, truncated subtraction; give it `2^100 ≤ b` as
`1267650600228229401496703205376 ≤ b` by `norm_num at hb`). The cardinality of `good b`:
`Finset.card_union_of_disjoint` (the first components differ: `Finset.disjoint_left`), `Finset.card_product`,
`Finset.card_singleton`, `Nat.card_Icc`, then `omega`. If one `omega` call is too slow, split into the
linear facts about L, λ, s, T first. [bc §8] checks all twelve facts on 388 bases from 2^100 to 2^420.
Also needed by `Main` and immediate from the definitions (`simp [good]` + `omega`): for p ∈ good b:
p.1 = 2 ∨ p.1 = 3, ss b + lam b ≤ p.2, the two top inequalities (with s + T = L − 1), p.2 + 1 ≤ b
(3L ≤ b), and p.2 < 2L − 1 resp. < 3L − 2 (state them as one lemma `good_spec`).

### 5.12 `Main` (PROOF §7.6) ★★

`theorem T6_holds : T6`, by `refine ⟨2 ^ 100, fun b hb h5 => ?_⟩` and then, in this order:

1. `obtain ⟨hl1, hls, hT, hsT, hgr, h5L, h3L, hcard, hy, hy1, hG, hG1⟩ := params_ok hb h5`;
   `obtain ⟨c₀, ℓ₂, ℓ₃, hsum, hc1, hcb, hℓ₂, hℓ₃, hlen⟩ := lead_ok hb h5`.
2. 𝒥 := `(good b).powerset.filter (fun J => 1 ≤ J.card ∧ J.card ≤ 4)`; #𝒥 ≤ b⁵ (𝒥 ⊆ ⋃_{j=1..4}
   `powersetCard j`, `Finset.card_powersetCard`, `Nat.choose_le_pow`, g ≤ b, 4·b⁴ ≤ b⁵).
   `obtain ⟨a', ha', ha'1, hres⟩ := exists_prefix hb le_rfl 𝒥 … …` (with `lam := lam b`; `ell` unfolds).
3. `obtain ⟨a, ha, haa', hctl⟩ := exists_completion (by omega) hl1 hls hgr ha' ha'1`.
4. n₀ := c₀ * b ^ (LL b − 1) + a; `Nat.Coprime n₀ b` (n₀ % b = b − 1 because a % b = a′ % b = b − 1 and
   b ∣ b^(L−1), L − 1 ≥ 1; then `Nat.Coprime` from n₀ + 1 ≡ 0: gcd(n₀, b) ∣ 1). n(x) := n₀ + x * b ^ ss b =
   the root `c₀ * b ^ (LL b − 1) + x * b ^ ss b + a` (`ring`/`omega`); for x < b^(TT b):
   c₀·b^(L−1) ≤ n(x) < (c₀+1)·b^(L−1) (x·b^s + a < b^T·b^s = b^(L−1), `pow_add`), so `hlen` applies.
5. For J ∈ 𝒥: `resW … n₀ = resW … a'` by `Res_congr` (n₀ % b^lam = a % b^lam = a′: `root_mod`-style), so
   `joint_count` gives the hypothesis `h` of `bonferroni_count` with G := good b, X := b^(TT b),
   val p x := `DigitSum.digit b p.2 (n(x) ^ p.1)`, V := `range b \ S` where
   S := `(Ico (lam b) (ss b)).image (digit of a²) ∪ … (a³)` (#S = 2(s − λ), S ⊆ range b, so
   #V = b − 2(s − λ): `Finset.card_sdiff`), ε := 2·(b^6)⁻¹.
6. For every x < X the T6-count D(x) := `(P2 b).image (fun i => n(x)^2 / b^i % b) ∪ (P3 b).image (…^3…)`
   has `2 * (ss b - lam b) + (V.filter (fun v => ∃ p ∈ good b, val p x = v)).card ≤ D(x).card`: S ⊆ D(x)
   (digits of n(x)^e at positions i < s are those of a^e: `digit_pow_congr` with `root_mod`), the hit values
   are in D(x) (a good position (2, t) has t ∈ P2 b, etc.), and S is disjoint from V
   (`Finset.card_union_of_disjoint`, `Finset.card_le_card`).
7. Sum over x, `bonferroni_count`, then the real-number inequality: with g := (good b).card,
   y := 2(s−λ)/b, G := g/b, β := 2/b + 8/b²: C(g,2)/b² ≤ G²/2 and C(g,4)/b⁴ ≤ G⁴/24
   (`Nat.choose_le_pow_div`), C(g,3)/b³ ≥ (G − 2/b)³/6 (`Nat.descFactorial_eq_factorial_mul_choose`:
   6·C(g,3) = g(g−1)(g−2) ≥ (g−2)³; or by `Nat.choose_succ_succ'` thrice), ε·(g + C(g,2) + C(g,3) + C(g,4)) ≤
   2b^−6·4g⁴ ≤ 8/b² (`Nat.choose_le_pow`), then `numerics` (its hypotheses are `hy`, `hy1`, `hG`, `hG1` of
   `params_ok` divided by b; β ≤ 10⁻⁴ from b ≥ 2^100) gives
   ∑_{x<X} D(x).card ≥ X·b·637/1000.
8. `Finset.exists_le_of_sum_le` (or by contradiction with `Finset.sum_lt_sum`): some x < X has
   633·b ≤ 1000·D(x).card. Witness: n(x), ℓ₂, ℓ₃, `hsum`, the four inequalities from `hlen`, P₂ := P2 b,
   P₃ := P3 b, positions below the lengths (`good_spec`, s ≤ 2L − 1 ≤ ℓ₂), and the count.

`theorem conj6_holds : Niceness.conj6 := conj6_of_T6 T6_holds`. `Check.lean`: `#print axioms Conj6.conj6_holds`.

## 6. Milestones

One leg ≈ 500–900 proved lines. At most two builders at a time on eventeo; each in its own clone of the
package with `.lake/packages` linked as in `scratch-6`; hand-ins under `~/research/leanc/integration.lock`.

| id | content | depends on | parallel with | legs |
|---|---|---|---|---|
| **S0** | Skeleton: the package `conj6` with the 14 modules, every definition and statement of §5 with `sorry`, `Bridge.lean` copied (proved), the five proved lemmas copied; `lake build` green; `#print axioms conj6_holds` shows only `sorryAx` besides the three standard axioms. Source: `scratch-6/Scratch6/{Bridge,Defs,Defs2}.lean` split into modules. | — | — | ½ |
| **S1** | `ExpSum` (the riskiest: casts, `InvTop` instantiation, class splitting). | S0 | S2 | 1 |
| **S2** | `Fourier`. | S0 | S1 | 1 |
| **S3** | `Phase` (`es_res`: the longest single proof). | S0 (statements of S1, S2) | S4 | 1 |
| **S4** | `LinCong`, `Digits`, `Greedy`. | S0 | S3 | 1 |
| **S5** | `Resonance`, `Equi`. | S0 (statements of S2–S4) | S6 | 1 |
| **S6** | `Lead`, `Bonferroni`, `Params`. | S0 | S5 | 1 |
| **S7** | `Main`, `Check`, the package README (how to build, the outline against PROOF.md, the constants, the departures D1–D4). | all | — | ½–1 |
| **A** | Audit by a fresh agent (definition of done, items 2–3 of `LEAN610/README.md`): clean rebuild in its own root, `#print axioms`, no `sorry`/`native_decide`/new axioms, his statement byte-identical with a fresh clone, no name of his shadowed (the package defines nothing in namespace `Niceness`). | S7 | — | ½ |

Estimate: **6–7 legs** after S0, in four rounds of two builders (S1 ∥ S2, S3 ∥ S4, S5 ∥ S6, S7), then the
audit. The order puts the two modules that touch `WeylTop` and complex sums first (S1, S2): if the design has a
flaw it is most likely to show there or in S3. S4 and S6 are routine and can be given to the second builder at
any time.

Acceptance of each leg: its modules build with no `sorry`; no statement of §5 changed (a changed statement is
reported in the package's `NOTES.md` with the reason and the modules affected; the hypotheses of `es_chain`,
`es_res`, `card_res_le`, `joint_count`, `bonferroni_count` are interfaces between legs).

## 7. Risks and open choices

### 7.1 Risks, most serious first

1. **The departures have been read by nobody but their author.** D2–D4 replace the heart of a written proof
   that three AI readers checked; the replacement was designed and proved in one sitting (§4), checked
   numerically only on its ingredients ([bc §2–§7]: the real parameters start at b = 2^100, where nothing can
   be computed), and its statements type-check, but no proof of D2–D4 has been compiled. The places where an
   error would hide: (a) `es_chain`, stage 2: the hypothesis (ii) is stated for *every* Q₃ that clears γ₃, and
   in `es_res` it is verified through γ₂ = b^(2s)E₂ + 3n₀γ₃/b^s, which needs 2T − κ − 1 ≥ s; (b) `es_res`,
   the split at μ = 2s + λ and the size condition 2^80·δ^−26·b^(μ−s) < X, which is where T ≥ s + λ + κ is
   used; (c) `numE_not_dvd`, which needs the injectivity of `pos` and (F5). A formaliser who finds one of
   these false should stop and report, not patch. **Recommended before S1: one independent reading of §4 by a
   fresh agent** (an hour), in parallel with S0.
2. **`ExpSum`/`Phase` are heavy on casts** (ℕ → ℤ → ℝ → ℂ, `δ⁻¹ ^ k`, powers of b with truncated
   subtraction in exponents). The mathematics is short; the Lean may take 1.5 times the estimate. Mitigation:
   the exponents are introduced as sums (write T = s + λ + κ + r, positions as lower bound + offset) so that
   no truncated subtraction survives, and every size condition is proved in ℕ and cast once.
3. **The dependent index type ↥J.** `Freq`, `Wt`, `resW` live over `ι = ↥J`; `exists_prefix` sums over J ∈ 𝒥 a
   real number defined with ↥J. This type-checks (`Defs.lean`), and no equality between different ↥J is ever
   needed, but `simp` can be slow or stuck on `Finset.univ : Finset ↥J`. Fallback: index configurations by
   `Fin j` with an injective `pos : Fin j → ℕ × ℕ` obtained from `J.equivFin` (the general-ι lemmas of
   `Fourier`, `Phase`, `Resonance` do not change; only `exists_prefix`, `joint_count` and `Main` do).
4. **`omega` on `params_ok`** (twelve conjuncts, divisions by 5 and 2, a 31-digit constant) may be slow;
   split as said in §5.11.
5. **Classical decidability of `Res`.** `card_res_le`, `resW` use `open Classical in`; `Main` must use the same
   instance (state the lemmas of `Resonance`/`Equi` inside one `open Classical` section, as `Defs.lean` does,
   or make `Res` decidable: it is a bounded existential over finsets of a divisibility in ℤ, so
   `inferInstance` may work; not tried).

### 7.2 Open choices (the director's)

- **O1. θ.** 633/1000 is kept because the bridge is proved with it. The same proof gives any θ ≤ 0.637 by
  changing two numerals (`T6`, `theta_ok`); 0.638 needs `numerics` with tighter intervals (the limit is
  0.638613). Recommendation: keep 0.633.
- **O2. B.** 2^100. It could be lowered to about 2^80 at no cost and further by taking κ larger; nothing needs
  it. A *much* smaller B (hundreds) would need a different treatment of the exponential sums (real exponents
  in `invTop` are 26 and 10).
- **O3. Whether to keep the written route as a second, independent formalisation target.** Not recommended:
  §3 and §4.2–4.5 of PROOF.md would cost roughly three times the lines (Fejér kernel and integrals on 𝕋^d,
  the divisor bound with π(2^16000), the window ladder).
- **O4. Tell the author of the conjectures about B = 2^100 and the simpler proof?** The written proof could be
  rewritten along §4 (shorter, B = 2^100 instead of ≈ 2^16000, θ up to 0.6386 − ε). That is a decision about
  `DAN12/C6/PROOF.md`, not about this package; noted in `IDEAS.md`.

### 7.3 What would change the architecture

- `WeylTop.invTop` is instantiated at d = 3 and d = 2 with the exponents assumed (`inv3`, `inv2`, proved in
  `Try1.lean`), and stage 1 of the chain is proved (`Try2.lean`), so D2 stands on compiled ground. If stages
  2–3 met an obstacle, the fallback is PROOF §3 (differencing by hand with `WeylTop.van_der_corput`), adding
  ≈ 600 lines and a divisor bound.
- If the free prefix had to be given up (no reason is known), the resonance count would need
  gcd(numerator, b^∞) bounds for most of the weight: a "non-tame weight" lemma by induction on prefix sums of
  the frequency vector plus a count of the divisors of b^λ (NOTES §2 item 4), about 500 more lines and
  λ = O(b/log b) again.
- A change of his statement upstream (new commit) changes only `Bridge.lean`.

### 7.4 Not settled by this blueprint

- No proof of §5 beyond `Bridge.lean` and five small lemmas has been compiled; line counts are estimates from
  the `LEANC` packages (the comparable modules there: `Core/Fourier` 167 lines, `Core/Transfer` 136,
  `Core/Arc` 229).
- The Mathlib route for `sum_wt_le` (through `harmonic`) and for `card_lin_cong_le` is sketched, not tried;
  both are elementary and have fallbacks (a dyadic bound; a direct injection).
- Whether `Res` can be made decidable without `Classical` (risk 5).

## Appendix A. Mathlib names that do **not** exist in v4.36.0 (tried), and pitfalls

- Do not exist: `Nat.digits_len`, `Nat.lt_base_pow_iff_digits_le`, `Finset.sum_Ioc_inv_sq_le_sub`,
  `Finset.sum_range_mul`, `Finset.range_mul`, `Finset.sum_range_choose_mul_neg_one_pow`,
  `Nat.gcd_mul_dvd_mul_gcd` (it is `Nat.gcd_mul_right_dvd_mul_gcd`), `Nat.sqrt_lt_sqrt` (use
  `Nat.sqrt_le_sqrt`), `Nat.div_mod_eq_mod_mul_div` (use `Nat.mod_mul_right_div_self`), `Nat.gcd_le_of_dvd`,
  `Int.gcd_le_natAbs`, `Finset.filter_powersetCard`, `Finset.powersetCard_filter`,
  `Finset.sum_eq_add_sum_diff_singleton` (use `Finset.add_sum_erase`), `Finset.sum_int_cast` (use
  `Int.cast_sum`). No lemma "d ∣ b, d ≠ b ⇒ d ≤ b / 2" was found by `exact?`.
- Deprecated: `Finset.Ico_insert_right` (now `Finset.insert_right_Ico`), `if_false` in `simp only` (use
  `↓reduceIte`).
- `𝐡` (U+1D421) and the other mathematical bold letters are not identifier characters; `𝒥` (script) is.
- `set_option linter.constructorNameAsVariable false in` and `set_option maxRecDepth 20000 in` must precede
  the docstring; both are needed on theorems with `2 ^ 80` etc. in ℝ (otherwise "maximum recursion depth has
  been reached": in the linter; in `positivity`; in `lt_of_le_of_lt h0 hX3` where both mention `2 ^ 80`).
  `norm_num` proves `(0:ℝ) ≤ 2 ^ 80` and `(2:ℝ) ^ 74 ≤ 2 ^ 80` without the options.
- `rw [pow_succ]` rewrites the first power it finds (it rewrote `10 ^ 8`), and `rw [inv_pow]` rewrote
  `δ⁻¹ ^ 26` instead of `(X:ℝ)⁻¹ ^ 3`: give the arguments.
- `push_cast` turns `((n / 2 : ℕ) : ℤ)` into `(n : ℤ) / 2`; `generalize ((n / 2 : ℕ) : ℤ) = c` first.
- `Nat.choose_succ_succ' n k : (n + 1).choose (k + 1) = n.choose k + n.choose (k + 1)` unifies with literal
  `2`, `3`, `4` in a `have … := Nat.choose_succ_succ' c 1`.
- `DigitSum.digit b i N` has the base first and the *position* second.
- From `LEANC/digitsum-crude/NOTES.md`: `lake build` one module at a time with `nice -n 10`; never
  `lake update`; the imports of `Mathlib` print a "module system" warning on every file (harmless).

## What is finished, what is missing (state at the last save)

Finished: §0–§7, Appendix A; the check script and its output; the scratch package with `Bridge.lean` (proved),
`Defs.lean` and `Defs2.lean` (every definition and statement of §5; five small lemmas proved), `Try1.lean`
(the `invTop` instantiation and (F0), proved) and `Try2.lean` (`es_stage1`, proved). Missing: nothing that
the brief asks for; see §7.4 for what is designed but not compiled.

