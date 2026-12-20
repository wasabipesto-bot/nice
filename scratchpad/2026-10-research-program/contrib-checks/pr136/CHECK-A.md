# PR 136 (`seven-row`, issue 135): referee A

Working copy `~/projects/niceness-conjectures` at `2a800da`. Working files: `contrib-checks/pr136/A/`
(`FIRST.md`, `recount.py`, the hash lists, and `eventeo/`, a copy of the logs and scripts from eventeo
`~/research/pr136-a/`). Everything was compiled and run on eventeo between 17:42 and 17:46 UTC on 2026-12-20,
per `date -u` in the same calls.

## Verdict

**PROVED AS STATED (in Lean, assuming the six field types).** `Lumen.Seven.c12_58` compiles against our full
package without changes. Applied to the six projections of `R : F12S.Remaining9`, it has exactly the type of
the field `c12_58`. Its axioms are `[propext, Classical.choice, Quot.sound]`. Its cone contains none of
`c12_58` (other than itself), `c12_55s`, `c12_55f`, `In55` or `c12_70_holds`. It does not use the conclusion
of PR 134: the modules holding that conclusion are not in the environment at all.

**Recordable statement.** For every i with 22 ≤ i ≤ 43, base 7·2^i + 1 has no nice two-run number
(`NoTwoRun (7*2^i+1)`). This is proved in Lean from the six fields `c12_64`, `c12_65b`, `c12_67`, `c12_68`,
`c12_69` and `c12_63i` of `Remaining9`, each taken exactly as typed there. The only other inputs are
theorems of our package: C12.0 (`Next.c12_0_holds`), `endpoints` and the proved C12.65 (a). This is exactly
the field `c12_58`, so it is neither weaker nor stronger. The field does not need the old 0.092 bound, and
the bound is not claimed.

## The Lean compile (eventeo, `~/research/pr136-a/`)

**Set-up.**
- I made the directory like `~/research/f12s-int/`: I copied `lakefile.toml`, `lake-manifest.json`,
  `lean-toolchain` and `leanpath.txt`, and made `.lake/packages` links to the same targets.
- I copied the contents of `f12s-int/build/` (105 `.olean` files, built 16:53 UTC with status 0, CheckAll
  32/32) into `build/`.
- Source hashes: all 105 `.lean` files of `f12s-int` are byte-identical to `F12S/conj12s/` on ivory. ivory
  has one extra file, `int-tools/CheckInt8.lean`, a check file that is not one of the 105 modules.
- The contributed files went to eventeo as one tar stream. Their sha256 equals the working copy. For
  `Pairs`, `Roots` and `DigitInputs` it also equals the pinned commit `c43ff04` of PR 134.

**How each file was compiled.**
- One file at a time, as `flock ~/research/pr-lean.lock systemd-run --user --scope -p MemoryMax=7500M
  -p MemorySwapMax=0 nice -n 15 python3 -I wrap.py timeout 900 lean -o build/F.olean src/F.lean`.
- `/usr/bin/time` is not installed on eventeo, so `/usr/bin/time -v` was not available. Wall time and peak
  RSS come from my own stdlib wrapper (`wrap.py`: `getrusage(RUSAGE_CHILDREN).ru_maxrss`).
- I never ran `lake update`, `lake exe cache get` or `lake build`.

| file | exit | wall | peak RSS |
|---|---|---|---|
| Pairs (134) | 0 | 4.9 s | 6.39 GiB |
| Roots (134) | 0 | 5.2 s | 6.40 GiB |
| DigitInputs (134) | 0 | 6.7 s | 6.41 GiB |
| SevenCheck | 0 | 4.7 s | 6.39 GiB |
| **Ledger** | 0 | **8.1 s** | **6.52 GiB** |
| CoverSeven | 0 | 6.2 s | 6.44 GiB |
| SevenRow | 0 | 6.2 s | 6.42 GiB |
| CheckPR136 (mine) | 0 | 8.0 s | 6.45 GiB |

Notes on the compile:
- No warnings and no `sorry`.
- About 6.4 GiB of every peak is the mmapped Mathlib. The ledger's own cost is about 0.1 GiB and about 3 s
  above the baseline, well inside the 900-second limit.
- `decide +kernel` appears only in `Ledger.lean`: 44 times, once per `valid{i}{P,N}`, after the witnesses are
  supplied with `refine`. It decides the proposition `passes i s w t L`, which consists of integer congruences,
  bounds, literal digit equalities, and `∀ j ∈ List.range 15` of an implication.
- `maxHeartbeats 2000000` and `maxRecDepth 4096` are set in `Ledger.lean` only.

**Scan.** I scanned for `#eval`, `run_cmd`, `IO`, `unsafe`, `initialize`, `implemented_by`, `extern`, `elab`,
`macro`, `syntax`, `native_decide`, `sorry`, `admit`, `axiom` and `opaque`. All seven files are clean; the
only hits are `#print axioms`.

**Axioms, as printed by the files.**
- `Pairs`: `Blocked.short`.
- `DigitInputs`: `unit_not_long`, `from_table`, `long_digit`.
- `SevenCheck`: `short`.
- `CoverSeven`: `fours`, `sevens`.
- `SevenRow`: `by_list`, `no_long`, `c12_58`.

All of these are `[propext, Classical.choice, Quot.sound]`. `Ledger.all_valid` is `[propext]`.

**What the files prove.**
- `no_long I i`: for 22 ≤ i ≤ 43 and every x ≤ 7·2^i, ¬`Long (7·2^i+1) x`.
- `c12_58 I`: the field statement.

Both take `I : Lumen.Dyadic.Given`. `Given` is a structure with exactly six fields (checked in Lean).

## THE FIELD CHECK: yes

`src/CheckPR136.lean` (my own file; copy in `A/eventeo/src/`) contains:

```lean
theorem pr136_field_check (R : F12S.Remaining9) : type_of% R.c12_58 :=
  Lumen.Seven.c12_58 ⟨R.c12_64, R.c12_65b, R.c12_67, R.c12_68, R.c12_69, R.c12_63i⟩
```

- It compiles (exit 0), and `#print axioms pr136_field_check` gives `[propext, Classical.choice, Quot.sound]`.
- A `MetaM` comparison in the same file opens the first binder of each type and compares what is left
  with `==` (syntactic equality of `Expr`; no free variables are left over).
- The conclusion of `Lumen.Seven.c12_58` and the type of the field `F12S.Remaining9.c12_58` are syntactically
  equal (`true`).
- Each of the six fields of `Lumen.Dyadic.Given` is syntactically equal to the field of the same name in
  `Remaining9` (`true` six times).
- So no field is used beyond its recorded statement. Inside Lean, the type is all that can be used.

## The cone search

The same file computes the transitive closure of the constants reachable, through types and values, from
`pr136_field_check` and `Lumen.Seven.c12_58`. It has 29,874 constants. Results by pattern:
- `c12_58`: only `Lumen.Seven.c12_58` itself.
- `c12_55s`, `c12_55f`, `In55`, `c12_70_holds`, `Inputs`: 0 hits each.
- `Remaining`: `F12S.Remaining9` and its six projections `c12_64`, `c12_65b`, `c12_67`, `c12_68`, `c12_69`,
  `c12_63i`. These come from my own field-check term. The field `Remaining9.c12_58` is not in the cone.
- The axiom constants in the cone are `propext`, `Classical.choice` and `Quot.sound`.

**PR 134's conclusion is not used.**
- The `Lumen.Dyadic` constants in the cone are `Given` (with `mk` and its six fields), `cancel`, `sq`, `cu`,
  `sq_eq`, `unit_not_long`, `from_table`, `long_digit` and `long_digit_range`. All of them come from
  `Pairs`, `Roots` and `DigitInputs`.
- No module of PR 134's `DyadicRow`, `Six`, `Classes` or `Affine` exists in the environment: they were
  never compiled into `build/`, and a search of the environment's module names finds only Mathlib modules
  and our own `F12S.C43.ClassesA/B`.
- The non-library modules the cone draws from are our package's modules plus `Pairs`, `Roots`,
  `DigitInputs`, `SevenCheck`, `Ledger`, `CoverSeven` and `SevenRow`.

**`reproduce.sh`.** Nothing here depends on the contributor's `reproduce.sh` or its narrow rebuild. I did not
run it. The compile above is on the full package.

## The exhaustion, read against the Lean

**The cases.** A long digit x lies in 1 ≤ x < m (`long_digit_range`, from `endpoints`). Units are excluded by
`unit_not_long` (C12.64 + C12.65 (b), and the proved C12.65 (a)). A non-unit has g = gcd(m, x²) > 1.
`from_table` then gives `Rel` with (g, Q, |τ|) in `ElevenT`, or in `ResidT` (for m < 10⁹, i.e. i ≤ 27).
It uses C12.67 → C12.68 → C12.69 below 10⁹ and C12.63 (i) above.

**`restrict_g` and the decided list lemma in `by_list`.** `Address.long` gives g ≤ 10. Then 3 ∤ g (3 is
coprime to m), 8 ∤ g, and 4 ∤ x. A decided lemma over the list leaves exactly these cases:
- g = 7: (1, 49).
- g = 4: (1, 8), (2, 16), (1, 16) and (1, 24).

Each case is closed as follows:
- **(1, 16)** forces y³ even (x = 2y), so 4 ∣ x, a contradiction.
- **(1, 24)** would need x³ ≡ ±24 (mod 7); 24 ≡ 3 is not a cube mod 7 (`no_three`, interval cases).
- **(1, 8) and (2, 16)** give 2m ∣ x³ − 8s. `fours` cancels the odd cube mod 2^(i−2) (`Dyadic.cancel`), which
  gives x = j·2^(i−1) + 2s with 0 ≤ j ≤ 14. The ledger entry j is then applied.
- **(1, 49)**: 7 ∣ x and m ∣ x³ − 49s. `sevens` gives x ≡ w (mod 2^i) by odd cube cancellation and
  x ≡ w (mod 7), so x = w.

**Where the cover lemma is.** The cover lemma is `fours`/`sevens` together with the `∀ j ∈ List.range 15`
clause of `passes`. A missing digit is impossible: every j from 0 to 14 is decided by the kernel, as an
implication "0 < x < m ∧ 2m ∣ x³ − 8s → hit". A dummy `(0,0,0,0)` passes only if that antecedent is false.

**The record.** The field (C12.58 in `Remaining9`) is only `NoTwoRun` for 22 ≤ i ≤ 43. Nothing in it needs
the old certifier's 0.092 bound.

## Recount of the certificates (own code, eventeo, `nice -n 15`, about 1 s)

`A/recount.py` reads the definitions from the Lean sources: `Wall.digit` = `C70.lab`, `Pairs.sq`, and
`highHit`, `lowHit`, `test4` and `passes` of `SevenCheck`. It parses `Ledger.lean`. Output in
`A/eventeo/recount.out`.

- **Theorems.** 44 theorems (i = 22…43, s = ±1) and 44 `decide +kernel`.
- **Roots.** Each root w equals 7v, where v is computed independently by bitwise lifting of 2^i ∣ 7v³ − s.
  Each w is odd, satisfies 0 < w < m, and has 7m ∣ w³ − 49s.
- **Digits.** Per (i, s) there are 7 certified digits: the root plus exactly 6 lifts with 0 < x < m and
  2m ∣ x³ − 8s. That makes **308 digits; all 308 certificates satisfy `hit` exactly**, 616 end checks in
  all. No non-dummy row has a false antecedent, and no needed row is a dummy.
- **Collision types (high, low).** Square–square 132, cube–cube 128, cube/square 33, square/cube 15. This is
  the contributor's table.
- **Small-model brute force.** For m = 7·2^i, 4 ≤ i ≤ 17, I searched all of (0, m):
  - every even x with 2m ∣ x³ − 8s is one of the 15 lifts (6 of them in range for every i ≥ 15);
  - the x with 7 ∣ x and m ∣ x³ − 49s is the single 7v.

  This agrees with the cancellation argument that Lean proves for all i.

## Not checked

- I did not run `generate.py` or `reproduce.sh`. I read them; their soundness is irrelevant, because the
  kernel checks every certificate and the cover is proved.
- I did not compute the true ends J and K of the 308 digits (that is referee B's item 4).
- I did not re-audit our package modules that the cone uses (`Address.long`, `C70` bridge, `endpoints`,
  `c12_0_holds`, C12.65 (a)). I took them as built in `f12s-int` (CheckAll 32/32).

## Rule breaches of my own

None, with one deviation from the instructions: `/usr/bin/time -v` does not exist on eventeo, so I measured
time and memory with my own wrapper. I wrote nothing under `/tmp` on ivory. I computed nothing on ivory
beyond `sha256sum`. Nothing of mine is left running on eventeo (the build PID 37386 has exited; checked with
`ps`).
