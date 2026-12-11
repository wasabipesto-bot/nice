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

## 2. What is proved: constants, parameters, the proof in one page

### 2.1 Constants and parameters (all natural numbers, functions of b alone)

| symbol | Lean | value | role |
|---|---|---|---|
| B | | 2^100 | threshold of T6 (`conj6` gets max(B, 2) = 2^100) |
| θ | | 633/1000 | the method gives 0.6383 (§5.4); `numerics` proves 0.637 |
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
The sums: 5L − 3, 5L − 2, 5L − 1, 5L equal b in the four cases. ∎ ([bc §1]: (R) for 440 bases near 2^100 and
2^300; the four inequalities on the numbers themselves for all b in 64…699, b mod 5 ≠ 1.)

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
two implications on 3,800 random vectors, including composite b.)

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

**Proposition D4.9 (`joint_count`; PROOF Proposition 6.2 with ε_b = 2b^−4·b^(4−j)).** In the setting above, let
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

