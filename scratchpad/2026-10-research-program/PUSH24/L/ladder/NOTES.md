# `ladder`: hand-over notes (lives on ivory only; the rsync of the mirror never deletes it)

Integration repository `eventeo:~/research/leanc/ladder/` (library `Ladder`, namespace `Ladder`), mirror here
(`PUSH24/L/ladder/`, sources and `logs/`, no `.lake`, no `.git`). Design: `PUSH24/L/BLUEPRINT-L.md` (the authority
for every definition and statement), designer's notes `PUSH24/L/NOTES.md`. Times are `date -u`.

## State

- **2026-12-12 03:26 UTC, S0 (skeleton) complete** (runner L-S0). Commit `d54fe01` on `master`. Full
  `nice -n 10 lake build`: exit 0, 18350 jobs, no file of Mathlib or of the dependencies compiled (all replayed;
  first build of the ten modules ≈ 75 s). `lake env lean Check.lean`: exit 0 (`logs/check-02.log`).
- Warnings in the build: `declaration uses sorry`; the linter note "exponent N exceeds the threshold 256"
  (`2 ^ 80000` in `Even`, `^ 446`, `^ 400` in `ParamsJ`/`MainJ`; harmless, as in `conj10`); "imports `Mathlib` …
  module system" for `Multi` (as for every file that imports `Mathlib`). The one deprecation of the scratch
  package (`Finset.prod_le_prod'` in `prod_sq_ge`) was replaced by `Finset.prod_le_prod`.
- `Loc`, `Transfer3`, `Multi` are free of `sorry`: `#print axioms` of all their 19 statements prints
  `propext, Classical.choice, Quot.sound` only. Every theorem marked "proved" below prints no `sorryAx`, except the
  seven marked "proved*" (composed from `sorry` lemmas, as in the scratch package).

- **2026-12-12 03:36 UTC, M1 complete** (runner M1, clone `ld-m1`). Commit `177555e` (fast-forward of
  `ladder`). `Even` is free of `sorry`; `#print axioms` of `main10_even` and **`conj10_even`** (conjecture 10's
  statement for every even base ≥ 2^80000 with b mod 5 ≠ 1, c = 1/8): `propext, Classical.choice, Quot.sound`
  (`logs/m1-axioms-even-01.log`, `logs/m1-check-m1.log`). Full build exit 0, 18350 jobs (`logs/m1-handin-01.log`).

- **2026-12-12 03:38 UTC, M6 complete** (runner M6, clone `ld-m6`). Commit `4fefa67` (merge of `51e7e7c` with M1's
  `177555e`). `ParamsJ` is free of `sorry`; `#print axioms` of all seven M6 statements: `propext, Classical.choice,
  Quot.sound` (no `sorryAx`: none of them uses a `sorry` lemma of another module). Full build exit 0, 18350 jobs
  (`logs/m6-handin-01.log`).

- **2026-12-12 03:43 UTC, M3 complete** (runner M3, clone `ld-m3`). Commit `0aa918f`, merge `caf409d` (with M2's
  `7a9ca62`). `CompareL` is free of `sorry`; `#print axioms` of its nine M3 statements and of `compareL`,
  **`chi_compareL`**: `propext, Classical.choice, Quot.sound` (`logs/m3-axioms-02.log`; with M2's `chi_subL` in,
  no `sorryAx`). Full build exit 0, 18350 jobs (`logs/m3-handin-01.log`).

- **2026-12-12 03:45 UTC, M7 complete** (runner M7, clone `ld-m7`). Commit `5e16b43`, merge `8c5ad0f` (with M2's,
  M3's work). `MainJ` is free of `sorry`; `countP_digits_gen`: `propext, Classical.choice, Quot.sound`. `mainJ_r`,
  `mainJ`, `mainJ_lower`, **`theoremJ_A`**: `sorryAx` only through `CountJ`'s `sum_Nedge` and `inversionJ`
  (`qmodJ_bounds`: through `sum_Nedge` only); traced by `logs/m7-trace.lean` (`logs/m7-trace-02.log`). Full build
  exit 0, 18350 jobs (`logs/m7-handin-01.log`).

- **2026-12-12 03:47 UTC, M5 complete** (runner M5, clone `ld-m5`). Commit `633b44b`, merge `6ab71a0`, integration
  merge `563008a`. `CountJ` is free of `sorry`; `#print axioms` of its nine M5 statements: `propext,
  Classical.choice, Quot.sound` (`logs/m5-axioms-01.log`). **The whole package is free of `sorry`:** `lake env lean
  Check.lean` exit 0, no `sorryAx` anywhere; `mainJ_r`, `mainJ`, `mainJ_lower`, **`theoremJ_A`**, `main10_even`,
  `conj10_even` print `propext, Classical.choice, Quot.sound` (`logs/m5-check.log`). Integration build exit 0,
  18350 jobs (`logs/m5-handin-01.log`).

## Layout

```
ladder/
  lakefile.toml        scratch-l's, names changed (package `ladder`, lib `Ladder`, default target `Ladder`)
  lake-manifest.json   scratch-l's with "name": "ladder" (byte-identical otherwise)
  lean-toolchain       leanprover/lean4:v4.36.0
  .lake/packages/      real directory; absolute symlinks, one per entry of conj10/.lake/packages:
                       aesop batteries Cli importGraph LeanSearchClient mathlib plausible proofwidgets Qq
                       -> digitsum-crude/.lake/packages/<x>; niceness-conjectures -> conj10/.lake/packages/
                       niceness-conjectures (Lake's pinned clone, rev 7eb2feab…)
  Ladder.lean          imports the ten modules
  Ladder/Even.lean     imports Conj10
  Ladder/Loc.lean      imports DigitSumCore.Phi, Conj10.Weyl2
  Ladder/ExpandL.lean  imports Ladder.Loc, Conj10.Expand
  Ladder/CompareL.lean imports Ladder.ExpandL, Conj10.Compare
  Ladder/Transfer3.lean imports Ladder.CompareL, Conj10.Weyl2
  Ladder/Blocks.lean   imports Ladder.Loc, DigitSumCore.Envelope, DigitSumCrude.Params
  Ladder/CountJ.lean   imports Ladder.ExpandL, Ladder.Blocks
  Ladder/Multi.lean    imports Mathlib
  Ladder/ParamsJ.lean  imports Ladder.CompareL, Ladder.Transfer3, Ladder.Blocks
  Ladder/MainJ.lean    imports Ladder.ParamsJ, Ladder.CountJ, Ladder.Multi, Conj10.Main
  Check.lean           #print axioms: the six main theorems, 14 intermediate ones, every theorem proved at S0
  logs/                build logs (git-ignored; s0-01, s0-02 full build, check-01/02)
```

Every module: `set_option linter.unusedVariables false`, `open Finset WeylTop DigitSum Conj10` (`Multi`: `open
Finset` only), `namespace Ladder`. Nothing defines a name in `Niceness`; nothing opens `Niceness`; no imported
definition is restated. Only `Even` (through `Conj10`) and `MainJ` (through `Conj10.Main`) see his package.

## How to work

```sh
ssh -o BatchMode=yes claude@eventeo
export PATH=$HOME/.elan/bin:$PATH
# a clone for milestone <ms> (lower case, e.g. ld-m1):
cd ~/research/leanc && git clone -q ladder ld-<ms> && mkdir -p ld-<ms>/.lake && ln -s ../../ladder/.lake/packages ld-<ms>/.lake/packages
# build one module (and its imports) in the clone; logs under the clone:
cd ~/research/leanc/ld-<ms> && mkdir -p logs && nice -n 10 lake build Ladder.Even > logs/even-01.log 2>&1
# axioms:
nice -n 10 lake env lean Check.lean
# hand-in (take in the others' work first, in the clone: git -c user.name=… -c user.email=… pull -q --no-rebase --no-edit ../ladder master; rebuild):
flock ~/research/leanc/integration.lock sh -c 'cd ~/research/leanc/ladder && git -c user.name="<runner>" -c user.email="$(git -C ~/research/leanc/digitsum-crude log -1 --format=%ae)" pull -q --no-rebase --no-edit ../ld-<ms> master && nice -n 10 lake build'
```

Tested: clone `ld-test` made exactly so, `lake build Ladder.Multi` exit 0 in 37 s (18251 jobs, nothing of Mathlib
compiled), left in place. `git config pull.rebase false` is set in `ladder`. Never `lake update`, never
`lake exe cache get`. Disk on eventeo at S0: 30 GB free of 233 GB.

## Counts (S0)

| module | definitions | proved | proved* | sorry | milestone of the sorries |
|---|---|---|---|---|---|
| `Even` | 1 | 20 (incl. 2 aux) | 0 | 0 | — (M1 done) |
| `Loc` | 3 (+1 private helper) | 7 | 0 | 0 | — |
| `ExpandL` | 7 | 4 | 0 | 0 | — (M2 done) |
| `CompareL` | 5 | 11 | 0 | 0 | — (M3 done) |
| `Transfer3` | 0 | 3 | 0 | 0 | — |
| `Blocks` | 5 (+1 private helper) | 15 (incl. 1 aux) | 0 | 0 | — (M2 done) |
| `CountJ` | 10 (incl. the `Bal` instance) | 8 (+9 at M5, +6 helpers) | 0 | 0 (was 9) | M5 done |
| `Multi` | 1 | 9 | 0 | 0 | — |
| `ParamsJ` | 5 | 29 (incl. 19 aux) | 0 | 0 | — (M6 done) |
| `MainJ` | 0 | 6 | 3 | 0 | — (M7 done; the 3 proved* wait on M5) |
| **total** | **37** | **112** | **3** | **9** | M5 9 (after M1, M6, M2, M3, M7) |

## Every statement

"proved*": the proof is the composition from the scratch package and depends on `sorry` lemmas; it needs no
further work. "source": the scratch file the text comes from (proofs: the primed lemma of `Proofs*.lean`, prime
dropped). Statements agree verbatim (whitespace aside) with the `lean` blocks of the blueprint (checked by script;
`transfer_top3` against Appendix B's `transfer_top3'`).

| module | name | blueprint | status | milestone | source |
|---|---|---|---|---|---|
| `Even` | `two_pow_le_bE` | §6.1 | proved | S0 | S0 one-liner |
| `Even` | `b_geE` | §6.1 | proved | M1 | `Defs` |
| `Even` | `log_geE` | §6.1 | proved | S0 | S0 one-liner |
| `Even` | `b_lt_two_pow` | §6.1 | proved | S0 | S0 one-liner |
| `Even` | `G10_pow_leE` | §6.1 | proved | M1 | `Extra` |
| `Even` | `hsmall_termE` | §6.1 | proved | M1 | `Extra` |
| `Even` | `hQ10E` | §6.1 | proved | M1 | `Extra` |
| `Even` | `hV10E` | §6.1 | proved | M1 | `Extra` |
| `Even` | `hp10E` | §6.1 | proved | M1 | `Extra` |
| `Even` | `hs10E` | §6.1 | proved | M1 | `Extra` |
| `Even` | `DE_facts` | §6.1 | proved | M1 | `Extra` |
| `Even` | `hyp10E` | §6.1 | proved | M1 | `Defs` |
| `Even` | `eta_term1E` | §6.1 | proved | M1 | `Extra` |
| `Even` | `eta10_leE` | §6.1 | proved | M1 | `Extra` |
| `Even` | `eadd10E` | §6.1 | proved | M1 | `Defs` |
| `Even` | `qmod_lowerE` | §6.1 | proved | M1 | `Defs` |
| `Even` | `DE_lin` (aux) | — | proved | M1 | M1: (ii), (iii) of `DE_facts` in terms of L |
| `Even` | `DE_quad` (aux) | — | proved | M1 | M1: (iv) of `DE_facts` in terms of L |
| `Even` | `main10_even` | §1.1, 6.1 | proved | S0 | `Defs` |
| `Even` | `conj10_even` | §1.1, 6.1 | proved | S0 | `Defs` |
| `Loc` | `lf_zero` | §6.2 | proved | S0 | `Proofs4` |
| `Loc` | `lf_add_int` | §6.2 | proved | S0 | `Proofs4` |
| `Loc` | `norm_lf_le_one` | §6.2 | proved | S0 | `Proofs4` |
| `Loc` | `norm_lmean_le_one` | §6.2 | proved | S0 | `Proofs4` |
| `Loc` | `norm_lmean_phi_le_one` | §6.2 | proved | S0 | `Proofs4` |
| `Loc` | `norm_lf_sub_lmean_le` | §6.2 | proved | S0 | `Proofs4` |
| `Loc` | `norm_lf_sub_le` | §6.2 | proved | S0 | `Proofs4` |
| `ExpandL` | `pdig_expansion` | §6.3 | proved | M2 | `Defs` |
| `ExpandL` | `pdigE_mid` | §6.3 | proved | M2 | `Extra` |
| `ExpandL` | `pdigE_expansion` | §6.3 | proved | M2 | `Defs` |
| `ExpandL` | `chi_subL` | §6.3 | proved | M2 | `Defs` |
| `CompareL` | `norm_FL_le` | §6.4 | proved | M3 | `Defs` |
| `CompareL` | `norm_FLM_le` | §6.4 | proved | M3 | `Defs` |
| `CompareL` | `FL_split` | §6.4 | proved | M3 | `Extra` |
| `CompareL` | `FLM_split` | §6.4 | proved | M3 | `Extra` |
| `CompareL` | `norm_edgeL_le` | §6.4 | proved | M3 | `Extra` |
| `CompareL` | `mid_boundL` | §6.4 | proved | M3 | `Defs` |
| `CompareL` | `big_ratL` | §6.4 | proved | M3 | `Extra` |
| `CompareL` | `level_massL` | §6.4 | proved | M3 | `Defs` |
| `CompareL` | `big_sumL` | §6.4 | proved | M3 | `Defs` |
| `CompareL` | `compareL` | §6.4 | proved | S0 | `Defs` |
| `CompareL` | `chi_compareL` | §6.4 | proved | S0 | `Defs` |
| `Transfer3` | `expo3` | §6.5 | proved | S0 | `Defs2` |
| `Transfer3` | `transfer_top3` | §6.5 | proved | S0 | `Proofs` |
| `Transfer3` | `arcsJ` | §6.5 | proved | S0 | `Defs2` |
| `Blocks` | `sum_range_mul_div` | §6.6 | proved | M2 | `Defs2` |
| `Blocks` | `lf_bfun_eq` | §6.6 | proved | S0 | `Proofs2` |
| `Blocks` | `phi_eq_blk` | §6.6 | proved | M2 | `Defs2` |
| `Blocks` | `lmean_bfun` | §6.6 | proved | S0 | `Proofs5` |
| `Blocks` | `norm_lf_bfun_le` | §6.6 | proved | M2 | `Defs2` |
| `Blocks` | `norm_lmean_phi_bfun_le` | §6.6 | proved | M2 | `Defs2` |
| `Blocks` | `norm_phiB_le_g` | §6.6 | proved | M2 | `Defs2` |
| `Blocks` | `sum_gJ_le` | §6.6 | proved | M2 | `Defs2` |
| `Blocks` | `tau_two_thirds` | §6.6 | proved | S0 | `Proofs2` |
| `Blocks` | `rho_scalar` (helper) | §6.6 | proved | S0 | `Proofs2` |
| `Blocks` | `norm_phiB_le_rho` | §6.6 | proved | S0 | `Proofs2` |
| `Blocks` | `one_sub_pow_le` | §6.6 | proved | S0 | `Proofs2` |
| `Blocks` | `rhoJ_pow` | §6.6 | proved | S0 | `Proofs2` |
| `Blocks` | `loc_blk` | §6.6 | proved | M2 | `Defs2` |
| `CountJ` | `ee_pow_nat'` | §6.7 | proved | S0 | `Proofs5` |
| `CountJ` | `blk_lt` | §6.7 | proved | S0 | `Proofs5` |
| `CountJ` | `sum_blk_ind` | §6.7 | proved | M5 | `Extra` |
| `CountJ` | `pdig_bfun_vchar` | §6.7 | proved | S0 | `Proofs5` |
| `CountJ` | `code_succ` (helper) | §6.7 | proved | S0 | `Proofs5` |
| `CountJ` | `code_add` | §6.7 | proved | S0 | `Proofs5` |
| `CountJ` | `code_lt` | §6.7 | proved | S0 | `Proofs5` |
| `CountJ` | `code_inj` | §6.7 | proved | S0 | `Proofs5` |
| `CountJ` | `sum_Nedge` | §6.7 | proved | M5 | `Defs2` |
| `CountJ` | `Nedge_le` | §6.7 | proved | M5 | `Extra` |
| `CountJ` | `Ncnt_le` | §6.7 | proved | M5 | `Defs2` |
| `CountJ` | `chiL_coeffJ` | §6.7 | proved | M5 | `Extra` |
| `CountJ` | `lmean_pow_vchar` | §6.7 | proved | S0 | `Proofs5` |
| `CountJ` | `chiML_coeffJ` | §6.7 | proved | M5 | `Extra` |
| `CountJ` | `qcoef_bal` | §6.7 | proved | M5 | `Extra` |
| `CountJ` | `card_bal` | §6.7 | proved | M5 | `Extra` |
| `CountJ` | `inversionJ` | §6.7 | proved | M5 | `Defs2` |
| `Multi` | `pair_ge` | §6.8 | proved | S0 | `Proofs` |
| `Multi` | `prod_sq_ge` | §6.8 | proved | S0 | `Proofs` |
| `Multi` | `central_mult_sq` | §6.8 | proved | S0 | `Proofs` |
| `Multi` | `Mcen_pos` | §6.8 | proved | S0 | `Proofs3` |
| `Multi` | `Mcen_sq_lower` | §6.8 | proved | S0 | `Proofs4` |
| `Multi` | `Mcen_lower` | §6.8 | proved | S0 | `Proofs4` |
| `Multi` | `Mcen_ge_pow` | §6.8 | proved | S0 | `Proofs4` |
| `Multi` | `mult_ratio` | §6.8 | proved | S0 | `Proofs3` |
| `Multi` | `mult_shift` | §6.8 | proved | S0 | `Proofs3` |
| `ParamsJ` | `bpow_ps_le` | §6.9 | proved | S0 | `Proofs` |
| `ParamsJ` | `G_pow_arcs` | §6.9 | proved | S0 | `Proofs` |
| `ParamsJ` | `GJ_facts` | §6.9 | proved | S0 | `Proofs3` |
| `ParamsJ` | `paramJ_le` | §6.9 | proved | M6 | `Extra` |
| `ParamsJ` | `sideJ` | §6.9 | proved | M6 | `Defs2` |
| `ParamsJ` | `TJ_strictMono` | §6.9 | proved | M6 | `Extra` |
| `ParamsJ` | `hsmall_termJ` | §6.9 | proved | M6 | `Extra` |
| `ParamsJ` | `hypJ` | §6.9 | proved | M6 | `Defs2` |
| `ParamsJ` | `etaL_leJ` | §6.9 | proved | M6 | `Extra` |
| `ParamsJ` | `eaddJ` | §6.9 | proved | M6 | `Defs2` |
| `MainJ` | `side_aux` | §6.10 | proved | S0 | `Defs2` |
| `MainJ` | `final_arithJ` | §6.10 | proved | S0 | `Proofs4` |
| `MainJ` | `qmodJ_bounds` | §6.10 | proved | M7 | `Defs2` |
| `MainJ` | `lower_arith` | §6.10 | proved | S0 | `Defs2` |
| `MainJ` | `countP_digits_gen` | §6.10 | proved | M7 | `Defs2` |
| `MainJ` | `mainJ_r` | §1.2, 6.10 | proved* | S0 | `Defs2` |
| `MainJ` | `mainJ` | §1.2, 6.10 | proved* | S0 | `Defs2` |
| `MainJ` | `mainJ_lower` | §1.2, 6.10 | proved* | S0 | `Defs2` |
| `MainJ` | `theoremJ_A` | §1.2, 6.10 | proved | M7 | `Defs2` |

## Deviations of form from the blueprint (none in meaning)

1. **`Loc` also imports `Conj10.Weyl2`** (§2.2 says `DigitSumCore.Phi` only): its proof of `norm_lf_sub_lmean_le`
   uses `Conj10.norm_ee_sub_le` (the core's copy in `Phi` is private), and `open … Conj10` needs some `Conj10`
   module imported.
2. **`Multi` opens only `Finset`**: it imports `Mathlib` alone, so `open WeylTop DigitSum Conj10` would fail
   (unknown namespaces). Nothing in it uses those names.
3. **`countP_digits_gen` is in `MainJ`** as §2.2/§6.10 say (the scratch file `Defs2.lean` had it in the
   `CountJ` section).
4. **Three one-liners of `Even` proved at S0** with the blueprint's own proofs: `two_pow_le_bE`
   (`(Nat.pow_le_pow_right (by norm_num) hn).trans hB`), `log_geE` (`Nat.le_log_of_pow_le (by norm_num) hB`),
   `b_lt_two_pow` (`Nat.lt_pow_succ_log_self (by norm_num) b`). M1 has 13 lemmas left, not 15.
5. Two helpers kept from the scratch proofs, not in a §6 `lean` block: `rho_scalar` (`Blocks`, used by
   `norm_phiB_le_rho`; it is named in §7's S0 table), `code_succ` (`CountJ`, used by `code_lt`, `code_inj`). Two
   private helpers `ee_zero₀` (`Loc`), `ee_zero₁` (`Blocks`) for `ee 0 = 1`, as in the scratch files.
6. `ee_pow_nat'` keeps its prime (it is the blueprint's name; `Conj10.ee_pow_nat` is private).
7. `Check.lean` prints, besides §7's five main theorems, `mainJ_r`, 14 intermediate theorems and every theorem
   proved at S0.
8. `prod_sq_ge`: `Finset.prod_le_prod'` → `Finset.prod_le_prod` (deprecation, Appendix A item 4).

## Pitfalls (blueprint Appendix A, for every runner)

1. `nlinarith`/`linarith` hit `maximum recursion depth` when a hypothesis like `hG : GJ b m ^ (446 * (r + 1)) ≤ b ^ r`
   is in context: prove small arithmetic facts in their own lemmas (`side_aux`, `lower_arith`) or `clear` first.
2. `ring` does not expand `(x * (x + y)) ^ k` for variable `k`: rewrite the base as a product, use `mul_pow`.
3. `omega` treats `2 * m * x ^ 2` and `m * x ^ 2` as unrelated atoms: give `2 * m * x ^ 2 = 2 * (m * x ^ 2)` by `ring`.
4. `Finset.prod_le_prod'` is deprecated: `Finset.prod_le_prod` (ordered monoid, ℕ), `Finset.prod_le_prod₀` (ℝ).
5. `rw [← pow_mul]` closes `a ^ (446 * (446 + 1)) = (a ^ 447) ^ 446` by itself; a following `norm_num` fails.
6. Never let `norm_num`/`simp` evaluate `2 ^ 80000`: `Nat.pow_le_pow_right` and transitivity; write `2 ^ (446 * 3)`
   where a product structure is wanted.
7. `expo3` by `refine ⟨?_, ?_, ?_, ?_⟩ <;> decide`.
8. `DecidablePred (Bal …)` by `inferInstanceAs (Decidable (∀ c < m, _))`.
9. `DigitSum.U_flat` is in `DigitSumCrude.Flat`, not imported by `Conj10`.
10. From `conj10`: `congr 1` on `(b:ℂ)⁻¹ * ∑ …` can time out (use `Finset.sum_congr rfl`); `if_pos`/`if_neg`
    deprecated (`simp only [h, ↓reduceIte]`); powers of two above 2^256 are not evaluated by `ring`/`norm_num`.
11. `congr 1` between two sums `X * S + ∑ …` timed out at `whnf`: state the differing summands as a `have`, `rw`.
12. After `push_cast; field_simp` the arguments of `ee` may be reordered differently on the two sides: keep sums
    opaque (`have e : ((m * B : ℕ) : ℂ)⁻¹ = (m : ℂ)⁻¹ * (B : ℂ)⁻¹`, `rw [e]; ring`).
13. `rw [← mul_pow]; congr 1; field_simp` leaves `x - y = x + -y`: finish with `ring`.
14. `obtain ⟨B, rfl⟩ := hmb` turns `b / m` into `m * B / m`: rewrite with `Nat.mul_div_cancel_left B hm`
    everywhere it occurs.

## For the director

1. §2.2's import of `Loc` (`DigitSumCore.Phi` only) does not suffice for its compiled proofs (deviation 1); and
   §2.1's "every module starts with `open Finset WeylTop DigitSum Conj10`" is impossible for `Multi`, whose import
   is `Mathlib` alone (deviation 2). Neither affects any statement.
2. §7 says M1 has "the 15 parameter lemmas of §6.1"; §6.1 has 16 unproved statements (`two_pow_le_bE`, `b_geE`,
   `log_geE`, `b_lt_two_pow`, `G10_pow_leE`, `hsmall_termE`, `hQ10E`, `hV10E`, `hp10E`, `hs10E`, `DE_facts`,
   `hyp10E`, `eta_term1E`, `eta10_leE`, `eadd10E`, `qmod_lowerE`). Three are now proved; 13 remain.
3. §7 says M3 is "the eight copies of §6.4"; §6.4 has nine unproved statements (`norm_FL_le`, `norm_FLM_le`,
   `FL_split`, `FLM_split`, `norm_edgeL_le`, `mid_boundL`, `big_ratL`, `level_massL`, `big_sumL`).
4. `theoremJ_A` is not derived in the scratch package (it was a `sorry` there); it stayed `sorry` for M7 (derived by M7, 2026-12-12), as §6.10's
   table says. The other five main theorems are composed from their lemmas as in the scratch package.
5. §7's `Check.lean` list omits `mainJ_r`; added.
6. Nothing else inconsistent found: every statement of §1 and §6 is present with the blueprint's text, the S0
   table of §7 matches what the scratch package proves (36 lemmas, with `rho_scalar` and `code_succ`, plus 11
   compositions: 47 theorems, all carried over), and after S0
   `Loc`, `Transfer3`, `Multi` are complete as §7 says.

## M1 (runner M1, 2026-12-12)

All 13 `sorry`s of `Even` proved, statements unchanged; +267 lines. Proofs are `Conj10.Params`/`Conj10.Main`
copied with `two_pow_le_bE hB`, `b_geE hB`, `G10_pow_leE hB` for the b = 2ᵏ lemmas and `DE b` for 1500.
- Two auxiliary lemmas (own statements): `DE_lin {b L} (hL : 80000 ≤ L) (hpow : 2 ^ L ≤ b)` gives (ii), (iii);
  `DE_quad` (same hypotheses) gives (iv) by the blueprint's k₁ = (L − 40)/2 route, all in ℕ, nonlinear
  terms generalised, then `omega`. `DE_facts` = `generalize Nat.log 2 b = L` + these.
  All three need `set_option maxRecDepth 20000 in` (omega with the literals 1048576, 2^40).
- Pitfall: `hB : 2 ^ 80000 ≤ b` is `clear`ed in every proof right after the facts derived from it.
- Pitfall: `omega` treats `(2 * D) ^ 2` as an atom with no relation to `D`; in `qmod_lowerE` name it `S` and give
  `D ≤ S` by `nlinarith` (needed for `8 * D ≤ b`, i.e. `Sedge ≤ b/2`).
- `stabIndex_log hb2 506` closes `hLam` directly (defeq with `DE b`, no `unfold`).

## M6 (runner M6, 2026-12-12)

All 7 `sorry`s of `ParamsJ` proved, statements unchanged; +396 lines (ParamsJ 184 → 580). `Check.lean` also prints
`paramJ_le`, `TJ_strictMono`, `hsmall_termJ`, `etaL_leJ` (lines marked "(M6)"). 19 auxiliary lemmas, own statements:
- `sizeJ` (`GJ_facts` + `b ≠ 0`): every proof starts `obtain ⟨h13, hL, h446, hb0⟩ := sizeJ hm hr1 hG` and then
  `clear hG` (after deriving whatever else needs `hG`: `sigma_le_arcs`, `etaL_leJ`, `paramJ_le`). With `hG` cleared,
  `omega`/`nlinarith`/`linarith` never hit a recursion limit; no `maxRecDepth` was needed anywhere.
- `two_pow_le_of_logJ` (`2^n ≤ b` from `n ≤ log₂ b`), `Gpow_le_bJ` (`G^k ≤ b` for k ≤ 446).
- J5.4 (c) as pure lemmas in (m, r, L) with no `b`: `arith_K1` (K₁ ≤ (m(L+5))²), `arith_D`, `arith_Y`, `arith_m2L`,
  and `arith_big` for an abstract G (≥ 54) giving the last conjunct of `paramJ_le` ≤ G⁶. In `paramJ_le`/`sideJ`:
  `unfold GJ`, `generalize Nat.log 2 b = L`, `generalize m * (L + 5) = G`, then products by `Nat.mul_le_mul`.
- `sigma_le_arcs`: `G^σ(X^(r+1)) ≤ G^14·X^r` from `G_pow_arcs` (`show` unfolds `psA` to `pT + sT`, four
  `generalize`, `omega` for σ ≤ 14 + n₂ + n₃). Used by `hsmall_termJ` (X = b^(m+4)·2^(j+1)) and `eaddJ` (X = b^(m+4)).
- `hsmall_real` (the real algebra of J5.3), `hsmallJ` (the summed form, the `hsmall` field), `hQJ`, `hVJ`, `hpJ`,
  `hsJ` (the arc fields of `HypL` for any exponents), `rhoJ_nonneg`, `rhoJ_le_one`, `eta_term1J` (needs B ≥ 12,
  `Real.pi_le_four`), `eta_term2J` (ρ^n ≤ 1/b^Y via `rhoJ_pow`, b < 2^(L+1)), `eadd_finalJ` (the last step in ℝ,
  with 2·2^(r+4)G¹⁴ ≤ b and 48G¹⁴ ≤ b, both from G^49 ≤ b, G^15 ≤ b).
- Pitfalls: `rw [← pow_mul] at hs` rewrote the wrong power (inside σ's `(b^(m+4))^(r+1)`): give the arguments,
  `rw [← pow_mul b (m + 4) r] at hs`. `hLam` is `stabIndex_log (by omega) (K1J m r)` directly. In `etaL_leJ`
  `(m + 4) * r + m + 5 = tauJ m r + 1` by `unfold tauJ; ring`, then D ≥ 5K₁ makes every D-bound linear in τ.

## M2 (runner M2, 2026-12-12)

All 4 `sorry`s of `ExpandL` and all 7 of `Blocks` proved, statements unchanged; +193 lines (ExpandL +89, Blocks
+117, 13 lines of `sorry` removed). `#print axioms` of all 11 (and the helper): propext, Classical.choice,
Quot.sound; no `sorryAx`. Commits `d5a22cc`, `9135076`, merge `7a9ca62`.
- `ExpandL`: the blueprint's recipe word for word. `pdig_expansion`, `pdigE_expansion`, `chi_subL` are
  `Conj10.lowc_expansion`, `lowcE_expansion`, `chi_sub10` with `flow b θ ↦ f`, `mu θ ↦ lmean b f`; `pdigE_mid` is
  `Conj10.ee_lowcE` ending in `rfl` (the product over `range D ∪ Ico (w-D) w` is `pdigE` by definition). In
  `chi_subL`'s `step` the difference is `generalize`d to `X` before `← mul_one X, ← mul_zero X, ← mul_ite` (the
  conj10 version spells it out twice; with `pdig` products that is unreadable, same effect).
- `Blocks`: one helper of my own, `norm_avg_le_one` (`‖(m:ℂ)⁻¹ * ∑ c ∈ range m, u c‖ ≤ 1` when every
  `‖u c‖ ≤ 1`), used by both norm bounds. `sum_range_mul_div`: induction, `Nat.mul_succ`, `Finset.sum_range_add`,
  `Nat.mul_add_div`, `Nat.div_eq_of_lt`, `nsmul_eq_mul` (true for m = 0 too). `phi_eq_blk`: `lf_bfun_eq` at
  v ≡ 1 (`unfold lf phi bfun; simp only [one_mul]`). `norm_lmean_phi_bfun_le` uses `norm_lmean_le_one` on
  `bfun` directly rather than `lmean_bfun`. `norm_phiB_le_g`, `sum_gJ_le`: `obtain ⟨B, rfl⟩ := hmb` and
  `Nat.mul_div_cancel_left` (pitfall 14); `a + 1 ≤ m * (a / m) + m` from `Nat.lt_mul_div_succ`. `loc_blk`: anonymous
  constructor with the eight fields in order.
- Nothing false or inconsistent found.

## M3 (runner M3, 2026-12-12)

All 9 `sorry`s of `CompareL` proved, statements unchanged; +326 lines, no auxiliary lemmas. Every proof is the
`Conj10.Compare` proof named in §6.4 with the blueprint's replacements, and it compiled at the first build.
- Reused by import: `Conj10.range_split'`, `disj_split'`, `prod_le_pow_of_blocks'`, `norm_Z10_le_one`; core `cell`,
  `digit_lt`, `smooth_stab`, `not_smooth_recur`, `distInt_ge_sub`, `norm_prod_sub_prod_le`, `phi_add_int`,
  `arc_mass`, `arc_mass_full`.
- `mid_boundL`: the non-smooth `hgoodpos` concludes `1/(b+1) − 1/b³ ≤ distInt (bⁱα)` itself (the hypothesis of
  `L.rho`), and `hblocks` takes that predicate; the local function is named `u` (`f` is the digit function).
- `level_massL`: one `hmass : ∀ w Q V, 1 ≤ Q → … ≤ 2 * G ^ psA b Q V` (`arc_mass_full`, two `Nat.le_pow_clog`;
  `psA` unfolds by defeq); the end is `rw [pow_add]; ring`.
- `big_sumL`: the envelope is `P p s w x` with p, s as arguments, so the two coordinates get their own
  `(p₂, s₂)`, `(p₃, s₃)` (`set` to the four `Nat.clog`s; `H.hp2 … H.hs3` feed `norm_edgeL_le`).
- Nothing false or inconsistent found.

## M7 (runner M7, 2026-12-12)

All 3 `sorry`s of `MainJ` proved, statements unchanged; +86 lines, no auxiliary lemmas. All compiled at the first build.
- `qmodJ_bounds`: `m·4D ≤ b` from `hD` (`Nat.le_self_pow`), `mult_shift … (Nedge … t) (sum_Nedge …)` for each t;
  first part `Finset.sum_const`/`nsmul_eq_mul` + `Finset.sum_le_sum`; second part `Finset.sum_mul`, each summand
  through `(4D)²/b ≤ κ/2` (`div_div`, `div_le_div_iff₀`, `nlinarith` with m ≥ 2) and `positivity` of the summand.
- `countP_digits_gen`: `Conj10.countP_digits`'s induction with `Finset.sum_range_succ'`, `digit_succ`, `digit b 0 N = N % b`.
- `theoremJ_A`: `conj10_even`'s bridge (`I_structure`, `digitSumOK_iff`, `card_filter_shift`); `64 ≤ b` from `sideJ`
  at r = 446; per t, `word = digits(n²) ++ digits(n³)`, `List.countP_append`, `countP_digits_gen` twice, `h2`, `h3`,
  `simp only [decide_eq_true_eq]` gives `Ncnt … c` (after `unfold Niceness.word Ncnt blkc blk`); then `mainJ_lower`.
- `Check.lean`: added `countP_digits_gen` (M7); all six main theorems were already there.
- Nothing false or inconsistent found. The `sorryAx` left in the four main J theorems is M5's (`sum_Nedge`, `inversionJ`).

## M5 (runner M5, 2026-12-12)

- All nine statements proved with the blueprint's routes, statements unchanged; the §6.7 fallback was not needed
  (`qcoef_bal` is the equality). +218 lines in `Ladder/CountJ.lean`.
- Six helpers (public, in `CountJ`): `sum_blkcE` ((C6) for one edge set: exchange the sums, `sum_blk_ind`,
  `Finset.card_union_of_disjoint (edge_disj hw)`), `blkc_le`, `code_congr` (`code` sees only `c < m`),
  `pdig_pair_vchar`, `pdigE_pair_vchar` (the two-digit-set products as `ee (k * code (Ncnt/Nedge …) / n^m)`, by
  `pdig_bfun_vchar` twice and `code_add`).
- `chiML_coeffJ`: no `sum_fiberwise` needed: write the right side as `∑ u ∑ t ∑ y`, `Finset.sum_comm` twice, then
  `Finset.sum_eq_single_of_mem` at `u = code (y + Nedge t)` (< n^m by `code_lt`, `Nedge_le`, `mem_piAntidiag`).
- `qcoef_bal`: `Finset.sum_eq_single_of_mem` at `y^t := fun c => if c < m then b/m - Nedge t c else 0`
  (introduced by `obtain ⟨yt, hyt⟩ : ∃ yt, yt = … := ⟨_, rfl⟩`), uniqueness by `code_inj` + support, then
  `Nat.multinomial_congr`. Pitfall: after `Finset.sum_add_distrib` the sum is `∑ c ∈ range m, yt c`, which `omega`
  takes as a different atom from `(range m).sum yt`: restate it with a `have … := hs` (defeq) first.
- `inversionJ` has no `0 < b` hypothesis but `chiL_coeffJ` needs one: the case `b = 0` is done directly
  (`w₂ = w₃ = D = 0`, `Bal` holds for every t, `qmodJ` = card by `simp [Nedge, blkcE, Nat.multinomial]`, `0 ≤ E` from
  `hE` at `v = 0`); the case `0 < b` is `Conj10.inversion10`'s proof with `coeff_extract ((b+1)^m)`, `card_bal`,
  `qcoef_bal`.
- Nothing false or inconsistent found.

## Next

Every milestone of §7 is done (S0, M1, M2, M3, M5, M6, M7): no `sorry` in any module, every main theorem prints
`propext, Classical.choice, Quot.sound` only. What remains is the closing work of a finished package (a `README.md`
with the outline against the blueprint and the deviations; an audit), at the director's decision.
