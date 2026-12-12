# BLUEPRINT-L: the ladder beyond conjecture 10 (package `ladder` on top of `conj10`)

Written 2026-12-12 from 02:19 UTC by the designer of line L of `PUSH24/PLAN.md`. The mathematics extends
`DAN12/C10/PROOF.md` through `DAN12/C10J/PROOF.md` ("C10J §x") and `DAN12/C10S/PROOF.md` ("C10S §x"); the Lean
basis is the finished package `conj10` (`LEAN610/conj10/`, design `LEAN610/BLUEPRINT-10.md`, cited as "B10 §x").
Checks behind this file: `PUSH24/L/blueprintL_check.py` (output `blueprintL_check_out.txt`, 7 s, cited as
[Lc §n]) and the scratch Lake package `eventeo:~/research/leanc/scratch-l/` (cited by file: `Defs`, `Defs2`,
`Proofs`, `Extra`, `Names`). **Every Lean statement printed in a `lean` block below compiles there** (Lean 4
v4.36.0, the Mathlib of `conj10`; last full build `logs/extra-01.log`, exit 0); what is *proved* there, not only
stated, is marked "**compiled**". Every library name in `code font` was run through `#check` (`logs/names-01.log`).
Difficulty marks: ★ routine, ★★ needs care, ★★★ long or risky. "Core" = `DigitSumCore`; `Conj10.x` = a lemma of
the finished package, read in its source.

## 0. Verdict

Three rungs were asked for. **L1 and L2 are designed in full; L3 is left out** (§9 says what it would cost).

**L1 (`Ladder.main10_even`, `Ladder.conj10_even`).** For every even b ≥ 2^80000 and every `Setup b w₂ w₃ N₁ M`
(the data of I_b, as in `conj10`):

  #{t < M : (b−1) | n²+n³ and S(n) = b/2}  ≥  #{t < M : (b−1) | n²+n³} / (8√b),   n = N₁ + t,

and through his definitions: for every even b ≥ 2^80000 with b mod 5 ≠ 1,
`(1/8)·|A b|/√b ≤ #{n ∈ A b : lowHalfCount b n = b/2}`. Same c = 1/8 and B = 2^80000 as `conj10`.
`conj10`'s comparison (`Hyp10`, `compare10`, `chi_compare`), inversion, binomial lemmas, bridge and final
arithmetic are used **unchanged**; b = 2ᵏ was used only in `Params` and in three lemmas of `Main` (§4 E1 lists
every place). One new module, ≈ 330 lines.

**L2 (`Ladder.mainJ`, Theorem J for m blocks, two-sided).** Let m ≥ 2, m | b, B := b/m, L := ⌊log₂ b⌋, and

  **(m·(L + 5))^447 ≤ b.**                                                   (the L¹ condition)

For a root n = N₁ + t let N_c(n) be the number of digits d of n² and n³ with ⌊d/B⌋ = c, and call n *balanced*
if N_c(n) = B for every c < m. Then, with A := {t < M : (b−1) | n²+n³},
P := b!/((b/m)!^m·m^b) (`Mcen b m`, the central multinomial probability) and
D := (37548(m+4) + 2)(L + 1) (`DJ b m 446`),

  | #{t ∈ A : n balanced} − |A|·P |  ≤  (2m(4D)²/b)·|A|·P,

and (`mainJ_lower`) #{t ∈ A : n balanced} ≥ c_m·|A|/√(b^{m−1}) with **c_m = m!/(2m^m)**. No parity of b and no
condition b mod 5 enter (they belong to the bridge to his `A b`, `theoremJ_A`); m need not be a power of two;
m ∤ b is not covered. For m = 2 this is L1 again with c = 1/4 and B = 2^18774 [Lc §9].

**The range of m improves on the written one.** For b = 2ᵏ and m = 2ʲ the condition reads
**j ≤ k/447 − log₂(k + 5)** against the written j ≤ k/2328 − log₂(k ln 2 + 2); the least k for j = 1, 2, 3, 10 is
6065, 6563, 7057, 10438 against 36368, 38924, 41464, 58941 [Lc §9]. The gain does **not** come from the inverse
theorem: `Conj10.invTwo` has 2e + f = 2·84 + 232 = 400 against the written 2·78 + 232 = 388. It comes from two
arguments, both proved in §4:

- (a) *Any κ < 1 will do* (J5). The written proof sums the levels with G^{2(p+s)} ≤ G^{28}T^κ, κ ≤ 1/3; `conj10`
  uses κ = 1/2 (square levels). With levels T_j = (b^{m+4}2^j)^{r+1} and the hypothesis G^{E₁(r+1)} ≤ b^r one gets
  κ = r/(r+1); the price is a larger edge D, linear in r, and the edges only need m·D² ≪ b. r = 446 is taken.
- (b) *Only h₂ needs the two-coefficient theorem* (J4). The arc of h₃ comes from the top coefficient alone
  (`WeylTop.invTop 3`, exponents (10, 26)); the level mass is 2G^{p₂+s₂}·2G^{p₃+s₃} with
  p₂ + s₂ ≈ 400·log_b T and p₃ + s₃ ≈ 46·log_b T, so E₁ = 446 instead of 800.

What the method could still give and is **not** designed: a θ-dependent envelope with Σ_a g(a) ≍ √m·log b
(Parseval over the m block phases) would halve the exponent again (j ≲ k/224); see §8, O2.

**L3 (Theorem S), left out.** With L2's abstract comparison in place it is one more module of ≈ 550 lines, and
with the flatness lemma that exists (`DigitSumCrude.U_flat`) it would give the count as
(b−1)·U_b(b(b−1)/2)·|A|·(1 + ϑ) with |ϑ| = O(D/√b), not the written O(1/b). Not a short corollary; §9.

**What is reused.** From `conj10`, unchanged: everything for L1 except `Params` and three lemmas of `Main`; for L2:
`Setup`, `Cong`, `Z10`, `Z10_eq_weyl`, `norm_Z10_le_one`, `cong_char`, `transfer10`, `invTwo`, `arc_of_dist`,
`inArc_mono`, `shells_abs`, `prod_le_pow_of_blocks'`, `range_split'`, `disj_split'`, `card_cong_lower`, the bridge
(`I_structure`, `digitSumOK_iff`, `card_filter_shift`). From the core: `digitProd_inversion`, `coeff_extract`,
`sum_ee_div`, `cell`, `arc_mass`, `arc_mass_full`, `smooth_stab`, `not_smooth_recur`, `stabIndex_log`,
`norm_prod_sub_prod_le`, `norm_phi_le_env`, `sum_env_le`, **`norm_phi_le_near`**, `norm_phi_le_inv`,
`norm_phi_sub_le`, `log_le_G`, `crude_threshold`, `four_mul_le_two_pow`. From `WeylTop`: `invTop`, `expo_table`.
From Mathlib: `Finset.sum_pow_eq_sum_piAntidiag` (the multinomial theorem), `Nat.multinomial_spec`,
`Nat.descFactorial` bounds.

**What is new** (≈ 2,900 lines, 10 modules): the parameters for a general even base (L1); a comparison theorem for
an **arbitrary digit function** f with an abstract list of four local facts (`Loc`) and an abstract transfer
(`Arcs`), obtained from `conj10`'s `Expand` and `Compare` by replacing the low-half function by f; the local
factor of a block-constant function (through base b/m); the top-coefficient arc for h₃; the L¹ condition for two
different arcs with any κ = r/(r+1); the inversion in m dimensions; the multinomial point probabilities.

**Departures from `C10J/PROOF.md`** (each proved in full in §4):

- E1. (L1) The stabilisation index of a general base: D = 506(L+1), the core's `stabIndex_log`; thresholds through
  L = ⌊log₂ b⌋ instead of k.
- J1. φ(t) = φ^{(B)}(t)·ψ(t): the local factor of a block-constant function is the uniform local factor of base
  B = b/m times a factor of modulus ≤ 1. Envelope, its sum m(ln B + 4), and **ρ_m = 1 − 1/(7m²)** all come from the
  core's lemmas on `phi` in base B (no calculus: C10J Lemma 3.2′'s monotonicity argument is replaced by the core's
  `norm_phi_le_near`). The Lipschitz bound holds for every |f| ≤ 1 with constant 3π.
- J2. The expansion for an arbitrary digit function (B10 D2.1 with f for the low-half function).
- J3. The comparison with abstract local facts and abstract arcs.
- J4. Asymmetric arcs: h₃ from `invTop 3`.
- J5. The L¹ condition for two arcs in natural numbers, levels T_j = (b^{m+4}2^j)^{r+1}, and all parameters as
  functions of (m, r, L); the single hypothesis (m(L+5))^447 ≤ b implies every other size condition.
- J6. The inversion in m dimensions **through one dimension**: the vector N is encoded as the integer
  Σ_c N_c(b+1)^c and the core's `coeff_extract` is applied at modulus (b+1)^m with the frequencies
  θ_c = k(b+1)^c/(b+1)^m. No integral over [0,1)^m, no product of finite groups.
- J7. The multinomial without Stirling or Robbins: P(B)²·B^{m−1} is nondecreasing in B (pair the factors r and
  m − r), hence P ≥ m!/(m^m√(B^{m−1})); the edge shift by `descFactorial` bounds and Bernoulli's inequality, with no
  logarithm (replaces C10J Lemmas 8.1′–8.3′).
- J8. The end: a two-sided relative statement with error 2m(4D)²/b.

## 1. The theorems, in convenient terms

Definitions of `conj10` used below (`Conj10/Basic.lean`, `Expand.lean`): `Setup b w₂ w₃ N₁ M` (I_b = {N₁ + t :
t < M}, lengths w₂, w₃, with the six size facts), `Cong b N₁ t := (b − 1) ∣ (N₁+t)² + (N₁+t)³`,
`Scnt b w₂ w₃ N₁ t` (the number of digits below b/2), `digit b i N = N / b^i % b` (core).

### 1.1 L1 (compiled: both theorems are **proved** in `Defs.lean` from the four `sorry` lemmas of §6.1)

```lean
namespace Ladder
/-- the edge size for a general base: the core's stabilisation index for `K₁ = 506` -/
def DE (b : ℕ) : ℕ := 506 * (Nat.log 2 b + 1)

/-- **L1 in convenient terms** -/
theorem main10_even {b w₂ w₃ N₁ M : ℕ} (hB : 2 ^ 80000 ≤ b) (he : 2 ∣ b)
    (S : Setup b w₂ w₃ N₁ M) :
    (((range M).filter (Cong b N₁)).card : ℝ) / (8 * Real.sqrt b)
      ≤ (((range M).filter (fun t => Cong b N₁ t ∧ Scnt b w₂ w₃ N₁ t = b / 2)).card : ℝ)

/-- **L1 through his definitions** -/
theorem conj10_even : ∃ c : ℝ, 0 < c ∧ ∃ B : ℕ, ∀ b : ℕ, 2 ∣ b → b % 5 ≠ 1 → B ≤ b →
    c * (Niceness.A b).card / Real.sqrt b
      ≤ ((Niceness.A b).filter (fun n => Niceness.lowHalfCount b n = b / 2)).card
```

`conj10_even` is `Conj10.conj10_holds` word for word with `rintro b ⟨k, hk3, hk4, hbk⟩ hB` replaced by
`intro b he h5 hB` (the bridge lemmas `I_structure (hb : 64 ≤ b) (h5 : b % 5 ≠ 1)`, `digitSumOK_iff (hb) (he : 2 ∣ b)`,
`lowHalfCount_eq`, `card_filter_shift` never mention 2ᵏ). For odd b his `A b` is the congruence
n² + n³ ≡ (b−1)/2 (mod b−1) and the two halves of the alphabet are unequal: not covered, not looked at.

### 1.2 L2 (compiled: `mainJ_r`, `mainJ`, `mainJ_lower` are **proved** in `Defs2.lean` from the `sorry` lemmas of §6)

```lean
/-- the block of a digit -/
def blk (b m d : ℕ) : ℕ := d / (b / m)
/-- the number of the `w` lowest digits of `N` in block `c` -/
def blkc (b m c w N : ℕ) : ℕ := ∑ i ∈ range w, if blk b m (digit b i N) = c then 1 else 0
def blkcE (b m c w D N : ℕ) : ℕ :=
  ∑ i ∈ range D ∪ Ico (w - D) w, if blk b m (digit b i N) = c then 1 else 0
/-- `N_c(n)` for `n = N₁ + t` -/
def Ncnt (b m w₂ w₃ N₁ t c : ℕ) : ℕ :=
  blkc b m c w₂ ((N₁ + t) ^ 2) + blkc b m c w₃ ((N₁ + t) ^ 3)
def Nedge (b m w₂ w₃ D N₁ t c : ℕ) : ℕ :=
  blkcE b m c w₂ D ((N₁ + t) ^ 2) + blkcE b m c w₃ D ((N₁ + t) ^ 3)
/-- exact balance among the `m` blocks -/
def Bal (b m w₂ w₃ N₁ t : ℕ) : Prop := ∀ c < m, Ncnt b m w₂ w₃ N₁ t c = b / m
instance (b m w₂ w₃ N₁ : ℕ) : DecidablePred (Bal b m w₂ w₃ N₁) := fun _ =>
  inferInstanceAs (Decidable (∀ c < m, _))
/-- the central multinomial probability `b!/((b/m)!^m m^b)` -/
noncomputable def Mcen (b m : ℕ) : ℝ :=
  (b.factorial : ℝ) / (((b / m).factorial : ℝ) ^ m * (m : ℝ) ^ b)
/-- `G = m(⌊log₂ b⌋ + 5)` as a natural number -/
def GJ (b m : ℕ) : ℕ := m * (Nat.log 2 b + 5)
def tauJ (m r : ℕ) : ℕ := (m + 4) * (r + 1)
def K1J (m r : ℕ) : ℕ := 84 * tauJ m r + 2
def K2J (m r : ℕ) : ℕ := 232 * tauJ m r + 3
def DJ (b m r : ℕ) : ℕ := K1J m r * (Nat.log 2 b + 1)

/-- **Theorem J in convenient terms** (two-sided), for the parameter `r` (κ = r/(r+1)) -/
theorem mainJ_r {b m r w₂ w₃ N₁ M : ℕ} (hm : 2 ≤ m) (hmb : m ∣ b) (hr1 : 1 ≤ r) (hr : r ≤ 446)
    (hG : GJ b m ^ (446 * (r + 1)) ≤ b ^ r) (S : Setup b w₂ w₃ N₁ M) :
    |(((range M).filter (fun t => Cong b N₁ t ∧ Bal b m w₂ w₃ N₁ t)).card : ℝ)
        - ((range M).filter (Cong b N₁)).card * Mcen b m|
      ≤ 2 * (((m * (4 * DJ b m r) ^ 2 : ℕ) : ℝ) / b)
          * (((range M).filter (Cong b N₁)).card * Mcen b m)

/-- **Theorem J**: exact balance among `m` blocks, for `(m(⌊log₂ b⌋ + 5))^447 ≤ b` -/
theorem mainJ {b m w₂ w₃ N₁ M : ℕ} (hm : 2 ≤ m) (hmb : m ∣ b)
    (hG : GJ b m ^ 447 ≤ b) (S : Setup b w₂ w₃ N₁ M) :
    |(((range M).filter (fun t => Cong b N₁ t ∧ Bal b m w₂ w₃ N₁ t)).card : ℝ)
        - ((range M).filter (Cong b N₁)).card * Mcen b m|
      ≤ 2 * (((m * (4 * DJ b m 446) ^ 2 : ℕ) : ℝ) / b)
          * (((range M).filter (Cong b N₁)).card * Mcen b m)

/-- the headline: at least `c_m·|A_b|·b^(−(m−1)/2)` balanced roots, `c_m = m!/(2m^m)` -/
theorem mainJ_lower {b m w₂ w₃ N₁ M : ℕ} (hm : 2 ≤ m) (hmb : m ∣ b)
    (hG : GJ b m ^ 447 ≤ b) (S : Setup b w₂ w₃ N₁ M) :
    (((range M).filter (Cong b N₁)).card : ℝ) * ((m.factorial : ℝ) / (m : ℝ) ^ m / 2)
        / Real.sqrt ((b : ℝ) ^ (m - 1))
      ≤ (((range M).filter (fun t => Cong b N₁ t ∧ Bal b m w₂ w₃ N₁ t)).card : ℝ)

/-- L2 through his definitions `A b`, `word` (even `b`, `b mod 5 ≠ 1`) -/
theorem theoremJ_A {b m : ℕ} (hm : 2 ≤ m) (hmb : m ∣ b) (he : 2 ∣ b) (h5 : b % 5 ≠ 1)
    (hG : GJ b m ^ 447 ≤ b) :
    ((Niceness.A b).card : ℝ) * ((m.factorial : ℝ) / (m : ℝ) ^ m / 2)
        / Real.sqrt ((b : ℝ) ^ (m - 1))
      ≤ (((Niceness.A b).filter (fun n => ∀ c < m,
          (Niceness.word b 2 3 n).countP (fun d => decide (d / (b / m) = c)) = b / m)).card : ℝ)
end Ladder
```

Remarks on the statement. (i) `mainJ_r` with a smaller r has a smaller D (hence a smaller error term) and a
stronger hypothesis; `mainJ` is r = 446, where `GJ b m ^ (446·447) ≤ b ^ 446` follows from `hG` by raising to the
power 446 (compiled). (ii) `Mcen b m` is M_j(b) of C10J §0 for m = 2ʲ. (iii) The relative error 2m(4D)²/b tends to 0
for fixed m and, under the hypothesis, uniformly in m: 2m(4D)² ≤ G⁸ and G^447 ≤ b give an error ≤ b^{−439/447}
(§5.3). The written ε_j(b) = 2(m+2)E²/b + 220b^{−m/6−0.49} with E = 932m + 32 is smaller (our E = 4D carries the
factor 447 of r + 1 and the factor L + 1 of a general base); for b = 2ᵏ the factor L + 1 could be removed
(`Conj10.stabIndex_two_pow`), which is not done (§8, O4). (iv) Off-centre targets (C10J (ii)) are not stated;
`inversionJ` is proved for the balanced target only (§8, O5).

## 2. Architecture

### 2.1 The Lake package

Directory `~/research/leanc/ladder/` on eventeo (mirror `PUSH24/L/ladder/`), one library `Ladder`, namespace
`Ladder`, every module starts with `open Finset WeylTop DigitSum Conj10` (**do not** `open Niceness`; no `Ladder`
name coincides with a `Conj10` or `Niceness` name). `lakefile.toml` (the scratch package's with the names changed;
it resolves and builds without fetching anything):

```toml
name = "ladder"
defaultTargets = ["Ladder"]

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

[[lean_lib]]
name = "Ladder"
```

`lean-toolchain`: `leanprover/lean4:v4.36.0`. `lake-manifest.json`: `scratch-l`'s (= `conj10`'s with `"name"`
changed and one entry inserted at the head of `"packages"`:
`{"type": "path", "scope": "", "name": "conj10", "manifestFile": "lake-manifest.json", "inherited": false,
"dir": "../conj10", "copy": false, "configFile": "lakefile.toml"}`). `.lake/packages`: a real directory of
symbolic links with absolute targets, one per entry of `~/research/leanc/conj10/.lake/packages/` (the Mathlib family
resolves into `digitsum-crude/.lake/packages/`, `niceness-conjectures` into `conj10`'s clone). Never `lake update`,
never `lake exe cache get`. The first build in `scratch-l` replayed 18,332 jobs and compiled only the scratch file
(31 s).

### 2.2 Modules, contents, sizes (lines of Lean, estimated)

| module | contents (departure) | lines | imports |
|---|---|---|---|
| `Even` | `DE`; the parameters of `conj10` for a general even base, `hyp10E`, `eadd10E`, `qmod_lowerE`, `main10_even`, `conj10_even` (E1) | 330 | Conj10 |
| `Loc` | `lf`, `lmean`, `Loc`; periodicity, modulus ≤ 1, the Lipschitz bound for any f (J1, generic part) | 130 | DigitSumCore.Phi |
| `ExpandL` | `FL`, `FLM`, `DeltaL`, `pdig`, `pdigE`, `chiL`, `chiML`; `pdig_expansion`, `pdigE_expansion`, `chi_subL` (J2) | 190 | Loc, Conj10.Expand |
| `CompareL` | `Arcs`, `psA`, `HypL`, `etaL`, `EbigL`; `norm_FL_le` … `mid_boundL`, `level_massL`, `big_sumL`, `compareL`, `chi_compareL` (J3) | 480 | ExpandL, Conj10.Compare |
| `Transfer3` | `expo3`, `transfer_top3`, `arcsJ` (J4) | 80 | CompareL, Conj10.Weyl2 |
| `Blocks` | `blk`, `bfun`, `gJ`, `rhoJ`, `GJ`; `lf_bfun_eq`, envelope, ρ_m, `loc_blk` (J1) | 270 | Loc, DigitSumCore.Envelope, DigitSumCrude.Params |
| `CountJ` | `blkc`, `Ncnt`, `Nedge`, `Bal`, `code`, `vchar`, `qcoef`, `qmodJ`; `chiL_coeffJ`, `chiML_coeffJ`, `inversionJ` (J6) | 330 | ExpandL, Blocks |
| `Multi` | `Mcen`; `central_mult_sq`, `Mcen_lower`, `Mcen_ge_pow`, `mult_ratio`, `mult_shift` (J7) | 230 | Mathlib |
| `ParamsJ` | `tauJ`, `K1J`, `K2J`, `DJ`, `TJ`; `GJ_facts`, `bpow_ps_le`, `G_pow_arcs`, `paramJ_le`, `hypJ`, `etaL_leJ`, `eaddJ`, `sideJ` (J5) | 470 | CompareL, Transfer3, Blocks |
| `MainJ` | `qmodJ_bounds`, `final_arithJ`, `mainJ_r`, `mainJ`, `mainJ_lower`, `countP_digits_gen`, `theoremJ_A` (J8) | 290 | ParamsJ, CountJ, Multi, Conj10.Main |
| `Check` | `#print axioms` of the five main theorems | 10 | all |

Total ≈ 2,800 lines (L1: 330; L2: 2,470). For comparison `conj10` is 2,670 lines; its `Compare` 602, `Params` 286,
`Expand` 191.

### 2.3 Dependency graph and what runs in parallel

```
Conj10 ──┬─ Even ───────────────────────────────────────────────────────────────┐
         ├─ Loc ─ ExpandL ─┬─ CompareL ─ Transfer3 ─┐                           │
         │                 │                        ├─ ParamsJ ─┐               │
         ├─ Loc ─ Blocks ──┼────────────────────────┘           ├─ MainJ ───────┴─ Check
         │                 └─ CountJ ───────────────────────────┤
Mathlib ─── Multi ──────────────────────────────────────────────┘
```

`Even` depends on nothing else in `Ladder`. After the skeleton (S0) every module compiles against the statements of
its imports, so any two can be proved at the same time. `CompareL` takes the arcs as a hypothesis `Arcs …` and the
local facts as `Loc …`; `ParamsJ` takes neither (it produces `HypL`); only `MainJ` puts them together.

## 3. Reuse, decided ingredient by ingredient

Statements quoted were read in `LEAN610/conj10/Conj10/*.lean`, `LEANC/digitsum-crude/DigitSumCore/*.lean`,
`LEANC/digitsum-crude/DigitSumCrude/Params.lean`, `LEANC/weyl-top/WeylTop/*.lean`.

**L1.**

| ingredient | decision | Lean |
|---|---|---|
| the comparison for one character, Proposition 7.3 | **reused as is**: `Conj10.chi_compare (hW : InvTwo a e c f) (H : Hyp10 b w₂ w₃ D a e c f K₁ K₂ T₀ G T Esmall) (S : Setup …) (θ)`; `Hyp10` asks `heven : 2 ∣ b`, `hLam : StabIndex b K₁ D` and never b = 2ᵏ | — |
| stabilisation index | **core**, `stabIndex_log (hb : 2 ≤ b) (K) : StabIndex b K (K * (Nat.log 2 b + 1))`, in place of `Conj10.stabIndex_two_pow` | `hyp10E` |
| G¹⁶⁰⁰ ≤ b | **crude package**, `crude_threshold (hg : 10 ≤ g) (hb : 2 ^ (2*g*(2*Nat.clog 2 g + 3)) ≤ b) : ((Nat.log 2 b : ℝ) + 5) ^ (2*g) ≤ b` at g = 1600, and `Conj10.two_mul_pow_le`; `Conj10.G10_pow_le` did the same after `Nat.log_pow` | `G10_pow_leE` |
| the level sum, Q, V, p, s at T₀ = b⁶ | **new copies** of `Conj10.hsmall_term`, `hQ10`, `hV10`, `hp10`, `hs10` with `(hk) (hb : b = 2^k)` replaced by `(hB : 2^80000 ≤ b)`; they used b = 2ᵏ only through `two_pow_le_b`, `b_ge`, `G10_pow_le` | `hsmall_termE`, … |
| η_w ≤ 3/b⁸ | **new**: D is no longer 1500, and b⁻⁸ = 2^{−8k} becomes b⁻⁸ ≥ 2^{−8(L+1)} | `eta10_leE` |
| E_small + E_big ≤ b⁻² | **new copy** of `Conj10.eadd10`; reused: `Conj10.esmall_le`, `Conj10.eadd_final10` (real-number lemmas) | `eadd10E` |
| inversion | **reused as is**: `Conj10.inversion10 (hw) (hD : 4 * D ≤ b) (E) (hE) (s) (hs)` (D arbitrary) | — |
| q(b/2) ≥ \|A\|/(4√b) | **new copy** of `Conj10.qmod_lower` with d = 2·`DE b`; reused: `Conj10.choose_near_central`, `Conj10.Sedge_le` | `qmod_lowerE` |
| \|A\| ≥ M/(2b), the end, the bridge | **reused as is**: `Conj10.card_cong_lower (hb : 64 ≤ b) (S)`, `Conj10.final_arith`, `I_structure`, `digitSumOK_iff`, `lowHalfCount_eq`, `card_filter_shift` | — |

**L2** (ingredients of C10J in its order).

| ingredient of C10J | decision | Lean |
|---|---|---|
| §1: C10 Lemmas 1.1, 1.2 (I_b, A_b) | **reused** through `Setup`, `Cong` and the bridge of `conj10` | — |
| §2: the character of the vector N, F̂, the model | **new** (J2), for any digit function: the core's `digitProd_inversion {b w N} (hb : 2 ≤ b) (hN : N < b ^ w) (f : ℕ → ℕ → ℂ)` is generic; `Conj10.lowc_expansion`, `lowcE_expansion`, `chi_sub10` are stated for `flow b θ` and are copied with f | `pdig_expansion`, `pdigE_expansion`, `chi_subL` |
| §3 Identity, Lemma 3.1′ (envelope, G = m(ln b + 2)) | **reused through J1**: core `norm_phi_le_env` and `sum_env_le` in base b/m at centre 0; G = m(L + 5) | `norm_phiB_le_g`, `sum_gJ_le` |
| Lemma 3.2′ (ρ_j = 1 − 1/(6m²), by calculus) | **replaced** (J1): ρ_m = 1 − 1/(7m²) from core `norm_phi_le_near {b t} (hb : 2 ≤ b) (ht : distInt t ≤ 1 / b) : ‖phi b t‖ ≤ 1 - (b - 1)^3 * distInt t^2 / (2*b)` and `norm_phi_le_inv (hb : 0 < b) (ht : 0 < distInt t) : ‖phi b t‖ ≤ 1 / (2*b*distInt t)` in base b/m; threshold 1/(b+1) − 1/b³ as in `conj10` | `norm_phiB_le_rho` |
| Lemma 3.3′ (Lipschitz) | **new, generic in f**, from core `norm_phi_sub_le (b) (x y) : ‖phi b x - phi b y‖ ≤ π * b * \|x - y\|`, `phi_zero` | `norm_lf_sub_le` |
| Lemma 5.1′ (arc mass) | **reused as is**: core `arc_mass`, `arc_mass_full` take arbitrary weights `g i a` | `level_massL`, `big_sumL` |
| C10 Lemma 6.1 (transfer) | h₂: **reused**, `Conj10.transfer10 (hW : InvTwo a e c f) (hb) (S) (hT) (hZ)`, first component; h₃: **new** (J4) from `WeylTop.invTop 3`, with `Conj10.Z10_eq_weyl`, `arc_of_dist`, `inArc_mono` | `transfer_top3` (**compiled**), `arcsJ` (**compiled**) |
| C10 Lemma 6.2 | **reused** as in `conj10`: `smooth_stab`, `not_smooth_recur` at J = 0, `stabIndex_log` | `mid_boundL`, `hypJ` |
| §7 parameters, (B2_j) | **new** (J5): the core's `G_pow_le` is for one arc and takes the k-th root; its first half is restated as `bpow_ps_le` | `bpow_ps_le`, `G_pow_arcs` (both **compiled**) |
| §7.1′ small sums | **reused**: `Conj10.shells_abs` (abstract) | `compareL` (**compiled**) |
| §7.2′ large sums | **new copy** of `Conj10.mid_bound10`, `big_sum10` with f, ρ; reused: `Conj10.prod_le_pow_of_blocks'`, `range_split'`, `disj_split'`, core `norm_prod_sub_prod_le`, `cell` | `mid_boundL`, `big_sumL` |
| §8 inversion on [0,1)^m | **replaced** (J6): core `coeff_extract (n) (c : ℕ → ℂ) (E) (hn : 0 < n) (h : ∀ k < n, ‖∑ v ∈ range n, c v * ee (k * v / n)‖ ≤ E) (s) (hs : s < n) : ‖c s‖ ≤ E` at n = (b+1)^m | `inversionJ` |
| (8.0) the model is edge + multinomial | **new** (J6), from Mathlib `Finset.sum_pow_eq_sum_piAntidiag (s) (f) (n) : (∑ i ∈ s, f i) ^ n = ∑ k ∈ s.piAntidiag n, multinomial s k * ∏ i ∈ s, f i ^ k i` | `lmean_pow_vchar`, `chiML_coeffJ` |
| Lemma 8.1′ (edge shift, logarithms) | **replaced** (J7): `Nat.pow_sub_le_descFactorial`, `Nat.descFactorial_le_pow`, `Nat.factorial_mul_descFactorial`, `one_add_mul_le_pow` | `mult_ratio`, `mult_shift` |
| Lemma 8.2′ (Robbins) | **replaced** (J7) by an induction on B | `central_mult_sq` (**compiled**), `Mcen_lower` |
| Lemma 8.3′ (off-centre) | **dropped** (only the balanced target) | — |
| §9 conditions | **new** (J5): everything from (m(L+5))^447 ≤ b | `GJ_facts`, `paramJ_le`, `sideJ` |

**Why an abstract comparison and not a third copy.** `conj10` copied the core's `Compare` for the low-half function
instead of generalising it (B10 §3). With L2 the same 450 lines would be copied a third time, and L3 or any other
digit statistic a fourth. The comparison uses the digit function only through: |f| ≤ 1; an envelope g with
0 ≤ g ≤ 1 and Σ_a g(a) ≤ G that bounds both local factors on each cell; a bound ρ for both local factors at
distance ≥ 1/(b+1) − 1/b³ from ℤ. Periodicity, modulus ≤ 1 and the Lipschitz bound hold for every f. So the copy is
made once, with these as a structure `Loc b f g G ρ`; the low-half function (`conj10`), the block function (L2) and
e(θ·digit) on a window (L3) are instances. `conj10` itself is not re-proved from it (it is finished and audited).

