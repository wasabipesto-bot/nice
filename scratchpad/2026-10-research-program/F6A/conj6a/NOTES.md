# conj6a: hand-over notes (package of line F6A)

Integration repository: `~/research/leanc/conj6a/` on eventeo (`ssh claude@eventeo`); this directory is its mirror
on ivory (sources only). Library `F6A`, nine modules. Authority for every definition and statement:
`F6A/BLUEPRINT-F6A.md` (Appendix C lists every statement, module by module; §10 gives the route for each lemma
and names its leg; §11 the milestones; §13 the risks; the appendix on pitfalls). Skeleton S0: commit `12ebd31`,
every module exit 0 (2026-12-14 20:35 UTC), 104 statements, 75 with `sorry`, 29 proved (among them `conj6_constructive` and
`conj6_family` in `Main`, derived from the other statements, and all five digit formulas).

## Layout and building

- `lakefile.toml`: package `conj6a`; requires mathlib `v4.36.0` and the conjectures repository pinned at
  `7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c` (`subDir = "conjectures/lean"`). `.lake/packages` is a directory of
  absolute links into finished packages. **Never `lake update`, never `lake exe cache get`.**
- One module: `export PATH=$HOME/.elan/bin:$PATH; cd <your clone>; nice -n 10 timeout 1500 lake build F6A.<Module>`
  (about 30 s per module with `sorry`).
- All modules in order, one Lean process at a time: `./build.sh <logname>` (in a clone, edit its `cd` line first).
  `Check.lean` ascribes the final theorems to their target statements and prints their axioms:
  `lake env lean Check.lean`.

## How to make a clone (r = your runner name in lower case)

```
cd ~/research/leanc && git clone -q conj6a c6a-r && mkdir -p c6a-r/.lake && ln -s ../../conj6a/.lake/packages c6a-r/.lake/packages
```

Hand-in: `F6A/BRIEF-LEG.md`.

## Legs and their statements (this table and the blueprint's §10 are the authority, not the launch message)

| leg | statements | status |
|---|---|---|
| P | every `sorry` of `Prefix` | **done** (PF, `ca74c3c`, merged `5281231`): all 13 proved, axiom-clean; `Prefix` has no `sorry` |
| S | in `Params`: the lemmas the blueprint's §10 lists after "Leg S:" | **done** (SD, `c536a0b`): all 11 proved; only `dd_facts` sees `sorryAx`, through `three_d` (leg P) |
| Z | in `Params`: the lemmas the blueprint's §10 lists after "Leg Z:" | open |
| X | every `sorry` of `Expand` | **done** (XP, `25dd189`): all 5 proved; `AN_cast`, `p_root` axiom-clean; `GG_pow`, `cube_split`, `sq_split` see `sorryAx` only through `coeff_polyOf`, `natDegree_polyOf`, `rev_mul` (leg P), `split_sum`, `window` (leg A) |
| A | every `sorry` of `Arith` and of `Inj` | open |
| C | every `sorry` of `Count` | open |
| L | every `sorry` of `Length` | open |

`Params` is shared by S and Z: each touches only its own lemmas and puts its auxiliary lemmas immediately above
the lemma they serve, so that the two hand-ins merge.

## For the director

(nothing yet)

## Hand-over sections

(one per runner, newest last)

### SD (leg S, 2026-12-14 20:55 UTC)

All eleven statements of leg S proved in `Params` without changing any statement: `pp_succ`, `pp_mod`,
`third_spec`, `F_eq`, `m_dvd`, `J_st`, `e_facts`, `a_bounds`, `coef_range`, `rel_of_side`, `dd_facts`. Axioms:
`[propext, Classical.choice, Quot.sound]` (or fewer) for each; `dd_facts` also `sorryAx`, only through `three_d`
(`Prefix`, leg P). No hypothesis added. Commit `c536a0b`, handed in, `logs/handin-sd.log` every module exit 0.

Auxiliary lemmas (each above the first lemma it serves; Z and later legs may use them): `pp_ge` (4095 ≤ p for
k ≥ 12), `pow2_mod5`, `pow2_mod3` (2ⁿ mod 5 / mod 3 by n mod 4 / mod 2), `toNat_emod`, `third_lt` (no hypothesis
on p mod 3), `par_even`/`par_odd` (μ, γ, p mod 3 by parity), `jj_facts` (2 ≤ j ≤ k, j ≥ 3 / 4 for k ≡ 1 / 3, and
(k − j) mod 4), `five_F` (**5F + γ2^{k−j} = p exactly**), `mm_pos`, `v0_spec` (12v₀ between the two bounds; 3 ∣ v₀ for
even k), `pp_basic`, `even_facts` (for even k: 3 divides p, m, v₀, V, v₂, β and J = 1), `third_dvd` (`third` as
p ∣ 3·third − y), `hz_dvd` (p ∣ 3h − v₀, p ∣ 3z + v₂ + m), `cube_aux` (the ℤ form of `pow_b_mod_cube`, because
`Params` does not import `Arith`; I did not add the import, to keep line 1 free of merge conflicts).

Notes: `omega` handles `Int.toNat`, `% 3` on ℤ, and atoms like `↑(hh k) ^ 2`, so the even-k adjustments of `aa`,
`cc` close by `unfold aa; dsimp only; rw [if_pos he]; omega`. `Gm` is done by naming m = 5·M5, cancelling 5 by
`mul_eq_zero`, then 3X = p·Q with 3 ∣ Q (even: 3 ∣ M5, V, E and J = 1; odd: p = 3u + 1), all by
`linear_combination`. `if_pos`/`if_neg` give deprecation warnings in this Mathlib (harmless).


### XP (leg X, 2026-12-14 20:59 UTC)

All five statements of `Expand` proved without changing any statement and without adding a hypothesis:
`AN_cast`, `p_root` (axioms `[propext, Classical.choice, Quot.sound]`), `GG_pow`, `cube_split`, `sq_split`
(`sorryAx` only through `coeff_polyOf`, `natDegree_polyOf`, `rev_mul` of leg P and `split_sum`, `window` of leg A).
`Expand` has no `sorry`. Commit `25dd189` (merged as `84a53c6`), `logs/handin-xp.log` every module exit 0; +477 lines.

Auxiliary lemmas (all prefixed `ex_`, above the lemma they serve): `ex_pp_ge`, `ex_HH_lt`, `ex_AN_int` (A_ι over ℤ
with H_ι, T_ι), `ex_GG_int` (G = b^E − 1 + p Σ (H_ι + pT_ι) b^{E−ιm}), `ex_rev_pow` (reversed evaluation of f^e,
by induction from `rev_mul`), `ex_coeff_nonneg`, `ex_pow_coeff_nonneg`, `ex_Apoly_eval`, `ex_cN` (the coefficients
of A^e as ℕ, `noncomputable`) with `ex_cN_cast`, `ex_GG_pow_nat` (G^e in ℕ with the coefficient-sum bound),
`ex_split_grid` (the grid part split at Y = (N − t)m − r: the part above is b^Y·Σ_{ν≤t} c_ν b^{r+(t−ν)m}; the
filter is computed inside), `ex_split_high` (`split_sum` + `window` for a part whose coefficients a fixed d divides).
Route of `cube_split`: pn = K b^{P₀} + G with K = c*p³, P₀ = sm + o; expand the cube into four parts; the grid part
by `ex_split_grid` (equal to b^r·W_t exactly, not only mod p³), the two middle parts by `ex_split_high` with
π₀ = o, 2o, d = p³; the top part K³b^{3P₀} goes whole into Z (Y ≤ 3P₀); the tail bound from
S³ + 3KS² + 3K²S ≤ (K + S)³ ≤ (p³b)³ < b¹² (S = (s+1)p³, `Side.cs`). `sq_split` is the same with three parts.
Notes: after `push_cast`, `((2^k)^x : ℤ)` may turn into `2^(k*x)`; `generalize` such powers before casting.
`Nat.sub_one_dvd_pow_sub_one` gives p ∣ b^E − 1.

### PF (leg P, 2026-12-14 21:04 UTC)

All thirteen statements of `Prefix` proved without changing any statement and without adding a hypothesis:
`pre_zero`, `pre_succ`, `coeff_polyOf`, `natDegree_polyOf`, `rev_mul`, `coeff_H2`, `coeff_A3`, `coeff_A2`,
`cube_prefix0/1/2`, `sq_prefix`, `three_d`; each `[propext, Classical.choice, Quot.sound]`. `Prefix` has no `sorry`.
Commit `ca74c3c` (merged `5281231`), `logs/handin-pf.log` every module exit 0; +384 lines. Module builds in ~60 s.

Auxiliary lemmas (in `Prefix`, above the lemma they serve): `rev_eq_eval` (reversed sum = `eval B (reflect N f)`),
`coeff_polyOf_Hc`, `sum_Ico_const`, `polyOf_Hhat` (Ĥ = H + C p·T), `polyOf_Ac` (A = 1 − Xˢ + C p·Ĥ), `A3_expand`,
`A2_expand` (A³, A² with the multiple of C p³ resp. C p² collected, by `ring` after `C_mul, C_pow, C_ofNat`),
the ten regimes `cA3_zero/low/s/mid/2s/high`, `cA2_zero/low/s/mid` (explicit `[A³]_ν` mod p³, `[A²]_ν` mod p²),
`modEq_of_eq'`, `mod3_of` (X − Y = p²e + p³q with p ∣ e ⟹ X ≡ Y mod p³), `mod2_of`, `pre_succ'`.

Notes: each prefix step is `((hB.mul ih).add cA3_…).trans (mod3_of (Rel-divisibilities) (q := explicit) ?_)` then
`push_cast; linear_combination` with h3/z3/D3; the q's are the blueprint §5 computations (all first try).
**Pitfall:** `split_ifs at H` on the expanded `coeff_A3` times out (whnf, 200k heartbeats) when ν is a variable; use
`simp (disch := omega) only [ite_eq_left, ite_eq_right] at H` (resolves every `if` in seconds). In this toolchain
`if_pos`/`if_neg` are deprecated for `ite_eq_left`/`ite_eq_right` (same arguments).
