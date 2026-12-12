# knice (library `KNice5`): hand-over notes

Package of BLUEPRINT-V (Theorems F, V, R of `PUSH24/V/PROOF.md`). **Theorem R is a reduction of conjecture 5 to the
explicit hypothesis `MinorArcBound`, not a proof of conjecture 5.** Integration repository
`eventeo:~/research/leanc/knice/` (local git, no remote, `pull.rebase false`); this directory is its mirror
(sources only; `NOTES.md` lives here only). Times UTC from `date -u`.

## Layout

- `lakefile.toml`: package `knice`, `defaultTargets = ["KNice5"]`, requires mathlib v4.36.0, `niceness-conjectures`
  (danstoyell/nice_numbers_research @ `7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c`, subDir `conjectures/lean`), and by
  path `../weyl-top`, `../digitsum-crude`, `../conj10`, `../ladder` (all read-only).
- `lake-manifest.json`: `scratch-v`'s (= `ladder`'s with a `ladder` path entry at the head), name `knice`.
- `lean-toolchain`: `leanprover/lean4:v4.36.0`.
- `.lake/packages` (not in git): a **real directory** of absolute symbolic links, one per entry of
  `ladder/.lake/packages` resolved with `readlink -f` (mathlib, batteries, aesop, … → `digitsum-crude/.lake/packages/*`;
  `niceness-conjectures` → `conj10/.lake/packages/niceness-conjectures`, the pinned clone). Never `lake update`, never
  `lake exe cache get`. First build (S0): 18,353 jobs, only the 12 `KNice5` files compiled, nothing fetched, 62 s.
- `KNice5/*.lean`: the twelve modules of BLUEPRINT-V §3.2 (`Classes`, `Feasible`, `CompareV`, `LocF`, `ParamsV`,
  `Mult`, `Word`, `Kernel`, `Jackson`, `TheoremV`, `Arcs`, `TheoremR`); `KNice5.lean` imports all.
- `Check.lean`: `#print axioms` of the main theorems, the main intermediate ones and the lemmas proved at S0.
  Run `lake env lean Check.lean` after `lake build`.
- `logs/` (not in git): build logs.

## How to build one module

```
ssh claude@eventeo; export PATH=$HOME/.elan/bin:$PATH
cd ~/research/leanc/kn-<r>          # your clone, never the integration repository
nice -n 10 lake build KNice5.Feasible > logs/b.log 2>&1   # imports are replayed or built as needed
```

## How to make a clone

```
cd ~/research/leanc && git clone -q knice kn-<r> && mkdir -p kn-<r>/.lake && ln -s ../../knice/.lake/packages kn-<r>/.lake/packages
```

Tested at S0: `kn-test` (left in place), `lake build KNice5.Feasible` exit 0, 18,260 jobs, 29 s. Hand-in: as
`PUSH24/V/BRIEF-LEG.md` (pull `../knice` into the clone, rebuild your modules, then under
`flock ~/research/leanc/integration.lock` pull the clone into `knice` and `nice -n 10 lake build`).

## Statements (every declaration; "proved*" = composed from `sorry`'d lemmas, no own `sorry`)

Leg = the blueprint's §6 legs (F, W, P, L, K, V, R); `CompareV` is the checker's compiled file (no leg).

| module | name | kind | blueprint | status | leg |
|---|---|---|---|---|---|
| Classes | `croot` | def | §5.1, V-D1 | — | F |
| Classes | `croot_spec` | thm | §5.1, V-D1 | proved | F |
| Classes | `lt_croot` | thm | §5.1, V-D1 | proved | F |
| Classes | `croot_le` | thm | §5.1, V-D1 | proved | F |
| Classes | `len_eq_iff` | thm | §5.1, V-D1 | proved | F |
| Classes | `len_sum_mod5` | thm | §5.1, V-D1 | **proved** (VS) | F |
| Classes | `ClassData` | def | §5.1, V-D1 | — | F |
| Classes | `class_exists` | thm | §5.1, V-D1 | **proved** (VS) | F |
| Classes | `BigClass` | def | §5.1, V-D1 | — | F |
| Classes | `class_big` | thm | §5.1, V-D1 | **proved** (VS) | F |
| Classes | `classData_unique` | thm | §5.1, V-D1 | proved | F |
| Feasible | `residue_exists` | thm | §1.1, §5.2, V-D2 | **proved** (VS) | F |
| Feasible | `knice_len` | thm | §1.1, §5.2, V-D2 | **proved** (VS) | F |
| Feasible | `knice_residue` | thm | §1.1, §5.2, V-D2 | **proved** (VS) | F |
| Feasible | `knice_feasible` | thm | §1.1, §5.2, V-D2 | **proved** (its two lemmas proved by VS) | F |
| Feasible | `not_feasible_parity` | thm | §1.1, §5.2, V-D2 | proved | F |
| Feasible | `feasible_iff` | thm | §1.1, §5.2, V-D2 | **proved** (its lemmas proved by VS) | F |
| Classes | `lt_croot_iff` | thm (aux, VS) | V-D1 | proved | F |
| Classes | `lt_len_of_le` | thm (aux, VS) | V-D1 | proved | F |
| Classes | `len_le_of_lt` | thm (aux, VS) | V-D1 | proved | F |
| Classes | `len_window` | thm (aux, VS) | V-D1 | proved | F |
| Classes | `mk_class` | thm (aux, VS) | V-D1 | proved | F |
| Classes | `six_gap` | thm (aux, VS) | V-D1 | proved | F |
| Classes | `six_triple` | thm (aux, VS) | V-D1 | proved | F |
| Classes | `gaps` | thm (aux, VS) | V-D1 | proved | F |
| Classes | `triples` | thm (aux, VS) | V-D1 | proved | F |
| Classes | `len_facts` | thm (aux, VS) | V-D1 | proved | F |
| Classes | `class_core_gen` | thm (aux, VS) | V-D1 | proved | F |
| Classes | `class_core` | thm (aux, VS) | V-D1 | proved | F |
| Classes | `six_gen` | thm (aux, VS) | V-D1 | proved | F |
| Classes | `gaps6` | thm (aux, VS) | V-D1 | proved | F |
| Classes | `class_exists6` | thm (aux, VS) | V-D1 | proved | F |
| Feasible | `sum_map_count` | thm (aux, VS) | V-D2 | proved | F |
| Feasible | `word_lt_base` | thm (aux, VS) | V-D2 | proved | F |
| Feasible | `feasible_of_witness` | thm (aux, VS) | V-D2 | proved | F |
| Feasible | `feasible_iff_six` | thm (aux, VS) | §7.2 F+ (extension) | proved | F |
| CompareV | `SetupW` | def | §5.3, §3.4 | — | — (compiled) |
| CompareV | `transfer10W` | thm | §5.3, §3.4 | proved | — (compiled) |
| CompareV | `transfer_top3W` | thm | §5.3, §3.4 | proved | — (compiled) |
| CompareV | `arcsW` | thm | §5.3, §3.4 | proved | — (compiled) |
| CompareV | `CongR` | def | §5.3, §3.4 | — | — (compiled) |
| CompareV | `(instance)` | def | §5.3, §3.4 | — | — (compiled) |
| CompareV | `chiR` | def | §5.3, §3.4 | — | — (compiled) |
| CompareV | `chiMR` | def | §5.3, §3.4 | — | — (compiled) |
| CompareV | `cong_charR` | thm | §5.3, §3.4 | proved | — (compiled) |
| CompareV | `ee_combine` | thm | §5.3, §3.4 | proved | — (compiled) |
| CompareV | `chi_subR` | thm | §5.3, §3.4 | proved | — (compiled) |
| CompareV | `chi_compareR` | thm | §5.3, §3.4 | proved | — (compiled) |
| CompareV | `fixed_base_comparison` | thm | §5.3, §3.4 | proved | — (compiled) |
| LocF | `Sq` | def | §5.4, V-D4 | — | L |
| LocF | `Emom` | def | §5.4, V-D4 | — | L |
| LocF | `Bcell` | def | §5.4, V-D4 | — | L |
| LocF | `gF` | def | §5.4, V-D4 | — | L |
| LocF | `lf_sub_phi` | thm | §5.4, V-D4 | proved | L |
| LocF | `norm_eps_le` | thm | §5.4, V-D4 | **proved** (VL) | L |
| LocF | `norm_eps_le_cell` | thm | §5.4, V-D4 | **proved** (VL) | L |
| LocF | `parseval_centres` | thm | §5.4, V-D4 | **proved** (VL) | L |
| LocF | `sum_norm_Emom_le` | thm | §5.4, V-D4 | **proved** (VL) | L |
| LocF | `exp_pi_half_lt` | thm | §5.4, V-D4 | **proved** (VL) | L |
| LocF | `sum_Bcell_le` | thm | §5.4, V-D4 | **proved** (VL) | L |
| LocF | `norm_phi_le_67` | thm | §5.4, V-D4 | **proved** (VL) | L |
| LocF | `loc_F` | thm | §5.4, V-D4 | **proved** (VL) | L |
| LocF | `sum_le_sqrt_card_mul` | thm (aux, VL) | V-D4 | proved | L |
| LocF | `inv_mul_sqrt_mul` | thm (aux, VL) | V-D4 | proved | L |
| LocF | `sum_ee_centres` | thm (aux, VL) | V-D4 | proved | L |
| LocF | `eps_decomp` | thm (aux, VL) | V-D4 | proved | L |
| LocF | `ee_taylor` | thm (aux, VL) | V-D4 | proved | L |
| LocF | `taylor_split` | thm (aux, VL) | V-D4 | proved | L |
| LocF | `four_mul_two_pow_le_factorial` | thm (aux, VL) | V-D4 | proved | L |
| LocF | `Bcell_nonneg` | thm (aux, VL) | V-D4 | proved | L |
| ParamsV | `lamV` | def | §5.5, V-D5 | — | P |
| ParamsV | `YV` | def | §5.5, V-D5 | — | P |
| ParamsV | `mV` | def | §5.5, V-D5 | — | P |
| ParamsV | `DV` | def | §5.5, V-D5 | — | P |
| ParamsV | `NV` | def | §5.5, V-D5 | — | P |
| ParamsV | `mV_add` | thm | §5.5, V-D5 | proved | P |
| ParamsV | `sizeV` | thm | §5.5, V-D5 | **proved** (VP) | P |
| ParamsV | `YV_pow` | thm | §5.5, V-D5 | **proved** (VP) | P |
| ParamsV | `DV_facts` | thm | §5.5, V-D5 | **proved** (VP) | P |
| ParamsV | `w2_room` | thm | §5.5, V-D5 | **proved** (VP) | P |
| ParamsV | `hypV` | thm | §5.5, V-D5 | **proved** (VP) | P |
| ParamsV | `etaV` | thm | §5.5, V-D5 | **proved** (VP) | P |
| ParamsV | `eaddV` | thm | §5.5, V-D5 | **proved** (VP) | P |
| ParamsV | `big_L` | thm (aux, VP) | V-D5 | proved | P |
| ParamsV | `k_master` | thm (aux, VP) | V-D5 | proved | P |
| ParamsV | `tauV_eq` | thm (aux, VP) | V-D5 | proved | P |
| ParamsV | `K1V_eq` | thm (aux, VP) | V-D5 | proved | P |
| ParamsV | `K2V_eq` | thm (aux, VP) | V-D5 | proved | P |
| ParamsV | `DV_eq` | thm (aux, VP) | V-D5 | proved | P |
| ParamsV | `DV_ge` | thm (aux, VP) | V-D5 | proved | P |
| ParamsV | `arithV` | thm (aux, VP) | V-D5 | proved | P |
| ParamsV | `sizeV'` | thm (aux, VP) | V-D5 | proved | P |
| ParamsV | `hsmall_termV` | thm (aux, VP) | V-D5 | proved | P |
| ParamsV | `hsmallV` | thm (aux, VP) | V-D5 | proved | P |
| ParamsV | `G447V` | thm (aux, VP) | V-D5 | proved | P |
| ParamsV | `eta_term1V` | thm (aux, VP) | V-D5 | proved | P |
| ParamsV | `eta_term2V` | thm (aux, VP) | V-D5 | proved | P |
| Mult | `Mult` | def | §5.6, V-D7 | — | W |
| Mult | `P0` | def | §5.6, V-D7 | — | W |
| Mult | `tauK` | def | §5.6, V-D7 | — | W |
| Mult | `mult_eq` | thm | §5.6, V-D7 | **proved** (VW) | W |
| Mult | `tauK_pos` | thm | §5.6, V-D7 | **proved** (VW) | W |
| Mult | `tauK_le_one` | thm | §5.6, V-D7 | **proved** (VW) | W |
| Mult | `tauK_ge` | thm | §5.6, V-D7 | **proved** (VW) | W |
| Mult | `P0_pos` | thm | §5.6, V-D7 | **proved** (VW) | W |
| Mult | `mult_le_P0` | thm | §5.6, V-D7 | **proved** (VW) | W |
| Mult | `mult_ge` | thm | §5.6, V-D7 | **proved** (VW) | W |
| Mult | `sum_mult` | thm | §5.6, V-D7 | **proved** (VW) | W |
| Mult | `card_piAntidiag_le` | thm | §5.6, V-D7 | **proved** (VW) | W |
| Mult | `P0_ge` | thm | §5.6, V-D7 | **proved** (VW) | W |
| Word | `cnt` | def | §5.7, V-D6 | — | W |
| Word | `fth` | def | §5.7, V-D6 | — | W |
| Word | `norm_fth_le` | thm | §5.7, V-D6 | proved | W |
| Word | `ecnt` | def | §5.7, V-D6 | — | W |
| Word | `word_lt` | thm | §5.7, V-D6 | proved | W |
| Word | `sum_cnt` | thm | §5.7, V-D6 | **proved** (VW) | W |
| Word | `sum_mul_cnt_modEq` | thm | §5.7, V-D6 | **proved** (VW) | W |
| Word | `pdig_word` | thm | §5.7, V-D6 | **proved** (VW) | W |
| Word | `pdigE_word` | thm | §5.7, V-D6 | **proved** (VW) | W |
| Word | `sum_ecnt` | thm | §5.7, V-D6 | **proved** (VW) | W |
| Word | `lmean_pow_fth` | thm | §5.7, V-D6 | **proved** (VW) | W |
| Mult | `tauK_eq`, `tauK_of_le`, `tauK_of_ge`, `one_sub_sum_le_prod`, `P0_nonneg` | thm (aux, VW) | V-D7 | proved | W |
| Word | `ee_pow_word`, `fth_fin`, `count_digits`, `sum_digits_eq`, `prod_digit_fiber`, `sum_digit_fiber`, `card_digit_fiber`, `cnt_eq`, `pdig_len`, `sum_mul_count_digits` | thm (aux, VW) | V-D6 | proved | W |
| Kernel | `TrigRep` | def | §5.8, V-D3 | — | K |
| Kernel | `TrigRep.char` | thm | §5.8, V-D3 | proved | K |
| Kernel | `TrigRep.mono` | thm | §5.8, V-D3 | proved | K |
| Kernel | `TrigRep.congr` | thm | §5.8, V-D3 | proved | K |
| Kernel | `TrigRep.add` | thm | §5.8, V-D3 | proved | K |
| Kernel | `TrigRep.smul` | thm | §5.8, V-D3 | proved | K |
| Kernel | `TrigRep.mul` | thm | §5.8, V-D3 | proved | K |
| Kernel | `TrigRep.prod` | thm | §5.8, V-D3 | proved | K |
| Kernel | `G_le_sqrt` | thm | §5.8, V-D3 | proved | K |
| Kernel | `compare_fixed` | thm | §5.8, V-D3 | proved* (from `chiR_fth`, `chiMR_fth`, `loc_F`, `hypV`, `eaddV`) | K |
| Kernel | `chiR_fth` | thm | §5.8, V-D3 | sorry | K |
| Kernel | `chiMR_fth` | thm | §5.8, V-D3 | sorry | K |
| Kernel | `kernel_compare` | thm | §5.8, V-D3 | sorry | K |
| Jackson | `tri` | def | §5.9, V-D8 | — | K |
| Jackson | `Ptri` | def | §5.9, V-D8 | — | K |
| Jackson | `kap1` | def | §5.9, V-D8 | — | K |
| Jackson | `tau2` | def | §5.9, V-D8 | — | K |
| Jackson | `Etri` | def | §5.9, V-D8 | — | K |
| Jackson | `E1tri` | def | §5.9, V-D8 | — | K |
| Jackson | `dm` | def | §5.9, V-D8 | — | K |
| Jackson | `kapI` | def | §5.9, V-D8 | — | K |
| Jackson | `QI` | def | §5.9, V-D8 | — | K |
| Jackson | `PsiI` | def | §5.9, V-D8 | — | K |
| Jackson | `PsiJ` | def | §5.9, V-D8 | — | K |
| Jackson | `gridI` | def | §5.9, V-D8 | — | K |
| Jackson | `Box` | def | §5.9, V-D8 | — | K |
| Jackson | `rhoV` | def | §5.9, V-D8 | — | K |
| Jackson | `tri_le` | thm | §5.9, V-D8 | proved | K |
| Jackson | `Etri_sub_E1` | thm | §5.9, V-D8 | sorry | K |
| Jackson | `Etri_ge` | thm | §5.9, V-D8 | sorry | K |
| Jackson | `E1tri_nonneg` | thm | §5.9, V-D8 | proved | K |
| Jackson | `sum_kap1` | thm | §5.9, V-D8 | sorry | K |
| Jackson | `sum_ee_kap1` | thm | §5.9, V-D8 | sorry | K |
| Jackson | `sum_tau2_kap1` | thm | §5.9, V-D8 | sorry | K |
| Jackson | `kap1_nonneg` | thm | §5.9, V-D8 | proved | K |
| Jackson | `kap1_periodic` | thm | §5.9, V-D8 | sorry | K |
| Jackson | `tau2_periodic` | thm | §5.9, V-D8 | sorry | K |
| Jackson | `tau2_nonneg` | thm | §5.9, V-D8 | sorry | K |
| Jackson | `tau2_ge_jordan` | thm | §5.9, V-D8 | sorry | K |
| Jackson | `tau2_ge_fine` | thm | §5.9, V-D8 | sorry | K |
| Jackson | `sum_kapI` | thm | §5.9, V-D8 | sorry | K |
| Jackson | `sum_QI_kapI_le` | thm | §5.9, V-D8 | sorry | K |
| Jackson | `Box.add` | thm | §5.9, V-D8 | proved | K |
| Jackson | `trig_PsiJ` | thm | §5.9, V-D8 | sorry | K |
| Jackson | `Sq_box` | thm | §5.9, V-D8 | sorry | K |
| TheoremV | `sV` | def | §1.2, §5.10 | — | V |
| TheoremV | `HV` | def | §1.2, §5.10 | — | V |
| TheoremV | `mmV` | def | §1.2, §5.10 | — | V |
| TheoremV | `Δ2V` | def | §1.2, §5.10 | — | V |
| TheoremV | `DeltaT` | def | §1.2, §5.10 | — | V |
| TheoremV | `GV` | def | §1.2, §5.10 | — | V |
| TheoremV | `Δ2V_le` | thm | §1.2, §5.10 | sorry | V |
| TheoremV | `box_ok` | thm | §1.2, §5.10 | sorry | V |
| TheoremV | `psiJ_pos_imp` | thm | §1.2, §5.10 | sorry | V |
| TheoremV | `model_lower` | thm | §1.2, §5.10 | sorry | V |
| TheoremV | `card_cong_ge` | thm | §1.2, §5.10 | sorry | V |
| TheoremV | `final_ineqV` | thm | §1.2, §5.10 | sorry | V |
| TheoremV | `theoremV_class` | thm | §1.2, §5.10 | sorry | V |
| TheoremV | `theoremV` | thm | §1.2, §5.10 | sorry | V |
| TheoremV | `theoremV_all` | thm | §1.2, §5.10 | proved* (from `theoremV`) | V |
| Arcs | `Ak` | def | §1.3, §5.11, V-D9 | — | R |
| Arcs | `gridR` | def | §1.3, §5.11, V-D9 | — | R |
| Arcs | `chiA` | def | §1.3, §5.11, V-D9 | — | R |
| Arcs | `FR` | def | §1.3, §5.11, V-D9 | — | R |
| Arcs | `Major0` | def | §1.3, §5.11, V-D9 | — | R |
| Arcs | `Minor` | def | §1.3, §5.11, V-D9 | — | R |
| Arcs | `shiftR` | def | §1.3, §5.11, V-D9 | — | R |
| Arcs | `(instance)` | def | §1.3, §5.11, V-D9 | — | R |
| Arcs | `(instance)` | def | §1.3, §5.11, V-D9 | — | R |
| Arcs | `(instance)` | def | §1.3, §5.11, V-D9 | — | R |
| Arcs | `inversionR` | thm | §1.3, §5.11, V-D9 | sorry | R |
| Arcs | `FR_shift` | thm | §1.3, §5.11, V-D9 | sorry | R |
| Arcs | `shiftR_mem` | thm | §1.3, §5.11, V-D9 | sorry | R |
| Arcs | `shiftR_injOn` | thm | §1.3, §5.11, V-D9 | sorry | R |
| Arcs | `sum_dist_ge` | thm | §1.3, §5.11, V-D9 | sorry | R |
| Arcs | `l2_dist_triangle` | thm | §1.3, §5.11, V-D9 | sorry | R |
| Arcs | `grid_decomp` | thm | §1.3, §5.11, V-D9 | sorry | R |
| Arcs | `norm_lmean_sq_le` | thm | §1.3, §5.11, V-D9 | sorry | R |
| Arcs | `major0_lower` | thm | §1.3, §5.11, V-D9 | sorry | R |
| TheoremR | `MinorArcBound` | def | §1.3, §5.12 | — | R |
| TheoremR | `Ak_nonempty` | thm | §1.3, §5.12 | sorry | R |
| TheoremR | `reductionR` | thm | §1.3, §5.12 | proved* (from `inversionR`, `grid_decomp`, `major0_lower`, `Ak_nonempty`, …) | R |
| TheoremR | `hypR_of_large` | thm | §1.3, §5.12 | sorry | R |
| TheoremR | `conj5_of_minor` | thm | §1.3, §5.12 | proved* (from `reductionR`, `hypR_of_large`) | R |


Counts after leg L (VL): LocF 4/17/0 (auxiliary lemmas included). After the VL hand-in the integration build shows 36 `sorry`
declarations: Arcs 9, Jackson 14, Kernel 3, TheoremR 2, TheoremV 8.
Counts after leg P (VP): ParamsV 5/22/0 (auxiliary lemmas included). After the VP hand-in the integration build shows 44 `sorry`
declarations: Arcs 9, Jackson 14, Kernel 3, LocF 8, TheoremR 2, TheoremV 8.
Counts after leg W (VW): Mult 3/15/0, Word 3/18/0 (auxiliary lemmas included).
Counts after leg F: Classes 3/23/0, Feasible 0/10/0 (auxiliary lemmas of VS included); every other module as at S0.
Total 67 `sorry` left (73 at S0).

Counts at S0 (definitions / theorems proved or proved* / theorems `sorry`): Classes 3/5/3, Feasible 0/3/3,
CompareV 5/8/0, LocF 4/1/8, ParamsV 5/1/7, Mult 3/0/10, Word 3/2/6, Kernel 1/9/3, Jackson 14/4/14, TheoremV 6/1/8,
Arcs 10/0/9, TheoremR 1/2/2. Total 56 definitions (incl. 4 instances), 36 proved (6 of them proved*), 73 `sorry`.
Per leg: F 3/8/6, W 6/2/16, P 5/1/7, L 4/1/8, K 15/13/17, V 6/1/8, R 11/2/11, compiled 5/8/0.

## Deviations of form from the blueprint

None. The sources are byte-identical to `scratch-v-snapshot/KNice5/` (md5 checked against `eventeo:scratch-v`), whose
statements Appendix C prints. Only `lakefile.toml`/`lake-manifest.json` names changed (`scratchV` → `knice`).
`k_master` (§5.5, "the leg adds") and the optional `WordBasic` (§5.2) are not in the skeleton: they are the legs' own.
`MinorArcBound` sits in `TheoremR` (the §3.2 table), not `Arcs` (the §1.3 heading names both files).

## Pitfalls (BLUEPRINT-V Appendix A, plus ladder's)

1. **`maximum recursion depth` at a bare `sorry`** when a statement contains an exponent with the literal 446/447
   inside a natural expression (`P0 b k (DJ b m 446)`, `Mult b (DV b k) y`): `DV` is an `irreducible_def` for this
   reason; unfold with `DV_def` only inside proofs about `DV`. Keep `YV`, `mV` plain `def`s.
2. `TrigRep` closures: `dsimp only` before `rw` after `refine ⟨…, fun u => ?_⟩`.
3. `ee 0 = 1`: `by simpa using ee_intCast 0`.
4. Decidability of `Major0`/`Minor`: `Classical.decPred` instances in `Arcs`; never `open Classical` around
   `MinorArcBound`.
5. Names: `Nat.notMem_of_lt_sInf` (not `not_mem`), `Nat.length_digits` (no `digits_len`), no `Finset.card_piAntidiag`,
   no `Finset.one_sub_sum_le_prod`; see Appendix A.5.
6. `exponent … exceeds the threshold 256` warnings (`Kernel`, `TheoremR`, ladder's `ParamsJ`) are harmless.
7. Warnings "imports `Mathlib` … designed for use with the module system" appear on every Mathlib importer: harmless.

## VS (2026-12-12): S0 and leg F

- **S0**: package made from `scratch-v` (sources byte-identical), commit `7983f97`; full build exit 0; `kn-test` builds.
- **Leg F complete** (commits `aff6040`, `3be90d4`, handed in under the lock, integration build exit 0, 67 `sorry`
  warnings all outside `Classes`/`Feasible`). `#print axioms` of `feasible_iff`, `knice_feasible`, `len_sum_mod5`,
  `class_exists`, `class_big`, `residue_exists`, `knice_len`, `knice_residue`, `feasible_iff_six`: only `propext`,
  `Classical.choice`, `Quot.sound`. +581 lines.
- Route (no statement of the blueprint changed): `len_window` (every n ≥ 1 sits in [b^K, b^{K+1}) with total length in
  [5K+2, 5K+5]) gives `len_sum_mod5` and the converse half of `ClassData.mem`; thresholds are handled only through the
  three iff facts `n < X ↔ n^e < …` (`lt_croot_iff`), so `gaps` (b ≥ 64, V-D1 (d)), `triples` (b ≥ 4096, V-D1 (e)) and
  `gaps6` are lemmas about abstract X1, X2, X3; `class_core_gen` builds the four classes from any gap lemma;
  `class_big`'s s3 uses b^{w₃} ≤ b²·N₁³ (no factor 8 needed). `knice_len`/`knice_residue` are done inline in
  `Feasible` via `sum_map_count` (no `WordBasic`). `residue_exists`: the three cases of V-D2 with u = 2c + 2 in the
  case b ≡ 1 (mod 4).
- **Extension to b ≥ 6** (`feasible_iff_six`, separate theorem, same right side as `feasible_iff`): cheap. For b ≥ 6
  and K ≥ 2 (B = b^K ≥ b²) every class still has ≥ b roots (`gaps6`: 7/6 for the first gap, (b+1)⁶ ≤ b⁷ for the middle
  two, 7/6 for the last); w = kb ≥ 12 forces K ≥ 2. The only feasible (b, k) with kb < 12 are k = 1, b = 8, 9, 10,
  witnessed by n = 20, 27, 69 (lengths by `len_eq_iff` and `norm_num`; no `decide` on digits). No `interval_cases`
  over the 58 bases was needed.
- Pitfalls met: omega needs explicit implicit arguments when a `by omega` argument precedes the term that fixes them
  (`six_gap (b := b)`, `class_core (b := b) (K := K)`, `hin (N₁ + t)`); after `set B := b ^ K`, facts produced later
  still say `b ^ K` (`simp only [← hBdef] at F`); `positivity` cannot see `0 < B` from hypotheses (use `pow_pos`);
  anonymous-constructor syntax for an `extends` structure: `⟨C, (by omega), …⟩`.
- Next: nothing in F. `Ak_nonempty` (leg R) can be proved from `feasible_iff`'s argument (the class contains every
  residue); `theoremV` (leg V) needs `class_big` + `residue_exists`, both proved.

## VW (2026-12-12): leg W

- **Leg W complete**: all 16 statements of `Mult` (10) and `Word` (6) proved, no statement or definition changed (commits
  `55f5aa6` Mult, `3e6a31e` Word; handed in under the lock, integration build exit 0 at `3e6a31e`, 51 `sorry` warnings,
  none in `Mult`/`Word`). `#print axioms` of all 16: only `propext`, `Classical.choice`, `Quot.sound`. +370 lines.
- `Mult` route: `tauK_eq` (τ with natural powers: k!·k^y/(y!·k^k)), then two closed forms, `tauK_of_le`
  (descFactorial k (k−y) / k^(k−y)) and `tauK_of_ge` (k^(y−k) / descFactorial y (y−k)), from
  `Nat.factorial_mul_descFactorial`. Bounds by `Nat.descFactorial_le_pow`, `Nat.pow_sub_le_descFactorial`; `tauK_ge` by
  Bernoulli (`one_add_mul_le_pow`) on (1 − d/k)^d in both cases (above the centre via k/(k+d) ≥ 1 − d/k), so no
  product Π(1 − i/k) is needed. `mult_ge` uses `one_sub_sum_le_prod` (induction). `card_piAntidiag_le`: b = n+1, the
  map y ↦ y ∘ castSucc into `piFinset (range (N+1))`, injective by `Fin.sum_univ_castSucc` + `Fin.lastCases`.
- `Word` route: no import of `Ladder.MainJ`/`CountJ` (kept `Word`'s imports as in the skeleton): `count_digits` and
  `sum_digits_eq` by the strong induction of ladder's `countP_digits_gen`; every product/sum over positions is sorted by
  digit with `Finset.prod_fiberwise_of_maps_to` into `range b` and reindexed with `Fin.prod_univ_eq_prod_range`
  (`prod_digit_fiber`, `sum_digit_fiber`, `card_digit_fiber`); these serve `pdig_word`, `pdigE_word` (no 2D ≤ w needed),
  `sum_cnt`, `sum_ecnt`, `sum_mul_cnt_modEq` (`Nat.modEq_digits_sum`, b = 2 by `Nat.modEq_one`).
- Mathlib v4.36.0 names met: the ordered-semiring product lemmas are `Finset.prod_le_one₀`, `Finset.prod_le_prod₀`
  (`Finset.prod_le_one`/`prod_le_prod` are now the monoid ones, one argument); `Nat.pos_pow_of_pos` is gone (use
  `Nat.pow_pos`); `dif_pos` deprecated; `(Nat.digits b N).count c` with `c : Fin b` needs `(c : ℕ)` explicitly;
  `∑ x, y x` and `univ.sum y` are different atoms for `omega` (restate by `have : ∑ x, y x = N := hy'`).
- Note for the director: the leg brief named `model_lower` as part of this milestone; it is in `TheoremV` (leg V in
  the blueprint's §6 table and in the statement table above), not in `Word`/`Mult`, so it was not touched. Everything
  `model_lower` needs from W (`mult_ge`, `P0_ge`, `sum_mult`, `lmean_pow_fth`) is now proved.

## VP (2026-12-12): leg P

- **Leg P complete** (commit `4377844`, merged into `knice` as `f7c3198` under the lock; integration build exit 0, no
  `sorry` in `ParamsV`). All 7 statements proved, unchanged: `sizeV`, `YV_pow`, `DV_facts`, `w2_room`, `hypV`, `etaV`,
  `eaddV`; `#print axioms` of each (and of `k_master`): only `propext`, `Classical.choice`, `Quot.sound`. ParamsV
  79 → 460 lines (+388). `Check.lean` also prints `etaV`, `DV_facts`, `w2_room`, `sizeV`, `YV_pow` (lines marked "(VP)").
- Route (ladder M6's pattern): `sizeV'` collects every size fact (ℒ ≥ 5364, G ≥ 5369, G^446 ≤ b, b ≥ 4096,
  2^46(ℒ+1)² ≤ b, b³λ′² ≤ 25k, λ′ ≥ 5, kb ≤ b^λ′) and every proof `clear`s `hG` right after; no `maxRecDepth` needed.
  Master inequality in the form `k_master : b³λ′² ≤ 25k` (n = λ′−4 ≥ 1: k > b^{n+2} = b³b^{n−1} ≥ b³4^{n−1} ≥ b³n²,
  λ′ ≤ 5n); `arithV` does `DV_facts` (c),(d) and `w2_room` in the free parameters (b, λ′, ℒ, k, Y, D) with u = bλ′,
  v = ℒ+1: 4D+46b ≤ 300438uv, 500·300438² ≤ 2^46; 3(2D + (K₁+2)·7(448Y+2)v) ≤ 1419840588·u²v. `big_L`: 2^46(L+1)² ≤ 2^L
  for L ≥ 120 via L/4 < 2^{L/4}.
- `DV` is unfolded only in `DV_eq` (D = (37548Y+2)(ℒ+1)), `DV_ge` (5K₁ ≤ D) and the `hLam` field. `tauV_eq`, `K1V_eq`,
  `K2V_eq` turn `tauJ/K1J/K2J (mV b k) 446` into 447Y, 37548Y+2, 103704Y+3.
- `hypV`/`eaddV` reuse ladder's `sigma_le_arcs`, `hsmall_real`, `hQJ`, `hVJ`, `hpJ`, `hsJ`, `TJ_strictMono`,
  `eadd_finalJ` with r = 446 instantiated directly (`G447V : G^(446·(446+1)) ≤ b^446` by `rw [← pow_mul]`); copies
  `hsmall_termV`/`hsmallV` are `hsmall_termJ`/`hsmallJ` with any natural Gn. No recursion-depth trouble met with the
  literal 446 anywhere in these proofs. `etaV`'s first term needed `eta_term1V` (N ≤ B^λ′ in place of N ≤ B, since
  w ≤ kb ≤ b^λ′); the second uses only 447Y+1 ≤ 448Y+2 and (9/10)^7 ≤ 1/2.
- Pitfalls: `rw [pow_add]` matched `(b^λ)^(b+1)` (as `(·)^(b+1)`) instead of `b^(8+…)`: give the base,
  `pow_add b 8`. Passing `rfl` for `Y = 8 + (b+1)λ′` made `Y` unfold in the result: give `(Y := YV b k)`.
- Not done: `NV` has no lemma here (none in the blueprint's table). Nothing false or inconsistent found.

## VL (2026-12-12): leg L

- **Leg L complete** (commits `7029bd1`, `bfda7c0`, merged into `knice` as `a6bf096` under the lock at 07:07 UTC;
  integration build exit 0, 36 `sorry` declarations left, none in `LocF`). All 8 statements proved, unchanged:
  `norm_eps_le`, `norm_eps_le_cell`, `parseval_centres`, `sum_norm_Emom_le`, `exp_pi_half_lt`, `sum_Bcell_le`,
  `norm_phi_le_67`, `loc_F`; `#print axioms` of each: only `propext`, `Classical.choice`, `Quot.sound`.
  LocF 77 → 461 lines (+384).
- **Import added**: `import Ladder.Blocks` in `LocF` (for `tau_two_thirds`, `rho_scalar`; ladder is read-only and
  already built, so no cost). No other module touched.
- Route. (i) `sum_le_sqrt_card_mul` from `sq_sum_le_card_mul_sum_sq` + `Real.abs_le_sqrt`. (iii) in ℂ through
  `Complex.mul_conj'` (z·conj z = ‖z‖²), `Finset.sum_mul_sum`, `ee_mul_conj`, `sum_comm`, and `sum_ee_centres`
  (e((c′−c)(a+½)/b) = e((c′−c)/2b)·e(a(c′−c)/b), `sum_ee_div`, `Int.eq_zero_of_abs_lt_dvd`), then `Finset.sum_ite_eq`.
  (iv) E_j(x) = e(c₀x)·(1/b)Σ v_j(c)e(−cx), Cauchy–Schwarz over the centres and (iii). (ii) `eps_decomp` (pure ee
  algebra), `ee_taylor` (`Complex.exp_bound'` with ‖2πiw‖ = 2π|w|), `taylor_split` (abstract in P, d, δ: the finite
  exchange Σ_c Σ_j, one `mul_pow` after rewriting 2πi(−dδ) = (−2πiδ)·d). Constant: |c − c₀| ≤ (b−1)/2 gives
  2π|w| ≤ π(b−1)/(2b), which makes `exp_bound'`'s hypothesis hold already at b = 2 (with |c − c₀| ≤ b/2 it fails at
  b = 2 — the statement has `2 ≤ b`). (v) `four_mul_two_pow_le_factorial` (4b·2^b ≤ b!, b ≥ 8, `Nat.le_induction`,
  base by `decide`); `exp_pi_half_lt` via e^{π/2} ≤ e·e^{0.575}, `Real.exp_bound'` (n = 5), `Real.exp_one_lt_d9`.
  (vi) as ladder's `norm_phiB_le_rho` with m = 1. (vii) direct, `norm_sub_norm_le` for the triangle steps.
- Pitfalls: `rw [mul_left_comm, Finset.mul_sum]` then `congr 1` on `b⁻¹ * Σ = ee * (b⁻¹ * Σ)` leaves a stuck
  `AddCommMonoid ?m` goal: use `simp_rw [Finset.mul_sum]` and one `Finset.sum_congr`. `field_simp` closes
  `π/b = 2π·(1/(2b))` by itself (a trailing `ring` errors with "no goals"). `if_pos`/`if_neg` are deprecated in
  this Mathlib (warnings only).
- Nothing false or inconsistent found. The blueprint's fallback (two sample points per cell) was not needed.

## For the director

- The blueprint (§0, V-D2, §7.2) says 6 ≤ b < 64 "would need a finite list of witnesses of large size" and calls it
  low value: in fact it needs three one-line witnesses (b = 8, 9, 10, k = 1) and a 100-line gap lemma; done as
  `feasible_iff_six`. The checker's "M ≥ b − 1" is met with M ≥ b for all b ≥ 6, K ≥ 2.
- Blueprint V-D1 (e) cites "729·11⁶ ≤ 10⁶·4096" for X_{i+1} ≥ 3X_i: correct (the constant is (3.3)⁶ ≈ 1291 ≤ b), so
  `class_big` genuinely needs b ≥ 1292 there; b ≥ 4096 is as designed.
- Nothing inconsistent found at S0. `fixed_base_comparison`/`chi_compareR` print only the three standard axioms;
  every main theorem prints `sorryAx` (expected).
