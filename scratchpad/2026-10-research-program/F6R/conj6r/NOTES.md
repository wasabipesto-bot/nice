# conj6r: hand-over notes (package of line F6R)

Integration repository: `~/research/leanc/conj6r/` on eventeo (`ssh claude@eventeo`); this directory is its mirror
on ivory (sources only: no `.lake`, no `logs`, no `.git`). Library `F6R`, eight modules in dependency order:
`Machine`, `Prog`, `Width`, `Spec`, `Arith`, `Blocks`, `Run`, `Main`. Authority for every definition and statement:
`F6R/BLUEPRINT-F6R.md` (§9 architecture, §11 legs, Appendix A pitfalls, Appendix C statements). Skeleton S0:
commits `cd8d89b` ("S0a: skeleton from scratch-6rb", the scratch package `scratch-6rb` byte for byte) and `fd551f8`
("S0b: value statements moved to F6R/Run.lean", the move §9 prescribes); every module, the root `F6R` and
`Check.lean` exit 0 after each (2026-12-15, last build 05:02 UTC). 133 statements, 61 with `sorry`, 72 proved.

Target (`Check.lean`): `F6R.conj6constructive_from36` (his `conj6constructive` verbatim over
{2ᵏ : k ≥ 36, 4 ∤ k}; witnesses `prog`, `K0` = 5190, 3). `#print axioms` now:
`[propext, sorryAx, Classical.choice, Quot.sound]`, the `sorryAx` only through the 61 statements below (`Main` has
no `sorry`). Done when it is `[propext, Classical.choice, Quot.sound]`.

**`Prog.lean` must not change**: sha256 `73bba8a52c160296a29715860c0f8b6dba2f19c5cc08a5181aaef88d68e4c294`
(= the scratch package's). Nor may a leg change `Width.lean`'s definitions, `facts`, or any statement (§11).

## Layout and building

- `lakefile.toml`: package `conj6r`; requires mathlib `v4.36.0`, the conjectures repository pinned at
  `7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c` (`subDir = "conjectures/lean"`), and the finished, audited `conj6a`
  by `path = "../conj6a"`. `lake-manifest.json` = the scratch one with the name changed. `.lake/packages` is a
  directory of absolute links (the same targets as `scratch-6rb`'s). **Never `lake update`, never
  `lake exe cache get`, never build or touch `conj6a`**: lake only replays it (checked at S0 by
  `lake build --no-build F6A.Main`: "All targets up-to-date"; its file hashes are unchanged). If a build ever
  says `Built F6A.…` or `Compiling F6A.…`, stop and report. **Import `F6A.Main`, never `F6A`.**
- One module: `export PATH=$HOME/.elan/bin:$PATH; cd <your clone>; nice -n 10 timeout 540 lake build F6R.<Module>`.
  Building a module builds what it imports (Spec ≈ 25-50 s, Run ≈ 40 s, the others < 10 s each at S0).
- Several in order, one Lean process at a time: `./build.sh <logname> F6R.<Module> …` (default: all eight and
  `F6R`; in a clone, edit its `cd` line first, do not commit that edit). `lake env lean Check.lean` prints the
  axioms of the final theorem (needs `lake build F6R.Main`). Every remote call needs an explicit tool timeout
  (Appendix A).

## How to make a clone (r = your runner name in lower case)

```
cd ~/research/leanc && git clone -q conj6r c6r-r && mkdir -p c6r-r/.lake && ln -s ../../conj6r/.lake/packages c6r-r/.lake/packages
```

No hand-in by runners: the director merges. A runner commits in its own clone only, only the proofs of its own
leg (plus helper lemmas placed directly above their first user, prefixed with the leg's name in lower case), and
reports the commit.

## Legs and their statements (this table and the blueprint's §11 are the authority)

Names as they sit after the move (S0b). Checked by `F6R/s0-work/decls.py legs F6R/conj6r/F6R`: the five lists are
disjoint and their union is exactly the set of declarations with `sorry` (61 = 12 + 29 + 12 + 7 + 1).

| leg | module: statements (every one is a `sorry` of the skeleton) | count | status |
|---|---|---|---|
| **A** machine and cost | `Machine`: `reaches_ops`, `reaches_loop`, `reaches_prog`; `Width`: `bits_const_le`, `bits_add_le`, `bits_mul_le`, `wd_sound`, `wOps_sound`, `loop_cost`; `Spec`: `segOK_ops`, `segOK_loop`; `Run`: `init_wb` | 12 | **proved** (RA, clone `c6r-ra` `d655b20`, standard axioms) |
| **B** arithmetic | `Arith`: `emodN_eq`, `thirdN_eq`, `pp_mod3_le`, `pp_pos`, `mu_eq`, `gam_eq`, `jj_eq`, `tnum_eq`, `FF_eq`, `JJ_eq`, `v0_eq`, `hh_eq`, `zz_eq`, `ediv_pair`, `kap0_pair`, `kap2_nat`, `bet_eq`, `aa_eq`, `cc_eq`, `cstar_scan`, `TT0_eq`, `TTmid_eq`, `TTlast_eq`, `hsum_zero`, `hsum_succ`, `root_eq_hsum`, `coef_lt`, `hsum_lt`, `size_facts` | 29 | **proved** (RB, clone `c6r-rb` commit `1960e02`, not merged) |
| **C** loops | `Blocks`: `log_iter`, `cstar_iter`, `horner_iter`; `Run`: `loop1`, `loop3`, `loop5`, `loop7`, `loop9`, `loop11`, `loop13`, `loop15`, `passes_le` | 12 | proved (RC, clone `c6r-rc` `df24e9a`) |
| **D1** straight blocks | `Run`: `ops0`, `ops2`, `ops6`, `ops10`, `ops12`, `ops14`, `ops16` | 7 | proved (RD, clone `c6r-rd` `130ddb7`, awaiting merge) |
| **D2** the parameter block | `Run`: `ops4` | 1 | proved (RE, clone `c6r-re` `7b004c1`; sorryAx via leg B only) |

`sorry` per module: Machine 3, Prog 0, Width 6, Spec 2, Arith 29, Blocks 3, Run 18, Main 0.

Riskiest first inside a leg (§11): A: `segOK_loop`, `loop_cost`, `reaches_loop`. B: `thirdN_eq`, `ediv_pair`,
`aa_eq`, `cc_eq`, `TTmid_eq`, `size_facts`. C: `horner_iter`, `loop15`, `loop7`. D2: the a and c sub-blocks first.
Models already proved in the package: `ops8` (`Run`, a straight block), `third_block`, `pow_iter` (`Blocks`).

### Which modules are shared

- `Machine`, `Width`: leg A only. `Arith`: leg B only. `Blocks`: leg C only.
- `Spec`: leg A only (`segOK_ops`, `segOK_loop`); every other leg reads its definitions (`facts`, `Holds`,
  `OpsOK`, `LoopOK`, `hsum`, `N1`, …) and must not change them.
- **`Run` is shared by four legs**: A (`init_wb`), C (`loop*`, `passes_le`), D1 (`ops0 … ops16` but `ops4`), D2
  (`ops4`). The director merges proof bodies statement by statement; a leg edits only the bodies of its own
  statements in `Run` and puts helpers directly above their first user.
- Every leg may use any other leg's statement as a lemma (it stays a `sorry` until that leg lands). C and D use
  `Arith` (B) and `Blocks` (C) freely: they are in scope in `Run`.

## For the director

- The S0 move: `Spec.lean` lines 166–378 of the scratch package ("The seventeen value statements" to the end:
  `passes_le`, `ops0 … ops16`, `loop1 … loop15`, `seg0 … seg16`, `init_facts`, `init_wb`, `K0_eq`,
  `kap_0 … kap_16`, `cost_sum`, `main_run`) are now `Run.lean` lines 13–225 verbatim, below a new header
  (`import F6R.Blocks`, module doc, `namespace F6R`, `open Niceness`); `Spec` ends with `end F6R` after `fst_fPow`.
  `Main` imports `F6R.Run`; `F6R.lean` imports `F6R.Run` and `F6R.Main`. Checked by
  `F6R/s0-work/decls.py compare`: the multisets of (name, statement) and of (name, full text) of `Spec` + `Run`
  after equal those of `Spec` before (87 declarations incl. definitions), and the cut text is byte-identical.
- `init_wb` (leg A) moved with the section, so it sits in `Run`, not `Spec`; the blueprint's §11 says "Spec" for
  leg A: that now means `Spec` (`segOK_*`) and `Run` (`init_wb`).
- Nothing `Arith` or `Blocks` uses was in the moved section (`kap0P`, `kap0N`, `kap2N`, `flagV`, `N1`, `hsum`,
  `facts`, `Holds` all stay in `Spec`).
- Build logs of S0 on eventeo: `~/research/leanc/conj6r/logs/s0a-*.log`, `s0b-*.log`.

## Corrections from the referee's pass

None yet; the referee's report is `F6R/REFEREE.md` when it exists.

## Hand-over sections

(one per runner, newest last)

### RB (leg B, `Arith`; 2026-12-15, finished 05:18 UTC)

- All 29 statements of `F6R.Arith` proved; clone `~/research/leanc/c6r-rb`, commit `1960e02` (only
  `F6R/Arith.lean`: the 29 `sorry` lines replaced by proofs, +236 lines; no statement, definition or other file
  changed; no helper lemmas added). `#print axioms` of each: `[propext, Classical.choice, Quot.sound]` or a subset;
  no `sorryAx`. Build in the clone `./build.sh` for `F6R.Arith`, `F6R.Blocks`, `F6R.Run`, `F6R.Main`, `F6R`: every
  exit 0 (`logs/final-rb*.log`); `lake env lean F6R/Arith.lean` ≈ 26 s.
- Routes as in the blueprint §7, with these points: `emodN_eq` via the cast `((emodN : ℕ) : ℤ) = (P − N) % p`
  (`Int.natCast_mod`, `Nat.cast_sub`, `Int.add_emod_right`, `← Int.sub_emod`; `Int.add_emod_self` does not exist
  in this toolchain), then `Int.toNat_natCast`. `thirdN_eq`: `rw [← emodN_eq hp]` inside `F6A.third`, generalize,
  `split_ifs`. `ediv_pair` (P < N): generalize d = N − P, q, the remainder and t = p·q, then
  `Int.ediv_emod_unique` with remainder t − d (`omega` closes the bounds over the casts). `aa_eq`/`cc_eq`: cases on
  k % 2; the even case is `emodN_eq` at p = 3, unfolded, then `kap0_pair`/`kap2_nat`, `congr 2; push_cast; ring`.
  `cstar_scan`: `omega` treats `(c+1)^5` and `2^(k·tnum)` as atoms. `size_facts`: bound every summand by p², p³
  with `Nat.mul_le_mul`, generalize the eight atoms, one `nlinarith`. Warnings only: `if_pos`/`if_neg` are
  deprecated in this toolchain (harmless); `hk` of `cc_eq` and `hs` of `root_eq_hsum` are unused (statements fixed).
- Nothing in the fixed files looks wrong to this leg.

### RD (leg D1, straight blocks in `Run`; 2026-12-15, finished 05:21 UTC)

- All 7 proved: `ops0`, `ops2`, `ops6`, `ops10`, `ops12`, `ops14`, `ops16`; clone `~/research/leanc/c6r-rd`,
  commit `130ddb7` (only `F6R/Run.lean`, the 7 bodies, +256/−7 lines; no helper lemmas, no statement or other file
  changed). `#print axioms`: `ops0/6/10/12` standard three; `ops2`, `ops14`, `ops16` add `sorryAx` only through
  leg B's statements (`mu_eq gam_eq jj_eq tnum_eq`; `TT0_eq hsum_zero`; `TTlast_eq hsum_succ root_eq_hsum`,
  `size_facts` for `1 ≤ ss k`), all proved in RB's `1960e02`. Build in the clone: `F6R.Run` (153 s), `F6R.Main`,
  `F6R` exit 0; no `F6A` rebuild.
- Pattern for the blocks with a `third` block (`ops14`, `ops16`): restate the block as `A ++ bThird ++ B` by `rfl`,
  `execOps_append` twice; read `aP`, `aN` after `A` by `simp`; frame the cells needed later through `A` with
  `revert r; decide`; `generalize execOps A m = m1`, apply `third_block`, `generalize execOps bThird m1 = m2`;
  read each output cell after `B` symbolically in `m2` (`simp`, no values) and then `rw` the values in. Each of
  the two ≈ 25 s in `lake env lean`. `ops0`/`ops2`: `simp only [Holds, facts, …, forall_eq_or_imp, forall_eq]`,
  `and_intros`, per conjunct frame (`refine hfr (_, _) ?_; simp …; done`, inside `first`) or `simp` through the
  block. Warnings only: unused `hk`/`h4` (statements fixed).
- Nothing in the fixed files looks wrong to this leg.

### RA (leg A, 2026-12-15)

All 12 statements proved, each on `[propext, Classical.choice, Quot.sound]` (`#print axioms`, also
`compile_sound`); clone `c6r-ra` commit `d655b20` (Machine, Width, Spec, Run; +329/−12 lines). `segOK_loop` and
`segOK_ops` are proved generically at a symbolic `i` (no per-loop fall-back of §12.1 item 2 was needed):
`unfold progChecks` + `List.all_eq_true` gives the match of segment `i` (`ra_check_i`); `rw [hseg]` in it, then
`simp only [Bool.and_eq_true]` and `rw [hacc]` split the four conjuncts; `wAt (i+1)` and `kap i` are identified by
`show (segs.getD i (.ops [])).wNext/kappa … ; rw [hseg, hacc]; rfl`. Helpers (private, `ra_`): `ra_getD_set_self`,
`ra_getD_set_ne`, `ra_le_mul`, `ra_val_bits` (Width, above `wd_sound`), `ra_U_pos`, `ra_check_i` (Spec, above
`segOK_ops`). Pitfalls: `if_true`/`if_false` are deprecated (use `ite_true`/`ite_false`); `omega` handles the
products `w[x]*u` as atoms once `add_mul` is applied on both sides. Build log `c6r-ra/logs/final-ra.log`
(Machine, Width, Spec, Run, Main, `F6R`: every exit 0).

### RC (leg C, 2026-12-15 05:23 UTC)

All 12 proved, clone `c6r-rc` commits `f551ebb` (Blocks) and `df24e9a` (Run); +460 lines. `#print axioms`: `log_iter`,
`cstar_iter`, `loop1`, `loop3`, `loop5` standard three; `sorryAx` in the others only through leg B (`hsum_succ`,
`TTmid_eq`, `cstar_scan`, `size_facts`, `hsum_lt`). No statement or fact list changed, no hypothesis added.
Helpers (prefix `rc_`): Blocks: `rc_log_step`, `rc_cstar_step`, `rc_cstar_gen` (CSTAR from any candidate c0),
`rc_horner_step` (one pass: split `A ++ bThird ++ B` by `execOps_append`, `third_block` on the middle,
`generalize` the memory after it, read the six last operations by `simp`), `rc_horner_gen` (induction from any
term j0, the facts carried as explicit cell equations). Run: `rc_holds_keep` (frame of a fact list under any
memory change that keeps the cells outside a list `ex`; closed Boolean by `decide +kernel`), `rc_small_lt_U`,
`rc_pow_loop` (the five power loops from `pow_iter`), `rc_pow_lt_U`. Pitfalls: in `Blocks` the `Op`
constructors need the `Op.` prefix (Prog's `open Op` does not reach); the CSTAR flag after `simp` needs `ring_nf`
then `simp` (simp splits the product equation into a disjunction). Every `simp`/`decide` is fast (Run builds in
25 s). Build log `c6r-rc/logs/final-rc.log` (Blocks, Run, Main, `F6R`: every exit 0).

### RE (leg D2, 2026-12-15)

`ops4` proved in clone `c6r-re`, commit `7b004c1` (+302 lines, `Run.lean` only, all directly above `ops4`).
Design: `re_P0 … re_P8` (the nine sub-blocks of §8, `re_P3 = re_P3a ++ bThird ++ [cp hh aR]`, same for `re_P4`),
`re_split : bParams = re_P0 ++ … ++ re_P8` by `decide +kernel`; stage lists `re_L1 … re_L9` (each the previous
`++` the cells of one sub-block; `re_L0` is `facts k 4`), one lemma per sub-block `re_st1 … re_st9`
(`Holds re_L(j) m → Holds re_L(j+1) (execOps re_P(j) m)`: frame by `holds_frame'` + `decide +kernel`, each new
cell by one `simp` with the mirror lemma in the simp set), `re_fin` (facts 5 ⊆ `re_L9`, `simp only` + `tauto`),
`ops4` composes them through `execOps_append`. No private mirror lemma was needed: `FF_eq`, `JJ_eq`, `v0_eq`/`v0w`,
`bet_eq`, `aa_eq`, `cc_eq` are already in the shape `simp` produces; `hh_eq`, `zz_eq` via `third_block` and
`rw`. sorryAx enters `ops4` only through those eight `Arith` statements (leg B). Pitfall: `h (R.pp, _)` lets
unification unfold the value (`2 ^ k - 1`), so give fact values explicitly. Run builds in ~150 s at load 15
(all of `re_st*` together ≈ 2 min). Build log `c6r-re/logs/final-re.log` (Run, Main, `F6R`: every exit 0); the
only new warning is the unused `h4` of `ops4` (statement binder left as is).
