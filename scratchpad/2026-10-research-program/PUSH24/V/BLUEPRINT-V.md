# BLUEPRINT-V: Theorems F, V, R of `PUSH24/V/PROOF.md` in Lean (package `knice`, on top of `ladder`)

Written 2026-12-12 from 05:40 UTC by the designer of line V of `PUSH24/PLAN.md`. The mathematics is
`PUSH24/V/PROOF.md` ("PROOF §x"), checked sound by `PUSH24/V/CHECK.md` ("CHECK"); the Lean basis is the audited
package `ladder` (`PUSH24/L/ladder/`, design `PUSH24/L/BLUEPRINT-L.md`, "BL §x") and the checker's compiled
extension `PUSH24/V/check2/VCheck.lean`. Checks behind this file: `PUSH24/V/blueprintV_check.py` (output
`blueprintV_check_out.txt`: 127,642 checks, 0 failed, 262 s; cited as [Vc §name]) and the scratch Lake package `eventeo:~/research/leanc/scratch-v/`
(library `KNice5`, snapshot of the sources in `PUSH24/V/scratch-v-snapshot/`). **Every Lean statement printed in
this file compiles there** (Lean 4 v4.36.0, the Mathlib of `ladder`; last full build `logs/build-08.log`, exit 0);
Appendix B lists what is *proved* there, not only stated. Difficulty marks: ★ routine, ★★ needs care, ★★★ long or
risky. Designer's notes: `PUSH24/V/BLUEPRINT-V-NOTES.md`.

**What this is.** F and V are unconditional theorems. **R is a conditional reduction, not a proof of conjecture 5**:
it proves `Niceness.conj5` *from* a hypothesis `MinorArcBound b k` (the estimate (MIN) of PROOF §0.4 on a finite
grid), which nobody can prove at present (PROOF §0.5, Proposition G: the L¹ method cannot give it).

## 0. Verdict

All three theorems can be formalised as written, with the same hypotheses and conclusions, through his
definitions (`len`, `word`, `KFeasible`, `KNice`, `conj5` of the pinned `niceness-conjectures`). **Size: about
4,300 lines in 12 modules, of which ≈ 750 already compile with proofs in the scratch package** (the checker's
`CompareV` 320, the `TrigRep` algebra, the two compositions `compare_fixed` and `reductionR`, `feasible_iff` from
its lemmas, `conj5_of_minor`, small facts). Estimated **7 proving legs** after a skeleton, three at a time; F alone
is one leg and needs nothing of `ladder`.

**Theorem F** (`KNice5.feasible_iff`, compiled from its lemmas): for **every b ≥ 64 and every k ≥ 0**,
`KFeasible b k ↔ k * b % 5 ≠ 1 ∧ ¬ (b % 4 = 3 ∧ k % 2 = 1)`. The written b ≥ 4096 is not needed (CHECK S2); b ≥ 64 is
where the proof becomes pure natural-number algebra (V-D1); 6 ≤ b < 64 would need a finite list of witnesses
(optional leg F+, §7). Also F (a) `knice_feasible` and F (b) `len_sum_mod5`.

**Theorem V** (`KNice5.theoremV`): as PROOF §0.3, hypothesis `GV b R₀ j ^ 447 ≤ b` with
`GV b R₀ j = ⌊log₂ b⌋ + 5 + R₀ + 15⌈√j⌉`, `1 ≤ R₀`, any `J ⊆ range b` with `J.card = j`, `b⁴ ≤ k`, `KFeasible b k`;
conclusion: some n with total length kb, the residue of `KFeasible`, `(word b 2 3 n).count c = k` for c ∈ J, and
`Σ_{c ∈ range b \ J} (count c − k)² < (46(b − 1)/R₀)²`. With J = range b this would be `KNice` (`theoremV_all`,
compiled; vacuous since the hypothesis forces j < b).

**Theorem R** (`KNice5.reductionR`, compiled from its lemmas; `KNice5.conj5_of_minor`, compiled):
`(⌊log₂ b⌋ + 17)^447 ≤ b`, `b⁴ ≤ k`, `KFeasible b k` and `MinorArcBound b k` give `∃ n, KNice b k n`; and

  (∃ b₀, ∀ b ≥ b₀, ∃ K, ∀ k ≥ K, KFeasible b k → MinorArcBound b k) → `Niceness.conj5`.

`MinorArcBound b k` := for some m with (b − 1) | m and m > 2kb, the average over the grid (ℤ/m)^{b−1} of |χ(a/m)|
restricted to the minor points (ℓ²-distance > 1/4 from every P_J) is < (b − 1)·|A|·(kb)^{−(b−1)}/4 (§1.3).

**Departures from PROOF** (each proved in full in §4):

- V-D1. Length classes in natural numbers: thresholds as least integer roots (`croot`), every size fact by integer
  powers; M ≥ b from b ≥ 64 (F), the Lemma 1.1 (b) facts from b ≥ 4096.
- V-D2. Theorem F with the explicit residue r = (b − 1)/2 − 1 (no Chinese remainder theorem), for b ≥ 64.
- V-D3. The torus integrals of PROOF (7.2)–(7.4) become finite sums: a kernel is a `TrigRep` (a finite sum of
  characters with frequencies in a set P and coefficient mass ≤ C); one lemma `kernel_compare` turns PROOF Prop. 4.3
  into "|Σ_n Φ(N(n) − k) − model| ≤ C·M·b^{2−Y}" for every such Φ. V and R both use it.
- V-D4. PROOF Lemma 3.1 (b) (∫|ε|, ∫|ε′| on [0, 1]) is replaced by a Taylor expansion of ε to order b at the centre
  of each cell and Parseval over the b centres: Σ_a sup_{cell a}|ε| ≤ e^{π/2}·S + 1 ≤ 5S + 1 (better than the written
  (1 + 2π)S = 7.28S); no integral, no derivative.
- V-D5. Parameters: Y := 8 + (b + 1)·⌈log_b(kb)⌉ (b^Y ≥ b⁸(kb)^{b+1}, two more factors kb than PROOF's Y₀, paid by the
  cruder kernel), all other parameters are ladder's `tauJ`, `K1J`, `K2J`, `DJ`, `TJ` at m := Y − 4, r := 446; error
  b^{2−Y} (ladder's `eaddJ` pattern). One master inequality `k ≥ 2^80 b² λ′²(ℒ+1)²` gives every k-condition.
- V-D6. The count vector is `(word b 2 3 n).count c`; products of digit functions over the word are characters.
- V-D7. P₀ ≥ (kb)^{−(b−1)} by an injection of the compositions into ⟦0, N′⟧^{b−1} (no binomial coefficient).
- V-D8. **The kernel of Theorem V is finite**: Ψ = (Δ_K² − Q_τ)·κ on (ℤ/m)^I with κ = Π|P(v_c)|², P the triangle
  polynomial Σ_{h<2H} min(h+1, 2H−1−h)e(hx/m), and x² replaced by τ(x)² = (m/π)² sin²(πx/m). Its moments are exact
  finite Parseval identities; m = 72·s·kb, H = R₀·kb, s = ⌊√(b−1)⌋ + 1, Δ_K² = 27q(72s)²/(8π²R₀²). Replaces PROOF §6
  (continuous Fourier transform on ℝ^I, Parseval on the circle, integration by parts).
- V-D9. **Theorem R on a grid**: [−1/2, 1/2)^{b−1} becomes (ℤ/m)^{b−1} with (b − 1) | m, so that the b − 1 points P_J
  are grid shifts; inversion, symmetry, disjointness and the major-arc analysis are finite. The hypothesis
  (MIN) becomes `MinorArcBound` (a grid sum, which tends to the written integral as m → ∞; the reduction is
  stated for the grid sum).

**What is reused** from `ladder` unchanged: `compareL` (through the checker's `chi_compareR`), `Loc`, `HypL`, `Arcs`,
`EbigL`, `etaL`, `pdig`, `pdigE`, `lf`, `lmean`, `pdig_expansion`, `pdigE_expansion`, `tauJ`, `K1J`, `K2J`, `DJ`,
`TJ`, `TJ_strictMono`, `sigma_le_arcs`, `hsmall_real`, `hQJ`, `hVJ`, `hpJ`, `hsJ`, `eadd_finalJ`, `two_pow_le_of_logJ`;
from `conj10`/core: `Z10`, `invTwo`, `stabIndex_log`, `phi`, `env`, `norm_phi_le_env`, `sum_env_le`, `norm_phi_le_inv`,
`norm_phi_le_near`, `sum_ee_div`, `ee`, `distInt`, `distInt_add_le`, `QT`, `VT`; from `digitsum-crude`:
`crude_threshold`. **Re-proved over `SetupW`** (already compiled by the checker): `transfer10W`, `transfer_top3W`,
`arcsW`, `chi_subR`, `chi_compareR`, `fixed_base_comparison`. **New**: the classes (V-D1), Theorem F, the local
facts for f close to 1 (V-D4), the fixed-base parameters (V-D5), the word bridge (V-D6), the multinomial (V-D7), the
kernel algebra (V-D3), the Jackson kernel (V-D8), the grid of Theorem R (V-D9).

## 1. The theorems, in Lean, through his definitions

His definitions used (`NicenessConjectures/Basic.lean`, `Statements.lean` §5, commit `7eb2feab`):
`len b x = (Nat.digits b x).length`, `word b 2 3 n = Nat.digits b (n^2) ++ Nat.digits b (n^3)`,
`KNice b k n = ∀ d < b, (word b 2 3 n).count d = k`,
`KFeasible b k = ∃ n, len b (n^2) + len b (n^3) = k * b ∧ n^2 + n^3 ≡ k * (b * (b - 1) / 2) [MOD b - 1]`,
`conj5 = ∃ b₀, ∀ b, b₀ ≤ b → ∃ K, ∀ k, K ≤ k → KFeasible b k → ∃ n, KNice b k n`.

**Read literally**, with the edge cases settled: (i) n = 0 has `len = 0` in both powers, so it witnesses
`KFeasible b 0` and nothing else; for k ≥ 1 every witness is ≥ 1. (ii) `b * (b - 1) / 2` is natural division of an
even number, = Σ_{c<b} c (`Finset.sum_range_id_mul_two`); the residue is compared `[MOD b - 1]` (for b = 2 everything
is ≡). (iii) `word` has no padding: its letters are exactly the `len` digits of each power, all < b
(`Nat.digits_lt_base`), so Σ_{c<b} count c = len(n²) + len(n³) and the character Π_{letters} f = Π_{i<w} f(digit i)
when w = len (V-D6). (iv) `KNice` counts digits d < b only; with total length kb the last digit's count is forced
(used in R's inversion). No mismatch between PROOF and his statements was found.

### 1.1 Theorem F (`KNice5/Feasible.lean`; `feasible_iff` and `knice_feasible` **compiled** from their lemmas)

```lean
theorem len_sum_mod5 {b n : ℕ} (hb : 2 ≤ b) :
    (Niceness.len b (n ^ 2) + Niceness.len b (n ^ 3)) % 5 ≠ 1
theorem knice_feasible {b k n : ℕ} (hb : 2 ≤ b) (h : Niceness.KNice b k n) :
    Niceness.KFeasible b k
theorem feasible_iff {b k : ℕ} (hb : 64 ≤ b) :
    Niceness.KFeasible b k ↔ k * b % 5 ≠ 1 ∧ ¬ (b % 4 = 3 ∧ k % 2 = 1)
```

### 1.2 Theorem V (`KNice5/TheoremV.lean`)

```lean
noncomputable def GV (b R₀ j : ℕ) : ℕ := Nat.log 2 b + 5 + R₀ + 15 * ⌈Real.sqrt j⌉₊

theorem theoremV {b R₀ j k : ℕ} (hR : 1 ≤ R₀) (hG : GV b R₀ j ^ 447 ≤ b)
    (J : Finset ℕ) (hJ : J ⊆ range b) (hJc : J.card = j) (hk : b ^ 4 ≤ k)
    (hF : Niceness.KFeasible b k) :
    ∃ n, Niceness.len b (n ^ 2) + Niceness.len b (n ^ 3) = k * b ∧
      n ^ 2 + n ^ 3 ≡ k * (b * (b - 1) / 2) [MOD b - 1] ∧
      (∀ c ∈ J, (Niceness.word b 2 3 n).count c = k) ∧
      ∑ c ∈ range b \ J, (((Niceness.word b 2 3 n).count c : ℝ) - k) ^ 2
        < (46 * ((b : ℝ) - 1) / R₀) ^ 2

theorem theoremV_all {b R₀ k : ℕ} (hR : 1 ≤ R₀) (hG : GV b R₀ b ^ 447 ≤ b) (hk : b ^ 4 ≤ k)
    (hF : Niceness.KFeasible b k) : ∃ n, Niceness.KNice b k n     -- compiled from theoremV
```

The hypothesis is PROOF's (L¹) verbatim (⌈√j⌉ as `⌈Real.sqrt j⌉₊`); [Vc §G] reproduces L* = 5562 for (R₀, j) = (1, 0).
The convenient form `theoremV_class` (§5.10) works in one class `BigClass b (k*b) N₁ M w₂ w₃`, digits as `Fin b`.

### 1.3 Theorem R (`KNice5/Arcs.lean`, `KNice5/TheoremR.lean`; `reductionR`, `conj5_of_minor` **compiled** from their lemmas)

```lean
/-- his `A` for `k` -/
noncomputable def Ak (b k : ℕ) : Finset ℕ :=
  (range (b ^ (k * b))).filter (fun n => Niceness.len b (n ^ 2) + Niceness.len b (n ^ 3) = k * b ∧
    n ^ 2 + n ^ 3 ≡ k * (b * (b - 1) / 2) [MOD b - 1])
/-- the grid `(ℤ/m)^(b−1)`, indexed by `Fin b` with last coordinate `0` -/
def gridR (b m : ℕ) : Finset (Fin b → ℕ) :=
  Fintype.piFinset (fun c => if (c : ℕ) < b - 1 then range m else {0})
noncomputable def chiA (b k m : ℕ) (a : Fin b → ℕ) : ℂ :=
  ∑ n ∈ Ak b k, ee (∑ c : Fin b, (a c : ℝ) / m * (cnt b n c : ℝ))
def Minor (b m : ℕ) (a : Fin b → ℕ) : Prop :=
  ∀ J < b - 1, (1 / 16 : ℝ) < ∑ c : Fin b, distInt ((a c : ℝ) / m - (J * (c : ℕ) : ℝ) / ((b : ℝ) - 1)) ^ 2
def MinorArcBound (b k : ℕ) : Prop :=
  ∃ m : ℕ, (b - 1) ∣ m ∧ 2 * (k * b) < m ∧
    1 / (m : ℝ) ^ (b - 1) * ∑ a ∈ (gridR b m).filter (Minor b m), ‖chiA b k m a‖
      < ((b : ℝ) - 1) * (Ak b k).card / (4 * ((k * b : ℕ) : ℝ) ^ (b - 1))

theorem reductionR {b k : ℕ} (hG : (Nat.log 2 b + 17) ^ 447 ≤ b) (hk : b ^ 4 ≤ k)
    (hF : Niceness.KFeasible b k) (hmin : MinorArcBound b k) : ∃ n, Niceness.KNice b k n
theorem conj5_of_minor
    (h : ∃ b₀ : ℕ, ∀ b, b₀ ≤ b → ∃ K : ℕ, ∀ k, K ≤ k → Niceness.KFeasible b k → MinorArcBound b k) :
    Niceness.conj5
```

`Ak b k` is exactly the A of PROOF §0.4 (the bound `range (b^(kb))` loses nothing: len(n²) ≤ kb gives n < b^{kb}).
`chiA` is χ(θ) at θ = a/m: e(θ̃·N(n)) with the last phase 0. `Minor` is "θ ∈ 𝔪" with the ℓ²-distance taken
coordinatewise modulo 1 (‖·‖ = `distInt`), which is the distance from θ to the coset P_J + ℤ^{b−1}; the last
coordinate contributes `distInt (0 − J) = 0`. The written (MIN) is the m → ∞ limit of the left side; the written
"sup_{𝔪}|χ| < |A|(kb)^{−(b−1)}/4" implies `MinorArcBound` for every admissible m (the grid average of the minor points
is ≤ the sup, and the right side has the factor b − 1 ≥ 1). The hypothesis `(Nat.log 2 b + 17)^447 ≤ b` is (L¹) with
R₀ = 12, j = 0 (`GV b 12 0 = ℒ + 17`), true for b ≥ 2^5564 [Vc §G]; `conj5_of_minor` uses b₀ = max(b₀, 2^18900),
where `crude_threshold` gives it with no numerical base case (`hypR_of_large`, V-D5).

**Theorem R is a reduction, not a proof of `conj5`.** Nothing in this package bears on whether `MinorArcBound`
holds.

## 2. Constants, parameters, the proofs in one page

### 2.1 Constants (PROOF against the design)

| quantity | PROOF | design | room |
|---|---|---|---|
| hypothesis of V | (ℒ + 5 + R₀ + 15⌈√j⌉)^447 ≤ b | same (`GV`) | — |
| hypothesis of R | (L¹), R₀ = 12, j = 0 | `(Nat.log 2 b + 17)^447 ≤ b` (same) | — |
| local envelope Σ_a g(a) | ln b + 4 + (1 + 2π)S | ln b + 4 + e^{π/2}S + 1 ≤ ln b + 5 + 5S (V-D4) | 5 vs 7.28 |
| S on the frequencies of V | (1+2π)S ≤ 15√j + R₀ at radius ρ₀ = R₀/(46√(b−1)) | 5S ≤ 10√j + (10π/36)R₀ = 10√j + 0.873R₀ at radius 2H/m = R₀/(36 s) | 15 vs 10; R₀ vs 0.873R₀ |
| kernel ratio ΣQκ/Σκ | q/(2ρ₀²) (exact) | ≤ R′ := 3q m²/(π²H²) (V-D8) | — |
| Δ_K² | q/ρ₀² = 2× ratio | (9/8)·R′ = 27q(72s)²/(8π²R₀²) ≤ 0.84·Δ² [Vc §Delta2V] | 16 % |
| ϑ ≥ on the ball | 3/4 | 19/20 (20(4D+Δ)² ≤ k) | — |
| positivity margin | (3/4)Δ² − ratio ≥ Σ₀/2 | (19/20)(9/8) − 1 = 0.06875 ≥ 1/16 | — |
| Y | Y₀: b^{Y₀} ≥ b⁴(kb)^{b−1} | Y = 8 + (b+1)λ′, b^Y ≥ b⁸(kb)^{b+1} | the factor (kb)² pays H² |
| comparison error | M·b^{1−Y₀} | M·b^{2−Y} (`eaddV`) | — |
| P₀ ≥ | (kb)^{−(b−1)} via C(N′+b−1, b−1) | (kb)^{−(b−1)} via (N′+1)^{b−1} (V-D7) | — |
| R: major arc kept | 1/4 of the model | (19/20 − 1/4 − 1/4) ≥ 1/4 | — |

### 2.2 Theorem V in one page (PROOF §7 with V-D3, V-D8)

Fix the class `BigClass b (kb) N₁ M w₂ w₃` (V-D1) and the residue r of `KFeasible` (V-D2). Choose c₀ ∉ J,
I := univ \ insert c₀ J, q := |I| = b − 1 − j, s, H, m, Δ_K² as above, and Ψ_J := Π_{c∈J} 1[m | u_c]·(Δ_K² − Q_τ(u))·κ(u).
1. `trig_PsiJ`: Ψ_J is a `TrigRep` with frequencies in the box (2H/m on I, 1 on J, 0 elsewhere) and mass
   C_Ψ = (Δ_K² + (q+1)m²/π²)(4H⁴)^q. `box_ok`: every frequency in the box has ln b + 5 + 5S ≤ G.
2. `kernel_compare`: |Σ_{t∈A_t} Ψ_J(N − k) − Σ_t Σ_y Mult(y)Ψ_J(y + e_t − k)| ≤ C_Ψ·M·b^{2−Y}.
3. `model_lower`: for each t, Σ_y Mult(y)Ψ_J(y + e_t − k) ≥ P₀·(1/16)·R′·(m·E)^q (E = Σ p_h² ≥ H³/3).
4. `card_cong_ge`: |A_t| ≥ M/(2b); `final_ineqV`: C_Ψ·M·b^{2−Y} < (M/(2b))·P₀·(1/16)R′(mE)^q.
5. So Σ_{t∈A_t} Ψ_J(N − k) > 0; some t has Ψ_J(N(n) − k) > 0, and `psiJ_pos_imp` gives u_J = 0 and
   Σ_{c∉J} u_c² < Δ² for u = N(n) − k (|u_c| ≤ kb, Σu = 0).

### 2.3 Theorem R in one page (PROOF §8 with V-D9)

d := b − 1, grid (ℤ/m)^d, F(a) := e(−kΣa_c/m)·χ(a/m).
1. `inversionR`: #{n ∈ A : KNice} = m^{−d} Σ_{grid} F.
2. `FR_shift`: F(a + J·(c·m/d)_c mod m) = F(a) (the residue of A, PROOF §8 Step 2).
3. `grid_decomp`: Σ_grid F = d·Σ_{Major0}F + Σ_{Minor}F (`sum_dist_ge`, `l2_dist_triangle`: the d shifted major
   arcs are disjoint for d ≥ 17).
4. `major0_lower`: Re(m^{−d}Σ_{Major0}F) ≥ |A|/(4(kb)^{d}) (`kernel_compare` with the `TrigRep`
   Φ_R(u) = m^{−d}Σ_{a∈Major0} e(θ̄(a)·u), the model over the whole grid = Σ_n Mult(k − e_n) ≥ (19/20)|A|P₀, the
   model off the ball ≤ |A|(1 − 1/b²)^{⌊N′/2⌋} ≤ |A|P₀/4, the comparison ≤ |A|P₀/4).
5. `reductionR`: 0 = d·major + minor in real parts contradicts `MinorArcBound` (**compiled**).

## 3. Architecture

### 3.1 The package

Directory `~/research/leanc/knice/` on eventeo (to be made from `scratch-v` at S0), library `KNice5`, namespace
`KNice5`; every module after `Classes`/`Feasible`/`Mult` starts with `open Finset WeylTop DigitSum Conj10 Ladder`
(those three: `open Finset`). **Nothing is defined in `Niceness`; nothing opens `Niceness`.** `lakefile.toml`
(the scratch one with names changed; resolves and builds without fetching):

```toml
name = "knice"
defaultTargets = ["KNice5"]

[[require]]
name = "mathlib"
git = "https://github.com/leanprover-community/mathlib4"
rev = "v4.36.0"

[[require]]
name = "niceness-conjectures"
git = "https://github.com/danstoyell/nice_numbers_research"
rev = "7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c"
subDir = "conjectures/lean"

[[require]]
name = "WeylTop"
path = "../weyl-top"

[[require]]
name = "digitsumCrude"
path = "../digitsum-crude"

[[require]]
name = "conj10"
path = "../conj10"

[[require]]
name = "ladder"
path = "../ladder"

[[lean_lib]]
name = "KNice5"
```

`lean-toolchain` `leanprover/lean4:v4.36.0`. `lake-manifest.json`: `ladder`'s with `"name"` changed and one entry at
the head of `"packages"`: `{"type": "path", "scope": "", "name": "ladder", "manifestFile": "lake-manifest.json",
"inherited": false, "dir": "../ladder", "copy": false, "configFile": "lakefile.toml"}`. `.lake/packages`: a real
directory of absolute symbolic links, one per entry of `ladder/.lake/packages` (resolved with `readlink -f`). Never
`lake update`, never `lake exe cache get`. The scratch package built this way replays 18,308 jobs and compiles only
its own files (first build 30 s).

### 3.2 Modules, contents, sizes (lines; "now" = the scratch file, mostly statements)

| module | contents (departure) | now | est. | imports |
|---|---|---|---|---|
| `Classes` | `croot`, `len_eq_iff`, `len_sum_mod5`, `ClassData`, `BigClass`, `class_exists`, `class_big`, `classData_unique` (V-D1) | 90 | 380 | Mathlib, his Basic |
| `Feasible` | `residue_exists`, `knice_len`, `knice_residue`, `knice_feasible`, `not_feasible_parity`, `feasible_iff` (V-D2) | 75 | 230 | Classes, his Statements |
| `CompareV` | the checker's `SetupW`, `transfer10W`, `transfer_top3W`, `arcsW`, `CongR`, `chiR`, `chiMR`, `chi_subR`, `chi_compareR`, `fixed_base_comparison` (**compiled**) | 320 | 320 | Ladder.Transfer3 |
| `LocF` | `Sq`, `Emom`, `Bcell`, `gF`; `norm_eps_le`, `norm_eps_le_cell`, `parseval_centres`, `sum_norm_Emom_le`, `exp_pi_half_lt`, `sum_Bcell_le`, `norm_phi_le_67`, `loc_F` (V-D4) | 110 | 520 | Ladder.Loc, DigitSumCore.Envelope |
| `ParamsV` | `lamV`, `YV`, `mV`, `DV`, `NV`; `sizeV`, `YV_pow`, `DV_facts`, `w2_room`, `hypV`, `etaV`, `eaddV` (V-D5) | 95 | 480 | Ladder.ParamsJ |
| `Mult` | `Mult`, `P0`, `tauK`; `mult_eq`, `tauK_*`, `mult_le_P0`, `mult_ge`, `sum_mult`, `card_piAntidiag_le`, `P0_ge` (V-D7) | 80 | 300 | Mathlib |
| `Word` | `cnt`, `fth`, `ecnt`; `word_lt`, `sum_cnt`, `sum_mul_cnt_modEq`, `pdig_word`, `pdigE_word`, `sum_ecnt`, `lmean_pow_fth` (V-D6) | 70 | 300 | Ladder.ExpandL, his Basic, Mult |
| `Kernel` | `TrigRep` and its algebra (**compiled**), `G_le_sqrt`, `compare_fixed` (**compiled** from lemmas), `chiR_fth`, `chiMR_fth`, `kernel_compare` (V-D3) | 175 | 330 | CompareV, LocF, ParamsV, Word, Classes |
| `Jackson` | `tri`, `Ptri`, `kap1`, `tau2`, `Etri`, `E1tri`, `dm`, `kapI`, `QI`, `PsiI`, `PsiJ`, `gridI`, `Box`, `rhoV`; moments, τ bounds, `trig_PsiJ`, `Sq_box` (V-D8) | 165 | 560 | Kernel |
| `TheoremV` | `sV`, `HV`, `mmV`, `Δ2V`, `DeltaT`, `GV`; `Δ2V_le`, `box_ok`, `psiJ_pos_imp`, `model_lower`, `card_cong_ge`, `final_ineqV`, `theoremV_class`, `theoremV`, `theoremV_all` | 140 | 520 | Jackson, Feasible |
| `Arcs` | `Ak`, `gridR`, `chiA`, `FR`, `Major0`, `Minor`, `shiftR`; `inversionR`, `FR_shift`, `shiftR_mem`, `shiftR_injOn`, `sum_dist_ge`, `l2_dist_triangle`, `grid_decomp`, `norm_lmean_sq_le`, `major0_lower` (V-D9) | 110 | 600 | Kernel, Feasible |
| `TheoremR` | `MinorArcBound`, `Ak_nonempty`, `reductionR` (**compiled** from lemmas), `hypR_of_large`, `conj5_of_minor` (**compiled**) | 110 | 140 | Arcs |
| `Check` | `#print axioms` of the main theorems | — | 15 | all |

Total ≈ 4,400 lines, of which ≈ 750 compile now with proofs. For comparison `ladder` is 3,031 lines.

### 3.3 Dependency graph and what runs in parallel

```
Mathlib ─ Classes ─ Feasible ──────────────────────────────────────┬──────────┐
Mathlib ─ Mult ─ Word ─┐                                            │          │
Ladder.Transfer3 ─ CompareV ─┐                                      │          │
Ladder.Loc ─ LocF ───────────┼─ Kernel ─┬─ Jackson ─ TheoremV ──────┘          │
Ladder.ParamsJ ─ ParamsV ────┘          └─ Arcs ─ TheoremR ────────────────────┘
```

After the skeleton every module compiles against the statements of its imports, so any three can be proved at the
same time. `Classes`/`Feasible` (F) need nothing of `ladder`. `Kernel` takes the local facts (`loc_F`), the
parameters (`hypV`, `eaddV`) and the classes as lemmas; `TheoremV` and `Arcs` take `kernel_compare` as a lemma.

## 3.4 Reuse, decided ingredient by ingredient

| PROOF ingredient | decision | Lean |
|---|---|---|
| Lemma 1.1 (classes) | **new** (V-D1), natural numbers only | `class_exists`, `class_big` |
| Theorem F (a) | **new**, `Nat.modEq_digits_sum (b b') (h : b' % b = 1) (n) : n ≡ (b'.digits n).sum [MOD b]`, `Finset.sum_list_count`, `Finset.sum_range_id_mul_two` | `knice_residue`, `sum_mul_cnt_modEq` |
| Theorem F (b), (c) | **new** (V-D2): `Nat.lt_digits_length_iff`, `Nat.digits_length_le_iff`, `Nat.ModEq.of_dvd`, `Nat.ModEq.pow` | `len_sum_mod5`, `feasible_iff` |
| Lemma 2.1 (expansions) | **reused as is**: `Ladder.pdig_expansion (hb : 2 ≤ b) (hN : N < b ^ w) (f)`, `pdigE_expansion` | inside `chi_subR` |
| Lemma 2.2 (residue t, exponent w − 4D) | **compiled by the checker**: `chi_subR` | `CompareV` |
| Lemma 2.3 (arcs without `hw`) | **compiled by the checker**: `arcsW (hb) (S : SetupW …) : Arcs … (QT b 257 84 1) (VT b (707+2) 232 2) (QT b 31 10 1) (VT b 73 26 2)` | `CompareV` |
| Theorem 2.4 (comparison) | **reused as is**: `Ladder.compareL (A : Arcs …) (L : Loc b f g G ρ) (H : HypL …) (j)` | through `chi_compareR` |
| Corollary 2.5 | **compiled by the checker**: `chi_compareR`, `fixed_base_comparison (hlen : w₂ + w₃ = k * b) (S : SetupW …) (r2) (r3) (L : Loc …) (H : HypL …)` | `compare_fixed` (**compiled**) |
| (Q1) `stabIndex_log` | **reused**: `DigitSum.stabIndex_log (hb : 2 ≤ b) (K) : StabIndex b K (K * (Nat.log 2 b + 1))` | `hypV` |
| (Q2) `sigma_le_arcs` | **reused**: `Ladder.sigma_le_arcs (hb) (h2 : 2^1227 ≤ b) (hG : Gn ^ (446 * (r + 1)) ≤ b ^ r) (hX : 1 ≤ X) (hGn : 1 ≤ Gn)` at Gn = G, r = 446, X = b^Y·2^{j+1} | `hypV`, `eaddV` |
| (Q3) `hsmall_real` | **reused**: `Ladder.hsmall_real (hB : 0 < B) (hG0 : 0 ≤ Gr) (hs : Gr^σ ≤ Gr^14·(B·2^{j+1})^r)` | `hypV` |
| Lemma 3.1 (a) | **new**, Cauchy–Schwarz `Finset.sum_mul_sq_le_sq_mul_sq` | `norm_eps_le` |
| Lemma 3.1 (b) | **replaced** (V-D4): Taylor `Complex.exp_bound' {x n} (h : ‖x‖ / n.succ ≤ 1/2) : ‖exp x − Σ_{m<n} x^m/m!‖ ≤ ‖x‖^n/n!·2`, `Real.sum_le_exp_of_nonneg`, Parseval via `DigitSum.sum_ee_div (n) (hn : 0 < n) (t : ℤ)` | `norm_eps_le_cell`, `sum_Bcell_le` |
| Lemma 3.2 | **new** from core `norm_phi_le_inv (hb : 0 < b) (ht : 0 < distInt t) : ‖phi b t‖ ≤ 1/(2b·distInt t)` and `norm_phi_le_near (hb : 2 ≤ b) (ht : distInt t ≤ 1/b) : ‖phi b t‖ ≤ 1 − (b−1)³ distInt t²/(2b)` | `norm_phi_le_67` |
| Lemma 3.3 | **new**, envelope from core `norm_phi_le_env (hb) (ha) (h1) (h2) : ‖phi b (t − c)‖ ≤ env b c a` at c = 0 and `sum_env_le (hb) (c) : Σ_{a<b} env b c a ≤ Real.log b + 4` | `loc_F` |
| Lemma 3.4 | **new**, from ‖e(x) − 1‖ ≤ 2π|x| and ≤ 2 | `Sq_box`, `box_ok` |
| Lemma 4.1, 4.2, Prop 4.3 | **new copies** of `Ladder.hypJ`, `etaL_leJ`, `eaddJ` with `GJ b m` → G and `w ≤ b` → w ≤ kb (V-D5); reused `hQJ`, `hVJ`, `hpJ`, `hsJ`, `TJ_strictMono`, `eadd_finalJ` | `ParamsV` |
| Lemma 5.1 | **new** (V-D7): `Nat.multinomial_spec`, `Finset.card_le_card_of_injOn` | `Mult` |
| §6 kernel | **replaced** (V-D8) | `Jackson` |
| §7 | **new** with V-D3 | `TheoremV` |
| §8 | **replaced** by the grid (V-D9) | `Arcs`, `TheoremR` |
| the multinomial theorem | Mathlib `Finset.sum_pow_eq_sum_piAntidiag (s) (f) (n) : (Σ_{i∈s} f i)^n = Σ_{k ∈ s.piAntidiag n} multinomial s k · Π_{i∈s} f i^{k i}` (as ladder's `lmean_pow_vchar`) | `lmean_pow_fth` |
| products of sums over a grid | Mathlib `Finset.prod_univ_sum (t) (f) : Π_i Σ_{j∈t i} f i j = Σ_{x ∈ Fintype.piFinset t} Π_i f i (x i)` | `sum_kapI`, `inversionR` |

Not reused: ladder's `Blocks`, `CountJ`, `Multi`, `MainJ`, `Even` (block functions, the code-based inversion through
one dimension, the central multinomial); the product grid is needed here because the kernel and the arcs are
geometric (boxes, ℓ² balls) in the coordinates.

## 4. Departures from PROOF, proved in full

Notation: e(x) = `ee x` = exp(2πix); ‖x‖ = `distInt x`; ℒ = ⌊log₂ b⌋ = `Nat.log 2 b` (2^ℒ ≤ b < 2^{ℒ+1});
B := b^{L−1}; digits are `Fin b`; for n a root, N_c(n) = `cnt b n c`; e_t = the edge counts `ecnt`.

### V-D1. The length classes in natural numbers (replaces PROOF Lemma 1.1; `Classes`)

Let b ≥ 2, L ≥ 2, `croot b p e` := the least n with b^p ≤ n^e (`sInf`; `croot_spec`: b^p ≤ croot^e for b, e ≥ 1;
`lt_croot`: n < croot ⟹ n^e < b^p; `croot_le`: b^p ≤ n^e ⟹ croot ≤ n; all three **compiled**). Thresholds

  X₀ = B, X₁ = croot b (3L−2) 3, X₂ = croot b (2L−1) 2, X₃ = croot b (3L−1) 3, X₄ = bB,

and for i ≤ 3 the class [X_i, X_{i+1}) with (w₂, w₃) = (2L−1, 3L−2), (2L−1, 3L−1), (2L, 3L−1), (2L, 3L).
`len_eq_iff` (**compiled**): for b ≥ 2, w ≥ 1, `len b x = w ↔ b^(w−1) ≤ x ∧ x < b^w`.

**(a) Order.** X₀ < X₁ since B³ = b^{3L−3} < b^{3L−2} (`croot_spec` + monotonicity of n ↦ n³). X₁ ≤ X₂: X₂² ≥ b^{2L−1} gives
X₂⁶ ≥ b^{6L−3} ≥ (b^{3L−2})², so X₂³ ≥ b^{3L−2} (`Nat.pow_le_pow_iff_left`) and `croot_le`. X₂ ≤ X₃: X₃³ ≥ b^{3L−1} gives
(X₃²)³ ≥ b^{6L−2} ≥ (b^{2L−1})³. X₃ ≤ X₄: (bB)³ = b^{3L}.

**(b) Lengths.** For X_i ≤ n < X_{i+1}: B ≤ n < bB gives b^{2L−2} ≤ n² < b^{2L}, b^{3L−3} ≤ n³ < b^{3L}; n ≥ X₂ ⟺ n² ≥ b^{2L−1}
(`croot_spec`/`lt_croot`), n ≥ X₁ ⟺ n³ ≥ b^{3L−2}, n ≥ X₃ ⟺ n³ ≥ b^{3L−1}. `len_eq_iff` gives the table. In particular
the total is 5L − 3 + i.

**(c) Membership** (`ClassData.mem`). For n ≥ 1 with L′ := len b n, b^{L′−1} ≤ n < b^{L′}, n lies in exactly one class j
of L′ and has total 5L′ − 3 + j; so total = 5L − 3 + i with 0 ≤ i, j ≤ 3 forces L′ = L and j = i. n = 0 has total 0 < 7.
Hence `len_sum_mod5` (n ≥ 1: total ∈ [5L′−3, 5L′], never ≡ 1; n = 0: 0) and the `mem` field.

**(d) M ≥ b for b ≥ 64** (`class_exists`). M_i := X_{i+1} − X_i.
- i = 0: (B + b)³ ≤ (2B)³ = 8B³ < B³b (B ≥ b, b > 8), so X₁ > B + b − 1 (else `croot_spec` and X₁ ≤ B + b − 1 contradict).
- i = 1: y := X₁ − 1 has y³ < B³b (`lt_croot`) and X₁³ ≥ B³b ≥ b⁴ ≥ (4b)³ (b ≥ 64), so y ≥ 4b − 1 ≥ 3b. If X₂ ≤ y + b then
  b^{6L−3} = (B²b)³ ≤ X₂⁶ ≤ (y + b)⁶ ≤ (4y/3)⁶ ≤ 6y⁶ ≤ b·y⁶ < b·(B³b)² = (B²b)³ (in ℕ: 3⁶(y+b)⁶ ≤ 4⁶y⁶ from 3(y + b) ≤ 4y;
  4⁶ ≤ 6·3⁶), a contradiction. So M₁ ≥ b.
- i = 2: z := X₂ − 1, z² < B²b, X₂² ≥ B²b ≥ b³ ≥ (4b)² (b ≥ 16), z ≥ 3b. If X₃ ≤ z + b then B⁶b⁴ ≤ X₃⁶ ≤ (z + b)⁶ ≤ 6z⁶
  < 6B⁶b³ ≤ B⁶b⁴: contradiction.
- i = 3: (b(B − 1))³ ≥ B³b² ⟺ b(B − 1)³ ≥ B³, true for B ≥ 2, b ≥ 8 (2(B−1) ≥ B); so X₃ ≤ b(B − 1) = bB − b by `croot_le`.

[Vc §classes] checks the four lengths at both ends and just outside, M ≥ b, for b = 64…399 and nine larger b, L = 2…6
(exact integer roots); [Vc §chain] the three chains at b = 64, 65, 100, 4096.

**(e) The facts of PROOF Lemma 1.1 (b) for b ≥ 4096 and w ≥ 15** (`class_big`, structure `BigClass`). X_{i+1} ≥ 3X_i:
i = 0: X₁³ ≥ B³b ≥ 27B³. i = 1: 10X₁ ≤ 11y (y ≥ 10), so 10⁶(3X₁)⁶ ≤ 729·11⁶·y⁶ < 729·11⁶·B⁶b² ≤ 10⁶·B⁶b³ ≤ 10⁶X₂⁶
(729·11⁶ = 1.29·10⁹ ≤ 10⁶·4096). i = 2: the same with z, z² < B²b, X₃⁶ ≥ B⁶b⁴. i = 3: n := bB/3 (natural division) has
n³ ≥ ((bB − 2)/3)³ ≥ B³b² for b ≥ 28, so X₃ ≤ bB/3. Then M ≥ 2X_i ≥ 2B ≥ 2b, N₁ = X_i ≤ M + 1, b^{w₂} ≤ b^{2L} = b²B² ≤
b²M², and b^{w₃} ≤ b²·8X_i³ ≤ b²M³ (X_i³ ≥ b^{3L−3}, b^{3L−2}, b^{3L−2}, b^{3L−1} for i = 0…3, from (a)); w = 5L−3+i ≤ 5L ≤
6L − 3 ≤ 3w₂ for L ≥ 3 (w ≥ 15); w₂ ≤ w₃. [Vc §classes, big]

### V-D2. Theorem F for b ≥ 64 (replaces PROOF §1 proof (c); `Feasible`)

"⟹": a witness n gives `len_sum_mod5`. Parity: if b % 4 = 3 and k odd, 2 | b − 1, so the congruence holds mod 2
(`Nat.ModEq.of_dvd`); n² + n³ = n²(n + 1) is even; b(b−1)/2 = (4u+3)(2u+1) (b = 4u + 3) is odd and k is odd, so
k·(b(b−1)/2) is odd: contradiction (`not_feasible_parity`).

"⟸": k = 0: n = 0 (**compiled**). k ≥ 1: w = kb ≥ 64 ≥ 7, w % 5 ≠ 1, so `class_exists` gives an interval of M ≥ b ≥ b − 1
roots of total length kb. `residue_exists` gives r with r² + r³ ≡ k(b(b−1)/2) (mod b−1):
- b even: k(b(b−1)/2) = k(b/2)(b−1) ≡ 0, r = 0.
- b odd, k even: k(b(b−1)/2) = (k/2)·b(b−1) ≡ 0, r = 0.
- b ≡ 1 (mod 4), k odd: b = 4u + 1, u ≥ 1, r := 2u − 1 = (b−1)/2 − 1. r²(r + 1) = (2u−1)²·2u = 2u + 4u·(2u² − 2u) and
  k·(b(b−1)/2) = (2v+1)(4u+1)(2u) = 2u + 4u·(4uv + v + 2u) (k = 2v + 1): both ≡ 2u (mod 4u). No CRT. [Vc §res]
Then t := (r + (b−1)N₁ − N₁) % (b−1) < b − 1 ≤ M and N₁ + t ≡ r (`Nat.add_mod_mod`, `Nat.add_mul_mod_self_left`), so
(N₁ + t)² + (N₁ + t)³ ≡ r² + r³ (**compiled**: the whole of `feasible_iff` from `len_sum_mod5`, `not_feasible_parity`
(**proved**), `residue_exists`, `class_exists`).

Why b ≥ 64 and not b ≥ 6: below 64, M ≥ b − 1 fails in class 1 or 2 for L = 2 at some b (the ratio X₂/X₁ = b^{1/6}),
and the brute force of CHECK shows F true for 6 ≤ b < 64 only through finitely many explicit witnesses of large size;
a leg F+ could add them by `decide`-free `norm_num` witnesses (§7, optional). [Vc §F] compares the closed form with
brute force for b = 64…229, k = 0…12 and six larger b.

### V-D3. Kernels as finite trigonometric sums, and the comparison through them (replaces the integrals of PROOF (7.2)–(7.4), (8.1); `Kernel`)

**Definition.** `TrigRep b P C Φ` :⟺ Φ(u) = Σ_{i∈ι} W_i·e(Σ_c θ_i(c)·u_c) for all u : Fin b → ℤ, for some finite type ι,
frequencies θ_i ∈ P and Σ_i |W_i| ≤ C. **Algebra (compiled):** `char` (one character, C = 1), `mono`, `congr`, `add`
(C + C′), `smul` (|a|C), `mul` (frequencies add: P, P′ → P″ ∋ θ + θ′; C·C′), `prod` over a finset for P ∋ 0 closed
under +.

**`chiR_fth`, `chiMR_fth`.** For θ : Fin b → ℝ put f_θ(c) = e(θ_c) for c < b and 1 above (`fth`). In a class
(`ClassData`), by `pdig_word` (V-D6), χ_r(f_θ) = Σ_{t∈A_t} e(θ·N(N₁+t)); by `lmean_pow_fth` and `pdigE_word`,
χ_r^mod(f_θ) = Σ_{t∈A_t} Σ_{y ∈ piAntidiag N′} Mult(y)·e(θ·(y + e_t)) with N′ = w₂ + w₃ − 4D.

**`kernel_compare`.** If Φ is a `TrigRep b P C` and every θ ∈ P has ln b + 5 + 5S(f_θ) ≤ G, then
|Σ_{t∈A_t} Φ(N − k) − Σ_t Σ_y Mult(y)Φ(y + e_t − k)| ≤ C·M·b^{2−Y}. Proof: insert the representation; the two sides are
Σ_i W_i e(−kΣ_cθ_i(c))·χ_r(f_{θ_i}) and the same with χ^mod (exchange of finite sums; e(θ·(v − k)) = e(−kΣθ)e(θ·v));
|e(·)| = 1, `compare_fixed` for each i, Σ|W_i| ≤ C. ∎ No measure, no Fubini.

**`compare_fixed`** (PROOF Prop. 4.3; **compiled** from `sizeV`, `G_le_sqrt`, `loc_F`, `hypV`, `eaddV` and the
checker's `fixed_base_comparison`): ‖χ_r(f) − χ_r^mod(f)‖ ≤ M·b^{2−Y} for |f| ≤ 1 with ln b + 5 + 5S(f) ≤ G.

### V-D4. The local facts for f close to 1, without integrals (replaces PROOF Lemma 3.1 (b); `LocF`)

Let b ≥ 8, |f(c)| ≤ 1, p(c) := f(c) − 1 (c < b), S² := Σ_{c<b}|p(c)|², c₀ := (b−1)/2, and
ε(t) := lf(t) − φ(t) = (1/b)Σ_{c<b} p(c)e(−ct) (`lf_sub_phi`, **compiled**), E_j(x) := (1/b)Σ_c p(c)(c − c₀)^j e(−(c−c₀)x) (`Emom`).

**(i) `norm_eps_le`:** |ε(t)| ≤ (1/b)Σ|p| ≤ S/√b (Cauchy–Schwarz). [Vc §LocF]

**(ii) `norm_eps_le_cell`.** Let a < b, a/b ≤ t − z < (a+1)/b, x := (a + 1/2)/b, δ := t − z − x ∈ [−1/(2b), 1/(2b)). Then
|ε(t)| = |ε(t − z)| = |(1/b)Σ_c p(c)e(−(c − c₀)(x + δ))| (the factor e(−c₀(t−z)) has modulus 1; ε has period 1).
Put z_c := −2πi(c − c₀)δ, |z_c| ≤ 2π·(b/2)·(1/(2b)) = π/2. By `Complex.exp_bound'` with n = b (‖z_c‖/(b+1) ≤ 1/2):
e(−(c−c₀)δ) = Σ_{j<b} z_c^j/j! + ρ_c, |ρ_c| ≤ 2(π/2)^b/b!. Hence
(1/b)Σ_c p(c)e(−(c−c₀)x)e(−(c−c₀)δ) = Σ_{j<b} ((−2πiδ)^j/j!)E_j(x) + (1/b)Σ_c p(c)e(…)ρ_c, and with |p| ≤ 2, |2πδ| ≤ π/b:
|ε(t)| ≤ Σ_{j<b} (π/b)^j/j!·|E_j(x)| + 4(π/2)^b/b! = `Bcell b f a`. ∎ ★★★ (the exchange of Σ_j and Σ_c is finite).

**(iii) `parseval_centres`:** Σ_{a<b}|(1/b)Σ_{c<b} v(c)e(−c(a+1/2)/b)|² = (1/b)Σ_c|v(c)|²: expand the square; for c, c′ < b,
Σ_{a<b} e((c′ − c)(a + 1/2)/b) = e((c′−c)/(2b))·Σ_a e((c′−c)a/b) = b·[c = c′] (`sum_ee_div` with t = c′ − c, |t| < b).

**(iv) `sum_norm_Emom_le`:** E_j(x) = e(c₀x)·(1/b)Σ_c v_j(c)e(−cx) with v_j(c) = p(c)(c − c₀)^j, |c − c₀| ≤ b/2; by
Cauchy–Schwarz over the b centres and (iii): Σ_a|E_j(x_a)| ≤ √b·((1/b)Σ_c|v_j(c)|²)^{1/2} ≤ (b/2)^j·S.

**(v) `sum_Bcell_le`:** Σ_a Bcell(a) ≤ S·Σ_{j<b}(π/2)^j/j! + 4b(π/2)^b/b! ≤ e^{π/2}S + 1 ≤ 5S + 1
(`Real.sum_le_exp_of_nonneg`; `exp_pi_half_lt`: π/2 < 1.575, e^{0.7875} ≤ Σ_{m<6} 0.7875^m/m! + 2·0.7875⁶/6! (`Real.exp_bound'`
or `Complex.exp_bound'` on reals) = 2.1979, squared 4.831 < 5; 4b(π/2)^b/b! ≤ 1 for b ≥ 8). [Vc §LocF: ε ≤ Bcell at 9
points of every cell for 16 digit functions in bases 8–64, never exceeded; Σ Bcell ≤ 5S + 1 in all 16]

**(vi) `norm_phi_le_67`** (PROOF Lemma 3.2): d := ‖t‖ ≥ 1/(b+1) − 1/b³ ≥ 2/(3b) (b³ − 2b² − 3b − 3 ≥ 0, b ≥ 4); if d ≥ 1/b,
`norm_phi_le_inv` gives ≤ 1/2; else `norm_phi_le_near` gives ≤ 1 − (b−1)³d²/(2b) ≤ 1 − (2/9)((b−1)/b)³ ≤ 6/7 (14(b−1)³ ≥ 9b³
for b ≥ 8). [Vc §phi]

**(vii) `loc_F`:** g := `gF` = min(1, env b 0 a + Bcell a). Fields: `hf`; g ∈ [0, 1] (Bcell ≥ 0); Σg ≤ (ln b + 4) + 5S + 1
≤ G (`sum_env_le` at c = 0, (v)); G ≥ 1; `env`: ‖lf(t)‖ ≤ min(‖lf‖, ‖φ(t − 0)‖ + ‖ε(t)‖) ≤ min(1, env + Bcell) by
`norm_lf_le_one`, `norm_phi_le_env` (c = 0) and (ii); ‖lmean·φ(t)‖ ≤ ‖φ(t)‖ ≤ min(1, env) (`norm_lmean_le_one`); `rho`:
‖lf‖ ≤ 6/7 + S/√b ≤ 6/7 + 3/70 = 9/10 by (vi), (i) and S ≤ (3/70)√b; ‖lmean·φ‖ ≤ 6/7. ∎

### V-D5. The parameters of a fixed base (replaces PROOF Lemmas 4.1, 4.2 and the end of Prop. 4.3; `ParamsV`)

λ′ := `Nat.clog b (k*b)` (so b^{λ′−1} < kb ≤ b^{λ′}: `Nat.pow_pred_clog_lt_self`, `Nat.le_pow_clog`), Y := 8 + (b+1)λ′,
m := Y − 4 (ladder's m; `mV_add`), τ = 447Y, K₁ = 84τ + 2, K₂ = 232τ + 3, D = K₁(ℒ+1) (`DV`, an `irreducible_def`: Appendix
A.1), N′ = kb − 4D, T_j = (b^Y 2^j)^447 = `TJ b m 446 j`, E_small = 2^450 G^14/b^Y.

**`sizeV`** (PROOF 4.1 (a)): from G ≥ ℒ + 5 and G^447 ≤ b < 2^{ℒ+1}: 2^x ≤ G ⟹ 447x ≤ ℒ (`two_pow_le_of_logJ`, as in
ladder's `GJ_facts`); iterate x = 2, 9, 11, 12: ℒ ≥ 894, G ≥ 899, ℒ ≥ 4023, G ≥ 4028, ℒ ≥ 4917, G ≥ 4922, ℒ ≥ 5364, G ≥ 5369;
G^446 ≤ b; 2^5364 ≤ b. [Vc §G: least ℒ with (ℒ+5)^447 ≤ 2^{ℒ+1} is 5364]

**`YV_pow`:** b^Y = b⁸·(b^{λ′})^{b+1} ≥ b⁸(kb)^{b+1}; kb ≥ b⁵ > b⁴ gives λ′ ≥ 5.

**The master inequality** (used inside `DV_facts`, `w2_room`, `etaV`, the tail of R; a helper lemma `k_master` of the
leg): k ≥ 2^80·b²λ′²(ℒ+1)². Proof: b^{λ′−1} < kb gives b^{λ′−2} < k (λ′ ≥ 2), and k ≥ b⁴; so k ≥ b²·b^{max(2, λ′−4)}. If
λ′ ≤ 6: b² ≥ 2^{2ℒ} ≥ 2^80·36·(ℒ+1)². If λ′ ≥ 7: b^{λ′−4} ≥ 2^ℒ·2^{λ′−5} and λ′² ≤ 2^{λ′} (λ′ ≥ 4, induction), so
b^{λ′−4} ≥ 2^ℒ/32·λ′² ≥ 2^80λ′²(ℒ+1)² (2^ℒ ≥ 2^85(ℒ+1)² for ℒ ≥ 5364).

**`DV_facts`** (4.1 (c), (d)): D ≥ K₁ ≥ 37548Y ≥ b. D ≤ 37549·Y(ℒ+1) ≤ 37549(b+3)λ′(ℒ+1) (Y ≤ (b+3)λ′ as 8 ≤ 2λ′), so
20(4D + 46b)² ≤ 20·(150196(b+3)λ′(ℒ+1) + 46b)² ≤ 2^42·b²λ′²(ℒ+1)² ≤ k. [Vc §params: exact at b = 2^5364, 2^5562, 2^6000 and
λ′ = 5, 6, 7, 10, 55]

**`w2_room`** (4.1 (e)): 2D + (K₁+2)·7(448Y + 2)(ℒ+1) ≤ 2^30·Y²(ℒ+1)·… ≤ 2^34·b²λ′²(ℒ+1)² ≤ k/3·b/b ≤ kb/3 ≤ w₂.

**`hypV`** (4.2): ladder's `hypJ` proof with `GJ b m` → G: (H1) `w2_room`; (H2) `hQJ`, `hVJ` with 2^257, 2^31, 2^710, 2^74
≤ b (`two_pow_le_of_logJ`, ℒ ≥ 5364); (H3) K₂ + 2 ≤ D; (H4) `stabIndex_log`; (H5) `hpJ`, `hsJ`; T strictly monotone
`TJ_strictMono`, T 0 = b^τ; (H6) the `hsmall` field: `sigma_le_arcs` at Gn = G, r = 446 (G^{446·447} ≤ b^{446} from
G^447 ≤ b by `pow_mul`), X = b^Y2^{j+1}, then `hsmall_real` with B = b^Y and Σ_j 2^{−j} ≤ 2 (ladder's `hsmallJ` verbatim).

**`etaV`:** η_w = 3π(w − 2D)b^{K₂}/b^D + 2(9/10)^{⌊(w−2D)/(K₁+2)⌋} ≤ 3/b^{447Y+1}: first term: w ≤ kb ≤ b^{λ′} and
D − K₂ ≥ 447Y + λ′ + 4 [Vc §params], so ≤ 3π b^{λ′+K₂−D} ≤ 1/b^{447Y+2}; second: ⌊(w−2D)/(K₁+2)⌋ ≥ 7(448Y+2)(ℒ+1)
(`w2_room`, w ≥ w₂), (9/10)^7 ≤ 1/2 and b < 2^{ℒ+1} give ≤ 2/b^{448Y+2} (ladder's `eta_term2J` pattern with ρ = 9/10).

**`eaddV`:** ladder's `eadd_finalJ` with B = b, E = G^14, P = 2^450, n = 446Y, m = Y − 4: needs 2·2^450G^14 ≤ b and
48G^14 ≤ b (from G^447 ≤ b, G ≥ 5369: 2^451 ≤ G^433), W = G^{σ(T₀)} ≤ G^14 b^{446Y} (`sigma_le_arcs`, X = b^Y), and
`etaV` twice. Conclusion E_small + E_big ≤ 1/b^{Y−2}.

### V-D6. His word and the characters (`Word`)

`cnt b n c` := `(word b 2 3 n).count c`. **`sum_cnt`**: Σ_{c : Fin b} cnt = |word| = len(n²) + len(n³), all letters < b
(`word_lt`, **compiled**; `List.sum_map_count_dedup_eq_length` or `Finset.sum_list_count` with `List.toFinset ⊆ range b`).
**`sum_mul_cnt_modEq`**: Σ_c c·cnt = (digits n²).sum + (digits n³).sum (`Finset.sum_list_count`) ≡ n² + n³ (mod b−1)
(`Nat.modEq_digits_sum (b−1) b (b % (b−1) = 1)`; b = 2: modulus 1). **`pdig_word`**: for len(n²) = w₂,
Π_{i<w₂} f(digit i n²) = (List.map f (digits b n²)).prod (the i-th entry of `Nat.digits` is `digit b i` — `Nat.digits`
`getD`/`Nat.digits_def`, or induction with `Nat.digits_add_two_add_one`), then `Finset.prod_list_map_count` and
Π_c e(θ_c)^{cnt c} = e(Σθ_c cnt c) (`ee_pow_nat'`, `ee_add`). **`pdigE_word`**, **`sum_ecnt`**: the same over the edge
set `range D ∪ Ico (w−D) w` (disjoint, 2D elements: core `edge_disj`). **`lmean_pow_fth`**: ladder's `lmean_pow_vchar`
proof with `Finset.univ : Finset (Fin b)`: lmean = (1/b)Σ_{c:Fin b} e(θ_c) (the sum over `range b` reindexed by
`Fin.sum_univ_eq_sum_range`), `Finset.sum_pow_eq_sum_piAntidiag`, Π_c e(θ_c)^{y_c} = e(Σθ_c y_c).

### V-D7. The multinomial (replaces PROOF Lemma 5.1; `Mult`)

τ_k(y) := k!/(y!·k^{k−y}) (integer exponent; `tauK`). **`mult_eq`**: for y ∈ piAntidiag N with N ≤ kb,
Π_c 1/y_c! = Π_c τ_k(y_c)k^{k−y_c}/k! = k^{kb−N}(k!)^{−b}Π_cτ_k(y_c) (Σ(k − y_c) = kb − N, `zpow` arithmetic), so
Mult(y) = P₀Π_cτ_k(y_c) (`Nat.multinomial_spec`). **`tauK_le_one`, `tauK_pos`**: y ≤ k: τ = Π_{u=y+1}^{k} u/k; y > k:
τ = Π_{u=k+1}^{y} k/u. **`tauK_ge`** ((y − k)² ≤ k): y ≤ k: τ = Π_{i<k−y}(1 − i/k) ≥ 1 − (k−y)(k−y−1)/(2k); y > k with
d = y − k ≤ √k ≤ k: τ = Π_{i=1}^{d}(1 + i/k)^{−1} ≥ Π(1 − i/k) ≥ 1 − d(d+1)/(2k) ≥ 1 − d²/k (Π(1 − x_i) ≥ 1 − Σx_i on [0,1], by
induction). **`mult_ge`**: Π_c τ_k(y_c) ≥ Π_c(1 − (y_c−k)²/k) ≥ 1 − Σ_c (y_c−k)²/k (each factor in [0,1] since
Σ ≤ k). **`sum_mult`**: the multinomial theorem at f ≡ 1/b. **`card_piAntidiag_le`**: y ↦ (y with its last coordinate
set to 0) is injective on piAntidiag N (the last coordinate is N − the others) into the piFinset with t c = range (N+1)
off the last coordinate and {0} on it (`Finset.card_le_card_of_injOn`), of size (N+1)^{b−1}. **`P0_ge`**: 1 = ΣMult ≤
#·P₀ ≤ (N+1)^{b−1}P₀ ≤ (kb)^{b−1}P₀ when N + 1 ≤ kb (`mult_le_P0`).

### V-D8. The kernel of Theorem V, finite (replaces PROOF §6 and §7 Step 2; `Jackson`)

**Objects.** tri(h) := min(h + 1, 2H − 1 − h) (natural subtraction: tri(h) = 0 for h ≥ 2H − 1); P(x) := Σ_{h<2H} tri(h)e(hx/m);
κ₁(x) := |P(x)|²; τ(x)² := (m²/(2π²))(1 − cos(2πx/m)) = (m/π)²sin²(πx/m) (`tau2`); E := Σ tri², E₁ := Σ tri(h)tri(h+1);
for I ⊆ Fin b: κ(u) := Π_{c∈I}κ₁(u_c), Q_τ(u) := Σ_{c∈I}τ(u_c)² + τ(Σ_{c∈I}u_c)², Ψ := (Δ_K² − Q_τ)κ, and
Ψ_J := Π_{c∈J}1[m | u_c]·Ψ. All are m-periodic in each coordinate (`kap1_periodic`, `tau2_periodic`).

**(i) The triangle** (`Etri_sub_E1`, `Etri_ge`): 3E = 2H³ + H and E − E₁ = H: Σ_{h<2H}(tri(h+1) − tri(h))² = 2E − 1 − 2E₁
(tri(0) = 1, tri(2H) = 0), and the differences are +1 for h < H − 1, −1 for H − 1 ≤ h ≤ 2H − 2, 0 at h = 2H − 1: 2H − 1
of them. E ≥ H³/3. Σ_h tri(h) = H² ≤ 2H². [Vc §tri, H ≤ 59]

**(ii) Finite Parseval** (`sum_kap1`, `sum_ee_kap1`, `sum_tau2_kap1`; 2H < m): Σ_{x<m} e(nx/m) = m·[m | n] (`sum_ee_div`) and
|h − h′| < 2H < m give Σ_{x<m}κ₁(x) = mE, Σ_{x<m} e(x/m)κ₁(x) = mE₁ (only h′ = h + 1 survives), hence
Σ_x τ(x)²κ₁(x) = (m²/2π²)(mE − mE₁) = m³H/(2π²). [Vc §Parseval, five (m, H)]

**(iii) Moments on the grid** (`sum_kapI`, `sum_QI_kapI_le`; gridI = Π_c (range m if c ∈ I else {0})):
`Finset.prod_univ_sum` gives Σ κ = (mE)^q, Σ τ(v_c)²κ = (m³H/2π²)(mE)^{q−1} for c ∈ I, and
Σ τ(Σ_I v_c)²κ = (m²/2π²)((mE)^q − Re Π_c Σ_x e(x/m)κ₁(x)) = (m²/2π²)((mE)^q − (mE₁)^q) ≤ (m²/2π²)·q·m(E − E₁)(mE)^{q−1}
(x^q − y^q ≤ q(x−y)x^{q−1} for 0 ≤ y ≤ x). Total ΣQ_τκ ≤ (q m²H/(π²E))(mE)^q ≤ R′·(mE)^q, R′ := 3qm²/(π²H²). [Vc §second
moment: exact enumeration q = 1, 2]

**(iv) τ near 0** (`tau2_ge_jordan`, `tau2_ge_fine`): for 2|x| ≤ m, sin(π|x|/m) ≥ 2|x|/m (`Real.mul_le_sin`), so
τ(x)² ≥ 4x²/π²; for π|x| ≤ m, y := π|x|/m ∈ [0, 1], sin y > y − y³/6 ≥ 0 (`Real.sin_gt_sub_cube`), sin²y ≥ y²(1 − y²/3), so
τ(x)² ≥ x²(1 − π²x²/(3m²)). [Vc §tau]

**(v) The Fourier side** (`trig_PsiJ`, by the `TrigRep` algebra): κ₁(u_c) = Σ_{h,h′<2H} tri(h)tri(h′)e((h−h′)u_c/m):
box radius (2H−1)/m in coordinate c, mass (Σtri)² ≤ 4H⁴; τ(u_c)² = (m²/2π²)(1 − e(u_c/m)/2 − e(−u_c/m)/2): radius 1/m in c,
mass m²/π²; τ(Σ_I u_c)²: radius 1/m on all of I, mass m²/π²; 1[m | x] = (1/m)Σ_{a<m}e(ax/m): radius 1 in c, mass 1. With
J ∩ I = ∅ the frequencies of Ψ_J lie in the box `rhoV` = (2H/m on I, 1 on J, 0 elsewhere — in particular 0 at c₀) and the
mass is ≤ C_Ψ := (Δ_K² + (q+1)m²/π²)(4H⁴)^q. **`Sq_box`**: Σ_c|e(θ_c) − 1|² ≤ 4j + 4π²q(2H/m)² (|e(x)−1| ≤ 2, ≤ 2π|x|).

**(vi) The numbers** (`TheoremV`): s := ⌊√(b−1)⌋ + 1 (√(b−1) < s ≤ √(b−1) + 1), H := R₀kb, m := 72s·kb, so 2H/m = R₀/(36s)
≤ R₀/(36√(b−1)) and m/H = 72s/R₀; Δ_K² := (9/8)R′ = 27q(72s)²/(8π²R₀²).
- `box_ok`: 5S ≤ 5(2√j + 2π√q·R₀/(36s)) ≤ 10√j + (10π/36)R₀ ≤ 15⌈√j⌉ + R₀, and ln b ≤ (ℒ+1)ln 2 ≤ ℒ: so
  ln b + 5 + 5S ≤ G. [Vc §constants]
- `Δ2V_le`: Δ_K²(1 + 1/b) ≤ Δ² = 46²(b−1)²/R₀² ⟸ 27·72²·q·s²(1 + 1/b) ≤ 8π²·2116(b−1)² (R₀ cancels), with q ≤ b − 1 and
  s² ≤ (√(b−1)+1)²: ratio 0.838 at b = 2^5364 [Vc §Delta2V]; and R₀ ≤ G ≤ b^{1/447} ≤ 6s.
- 2H < m (R₀ < 36s), so (ii)–(iii) apply.

**(vii) Step 1 (`psiJ_pos_imp`).** Let |u_c| ≤ kb, Σ_c u_c = 0, Ψ_J(u) > 0. Then Π_J 1[m | u_c] ≠ 0, so m | u_c, and
|u_c| ≤ kb < m gives u_c = 0 on J. And Ψ(u) > 0 with κ ≥ 0 gives Q_τ(u) < Δ_K², so each τ(u_c)² < Δ_K² (c ∈ I) and
τ(Σ_I u_c)² < Δ_K². Since Σ_I u_c = −u_{c₀} (Σu = 0, u_J = 0), the c₀ term is τ(u_{c₀})². For every c ∉ J, |u_c| ≤ kb ≤ m/2
(Jordan applies): |u_c| < (π/2)Δ_K =: X; and πX ≤ m [Vc §u small], so (iv) gives τ(u_c)² ≥ u_c²(1 − ε) with
ε := π²X²/(3m²) ≤ 1/(b+1) [Vc §eps]. Hence Σ_{c∉J}u_c² ≤ Q_τ/(1−ε) < Δ_K²(1 + 1/b) ≤ Δ² (`Δ2V_le`). ∎

**(viii) Step 4 (`model_lower`).** Fix e (Σe = 4D). For y ∈ piAntidiag N′ put u(y) := y + e − k (Σu = 0, |u_c| ≤ kb).
Only y with u_J = 0 contribute (as in (vii)). Write Ψ⁺ = max(Ψ, 0), Ψ⁻ = max(−Ψ, 0) on gridI.
(1) *Injective*: y ↦ (u(y)_c mod m)_{c∈I} is injective on {u_J = 0} (|u_c| < m/2 on I, u_J = 0 and u_{c₀} = −Σ_I u_c).
(2) *Onto the positive part*: every v ∈ gridI with Ψ(v) > 0 is attained: let v̄_c be the centred representatives; as in
(vii) |v̄_c| < X, and |Σ_I v̄_c| ≤ qX < m/2 so Σ_I v̄_c is the centred representative of Σ_I v_c; put u_c := v̄_c (I),
u_J := 0, u_{c₀} := −Σ_Iv̄_c; then Σ_{c∉J}u_c² < Δ² ≤ (46b)², y := k − e + u ≥ k − 4D − 46b ≥ 0 (`DV_facts`), Σy = N′.
(3) *Weights*: by `mult_eq`, Mult(y) = P₀ϑ(y) with 0 < ϑ ≤ 1 (`tauK_*`), and at the attained positive points
Σ_c(y_c − k)² = ‖u − e‖² ≤ (4D + 46b)² ≤ k/20, so ϑ ≥ 19/20 (`mult_ge`).
Hence Σ_y Mult(y)Ψ_J(u(y)) ≥ P₀[(19/20)Σ_{gridI}Ψ⁺ − Σ_{gridI}Ψ⁻] = P₀[(19/20)ΣΨ − (1/20)ΣΨ⁻] ≥ P₀[(19/20)(Δ_K² − R′) −
(1/20)R′](mE)^q = P₀[(19/20)Δ_K² − R′](mE)^q (ΣΨ = Δ_K²(mE)^q − ΣQκ ≥ (Δ_K² − R′)(mE)^q; Ψ⁻ ≤ Q_τκ) ≥ P₀·(1/16)R′(mE)^q, since
(19/20)(9/8) − 1 = 0.06875 ≥ 1/16. ∎ ★★★ (the bookkeeping of (1)–(2) is the riskiest step of V: use
`Finset.sum_image` for (1) and `Finset.sum_le_sum_of_subset_of_nonneg` for (2)).

**(ix) Step 5 (`card_cong_ge`, `final_ineqV`).** |A_t| ≥ ⌊M/(b−1)⌋ ≥ M/(2b) (M ≥ 2b; one residue class mod b − 1 in an interval
of M integers). Then C_Ψ·M·b^{2−Y} < (M/(2b))·P₀·(1/16)R′(mE)^q: with E ≥ H³/3, Δ_K² ≤ (q+1)m²/π² (H ≥ 4),
P₀ ≥ (kb)^{−(b−1)} (`P0_ge`, N′ + 1 ≤ kb), it reduces to b^{Y−2} > (64(q+1)b/(3q))·(12H/m)^q·H²·(kb)^{b−1}; 12H/m = R₀/(6s) ≤ 1,
(q+1)/q ≤ 2, H ≤ b·kb, and b^{Y−2} ≥ b⁶(kb)^{b+1} = b⁶k²b²(kb)^{b−1} > 43b·b²k²b²(kb)^{b−1}. [Vc §final V, base-2 logs]

### V-D9. Theorem R on the grid (replaces PROOF §8 Steps 1–5; `Arcs`)

d := b − 1, m with d | m and m > 2kb; vectors a : Fin b → ℕ with a_{b−1} = 0 (`gridR`); F(a) := e(−kΣ_c a_c/m)χ(a/m).

**Step 1 (`inversionR`).** For n ∈ A: Π_{c<d}(1/m)Σ_{a_c<m} e(a_c(N_c − k)/m) = Π_{c<d}1[N_c = k] (|N_c − k| ≤ kb < m;
`sum_ee_div`); and Σ_{c<b}N_c = kb (`sum_cnt`) makes this `KNice b k n`. Exchange the finite sums (`Finset.prod_univ_sum`
with t c = range m or {0}). ∎

**Step 2 (`FR_shift`).** shift_J(a)_c := (a_c + J·c·(m/d)) mod m (c < d). The mod changes a_c by a multiple of m, which changes
neither e(−ka_c/m) nor e(a_c N_c/m). So F(shift_J a) = F(a)·Π over n ∈ A of the phase e(J·Σ_{c<d}c(N_c − k)/d) — the same for
all n: Σ_{c<b}c·N_c ≡ n² + n³ ≡ k·b(b−1)/2 = k·Σ_{c<b}c (mod d) (`sum_mul_cnt_modEq`, the definition of `Ak`), so
Σ_{c<b}c(N_c − k) ≡ 0, and the term c = d = b − 1 is d(N_d − k) ≡ 0. So the phase is 1. ∎ [CHECK: s_check.py]

**Step 3 (`sum_dist_ge`, `l2_dist_triangle`, `grid_decomp`).** For i ≢ 0 (mod d): Σ_{c<d}‖ic/d‖² ≥ d/64 (PROOF §8 Step 3; with
γ = gcd(i, d), d′ = d/γ ≥ 2, the residues ic mod d are γ copies of the multiples of 1/d′; at least d′/4 of them in
[1/4, 3/4] for d′ ≥ 4; d′ = 2, 3 by hand) [Vc §d/64, exact for d ≤ 300]. ℓ² triangle inequality for ‖·‖ (`distInt_add_le`
and Minkowski: `Real.sqrt` of sums, `Finset.sum_mul_sq_le_sq_mul_sq`). If a ∈ shift_J(Major0) ∩ shift_{J′}(Major0) with
J ≢ J′, then (Σ_c‖(J − J′)c/d‖²)^{1/2} ≤ 1/4 + 1/4, but it is ≥ (d/64)^{1/2} > 1/2 for d ≥ 17: contradiction. Membership:
a ∈ shift_J(Major0) ⟺ Σ_c‖a_c/m − Jc/d‖² ≤ 1/16 (‖·‖ has period 1 and (Jc·(m/d) mod m)/m ≡ Jc/d), so the grid is the
disjoint union of the d sets shift_J(Major0) and `Minor`; `shiftR` is injective on the grid with image in the grid, so
Σ_{shift_J(Major0)}F = Σ_{Major0}F∘shift_J = Σ_{Major0}F. ∎ ★★★ (riskiest lemma of R: a `Finset.sum_disjiUnion` over
J < d plus the minor filter; budget 200 lines)

**Step 4 (`norm_lmean_sq_le`, `major0_lower`).** (a) |Σ_{c<b}z_c|² = b² − (1/2)Σ_{c,c′}|z_c − z_{c′}|² for |z_c| = 1, keep the pairs
(c, d), (d, c) with z_d = 1: ≤ b² − Σ_{c<d}|e(θ_c) − 1|² = b² − 4Σsin²(πθ_c) ≤ b² − 16Σ‖θ_c‖² (|sin πx| ≥ 2‖x‖, from
`Real.mul_le_sin` after reducing x to [−1/2, 1/2]). [Vc §mu] (b) Φ_R(u) := m^{−d}Σ_{a∈Major0} e(Σ_c θ̄(a)_c u_c), θ̄(a)_c :=
a_c/m − round(a_c/m) (centred; e(θ̄·u) = e(a·u/m) for integer u), is a `TrigRep` with frequencies in
P_R := {θ_{b−1} = 0, Σθ² ≤ 1/16} and mass ≤ 1; for θ ∈ P_R, S² ≤ 4π²Σθ² ≤ π²/4, so ln b + 5 + 5S ≤ ℒ + 5 + 5π/2 + 1 ≤ ℒ + 17 = G.
`kernel_compare` (A = the full class with residue t_k, `Ak` = that class by `ClassData.mem`): |m^{−d}Σ_{Major0}F − model| ≤
M·b^{2−Y} ≤ 2b|A|·b^{2−Y} ≤ |A|(kb)^{−(b−1)}/4 (b^{Y−2} ≥ b⁶(kb)^{b+1}). (c) The model over the whole grid is exactly
Σ_{n∈A}Mult(k·1 − e_n) (Step 1's inversion for the model; the unique y has y_d = k − e_{n,d}) ≥ |A|P₀(1 − (4D)²/k) ≥
(19/20)|A|P₀. (d) Off Major0 (centred θ, Σ‖θ_c‖² > 1/16): |model(a)| ≤ |A|·|lmean|^{N′} ≤ |A|(1 − 1/b²)^{⌊N′/2⌋} (by (a);
|edge character| = 1); (1 − 1/b²)^{b²} ≤ 1/2 (ladder's `one_sub_pow_le`) and ⌊N′/2⌋ ≥ b²·⌊k/(4b)⌋, so ≤ |A|·2^{−⌊k/(4b)⌋}
≤ |A|(kb)^{−(b−1)}/4 by the master inequality [Vc §tail]; the grid average of it is ≤ the same. (e) Re(m^{−d}Σ_{Major0}F) ≥
(19/20 − 1/4 − 1/4)|A|P₀ ≥ |A|(kb)^{−(b−1)}/4 (`P0_ge`). ∎

**Step 5 (`reductionR`, compiled).** If no n ∈ A is k-nice, Step 1 and Step 3 give 0 = d·X + Y with
X = m^{−d}Σ_{Major0}F, Y = m^{−d}Σ_{Minor}F; real parts: d·Re X = −Re Y ≤ m^{−d}Σ_{Minor}‖χ‖ < d|A|/(4(kb)^{d}) ≤ d·Re X by
`MinorArcBound` and Step 4: contradiction. Every n ∈ A is a root. ∎

## 5. Every lemma, module by module

Statements are those of the scratch package (Appendix C prints them all verbatim, extracted by script from the
snapshot); this section gives for each the pointer, the route and the mark. "**proved**" = compiled with a proof in
the scratch package; "proved*" = composed there from `sorry` lemmas.

### 5.1 `Classes` (V-D1) — independent of `ladder`

| lemma | route | mark |
|---|---|---|
| `croot`, `croot_spec`, `lt_croot`, `croot_le` | `Nat.sInf_mem`, `Nat.notMem_of_lt_sInf`, `Nat.sInf_le` | **proved** |
| `len_eq_iff` | `Nat.lt_digits_length_iff`, `Nat.digits_length_le_iff` | **proved** |
| `len_sum_mod5` | V-D1 (c) | ★★ |
| `ClassData`, `BigClass` | structures (fields as in §1.3 of the snapshot) | — |
| `class_exists` | V-D1 (a)–(d): define the five thresholds, L := (w+3)/5, i := (w+3)%5 | ★★★ (≈ 200 lines; four cases) |
| `class_big` | V-D1 (e) on top of the same thresholds | ★★ |
| `classData_unique` | `mem` at N₁, N₁′, N₁+M−1, N₁′+M′−1, `omega` | **proved** |

### 5.2 `Feasible` (V-D2)

| lemma | route | mark |
|---|---|---|
| `residue_exists` | three cases, explicit witnesses `2u + 4u·Q` | ★★ |
| `knice_len`, `knice_residue` | `sum_cnt`-type count over `word` (here inline, without `Word`), `Nat.modEq_digits_sum` | ★★ |
| `knice_feasible` | from the two | **proved** |
| `not_feasible_parity` | V-D2 | **proved** |
| `feasible_iff` | V-D2 | **proved*** (from `len_sum_mod5`, `residue_exists`, `class_exists`) |

`Feasible` must not import `Word` (which imports `ladder`); `knice_len`/`knice_residue` redo the two list facts of `sum_cnt`
and `sum_mul_cnt_modEq` locally (≈ 40 lines), or `Word`'s list lemmas are moved into a `ladder`-free module `WordBasic` —
the leg's choice, no statement changes.

### 5.3 `CompareV` — **compiled** (the checker's file; namespace changed, `#print axioms` lines removed)

### 5.4 `LocF` (V-D4)

| lemma | route | mark |
|---|---|---|
| `lf_sub_phi` | algebra | **proved** |
| `norm_eps_le` | V-D4 (i) | ★ |
| `norm_eps_le_cell` | V-D4 (ii) | ★★★ (riskiest of `LocF`: complex Taylor with `Complex.exp_bound'`, reindexing, `ee` as `Complex.exp`) |
| `parseval_centres` | V-D4 (iii) | ★★ |
| `sum_norm_Emom_le` | V-D4 (iv) | ★★ |
| `exp_pi_half_lt` | V-D4 (v) | ★ |
| `sum_Bcell_le` | V-D4 (v) | ★ |
| `norm_phi_le_67` | V-D4 (vi) | ★★ |
| `loc_F` | V-D4 (vii) | ★★ |

### 5.5 `ParamsV` (V-D5)

| lemma | route | mark |
|---|---|---|
| `mV_add` | `omega` | **proved** |
| `sizeV` | ladder's `GJ_facts` pattern | ★★ |
| `YV_pow` | `Nat.le_pow_clog`, `Nat.pow_pred_clog_lt_self` | ★ |
| `DV_facts` | master inequality | ★★ |
| `w2_room` | master inequality | ★★ |
| `hypV` | `hypJ` copy | ★★ |
| `etaV` | `etaL_leJ`/`eta_term2J` pattern | ★★ |
| `eaddV` | `eaddJ` copy with `eadd_finalJ` | ★★ |

The leg adds `k_master` (V-D5) and keeps `hG : G ^ 447 ≤ b` out of the context of every `nlinarith` (ladder's pitfall 1).

### 5.6 `Mult` (V-D7): `mult_eq` ★★, `tauK_pos` ★, `tauK_le_one` ★★, `tauK_ge` ★★, `P0_pos` ★, `mult_le_P0` ★, `mult_ge` ★★, `sum_mult` ★, `card_piAntidiag_le` ★★, `P0_ge` ★.

### 5.7 `Word` (V-D6): `norm_fth_le` **proved**, `word_lt` **proved**, `sum_cnt` ★★, `sum_mul_cnt_modEq` ★★, `pdig_word` ★★ (the `Nat.digits` ↔ `digit` bridge; ladder's `countP_digits_gen` is the model), `pdigE_word` ★, `sum_ecnt` ★, `lmean_pow_fth` ★★.

### 5.8 `Kernel` (V-D3): `TrigRep.char`, `.mono`, `.congr`, `.add`, `.smul`, `.mul`, `.prod` **proved**; `G_le_sqrt` **proved**; `compare_fixed` **proved***; `chiR_fth` ★★, `chiMR_fth` ★★ (unfold `chiR`/`chiMR`, `pdig_word` with `ClassData.l2/l3`, `lmean_pow_fth`, `pdigE_word`, `Finset.mul_sum`); `kernel_compare` ★★ (V-D3; the two exchanges of finite sums).

### 5.9 `Jackson` (V-D8): `tri_le` **proved**, `E1tri_nonneg` **proved**, `kap1_nonneg` **proved**, `Box.add` **proved**; `Etri_sub_E1` ★★, `Etri_ge` ★, `sum_kap1` ★★, `sum_ee_kap1` ★★, `sum_tau2_kap1` ★, `kap1_periodic` ★, `tau2_periodic` ★, `tau2_nonneg` ★, `tau2_ge_jordan` ★★, `tau2_ge_fine` ★★, `sum_kapI` ★★, `sum_QI_kapI_le` ★★★ (riskiest of `Jackson`: three grid sums through `Finset.prod_univ_sum`, the real part of a product), `trig_PsiJ` ★★, `Sq_box` ★.

### 5.10 `TheoremV`: `Δ2V_le` ★★ (real arithmetic with `Nat.sqrt`), `box_ok` ★★ (`Real.sqrt` of sums, ⌈√j⌉₊), `psiJ_pos_imp` ★★, `model_lower` ★★★ (V-D8 (viii); the riskiest lemma of the package), `card_cong_ge` ★, `final_ineqV` ★★ (positive reals, `pow` bookkeeping; give the leg the reduced form of V-D8 (ix)), `theoremV_class` ★★ (composition: `kernel_compare` with `trig_PsiJ`, `box_ok`, `model_lower`, `card_cong_ge`, `final_ineqV`, then `Finset.exists_lt_of_sum_lt`-type extraction of t and `psiJ_pos_imp` with u = N − k), `theoremV` ★★ (bridge: `feasible_iff`'s data — `class_big`, `residue_exists`, the witness t — and `Fin b` ↔ `range b` for J; the conclusion's first two items from `ClassData.mem` and `CongR`), `theoremV_all` **proved**.

### 5.11 `Arcs` (V-D9): `inversionR` ★★, `FR_shift` ★★, `shiftR_mem` ★, `shiftR_injOn` ★★, `sum_dist_ge` ★★, `l2_dist_triangle` ★★, `grid_decomp` ★★★, `norm_lmean_sq_le` ★★, `major0_lower` ★★★ (composition of V-D9 Step 4 (b)–(e); needs a `TrigRep` for Φ_R, the model inversion, and the tail).

### 5.12 `TheoremR`: `Ak_nonempty` ★ (from `feasible_iff`'s proof), `reductionR` **proved***, `hypR_of_large` ★★ (`crude_threshold` at g = 450, then (ℒ+17)^447 ≤ (ℒ+5)^900 since ℒ + 17 ≤ 2(ℒ+5) and 2^447 ≤ (ℒ+5)^447), `conj5_of_minor` **proved***.

## 6. Milestones

- **S0 (skeleton; one runner, ≈ 20 min).** Make `~/research/leanc/knice/` from `scratch-v` (sources of the snapshot,
  lakefile/manifest names changed to `knice`, a git repository, `integration.lock` discipline as in `ladder`'s
  NOTES), `Check.lean` printing the axioms of `feasible_iff`, `theoremV`, `reductionR`, `conj5_of_minor`, and of every
  **proved** lemma. Full build exit 0.
- **Legs (300–900 lines each; three at a time; each in its own clone `kn-<leg>`):**

| leg | modules / lemmas | est. lines | riskiest lemma | depends on (statements only) |
|---|---|---|---|---|
| F | `Classes`, `Feasible` (all) | 550 | `class_exists` | — |
| W | `Word`, `Mult` (all) | 520 | `pdig_word` | — |
| P | `ParamsV` (all) | 420 | `hypV` | — |
| L | `LocF` (all) | 430 | `norm_eps_le_cell` | — |
| K | `Kernel` (`G_le_sqrt`, `chiR_fth`, `chiMR_fth`, `kernel_compare`), `Jackson` (all) | 650 | `sum_QI_kapI_le` | — |
| V | `TheoremV` (all) | 520 | `model_lower` | — |
| R | `Arcs`, `TheoremR` (all) | 650 | `grid_decomp` | — |

  Order (three at a time): **round 1: F, L, K** (F is the first deliverable; L and K carry the two new analytic
  ideas, V-D4 and V-D8); **round 2: P, W, V**; **round 3: R**. Estimate: 7 legs, about 4,100 new lines; at the
  measured rate of this week (L and E: 300–900 lines per leg in 10–40 min) about three rounds of an hour.
- **Fallback order:** F alone (round 1) is a deliverable; then V (needs F's `class_big`, W, P, L, K, V); then R (needs
  everything of V except `TheoremV`, plus `Arcs`). R without V is possible (it uses neither `Jackson` nor `TheoremV`).

## 7. Risks and open choices

### 7.1 Risks, most serious first

1. **`model_lower` (V-D8 (viii))**: the correspondence between the compositions y and the grid points of (ℤ/m)^I
   (centred representatives, the coordinate c₀ recovered from Σu = 0, the two-step τ argument) is the one place
   where the finite design has real content beyond PROOF. The mathematics is checked [Vc §u small, eps]; the Lean
   bookkeeping may take 300+ lines. Fallback that keeps the statement: prove (2) with a `Finset.image` of the explicit
   inverse map v ↦ y and `Finset.sum_le_sum_of_subset_of_nonneg`.
2. **`norm_eps_le_cell` (V-D4 (ii))**: Taylor of `Complex.exp` inside a finite sum, with ee = exp(2πi·). Constants are
   generous (5 vs e^{π/2} = 4.81; the remainder is ≤ 4(π/2)^b/b!). If it stalls, the fallback is R = 2 sample points
   per cell (|z| ≤ π/4 < 1 allows `Complex.exp_bound` instead of `exp_bound'`; constant √2·e^{π/4} = 3.10 — better).
3. **`grid_decomp` (V-D9 Step 3)**: a disjoint union of d shifted sets inside a product grid; `Finset.sum_disjiUnion`
   with the disjointness from `sum_dist_ge` + `l2_dist_triangle`.
4. **`class_exists`**: four cases of integer-root inequalities; long but each step is a monotone power inequality.
5. Elaboration: any `x ^ e` whose exponent unfolds to a product with the literal 446/447 hits `maximum recursion`
   (found here: `P0 b k (DJ b m 446)`); hence `DV` is an `irreducible_def` (use `DV_def` to unfold). Keep `YV`, `mV`
   plain `def`s (they are safe).

### 7.2 Open choices (the director's)

- F for 6 ≤ b < 64 (leg F+, optional): the statement would read `6 ≤ b`; it needs explicit witnesses for the finitely
  many small (b, k) where the class has fewer than b − 1 roots, plus the general argument with a b-dependent L₀. Not
  designed; value low.
- Theorem V is stated with the written Δ = 46(b−1)/R₀; the design has 16 % room in Δ² (§2.1) and could give
  Δ = 42(b−1)/R₀ at no cost. Not done (the statement follows PROOF).
- `MinorArcBound` quantifies ∃ m; a ∀-m version (or the integral form) would be a stronger hypothesis, hence a weaker
  theorem. The ∃-m form is the weakest hypothesis the proof uses.
- The Lemma 4.1 (g)-type numerical threshold for V (b ≥ 2^5562 ⟹ the hypothesis) is **not** formalised; `theoremV` is
  stated with the hypothesis `GV b R₀ j ^ 447 ≤ b`, exactly as PROOF. For R, `hypR_of_large` gives b ≥ 2^18900 via
  `crude_threshold` (no 2000-digit base case); the exact 2^5564 would need `decide` on (5581)^447 ≤ 2^5564 and an
  induction (not attempted).

### 7.3 What would change the architecture

- A proof of (MIN) by a method other than the L¹ comparison would replace `MinorArcBound` by its proof and make
  `conj5_of_minor` a proof of `conj5`; nothing else changes.
- If `ladder`'s `compareL` were generalised to a residue r natively, `CompareV` would shrink to `arcsW` (no change of
  statements here).

## Appendix A. Pitfalls met in the scratch package (add to `ladder`'s list)

1. **`maximum recursion depth` at a bare `sorry`** when a statement contains `P0 b k (DJ b m 446)` or
   `Mult b (DV b k) y` (a real power whose exponent is a natural expression containing the literal 446): elaboration
   whnf-unfolds `(m+4)*(446+1)` in unary. Fix: `irreducible_def DV …` (now in `ParamsV`); unfold with `DV_def` only
   inside proofs about `DV`.
2. `TrigRep` closures: after `refine ⟨…, fun u => ?_⟩` the goal is `(fun u => …) u = …`: `dsimp only` before `rw`.
3. `ee 0 = 1`: `by simpa using ee_intCast 0` (no public `ee_zero`).
4. Decidability: `Major0`, `Minor` are real inequalities: `noncomputable instance … := Classical.decPred _` in `Arcs`;
   `KNice` by `inferInstanceAs (Decidable (∀ d < b, _))`. Do **not** `open Classical` in `MinorArcBound` (two different
   instances would appear in `reductionR`).
5. Mathlib v4.36.0 names checked (`Names.lean`, `logs/`): `Nat.notMem_of_lt_sInf` (not `not_mem_…`),
   `Nat.lt_digits_length_iff`, `Nat.digits_length_le_iff`, `Nat.length_digits` (not `digits_len`), `Complex.exp_bound'`,
   `Real.sum_le_exp_of_nonneg`, `Real.mul_le_sin`, `Real.sin_gt_sub_cube` (no upper bound on x), `Real.cos_bound`,
   `Nat.modEq_digits_sum`, `Finset.sum_list_count`, `Finset.prod_list_map_count`, `Finset.sum_pow_eq_sum_piAntidiag`,
   `Nat.multinomial_spec`, `Finset.prod_univ_sum`, `Finset.card_le_card_of_injOn`, `Finset.sum_image`,
   `Finset.sum_le_sum_of_subset_of_nonneg`, `Finset.sum_mul_sq_le_sq_mul_sq`, `Nat.le_pow_clog`, `Nat.pow_pred_clog_lt_self`.
   **Absent:** `Nat.digits_len`, `Finset.card_piAntidiag`, `Finset.sum_le_sum_of_inj`, `Real.cos_sq_half`,
   `Finset.one_sub_sum_le_prod` (prove Π(1 − x) ≥ 1 − Σx by induction).
6. `exponent 5364 exceeds the threshold 256` is a warning only (`2 ^ 5364` in `sizeV` is never evaluated).

## Appendix B. What compiles with proofs in the scratch package (build `logs/build-08.log`)

Proved (no `sorry` in the proof): `croot_spec`, `lt_croot`, `croot_le`, `len_eq_iff`, `classData_unique` (Classes);
`knice_feasible` (from its two lemmas), `not_feasible_parity` (Feasible); everything of `CompareV` (the checker's ten declarations); `lf_sub_phi` (LocF); `mV_add` (ParamsV);
`norm_fth_le`, `word_lt` (Word); `TrigRep.char`, `.mono`, `.congr`, `.add`, `.smul`, `.mul`, `.prod`, `G_le_sqrt` (Kernel); `tri_le`,
`E1tri_nonneg`, `kap1_nonneg`, `Box.add` (Jackson); `theoremV_all` (from `theoremV`). Proved* (composed from `sorry`
lemmas, no further work): `feasible_iff`, `compare_fixed`, `reductionR`, `conj5_of_minor`.

## Appendix C. Every definition and statement (extracted from `scratch-v-snapshot/KNice5/*.lean` by script; proofs omitted)


### C.1 `KNice5.Classes`

```lean
/-- the least `n` with `b ^ p ≤ n ^ e` (`sInf ∅ = 0` never occurs for `b, e ≥ 1`) -/
noncomputable def croot (b p e : ℕ) : ℕ := sInf {n | b ^ p ≤ n ^ e}
theorem croot_spec {b p e : ℕ} (hb : 1 ≤ b) (he : 1 ≤ e) : b ^ p ≤ croot b p e ^ e
theorem lt_croot {b p e n : ℕ} (hn : n < croot b p e) : n ^ e < b ^ p
theorem croot_le {b p e n : ℕ} (hn : b ^ p ≤ n ^ e) : croot b p e ≤ n
/-- the length in base `b` through powers (his `len` is `(Nat.digits b x).length`) -/
theorem len_eq_iff {b x w : ℕ} (hb : 2 ≤ b) (hw : 1 ≤ w) :
    Niceness.len b x = w ↔ b ^ (w - 1) ≤ x ∧ x < b ^ w
/-- Theorem F (b): the total length is never `≡ 1 (mod 5)` -/
theorem len_sum_mod5 {b n : ℕ} (hb : 2 ≤ b) :
    (Niceness.len b (n ^ 2) + Niceness.len b (n ^ 3)) % 5 ≠ 1
/-- the data of the class of roots of total length `w`: an interval `[N₁, N₁ + M)` on which
both lengths are constant -/
structure ClassData (b w N₁ M w₂ w₃ : ℕ) : Prop where
  hw : w₂ + w₃ = w
  mem : ∀ n, Niceness.len b (n ^ 2) + Niceness.len b (n ^ 3) = w ↔ N₁ ≤ n ∧ n < N₁ + M
  l2 : ∀ t < M, Niceness.len b ((N₁ + t) ^ 2) = w₂
  l3 : ∀ t < M, Niceness.len b ((N₁ + t) ^ 3) = w₃
  r2 : ∀ t < M, (N₁ + t) ^ 2 < b ^ w₂
  r3 : ∀ t < M, (N₁ + t) ^ 3 < b ^ w₃
  hbM : b ≤ M
  hN1 : 1 ≤ N₁
/-- Lemma 1.1 (a) and the size `M ≥ b` (V-D1), for every `b ≥ 64` -/
theorem class_exists {b w : ℕ} (hb : 64 ≤ b) (h5 : w % 5 ≠ 1) (h7 : 7 ≤ w) :
    ∃ N₁ M w₂ w₃, ClassData b w N₁ M w₂ w₃
/-- the class with the size facts of PROOF Lemma 1.1 (b) -/
structure BigClass (b w N₁ M w₂ w₃ : ℕ) : Prop extends ClassData b w N₁ M w₂ w₃ where
  hN : N₁ ≤ M + 1
  s2 : b ^ w₂ ≤ b ^ 2 * M ^ 2
  s3 : b ^ w₃ ≤ b ^ 2 * M ^ 3
  h2b : 2 * b ≤ M
  hw2 : w ≤ 3 * w₂
  hw23 : w₂ ≤ w₃
/-- Lemma 1.1 (b) (V-D1), for `b ≥ 4096` and `w ≥ 15` -/
theorem class_big {b w : ℕ} (hb : 4096 ≤ b) (h5 : w % 5 ≠ 1) (h15 : 15 ≤ w) :
    ∃ N₁ M w₂ w₃, BigClass b w N₁ M w₂ w₃
/-- the class is unique: two `ClassData` for the same `w` have the same interval -/
theorem classData_unique {b w N₁ M w₂ w₃ N₁' M' w₂' w₃' : ℕ} (hb : 1 ≤ b)
    (C : ClassData b w N₁ M w₂ w₃) (C' : ClassData b w N₁' M' w₂' w₃') : N₁ = N₁' ∧ M = M'
```

### C.2 `KNice5.Feasible`

```lean
/-- the residue `r` of V-D2 with `r² + r³ ≡ k·(b(b−1)/2) (mod b − 1)` -/
theorem residue_exists {b k : ℕ} (hb : 4 ≤ b) (hpar : ¬ (b % 4 = 3 ∧ k % 2 = 1)) :
    ∃ r, r ^ 2 + r ^ 3 ≡ k * (b * (b - 1) / 2) [MOD b - 1]
/-- Theorem F (a), the length half: a `k`-nice word has `kb` letters -/
theorem knice_len {b k n : ℕ} (hb : 2 ≤ b) (h : Niceness.KNice b k n) :
    Niceness.len b (n ^ 2) + Niceness.len b (n ^ 3) = k * b
/-- Theorem F (a), the residue half -/
theorem knice_residue {b k n : ℕ} (hb : 2 ≤ b) (h : Niceness.KNice b k n) :
    n ^ 2 + n ^ 3 ≡ k * (b * (b - 1) / 2) [MOD b - 1]
/-- **Theorem F (a)**: a `k`-nice root witnesses feasibility -/
theorem knice_feasible {b k n : ℕ} (hb : 2 ≤ b) (h : Niceness.KNice b k n) :
    Niceness.KFeasible b k
/-- the parity obstruction: `b ≡ 3 (mod 4)` and `k` odd exclude every root -/
theorem not_feasible_parity {b k : ℕ} (hb : 2 ≤ b) (h4 : b % 4 = 3) (hk : k % 2 = 1) (n : ℕ) :
    ¬ n ^ 2 + n ^ 3 ≡ k * (b * (b - 1) / 2) [MOD b - 1]
/-- **Theorem F (c)**: the closed form of `KFeasible`, for every `b ≥ 64` and every `k` -/
theorem feasible_iff {b k : ℕ} (hb : 64 ≤ b) :
    Niceness.KFeasible b k ↔ k * b % 5 ≠ 1 ∧ ¬ (b % 4 = 3 ∧ k % 2 = 1)
```

### C.3 `KNice5.CompareV`

```lean
/-- `Setup` without `hw`, `hw2`, `hw3`, `r2`, `r3` -/
structure SetupW (b w₂ w₃ N₁ M : ℕ) : Prop where
  hM : 1 ≤ M
  hN : N₁ ≤ M + 1
  s2 : b ^ w₂ ≤ b ^ 2 * M ^ 2
  s3 : b ^ w₃ ≤ b ^ 2 * M ^ 3
theorem transfer10W {b w₂ w₃ N₁ M a e c f T j : ℕ} {h : ℕ × ℕ} (hW : InvTwo a e c f)
    (hb : 2 ≤ b) (S : SetupW b w₂ w₃ N₁ M) (hT : 1 ≤ T)
    (hZ : 1 / (T : ℝ) ≤ ‖Z10 b w₂ w₃ N₁ M j h‖) :
    InArc b w₂ (QT b a e 1 T) (VT b (c + 2) f 2 T) h.1 ∧
      InArc b w₃ (QT b a e 1 T) (VT b (c + 2) f 2 T) h.2
theorem transfer_top3W {b w₂ w₃ N₁ M T j : ℕ} {h : ℕ × ℕ} (hb : 2 ≤ b)
    (S : SetupW b w₂ w₃ N₁ M) (hT : 1 ≤ T)
    (hZ : 1 / (T : ℝ) ≤ ‖Z10 b w₂ w₃ N₁ M j h‖) :
    InArc b w₃ (QT b 31 10 1 T) (VT b 73 26 2 T) h.2
/-- PROOF.md Lemma 2.3, with no hypothesis on `w₂ + w₃` -/
theorem arcsW {b w₂ w₃ N₁ M : ℕ} (hb : 2 ≤ b) (S : SetupW b w₂ w₃ N₁ M) :
    Arcs b w₂ w₃ N₁ M (QT b 257 84 1) (VT b (707 + 2) 232 2) (QT b 31 10 1) (VT b 73 26 2)
/-- `n² + n³ ≡ r (mod b − 1)` for `n = N₁ + t` -/
def CongR (b N₁ r t : ℕ) : Prop :=
  ((b - 1 : ℕ) : ℤ) ∣ (((N₁ + t) ^ 2 + (N₁ + t) ^ 3 : ℕ) : ℤ) - (r : ℤ)
noncomputable def chiR (b w₂ w₃ N₁ M r : ℕ) (f : ℕ → ℂ) : ℂ :=
  ∑ t ∈ (range M).filter (CongR b N₁ r),
    pdig b w₂ f ((N₁ + t) ^ 2) * pdig b w₃ f ((N₁ + t) ^ 3)
noncomputable def chiMR (b w₂ w₃ D N₁ M r : ℕ) (f : ℕ → ℂ) : ℂ :=
  ∑ t ∈ (range M).filter (CongR b N₁ r), lmean b f ^ (w₂ + w₃ - 4 * D) *
    (pdigE b w₂ D f ((N₁ + t) ^ 2) * pdigE b w₃ D f ((N₁ + t) ^ 3))
theorem cong_charR {b : ℕ} (hb : 2 ≤ b) (N₁ r t : ℕ) :
    ((b : ℂ) - 1)⁻¹ * ∑ j ∈ range (b - 1),
        ee ((j : ℝ) * ((((N₁ + t) ^ 2 + (N₁ + t) ^ 3 : ℕ) : ℝ) - (r : ℝ)) / ((b : ℝ) - 1))
      = if CongR b N₁ r t then 1 else 0
theorem ee_combine (A R B C : ℝ) :
    ee (A - R) * (ee B * ee C) = ee (-R) * ee (A + B + C)
/-- PROOF.md Lemma 2.2 (residue `r`, exponent `w₂ + w₃ − 4D`; no `hw`) -/
theorem chi_subR {b w₂ w₃ D N₁ M r : ℕ} (hb : 2 ≤ b) (hM : 1 ≤ M)
    (r2 : ∀ t < M, (N₁ + t) ^ 2 < b ^ w₂) (r3 : ∀ t < M, (N₁ + t) ^ 3 < b ^ w₃)
    (h2 : 2 * D ≤ w₂) (h3 : 2 * D ≤ w₃) (f : ℕ → ℂ) :
    chiR b w₂ w₃ N₁ M r f - chiMR b w₂ w₃ D N₁ M r f
      = ((b : ℂ) - 1)⁻¹ * ∑ j ∈ range (b - 1), ee (-((j : ℝ) * (r : ℝ) / ((b : ℝ) - 1))) *
          ((M : ℂ) * ∑ h ∈ range (b ^ w₂) ×ˢ range (b ^ w₃),
            DeltaL b w₂ w₃ D f h * Z10 b w₂ w₃ N₁ M j h)
/-- PROOF.md Corollary 2.5: the comparison for the residue `r`, any `w₂, w₃` -/
theorem chi_compareR {b w₂ w₃ D K₁ K₂ T₀ N₁ M r : ℕ} {Q₂ V₂ Q₃ V₃ : ℕ → ℕ} {G ρ Esmall : ℝ}
    {T : ℕ → ℕ} {f : ℕ → ℂ} {g : ℕ → ℝ}
    (A : Arcs b w₂ w₃ N₁ M Q₂ V₂ Q₃ V₃) (L : Loc b f g G ρ)
    (H : HypL b w₂ w₃ D K₁ K₂ T₀ Q₂ V₂ Q₃ V₃ G T Esmall) (hM : 1 ≤ M)
    (r2 : ∀ t < M, (N₁ + t) ^ 2 < b ^ w₂) (r3 : ∀ t < M, (N₁ + t) ^ 3 < b ^ w₃) :
    ‖chiR b w₂ w₃ N₁ M r f - chiMR b w₂ w₃ D N₁ M r f‖
      ≤ M * (Esmall + EbigL b w₂ w₃ D K₁ K₂ T₀ Q₂ V₂ Q₃ V₃ G ρ)
/-- The composite as PROOF.md uses it: total length `w₂ + w₃ = k * b`, the arcs from
`SetupW` (Lemma 2.3), `compareL` (Theorem 2.4), Lemma 2.2 / Corollary 2.5 for residue `r`. -/
theorem fixed_base_comparison {b k w₂ w₃ D K₁ K₂ T₀ N₁ M r : ℕ} {G ρ Esmall : ℝ}
    {T : ℕ → ℕ} {f : ℕ → ℂ} {g : ℕ → ℝ}
    (hlen : w₂ + w₃ = k * b) (S : SetupW b w₂ w₃ N₁ M)
    (r2 : ∀ t < M, (N₁ + t) ^ 2 < b ^ w₂) (r3 : ∀ t < M, (N₁ + t) ^ 3 < b ^ w₃)
    (L : Loc b f g G ρ)
    (H : HypL b w₂ w₃ D K₁ K₂ T₀ (QT b 257 84 1) (VT b (707 + 2) 232 2) (QT b 31 10 1)
      (VT b 73 26 2) G T Esmall) :
    ‖chiR b w₂ w₃ N₁ M r f - chiMR b w₂ w₃ D N₁ M r f‖
      ≤ M * (Esmall + EbigL b w₂ w₃ D K₁ K₂ T₀ (QT b 257 84 1) (VT b (707 + 2) 232 2)
        (QT b 31 10 1) (VT b 73 26 2) G ρ)
```

### C.4 `KNice5.LocF`

```lean
/-- `S(f)² = Σ_{c<b} |f(c) − 1|²` -/
noncomputable def Sq (b : ℕ) (f : ℕ → ℂ) : ℝ := ∑ c ∈ range b, ‖f c - 1‖ ^ 2
/-- the centred moments `E_j(x) = (1/b) Σ_c (f(c) − 1)(c − c₀)^j e(−(c − c₀)x)`, `c₀ = (b−1)/2` -/
noncomputable def Emom (b : ℕ) (f : ℕ → ℂ) (j : ℕ) (x : ℝ) : ℂ :=
  (b : ℂ)⁻¹ * ∑ c ∈ range b, (f c - 1) * ((((c : ℝ) - ((b : ℝ) - 1) / 2) ^ j : ℝ) : ℂ)
    * ee (-((c : ℝ) - ((b : ℝ) - 1) / 2) * x)
/-- the bound of `|lf − phi|` on the cell `a`: Taylor at the centre `(a + 1/2)/b` to order `b` -/
noncomputable def Bcell (b : ℕ) (f : ℕ → ℂ) (a : ℕ) : ℝ :=
  ∑ j ∈ range b, (Real.pi / b) ^ j / (j.factorial : ℝ) * ‖Emom b f j (((a : ℝ) + 1 / 2) / b)‖
    + 4 * (Real.pi / 2) ^ b / (b.factorial : ℝ)
/-- the envelope of `f` -/
noncomputable def gF (b : ℕ) (f : ℕ → ℂ) (a : ℕ) : ℝ := min 1 (env b 0 a + Bcell b f a)
theorem lf_sub_phi (b : ℕ) (f : ℕ → ℂ) (t : ℝ) :
    lf b f t - phi b t = (b : ℂ)⁻¹ * ∑ c ∈ range b, (f c - 1) * ee (-(c : ℝ) * t)
/-- V-D4 (i): `|lf − phi| ≤ S/√b` everywhere (PROOF Lemma 3.1 (a)) -/
theorem norm_eps_le {b : ℕ} (hb : 0 < b) (f : ℕ → ℂ) (t : ℝ) :
    ‖lf b f t - phi b t‖ ≤ Real.sqrt (Sq b f) / Real.sqrt b
/-- V-D4 (ii): Taylor to order `b` around the centre of the cell (★★★) -/
theorem norm_eps_le_cell {b a : ℕ} {t : ℝ} {z : ℤ} (hb : 2 ≤ b) {f : ℕ → ℂ}
    (hf : ∀ c, ‖f c‖ ≤ 1) (ha : a < b) (h1 : (a : ℝ) / b ≤ t - z)
    (h2 : t - z < ((a : ℝ) + 1) / b) :
    ‖lf b f t - phi b t‖ ≤ Bcell b f a
/-- V-D4 (iii): Parseval over the `b` cell centres -/
theorem parseval_centres {b : ℕ} (hb : 0 < b) (v : ℕ → ℂ) :
    ∑ a ∈ range b, ‖(b : ℂ)⁻¹ * ∑ c ∈ range b, v c * ee (-(c : ℝ) * (((a : ℝ) + 1 / 2) / b))‖ ^ 2
      = (b : ℝ)⁻¹ * ∑ c ∈ range b, ‖v c‖ ^ 2
/-- V-D4 (iv): `Σ_a |E_j(centre a)| ≤ (b/2)^j·S` -/
theorem sum_norm_Emom_le {b : ℕ} (hb : 0 < b) (f : ℕ → ℂ) (j : ℕ) :
    ∑ a ∈ range b, ‖Emom b f j (((a : ℝ) + 1 / 2) / b)‖ ≤ ((b : ℝ) / 2) ^ j * Real.sqrt (Sq b f)
/-- `e^{π/2} < 5` -/
theorem exp_pi_half_lt : Real.exp (Real.pi / 2) < 5
/-- V-D4 (v): `Σ_a B(a) ≤ 5 S + 1` -/
theorem sum_Bcell_le {b : ℕ} (hb : 8 ≤ b) (f : ℕ → ℂ) :
    ∑ a ∈ range b, Bcell b f a ≤ 5 * Real.sqrt (Sq b f) + 1
/-- PROOF Lemma 3.2: `|φ| ≤ 6/7` away from the integers -/
theorem norm_phi_le_67 {b : ℕ} {t : ℝ} (hb : 8 ≤ b)
    (ht : 1 / ((b : ℝ) + 1) - 1 / (b : ℝ) ^ 3 ≤ distInt t) : ‖phi b t‖ ≤ 6 / 7
/-- **PROOF Lemma 3.3 in the form used** (V-D4): `Loc` with `g = gF`, `ρ = 9/10` -/
theorem loc_F {b : ℕ} (hb : 8 ≤ b) {f : ℕ → ℂ} (hf : ∀ c, ‖f c‖ ≤ 1) {G : ℝ}
    (hG : Real.log b + 5 + 5 * Real.sqrt (Sq b f) ≤ G)
    (hS : Real.sqrt (Sq b f) ≤ 3 / 70 * Real.sqrt b) :
    Loc b f (gF b f) G (9 / 10)
```

### C.5 `KNice5.ParamsV`

```lean
/-- `λ' = ⌈log_b (kb)⌉` -/
def lamV (b k : ℕ) : ℕ := Nat.clog b (k * b)
/-- `Y = 8 + (b + 1)·λ'`: `b ^ Y ≥ b⁸ (kb)^(b+1)` -/
def YV (b k : ℕ) : ℕ := 8 + (b + 1) * lamV b k
/-- ladder's `m` -/
def mV (b k : ℕ) : ℕ := YV b k - 4
/-- the edge `D = (37548 Y + 2)(⌊log₂ b⌋ + 1)`; irreducible: elaborating `x ^ DV b k` must not
unfold the literal `446` (maximum recursion, BLUEPRINT-V Appendix A) -/
irreducible_def DV (b k : ℕ) : ℕ := DJ b (mV b k) 446
/-- `N′ = kb − 4D` -/
def NV (b k : ℕ) : ℕ := k * b - 4 * DV b k
theorem mV_add (b k : ℕ) : mV b k + 4 = YV b k
/-- what `G ^ 447 ≤ b` gives (PROOF Lemma 4.1 (a)) -/
theorem sizeV {b G : ℕ} (hG : G ^ 447 ≤ b) (hG1 : Nat.log 2 b + 5 ≤ G) :
    5364 ≤ Nat.log 2 b ∧ 5369 ≤ G ∧ G ^ 446 ≤ b ∧ b ≠ 0 ∧ 2 ^ 5364 ≤ b
/-- `b ^ Y ≥ b⁸ (kb)^(b+1)` and `5 ≤ λ'` -/
theorem YV_pow {b k : ℕ} (hb : 2 ≤ b) (hk : b ^ 4 ≤ k) :
    b ^ 8 * (k * b) ^ (b + 1) ≤ b ^ YV b k ∧ 5 ≤ lamV b k ∧ k * b ≤ b ^ lamV b k
/-- `k` against the edge (PROOF Lemma 4.1 (c), (d)): `b ≤ 4D` and `20 (4D + 46 b)² ≤ k` -/
theorem DV_facts {b G k : ℕ} (hG : G ^ 447 ≤ b) (hG1 : Nat.log 2 b + 5 ≤ G) (hk : b ^ 4 ≤ k) :
    b ≤ 4 * DV b k ∧ 20 * (4 * DV b k + 46 * b) ^ 2 ≤ k
/-- PROOF Lemma 4.1 (e) in the form `etaV` needs -/
theorem w2_room {b G k w₂ : ℕ} (hG : G ^ 447 ≤ b) (hG1 : Nat.log 2 b + 5 ≤ G) (hk : b ^ 4 ≤ k)
    (hw : k * b ≤ 3 * w₂) :
    2 * DV b k + (K1J (mV b k) 446 + 2) * (7 * (448 * YV b k + 2) * (Nat.log 2 b + 1)) ≤ w₂
/-- `HypL` for the fixed base (PROOF Lemma 4.2) -/
theorem hypV {b G k w₂ w₃ : ℕ} (hG : G ^ 447 ≤ b) (hG1 : Nat.log 2 b + 5 ≤ G) (hk : b ^ 4 ≤ k)
    (hw : k * b ≤ 3 * w₂) (hw23 : w₂ ≤ w₃) :
    HypL b w₂ w₃ (DV b k) (K1J (mV b k) 446) (K2J (mV b k) 446) (b ^ tauJ (mV b k) 446)
      (QT b 257 84 1) (VT b (707 + 2) 232 2) (QT b 31 10 1) (VT b 73 26 2)
      (G : ℝ) (TJ b (mV b k) 446) (2 ^ 450 * (G : ℝ) ^ 14 / (b : ℝ) ^ YV b k)
/-- `η_w ≤ 3/b^(447Y+1)` for `w₂ ≤ w ≤ kb` (PROOF Prop. 4.3, the η part) -/
theorem etaV {b G k w₂ w : ℕ} (hG : G ^ 447 ≤ b) (hG1 : Nat.log 2 b + 5 ≤ G) (hk : b ^ 4 ≤ k)
    (hw2 : k * b ≤ 3 * w₂) (hw : w₂ ≤ w) (hwk : w ≤ k * b) :
    etaL b w (DV b k) (K1J (mV b k) 446) (K2J (mV b k) 446) (9 / 10)
      ≤ 3 / (b : ℝ) ^ (446 * YV b k + mV b k + 5)
/-- `E_small + E_big ≤ b^(2−Y)` (PROOF Prop. 4.3, final lines; ladder's `eaddJ` pattern) -/
theorem eaddV {b G k w₂ w₃ : ℕ} (hG : G ^ 447 ≤ b) (hG1 : Nat.log 2 b + 5 ≤ G) (hk : b ^ 4 ≤ k)
    (hw : w₂ + w₃ = k * b) (hw2 : k * b ≤ 3 * w₂) (hw23 : w₂ ≤ w₃) :
    2 ^ 450 * (G : ℝ) ^ 14 / (b : ℝ) ^ YV b k
        + EbigL b w₂ w₃ (DV b k) (K1J (mV b k) 446) (K2J (mV b k) 446) (b ^ tauJ (mV b k) 446)
            (QT b 257 84 1) (VT b (707 + 2) 232 2) (QT b 31 10 1) (VT b 73 26 2) (G : ℝ) (9 / 10)
      ≤ 1 / (b : ℝ) ^ (YV b k - 2)
```

### C.6 `KNice5.Mult`

```lean
/-- the multinomial law of `N` uniform digits, `N!/(Π y_c!)·b^(−N)` -/
noncomputable def Mult (b N : ℕ) (y : Fin b → ℕ) : ℝ :=
  (Nat.multinomial Finset.univ y : ℝ) / (b : ℝ) ^ N
/-- `P₀ = N!·k^(kb−N)/((k!)^b·b^N)` -/
noncomputable def P0 (b k N : ℕ) : ℝ :=
  (N.factorial : ℝ) * (k : ℝ) ^ (k * b - N) / ((k.factorial : ℝ) ^ b * (b : ℝ) ^ N)
/-- `τ_k(y) = k!/(y!·k^(k−y))` (an integer power of `k`, either sign) -/
noncomputable def tauK (k y : ℕ) : ℝ := (k.factorial : ℝ) / ((y.factorial : ℝ) * (k : ℝ) ^ ((k : ℤ) - y))
/-- PROOF Lemma 5.1 (b), the identity -/
theorem mult_eq {b k N : ℕ} (hk : 1 ≤ k) (hN : N ≤ k * b) {y : Fin b → ℕ}
    (hy : y ∈ (Finset.univ : Finset (Fin b)).piAntidiag N) :
    Mult b N y = P0 b k N * ∏ c, tauK k (y c)
theorem tauK_pos {k : ℕ} (hk : 1 ≤ k) (y : ℕ) : 0 < tauK k y
theorem tauK_le_one {k : ℕ} (hk : 1 ≤ k) (y : ℕ) : tauK k y ≤ 1
/-- PROOF Lemma 5.1 (a) -/
theorem tauK_ge {k y : ℕ} (hk : 1 ≤ k) (hy : ((y : ℝ) - k) ^ 2 ≤ k) :
    1 - ((y : ℝ) - k) ^ 2 / k ≤ tauK k y
theorem P0_pos {b k N : ℕ} (hk : 1 ≤ k) (hb : 1 ≤ b) : 0 < P0 b k N
theorem mult_le_P0 {b k N : ℕ} (hk : 1 ≤ k) (hN : N ≤ k * b) {y : Fin b → ℕ}
    (hy : y ∈ (Finset.univ : Finset (Fin b)).piAntidiag N) : Mult b N y ≤ P0 b k N
/-- PROOF Lemma 5.1 (b), the lower bound -/
theorem mult_ge {b k N : ℕ} (hk : 1 ≤ k) (hN : N ≤ k * b) {y : Fin b → ℕ}
    (hy : y ∈ (Finset.univ : Finset (Fin b)).piAntidiag N)
    (hs : ∑ c, ((y c : ℝ) - k) ^ 2 ≤ k) :
    P0 b k N * (1 - (∑ c, ((y c : ℝ) - k) ^ 2) / k) ≤ Mult b N y
theorem sum_mult {b N : ℕ} (hb : 1 ≤ b) :
    ∑ y ∈ (Finset.univ : Finset (Fin b)).piAntidiag N, Mult b N y = 1
theorem card_piAntidiag_le {b N : ℕ} (hb : 1 ≤ b) :
    ((Finset.univ : Finset (Fin b)).piAntidiag N).card ≤ (N + 1) ^ (b - 1)
/-- PROOF Lemma 5.1 (c), with the count `(N+1)^(b−1)` of V-D7 -/
theorem P0_ge {b k N : ℕ} (hk : 1 ≤ k) (hb : 2 ≤ b) (hN : N + 1 ≤ k * b) :
    1 / ((k * b : ℕ) : ℝ) ^ (b - 1) ≤ P0 b k N
```

### C.7 `KNice5.Word`

```lean
/-- `N_c(n)`: the occurrences of the digit `c` in his word -/
def cnt (b n c : ℕ) : ℕ := (Niceness.word b 2 3 n).count c
/-- the digit function of a phase vector `θ : Fin b → ℝ` (`1` above the alphabet) -/
noncomputable def fth {b : ℕ} (θ : Fin b → ℝ) (c : ℕ) : ℂ :=
  if h : c < b then ee (θ ⟨c, h⟩) else 1
theorem norm_fth_le {b : ℕ} (θ : Fin b → ℝ) (c : ℕ) : ‖fth θ c‖ ≤ 1
/-- the counts at the `4D` edge positions -/
def ecnt (b w₂ w₃ D n c : ℕ) : ℕ :=
  ((range D ∪ Ico (w₂ - D) w₂).filter (fun i => digit b i (n ^ 2) = c)).card
    + ((range D ∪ Ico (w₃ - D) w₃).filter (fun i => digit b i (n ^ 3) = c)).card
/-- the letters of his word are digits -/
theorem word_lt {b n x : ℕ} (hb : 2 ≤ b) (hx : x ∈ Niceness.word b 2 3 n) : x < b
/-- `Σ_c N_c = ℓ(n²) + ℓ(n³)` -/
theorem sum_cnt {b n : ℕ} (hb : 2 ≤ b) :
    ∑ c : Fin b, cnt b n c = Niceness.len b (n ^ 2) + Niceness.len b (n ^ 3)
/-- `Σ_c c·N_c ≡ n² + n³ (mod b − 1)` (PROOF Theorem F (a)) -/
theorem sum_mul_cnt_modEq {b n : ℕ} (hb : 2 ≤ b) :
    ∑ c : Fin b, (c : ℕ) * cnt b n c ≡ n ^ 2 + n ^ 3 [MOD b - 1]
/-- the product of `fth θ` over the digits of both powers is `e(θ·N(n))` -/
theorem pdig_word {b n w₂ w₃ : ℕ} (hb : 2 ≤ b) (h2 : Niceness.len b (n ^ 2) = w₂)
    (h3 : Niceness.len b (n ^ 3) = w₃) (θ : Fin b → ℝ) :
    pdig b w₂ (fth θ) (n ^ 2) * pdig b w₃ (fth θ) (n ^ 3)
      = ee (∑ c : Fin b, θ c * (cnt b n c : ℝ))
/-- the same over the edge positions -/
theorem pdigE_word {b w₂ w₃ D : ℕ} (hb : 2 ≤ b) (θ : Fin b → ℝ) (n : ℕ) :
    pdigE b w₂ D (fth θ) (n ^ 2) * pdigE b w₃ D (fth θ) (n ^ 3)
      = ee (∑ c : Fin b, θ c * (ecnt b w₂ w₃ D n c : ℝ))
theorem sum_ecnt {b w₂ w₃ D : ℕ} (hb : 2 ≤ b) (h2 : 2 * D ≤ w₂) (h3 : 2 * D ≤ w₃) (n : ℕ) :
    ∑ c : Fin b, ecnt b w₂ w₃ D n c = 4 * D
/-- the multinomial theorem at `fth θ` (ladder's `lmean_pow_vchar` for any phases) -/
theorem lmean_pow_fth {b : ℕ} (hb : 0 < b) (θ : Fin b → ℝ) (N : ℕ) :
    lmean b (fth θ) ^ N
      = ∑ y ∈ (Finset.univ : Finset (Fin b)).piAntidiag N,
          (Mult b N y : ℂ) * ee (∑ c : Fin b, θ c * (y c : ℝ))
```

### C.8 `KNice5.Kernel`

```lean
/-- `Φ` is a finite sum of characters `u ↦ e(θ·u)` with `θ` in `P`, coefficient mass `≤ C` -/
def TrigRep (b : ℕ) (P : (Fin b → ℝ) → Prop) (C : ℝ) (Φ : (Fin b → ℤ) → ℂ) : Prop :=
  ∃ (ι : Type) (_ : Fintype ι) (θ : ι → Fin b → ℝ) (W : ι → ℂ),
    (∀ i, P (θ i)) ∧ ∑ i, ‖W i‖ ≤ C ∧ ∀ u, Φ u = ∑ i, W i * ee (∑ c, θ i c * (u c : ℝ))
theorem TrigRep.char {b : ℕ} (θ₀ : Fin b → ℝ) :
    TrigRep b (fun θ => θ = θ₀) 1 (fun u => ee (∑ c, θ₀ c * (u c : ℝ)))
theorem TrigRep.mono {b : ℕ} {P P' : (Fin b → ℝ) → Prop} {C C' : ℝ} {Φ : (Fin b → ℤ) → ℂ}
    (h : TrigRep b P C Φ) (hP : ∀ θ, P θ → P' θ) (hC : C ≤ C') : TrigRep b P' C' Φ
theorem TrigRep.congr {b : ℕ} {P : (Fin b → ℝ) → Prop} {C : ℝ} {Φ Φ' : (Fin b → ℤ) → ℂ}
    (h : TrigRep b P C Φ) (e : ∀ u, Φ u = Φ' u) : TrigRep b P C Φ'
theorem TrigRep.add {b : ℕ} {P P' P'' : (Fin b → ℝ) → Prop} {C C' : ℝ} {Φ Φ' : (Fin b → ℤ) → ℂ}
    (h : TrigRep b P C Φ) (h' : TrigRep b P' C' Φ')
    (hP : ∀ θ, P θ → P'' θ) (hP' : ∀ θ, P' θ → P'' θ) :
    TrigRep b P'' (C + C') (fun u => Φ u + Φ' u)
theorem TrigRep.smul {b : ℕ} {P : (Fin b → ℝ) → Prop} {C : ℝ} {Φ : (Fin b → ℤ) → ℂ}
    (h : TrigRep b P C Φ) (a : ℂ) : TrigRep b P (‖a‖ * C) (fun u => a * Φ u)
theorem TrigRep.mul {b : ℕ} {P P' P'' : (Fin b → ℝ) → Prop} {C C' : ℝ} {Φ Φ' : (Fin b → ℤ) → ℂ}
    (h : TrigRep b P C Φ) (h' : TrigRep b P' C' Φ')
    (hP : ∀ θ θ', P θ → P' θ' → P'' (θ + θ')) :
    TrigRep b P'' (C * C') (fun u => Φ u * Φ' u)
/-- products over a finset, for a frequency set closed under addition and containing `0` -/
theorem TrigRep.prod {b : ℕ} {ι : Type} [DecidableEq ι] (s : Finset ι) {P : (Fin b → ℝ) → Prop}
    (h0 : P 0) (hadd : ∀ θ θ', P θ → P θ' → P (θ + θ')) {C : ι → ℝ} {Φ : ι → (Fin b → ℤ) → ℂ}
    (h : ∀ i ∈ s, TrigRep b P (C i) (Φ i)) :
    TrigRep b P (∏ i ∈ s, C i) (fun u => ∏ i ∈ s, Φ i u)
/-- `G ≤ (3/70)√b` from `G ^ 447 ≤ b` -/
theorem G_le_sqrt {b G : ℕ} (hG : G ^ 447 ≤ b) (hG1 : Nat.log 2 b + 5 ≤ G) :
    (G : ℝ) ≤ 3 / 70 * Real.sqrt b
/-- the comparison in a fixed base (PROOF Prop. 4.3), any `f` with `|f| ≤ 1` and small `S(f)` -/
theorem compare_fixed {b k G w₂ w₃ N₁ M r : ℕ} {f : ℕ → ℂ}
    (hG : G ^ 447 ≤ b) (hG1 : Nat.log 2 b + 5 ≤ G) (hk : b ^ 4 ≤ k)
    (B : BigClass b (k * b) N₁ M w₂ w₃) (hf : ∀ c, ‖f c‖ ≤ 1)
    (hS : Real.log b + 5 + 5 * Real.sqrt (Sq b f) ≤ G) :
    ‖chiR b w₂ w₃ N₁ M r f - chiMR b w₂ w₃ (DV b k) N₁ M r f‖
      ≤ M * (1 / (b : ℝ) ^ (YV b k - 2))
/-- the two sides at a phase vector (PROOF (7.2), (7.3)) -/
theorem chiR_fth {b k w₂ w₃ N₁ M r : ℕ} (hb : 2 ≤ b) (C : ClassData b (k * b) N₁ M w₂ w₃)
    (θ : Fin b → ℝ) :
    chiR b w₂ w₃ N₁ M r (fth θ)
      = ∑ t ∈ (range M).filter (CongR b N₁ r), ee (∑ c : Fin b, θ c * (cnt b (N₁ + t) c : ℝ))
theorem chiMR_fth {b w₂ w₃ D N₁ M r : ℕ} (hb : 2 ≤ b) (θ : Fin b → ℝ) :
    chiMR b w₂ w₃ D N₁ M r (fth θ)
      = ∑ t ∈ (range M).filter (CongR b N₁ r),
          ∑ y ∈ (Finset.univ : Finset (Fin b)).piAntidiag (w₂ + w₃ - 4 * D),
            (Mult b (w₂ + w₃ - 4 * D) y : ℂ)
              * ee (∑ c : Fin b, θ c * ((y c : ℝ) + ecnt b w₂ w₃ D (N₁ + t) c))
/-- **the comparison through a kernel** (V-D3): a finite trigonometric kernel `Φ` evaluated at
the count vectors minus `k`, against the same kernel under the model -/
theorem kernel_compare {b k G w₂ w₃ N₁ M r : ℕ} {P : (Fin b → ℝ) → Prop} {Cw : ℝ}
    {Φ : (Fin b → ℤ) → ℂ}
    (hG : G ^ 447 ≤ b) (hG1 : Nat.log 2 b + 5 ≤ G) (hk : b ^ 4 ≤ k)
    (B : BigClass b (k * b) N₁ M w₂ w₃)
    (hP : ∀ θ, P θ → Real.log b + 5 + 5 * Real.sqrt (Sq b (fth θ)) ≤ G)
    (hΦ : TrigRep b P Cw Φ) :
    ‖∑ t ∈ (range M).filter (CongR b N₁ r), Φ (fun c => (cnt b (N₁ + t) c : ℤ) - k)
      - ∑ t ∈ (range M).filter (CongR b N₁ r),
          ∑ y ∈ (Finset.univ : Finset (Fin b)).piAntidiag (NV b k),
            (Mult b (NV b k) y : ℂ)
              * Φ (fun c => (y c : ℤ) + ecnt b w₂ w₃ (DV b k) (N₁ + t) c - k)‖
      ≤ Cw * (M * (1 / (b : ℝ) ^ (YV b k - 2)))
```

### C.9 `KNice5.Jackson`

```lean
/-- the triangle `p_h = min(h + 1, 2H − 1 − h)` (zero from `h = 2H − 1` on) -/
def tri (H h : ℕ) : ℕ := min (h + 1) (2 * H - 1 - h)
/-- `P(x) = Σ_{h<2H} p_h e(hx/m)` -/
noncomputable def Ptri (m H : ℕ) (x : ℤ) : ℂ :=
  ∑ h ∈ range (2 * H), (tri H h : ℂ) * ee ((h : ℝ) * (x : ℝ) / m)
/-- `κ₁(x) = |P(x)|²` -/
noncomputable def kap1 (m H : ℕ) (x : ℤ) : ℝ := ‖Ptri m H x‖ ^ 2
/-- `τ(x)² = (m²/2π²)(1 − cos(2πx/m))` -/
noncomputable def tau2 (m : ℕ) (x : ℤ) : ℝ :=
  (m : ℝ) ^ 2 / (2 * Real.pi ^ 2) * (1 - Real.cos (2 * Real.pi * (x : ℝ) / m))
/-- `E = Σ p_h²` and `E₁ = Σ p_h p_{h+1}` -/
noncomputable def Etri (H : ℕ) : ℝ := ∑ h ∈ range (2 * H), ((tri H h : ℕ) : ℝ) ^ 2
noncomputable def E1tri (H : ℕ) : ℝ := ∑ h ∈ range (2 * H), ((tri H h : ℕ) : ℝ) * (tri H (h + 1) : ℕ)
/-- the `m`-divisibility indicator -/
noncomputable def dm (m : ℕ) (x : ℤ) : ℝ := if (m : ℤ) ∣ x then 1 else 0
noncomputable def kapI (m H : ℕ) (I : Finset (Fin b)) (u : Fin b → ℤ) : ℝ := ∏ c ∈ I, kap1 m H (u c)
noncomputable def QI (m : ℕ) (I : Finset (Fin b)) (u : Fin b → ℤ) : ℝ :=
  ∑ c ∈ I, tau2 m (u c) + tau2 m (∑ c ∈ I, u c)
/-- `Ψ = (Δ² − Q)·κ` on the coordinates `I` -/
noncomputable def PsiI (m H : ℕ) (Δ2 : ℝ) (I : Finset (Fin b)) (u : Fin b → ℤ) : ℝ :=
  (Δ2 - QI m I u) * kapI m H I u
/-- `Ψ_J = Π_{c∈J} 1[m | u_c] · Ψ` -/
noncomputable def PsiJ (m H : ℕ) (Δ2 : ℝ) (J I : Finset (Fin b)) (u : Fin b → ℤ) : ℝ :=
  (∏ c ∈ J, dm m (u c)) * PsiI m H Δ2 I u
/-- one period of `(ℤ/m)^I`, the other coordinates `0` -/
def gridI (m : ℕ) (I : Finset (Fin b)) : Finset (Fin b → ℕ) :=
  Fintype.piFinset (fun c => if c ∈ I then range m else {0})
/-- a box of frequencies -/
def Box (ρ : Fin b → ℝ) (θ : Fin b → ℝ) : Prop := ∀ c, |θ c| ≤ ρ c
/-- the radii of Theorem V: `2H/m` on `I`, `1` on `J`, `0` elsewhere -/
noncomputable def rhoV (m H : ℕ) (J I : Finset (Fin b)) (c : Fin b) : ℝ :=
  if c ∈ I then 2 * (H : ℝ) / m else if c ∈ J then 1 else 0
theorem tri_le (H h : ℕ) : tri H h ≤ H
/-- `E − E₁ = H` (the differences of the triangle are `±1`, `2H − 1` of them) -/
theorem Etri_sub_E1 (H : ℕ) (hH : 1 ≤ H) : Etri H - E1tri H = H
theorem Etri_ge {H : ℕ} (hH : 1 ≤ H) : (H : ℝ) ^ 3 / 3 ≤ Etri H
theorem E1tri_nonneg (H : ℕ) : 0 ≤ E1tri H
/-- finite Parseval for `P` -/
theorem sum_kap1 {m H : ℕ} (hm : 2 * H ≤ m) :
    ∑ x ∈ range m, kap1 m H x = m * Etri H
/-- the shifted Parseval -/
theorem sum_ee_kap1 {m H : ℕ} (hm : 2 * H < m) :
    ∑ x ∈ range m, ee ((x : ℝ) / m) * (kap1 m H x : ℂ) = (m : ℂ) * (E1tri H : ℂ)
theorem sum_tau2_kap1 {m H : ℕ} (hH : 1 ≤ H) (hm : 2 * H < m) :
    ∑ x ∈ range m, tau2 m x * kap1 m H x = (m : ℝ) ^ 3 * H / (2 * Real.pi ^ 2)
theorem kap1_nonneg (m H : ℕ) (x : ℤ) : 0 ≤ kap1 m H x
theorem kap1_periodic (m H : ℕ) (x z : ℤ) : kap1 m H (x + m * z) = kap1 m H x
theorem tau2_periodic (m : ℕ) (x z : ℤ) : tau2 m (x + m * z) = tau2 m x
theorem tau2_nonneg (m : ℕ) (x : ℤ) : 0 ≤ tau2 m x
/-- Jordan: `τ(x)² ≥ 4x²/π²` on a period -/
theorem tau2_ge_jordan {m : ℕ} {x : ℤ} (hm : 0 < m) (hx : 2 * |x| ≤ m) :
    4 * (x : ℝ) ^ 2 / Real.pi ^ 2 ≤ tau2 m x
/-- near `0`: `τ(x)² ≥ x²(1 − π²x²/(3m²))` -/
theorem tau2_ge_fine {m : ℕ} {x : ℤ} (hm : 0 < m) (hx : Real.pi * |(x : ℝ)| ≤ m) :
    (x : ℝ) ^ 2 * (1 - Real.pi ^ 2 * (x : ℝ) ^ 2 / (3 * (m : ℝ) ^ 2)) ≤ tau2 m x
theorem sum_kapI {b m H : ℕ} (hm : 2 * H ≤ m) (I : Finset (Fin b)) :
    ∑ v ∈ gridI m I, kapI m H I (fun c => (v c : ℤ)) = ((m : ℝ) * Etri H) ^ I.card
/-- the second moment (PROOF Lemma 6.2 (c), as an inequality) -/
theorem sum_QI_kapI_le {b m H : ℕ} (hH : 1 ≤ H) (hm : 2 * H < m) (I : Finset (Fin b)) :
    ∑ v ∈ gridI m I, QI m I (fun c => (v c : ℤ)) * kapI m H I (fun c => (v c : ℤ))
      ≤ 3 * I.card * (m : ℝ) ^ 2 / (Real.pi ^ 2 * (H : ℝ) ^ 2) * ((m : ℝ) * Etri H) ^ I.card
theorem Box.add {b : ℕ} {ρ ρ' θ θ' : Fin b → ℝ} (h : Box ρ θ) (h' : Box ρ' θ') :
    Box (ρ + ρ') (θ + θ')
/-- the Fourier side of `Ψ_J` (PROOF Lemma 6.2 (b)) -/
theorem trig_PsiJ {b m H : ℕ} {Δ2 : ℝ} {J I : Finset (Fin b)} (hH : 1 ≤ H) (hm : 0 < m)
    (hΔ : 0 ≤ Δ2) (hJI : Disjoint J I) :
    TrigRep b (Box (rhoV m H J I))
      ((Δ2 + ((I.card : ℝ) + 1) * (m : ℝ) ^ 2 / Real.pi ^ 2) * (4 * (H : ℝ) ^ 4) ^ I.card)
      (fun u => (PsiJ m H Δ2 J I u : ℂ))
/-- `S(f)²` on the box (PROOF Lemma 3.4) -/
theorem Sq_box {b m H : ℕ} {J I : Finset (Fin b)} {θ : Fin b → ℝ} (hθ : Box (rhoV m H J I) θ) :
    Sq b (fth θ) ≤ 4 * J.card + 4 * Real.pi ^ 2 * I.card * (2 * (H : ℝ) / m) ^ 2
```

### C.10 `KNice5.TheoremV`

```lean
/-- `s = ⌊√(b−1)⌋ + 1 ≥ √(b − 1)` -/
def sV (b : ℕ) : ℕ := Nat.sqrt (b - 1) + 1
/-- `H = R₀·kb` and `m = 72·s·kb`: the frequency radius is `2H/m = R₀/(36 s)` -/
def HV (R₀ b k : ℕ) : ℕ := R₀ * (k * b)
def mmV (b k : ℕ) : ℕ := 72 * sV b * (k * b)
/-- `Δ_K² = (9/8)·3q m²/(π² H²) = 27 q (72 s)²/(8 π² R₀²)` -/
noncomputable def Δ2V (b R₀ q : ℕ) : ℝ :=
  27 * (q : ℝ) * ((72 * sV b : ℕ) : ℝ) ^ 2 / (8 * Real.pi ^ 2 * (R₀ : ℝ) ^ 2)
/-- the defect radius of Theorem V, `Δ = 46(b − 1)/R₀` -/
noncomputable def DeltaT (b R₀ : ℕ) : ℝ := 46 * ((b : ℝ) - 1) / R₀
/-- the constant of the hypothesis: `G = ⌊log₂ b⌋ + 5 + R₀ + 15⌈√j⌉` -/
noncomputable def GV (b R₀ j : ℕ) : ℕ := Nat.log 2 b + 5 + R₀ + 15 * ⌈Real.sqrt j⌉₊
/-- the two arithmetic facts of the kernel: `Δ_K² ≤ Δ²(1 − ε)` with room for the `τ`-step, and
`R₀ ≤ 6 s` -/
theorem Δ2V_le {b R₀ j : ℕ} (hR : 1 ≤ R₀) (hG : GV b R₀ j ^ 447 ≤ b) {q : ℕ} (hq : q ≤ b - 1) :
    Δ2V b R₀ q * (1 + 1 / (b : ℝ)) ≤ DeltaT b R₀ ^ 2 ∧ R₀ ≤ 6 * sV b
/-- every frequency of `Ψ_J` passes the comparison (PROOF Lemma 3.4 + the `G` budget) -/
theorem box_ok {b R₀ j k : ℕ} (hR : 1 ≤ R₀) (hG : GV b R₀ j ^ 447 ≤ b)
    {J I : Finset (Fin b)} (hJ : J.card = j) (hI : I.card ≤ b - 1) {θ : Fin b → ℝ}
    (hθ : Box (rhoV (mmV b k) (HV R₀ b k) J I) θ) :
    Real.log b + 5 + 5 * Real.sqrt (Sq b (fth θ)) ≤ GV b R₀ j
/-- PROOF §7 Step 1 with V-D8: a positive value of `Ψ_J` at a balanced vector in the box -/
theorem psiJ_pos_imp {b R₀ j k : ℕ} (hR : 1 ≤ R₀) (hG : GV b R₀ j ^ 447 ≤ b) (hk : b ^ 4 ≤ k)
    {J : Finset (Fin b)} {c₀ : Fin b} (hc₀ : c₀ ∉ J) {u : Fin b → ℤ}
    (hbox : ∀ c, |u c| ≤ k * b) (hsum : ∑ c, u c = 0)
    (hpos : 0 < PsiJ (mmV b k) (HV R₀ b k) (Δ2V b R₀ (univ \ insert c₀ J).card) J
      (univ \ insert c₀ J) u) :
    (∀ c ∈ J, u c = 0) ∧ ∑ c ∈ univ \ J, ((u c : ℝ)) ^ 2 < DeltaT b R₀ ^ 2
/-- PROOF §7 Step 4: the model term of one root, from below -/
theorem model_lower {b R₀ j k : ℕ} (hR : 1 ≤ R₀) (hGV : GV b R₀ j ^ 447 ≤ b) (hk : b ^ 4 ≤ k)
    {J : Finset (Fin b)} {c₀ : Fin b} (hc₀ : c₀ ∉ J) {e : Fin b → ℕ}
    (he : ∑ c, e c = 4 * DV b k) :
    P0 b k (NV b k) * (1 / 16 * (3 * ((univ \ insert c₀ J).card : ℝ) * ((mmV b k : ℕ) : ℝ) ^ 2
        / (Real.pi ^ 2 * ((HV R₀ b k : ℕ) : ℝ) ^ 2))
        * (((mmV b k : ℕ) : ℝ) * Etri (HV R₀ b k)) ^ (univ \ insert c₀ J).card)
      ≤ ∑ y ∈ (univ : Finset (Fin b)).piAntidiag (NV b k), Mult b (NV b k) y
          * PsiJ (mmV b k) (HV R₀ b k) (Δ2V b R₀ (univ \ insert c₀ J).card) J (univ \ insert c₀ J)
              (fun c => (y c : ℤ) + e c - k)
/-- `|A_t| ≥ M/(2b)` for an interval of `M ≥ 2b` roots and any residue -/
theorem card_cong_ge {b N₁ M r : ℕ} (hb : 2 ≤ b) (hM : 2 * b ≤ M) (hr : ∃ t < M, CongR b N₁ r t) :
    (M : ℝ) / (2 * b) ≤ ((range M).filter (CongR b N₁ r)).card
/-- PROOF §7 Step 5: the main term beats the error -/
theorem final_ineqV {b R₀ j k : ℕ} (hR : 1 ≤ R₀) (hG : GV b R₀ j ^ 447 ≤ b) (hk : b ^ 4 ≤ k)
    {q : ℕ} (hq : q ≤ b - 1) (hq1 : 1 ≤ q) {M : ℝ} (hM : 0 < M) :
    (Δ2V b R₀ q + ((q : ℝ) + 1) * ((mmV b k : ℕ) : ℝ) ^ 2 / Real.pi ^ 2)
        * (4 * ((HV R₀ b k : ℕ) : ℝ) ^ 4) ^ q * (M * (1 / (b : ℝ) ^ (YV b k - 2)))
      < M / (2 * b) * (P0 b k (NV b k) * (1 / 16 * (3 * (q : ℝ) * ((mmV b k : ℕ) : ℝ) ^ 2
          / (Real.pi ^ 2 * ((HV R₀ b k : ℕ) : ℝ) ^ 2))
          * (((mmV b k : ℕ) : ℝ) * Etri (HV R₀ b k)) ^ q))
/-- **Theorem V in convenient terms**: in the class of total length `kb`, in the residue `r` of
`KFeasible`, some root has the digits of `J` exactly `k` times and a defect `< Δ²` on the others -/
theorem theoremV_class {b R₀ j k N₁ M w₂ w₃ r : ℕ} (hR : 1 ≤ R₀) (hG : GV b R₀ j ^ 447 ≤ b)
    (hk : b ^ 4 ≤ k) (B : BigClass b (k * b) N₁ M w₂ w₃) (hr : ∃ t < M, CongR b N₁ r t)
    {J : Finset (Fin b)} (hJ : J.card = j) :
    ∃ t < M, CongR b N₁ r t ∧ (∀ c ∈ J, cnt b (N₁ + t) c = k) ∧
      ∑ c ∈ univ \ J, ((cnt b (N₁ + t) c : ℝ) - k) ^ 2 < DeltaT b R₀ ^ 2
/-- **Theorem V** through his definitions -/
theorem theoremV {b R₀ j k : ℕ} (hR : 1 ≤ R₀) (hG : GV b R₀ j ^ 447 ≤ b)
    (J : Finset ℕ) (hJ : J ⊆ range b) (hJc : J.card = j) (hk : b ^ 4 ≤ k)
    (hF : Niceness.KFeasible b k) :
    ∃ n, Niceness.len b (n ^ 2) + Niceness.len b (n ^ 3) = k * b ∧
      n ^ 2 + n ^ 3 ≡ k * (b * (b - 1) / 2) [MOD b - 1] ∧
      (∀ c ∈ J, (Niceness.word b 2 3 n).count c = k) ∧
      ∑ c ∈ range b \ J, (((Niceness.word b 2 3 n).count c : ℝ) - k) ^ 2
        < (46 * ((b : ℝ) - 1) / R₀) ^ 2
/-- the case `J` = every digit would be `KNice` (vacuous: `G ^ 447 ≤ b` forces `j < b`) -/
theorem theoremV_all {b R₀ k : ℕ} (hR : 1 ≤ R₀) (hG : GV b R₀ b ^ 447 ≤ b) (hk : b ^ 4 ≤ k)
    (hF : Niceness.KFeasible b k) : ∃ n, Niceness.KNice b k n
```

### C.11 `KNice5.Arcs`

```lean
/-- his `A` for `k`: the roots of total length `kb` in the residue of `KFeasible` -/
noncomputable def Ak (b k : ℕ) : Finset ℕ :=
  (range (b ^ (k * b))).filter (fun n => Niceness.len b (n ^ 2) + Niceness.len b (n ^ 3) = k * b ∧
    n ^ 2 + n ^ 3 ≡ k * (b * (b - 1) / 2) [MOD b - 1])
/-- the grid `(ℤ/m)^(b−1)` (last coordinate `0`) -/
def gridR (b m : ℕ) : Finset (Fin b → ℕ) :=
  Fintype.piFinset (fun c => if (c : ℕ) < b - 1 then range m else {0})
/-- `χ(a/m) = Σ_{n∈A} e(Σ_c (a_c/m) N_c(n))` -/
noncomputable def chiA (b k m : ℕ) (a : Fin b → ℕ) : ℂ :=
  ∑ n ∈ Ak b k, ee (∑ c : Fin b, (a c : ℝ) / m * (cnt b n c : ℝ))
/-- `F(a) = χ(a/m)·e(−k Σ_c a_c/m)` -/
noncomputable def FR (b k m : ℕ) (a : Fin b → ℕ) : ℂ :=
  ee (-((k : ℝ) * ∑ c : Fin b, (a c : ℝ) / m)) * chiA b k m a
/-- the major arc at `0`: `Σ_c ‖a_c/m‖² ≤ 1/16` -/
def Major0 (b m : ℕ) (a : Fin b → ℕ) : Prop :=
  ∑ c : Fin b, distInt ((a c : ℝ) / m) ^ 2 ≤ 1 / 16
/-- minor: at ℓ²-distance `> 1/4` from every `P_J = (Jc/(b−1))_c` (modulo `ℤ^(b−1)`) -/
def Minor (b m : ℕ) (a : Fin b → ℕ) : Prop :=
  ∀ J < b - 1, (1 / 16 : ℝ) < ∑ c : Fin b, distInt ((a c : ℝ) / m - (J * (c : ℕ) : ℝ) / ((b : ℝ) - 1)) ^ 2
/-- the shift by `P_J` on the grid -/
def shiftR (b m J : ℕ) (a : Fin b → ℕ) : Fin b → ℕ :=
  fun c => if (c : ℕ) < b - 1 then (a c + J * (c : ℕ) * (m / (b - 1))) % m else 0
noncomputable instance (b m : ℕ) : DecidablePred (Major0 b m) := Classical.decPred _
/-- PROOF §8 Step 1: inversion on the grid (exact, `kb < m`) -/
theorem inversionR {b k m : ℕ} (hb : 2 ≤ b) (hm : k * b < m) :
    ((((Ak b k).filter (fun n => Niceness.KNice b k n)).card : ℕ) : ℂ)
      = 1 / (m : ℂ) ^ (b - 1) * ∑ a ∈ gridR b m, FR b k m a
/-- PROOF §8 Step 2: the symmetry (the `b − 1` major arcs are coherent copies) -/
theorem FR_shift {b k m J : ℕ} (hb : 2 ≤ b) (hdiv : (b - 1) ∣ m) {a : Fin b → ℕ}
    (ha : a ∈ gridR b m) : FR b k m (shiftR b m J a) = FR b k m a
theorem shiftR_mem {b m J : ℕ} (hm : 0 < m) {a : Fin b → ℕ} (ha : a ∈ gridR b m) :
    shiftR b m J a ∈ gridR b m
theorem shiftR_injOn {b m J : ℕ} (hdiv : (b - 1) ∣ m) :
    Set.InjOn (shiftR b m J) (gridR b m : Set (Fin b → ℕ))
/-- PROOF §8 Step 3, the arithmetic: `Σ_{c<d} ‖ic/d‖² ≥ d/64` for `d ∤ i` -/
theorem sum_dist_ge {d i : ℕ} (hd : 2 ≤ d) (hi : ¬ d ∣ i) :
    (d : ℝ) / 64 ≤ ∑ c ∈ range d, distInt ((i * c : ℕ) / (d : ℝ)) ^ 2
/-- the ℓ² triangle inequality for `distInt` -/
theorem l2_dist_triangle {b : ℕ} (x y : Fin b → ℝ) :
    Real.sqrt (∑ c, distInt (x c + y c) ^ 2)
      ≤ Real.sqrt (∑ c, distInt (x c) ^ 2) + Real.sqrt (∑ c, distInt (y c) ^ 2)
/-- PROOF §8 Step 3: the grid is `b − 1` disjoint copies of the major arc at `0` and the minor set -/
theorem grid_decomp {b k m : ℕ} (hb : 18 ≤ b) (hdiv : (b - 1) ∣ m) (hm : 0 < m) :
    ∑ a ∈ gridR b m, FR b k m a
      = ((b : ℂ) - 1) * ∑ a ∈ (gridR b m).filter (Major0 b m), FR b k m a
        + ∑ a ∈ (gridR b m).filter (Minor b m), FR b k m a
/-- `|μ_θ|² ≤ 1 − 16 Σ_c ‖θ_c‖²/b²` when the last phase is `0` -/
theorem norm_lmean_sq_le {b : ℕ} (hb : 1 ≤ b) (θ : Fin b → ℝ)
    (hlast : ∀ c : Fin b, (c : ℕ) = b - 1 → θ c = 0) :
    ‖lmean b (fth θ)‖ ^ 2 ≤ 1 - 16 * (∑ c, distInt (θ c) ^ 2) / (b : ℝ) ^ 2
/-- PROOF §8 Step 4: the major arc at `0` keeps a quarter of the model -/
theorem major0_lower {b k m : ℕ} (hG : (Nat.log 2 b + 17) ^ 447 ≤ b) (hk : b ^ 4 ≤ k)
    (hF : Niceness.KFeasible b k) (hdiv : (b - 1) ∣ m) (hm : 2 * (k * b) < m) :
    ((Ak b k).card : ℝ) / (4 * ((k * b : ℕ) : ℝ) ^ (b - 1))
      ≤ (1 / (m : ℂ) ^ (b - 1) * ∑ a ∈ (gridR b m).filter (Major0 b m), FR b k m a).re
```

### C.12 `KNice5.TheoremR`

```lean
/-- **(MIN) on a grid**: for some modulus `m` with `(b − 1) | m` and `m > 2kb`, the grid average of
`|χ|` over the minor set is below `(b − 1)·|A|·(kb)^(−(b−1))/4` -/
def MinorArcBound (b k : ℕ) : Prop :=
  ∃ m : ℕ, (b - 1) ∣ m ∧ 2 * (k * b) < m ∧
    1 / (m : ℝ) ^ (b - 1) * ∑ a ∈ (gridR b m).filter (Minor b m), ‖chiA b k m a‖
      < ((b : ℝ) - 1) * (Ak b k).card / (4 * ((k * b : ℕ) : ℝ) ^ (b - 1))
/-- `A` is not empty for a feasible `k ≥ 1` (Theorem F's class contains every residue) -/
theorem Ak_nonempty {b k : ℕ} (hb : 64 ≤ b) (hk : 1 ≤ k) (hF : Niceness.KFeasible b k) :
    (Ak b k).Nonempty
/-- **Theorem R**: under the minor-arc bound, a `k`-nice number exists -/
theorem reductionR {b k : ℕ} (hG : (Nat.log 2 b + 17) ^ 447 ≤ b) (hk : b ^ 4 ≤ k)
    (hF : Niceness.KFeasible b k) (hmin : MinorArcBound b k) : ∃ n, Niceness.KNice b k n
/-- every base `b ≥ 2^18900` satisfies the hypothesis of Theorem R (through `crude_threshold`) -/
theorem hypR_of_large {b : ℕ} (hb : 2 ^ 18900 ≤ b) : (Nat.log 2 b + 17) ^ 447 ≤ b
/-- **the reduction**: `conj5` follows from the minor-arc bound for all large `b` and all large
feasible `k` -/
theorem conj5_of_minor
    (h : ∃ b₀ : ℕ, ∀ b, b₀ ≤ b → ∃ K : ℕ, ∀ k, K ≤ k → Niceness.KFeasible b k → MinorArcBound b k) :
    Niceness.conj5
```
