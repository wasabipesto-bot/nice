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
| Z | in `Params`: the lemmas the blueprint's §10 lists after "Leg Z:" | **done** (ZB, `c7003f6`, merged `1c9243e`): all 6 proved, axiom-clean |
| X | every `sorry` of `Expand` | **done** (XP, `25dd189`): all 5 proved; `AN_cast`, `p_root` axiom-clean; `GG_pow`, `cube_split`, `sq_split` see `sorryAx` only through `coeff_polyOf`, `natDegree_polyOf`, `rev_mul` (leg P), `split_sum`, `window` (leg A) |
| A | every `sorry` of `Arith` and of `Inj` | **done** (AR, `9a2f72f`, merged `991eb29`): all 20 proved (14 `Arith`, 6 `Inj`), none sees `sorryAx` |
| C | every `sorry` of `Count` | **done** (CT, `8de378b`, merged `604cf0b`): all 14 proved, axiom-clean (so is `count_main`); `Count` has no `sorry` |
| L | every `sorry` of `Length` | **done** (LN, `8317c2f`, integration head `ffb64e0`): all 6 proved, axiom-clean |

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

### ZB (leg Z, 2026-12-14 21:10 UTC)

All six statements of leg Z proved in `Params` without changing any statement and without adding a hypothesis:
`side_of_ge`, `m_class`, `big_of_ge`, `head_of_ge`, `Lam_le`, `final_ineq`; each on
`[propext, Classical.choice, Quot.sound]` (after S's hand-in). Commit `c7003f6`, merged `1c9243e`,
`logs/handin-zb.log` every module exit 0; +391 lines.

Auxiliary lemmas (prefixed `z_`, above the lemma they serve): `z_m_class` (the nine residues mod 12; placed above
`side_of_ge`, which needs it; `m_class` is `z_m_class`), `z_jj_le`, `z_gam_mm` (γ2^{k−j}·m = 45b), `z_cstar_pow`
(c*⁵ ≤ 2^{kt}), `z_size_core` (all thirteen `Big` inequalities over abstract integers), `z_size_hyps` (its hypotheses
for k, from `F_eq`, `e_facts`, `a_bounds`, `m_dvd`, with X = p − 5(E + V) and m X = 45b), `z_cstar_bounds`
(2^e ≤ c*, c* + 2 ≤ 2^{e+2}, e = ⌊kt/5⌋), `z_lam_core`, `z_final_core`.

Notes: the abstract cores need only `linarith` once the products q·e₀ ≤ q(s + 12V + 5), q·e₂ ≤ q(s + 5),
m·V ≤ m², V² ≤ m², (m − V)(2m − V) ≥ 0, 640m² ≤ b, 10240 s ≤ E are supplied (with m = 4q substituted); the size
lemma s ≥ 66 is needed for e₂ ≥ 0 and for the third cut term. `final_ineq` uses 225 s < X, 45m² ≤ 16X (resp. 8X) and
X ≤ 45b/15360 (resp. /10240): linear in X, no division. `side_of_ge` is `omega` after the facts above (omega takes
products such as `gam k * 2 ^ (k - jj k)` as atoms; do not `generalize` them, or the `refine` goals lose them).

### LN (leg L, 2026-12-14 21:15 UTC)

All six statements of `Length` proved without changing any statement and without adding a hypothesis: `len_eq`,
`mem_I` (copied from conj6 `Bridge`), `root_bounds`, `root_lens`, `root_len`, `pos_lt`. Axioms of each:
`[propext, Classical.choice, Quot.sound]` (no `sorryAx`: `p_root`, `AN_cast` are clean). `Length` has no `sorry`.
Commit `8317c2f` (+242 lines), handed in (integration head `ffb64e0`), `logs/handin-ln.log` every module exit 0.

Auxiliary lemmas (prefixed `ln_`): `ln_geom` (Σ_{j≤n} B^j + 1 ≤ 2Bⁿ), `ln_GG_lt` (G < 2p³b^E, from `AN_cast`.2 and
`Finset.sum_range_reflect`; so the upper root bound holds with E ≤ L − 3 directly, no N₁ step), `ln_len_pow`
(len(nᵉ) = eM + ℓ from c p²b^M ≤ n < (c+2)p²b^M, b^ℓ ≤ b(cp²)ᵉ, ((c+2)p²)ᵉ ≤ b^ℓ), `ln_upper`, `ln_lower`.
Route of `root_lens`: generalize 2ᵏ, p, c*, L − 3; b² ≤ 2p² by `nlinarith`; c* ≥ 2 for k ≡ 3 from b⁷ ≤ c*³p⁶;
offsets ℓ = 5/6 (square) and 7/8 (cube) per residue. `root_len`: `pow2_mod5` gives 2ᵏ mod 5, then `omega`.
Note: `ring` failed on ((c+2)p²b^M)ᵉ = ((c+2)p²)ᵉ(b^M)ᵉ (it expands c+2); `rw [mul_pow]` works.

### AR (leg A, 2026-12-14 21:20 UTC)

All 20 statements of leg A proved without changing any statement: `Arith` (`cube_floor`, `sq_floor`, `cdig_inj`,
`sdig_inj`, `cdig_near`, `cdig_nocarry`, `cdig_lt`, `cdig_phase`, `sdig_phase`, `sdig_top`, `phase_sep`,
`card_phase_le`, `split_sum`, `window`) and `Inj` (`inj_T0`, `inj_T2`, `inj_T1`, `inj_T1y`, `inj_S0`, `inj_S1`).
Axioms `[propext, Classical.choice, Quot.sound]` or fewer; no `sorryAx`. No hypothesis added. Commits `f2ec782`,
`9a2f72f`; handed in (`991eb29`), `logs/handin-ar.log` every module exit 0. Neither module has a `sorry`.

Auxiliary lemmas in `Inj` (above `inj_T0`): `choose2_int` (2·C(r,2) = r² − r in ℤ), `choose2_bounds`, `mul_p_eq_zero`
(X = Q·p, −p < X < p ⇒ Q = X = 0), `cdig_eps` (equal cube digits ⇒ y − y′ − ε = pN, ε ∈ {−1,0,1}, from `cdig_near`),
`idx_eq_of_dvd`, and the asymmetric-free cores `inj_T2_core`, `inj_T1_core` (r ≠ r′ ⇒ False), `inj_T0_core`,
`inj_S_core`. Route as §6.2; the same-column case r = r′ of T1/T2 is `cdig_inj` (same l), so no ε arises there.
No WLOG needed: both signs of N handled by `lt_trichotomy`.

Notes: `Int.ediv_add_emod` is not a name here; use `Int.mul_ediv_add_emod` (b·(a/b) + a%b = a). `linear_combination
e / 12` fails in ℤ (no division): prove `12 * lhs = 12 * rhs` and `linarith`. `nlinarith` timed out on the big
contexts; `mul_nonneg` + an explicit `ring` identity + `linarith` is fast. `omega` needs `Nat.mul_le_mul_left` results
stated with `(Y + 1)` (it sees `Y.succ` as a different atom). `omega` handles `Int.toNat` and `y % ↑p` (variable p)
as atoms, so `cdig_near`/`cdig_inj` close by `unfold cdig; split_ifs <;> omega` after the bounds on `y % p`.


### CT (leg C, 2026-12-14 21:23 UTC)

All 14 statements of `Count` proved without changing any statement and without adding a hypothesis: `injOn_S0`,
`injOn_S1`, `injOn_T0`, `injOn_T1`, `injOn_T2`, `ph_S0`, `ph_S1`, `ph_T0`, `ph_T2`, `ph_T1`, `phT1_pre`,
`band_order`, `card_IT1`, `card_rows`. Axioms `[propext, Classical.choice, Quot.sound]` for each, and for
`Gset_card`, `count_main`. Commit `8de378b` (merged `604cf0b`, +528 lines), `logs/handin-ct.log` every module exit 0.
After this hand-in no module contains `sorry` (`grep -c sorry F6A/*.lean` = 0 everywhere): next is the audit.

Auxiliary lemmas (prefixed `ct_`, above the lemma they serve): `ct_basic` (p ≥ 1, 0 ≤ e₂ ≤ e₁ ≤ e₀, m ≥ 40, s ≥ 2,
4 ∣ m), `ct_quarter` / `ct_half` (⌊r/4⌋ ≤ m/4, 3C(r,2) ≤ (m/4)·6m; ⌊r/2⌋ ≤ m/2, 6C(r,2) ≤ (m/2)·6m), `ct_T1`, `ct_T2`
(the hypotheses of `inj_T1`/`inj_T1y`/`inj_T2` from `Big`), `yT1_w` (yT1 with w = v₀ + v₂ as one ℕ), `ct_ph_T0`
(the statement of `ph_T0`, proved before `injOn_T0`, which needs its no-carry half; `ph_T0` is a one-line alias in
its place), `ct_card_sub3`, `ct_IT1_inj`, `ct_F_card`, `ctTop` (a `def`: the top of PhiT1 on even rows), `ct_IT1_sub`,
`ct_top_card`, `ct_window_card`, `ct_card_mod4`, `ct_rowsC_bad`.
Routes as §6.3–§6.5: each congruence `3·y ≡ Φ` is `Int.modEq_iff_dvd` with an explicit witness and one
`linear_combination` (witnesses from `hz_dvd`, `J_st`, `dd_facts`, and `r = 4⌊r/4⌋ + r mod 4` as an ℤ cast
identity); the carry of the S/T1/T2 digits enters only through `sdig_phase`/`cdig_phase` (c ∈ {0, 1}); `sdig_top` and
`cdig_near` are not needed. No carry in third 0: 3Y − Φ = pj with 0 < Φ (from `c3`) forces j ≥ −2, then `car`.
`card_rows`: complements of the windows by injections into `range w` (`Nat.ModEq.add_right_cancel'`), residues 1, 2
mod 4 by the injection (j, t) ↦ 4j + t + 1.
Pitfall: **`push_cast` rewrites `((r / 4 : ℕ) : ℤ)` to `(r : ℤ) / 4`** (Int division), after which `linarith` fails;
after `rw [hρ]` use `simp only [Nat.cast_one, Nat.cast_ofNat]` instead. A single `card_IT1` proof with three
`card_phase_le` instances inline hit the heartbeat limit; split into `ct_F_card`, `ct_IT1_sub` it builds in seconds.
