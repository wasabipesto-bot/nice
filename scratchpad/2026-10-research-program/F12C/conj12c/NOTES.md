# conj12c: hand-over notes (package of line F12C)

Integration repository: `~/research/leanc/conj12c/` on eventeo (`ssh claude@eventeo`); this directory is its mirror
on ivory (sources only). Library `F12C`, eight modules: `Defs`, `Scale`, `Freq`, `Binary`, `Decomp`, `Short`,
`Long`, `Main`. Authority for every definition and statement: `F12C/BLUEPRINT-F12C.md`. Skeleton S0: commit
`43dd0c6`, every module exit 0 (2026-12-15 03:47 UTC), 39 statements, 25 with `sorry`, 14 proved (all of `Scale`
and `Main`, `force_lf`, `scalar_obstruction`).

Targets (`Check.lean` ascribes them): `F12C.conj12_large'` (as `F12B.conj12_large` with `10 ^ 8000000 + 1 ≤ b`),
`conj12_above'`, and `conj12_ge` (every exponent e ≥ 5,592,406).

## Layout and building

- `lakefile.toml`: package `conj12c`; requires mathlib `v4.36.0`, the conjectures repository pinned at
  `7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c`, and three finished packages by path: `../weyl-top`, `../conj12p`,
  `../conj12b`. `.lake/packages` is a directory of absolute links. **Never `lake update`, never
  `lake exe cache get`, never build or touch the three path dependencies.**
- One module: `export PATH=$HOME/.elan/bin:$PATH; cd <your clone>; nice -n 10 timeout 540 lake build F12C.<Module>`.
- Several in order, one Lean process at a time: `./build.sh <logname> F12C.<Module> …` (in a clone, edit its `cd`
  line first). `lake env lean Check.lean` prints the axioms of the final theorems (needs `lake build F12C`).

## How to make a clone (r = your runner name in lower case)

```
cd ~/research/leanc && git clone -q conj12c c12c-r && mkdir -p c12c-r/.lake && ln -s ../../conj12c/.lake/packages c12c-r/.lake/packages
```

No hand-in by runners: the director merges (see `F12C/BRIEF-LEG.md`).

## Legs and their statements (this table and the blueprint's leg table are the authority)

| leg | statements (every one is a `sorry` of the skeleton) | F12B source to adapt | status |
|---|---|---|---|
| FREQ | `Freq`: `freq_bin`, `fq_lift_exact`, `fq_residue`, `freq_lf` | `F12B/Freq.lean` 269–741 | **proved** (CF, clone `c12c-cf` commit `b2b7df3`; no `sorry` in `Freq`; axioms: the three standard) |
| BINARY | `Binary`: `block_of_mode_p`, `lift_fine_p`, `lift_coarse_p`, `lifts_exist_p`, `smooth_idem_p`, `binary_obstruction_p` | `F12B/Binary.lean` 84–723 | **proved** (CB, clone `c12c-cb` commit `1ed0ee8`; `sorryAx` only via `freq_lf`) |
| SHORT | `Decomp`: `block_relation_lf`; `Short`: `sh_rel_c`, `short_relation_c`, `sh_bin_c`, `short_case_c` | `F12B/Decomp.lean` 132–209, `F12B/Short.lean` 114–370 | **proved** (CS, clone `c12c-cs` commit `9f15774`; `sorryAx` only through `freq_lf`, `binary_obstruction_p`) |
| LONG | `Long`: `lg_w_large_c`, `long_gcd_c`, `lg_anchor_c`, `lg_force_c`, `long_ends_c`, `lg_mix_c`, `lg_ledger_c`, `long_common_c`, `lg_inQS_c`, `long_case_c` | `F12B/Long.lean` 81–717 | **all 10 proved** (CL, clone `c12c-cl` `b92c846`) |

## For the director

(nothing yet)

## Corrections from the referee's pass

The referee's report is `F12C/REFEREE.md` (2026-12-15, about 04:10 UTC; scripts `F12C/referee/`). **Verdict: no
statement is wrong; all 39 are sound as stated; the threshold e ≥ 5,592,406 stands; no gap a leg must fill.** Slips
in the paper proofs that a leg could trip on (none changes a statement):

1. **LONG, §6.3 item 2:** "N₃ ≥ w − 6 ≥ b/(2S)" needs 12S ≤ m, not b ≥ 12S: follow `F12B.lg_force`
   (`F12B/conj12b/F12B/Long.lean` lines 213–222).
2. **FREQ, §4:** get r < 16GA² from the construction r = g·d₁, not from the stated "≤". (`F12B.bin_weyl` has no
   condition on the bin index, so its use at 4A on a bin with |j₀| ≤ A₁³ is legitimate; `fq_align` at (32GA³, 1)
   needs 160KGA³ < m, which is exactly the hypothesis as stated.)
3. **BINARY, §5 smoothing:** the "<" should be "≤" (the sum can be empty). `hadd`: the lift bound is exactly
   2⁶³G⁴Θ⁹, and `Rep.triple` needs it only below m + 1, so "≤ m" is enough.
4. **SHORT, the tight Θ row:** it holds from Λ = 16,220,534, only 3.3 % below 2²⁴: a constant about 1.4 times
   larger would break it. If yours comes out larger, report it; do not change the split.
5. The §3 fall-back (capacity 950,000) needs a base-case change in the dyadic lemma, not only new numerals: it
   matters only if the fall-back is used; no leg should use it.

## Hand-over sections

(one per runner, newest last)

### CS (SHORT), 2026-12-15

- All five statements proved, no statement or hypothesis changed; `Decomp` +60 lines, `Short` +210 lines. Axioms:
  propext, Classical.choice, Quot.sound, plus sorryAx through `force_lf`→`freq_lf` and `binary_obstruction_p`.
- `block_relation_lf`: F12B text plus `1 ≤ A₁` (from `LL m = Nat.log 2 m + 1 ≥ 1`, `Nat.succ_pos _`) for the
  `m ∤ X3` step; keep `tworun_len` (omega needs it for the block cards).
- Ledger rows as `c * Λ^k = …` by `ring`, then `hB.absorb (by norm_num) k`, then `hB.pow_le (by norm_num)`:
  `hbig` Λ^28 (t = 7), `hfine` Λ^263 (t = 4), `hadd` Λ^328 (t = 4), `hRc` via 592Λ³⁶ ≤ Λ³⁷. Θ row: 1024Λ²+3 ≤
  1025Λ², then 2⁷²·242²·7744⁴·1025¹⁰ ≤ (2²⁴)¹⁰ by `norm_num` (ratio ≈ 0.72, no constant larger than the blueprint's).
- `sh_rel_c` heights: 32·121·(7744Λ²)³·2 = 7744⁴Λ⁶ exactly (`ring`), then `nlinarith` after `push_cast`.
- `Nat.pos_pow_of_pos` does not exist in this Mathlib: use `pow_pos`.

### CB (BINARY, 2026-12-15 04:02 UTC)

- All six `sorry` of `Binary` proved, no statement or hypothesis changed; clone `c12c-cb` commit `1ed0ee8`
  (only `F12C/Binary.lean`, 646 lines, +559). `smooth_idem_p`, `block_of_mode_p` on the three standard axioms;
  the rest carry `sorryAx` only through `freq_lf`.
- Helper lemmas (each above its user): `bp_basic` (1 ≤ Θ, 32W ≤ Θ, K ≤ Θ, G ≤ Θ, W ≤ Θ from `hΘ`),
  `bp_rel_size` (160·K·G·(32Θ)³ < m from `hadd`), `bp_final_ineq` (§5 (i) as ≤ Θ and (ii) as < Θ, over ℕ).
- The referee's corrections are already as in the proof: the smoothing uses Θ‖a_h‖ ≤ 1 off S; `hadd` is used
  as 4·P·R³ = 2⁶³G⁴Θ⁹ ≤ m < m + 1 (`ring`), uniqueness as 2·R_f·P = 2³⁴G²Θ⁵ ≤ m.
- Pitfall: avoid `gcongr` where both factors differ (1024·W vs 32·Θ); use `pow_le_pow_left₀` / `Nat.mul_le_mul`.
  For `c·x < d·x` with x a product, `generalize … = x` then `omega`.

### CL (leg LONG, 2026-12-15)

- Clone `~/research/leanc/c12c-cl`, commit `b92c846` (only `F12C/Long.lean`, 79 → 590 lines); `./build.sh final-cl
  F12C.Long` exit 0 (04:03 UTC). **All ten statements proved; no statement, definition, hypothesis or exponent
  changed.** `#print axioms`: `lg_w_large_c`, `long_gcd_c`, `lg_anchor_c`, `lg_mix_c`, `lg_ledger_c`, `lg_inQS_c` on
  the three standard axioms; `lg_force_c`, `long_ends_c`, `long_common_c`, `long_case_c` carry `sorryAx` only through
  `block_relation_lf` (Decomp) and `binary_obstruction_p` (Binary), both proved in other clones.
- Helpers (prefix `lgc_`): `lgc_nabsorb` (c·Λ^k ≤ Λ^l for c ≤ (2²⁴)^s, k + s ≤ l), `lgc_nsize` (the same ≤ m for
  l ≤ 670000), `lgc_zabsorb` (ℤ version for t ≥ 2²⁴). Every ledger row: `ring` to `c * Λ^k`, then one of these
  with explicit s, k, l (avoids unifying `k + ?s` with a literal).
- Exponents used are exactly §6.3/§6.4: end forcings Λ⁴²⁵ (s = 8), middle Λ²⁵⁴⁸ (s = 7), q_i ≤ Λ¹⁸⁹, r₃ ≤ Λ¹²⁵¹,
  D ≤ 9Λ³⁶³⁶, QS ends Λ³⁷⁰⁹, W = Λ³⁶³⁹, G = K = Λ³⁶³⁷, Θ = Λ⁴⁷³⁰⁴, `hfine` Λ³³⁸⁴¹³, `hadd` Λ⁴⁴⁰²⁸⁷. The referee's
  correction 1 (12S ≤ m) is what `lg_force_c` does (192Λ³⁶ ≤ Λ³⁷ ≤ m).
- Pitfall: in `long_ends_c` push the casts first, then `generalize ((LL (b - 1) : ℕ) : ℤ) = t` (not `set`), and
  pass `pow_nonneg` instead of `positivity` for odd powers of t. `Long` builds in about a minute; one harmless
  warning (exponent 3639 threshold).


### CF (leg FREQ, 2026-12-15 04:07 UTC)

All four `Freq` statements proved, no statement changed, clone `c12c-cf` commit `b2b7df3` (+545 lines in
`F12C/Freq.lean`; `build.sh` cd line edited, not committed). `#print axioms` of `freq_bin`, `fq_lift_exact`,
`fq_residue`, `freq_lf`, `force_lf`: `propext`, `Classical.choice`, `Quot.sound`. Build of `F12C.Freq`: exit 0,
about 5 min on the loaded machine.
- `freq_bin`: lines 415–648 of `F12B/Freq.lean` verbatim with `A` → `A₁` (word-boundary rename; note that it also
  renamed `hj₀A'` to `hj₀A₁'`, since `₀` is not a word character), then one `exact`.
- `fq_lift_exact`, `fq_residue`: the two halves of `F12B.fq_lift`. `fq_residue` takes the bound as `2·G·P < m`.
- `freq_lf`: blueprint §4 as written. d₁ by `Nat.find` (packed into one `obtain` with `Nat.find_spec`/`find_min`);
  `d₁ < (4A)²` by contradiction through `F12B.bin_weyl` at `4 * A` (the `hord` hypothesis is stated with
  `((4 * A : ℕ) : ℤ) ^ 2` to match). As the referee says, r ≤ 16GA² comes from r = g·d₁. The sizes come from
  `64·(G²A³) ≤ 4·48⁷·G²A⁷ ≤ 4G²A₁⁷ ≤ m`. `fq_align` is called as `(G := 32 * G * A ^ 3) (A := 1)`, and its side
  goals are closed by `push_cast; ring` or `linarith`. `linarith`/`nlinarith` dealt with every product step in ℝ.
