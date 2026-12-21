# PR 140 (`four-three`, issue 139): referee A

Working copy `~/projects/niceness-conjectures` at `d6fdf73`. Working files: `contrib-checks/pr140/A/` (`FIRST.md`,
`gen_cert.py`, `control.py`, `control2.py`, `CheckPR140.lean`, `build.sh`, `wrap.py`, the hash lists, and `eventeo/`,
a copy of the logs and my sources from eventeo `~/research/pr140-a/`). Everything was compiled and run on eventeo
between 05:22 and 05:34 UTC on 2026-12-21 (per `date -u` in the same calls).

## Verdict

**PROVED AS STATED (in Lean, assuming the six field types), with one qualification on what was compiled.**
`Lumen.FourThree.c12_38` compiles against our full package without changes to any contributed file. Applied to
the six projections of `R : F12S.Remaining10`, it has exactly the type of the field `c12_38`. Its axioms are
`[propext, Classical.choice, Quot.sound]`. Its cone contains no `c12_38` other than itself, no conclusion of PR 138,
no `c12_70_holds`, and no `smooth_big`.

**The qualification.** `FourThree.lean` imports `OddCert`. That file is not in the contribution: it is generated
by the contributed script `odd.py`. The rules forbid running that script. So I wrote my own generator
(`A/gen_cert.py`) from the package definitions, and it produced my own `OddCert.lean`. My file has the six theorems
`r1n … r5p` with the statements `FourThree` needs: `(t : ℤ) (ht : 9000 ≤ t) : ∃ w, Seven.hit (972 + 1944*t)
(x₀ + x₁*t) w`. The witnesses were found independently and differ from the one example in NOTES.md. The file's
sha256 is `12f9248f…`, not the contributor's `5aba2957…`. So what compiled is the contribution's ten files
plus my certificate for its six theorems. The contributor's own `OddCert.lean` was not compiled. This does not
weaken the result: the statements are the same, and any proof of them serves.

**Recordable statement.** For every j ≥ 14 and m = 4·3^j, no digit 0 ≤ x ≤ m of base m + 1 has an end of length
≥ ⌈m/10⌉ (`no_long`). Hence base 4·3^j + 1 has no nice two-run number (`NoTwoRun (4*3^j+1)`, exactly the field
`c12_38`). This is proved in Lean from the six fields `c12_64`, `c12_65b`, `c12_67`, `c12_68`, `c12_69` and
`c12_63i` of `Remaining10`, each taken exactly as typed there. The only other inputs are proved theorems of our
package: `Next.c12_0_holds`, `endpoints`, C12.65 (a) and the C70 bridge.

How this compares with the record:
- It states the same thing as recorded C12.38 (j ≥ 14), by a different route. The record (PR 52) used a written
  proof plus an end enumeration at j = 14 … 18. This route uses no computation that the kernel does not check.
- `no_long` is stronger than the field, since it bounds every end. The field is all that is claimed.

## The Lean compile (eventeo, `~/research/pr140-a/`)

**Set-up.**
- I made the directory like `~/research/f12s-int/`: I copied `lakefile.toml`, `lake-manifest.json`,
  `lean-toolchain` and `leanpath.txt`, and made `.lake/packages` links to the same targets.
- I copied the contents of `f12s-int/build/` into `build/`: 118 `.olean` files, built with status 0 at 18:40 UTC
  on 12-20, CheckAll 41/41.
- **Source hashes** (`A/src-eventeo.sha`, `A/src-ivory.sha`): all 118 `.lean` files of `f12s-int` are
  byte-identical to `F12S/conj12s/` on ivory. ivory has two extra check files, `int-tools/CheckInt8.lean` and
  `CheckInt9.lean`, which are not modules of the package.
- None of the eleven module names below exists in the package build, so nothing was overwritten.
- The contributed files went to eventeo as one tar stream, and their sha256 equals the working copy.
- The six `mixed-list` modules are byte-identical in the working copy and at the pinned commit `46339e4` of PR 138.

**How each file was compiled.** One file at a time, as `flock ~/research/pr-lean.lock systemd-run --user --scope
-p MemoryMax=7500M -p MemorySwapMax=0 nice -n 15 python3 -I wrap.py timeout 900 lean -o build/F.olean src/F.lean`.
Before each file I checked that at least 9 GB was available. I never ran `lake update`, `lake exe cache get` or
`lake build`.

| file | exit | wall | peak RSS |
|---|---|---|---|
| MixedCheck (138) | 0 | 7.6 s | 6.38 GiB |
| CubeRoots (138) | 0 | 11.4 s | 6.43 GiB |
| MixedClasses (138) | 0 | 12.1 s | 6.43 GiB |
| Rotation (138) | 0 | 15.3 s | 6.45 GiB |
| SixPairs (138) | 0 | 11.9 s | 6.42 GiB |
| Gaps (138) | 0 | 10.5 s | 6.43 GiB |
| Boundary | 0 | 12.5 s | 6.44 GiB |
| ShortStep | 0 | 14.5 s | 6.46 GiB |
| BoundaryGaps | 0 | 15.5 s | 6.44 GiB |
| OddCert (**mine**) | 0 | 67.0 s | 6.70 GiB |
| FourThree | 0 | 9.4 s | 6.41 GiB |
| CheckPR140 (mine) | 0 | 79.2 s | 6.46 GiB |

There are no warnings in any log. Failed attempts, all on my own files:
- **OddCert, attempt 1: exit 1.** The name `sq` was ambiguous between `_root_.sq` and `Lumen.Dyadic.sq`. I
  qualified it and regenerated; the witnesses are unchanged.
- **OddCert, attempt 2: abort.** "failed to create thread". My relaunch had inherited `ulimit -v 3000000` from the
  generator call, so I relaunched without it.
- **CheckPR140, attempt 1: exit 1.** Two syntax and name errors in my own check file, which I fixed.

**Scan.** I scanned all ten contributed files (and my two) for `#eval`, `run_cmd`, `IO`, `unsafe`, `initialize`,
`implemented_by`, `extern`, `elab`, `macro`, `syntax`, `native_decide`, `sorry`, `admit`, `axiom` and `opaque`.
- **The ten contributed files are clean**: no hits at all, not even `set_option`.
- There is no `decide +kernel`. Plain `decide` appears only in small facts, for example the case list `hcases`
  over `ElevenT ++ ResidT` in `Boundary.reduce`.
- My `OddCert` sets `maxHeartbeats 4000000`. My `CheckPR140` uses `#eval` for MetaM inspection only.

**Axioms, as printed by the files.** Every one is `[propext, Classical.choice, Quot.sound]`:
- the contributed declarations `Mixed.reduce`, `Mixed.collide`, `FourThree.affine`, `collide`, `repeats`, `cover`,
  `no_long` and `c12_38`;
- my `r1n … r5p` and `pr140_field_check`.

## THE FIELD CHECK: yes

`src/CheckPR140.lean` (copy in `A/`):

```lean
theorem pr140_field_check (R : F12S.Remaining10) : type_of% R.c12_38 :=
  Lumen.FourThree.c12_38 ⟨R.c12_64, R.c12_65b, R.c12_67, R.c12_68, R.c12_69, R.c12_63i⟩
```

- It compiles (exit 0), and `#print axioms` gives `[propext, Classical.choice, Quot.sound]`.
- **Syntactic comparison.** After opening one binder on each side, the `Expr`s are compared with `==`; no free
  variables are left over.
  - `Remaining10.c12_38` against `Lumen.FourThree.c12_38`: **equal**. The type is
    `∀ j, 14 ≤ j → NoTwoRun (4 * 3 ^ j + 1)`.
  - Each of the six fields of `Lumen.Dyadic.Given` against the `Remaining10` field of the same name: **equal**,
    six times.
  - `getStructureFields Given` is exactly `[c12_64, c12_65b, c12_67, c12_68, c12_69, c12_63i]`.

## The cone search

This follows `AUDIT-INT9.md` §4 (a). The closure runs over types, values (opaque values included), and inductive
types with their constructors.

- **Size.** The cone of `pr140_field_check` together with `Lumen.FourThree.c12_38` has 30,015 constants. The cone
  of `Lumen.FourThree.c12_38` alone has 30,002.
- **Name patterns.**
  - `c12_38`: only `Lumen.FourThree.c12_38` itself.
  - `c12_45`, `c12_46`, `c12_70_holds`, `smooth_big`, `Smooth`, `Inputs`, `sorryAx`: 0 hits each.
  - `MixedRow`, `OddGap`, `UpperRow`, `Sweep`: 0 hits each.
  - `Remaining`: only `Remaining10`, its `mk` and the six projections. These come from my own field-check term.
  - In the contribution's own cone, `Remaining8`, `Remaining9`, `Remaining10` and `Inputs` are all absent.
- **Hypothesis search** (in the cone of `Lumen.FourThree.c12_38`):
  - No constant takes the type of `Remaining10.c12_38`, `c12_46r` or `c12_45r` as a binder.
  - Only `Lumen.FourThree.c12_38` mentions the `c12_38` type, which is its own conclusion. Nothing mentions the
    other two types.
  - `Lean.ofReduceBool`, `Lean.trustCompiler` and `sorryAx` are absent.
  - **Positive control.** The same search on the field-check cone finds `F12S.Remaining10.mk`.
- **PR 138's conclusions are not used.**
  - The modules `MixedRow`, `OddGap`, `UpperRow` and `Sweep` were never compiled into this environment. The
    environment's module list contains none of them.
  - The `Lumen.Mixed` constants in the cone come from `MixedCheck` (`offsets`, `candidate`), `CubeRoots` (`roots`,
    `ternary`), `MixedClasses` (`nine_dvd`, `small_g`, `sign`, `bad_four`), `Rotation` (`failRange`, `noWrap`,
    `rotation`, `jump`, `pairGap`) and `Gaps` (`solveOdd`, `solveEven`).
  - From `SixPairs`, only the module is imported. The 10¹⁶ versions `Mixed.collide`, `locate` and `smallStep` are
    not in the cone.
- **Modules in the cone.** The non-library modules are our package's modules (Address, Labels, Windows, Wall,
  Pairs, Roots, DigitInputs, SevenCheck, F12S.Defs/Endpoints/Next.C0/C70.Bridge/PropV, the WeylTop and F12
  excerpts, and the C12.65 (a) chain). Added to them are the six modules of 138, `Boundary`, `ShortStep`,
  `BoundaryGaps`, my `OddCert` and `FourThree`.
- **`reproduce.sh`.** Nothing here depends on it or on its narrow rebuild. I did not run it, and the compile above
  is on the full package. Its F12S_PATH full-package mode was not run by the contributor either (NOTES). This
  report supplies that full-package build.

## Each of the six fields at its recorded strength and range

Inside Lean only the type can be used, and the six types are syntactically the recorded ones. Ranges at
m = 4·3^j:
- **`c12_64`, `c12_65b`** (units; via `unit_not_long`): m ≥ 4·3^14 = 19,131,876 ≥ 16,000,000.
- **`c12_67`, `c12_68`, `c12_69`** (non-units, in `from_table`): only when m < 10⁹, that is j ≤ 17
  (4·3^17 = 516,560,652; 4·3^18 = 1,549,681,956).
- **`c12_63i`**: when m ≥ 10⁹, that is j ≥ 18.
- **`Adm m`**: holds because 5 ∤ m and m ≡ 0 (mod 4). It is proved in `affine`.

No field is used outside its hypotheses. NOTES' remark that C12.65 (b)'s written support uses C12.62 is about
that field's own provenance. It is not an input here.

## How the exclusion is made uniform in j (read against the Lean)

1. **Reduction (`Boundary`, for all j ≥ 3 symbolically).**
   - `from_table` places a long non-unit in ElevenT, or in ResidT when m < 10⁹.
   - g = 3 is impossible, because 9 | m and 3 | x force 9 | g. g = 7 is impossible because 7 ∤ m. g = 8 is
     impossible because 8 ∤ 4·3^j.
   - (4,1,16) and (4,1,24) fail modulo 9, since cubes are 0 or ±1 mod 9 (`bad_four`).
   - (9,1,54) fails by parity. (9,3,27) fails because 81 | τ. (9,2,27) and (9,4,27) fail by parity.
   - What remains is (4,1,8) and (4,2,16), which give 2m | x³ − 8s, and (9,1,27) and (9,2,54), which give
     9m | 2x³ − 54s.
   - Cancellation (`roots`, `ternary`) then gives m/6 | x − 2s or x − 3s. With 0 < x < m this is
     x = (m/6)r + d, r ∈ {0, …, 6}, d ∈ {±2, ±3}: 24 digits in range.
   - I re-derived each step by hand. The kernel checks them all.
2. **The 18 digits with d = ±2, or with d = ±3 and r even (`repeats`).**
   - This is one lemma for every odd t with 108t ≥ 19,000,000, where m = 108t; here t = 9·3^(j−5).
   - The gap is m/18 or m/36, solved by `evenD`/`evenR` with `solveOdd`/`solveEven`.
   - Six positions k + 36n are placed by `locate` near m/(180|v|).
   - The step and jump bounds (`smallStep`: .19T to .21T; `jumpBound`: .76T) are linear and nonlinear inequalities
     in m, proved by linarith/nlinarith for all m ≥ 19,000,000. Five steps of at least .19T cannot fit in an
     interval of width .76T (`rotation`).
   - Uniformity is the lemma's generality: there is no table indexed by j.
3. **The 6 digits with d = ±3 and r odd (`OddCert`, here mine).**
   - Each address and label is affine in t, where m = 972 + 1944t. The whole-turn counts are polynomials of
     degree 4 (cube) and 2 (square).
   - `digit_cert`'s two inequalities become, after t = u + 9000, polynomials in u with nonnegative coefficients
     (and a positive constant for the strict one). `ring_nf; positivity` closes them for every u ≥ 0.
   - `cover` supplies t = (3^(j−5) − 1)/2 ≥ 9841.
   - So it is uniform in j by polynomial identities, for every t ≥ 9000, including t that are not of this form.

## What I recomputed (own code, eventeo, `nice -n 15`, each under 15 s)

- **`gen_cert.py` (my certificate).** For each (r, d, end) it searches cube positions l·(αt + β) and solves exactly
  for square addresses with the same label (by inverting x²/g mod m/g).
  - It keeps an affine (γt + δ) only if the labels agree at 21 values of t. These run from 9,000 to 10¹² + 3 and
    include t = 9841, 29524, 88573, 797161 and (3²⁰ − 1)/2, the values that occur for j = 14, 15, 16, 18 and 25.
  - It fits Z and the turn counts by exact Lagrange interpolation on t = 10000 … 10006, checks them at all the
    test points, and checks the coefficient signs of both inequalities in u.
  - All 24 inequalities pass. The Lean file then proves all of this for every t ≥ 9000.
  - Witnesses (k = cube position, a = square address), in the form high (k; a), low (k; a):
    - r1n: (12t − 1; t − 87), (−72t − 1; 133t − 1701).
    - r1p: (36t + 1; 121t + 511), (−48t + 1; 73t + 949).
    - r3n: (24t + 1; 27t − 201), (−24t; 9t − 176).
    - r3p: (24t − 1; 63t + 285), (−24t; 81t + 257).
    - r5n: (192t; 95t − 14161), (−108t − 1; 113t − 3946).
    - r5p: (180t; 47t + 12084), (−120t + 1; 173t + 5730).
- **`control.py`.**
  - **(a) Small model.** For m = 4·3^j with 3 ≤ j ≤ 11, I enumerated all x in (0, m) such that 2 | x and
    2m | x³ − 8s, or 3 | x and 9m | 2x³ − 54s. In every case they are exactly the 24 candidates (m/6)r + d: no
    extra solution, and no candidate missing.
  - **(b)** For j = 14 … 22: my certificate's witnesses at the true t, 108 end checks with exact labels, all equal
    and all inside the windows.
- **`control2.py`.** For j = 14 … 40, the 18 repeat digits and both ends (972 cases), I scanned every position p in
  [a − 300, a + 300], a = ⌊m/(180|d|³)⌋, for a cube pair at gap m/18 or m/36 inside the window. **All 972
  found a pair**, consistent with `repeats`.
- **Exact arithmetic by hand** (Lean also proves these):
  - `locate` needs 7m ≥ 21,800·4,860 (m ≥ 15,135,429) and 7m ≥ 21,600·4,860.
  - The jump bound needs m ≥ 75. At v = ±27, H = 36 it is tight: 4·27 = 3·36.
  - The window: t + g ≤ .0058m + m/18 < m/10.

## Not checked

- I did not run `odd.py`, `controls.py` or `reproduce.sh`, so the contributor's `OddCert.lean` (sha `5aba2957…`)
  was never compiled. If the record should rest on the contributor's own certificate rather than mine, that file
  must be generated by someone allowed to run the script, then compiled in the same way.
- I did not compute the true ends J and K, or the all-digit search at j = 14 (item 4, referee B).
- I did not re-audit our package modules in the cone (`Address.long`, the C70 bridge, `endpoints`, `c12_0_holds`,
  C12.65 (a)). I took them as built in `f12s-int` (CheckAll 41/41).

## Rule breaches of my own

- **Foreground waits.** Four poll calls used `sleep 30–90` inside `ssh eventeo …`, which is a foreground wait
  inside a tool call. The sleep ran on eventeo, not on ivory.
- **A text edit on ivory.** One edit of my own check file on ivory was done with `python3` (a string replacement,
  milliseconds). The Edit tool should have been used.
- **Otherwise none.** Nothing was written under `/tmp` on ivory. All computation and compiling ran on eventeo, one
  process at a time. Nothing of mine is left running there: the build PIDs 5068, 9663 and later ones have exited,
  checked with `ps`.
