# F12S `conj12s`: audit of the first discharges (`propV`, `c12_70`, `Remaining`)

Written 2026-12-20, 03:24–03:33 UTC (times from `date -u`), by an independent auditor working alone. I wrote none of
the audited files. I edited nothing in `F12S/conj12s/` except this report. Evidence is in `F12S/conj12s-audit2/`;
the rebuild is in `eventeo:~/research/f12s-audit2/`. The base package's audit (`AUDIT.md`, CLEAN WITH REMARKS) was
not redone.

## 0. Verdict

**CLEAN.** `F12S.conj12_of_remaining : F12S.Remaining → Niceness.conj12` uses only `propext`, `Classical.choice`
and `Quot.sound`. Each discharged theorem's type is *Expr-equal* to its field of `Inputs`, and each of the 17 fields
of `Remaining` is Expr-equal to the field of the same name in `Inputs`. Expr-equal here means `==` on the elaborated
terms, not just definitional equality. I found no defect. The remarks in §8 are about scope and cosmetics.

Printed types (my `Audit2.lean`, output in `audit2.out`):

```
F12S.propV_holds : ∀ (b n : ℕ), 2 ≤ b → 5 ∣ b - 1 ∨ (b - 1) % 4 = 2 → ¬Niceness.Nice b n
F12S.C70.c12_70_holds : ∀ (m x Q : ℕ) (A τ : ℤ), 16000000 < m → F12S.Adm m → 1 ≤ x → x < m →
  F12S.Rel m x (F12S.gN m x) Q A τ → (F12S.gN m x, Q, τ.natAbs) ∈ F12S.ResidT → ¬F12S.Exc70 (F12S.gN m x) m →
  ¬F12S.Long (m + 1) x
F12S.Remaining.toInputs : F12S.Remaining → F12S.Inputs
F12S.conj12_of_remaining : F12S.Remaining → Niceness.conj12
```

(The second type's line breaks are joined.)

## 1. Rebuild, axioms and scan

**Directory.** `eventeo:~/research/f12s-audit2/` is new, made like `~/research/f12s-audit/`:
- the same `.lake/packages` links;
- the same `leanpath.txt`, with the prebuilt niceness package left out;
- `lean-toolchain` v4.36.0;
- no `lake update`, no cache get, no Mathlib build.

**Sources.**
- The package came from the ivory source of record by rsync into `src/`. The sha256 of all 26 `.lean`/`.sh`/
  `SHA256SUMS` files is identical on both sides (`ivory-source.sha256` = `eventeo-checkout.sha256`).
- Dan's `Basic`, `Machine` and `Statements` came from the dan-1130 copy, and I compiled them myself.

**Build.** `audit2-build.sh`, log `build.log`. One file at a time,
`flock ~/research/pr-lean.lock nice -n 10 timeout 900 lean -o …`, 03:26:45–03:29:54 UTC. Every file exited 0, in
this order:
- Dan ×3;
- `Nine`, `Wall`, `Scaled`, `Translate`, `Integral`, `Small`;
- `Defs`, `Inputs`, `Units`, `NonUnits`, `Assembly`, `Endpoints`, `Probe`, `Main`;
- `PropV`, `C70/Bridge`, `C70/Shapes`, `C70/Final`, `C70/ProbeC70`, `Remaining`, `CheckV`, `CheckC70`.

There are 0 occurrences of "declaration uses 'sorry'". The only warnings are unused variables in fixed statements.

**autoImplicit.** `lakefile.toml` sets `autoImplicit = false`, but the build scripts use plain `lean`, where it is on.
So I re-elaborated the six new package files with `-DautoImplicit=false` (`audit2-check.sh`, `check.log`). All
exited 0.

**Axioms** (`audit2.out`). Each of the following has exactly `[propext, Classical.choice, Quot.sound]`:
- `propV_holds` (both names), `c12_70_holds`, `Remaining.toInputs`, `conj12_of_remaining`;
- `not_long_of_window`, `badic_digit`, `row3`, `row9`, `row4`;
- `placed`, `translate8`, `shortTranslate8`.

**Scan** (`scan.out`). Every new file was scanned: `PropV`, `Remaining`, `C70/*`, `Lumen/*`, `CheckC70`, `CheckV`
and `build-c70.sh`. There is no `sorry`, `admit`, `axiom` declaration, `native_decide`, `opaque`,
`implemented_by`, `unsafe`, `extern`, `elab`, `macro`, `syntax`, `run_cmd`, `initialize`, `instance`, `notation`,
`attribute` or `local`. The hits are all harmless:
- `#print axioms` lines in the Lumen files and in `CheckC70`;
- `set_option maxHeartbeats` in five Lumen files (allowed);
- the word "partial" inside a doc comment (`Remaining.lean:25`);
- `#eval` in `CheckV` and `#guard`/`#eval` in `ProbeC70`. These are not imported by `Remaining`, and the axiom
  check of the chain is unaffected;
- kernel `decide` in small facts.

## 2. The copies

All three hash sources agree (`copies.out`):
- each `Lumen/*.lean` equals, by sha256, the file of the same name in the working copy
  `~/projects/niceness-conjectures/contrib/lumen/` (HEAD `1157ebdb`, 0 modified files under `contrib/lumen`);
- they equal `F12S/sketch/contrib.sha256`, `Lumen/SHA256SUMS`, and the hashes referee A of PR 104 compiled
  (`contrib-checks/pr104/A/lean-sha256.txt`).

| file | source directory |
|---|---|
| `Nine` | `heavy-nine` |
| `Wall` | `two-pair` |
| `Scaled` | `six-classes` |
| `Translate` | `nine-translates` |
| `Integral` | `three-residuals` |
| `Small` | `three-residuals` |

There is a second `Translate.lean`, in `spaced-lifts`, with a different hash. It is not the one used. The
contributor's `reproduce.sh` also compiles `nine-translates`.

**Engines as compiled** (`#check`, `audit2.out`):
- **`placed`** is NOTES §2's (2) with G = `g` and h = `t`. gcd(2h, H) = 1 enters as the Bézout witness
  `2tz = 1 + Hw`. Its conclusion `∃ i j, a ≤ i ∧ i < j ∧ 500(j−a) < 49m ∧ digit i = digit j` is (1) exactly.
- **`translate8`** and **`shortTranslate8`** are NOTES §3. Their conclusion is `12(l+2R−a) < m` with labels equal at
  l and l + 2R. `translate8` lacks §3's H ≤ 449 and m > 16·10⁶; fewer hypotheses make it stronger.

These are word for word the statements referee A lists (CHECK-A §1).

**The label.**
- `Wall.digit m X k = ((m+1)·X·(m²k(k−1)+2mk+2) / (2m³)) % (m+1)`, using Euclidean `/` and `%`.
- `HeavyNine.Z` is the same expression; `Z_eq_lab` proves it by `ring`.

## 3. `Remaining.lean`

**The script** (`remaining_compare.py` → `.out`) strips comments and compares the source:
- the 17 fields equal `Inputs` token for token;
- they are in the same order, and only `propV` and `c12_70` are dropped;
- in `toInputs` the 17 kept fields are the bare projections `R.<f>`;
- `propV := propV_holds` and `c12_70 := C70.c12_70_holds`, with no lambda and no adapter.

**Lean's own check.** As a second check, independent of the source text, `Audit2.lean` runs a MetaM `#eval`. It
compares every field type of `Remaining` with the corresponding field type of `Inputs`, and the types of
`propV_holds` and `c12_70_holds` with the types of the fields they replace. The comparison is by `Expr ==`, so the
types must be syntactically equal, not just unfold to the same thing. Result: all true (`ALL-EXPR-EQUAL: true`).

## 4. The bridge (`Bridge.lean`) as mathematics

- **`lab` and `Window`.**
  - `lab` = `Wall.digit` = ⌊b·F(k)/m⌋ mod b, which is Z(k) of XII16 §1, for every integer k.
  - `Window m X` is `∀ a, ∃ i j, a ≤ i < j, 500(j − a) < 49m, Z(i) = Z(j)`. That is (1) of NOTES §1 literally, since
    j < a + 49m/500 ⟺ 500(j − a) < 49m.
- **Low end.**
  - `LowOK`'s z satisfies b^v ∣ z·m³ + x³, so z is the low v digits of −X/m³.
  - `dig_low_eq_lab` proves digit j = Z(−j−1), for j < v. That is the sign and the shift of XII5 Lemma 1(c) and
    XII16 [X5.1].
  - `lowOK_inj` uses only the cube half of the `Nodup` list. It gives Z injective on [−v, −1].
- **High end.**
  - `fracDig (m+1) X m³ j = ⌊b^j X/m³⌋ mod b` is digit j after the point of (x/m)³. `fracDig_eq_lab` proves it
    equals Z(j−1) for j ≥ 1.
  - `HighOK` lists cube positions z₃+1 … u−4 (`Ico (z₃+1) (u−3)`). So `highOK_inj` gives Z injective on [z₃, u−5],
    which is XII16 (E).
- **Constants.**
  - Low end: a = −v with v ≥ ⌈m/10⌉ gives 500j < 49m − 500v ≤ −m, so j ≤ −1.
  - High end: a = z₃ ≤ 2 gives j < 2 + 49m/500 ≤ u − 5, because ⌈49m/500⌉ + 7 ≤ ⌈m/10⌉ for every m ≥ 3,491. I
    checked that threshold in exact arithmetic (`side_conditions.out`), and here m > 16·10⁶.
  - K's convention case (E ≤ 7) is excluded by ⌈m/10⌉ > 7.
- **`not_long_of_window`** has the hypotheses m > 16·10⁶, 1 ≤ x < m and `Window m x³`. All of them are hypotheses
  of the field. Its conclusion is `¬ Long (m+1) x` for the package's own `Long`, which is `JGe … (bar m) ∨ KGe …
  (bar m)`. It assumes nothing the window statement does not give.
- **B6's unused `z < b^v`.** This does not point to a mis-statement. Digits below v depend only on z mod b^(j+1),
  and the divisibility already fixes that. So the hypothesis is redundant: dropping it would make B6 stronger. At
  its one use, `LowOK` supplies it. The unused `0 < m` in `rho_pow` and `rho_neg` is the same kind of thing.

## 5. The shapes (`Shapes.lean`)

**Hypotheses.** `row3`, `row9` and `row4` take only the field's hypotheses, plus:
- g = 3, 9 or 4;
- the relation with e = ±1, which `resid_rows` unpacks from `Rel` and `ResidT`;
- the negation of exactly their row of `Exc70`: `¬IsGP 3 m`, `¬IsGP 9 m`, `¬(IsGP 4 m ∨ IsGP 8 m ∨ IsPow2 m)`.

`Final.lean` derives each of these from `¬Exc70 g m` by `Or.inl`/`Or.inr`.

**Derived facts.** Every derived fact is PROVED, not assumed:
- m odd (rows 3 and 9);
- 3 ∣ x and 9 ∤ m;
- 27 ∤ m (by `HeavyNine.ninths`);
- 3 ∤ m (row 4);
- U prime to 30.

**Degenerate cases.**
- U ≥ 2 follows from m > 16·10⁶, so m/U = 1 cannot occur.
- U prime gives the exception.
- In row 4 with j ≥ 2:
  - U = 1 gives `IsPow2`;
  - U ∈ 2…6 is excluded by coprimality to 30;
  - U = 0 is excluded.
- For j ∈ {0, 1}, U prime gives `IsGP 4` or `IsGP 8`.

Nothing between "3P" and "composite" is lost.

**Spot checks by hand.**
- `row3`, at the corner of its proof: 500·(2,310 + 150·7) = 1,680,000 < 147·7·2,310 = 2,376,990. The bound H ≥ 2,310
  holds because 2,309² = 5,331,481 < 5,333,334 ≤ U.
- `row4_big`: 500·(450 + 156) = 303,000 < 784·450 = 352,800.
- All hypotheses of `placed` hold at the three smallest admissible m of each placed row, with the actual least-prime
  split (`side_conditions.py`). For example, row 3 at m = 16,000,017 has D = 11 and H = 484,849.

## 6. `PropV.lean`

- **Statement.** It is token for token the field: `∀ b n, 2 ≤ b → (5 ∣ b - 1 ∨ (b - 1) % 4 = 2) → ¬ Nice b n`. It
  is also Expr-equal to it (§3).
- **`Nice`.** `Nice` resolves to `Niceness.Nice`, which is Dan's. There is no `def Nice` anywhere in the package.
- **The proof** follows XII14 §5:
  - (i) lengths 2ℓ−1…2ℓ and 3ℓ−2…3ℓ give b ∈ [5ℓ−3, 5ℓ], so 5 ∤ b−1;
  - n = 0 is handled, because its word is empty and b ≥ 2;
  - (ii) the digit sum mod b−1, reduced mod 2: n²+n³ = n·n(n+1) is even, while S = 8k²+10k+3 is odd for b − 1 = 4k+2.
- **The copied lemmas.** The five lemmas said to be copied (`len_sq_ge`, `len_sq_le`, `len_cu_ge`, `len_cu_le`,
  `nice_len`) are identical, after stripping comments and whitespace, to `F12/conj12p/F12/Digits.lean`
  (`copied_lemmas.out`).

## 7. The probes (`ProbeC70.lean`)

All guards pass (exit 0), and the `#eval` prints 708. They test the bridge lemmas on data at m = 30, 49, 96, 127,
200, 342:
- B1–B5 and B7 against direct evaluation;
- B6 generically, for small b, Q, R and v;
- B8/B9 label distinctness on the 838 rows of `endsSmall`. 708 of those rows have `HighOK`, so the high guard is not
  vacuous.

They establish that the Lean definitions agree with independent evaluation through the twins of `Probe.lean`. They
add nothing to the proof: every lemma they test is proved. They do not test `Window` or the shapes, and none of the
probe bases is in the range m > 16·10⁶.

## 8. Remarks

1. `c12_70_holds` proves the field, which is C12.70's local statement in its ends form. As the field doc says, the
   engines and now the bridge and shapes are in Lean. Nothing of §5 of NOTES (the synthesis) is in this discharge.
2. The build scripts compile with plain `lean`, so the lakefile's `autoImplicit = false` is not applied. I
   re-elaborated with it off: no change.
3. Each Lumen copy carries its contributor's header naming a model. Byte identity requires keeping it. No file of
   ours names one.

## 9. Not checked

- The 17 remaining fields' content. They are hypotheses.
- The written proofs of NOTES §§2–3 beyond their Lean statements (Lean proves them).
- `Probe.lean`'s twins: audited earlier and not redone.
- I did not compile `build-c70.sh` itself. I used my own script with the same commands.

Nothing of mine is running on eventeo or on ivory. `~/research/keep-up.*` was not touched. My directory
`eventeo:~/research/f12s-audit2/` stays for inspection.
