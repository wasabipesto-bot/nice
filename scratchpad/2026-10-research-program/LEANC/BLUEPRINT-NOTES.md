# Blueprint runner: what was tried (2026-12-11 16:00–17:15 UTC)

## Read
`LEANC/README.md`, `BRIEF-BLUEPRINT.md`, `BRIEF-A.md`, all of `DAN12/C10U/PROOF.md`, `LEAN7/NOTES.md`. Read-only
look at package A's skeleton on eventeo (`~/research/leanc/weyl-top/WeylTop/{Basic,Expo,Main}.lean` as of 16:20
UTC) to copy its interface: `distInt`, `ee`, `weyl`, `InvTop`, `invTop`, `expo`, `expA/E/C/F`, `expo_props`,
`expo_table`, `expE_succ`, `four_distInt_le_norm_ee_sub_one`. Nothing there was touched.

## The scratch package on eventeo: `~/research/leanc/scratch/` (7.4 GB with its own Mathlib copy and cache)
`lakefile.toml` (mathlib `v4.36.0`), `lean-toolchain` `leanprover/lean4:v4.36.0`, `lake update` (it fetched the
prebuilt cache: 9116 files, no compilation of Mathlib). Files are checked with
`nice -n 10 lake env lean Scratch/<file>.lean` (8–35 s each). The hold file `~/research/keep-up.leanc` was left
as found.

| file | what | result |
|---|---|---|
| `Scratch/Names1.lean` … `Names6.lean` | `#check @name` for about 480 candidate Mathlib names | the names printed in `code font` in the blueprint exist with the stated meaning; the ones that do not exist are listed in the blueprint's Appendix |
| `Scratch/Defs.lean` | a stub of package A's interface (copied), every definition of BLUEPRINT §2, and with `sorry`: `dsum_eq_digits_sum`, `core_main`, `core_B`, `crude_C`, `x0_spec`, `B0_le_iff`, `theoremB_i`, `theoremB_ii`, `theoremB_iii`, `theoremC`, `U_gaussian`, `invTop` | compiles: 12 `sorry` warnings, 0 errors |
| `Scratch/Try1.lean` | proofs: `sum_digitProd` (Lemma 2.1 at frequency 0, via `finFunctionFinEquiv` + `Fintype.prod_sum`), `digit_rec`, `dsum_succ`, `dsum_eq_digits_sum`, `U_succ` (via `Fin.consEquiv`), `sum_exp_div` (orthogonality on ℤ/n), two `decide` examples | compiles with no `sorry` and no error (second attempt; the first needed two tactic fixes) |

`Scratch/Defs2.lean` (17:12 UTC): the definitions `xJ`, `gam`, `env`, `chi`, `Fhat`, `FhatJ`, `chiJ`, `Delta`,
`Dker` (with the casts `(xJ b J : ℝ)` written out: copy them from this file), the statements `norm_phi_le_near`,
`norm_phi_le_rho` (`sorry`), and full proofs of `tau_ineq` (D2.3: substitution b = 10 + k, `field_simp`,
`div_le_iff₀`, `le_div_iff₀`, `nlinarith`) and `(24/25)^17 ≤ 1/2` (`norm_num`). Compiles: 2 `sorry` warnings,
0 errors.

Not tried in Lean: any lemma of `Core/Compare`, `Core/Arc`, `Core/Model`, `Core/Smooth`, the `LLT` modules, any
`norm_num` evaluation of the exact package's numerics.

## `LEANC/blueprint_check.py` (53 s; `timeout 300 nice -n 19 python3 -I -u blueprint_check.py > blueprint_check_out.txt`)
Eight sections, 43 PASS lines, `TOTAL FAILS: 0`. §1 the local factor (D2); §2 the arc lemma with constant 2 by
brute force (D3); §3 the crude threshold; §4 the crude parameters against `CoreHyp` in exact integers (64 sets;
shell sums with the true p_T, s_T for d ≤ 3; for d ≥ 4 through the proved bounds, because the integers have
more than 10⁷ bits); §5 exact laws of sums of uniform digits for b = 10, 11, 16, N ≤ 128 (D6); §6 Lemma 10.1
(D7); §7 the model's coefficients and the inversion on ℤ/N₁ (D1); §8 the exact package's numerics in the form
proposed in BLUEPRINT §6.2 (N1, N8, N10, N16–N19, N21, N27–N30, N33, N34, N38).

Incidents: the first run of the script hit the 300 s limit (a slow `clog` on integers of 10⁶ bits; fixed).
One of my own wait loops (`until ! pgrep -f …`) matched its own shell and never ended; I stopped that one
process by its PID (it was mine). No other process was touched.

## Decisions taken while writing (details in the blueprint)
- The core is "raw": hypotheses `CoreHyp` (structural, natural numbers), conclusion an explicit error; the
  parameters and all numerics are per package.
- Theorem A enters as the hypothesis `InvTop d a e c f`.
- ρ = 24/25 and τ = 1/(b + 1) for b ≥ 10 by an elementary pairing bound, in both packages.
- Arcs with |α − r| and constant 2; shells with finitely many natural-number levels.
- Crude §8: unimodality + moments + a Fourier bound for the maximum; window b√w/10.
- Exact Lemma 8.1 (b) through finite products and `hasSum_zeta_two/four`.
