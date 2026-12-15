# conj5b (library `F5B`): conjecture 5 with the explicit threshold b₀ = 216

Line F5B, 2026-12-15, one runner. Integration directory `eventeo:~/research/leanc/conj5b/` (git, one commit
`22194c0`); this directory is its source mirror (no `.lake`, no logs). The audited packages `conj5f` and `knice`
(and everything else under `~/research/leanc/`) were not edited or rebuilt: `lake build --no-build Conj5.Main
KNice5.Classes` from conj5b reported "All targets up-to-date", and after the build no file of `conj5f`, `knice`,
`conj10`, `ladder`, `weyl-top`, `digitsum-crude` outside `.lake/packages` is newer than conj5b's lakefile.

## Final theorems (`F5B/Main.lean`)

```lean
theorem F5B.theoremC {b : ℕ} (hb : 216 ≤ b) (k : ℕ) (hk : Conj5.KK b ≤ k) (hfeas : Niceness.KFeasible b k) :
    ∃ n, Niceness.KNice b k n
theorem F5B.theoremA : ∀ b : ℕ, 216 ≤ b → ∃ K : ℕ, ∀ k : ℕ, K ≤ k → Niceness.KFeasible b k →
    ∃ n, Niceness.KNice b k n
theorem F5B.conj5_holds : Niceness.conj5 := ⟨216, F5B.theoremA⟩
```

These are the statements of `Conj5.theoremC`, `Conj5.theoremA`, `Conj5.conj5_holds` (the theorems with an
explicit threshold that `conj5f`'s `Check.lean` lists) with `216` in place of `4096`; `Check.lean` ascribes each
to its target statement written out in full (`example : … := …`), and also `ic_of_216 : 216 ≤ b → IC b` and
`class_big216` to the statements of `ic_of_large` and `class_big` with 216 in place of 4096.

`#print axioms` (output of `lake env lean Check.lean`, 2026-12-15):

```
'F5B.conj5_holds' depends on axioms: [propext, Classical.choice, Quot.sound]
'F5B.theoremA' depends on axioms: [propext, Classical.choice, Quot.sound]
'F5B.theoremC' depends on axioms: [propext, Classical.choice, Quot.sound]
'F5B.ic_of_216' depends on axioms: [propext, Classical.choice, Quot.sound]
'F5B.des_ic_D216' depends on axioms: [propext, Classical.choice, Quot.sound]
'F5B.class_big216' depends on axioms: [propext, Classical.choice, Quot.sound]
'F5B.class_core216' depends on axioms: [propext, Classical.choice, Quot.sound]
'F5B.doubles' depends on axioms: [propext, Classical.choice, Quot.sound]
'F5B.six_double' depends on axioms: [propext, Classical.choice, Quot.sound]
```

No `sorry`, `axiom`, `admit`, `native_decide` anywhere in the package.

## What was restated, what was reused

| new (F5B) | replaces | module | proof |
|---|---|---|---|
| `des_ic_D216` (D ∈ [0.1198, 0.1203]) | `Conj5.des_ic_D` (b ≥ 4096, D ∈ [0.1199, 0.1201]) | `IC` | old proof, one constant changed (σ ≤ 1/1700 instead of 1/30000) |
| `ic_of_216 : 216 ≤ b → IC b` | `Conj5.ic_of_large` | `IC` | old proof step for step, constants retuned (below); no step added |
| `six_double` ((2.2)⁶ < 216) | `KNice5.six_triple` ((3.3)⁶ < 4096) | `Classes` | old proof, constants changed |
| `doubles` (ratios ≥ 2) | `KNice5.triples` (ratios ≥ 3) | `Classes` | old proof with 2 for 3 (`8b² ≤ (b−1)³` for `27b² ≤ (b−1)³`) |
| `class_core216` (… ∧ `2N₁ ≤ N₂` ∧ …) | `KNice5.class_core_gen`/`class_core` (… ∧ `(4096 ≤ b → 3N₁ ≤ N₂)` ∧ …) | `Classes` | old proof verbatim except `tr := doubles …` and `tr.1` for `fun h => (tr h).1` |
| `class_big216` (same conclusion `BigClass`) | `KNice5.class_big` | `Classes` | old proof; `h2b : 2b ≤ M` now from `N₁ ≥ b^K ≥ b² ≥ 2b` and `M ≥ N₁` |
| `theoremC` | `Conj5.theoremC` | `Main` | **verbatim** (253 lines) except three tokens: `216 ≤ b`, `ic_of_216 hb`, `class_big216 hb` |
| `theoremA`, `conj5_holds` | `Conj5.theoremA`, `Conj5.conj5_holds` | `Main` | verbatim with 216 |

Nothing else in `conj5f` or `knice` carries 4096 on the path of `conj5_holds` (grep: the only other `4096` in
`Conj5/` is a `16³` numeral in `HighPart`; knice's `ParamsV`/`Arcs` carry 4096 but are not used by `Conj5.Main`).
Every other step of `theoremC` needs only `20 ≤ b` (it compiled unchanged).

## Numerical margins

**IC.** With exactly the input bounds the Lean chain uses (`uu_close`: |u_c − 1/b| ≤ 6/((b−1)(b−2));
`des_sig_bounds`, `des_D_bounds`; `t0_shape`: w ≤ 67/(64(b−1))), the worst case over all corners of
`(A_l)_c / (1/(2(b−2)))` was computed in exact rationals (`eventeo:~/research/f5b-num/ic.py`) for every
b ∈ [200, 4095]: no failure; minimum 1.0569 at b = 200, **1.1196 at b = 216** (c ≠ 0; c = 0 has ratio ≥ 15).
So the inequality is true on all of [216, 4095]; no threshold adjustment was needed.

The constants of the Lean chain (y = 1/(b−2), b ≥ 216): `1/b ≥ (107/108)y` (exact at 216),
`|u − 1/b| ≤ (6/215)y`, σ ≤ 1/1700, D ∈ [0.1198, 0.1203], Q ∈ [1.89y, 2.09y], A′_0 ≥ y, A′_c ≥ 0.555y
(needs 0.445·0.1198 = 0.05331 ≥ 1/108 + 9/215 = 0.05112: 4.3 % margin), then (A_l)_c ≥ 0.555y − (1/20)(67/64)y
= 0.50266y ≥ y/2 (**0.53 % margin, the tightest step, a fixed rational inequality, no dependence on b**).

**Class.** `six_double`: (22/10)⁶ = 113.38 < 216 (holds from b ≥ 114); `doubles` t3: 8b² ≤ (b−1)³ (b ≥ 11).

## How to build (on eventeo)

```
export PATH=$HOME/.elan/bin:$PATH
cd ~/research/leanc/conj5b
nice -n 10 lake build F5B.IC; nice -n 10 lake build F5B.Classes; nice -n 10 lake build F5B.Main   # 70 s, 50 s, 90 s
nice -n 10 lake build && lake env lean Check.lean
```

Lake package `conj5b`, requires the same packages as `conj5f` plus `conj5` by path `../conj5f`; the manifest is
`conj5f`'s with that entry added; `.lake/packages` is a directory of links (same targets as `conj5f`'s). Never
`lake update`, never `lake exe cache get`.

## Lines

`F5B/IC.lean` 106, `F5B/Classes.lean` 174, `F5B/Main.lean` 281 (of which 253 the verbatim copy of `theoremC`),
`Check.lean` 28: about 590 lines.
