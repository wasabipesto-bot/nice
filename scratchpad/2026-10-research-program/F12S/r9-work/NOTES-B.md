# NOTES-B (round 9, builder B), newest leg first

## FOR THE DIRECTOR (22:22 UTC)

1. **Leg L9 has no notes file** in `r9-work/` (no `NOTES-*` mentions L9's results): the decoded round list
   (`List Round62`) and `rounds_ok` have no names yet. `R9M3` uses the PLACEHOLDERS `l9_rounds`, `l9_rounds_ok`.
   The sources `R9F_Round*` hold encoded rounds `l9_rd0 … l9_rd3` and Boolean checks only.
2. **`cover` needs one more decidable fact than the frozen field:** L6's `l6_cover rounds h` takes
   `h : ∀ rd ∈ rounds.getLast?, ∀ e ∈ rd.dirs, e.cap ≤ l6_capT e.L e.N` (TL's final caps). Not a type change of a
   frozen statement; `R9M3` proves it by `decide +kernel` on L9's list (`l12_caps`).
3. No other name or type differs from what E1 needs: `P62.progs62`, `P62.progs_ok`, `P62.progs_all` (L10),
   `l6_cases`, `l6_cases_ok`, `l6_cover` (L6), and the frozen `two_shift`, `short_line`, `phase_main` via the
   `@fun` one-liners of `NOTES-J.md`.

**FOR L8 (builder N):** B1 `series_U2` and B2 `split_TL` keep their frozen types (no primed form). Both compiled:
`import R9B2Split` gives both (B1 is in `R9B2SplitA`, which `R9B2Split` imports).

## Assembly of round 9 (R9E1Ledger rest of L12, R9M3, L13 drafts): written 22:24 UTC

- **Compiled now:** `src/R9M3H.lean` (`c12_62_M3_of`: `Field62` from D3, B4, C6 as `l12_TwoShift`,
  `l12_ShortLine`, `l12_PhaseMain`, and the round/case fields of `Ledger62` as explicit hypotheses in their frozen
  types; progressions closed by L10's `P62.progs_ok`, `P62.progs_all`): exit 0, 5.0 s (22:18 UTC), 6.6 GB;
  `src/R9CheckM3H.lean`: exit 0, 5.9 s; axioms `[propext, Classical.choice, Quot.sound]`.
- **Written, waiting (not compiled):** `src/R9E1Ledger.lean` (waits for `build/R9F_CasesOK.olean`, L6;
  `l12_ledger_of`, `c12_62_M3_of_rounds`); `src/R9M3.lean` (waits for R9E1Ledger, R9D3Shift, R9B4Line,
  R9C6Phase and L9's round list: PLACEHOLDER names `l9_rounds`, `l9_rounds_ok`; the five decide fields
  `l12_first`, `l12_link`, `l12_ne`, `l12_caps`, `l12_final` by `decide +kernel`); `src/R9CheckM3.lean`.
- **L13 drafts (`pkg/`):** `MANIFEST-R9.txt` (closure of R9M3H: 31 modules, all on eventeo = ivory, all oleans
  present; closure of R9M3: 427 modules, 194 without olean yet, listed); `build-all.sh` (round 8's draft + 394
  round-9 modules + `F12S.Remaining15` + `R9CheckM3`, `bash -n` OK, not run); `README-R9-draft.md`;
  `F12S/Remaining15.lean` (16 fields; `c12_62 := F12S.R9.c12_62_M3`; NOT compiled, waits for R9M3).
  Generators `gen/gen_manifest9.py`, `gen/gen_build_all9.py`.

## Leg L2 `R9B2Split` (B1 `series_U2`, B2 `split_TL`): DONE 22:13 UTC, frozen types, no primed form

| file | lines | sha256 (16) | exit | wall | peak |
|---|---:|---|---:|---:|---:|
| `src/R9B2SplitA.lean` (imports `R9Defs`, `R8NYw`): B1 + helpers | 767 | `2d1277becae384dc` | 0 | 41.8 s (21:45 UTC) | 8.3 GB |
| `src/R9B2Split.lean` (imports `R9B2SplitA`): row of (5), line, B2 | 437 | `e24e6e8e919eb8fe` | 0 | 16.7 s (22:09:54 UTC) | 6.7 GB |
| `src/R9CheckL2.lean` | 4 | `4a3d3e89344f75ef` | 0 | 5.5 s | 6.5 GB |

Axioms of `series_U2`, `split_TL`: `[propext, Classical.choice, Quot.sound]`. No `sorry`. The file was split in two
(the brief allows it). One compile at about 21:38 UTC ran 221 s (a heartbeat test, over the two-minute rule); the
cause was implicit-argument unification in one application, fixed by explicit arguments. Helpers (prefix `l2_`):
`l2_blocks`, `l2_tail_sq`, `l2_tail_32`, `l2_rho`, `l2_sqrt_T`, `l2_axis_i/j`, `l2_off5`, `l2_off6`, `l2_four` (TL (4)),
`l2_rank`, `l2_idx`, `l2_M`, `l2_B`, `l2_fiber`, `l2_row`, `l2_line`, `l2_a`, `l2_on`.

### Statement check (before proving)

Checked before proving (20:59 UTC), against TL §2 and §5 (`contrib/lumen/two-lifts/PROOF.md`):

- **B1 is true as frozen.** `|coef w h j| = xc w h j` for `j ≥ 1` (same formula); `uU`/`u1U` are exactly the sum to
  4096 plus the tails `2/(π²h·4096)`, `4/(π²h·64)` (round 6's `tl_mass`, `tl_mom` with `K = 1/(π²h)`); `KU` is
  `2Y(Σ_{j≤64} j^{-3/2} + 1/4)` with `Σ_{j>64} j^{-3/2} ≤ 2/√64 = 1/4`, `Y = YR = YTL` (N1 `Ycoef_bounds` at
  `aTL < 1/2`); blocks: the tails beyond `t₀ = 4080` are `K/4081² ≤ K/4080²` plus
  `Σ_{b≥128} K/(17+32b)² ≤ K/(32·4081)`, and for `√j·x`: `K·4081^{-3/2} ≤ K·4080^{-3/2}` plus
  `Σ_{b≥128} K(17+32b)^{-3/2} ≤ (2K/32)/√4081` (telescoping as in round 6).
- **B2 is true as frozen.** Text: `ρ_T(r) ≤ 1/√r + √r/T` (`Lumen.rho_le`); `C` pays every `√r/T` (`r ≤ m`,
  `√m/T ≤ √m/(m/20−3) ≤ √M/T₀`: decreasing, `(s−S)(sS/20+3) ≥ 0`) and the axes' `1/√r` (`m ≤ |i|·r(i,0)`,
  `x₀ = w2`, `Y_0 = Y0TL`); the line `k(L,n)`, `k ≠ 0`: `r(kL,kn) = r/gcd(|k|,r)` (round 6 `rN_mul_int`), both
  signs give the factor 2; off the line and off the axes: `SmallOn` gives `r²(i²+j²) ≥ m`, so
  `1/√r ≤ M^{-1/4}(√|i|+√|j|)`, and rank three at diameter 32 (round 6 `rank_three`, `gcd_shift`, `three_alpha`)
  in the blocks `{1 ≤ |j| ≤ 16}`, `±[17+32b, 48+32b]` gives (5); (6) from `m | r(L,n)·r(i,j)·(Lj − in)` and
  `Lj − in ≠ 0` off a primitive line. Degenerate instances: `D2 = 0` → (5) only; no small vector → any primitive
  line works (hypothesis `hsm` then vacuous and the bound still holds); the axes are never small.
