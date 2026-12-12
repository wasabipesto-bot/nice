# `edge`: hand-over notes (PUSH24 line E)

Integration repository `eventeo:~/research/leanc/edge/` (library `Edge`, eleven modules), mirror here
(`PUSH24/E/edge/`, sources and `logs/`, no `.lake`, no `.git`). Blueprint `PUSH24/E/BLUEPRINT-E.md` (the
authority), designer's notes `PUSH24/E/BLUEPRINT-E-NOTES.md`, leg brief `PUSH24/E/BRIEF-LEG.md`. The designer's
scratch sources are preserved unmodified on ivory in `PUSH24/E/scratch-e-snapshot/` (copied 2026-12-12 04:07
UTC from `eventeo:~/research/leanc/scratch-e/`, 2,355 lines of `ScratchE/` plus `logs/`).

## Layout

- `lakefile.toml`: the scratch package's with the names `edge` / `Edge` (requires mathlib `v4.36.0`,
  `niceness-conjectures` at `7eb2feab…`, `WeylTop` `../weyl-top`, `digitsumCrude` `../digitsum-crude`,
  `conj6` `../conj6`). `lake-manifest.json`: `scratch-e`'s with `"name": "edge"` (the only change).
  `lean-toolchain`: `leanprover/lean4:v4.36.0`.
- `.lake/packages/` is a real directory of eleven symbolic links (absolute targets): the nine entries of
  `~/research/leanc/digitsum-crude/.lake/packages/` (aesop, batteries, Cli, importGraph, LeanSearchClient,
  mathlib, plausible, proofwidgets, Qq) and `niceness-conjectures -> ~/research/leanc/conj6/.lake/packages/niceness-conjectures`
  (Lake's clone, HEAD `7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c`). No `lake update`, no cache download; the
  first build compiled no file of Mathlib or of `conj6` (it replays `irArts` of `conj6`/`WeylTop`/his package,
  exactly as `scratch-e` did; `git status` of `conj6` stays clean).
- `Edge.lean` imports the eleven modules; `Check.lean` (`lake env lean Check.lean`) prints the axioms of the
  main theorems and the main intermediate ones. `logs/` (git-ignored): `b01`–`b03` per module, `b04-all.log`
  the full build, `a01-axioms.log` the axioms.
- Imports (§3.3): `Defs ← Conj6`; `Arith ← Defs`; `PhaseK ← Arith`; `ResonanceK ← PhaseK`;
  `EquiK ← ResonanceK`; `Bonf ← Mathlib`; `Occupancy ← EquiK, Bonf`; `Roots ← Defs`; `LLN ← Occupancy, Roots`;
  `Theta ← Occupancy`; `E3 ← EquiK, Roots`.
- Module headers: `set_option linter.unusedVariables false`, `open Finset WeylTop` (`Bonf`: `open Finset`
  only), `namespace Edge`. Configuration lemmas in `section config` with
  `variable {ι : Type*} [Fintype ι] [DecidableEq ι]`.
- git: `master`, `pull.rebase false`, no remote. M0 commit `7dd1f01` (the built state).

## How to build one module

`ssh claude@eventeo`, `export PATH=$HOME/.elan/bin:$PATH`, in your clone `nice -n 10 lake build Edge.Occupancy`.
Times measured at M0 (warm): `Defs` 5 s, `PhaseK` 29 s, others 5–16 s; a module with its imports ~25 s
(most of it Lake's trace check of 18,300 jobs). Full build 20 s warm.

## How to make a clone

```
cd ~/research/leanc && git clone -q edge ed-r && mkdir -p ed-r/.lake && ln -s ../../edge/.lake/packages ed-r/.lake/packages
```

Tested at M0: clone `ed-test` (left in place), `lake build Edge.Bonf` exit 0 in 23 s, nothing fetched, `git
status` clean in both. Hand-in: see `BRIEF-LEG.md` (pull, rebuild, then pull + full build under
`flock ~/research/leanc/integration.lock`).

## Statements (after M0, 2026-12-12 04:15 UTC)

Proved = no `sorry` of its own (axioms in `logs/a01-axioms.log`). "M0" in the milestone column means the proof
came from the scratch package. 23 definitions (all in `Defs`), 39 proved statements, 18 `sorry`.

| module | name | blueprint | status | milestone |
|---|---|---|---|---|
| Defs | `kapE lamE posE famE ResK resWK excE midE dg missing GoodFibre KL lamL kapL midL Theta` (defs) | §1.2 | def | M0 |
| Defs | `lamT kapT ssT TTT midT P2T P3T` (defs) | §5.1 | def | M0 |
| Defs | `Res_iff_ResK` | §5.1 | proved (`Iff.rfl`) | M0 |
| Defs | `T6_iff` | §5.1 | proved (`Iff.rfl`) | M0 |
| Arith | `gcd_dvd_of_primepow_free` | §5.2, D1.1(a) | proved | M0 |
| Arith | `dvd_of_mul_primepow_free` | §5.2, D1.1(b) | proved | M0 |
| Arith | `big_ltK` | §5.2 | proved | M0 |
| Arith | `big_leK` | §5.2 | proved | M0 |
| Arith | `card_div_le` | §5.2, X′(a) | proved | M0 |
| Arith | `card_famE_le` | §5.2, X′(b) | proved | M0 |
| Arith | `big_ell2` | §5.2 | proved | M0 |
| Arith | `block_mod` | §5.2 | proved | M0 |
| Arith | `card_midE` | §5.9 (moved, see deviations) | proved | M0 |
| PhaseK | `res_of_g1K` | §5.3 | proved | M0 |
| PhaseK | `es_resK` (Lemma P′) | §5.3, §4 | proved | M0 |
| ResonanceK | `ResK_congr` | §5.4 | proved | M0 |
| ResonanceK | `resWK_congr` | §5.4 | proved | M0 |
| ResonanceK | `resWK_nonneg` | §5.4 | proved | M0 |
| ResonanceK | `card_resK_le` (Lemma C′) | §5.4 | proved | M0 |
| ResonanceK | `sum_resWK_le` | §5.4 | proved | M0 |
| ResonanceK | **`card_excE_le`** (Proposition X′) | §1.3 | proved | M0 |
| EquiK | `joint_countK` | §5.5 | proved | M0 |
| EquiK | **`E1`** | §1.3 | proved | M0 |
| EquiK | `E1_block` | §1.3, §5.5 | proved (EB, `7b3de8e`) | EB |
| Bonf | `bonf_sign` | §5.6 | proved | M0 |
| Bonf | `prod_one_sub_bonf` | §5.6, D2.1 | proved | M0 |
| Occupancy | `count_in_set` | §5.7, D2.2 | proved | M0 |
| Occupancy | **`count_avoid`** | §1.4, D2.3 | proved | M0 |
| Occupancy | `binom_moment` | §1.4, D2.4 | proved (EB, `7e14d7b`) | M3 |
| Occupancy | `one_add_pow_le` | §5.7 | proved | M0 |
| Occupancy | `tail_small` | §5.7 | proved | M0 |
| Occupancy | `avoid_small` | §5.7, D2.5 | proved | M0 |
| Occupancy | `missing_eq_sum` (auxiliary, scratch `Try8`) | — | proved | M0 |
| Occupancy | `moment1` | §5.7, D3.1 | proved | M0 |
| Occupancy | `moment2` | §5.7, D3.1 | proved | M0 |
| Occupancy | **`fibre_var`** | §1.4, D3.1 | proved | M0 |
| Occupancy | **`fibre_lln`** | §1.4, D3.2 | proved | M0 |
| Roots | `root_len` | §5.8, D4.1 | proved (EA) | M1 |
| Roots | `I_convex` | §5.8, D4.2 | proved (EA) | M1 |
| Roots | `card_I_ge` | §5.8, D4.3 | proved (EA) | M1 |
| Roots | `card_partial_le` | §5.8, D4.4 | proved (EA) | M1 |
| Roots | `card_block_fibres` | §5.8, D4.5 | proved (EA) | M1 |
| Roots | `distinctLetters_eq` | §5.8, D4.6 | proved (EA) | M1 |
| Roots | `distinct_vs_missing` | §5.8, D4.6 | proved (EA) | M1 |
| Roots | `mu_near` | §5.8, D4.7 | proved | M0 |
| Roots | auxiliary: `len_pow_bounds`, `I_len_sum`, `root_log`, `root_lens`, `len_mono`, `digits_toFinset` | — | proved (EA) | M1 |
| LLN | `paramsL_five` (auxiliary: the first five conjuncts of `paramsL`, scratch `paramsL'`) | §5.9 | proved | M0 |
| LLN | `paramsL` | §5.9, D4.8 | proved (EA: sixth conjunct; the first five from `paramsL_five`) | M4 |
| LLN | **`LLN`** | §1.5, D4.10 | proved (EA) | M4 |
| LLN | `LLN_cov` | §1.5, D4.9 | proved (EA) | M4 |
| LLN | `almost_all_lower` | §1.5, D4.11 | proved (EA) | M4 |
| LLN | auxiliary: `distinctLetters_le`, `dev_of_bad` (D4.9 (i)), `lln_assembly` (D4.9 (ii)–(iii), any predicate) | — | proved (EA) | M4 |
| Theta | `numericsT` | §1.6, D5.5 | proved | M0 |
| Theta | `paramsT` | §5.10, D5.1 | proved | M0 |
| Theta | `exists_prefixE` | §5.10, D5.2 | proved (now from the proved `card_excE_le`) | M0 |
| Theta | `count_geT` | §5.10 | proved (EB, `e3e5c28`) | M2 |
| Theta | **`theta_holds`** | §1.6 | proved (EB, `e3e5c28`; θ = 0.6405 closes, via auxiliary `theta_at`, `piT_le`, `etaT_le`) | M2 |
| Theta | `T6_of_theta` | §1.6 | proved | M0 |
| Theta | `theta_I` | §1.6 | proved (EB) | M2 |
| Theta | `conj6_theta` | §1.6 | proved (EB) | M2 |
| E3 | **`E3`** | §1.7 | proved (EB, `7e14d7b`; auxiliary `card_blocks_filter`, `abs_sum_aux`) | M3 |

Per milestone: M1 7 `sorry` (Roots); M2 4 (Theta); M3 2 (`E3`, `binom_moment`) + `E1_block` if assigned;
M4 4 (LLN, `paramsL` sixth conjunct counted as one).

**After M0, E1 and the fibre law are complete:** `#print axioms` gives `[propext, Classical.choice, Quot.sound]`
for `E1`, `card_excE_le`, `es_resK`, `joint_countK`, `card_resK_le`, `dvd_of_mul_primepow_free`,
`prod_one_sub_bonf`, `count_in_set`, `count_avoid`, `avoid_small`, `fibre_var`, `fibre_lln`, `mu_near`,
`numericsT`, `paramsT`, `exists_prefixE`, `T6_of_theta`. Every proof of the scratch package carried over
unchanged except for the renaming of the primed names (and the double-primed `Final` copies, which were dropped
in favour of the `Try2`/`Try3`/`Try4` texts: identical after renaming, checked by diff). Every compiled
statement was compared, whitespace-normalised, with the scratch statement file (`Defs`/`Moments`/`Roots`/`Try4`):
all equal.

## Deviations of form from the blueprint (none in meaning)

1. `card_midE` is in `Edge.Arith`, not `Edge.LLN` (§3.2): `paramsT` in `Edge.Theta` uses it and `Theta` does
   not import `LLN` (§3.3).
2. `paramsL`'s proof is `obtain … := paramsL_five hb h5; exact ⟨…, sorry⟩`: the scratch proved the first five
   conjuncts as a separate statement (`paramsL'`), which cannot take the name `paramsL`; it is kept as the
   auxiliary `paramsL_five`. The M4 runner replaces only the `sorry` (the sixth conjunct).
3. `Edge.Bonf` imports only Mathlib (§5.6) and therefore opens `Finset` only (`open WeylTop` would fail there).
4. Auxiliary lemma `missing_eq_sum` (scratch `Try8`) in `Occupancy`, not listed in §5.7.
5. `E1_block` is `sorry` although §6 puts its proof into M0 (the leg's instruction: no proofs beyond
   one-liners).
6. `.lake/packages` links to `digitsum-crude`'s entries plus `conj6`'s clone of his repository (the leg
   brief), where §3.1 says links to `conj6/.lake/packages/*`: the same targets (conj6's links point to
   digitsum-crude).
8. (EA) In `Edge.LLN`, `LLN_cov` now comes **before** `LLN` (which is proved from it); statements unchanged.
9. (EA) `paramsL`'s proof is `refine ⟨…five…, ?_⟩` plus the sixth conjunct; `paramsL_five` stays.
7. Warnings carried over unchanged from the scratch proofs: deprecated `if_pos`/`if_neg`/`if_true`/`if_false`/
   `ite_cond_eq_true`/`ite_cond_eq_false` (in `Bonf`, `EquiK`, `Occupancy`), unused section variable in
   `Res_iff_ResK`. Harmless.

## Pitfalls (from the blueprint, Appendix A and §5 status; all of `LEAN610/conj6/NOTES.md` also apply)

- `∀ n' ∈ Finset.Ico …, n' ∈ Niceness.I b` inside a `filter` does not synthesise `DecidablePred`:
  `open Classical in` before the statement (`card_partial_le`). `excE`, `resWK` are defined under
  `open Classical`: `classical` in proofs, `open Classical in` before statements with such filters.
- `omega` "maximum recursion depth" with the 31-digit literal and `10 ^ 9 * q ≤ b` in context:
  `set_option maxRecDepth 20000 in` before the theorem (`paramsL_five`, `paramsT`, `es_resK`).
- `2 ^ 100` as a real hypothesis overflows `norm_num`/`nlinarith`: derive what you need (`116 ≤ b`) in ℕ and
  cast; use `mul_le_of_le_one_right`.
- `Finset.card_eq_sum_card_fiberwise` takes `Set.MapsTo f ↑s ↑t`: use `Finset.mem_coe`.
- Nested rewrites `e1 : A = …`, `e2 : A * c = …`: `rw [e2, e1]`.
- `if_pos`, `if_neg`, `if_true`, `if_false`, `dif_pos` are deprecated (still work); `push_neg` → `push Not`.
  After `Finset.sum_mul_sum`, close products of indicators with `rw [if_pos h1, if_pos h2, if_pos ⟨h1, h2⟩]`
  (give the type to `if_neg (show ¬(… ∧ …) from …)`); `simp [h1, h2]` fails because simp rewrites
  `∀ p ∈ G` over pairs.
- Keep long real expressions opaque: `obtain ⟨r, hr⟩ : ∃ r : ℝ, r = … := ⟨_, rfl⟩; rw [← hr]`. Do not
  `generalize kapE j ρ = κ at *` before stating something that mentions `kapE j ρ` again.
- Rewrite `μ = b * π₁` in every hypothesis before `linarith`.
- `Nat.factorial_mul_pow_le_factorial (m := 3)` reduces `3!` to `6`: state the target with the literal.
- Do not exist: `Nat.le_digits_len_le`, `Nat.digits_len`, `Nat.digits_length_le_iff_lt_base_pow`,
  `Nat.lt_base_pow_iff_digits_length_le`, `Nat.card_primeFactors_le_log`. Use
  `Nat.length_digits b n hb hn : (Nat.digits b n).length = Nat.log b n + 1`.

## For the director

1. **§6 vs the leg instruction on `E1_block`.** §6 puts `E1_block` (short, "60 new proved lines") into M0; this
   leg was told not to prove beyond one-liners, so it is `sorry` and belongs to no milestone. Suggest giving
   it to M3 (it sits next to `E3` conceptually; it is in `EquiK`, which no other runner edits).
2. **§3.2 vs §3.3 on `card_midE`**: listed under `LLN` but needed by `Theta`, which does not import `LLN`;
   moved to `Arith` (deviation 1).
3. **§3.1 vs the leg brief on the packages links** (deviation 6): equivalent, recorded only.
4. `Theta` imports only `Occupancy` (§3.3). `theta_I`, `conj6_theta` speak about `Niceness.I b`; if the M2
   runner wants `root_len` or `distinctLetters_eq` they need `import Edge.Roots` (a statement module, edited
   by M1 at the same time: importing it is safe, its statements are fixed).
5. `paramsL` is one statement of which five conjuncts are proved; the M4 runner proves only the sixth
   (`GoodFibre … (midL b)`), as §5.9 says.
6. Nothing found false or inconsistent in the statements; every scratch proof carried over unchanged.

## M0 (runner E-M0, 2026-12-12 04:05–04:20 UTC)

Snapshot of `scratch-e` to ivory first; package created, assembled by a script from line ranges of the scratch
files (primes removed); every module built at the first attempt; full build exit 0 (20 s, 18 `sorry`
warnings, no errors); `Check.lean` as above; clone `ed-test` built `Edge.Bonf`. Start for M1: `Edge/Roots.lean`
(§5.8; riskiest `distinct_vs_missing`, `card_block_fibres`); M2: `Edge/Theta.lean` (`count_geT` then
`theta_holds`, §5.10, model `Conj6/Main.lean`); M3: `Edge/E3.lean`, `binom_moment` in `Edge/Occupancy.lean`;
M4: `Edge/LLN.lean` after M1's statements (already fixed).

## EB (runner EB, 2026-12-12 04:21–04:37 UTC): `E1_block`, M2, M3

Clone `ed-eb`. Commits `7b3de8e` (`E1_block`), `e3e5c28` (M2), `7e14d7b` (M3), each handed in (full build exit 0;
after the last, `sorry` warnings only in `Edge/LLN.lean`, M4). No statement or definition changed; no other
runner's module edited. `#print axioms` of `Edge.E1_block`, `Edge.theta_holds`, `Edge.conj6_theta`,
`Edge.theta_I`, `Edge.count_geT`, `Edge.E3`, `Edge.binom_moment`: `[propext, Classical.choice, Quot.sound]`.

- `E1_block` (`EquiK`): `E1` at `n₀ = H * b^m + a`, `T = m - s`; positions by `simp only [midE, …]` + `omega`;
  residue by `block_mod` with `s + (m - s) = m`; the filter by `add_right_comm`. Built at the first attempt.
- **θ = 0.6405 closes as designed** (no change to `numericsT`, the fallback 640/1000 not needed). `Theta`:
  `count_geT` = `Conj6.count_ge` renamed (`dg` unfolded); auxiliary `piT_le` (`(1 − 1/b)^g ≤ e^(−g/b)`),
  `etaT_le` (η ≤ 10⁻⁶: `one_add_pow_le` with q = 1 gives 18/b ≤ 1.8·10⁻⁸ with b ≥ 10⁹, and
  3·C(g,10)/b¹⁰ ≤ 3/10! by `Nat.choose_le_pow_div`; note 10⁸ in place of 10⁹ would NOT suffice:
  18·10⁻⁸ + 8.27·10⁻⁷ > 10⁻⁶), `theta_at` (the body, B = 2^100, steps 1–8 of `Conj6.T6_holds` with
  `count_avoid` (U = {v}, K = 10, ρ = 1) in place of Bonferroni; hits = X − avoid via
  `card_filter_add_card_filter_not`; `sum_comm` through `card_filter`). `theta_holds := ⟨2^100, theta_at⟩`;
  `theta_I`, `conj6_theta` from `theta_at` as `Conj6.conj6_of_T6` (no `import Edge.Roots` needed).
  Pitfall: `nlinarith` hit max recursion with the 31-digit literal in context; `linarith only [...]` after
  `ring`-expanding `X * (1 − π − η)`. Name: `Finset.filter_card_add_filter_neg_card_eq_card` does not exist
  in this Mathlib; it is `Finset.card_filter_add_card_filter_not`; `Finset.filter_True` is `Finset.filter_true`.
- `E3`: auxiliary `card_blocks_filter` (`filter_filter`, `filter_biUnion`, `card_biUnion` with
  `disjoint_filter_filter` and `Nat.div_eq_of_lt_le`, then `card_block_fibres` and per fibre `n / b^(s+T) = H`,
  `n % b^s = a`), `abs_sum_aux` (one summation step, applied twice); per fibre `E1` or the trivial bound
  `|c − X/b^k| ≤ X`; `(n₀ + x b^s) % b^λ = a % b^λ` by `Nat.mod_mod_of_dvd`. `binom_moment`:
  `Conj6.powersetCard_filter_card`, `sum_comm`, `count_avoid` per `U ∈ (range b).powersetCard q`.
- Lines added: 423 (`git diff 7dd1f01 --stat`, four files).

## EA (runner EA, 2026-12-12 04:22–04:53 UTC): M1 `Roots`, M4 `LLN`

Clone `ed-ea`. Commits `cec5288` (M1, handed in as `7db1ab5`), `44a18c1` (`paramsL` sixth conjunct),
`6f53549` (M4, handed in as `2edca0a`); each hand-in full build exit 0. **After `2edca0a` the whole package has
no `sorry`**: `lake env lean Check.lean` prints `[propext, Classical.choice, Quot.sound]` for every theorem it
lists, among them `Edge.LLN`, `Edge.LLN_cov`, `Edge.almost_all_lower`, `Edge.paramsL`, `Edge.distinct_vs_missing`,
`Edge.card_block_fibres` (`logs/a02-axioms-EA.log`, build log `logs/b05-all-EA.log`). No statement or definition
changed; no other runner's module edited. Lines added: 558 (`git diff 7dd1f01 --stat`, `Roots` + `LLN`).

- `Roots`: `root_log` (n ≠ 0 and `LL b = Nat.log b n + 1` from `len_pow_bounds`: e·log + 1 ≤ len(nᵉ) ≤ e·(log + 1));
  `I_convex` by `len_mono` (`Nat.digits_length_le_iff`) and `Conj6.mem_I`; `card_I_ge` by `Conj6.lead_ok`,
  `Conj6.len_eq`; `card_partial_le` with `min'`/`max'` (blocks written as `[qB, qB + B)` so `omega` sees one atom);
  `card_block_fibres` by `card_eq_sum_card_fiberwise` (`n % b^s`) and `card_nbij'`; `distinct_vs_missing` through
  the set of all positions `A = {2}×[0,ℓ₂) ∪ {3}×[0,ℓ₃)` (`#A = b`, `G ⊆ A`, image of `dg` over `G ∪ (A \ G)`).
- `LLN`: `lln_assembly` is D4.9 (ii)–(iii) for an arbitrary predicate `P` with the fibre deviation as hypothesis;
  `LLN_cov` = `lln_assembly` + `dev_of_bad`; `LLN` by the two cases on t² ≤ b/2 (empty set in the second via
  `distinctLetters_le`, `Conj6.theta_ok`, e ≥ 2); `almost_all_lower` from `LLN` at t = ε√b/2.
- **Pitfalls met (new):**
  1. **Never write `(midL b).card` as an exponent in a new statement** (`x ^ (midL b).card`): the elaborator
     whnf's it, unfolding `lamL`/`kapL` numerals by `Nat.rec`, and hits max recursion / a heartbeat timeout
     *at the declaration*, even with a `sorry` body. Take `G` with `hG : G = midL b` and rewrite `paramsL`
     with `← hG`; in a caller, `generalize hG : midL b = G` before applying.
  2. `open Classical in` filters (`card_partial_le`): rewriting with `mem_filter` re-synthesises the instance
     and fails ("not definitionally equal"); use `simp only [mem_filter]`. A finset defined in a proof with such
     a filter: `refine (⟨_, rfl⟩ : ∃ HH, HH = …).elim (fun HH hHH => ?_)` under `open Classical in`.
  3. `card_eq_sum_card_fiberwise` inside a cast: give `(s := …)` and the `MapsTo` proof with `mem_coe.2`.

