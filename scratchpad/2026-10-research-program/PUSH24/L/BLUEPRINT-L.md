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

## 4. Departures, proved in full

Notation: e(x) = `ee x`, ‖x‖ = `distInt x`, φ^{(n)}(t) = (1/n)Σ_{a<n} e(−at) = core `phi n t`, L = ⌊log₂ b⌋ =
`Nat.log 2 b`, so 2^L ≤ b < 2^{L+1} (`Nat.pow_log_le_self`, `Nat.lt_pow_succ_log_self`).

### E1. `conj10` for every even base: where b = 2ᵏ was used, and what replaces it

`Conj10.Hyp10`, `compare10`, `chi_compare`, `inversion10`, `card_cong_lower`, `final_arith`, `Binom` and the whole
of `Bridge` except `two_pow_mod_five` are stated for a general b (even where the local factor needs it). The
hypothesis b = 2ᵏ, k ≥ 80000 enters `conj10` in exactly these places:

| place in `conj10` | use of b = 2ᵏ | replacement in `Ladder.Even` |
|---|---|---|
| `two_pow_le_b`, `b_ge` | 2ⁿ ≤ 2ᵏ for n ≤ 80000 | `two_pow_le_bE`, `b_geE` from `hB : 2 ^ 80000 ≤ b` (transitivity) |
| `stabIndex_two_pow`, `hyp10.hLam` | divisors of powers of 2ᵏ; D = 1500 ≥ K₁ = 506 | core `stabIndex_log hb 506 : StabIndex b 506 (506 * (Nat.log 2 b + 1))`; **D := `DE b` = 506(L+1)** |
| `G10_eq`, `G10_pow_le` | ⌊log₂ 2ᵏ⌋ = k | none needed: `crude_threshold` is already in terms of `Nat.log 2 b` |
| `hsmall_term`, `hQ10`, `hV10`, `hp10`, `hs10`, `eadd10` | only through the three lemmas above | copies with `hB` |
| `hyp10.heven` | 2 ∣ 2ᵏ | the hypothesis `he : 2 ∣ b` |
| `hyp10.hw2/hw3/hD/hp/hs` | 2·1500 ≤ w, 1397 ≤ 1500, p₀, s₀ ≤ 1500 | `DE_facts`: 1500 ≤ D and 6D ≤ b |
| `eta10_le` | the block count from 2ᵏ = 2²⁰·2^{k−20}; (1/2)^{8k} = b⁻⁸ | `DE_facts` (third fact); (1/2)^{8(L+1)} ≤ b⁻⁸ from b < 2^{L+1}; first term with b^D ≥ b^{1500} |
| `qmod_lower` | m = b/2 − 3000, window d = 3000, 2d² ≤ m | m′ = b/2 − 2D, d = 2D, `DE_facts` (fourth fact) |
| `main10` | b ≥ 2¹⁴; 4·1500 ≤ b | `b_geE`; 4D ≤ w₂ + w₃ = b from `H.hw2`, `H.hw3`, `S.hw` |
| `conj10_holds` | k ≥ 80000 from B ≤ b; 2 ∣ b; b mod 5 ≠ 1 from 4 ∤ k | hypotheses of `conj10_even` |

**The size facts (`DE_facts`).** Let b ≥ 2^80000, D := 506(L+1). Then L ≥ 80000 (`Nat.le_log_of_pow_le`) and
2^L ≤ b. (i) D ≥ 1500. (ii) 6D = 3036(L+1) ≤ b. (iii) 3·(508·(136(L+1) + 1) + 2D) = 210300(L+1) + 1524 ≤ b.
(iv) 2·(2(2D)² + 2D) = 4096576(L+1)² + 2024(L+1) ≤ b. *Proof.* (ii), (iii): the crude package's
`four_mul_le_two_pow (hk : 4 ≤ k) : 4 * k ≤ 2 ^ k` at k = L − 20 gives 2^L = 2²⁰·2^{L−20} ≥ 4194304(L − 20), which
exceeds both left sides for L ≥ 80000 (after `generalize 2 ^ (L - 20) = X`, `omega`, as in `Conj10.eta10_le`).
(iv): let k₁ := (L − 40)/2 ≥ 39980; `four_mul_le_two_pow` gives 4k₁ ≤ 2^{k₁}, so 16k₁² ≤ 2^{2k₁} ≤ 2^{L−40}; and
L + 1 ≤ 2k₁ + 42 ≤ 3k₁, so (L+1)² ≤ 9k₁² ≤ 2^{L−40}; hence the left side is ≤ 4098600(L+1)² ≤ 2⁴⁰·2^{L−40} = 2^L ≤ b. ∎
[Lc §1] evaluates (i)–(iv) and the two threshold inequalities at L = 80000, 80001, 90000, 10⁶.

**The block count and η.** For w with w ≤ b ≤ 3w: by (iii), w − 2D ≥ 508·(136(L+1) + 1), so
nb := ⌊(w − 2D)/508⌋ ≥ 136(L+1) = 17·8(L+1), and (24/25)^{nb} ≤ ((24/25)¹⁷)^{8(L+1)} ≤ 2^{−8(L+1)} ≤ b⁻⁸ (core
`rho_pow`; b < 2^{L+1}). The first term of `eta10 b w D 506 1395` is π(w − 2D)b¹³⁹⁵/b^D ≤ π·b·b¹³⁹⁵/b¹⁵⁰⁰ ≤ b⁻⁸
(D ≥ 1500; `Conj10.eta_term1` after `pow_le_pow_right₀`). So `eta10 b w (DE b) 506 1395 ≤ 3/b⁸`, as in `conj10`.

**The binomial window.** b even and 4D even give b − 4D = 2m′ with m′ := b/2 − 2D ≥ 1. For t ∈ A,
0 ≤ S^edge_t ≤ 4D (`Conj10.Sedge_le`), so x := b/2 − S^edge_t satisfies m′ ≤ x + 2D and x ≤ m′ + 2D;
`Conj10.choose_near_central (hm : 1 ≤ m) (hd : 2 * d ^ 2 ≤ m) (h1 : m ≤ x + d) (h2 : x ≤ m + d)` with d = 2D needs
2(2D)² ≤ m′, which is (iv). The rest of `qmod_lower` is unchanged.

Everything else in the proof of T₁₀ (B10 §5.2, steps 1–7) is word for word the same with D = `DE b`; the
composition is **compiled** (`Defs.lean`, `main10_even`).

### J1. The local factor of a block-constant function through base b/m

Let m ≥ 1, m | b, B := b/m ≥ 1, v : ℕ → ℂ with |v(c)| ≤ 1, f(a) := v(⌊a/B⌋) (`bfun b m v`),
μ := (1/b)Σ_{a<b} f(a) (`lmean b f`), φ_f(t) := (1/b)Σ_{a<b} f(a)e(−at) (`lf b f t`),
ψ_v(t) := (1/m)Σ_{c<m} v(c)e(−cBt).

**Identity.** φ_f(t) = φ^{(B)}(t)·ψ_v(t); φ^{(b)}(t) = φ^{(B)}(t)·ψ_1(t); μ = (1/m)Σ_{c<m} v(c).
*Proof.* Every a < b = mB is cB + u with c < m, u < B, and ⌊a/B⌋ = c. So Σ_{a<b} f(a)e(−at) =
Σ_{c<m} v(c)e(−cBt)·Σ_{u<B} e(−ut), and 1/b = (1/m)(1/B). The other two are v ≡ 1 and t = 0. ∎
(In Lean: induction on m with `Finset.sum_range_add` on `range (m*B + B)`, or `Finset.sum_range_succ` over c and
`Nat.add_mul_div_right`; `Conj10.philow_eq` is the case m = 2 and shows the pattern.)

**Consequences.** (i) |φ_f(t)| ≤ |φ^{(B)}(t)| and |μφ^{(b)}(t)| ≤ |φ^{(B)}(t)| (|ψ_v| ≤ 1, |μ| ≤ 1, |ψ_1| ≤ 1).

(ii) *Lipschitz, for every f with |f| ≤ 1 (block-constant or not).* |φ_f(t) − μφ^{(b)}(t)| ≤ 3πb|t|.
*Proof.* φ_f(t) − μ = (1/b)Σ_{a<b} f(a)(e(−at) − 1) and |e(−at) − 1| ≤ 2πa|t| ≤ 2πb|t|
(`Conj10.norm_ee_sub_le`), so |φ_f(t) − μ| ≤ 2πb|t|. And μφ^{(b)}(t) − μ = μ(φ^{(b)}(t) − φ^{(b)}(0)), of modulus
≤ πb|t| (core `norm_phi_sub_le`, `phi_zero`). ∎ (C10J Lemma 3.3′ has 2π by using Σ_{a<b} a < b²/2; 3π costs nothing.)

(iii) *Envelope.* Let B ≥ 2, a < b and t − z ∈ [a/b, (a+1)/b) for an integer z. With a′ := ⌊a/m⌋ < B:
a′/B = ma′/b ≤ a/b and (a+1)/b ≤ (ma′ + m)/b = (a′ + 1)/B, so t − z lies in the base-B cell of a′, and the core's
`norm_phi_le_env (b := B) (a := a') (c := 0)` gives |φ^{(B)}(t)| ≤ `env B 0 a'` =: g(a) (`gJ b m a`). 0 ≤ g ≤ 1,
and Σ_{a<b} g(a) = m·Σ_{a′<B} `env B 0 a'` ≤ m(ln B + 4) ≤ m(ln b + 4) ≤ m(L + 5) = `GJ b m` (core `sum_env_le`,
crude `log_le_G`; each a′ < B is ⌊a/m⌋ for exactly m values of a: `sum_range_mul_div`).

(iv) *ρ_m.* Let m ≥ 2, B ≥ 8 (so b ≥ 16) and ‖t‖ ≥ 1/(b+1) − 1/b³. Then |φ^{(B)}(t)| ≤ ρ_m := 1 − 1/(7m²), hence
by (i) |φ_f(t)| ≤ ρ_m and |μφ^{(b)}(t)| ≤ ρ_m. *Proof.* Put d := ‖t‖. First d ≥ 2/(3b): 1/(b+1) − 1/b³ − 2/(3b)
= (b³ − 2b² − 3b − 3)/(3b³(b+1)) ≥ 0 for b ≥ 4. Case d ≥ 1/B: by `norm_phi_le_inv`, |φ^{(B)}(t)| ≤ 1/(2Bd) ≤ 1/2
≤ ρ_m. Case d ≤ 1/B: by `norm_phi_le_near`, |φ^{(B)}(t)| ≤ 1 − (B−1)³d²/(2B), and
(B−1)³d²/(2B) ≥ (B−1)³·4/(9m²B²·2B) = (2/(9m²))·((B−1)/B)³ ≥ 1/(7m²), the last step being 14(B−1)³ ≥ 9B³, true
for B ≥ 8 (at B = 8: 4802 ≥ 4608; the difference is increasing). ∎

(v) *Powers of ρ_m.* For 0 ≤ y ≤ 1 and n ∈ ℕ, (1 − y)ⁿ(1 + ny) ≤ 1 (induction: (1−y)(1 + (n+1)y) ≤ 1 + ny).
With y = 1/(7m²), n = 7m²: ρ_m^{7m²} ≤ 1/2. Hence ρ_m^{nb} ≤ 2^{−Y(L+1)} ≤ b^{−Y} as soon as nb ≥ 7m²·Y·(L+1).

[Lc §2] checks the identities, (i), (ii) (also for random f that are not block-constant; the worst ratio found
is 0.45·πb|t|), (iii) with the sum; [Lc §3] the two scalar inequalities, the supremum of |φ^{(B)}| on
‖t‖ ≥ 1/(b+1) − 1/b³ for m ≤ 32, B ≤ 100 (it is 1 − 1.28/m² at worst, against the bound 1 − 0.143/m²), and (v).

Compared with C10J §3: the envelope is the core's (sum m(ln B + 4) instead of m(ln b + 2)); ρ_m needs B ≥ 8 as
written, has 1/(7m²) for 1/(6m²), and its proof has no derivative and no Taylor bound: both cases are lemmas of
the audited core. The threshold is 1/(b+1) − 1/b³ (B10 D5) instead of 1/(3b).

### J2. The expansion for an arbitrary digit function (B10 D2.1 with f in place of the low-half function)

Let `Setup b w₂ w₃ N₁ M`, b ≥ 2, 2D ≤ w₂, w₃, f : ℕ → ℂ arbitrary, μ := `lmean b f`. Put
Π_w(N) := ∏_{i<w} f(digit_i N) (`pdig`), Π^E_w(N) := ∏_{i∈[0,D)∪[w−D,w)} f(digit_i N) (`pdigE`),
F̂_w(h) := ∏_{i<w} φ_f(bⁱh/b^w) (`FL`), F̂^m_w(h) := the same with μφ^{(b)} at the middle positions (`FLM`),
Δ_f(h) := F̂_{w₂}(h₂)F̂_{w₃}(h₃) − F̂^m_{w₂}(h₂)F̂^m_{w₃}(h₃) (`DeltaL`), and with A = {t < M : `Cong b N₁ t`}

  χ_f := Σ_{t∈A} Π_{w₂}(n_t²)Π_{w₃}(n_t³) (`chiL`),  χ_f^mod := Σ_{t∈A} μ^{b−4D}·Π^E_{w₂}(n_t²)Π^E_{w₃}(n_t³) (`chiML`).

**Claim (`chi_subL`).** χ_f − χ_f^mod = (b−1)⁻¹Σ_{j<b−1} M·Σ_{h₂<b^{w₂}}Σ_{h₃<b^{w₃}} Δ_f(h)·Z_j(h), with `Conj10.Z10`.

*Proof.* The core's `digitProd_inversion` with the local functions `fun _ a => f a` gives
Π_w(N) = Σ_{h<b^w} F̂_w(h)e(hN/b^w) for N < b^w (`pdig_expansion`); with the local functions
`fun i a => if i ∈ Ico D (w − D) then μ else f a` it gives μ^{w−2D}Π^E_w(N) = Σ_h F̂^m_w(h)e(hN/b^w)
(`pdigE_expansion`: the left side is the product of these local functions, core `mid_filter`, `edge_filter`; the
transform of the constant μ is (1/b)Σ_a μe(−ax) = μφ^{(b)}(x)). Multiply the expansions for n_t² and n_t³
(`S.r2`, `S.r3`; μ^{w₂−2D}μ^{w₃−2D} = μ^{b−4D} by `S.hw`), insert the indicator of `Cong` as the character average
`Conj10.cong_char`, sum over t < M and exchange the finite sums: `Conj10.chi_sub10`'s proof with `flow b θ` replaced
by f, `mu θ` by μ, `ee (θ * lowc …)` by `pdig …`; no property of f is used. ∎ [Lc §6] checks both expansions
numerically (b = 4, 6, 8; m = 2, 3, 4).

### J3. The comparison with abstract local facts and abstract arcs (B10 §5.3–5.6)

```lean
structure Loc (b : ℕ) (f : ℕ → ℂ) (g : ℕ → ℝ) (G ρ : ℝ) : Prop where
  hf : ∀ a, ‖f a‖ ≤ 1
  g0 : ∀ a, 0 ≤ g a
  g1 : ∀ a, g a ≤ 1
  gG : ∑ a ∈ range b, g a ≤ G
  G1 : 1 ≤ G
  env : ∀ (a : ℕ) (t : ℝ) (z : ℤ), a < b → (a : ℝ) / b ≤ t - z → t - z < ((a : ℝ) + 1) / b →
    ‖lf b f t‖ ≤ g a ∧ ‖lmean b f * phi b t‖ ≤ g a
  ρ0 : 0 ≤ ρ
  rho : ∀ t : ℝ, 1 / ((b : ℝ) + 1) - 1 / (b : ℝ) ^ 3 ≤ distInt t →
    ‖lf b f t‖ ≤ ρ ∧ ‖lmean b f * phi b t‖ ≤ ρ
structure Arcs (b w₂ w₃ N₁ M : ℕ) (Q₂ V₂ Q₃ V₃ : ℕ → ℕ) : Prop where
  pos2 : ∀ T, 1 ≤ T → 1 ≤ Q₂ T
  pos3 : ∀ T, 1 ≤ T → 1 ≤ Q₃ T
  tr : ∀ (T j : ℕ) (h : ℕ × ℕ), 1 ≤ T → 1 / (T : ℝ) ≤ ‖Z10 b w₂ w₃ N₁ M j h‖ →
    InArc b w₂ (Q₂ T) (V₂ T) h.1 ∧ InArc b w₃ (Q₃ T) (V₃ T) h.2
```

`HypL`, `etaL`, `EbigL` are in §6.4. With σ(T) := `psA b (Q₂ T) (V₂ T) + psA b (Q₃ T) (V₃ T)`, where
`psA b Q V = Nat.clog b (2 * Q ^ 2) + Nat.clog b (2 * V + 1)`:

**Statement (`compareL`).** Under `Arcs`, `Loc b f g G ρ` and `HypL`, for every j:
|Σ_h Δ_f(h)Z_j(h)| ≤ E_small + E_big, E_big := 4G^{σ(T₀)}(η_{w₂} + η_{w₃}),
η_w := 3π(w − 2D)b^{K₂}/b^D + 2ρ^{⌊(w−2D)/(K₁+2)⌋}; and (`chi_compareL`) |χ_f − χ_f^mod| ≤ M(E_small + E_big).

**Proof**, as B10 §5.3–5.6, with these changes only.

*Envelopes.* For h < b^w and a position i < w the core's `cell` gives z with bⁱh/b^w − z in the cell of
a = digit_{w−1−i}(h); `L.env` bounds both local factors by g(a); the product over i, reindexed
(`Finset.prod_range_reflect`), gives |F̂_w(h)|, |F̂^m_w(h)| ≤ Γ_w(h) := ∏_{j<w} g(digit_j h) (`norm_FL_le`,
`norm_FLM_le`).

*Level mass.* {h : |Z_j(h)| ≥ 1/T′} ⊂ 𝒜₂ × 𝒜₃ with 𝒜_e := {h < b^{w_e} : `InArc b w_e (Q_e T') (V_e T') h`}
(`A.tr`). |Δ_f| ≤ 2Γ_{w₂}Γ_{w₃}. The core's `arc_mass_full` with p_e := ⌈log_b 2Q_e²⌉, s_e := ⌈log_b(2V_e + 1)⌉
(`Nat.le_pow_clog`; Q_e ≥ 1 by `A.pos2`, `A.pos3`) gives Σ_{h∈𝒜_e} Γ_{w_e}(h) ≤ 2G^{p_e+s_e}, so
Σ_{h : |Z_j(h)| ≥ 1/T′} |Δ_f(h)| ≤ 2·2G^{p₂+s₂}·2G^{p₃+s₃} = 8G^{σ(T′)} (`level_massL`). The two factors now have
different exponents; nothing else changes.

*Small frequencies.* `Conj10.shells_abs` with Lv_j := 8G^{σ(T_{j+1})} and `H.hsmall` (**compiled**).

*Large frequencies.* For |Z_j(h)| ≥ 1/T₀ and each e, `A.tr` with `H.hQ2`, `H.hV2` (resp. 3) gives a rational r,
denominator ≤ b^{K₁}, |h_e/b^{w_e} − r| ≤ b^{K₂}/b^{w_e} (`big_ratL`). Split F̂ = Edge·Mid, F̂^m = Edge·Mid^m;
|Edge| ≤ P_e(h) := ∏_{j∈[w−p_e,w)} g(digit_j h)·∏_{j<s_e} g(digit_j h) (p_e, s_e ≤ D by `H.hp2` … `H.hs3`).
|Mid − Mid^m| ≤ η_w (`mid_boundL`): if r is b-smooth, bⁱr ∈ ℤ for i ≥ D (`smooth_stab`, `H.hLam`), both factors are
1-periodic (`lf_add_int`, core `phi_add_int`), and by J1 (ii) the factors at position i differ by at most
3πb·bⁱ·b^{K₂}/b^w ≤ 3πb^{K₂}/b^D (i + 1 ≤ w − D); telescoping (`norm_prod_sub_prod_le`; all factors ≤ 1 by
`norm_lf_le_one`, `norm_lmean_phi_le_one`) gives 3π(w − 2D)b^{K₂}/b^D. If r is not b-smooth, each block of K₁ + 2
consecutive middle positions has an i with ‖bⁱr‖ ≥ 1/(b+1) (`not_smooth_recur`), there |bⁱ(h/b^w − r)| ≤ b⁻³
(D ≥ K₂ + 2), so ‖bⁱh/b^w‖ ≥ 1/(b+1) − 1/b³ and `L.rho` bounds both factors by ρ; so |Mid|, |Mid^m| ≤ ρ^{nb}
(`Conj10.prod_le_pow_of_blocks'`, which takes any ρ). Then
|Δ_f||Z_j| ≤ (η_{w₂} + η_{w₃})P₂(h₂)P₃(h₃) and the core's `arc_mass` (p_e + s_e ≤ 2D ≤ w_e) gives
Σ ≤ (η_{w₂} + η_{w₃})·2G^{p₂+s₂}·2G^{p₃+s₃} = E_big (`big_sumL`). ∎

The composition of `compareL` from `shells_abs`, `level_massL`, `big_sumL`, and of `chi_compareL` from `chi_subL`
and `compareL`, is **compiled** (`Defs.lean`; they are `Conj10.compare10`, `chi_compare` with the names changed).

### J4. Asymmetric arcs: h₃ from the top coefficient alone

**Statement (`transfer_top3`, compiled with proof).** Let `Setup b w₂ w₃ N₁ M`, b ≥ 2, T ≥ 1, |Z_j(h)| ≥ 1/T. Then
h₃/b^{w₃} is within 2⁷⁴b²T²⁶·b^{−w₃} of a rational with denominator ≤ 2³¹·b·T¹⁰:
`InArc b w₃ (QT b 31 10 1 T) (VT b 73 26 2 T) h.2`.

*Proof.* By `Conj10.Z10_eq_weyl`, M·Z_j(h) = `weyl 3 γ M` with γ₃ = j/(b−1) + h₃/b^{w₃}. `WeylTop.invTop 3` with
`expo 3 = (31, 10, 74, 26)` (`expo_table`; `expo3` is proved by `decide`) and δ = 1/T: some Q ≥ 1, Q ≤ 2³¹T¹⁰, has
‖Qγ₃‖ ≤ 2⁷⁴T²⁶M⁻³. `Conj10.arc_of_dist` turns this into a rational with denominator ≤ Q(b−1) ≤ Qb at distance
≤ ‖Qγ₃‖ ≤ 2⁷⁴T²⁶M⁻³ ≤ 2⁷⁴T²⁶b²·b^{−w₃} (`S.s3`: b^{w₃} ≤ b²M³); 2⁷⁴b²T²⁶ = `VT b 73 26 2 T`. ∎

The arc of h₂ needs the second coefficient γ₂ = β₂ + 3N₁β₃ and stays `Conj10.transfer10` with `invTwo`:
`InArc b w₂ (QT b 257 84 1 T) (VT b (707 + 2) 232 2 T) h.1`. Together (`arcsJ`, **compiled**):
`Arcs b w₂ w₃ N₁ M (QT b 257 84 1) (VT b (707+2) 232 2) (QT b 31 10 1) (VT b 73 26 2)`.

Why this matters: p + s ≈ (2e + f)·log_b T for an arc with exponents (e, f); the level mass is
G^{(p₂+s₂)+(p₃+s₃)} ≈ T^{(400 + 46)·ln G/ln b} instead of T^{800·ln G/ln b}.

### J5. The L¹ condition for two arcs, the levels, and the parameters

Let r ≥ 1, G := `GJ b m` = m(L+5) (a natural number), and assume **G^{446(r+1)} ≤ b^r** (`hG`).

**J5.1 (`bpow_ps_le`, compiled with proof).** If b ≥ 2, 2^{2a+c+4} ≤ b and T ≥ 1 then
b^{p+s−(2a′+κ₀+3)} ≤ T^{2e+f}, where p = `pT b a e a' T`, s = `sT b c f κ₀ T` (natural subtraction).
*Proof.* The first half of the core's `G_pow_le`: b^{p−1} < 2Q², b^{s−1} < 2V + 1 ≤ 4V
(`Nat.pow_pred_clog_lt_self`), and 2Q²·4V = 2^{2a+c+4}b^{2a′+κ₀}T^{2e+f} ≤ b^{2a′+κ₀+1}T^{2e+f}. ∎
For the two arcs (a′ = 1, κ₀ = 2): n₂ := p₂ + s₂ − 7 and n₃ := p₃ + s₃ − 7 satisfy b^{n₂} ≤ T⁴⁰⁰ (needs 2¹²²⁷ ≤ b)
and b^{n₃} ≤ T⁴⁶ (needs 2¹³⁹ ≤ b).

**J5.2 (`G_pow_arcs`, compiled with proof).** If X ≥ 1 and T = X^{r+1} then G^{n₂+n₃} ≤ X^r.
*Proof.* b^{n₂+n₃} ≤ T⁴⁴⁶, so (G^{n₂+n₃})^{446(r+1)} = (G^{446(r+1)})^{n₂+n₃} ≤ (b^r)^{n₂+n₃} = (b^{n₂+n₃})^r ≤ T^{446r}
= (X^r)^{446(r+1)}; take 446(r+1)-th roots (`Nat.pow_le_pow_iff_left`). ∎ Everything is in ℕ. [Lc §7] tests J5.1 and
J5.2 with exact big integers (b ≈ 2¹³⁰⁰ … 2²⁰⁰⁰).

**J5.3 (levels and E_small).** X_j := b^{m+4}2^j, T_j := X_j^{r+1} (`TJ b m r j`), T₀ = b^τ, τ := (m+4)(r+1)
(`tauJ`). Since σ(T) ≤ n₂ + n₃ + 14 and G ≥ 1: G^{σ(T_{j+1})} ≤ G¹⁴X_{j+1}^r = G¹⁴2^rX_j^r, so

  8G^{σ(T_{j+1})}/T_j ≤ 8G¹⁴2^rX_j^r/X_j^{r+1} = 2^{r+3}G¹⁴/(b^{m+4}2^j),  Σ_{j<J} … ≤ **2^{r+4}G¹⁴/b^{m+4} =: E_small**

(`hsmall_termJ`, `sum_geometric_two_le`). This is where κ = r/(r+1) enters: the level mass at T is ≤ G¹⁴T^{r/(r+1)}.

**J5.4 (what `hG` gives about sizes; `GJ_facts`, `paramJ_le`, `sideJ`).** Let m ≥ 2, 1 ≤ r ≤ 446.
(a) G⁴⁴⁶ ≤ b: (G⁴⁴⁶)^{r+1} ≤ b^r ≤ b^{r+1}. (b) L ≥ 4900 and G ≥ 2¹³: G ≥ 2·5 ≥ 2³ gives 2¹³³⁸ ≤ G⁴⁴⁶ ≤ b < 2^{L+1}, so
L ≥ 1338; then G ≥ 2·1343 ≥ 2¹¹ gives 2⁴⁹⁰⁶ ≤ b, so L ≥ 4906; then G ≥ 2·4911 ≥ 2¹³. (c) With K₁ := 84τ + 2,
K₂ := 232τ + 3, D := K₁(L+1), Y := (m+4)r + m + 5:
K₁ ≤ 112646m ≤ G² (m + 4 ≤ 3m, r + 1 ≤ 447; (L+5)² ≥ 2·10⁷); D ≤ G²(L+5) ≤ G³; Y ≤ 1342m ≤ G; m²(L+1) ≤ G²;
so 3·((K₁+2)(7m²Y(L+1) + 1) + 2D) ≤ 3·(2G²·8G³ + 2G³) ≤ 54G⁵ ≤ G⁹ ≤ b, and 4m(4D)² = 64mD² ≤ 64G⁷ ≤ G⁸ ≤ b,
6D ≤ G⁴ ≤ b, 8m ≤ G ≤ b, m² ≤ b, 2^{r+5} ≤ 2⁴⁵¹ ≤ b, 2¹²²⁷ ≤ b, G¹⁴ ≤ b.
(d) D ≥ 5K₁ = 420τ + 10 ≥ K₂ + 2 + Y (Y ≤ τ + m + 5 ≤ 2τ), D ≥ 2K₁ + 1, D ≥ K₂ + 1.
[Lc §8] evaluates every inequality of (b)–(d) for m from 2 to 10³⁰ at the least admissible L and at larger L, and the
two-step bootstrap of (b).

**J5.5 (`hypJ`).** With these parameters `HypL b w₂ w₃ D K₁ K₂ (b^τ) … G (TJ b m r) E_small` holds whenever
b ≤ 3w₂, b ≤ 3w₃: Q₂(T₀) = 2²⁵⁷·b·b^{84τ} ≤ b^{K₁} and Q₃(T₀) = 2³¹·b·b^{10τ} ≤ b^{K₁}; V₂(T₀) = 2⁷¹⁰b²b^{232τ} ≤ b^{K₂} and
V₃(T₀) = 2⁷⁴b²b^{26τ} ≤ b^{K₂}; ⌈log_b 2Q²⌉ ≤ 2K₁ + 1 ≤ D and ⌈log_b(2V + 1)⌉ ≤ K₂ + 1 ≤ D for both arcs
(`Nat.clog_le_of_le_pow`); `hLam` is the core's `stabIndex_log hb (K1J m r)`, definitionally `StabIndex b K₁ D`;
2D ≤ w_e from 6D ≤ b; `hsmall` is J5.3.

**J5.6 (`etaL_leJ`, `eaddJ`).** For w ≤ b ≤ 3w: 3π(w − 2D)b^{K₂}/b^D ≤ b²·b^{K₂}/b^D ≤ b^{−Y} (3π(w − 2D) ≤ 10b ≤ b²;
D ≥ K₂ + 2 + Y); nb = ⌊(w − 2D)/(K₁+2)⌋ ≥ 7m²Y(L+1) by (c), so ρ_m^{nb} ≤ b^{−Y} by J1 (v). Hence η_w ≤ 3b^{−Y}.
G^{σ(T₀)} ≤ G¹⁴·b^{(m+4)r} (J5.2 with X = b^{m+4}), so
E_big ≤ 4G¹⁴b^{(m+4)r}·6b^{−Y} = 24G¹⁴/b^{m+5} ≤ 24/b^{m+4} ≤ 1/(2b^{m+2}), and
E_small = 2^{r+4}G¹⁴/b^{m+4} ≤ 1/(2b^{m+2}) because 2^{r+5}G¹⁴ ≤ b². So **E_small + E_big ≤ b^{−(m+2)}**.

**Why the range is G^447 ≤ b.** `mainJ` takes r = 446: G^{446·447} ≤ b^{446} ⟸ G^447 ≤ b. A larger r would give
G^{446(r+1)/r} ≤ b, and the limit r → ∞ is G^{446} < b: no visible gain. With the symmetric arcs of `conj10`
(`invTwo` for both coordinates) the same argument gives E₁ = 800 and G^801 ≤ b; with `conj10`'s square levels,
G^1600 ≤ b; the written proof has G^2328 ≤ b (with G = m(ln b + 2)). [Lc §9] tabulates the least k for each.

### J6. Inversion in m dimensions through one

Let m ≥ 1, m | b, B = b/m, w₂ + w₃ = b, 2D ≤ w₂, w₃, m·4D ≤ b, N′ := b − 4D, **n := b + 1**. For x : ℕ → ℕ put
code(x) := Σ_{c<m} x_c·n^c (`code n m x`). For k ∈ ℕ let v_k(c) := e(k·n^c/n^m) (`vchar n m k`), f_k := `bfun b m v_k`.

**Facts.** (C1) code(x + y) = code(x) + code(y). (C2) If x_c < n for c < m then code(x) < n^m. (C3) If x_c, y_c < n
for c < m and code(x) = code(y) then x_c = y_c for c < m (uniqueness of base-n digits; by induction on m, or
`digit n c (code x) = x c`). (C4) For d < b, ⌊d/B⌋ < m and Σ_{c<m} [⌊d/B⌋ = c] = 1.
(C5) For a finite set s of positions and N ∈ ℕ:
∏_{i∈s} f_k(digit_i N) = e(k·code(x)/n^m) with x_c := #{i ∈ s : ⌊digit_i(N)/B⌋ = c}.
*Proof of (C5).* ∏_{i∈s} e(k n^{κ_i}/n^m) = e(k·Σ_{i∈s} n^{κ_i}/n^m) (core `ee_sum`), κ_i := ⌊digit_i(N)/B⌋ < m, and
Σ_{i∈s} n^{κ_i} = Σ_{c<m} #{i ∈ s : κ_i = c}·n^c (exchange the sums; `Finset.sum_ite_eq`). ∎
(C6) Σ_{c<m} N^edge_c(t) = 4D (each of the 2D + 2D edge positions is counted in exactly one block, (C4)); hence
N^edge_c(t) ≤ 4D ≤ B. (C7) N_c(t) ≤ w₂ + w₃ = b < n.

**The two characteristic functions as coefficient sums.** By (C5), (C1):
Π_{w₂}(n_t²)Π_{w₃}(n_t³) = e(k·code(N(t))/n^m), so, grouping t ∈ A by u = code(N(t)) < n^m ((C7), (C2)),

  χ_{f_k} = Σ_{u<n^m} c_u·e(ku/n^m),  c_u := #{t ∈ A : code(N(t)) = u}                         (`chiL_coeffJ`).

For the model, μ_k := `lmean b f_k` = (1/m)Σ_{c<m} v_k(c) (J1), and the multinomial theorem
(`Finset.sum_pow_eq_sum_piAntidiag` on `range m`) gives

  μ_k^{N′} = Σ_{y} (mult(y)/m^{N′})·∏_{c<m} v_k(c)^{y_c} = Σ_y (mult(y)/m^{N′})·e(k·code(y)/n^m)    (`lmean_pow_vchar`),

the sum over y ∈ `(range m).piAntidiag N'` (the y : ℕ → ℕ supported in `range m` with Σ_{c<m} y_c = N′) and
mult(y) = `Nat.multinomial (range m) y`. With (C5) for the edge sets and (C1),

  χ^mod_{f_k} = Σ_{t∈A}Σ_y (mult(y)/m^{N′})·e(k·code(y + N^edge(t))/n^m) = Σ_{u<n^m} q_u·e(ku/n^m)   (`chiML_coeffJ`),
  q_u := Σ_{t∈A}Σ_y [code(y + N^edge(t)) = u]·mult(y)/m^{N′}  (`qcoef`),

the codes being < n^m because y_c + N^edge_c(t) ≤ N′ + 4D = b < n ((C6), (C2)).

**Claim (`inversionJ`).** If |χ_f − χ_f^mod| ≤ E for every f = `bfun b m v` with |v| ≤ 1, then
| #{t ∈ A : N_c(t) = B for all c < m} − q | ≤ E, where
q := Σ_{t∈A} mult(c ↦ B − N^edge_c(t))/m^{N′} (`qmodJ`).

*Proof.* For k < n^m, |Σ_{u<n^m}(c_u − q_u)e(ku/n^m)| = |χ_{f_k} − χ^mod_{f_k}| ≤ E (|v_k| = 1). The core's
`coeff_extract` at modulus n^m gives |c_u − q_u| ≤ E for every u < n^m; take u₀ := code(B, …, B) < n^m.
c_{u₀} = #{t ∈ A : N(t) = (B,…,B) on c < m} by (C3), (C7) (`card_bal`). For q_{u₀} fix t: by (C3),
code(y + N^edge(t)) = u₀ iff y_c + N^edge_c(t) = B for c < m, iff y_c = B − N^edge_c(t) for c < m (N^edge_c ≤ B, (C6)),
and there is exactly one such y in the antidiagonal: y^t_c := B − N^edge_c(t) for c < m, 0 otherwise; it is in the
antidiagonal because Σ_{c<m}(B − N^edge_c(t)) = mB − 4D = N′ ((C6)). So the inner sum is mult(y^t)/m^{N′}, and
`Nat.multinomial_congr` replaces y^t by c ↦ B − N^edge_c(t). Hence q_{u₀} = q (`qcoef_bal`). ∎

[Lc §6] checks (C3), the multinomial theorem at the characters v_k, and the extraction of a vector count through
the code. Compared with C10J §8: no integral over [0,1)^m and no Fourier analysis on a product group; the
comparison is used at the n^m vectors θ^{(k)} only, which is allowed because it holds for every θ ∈ ℝ^m (here: for
every v with |v| ≤ 1; `Loc` does not even need |v| = 1).

### J7. The multinomial point probabilities without Stirling

P(B) := (mB)!/(B!^m·m^{mB}) = `Mcen (m*B) m`.

**(a) `central_mult_sq` (compiled with proof).** For m, B ≥ 1:
(m!)²·(B!)^{2m}·m^{2mB} ≤ ((mB)!)²·B^{m−1}·m^{2m}; that is, **P(B)²·B^{m−1} ≥ (m!/m^m)² = P(1)²**.
*Proof.* Induction on B; B = 1 is an equality. Step: (m(B+1))! = (mB)!·Π with Π := ∏_{i<m}(mB + 1 + i)
(`Nat.factorial_mul_ascFactorial`, `Nat.ascFactorial_eq_prod_range`). Put a := mB and Π′ := ∏_{i<m−1}(a + 1 + i), so
Π = Π′·(a + m). Reflecting the index (`Finset.prod_range_reflect`), Π′² = ∏_{i<m−1}(a + 1 + i)(a + m − 1 − i), and
each factor is a² + am + (1 + i)(m − 1 − i) ≥ a(a + m) (`pair_ge`). So Π′² ≥ (a(a + m))^{m−1} = (m²B(B+1))^{m−1} and
Π² ≥ m^{2m}B^{m−1}(B+1)^{m+1}. Then
((m(B+1))!)²(B+1)^{m−1}m^{2m} = ((mB)!)²Π²(B+1)^{m−1}m^{2m} ≥ ((mB)!)²B^{m−1}m^{2m}·(B+1)^{2m}m^{2m}
≥ (m!)²(B!)^{2m}m^{2mB}·(B+1)^{2m}m^{2m} = (m!)²((B+1)!)^{2m}m^{2m(B+1)}. ∎
In words: P(B+1)/P(B) = ∏_{r=1}^{m−1}(1 − r/(m(B+1))), and pairing r with m − r shows the square of this is
≥ (B/(B+1))^{m−1}. For m = 2 it is `Conj10.central_sq`.

**(b)** Hence `Mcen b m` ≥ (m!/m^m)/√(B^{m−1}) ≥ (m!/m^m)/√(b^{m−1}) (`Mcen_lower`), and, if m² ≤ b,
`Mcen b m` ≥ b^{−m} (`Mcen_ge_pow`: P² ≥ 1/(m^{2m}B^{m−1}) ≥ b^{−2m} since m^{2m} ≤ b^m). The true size is
(2π)^{−(m−1)/2}m^{m/2}b^{−(m−1)/2} (C10J Lemma 8.2′); the stated bound (m!/m^m)/√(b^{m−1}) is smaller by the factor
(2π)^{−(m−1)/2}m^{3m/2}/m!, which depends on m only ([Lc §4]: 1.59 at m = 2, 3.7 at m = 3, 10.8 at m = 4).

**(c) Edge shift (`mult_ratio`, `mult_shift`).** Let v : ℕ → ℕ, E := Σ_{c<m} v_c, mE ≤ b (so v_c ≤ E ≤ B),
y_c := B − v_c, N′ := b − E = Σ_{c<m} y_c, P_y := mult(y)/m^{N′}, P := P(B). Then

  P_y·b^{\underline{E}} = P·m^E·∏_{c<m} B^{\underline{v_c}}     (x^{\underline{k}} = `Nat.descFactorial x k`),

because mult(y)·∏_c y_c! = N′! (`Nat.multinomial_spec`), B! = y_c!·B^{\underline{v_c}} and b! = N′!·b^{\underline{E}}
(`Nat.factorial_mul_descFactorial`). With (x + 1 − k)^k ≤ x^{\underline{k}} ≤ x^k
(`Nat.pow_sub_le_descFactorial`, `Nat.descFactorial_le_pow`):
m^E∏_c B^{\underline{v_c}} ≥ m^E(B − E)^E = (b − mE)^E and b^{\underline{E}} ≤ b^E, so
P_y ≥ P·(1 − mE/b)^E ≥ **P·(1 − mE²/b)** (Bernoulli, `one_add_mul_le_pow` with a = −mE/b ≥ −2);
m^E∏_c B^{\underline{v_c}} ≤ b^E and b^{\underline{E}} ≥ (b − E)^E, so P_y·(1 − E/b)^E ≤ P and
**P_y·(1 − E²/b) ≤ P**. ∎ [Lc §5] checks the identity and both bounds in exact rationals (400 random cases).

Compared with C10J §8: no logarithm, no Robbins bound, no condition λ ≤ 1/2; the centre only.

### J8. The end (`qmodJ_bounds`, `final_arithJ`, `mainJ_r`)

Let A := |A| (as a real), C := #{t ∈ A : balanced}, P := `Mcen b m`, E := 4D, κ := mE²/b, and assume 4mE² ≤ b
(`sideJ`), so κ ≤ 1/4.

1. `chi_compareL` with `arcsJ`, `loc_blk`, `hypJ`, and `eaddJ`: |χ_f − χ_f^mod| ≤ M·b^{−(m+2)} for every block function.
2. `inversionJ`: |C − q| ≤ M·b^{−(m+2)}.
3. J7 (c) for each t ∈ A with v = N^edge(t) (Σ_c v_c = 4D by (C6)): P(1 − κ) ≤ mult(…)/m^{N′} and
   mult(…)/m^{N′}·(1 − E²/b) ≤ P; summing, **A·P·(1 − κ) ≤ q** and **q·(1 − κ/2) ≤ A·P** (E²/b ≤ κ/2 as m ≥ 2).
4. `Conj10.card_cong_lower`: M ≤ 2bA. `Mcen_ge_pow`: P ≥ b^{−m}.
5. (`final_arithJ`) M·b^{−(m+2)} ≤ 2A·b^{−(m+1)} = (2/b)·A·b^{−m} ≤ κ·A·P (κ ≥ m/b ≥ 2/b). So
   C ≥ q − κAP ≥ AP(1 − 2κ); and q ≤ AP(1 + κ) (because (1 + κ)(1 − κ/2) = 1 + κ(1 − κ)/2 ≥ 1), so
   C ≤ AP(1 + 2κ). Hence **|C − AP| ≤ 2κ·AP**.
6. (`mainJ_lower`) 2κ ≤ 1/2, so C ≥ AP/2 ≥ A·(m!/(2m^m))/√(b^{m−1}) (`Mcen_lower`).

The composition of steps 1–6 is **compiled** (`Defs2.lean`: `mainJ_r`, `mainJ`, `mainJ_lower`, `lower_arith`,
`side_aux`). [Lc §10] tests step 5 on random data.

