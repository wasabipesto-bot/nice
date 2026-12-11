# digitsum-exact: hand-over notes

## Runner X0 (2026-12-11 18:43–18:56 UTC): the skeleton

**State:** X0 done. Integration repository `~/research/leanc/digitsum-exact/` on eventeo, local git (no remote,
`pull.rebase false`), commit `cd6a8e5`. `flock ~/research/leanc/integration.lock nice -n 10 lake build` exits 0
(18320 jobs, no Mathlib file and no file of `digitsum-crude` compiled; WeylTop and the core replayed), warnings only
`declaration uses 'sorry'` (63) and Mathlib's "module system" notice. 17 definitions, 67 statements (63 `sorry`,
4 proved: `Eadd_le`, `theoremB_ii`, `theoremC` (each one line from sorry'd lemmas), `exponent_table` by `decide`).
`lake env lean Check.lean` prints `[propext, sorryAx, Classical.choice, Quot.sound]` for the 29 statements listed
there (expected), except `exponent_table` (no `sorryAx`). Free on eventeo `/home` at the end: 33 GB.

**Dependencies, not downloaded:** `.lake/packages` is the link `../../digitsum-crude/.lake/packages`. The manifest
is `../digitsum-crude/lake-manifest.json` copied with `name` changed and two path entries added (`digitsumCrude` →
`../digitsum-crude`, `WeylTop` → `../weyl-top`): every shared package pins the same revision (mathlib
`fc4f59e5…`). No `lake update` was run; Lake left the manifest byte-identical (md5 checked after the first build)
and touched nothing in the shared directory.

## Layout and how to build

```
lakefile.toml        package digitsumExact; lib DigitSumExact; requires mathlib (git v4.36.0),
                     WeylTop (path ../weyl-top), digitsumCrude (path ../digitsum-crude; only DigitSumCore imported)
lake-manifest.json   as above
lean-toolchain       leanprover/lean4:v4.36.0
DigitSumExact.lean   root: imports the 13 modules
DigitSumExact/       Defs Threshold Lambda Params Eadd LLT/{Kernel,Integrals,Main} Edge TheoremB Range
                     TheoremC Numbers
Check.lean           #print axioms (not in the library)
Sanity.lean          four checks of casts in the definitions (not in the library; see "Checks")
```

```
ssh -o BatchMode=yes claude@eventeo
export PATH=$HOME/.elan/bin:$PATH; cd ~/research/leanc/digitsum-exact      # or your clone dx-<milestone>
flock ~/research/leanc/integration.lock nice -n 10 lake build DigitSumExact.LLT.Kernel   # one module
flock ~/research/leanc/integration.lock nice -n 10 lake build                            # everything
nice -n 10 lake env lean Check.lean
```

**Every** `lake build` of this package runs under the lock while `digitsum-crude` is still being finished: a build
here can rebuild modules of `../digitsum-crude` in that repository's build directory. Clones `dx-<milestone>`:
`git clone -q digitsum-exact dx-<m>`, then `mkdir -p dx-<m>/.lake && ln -s ../../digitsum-crude/.lake/packages
dx-<m>/.lake/packages`. **Caution for clones:** the path requires `../weyl-top` and `../digitsum-crude` are relative,
so a clone must sit next to them in `~/research/leanc/` (it does if made with the command above).

Every file: `namespace DigitSum`, `open Finset WeylTop Polynomial`, `set_option linter.unusedVariables false`.
`gE` is the core's (`DigitSumCore/Exponents.lean`, arrived before X0 needed it): no second definition, nothing to
replace.

## Checks done at X0

- Every definition and statement of `Scratch/Defs.lean` that belongs to this package (`lam x0 x0_spec B0 B0_le_iff
  Params params epsU cen sig2 uB nuP nuM epsB HypB theoremB_i theoremB_ii theoremB_iii height theoremC U_gaussian`)
  occurs **verbatim** in the package (script: comments stripped, whitespace normalised, substring test; all found).
- `Sanity.lean` (compiles, `lake env lean Sanity.lean` exit 0): `(params …).Y = ((params …).m₀ : ℝ)/3 + 1.2A + 2 + τ₁`
  by `rfl` (so `m₀ / 3` in `params` is a **real** division, not ℕ division); `epsU N` unfolds by `rfl` to the form
  with `(2:ℝ)^(1 − (N:ℤ)) / ((N:ℝ) − 1)` (real `N − 1`); `-(2:ℝ)^2 = -4` (so `-(x − c)^2/…` in `U_gaussian`,
  `theoremC_gaussian` is `−((x − c)²)/…`); `gE 6 = 4786 ∧ 2a₆ + c₆ + 4 = 14470` by `decide`.

## Every statement

Milestones (BLUEPRINT §7): X1 = `LLT.*`; X2 = `Threshold, Lambda, Params, Eadd`; X3 = `Edge, TheoremB`;
X4 = `Range, TheoremC` (and `height_spec`); X5 = `Numbers`. "Bp" = BLUEPRINT section; "PROOF" = `DAN12/C10U/PROOF.md`.

| module | name | Bp | PROOF | status | ms |
|---|---|---|---|---|---|
| Defs | defs `lam x0 B0 Params params epsU cen sig2 uB nuP nuM epsB height HypB` | §2.10 | §0.1, §0.3, §0.4 | defined (verbatim) | – |
| Defs | `height_spec` | §2.10 F5 | §0.4 (H) | sorry | X4 |
| Threshold | `phi_g_strictMono` | §3.16 | 7.4 (a) | sorry | X2 |
| Threshold | `x0_spec` | §2.10 F1 | §0.3, 7.4 (a) | sorry | X2 |
| Threshold | `x0_gt` | §3.16 | 7.4 (a) | sorry | X2 |
| Threshold | `B0_le_iff` | §2.10 F2 | §0.3 | sorry | X2 |
| Threshold | `K_of_B0` | §3.16 | 7.4 (b) | sorry | X2 |
| Lambda | `one_le_lam`, `lam_le_logb`, `lam_prime_pow` | §3.16 | §0.1 | sorry | X2 |
| Lambda | `stabIndex_lam` | §3.16 | 6.1 (b) | sorry | X2 |
| Lambda | `params_D_primePow` | (added) | §0.3 parenthesis | sorry | X2 |
| Params | def `Esm` | §3.16, §6.1 | 7.5 (small sums) | defined | – |
| Params | `item1` … `item8` | §3.16 | 7.4 (c) 1–8 | sorry | X2 |
| Params | `exact_coreHyp` | §3.16, §6.1 | 7.4, 7.5 | sorry | X2 |
| Eadd | `Es_le`, `Ebig_le` | §3.16, §6.1 | end of 7.5 | sorry | X2 |
| Eadd | `Eadd_le` | §3.16 | end of 7.5 | **proved** (from the two) | X2 |
| LLT.Kernel | def `Dker` | §3.16 | 8.1 (a) | defined (as `Defs2.lean`) | – |
| LLT.Kernel | `phi_eq_Dker`, `U_eq_integral` | §3.16 | 8.1 (a) | sorry | X1 |
| LLT.Kernel | `Dker_le`, `Dker_ge` | §3.16, D8 | 8.1 (b) | sorry | X1 |
| LLT.Integrals | def `aN` | (added) | 8.1 (a) `a` | defined | – |
| LLT.Integrals | `gauss_cos`, `gauss_fourth` | §3.16, N20 | A5 | sorry | X1 |
| LLT.Integrals | `T1_le`, `T2_le`, `T3_le` | §3.16, N22, N23 | 8.1 (c), (d), (e) | sorry | X1 |
| LLT.Main | `U_gaussian` | §3.16, App. B | Lemma 8.1 | sorry | X1 |
| LLT.Main | `epsU_le` | §3.16, N21 | Lemma 8.1 end | sorry | X1 |
| Edge | `edge_pair` | §3.16, §6.1 | Lemma 8.2 | sorry | X3 |
| Edge | `epsB_le` | §3.16 | §9.3 | sorry | X3 |
| TheoremB | `theoremB_i` | §3.16, App. B | §0.3 (i), §9.2 | sorry | X3 |
| TheoremB | `theoremB_ii` | §3.16, App. B | §0.3 (ii), §9.3 | **proved** (= `epsB_le`) | X3 |
| TheoremB | `theoremB_bracket` | §3.16 | §0.3 (iii) first sentence, §9.1 | sorry | X3 |
| TheoremB | `main_lower` | §3.16 | §9.4 | sorry | X3 |
| TheoremB | `theoremB_iii` | §3.16, App. B | §0.3 (iii), §9.4 | sorry | X3 |
| Range | `range_alpha` | §3.16, N33 | §10.2 | sorry | X4 |
| Range | `last_term_le` | (added) | §10.1 last two paragraphs | sorry | X4 |
| TheoremC | `theoremC'` | §2.10 F5 | §0.4, §10.1 | sorry | X4 |
| TheoremC | `theoremC` | §3.16, App. B | §0.4 | **proved** (from `theoremC'`, `height_spec`) | X4 |
| TheoremC | `theoremC_large` | §3.16 (words) | §0.4 Remark | sorry | X4 |
| TheoremC | `theoremC_tendsto` | §3.16, F8 (words) | §0.4 last sentence, §10.3 | sorry | X4 |
| TheoremC | `theoremC_gaussian` | (added) | §0.4 paragraph after the theorem, §9.4 | sorry | X4 |
| Numbers | `exponent_table` | N36 | §0.2 table, §11 | **proved** (`decide`) | X5 |
| Numbers | `threshold_d2` … `threshold_d6` | N34, O4 | §0.4 Numbers, §11 | sorry | X5 |
| Numbers | `params_table_d2`, `_d3`, `_d4` | N36 | §11 table | sorry | X5 |
| Numbers | `D_d3`, `lam_pow_ten`, `D_d3_pow_ten`, `lam_two_mod_four` | N37 | §0.4, §11 | sorry | X5 |
| Numbers | `Wlow_d3_two`, `Wlow_d3_ten`, `least_powers` | N38 | §0.4, §11 | sorry | X5 |
| Numbers | `beta_cond_iff` | N24 | §0.4 Numbers ((β) needs w ≥ 10⁶D²(C+1)²) | sorry | X5 |
| Numbers | `D_d3_le`, `theoremC_d3` | N39 | §11 last paragraph | sorry | X5 |

Counts per module (definitions / statements / `sorry`): Defs 14/1/1, Threshold 0/5/5, Lambda 0/5/5, Params 1/9/9,
Eadd 0/3/2, LLT.Kernel 1/4/4, LLT.Integrals 1/5/5, LLT.Main 0/2/2, Edge 0/2/2, TheoremB 0/5/4, Range 0/2/2,
TheoremC 0/5/4, Numbers 0/19/18. Total 17/67/63.

## Deviations in form from the blueprint's text (none in meaning of a final statement)

1. **`LLT.Kernel` imports `Defs`** (BLUEPRINT §1.3 has `Core.Uniform` only): `U_eq_integral` uses `cen`, and
   `U_gaussian`/`epsU_le` (LLT.Main) use `sig2`, `cen`, `epsU`, which §1.2 puts in `Defs`. No cycle; `Defs` has only
   definitions and `height_spec`, so X1 still runs against statements only.
2. **Hypotheses added to internal LLT lemmas**: `phi_eq_Dker` takes `0 < b` (false at `b = 0, θ = 0`: `phi 0 0 = 0`,
   `Dker 0 0 = 1`); `Dker_le`, `Dker_ge` take `2 ≤ b` (D8's own hypothesis); `gauss_cos`, `gauss_fourth` take
   `0 < a` (A5's). Each use is at `b ≥ 64`, `a > 0`.
3. **Forms chosen where the blueprint refers only to PROOF:** `T1_le`, `T2_le`, `T3_le` (8.1 (c)–(e)): T₁ as an interval
   integral over `[−θ₀, θ₀]`, T₂ as the two interval integrals over `[−1/2, −θ₀]`, `[θ₀, 1/2]`, T₃ as
   `2·∫_{Ioi θ₀}` (the written `∫_{|θ|>θ₀}`, by evenness); `aN b N := π²N(b² − 1)/6` is named. X1 may restate these
   three freely (no final statement depends on them). `item1`…`item8` are 7.4 (c) 1–8 written out with the binders
   `hd hb hκ hA` (and `hw : Wlow ≤ w` for items 4, 8, which need it); item 6 keeps the written `log_b(2π)` (the proof
   may use `≤ 1`, N5). `exact_coreHyp` takes all of `HypB` (it needs `hd hb hκ hA hw`, not `PD`). `Esm` is the
   blueprint's inline `Es`. `edge_pair` takes `2D ≤ w` (needed for `c_{N+2D} = c_w`); `epsB_le` has exactly the
   hypotheses of `theoremB_ii`. `K_of_B0` also returns `151 < ln b` (7.4 (b)).
4. **`range_alpha` takes `a' ≤ log₂ w` instead of `a' ≤ log₂ b`** (and `A = max 1 (log_b w)` with `b ≤ w`): a
   weaker hypothesis, so a stronger lemma; it is what §10.2 uses (`a' ≤ 1.4427 ln w`), and it serves both
   `theoremC` (`a' ≤ log₂ b ≤ log₂ w`) and `theoremC_large` (`2^{a'} ≤ w`).
5. **Added statements not named in the blueprint:** `height_spec` (what F5 needs to derive `theoremC` from
   `theoremC'`), `params_D_primePow` (§0.3's parenthesis), `last_term_le` (§10.1's bound on the last term, both
   cases), `theoremC_gaussian` (§0.4's paragraph after Theorem C), `aN`.
6. `theoremB_ii` is proved as `epsB_le` (the blueprint says "`epsB_le` = `theoremB_ii`"); `theoremC` is proved from
   `theoremC'` with `H := height P` (F5: "`theoremC` is its instance").

## Stated by X0, to be audited

| name | the sentence of PROOF it formalises | Lean form |
|---|---|---|
| `theoremC_large` | §0.4 Remark: "Theorem C holds for every integer a′ ≥ 0 with ℓ ≤ b^{a′} when (α) is replaced by w ≥ max(b, 2^{a′}) … and (β) needs no condition on a′." | `theoremC` without `ha2`, with `hcase : max b (2^a') ≤ w ∨ (β)` (β unchanged) |
| `theoremC_tendsto` | §0.4: "For fixed b and P, ϑ → 0 and η → 0 as m → ∞, uniformly in 0 ≤ C ≤ 0.33√(ln w)." (§10.3) | for `2 ≤ d`, `2 ≤ b`, `natDegree P = d`, `0 < ℓ`, any `a'`: `∀ ε > 0, ∃ m₀, ∀ m ≥ m₀, ∀ w = digits length of P(m)`: `b ≤ w` (case (α) holds) `∧ (b−1)/m ≤ ε ∧ ∀ C ∈ [0, 0.33√ln w]`, the bound on `|ϑ|` of `theoremC` (with `A = max 1 (log_b w)`) is `≤ ε`. With `theoremC` this gives |ϑ|, |η| ≤ ε for all large m, both index sets, uniformly in C. Hypotheses are weaker than Theorem C's (`2 ≤ b`, no `hpos`, no `a' ≤ log₂ b`), so the statement is stronger than the sentence needs. |
| `theoremC_gaussian` | §0.4: "in the window of Theorem C, e^{−(s−c_w)²/(2σ_w²)} ≥ w^{−0.6534001} (§9.4), so U_w(s) = e^{−(s−c_w)²/(2σ_w²)}/(σ_w√(2π))·(1 + r′) with \|r′\| ≤ 0.21·w^{−0.3465999}." | `2 ≤ d`, `B0 d ≤ b`, `64 ≤ w`, `0 ≤ C ≤ 0.33√ln w`, `\|s − c_w\| ≤ Cb√w` ⟹ `∃ r', \|r'\| ≤ 0.21·w^{−0.3465999} ∧ U b w s = exp(−(s − c_w)²/(2σ_w²))/(σ_w√(2π))·(1 + r')`. Theorem C's hypotheses give `w ≥ 64` (case (α): w ≥ b ≥ e^{151}; case (β): w ≥ W_low(1) ≥ 64, item 8). The first form (U_w = (e^{…} + r)/(σ_w√2π), \|r\| ≤ ε_U*(w) ≤ 0.21/w) is `U_gaussian` at N = w with `epsU_le`. |
| `exponent_table` | §0.2 table / §11 columns g_d and 2a + c + 4, d = 2…6 | conjunction of ten equalities (proved by `decide`) |
| `threshold_d2` … `_d6` | §0.4 Numbers / §11: "x₀(g) … rounded up to 0.01 (so b ≥ e^{x̄} is a sufficient condition), and in each case the maximum defining B₀(d) is e^{x₀(g)}"; table rows d = 2…6 | `x̄ − 0.01 < x0 (gE d) ≤ x̄ ∧ B0 d = exp (x0 (gE d)) ∧ B0 d ≤ exp x̄`, x̄ = 151.38, 946.23, 5650.73, 32060.29, 173188.48 |
| `params_table_d2/3/4` | §11 table "Parameters at A = 1, a′ = 0, κ₀ = 1, prime-power b": m₀, K₁, K₂, D(1), c_ρ(1), 10⁶D(1)² | for `IsPrimePow b`: the six equalities; c_ρ(1) exactly (90.1, 88.4 + 17/46, 88.4 + 17/218; the table prints 88.4779… for d = 4); K₁ + 2 is not restated |
| `D_d3` | §11: "D(1) = 167 + ⌈61λ_b⌉" (d = 3, a′ = 0, κ₀ = 1) | for every `b` |
| `lam_pow_ten`, `D_d3_pow_ten` | §0.4/§11: "D = 370 for every power of ten (λ_b = log₂ 10)"; "1.369·10¹¹(C + 1)² (power of ten)" | `j ≥ 1`: `lam (10^j) = log₂ 10`; `D(1) = 370 ∧ 10⁶D(1)² = 136900000000` |
| `lam_two_mod_four` | §11: "the worst family b ≡ 2 (mod 4) (λ_b = L exactly then)" | `b % 4 = 2 → lam b = logb 2 b` |
| `Wlow_d3_two`, `Wlow_d3_ten` | §0.4/§11: "W_low = … 7,639,836 at b = 2^{1366} and 7,636,277 at b = 10^{411}" | two equalities of naturals (checked by hand: ⌈c_ρ·1366⌉ = 121260, ⌈c_ρ·411 log₂ 10⌉ = 121199) |
| `least_powers` | §11: "the least power of 2, resp. of 10, that is ≥ e^{946.23} (ln 2^{1365} = 946.15 < … ≤ ln 2^{1366}; ln 10^{410} = 944.06, ln 10^{411} = 946.36)" | `2^1365 < e^{946.23} ≤ 2^1366 ∧ 10^410 < e^{946.23} ≤ 10^411` |
| `beta_cond_iff` | §0.4: "(β)'s condition λ ≤ 10⁻³ needs w ≥ 10⁶D²(C + 1)²" | `0 ≤ C, 0 ≤ D, 0 < w`: `(C+1)D/√w ≤ 1/1000 ↔ 10⁶D²(C+1)² ≤ w` (with the tables this gives 5.1984·10¹⁰(C+1)² and 1.369·10¹¹(C+1)²) |
| `D_d3_le` | §11: "d = 3, a′ = 0, κ₀ = 1, prime power, every A ≥ 1 … D(A) ≤ 67.6A + 190.1" | `IsPrimePow b → 1 ≤ A → D(A) ≤ 67.6A + 190.1` |
| `theoremC_d3` | §11: "Theorem C's error is then \|ϑ\| ≤ 5700(C+1)/√w + … (case (β), w < b), \|ϑ\| ≤ 25(C+1)(67.6·log_b w + 190.1)/√w + … (case (α), w ≥ b)" | `theoremC` at d = 3, a′ = 0 (`ℓ ≤ 1`), `IsPrimePow b`, with the first error term replaced by `if w < b then 5700(C+1)/√w else 25(C+1)(67.6 log_b w + 190.1)/√w` |

Not stated (decide if wanted): the "≈ 2^{218.40}" approximations (N35; not theorems, as §11 says); the instance
"a′ := ⌈log_b ℓ⌉" of the Remark (it is `theoremC_large` with `a' = Nat.clog b ℓ.toNat`); the converse "λ_b = 1 ⟹ b is
a prime power" of §0.1 (used nowhere); the side facts of 7.4 (b) "12 ≤ b^{1/2}, 13.62 ≤ b^{1/15}, b² − 1 ≥ 10^{131}"
(replaced by N2: `K_of_B0` gives 2^151 ≤ b).

## Comparison, clause by clause, of the compiled final statements with PROOF §0.3, §0.4

Definitions first (they carry the meaning): `params` is §0.3 term by term (m₀ with `Nat.ceil` of a positive real =
⌈·⌉; K₁, K₂, τ₁, Y with **real** m₀/3 (checked by `rfl`), c_ρ = 17Y, D with ⌈λ_bK₁⌉ and ⌈2.2A + m₀/3⌉,
W_low = 2D + (K₁ + 2)⌈c_ρ·log₂ b⌉); `epsU` is ε_U*(N) (real N − 1, zpow 2^{1−N}); `uB, nuP, nuM, epsB` are u, ν₊, ν₋,
ε(b, w, s) with y₀ = s − c_w, N = w − 2D, X = D(b − 1) (the natural subtraction w − 2D is honest because W_low ≥ 2D
and W_low ≤ w is a hypothesis); `B0` is max(e^{x₀(g)}, 2^{2a+c+4}, e^{40}) with `x0` characterised by `x0_spec`; `lam`
is λ_b; `height` is H. Equivalent.

**Theorem B** (`HypB` + `theoremB_i/ii/iii/bracket`):

| written | Lean | verdict |
|---|---|---|
| d ≥ 2 | `hd : 2 ≤ d` | equivalent |
| b ≥ B₀(d) an integer | `b : ℕ`, `hb : B0 d ≤ b` (real) | equivalent |
| P ∈ ℤ[X] of degree d, 1 ≤ ℓ ≤ b^{a′}, a′ ≥ 0 integer | `PD.deg : natDegree = d`, `PD.lead_pos`, `PD.lead_le`, `a' : ℕ` | equivalent |
| I = {m₁, …, m₁ + M − 1}, M ≥ 1 | `m₁ : ℤ`, `M : ℕ`, averages over `t < M` of `m₁ + t`; M ≥ 1 not stated: forced by `PD.size` (b^w ≥ 1, d ≥ 1 ⟹ M ≠ 0) | equivalent |
| w ≥ 1 integer, 0 ≤ P(n) < b^w on I | `w : ℕ`; `PD.range`; w ≥ 1 forced by `Wlow ≤ w` (W_low ≥ 2D ≥ 2) | equivalent |
| κ₀ ∈ {1, …, g} | `hκ : 1 ≤ κ₀ ∧ κ₀ ≤ gE d` | equivalent |
| (S) 2ℓM^d ≥ b^{w−κ₀} | `PD.size : b^w ≤ 2ℓM^d·b^{κ₀}` (ℤ) | equivalent (multiply by b^{κ₀} > 0; also when κ₀ > w) |
| A ≥ 1 real, W_low ≤ w ≤ b^A | `hA`, `hw` (`(w:ℝ) ≤ (b:ℝ)^A`, rpow) | equivalent |
| s_P(n) = Σ_{i<w} digit_i(P(n)); Pr_{n∈I} | `sP b w P m₁ t` (`dsum` of `toNat`, nonnegative by PD.range); `prob M` | equivalent |
| ν_I(s), R_P(s), U_w(s) | `nu` (congruence mod b − 1 over t < M), `RP` (count over residues 0…b−2), `U` (count of digit strings / b^N) | equivalent |
| (i) s an integer, hypothesis e^{−ν₋} > ε_U e^u; conclusion \|Pr − (b−1)νU_w\| ≤ ε·(b−1)νU_w + 2b^{−1.2A−3/2} | `s : ℤ`, `hpos` (strict, same quantities), same conclusion, `(b:ℝ)^(-1.2*A - 3/2)` rpow | equivalent |
| (ii) \|s − c_w\| ≤ Cb√w, 0 ≤ C ≤ 0.33√(ln w), λ = (C+1)D/√w ≤ 10⁻³ ⟹ hypothesis of (i) and ε ≤ 25λ + 0.43w^{−1/3} | `hs, hC0, hC, hlam`; conclusion `hpos ∧ epsB ≤ 25·λ + 0.43·w^(−1/3)` | equivalent |
| (iii) bracket (b−1)ν ∈ [R_P(1 − η_I), R_P(1 + η_I)], η_I = (b−1)/M < 2b^{1−(w−κ₀−a′)/d} | `theoremB_bracket`: \|(b−1)ν − R_P\| ≤ R_P·(b−1)/M ∧ (b−1)/M < 2b^{1−(w−κ₀−a′)/d}; needs only `HypB`, as written (no window) | equivalent |
| (iii) under (ii)'s hypotheses: R_P = 0 ⟹ Pr = 0 = ν | first conjunct, under the same hypotheses | equivalent |
| otherwise (b−1)νU_w ≥ 1.36b^{−1}w^{−1.1535} and Pr = (b−1)νU_w(1 + ϑ), \|ϑ\| ≤ 25λ + 0.43w^{−1/3} + 1.48b^{−1.2A−1/2}w^{1.1535} | second conjunct, `RP ≠ 0 →` both | equivalent |
| and 1.48b^{−1.2A−1/2}w^{1.1535} ≤ 1.48b^{−1/2} | third conjunct (under all hypotheses of (iii); true already under `HypB`) | equivalent |

**Theorem C** (`theoremC`):

| written | Lean | verdict |
|---|---|---|
| d ≥ 2; b ≥ B₀(d) an integer | `hd`, `b : ℕ`, `hb : B0 d ≤ b` | equivalent |
| P ∈ ℤ[X] of degree d, ℓ ≥ 1, P(n) ≥ 0 for every integer n ≥ 0 | `hdeg`, `hlead : 0 < leadingCoeff`, `hpos : ∀ n : ℕ, 0 ≤ P.eval n` | equivalent |
| a′ ≥ 0 integer, ℓ ≤ b^{a′}, a′ ≤ log₂ b | `a' : ℕ`, `ha'`, `ha2 : (a':ℝ) ≤ logb 2 b` | equivalent |
| H := max(1, \|γ₀\|, …, \|γ_{d−1}\|), m ≥ (dH)² an integer | `height P` (= max 1 (sup_{i<natDegree} \|coeff i\|)), `hm : (d·height P)² ≤ m`, `m : ℕ` | equivalent |
| w := number of base-b digits of P(m) | `hw : w = (Nat.digits b (P(m)).toNat).length` (P(m) ≥ 0 by hpos, > 0 by Lemma 10.1) | equivalent |
| A := max(1, log_b w); D := D(A), W_low(1), D(1) with κ₀ = 1 | `hA : A = max 1 (logb b w)`; `params d b a' 1 A`, `params d b a' 1 1` | equivalent |
| 0 ≤ C ≤ 0.33√(ln w); s integer, \|s − w(b−1)/2\| ≤ Cb√w | `hC0, hC`, `s : ℤ`, `hs` with `cen b w = w(b−1)/2` | equivalent |
| (α) w ≥ b or (β) W_low(1) ≤ w < b and (C+1)D(1)/√w ≤ 10⁻³ | `hcase` | equivalent |
| #{0 ≤ n < m : s_b(P(n)) = s}; "the same for {1, …, m} (ν over {1, …, m})" | `count` over `Ico m₁ (m₁ + m)`, `m₁ : ℕ`, `m₁ ≤ 1`; `nu b P m₁ m s`; s_b = `(Nat.digits b ·).sum` (Mathlib's) | equivalent (both index sets in one statement) |
| = 0 if R_P(s) = 0 | `RP b P s = 0 → count = 0` | equivalent |
| otherwise count = m(b−1)ν_mU_w(1 + ϑ), \|ϑ\| ≤ 25(C+1)D/√w + 0.43w^{−1/3} + 1.48b^{−1/2}w^{−0.0465} | `RP ≠ 0 → ∃ ϑ, …` | equivalent |
| (b−1)ν_m(s) = R_P(s)(1 + η), \|η\| ≤ (b−1)/m (in the "otherwise" display) | first conjunct, **for every s** (also when R_P(s) = 0, where η = 0 works) | equivalent (Lean slightly stronger in form) |
| "For fixed b and P, ϑ → 0 and η → 0 …" | `theoremC_tendsto` (above) | stated by X0; to be audited |
| Gaussian form of U_w(s) in the window | `U_gaussian` (N = w), `epsU_le`, `theoremC_gaussian` | stated; the last by X0 |
| Remark | `theoremC_large` | stated by X0 |

**No clause of `theoremC`, `theoremB_i`, `theoremB_ii`, `theoremB_iii` is weaker than the written theorem; none is
vacuous** (every hypothesis is satisfiable: e.g. P = X^d, b a power of 2 above B₀(d), m large, s = round(c_w)). The
only differences are of form: the bundled `HypB`, M ≥ 1 and w ≥ 1 implied rather than stated, (S) multiplied out,
the bracket of (iii) as its own theorem, the η clause unconditional in s.

## For the director

1. **Import graph (§1.3):** the LLT chain cannot import only `Core.Uniform`: `cen`, `sig2`, `epsU` live in `Defs`
   (§1.2). Done: `LLT.Kernel` imports `Defs` (Deviation 1). Harmless for parallelism.
2. **`epsB_le` (= `theoremB_ii`, X3) sits in `Edge`, which per §1.3 imports only `LLT.Main` and `Defs`**, but §9.3
   uses D ≥ 60 and N ≥ 64 (Lemma 7.4 (c) 5, 8 → `Params`) and b ≥ 2^151 (`K_of_B0` → `Threshold`). The X3 runner can
   re-derive them from the definitions, or add `import DigitSumExact.Params` to `Edge` (no cycle). I left the graph as
   designed; recommend allowing that import.
3. **`range_alpha` generalised** to `a' ≤ log₂ w` (Deviation 4) so that `theoremC_large` needs no second range lemma.
4. **Statements added beyond §3.16:** `theoremC_gaussian` (§0.4 contains the sentence; the blueprint did not list
   it), `height_spec`, `params_D_primePow`, `last_term_le`. Decide whether `theoremC_gaussian` belongs in the
   final list (it is in `Check.lean`).
5. **O4:** `threshold_d5`, `threshold_d6` are stated (two of the ten expensive evaluations each, N34); dropping them
   at X5 needs your decision.
6. **`theoremC_tendsto` is stronger than the written sentence needs** (`2 ≤ b` instead of `B0 d ≤ b`, no `hpos`, no
   `a' ≤ log₂ b`). It is true in that generality (D(A) = O_b(log w) for any b ≥ 2, §10.3), but if X4 finds the
   `2 ≤ b` form costly, `B0 d ≤ b` may be added without weakening anything that the written sentence says.
7. Nothing in the blueprint's definitions of §2.10 or in the five final statements of Appendix B was found
   inconsistent with PROOF §0.3–§0.4; every one compiled verbatim. Minor: §3.16's `Dker_le`/`Dker_ge`,
   `phi_eq_Dker`, `gauss_*` omit hypotheses that D8/A5 state (Deviation 2); §11's table value c_ρ(1) = 88.4779… for
   d = 4 is 88.4 + 17/218 exactly (stated exactly).

## Requests

None.

## Next

X1 (`LLT.*`, the riskiest; independent of everything but the statement `U_char` of the core and the definitions),
X2 (`Threshold, Lambda, Params, Eadd`) in parallel, in clones `dx-x1`, `dx-x2`. Then X3, X4, X5 as §7 says.

## Director's decisions on runner X0's items (2026-12-11 18:57 UTC)

1. `Edge` may import `Params` (for `epsB_le`): accepted.
2. `theoremC_gaussian` (Theorem C with the Gaussian main term, the parenthesis after the statement in §0.4 read
   with Lemma 8.1) stays as an **extra** statement: prove it after X4 if it is short; it is not part of the
   definition of done.
3. The thresholds for d = 5, 6 in `Numbers` (open choice O4): try them at X5; if `norm_num` cannot close one in
   reasonable time, it is removed from the final list **and listed in the package README as not proved**, never
   left as `sorry` and never dropped silently.
4. `theoremC_tendsto` (it takes `2 ≤ b`) and `theoremC_large` were stated by X0 from the written sentences: the
   audit (X6) compares them with §0.4 and its Remark; a runner who proves them and finds the form wrong reports
   it before changing it.
5. The forms X0 chose for `T1_le`, `T2_le`, `T3_le` are internal: the runner of X1 may restate them, keeping
   `U_gaussian` and `epsU_le` exactly as they are.
6. **Sharing the package:** as in the crude package: `~/research/leanc/digitsum-exact/` is the integration
   repository; each runner works in its own clone `~/research/leanc/dx-<milestone>` with
   `ln -s ../../digitsum-crude/.lake/packages dx-<milestone>/.lake/packages`, and hands in under the lock
   `~/research/leanc/integration.lock`. Until the crude package is reported complete in `LEANC/README.md`, run
   every build of a clone of this package under that lock too (a build can rebuild modules of
   `../digitsum-crude` in that repository's own build directory).


## Runner X1 (from 2026-12-11 19:05 UTC): `LLT.Kernel`, `LLT.Integrals`, `LLT.Main`

Clone `~/research/leanc/dx-x1` (eventeo). Builds under the lock (crude package not yet complete).

### Proof plan (written before proving; Mathlib names checked by grep in v4.36.0)

**Form of `U_eq_integral`: kept as X0 stated it (real integrand, interval integral).** Route: everything real
after one pointwise identity, so no complex integral is ever taken.

Kernel:
- `phi_eq_Dker`: θ = 0 by `phi_zero`; θ ≠ 0: with w := cexp(πiθ), `geom_sum_mul` on q = w² = ee θ gives
  (Σ_{a<b} q^a)(q − 1) = q^b − 1; q − 1 = w·2i·sin(πθ), q^b − 1 = w^b·2i·sin(πbθ) (`Complex.sin` unfolded,
  `Complex.ofReal_sin`); sin(πθ) ≠ 0 for 0 < |θ| ≤ 1/2 (`Real.sin_pos_of_pos_of_lt_pi` / odd).
- helper `Dker_pow_eq_sum` (new, internal): for |θ| ≤ 1/2, `Dker b θ ^ N = Σ_{y ∈ Icc 0 (N(b−1))} U b N y ·
  cos(2πθ(y − c_N))`: `U_char` at θ, `phi_eq_Dker`, multiply by ee(−Nθ(b−1)/2), real parts (`Complex.ofReal`,
  `Complex.exp_ofReal_mul_I_re`). Consequences: `Dker` is continuous on [−1/2, 1/2] (N = 1), hence every interval
  integrability side goal is `ContinuousOn.intervalIntegrable`.
- `U_eq_integral`: rewrite the integrand on `uIcc` by the helper times cos (`intervalIntegral.integral_congr`),
  product-to-sum cos·cos = (cos(+) + cos(−))/2 (or directly: Re of ee(θ(y−c))·ee(−θ(x−c)) = cos(2πθ(y − x))),
  `intervalIntegral.integral_finsetSum`, ∫_{−1/2}^{1/2} cos(2πkθ) = [k = 0] (`integral_cos`,
  `intervalIntegral.integral_comp_mul_left`, `Real.sin_int_mul_pi`), `U_support` for x outside Icc.
- `Dker_le`, `Dker_ge` (D8): `Real.tendsto_euler_sin_prod` at bθ and θ, `Tendsto.div` (limit sin(πθ)·… ≠ 0),
  so 𝒟 = lim ∏_{k<n} ρ_{k+1}; (U) ρ_k ≤ 1 − (b²−1)θ²/k² ≤ exp(..) (`Real.add_one_le_exp`), `Real.exp_sum`,
  `hasSum_zeta_two.tendsto_sum_nat` (shifted index: `HasSum` over ℕ includes n = 0 with 1/0² = 0),
  `le_of_tendsto_of_tendsto'`. (L) instead of `Real.abs_log_sub_add_sum_range_le`: exp(u + (2/3)u²)(1 − u) ≥ 1
  for 0 ≤ u ≤ 1/4 from `Real.quadratic_le_exp_of_nonneg` and a polynomial inequality (nlinarith), and
  1 − v ≤ exp(−v); then `hasSum_zeta_four`. Positivity: sin of same sign (`Real.sin_pos_of_pos_of_lt_pi`).

Integrals:
- `gauss_cos`: `fourierIntegral_gaussian` (b = a, t = 2πy), take real parts: re ∫ = ∫ re
  (`integral_re` / `reCLM.integral_comp_comm`), `Complex.exp_ofReal_mul_I_re`; `(π/a)^(1/2:ℂ)` to `√(π/a)` by
  `Complex.ofReal_cpow`, `Real.sqrt_eq_rpow`.
- `gauss_fourth`: `integral_comp_abs` (θ⁴ = |θ|⁴) + `integral_rpow_mul_exp_neg_mul_rpow` (p = 2, q = 4) +
  `Real.Gamma_nat_add_half 2` (Γ(5/2) = 3√π/4).
- `T1_le`: pointwise 0 ≤ e^{−aθ²} − 𝒟^N ≤ e^{−aθ²}·(π⁴/135)N b⁴θ⁴ (`Dker_le`, `Dker_ge`, `pow_le_pow_left₀`,
  1 − e^{−t} ≤ t), `intervalIntegral.integral_mono_on`, interval ≤ line (`setIntegral_le_integral`,
  `integrable_rpow_mul_exp_neg_mul_sq`), `gauss_fourth`; arithmetic with σ√(2π) = √(a/π), N16.
- `T2_le`: left half = right half (`intervalIntegral.integral_comp_neg`, 𝒟 even); split at 1/b
  (`integral_add_adjacent_intervals`); on [θ₀, 1/b] 𝒟 ≤ e^{−0.4111} (`Dker_le`, N17, `Real.pi_gt_d6`); on [1/b, 1/2]
  |𝒟| ≤ 1/(2bθ) (`Real.mul_le_sin`); N22 by `intervalIntegral.integral_comp_mul_left` + `integral_zpow`; N18.
- `T3_le`: e^{−aθ²} ≤ (θ/θ₀)e^{−aθ²} on Ioi θ₀ (`setIntegral_mono_on`), N23 by
  `integral_Ioi_of_hasDerivAt_of_tendsto` with primitive −e^{−aθ²}/(2a), `integrable_mul_exp_neg_mul_sq`; N19.
  May be restated if Main's split of ∫_ℝ needs another shape (internal; decision 5).

Main:
- `U_gaussian`: σ√(2π)·Γ(y) = e^{−y²/(2σ²)} (`gauss_cos`, a = 2π²σ²); I = ∫_{−1/2}^{−θ₀} + ∫_{−θ₀}^{θ₀} + ∫_{θ₀}^{1/2}
  (`integral_add_adjacent_intervals`); Γ = ∫_{Icc} + ∫_{Iio −θ₀} + ∫_{Ioi θ₀} (`integral_add_compl`,
  `setIntegral_union`); |cos| ≤ 1; the Iio part equals the Ioi part (`integral_comp_neg_Ioi`,
  `integral_Iic_eq_integral_Iio`); then T1 + T2 + T3.
- `epsU_le` (N21): 2^{−N} ≤ e^{−0.4111N} (ln 2 > 0.4111, `Real.log_two_gt_d9`), √N ≤ N, so
  N·(ε_U* − 0.2001/N) ≤ 3N²e^{−0.4111N}; e^{0.4111N} ≥ (0.4111N)⁸/8! (`Real.pow_div_factorial_le_exp`) ≥ 400N² for
  N ≥ 64.


## Runner X2 (from 2026-12-11 19:15 UTC): `Threshold`, `Lambda`, `Params`, `Eadd`

Clone `~/research/leanc/dx-x2` (eventeo). Not mine: `height_spec` (Defs, X4). `params_D_primePow` (Lambda) is mine.

### Proof plan (written before proving)

Threshold (φ(x) := x − 3g·ln(x + 4)):
- `phi_g_strictMono`: φ(y) − φ(x) = (y − x) − 3g·ln((y+4)/(x+4)); `Real.log_lt_sub_one_of_pos` (t ≠ 1) gives
  ln((y+4)/(x+4)) < (y − x)/(x + 4) ≤ (y − x)/(3g) since x + 4 ≥ 3g > 0.
- `x0_spec`: φ(3g − 4) = 3g − 4 − 3g·ln(3g) < 0 (ln 30 > 1: e < 30); φ(X) ≥ 0 at X := e^g − 4 (φ = e^g − 4 − 3g²,
  e^g ≥ g⁴/24 by `Real.pow_div_factorial_le_exp`, g ≥ 10); `intermediate_value_Icc` (φ continuous on [3g−4, X],
  `ContinuousOn.log` with x + 4 > 0) gives c, c ≠ 3g − 4; S = {c ≤ x}-part by strict monotonicity, so
  `IsLeast S c` and `IsLeast.csInf_eq`; uniqueness by trichotomy + strict monotonicity.
- `x0_gt`: if 3g − 4 ≥ 151 done; else φ(151) = 151 − 3g·ln 155 < 0 because ln 155 > 151/30 ⟸ e^{151/30} < 155
  (N1: e⁵ < 2.7182818286⁵ by `Real.exp_one_lt_d9`, e^{1/30} ≤ 30/29 by `Real.one_sub_le_exp_neg`), then strict mono.
- `B0_le_iff`: max ≤ b ⟺ each; e^{x₀} ≤ b ⟺ x₀ ≤ ln b (`Real.exp_le_iff_le_log`) ⟺ (3g − 4 < ln b ∧ 0 ≤ φ(ln b)) by
  `x0_spec` + strict mono; (2:ℝ)^n ≤ b ⟺ 2^n ≤ b by `Nat.cast_le`; e^40 ≤ b ⟺ 40 ≤ ln b.
- `K_of_B0`: from `B0_le_iff`: (K) by `Real.log_pow`, `Real.log_le_log_iff`/`Real.exp_log`; 151 < ln b from
  x₀ > 151 and x₀ ≤ ln b; 2^151 ≤ b from b = e^{ln b} ≥ e^151 ≥ 2^151 (`Real.add_one_le_exp` at 1: e ≥ 2), cast.
Lambda:
- `one_le_lam`: pick p ∈ primeFactors; p^{v_p(b)} ∣ b so v·ln p ≤ ln b (`Nat.ordProj_le`); `Finset.le_sup'`.
- `lam_le_logb`: `Finset.sup'_le`; each term ≤ ln b/ln 2 as v ≥ 1, ln p ≥ ln 2 (`Real.logb` unfolds to ln b/ln 2).
- `lam_prime_pow`: primeFactors (p^j) = {p} (`Nat.primeFactors_prime_pow`), factorization = j, `Real.log_pow`.
- `stabIndex_lam`: δ ≠ 0; `Nat.factorization_le_iff_dvd`; for p ∣ b: p^v ≤ δ ≤ b^K ⟹ v·ln p ≤ K ln b ≤
  Λ·v_p(b)·ln p (Λ ≥ λK, λ ≥ ln b/(v_p(b) ln p) by `le_sup'`); for p ∤ b, v_p(δ) = 0 since δ ∣ b^i.
- `params_D_primePow`: `isPrimePow_nat_iff`, `lam_prime_pow`, `one_mul`, `Nat.ceil_natCast`.
Params (g ≥ 10, e ≤ f, e ≥ 2 from `expo_props`/`expE_ge_two`; 2^{2a+c+4} ≤ b and 2^151 ≤ b from `K_of_B0`):
- item1: 2^a ≤ b, 2^{c+1} ≤ b in ℕ; `pow_mul`, `gcongr`, `ring` (as `crude_hQ`).
- item2: clog upper by `Nat.clog_le_iff_le_pow`; p₀ lower by b^{2K₁−2} < 2Q² (`Nat.lt_clog_iff_pow_lt` or the
  contrapositive of `Nat.clog_le_iff_le_pow`); sum by omega.
- item3: clog_b n ≤ log_b n + 1 (`Nat.pow_pred_clog_lt_self`, `Real.logb_lt_logb_iff`), log_b of products,
  (2a + c + 4)·log_b 2 ≤ 1 from 2^{2a+c+4} ≤ b.
- item4, item5: ⌈λK₁⌉ ≥ K₁ (`one_le_lam`, `Nat.le_ceil`), K₂ + a' ≥ K₁ (f ≥ e), omega.
- item6: ⌈·⌉ ≥ ·, τ₁ ≤ a'/15 + 0.4, log_b(2π) ≤ 1 (2π < b), linarith.
- item7: `Nat.le_ceil`, division by g > 0, linarith.
- item8: omega for the ℕ parts (`Nat.le_div_iff_mul_le`); x·y ≥ x + y with x = K₁+2, y = ⌈c_ρL⌉ ≥ Y ≥ 2 (L ≥ 1).
- `exact_coreHyp`: fields as BLUEPRINT §6.1; `hsmall`: `G_pow_le` with k = 3 gives X³ ≤ T_{j+1} = 2T_j for
  X := G^{p+s−c₀}, so X ≤ 1.26·T_j^{1/3} (1.26³ ≥ 2; no 2^{1/3}); T_j^{1/3}/T_j = b^{−2m₀/3}·r^j with
  r = 2^{−2/3} ≤ 0.63 (0.63³ ≥ 1/4); geometric sum ≤ 1/(1 − 0.63); 2·1.26/0.37 ≤ 6.82.
Eadd:
- `Es_le`: G^n ≤ b^{n/(3g)} from (K); exponent ≤ −1.2A − 5/3 + 1/g by item7; 6.82 ≤ b^{1/15} ≤ b^{1/6−1/g}
  (6.82^15 ≤ 2^151 ≤ b).
- `Ebig_le`: G^{p₀+s₀} ≤ b^{m₀/3+τ₁} (item2, (K)); the three terms ≤ b^{−Y}: (i) item6 with 2π = b^{log_b 2π},
  N' ≤ w ≤ b^A; (ii) N_ρ ≥ 17YL, (24/25)^17 ≤ 1/2, 2^L = b; (iii) item8; then 6·b^{−1.2A−2} ≤ b^{−1.2A−3/2} (36 ≤ b).

### X1 result (2026-12-11 19:26 UTC): complete, no `sorry` in `LLT.Kernel`, `LLT.Integrals`, `LLT.Main`

Integration repository at `20c50de` (merge with X2's hand-in), full `lake build` exit 0 under the lock;
`#print axioms` for `U_gaussian` and `epsU_le`: `[propext, Classical.choice, Quot.sound]`. 987 lines in the three
modules. **Every statement kept exactly as X0 compiled it** (including the internal `T1_le`, `T2_le`, `T3_le`,
`phi_eq_Dker`, `U_eq_integral`, `Dker_le`, `Dker_ge`, `gauss_cos`, `gauss_fourth`); `U_gaussian` and `epsU_le`
diffed against `cd6a8e5`: identical. No deviation, no request, no import of the crude library.

| module | statement | status | how |
|---|---|---|---|
| Kernel | `phi_eq_Dker` | proved | `geom_sum_mul`, helpers `ee_half_sub` (ee(t/2) − ee(−t/2) = 2i sin πt), `ee_sub_one`, `ee_natMul` |
| Kernel | `U_eq_integral` | proved | real form kept; `Dker_pow_mul_cos` (pointwise real part of `U_char`), `integral_cos_int`, `intervalIntegral.integral_finsetSum`, `Finset.sum_ite_eq'`, `U_support` |
| Kernel | `Dker_le`, `Dker_ge` | proved | **D8 as written**: `Dker_tendsto` (Euler product, ratio of the two `Real.tendsto_euler_sin_prod`), `rho_le`, `rho_ge`, `tendsto_sum_inv_pow` + `hasSum_zeta_two/four`, `le_of_tendsto_of_tendsto'`; (L) without `Real.abs_log_sub_add_sum_range_le`: `one_sub_ge_exp` (e^{−u−(2/3)u²} ≤ 1 − u, 0 ≤ u ≤ 1/4) from `Real.quadratic_le_exp_of_nonneg` + one `nlinarith` |
| Integrals | `gauss_cos` | proved | `fourierIntegral_gaussian`, `integrable_cexp_quadratic`, `integral_re`, `RCLike.re_to_complex`, `Complex.ofReal_cpow` |
| Integrals | `gauss_fourth` | proved | `integral_comp_abs`, `integral_rpow_mul_exp_neg_mul_rpow` (p = 2, q = 4), `Real.Gamma_nat_add_half 2` |
| Integrals | `T1_le` | proved | `T1_pt` (pointwise), `intervalIntegral.integral_mono_on`, `setIntegral_le_integral`, `integrable_pow4_gauss`, `sig_eq` (σ√(2π) = √(a/π)), `rpow_neg_five_halves` |
| Integrals | `T2_le` | proved | `Dker_neg` + `integral_comp_neg` (left = right), split at 1/b, `Dker_near` (`n17`), `Dker_far` (`Real.mul_le_sin`), `n22` (`integral_comp_mul_left` + `integral_zpow`), √(π/6) ≤ 0.7237 from `Real.pi_lt_d6` |
| Integrals | `T3_le` | proved | `integral_Ioi_mul_gauss` (`integral_Ioi_of_hasDerivAt_of_tendsto'`), `integral_Ioi_gauss_le`, `aN_theta0` |
| Main | `U_gaussian` | proved | `U_eq_integral`, `gauss_cos`, three interval pieces, `integral_add_compl` on `Icc (−θ₀) θ₀`, `integral_compl_gauss` (= 2∫_{Ioi}), `abs_interval_le`, T1 + T2 + T3 |
| Main | `epsU_le` | proved | `two_pow_ge_exp` (`Real.log_two_gt_d9`), `exp_ge_sq` (e^{0.4111t} ≥ 304t², t ≥ 64, from `Real.pow_div_factorial_le_exp` with n = 8), √N ≤ N |

New internal lemmas (all in the three modules): Kernel `ee_half_sub ee_sub_one ee_natMul ee_ne_zero sin_pi_ne_zero
ee_re Dker_pow_mul_cos integral_cos_int tendsto_sum_inv_pow rho_le one_sub_ge_exp rho_ge Dker_tendsto Dker_pos`;
Integrals `aN_pos sig_eq n17 aN_theta0 integral_Ioi_mul_gauss integral_Ioi_gauss_le Dker_contOn Dker_neg
integrable_pow4_gauss T1_pt rpow_neg_five_halves Dker_far Dker_near n22`; Main `compl_Icc_eq integral_compl_gauss
abs_integral_compl_le abs_interval_le two_pow_ge_exp exp_ge_sq`.

**Useful for X3 (`Edge`):** `sig_eq` (σ_N√(2π) = √(aN/π)), `aN_pos`, `Dker_contOn`; the bound σ_N√(2π) ≤ 0.7237·b√N
is proved inline in `T2_le` (`hS`), not exported: copy it or export it if §9.4 needs it.

**Pitfalls met:** `Finset.prod_le_prod` is the ordered-monoid one (use `prod_le_prod₀`); `Set.compl_Icc` does not
exist (proved `compl_Icc_eq`); `intervalIntegral.integral_finsetSum` (not `integral_finset_sum`);
`integral_comp_abs` needs `(f := …)` to rewrite; `field_simp` normalises `sin (π*b*θ)` to `sin (θ*b*π)` inside
casts, so cancel `sin πθ` by hand (`mul_inv_cancel₀`) instead; `set t : ℝ := N` must be `(N : ℝ)`; `integral_zpow`
leaves `↑(-↑N) + 1`, not `↑(-↑N + 1)`.

Time: 19:05–19:26 UTC (about 20 minutes). Scratch files in `~/research/leanc/dx-x1/x1scratch/` (untracked).


## Runner X3 (from 2026-12-11 19:35 UTC): `Edge`, `TheoremB`

Clone `~/research/leanc/dx-x3` (eventeo). Uses X2's `item4`, `item8`, `exact_coreHyp`, `Eadd_le`, `K_of_B0` as stated.

### Proof plan (written before proving)

Constants: the written intermediate values of §9.3/§9.4 are replaced by cruder ones (allowed, §6.1): only D ≥ 1
(not 60), so w ≥ 10⁶D² ≥ 10⁶, N := w − 2D ≥ 0.99999·w; b² − 1 ≥ 0.99999·b² (b ≥ 2^151); one exponent
κ := 0.6535 for both u and u_w (6·0.1089/0.99999² ≤ 0.6535), so e^u ≤ w^0.6535; q := w^(−1/3) ≤ 1/100.
- `edge_pair` (Lemma 8.2): S := √σ_N²·√(2π) > 0; `U_gaussian` at N, x = s − v; y := s − v − c_N = y₀ + X − v
  (c_w − c_N = X, cast of w − 2D), |X − v| ≤ X ⟹ y₀² − 2|y₀|X ≤ y² ≤ y₀² + 2|y₀|X + X² (nlinarith), so
  e^{−u}e^{−ν₋} ≤ e^{−y²/(2σ²)} ≤ e^{−u}e^{ν₊}; Lo > 0 from hpos × e^{−u}; (Hi−Lo)/Lo = epsB by e^{−u}e^{u} = 1, field_simp.
- `epsB_le` (§9.3): from hlam, √w ≥ 1000(C+1)D ⟹ w ≥ 10⁶D²; helper `u_le` (abstract reals): u ≤ 0.6535·ln w;
  ν₊ ≤ 12.0001λ, ν₋ ≤ 12.0062λ (D²/w ≤ 10⁻³λ), E := ε_U e^u ≤ (0.21/N)·w·w^(−0.3465) ≤ 0.2101·q (`epsU_le`, N ≥ 64);
  numerator ≤ ν₊/(1−ν₊) + ν₋ + 2E (1 − x ≤ e^{−x}), denominator ≥ 1 − ν₋ − E ≥ 0.9858;
  24.153/0.9858 ≤ 25, 0.4202/0.9858 ≤ 0.43.
- `theoremB_i`: `core_B` (invTop d, `exact_coreHyp`) with the pair of `edge_pair` (b ≥ 64 from `K_of_B0`,
  2D ≤ w from W_low, 64 ≤ N from `item8`), then `Eadd_le`.
- `theoremB_bracket`: `nu_bracket` (M ≥ 1 from PD.size); N32: b^{w−κ₀−a'} ≤ 2M^d ≤ (2M)^d (rpow), so b^E ≤ 2M,
  E = (w−κ₀−a')/d, and (b−1)/M < b/M ≤ 2b^{1−E}.
- `main_lower` (§9.4): M ≥ b² (as crude `m_large`: D ≥ K₂ + a' ≥ 2d + κ₀ + a', w ≥ 10⁶D²) ⟹ (b−1)/M ≤ 10⁻³,
  (b−1)ν ≥ 0.999 (`nu_bracket`); `U_gaussian` at N = w with `u_le` and `epsU_le`: S_w U_w ≥ 0.99·w^(−0.6535);
  S_w ≤ 0.7237·b√w (copied from `T2_le`); 0.999·0.99/0.7237 ≥ 1.36, w^(−0.6535)/√w = w^(−1.1535).
- `theoremB_iii`: zero case `RP_zero`; otherwise `main_lower` and `core_rel` with mlow = 1.36b⁻¹w^(−1.1535),
  Eadd = 2b^(−1.2A−3/2), `epsB_le`; Eadd/mlow ≤ 1.48b^(−1.2A−1/2)w^(1.1535) (2/1.36 ≤ 1.48, rpow_add/neg);
  last clause: w^1.1535 ≤ b^(1.1535A) (w ≤ b^A), exponent −0.0465A − 1/2 ≤ −1/2.

### X2 result (19:36 UTC): complete, no `sorry` in `Threshold`, `Lambda`, `Params`, `Eadd`

Integration `725f27a` (after merges of X1's work), full `nice -n 10 lake build` exit 0; `#print axioms` of
`exact_coreHyp`, `Eadd_le`, `item3`, `item6`, `params_D_primePow`, `x0_spec`, `B0_le_iff`:
`[propext, Classical.choice, Quot.sound]`. Clone commits `9964694` (Threshold), `a8af459` (Lambda), `209711c`, `88d2b43`
(Params), `725f27a` (Eadd).

| module | name | status |
|---|---|---|
| Threshold | `phi_g_strictMono`, `x0_spec`, `x0_gt`, `B0_le_iff`, `K_of_B0` | proved |
| Lambda | `one_le_lam`, `lam_le_logb`, `lam_prime_pow`, `stabIndex_lam`, `params_D_primePow` | proved |
| Params | `item1` … `item8`, `exact_coreHyp` | proved |
| Eadd | `Es_le`, `Ebig_le` (and `Eadd_le` as before) | proved |

**Every statement held as X0 stated it: no restated lemma, no deviation, no request.** Every inequality of Lemma 7.4
(c) is true as written in Lean (the real m₀/3, the ceilings, the natural subtraction w − 2D all honest); item 2's
p₀ = 2K₁ − 1 holds with equality (`Nat.clog` pinned from both sides). `Es_le` is tight exactly as written:
1/15 + 1 + 1/g − 8/3 ≤ −3/2 with equality at g = 10.

Public helper lemmas added (usable by X3–X5): Threshold `x0_le_iff` (x₀(g) ≤ t ⟺ 3g − 4 < t ∧ 3g·ln(t+4) ≤ t),
`gE_ge_ten`; Lambda `lam_eq` (the `dif` unfolded); Params `params_m₀ params_K₁ params_K₂ params_τ₁ params_Y params_cρ
params_D params_Wlow` (each `rfl`), `standing` (hd, B0 ≤ b ⟹ (K), ln b > 151, 2^151 ≤ b, 2^{2a+c+4} ≤ b, 10 ≤ g, e ≤ f),
`b_ge_of_B0`, `K₁_le_ceil`, `D_ge` (K₁ + K₂ + a' + ⌈2.2A + m₀/3⌉ + 4 ≤ D), `m₀_ge` (6 ≤ m₀), `Y_ge` (Y ≥ m₀/3 + 1.2A + 2,
Y ≥ 2), `one_le_L`, `two_pows_le`, `r_le` (2^{−2/3} ≤ 0.63), `cube_root_ratio`, `exact_term`; Eadd `G_pow_le_rpow`
(G^n ≤ b^{n/(3g)}).

Pitfalls: `item2 … hd hb hκ hA` leaves `a'` undetermined (it occurs in no hypothesis): pass `(a' := a')`, else omega
fails mysteriously. `set B := (b:ℝ)` makes later `Real.log b` elaborate as `↑b`, not `B`: `gcongr` then fails to close
a side goal with a hypothesis; use `mul_le_mul …` by `exact`. `rw [Real.rpow_add hbR]` rewrites the first match, which
may be on the wrong side: give the arguments. `norm_num` on `x ^ (1/15 * ((15:ℕ):ℝ))` goals derailed (recursion depth
on a mistyped calc): rewrite the exponent to 1 by `show … = 1 by norm_num, Real.rpow_one`. `Real.exp_le_iff_le_log`
does not exist (use `Real.le_log_iff_exp_le (hy : 0 < y)`); `Nat.factorization_eq_zero_of_non_prime` does not exist
(`Nat.factorization_eq_zero_of_not_prime`).

**Next for X2: nothing.** X3 may use `item4`, `item5`, `item8` (N ≥ 64, D ≥ K₁ + K₂ + 2), `standing` (b ≥ 2^151)
for §9.3 (director's decision 1 allows `Edge` to import `Params`).


## Runner X4 (from 2026-12-11 19:45 UTC): `height_spec`, `Range`, `TheoremC`

Clone `~/research/leanc/dx-x4` (eventeo). Uses `theoremB_iii` as X3's skeleton states it (sorry until X3 hands in).

### Proof plan (written before proving)

- `height_spec`: `le_max_left`; `|coeff i| = natAbs` (`Int.abs_eq_natAbs`), `Finset.le_sup` on `range natDegree`,
  `le_max_right`, cast.
- `last_term_le`: if `log_b w ≤ 1` then `A = 1`, `w ≤ b`, and the claim is `w^{1.2} ≤ b^{1.2}` after moving powers
  (`Real.rpow_add`, `Real.rpow_le_rpow`); else `A = log_b w`, `b^{−1.2A} = w^{−1.2}` (`Real.rpow_logb`,
  `Real.rpow_mul`), equality.
- `range_alpha` (§10.2, with cruder intermediate constants, allowed by §6.1): x := ln w ≥ ln b > 151 (`standing`);
  A = log_b w ≤ x/151; a′, L = log₂ b, λ_b ≤ x/ln 2 ≤ 1.4427x (`Real.log_two_gt_d9`, `lam_le_logb`); e ≤ g/2, f ≤ g
  (gE = 2e + f), and g ≤ x/3 from (K) (3g·ln(ln b + 4) ≤ ln b, ln(ln b + 4) ≥ 1) — cruder than the written g ≤ x/15.
  Then m₀ ≤ 0.2x, K₁ ≤ 0.08x², K₂ ≤ 0.07x², D ≤ 0.12x³, Y ≤ 0.2x, ⌈c_ρL⌉ ≤ 5x², W_low ≤ x⁴ ≤ x⁵/120 ≤ e^x = w
  (`Real.pow_div_factorial_le_exp`); C + 1 ≤ x, 1000·(C+1)·D ≤ 120x⁴ ≤ (x/2)^10/10! ≤ e^{x/2} = √w (x⁶ ≥ 151⁶).
  Helper lemmas `m₀_le`, `D_le_real` (D ≤ λK₁ + K₂ + a′ + 2.2A + m₀/3 + 6, any b ≥ 2) shared with `theoremC_tendsto`.
- `theoremC'`: through an internal `theoremC_of_range` taking `hcase : (b ≤ w ∧ a′ ≤ log₂ w) ∨ (β)`, modelled on
  `crude_C`: `polyData_C`, `count_eq`, `nu_bracket` (η), `RP_zero` (zero case); main case: `HypB` with κ₀ = 1 and
  A = max(1, log_b w) (case α: A = log_b w, b^A = w, `range_alpha`; case β: A = 1), `theoremB_iii`, `last_term_le`.
  `theoremC_large` the same with a′ ≤ log₂ w from 2^{a′} ≤ w.
- `theoremC_tendsto`: for w ≥ 1, ln w ≤ 10·w^{0.1} (`Real.log_le_rpow_div`), D ≤ c₀ + c₁·ln w (fixed b, a′, d), so
  the bound is ≤ K·w^{−0.0465}; `tendsto_rpow_neg_atTop` gives W₀; m large gives w ≥ max(b, W₀) as in
  `crude_C_tendsto` (H := 1 + Σ|γ_i|, `poly_size`, `Nat.lt_digits_length_iff`), and (b − 1)/m ≤ ε.
- `theoremC_gaussian` (extra, last): `U_gaussian` at N = w, `epsU_le`, E := e^{−y²/(2σ²)} ≥ w^{−0.6534001} since
  y² ≤ 0.1089·ln w·b²w and b²/(b² − 1) ≤ 1 + 10⁻⁷ (b ≥ 2^151); r′ := (σ√(2π)U − E)/E.

### X3 result (2026-12-11 20:04 UTC): complete, no `sorry` in `Edge`, `TheoremB`

Integration repository at `559283a`, full `lake build` exit 0 under the lock; `lake env lean Check.lean`: the three
standard axioms for `theoremB_i`, `theoremB_ii`, `theoremB_iii`, `theoremB_bracket` (and `theoremC`). Every statement
kept exactly as X0 compiled it (`git diff 20c50de` on the two files removes only `sorry` lines). `Edge` imports
`Params` (director's decision 1). Uses X2's `K_of_B0`, `item4`, `item5`, `item8`, `exact_coreHyp`, `Eadd_le` as stated.

| module | statement | status | how |
|---|---|---|---|
| Edge | `edge_pair` | proved | `U_gaussian` at N = w − 2D, x = s − v; y = y₀ + (X − v), `nlinarith` for the two bounds on y²; Lo > 0 from hpos·e^{−u}; ratio by `div_div_div_cancel_right₀`, `div_eq_div_iff`, `linear_combination` with e^{−u}e^u = 1 |
| Edge | `epsB_le` | proved | helpers below; D ≥ 4 by `simp only [params]; omega`; 2D ≤ w (`item4`), N ≥ 64 (`item8`), b ≥ 2^151 (`K_of_B0`) |
| TheoremB | `theoremB_i` | proved | `core_B` + `edge_pair` + `Eadd_le` |
| TheoremB | `theoremB_ii` | proved (X0: = `epsB_le`) | – |
| TheoremB | `theoremB_bracket` | proved | `nu_bracket` (M ≥ 1 from `PD.size`); N32 by (b^E)^d = b^{w−κ₀−a'} ≤ 2M^d ≤ (2M)^d, `pow_le_pow_iff_left₀` |
| TheoremB | `main_lower` | proved | `M_ge_sq`, `nu_bracket` ⟹ (b−1)ν ≥ 0.999; `U_gaussian` at N = w, `u_le`, `epsU_le`, `S_le`; w^(−1.1535) = w^(−0.6535)·(√w)⁻¹ |
| TheoremB | `theoremB_iii` | proved | `RP_zero`; `core_rel` with mlow = 1.36b⁻¹w^(−1.1535), `eadd_ratio`, `err_le_half` |

New internal lemmas: Edge `u_le` (abstract u ≤ 0.6535·L), `rpow_third_le` (w ≥ 10⁶ ⟹ w^(−1/3) ≤ 1/100),
`exp_le_mul_third` (e^u ≤ w·w^(−1/3)), `nuP_bound` (ν₊ ≤ 12.001λ), `nuX_bound` (X²/(2σ²) ≤ 0.007λ), `quot_bound` (the
quotient and hpos); TheoremB `S_le` (σ_N√(2π) ≤ 0.7237·b√N, copied from `T2_le`'s `hS`), `w_ge_sq` (λ ≤ 10⁻³ ⟹
w ≥ 10⁶D², √w ≥ 1000D), `M_ge_sq` (M ≥ b², as the crude `m_large`), `err_le_half`, `eadd_ratio`.

**Constants:** §9.3 and §9.4 close with the written final constants (25, 0.43, 1.36, 1.48, b^{−1/2}); intermediates
cruder, as §6.1 allows: D ≥ 1 (not 60), w/N ≤ 1/0.99999, b² − 1 ≥ 0.99999b², one exponent 0.6535 for u and u_w
(written 0.6534001), ν₊ ≤ 12.001λ, ν₋ ≤ 12.008λ, ε_Ue^u ≤ 0.2101w^{−1/3}, denominator ≥ 0.98589. No deviation, no request.

**Pitfalls met:** `maxHeartbeats` counts the whole declaration: long proofs with many `nlinarith` calls in a big
context time out at `whnf` on the declaration line; move numerical steps into small lemmas over abstract reals, use
`linarith only [...]`/`nlinarith only [...]`; `(2:ℝ)^151 ≤ b` in context makes `nlinarith` hit max recursion depth
(derive `1000 ≤ b`, then `clear`); `exact_mod_cast` fails through a `set W := (w:ℝ)` (rewrite `hWdef` back first);
`item5` needs `(a' := a')` (a' does not occur in its conclusion's head); `gcongr` on `x·(W/N)·q ≤ x·(1/c)·q` splits
W/N ≤ 1/c into W ≤ 1 (prove the quotient separately).

**Next:** X4 (`Range`, `TheoremC`) and X5 (`Numbers`) per §7; nothing of X3 is open.


## Runner X5 (from 2026-12-11 20:06 UTC): `Numbers`

Clone `~/research/leanc/dx-x5` (eventeo). Only `Numbers.lean` (and `Check.lean` if a statement must move).

### Proof plan (written before proving; certificates checked in exact rationals by a Python script)

- `params_table_d2/3/4`, `D_d3`: `expo_table` gives (e, f) = (2, 6), (10, 26), (42, 134); `params_D_primePow` /
  `lam_eq`; ceilings by `Nat.ceil_eq_iff` + `norm_num` (m₀: ⌈1.8 + 1/(2g)⌉ = 2; D: ⌈2.2 + 2⌉ = 5).
- `lam_pow_ten`: primeFactors 10^j = {2, 5}, v_2 = v_5 = j; sup' over a pair = max(ln10/ln2, ln10/ln5) = ln10/ln2.
  `lam_two_mod_four`: v_2(b) = 1, the term at p = 2 is log₂ b; `le_sup'` and `lam_le_logb`.
- `D_d3_pow_ten`: ⌈61 log₂ 10⌉ = 203 from 2^202 < 10^61 ≤ 2^203 (196/59 bound suffices).
- `beta_cond_iff`: `div_le_iff₀`, `Real.le_sqrt`. `D_d3_le`: ceilings, linarith (D ≤ 67.6A + 190.06).
- `least_powers`: 1365 ln2 < 946.23 ≤ 1366 ln2 (d9 bounds); ln 10 ∈ (485/146·ln2, 196/59·ln2) from 2^485 < 10^146,
  10^59 < 2^196.
- `Wlow_d3_two`: λ = 1, D = 228, log₂ b = 1366, ⌈(88.4 + 17/46)·1366⌉ = 121260.
  `Wlow_d3_ten`: D = 370, ⌈c_ρ·411·log₂10⌉ = 121199 needs 2621/789 < log₂ 10 < 1166/351 (2^2621 < 10^789,
  10^351 < 2^1166: ~790-digit integers, smaller than the blueprint's 4004-digit pair).
- thresholds: `x0_le_iff`; upper by x̄ + 4 ≤ e^{x̄/(3g)}, lower by e^{(x̄−0.01)/(3g)} < x̄ + 3.99; e^{n+r} with
  e¹ ∈ (2.7182818283, 2.7182818286)^n and `Real.sum_le_exp_of_nonneg` / `Real.exp_bound'` (k = 10 terms; minimal
  k is 4–7, margins down to 2·10⁻⁹ at k = 7 for d = 5). B₀ = e^{x₀}: 2^{2a+c+4} ≤ e^{2a+c+4} ≤ e^{x₀}, 40 ≤ x₀.
- `theoremC_d3`: `theoremC` at d = 3, a' = 0; w < b ⟹ A = 1, D = 228; else A = log_b w, `D_d3_le`.

### X4 result (2026-12-11 20:12 UTC): complete, no `sorry` in `Range`, `TheoremC`, `Defs`

Integration `0511902` (after merges of X3, X5 work), full `nice -n 10 lake build` exit 0 (only `Numbers` has `sorry`,
X5's). `#print axioms` for `range_alpha`, `last_term_le`, `height_spec`, `theoremC`, `theoremC_tendsto`,
`theoremC_gaussian`: `[propext, Classical.choice, Quot.sound]`. Clone commits `c594bc3` (height_spec), `19d58cf` (Range), `151902a` (theoremC', theoremC_large), `2a03b0c` (tendsto), `4d1f2b0` (gaussian).
**Every statement byte-identical to `725f27a`** (script: each `theorem … :=` header of the old file is a substring
of the new). No restated lemma, no deviation, no request.

| module | name | status | how |
|---|---|---|---|
| Defs | `height_spec` | proved | `Finset.le_sup`, `le_max_right`, `Int.abs_eq_natAbs` |
| Range | `last_term_le` | proved | `b^{−1.2A−1/2} = b^{−1/2}b^{−1.2A}`, `w^{1.1535} = w^{−0.0465}w^{1.2}`; A = 1 ⟹ w ≤ b (`Real.logb_le_iff_le_rpow`); else `Real.rpow_logb` (equality) |
| Range | `range_alpha` | proved | as written but cruder intermediates (§6.1): g ≤ x/3 (from (K) with ln(ln b + 4) ≥ 1, not ≥ 5), A ≤ x/151, m₀ ≤ 0.2x, K₁ ≤ 0.035x², D ≤ 0.06x³, W_low ≤ 0.2x⁴ ≤ x⁵/5! ≤ e^x; 1000(C+1)D ≤ 60x⁴ ≤ (x/2)¹⁰/10! ≤ e^{x/2} (no monotonicity of Λ). Arithmetic in `range_num` over abstract reals |
| TheoremC | `theoremC_core` (new, internal) | proved | Theorem C with (α) as `b ≤ w ∧ a' ≤ log₂ w`, any `H`; `polyData_C`, `count_eq`, `nu_bracket`, `RP_zero`, `HypB` with κ₀ = 1, `range_alpha` / case (β) hypotheses, `theoremB_iii`, `last_term_le` |
| TheoremC | `theoremC'` | proved | `theoremC_core` (a' ≤ log₂ b ≤ log₂ w by `Real.logb_le_logb`) |
| TheoremC | `theoremC_large` | proved | `theoremC_core` with `height_spec`; 2^{a'} ≤ w ⟹ a' ≤ log₂ w (`Real.le_logb_iff_rpow_le`) |
| TheoremC | `theoremC_tendsto` | proved | for any b ≥ 2: D ≤ K₀(1 + ln w) (`D_lin_num`, `D_le_K0`, A ≤ 1 + 2 ln w), C + 1 ≤ 1 + ln w ≤ 11w^{0.1} (`Real.log_le_rpow_div`), bound ≤ (3025K₀ + 1.91)w^{−0.0465}; `tendsto_rpow_neg_atTop`; m large ⟹ w large as in `crude_C_tendsto` |
| TheoremC | `theoremC_gaussian` | proved | `U_gaussian` at N = w, `epsU_le`, E ≥ w^{−0.6534001} from b² ≥ 6534001; r′ := (σ√(2π)U − E)/E |

Helpers added: Range `m₀_le_real`, `D_le_real` (any b ≥ 2, A ≥ 0: D ≤ λK₁ + K₂ + a′ + 2.2A + m₀/3 + 6), `range_num`,
`sixty_le`; TheoremC `theoremC_core`, `D_lin_num`, `C_add_one_le`, `D_le_K0`.

**Forms of `theoremC_large` and `theoremC_tendsto` (decision 4):** both proved exactly as X0 stated them; I found no
problem. `theoremC_large` is the Remark clause by clause (a′ ≤ log₂ b dropped, (α) ⟹ w ≥ max(b, 2^{a′}), (β)
unchanged). `theoremC_tendsto` holds in X0's stronger generality (b ≥ 2, any a′, no `hpos`); it bounds the
*bounds* on |ϑ| and |η|, which with `theoremC` is the written sentence (ϑ is existential, so "ϑ → 0" can only mean
this). For X6 to note: it does not by itself say the hypotheses of `theoremC` (B₀ ≤ b, a′ ≤ log₂ b, `hpos`) hold.

**Pitfalls:** `nlinarith` with many `params` terms in context times out (`isDefEq`/`whnf` on `params` unfolding):
move arithmetic into lemmas over abstract reals (`range_num`, `D_lin_num`) and pass the facts; `linarith` handles
products of atoms as monomials. `Real.pow_div_factorial_le_exp` takes `x` explicitly in v4.36 Mathlib's file layout
(use `(x := x)`). `exact_mod_cast` fails through a `set y := (w : ℝ)`: prove cast facts before the `set`.
`λ` cannot be an identifier.

**Next for X4: nothing.** X6 may use `theoremC_core` to state the a′-free form if wanted.

## Director's decision 7 (2026-12-11 20:12 UTC): two headline corollaries, in a new module `DigitSumExact/Headline.lean`

`theoremC` has many parameters and `theoremC_tendsto` bounds the error expressions without restating the
theorem, so no single Lean statement says "for a fixed base and polynomial the count is asymptotic to the main
term". A human reader should have one. The statements are fixed by the director (they are corollaries of
`theoremC_large`, `theoremC_tendsto`, `theoremC_gaussian` / `U_gaussian`, `epsU_le`); the count is over
`Finset.range m`, the main term uses `RP` directly (the factor (b − 1)ν is absorbed with its error):

```lean
/-- The local limit theorem in a fixed base, in one statement. -/
theorem digit_sum_local_limit (d : ℕ) (hd : 2 ≤ d) (b : ℕ) (hb : B0 d ≤ b)
    (P : ℤ[X]) (hdeg : P.natDegree = d) (hlead : 0 < P.leadingCoeff)
    (hpos : ∀ n : ℕ, 0 ≤ P.eval (n : ℤ)) (C : ℝ) (hC : 0 ≤ C) :
    ∀ ε : ℝ, 0 < ε → ∃ m₀ : ℕ, ∀ m : ℕ, m₀ ≤ m →
      ∀ w : ℕ, w = (Nat.digits b (P.eval (m : ℤ)).toNat).length →
      ∀ s : ℤ, |(s : ℝ) - cen b w| ≤ C * b * Real.sqrt w →
        |((((Finset.range m).filter fun n : ℕ =>
              ((Nat.digits b (P.eval (n : ℤ)).toNat).sum : ℤ) = s).card : ℕ) : ℝ)
            - m * RP b P s * U b w s| ≤ ε * (m * RP b P s * U b w s)

/-- The same with the Gaussian main term. -/
theorem digit_sum_local_limit_gaussian (same hypotheses) :
    ∀ ε : ℝ, 0 < ε → ∃ m₀ : ℕ, ∀ m : ℕ, m₀ ≤ m →
      ∀ w : ℕ, w = (Nat.digits b (P.eval (m : ℤ)).toNat).length →
      ∀ s : ℤ, |(s : ℝ) - cen b w| ≤ C * b * Real.sqrt w →
        |(count : ℝ) - m * RP b P s *
            (Real.exp (-((s : ℝ) - cen b w) ^ 2 / (2 * sig2 b w)) / Real.sqrt (2 * Real.pi * sig2 b w))|
          ≤ ε * (m * RP b P s *
            (Real.exp (-((s : ℝ) - cen b w) ^ 2 / (2 * sig2 b w)) / Real.sqrt (2 * Real.pi * sig2 b w)))
```

They are part of the final list of the package (in `Check.lean`, in the README, in the audit).


## Runner X7 (2026-12-11, finished 20:22 UTC by `date -u`): `Headline` and the package README

Clone `~/research/leanc/dx-x7` (eventeo), commits `bb5d8e4` (Headline), `77896bc` (README); integration at `77896bc`,
full `nice -n 10 lake build` exit 0 under the lock (only `Numbers` has `sorry`, X5's). Logs `dx-x7/x7build.log`,
`handin1.log`, `handin2.log`.

| module | name | status | how |
|---|---|---|---|
| Headline | `le_pow_toNat` (new) | proved | z ≤ z.toNat < 2^z.toNat ≤ b^z.toNat |
| Headline | `abs_mul_one_add_sub`, `abs_prod_sub_one` (new) | proved | abstract reals |
| Headline | `headline_core` (new, internal) | proved | a′ := ℓ.toNat; `theoremC_tendsto` at ε″ = min(e, 0.43·X^{−1/3}), X = max(2^a′, e^{C²/0.1089}); at C′ = 0 the bound ≥ 0.43w^{−1/3} gives X ≤ w (`Real.rpow_le_rpow_iff_of_neg`), hence 2^a′ ≤ w and C ≤ 0.33√(ln w) (`Real.le_log_iff_exp_le`, one `nlinarith`); m₀ also ≥ (d·height P)²; `theoremC_large` with m₁ = 0, (α) as `max b (2^a') ≤ w`; `Ico 0 (0+m) = range m`; count = mR_PU(1 + δ), δ = (1+η)(1+ϑ) − 1 (`linear_combination`); `theoremC_gaussian` (w ≥ b ≥ 2^151 ≥ 64), r ≤ 0.21w^{−0.3465999} ≤ 0.43w^{−1/3} ≤ e, `Real.sqrt_mul` for √(2πσ²) |
| Headline | `digit_sum_local_limit` | **proved, statement exactly decision 7** | e = min(1, ε/7), \|δ\| ≤ 3e |
| Headline | `digit_sum_local_limit_gaussian` | **proved, statement exactly decision 7** (count written out) | \|(1+δ)(1+r) − 1\| ≤ 7e |

`#print axioms`: both `[propext, Classical.choice, Quot.sound]`. `DigitSumExact.lean` imports `Headline`;
`Check.lean` lists both first. No deviation, no request; no other module touched.

**README** (`README.md`, in the integration repository and mirrored): build, the two headline statements in words and
Lean with `gE x0 B0 cen sig2 RP U` quoted, conventions (B0 real, `toNat`, `Nat.digits`, U outside its support, C
fixed before m₀), Theorems B and C next to §0.3/§0.4 and the Remark, module outline, departures D1–D4, D7–D9 and the
cruder constants of X3/X4, "Numbers of §11" left as the placeholder line for the director, what is not in Lean.
The README's sentence "Check.lean prints the three axioms for every statement it lists" is true only once X5 is done
(the `Numbers` lines now print `sorryAx`).

**Next for X7: nothing.** X6's audit should include `Headline` (decision 7).


### X5 result (2026-12-11 20:26 UTC): complete, no `sorry` in `Numbers`; nothing moved to a "not proved" block

Integration repository at `f9ec8e1` (merge of X5 into X7's `77896bc`), full `nice -n 10 lake build` exit 0 under the
lock (log `dx-x5/handin.log`); `lake env lean Check.lean` there: **no `sorryAx` anywhere**, every listed statement
`[propext, Classical.choice, Quot.sound]`. Clone commits `b20f97f`, `8439496`, `85442df`, `0fdf64a`, `0400d0a`.
`git diff 559283a` on `Numbers.lean` removes only the `sorry` lines: **every statement kept as X0 stated it; none
found false; no deviation, no request.** `Check.lean` unchanged.

| name | status | certificate |
|---|---|---|
| `params_table_d2/3/4`, `D_d3` | proved | `m0_one` (⌈1.8 + 1/(2g)⌉ = 2), e/f by `decide`, `params_D_primePow`, `nceil` (⌈x⌉₊ = n from n − 1 < x ≤ n) |
| `lam_pow_ten` | proved | primeFactors 10^j = {2, 5} (`Nat.primeFactors_pow/_mul`, `Prime.primeFactors`), v_p = j; `generalize` 10^j = b first (else `le_sup'` times out in `isDefEq`) |
| `lam_two_mod_four` | proved | v₂(b) = 1, `le_sup'` at 2, `lam_le_logb` |
| `D_d3_pow_ten` | proved | 93/28 < log₂10 < 196/59 (2^93 < 10^28, 10^59 < 2^196) |
| `beta_cond_iff`, `D_d3_le` | proved | `Real.sqrt_sq`, `mul_self_le_mul_self`; `Nat.ceil_lt_add_one`, linarith (D ≤ 67.6A + 190.06) |
| `Wlow_d3_two` | proved | ⌈(88.4 + 17/46)·1366⌉ = 121260 |
| `Wlow_d3_ten` | proved | 2621/789 < log₂10 < 1166/351 (2^2621 < 10^789, 10^351 < 2^1166 by `norm_num` with `exponentiation.threshold 3000` set locally) |
| `least_powers` | proved | d9 bounds of ln 2; ln 10 = log₂10·ln 2 with 485/146 < log₂10 < 196/59 (threshold 3000 locally) |
| `threshold_d2 … d6` | proved | `x0_between` (x̄ + 4 ≤ e^{x̄/(3g)} and e^{y/(3g)} < y + 4 ⟹ y < x₀ ≤ x̄); `exp_lower`/`exp_upper`: e^{n+r} with 2.7182818283ⁿ/2.7182818286ⁿ (`Real.exp_one_gt_d9/lt_d9`) times the Taylor sum (`Real.sum_le_exp_of_nonneg`, `Real.exp_bound'`), k = 5, 9, 9, 9, 7 terms; r exact rationals (d = 6: 12 + 11156/179475); `B0_eq_of` (2^{2a+c+4} ≤ e^{2a+c+4} ≤ e^{x₀}, 40 < 151 < x₀) |
| `theoremC_d3` | proved | `theoremC` at d = 3, a′ = 0, A = max(1, log_b w); w < b ⟹ A = 1, D = 228, 25·228 = 5700; else `D_d3_le` |

**Times:** the whole module compiles in about 10 s (`Built DigitSumExact.Numbers (9.9s)`); each threshold about 1–2 s
(scratch files of one threshold: 8 s each including the 6 s import). No `maxHeartbeats` raised anywhere. The
blueprint's worry (N34, N38: 100-digit `norm_num`, 4004-digit comparisons) did not materialise: the thresholds need
~130-digit rationals, and smaller convergent-type fractions (2621/789, 1166/351) replace 13301/4004.

Private helpers in `Numbers`: `nceil`, `m0_one`, `exp_lower`, `exp_upper`, `x0_between`, `B0_eq_of`,
`logb_two_ten_gt`, `logb_two_ten_lt`, `cρ_d3`, `K1_d3`.

**Pitfalls:** `norm_num` does not evaluate `2^2621` above `exponentiation.threshold` (256): set it locally with
`set_option … in`; once raised, `push_cast` evaluates `((10^411 : ℕ) : ℝ)` to a literal (use `rw [Nat.cast_pow]`).
`Nat.ceil` has no `norm_num` extension (only `Int.ceil`): use `Nat.ceil_eq_iff`. `decide` does not prove
`Nat.primeFactors 10 = {2, 5}`. `Real.logb_self_eq_one` after `Nat.cast_ofNat` needs `(n := 2)`.

**Next:** X6 (audit). The README section "Numbers of §11" can say: every number of §11 stated in `Numbers` is
machine-checked (thresholds d = 2…6, the parameter tables d = 2, 3, 4, λ_b and D for powers of ten and b ≡ 2 mod 4,
W_low at 2^1366 and 10^411, the least powers, (β)'s reading, D(A) ≤ 67.6A + 190.1 and Theorem C for cubes); not
stated: the "≈ 2^{218.40}" approximations (N35).
