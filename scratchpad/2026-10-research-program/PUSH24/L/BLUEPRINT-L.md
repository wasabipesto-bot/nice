# BLUEPRINT-L: the ladder beyond conjecture 10 (package `ladder` on top of `conj10`)

Written 2026-12-12 from 02:19 UTC by the designer of line L of `PUSH24/PLAN.md`. The mathematics extends
`DAN12/C10/PROOF.md` through `DAN12/C10J/PROOF.md` ("C10J §x") and `DAN12/C10S/PROOF.md` ("C10S §x"); the Lean
basis is the finished package `conj10` (`LEAN610/conj10/`, design `LEAN610/BLUEPRINT-10.md`, cited as "B10 §x").
Checks behind this file: `PUSH24/L/blueprintL_check.py` (output `blueprintL_check_out.txt`, 7 s, cited as
[Lc §n]) and the scratch Lake package `eventeo:~/research/leanc/scratch-l/` (cited by file: `Defs`, `Defs2`,
`Extra` for statements; `Proofs`, `Proofs2`, `Proofs3`, `Proofs4` for proofs; `Names`). **Every Lean statement
printed in a `lean` block below compiles there** (Lean 4 v4.36.0, the Mathlib of `conj10`; last full build
`logs/full-04.log`, exit 0); what is *proved* there, not only stated, is marked
"**compiled**": the main theorems from their lemmas, and 36 of the lemmas themselves, about 1,100 of the
≈ 2,800 lines (list in §7, S0). Every library name in `code font` was run through `#check` (`logs/names-01.log`).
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

**What is new** (≈ 2,800 lines, 10 modules, of which about 1,100 lines are already proved in the scratch package): the parameters for a general even base (L1); a comparison theorem for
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
(**Compiled**, `lf_bfun_eq'` in `Proofs2`: induction on the number of blocks with `Finset.sum_range_add` and
`Nat.add_mul_div_right`; `Conj10.philow_eq` is the case m = 2.)

**Consequences.** (i) |φ_f(t)| ≤ |φ^{(B)}(t)| and |μφ^{(b)}(t)| ≤ |φ^{(B)}(t)| (|ψ_v| ≤ 1, |μ| ≤ 1, |ψ_1| ≤ 1).

(ii) *Lipschitz, for every f with |f| ≤ 1 (block-constant or not).* |φ_f(t) − μφ^{(b)}(t)| ≤ 3πb|t|.
*Proof.* φ_f(t) − μ = (1/b)Σ_{a<b} f(a)(e(−at) − 1) and |e(−at) − 1| ≤ 2πa|t| ≤ 2πb|t|
(`Conj10.norm_ee_sub_le`), so |φ_f(t) − μ| ≤ 2πb|t|. And μφ^{(b)}(t) − μ = μ(φ^{(b)}(t) − φ^{(b)}(0)), of modulus
≤ πb|t| (core `norm_phi_sub_le`, `phi_zero`). ∎ (C10J Lemma 3.3′ has 2π by using Σ_{a<b} a < b²/2; 3π costs nothing.
**Compiled**: the whole generic module `Loc`, `Proofs4`.)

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
for B ≥ 8 (at B = 8: 4802 ≥ 4608; the difference is increasing). ∎ (**Compiled**: `tau_two_thirds'`, `rho_scalar`,
`norm_phiB_le_rho'` in `Proofs2`.)

(v) *Powers of ρ_m.* For 0 ≤ y ≤ 1 and n ∈ ℕ, (1 − y)ⁿ(1 + ny) ≤ 1 (induction: (1−y)(1 + (n+1)y) ≤ 1 + ny).
With y = 1/(7m²), n = 7m²: ρ_m^{7m²} ≤ 1/2 (**compiled**: `one_sub_pow_le'`, `rhoJ_pow'`). Hence
ρ_m^{nb} ≤ 2^{−Y(L+1)} ≤ b^{−Y} as soon as nb ≥ 7m²·Y·(L+1).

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
two-step bootstrap of (b). (a) and (b) are **compiled** (`GJ_facts'`, `Proofs3`).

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
**Compiled**: `mult_ratio'`, `mult_shift'` (`Proofs3`; `mult_shift` takes `hb : 0 < b`), and (b): `Mcen_sq_lower'`,
`Mcen_lower'`, `Mcen_ge_pow'` (`Proofs4`).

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
`side_aux`), and so is step 5 (`final_arithJ'`, `Proofs4`). [Lc §10] tests step 5 on random data.

## 5. The constants, and the structure of the two proofs

### 5.1 L1

| symbol | value | Lean | changed from `conj10`? |
|---|---|---|---|
| (a, e, c, f) | (257, 84, 707, 232) | `Conj10.invTwo` | no |
| threshold | b ≥ 2^80000, b even | `hB : 2 ^ 80000 ≤ b`, `he : 2 ∣ b` | b = 2ᵏ, k ≥ 80000 |
| G | 2(L + 5) | `Conj10.G10 b` | same definition; = 2k + 10 before |
| T_j, T₀ | (b³2ʲ)², b⁶ | `Conj10.T10 b j` | no |
| K₁, K₂ | 506, 1395 | | no |
| **D** | **506(L + 1)** | `DE b` | 1500 |
| ρ | 24/25 | | no |
| E_small | 32G¹⁴/b³ | | no |
| η_w ≤ | 3/b⁸ | `eta10_leE` | no |
| window | d = 2D = 1012(L+1), m′ = b/2 − 2D | `qmod_lowerE` | d = 3000 |
| c, B | 1/8, 2^80000 | `conj10_even` | no |

Structure: B10 §5.2, steps 1–7, with `hyp10E` for `hyp10`, `eadd10E` for `eadd10`, `qmod_lowerE` for `qmod_lower`
(compiled composition: §1.1).

### 5.2 L2 (r = 446 in `mainJ`; every lemma is stated for 1 ≤ r ≤ 446)

| symbol | value | Lean | where it comes from |
|---|---|---|---|
| arc of h₂ | Q₂ = 2²⁵⁷·b·T⁸⁴, V₂ = 2⁷¹⁰·b²·T²³² | `QT b 257 84 1`, `VT b (707 + 2) 232 2` | `Conj10.transfer10`, `invTwo` |
| arc of h₃ | Q₃ = 2³¹·b·T¹⁰, V₃ = 2⁷⁴·b²·T²⁶ | `QT b 31 10 1`, `VT b 73 26 2` | J4 |
| E₁ | 446 = (2·84 + 232) + (2·10 + 26) | | J5.1 |
| L¹ condition | G^{446(r+1)} ≤ b^r; for r = 446: **G^447 ≤ b** | `hG` | J5.2 |
| G | m(L + 5) | `GJ b m` (ℕ), cast to ℝ | J1 (iii) |
| ρ | 1 − 1/(7m²) | `rhoJ m` | J1 (iv) |
| g | `env (b/m) 0 (a/m)` | `gJ b m a` | J1 (iii) |
| Lipschitz constant | 3π | `norm_lf_sub_le` | J1 (ii) |
| X_j, T_j | b^{m+4}2^j, X_j^{r+1} | `TJ b m r j` | J5.3 |
| τ | (m+4)(r+1); T₀ = b^τ | `tauJ m r` | |
| K₁, K₂ | 84τ + 2, 232τ + 3 | `K1J`, `K2J` | J5.5 |
| D | K₁(L + 1) | `DJ b m r` | `stabIndex_log`; J5.4 (d) |
| E_small | 2^{r+4}G¹⁴/b^{m+4} | | J5.3 |
| Y | (m+4)r + m + 5; η_w ≤ 3b^{−Y} | `etaL_leJ` | J5.6 |
| E_small + E_big ≤ | b^{−(m+2)} | `eaddJ` | J5.6 |
| n | b + 1 (code base), modulus (b+1)^m | `code`, `vchar` | J6 |
| κ | m(4D)²/b ≤ 1/4; relative error 2κ | `sideJ` | J8 |
| c_m | m!/(2m^m) | `mainJ_lower` | J7 (b), J8 |

Every power is symbolic; the only real numbers are G cast from ℕ, ρ_m, π in η_w, and the final quotients.
[Lc §8] evaluates the size conditions at the extreme parameters; the least admissible L is 6064 at m = 2, where
K₁ = 225290 and D ≈ 1.4·10⁹.

### 5.3 The structure of the proof of `mainJ_r`

For m ≥ 2, m | b, 1 ≤ r ≤ 446, G^{446(r+1)} ≤ b^r and `Setup b w₂ w₃ N₁ M`:

1. (`sideJ`, `paramJ_le`) the size conditions J5.4;
2. (`arcsJ`) the transfer with asymmetric arcs, J4;
3. (`loc_blk`) for every v with |v| ≤ 1: `Loc b (bfun b m v) (gJ b m) G (rhoJ m)`, J1;
4. (`hypJ`, `eaddJ`) `HypL …` and E_small + E_big ≤ b^{−(m+2)}, J5;
5. (`chi_compareL`) |χ_f − χ_f^mod| ≤ M·b^{−(m+2)} for f = `bfun b m v`, J2 + J3;
6. (`inversionJ`) |C − q| ≤ M·b^{−(m+2)}, J6;
7. (`qmodJ_bounds`, `Mcen_ge_pow`, `Conj10.card_cong_lower`, `final_arithJ`) J7, J8.

`mainJ` is r = 446; `mainJ_lower` adds `Mcen_lower`; `theoremJ_A` adds the bridge of `conj10`
(`I_structure`, `digitSumOK_iff`, `card_filter_shift`) and `countP_digits_gen` (§6.10).

The relative error: 2κ = 2m(4D)²/b ≤ G⁸/b ≤ b^{−439/447} under G^447 ≤ b; for fixed m it is ≍ m³(log b)²/b.

## 6. Every lemma, module by module

Conventions. Everything is inside `namespace Ladder`, after
`set_option linter.unusedVariables false` and `open Finset WeylTop DigitSum Conj10`. Every `lean` block is copied
from the scratch package (`Defs`, `Defs2`, `Extra`: statements; `Proofs`: with proofs) and compiles. A statement may
be adjusted in form by the formaliser (binders, casts, an extra easy hypothesis), not in content; record the final
form in the package's `NOTES.md`. "as `Conj10.x`" means: copy that proof and make the stated replacements.

### 6.1 `Even` (E1)

```lean
def DE (b : ℕ) : ℕ := 506 * (Nat.log 2 b + 1)
theorem two_pow_le_bE {b n : ℕ} (hB : 2 ^ 80000 ≤ b) (hn : n ≤ 80000) : 2 ^ n ≤ b
theorem b_geE {b : ℕ} (hB : 2 ^ 80000 ≤ b) : 67108864 ≤ b
theorem log_geE {b : ℕ} (hB : 2 ^ 80000 ≤ b) : 80000 ≤ Nat.log 2 b
theorem b_lt_two_pow (b : ℕ) : b < 2 ^ (Nat.log 2 b + 1)
theorem G10_pow_leE {b : ℕ} (hB : 2 ^ 80000 ≤ b) : G10 b ^ 1600 ≤ (b : ℝ)
theorem hsmall_termE {b : ℕ} (hB : 2 ^ 80000 ≤ b) (j : ℕ) :
    8 * G10 b ^ (2 * (pT b 257 84 1 (T10 b (j + 1)) + sT b (707 + 2) 232 2 (T10 b (j + 1))))
        / (T10 b j : ℝ)
      ≤ 16 * G10 b ^ 14 / (b : ℝ) ^ 3 * (1 / 2 : ℝ) ^ j
theorem hQ10E {b : ℕ} (hB : 2 ^ 80000 ≤ b) : QT b 257 84 1 (b ^ 6) ≤ b ^ 506
theorem hV10E {b : ℕ} (hB : 2 ^ 80000 ≤ b) : VT b (707 + 2) 232 2 (b ^ 6) ≤ b ^ 1395
theorem hp10E {b : ℕ} (hB : 2 ^ 80000 ≤ b) : pT b 257 84 1 (b ^ 6) ≤ 1500
theorem hs10E {b : ℕ} (hB : 2 ^ 80000 ≤ b) : sT b (707 + 2) 232 2 (b ^ 6) ≤ 1500
/-- the size facts about `DE b` (E1) -/
theorem DE_facts {b : ℕ} (hB : 2 ^ 80000 ≤ b) :
    1500 ≤ DE b ∧ 6 * DE b ≤ b ∧
      3 * (508 * (136 * (Nat.log 2 b + 1) + 1) + 2 * DE b) ≤ b ∧
      2 * (2 * (2 * DE b) ^ 2 + 2 * DE b) ≤ b
theorem hyp10E {b w₂ w₃ : ℕ} (hB : 2 ^ 80000 ≤ b) (he : 2 ∣ b) (hw2 : b ≤ 3 * w₂)
    (hw3 : b ≤ 3 * w₃) :
    Hyp10 b w₂ w₃ (DE b) 257 84 707 232 506 1395 (b ^ 6) (G10 b) (T10 b)
      (32 * G10 b ^ 14 / (b : ℝ) ^ 3)
theorem eta_term1E {B N : ℝ} {D : ℕ} (hB : 4 ≤ B) (hN0 : 0 ≤ N) (hN : N ≤ B) (hD : 1500 ≤ D) :
    Real.pi * N * B ^ 1395 / B ^ D ≤ 1 / B ^ 8
theorem eta10_leE {b w : ℕ} (hB : 2 ^ 80000 ≤ b) (hw : w ≤ b) (hw3 : b ≤ 3 * w) :
    eta10 b w (DE b) 506 1395 ≤ 3 / (b : ℝ) ^ 8
theorem eadd10E {b w₂ w₃ : ℕ} (hB : 2 ^ 80000 ≤ b) (hw : w₂ + w₃ = b) (hw2 : b ≤ 3 * w₂)
    (hw3 : b ≤ 3 * w₃) :
    32 * G10 b ^ 14 / (b : ℝ) ^ 3
        + Ebig10 b w₂ w₃ (DE b) 257 84 707 232 506 1395 (b ^ 6) (G10 b)
      ≤ 1 / (b : ℝ) ^ 2
theorem qmod_lowerE {b w₂ w₃ N₁ M : ℕ} (hB : 2 ^ 80000 ≤ b) (he : 2 ∣ b) :
    (((range M).filter (Cong b N₁)).card : ℝ) / (4 * Real.sqrt b)
      ≤ qmod10 b w₂ w₃ (DE b) N₁ M (b / 2)
```

| name | proof | needs | |
|---|---|---|---|
| `two_pow_le_bE`, `b_geE` | `(Nat.pow_le_pow_right (by norm_num) hn).trans hB`; then as `Conj10.b_ge` | | ★ |
| `log_geE`, `b_lt_two_pow` | `Nat.le_log_of_pow_le (by norm_num) hB`; `Nat.lt_pow_succ_log_self (by norm_num) b` | | ★ |
| `G10_pow_leE` | as `Conj10.G10_pow_le` without `G10_eq`/`hlog`: `crude_threshold (g := 1600)` gives `((Nat.log 2 b : ℝ) + 5) ^ 3200 ≤ b`; `two_mul_pow_le` with x = L + 5 ≥ 2 | `crude_threshold`, `Conj10.two_mul_pow_le` | ★ |
| `hsmall_termE`, `hQ10E`, `hV10E`, `hp10E`, `hs10E` | as `Conj10.hsmall_term`, `hQ10`, `hV10`, `hp10`, `hs10` with `two_pow_le_bE hB`, `b_geE hB`, `G10_pow_leE hB` | core `G_pow_le` | ★ |
| `DE_facts` | E1; `four_mul_le_two_pow`; `generalize 2 ^ (L - 20) = X`, `omega`; for (iv) k₁ = (L − 40)/2, `nlinarith` after generalising the powers | `Nat.pow_log_le_self`, `four_mul_le_two_pow` | ★★ |
| `hyp10E` | as `Conj10.hyp10`: `hLam := stabIndex_log hb2 506` (after `unfold DE`; it is `StabIndex b 506 (506 * (Nat.log 2 b + 1))`), `hw2`, `hw3` from `DE_facts`.2.1 by `omega`, `hD`, `hp`, `hs` from `DE_facts`.1 | `stabIndex_log` | ★ |
| `eta_term1E` | `Conj10.eta_term1` and `B ^ 1500 ≤ B ^ D` | `pow_le_pow_right₀` | ★ |
| `eta10_leE` | E1 "block count and η": `hnb : 17 * (8 * (L + 1)) ≤ (w - 2 * DE b) / (506 + 2)` from `DE_facts`.2.2.1 (`Nat.le_div_iff_mul_le`, `omega`); `(1/2)^(8*(L+1)) ≤ 1/b^8` from `b_lt_two_pow` (`one_div_pow`, `pow_le_pow_left₀`) | `rho_pow`, `pow_le_pow_of_le_one` | ★★ |
| `eadd10E` | as `Conj10.eadd10` (generalise p, s, the two η, G, b; then `esmall_le`, `eadd_final10`) | | ★ |
| `qmod_lowerE` | as `Conj10.qmod_lower` with `m := b/2 - 2 * DE b`, `d := 2 * DE b`; `hN : b - 4 * DE b = 2 * m` and the two window inequalities by `omega` from `he`, `Sedge_le`, `DE_facts`; `hd : 2 * (2 * DE b)^2 ≤ m` from `DE_facts`.2.2.2 | `choose_near_central` | ★★ |
| `main10_even`, `conj10_even` | **compiled** (Appendix B) | | done |

### 6.2 `Loc` (J1, generic part)

```lean
noncomputable def lf (b : ℕ) (f : ℕ → ℂ) (t : ℝ) : ℂ :=
  (b : ℂ)⁻¹ * ∑ a ∈ range b, f a * ee (-(a : ℝ) * t)
noncomputable def lmean (b : ℕ) (f : ℕ → ℂ) : ℂ := (b : ℂ)⁻¹ * ∑ a ∈ range b, f a
-- structure Loc: §4 J3
theorem lf_zero (b : ℕ) (f : ℕ → ℂ) : lf b f 0 = lmean b f
theorem lf_add_int (b : ℕ) (f : ℕ → ℂ) (t : ℝ) (z : ℤ) : lf b f (t + z) = lf b f t
theorem norm_lf_le_one {b : ℕ} (hb : 0 < b) {f : ℕ → ℂ} (hf : ∀ a, ‖f a‖ ≤ 1) (t : ℝ) :
    ‖lf b f t‖ ≤ 1
theorem norm_lmean_le_one {b : ℕ} (hb : 0 < b) {f : ℕ → ℂ} (hf : ∀ a, ‖f a‖ ≤ 1) :
    ‖lmean b f‖ ≤ 1
theorem norm_lmean_phi_le_one {b : ℕ} (hb : 0 < b) {f : ℕ → ℂ} (hf : ∀ a, ‖f a‖ ≤ 1) (t : ℝ) :
    ‖lmean b f * phi b t‖ ≤ 1
theorem norm_lf_sub_lmean_le {b : ℕ} (hb : 0 < b) {f : ℕ → ℂ} (hf : ∀ a, ‖f a‖ ≤ 1) (t : ℝ) :
    ‖lf b f t - lmean b f‖ ≤ 2 * Real.pi * b * |t|
/-- Lemma 3.3′ for any `f` -/
theorem norm_lf_sub_le {b : ℕ} (hb : 0 < b) {f : ℕ → ℂ} (hf : ∀ a, ‖f a‖ ≤ 1) (t : ℝ) :
    ‖lf b f t - lmean b f * phi b t‖ ≤ 3 * Real.pi * b * |t|
```

| name | proof | needs | |
|---|---|---|---|
| all seven | **compiled with proofs** (`Proofs4`: `lf_zero'` … `norm_lf_sub_le'`; Appendix B.4) | `Conj10.norm_ee_sub_le`, core `norm_phi_sub_le`, `phi_zero` | done |

### 6.3 `ExpandL` (J2)

```lean
noncomputable def FL (b w : ℕ) (f : ℕ → ℂ) (h : ℕ) : ℂ :=
  ∏ i ∈ range w, lf b f ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w))
noncomputable def FLM (b w D : ℕ) (f : ℕ → ℂ) (h : ℕ) : ℂ :=
  ∏ i ∈ range w, if i ∈ Ico D (w - D)
    then lmean b f * phi b ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w))
    else lf b f ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w))
noncomputable def DeltaL (b w₂ w₃ D : ℕ) (f : ℕ → ℂ) (h : ℕ × ℕ) : ℂ :=
  FL b w₂ f h.1 * FL b w₃ f h.2 - FLM b w₂ D f h.1 * FLM b w₃ D f h.2
noncomputable def pdig (b w : ℕ) (f : ℕ → ℂ) (N : ℕ) : ℂ := ∏ i ∈ range w, f (digit b i N)
noncomputable def pdigE (b w D : ℕ) (f : ℕ → ℂ) (N : ℕ) : ℂ :=
  ∏ i ∈ range D ∪ Ico (w - D) w, f (digit b i N)
noncomputable def chiL (b w₂ w₃ N₁ M : ℕ) (f : ℕ → ℂ) : ℂ :=
  ∑ t ∈ (range M).filter (Cong b N₁),
    pdig b w₂ f ((N₁ + t) ^ 2) * pdig b w₃ f ((N₁ + t) ^ 3)
noncomputable def chiML (b w₂ w₃ D N₁ M : ℕ) (f : ℕ → ℂ) : ℂ :=
  ∑ t ∈ (range M).filter (Cong b N₁), lmean b f ^ (b - 4 * D) *
    (pdigE b w₂ D f ((N₁ + t) ^ 2) * pdigE b w₃ D f ((N₁ + t) ^ 3))
theorem pdig_expansion {b w N : ℕ} (hb : 2 ≤ b) (hN : N < b ^ w) (f : ℕ → ℂ) :
    pdig b w f N = ∑ h ∈ range (b ^ w), FL b w f h * ee ((h : ℝ) * N / (b : ℝ) ^ w)
theorem pdigE_mid {w D : ℕ} (hw : 2 * D ≤ w) (b : ℕ) (f : ℕ → ℂ) (N : ℕ) :
    lmean b f ^ (w - 2 * D) * pdigE b w D f N
      = ∏ i ∈ range w, (if i ∈ Ico D (w - D) then lmean b f else f (digit b i N))
theorem pdigE_expansion {b w D N : ℕ} (hb : 2 ≤ b) (hw : 2 * D ≤ w) (hN : N < b ^ w)
    (f : ℕ → ℂ) :
    lmean b f ^ (w - 2 * D) * pdigE b w D f N
      = ∑ h ∈ range (b ^ w), FLM b w D f h * ee ((h : ℝ) * N / (b : ℝ) ^ w)
theorem chi_subL {b w₂ w₃ D N₁ M : ℕ} (hb : 2 ≤ b) (S : Setup b w₂ w₃ N₁ M)
    (h2 : 2 * D ≤ w₂) (h3 : 2 * D ≤ w₃) (f : ℕ → ℂ) :
    chiL b w₂ w₃ N₁ M f - chiML b w₂ w₃ D N₁ M f
      = ((b : ℂ) - 1)⁻¹ * ∑ j ∈ range (b - 1), (M : ℂ) *
          ∑ h ∈ range (b ^ w₂) ×ˢ range (b ^ w₃),
            DeltaL b w₂ w₃ D f h * Z10 b w₂ w₃ N₁ M j h
```

| name | proof | needs | |
|---|---|---|---|
| `pdig_expansion` | as `Conj10.lowc_expansion`: `digitProd_inversion hb hN (fun _ a => f a)`, then `rfl` (unfold `pdig`, `FL`, `lf`) | core `digitProd_inversion` | ★ |
| `pdigE_mid` | as `Conj10.ee_lowcE`: `Finset.prod_ite`, core `mid_filter hw`, `edge_filter hw`, `Finset.prod_const`, `Nat.card_Ico` | | ★ |
| `pdigE_expansion` | as `Conj10.lowcE_expansion` (its `hF` with `mu θ ↦ lmean b f`, `flow b θ a ↦ f a`) | | ★★ |
| `chi_subL` | as `Conj10.chi_sub10`: `key` uses `pdig_expansion`, `pdigE_expansion` (`hA`, `hB` become `rfl`/`pow_add`), `step` uses `Conj10.cong_char` unchanged | `cong_char` | ★★ |

### 6.4 `CompareL` (J3)

```lean
def psA (b Q V : ℕ) : ℕ := Nat.clog b (2 * Q ^ 2) + Nat.clog b (2 * V + 1)
structure HypL (b w₂ w₃ D K₁ K₂ T₀ : ℕ) (Q₂ V₂ Q₃ V₃ : ℕ → ℕ) (G : ℝ) (T : ℕ → ℕ)
    (Esmall : ℝ) : Prop where
  hb : 20 ≤ b
  hw2 : 2 * D ≤ w₂
  hw3 : 2 * D ≤ w₃
  hT0 : 1 ≤ T₀
  hQ2 : Q₂ T₀ ≤ b ^ K₁
  hQ3 : Q₃ T₀ ≤ b ^ K₁
  hV2 : V₂ T₀ ≤ b ^ K₂
  hV3 : V₃ T₀ ≤ b ^ K₂
  hD : K₂ + 2 ≤ D
  hLam : StabIndex b K₁ D
  hp2 : Nat.clog b (2 * Q₂ T₀ ^ 2) ≤ D
  hs2 : Nat.clog b (2 * V₂ T₀ + 1) ≤ D
  hp3 : Nat.clog b (2 * Q₃ T₀ ^ 2) ≤ D
  hs3 : Nat.clog b (2 * V₃ T₀ + 1) ≤ D
  hTmono : StrictMono T
  hT : T 0 = T₀
  hsmall : ∀ J : ℕ, ∑ j ∈ range J,
    8 * G ^ (psA b (Q₂ (T (j + 1))) (V₂ (T (j + 1))) + psA b (Q₃ (T (j + 1))) (V₃ (T (j + 1))))
      / (T j : ℝ) ≤ Esmall
noncomputable def etaL (b w D K₁ K₂ : ℕ) (ρ : ℝ) : ℝ :=
  3 * Real.pi * ((w - 2 * D : ℕ) : ℝ) * (b : ℝ) ^ K₂ / (b : ℝ) ^ D
    + 2 * ρ ^ ((w - 2 * D) / (K₁ + 2))
noncomputable def EbigL (b w₂ w₃ D K₁ K₂ T₀ : ℕ) (Q₂ V₂ Q₃ V₃ : ℕ → ℕ) (G ρ : ℝ) : ℝ :=
  4 * G ^ (psA b (Q₂ T₀) (V₂ T₀) + psA b (Q₃ T₀) (V₃ T₀)) *
    (etaL b w₂ D K₁ K₂ ρ + etaL b w₃ D K₁ K₂ ρ)

variable {b w₂ w₃ D K₁ K₂ T₀ N₁ M : ℕ} {Q₂ V₂ Q₃ V₃ : ℕ → ℕ} {G ρ Esmall : ℝ} {T : ℕ → ℕ}
  {f : ℕ → ℂ} {g : ℕ → ℝ}
theorem norm_FL_le (hb : 2 ≤ b) (L : Loc b f g G ρ) (w h : ℕ) :
    ‖FL b w f h‖ ≤ ∏ j ∈ range w, g (digit b j h)
theorem norm_FLM_le (hb : 2 ≤ b) (L : Loc b f g G ρ) (w D h : ℕ) :
    ‖FLM b w D f h‖ ≤ ∏ j ∈ range w, g (digit b j h)
theorem FL_split {w : ℕ} (hw : 2 * D ≤ w) (b : ℕ) (f : ℕ → ℂ) (h : ℕ) :
    FL b w f h
      = (∏ i ∈ range D ∪ Ico (w - D) w, lf b f ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w)))
        * ∏ i ∈ Ico D (w - D), lf b f ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w))
theorem FLM_split {w : ℕ} (hw : 2 * D ≤ w) (b : ℕ) (f : ℕ → ℂ) (h : ℕ) :
    FLM b w D f h
      = (∏ i ∈ range D ∪ Ico (w - D) w, lf b f ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w)))
        * ∏ i ∈ Ico D (w - D),
            (lmean b f * phi b ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w)))
theorem norm_edgeL_le {w p s : ℕ} (hb : 2 ≤ b) (L : Loc b f g G ρ) (hw : 2 * D ≤ w)
    (hp : p ≤ D) (hs : s ≤ D) (h : ℕ) :
    ‖∏ i ∈ range D ∪ Ico (w - D) w, lf b f ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w))‖
      ≤ (∏ i ∈ Ico (w - p) w, g (digit b i h)) * ∏ i ∈ range s, g (digit b i h)
theorem mid_boundL {w h : ℕ} (hb : 20 ≤ b) (L : Loc b f g G ρ) (hw : 2 * D ≤ w)
    (hD : K₂ + 2 ≤ D) (hLam : StabIndex b K₁ D) (r : ℚ) (hr : r.den ≤ b ^ K₁)
    (hα : |(h : ℝ) / (b : ℝ) ^ w - (r : ℝ)| ≤ (b : ℝ) ^ K₂ / (b : ℝ) ^ w) :
    ‖∏ i ∈ Ico D (w - D), lf b f ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w))
      - ∏ i ∈ Ico D (w - D), (lmean b f * phi b ((b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w)))‖
      ≤ etaL b w D K₁ K₂ ρ
theorem big_ratL (A : Arcs b w₂ w₃ N₁ M Q₂ V₂ Q₃ V₃)
    (H : HypL b w₂ w₃ D K₁ K₂ T₀ Q₂ V₂ Q₃ V₃ G T Esmall) (j : ℕ) (h : ℕ × ℕ)
    (hZ : 1 / (T₀ : ℝ) ≤ ‖Z10 b w₂ w₃ N₁ M j h‖) :
    (∃ r : ℚ, r.den ≤ b ^ K₁ ∧
        |(h.1 : ℝ) / (b : ℝ) ^ w₂ - (r : ℝ)| ≤ (b : ℝ) ^ K₂ / (b : ℝ) ^ w₂) ∧
      (∃ r : ℚ, r.den ≤ b ^ K₁ ∧
        |(h.2 : ℝ) / (b : ℝ) ^ w₃ - (r : ℝ)| ≤ (b : ℝ) ^ K₂ / (b : ℝ) ^ w₃)
theorem level_massL (A : Arcs b w₂ w₃ N₁ M Q₂ V₂ Q₃ V₃) (L : Loc b f g G ρ) (hb : 2 ≤ b)
    (j T' : ℕ) (hT' : 1 ≤ T') :
    ∑ h ∈ (range (b ^ w₂) ×ˢ range (b ^ w₃)).filter
          (fun h => 1 / (T' : ℝ) ≤ ‖Z10 b w₂ w₃ N₁ M j h‖), ‖DeltaL b w₂ w₃ D f h‖
      ≤ 8 * G ^ (psA b (Q₂ T') (V₂ T') + psA b (Q₃ T') (V₃ T'))
theorem big_sumL (A : Arcs b w₂ w₃ N₁ M Q₂ V₂ Q₃ V₃) (L : Loc b f g G ρ)
    (H : HypL b w₂ w₃ D K₁ K₂ T₀ Q₂ V₂ Q₃ V₃ G T Esmall) (j : ℕ) :
    ∑ h ∈ (range (b ^ w₂) ×ˢ range (b ^ w₃)).filter
          (fun h => 1 / (T₀ : ℝ) ≤ ‖Z10 b w₂ w₃ N₁ M j h‖),
        ‖DeltaL b w₂ w₃ D f h‖ * ‖Z10 b w₂ w₃ N₁ M j h‖
      ≤ EbigL b w₂ w₃ D K₁ K₂ T₀ Q₂ V₂ Q₃ V₃ G ρ
theorem compareL (A : Arcs b w₂ w₃ N₁ M Q₂ V₂ Q₃ V₃) (L : Loc b f g G ρ)
    (H : HypL b w₂ w₃ D K₁ K₂ T₀ Q₂ V₂ Q₃ V₃ G T Esmall) (j : ℕ) :
    ‖∑ h ∈ range (b ^ w₂) ×ˢ range (b ^ w₃),
        DeltaL b w₂ w₃ D f h * Z10 b w₂ w₃ N₁ M j h‖
      ≤ Esmall + EbigL b w₂ w₃ D K₁ K₂ T₀ Q₂ V₂ Q₃ V₃ G ρ
theorem chi_compareL (A : Arcs b w₂ w₃ N₁ M Q₂ V₂ Q₃ V₃) (L : Loc b f g G ρ)
    (H : HypL b w₂ w₃ D K₁ K₂ T₀ Q₂ V₂ Q₃ V₃ G T Esmall) (S : Setup b w₂ w₃ N₁ M) :
    ‖chiL b w₂ w₃ N₁ M f - chiML b w₂ w₃ D N₁ M f‖
      ≤ M * (Esmall + EbigL b w₂ w₃ D K₁ K₂ T₀ Q₂ V₂ Q₃ V₃ G ρ)
```

Every proof is the proof of the `Conj10` lemma named, with the replacements
`philow b θ ↦ lf b f`, `mu θ * phi b ↦ lmean b f * phi b`, `g10 b ↦ g`, `24/25 ↦ ρ`,
`norm_philow_le he _ θ _ |>.trans (norm_phihalf_le_g …)` and `norm_mu_phi_le … |>.trans …` ↦ `(L.env a t z ha h1 h2).1`
resp. `.2`, `norm_philow_le_one` ↦ `norm_lf_le_one (by omega) L.hf`, `norm_mu_phi_le_one` ↦
`norm_lmean_phi_le_one (by omega) L.hf`, `g10_nonneg`/`g10_le_one` ↦ `L.g0`/`L.g1`,
`(sum_g10_le he hb4).trans H.hG` ↦ `L.gG`, `hG1` ↦ `L.G1`.

| name | copy of | further changes | |
|---|---|---|---|
| `norm_FL_le`, `norm_FLM_le` | `Conj10.norm_Flow_le`, `norm_FlowM_le` | none | ★ |
| `FL_split`, `FLM_split` | `Conj10.Flow_split`, `FlowM_split` | none | ★ |
| `norm_edgeL_le` | `Conj10.norm_edge_le` | none | ★ |
| `mid_boundL` | `Conj10.mid_bound10` | smooth case: `philow_add_int ↦ lf_add_int`, `norm_philow_sub_le … ≤ π b \|u\|` ↦ `norm_lf_sub_le … ≤ 3 π b \|u\|` (the constant 3 goes through `hterm`, `hmain`); non-smooth case: `hgoodpos` concludes with `L.rho _ h` (both components) instead of `norm_phihalf_le_rho`; `hblocks` with `ρ` and `L.ρ0` for `0 ≤ 2 * ρ ^ _` | ★★★ |
| `big_ratL` | `Conj10.big_rat` | `A.tr T₀ j h H.hT0 hZ`; the two components use `H.hQ2`, `H.hV2` resp. `H.hQ3`, `H.hV3` (`InArc` unfolds to `∃ r, r.den ≤ Q ∧ …`) | ★ |
| `level_massL` | `Conj10.level_mass10` | `hmass` once per coordinate with its own `(Q_e T', V_e T')` and `p := Nat.clog b (2 * Q ^ 2)`, `s := Nat.clog b (2 * V + 1)` (`Nat.le_pow_clog`); the last `ring` gives `8 * G ^ (ps₂ + ps₃)` via `pow_add` | ★★ |
| `big_sumL` | `Conj10.big_sum10` | two envelopes `P₂`, `P₃` (with p₂, s₂ resp. p₃, s₃); `hps` from `H.hp2 … H.hs3`, `H.hw2`, `H.hw3` | ★★★ |
| `compareL`, `chi_compareL` | `Conj10.compare10`, `chi_compare` | **compiled** | done |

### 6.5 `Transfer3` (J4): `expo3`, `transfer_top3`, `arcsJ`, all **compiled with proofs** (Appendix B)

### 6.6 `Blocks` (J1)

```lean
def blk (b m d : ℕ) : ℕ := d / (b / m)
noncomputable def bfun (b m : ℕ) (v : ℕ → ℂ) (a : ℕ) : ℂ := v (blk b m a)
noncomputable def gJ (b m a : ℕ) : ℝ := env (b / m) 0 (a / m)
noncomputable def rhoJ (m : ℕ) : ℝ := 1 - 1 / (7 * (m : ℝ) ^ 2)
def GJ (b m : ℕ) : ℕ := m * (Nat.log 2 b + 5)
theorem sum_range_mul_div {R : Type*} [CommSemiring R] (f : ℕ → R) (m n : ℕ) :
    ∑ a ∈ range (m * n), f (a / m) = m * ∑ a ∈ range n, f a
theorem lf_bfun_eq {b m : ℕ} (hm : 0 < m) (hmb : m ∣ b) (hb : 0 < b) (v : ℕ → ℂ) (t : ℝ) :
    lf b (bfun b m v) t = phi (b / m) t *
      ((m : ℂ)⁻¹ * ∑ c ∈ range m, v c * ee (-((c * (b / m) : ℕ) : ℝ) * t))
theorem phi_eq_blk {b m : ℕ} (hm : 0 < m) (hmb : m ∣ b) (hb : 0 < b) (t : ℝ) :
    phi b t = phi (b / m) t *
      ((m : ℂ)⁻¹ * ∑ c ∈ range m, ee (-((c * (b / m) : ℕ) : ℝ) * t))
theorem lmean_bfun {b m : ℕ} (hm : 0 < m) (hmb : m ∣ b) (hb : 0 < b) (v : ℕ → ℂ) :
    lmean b (bfun b m v) = (m : ℂ)⁻¹ * ∑ c ∈ range m, v c
theorem norm_lf_bfun_le {b m : ℕ} (hm : 0 < m) (hmb : m ∣ b) (hb : 0 < b) {v : ℕ → ℂ}
    (hv : ∀ c, ‖v c‖ ≤ 1) (t : ℝ) : ‖lf b (bfun b m v) t‖ ≤ ‖phi (b / m) t‖
theorem norm_lmean_phi_bfun_le {b m : ℕ} (hm : 0 < m) (hmb : m ∣ b) (hb : 0 < b) {v : ℕ → ℂ}
    (hv : ∀ c, ‖v c‖ ≤ 1) (t : ℝ) :
    ‖lmean b (bfun b m v) * phi b t‖ ≤ ‖phi (b / m) t‖
theorem norm_phiB_le_g {b m a : ℕ} {t : ℝ} {z : ℤ} (hm : 0 < m) (hmb : m ∣ b) (hB : 2 * m ≤ b)
    (ha : a < b) (h1 : (a : ℝ) / b ≤ t - z) (h2 : t - z < ((a : ℝ) + 1) / b) :
    ‖phi (b / m) t‖ ≤ gJ b m a
theorem sum_gJ_le {b m : ℕ} (hm : 0 < m) (hmb : m ∣ b) (hB : 2 * m ≤ b) :
    ∑ a ∈ range b, gJ b m a ≤ ((GJ b m : ℕ) : ℝ)
theorem tau_two_thirds {b : ℕ} (hb : 4 ≤ b) :
    2 / (3 * (b : ℝ)) ≤ 1 / ((b : ℝ) + 1) - 1 / (b : ℝ) ^ 3
theorem norm_phiB_le_rho {b m : ℕ} {t : ℝ} (hm : 2 ≤ m) (hmb : m ∣ b) (hB : 8 * m ≤ b)
    (ht : 1 / ((b : ℝ) + 1) - 1 / (b : ℝ) ^ 3 ≤ distInt t) : ‖phi (b / m) t‖ ≤ rhoJ m
theorem one_sub_pow_le {y : ℝ} (h0 : 0 ≤ y) (h1 : y ≤ 1) (n : ℕ) :
    (1 - y) ^ n * (1 + n * y) ≤ 1
theorem rhoJ_pow {m : ℕ} (hm : 1 ≤ m) : rhoJ m ^ (7 * m ^ 2) ≤ 1 / 2
theorem loc_blk {b m : ℕ} (hm : 2 ≤ m) (hmb : m ∣ b) (hB : 8 * m ≤ b) (v : ℕ → ℂ)
    (hv : ∀ c, ‖v c‖ ≤ 1) :
    Loc b (bfun b m v) (gJ b m) ((GJ b m : ℕ) : ℝ) (rhoJ m)
```

| name | proof | needs | |
|---|---|---|---|
| `sum_range_mul_div` | induction on n: `range (m * (n + 1)) = range (m * n + m)`, `Finset.sum_range_add`, on the new block `(m * n + i) / m = n` for i < m (`Nat.add_div_of_dvd_right`/`Nat.mul_add_div`, `Nat.div_eq_of_lt`), `Finset.sum_const`, `Finset.card_range` (generalises `Conj10.sum_range_two_mul`) | | ★★ |
| `lf_bfun_eq` | **compiled with proof** (`Proofs2`, Appendix B.4) | | done |
| `phi_eq_blk` | `lf_bfun_eq` with v ≡ 1 (`lf b (bfun b m fun _ => 1) t = phi b t`: unfold, `one_mul`) | | ★ |
| `lmean_bfun` | **compiled with proof** (`Proofs5`): `lf_bfun_eq` at t = 0 with `lf_zero`, `phi_zero` | | done |
| `norm_lf_bfun_le`, `norm_lmean_phi_bfun_le` | J1 (i): `norm_mul`, the second factor ≤ 1 (`norm_inv`, `norm_sum_le`, `norm_ee`, `hv`); for the second, `phi_eq_blk`, `lmean_bfun` and two factors ≤ 1 | | ★ |
| `norm_phiB_le_g` | J1 (iii), as `Conj10.norm_phihalf_le_g` with 2 ↦ m: `norm_phi_le_env (b := b / m) (a := a / m) (c := 0) (z := z)`; `((b / m : ℕ) : ℝ) = b / m` by `Nat.cast_div hmb`; `m * (a / m) ≤ a` (`Nat.mul_div_le`), `a + 1 ≤ m * (a / m) + m` (`Nat.lt_div_mul_add`, or `Nat.div_add_mod` and `Nat.mod_lt`); `a / m < b / m` by `Nat.div_lt_iff_lt_mul` | core `norm_phi_le_env` | ★★ |
| `sum_gJ_le` | b = m * B, `sum_range_mul_div (env B 0) m B`, core `sum_env_le (b := B) (by omega) 0`, `Real.log_le_log`, crude `log_le_G`, `GJ` unfolded and `push_cast` | | ★ |
| `tau_two_thirds`, `norm_phiB_le_rho` (with the helper `rho_scalar`), `one_sub_pow_le`, `rhoJ_pow` | **compiled with proofs** (`Proofs2`, Appendix B.4) | core `norm_phi_le_near`, `norm_phi_le_inv` | done |
| `loc_blk` | the fields: `hf` from `hv`; `g0`, `g1` core `env_nonneg`, `env_le_one`; `gG := sum_gJ_le`; `G1`: 1 ≤ m(L+5); `env`: `norm_lf_bfun_le`/`norm_lmean_phi_bfun_le` then `norm_phiB_le_g`; `ρ0`: 1/(7m²) ≤ 1; `rho`: the same two then `norm_phiB_le_rho` | | ★ |

### 6.7 `CountJ` (J6)

```lean
-- blkc, blkcE, Ncnt, Nedge, Bal: §1.2
def code (n m : ℕ) (x : ℕ → ℕ) : ℕ := ∑ c ∈ range m, x c * n ^ c
noncomputable def vchar (n m k : ℕ) (c : ℕ) : ℂ := ee ((k : ℝ) * (n : ℝ) ^ c / (n : ℝ) ^ m)
theorem ee_pow_nat' (x : ℝ) (k : ℕ) : ee x ^ k = ee ((k : ℝ) * x)
theorem blk_lt {b m d : ℕ} (hmb : m ∣ b) (hd : d < b) : blk b m d < m
theorem sum_blk_ind {b m d : ℕ} (hmb : m ∣ b) (hd : d < b) :
    ∑ c ∈ range m, (if blk b m d = c then 1 else 0) = 1
theorem pdig_bfun_vchar {b m : ℕ} (hmb : m ∣ b) (hb : 0 < b) (n k : ℕ) (s : Finset ℕ) (N : ℕ) :
    ∏ i ∈ s, bfun b m (vchar n m k) (digit b i N)
      = ee ((k : ℝ) * (code n m
          (fun c => ∑ i ∈ s, if blk b m (digit b i N) = c then 1 else 0) : ℕ) / (n : ℝ) ^ m)
theorem code_add (n m : ℕ) (x y : ℕ → ℕ) :
    code n m (fun c => x c + y c) = code n m x + code n m y
theorem code_lt {n m : ℕ} {x : ℕ → ℕ} (hx : ∀ c < m, x c < n) : code n m x < n ^ m
theorem code_inj {n m : ℕ} {x y : ℕ → ℕ} (hx : ∀ c < m, x c < n) (hy : ∀ c < m, y c < n)
    (h : code n m x = code n m y) : ∀ c < m, x c = y c
theorem sum_Nedge {b m w₂ w₃ D N₁ t : ℕ} (hmb : m ∣ b) (hb : 0 < b) (h2 : 2 * D ≤ w₂)
    (h3 : 2 * D ≤ w₃) : ∑ c ∈ range m, Nedge b m w₂ w₃ D N₁ t c = 4 * D
theorem Nedge_le {b m w₂ w₃ D N₁ t : ℕ} (hmb : m ∣ b) (hb : 0 < b) (h2 : 2 * D ≤ w₂)
    (h3 : 2 * D ≤ w₃) (c : ℕ) (hc : c < m) : Nedge b m w₂ w₃ D N₁ t c ≤ 4 * D
theorem Ncnt_le {b m w₂ w₃ N₁ : ℕ} (hw : w₂ + w₃ = b) (t c : ℕ) :
    Ncnt b m w₂ w₃ N₁ t c ≤ b
theorem chiL_coeffJ {b m w₂ w₃ N₁ M : ℕ} (hmb : m ∣ b) (hb : 0 < b) (hw : w₂ + w₃ = b) (k : ℕ) :
    chiL b w₂ w₃ N₁ M (bfun b m (vchar (b + 1) m k))
      = ∑ u ∈ range ((b + 1) ^ m),
          ((((range M).filter (fun t => Cong b N₁ t ∧
              code (b + 1) m (Ncnt b m w₂ w₃ N₁ t) = u)).card : ℝ) : ℂ)
            * ee ((k : ℝ) * u / (((b + 1) ^ m : ℕ) : ℝ))
theorem lmean_pow_vchar {b m : ℕ} (hm : 0 < m) (hmb : m ∣ b) (hb : 0 < b) (n k N : ℕ) :
    lmean b (bfun b m (vchar n m k)) ^ N
      = ∑ y ∈ (range m).piAntidiag N,
          (((Nat.multinomial (range m) y : ℝ) / (m : ℝ) ^ N : ℝ) : ℂ)
            * ee ((k : ℝ) * (code n m y : ℕ) / (n : ℝ) ^ m)
/-- the model's coefficient at the code `u` -/
noncomputable def qcoef (b m w₂ w₃ D N₁ M u : ℕ) : ℝ :=
  ∑ t ∈ (range M).filter (Cong b N₁), ∑ y ∈ (range m).piAntidiag (b - 4 * D),
    if code (b + 1) m (fun c => y c + Nedge b m w₂ w₃ D N₁ t c) = u
      then (Nat.multinomial (range m) y : ℝ) / (m : ℝ) ^ (b - 4 * D) else 0
theorem chiML_coeffJ {b m w₂ w₃ D N₁ M : ℕ} (hm : 1 ≤ m) (hmb : m ∣ b) (hb : 0 < b)
    (h2 : 2 * D ≤ w₂) (h3 : 2 * D ≤ w₃) (hD : m * (4 * D) ≤ b) (k : ℕ) :
    chiML b w₂ w₃ D N₁ M (bfun b m (vchar (b + 1) m k))
      = ∑ u ∈ range ((b + 1) ^ m), (qcoef b m w₂ w₃ D N₁ M u : ℂ)
          * ee ((k : ℝ) * u / (((b + 1) ^ m : ℕ) : ℝ))
/-- the model's count at the balanced target -/
noncomputable def qmodJ (b m w₂ w₃ D N₁ M : ℕ) : ℝ :=
  ∑ t ∈ (range M).filter (Cong b N₁),
    (Nat.multinomial (range m) (fun c => b / m - Nedge b m w₂ w₃ D N₁ t c) : ℝ)
      / (m : ℝ) ^ (b - 4 * D)
theorem qcoef_bal {b m w₂ w₃ D N₁ M : ℕ} (hm : 1 ≤ m) (hmb : m ∣ b) (hb : 0 < b)
    (h2 : 2 * D ≤ w₂) (h3 : 2 * D ≤ w₃) (hD : m * (4 * D) ≤ b) :
    qcoef b m w₂ w₃ D N₁ M (code (b + 1) m (fun _ => b / m)) = qmodJ b m w₂ w₃ D N₁ M
theorem card_bal {b m w₂ w₃ N₁ M : ℕ} (hm : 1 ≤ m) (hmb : m ∣ b) (hw : w₂ + w₃ = b) :
    ((range M).filter (fun t => Cong b N₁ t ∧
        code (b + 1) m (Ncnt b m w₂ w₃ N₁ t) = code (b + 1) m (fun _ => b / m))).card
      = ((range M).filter (fun t => Cong b N₁ t ∧ Bal b m w₂ w₃ N₁ t)).card
theorem inversionJ {b m w₂ w₃ D N₁ M : ℕ} (hm : 1 ≤ m) (hmb : m ∣ b) (hw : w₂ + w₃ = b)
    (h2 : 2 * D ≤ w₂) (h3 : 2 * D ≤ w₃) (hD : m * (4 * D) ≤ b) (E : ℝ)
    (hE : ∀ v : ℕ → ℂ, (∀ c, ‖v c‖ ≤ 1) →
      ‖chiL b w₂ w₃ N₁ M (bfun b m v) - chiML b w₂ w₃ D N₁ M (bfun b m v)‖ ≤ E) :
    |(((range M).filter (fun t => Cong b N₁ t ∧ Bal b m w₂ w₃ N₁ t)).card : ℝ)
      - qmodJ b m w₂ w₃ D N₁ M| ≤ E
```

| name | proof | needs | |
|---|---|---|---|
| `ee_pow_nat'`, `blk_lt`, `code_add`, `code_lt`, `code_inj` (with `code_succ`), `pdig_bfun_vchar` | **compiled with proofs** (`Proofs5`, Appendix B.4) | core `ee_sum`, `Finset.sum_ite_eq`, `Nat.add_mul_div_right` | done |
| `sum_blk_ind` | `Finset.sum_ite_eq (range m) (blk b m d)` and `blk_lt` | | ★ |
| `sum_Nedge`, `Nedge_le` | (C6): exchange `∑ c` with `∑ i` in `blkcE`, `sum_blk_ind` (`digit_lt`), `Finset.card_union_of_disjoint` (core `edge_disj hw`), `Nat.card_Ico`; then `Finset.single_le_sum` | | ★★ |
| `Ncnt_le` | each `blkc … ≤ w` as `Conj10.lowc_le` | | ★ |
| `chiL_coeffJ` | as `Conj10.chi10_coeff`: each summand is `ee (k * code (Ncnt …) / n^m)` by `pdig_bfun_vchar` twice, `code_add`, `ee_add`; `Finset.sum_fiberwise_of_maps_to'` with `code_lt` and `Ncnt_le` | | ★★ |
| `lmean_pow_vchar` | **compiled with proof** (`Proofs5`, Appendix B.4) | `Finset.sum_pow_eq_sum_piAntidiag` | done |
| `chiML_coeffJ` | J6: summand for t: `lmean ^ (b - 4D) * ee (k * code (Nedge … t) / n^m)` (`pdig_bfun_vchar` for the two edge sets, `code_add`); `lmean_pow_vchar`; `← ee_add`, `← code_add`; regroup by u with `Finset.sum_fiberwise_of_maps_to'` on `piAntidiag` (codes < n^m by `code_lt`: `y c ≤ b - 4D` from `Finset.mem_piAntidiag` and `Finset.single_le_sum`, `Nedge_le`); exchange with `∑ t` | | ★★★ |
| `qcoef_bal` | J6, last step: for fixed t the inner sum has one non-zero term, at y^t (`Finset.sum_eq_single`; `code_inj`; `Finset.mem_piAntidiag`: support in `range m` and sum = b − 4D by `sum_Nedge` and `Finset.sum_tsub_distrib`-style arithmetic, or by `omega` after `Finset.sum_add_distrib` on `y^t + Nedge = B`); `Nat.multinomial_congr` | | ★★★ |
| `card_bal` | `Finset.filter_congr`; `code_inj` with `Ncnt_le` and `b / m < b + 1`; converse `congr`/`Finset.sum_congr` | | ★ |
| `inversionJ` | J6 Claim, as `Conj10.inversion10`: `coeff_extract ((b+1)^m) (fun u => ((c_u - qcoef … u : ℝ) : ℂ)) E`, `chiL_coeffJ`, `chiML_coeffJ`, `hE (vchar (b+1) m k)` (`norm_ee`), then `card_bal`, `qcoef_bal` | core `coeff_extract` | ★★ |

**A cheaper fallback for the headline only.** If `qcoef_bal` (an equality) proves awkward, `mainJ_lower` needs only
`qmodJ ≤ qcoef … (code …)` (keep the term y = y^t, drop the others: all terms are ≥ 0), i.e.
`Finset.single_le_sum` instead of `Finset.sum_eq_single`. The two-sided `mainJ` needs the equality.

### 6.8 `Multi` (J7)

```lean
noncomputable def Mcen (b m : ℕ) : ℝ :=
  (b.factorial : ℝ) / (((b / m).factorial : ℝ) ^ m * (m : ℝ) ^ b)
theorem pair_ge (a m i : ℕ) (hi : i + 1 < m) :
    a * (a + m) ≤ (a + 1 + i) * (a + 1 + (m - 1 - 1 - i))
theorem prod_sq_ge (a m : ℕ) :
    (a * (a + m)) ^ (m - 1) ≤ (∏ i ∈ range (m - 1), (a + 1 + i)) ^ 2
theorem central_mult_sq (m B : ℕ) (hm : 1 ≤ m) (hB : 1 ≤ B) :
    m.factorial ^ 2 * B.factorial ^ (2 * m) * m ^ (2 * (m * B))
      ≤ (m * B).factorial ^ 2 * B ^ (m - 1) * m ^ (2 * m)
theorem Mcen_pos {b m : ℕ} (hm : 1 ≤ m) : 0 < Mcen b m
theorem Mcen_sq_lower {b m : ℕ} (hm : 1 ≤ m) (hmb : m ∣ b) (hb : 0 < b) :
    ((m.factorial : ℝ) / (m : ℝ) ^ m) ^ 2 / (((b / m : ℕ) : ℝ)) ^ (m - 1) ≤ Mcen b m ^ 2
theorem Mcen_lower {b m : ℕ} (hm : 1 ≤ m) (hmb : m ∣ b) (hb : 0 < b) :
    (m.factorial : ℝ) / (m : ℝ) ^ m / Real.sqrt ((b : ℝ) ^ (m - 1)) ≤ Mcen b m
theorem Mcen_ge_pow {b m : ℕ} (hm : 1 ≤ m) (hmb : m ∣ b) (hb : m ^ 2 ≤ b) :
    1 / (b : ℝ) ^ m ≤ Mcen b m
theorem mult_ratio {b m E : ℕ} (hm : 1 ≤ m) (hmb : m ∣ b) (v : ℕ → ℕ)
    (hv : ∑ c ∈ range m, v c = E) (hE : m * E ≤ b) :
    (Nat.multinomial (range m) (fun c => b / m - v c) : ℝ) / (m : ℝ) ^ (b - E)
        * (b.descFactorial E : ℝ)
      = Mcen b m * ((m : ℝ) ^ E * ∏ c ∈ range m, ((b / m).descFactorial (v c) : ℝ))
theorem mult_shift {b m E : ℕ} (hm : 1 ≤ m) (hmb : m ∣ b) (hb : 0 < b) (v : ℕ → ℕ)
    (hv : ∑ c ∈ range m, v c = E) (hE : m * E ≤ b) :
    Mcen b m * (1 - ((m * E ^ 2 : ℕ) : ℝ) / b)
        ≤ (Nat.multinomial (range m) (fun c => b / m - v c) : ℝ) / (m : ℝ) ^ (b - E) ∧
      (Nat.multinomial (range m) (fun c => b / m - v c) : ℝ) / (m : ℝ) ^ (b - E)
        * (1 - ((E ^ 2 : ℕ) : ℝ) / b) ≤ Mcen b m
```

| name | proof | needs | |
|---|---|---|---|
| all ten | **compiled with proofs**: `pair_ge`, `prod_sq_ge`, `central_mult_sq'` (`Proofs`), `Mcen_pos'`, `mult_ratio'`, `mult_shift'` (`Proofs3`), `Mcen_sq_lower'`, `Mcen_lower'`, `Mcen_ge_pow'` (`Proofs4`); Appendix B.2, B.4 | `Nat.multinomial_spec`, `Nat.factorial_mul_descFactorial`, `Nat.pow_sub_le_descFactorial`, `Nat.descFactorial_le_pow`, `one_add_mul_le_pow` | done |

The module `Multi` is finished in the scratch package.

### 6.9 `ParamsJ` (J5)

```lean
def tauJ (m r : ℕ) : ℕ := (m + 4) * (r + 1)
def K1J (m r : ℕ) : ℕ := 84 * tauJ m r + 2
def K2J (m r : ℕ) : ℕ := 232 * tauJ m r + 3
def DJ (b m r : ℕ) : ℕ := K1J m r * (Nat.log 2 b + 1)
def TJ (b m r j : ℕ) : ℕ := (b ^ (m + 4) * 2 ^ j) ^ (r + 1)
theorem bpow_ps_le {b a e c f a' κ₀ T' : ℕ} (hb : 2 ≤ b) (hab : 2 ^ (2 * a + c + 4) ≤ b)
    (hT' : 1 ≤ T') :
    b ^ (pT b a e a' T' + sT b c f κ₀ T' - (2 * a' + κ₀ + 3)) ≤ T' ^ (2 * e + f)
theorem G_pow_arcs {b Gn r X : ℕ} (hb : 2 ≤ b) (h2 : 2 ^ 1227 ≤ b)
    (hG : Gn ^ (446 * (r + 1)) ≤ b ^ r) (hX : 1 ≤ X) :
    Gn ^ ((pT b 257 84 1 (X ^ (r + 1)) + sT b (707 + 2) 232 2 (X ^ (r + 1)) - 7)
        + (pT b 31 10 1 (X ^ (r + 1)) + sT b 73 26 2 (X ^ (r + 1)) - 7)) ≤ X ^ r
theorem GJ_facts {b m r : ℕ} (hm : 2 ≤ m) (hr1 : 1 ≤ r)
    (hG : GJ b m ^ (446 * (r + 1)) ≤ b ^ r) :
    2 ^ 13 ≤ GJ b m ∧ 4900 ≤ Nat.log 2 b ∧ GJ b m ^ 446 ≤ b
theorem paramJ_le {b m r : ℕ} (hm : 2 ≤ m) (hr1 : 1 ≤ r) (hr : r ≤ 446)
    (hG : GJ b m ^ (446 * (r + 1)) ≤ b ^ r) :
    K1J m r ≤ GJ b m ^ 2 ∧ DJ b m r ≤ GJ b m ^ 3 ∧ GJ b m ^ 9 ≤ b ∧
      3 * ((K1J m r + 2) * (7 * m ^ 2 * ((m + 4) * r + m + 5) * (Nat.log 2 b + 1) + 1)
        + 2 * DJ b m r) ≤ b
theorem sideJ {b m r : ℕ} (hm : 2 ≤ m) (hr1 : 1 ≤ r) (hr : r ≤ 446)
    (hG : GJ b m ^ (446 * (r + 1)) ≤ b ^ r) :
    64 ≤ b ∧ 8 * m ≤ b ∧ m ^ 2 ≤ b ∧ 4 * m * (4 * DJ b m r) ^ 2 ≤ b
theorem TJ_strictMono {b : ℕ} (hb : 1 ≤ b) (m r : ℕ) : StrictMono (TJ b m r)
theorem hsmall_termJ {b m r : ℕ} (hm : 2 ≤ m) (hr1 : 1 ≤ r)
    (hG : GJ b m ^ (446 * (r + 1)) ≤ b ^ r) (j : ℕ) :
    8 * ((GJ b m : ℕ) : ℝ) ^ (psA b (QT b 257 84 1 (TJ b m r (j + 1)))
            (VT b (707 + 2) 232 2 (TJ b m r (j + 1)))
          + psA b (QT b 31 10 1 (TJ b m r (j + 1))) (VT b 73 26 2 (TJ b m r (j + 1))))
        / (TJ b m r j : ℝ)
      ≤ 2 ^ (r + 3) * ((GJ b m : ℕ) : ℝ) ^ 14 / (b : ℝ) ^ (m + 4) * (1 / 2 : ℝ) ^ j
theorem hypJ {b m r w₂ w₃ : ℕ} (hm : 2 ≤ m) (hr1 : 1 ≤ r) (hr : r ≤ 446)
    (hG : GJ b m ^ (446 * (r + 1)) ≤ b ^ r) (hw2 : b ≤ 3 * w₂) (hw3 : b ≤ 3 * w₃) :
    HypL b w₂ w₃ (DJ b m r) (K1J m r) (K2J m r) (b ^ tauJ m r)
      (QT b 257 84 1) (VT b (707 + 2) 232 2) (QT b 31 10 1) (VT b 73 26 2)
      ((GJ b m : ℕ) : ℝ) (TJ b m r)
      (2 ^ (r + 4) * ((GJ b m : ℕ) : ℝ) ^ 14 / (b : ℝ) ^ (m + 4))
theorem etaL_leJ {b m r w : ℕ} (hm : 2 ≤ m) (hr1 : 1 ≤ r) (hr : r ≤ 446)
    (hG : GJ b m ^ (446 * (r + 1)) ≤ b ^ r) (hw : w ≤ b) (hw3 : b ≤ 3 * w) :
    etaL b w (DJ b m r) (K1J m r) (K2J m r) (rhoJ m)
      ≤ 3 / (b : ℝ) ^ ((m + 4) * r + m + 5)
theorem eaddJ {b m r w₂ w₃ : ℕ} (hm : 2 ≤ m) (hr1 : 1 ≤ r) (hr : r ≤ 446)
    (hG : GJ b m ^ (446 * (r + 1)) ≤ b ^ r) (hw : w₂ + w₃ = b) (hw2 : b ≤ 3 * w₂)
    (hw3 : b ≤ 3 * w₃) :
    2 ^ (r + 4) * ((GJ b m : ℕ) : ℝ) ^ 14 / (b : ℝ) ^ (m + 4)
        + EbigL b w₂ w₃ (DJ b m r) (K1J m r) (K2J m r) (b ^ tauJ m r)
            (QT b 257 84 1) (VT b (707 + 2) 232 2) (QT b 31 10 1) (VT b 73 26 2)
            ((GJ b m : ℕ) : ℝ) (rhoJ m)
      ≤ 1 / (b : ℝ) ^ (m + 2)
```

| name | proof | needs | |
|---|---|---|---|
| `bpow_ps_le`, `G_pow_arcs` | **compiled with proofs** (Appendix B; J5.1, J5.2) | | done |
| `GJ_facts` | **compiled with proof** (`Proofs3`, Appendix B.4): a `step : ∀ x, 2 ^ x ≤ GJ b m → 446 * x ≤ Nat.log 2 b` used at x = 3 and x = 11 | | done |
| `paramJ_le`, `sideJ` | J5.4 (c): work with `G := GJ b m`, `hG13 : 2^13 ≤ G`, `hL : 4900 ≤ L`, `hmG : m ≤ G`, `hLG : L + 5 ≤ G`, `hG2 : m * (L + 5) = G`; prove each bound in its own lemma with **only these facts in context** (Appendix A, 1); products of ≤ 3 factors by `Nat.mul_le_mul`, numerals by `norm_num` | | ★★★ |
| `TJ_strictMono` | as `Conj10.T10_strictMono` (`strictMono_nat_of_lt_succ`, `Nat.pow_lt_pow_left`) | | ★ |
| `hsmall_termJ` | J5.3: `psA` unfolds to `pT + sT` (`rfl`: `pT b a e a' T = Nat.clog b (2 * QT b a e a' T ^ 2)`); `G_pow_arcs` with `X := b ^ (m+4) * 2 ^ (j+1)` (`TJ b m r (j+1) = X ^ (r+1)` by `rfl`), cast to ℝ; `σ ≤ n₂ + n₃ + 14` by `omega` after `generalize`; `pow_le_pow_right₀` (G ≥ 1); the algebra `8 * G^14 * X^r / (X/2)^(r+1)` as in `Conj10.hsmall_term` (`field_simp`; write `X = 2 * X_j`) | | ★★★ |
| `hypJ` | J5.5, field by field as `Conj10.hyp10`; `hT : TJ b m r 0 = b ^ tauJ m r` by `simp [TJ, tauJ, pow_mul]`; `hLam := stabIndex_log hb2 (K1J m r)` (definitional after `unfold DJ`); `hQ2 … hs3` with `2^257 ≤ b` etc. from `GJ_facts` (`2 ^ n ≤ 2 ^ 4900 ≤ 2 ^ L ≤ b`), exponent identities by `ring`, `Nat.clog_le_of_le_pow`; `hsmall` from `hsmall_termJ` and `sum_geometric_two_le` | `stabIndex_log` | ★★★ |
| `etaL_leJ` | J5.6: first term as `eta_term1E` with exponents `K2J`, `DJ`, `Y` symbolic (`pow_le_pow_right₀`, `div_le_div_iff₀`); second term: `hnb : 7 * m^2 * Y * (L+1) ≤ (w - 2 * DJ) / (K1J + 2)` from `paramJ_le`.2.2.2 and `hw3` (`Nat.le_div_iff_mul_le`), `pow_le_pow_of_le_one` (0 ≤ ρ ≤ 1), `pow_mul`, `rhoJ_pow`, `(1/2)^(Y*(L+1)) ≤ 1/b^Y` from `b_lt_two_pow` | `rhoJ_pow` | ★★★ |
| `eaddJ` | J5.6: `G_pow_arcs` at `X = b ^ (m+4)` for `G ^ σ(T₀) ≤ G^14 * b^((m+4)*r)`; `etaL_leJ` twice; generalise as in `Conj10.eadd10`, then real-number lemmas for `2^(r+5) * G^14 ≤ B^2 ⇒ E_small ≤ 1/(2B^(m+2))` and `24 * G^14 / B^(m+5) ≤ 1/(2 B^(m+2))` | | ★★★ |

### 6.10 `MainJ` (J8)

```lean
theorem side_aux {m x b : ℕ} (hm : 2 ≤ m) (hx : 1 ≤ x) (h : 4 * m * x ^ 2 ≤ b) :
    m * x ≤ b ∧ m * x ^ 2 ≤ b ∧ 2 ≤ m * x ^ 2 ∧ 2 * m * x ^ 2 ≤ b
theorem final_arithJ {A C q M b P κ : ℝ} {m : ℕ} (hb : 2 ≤ b) (hA0 : 0 ≤ A) (hP0 : 0 ≤ P)
    (hκ : 2 / b ≤ κ) (hκ1 : κ ≤ 1)
    (hinv : |C - q| ≤ M * (1 / b ^ (m + 2))) (hA : M ≤ 2 * b * A)
    (hq1 : A * P * (1 - κ) ≤ q) (hq2 : q * (1 - κ / 2) ≤ A * P) (hP : 1 / b ^ m ≤ P) :
    |C - A * P| ≤ 2 * κ * (A * P)
theorem qmodJ_bounds {b m w₂ w₃ D N₁ M : ℕ} (hm : 2 ≤ m) (hmb : m ∣ b) (hb : 0 < b)
    (h2 : 2 * D ≤ w₂) (h3 : 2 * D ≤ w₃) (hD : 2 * m * (4 * D) ^ 2 ≤ b) :
    ((range M).filter (Cong b N₁)).card * Mcen b m * (1 - ((m * (4 * D) ^ 2 : ℕ) : ℝ) / b)
        ≤ qmodJ b m w₂ w₃ D N₁ M ∧
      qmodJ b m w₂ w₃ D N₁ M * (1 - ((m * (4 * D) ^ 2 : ℕ) : ℝ) / b / 2)
        ≤ ((range M).filter (Cong b N₁)).card * Mcen b m
theorem lower_arith {A C P κ c s : ℝ} (hA0 : 0 ≤ A) (hP0 : 0 ≤ P) (hκ : κ ≤ 1 / 4)
    (h : |C - A * P| ≤ 2 * κ * (A * P)) (hP : c / s ≤ P) :
    A * (c / 2) / s ≤ C
theorem countP_digits_gen {b : ℕ} (hb : 2 ≤ b) (p : ℕ → Bool) (N : ℕ) :
    (Nat.digits b N).countP p
      = ∑ i ∈ range (Niceness.len b N), if p (digit b i N) then 1 else 0
-- mainJ_r, mainJ, mainJ_lower, theoremJ_A: §1.2
```

| name | proof | needs | |
|---|---|---|---|
| `side_aux`, `lower_arith`, `mainJ_r`, `mainJ`, `mainJ_lower` | **compiled with proofs** (Appendix B) | | done |
| `final_arithJ` | **compiled with proof** (`Proofs4`, Appendix B.4) | | done |
| `qmodJ_bounds` | J8 step 3: for each t, `mult_shift hm' hmb hb (Nedge … t) (sum_Nedge …) (side_aux …).1`; `Finset.sum_le_sum`, `Finset.sum_const`, `nsmul_eq_mul`; for the second part `1 - κ/2 ≤ 1 - E²/b` and non-negativity of the summands | | ★★ |
| `countP_digits_gen` | as `Conj10.countP_digits` (strong induction, `Nat.digits_def'`, `List.countP_cons`), with a helper `∑ i ∈ range (w+1), F (digit b i N) = F (N % b) + ∑ i ∈ range w, F (digit b i (N / b))` in place of `lowc_succ` | | ★★ |
| `theoremJ_A` | as `conj10_even` (§1.1): `I_structure`, `digitSumOK_iff`, `card_filter_shift`; for n = N₁ + t: `word b 2 3 n = digits (n²) ++ digits (n³)` (`List.countP_append`), `countP_digits_gen` twice with the lengths w₂, w₃, which is `Ncnt … c` (unfold `blkc`, `blk`; `decide_eq_true_eq`); then `mainJ_lower` with `S` | | ★★ |

## 7. Milestones

One leg ≈ 300–500 proved lines; the legs of `conj10` took 10–40 minutes. Two builders at a time on eventeo.

**S0, the skeleton** (one short leg). Create `~/research/leanc/ladder/` (§2.1: copy `scratch-l`'s `lakefile.toml`,
`lake-manifest.json`, `lean-toolchain`, `.lake/packages` layout; change the names). Split `scratch-l/ScratchL/Defs.lean`,
`Defs2.lean`, `Extra.lean` into the ten modules of §2.2 (every definition and statement of §1 and §6, `sorry` for the
unproved ones), and put in the proofs that exist (in `Proofs*.lean` the names carry a prime, and `ee_zero₀`,
`ee_zero₁` are private helpers for `ee 0 = 1`; drop the primes, the proofs replace the `sorry` statements):

| scratch file | proved there | goes to |
|---|---|---|
| `Defs.lean` | `main10_even`, `conj10_even`; `compareL`, `chi_compareL` | `Even`; `CompareL` |
| `Defs2.lean` | `expo3`, `arcsJ`; `side_aux`, `lower_arith`, `mainJ_r`, `mainJ`, `mainJ_lower` | `Transfer3`; `MainJ` |
| `Proofs.lean` | `transfer_top3`; `bpow_ps_le`, `G_pow_arcs`; `pair_ge`, `prod_sq_ge`, `central_mult_sq` | `Transfer3`; `ParamsJ`; `Multi` |
| `Proofs2.lean` | `lf_bfun_eq`, `tau_two_thirds`, `rho_scalar`, `norm_phiB_le_rho`, `one_sub_pow_le`, `rhoJ_pow` | `Blocks` |
| `Proofs3.lean` | `GJ_facts`; `Mcen_pos`, `mult_ratio`, `mult_shift` | `ParamsJ`; `Multi` |
| `Proofs4.lean` | `lf_zero`, `lf_add_int`, `norm_lf_le_one`, `norm_lmean_le_one`, `norm_lmean_phi_le_one`, `norm_lf_sub_lmean_le`, `norm_lf_sub_le`; `Mcen_sq_lower`, `Mcen_lower`, `Mcen_ge_pow`; `final_arithJ` | `Loc`; `Multi`; `MainJ` |
| `Proofs5.lean` | `ee_pow_nat'`, `blk_lt`, `code_succ`, `code_lt`, `code_inj`, `code_add`, `pdig_bfun_vchar`, `lmean_pow_vchar`; `lmean_bfun` | `CountJ`; `Blocks` |

So after S0 the modules `Loc`, `Transfer3`, `Multi` are complete, and about 1,100 lines of the package exist.
`Check.lean` with `#print axioms` of `conj10_even`, `main10_even`, `mainJ`, `mainJ_lower`, `theoremJ_A`. Done when
`lake build` exits 0 and the statement texts agree with §1 and §6.

| milestone | what remains to prove | lines | depends on (statements only) | risk |
|---|---|---|---|---|
| **M1 (L1 complete)** | `Even`: the 15 parameter lemmas of §6.1 | 300 | `Conj10` | ★★ |
| M2 | `ExpandL` (4 lemmas); `Blocks`: `sum_range_mul_div`, `phi_eq_blk`, the two norm bounds, `norm_phiB_le_g`, `sum_gJ_le`, `loc_blk` | 260 | core, `Conj10.Expand` | ★★ |
| M3 | `CompareL`: the eight copies of §6.4 | 400 | `Loc`, `ExpandL` | ★★★ (long, mechanical) |
| M5 | `CountJ`: `sum_blk_ind`, `sum_Nedge`, `Nedge_le`, `Ncnt_le`, `chiL_coeffJ`, `chiML_coeffJ`, `qcoef_bal`, `card_bal`, `inversionJ` | 220 | `ExpandL`, `Blocks` | ★★★ (`chiML_coeffJ`, `qcoef_bal`) |
| M6 | `ParamsJ`: `paramJ_le`, `sideJ`, `TJ_strictMono`, `hsmall_termJ`, `hypJ`, `etaL_leJ`, `eaddJ` | 380 | `CompareL`, `Blocks` | ★★★ (the riskiest) |
| M7 | `MainJ`: `qmodJ_bounds`, `countP_digits_gen`, `theoremJ_A`; `Check` | 110 | all | ★★ |

(There is no M4: `Multi` and the hard part of `Blocks` are already proved.) Total to prove ≈ 1,670 lines.

**Order.** Round 1: **M1 ∥ M6** (L1 is the first deliverable; `ParamsJ` is the riskiest group of L2 and needs only
statements). Round 2: M2 ∥ M5. Round 3: M3 ∥ M7, then the audit (as `LEANC/BRIEF-AUDIT.md`). After M1 the package
already proves L1 (`#print axioms Ladder.conj10_even` shows the three standard axioms only); nothing of M2–M7 can
disturb it (`Even` imports only `Conj10`).

**Estimate.** S0 + 6 legs + audit; with two builders three rounds.

**Definition of done.** L1: `conj10_even` and `main10_even` proved, axioms checked. L2: `mainJ`, `mainJ_lower`,
`theoremJ_A` proved, axioms checked; `NOTES.md` in the package with every statement's final form; the mirror on
ivory. If M5's `qcoef_bal` stalls, the fallback of §6.7 still gives `mainJ_lower` and `theoremJ_A` (the headline),
and the two-sided `mainJ` is reported as open.

## 8. Risks and open choices

**Risks, most serious first.**

- R1. **`ParamsJ`** (`paramJ_le`, `sideJ`, `hsmall_termJ`, `hypJ`, `etaL_leJ`, `eaddJ`): about 400 lines of
  inequalities between natural numbers with exponents that are polynomials in (m, r, L). `conj10`'s `Params` had
  numerals only. Mitigations: the two hard steps (J5.1, J5.2) are already proved; every bound is reduced to "≤ a small
  power of G" (J5.4 (c)) so that each is a product of at most three monotone steps; [Lc §8] confirms every
  inequality with room; the arithmetic lemmas must be proved in clean contexts (Appendix A, 1). If the general r
  is a burden, fix r = 446 (O3).
- R2. **`CountJ`**: `chiML_coeffJ` and `qcoef_bal` handle a double sum over t and over `piAntidiag`, regrouped by the
  code. The parts that depend on the Mathlib API (the multinomial theorem at the characters, the code lemmas, the
  product over digits) are already proved (`Proofs5`); what remains is the regrouping
  (`Finset.sum_fiberwise_of_maps_to'`, `Finset.sum_eq_single`, `Finset.mem_piAntidiag`). Fallback for the headline
  in §6.7.
- R3. **`CompareL`** is a 400-line copy of proved code with systematic replacements; the risk is length, and the
  constant 3π and the two different arcs threading through `mid_boundL`, `level_massL`, `big_sumL`.
- R4. **L1's `Even`** has no mathematical risk, but all fifteen parameter lemmas are still to be written (copies of
  `Conj10.Params` with `hB`); `DE_facts` (iv) needs the square of L against 2^L.
- R5. What was **not** proved in Lean by the designer: every lemma still marked ★–★★★ in §6 (all of `Even`'s
  parameters, `ExpandL`, the copies in `CompareL`, seven easy lemmas of `Blocks`, nine of `CountJ`, seven of
  `ParamsJ`, three of `MainJ`). Their statements type-check, each was re-derived on paper (§4) and checked
  numerically where a number is involved; a statement may still need a small repair of form (an extra hypothesis
  such as `0 < b`: `mult_shift` needed one).

**Open choices for the director.**

- O1. **L1 twice?** `Even` proves L1 with c = 1/8, B = 2^80000 in one leg. L2 at m = 2 proves it again with
  **c = 1/4 and B = 2^18774** (`mainJ_lower` at m = 2 gives |A|/(4√b); the hypothesis (2(L+5))^447 ≤ b holds for
  b ≥ 2^18774 by `crude_threshold` at g = 447, [Lc §9]; the least power of two is 2^6065). Recommended: keep `Even`
  (first deliverable, independent of the rest) and add the corollary `conj10_even'` from `theoremJ_A` at m = 2 at
  the end (≈ 40 lines: `Bal` at m = 2 ⟺ `lowHalfCount = b/2`).
- O2. **A further factor 2 in the range of j** (not designed). Σ_a g(a) = m(ln B + 4) ignores the factor ψ_v of
  J1: |φ_f(t)| = |φ^{(B)}(t)|·|ψ_v(t)|, and Σ over a period of the block phases of sup|ψ_v|² is O(1) (Parseval and a
  large-sieve inequality), so an envelope depending on v with Σ_a g_v(a) ≤ C√m(ln b + 4) exists; `Loc` already
  allows the envelope to depend on f. It would turn G^447 ≤ b into (C√m(L+5))^447 ≤ b, i.e. j ≲ 2k/447. Cost: a
  proof of the large-sieve step in Lean (≈ 200–300 lines, an infinite series or an integral), and μφ^{(b)} needs
  the same envelope. Beyond that the method stops: E₁ = 446 is fixed by `invTwo`'s 2e + f = 400 for h₂.
- O3. **r.** `mainJ_r` is stated for 1 ≤ r ≤ 446 (hypothesis G^{446(r+1)} ≤ b^r); only r = 446 is needed for the
  headline. Fixing r = 446 throughout `ParamsJ` makes `tauJ`, `K1J` numerals times (m + 4) and may simplify the
  arithmetic; the statements of §6.9 then lose `hr1`, `hr`.
- O4. **b = 2ᵏ.** With `Conj10.stabIndex_two_pow` instead of `stabIndex_log`, D = 4K₁ (no factor L + 1) and the
  relative error becomes O(m³/b); a variant `mainJ_two_pow` would cost ≈ 100 lines in `ParamsJ`/`MainJ`. Not planned.
- O5. **Off-centre targets** (C10J (ii), the local limit theorem for the vector). `inversionJ`'s proof gives
  |#{N = s} − q(s)| ≤ M·b^{−(m+2)} for every s with Σ_c s_c = b once `qmodJ` carries the target; the comparison of
  q(s) with the multinomial P_b(s) off the centre (C10J Lemmas 8.1′, 8.3′) is not designed.
- O6. **m ∤ b and odd b.** The blocks are unequal when m ∤ b (the model is a multinomial with unequal
  probabilities, and J1's factorisation fails); for odd b his `A b` is another residue class. Neither is covered.
- O7. **L3**: §9.

**What would change the architecture.** A two-coefficient inverse theorem with a smaller 2e + f changes four
numerals in `arcsJ`, the number 446 in `G_pow_arcs` and the constants 84, 232 in `K1J`, `K2J`; nothing else.
A v-dependent envelope (O2) changes `Blocks` only.

## 9. L3 (Theorem S): what it would cost; left out

**The statement the machinery gives.** For even b with (2(L+5))^447 ≤ b and `Setup b w₂ w₃ N₁ M`, with
Σ(n) := `dsum b w₂ (n²) + dsum b w₃ (n³)` and s₀ := b(b−1)/2:
#{t ∈ A : Σ(n_t) = s₀} = |A|·(b−1)·U_b(s₀)·(1 + ϑ), |ϑ| ≤ C·D/√b with D = `DJ b 2 446` and C ≈ 6·10⁵
(U = core `U b N x`, the law of a sum of N uniform digits). Theorem S has |ϑ| ≤ 1.2·10⁷/b; the weaker error comes
from `DigitSumCrude.U_flat` (relative flatness 292032·D′/√N over D′ edge digits), the only flatness lemma for U in
Lean; the written O(1/b) needs Lemma U of C10S (a Gaussian local limit theorem with explicit error: ζ(2j) series,
Gaussian integrals), which is not formalised anywhere.

**What exists.** (1) The comparison: `chi_compareL` with f(d) = e(θd), |θ| ≤ 1/(2(b−1)). Its `Loc` instance is
immediate from the core: `local_transform` (φ_f(t) = `phi b (t − θ)`), `norm_phi_le_env` at the centres θ and 0
(envelope max of the two, sum ≤ 2(ln b + 4) ≤ `GJ b 2`), and `tau_ineq` with `norm_phi_le_rho` (ρ = 24/25 ≤
`rhoJ 2`; `Loc` is monotone in ρ). **`arcsJ`, `hypJ`, `eaddJ` at m = 2 apply unchanged** and give
|χ − χ_mod| ≤ M·b⁻⁴ on the window. (2) The lattice: core `dsum_modEq` gives Σ(n) ≡ n² + n³ ≡ 0 (mod b − 1) on A.
(3) The law of the middle digits: core `U_char`, `U_conv`, `sum_U`. (4) Flatness: `U_flat`, and the pattern of
the core's `core_B`.

**What is new** (≈ 550 lines, one module `SumS`; one leg, ★★★): the `Loc` instance (70); the two coefficient
expansions of χ and χ_mod in e(θv), v ≤ b(b−1) (100); **the inversion from the window** (200): with n := b² − 1 and
R := b + 1, for s ≡ 0 (mod b − 1) the function κ ↦ χ(κ/n)e(−κs/n) has period R, so
#{Σ = s} = (1/R)Σ_{κ} χ(κ/n)e(−κs/n) over one centred system of residues modulo R (all |κ/n| ≤ 1/(2(b−1))), while
(b−1)·Σ_{t∈A} U_{N′}(s − Σ^edge_t) = (1/R)Σ_{k<n} χ_mod(k/n)e(−ks/n), and the k outside the window contribute at
most (b−1)|A|ρ^{N′} because |μ(θ)| ≤ 24/25 there (C10S (8.1) in discrete form); the main term by `U_flat` as in
`core_B` (130); the end (50). This outline was **not** checked numerically or in Lean; the centred residue system
and the periodicity are the delicate points.

**Verdict.** Not a short corollary of L1 and L2; a leg of its own with a weaker error term than the written
theorem. Left out of the milestones; if wanted, it goes after M7 as M8 and needs its own short design pass
(the discrete window inversion written out and checked).

## Appendix A. Pitfalls met in the scratch package (to add to `LEAN610/conj10/NOTES.md`'s list)

1. **Contexts that contain `hG`.** `nlinarith` (and once `linarith`) hit `maximum recursion depth` when
   `hG : GJ b m ^ (446 * (r + 1)) ≤ b ^ r` (or any hypothesis with such an exponent) was in the context, even for a
   goal that has nothing to do with it. Prove every small arithmetic fact in a lemma of its own with only the
   needed hypotheses (`side_aux`, `lower_arith`), or `clear` the large hypotheses first.
2. `ring` does not expand `(x * (x + y)) ^ k` for a variable k (it expands the base and gives up): rewrite the
   base as a product first and use `mul_pow` (`hbase` in `central_mult_sq`). Exponents that are polynomials in
   variables (`m ^ (2 * ((k+1) * (B+1)))`) are fine.
3. `omega` treats `2 * m * x ^ 2` and `m * x ^ 2` as unrelated atoms: supply `2 * m * x ^ 2 = 2 * (m * x ^ 2)` by
   `ring` first.
4. `Finset.prod_le_prod'` is deprecated in this Mathlib: `Finset.prod_le_prod` is now the ordered-monoid lemma
   (use it in ℕ), `Finset.prod_le_prod₀` the one with zero (ℝ, as in `conj10`).
5. `rw [← pow_mul]` closes `a ^ (446 * (446 + 1)) = (a ^ 447) ^ 446` by itself (the exponents are evaluated by
   `rfl`); a following `norm_num` fails with "no goals".
6. `2 ^ 80000 ≤ b` in a statement is harmless (a linter note about the exponent, as in `conj10_holds`); never
   let `norm_num`/`simp` evaluate it: use `Nat.pow_le_pow_right` and transitivity. Likewise write `2 ^ (446 * 3)`,
   not `2 ^ 1338`, where a product structure is wanted.
7. `expo3` is proved by `refine ⟨?_, ?_, ?_, ?_⟩ <;> decide`.
8. The instance `DecidablePred (Bal b m w₂ w₃ N₁)` is found by `inferInstanceAs (Decidable (∀ c < m, _))`.
9. `DigitSum.U_flat` (L3) is in `DigitSumCrude.Flat`, which `Conj10` does not import.
10. From `conj10`'s notes, still valid: `congr 1` on `(b:ℂ)⁻¹ * ∑ …` can time out (use `Finset.sum_congr rfl`);
    `if_pos`/`if_neg` are deprecated (`simp only [h, ↓reduceIte]`); powers of two above 2^256 are not evaluated by
    `ring`/`norm_num` (prove the identity for a variable base).
11. `congr 1` between two sums of the form `X * S + ∑ …` timed out at `whnf` (`lf_bfun_eq`, first attempt): state
    the equality of the differing summands as a `have` and `rw` it.
12. After `push_cast; field_simp` the arguments of `ee` on the two sides were reordered differently and the goal
    did not close: keep the sums opaque (`have e : ((m * B : ℕ) : ℂ)⁻¹ = (m : ℂ)⁻¹ * (B : ℂ)⁻¹`, `rw [e]; ring`).
13. `rw [← mul_pow]; congr 1; field_simp` leaves `x - y = x + -y`: finish with `ring`.
14. `obtain ⟨B, rfl⟩ := hmb` turns `b / m` into `m * B / m`: rewrite with
    `Nat.mul_div_cancel_left B hm` in the goal and in every hypothesis that mentions it.

## Appendix B. Proofs compiled in the scratch package

All of this compiles in `scratch-l` (`logs/full-04.log`; `#print axioms` of 19 of the proved lemmas shows
`propext`, `Classical.choice`, `Quot.sound` only, `logs/axioms-02.log`). In `Proofs*.lean` the
lemmas carry a prime because the unprimed names are `sorry` statements in `Defs2.lean`/`Extra.lean`; in the package
they have no prime. `compareL`,
`chi_compareL` and `conj10_even` are in `ScratchL/Defs.lean`; they are `Conj10.compare10`, `Conj10.chi_compare`,
`Conj10.conj10_holds` with the replacements of §6.4 resp. §1.1 and are not repeated here.

### B.1 L1 (`ScratchL/Defs.lean`)

```lean
/-- **L1 in convenient terms** -/
theorem main10_even {b w₂ w₃ N₁ M : ℕ} (hB : 2 ^ 80000 ≤ b) (he : 2 ∣ b)
    (S : Setup b w₂ w₃ N₁ M) :
    (((range M).filter (Cong b N₁)).card : ℝ) / (8 * Real.sqrt b)
      ≤ (((range M).filter (fun t => Cong b N₁ t ∧ Scnt b w₂ w₃ N₁ t = b / 2)).card : ℝ) := by
  have hb' := b_geE hB
  have hbR : (256 : ℝ) ≤ b := by
    have : (256 : ℕ) ≤ b := by omega
    exact_mod_cast this
  have H := hyp10E hB he S.hw2 S.hw3
  have hE := eadd10E hB S.hw S.hw2 S.hw3
  have h4D : 4 * DE b ≤ b := by have := H.hw2; have := H.hw3; have := S.hw; omega
  have hcmp : ∀ θ : ℝ, ‖chi10 b w₂ w₃ N₁ M θ - chiM10 b w₂ w₃ (DE b) N₁ M θ‖
      ≤ M * (1 / (b : ℝ) ^ 2) :=
    fun θ => (chi_compare invTwo H S θ).trans (mul_le_mul_of_nonneg_left hE (Nat.cast_nonneg _))
  have hinv := inversion10 S.hw h4D _ hcmp (b / 2) (Nat.div_le_self _ _)
  have hq := qmod_lowerE (w₂ := w₂) (w₃ := w₃) (N₁ := N₁) (M := M) hB he
  have hA := card_cong_lower (by omega : 64 ≤ b) S
  exact final_arith hbR (Nat.cast_nonneg _) hinv hq hA
```

### B.2 The asymmetric arcs, the L¹ condition, the central multinomial (`ScratchL/Proofs.lean`, `Defs2.lean`)

```lean
theorem expo3 : expA 3 = 31 ∧ expE 3 = 10 ∧ expC 3 = 74 ∧ expF 3 = 26 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> decide


theorem arcsJ {b w₂ w₃ N₁ M : ℕ} (hb : 2 ≤ b) (S : Setup b w₂ w₃ N₁ M) :
    Arcs b w₂ w₃ N₁ M (QT b 257 84 1) (VT b (707 + 2) 232 2) (QT b 31 10 1) (VT b 73 26 2) := by
  have hb0 : 0 < b := by omega
  refine ⟨fun T hT => ?_, fun T hT => ?_, fun T j h hT hZ => ?_⟩
  · exact Nat.mul_pos (Nat.mul_pos (pow_pos two_pos _) (pow_pos hb0 _)) (pow_pos hT _)
  · exact Nat.mul_pos (Nat.mul_pos (pow_pos two_pos _) (pow_pos hb0 _)) (pow_pos hT _)
  · exact ⟨(transfer10 invTwo hb S hT hZ).1, transfer_top3 hb S hT hZ⟩

/-- the arc of `h₃` from the top coefficient alone (`WeylTop.invTop 3`) -/
theorem transfer_top3' {b w₂ w₃ N₁ M T j : ℕ} {h : ℕ × ℕ} (hb : 2 ≤ b)
    (S : Setup b w₂ w₃ N₁ M) (hT : 1 ≤ T)
    (hZ : 1 / (T : ℝ) ≤ ‖Z10 b w₂ w₃ N₁ M j h‖) :
    InArc b w₃ (QT b 31 10 1 T) (VT b 73 26 2 T) h.2 := by
  have hM := S.hM
  have hMpos : (0 : ℝ) < M := by exact_mod_cast hM
  have hTpos : (0 : ℝ) < T := by exact_mod_cast hT
  have hbpos : (0 : ℝ) < b := by exact_mod_cast (by omega : 0 < b)
  obtain ⟨γ, hγ3, hγ2, hw⟩ := Z10_eq_weyl hb w₂ w₃ N₁ M j h
  have hnorm : 1 / (T : ℝ) * M ≤ ‖weyl 3 γ M‖ := by
    rw [hw, norm_mul, Complex.norm_natCast, mul_comm]
    exact mul_le_mul_of_nonneg_left hZ hMpos.le
  obtain ⟨Q, hQ1, hQle, hd3⟩ := invTop 3 (by norm_num) γ M hM (1 / (T : ℝ))
    (one_div_pos.2 hTpos) (by rw [div_le_one hTpos]; exact_mod_cast hT) hnorm
  rw [expo3.1, expo3.2.1] at hQle
  rw [expo3.2.2.1, expo3.2.2.2] at hd3
  rw [one_div, inv_inv] at hQle hd3
  set x : ℝ := (M : ℝ)⁻¹ with hx
  have hxM : x * M = 1 := inv_mul_cancel₀ hMpos.ne'
  have hQT : Q * b ≤ QT b 31 10 1 T := by
    have h' : ((Q * b : ℕ) : ℝ) ≤ ((QT b 31 10 1 T : ℕ) : ℝ) := by
      calc ((Q * b : ℕ) : ℝ) = (Q : ℝ) * b := by push_cast; ring
        _ ≤ 2 ^ 31 * (T : ℝ) ^ 10 * b := mul_le_mul_of_nonneg_right hQle hbpos.le
        _ = ((QT b 31 10 1 T : ℕ) : ℝ) := by unfold QT; push_cast; ring
    exact_mod_cast h'
  have hV : ((VT b 73 26 2 T : ℕ) : ℝ) = 2 ^ 74 * (T : ℝ) ^ 26 * (b : ℝ) ^ 2 := by
    unfold VT; push_cast; ring
  rw [hγ3] at hd3
  refine inArc_mono hQT (arc_of_dist hb hQ1 (2 ^ 74 * (T : ℝ) ^ 26 * x ^ 3) hd3 ?_)
  rw [le_div_iff₀ (pow_pos hbpos _), hV]
  have hs3 : (b : ℝ) ^ w₃ ≤ (b : ℝ) ^ 2 * (M : ℝ) ^ 3 := by exact_mod_cast S.s3
  have hx0 : 0 ≤ x := by positivity
  calc 2 ^ 74 * (T : ℝ) ^ 26 * x ^ 3 * (b : ℝ) ^ w₃
      ≤ 2 ^ 74 * (T : ℝ) ^ 26 * x ^ 3 * ((b : ℝ) ^ 2 * (M : ℝ) ^ 3) := by gcongr
    _ = 2 ^ 74 * (T : ℝ) ^ 26 * (b : ℝ) ^ 2 * (x * M) ^ 3 := by ring
    _ = 2 ^ 74 * (T : ℝ) ^ 26 * (b : ℝ) ^ 2 := by rw [hxM]; ring

/-- the core's `G_pow_le` before the roots are taken (its proof, first half) -/
theorem bpow_ps_le' {b a e c f a' κ₀ T' : ℕ} (hb : 2 ≤ b) (hab : 2 ^ (2 * a + c + 4) ≤ b)
    (hT' : 1 ≤ T') :
    b ^ (pT b a e a' T' + sT b c f κ₀ T' - (2 * a' + κ₀ + 3)) ≤ T' ^ (2 * e + f) := by
  set p := pT b a e a' T' with hpdef
  set s := sT b c f κ₀ T' with hsdef
  set n := p + s - (2 * a' + κ₀ + 3) with hn
  rcases Nat.eq_zero_or_pos n with h0 | hpos
  · rw [h0, pow_zero]; exact Nat.one_le_pow _ _ hT'
  have hb1 : 1 < b := by omega
  have hQ : 1 ≤ QT b a e a' T' :=
    Nat.mul_pos (Nat.mul_pos (pow_pos two_pos _) (pow_pos (by omega) _)) (pow_pos hT' _)
  have hV : 1 ≤ VT b c f κ₀ T' :=
    Nat.mul_pos (Nat.mul_pos (pow_pos two_pos _) (pow_pos (by omega) _)) (pow_pos hT' _)
  have hp' : b ^ (p - 1) < 2 * QT b a e a' T' ^ 2 := by
    have h2 : 1 < 2 * QT b a e a' T' ^ 2 := by
      have := Nat.one_le_pow 2 _ hQ; omega
    have := Nat.pow_pred_clog_lt_self b h2
    rw [Nat.pred_eq_sub_one] at this; exact this
  have hs' : b ^ (s - 1) < 2 * VT b c f κ₀ T' + 1 := by
    have := Nat.pow_pred_clog_lt_self b (by omega : 1 < 2 * VT b c f κ₀ T' + 1)
    rw [Nat.pred_eq_sub_one] at this; exact this
  have hmul : b ^ (p - 1) * b ^ (s - 1)
      < (2 * QT b a e a' T' ^ 2) * (2 * VT b c f κ₀ T' + 1) := Nat.mul_lt_mul'' hp' hs'
  have h8 : (2 * QT b a e a' T' ^ 2) * (2 * VT b c f κ₀ T' + 1)
      ≤ 2 ^ (2 * a + c + 4) * b ^ (2 * a' + κ₀) * T' ^ (2 * e + f) := by
    have := Nat.mul_le_mul_left (2 * QT b a e a' T' ^ 2)
      (show 2 * VT b c f κ₀ T' + 1 ≤ 4 * VT b c f κ₀ T' by omega)
    refine this.trans (le_of_eq ?_)
    unfold QT VT; ring
  have h9 : 2 ^ (2 * a + c + 4) * b ^ (2 * a' + κ₀) * T' ^ (2 * e + f)
      ≤ b ^ (2 * a' + κ₀ + 1) * T' ^ (2 * e + f) := by
    calc 2 ^ (2 * a + c + 4) * b ^ (2 * a' + κ₀) * T' ^ (2 * e + f)
        ≤ b * b ^ (2 * a' + κ₀) * T' ^ (2 * e + f) := by gcongr
      _ = _ := by ring
  have hexp : b ^ (n + (2 * a' + κ₀ + 1)) ≤ b ^ (p - 1) * b ^ (s - 1) := by
    rw [← pow_add]; exact Nat.pow_le_pow_right (by omega) (by omega)
  have hbn : b ^ n < T' ^ (2 * e + f) := by
    have h := lt_of_le_of_lt hexp (lt_of_lt_of_le hmul (h8.trans h9))
    have h' : b ^ (2 * a' + κ₀ + 1) * b ^ n < b ^ (2 * a' + κ₀ + 1) * T' ^ (2 * e + f) := by
      rw [← pow_add, Nat.add_comm (2 * a' + κ₀ + 1) n]; exact h
    exact Nat.lt_of_mul_lt_mul_left h'
  exact hbn.le

/-- the L¹ condition in natural numbers, for the two arcs together -/
theorem G_pow_arcs' {b Gn r X : ℕ} (hb : 2 ≤ b) (h2 : 2 ^ 1227 ≤ b)
    (hG : Gn ^ (446 * (r + 1)) ≤ b ^ r) (hX : 1 ≤ X) :
    Gn ^ ((pT b 257 84 1 (X ^ (r + 1)) + sT b (707 + 2) 232 2 (X ^ (r + 1)) - 7)
        + (pT b 31 10 1 (X ^ (r + 1)) + sT b 73 26 2 (X ^ (r + 1)) - 7)) ≤ X ^ r := by
  have hT : 1 ≤ X ^ (r + 1) := Nat.one_le_pow _ _ hX
  have h139 : 2 ^ (2 * 31 + 73 + 4) ≤ b :=
    (Nat.pow_le_pow_right (by norm_num) (by norm_num)).trans h2
  have e2 : b ^ (pT b 257 84 1 (X ^ (r + 1)) + sT b (707 + 2) 232 2 (X ^ (r + 1)) - 7)
      ≤ (X ^ (r + 1)) ^ 400 :=
    bpow_ps_le' (a := 257) (e := 84) (c := 707 + 2) (f := 232) (a' := 1) (κ₀ := 2) hb h2 hT
  have e3 : b ^ (pT b 31 10 1 (X ^ (r + 1)) + sT b 73 26 2 (X ^ (r + 1)) - 7)
      ≤ (X ^ (r + 1)) ^ 46 :=
    bpow_ps_le' (a := 31) (e := 10) (c := 73) (f := 26) (a' := 1) (κ₀ := 2) hb h139 hT
  generalize pT b 257 84 1 (X ^ (r + 1)) + sT b (707 + 2) 232 2 (X ^ (r + 1)) - 7 = n₂ at e2 ⊢
  generalize pT b 31 10 1 (X ^ (r + 1)) + sT b 73 26 2 (X ^ (r + 1)) - 7 = n₃ at e3 ⊢
  have hmul : b ^ (n₂ + n₃) ≤ (X ^ (r + 1)) ^ 446 := by
    calc b ^ (n₂ + n₃) = b ^ n₂ * b ^ n₃ := pow_add _ _ _
      _ ≤ (X ^ (r + 1)) ^ 400 * (X ^ (r + 1)) ^ 46 := Nat.mul_le_mul e2 e3
      _ = (X ^ (r + 1)) ^ 446 := by rw [← pow_add]
  have key : (Gn ^ (n₂ + n₃)) ^ (446 * (r + 1)) ≤ (X ^ r) ^ (446 * (r + 1)) := by
    calc (Gn ^ (n₂ + n₃)) ^ (446 * (r + 1)) = (Gn ^ (446 * (r + 1))) ^ (n₂ + n₃) := by
          rw [← pow_mul, ← pow_mul, mul_comm]
      _ ≤ (b ^ r) ^ (n₂ + n₃) := Nat.pow_le_pow_left hG _
      _ = (b ^ (n₂ + n₃)) ^ r := by rw [← pow_mul, ← pow_mul, mul_comm]
      _ ≤ ((X ^ (r + 1)) ^ 446) ^ r := Nat.pow_le_pow_left hmul _
      _ = (X ^ r) ^ (446 * (r + 1)) := by
          rw [← pow_mul, ← pow_mul, ← pow_mul]; congr 1; ring
  exact (Nat.pow_le_pow_iff_left (by positivity)).1 key

/-! ## the central multinomial coefficient without Stirling -/

theorem pair_ge (a m i : ℕ) (hi : i + 1 < m) :
    a * (a + m) ≤ (a + 1 + i) * (a + 1 + (m - 1 - 1 - i)) := by
  obtain ⟨k, rfl⟩ : ∃ k, m = i + 2 + k := ⟨m - i - 2, by omega⟩
  have : i + 2 + k - 1 - 1 - i = k := by omega
  rw [this]; nlinarith

theorem prod_sq_ge (a m : ℕ) :
    (a * (a + m)) ^ (m - 1) ≤ (∏ i ∈ range (m - 1), (a + 1 + i)) ^ 2 := by
  have hrefl : ∏ i ∈ range (m - 1), (a + 1 + (m - 1 - 1 - i)) = ∏ i ∈ range (m - 1), (a + 1 + i) :=
    Finset.prod_range_reflect (fun i => a + 1 + i) (m - 1)
  rw [sq]
  nth_rewrite 2 [← hrefl]
  rw [← Finset.prod_mul_distrib]
  calc (a * (a + m)) ^ (m - 1) = ∏ _i ∈ range (m - 1), a * (a + m) := by simp
    _ ≤ ∏ i ∈ range (m - 1), (a + 1 + i) * (a + 1 + (m - 1 - 1 - i)) :=
        Finset.prod_le_prod' fun i hi =>
          pair_ge a m i (by have := Finset.mem_range.1 hi; omega)

/-- `P(B)²·B^(m−1)` is nondecreasing in `B`, where `P(B) = (mB)!/(B!^m m^(mB))` -/
theorem central_mult_sq' (m B : ℕ) (hm : 1 ≤ m) (hB : 1 ≤ B) :
    m.factorial ^ 2 * B.factorial ^ (2 * m) * m ^ (2 * (m * B))
      ≤ (m * B).factorial ^ 2 * B ^ (m - 1) * m ^ (2 * m) := by
  obtain ⟨k, rfl⟩ : ∃ k, m = k + 1 := ⟨m - 1, by omega⟩
  simp only [Nat.add_sub_cancel]
  induction B, hB using Nat.le_induction with
  | base => simp
  | succ B hB ih =>
    have hfac : ((k + 1) * (B + 1)).factorial
        = ((k + 1) * B).factorial *
          ((∏ i ∈ range k, ((k + 1) * B + 1 + i)) * ((k + 1) * B + (k + 1))) := by
      have h1 := Nat.factorial_mul_ascFactorial ((k + 1) * B) (k + 1)
      rw [Nat.ascFactorial_eq_prod_range, Finset.prod_range_succ] at h1
      rw [show (k + 1) * (B + 1) = (k + 1) * B + (k + 1) by ring, ← h1,
        show (k + 1) * B + 1 + k = (k + 1) * B + (k + 1) by ring]
    have hP := prod_sq_ge ((k + 1) * B) (k + 1)
    simp only [Nat.add_sub_cancel] at hP
    have hbase : ((k + 1) * B * ((k + 1) * B + (k + 1))) ^ k
        = (k + 1) ^ (2 * k) * B ^ k * (B + 1) ^ k := by
      rw [show (k + 1) * B * ((k + 1) * B + (k + 1)) = (k + 1) ^ 2 * B * (B + 1) by ring,
        mul_pow, mul_pow, ← pow_mul]
    have key : (k + 1).factorial ^ 2 * ((B + 1) ^ (2 * (k + 1)) * B.factorial ^ (2 * (k + 1)))
          * (k + 1) ^ (2 * ((k + 1) * (B + 1)))
        = ((k + 1).factorial ^ 2 * B.factorial ^ (2 * (k + 1)) * (k + 1) ^ (2 * ((k + 1) * B)))
          * ((B + 1) ^ (2 * (k + 1)) * (k + 1) ^ (2 * (k + 1))) := by ring
    have key2 : (((k + 1) * B).factorial ^ 2 * B ^ k * (k + 1) ^ (2 * (k + 1)))
          * ((B + 1) ^ (2 * (k + 1)) * (k + 1) ^ (2 * (k + 1)))
        = ((k + 1) * B).factorial ^ 2 * ((k + 1) * B * ((k + 1) * B + (k + 1))) ^ k
          * ((k + 1) * B + (k + 1)) ^ 2 * (B + 1) ^ k * (k + 1) ^ (2 * (k + 1)) := by
      rw [hbase]; ring
    rw [hfac, Nat.factorial_succ B, mul_pow, key]
    calc _ ≤ (((k + 1) * B).factorial ^ 2 * B ^ k * (k + 1) ^ (2 * (k + 1)))
          * ((B + 1) ^ (2 * (k + 1)) * (k + 1) ^ (2 * (k + 1))) := Nat.mul_le_mul_right _ ih
      _ = _ := key2
      _ ≤ ((k + 1) * B).factorial ^ 2 * (∏ i ∈ range k, ((k + 1) * B + 1 + i)) ^ 2
          * ((k + 1) * B + (k + 1)) ^ 2 * (B + 1) ^ k * (k + 1) ^ (2 * (k + 1)) := by gcongr
      _ = _ := by ring
```

### B.3 Theorem J from its lemmas (`ScratchL/Defs2.lean`)

```lean
theorem side_aux {m x b : ℕ} (hm : 2 ≤ m) (hx : 1 ≤ x) (h : 4 * m * x ^ 2 ≤ b) :
    m * x ≤ b ∧ m * x ^ 2 ≤ b ∧ 2 ≤ m * x ^ 2 ∧ 2 * m * x ^ 2 ≤ b := by
  have h1 : x ≤ x ^ 2 := by nlinarith
  have h2 : m * x ≤ m * x ^ 2 := Nat.mul_le_mul_left m h1
  have h3 : 1 ≤ x ^ 2 := Nat.one_le_pow 2 x hx
  have h4 : m * 1 ≤ m * x ^ 2 := Nat.mul_le_mul_left m h3
  have h5 : 4 * m * x ^ 2 = 4 * (m * x ^ 2) := by ring
  have h6 : 2 * m * x ^ 2 = 2 * (m * x ^ 2) := by ring
  rw [h5] at h
  rw [h6]
  refine ⟨?_, ?_, ?_, ?_⟩ <;> omega

/-- **Theorem J in convenient terms** (two-sided), for the parameter `r` -/
theorem mainJ_r {b m r w₂ w₃ N₁ M : ℕ} (hm : 2 ≤ m) (hmb : m ∣ b) (hr1 : 1 ≤ r) (hr : r ≤ 446)
    (hG : GJ b m ^ (446 * (r + 1)) ≤ b ^ r) (S : Setup b w₂ w₃ N₁ M) :
    |(((range M).filter (fun t => Cong b N₁ t ∧ Bal b m w₂ w₃ N₁ t)).card : ℝ)
        - ((range M).filter (Cong b N₁)).card * Mcen b m|
      ≤ 2 * (((m * (4 * DJ b m r) ^ 2 : ℕ) : ℝ) / b)
          * (((range M).filter (Cong b N₁)).card * Mcen b m) := by
  obtain ⟨hb64, hB8, hm2, hside⟩ := sideJ hm hr1 hr hG
  have hb2 : 2 ≤ b := by omega
  have hb0 : 0 < b := by omega
  have hbR : (2 : ℝ) ≤ b := by exact_mod_cast hb2
  have H := hypJ hm hr1 hr hG S.hw2 S.hw3
  have hE := eaddJ hm hr1 hr hG S.hw S.hw2 S.hw3
  have hcmp : ∀ v : ℕ → ℂ, (∀ c, ‖v c‖ ≤ 1) →
      ‖chiL b w₂ w₃ N₁ M (bfun b m v) - chiML b w₂ w₃ (DJ b m r) N₁ M (bfun b m v)‖
        ≤ M * (1 / (b : ℝ) ^ (m + 2)) := fun v hv =>
    (chi_compareL (arcsJ hb2 S) (loc_blk hm hmb hB8 v hv) H S).trans
      (mul_le_mul_of_nonneg_left hE (Nat.cast_nonneg _))
  have hD1 : 1 ≤ 4 * DJ b m r := by
    have := H.hD; omega
  obtain ⟨hD4, hκle, hκ2, hside2⟩ := side_aux hm hD1 hside
  have hinv := inversionJ (by omega) hmb S.hw H.hw2 H.hw3 hD4 _ hcmp
  have hq := qmodJ_bounds (N₁ := N₁) (M := M) hm hmb hb0 H.hw2 H.hw3 hside2
  have hA := card_cong_lower hb64 S
  have hP := Mcen_ge_pow (by omega : 1 ≤ m) hmb hm2
  have hbpos : (0 : ℝ) < b := by exact_mod_cast hb0
  have hκ : (2 : ℝ) / b ≤ ((m * (4 * DJ b m r) ^ 2 : ℕ) : ℝ) / b := by
    have h2 : (2 : ℝ) ≤ ((m * (4 * DJ b m r) ^ 2 : ℕ) : ℝ) := by exact_mod_cast hκ2
    exact div_le_div_of_nonneg_right h2 hbpos.le
  have hκ1 : ((m * (4 * DJ b m r) ^ 2 : ℕ) : ℝ) / b ≤ 1 := by
    rw [div_le_one hbpos]
    exact_mod_cast hκle
  exact final_arithJ (m := m) hbR (Nat.cast_nonneg _) (Mcen_pos (by omega)).le hκ hκ1 hinv hA
    hq.1 hq.2 hP

/-- **Theorem J**: exact balance among `m` blocks, for `(m(⌊log₂ b⌋ + 5))^447 ≤ b` -/
theorem mainJ {b m w₂ w₃ N₁ M : ℕ} (hm : 2 ≤ m) (hmb : m ∣ b)
    (hG : GJ b m ^ 447 ≤ b) (S : Setup b w₂ w₃ N₁ M) :
    |(((range M).filter (fun t => Cong b N₁ t ∧ Bal b m w₂ w₃ N₁ t)).card : ℝ)
        - ((range M).filter (Cong b N₁)).card * Mcen b m|
      ≤ 2 * (((m * (4 * DJ b m 446) ^ 2 : ℕ) : ℝ) / b)
          * (((range M).filter (Cong b N₁)).card * Mcen b m) := by
  refine mainJ_r hm hmb (by norm_num) le_rfl ?_ S
  calc GJ b m ^ (446 * (446 + 1)) = (GJ b m ^ 447) ^ 446 := by rw [← pow_mul]
    _ ≤ b ^ 446 := Nat.pow_le_pow_left hG 446

/-- the last step of the headline in real numbers -/
theorem lower_arith {A C P κ c s : ℝ} (hA0 : 0 ≤ A) (hP0 : 0 ≤ P) (hκ : κ ≤ 1 / 4)
    (h : |C - A * P| ≤ 2 * κ * (A * P)) (hP : c / s ≤ P) :
    A * (c / 2) / s ≤ C := by
  have h1 := (abs_le.1 h).1
  have hAP : 0 ≤ A * P := mul_nonneg hA0 hP0
  have h2 : A * P / 2 ≤ C := by nlinarith
  have h3 : A * (c / 2) / s = A * (c / s) / 2 := by ring
  rw [h3]
  have h4 : A * (c / s) ≤ A * P := mul_le_mul_of_nonneg_left hP hA0
  linarith

/-- the headline: at least `c_m·|A_b|·b^(−(m−1)/2)` balanced roots, `c_m = m!/(2m^m)` -/
theorem mainJ_lower {b m w₂ w₃ N₁ M : ℕ} (hm : 2 ≤ m) (hmb : m ∣ b)
    (hG : GJ b m ^ 447 ≤ b) (S : Setup b w₂ w₃ N₁ M) :
    (((range M).filter (Cong b N₁)).card : ℝ) * ((m.factorial : ℝ) / (m : ℝ) ^ m / 2)
        / Real.sqrt ((b : ℝ) ^ (m - 1))
      ≤ (((range M).filter (fun t => Cong b N₁ t ∧ Bal b m w₂ w₃ N₁ t)).card : ℝ) := by
  have hG' : GJ b m ^ (446 * (446 + 1)) ≤ b ^ 446 := by
    calc GJ b m ^ (446 * (446 + 1)) = (GJ b m ^ 447) ^ 446 := by rw [← pow_mul]
      _ ≤ b ^ 446 := Nat.pow_le_pow_left hG 446
  obtain ⟨hb64, hB8, hm2, hside⟩ := sideJ hm (by norm_num : 1 ≤ 446) le_rfl hG'
  have hb0 : 0 < b := by omega
  have hbpos : (0 : ℝ) < b := by exact_mod_cast hb0
  have hmain := mainJ hm hmb hG S
  have hP := Mcen_lower (by omega : 1 ≤ m) hmb hb0
  have hκ : ((m * (4 * DJ b m 446) ^ 2 : ℕ) : ℝ) / b ≤ 1 / 4 := by
    rw [div_le_div_iff₀ hbpos (by norm_num)]
    have h4 : 4 * (m * (4 * DJ b m 446) ^ 2) ≤ b := by
      have e : 4 * m * (4 * DJ b m 446) ^ 2 = 4 * (m * (4 * DJ b m 446) ^ 2) := by ring
      rw [← e]; exact hside
    have h4R : ((4 * (m * (4 * DJ b m 446) ^ 2) : ℕ) : ℝ) ≤ b := by exact_mod_cast h4
    push_cast at h4R ⊢
    linarith
  exact lower_arith (Nat.cast_nonneg _) (Mcen_pos (by omega)).le hκ hmain hP
```

### B.4 `Proofs2.lean` … `Proofs5.lean`: J1, J5.4, J7 (b), (c), the module `Loc`, `final_arithJ`, J6's code lemmas

`ScratchL/Proofs2.lean` (module `Blocks`):

```lean
theorem lf_bfun_eq' {b m : ℕ} (hm : 0 < m) (hmb : m ∣ b) (hb : 0 < b) (v : ℕ → ℂ) (t : ℝ) :
    lf b (bfun b m v) t = phi (b / m) t *
      ((m : ℂ)⁻¹ * ∑ c ∈ range m, v c * ee (-((c * (b / m) : ℕ) : ℝ) * t)) := by
  obtain ⟨B, rfl⟩ := hmb
  have hB : 0 < B := by
    rcases Nat.eq_zero_or_pos B with h | h
    · subst h; simp at hb
    · exact h
  have hdiv : m * B / m = B := Nat.mul_div_cancel_left B hm
  unfold lf phi bfun blk
  rw [hdiv]
  have key : ∀ k : ℕ, ∑ a ∈ range (k * B), v (a / B) * ee (-(a : ℝ) * t)
      = (∑ c ∈ range k, v c * ee (-((c * B : ℕ) : ℝ) * t)) * ∑ u ∈ range B, ee (-(u : ℝ) * t) := by
    intro k
    induction k with
    | zero => rw [Nat.zero_mul, Finset.range_zero, Finset.sum_empty, Finset.sum_empty, zero_mul]
    | succ k ih =>
      have h2 : ∑ u ∈ range B, v ((k * B + u) / B) * ee (-((k * B + u : ℕ) : ℝ) * t)
          = v k * ee (-((k * B : ℕ) : ℝ) * t) * ∑ u ∈ range B, ee (-(u : ℝ) * t) := by
        rw [Finset.mul_sum]
        refine Finset.sum_congr rfl fun u hu => ?_
        have hu' := Finset.mem_range.1 hu
        have hd : (k * B + u) / B = k := by
          rw [Nat.add_comm, Nat.add_mul_div_right _ _ hB, Nat.div_eq_of_lt hu', zero_add]
        have harg : -((k * B + u : ℕ) : ℝ) * t = -((k * B : ℕ) : ℝ) * t + -(u : ℝ) * t := by
          push_cast; ring
        rw [hd, mul_assoc, ← ee_add, harg]
      rw [Nat.succ_mul, Finset.sum_range_add, ih, Finset.sum_range_succ, add_mul, h2]
  rw [key m]
  have e : ((m * B : ℕ) : ℂ)⁻¹ = (m : ℂ)⁻¹ * (B : ℂ)⁻¹ := by push_cast; rw [mul_inv]
  rw [e]
  ring

theorem tau_two_thirds' {b : ℕ} (hb : 4 ≤ b) :
    2 / (3 * (b : ℝ)) ≤ 1 / ((b : ℝ) + 1) - 1 / (b : ℝ) ^ 3 := by
  have hb' : (4 : ℝ) ≤ b := by exact_mod_cast hb
  obtain ⟨k, hk0, hk⟩ : ∃ k : ℝ, 0 ≤ k ∧ (b : ℝ) = 4 + k := ⟨b - 4, by linarith, by ring⟩
  rw [hk, le_sub_iff_add_le, div_add_div _ _ (by positivity) (by positivity),
    div_le_div_iff₀ (by positivity) (by positivity)]
  nlinarith [pow_nonneg hk0 2, pow_nonneg hk0 3, pow_nonneg hk0 4]

theorem rho_scalar {B X : ℝ} (hB : 8 ≤ B) (hX : 0 ≤ X) (h : 4 ≤ 9 * X * B ^ 2) :
    2 * B ≤ 7 * (B - 1) ^ 3 * X := by
  have hpoly : 9 * B ^ 3 ≤ 14 * (B - 1) ^ 3 := by
    obtain ⟨k, hk0, hk⟩ : ∃ k : ℝ, 0 ≤ k ∧ B = 8 + k := ⟨B - 8, by linarith, by ring⟩
    rw [hk]; nlinarith [pow_nonneg hk0 2, pow_nonneg hk0 3]
  have hB0 : 0 < B := by linarith
  have h3 : 0 ≤ (B - 1) ^ 3 := pow_nonneg (by linarith) 3
  have h1 : 9 * B ^ 3 * 4 ≤ 14 * (B - 1) ^ 3 * (9 * X * B ^ 2) :=
    mul_le_mul hpoly h (by norm_num) (by positivity)
  have h2 : 2 * B * (18 * B ^ 2) ≤ 7 * (B - 1) ^ 3 * X * (18 * B ^ 2) := by nlinarith
  exact le_of_mul_le_mul_right h2 (by positivity)

theorem norm_phiB_le_rho' {b m : ℕ} {t : ℝ} (hm : 2 ≤ m) (hmb : m ∣ b) (hB : 8 * m ≤ b)
    (ht : 1 / ((b : ℝ) + 1) - 1 / (b : ℝ) ^ 3 ≤ distInt t) : ‖phi (b / m) t‖ ≤ rhoJ m := by
  obtain ⟨B, rfl⟩ := hmb
  have hm0 : 0 < m := by omega
  have hdiv : m * B / m = B := Nat.mul_div_cancel_left B hm0
  rw [hdiv]
  have hB8 : 8 ≤ B := by
    have h : m * 8 ≤ m * B := by rw [mul_comm m 8]; exact hB
    exact Nat.le_of_mul_le_mul_left h hm0
  have hmR : (2 : ℝ) ≤ m := by exact_mod_cast hm
  have hBR : (8 : ℝ) ≤ B := by exact_mod_cast hB8
  have hb4 : 4 ≤ m * B := by nlinarith
  have hd := (tau_two_thirds' hb4).trans ht
  push_cast at hd
  have hd0 : 0 < distInt t := lt_of_lt_of_le (by positivity) hd
  have hm2 : (4 : ℝ) ≤ (m : ℝ) ^ 2 := by nlinarith
  have hρ : (1 : ℝ) / 2 ≤ rhoJ m := by
    unfold rhoJ
    have : 1 / (7 * (m : ℝ) ^ 2) ≤ 1 / 2 := by
      rw [div_le_div_iff₀ (by positivity) (by norm_num)]; linarith
    linarith
  rcases le_or_gt (1 / (B : ℝ)) (distInt t) with h | h
  · refine (norm_phi_le_inv (by omega) hd0).trans (le_trans ?_ hρ)
    have h1 : 1 ≤ (B : ℝ) * distInt t := by rwa [div_le_iff₀' (by positivity)] at h
    rw [div_le_div_iff₀ (by positivity) (by norm_num)]
    linarith
  · refine (norm_phi_le_near (by omega) h.le).trans ?_
    unfold rhoJ
    have hd2 : (2 / (3 * ((m : ℝ) * B))) ^ 2 ≤ distInt t ^ 2 :=
      pow_le_pow_left₀ (by positivity) hd 2
    have e : (2 / (3 * ((m : ℝ) * B))) ^ 2 = 4 / (9 * ((m : ℝ) ^ 2 * (B : ℝ) ^ 2)) := by
      field_simp; ring
    rw [e, div_le_iff₀ (by positivity)] at hd2
    have hX : 0 ≤ distInt t ^ 2 * (m : ℝ) ^ 2 := by positivity
    have hs := rho_scalar hBR hX (by nlinarith)
    have key : 1 / (7 * (m : ℝ) ^ 2) ≤ ((B : ℝ) - 1) ^ 3 * distInt t ^ 2 / (2 * B) := by
      rw [div_le_div_iff₀ (by positivity) (by positivity)]
      nlinarith
    linarith

theorem one_sub_pow_le' {y : ℝ} (h0 : 0 ≤ y) (h1 : y ≤ 1) (n : ℕ) :
    (1 - y) ^ n * (1 + n * y) ≤ 1 := by
  induction n with
  | zero => simp
  | succ n ih =>
    have hy : 0 ≤ 1 - y := by linarith
    have hp : 0 ≤ (1 - y) ^ n := pow_nonneg hy n
    have hn : (0 : ℝ) ≤ n := Nat.cast_nonneg n
    have step : (1 - y) * (1 + ((n : ℝ) + 1) * y) ≤ 1 + n * y := by nlinarith [mul_nonneg hn (sq_nonneg y), sq_nonneg y]
    calc (1 - y) ^ (n + 1) * (1 + ((n + 1 : ℕ) : ℝ) * y)
        = (1 - y) ^ n * ((1 - y) * (1 + ((n : ℝ) + 1) * y)) := by push_cast; ring
      _ ≤ (1 - y) ^ n * (1 + n * y) := mul_le_mul_of_nonneg_left step hp
      _ ≤ 1 := ih

theorem rhoJ_pow' {m : ℕ} (hm : 1 ≤ m) : rhoJ m ^ (7 * m ^ 2) ≤ 1 / 2 := by
  have hmR : (1 : ℝ) ≤ m := by exact_mod_cast hm
  have hpos : (0 : ℝ) < 7 * (m : ℝ) ^ 2 := by positivity
  have h := one_sub_pow_le' (y := 1 / (7 * (m : ℝ) ^ 2)) (by positivity)
    (by rw [div_le_one hpos]; nlinarith) (7 * m ^ 2)
  have e : (1 : ℝ) + ((7 * m ^ 2 : ℕ) : ℝ) * (1 / (7 * (m : ℝ) ^ 2)) = 2 := by
    push_cast; field_simp; norm_num
  rw [e] at h
  unfold rhoJ
  linarith
```

`ScratchL/Proofs3.lean` (`ParamsJ`: `GJ_facts`; `Multi`: `Mcen_pos`, the edge shift):

```lean
theorem GJ_facts' {b m r : ℕ} (hm : 2 ≤ m) (hr1 : 1 ≤ r)
    (hG : GJ b m ^ (446 * (r + 1)) ≤ b ^ r) :
    2 ^ 13 ≤ GJ b m ∧ 4900 ≤ Nat.log 2 b ∧ GJ b m ^ 446 ≤ b := by
  have hG0 : 2 ^ 3 ≤ GJ b m := by
    unfold GJ
    calc 2 ^ 3 ≤ 2 * 5 := by norm_num
      _ ≤ m * (Nat.log 2 b + 5) := Nat.mul_le_mul hm (by omega)
  have hGpos : 0 < GJ b m := lt_of_lt_of_le (by norm_num) hG0
  have hb0 : b ≠ 0 := by
    rintro rfl
    rw [zero_pow (by omega)] at hG
    have : 0 < GJ 0 m ^ (446 * (r + 1)) := pow_pos hGpos _
    omega
  have hb1 : 1 ≤ b := by omega
  have ha : GJ b m ^ 446 ≤ b := by
    have h1 : (GJ b m ^ 446) ^ (r + 1) ≤ b ^ (r + 1) := by
      rw [← pow_mul]
      exact hG.trans (Nat.pow_le_pow_right hb1 (by omega))
    exact (Nat.pow_le_pow_iff_left (by omega)).1 h1
  have hlt := Nat.lt_pow_succ_log_self (by norm_num : 1 < 2) b
  have step : ∀ x : ℕ, 2 ^ x ≤ GJ b m → 446 * x ≤ Nat.log 2 b := by
    intro x hx
    have h1 : 2 ^ (x * 446) ≤ b := by
      rw [pow_mul]; exact (Nat.pow_le_pow_left hx 446).trans ha
    have h2 : 2 ^ (x * 446) < 2 ^ (Nat.log 2 b).succ := lt_of_le_of_lt h1 hlt
    have h3 := (Nat.pow_lt_pow_iff_right (by norm_num : 1 < 2)).1 h2
    omega
  have hL1 := step 3 hG0
  have hG1 : 2 ^ 11 ≤ GJ b m := by
    unfold GJ
    calc 2 ^ 11 ≤ 2 * 1343 := by norm_num
      _ ≤ m * (Nat.log 2 b + 5) := Nat.mul_le_mul hm (by omega)
  have hL2 := step 11 hG1
  refine ⟨?_, by omega, ha⟩
  unfold GJ
  calc 2 ^ 13 ≤ 2 * 4911 := by norm_num
    _ ≤ m * (Nat.log 2 b + 5) := Nat.mul_le_mul hm (by omega)

theorem Mcen_pos' {b m : ℕ} (hm : 1 ≤ m) : 0 < Mcen b m := by
  unfold Mcen
  have h1 : (0 : ℝ) < (b.factorial : ℝ) := by exact_mod_cast Nat.factorial_pos b
  have h2 : (0 : ℝ) < ((b / m).factorial : ℝ) := by exact_mod_cast Nat.factorial_pos _
  have h3 : (0 : ℝ) < (m : ℝ) := by exact_mod_cast (by omega : 0 < m)
  positivity

/-- the exact ratio of a shifted multinomial probability to the central one -/
theorem mult_ratio' {b m E : ℕ} (hm : 1 ≤ m) (hmb : m ∣ b) (v : ℕ → ℕ)
    (hv : ∑ c ∈ range m, v c = E) (hE : m * E ≤ b) :
    (Nat.multinomial (range m) (fun c => b / m - v c) : ℝ) / (m : ℝ) ^ (b - E)
        * (b.descFactorial E : ℝ)
      = Mcen b m * ((m : ℝ) ^ E * ∏ c ∈ range m, ((b / m).descFactorial (v c) : ℝ)) := by
  obtain ⟨B, rfl⟩ := hmb
  have hdiv : m * B / m = B := Nat.mul_div_cancel_left B (by omega)
  unfold Mcen
  rw [hdiv]
  have hEB : E ≤ B := Nat.le_of_mul_le_mul_left hE (by omega)
  have hvc : ∀ c ∈ range m, v c ≤ B := fun c hc =>
    (hv ▸ Finset.single_le_sum (f := v) (fun i _ => Nat.zero_le _) hc).trans hEB
  have hEb : E ≤ m * B := le_trans (Nat.le_mul_of_pos_left E (by omega)) hE
  -- the sum of the shifted vector
  have hsum : ∑ c ∈ range m, (B - v c) = m * B - E := by
    have h1 : ∑ c ∈ range m, (B - v c) + ∑ c ∈ range m, v c = m * B := by
      rw [← Finset.sum_add_distrib]
      rw [Finset.sum_congr rfl (fun c hc => Nat.sub_add_cancel (hvc c hc))]
      simp
    omega
  -- the three factorial identities
  have h1 := Nat.multinomial_spec (range m) (fun c => B - v c)
  rw [hsum] at h1
  have h2 : (∏ c ∈ range m, (B - v c).factorial) * ∏ c ∈ range m, B.descFactorial (v c)
      = B.factorial ^ m := by
    rw [← Finset.prod_mul_distrib,
      Finset.prod_congr rfl (fun c hc => Nat.factorial_mul_descFactorial (hvc c hc))]
    simp
  have h3 := Nat.factorial_mul_descFactorial hEb
  have hpow : (m : ℝ) ^ (m * B) = (m : ℝ) ^ (m * B - E) * (m : ℝ) ^ E := by
    rw [← pow_add, Nat.sub_add_cancel hEb]
  have h1R : ((∏ c ∈ range m, (B - v c).factorial : ℕ) : ℝ)
      * (Nat.multinomial (range m) (fun c => B - v c) : ℝ) = ((m * B - E).factorial : ℝ) := by
    exact_mod_cast h1
  have h2R : ((∏ c ∈ range m, (B - v c).factorial : ℕ) : ℝ)
      * ∏ c ∈ range m, ((B.descFactorial (v c) : ℕ) : ℝ) = (B.factorial : ℝ) ^ m := by
    exact_mod_cast h2
  have h3R : ((m * B - E).factorial : ℝ) * ((m * B).descFactorial E : ℝ)
      = ((m * B).factorial : ℝ) := by exact_mod_cast h3
  have hm0 : (0 : ℝ) < m := by exact_mod_cast (by omega : 0 < m)
  have hF0 : (0 : ℝ) < ((∏ c ∈ range m, (B - v c).factorial : ℕ) : ℝ) := by
    exact_mod_cast Finset.prod_pos fun c _ => Nat.factorial_pos _
  have hBf : (0 : ℝ) < (B.factorial : ℝ) ^ m := by
    exact pow_pos (by exact_mod_cast Nat.factorial_pos B) m
  rw [div_mul_eq_mul_div, div_mul_eq_mul_div, div_eq_div_iff (by positivity) (by positivity)]
  rw [← h3R, ← h1R, ← h2R, hpow]
  ring

/-- the edge shift: a multinomial point probability `E` digits short of the centre -/
theorem mult_shift' {b m E : ℕ} (hm : 1 ≤ m) (hmb : m ∣ b) (hb : 0 < b) (v : ℕ → ℕ)
    (hv : ∑ c ∈ range m, v c = E) (hE : m * E ≤ b) :
    Mcen b m * (1 - ((m * E ^ 2 : ℕ) : ℝ) / b)
        ≤ (Nat.multinomial (range m) (fun c => b / m - v c) : ℝ) / (m : ℝ) ^ (b - E) ∧
      (Nat.multinomial (range m) (fun c => b / m - v c) : ℝ) / (m : ℝ) ^ (b - E)
        * (1 - ((E ^ 2 : ℕ) : ℝ) / b) ≤ Mcen b m := by
  have hratio := mult_ratio' hm hmb v hv hE
  have hP0 : 0 < Mcen b m := Mcen_pos' hm
  obtain ⟨B, rfl⟩ := hmb
  have hdiv : m * B / m = B := Nat.mul_div_cancel_left B (by omega)
  rw [hdiv] at hratio ⊢
  have hEB : E ≤ B := Nat.le_of_mul_le_mul_left hE (by omega)
  have hvc : ∀ c ∈ range m, v c ≤ E := fun c hc =>
    hv ▸ Finset.single_le_sum (f := v) (fun i _ => Nat.zero_le _) hc
  have hEb : E ≤ m * B := le_trans (Nat.le_mul_of_pos_left E (by omega)) hE
  -- natural-number bounds for the product of falling factorials
  have hlow : (B - E) ^ E ≤ ∏ c ∈ range m, B.descFactorial (v c) := by
    calc (B - E) ^ E = ∏ c ∈ range m, (B - E) ^ v c := by
          rw [Finset.prod_pow_eq_pow_sum, hv]
      _ ≤ ∏ c ∈ range m, B.descFactorial (v c) := Finset.prod_le_prod fun c hc =>
          (Nat.pow_le_pow_left (by have := hvc c hc; omega) _).trans
            (Nat.pow_sub_le_descFactorial B (v c))
  have hupp : ∏ c ∈ range m, B.descFactorial (v c) ≤ B ^ E := by
    calc ∏ c ∈ range m, B.descFactorial (v c) ≤ ∏ c ∈ range m, B ^ v c :=
          Finset.prod_le_prod fun c _ => Nat.descFactorial_le_pow B (v c)
      _ = B ^ E := by rw [Finset.prod_pow_eq_pow_sum, hv]
  have hd1 : (m * B).descFactorial E ≤ (m * B) ^ E := Nat.descFactorial_le_pow _ _
  have hd2 : (m * B - E) ^ E ≤ (m * B).descFactorial E :=
    (Nat.pow_le_pow_left (by omega) _).trans (Nat.pow_sub_le_descFactorial _ _)
  -- the same in ℝ
  set Py : ℝ := (Nat.multinomial (range m) (fun c => B - v c) : ℝ) / (m : ℝ) ^ (m * B - E)
    with hPy
  set P : ℝ := Mcen (m * B) m with hP
  set Dd : ℝ := ∏ c ∈ range m, ((B.descFactorial (v c) : ℕ) : ℝ) with hDd
  set dE : ℝ := ((m * B).descFactorial E : ℝ) with hdE
  have hm0 : (0 : ℝ) < m := by exact_mod_cast (by omega : 0 < m)
  have hPy0 : 0 ≤ Py := by rw [hPy]; positivity
  have hbb : (0 : ℝ) < ((m * B : ℕ) : ℝ) := by exact_mod_cast hb
  set bb : ℝ := ((m * B : ℕ) : ℝ) with hbbdef
  have hlowR : ((B : ℝ) - E) ^ E ≤ Dd := by
    have : (((B - E) ^ E : ℕ) : ℝ) ≤ ((∏ c ∈ range m, B.descFactorial (v c) : ℕ) : ℝ) := by
      exact_mod_cast hlow
    rw [hDd]; push_cast [Nat.cast_sub hEB] at this ⊢; exact this
  have huppR : Dd ≤ (B : ℝ) ^ E := by
    have : ((∏ c ∈ range m, B.descFactorial (v c) : ℕ) : ℝ) ≤ ((B ^ E : ℕ) : ℝ) := by
      exact_mod_cast hupp
    rw [hDd]; push_cast at this ⊢; exact this
  have hd1R : dE ≤ bb ^ E := by rw [hdE, hbbdef]; exact_mod_cast hd1
  have hd2R : (bb - E) ^ E ≤ dE := by
    have : (((m * B - E) ^ E : ℕ) : ℝ) ≤ (((m * B).descFactorial E : ℕ) : ℝ) := by
      exact_mod_cast hd2
    rw [hdE, hbbdef]; push_cast [Nat.cast_sub hEb] at this ⊢; exact this
  have hbbm : bb = (m : ℝ) * B := by rw [hbbdef]; push_cast; ring
  have hEbb : (E : ℝ) ≤ bb := by rw [hbbdef]; exact_mod_cast hEb
  have hmEbb : (m : ℝ) * E ≤ bb := by rw [hbbdef]; exact_mod_cast hE
  have hEBR : (E : ℝ) ≤ B := by exact_mod_cast hEB
  have hbE : (0 : ℝ) < bb ^ E := pow_pos hbb E
  constructor
  · -- lower bound
    have hbern := one_add_mul_le_pow (a := -((m : ℝ) * E / bb))
      (by rw [neg_le_neg_iff, div_le_iff₀ hbb]; linarith) E
    have h1 : (bb - m * E) ^ E ≤ (m : ℝ) ^ E * Dd := by
      calc (bb - m * E) ^ E = (m : ℝ) ^ E * ((B : ℝ) - E) ^ E := by
            rw [← mul_pow, hbbm]; ring
        _ ≤ (m : ℝ) ^ E * Dd := mul_le_mul_of_nonneg_left hlowR (by positivity)
    have h2 : P * (bb - m * E) ^ E ≤ Py * bb ^ E := by
      calc P * (bb - m * E) ^ E ≤ P * ((m : ℝ) ^ E * Dd) :=
            mul_le_mul_of_nonneg_left h1 hP0.le
        _ = Py * dE := hratio.symm
        _ ≤ Py * bb ^ E := mul_le_mul_of_nonneg_left hd1R hPy0
    have h3 : (bb - m * E) ^ E = (1 + -((m : ℝ) * E / bb)) ^ E * bb ^ E := by
      rw [← mul_pow]; congr 1; field_simp; ring
    have h4 : P * (1 + -((m : ℝ) * E / bb)) ^ E ≤ Py := by
      rw [h3, ← mul_assoc] at h2
      exact le_of_mul_le_mul_right h2 hbE
    have h5 : (1 : ℝ) - ((m * E ^ 2 : ℕ) : ℝ) / bb = 1 + (E : ℝ) * -((m : ℝ) * E / bb) := by
      push_cast; field_simp; ring
    rw [h5]
    exact (mul_le_mul_of_nonneg_left hbern hP0.le).trans h4
  · -- upper bound
    have hbern := one_add_mul_le_pow (a := -((E : ℝ) / bb))
      (by rw [neg_le_neg_iff, div_le_iff₀ hbb]; linarith) E
    have h1 : (m : ℝ) ^ E * Dd ≤ bb ^ E := by
      calc (m : ℝ) ^ E * Dd ≤ (m : ℝ) ^ E * (B : ℝ) ^ E :=
            mul_le_mul_of_nonneg_left huppR (by positivity)
        _ = bb ^ E := by rw [← mul_pow, hbbm]
    have h2 : Py * (bb - E) ^ E ≤ P * bb ^ E := by
      calc Py * (bb - E) ^ E ≤ Py * dE := mul_le_mul_of_nonneg_left hd2R hPy0
        _ = P * ((m : ℝ) ^ E * Dd) := hratio
        _ ≤ P * bb ^ E := mul_le_mul_of_nonneg_left h1 hP0.le
    have h3 : (bb - E) ^ E = (1 + -((E : ℝ) / bb)) ^ E * bb ^ E := by
      rw [← mul_pow]; congr 1; field_simp; ring
    have h4 : Py * (1 + -((E : ℝ) / bb)) ^ E ≤ P := by
      rw [h3, ← mul_assoc] at h2
      exact le_of_mul_le_mul_right h2 hbE
    have h5 : (1 : ℝ) - ((E ^ 2 : ℕ) : ℝ) / bb = 1 + (E : ℝ) * -((E : ℝ) / bb) := by
      push_cast; field_simp; ring
    rw [h5]
    exact (mul_le_mul_of_nonneg_left hbern hPy0).trans h4
```

`ScratchL/Proofs4.lean` (module `Loc`; `Multi`: the centre; `MainJ`: `final_arithJ`):

```lean
private theorem ee_zero₀ : ee 0 = 1 := by simpa using ee_intCast 0

theorem lf_zero' (b : ℕ) (f : ℕ → ℂ) : lf b f 0 = lmean b f := by
  have key : ∀ a ∈ range b, f a * ee (-(a : ℝ) * 0) = f a := by
    intro a _; rw [mul_zero, ee_zero₀, mul_one]
  unfold lf lmean
  rw [Finset.sum_congr rfl key]

theorem lf_add_int' (b : ℕ) (f : ℕ → ℂ) (t : ℝ) (z : ℤ) : lf b f (t + z) = lf b f t := by
  unfold lf
  have key : ∀ a ∈ range b, f a * ee (-(a : ℝ) * (t + z)) = f a * ee (-(a : ℝ) * t) := by
    intro a _
    rw [show -(a : ℝ) * (t + z) = -(a : ℝ) * t + ((-(a : ℤ) * z : ℤ) : ℝ) by push_cast; ring,
      ee_add, ee_intCast, mul_one]
  rw [Finset.sum_congr rfl key]

theorem norm_lf_le_one' {b : ℕ} (hb : 0 < b) {f : ℕ → ℂ} (hf : ∀ a, ‖f a‖ ≤ 1) (t : ℝ) :
    ‖lf b f t‖ ≤ 1 := by
  unfold lf
  have hb' : (0 : ℝ) < b := by exact_mod_cast hb
  rw [norm_mul, norm_inv, Complex.norm_natCast, inv_mul_le_iff₀ hb', mul_one]
  refine (norm_sum_le _ _).trans ?_
  calc ∑ a ∈ range b, ‖f a * ee (-(a : ℝ) * t)‖ ≤ ∑ _a ∈ range b, (1 : ℝ) :=
        Finset.sum_le_sum fun a _ => by rw [norm_mul, norm_ee, mul_one]; exact hf a
    _ = b := by simp

theorem norm_lmean_le_one' {b : ℕ} (hb : 0 < b) {f : ℕ → ℂ} (hf : ∀ a, ‖f a‖ ≤ 1) :
    ‖lmean b f‖ ≤ 1 := by
  unfold lmean
  have hb' : (0 : ℝ) < b := by exact_mod_cast hb
  rw [norm_mul, norm_inv, Complex.norm_natCast, inv_mul_le_iff₀ hb', mul_one]
  refine (norm_sum_le _ _).trans ?_
  calc ∑ a ∈ range b, ‖f a‖ ≤ ∑ _a ∈ range b, (1 : ℝ) := Finset.sum_le_sum fun a _ => hf a
    _ = b := by simp

theorem norm_lmean_phi_le_one' {b : ℕ} (hb : 0 < b) {f : ℕ → ℂ} (hf : ∀ a, ‖f a‖ ≤ 1) (t : ℝ) :
    ‖lmean b f * phi b t‖ ≤ 1 := by
  rw [norm_mul]
  exact (mul_le_mul (norm_lmean_le_one' hb hf) (norm_phi_le_one hb t) (norm_nonneg _)
    zero_le_one).trans (by norm_num)

theorem norm_lf_sub_lmean_le' {b : ℕ} (hb : 0 < b) {f : ℕ → ℂ} (hf : ∀ a, ‖f a‖ ≤ 1) (t : ℝ) :
    ‖lf b f t - lmean b f‖ ≤ 2 * Real.pi * b * |t| := by
  have hb' : (0 : ℝ) < b := by exact_mod_cast hb
  have e : lf b f t - lmean b f
      = (b : ℂ)⁻¹ * ∑ a ∈ range b, f a * (ee (-(a : ℝ) * t) - ee 0) := by
    have key : ∀ a ∈ range b, f a * (ee (-(a : ℝ) * t) - ee 0)
        = f a * ee (-(a : ℝ) * t) - f a := by
      intro a _; rw [ee_zero₀]; ring
    unfold lf lmean
    rw [Finset.sum_congr rfl key, Finset.sum_sub_distrib, mul_sub]
  rw [e, norm_mul, norm_inv, Complex.norm_natCast, inv_mul_le_iff₀ hb']
  refine (norm_sum_le _ _).trans ?_
  have hpi := Real.pi_pos
  calc ∑ a ∈ range b, ‖f a * (ee (-(a : ℝ) * t) - ee 0)‖
      ≤ ∑ _a ∈ range b, 2 * Real.pi * b * |t| := by
        refine Finset.sum_le_sum fun a ha => ?_
        have ha' : (a : ℝ) ≤ b := by exact_mod_cast (Finset.mem_range.1 ha).le
        rw [norm_mul]
        have h1 := norm_ee_sub_le (-(a : ℝ) * t) 0
        rw [sub_zero, abs_mul, abs_neg, Nat.abs_cast] at h1
        have h2 : (a : ℝ) * |t| ≤ b * |t| := mul_le_mul_of_nonneg_right ha' (abs_nonneg t)
        calc ‖f a‖ * ‖ee (-(a : ℝ) * t) - ee 0‖ ≤ 1 * (2 * Real.pi * ((a : ℝ) * |t|)) :=
              mul_le_mul (hf a) h1 (norm_nonneg _) zero_le_one
          _ ≤ 2 * Real.pi * b * |t| := by nlinarith
    _ = b * (2 * Real.pi * b * |t|) := by simp

/-- Lemma 3.3′ for any `f` -/
theorem norm_lf_sub_le' {b : ℕ} (hb : 0 < b) {f : ℕ → ℂ} (hf : ∀ a, ‖f a‖ ≤ 1) (t : ℝ) :
    ‖lf b f t - lmean b f * phi b t‖ ≤ 3 * Real.pi * b * |t| := by
  have e : lf b f t - lmean b f * phi b t
      = (lf b f t - lmean b f) - lmean b f * (phi b t - phi b 0) := by
    rw [phi_zero hb]; ring
  rw [e]
  refine (norm_sub_le _ _).trans ?_
  have h1 := norm_lf_sub_lmean_le' hb hf t
  have h2 : ‖lmean b f * (phi b t - phi b 0)‖ ≤ Real.pi * b * |t| := by
    rw [norm_mul]
    have h3 := norm_phi_sub_le b t 0
    rw [sub_zero] at h3
    calc ‖lmean b f‖ * ‖phi b t - phi b 0‖ ≤ 1 * (Real.pi * b * |t|) :=
          mul_le_mul (norm_lmean_le_one' hb hf) h3 (norm_nonneg _) zero_le_one
      _ = _ := one_mul _
  linarith

/-! ## `Multi`, the rest -/

theorem Mcen_sq_lower' {b m : ℕ} (hm : 1 ≤ m) (hmb : m ∣ b) (hb : 0 < b) :
    ((m.factorial : ℝ) / (m : ℝ) ^ m) ^ 2 / (((b / m : ℕ) : ℝ)) ^ (m - 1) ≤ Mcen b m ^ 2 := by
  obtain ⟨B, rfl⟩ := hmb
  have hdiv : m * B / m = B := Nat.mul_div_cancel_left B (by omega)
  have hB : 1 ≤ B := by
    rcases Nat.eq_zero_or_pos B with h | h
    · subst h; simp at hb
    · exact h
  unfold Mcen
  rw [hdiv]
  have key := central_mult_sq' m B hm hB
  have keyR : ((m.factorial : ℝ)) ^ 2 * (B.factorial : ℝ) ^ (2 * m) * (m : ℝ) ^ (2 * (m * B))
      ≤ ((m * B).factorial : ℝ) ^ 2 * (B : ℝ) ^ (m - 1) * (m : ℝ) ^ (2 * m) := by
    exact_mod_cast key
  have hm0 : (0 : ℝ) < m := by exact_mod_cast (by omega : 0 < m)
  have hB0 : (0 : ℝ) < B := by exact_mod_cast hB
  have hBf : (0 : ℝ) < (B.factorial : ℝ) := by exact_mod_cast Nat.factorial_pos B
  have e1 : ((B.factorial : ℝ) ^ m * (m : ℝ) ^ (m * B)) ^ 2
      = (B.factorial : ℝ) ^ (2 * m) * (m : ℝ) ^ (2 * (m * B)) := by
    rw [mul_pow, ← pow_mul, ← pow_mul, mul_comm m 2, mul_comm (m * B) 2]
  have e2 : ((m : ℝ) ^ m) ^ 2 = (m : ℝ) ^ (2 * m) := by rw [← pow_mul, mul_comm]
  rw [div_pow, div_pow, div_div, div_le_div_iff₀ (by positivity) (by positivity), e1, e2]
  calc (m.factorial : ℝ) ^ 2 * ((B.factorial : ℝ) ^ (2 * m) * (m : ℝ) ^ (2 * (m * B)))
      = (m.factorial : ℝ) ^ 2 * (B.factorial : ℝ) ^ (2 * m) * (m : ℝ) ^ (2 * (m * B)) := by ring
    _ ≤ ((m * B).factorial : ℝ) ^ 2 * (B : ℝ) ^ (m - 1) * (m : ℝ) ^ (2 * m) := keyR
    _ = ((m * B).factorial : ℝ) ^ 2 * ((m : ℝ) ^ (2 * m) * (B : ℝ) ^ (m - 1)) := by ring

theorem Mcen_lower' {b m : ℕ} (hm : 1 ≤ m) (hmb : m ∣ b) (hb : 0 < b) :
    (m.factorial : ℝ) / (m : ℝ) ^ m / Real.sqrt ((b : ℝ) ^ (m - 1)) ≤ Mcen b m := by
  have h := Mcen_sq_lower' hm hmb hb
  have hP := (Mcen_pos' (b := b) hm).le
  have hm0 : (0 : ℝ) < m := by exact_mod_cast (by omega : 0 < m)
  have hbR : (0 : ℝ) < b := by exact_mod_cast hb
  have hBb : (((b / m : ℕ)) : ℝ) ≤ b := by exact_mod_cast Nat.div_le_self b m
  have hB0 : (0 : ℝ) < ((b / m : ℕ) : ℝ) := by
    exact_mod_cast Nat.div_pos (Nat.le_of_dvd hb hmb) (by omega)
  have hs : 0 < Real.sqrt ((b : ℝ) ^ (m - 1)) := Real.sqrt_pos.2 (by positivity)
  have h2 : ((m.factorial : ℝ) / (m : ℝ) ^ m / Real.sqrt ((b : ℝ) ^ (m - 1))) ^ 2
      ≤ Mcen b m ^ 2 := by
    rw [div_pow _ (Real.sqrt _), Real.sq_sqrt (by positivity)]
    refine le_trans ?_ h
    exact div_le_div_of_nonneg_left (by positivity) (by positivity)
      (pow_le_pow_left₀ hB0.le hBb _)
  exact (pow_le_pow_iff_left₀ (by positivity) hP two_ne_zero).1 h2

theorem Mcen_ge_pow' {b m : ℕ} (hm : 1 ≤ m) (hmb : m ∣ b) (hb : m ^ 2 ≤ b) :
    1 / (b : ℝ) ^ m ≤ Mcen b m := by
  have hb0 : 0 < b := lt_of_lt_of_le (by positivity) hb
  have h := Mcen_sq_lower' hm hmb hb0
  have hP := (Mcen_pos' (b := b) hm).le
  have hbR : (0 : ℝ) < b := by exact_mod_cast hb0
  have hb1 : (1 : ℝ) ≤ b := by exact_mod_cast hb0
  have hm0 : (0 : ℝ) < m := by exact_mod_cast (by omega : 0 < m)
  have hBb : (((b / m : ℕ)) : ℝ) ≤ b := by exact_mod_cast Nat.div_le_self b m
  have hB0 : (0 : ℝ) < ((b / m : ℕ) : ℝ) := by
    exact_mod_cast Nat.div_pos (Nat.le_of_dvd hb0 hmb) (by omega)
  have hf : (1 : ℝ) ≤ (m.factorial : ℝ) := by exact_mod_cast Nat.factorial_pos m
  have hmb2 : (m : ℝ) ^ 2 ≤ b := by exact_mod_cast hb
  have h2 : (1 / (b : ℝ) ^ m) ^ 2 ≤ Mcen b m ^ 2 := by
    refine le_trans ?_ h
    rw [div_pow, div_pow, div_div, one_pow, div_le_div_iff₀ (by positivity) (by positivity)]
    have e1 : ((m : ℝ) ^ m) ^ 2 = ((m : ℝ) ^ 2) ^ m := by rw [← pow_mul, ← pow_mul, mul_comm]
    have h3 : ((m : ℝ) ^ m) ^ 2 ≤ (b : ℝ) ^ m := by
      rw [e1]; exact pow_le_pow_left₀ (by positivity) hmb2 m
    have h4 : (((b / m : ℕ)) : ℝ) ^ (m - 1) ≤ (b : ℝ) ^ m :=
      (pow_le_pow_left₀ hB0.le hBb _).trans (pow_le_pow_right₀ hb1 (by omega))
    have h5 : (1 : ℝ) ≤ (m.factorial : ℝ) ^ 2 := by nlinarith
    calc 1 * (((m : ℝ) ^ m) ^ 2 * (((b / m : ℕ)) : ℝ) ^ (m - 1))
        ≤ 1 * ((b : ℝ) ^ m * (b : ℝ) ^ m) := by gcongr
      _ = 1 * ((b : ℝ) ^ m) ^ 2 := by ring
      _ ≤ (m.factorial : ℝ) ^ 2 * ((b : ℝ) ^ m) ^ 2 := by gcongr
  exact (pow_le_pow_iff_left₀ (by positivity) hP two_ne_zero).1 h2

/-! ## `MainJ`: the last step in real numbers -/

theorem final_arithJ' {A C q M b P κ : ℝ} {m : ℕ} (hb : 2 ≤ b) (hA0 : 0 ≤ A) (hP0 : 0 ≤ P)
    (hκ : 2 / b ≤ κ) (hκ1 : κ ≤ 1)
    (hinv : |C - q| ≤ M * (1 / b ^ (m + 2))) (hA : M ≤ 2 * b * A)
    (hq1 : A * P * (1 - κ) ≤ q) (hq2 : q * (1 - κ / 2) ≤ A * P) (hP : 1 / b ^ m ≤ P) :
    |C - A * P| ≤ 2 * κ * (A * P) := by
  have hb0 : (0 : ℝ) < b := by linarith
  have hκ0 : 0 ≤ κ := le_trans (by positivity) hκ
  have hAP : 0 ≤ A * P := mul_nonneg hA0 hP0
  have hpow : M * (1 / b ^ (m + 2)) ≤ κ * (A * P) := by
    have h1 : M * (1 / b ^ (m + 2)) ≤ 2 * b * A * (1 / b ^ (m + 2)) :=
      mul_le_mul_of_nonneg_right hA (by positivity)
    have h2 : 2 * b * A * (1 / b ^ (m + 2)) = (2 / b) * (A * (1 / b ^ m)) := by
      rw [pow_add]; field_simp
    have h3 : (2 / b) * (A * (1 / b ^ m)) ≤ κ * (A * P) :=
      mul_le_mul hκ (mul_le_mul_of_nonneg_left hP hA0) (by positivity) hκ0
    linarith
  have hC := abs_le.1 hinv
  have hq3 : q ≤ A * P * (1 + κ) := by
    have h4 : 0 < 1 - κ / 2 := by linarith
    have h5 : A * P ≤ A * P * (1 + κ) * (1 - κ / 2) := by
      have e : A * P * (1 + κ) * (1 - κ / 2) - A * P = A * P * (κ * (1 - κ) / 2) := by ring
      have h6 : 0 ≤ A * P * (κ * (1 - κ) / 2) :=
        mul_nonneg hAP (by have : 0 ≤ κ * (1 - κ) := mul_nonneg hκ0 (by linarith); linarith)
      linarith
    exact le_of_mul_le_mul_right (hq2.trans h5) h4
  have e1 : A * P * (1 - κ) = A * P - κ * (A * P) := by ring
  have e2 : A * P * (1 + κ) = A * P + κ * (A * P) := by ring
  rw [e1] at hq1
  rw [e2] at hq3
  rw [abs_le]
  constructor <;> linarith
```

`ScratchL/Proofs5.lean` (`CountJ`: the code and the multinomial theorem; `Blocks`: `lmean_bfun`):

```lean
private theorem ee_zero₁ : ee 0 = 1 := by simpa using ee_intCast 0

theorem ee_pow_nat'' (x : ℝ) (k : ℕ) : ee x ^ k = ee ((k : ℝ) * x) := by
  induction k with
  | zero => simp [ee]
  | succ k ih => rw [pow_succ, ih, ← ee_add]; congr 1; push_cast; ring

theorem blk_lt' {b m d : ℕ} (hmb : m ∣ b) (hd : d < b) : blk b m d < m := by
  obtain ⟨B, rfl⟩ := hmb
  unfold blk
  rcases Nat.eq_zero_or_pos m with rfl | hm
  · simp at hd
  have hB : 0 < B := by
    rcases Nat.eq_zero_or_pos B with rfl | h
    · simp at hd
    · exact h
  rw [Nat.mul_div_cancel_left B hm, Nat.div_lt_iff_lt_mul hB]
  exact hd

theorem code_succ (n m : ℕ) (x : ℕ → ℕ) : code n (m + 1) x = code n m x + x m * n ^ m := by
  unfold code; rw [Finset.sum_range_succ]

theorem code_lt' {n m : ℕ} {x : ℕ → ℕ} (hx : ∀ c < m, x c < n) : code n m x < n ^ m := by
  induction m with
  | zero => simp [code]
  | succ m ih =>
    have h1 := ih (fun c hc => hx c (by omega))
    have h2 : x m + 1 ≤ n := hx m (by omega)
    rw [code_succ]
    calc code n m x + x m * n ^ m < n ^ m + x m * n ^ m := by omega
      _ = (x m + 1) * n ^ m := by ring
      _ ≤ n * n ^ m := Nat.mul_le_mul_right _ h2
      _ = n ^ (m + 1) := by ring

theorem code_inj' {n m : ℕ} {x y : ℕ → ℕ} (hx : ∀ c < m, x c < n) (hy : ∀ c < m, y c < n)
    (h : code n m x = code n m y) : ∀ c < m, x c = y c := by
  induction m with
  | zero => intro c hc; omega
  | succ m ih =>
    have hxl := code_lt' (n := n) (m := m) (x := x) (fun c hc => hx c (by omega))
    have hyl := code_lt' (n := n) (m := m) (x := y) (fun c hc => hy c (by omega))
    rw [code_succ, code_succ] at h
    have hnm : 0 < n ^ m := by
      have := hx m (by omega)
      exact pow_pos (by omega) m
    have hq : x m = y m := by
      have e1 : (code n m x + x m * n ^ m) / n ^ m = x m := by
        rw [Nat.add_mul_div_right _ _ hnm, Nat.div_eq_of_lt hxl, zero_add]
      have e2 : (code n m y + y m * n ^ m) / n ^ m = y m := by
        rw [Nat.add_mul_div_right _ _ hnm, Nat.div_eq_of_lt hyl, zero_add]
      rw [← e1, ← e2, h]
    have hlow : code n m x = code n m y := by rw [hq] at h; omega
    intro c hc
    rcases Nat.lt_succ_iff_lt_or_eq.1 hc with hc' | rfl
    · exact ih (fun c hc => hx c (by omega)) (fun c hc => hy c (by omega)) hlow c hc'
    · exact hq

theorem code_add' (n m : ℕ) (x y : ℕ → ℕ) :
    code n m (fun c => x c + y c) = code n m x + code n m y := by
  unfold code
  rw [← Finset.sum_add_distrib]
  exact Finset.sum_congr rfl fun c _ => by ring

theorem pdig_bfun_vchar' {b m : ℕ} (hmb : m ∣ b) (hb : 0 < b) (n k : ℕ) (s : Finset ℕ) (N : ℕ) :
    ∏ i ∈ s, bfun b m (vchar n m k) (digit b i N)
      = ee ((k : ℝ) * (code n m
          (fun c => ∑ i ∈ s, if blk b m (digit b i N) = c then 1 else 0) : ℕ) / (n : ℝ) ^ m) := by
  have hcode : code n m (fun c => ∑ i ∈ s, if blk b m (digit b i N) = c then 1 else 0)
      = ∑ i ∈ s, n ^ blk b m (digit b i N) := by
    unfold code
    simp_rw [Finset.sum_mul]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun i _ => ?_
    have hlt : blk b m (digit b i N) ∈ range m :=
      Finset.mem_range.2 (blk_lt' hmb (digit_lt i N hb))
    simp_rw [ite_mul, one_mul, zero_mul]
    rw [Finset.sum_ite_eq (range m) (blk b m (digit b i N)) (fun c => n ^ c)]
    simp only [hlt, ↓reduceIte]
  rw [hcode]
  unfold bfun vchar
  rw [← ee_sum]
  congr 1
  push_cast
  rw [Finset.mul_sum, Finset.sum_div]

theorem lmean_bfun' {b m : ℕ} (hm : 0 < m) (hmb : m ∣ b) (hb : 0 < b) (v : ℕ → ℂ) :
    lmean b (bfun b m v) = (m : ℂ)⁻¹ * ∑ c ∈ range m, v c := by
  have hB : 0 < b / m := Nat.div_pos (Nat.le_of_dvd hb hmb) hm
  have key : ∀ c ∈ range m, v c * ee (-((c * (b / m) : ℕ) : ℝ) * 0) = v c := by
    intro c _; rw [mul_zero, ee_zero₁, mul_one]
  rw [← lf_zero', lf_bfun_eq' hm hmb hb, phi_zero hB, one_mul, Finset.sum_congr rfl key]

/-- the multinomial theorem for `lmean ^ N` at the characters `vchar` -/
theorem lmean_pow_vchar' {b m : ℕ} (hm : 0 < m) (hmb : m ∣ b) (hb : 0 < b) (n k N : ℕ) :
    lmean b (bfun b m (vchar n m k)) ^ N
      = ∑ y ∈ (range m).piAntidiag N,
          (((Nat.multinomial (range m) y : ℝ) / (m : ℝ) ^ N : ℝ) : ℂ)
            * ee ((k : ℝ) * (code n m y : ℕ) / (n : ℝ) ^ m) := by
  rw [lmean_bfun' hm hmb hb, mul_pow, Finset.sum_pow_eq_sum_piAntidiag, Finset.mul_sum]
  refine Finset.sum_congr rfl fun y _ => ?_
  have hprod : ∏ c ∈ range m, vchar n m k c ^ y c
      = ee ((k : ℝ) * (code n m y : ℕ) / (n : ℝ) ^ m) := by
    unfold vchar code
    simp_rw [ee_pow_nat'']
    rw [← ee_sum]
    congr 1
    push_cast
    rw [Finset.mul_sum, Finset.sum_div]
    exact Finset.sum_congr rfl fun c _ => by ring
  rw [hprod]
  push_cast
  rw [inv_pow]
  ring
```

---
**State of this file (2026-12-12 03:17 UTC): complete.** Sections 0–9 and the two appendices are written; nothing
is missing. The notes of the design run are in `PUSH24/L/NOTES.md`.
