# conj5 (line F5): hand-over notes

Integration repository `eventeo:~/research/leanc/conj5f/` (Lake package `conj5`, library `Conj5`, 14 modules);
mirror on ivory `F5/conj5/` (sources only; this file lives on ivory only). Blueprint: `F5/BLUEPRINT-F5.md`.
Leg brief: `F5/BRIEF-LEG.md`.

## State

- 2026-12-12 13:53 UTC, S0: skeleton complete, commit `b193366`. 156 definitions/structures, 104 theorems:
  93 `sorry`, 9 proved, `theoremA`/`conj5_holds` proved from `theoremC` (`proved*`). Full build exit 0
  (`logs/s0-build.log`: 18,340 jobs, only `Conj5.*` compiled, nothing fetched, 1 min 43 s; 93 `sorry` warnings).
  `Check.lean` exit 0 (`logs/s0-check.log`): the 9 proved lemmas show no `sorryAx`.

- 2026-12-12 14:12 UTC, ARITH: all 15 `sorry`s of `Conj5.Arith` proved, commit `da2d32d` (handed in; full build
  exit 0, 18,340 jobs, 78 `sorry` warnings, none in `Arith`; `logs/arith-handin.log`).

- 2026-12-12 14:28 UTC, SITES: all 10 `sorry`s of `Conj5.Sites` proved, merge `683dcff` (handed in; full build
  exit 0, 18,340 jobs, 39 `sorry` warnings, none in `Sites`; `logs/sites-handin.log`).

## Layout

```
conj5f/
  lakefile.toml        package conj5; requires mathlib v4.36.0, niceness-conjectures @ 7eb2feab (subDir
                       conjectures/lean), and by path ../weyl-top ../digitsum-crude ../conj10 ../ladder ../knice;
                       [[lean_lib]] Conj5 with leanOptions = {autoImplicit = false}
  lake-manifest.json   = scratch-f5's (knice's with a knice path entry at the head; name conj5), unchanged
  lean-toolchain       leanprover/lean4:v4.36.0
  Conj5.lean           imports the 14 modules
  Conj5/*.lean         Sites Arith Cosets Formal Design Macro Strings HighPart Expansion Switch Compare Lifts Solve Main
  Check.lean           #print axioms of the final and main intermediate theorems and of every proved lemma
  .lake/packages/      real directory; absolute links = readlink -f of knice/.lake/packages/* (mathlib, batteries,
                       aesop, Qq, proofwidgets, plausible, importGraph, LeanSearchClient, Cli -> digitsum-crude's;
                       niceness-conjectures -> conj10's pinned clone). Never lake update / lake exe cache get.
  logs/                build logs (git-ignored, mirrored)
```

Imports (linear chain, as blueprint §4.2): Sites → Arith → Cosets → Formal → Design → Macro → Strings → HighPart
→ Expansion → {Switch, Compare}; Compare → Lifts; Design → Solve; {Switch, Lifts, Solve} → Main. External:
Sites imports `Mathlib`, `NicenessConjectures.Basic`; Expansion `KNice5.Word`; Main `KNice5.Feasible` (which imports
`KNice5.Classes`: `class_big`), `NicenessConjectures.Statements`.

## How to build one module

```
ssh claude@eventeo; export PATH=$HOME/.elan/bin:$PATH
cd ~/research/leanc/c5-<leg>; nice -n 10 lake build Conj5.Sites > logs/<name>.log 2>&1
```
`Conj5.Arith` with `Sites` in a fresh clone: 28 s. Axioms: `lake env lean Check.lean` (after a build).

## How to make a clone

```
cd ~/research/leanc && git clone -q conj5f c5-<leg> && mkdir -p c5-<leg>/.lake c5-<leg>/logs \
  && ln -s ../../conj5f/.lake/packages c5-<leg>/.lake/packages
```
Tested by S0: `c5-test` (left in place), `lake build Conj5.Arith` exit 0 in 28 s, nothing fetched, `git status` clean.
Commit identity: `git -c user.name=<R> -c user.email="$(git -C ~/research/leanc/digitsum-crude log -1 --format=%ae)"`.
`pull.rebase` is `false` in conj5f (set it in your clone too, or pass `--no-rebase` as the brief does).
Hand-in: exactly as `F5/BRIEF-LEG.md` (pull master into the clone, rebuild your modules, then under
`flock ~/research/leanc/integration.lock` pull the clone into conj5f and run the full `nice -n 10 lake build`).

## Every statement

Status: `proved` = no `sorry` in the proof; `proved*` = composed from `sorry`'d statements, no work left;
`sorry` = to prove. Blueprint column: §5.x is the lemma list (statements verbatim in Appendix C), F5-Dx the
departure that names the lemma. Leg: blueprint §6. Expansion is split between EXPAND, AFFINE and FORMAL; `Lifts`
belongs to STRINGS; `Solve` and `Main` to SOLVE+MAIN.

| module | name | blueprint | status | leg |
|---|---|---|---|---|
| `Sites` | `negLe_iff` | §5.1, F5-D1, F5-D2 | proved | SITES |
| `Sites` | `negLt_iff` | §5.1 | proved | SITES |
| `Sites` | `digit_gap` | §5.1 | proved | SITES |
| `Sites` | `digit_win` | §5.1 | proved | SITES |
| `Sites` | `len_U` | §5.1 | proved | SITES |
| `Sites` | `count_formula` | §5.1 | proved | SITES |
| `Sites` | `sum_perVec` | §5.1 | proved | SITES |
| `Sites` | `count_move` | §5.1, F5-D2 | proved | SITES |
| `Sites` | `count_move_zero` | §5.1, F5-D2 | proved | SITES |
| `Sites` | `count_recoef` | §5.1, F5-D2 | proved | SITES |
| `Arith` | `dd_pos` | §5.2 | proved | ARITH |
| `Arith` | `dd_coprime` | §5.2 | proved | ARITH |
| `Arith` | `twoP_mul_ups` | §5.2 | proved | ARITH |
| `Arith` | `p_dvd_dd` | §5.2 | proved | ARITH |
| `Arith` | `pow_PP_mod` | §5.2 | proved | ARITH |
| `Arith` | `pow_PP_mod_dvd` | §5.2 | proved | ARITH |
| `Arith` | `perVec_scale` | §5.2 | proved | ARITH |
| `Arith` | `perVec_const` | §5.2 | proved | ARITH |
| `Arith` | `perVec_zero` | §5.2 | proved | ARITH |
| `Arith` | `dvec_mem` | §5.2 | proved | ARITH |
| `Arith` | `lam_decomp` | §5.2 | proved | ARITH |
| `Arith` | `L0_props` | §5.2 | proved | ARITH |
| `Arith` | `hh_props` | §5.2 | proved | ARITH |
| `Arith` | `rC_lt` | §5.2 | proved | ARITH |
| `Arith` | `winVec_int` | §5.2 | proved | ARITH |
| `Arith` | `collision` | §5.2 | proved | ARITH |
| `Arith` | `Kal_lt_Ksep` | §5.2 | proved | ARITH |
| `Cosets` | `Kset_card` | §5.3 | proved | COSETS |
| `Cosets` | `zero_mem_Kset` | §5.3 | proved | COSETS |
| `Cosets` | `Kset_disjoint` | §5.3 | proved | COSETS |
| `Cosets` | `mul_b_mem_Kset` | §5.3 | proved | COSETS |
| `Cosets` | `lift_average` | §5.3, F5-D5 | proved | COSETS |
| `Cosets` | `orbit_identity` | §5.3 | proved | COSETS |
| `Cosets` | `omg_nonneg` | §5.3 | proved | COSETS |
| `Cosets` | `sum_omg` | §5.3 | proved | COSETS |
| `Cosets` | `uk_close` | §5.3 | proved | COSETS |
| `Cosets` | `uk_symm` | §5.3 | proved | COSETS |
| `Cosets` | `uu_close` | §5.3 | proved | COSETS |
| `Cosets` | `uu_symm` | §5.3 | proved | COSETS |
| `Cosets` | `sum_uu` | §5.3 | proved | COSETS |
| `Formal` | `evalB_monomial` | §5.4 | proved | FORMAL |
| `Formal` | `mpos_add` | §5.4, F5-D3 | proved | FORMAL |
| `Formal` | `zdeg_add` | §5.4 | proved | FORMAL |
| `Formal` | `ldeg_add` | §5.4 | proved | FORMAL |
| `Formal` | `support_npoly_pow` | §5.4, F5-D3 | sorry | FORMAL |
| `Formal` | `coeff_npoly_pow_int` | §5.4, F5-D3 | sorry | FORMAL |
| `Formal` | `coeff_npoly_pow_macro` | §5.4, F5-D3 | sorry | FORMAL |
| `Formal` | `evalB_npoly` | §5.4 | sorry | FORMAL |
| `Design` | `t0_sums_sep` | §5.5 | proved | DESIGN |
| `Design` | `t0_shape` | §5.5 | proved | DESIGN |
| `Design` | `chamber_sep` | §5.5 | proved | DESIGN |
| `Design` | `chamber_order` | §5.5 | proved | DESIGN |
| `Design` | `Sid_sum` | §5.5 | proved | DESIGN |
| `Design` | `Fid_t0` | §5.5 | proved | DESIGN |
| `Design` | `jac_lower` | §5.5, F5-D6 | proved | DESIGN |
| `Design` | `Sid_lip` | §5.5 | proved | DESIGN |
| `Design` | `iota_pos` | §5.5 | proved | DESIGN |
| `Design` | `ic_of_large` | §5.5, F5-D4 | proved | DESIGN |
| `Macro` | `macroOf_bounds` | §5.6 | proved | MACRO |
| `Macro` | `cst_macroOf` | §5.6 | proved | MACRO |
| `Macro` | `upF_sq` | §5.6 | proved | MACRO |
| `Macro` | `upF_cu` | §5.6 | proved | MACRO |
| `Macro` | `sgnTop_sq` | §5.6 | proved | MACRO |
| `Macro` | `coeff_sq_sign` | §5.6 | proved | MACRO |
| `Macro` | `upF_lift` | §5.6, F5-D5 | proved **as repaired** (erratum E1: + `hL`; blueprint form was false) | MACRO, FIX1 |
| `Strings` | `strings_exist` | §5.7 | proved | STRINGS |
| `Strings` | `strOf_spec` | §5.7 | proved | STRINGS |
| `Strings` | `Amarg_prob` | §5.7 | proved | STRINGS |
| `HighPart` | `code_decode` | §5.8 | proved | HIGH |
| `HighPart` | `code_le` | §5.8 | proved | HIGH |
| `HighPart` | `pattern_sep` | §5.8 | proved | HIGH |
| `HighPart` | `designed_gap` | §5.8 | proved | HIGH |
| `HighPart` | `pattern_near_code` | §5.8, F5-D10, F5-D2 | proved | HIGH |
| `HighPart` | `pattern_lower` | §5.8, F5-D2 | proved | HIGH |
| `HighPart` | `pattern_le_top` | §5.8 | proved | HIGH |
| `Expansion` | `topSite_mem` | §5.9 | sorry | EXPAND |
| `Expansion` | `siteList_ok` | §5.9 | sorry | EXPAND |
| `Expansion` | `len_nR` | §5.9, F5-D4 | sorry | EXPAND |
| `Expansion` | `nR_mod` | §5.9 | sorry | EXPAND |
| `Expansion` | `negLe_clusterTop` | §5.9, F5-D10 | sorry | AFFINE |
| `Expansion` | `Fcnt_ns` | §5.9 | sorry | FORMAL |
| `Expansion` | `Fcnt_sum` | §5.9, F5-D6 | sorry | AFFINE |
| `Expansion` | `count_affine` | §5.9, F5-D10 | sorry | AFFINE |
| `Expansion` | `Fcnt_affine` | §5.9 | sorry | FORMAL |
| `Switch` | `moved_site_ok` | §5.10, F5-D2 | sorry | SWITCH |
| `Switch` | `switch_one` | §5.10, F5-D2 | sorry | SWITCH |
| `Switch` | `switch_many` | §5.10 | proved* (from `switch_one`) | SWITCH |
| `Compare` | `Fcnt_cols` | §5.11 | sorry | COMPARE |
| `Compare` | `Gam_prob` | §5.11 | sorry | COMPARE |
| `Compare` | `Gam_sq` | §5.11 | sorry | COMPARE |
| `Compare` | `Gam_cu` | §5.11 | sorry | COMPARE |
| `Compare` | `F_close` | §5.11 | sorry | COMPARE |
| `Lifts` | `exists_small_of_sum_sq` | §5.12, F5-D5 | proved | STRINGS |
| `Lifts` | `sum_sq_indep` | §5.12, F5-D5 | proved | STRINGS |
| `Lifts` | `liftOf_lt` | §5.12 | proved | STRINGS |
| `Lifts` | `liftOf_diff` | §5.12, F5-D5 | proved | STRINGS |
| `Lifts` | `lifts_exist` | §5.12, F5-D5 | proved (no sorryAx since FIX1) | STRINGS |
| `Lifts` | `lifts_prime` | §5.12 | proved (no sorryAx since FIX1) | STRINGS |
| `Solve` | `slope_of_box` | §5.13, F5-D6 | sorry | SOLVE+MAIN |
| `Solve` | `sys_lower` | §5.13, F5-D6 | sorry | SOLVE+MAIN |
| `Solve` | `solve_round` | §5.13 | sorry | SOLVE+MAIN |
| `Main` | `theoremC` | §5.14, F5-D4 | sorry | SOLVE+MAIN |
| `Main` | `theoremA` | §5.14 | proved* | SOLVE+MAIN |
| `Main` | `conj5_holds` | §5.14 | proved* | SOLVE+MAIN |

### Count of `sorry` per leg

| leg | sorry | proved |
|---|---|---|
| SITES | 0 | 10 |
| MACRO | 0 | 7 (`upF_lift` as repaired, E1; + `upF_lift_of_le`) |
| HIGH | 0 | 7 |
| EXPAND | 4 | 0 |
| COMPARE | 5 | 0 |
| DESIGN | 0 | 10 |
| AFFINE | 3 | 0 |
| COSETS | 0 | 13 |
| STRINGS | 7 | 2 |
| SWITCH | 3 | 0 |
| FORMAL | 6 | 4 |
| ARITH | 0 | 17 |
| SOLVE+MAIN | 4 | 2 |
| total | 39 | 65 |

### Per module

| module | definitions | theorems proved | theorems sorry |
|---|---|---|---|
| `Sites` | 18 | 10 (+39 aux in `Conj5.SitesAux`) | 0 |
| `Arith` | 13 (+1 aux `Arith.pcnt`) | 17 (+13 aux) | 0 |
| `Cosets` | 5 (+2 aux `csz`, `WW`) | 13 (+28 aux) | 0 |
| `Formal` | 20 | 4 | 4 |
| `Design` | 22 | 10 | 0 |
| `Macro` | 21 | 0 | 7 |
| `Strings` | 4 | 0 | 3 |
| `HighPart` | 17 (+8 aux `labelSum`, `mposHom`, `nonT`, `hiE`, `loA`, `wsum`, `ext0`, `dig`) | 7 (+35 aux) | 0 |
| `Expansion` | 9 | 0 | 9 |
| `Switch` | 0 | 0 | 3 |
| `Compare` | 4 | 0 | 5 |
| `Lifts` | 1 | 2 | 4 |
| `Solve` | 2 | 0 | 3 |
| `Main` | 20 | 2 | 1 |

Definitions and structures (no `sorry` in any of them; nothing is defined in namespace `Niceness`; every name is
in namespace `Conj5`):

- `Sites`: `Sites`, `Sites.val`, `Sites.above`, `Sites.atAbove`, `Sites.negLe`, `Sites.negLt`, `Sites.up`, `Sites.upGe`, `Sites.nextPos`, `Sites.gap`, `Sites.IsTop`, `gdig`, `perVec`, `winDig`, `winVec`, `Sites.Ok`, `Sites.TopOk`, `Sites.U`
- `Arith`: `dd`, `PP`, `twoP`, `ups`, `dvec`, `InLam`, `L0`, `XX`, `hh`, `aC`, `rC`, `Kal`, `Ksep`
- `Cosets`: `gg`, `Kset`, `omg`, `uk`, `uu`
- `Formal`: `Var`, `HighExp`, `vpos`, `mpos`, `evalB`, `Macro`, `High`, `Rpoly`, `Cpoly`, `Hplus`, `n0poly`, `npoly`, `nRoot`, `macroMono`, `macroSet`, `zdeg`, `ldeg`, `isMacroVar`, `macroPart`, `labelPart`
- `Design`: `N1`, `sig`, `eps0`, `rho`, `t0`, `zz`, `wt`, `tsum`, `InBox`, `Sep`, `Chamber`, `QQ`, `Abar`, `Astar`, `Aprime`, `epsD`, `Al`, `Amarg`, `IC`, `Sid`, `Fid`, `iota`
- `Macro`: `Strs`, `cres`, `dres`, `dresPrev`, `macroOf`, `MacroBounds`, `cst`, `flt`, `stateOf`, `upF`, `kappa`, `sgnTop`, `piSl`, `succM`, `topM`, `tsumAt`, `gapQ`, `Fcnt`, `BulkSq`, `BulkCu`, `kpr`
- `Strings`: `symCount`, `diffCount`, `strOf`, `designStrs`
- `HighPart`: `A0`, `Amax`, `Acal`, `wW`, `Z0`, `GG`, `TT`, `Theta`, `Ec`, `hexp`, `isLabel`, `IsPattern`, `code`, `collapse`, `triS`, `triU`, `HighOk`
- `Expansion`: `dropSet`, `siteSet`, `mergeNum`, `siteList`, `topSite`, `nR`, `RootOk`, `alphaF`, `betaF`
- `Switch`: 
- `Compare`: `delta`, `Gam`, `psiCol`, `LiftOk`
- `Lifts`: `liftOf`
- `Solve`: `Bstar`, `IsAffine`
- `Main`: `etaQ`, `M0`, `mm`, `strs`, `HcOf`, `liftsOf`, `Mr`, `Bst`, `JJ`, `nsw`, `ctypeOf`, `etaRef`, `jmaxOf`, `highOf`, `Tr`, `Thr`, `Eof`, `V0of`, `V0`, `KK`


## Deviations of form from the blueprint

- None in any definition or statement: the modules are the scratch package's sources byte for byte
  (`diff` against `scratch-f5` and against `F5/scratch-f5-snapshot` empty); the declaration names agree one to one with
  Appendix C (260 = 260).
- **Erratum E1 (FIX1, 2026-12-12, director's decision): `Macro.upF_lift` has the extra hypothesis
  `hL : L (μ .Y % m) ≤ L (μ .Y % m - 1) + 4 * (b - 1)`** (the blueprint's form was false; see `F5/ERRATA.md`);
  `Lifts.lift_term` (auxiliary) takes `hL` too, supplied in `lifts_exist` from `liftOf_lt`.
- The directory is `conj5f`, not `conj5` (§4.0), as the leg brief says; the Lake package name is `conj5`.
- `.lake/packages` links point at the final directories (`readlink -f`); for this tree they are the same targets as
  `knice`'s links (those already point at real directories).
- Added: `Check.lean`, `.gitignore` (`.lake/`, `logs/`).
- Not stated (the blueprint names them without a statement): the spec lemmas `liftsOf_spec`, `Eof_spec`,
  `M0_ge`, `KK_ge` that §5.14 asks the SOLVE+MAIN leg to "give first" (state them in `Main` as auxiliary lemmas);
  `mono_split`, `mpos_split` of §7.1 risk 2 (EXPAND states them in `Expansion` or asks FORMAL).

## Pitfalls (blueprint Appendix A and §7.1)

- Sizes: `M0`, `V0`, `KK` are `irreducible_def` (unfold only by `M0_def`, `V0_def`, `KK_def`). `hh` (Arith), `wW`,
  `GG`, `TT`, `Theta` (HighPart) are plain `def`s with `b ^ …` / `Nat.log` inside: if `whnf`, `decide`, `simp` or
  `omega` hits `maximum recursion` or a deep evaluation on them, the fix is to make them `irreducible_def` (no
  statement changes; the module's owner does it, or ask the director). Never let `norm_num`/`decide` see
  `4 ^ b`-sized numerals; `ring`/`norm_num` do not evaluate above 2^256; `generalize` big constants before
  `nlinarith`/`positivity`.
- What unfolds during elaboration: `PP b = dd b ^ 3` and `dd` is an `if` on the parity of `b − 1`
  (`simp [PP, dd]` splits into two cases; prefer `dd_pos`, `p_dvd_dd`, `dd_coprime`); `Sites.negLe`/`negLt` are
  `decide` of an `Int` inequality (rewrite with `decide_eq_true_eq`, never evaluate); `Fcnt`, `Gam`, `siteSet`,
  `macroSet` are large `Finset` sums/images over `Var b ns →₀ ℕ` (never `decide`/`simp` them open; work with
  membership lemmas); `Eof`, `liftsOf` are `Classical.epsilon` choices (use `Classical.epsilon_spec` with the
  existence lemma).
- `MvPolynomial` coefficients are `(p).coeff s` (polynomial first; `MvPolynomial.coeff` is not a constant here).
- `autoImplicit` is off: a misspelt name is an error, not a silent variable.
- `Finsupp.filter` needs a `Bool`-valued predicate (`isMacroVar v = true`), not a `match` into `Prop`.
- Implicit `q` in `Var q ns` is not inferred from `mpos … (triS ν)`: write `mpos (q := b) …`.
- `Finset.sup'` in a statement needs a nonemptiness proof: bounds are stated with an explicit `r`.
- Offsets are `x : ℕ → ℕ` (only `j < b` matters).
- Several runners share eventeo (6 cores, 15 GB): build single modules in clones, `nice -n 10`.

## For the director

- **(MACRO, 2026-12-12) `upF_lift` is false as stated.** [RESOLVED by FIX1: erratum E1, `F5/ERRATA.md`.] It has no bound on `L`, and the shift is written with the
  truncated natural difference `(L (i−1) + 4p − L i) % 4p` (i := μ.Y % m). Lemma 3.8 (proved here as
  `upF_lift_of_le`) gives `ξ_L ≡ ξ_0 + 3k′p(L_{i−1} − L_i) (mod d²)` for all `L`; when `L i > L (i−1) + 4p` the
  truncation replaces `L_{i−1} − L_i` by `0`. Counterexample: b = 20 (p = d = 19, d² = 361), m = 8, ns = 0, any `a`,
  `Hc = 0`, μ = `Y³` = `eY 3` (∈ `macroSet 20 0 8 3`, `BulkCu 8 3`, k′ = `kpr 0` = 1, i = 3),
  `L := fun i => if i = 3 then 77 else 0` (77 = 4p + 1). Then the left side is `(ξ_0 − 3·19·77) mod 361` and the
  right side `ξ_0 mod 361`; they differ because 3·19·77 = 4389 = 12·361 + 57. (Derived from the proved Lemma 3.8
  congruence, which is the proof of `upF_lift_of_le` without its last truncation step; the negation itself is not
  formalised.) **Repair (weakens nothing):** add `(hL : L (μ .Y % m) ≤ L (μ .Y % m - 1) + 4 * (b - 1))` (or
  `∀ i, L i < 4 * (b - 1)`); that statement is `Conj5.upF_lift_of_le`, proved, axioms clean. The only user,
  `lifts_exist` (STRINGS), takes `L := liftOf Δ` with `liftOf_lt : L i < 4p`, so it can call `upF_lift_of_le`
  directly. `upF_lift` itself is left `sorry` (not altered). **Note: `lifts_exist` as handed in by SS uses
  `upF_lift`, so its proof currently rests on a false statement; switching that call to `upF_lift_of_le` (with
  `liftOf_lt`) removes the problem.**

- (SS, 2026-12-12) Not false, a statement gap: `switch_one`/`moved_site_ok` need two facts no module states: the
  exact coefficient 6·X·aC of `Y^{3(m+1)} U_ν V_ν W_ν` in `npoly³` (with support membership), and the coefficient
  factorisation of F5-D3.2 with positive label-part coefficients. Suggest FORMAL (or a repair leg) states and proves
  them before the SWITCH leg resumes. Details in section "SS".

- Nothing found inconsistent while assembling; no statement was proved or changed here, so nothing new about
  truth. Observations:
  1. Three legs prove statements in the same file `Conj5/Expansion.lean`: EXPAND (`topSite_mem`, `siteList_ok`,
     `len_nR`, `nR_mod`), AFFINE (`negLe_clusterTop`, `count_affine`, `Fcnt_sum`), FORMAL (`Fcnt_ns`,
     `Fcnt_affine`). Git merges disjoint hunks, but auxiliary lemmas should go next to the leg's own statements
     (or the director schedules them apart: rounds 2, 3, 4 already do).
  2. `liftsOf` is chosen with `LiftOk 0 …` (ns = 0) while the root has `nsw b` switches; the route that needs no
     extra statement is `F_close` at `ns = 0` followed by `Fcnt_ns` (F_close is stated for every `ns`). Same for
     `Bst` (built from `betaF`, i.e. `Fcnt 0`) against `Eof`/`count_affine` (`Fcnt (nsw b)`): `Fcnt_ns` bridges.
  3. `theoremC` uses `knice`'s `class_big`, `len_sum_mod5`, `sum_cnt`, `sum_mul_cnt_modEq`, all reachable through
     `KNice5.Feasible`/`KNice5.Word`.
  4. The spec lemmas of §5.14 and `mono_split`/`mpos_split` have no blueprint statement (see Deviations).

### Which other legs' statements each leg uses (from the routes of §3/§5 and the statement types)

Every statement exists with `sorry`, so any order is possible; this is the use list (a leg's proofs depend on the
*statements* only; external `knice`/Mathlib lemmas not listed). Definitions of earlier modules are used everywhere
and are not listed.

| leg | uses statements of |
|---|---|
| SITES | none (`KNice5.count_digits`) |
| ARITH | none required (may use SITES `sum_perVec`) |
| COSETS | ARITH (`dd_coprime`, `pow_PP_mod`/`pow_PP_mod_dvd`, `perVec_scale`), SITES (`sum_perVec`) |
| FORMAL | ARITH (`L0_props`, `dd_coprime`) for `coeff_npoly_pow_int`; `Fcnt_ns`/`Fcnt_affine`: none (Macro definitions only) |
| DESIGN | COSETS (`uu_close`, `uu_symm`, `sum_uu`, `uk_close`) for `Fid_t0`, `Sid_*`, `ic_of_large`; FORMAL (`mpos_add`, proved) for `chamber_order` |
| MACRO | FORMAL (`support_npoly_pow`, `coeff_npoly_pow_macro`, `mpos_add`), ARITH (`twoP_mul_ups`, `dd_coprime`, `p_dvd_dd`), COSETS (`mul_b_mem_Kset`, `Kset_card`) for `upF_cu`/`upF_lift`; DESIGN (`t0_shape`) for `sgnTop_sq`/`coeff_sq_sign` |
| STRINGS | `Strings`: DESIGN (`t0_shape`, `iota_pos` for `Amarg_prob`); `Lifts`: MACRO (`upF_lift`, `upF_cu`), COSETS (`lift_average`, `Kset_card`, `orbit_identity` for `lifts_prime`), ARITH (`perVec_scale`) |
| HIGH | ARITH (`hh_props`, `L0_props`), FORMAL (`mpos_add`, `ldeg_add`, `zdeg_add`) |
| EXPAND | FORMAL (`support_npoly_pow`, `coeff_npoly_pow_int`, `coeff_npoly_pow_macro`, `evalB_npoly`), HIGH (`pattern_sep`, `pattern_le_top`, `designed_gap`, `code_le`), MACRO (`coeff_sq_sign`, `macroOf_bounds`), DESIGN (`chamber_order`, `t0_shape`), ARITH (`pow_PP_mod`, `dd_coprime`, `hh_props`, `L0_props`), SITES (`len_U`, `negLe_iff`) |
| AFFINE | SITES (`count_formula`, `sum_perVec`, `negLe_iff`), EXPAND (`siteList_ok`, `topSite_mem`), DESIGN (`chamber_sep`, `chamber_order`), HIGH (`pattern_near_code`, `pattern_sep`), FORMAL (`coeff_npoly_pow_macro`), ARITH (`perVec_scale`) |
| SWITCH | SITES (`count_move_zero`, `count_recoef`, `negLe_iff`, `negLt_iff`), ARITH (`collision`, `winVec_int`, `Kal_lt_Ksep`), HIGH (`pattern_lower`, `pattern_near_code`, `pattern_sep`), EXPAND (`siteList_ok`, `len_nR`), FORMAL (`coeff_npoly_pow_int`) |
| COMPARE | MACRO (`upF_sq`, `upF_cu`, `sgnTop_sq`, `cst_macroOf`, `macroOf_bounds`), ARITH (`perVec_const`, `perVec_zero`, `perVec_scale`), STRINGS (`strOf_spec`, `Amarg_prob`), COSETS (`sum_omg`, `omg_nonneg`), DESIGN (`t0_shape`, `Sid_sum`), SITES (`sum_perVec`) |
| SOLVE+MAIN | `Solve`: DESIGN (`jac_lower`, `Sid_lip`, `iota_pos`, `t0_shape`). `Main`: DESIGN (`ic_of_large`, `chamber_sep`, `iota_pos`), EXPAND (`siteList_ok`, `len_nR`, `nR_mod`), AFFINE (`count_affine`, `Fcnt_sum`), FORMAL (`Fcnt_ns`, `Fcnt_affine`), COMPARE (`F_close`), STRINGS (`lifts_exist`), SWITCH (`switch_many`), ARITH (`lam_decomp`, `dvec_mem`), MACRO (`macroOf_bounds`) |

Statement-only dependency means no leg waits for another; the only practical constraint is the shared file
`Expansion.lean` (observation 1).

## ARITH (2026-12-12, runner ARITH, clone `c5-arith`)

- `Conj5/Arith.lean`: 137 → 619 lines; every statement proved, statements and definitions unchanged (headers checked
  byte for byte against S0). `#print axioms` of all 15: `propext`, `Classical.choice`, `Quot.sound` only
  (`twoP_mul_ups`: no `Classical.choice`); no `sorryAx`.
- Auxiliary lemmas, all in namespace `Conj5.Arith` (so they cannot clash with names other legs add later):
  `dvec_mom` (exact first moment of `d_c`: 0 for c < p, −p for c = p), `dvec_abs` (|d_p(x)| ≤ 2), `dvec_low`
  (`d_c` at x ≥ 2), `PP_pos`, `XX_pos`, `pcnt` (positional digit count `∑ i < n, [K / b^i % b = x]`),
  `winVec_eq_pcnt` (a window with f = 0, a = D·K, sign + is `pcnt`), `pcnt_concat` (A·b^h + r, r < b^h),
  `pcnt_zero`, `pcnt_digit`, `pcnt_pad`, `pcnt_digits` (`pcnt` = `Nat.digits` count + zero padding),
  `XX_mod` (X mod b² = (b − 6)b + 1), `collision_counts` (Lemma 2.9 in free parameters X, Y, Q, m, h, r).
  Later legs may use them (e.g. `Arith.winVec_eq_pcnt`, `Arith.pcnt_concat` for other window counts).
- Routes: `pow_PP_mod` by Mathlib's `dvd_sub_pow_of_dvd_sub` (N ∣ y − 1 ⇒ N³ ∣ y^{N²} − 1) with y = b (p odd) or
  b² (p even); `perVec_const` through `perVec_scale` down to denominator p; `lam_decomp` with
  a_p = −(Σ c v_c)/p, a_i = −Σ_{c ≤ i} v′_c (prefix sums, i < p): coordinates x ≥ 2 by telescoping, x ∈ {0, 1}
  from coordinate sum and first moment (both 0); bound b(b+1)M as PROOF; `collision` by `pcnt` algebra
  (no `Nat.digits` lists), the bounds n ≥ 3P + 2 and Y < b^m taken from `Ksep < b^w`.
- `hh` (plain `def`) caused no trouble: unfolded only by `unfold hh` inside `hh_props`; nothing evaluated.
  `L0`'s `ZMod` inverse: `ZMod.natCast_zmod_val`, `ZMod.coe_mul_inv_eq_one`, `ZMod.natCast_eq_natCast_iff'`.
- Pitfalls met: `ring` does not fail when it cannot close a goal inside `first | ring | …` (it falls back to
  `ring_nf` and leaves the goal): put the closing alternative (`exfalso; omega`) first. `omega` does not see
  through `set`-bound functions (`A c`): use `exfalso; omega` on contradictory branches. `if_pos`/`if_neg` are
  deprecated in this Lean (warnings only).
- Note on the leg message: it described sizes behind `irreducible_def` and the IC chain for b ≥ 4096; those
  belong to `Design`/`HighPart`/`Main` (`ic_of_large` etc.), not to `Arith`. The 15 statements of `Arith` in the
  table above are what was proved.

## COSETS (2026-12-12, runner COSETS, clone `c5-cosets`)

- `Conj5/Cosets.lean`: 89 → 854 lines; all 12 `sorry`'d statements proved (+ `omg_nonneg` from S0); statements and
  definitions unchanged. `#print axioms` of all 12: `propext`, `Classical.choice`, `Quot.sound`; no `sorryAx`
  (nothing of `Arith`/`Sites` is used: `dd_coprime` is re-proved locally as `coprime_b_ddsq`). Added to `Check.lean`
  under "COSETS (proved)".
- Auxiliary names (namespace `Conj5`, not a sub-namespace; later legs avoid these names): `resClass_injOn`,
  `image_resClass`, `card_resClass`, `sum_resClass`, `sum_range_mul_mod`, `sum_orbit_resClass` (the one counting
  lemma behind both `lift_average` and `orbit_identity`: Σ_{Δ < sM} G((t + q·mΔ) mod qM) = s·Σ_{η ≡ t (q)} G η for
  m prime to M), `dd_cases`, `ddsq_eq`, `gg_dvd`, `gg_pos`, `gg_mul_mm`, `gp_dvd`, `csz` (= d²/(𝔤p), the coset
  size), `csz_mul`, `csz_pos`, `coprime_mm` (Lemma 2.4 (a): 3k′/𝔤 prime to p, by "a prime r with r ∣ 3k′/𝔤 and
  r ∣ p gives r² ∣ 3k′"), `csz_props` (p ≤ 3·csz, csz ∣ 4p, 3k′/𝔤 prime to csz), `coprime_b_ddsq`, `gp_dvd_iff`,
  `Kset_eq`, `Kset_card'` (#K = csz), `mem_Kset`, `pow_mul_mem_Kset`, `sum_Kset_pow` (ξ ↦ b^r ξ permutes K),
  `ne_zero_of_mem_Kset`, `perVec_eq_sum`, `sum_Kset_gdig0`, `sum_Kset_gdig`, `pow_succ_modEq_sq`, `omg_eq`, `WW`
  (∪_{δ=1}^{p−1} K_δ with digit c = {ξ < d² : 𝔤 ∣ ξ, 𝔤p ∤ ξ, ⌊bξ/d²⌋ = c}), `gg_dvd_of_mod`, `sum_card_Kset_filter`,
  `card_mult_digit` (multiples of a with first digit c: |n·#  − D| < n, n = ab), `uk_eq`, `card_WW`, `mem_WW_reflect`,
  `card_WW_symm`, `sum_uk` (Σ_c u⁽ᵏ′⁾_c = 1; useful to DESIGN).
- Routes: `lift_average` = swap Σ_Δ Σ_r, write 3k′pΔ = 𝔤p·(mΔ), csz ∣ 4p, then `sum_orbit_resClass` and the
  permutation by b^r; `orbit_identity`: b^r ≡ 1 + rp (mod p²), so the orbit is ξ + p·(ξ r) and the same lemma
  applies with m = ξ (prime to p), s = p²; `uk_close` by exact counting of the multiples of 𝔤 and 𝔤p in each digit
  interval (`card_mult_digit`), giving |u_c − 1/b| < 2/((p−1)·csz) ≤ 6/(p(p−1)); `uk_symm` by ξ ↦ d² − ξ on `WW`.
- Pitfalls: `rw [← smul_eq_mul]` rewrites the first `*` it finds (it turned `4 * (b-1)` into `4 • …`): rewrite
  `smul_eq_mul` forward in the hypothesis instead. `Set.mem_setOf_eq` is deprecated here (`Set.mem_ofPred_eq`);
  `if_neg`/`if_pos` deprecated (use `simp only [h, ↓reduceIte]`); `push_neg` deprecated (`not_lt.mp`).
- Nothing false or inconsistent found in the Cosets statements.

## HIGH (2026-12-12, runner HIGH, clone `c5-high`)

- `Conj5/HighPart.lean`: 137 → 763 lines; all 7 statements proved, statements and definitions unchanged (only the
  `sorry` bodies replaced; auxiliary lemmas inserted between `triU` and `code_decode`). `#print axioms` of all 7:
  `propext`, `Classical.choice`, `Quot.sound`; no `sorryAx` (the only external statement used is `dd_pos`, proved
  at S0; `hh_props`/`L0_props` are not needed). Hand-in merge `cea6c22` (commit `2004303`), full build exit 0, 59
  `sorry` warnings, none in `HighPart` (`logs/high-handin.log`). `Check.lean` not edited (it already lists
  `code_decode`, `pattern_sep`, `pattern_near_code`).
- **The key lemma for later legs: `pos_formula`** (needs only `3 ≤ b` and `IsPattern L`):
  `(mpos V x (hexp m M jmax ns η) L : ℤ) = G·code L + P·hiE η L − Z₀·loA L − h·wsum L`, with
  `hiE η L = Σ_ν [η ν]·L(hi ν)`, `loA L = Σ_ν L(lo ν)·4^ν`, `wsum L = Σ_ν L(Ww ν)`. Every other position fact is
  linear arithmetic on it plus `GG_gt` (`w + 4h + 3·Z₀4^{ns} + 3P < G`), `neg_bound` (`4(Z₀·loA + h·wsum) ≤
  Z₀4^{ns}·nonT`), `hiE_le`, `code_strong` (`code + nonT ≤ ldeg·16^{3ns+1}`), `Z0 = w + 2h + 3P` (`rfl`),
  `TT = G·16^{3ns+1}` (`rfl`).
- Other auxiliary names (namespace `Conj5`; later legs avoid them): `digits_inj_aux` (base-β digit injectivity over
  `range N`), `labelSum`/`labelSum_eq` (a pattern is the sum of its label singletons), `pattern_ext`, `mposHom`,
  `mpos_single`, `mpos_pattern`, `nonT`, `ldeg_eq_nonT` (`rfl`), `Ec_bounds`, `pow4_bound`, `collapse_triS`,
  `collapse_triU`, `isPattern_triS`, `isPattern_triU`, `le_nonT`, `rest_zero`, `ext0`, `ext0_fin`, `ext0_le`,
  `dig`, `sum_range3`, `dig_1/2/3`, `code_digits` (code = Σ_{k<3ns+2} dig k·16^k), `dig_lt` (digits ≤ 12),
  `quad_cases`, `eq_single_of_nonT`, `loA_inj` (radix-4 guard), `code_eq_of_collapse`, `collapse_eq_triU`,
  `sep_code_lt`, `sep_same_collapse`, `sep_designed`.
- Routes: `code_decode` by radix-16 digits (`code_digits` + `digits_inj_aux`), per switch `quad_cases` (c + 3u =
  c′ + 3u′ etc. with degree ≤ 3 forces equality or the designed pair 3·s vs u v w), and a designed pair uses the
  whole degree (`rest_zero`). `pattern_sep`: different codes ⇒ ≥ G − ¾Z₀4^{ns} − 3P apart; same collapse ⇒ the
  lower-copy vectors differ, so `loA` differs (radix 4, digits ≤ 3) and the gap is ≥ Z₀ − 3P = w + 2h; designed
  collapse but not the designed pair ⇒ some lower copy, gap ≥ Z₀ − 2P − h. `pattern_lower`: `loA` strictly
  smaller, `hiE` larger. `pattern_le_top`: from `code_strong`, nonT ≥ 1 off `T^{|E|}` and G − P ≥ w.
- Pitfalls: a disjunctive `omega` goal over eight `Finsupp` applications timed out (200000 heartbeats): move the
  arithmetic into a lemma over plain ℕ variables (`quad_cases`, `interval_cases` on two variables then `omega`).
  `if_pos`/`if_neg`/`if_true`/`push_neg` are deprecated here (use `ite_eq_left`/`ite_eq_right`, `↓reduceIte`,
  `push Not`). `Finsupp.finset_sum_apply` does not exist (`Finsupp.finsetSum_apply`; `simp` did not need it).
  `linarith` needs `0 ≤ ↑w`, `0 ≤ ↑h` and `Z₀ ≤ Z₀·4^{ns}` stated explicitly after `zify`.
- Note on the leg message: it described "coefficients from a chosen residue, ℓ(n²)+ℓ(n³) = kb through the leading
  coefficient via `class_big`, the residue mod b − 1, positivity of the root (CHECK-A gap 1)"; none of these is a
  statement of `HighPart` (they belong to `Main`/`Expansion`: `theoremC`, `len_nR`, `nR_mod`, `siteList_ok` (S3)).
  The 7 statements of `HighPart` in the table (blueprint §5.8) are what was proved. Nothing false or inconsistent
  found in them.

## DESIGN (2026-12-12, runner DESIGN, clone `c5-design`)

- All 10 `Design` statements proved, statements and definitions unchanged; `#print axioms` of each: `propext`,
  `Classical.choice`, `Quot.sound` only (no `sorryAx`: the Cosets lemmas it uses, `uu_close`, `uu_symm`, `sum_uu`,
  were already proved). 145 → 1102 lines. Own commit `6054cf1`; handed in as merge `a4301b8` in `conj5f`, full
  build exit 0 (`logs/design-handin.log`, 49 `sorry` warnings left, none in `Design`).
- Auxiliary lemmas are all prefixed `des_` (and defs `desExt`, `desCnt`) to avoid clashes in later modules.
  Useful downstream: `des_sig_bounds`, `des_eps0_pow_le`, `des_D_bounds`/`des_D_pos` (z − 3/20 bounds),
  `des_zz_upper` (z + 4σ ≤ 3/10), `des_sep_counts` (Lemma 5.1 (b) for count vectors `Fin b → ℕ` of total ≤ 3),
  `des_sum_opt`/`desCnt` (triples of optional offsets ↔ count vectors), `des_box_sum`, `des_chamber_lt`,
  `des_offsets_lt`, `des_mpos_macro` (mpos of a macro monomial = s Y·V + Σ s(Z j)·x j), `des_lex`,
  `des_sum_Astar`/`des_sum_Abar`/`des_sum_Aprime`/`des_sum_Al`/`des_sum_wt` (each sums to 1 over `range (b−1)`),
  `des_sum_Al_mul` (Σ_l (f_l − f_{l−1})(A_l)_c), `des_Sid_zero/mid/last`, `des_telescope(_Ico)`, `des_range_split(')`,
  `des_ic_D` (0.1199 ≤ z − 3/20 ≤ 0.1201 for b ≥ 4096).
- Routes: `t0_sums_sep` via counts and base-4 uniqueness (`des_base4_inj`), the integer m = 4((r−r′)N₁ + I − I′) + (r − r′);
  `jac_lower` by the bidiagonal telescoping (row c ≥ 1: ε(τ_{c+1} − τ_c) = r_c − τ₀((A_*)_c − (A_1)_c)); `Sid_lip` by
  the grouped triangle inequality (total ≤ 2T + 2(A_*)₀|τ₀| ≤ 3T, using (A_*)₀ ≤ 1/2 from IC at c = 1); `ic_of_large`
  with y := 1/(b−2) and every entry as a linear inequality in y (margins: (A_l)_c ≥ 0.907y, (A_l)₀ ≥ 0.947y,
  (A_*)₀ ≥ 1.17y).
- Pitfalls: `if_neg`/`if_pos` warn as deprecated (harmless); `rw [mul_sum]` chains after `push_cast` are fragile
  (push_cast already distributes); `field_simp` sometimes closes a goal alone (a following `ring` then errors).
- Warning left: `chamber_order`'s hypothesis `hΘ : 1 ≤ Θ` is unused (statement unchanged). Nothing false found.

## SITES (2026-12-12, runner SITES, clone `c5-sites`)

All 10 statements of `Conj5.Sites` proved, statements and definitions unchanged (checked by script: the file up to
the first statement and every statement block are byte-identical to S0). `#print axioms` of each of the 10:
`propext`, `Classical.choice`, `Quot.sound` only (no `sorryAx`; the module uses no other leg). 145 → 1094 lines.

Auxiliary lemmas (namespace `Conj5.SitesAux`, so that no generic name can clash with another module; `open
SitesAux` inside the file only). Useful to other legs:
- `abs_low_lt` / `abs_below_lt` / `abs_le_lt`: PROOF (1.1) in ℤ: `2 |Σ_{pos l < E} num l b^pos l| < b^E` when every
  site below `E` ends its window by `E`; `neg_low_iff`: dominance for an arbitrary cut `E`.
- `ediv_perturb`: `(B X + L)/(B Q) = X/Q − [L < 0 ∧ Q ∣ X]` for `|L| < B` (the borrow of Lemma 1.1).
- `upper_split`: sites at or above a multiple `j` of `P` sum to `b^j (D q + (Σ num) % D)`; `pow_mod_one`.
- `val_split`, `val_split3`, `val_top`, `U_cast` (`(U : ℤ) = val / D`), `U_eq` (`U = A b^{pos t} + R`, `R < b^{pos t}`),
  `U_lt` (`U < b^{pos t + w}`), `digit_int`, `up_cast`.
- `np_le`, `np_spec`, `np_top`, `np_ge`, `np_le_top` (next positions); `sum_blocks` (the positions below
  `pos t + w` split into windows and gaps); `count_pos` (= `knice`'s `count_digits` with `N / b^i % b`, restated:
  `Sites` does not import `KNice5`); `per_sum` (periodicity); `gdig_lt`; `gap_core`.
- `gapP`, `GP` (`P·(gap − w)/P` as an integer), `atAbove_eq_insert`, `upGe_eq_up` (`D ∣ num k → upGe = up`).
- `w_pos_of_top`: `Ok` + `TopOk` force `1 ≤ w` (the structure `Ok` does not state it).

Notes: `count_move` is done by `Finset.sum_bij` from `univ.erase t` (attached) onto `univ.erase z` (`z` the site at 0)
with the successor chosen by `choose` from `np_spec`. Nothing false or inconsistent found in the blueprint's `Sites`
statements; `sum_perVec`'s hypothesis `hf` and `count_recoef`'s `hk₀` are unused (linter warnings only).
`dif_pos`/`if_true` deprecation warnings are harmless.

## SS (2026-12-12, runner SS, clone `c5-ss`; legs STRINGS and SWITCH)

- **STRINGS complete**: all 7 statements of `Strings`/`Lifts` proved, statements unchanged; plus `liftsOf_spec` stated
  and proved in `Main` (right after `liftsOf`; hypotheses `8 ≤ mm b`, `0 < etaQ b`, `3b·C(b+3,3) < etaQ b² · mm b`,
  i.e. what `M0_ge` must deliver). Axioms: `strings_exist`, `strOf_spec`, `Amarg_prob`, `sum_sq_indep`, `liftOf_diff`:
  propext/Classical.choice/Quot.sound only; `lifts_exist`, `lifts_prime`, `liftsOf_spec`: + `sorryAx` only through
  `Macro.upF_cu` and `Macro.upF_lift` (not mine). Added to `Check.lean`.
- **The finite second-moment identity came out exactly as the blueprint states it** (F5-D5; `sum_sq_indep` proved
  verbatim, product-of-sums via `Fintype.prod_sum`); the pigeonhole needs `|T| ≤ 3·C(b+3,3)·b`, proved by mapping the
  column-0 macro monomials of `n³` into `Sym (Option (Fin b)) 3` (`Lifts.card_macroSet_Y0`). No discrepancy.
- Route of `lifts_exist` (aux in namespace `Conj5.Lifts`): `delta` and the `LiftOk` filter do not depend on `L`
  (`delta_macroOf_L`: `C_i` moves by `pL_i`); on a coset with `p ∤ δ` the sign is irrelevant (`perVec_Kset_sign`);
  `piSl_cube` (`perVec_scale` with `d ∣ upF`); `lift_term` = `upF_lift` + `liftOf_diff`; centred family `phi`
  with mean 0 (`lift_average`) and second moment ≤ N/4 (`phi_moments`); Ω = `Fin m → Fin (4p)`, L = `liftOf` of Δ.
- Route of `strings_exist` (namespace `Conj5.Strings`): λ, cumulative Λ, `Ncum a = ⌊M₀Λ_a⌋₊` (n_a = N_{a+1} − N_a,
  `round_bound`); block symbol `blk k = #{a ∈ [1,p) : N_a ≤ k}` (monotone; `count_blk`); string
  `W (blk (i/L)) (i%L)`, L = 2(p−1), `W a (2t) = a`, `W a (2t+1) = skip a t`; symbol counts by `sum_blocks`/`sum_W_eq`;
  histogram by the general `l1_hist` (ℓ¹ ≤ deletions + 2·mismatches) against the cyclic block list (`sum_W_dif`),
  mismatches ≤ Σ_k (blk(k+1) − blk k) ≤ p − 1. `Amarg_prob` from IC and `sum_uu`, `uu_symm` (`sum_Abar`, `sum_wt`).
- **SWITCH partial**: `switch_many` proved from `switch_one` through the invariant
  `Switch.phiS η c = cnt(η) c + Σ_{ν: η ν} d_{c_ν}(c)` (`phiS_flip`, `phiS_eq_false`; induction on #true switches).
  **Not proved: `moved_site_ok`, `switch_one`** (context). Exact remaining goals and the plan for the next runner:
  1. `switch_one` via an intermediate site list `S_mid := ⟨(siteList η').pos, (siteList η).num⟩` (same index type:
     `siteSet` does not depend on η). (a) `hord`: `mpos` under `hexp η` = under `hexp η'` + P·s(hi ν₀) (only `ehi ν₀`
     differs); hi-degree ≤ 3 (`support_npoly_pow`), and separation `w` (from `siteList_ok` of both) with `wW ≥ 4P`
     (log of `2d³·Acal ≥ b³`) preserves the strict order. (b) `S_mid.Ok`: all position fields from `siteList η'`, `small`
     from `siteList η`; `dvd`: `val S_mid − val S = Σ num_k (b^{pos'} − b^{pos})`, nonzero only at moved sites where
     `d^j ∣ num` (`moved_site_ok`.1). (c) `S_mid.TopOk`: `negLt` agrees with `S`'s by `negLt_iff` (same numerators,
     same order). Then `count_move_zero` (S → S_mid, criterion = `moved_site_ok`; moved ⇔ k(hi ν₀) ≥ 1; top and
     `topM 3 + triS ν` are not moved / not sites) and, for j = 3 only (j = 2: `mergeNum` = 0, S_mid = S'),
     `count_recoef` at k₀ = `topM 3 + triU ν₀` (numerators d³(6X·aC) + d³X·b^{h+3P} vs + d³X·b^h, i.e. d³·Ksep, d³·Kal),
     then `collision`. **Gap found: nothing stated gives the exact coefficient of `Y^{3(m+1)} U_ν V_ν W_ν` in
     `npoly³` (= 6·L0³·aC = 6X·aC) nor that this monomial is in the support**; `count_recoef` needs both numerators
     > 0 and `collision` needs the exact value. Someone must prove that coefficient (FORMAL-style lemma).
  2. `moved_site_ok`: part 1 from `coeff_npoly_pow_int` (ldeg ≥ 1 ⇒ integer coeff) and `mergeNum k = 0` (triU has no
     `hi`). Part 2 needs the coefficient factorisation of F5-D3.2 (coeff = C(j,s)·coeff_{n₀^{j−s}}(macro part)·
     coeff_{H⁺^s}(label part), with all label-part coefficients > 0) — **not stated anywhere in `Formal`** — and that
     the site just below k is k − hi ν₀ + lo ν₀ (`pattern_lower`, `pattern_near_code`, `pattern_sep`): then
     `negLe_iff`/`negLt_iff` give the equality. Estimate several hundred lines; FORMAL should state the factorisation.

## MACRO (2026-12-12, runner MACRO, clone `c5-macro`)

Proved in `Conj5/Macro.lean` (≈1,450 new lines), every one with axioms `[propext, Classical.choice, Quot.sound]`
only (no `sorryAx`, not even through other modules' statements: nothing sorry'd from Arith/Cosets/Formal/Design is
used): `macroOf_bounds`, `cst_macroOf`, `upF_sq`, `upF_cu`, `sgnTop_sq`, `coeff_sq_sign`, and `upF_lift_of_le`
(= `upF_lift` plus the missing hypothesis; `upF_lift` is false, see "For the director").

Route (blueprint §7.1 risk 3, as advised): `Wt φ f := Σ_{s ∈ supp f} f_s φ(s)` (linear; shift rule
`Wt_monomial_mul`/`Wt_X_pow_mul`; `Wt_int` for integer polynomials, `IsIntP f := ∃ g : MvPolynomial _ ℤ, map g = f`).
`upF_num`: the numerator of `upF` is `d^j · Wt (phiM m j μ) (n₀^j)` with `phiM` the indicator of macro monomials
above μ (needs only `IsIntP (C d * n₀)`, no support lemma). `n₀ = R + S₀`, `S₀ = P₀ + P₁` (`n0poly_eq`, `S0_eq`);
`Wt_R_mul` (R·g as four shifts), `Wt_S0_mul`/`Wt_P0_mul`/`Wt_P1_mul`. The shifted upper mass of `S₀` is `Ecol`,
its first difference `Gcol` (= the state `c_{a−k}`): `Gcol_zero_lt`, `Gcol_zero_ge`, `Gcol_mid` (= `cst`), with
`lt_stateOf_iff` (own `t0_strictMono'`). `sq_mass`, `cube_mass` are PROOF Lemma 3.3 in the bulk; `upF_cu_core` the
cube numerator `d·[3k′δ + 3dz + d²w]`; `gg_dvd_pd` (𝔤p ∣ d², 𝔤p ∣ 3d). Coefficients of `n₀²` (Lemma 3.6) through
`ind1 μ` (point weight) and the split `n0_sq_split`; zero parts by `zdeg` (`zA`, `zB0`, …), bounds `bA`, `bB0`,
`bB1`, `bC00`, `bC01`, `bC11`. `sgnTop_sq` uses `kappa_zero/one/two`, `zdeg_one_iff` (own `t0_top_lt`:
t⁰_q < 2t⁰_0) and `coeff_sq_sign_aux` (the proof of `coeff_sq_sign`, placed before `sgnTop_sq`).

Pitfalls met: `lake env lean` does NOT apply the lakefile's `autoImplicit = false` (test with
`lake env lean -DautoImplicit=false`); a `ring` expanding `R³·g` with `C` atoms ran > 3 min / 6.7 GB (avoid: apply
the four-shift rule `Wt_R_mul` repeatedly); `simp` does not fire `OfNat` lemmas stated with `OfNat.ofNat n`
(use `Wt_two_mul`); `cosets` defines `gg_dvd` (mine is `gg_dvd_pd`). Auxiliary names in `Macro` that later modules
must not reuse: `Wt*`, `IsIntP*`, `eY`, `eZ`, `S0`, `P0`, `P1`, `Ecol`, `Gcol`, `phiM`, `ind1`, `t0_pos`,
`t0_strictMono'`, `tsum_nonneg`, `tsum_add`, `dd_ne_zero`, `dd_ge`, `dd_sq_facts`, `dd_twoP`, `if_pos'`, `if_neg'`.
