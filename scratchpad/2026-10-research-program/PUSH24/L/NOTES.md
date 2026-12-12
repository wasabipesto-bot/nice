# PUSH24 line L: designer's notes (blueprint L)

Kept current so that a successor can continue. Times are `date -u`.

## 2026-12-12 02:30 UTC: state

- Read: `PUSH24/PLAN.md`, `LEAN610/BRIEF-BLUEPRINT.md`, `LEAN610/BLUEPRINT-10.md` §0–§6.5, `LEAN610/IDEAS.md`,
  `DAN12/C10J/PROOF.md`, `DAN12/C10S/PROOF.md`, all of `LEAN610/conj10/Conj10/*.lean` except the proofs in
  `Bridge`, `Weyl2`, `Binom`; the core's `Basic`, `Arc`, `Phi` (ρ lemmas), `Generic`, `Compare.G_pow_le`,
  `Smooth` (statements), the crude `Params` threshold lemmas, `Flat.U_flat`.
- Scratch package `eventeo:~/research/leanc/scratch-l/` exists and builds (`logs/probe-01.log`, exit 0, nothing
  fetched). `lakefile.toml` = conj10's with names changed plus `[[require]] name = "conj10" path = "../conj10"`;
  `lake-manifest.json` = conj10's with `"name": "scratchL"` and one path entry `conj10` inserted (same shape as
  the `digitsumCrude` entry); `.lake/packages` = links (absolute targets) to each entry of conj10's packages
  directory (the Mathlib family resolves into `digitsum-crude/.lake/packages`, `niceness-conjectures` into
  conj10's clone). First build: 18332 jobs replayed, `Built ScratchL.Probe (31s)`.

## Decisions taken so far (the reasons are in the blueprint)

1. **L1** is proved directly on top of `conj10`'s chain (`chi_compare`, `inversion10`, `card_cong_lower`,
   `final_arith` unchanged): `Hyp10` and `compare10` never use b = 2ᵏ, only `Params` and three lemmas of `Main` do.
   New module `Even` (≈ 330 lines): `D = 506(⌊log₂ b⌋ + 1)`, the core's `stabIndex_log`, same threshold 2^80000.
2. **L2** is proved through an abstract comparison (`Loc`, `Arcs`, `HypL`, `chi_compareL`): a copy of `conj10`'s
   `Expand`/`Compare` with the digit function `f`, the envelope `g`, `ρ` and the arcs as parameters. The block
   function's `Loc` instance comes from the core's `phi` lemmas in base b/m (generalised D4).
3. **Range of m**: the L¹ condition is `(m(⌊log₂ b⌋+5))^447 ≤ b`, i.e. j ≤ k/447 − log₂(k+5) for b = 2ᵏ, m = 2ʲ
   (written: k/2328). Two arguments: (a) levels `T_j = (b^c 2^j)^(r+1)` with `G^(E₁(r+1)) ≤ b^r` (any κ = r/(r+1) < 1
   works; the written κ ≤ 1/3 was a choice), (b) the arc of h₃ from the top coefficient alone (`invTop 3`,
   exponents (10, 26)) and only h₂ from `invTwo` (84, 232): E₁ = 400 + 46 = 446 instead of 800. The inverse theorem
   `invTwo` itself does NOT improve on the written one (2e + f = 400 against 388).
4. **Inversion in m dimensions** by the encoding `code(N) = Σ_c N_c (b+1)^c` and the core's one-dimensional
   `coeff_extract` at modulus (b+1)^m; the model through Mathlib's `Finset.sum_pow_eq_sum_piAntidiag`.
5. **Multinomial without Stirling**: `P(B)² B^(m−1)` is nondecreasing in B (pair r with m − r), so
   `Mcen b m ≥ m!/(m^m √(B^(m−1)))`; the edge shift by `descFactorial` bounds and Bernoulli.
6. **L3** left out of the milestones (cost ≈ 550 lines on top of L2's abstract comparison; crude error
   O(D/√b), not Theorem S's O(1/b)).

## Log

- 02:19 scratch package set up; 02:22 probe build ok.
- 02:26–02:46 scratch package: `ScratchL/Defs.lean` (L1 statements; `main10_even`, `conj10_even` proved from four
  `sorry` lemmas; the abstract `Loc`, `Arcs`, `HypL`; `compareL`, `chi_compareL` proved from `level_massL`,
  `big_sumL`, `chi_subL`), `Defs2.lean` (Theorem J: all statements; `arcsJ`, `mainJ_r`, `mainJ`, `mainJ_lower`
  proved from the `sorry` lemmas), `Proofs.lean` (**proved, no sorry**: `transfer_top3'`, `bpow_ps_le'`,
  `G_pow_arcs'`, `pair_ge`, `prod_sq_ge`, `central_mult_sq'`), `Extra.lean` (helper statements), `Names.lean`
  (82 library names; the only unknown ones: `DigitSum.U_flat` (not imported by `Conj10`; it is
  `DigitSumCrude.Flat`) and one name I guessed). Logs `logs/defs-01`, `defs2-04`, `proofs-02`, `extra-01`,
  `names-01`. Full build: exit 0.
- Pitfalls met (also in the blueprint, Appendix A): (1) `nlinarith`/`linarith` in a context that contains
  `hG : GJ b m ^ (446 * (r + 1)) ≤ b ^ r` hits `maximum recursion depth`: prove the small arithmetic facts in
  separate lemmas (`side_aux`) or `clear hG` first. (2) `ring` cannot expand `(x * (x + y)) ^ k` for a variable
  `k`: rewrite the base to a product and use `mul_pow` (`hbase` in `central_mult_sq'`). (3) `omega` does not see
  `2 * m * x ^ 2 = 2 * (m * x ^ 2)`: give it by `ring` first. (4) `Finset.prod_le_prod'` is deprecated in this
  Mathlib; `Finset.prod_le_prod` is now the ordered-monoid lemma (ℕ), `Finset.prod_le_prod₀` the one with zero.
- 02:40 `blueprintL_check.py`: ALL CHECKS PASSED, 7 s (`blueprintL_check_out.txt`).
- 02:46 writing `BLUEPRINT-L.md`.
- 02:46–02:57 `BLUEPRINT-L.md` written (sections 0–9, appendices A, B).
- 02:57–03:17 more proofs in the scratch package, each file compiled (logs `proofs2-04`, `proofs3-02`,
  `proofs4-01`, `proofs5-01`, full build `full-04`, axioms `axioms-02`): `Proofs2.lean` (`lf_bfun_eq'`,
  `tau_two_thirds'`, `rho_scalar`, `norm_phiB_le_rho'`, `one_sub_pow_le'`, `rhoJ_pow'`), `Proofs3.lean`
  (`GJ_facts'`, `Mcen_pos'`, `mult_ratio'`, `mult_shift'`), `Proofs4.lean` (the seven generic lemmas of `Loc`,
  `Mcen_sq_lower'`, `Mcen_lower'`, `Mcen_ge_pow'`, `final_arithJ'`), `Proofs5.lean` (`ee_pow_nat''`, `blk_lt'`,
  `code_succ`, `code_lt'`, `code_inj'`, `code_add'`, `pdig_bfun_vchar'`, `lmean_bfun'`, `lmean_pow_vchar'`).
  36 lemmas proved in all; `#print axioms` on 19 of them: the three standard axioms only. One statement was
  repaired: `mult_shift` takes `hb : 0 < b` (updated in `Defs2.lean` and in the blueprint).
- 03:18 blueprint updated (compiled marks, §7 milestones without M4, risks, Appendix A items 11–14, Appendix B.4);
  `LEAN610/IDEAS.md` appended ("blueprint L").

## State at hand-back (03:18 UTC)

- `BLUEPRINT-L.md`: complete (its last line says so). `blueprintL_check.py` + `blueprintL_check_out.txt`: all pass.
- Scratch package `eventeo:~/research/leanc/scratch-l/`: builds, exit 0. Statements: `ScratchL/Defs.lean`,
  `Defs2.lean`, `Extra.lean`. Proofs: `Proofs.lean` … `Proofs5.lean`. `Names.lean`, `Axioms.lean`: run with
  `lake env lean`.
- **Not done**: no lemma of `Even` (L1's parameters), `ExpandL`, the copies of `CompareL`, the rest of `CountJ`
  (`chiL_coeffJ`, `chiML_coeffJ`, `qcoef_bal`, `card_bal`, `inversionJ`, `sum_Nedge`, …) and of `ParamsJ`
  (`paramJ_le`, `sideJ`, `hsmall_termJ`, `hypJ`, `etaL_leJ`, `eaddJ`) is proved; L3 has an outline only
  (blueprint §9), not checked.
- A successor who wants to continue the design work rather than start the relay: the most useful next proofs
  are `paramJ_le`/`sideJ` (R1) and `qcoef_bal` (R2).
