# BLUEPRINT-10 notes (second designer; started 2026-12-11 22:47 UTC)

Working notes for `LEAN610/BLUEPRINT-10.md`; the time line (§1) is in order of events and ends with the state. A successor can continue
from this file, `BLUEPRINT-10.md`, `blueprint10_check.py` and the scratch package `eventeo:~/research/leanc/scratch-10/`.

## 0. What the first designer left, and what was kept (read 22:45–22:50 UTC)

The first run (21:15–21:44 UTC) wrote no blueprint text, but its drafts contain a complete design in outline:

- `eventeo:~/research/leanc/scratch-10/`: toolchain v4.36.0, `lakefile.toml` (mathlib v4.36.0, his package pinned at
  `7eb2feab`, `WeylTop` and `digitsumCrude` by path), `.lake/packages` = links to `digitsum-crude`'s packages plus a
  real clone `niceness-conjectures`. It builds (logs `build-01`, `defs-01`, `final-01`).
  - `Scratch10/Stmt.lean`: `#check Niceness.conj10`, `digitProd_inversion`, `invTop`: fine.
  - `Scratch10/Defs.lean` (410 lines, 49 `sorry`): namespace `Conj10`; definitions `lowc`, `lowcE`, `Setup`, `Scnt`,
    `Sedge`, `Cong`, `InvTwo`, `flow`, `mu`, `philow`, `g10`, `Flow`, `FlowM`, `Delta10`, `Z10`, `chi10`, `chiM10`,
    `Hyp10`, `eta10`, `Ebig10`, `qmod10`, `G10`, `T10`; statements of the bridge, the two-coefficient inverse
    theorem `invTwo : InvTwo 257 84 707 232`, the local factor through the core's `phi (b/2)`, the expansion with the
    congruence written as an average of `b − 1` additive characters, `transfer10`, `compare10`, `inversion10`, the
    binomial lemmas, parameters at `k ≥ 80000`, `D = 1500`, `K₁ = 506`, `K₂ = 1395`, `T₀ = b⁶`, and `main10`.
  - `Scratch10/Final.lean`: `conj10_holds : Niceness.conj10` **proved from `main10` and the bridge lemmas with no
    `sorry` of its own** (`c = 1/8`, `B = 2^80000`); `#print axioms` shows `sorryAx` only through `Defs`.
  - `Scratch10/Names.lean`: about 110 Mathlib/core names under `#check` (log `names-01.log`).
- `ivory: LEAN610/blueprint10_check.py`: sections [bc §1]–[bc §8]. It hung in [bc §1b]: `iroot6_ceil` takes one Newton
  step from below (which overshoots by a factor up to 5.75) and then walks down one integer at a time.

Kept (after checking each, see §2 below): the architecture of `Defs.lean`, the departures D1–D8 it implies, the final
file. Changed: see §2.

## 1. Time line (UTC, from `date -u`)

- 22:45 start; brief, README, `DAN12/C10/PROOF.md`, `NOTES.md`, `SKETCH.md`, his `Basic.lean`/`Lemmas.lean`/
  `Statements.lean`, the first designer's scratch package and check script read.

- 22:52 `blueprint10_check.py`: `iroot6_ceil` replaced by a Newton iteration from above; one false check removed
  (1/(b+1) − 1/b³ ≥ 2/(3b) fails at b = 3; it is needed for b ≥ 20 only); the script passes in 12 s.
- 22:54 `lake build Scratch10.Final` on eventeo: still builds (16 s; log `logs/final-02.log`; 49 `sorry` in `Defs`).
- 22:57 `BLUEPRINT-10.md` §0–§2 written (verdict, bridge, architecture).

- 23:00 `BLUEPRINT-10.md` §3 (reuse) and §4 (departures D1–D8 in full) written.
- 23:04 `Scratch10/Compose.lean` builds (log `compose-02.log`): `compare10'` from `shells_abs`, `level_mass10`,
  `big_sum10`; `chi_compare'` from `chi_sub10`, `compare10`; `final_arith`; **`main10'` (T₁₀) from `hyp10`, `eadd10`,
  `chi_compare`, `inversion10`, `qmod_lower`, `card_cong_lower`, `invTwo`** — no `sorry` in that file. So the statements
  of `Defs.lean` fit together from the leaves to `conj10_holds`.
- 23:08 `Scratch10/Extra.lean` builds (log `extra-03.log`): 37 helper statements of BLUEPRINT §6 with `sorry`, the
  arithmetic of D1 (a) proved, about 55 more names under `#check`. `Scratch10/Probe.lean`: see pitfalls below.

- 23:10–23:17 `BLUEPRINT-10.md` §5 (constants, proof of T₁₀), §6 (every lemma, 11 modules), §7 (milestones), §8
  (risks, open choices), Appendix A (names, pitfalls), Appendix B (the compiled proofs verbatim) written.
- 23:15 `Scratch10/Try1.lean` builds (log `try1-02.log`): `philow_eq'` (the identity of D4) and `central_sq'` (D8 (a))
  proved; 42 more names under `#check`, all present.
- 23:18 `blueprint10_check.py` extended by [bc §9] (D7) and [bc §10] (D5); 64 checks pass in 12 s; output kept in
  `blueprint10_check_out.txt` (last line `exit 0`).
- 23:20 `IDEAS.md` created with 13 items for blueprint 10.
- 23:21 every declaration of `Defs.lean` (74) and the helpers of `Extra.lean` are quoted in the blueprint (checked
  by script), so the skeleton can be rebuilt from `BLUEPRINT-10.md` alone if the scratch package is lost.

- 23:22 `Scratch10/Names2.lean` (log `names2-01.log`): all 339 identifiers quoted in the blueprint run through
  `#check`; unknown only: the names the blueprint says do not exist, the core's private lemmas, module/projection
  names. Two wrong names removed from the blueprint (`inv_one_div`, a never-defined `lowc_split`).
- 23:24 `Scratch10/Try2.lean` builds at the first attempt (log `try2-01.log`): `abel_bound'`, `periodic_fourier'`,
  `lowc_succ'`, `countP_digits'` proved; copied into Appendix B.

**State at 23:24 UTC: the blueprint is complete (§0–§8, two appendices).** Not done, by choice: no leg of §7 was
started; `chi_sub10`, `strip_cubic`, `I_structure`, `big_sum10`, `mid_bound10` have no Lean proof attempt. Proved in
the scratch package (all copied into Appendix B): `conj10_holds`, `main10'`, `final_arith`, `compare10'`,
`chi_compare'`, `structure_arith`, `phase_poly`, `philow_eq'`, `central_sq'`, `abel_bound'`, `periodic_fourier'`,
`lowc_succ'`, `countP_digits'`.

### Files of the scratch package (`eventeo:~/research/leanc/scratch-10/Scratch10/`)

| file | content | builds |
|---|---|---|
| `Stmt.lean` | `#check` of his statement and of two reused lemmas | yes |
| `Defs.lean` | all definitions, 49 main statements with `sorry` | yes |
| `Final.lean` | `conj10_holds` from `main10` and the bridge lemmas, no `sorry` | yes |
| `Compose.lean` | `compare10'`, `chi_compare'`, `final_arith`, `main10'`, no `sorry` | yes |
| `Extra.lean` | 37 helper statements with `sorry`; `structure_arith`, `phase_poly` proved; `#check`s | yes |
| `Try1.lean` | `philow_eq'`, `central_sq'` proved; `#check`s | yes |
| `Try2.lean` | `abel_bound'`, `periodic_fourier'`, `lowc_succ'`, `countP_digits'` proved | yes |
| `Names2.lean` | `#check` of every identifier quoted in the blueprint (36 expected unknowns, so the build "fails") | no (by design) |
| `Names.lean` | the first designer's `#check`s (two unknown names, so the build "fails") | no (by design) |
| `Probe.lean` | tactic probes; run with `lake env lean Scratch10/Probe.lean` | n/a |

Build one file with `export PATH=$HOME/.elan/bin:$PATH; cd ~/research/leanc/scratch-10; nice -n 10 lake build
Scratch10.<File>` (15–25 s each). Logs in `logs/`.

### Pitfalls met in the scratch package (for the formalisers)

- `omega` alone does **not** prove the arithmetic of D1 (a)/(c) from `b % 5 ≠ 1` (it has no dark/grey shadows): split
  first, `have h : b % 5 = 0 ∨ b % 5 = 2 ∨ b % 5 = 3 ∨ b % 5 = 4 := by omega; rcases h with h | h | h | h <;> omega`
  (compiled: `structure_arith` in `Extra.lean`). `omega` does accept `max`/`min`.
- `linarith`/`nlinarith`/`field_simp` hit "maximum recursion depth" in `main10'` while `H : Hyp10 … 1500 257 84 707 232
  506 1395 (b ^ 6) …` and `hE : … + Ebig10 … ≤ 1 / b ^ 2` were in the context (atoms with large numerals are compared
  up to reducibility). Cure: prove the real arithmetic as a separate lemma with a clean context (`final_arith`), or
  `clear` those hypotheses first. Plain hypotheses such as `hk : 80000 ≤ k` or `hb : b = 2 ^ k` do no harm
  (`Probe.lean`).
- `omega` hits "maximum recursion depth" on a goal containing `Nat.clog 2 1600`: `generalize Nat.clog 2 1600 = x at h ⊢`
  first (compiled, end of `Extra.lean`). `Nat.clog 2 1600 ≤ 11` is `Nat.clog_le_of_le_pow (by norm_num)`.
- `2 ^ 80000` in `conj10_holds` only produces the warning "exponent 80000 exceeds the threshold 256"; never let
  `norm_num`/`decide`/`simp` evaluate it (use `Nat.pow_le_pow_iff_right`, `Nat.pow_le_pow_right`).

## 2. Checks of the drafts and decisions

Each item of the first designer's draft was re-derived on paper before it was kept.

- **Bridge** (`countP_digits`, `lowHalfCount_eq`, `two_pow_mod_five`, `digitSumOK_iff`, `I_structure`,
  `card_filter_shift`, `Final.lean`): kept unchanged. `I_structure` re-derived (sixth powers; BLUEPRINT D1).
- **`InvTwo 257 84 707 232`**: re-derived from `expo 3 = (31, 10, 74, 26)` and `expo 2 = (6, 2, 16, 6)`: kept. The
  draft's check bounds the variation of the cubic factor by 6π|ν|M³ (term by term, (m+1)³ − m³ ≤ 3M²); telescoping
  gives 2π|ν|M³. Both fit 1 + V ≤ 2⁷⁹δ⁻²⁶; the exponents keep the slack.
- **Local factor through `phi (b/2)`** (D4): identity and the three consequences re-derived: kept.
- **Characters modulo b − 1 instead of residue classes** (D2): kept; costs a factor 2b between |A_b| and M, paid by
  E ≤ b⁻².
- **Parameters** k ≥ 80000, D = 1500, K₁ = 506, K₂ = 1395, T₀ = b⁶, T_j = (b³2ʲ)², G = 2(⌊log₂ b⌋ + 5): re-derived
  (BLUEPRINT §5): kept.
- **Binomial**: `central_sq`, `choose_ratio`, `choose_near_central` re-derived: kept. Mathlib's
  `Nat.four_pow_le_two_mul_add_one_mul_centralBinom` (4ⁿ ≤ (2n+1)·C(2n,n)) is too weak by a factor √n: `conj10` asks
  for c/√b, and that bound would give c/b.
- Names that do not exist (from `names-01.log`): `Nat.choose_symm_diff`, `Complex.norm_exp_I_mul_ofReal_sub_one_le`
  (it is `Real.norm_exp_I_mul_ofReal_sub_one_le`).
