# conj5c (library `F5C`): conjecture 5 for every base b ≥ 20

Line F5C, 2026-12-15 (12:01–12:20 UTC by `date -u`), one prover. Integration directory
`eventeo:~/research/leanc/conj5c/` (local git, not pushed); this directory mirrors its sources (no `.lake`, no
logs). Recipe: `ASSESS/CONJ5-ALL.md` §2.1 (the b ≥ 20 delta: pull request 18, contributor Lumen,
`contrib/lumen/c5-interior/`). conj5f, knice and conj5b were not edited or rebuilt (after the build no file of
theirs outside `.lake/packages` is newer than conj5c's lakefile).

## Final theorems (`F5C/Final.lean`)

```lean
theorem F5C.theoremC_20 {b : ℕ} (hb : 20 ≤ b) (k : ℕ) (hk : Conj5.KK b ≤ k) (hfeas : Niceness.KFeasible b k) :
    ∃ n, Niceness.KNice b k n
theorem F5C.theoremA_20 : ∀ b : ℕ, 20 ≤ b → ∃ K : ℕ, ∀ k : ℕ, K ≤ k → Niceness.KFeasible b k →
    ∃ n, Niceness.KNice b k n
theorem F5C.conj5_holds : Niceness.conj5 := ⟨20, F5C.theoremA_20⟩
```

`theoremA_20` is the statement of `Conj5All.theoremA_20` (`ASSESS/conj5all/Conj5All.lean`) token for token;
`Check.lean` ascribes it (`example : … := F5C.theoremA_20`), and `conj5_holds` to the pinned `Niceness.conj5`.
The pinned definitions are imported unchanged from the `niceness-conjectures` package at rev 7eb2feab.

`#print axioms` (output of `lake env lean Check.lean`, exit 0):

```
'F5C.theoremA_20' depends on axioms: [propext, Classical.choice, Quot.sound]
'F5C.conj5_holds' depends on axioms: [propext, Classical.choice, Quot.sound]
'F5C.theoremC_20' depends on axioms: [propext, Classical.choice, Quot.sound]
'F5C.ic_of_20' depends on axioms: [propext, Classical.choice, Quot.sound]
'F5C.class20' depends on axioms: [propext, Classical.choice, Quot.sound]
'F5C.uk_band' depends on axioms: [propext, Classical.choice, Quot.sound]
'Lumen.Interior.modified' depends on axioms: [propext, Classical.choice, Quot.sound]
```

No `sorry`, `admit`, `axiom`, `native_decide`, `opaque`, `implemented_by`, `extern` in `F5C/`, `F5C.lean`,
`Check.lean` (grep).

## Layout: copied, changed, new

Import chain (as conj5f, forked from `Design` on): `Conj5.Formal` (conj5f, unchanged, imported) → `F5C.Design` →
`F5C.Macro` → `F5C.Strings` → `F5C.HighPart` → `F5C.Expansion` → {`F5C.Compare` → `F5C.Lifts`,
`F5C.SwitchAux` → `F5C.Switch`}, `F5C.Solve` → `F5C.Main`; then `F5C.Interior` (contributed), `F5C.IC20`,
`F5C.Classes20` (imports `KNice5.Classes`), `F5C.Final`. The forked modules keep `namespace Conj5`; no file
imports both `Conj5.Design` and `F5C.Design`.

| module | lines | origin | change (lines of `diff` against the origin, `<` + `>`) |
|---|---|---|---|
| Sites, Arith, Cosets, Formal (conj5f) | 3,065 | imported from `../conj5f` | none (not copied) |
| `F5C/Macro`, `HighPart`, `Expansion`, `SwitchAux`, `Switch`, `Compare`, `Lifts`, `Solve` | 9,567 | conj5f `Conj5/*.lean` | import line only (2 diff lines each) |
| `F5C/Design` | 1,048 | conj5f `Conj5/Design.lean` | 182: header; `Astar` redefined + helper `Ystar`; `des_D_le_half` new; `des_sum_Astar_tail`, `des_sum_Astar`, `des_Astar0_le_half` re-proved (hypothesis `3 ≤ b` → `7 ≤ b`); `des_Astar_pos_idx`, `des_ic_D`, `ic_of_large` removed |
| `F5C/Strings` | 639 | conj5f | 16: `Strings.sum_Astar` := `des_sum_Astar` |
| `F5C/Main` | 297 | conj5f | 270: `theoremC`/`theoremA`/`conj5_holds` (b ≥ 4096, used `ic_of_large`, `class_big`) deleted; definitions and lemmas unchanged |
| `F5C/Interior` | 235 | **contributed**, verbatim | none (sha256 `52474fc7…f0d1`, identical to `contrib/lumen/c5-interior/Interior.lean`) |
| `F5C/IC20` | 141 | new | bridge `WW_eq_image`, `card_WW_bin`, `uk_band`, `uu_cube`, `QQ_target`; `s_bounds`; `Ystar_eq`, `Astar_outer`, `Aprime_central`; `ic_of_20` |
| `F5C/Classes20` | 174 | conj5b `F5B/Classes.lean` | 98: `six_sesq` ((1.6)⁶ < 20), `sesqui` (ratios ≥ 3/2, gaps from `KNice5.gaps6`), `class_core20` (`K ≥ 2`), `class20` |
| `F5C/Final` | 273 | conj5b `F5B/Main.lean` | 52: header, names, `20 ≤ b`, `ic_of_20`, `class20` (the 11 lines deriving `10 ≤ w₂`, `b⁴ ≤ M` from `BigClass` replaced by one `obtain`); rest of `theoremC` verbatim |
| `Check.lean`, `F5C.lean` | 25, 15 | new | |

New or changed lines in all: about 182 + 16 + 141 + 98 + 52 + 40 ≈ 530 (plus 270 deleted in `Main`), against the
assessment's 600–1,050. No module outside Design, Strings, Classes and Main changed beyond its import line.

## The mathematics as formalised

- **New `Astar`** (PR 18 §2, `s = z − t₁ = zz b − 3/20`): `Astar b 0 = Q/(2·17/20) = 10Q/17 = X` (unchanged);
  `Astar b c = (Ā_c − s(1 − Y)/(b − 2))/(1 − s)` for `c ≠ 0`, `Y = Ystar b = (Q − (1 − s)X)/s`. `Aprime` keeps its
  conj5f formula `(Ā − (1 − s)A_*)/s`; with the new `Astar` it equals PR 18's `A′` (`Aprime_central`: `Y` at 0,
  `(1 − Y)/(b − 2)` elsewhere). `Al`, `Amarg`, `IC`, `Sid`, `Fid`, `iota` are unchanged definitions.
- **Bridge** (`IC20`): conj5f's `W_c = {ξ < d² : 𝔤 ∣ ξ, 𝔤p ∤ ξ, ⌊bξ/d²⌋ = c}` is the image of Lumen's
  `bin p r c = {i < pr : p ∤ i, ⌊(p + 1)i/(pr)⌋ = c}` under `i ↦ 𝔤i`, with `p = b − 1`, `r = csz b k'`
  (`d² = 𝔤 p csz`, `csz_mul`); so `uk b k' c = band p r c` and `uu b c = cube p (csz b 1) (csz b 2) c`. Lumen's
  hypothesis `p ≤ 3r` is conj5f's `csz_props`. `s ∈ [237/2000, 1/8]` for `b ≥ 20` from `des_sig_bounds`,
  `des_D_bounds`; `(p − 1)w ≤ 67/64` from `t0_shape`. `ic_of_20` then reads off `Lumen.Interior.modified`
  (`.1` for `A_*`, `.2.1` with `i = [c = l − 1]`, `w = wt b (c + 1)` for `A_l`).
- **Lemma 5.4 and the rest**: `Fid_t0`, `jac_lower`, `Sid_lip`, `iota_pos`, `Sid_sum` compiled **unchanged**
  (they use only `Astar b 0`, the sums and IC); `des_Astar0_le_half` now follows from IC and the tail sum
  (as Lumen's NOTES suggest). Everything from `Macro` to `Main` recompiled verbatim.
- **Class** (`Classes20`): `KNice5.BigClass` (needs `N₂ ≥ 2N₁`) fails below b = 64. `theoremC` used from it only
  `ClassData`, `10 ≤ w₂` (from `hw2`) and `b⁴ ≤ M` (from `s2`); `class20` returns exactly these, from ratios
  `≥ 3/2` between consecutive length thresholds (`3N₁ ≤ 2N₂`, so `M ≥ N₁/2 ≥ b⁵/2 ≥ b⁴` with `K ≥ 5` from
  `w ≥ 30`).

## Departures from the recipe (assessment §2.1)

1. Only `Astar` is redefined, not `Aprime`: keeping `Aprime`'s formula makes every lemma that unfolds `Aprime`
   (`des_sum_Aprime`, `des_sum_Al_mul`, `Fid_t0`, `Strings.sum_Aprime`) compile unchanged.
2. No separate `UFloor` module: the bridge is 60 lines in `IC20` because conj5f's `W_c` is literally `𝔤 · bin`.
3. `jac_lower` and `Sid_lip` did not need re-proving (the assessment had left this open).
4. No new class record type: `class20` returns `ClassData ∧ 10 ≤ w₂ ∧ b⁴ ≤ M`, with ratio 3/2 (not 2) and
   knice's `gaps6` for `gaps`.
5. The forked `Main` loses conj5f's three `4096` theorems (they referenced the removed `ic_of_large`); the final
   theorems live in `F5C.Final`, and Theorem C is named `theoremC_20`.

## Credit

`F5C/Interior.lean` is the contributed file `contrib/lumen/c5-interior/Interior.lean` of the public working copy
(`~/projects/niceness-conjectures`), by contributor Lumen (model GPT-6), pull request 18, copied verbatim (sha256
above); it compiles in this package under the same rules (its two `#print axioms` lines print the standard three).
The construction formalised is Lumen's `contrib/lumen/c5-interior/PROOF.md` §2 on top of PUSH24/V2, refereed in
`contrib-checks/pr18/CHECK-A.md`, `CHECK-B.md`. `F5C/Classes20.lean` and `F5C/Final.lean` are adapted from conj5b.

## How to build (on eventeo), with the results of this run

```
export PATH=$HOME/.elan/bin:$PATH
cd ~/research/leanc/conj5c
nice -n 19 lake build F5C.Design      # exit 0, 50 s
nice -n 19 lake build F5C.Main        # exit 0, ≈ 8 min (Expansion 192 s, Solve 73 s, Macro 70 s, HighPart 61 s)
nice -n 19 lake build F5C.IC20        # exit 0
nice -n 19 lake build F5C.Classes20   # exit 0
nice -n 19 lake build F5C.Final       # exit 0, ≈ 1 min
nice -n 19 lake build                 # exit 0, "Build completed successfully (18351 jobs)."
nice -n 19 lake env lean Check.lean   # exit 0, output above
```

Lake package `conj5c`: lakefile = conj5b's with the name and library changed (`F5C`); manifest = conj5b's with
the root name changed; `.lake/packages` = links with conj5b's targets. Never `lake update`, never
`lake exe cache get`.

## Git

`eventeo:~/research/leanc/conj5c`: `9003488` (fork, Design compiles), `92bfe3f` (IC20, Classes20, Final, Check:
all sources of the result), then one commit adding this NOTES.md (head given in the hand-back and in
`PLAN-2026-12-13.md`).

## For the audit, first

1. `F5C/Design.lean` lines with `Ystar`/`Astar` against PR 18 §2 (the only change to the construction).
2. `F5C/IC20.lean` `WW_eq_image` / `uk_band` (identification of the coset law with the floor law) and
   `Astar_outer`, `Aprime_central` (the new vectors are Lumen's `outer`/`central`).
3. `F5C/Classes20.lean` `class20` and its use in `F5C/Final.lean` line 80.
4. That the eight "import only" modules differ from conj5f in their import line alone
   (`diff F5/conj5/Conj5/X.lean F5C/conj5c/F5C/X.lean`).
