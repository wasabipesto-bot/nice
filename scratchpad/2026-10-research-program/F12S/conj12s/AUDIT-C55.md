# F12S `conj12s`: audit of `c12_55_holds`, `c12_55n_holds`, `Remaining4`, `Remaining5` and the integration files

Written 2026-12-20, 04:21–04:52 UTC (times from `date -u`), by an independent auditor working alone. I wrote none of
the audited files. In `F12S/conj12s/` I edited nothing except this report. My evidence is in `F12S/conj12s-audit5/`,
and the rebuild is in `eventeo:~/research/f12s-audit5/`. I did not redo the earlier audits (`AUDIT.md`,
`AUDIT-DISCHARGE.md`, `AUDIT-NEXT.md`, `AUDIT-C0-C57.md`) or the statements audit (`F12S/AUDIT-STATEMENTS-C55.md`).

**Outside my scope.** The files under `F12S/C43/`, `F12S/Remaining6.lean`, `CheckC43.lean` and `CheckL0C.lean` are
other provers' work. `Remaining6.lean` and `CheckC43`/`CheckL0C` appeared during my audit. I did not audit them.

## 0. Verdict

**CLEAN WITH REMARKS.** None of the remarks is a defect in a Lean statement or proof. They concern doc comments and the
README (§6).

- `F12S.conj12_of_remaining5 : F12S.Remaining5 → Niceness.conj12` depends on exactly `propext`, `Classical.choice`
  and `Quot.sound`.
- There is no circularity:
  - `Remaining4` has no field `c12_55`;
  - `Remaining5` has no field `c12_55n`;
  - `c12_55_holds` never receives `In63`.
- Each discharged theorem has a type Expr-equal to its field:
  - `c12_55_holds`'s conclusion equals `Remaining3.c12_55` and `In63.c12_55`;
  - `c12_55n_holds` equals `In55.c12_55n` and `Remaining4.c12_55n`.

**What `c12_55_holds` is, in one sentence.** It is C12.55's statement, proved in Lean from C12.62 and C12.63 (i) (from
10⁹) in place of C12.54 (a), (b), with the other inputs as recorded (C12.43 L₀ + L′, C12.39, C12.45, the three
re-proofs recorded inside C12.55, the rows and cofactor theorems, Proposition V, [C12]). It is not a formalisation of
pull request 76's synthesis as written.

The printed types (`audit5.out`):

```
F12S.C55.c12_55_holds : F12S.Next.Rows → F12S.Next.In59 → F12S.C55.F62 → F12S.C55.F63i → F12S.C55.In55 →
  ∀ (m : ℕ), 9 * 10 ^ 12 ≤ m → F12S.NoTwoRun (m + 1)
F12S.C55.N.c12_55n_holds : ∀ (m x Q : ℕ) (A τ : ℤ), 9 * 10 ^ 12 ≤ m → 1 ≤ x → x < m → F12S.gN m x = 9 →
  F12S.Rel m x 9 Q A τ → (9, Q, τ.natAbs) ∈ F12S.ElevenT → 7 ≤ F12S.C55.m6 m → F12S.C55.m6 m ≤ 10560 →
  F12S.C55.Window20 (↑m) (↑x ^ 3)
F12S.Remaining4.toRemaining3 : F12S.Remaining4 → F12S.Remaining3
F12S.Remaining5.toRemaining4 : F12S.Remaining5 → F12S.Remaining4
F12S.conj12_of_remaining4 : F12S.Remaining4 → Niceness.conj12
F12S.conj12_of_remaining5 : F12S.Remaining5 → Niceness.conj12
```

**The 28 fields of `Remaining5`, in order:**
- c12_1, c12_9, c12_44, c12_15E, c12_16, c12_32, c12_34, c12_13, c12_37;
- c12_64, c12_65a, c12_65b, c12_67, c12_68, c12_69;
- c12_41, c12_58, c12_35, c12_40, c12_38, c12_46;
- c12_62, c12_63i;
- c12_43L0, c12_39, c12_45, c12_55f, c12_55s.

## 1. Rebuild, axioms and scan (task 1)

### The directory

I made `eventeo:~/research/f12s-audit5/` new, in the same way as `f12s-audit4`:
- `.lake` (package links, copied with `cp -a`), `leanpath.txt` and `lean-toolchain` v4.36.0 come from `f12s-audit4`;
- Dan's files come from `f12s-audit4/dan`. Their hashes are as recorded: `Basic` `eca15a04…`, `Statements`
  `4cea6a1a…`. I compiled them myself;
- `build/` was empty;
- there was no `lake update`, no cache get and no Mathlib build;
- I did not touch `keep-up.*`.

### The sources

The package came from the ivory source of record by rsync into `src/` at 04:21 UTC. All 75 `.lean`/`.sh`/
`SHA256SUMS`/lake files hash identically on both sides (`ivory-source.sha256` = `eventeo-checkout.sha256`).

At 04:49 I re-hashed the source of record (`ivory-source-end.sha256`).
- **None of the Lean files I audited had changed:** `C55/*`, `Remaining4`, `Remaining5`, `Lumen/*`, `SHA256SUMS`,
  `CheckC55`, `CheckC55n`.
- During the audit other provers changed `build-all.sh`, `CheckAll.lean` and `README.md` (C43 and `Remaining6` added)
  and added the out-of-scope files above.
- I audited the integration files as they stood at 04:21. Copies are in `conj12s-audit5/snapshot-0421/`, with sha256
  `878e8ebb…`, `a5a3938b…` and `e15429b5…`. These are the versions `build-all.log` belongs to.

### The build

The script is `audit5-build.sh` (log `build.log`). It compiles one file at a time with
`flock ~/research/pr-lean.lock nice -n 10 timeout 900 lean -o …`, in the `MODS` order of `build-all.sh` (which I
read but did not run), from 04:22 to 04:41 UTC.
- **All 59 files exit 0:** Dan ×3, Lumen ×10 (including `Hit`), and the 46 `F12S`/`Check`/`AxiomsY` files.
- There are 0 occurrences of "declaration uses 'sorry'".
- The source hashes printed per file equal those in `build-all.log`.

**Warnings in the new files.** All are unused-variable warnings, and all are harmless:
- `hm` in `window_of_window20` (`Defs:79`) and in `m6_one` (`Smooth:57`);
- `I` in `class_digit` (`Assembly:48`);
- `C55n` uses `_` for its 1 ≤ x and x < m.

An unused hypothesis makes the proved statement stronger.

**autoImplicit off.** `check.log` re-elaborates eleven files with `-DautoImplicit=false`; all exit 0:
- `Lumen/Hit`;
- `C55/Defs`, `Smooth`, `Table`, `Assembly`, `C55n`;
- `Remaining4`, `Remaining5`;
- `CheckC55`, `CheckC55n`, `CheckAll`.

**Axioms** (my own `Audit5.lean`, output `audit5.out`). Each of the following has exactly
`[propext, Classical.choice, Quot.sound]`:
- `c12_55_holds`, `c12_55n_holds`;
- `Remaining4.toRemaining3`, `Remaining5.toRemaining4`;
- `conj12_of_remaining4`, `conj12_of_remaining5`;
- `Lumen.RankHit.nine`.

### The scan

`scan.out` covers `C55/*`, `Remaining4`, `Remaining5`, `Lumen/Hit`, `CheckAll`, `CheckC55` and `CheckC55n`. I searched
for `sorry`, `admit`, `axiom`, `native_decide`, `opaque`, `implemented_by`, `unsafe`, `extern`, `elab`, `macro`,
`syntax`, `run_cmd` and `initialize`, and also for `instance`, `notation`, `attribute`, `local`, `partial`, `private`,
`set_option` and `decide`.

**None of the thirteen required words occurs.** The other hits are all harmless:
- **`set_option maxHeartbeats 1000000`** in `Hit.lean:9`. This is fine.
- **Kernel `decide`** is used only on closed facts:
  - `(9 : ℕ) = 3 ↔ False` and the like in `classes_of55`;
  - `0 ≤ 16`, `e² = 1` for e = ±1 and `a³ % 9` for a < 9 in `Hit.lean`.
- **`simp_all`** after `interval_cases` in `m6_ge7`, and in the ¬`Adm` branch.
- **The words "partial" and "Classical"** appear only in doc comments.

## 2. No circularity, nothing smuggled (task 2)

### By script

`struct_compare5.py` (`struct_compare5.out`, 162 OK, `ALL-OK`) strips comments and then compares token for token.
- **`Remaining4`** has 29 fields. They are `Remaining3`'s 24 minus `c12_55`, in order, then `In55`'s six. Each is
  token-identical to its source.
- **`Remaining5`** has 28 fields. They are `Remaining4`'s minus `c12_55n`, and each is token-identical.
- **`toRemaining3`** makes 24 assignments: 23 are `R.<f>`, and
  `c12_55 := c12_55_holds R.rows R.in59 R.c12_62 R.c12_63i R.in55`.
- **`Remaining4.rows`** (6) and **`Remaining4.in55`** (6) are bare projections.
- **`Remaining4.in59`** is bare projections except `c12_0`, `c12_56` and `c12_57`, which are the audited theorems
  `c12_0_holds`, `C56.c12_56_holds` and `C57.c12_57_holds`, as in `Remaining3.in59`.
- **`toRemaining4`** makes 29 assignments: 28 are `R.<f>`, and `c12_55n := F12S.C55.N.c12_55n_holds`.
- **`F62` and `F63i`** are token-identical to `In63.c12_62`/`c12_63i` and to `Remaining3.c12_62`/`c12_63i`.

### In Lean

`Audit5.lean` uses `==` on elaborated `Expr`s; it reports 82 OK, 0 FAIL and ends `AUDIT5-ALL: true`.
- The field lists are as above. Each field type of `Remaining4`/`Remaining5` is Expr-equal to its source.
- `F62` and `F63i` unfold to `In63`'s and `Remaining3`'s field types.
- The hypotheses of `c12_55_holds` are exactly `Rows`, `In59`, `F62`, `F63i`, `In55`. Its conclusion does not depend
  on them and is Expr-equal to the field.
- `Rows`, `In59` and `In55` have no field `c12_55`.
- The term of `toRemaining3` is `Remaining3.mk` applied to `Remaining4.<f> R` for every kept field, and to exactly
  `c12_55_holds (rows R) (in59 R) R.c12_62 R.c12_63i (in55 R)`.
- `toRemaining4` is the same with `c12_55n_holds`.
- `conj12_of_remaining5` is `conj12_of_remaining4 R.toRemaining4`, and `conj12_of_remaining4` is
  `conj12_of_remaining3 R.toRemaining3`.

**On "applied only to bare projections".** Two of the five arguments are bare projections (`R.c12_62`, `R.c12_63i`).
The other three are the structures `rows`, `in59` and `in55`. These are built from bare projections, plus the three
audited theorems in `in59`. None contains `c12_55`, and `In63` appears nowhere.

## 3. `Defs.lean` against the audited sketch, and the numbers (task 3)

### Token comparison

The sketch is `F12S/sketch/C55.lean`, sha256 `d71fce89…` as recorded. These are token-identical to the sketch, after
comments are stripped (`struct_compare5.out`):
- `m6`, `Window20`, `Pow3W`, `TabL`;
- the six fields of `In55`, and `F62`, `F63i`;
- the statements of `window_of_window20` and `seven_range`;
- the statements of `long_run`, `m6_one`, `m6_ge7`, `smooth_rows`, `gp_closed`, `tab_big`, `tab_small`, `class_digit`
  and `c12_55_holds`, now in `Smooth`, `Table` and `Assembly`.

The only text difference is the corrected doc comment of `c12_43L0`.

### Numbers against the record

- **`TabL`**, row by row against XII16 §6 (the table of Theorem L, l. 371–382) with Proposition L′ (l. 498–502). It
  agrees:
  - (3;1;9): 3P ∨ 3·2^e;
  - (4;1;8): 4P ∨ 8P ∨ 2^e. "(and then A is even)" is dropped, which is weaker;
  - (4;1;16): 4P;
  - (4;2;16): 4P ∨ 8P ∨ 2^e·H with e ≥ 4, H odd, **H ≤ 2,177** (L′; the table's 21,510);
  - (7;1;49): 7·2^e;
  - (8;1;64): no disjunct;
  - (9;1;27)/(9;3;27): 9·2^e ∨ 3^f·W with f ≥ 3, 3 ∤ W, **W ≤ 2,688** (unchanged by L′);
  - (9;1;54): 3^f·W, 3 ∤ W, (4 | W or (W odd, f ≥ 3)), **W ≤ 10,560 in both cases** (L′; the table's 15,973 for odd W);
  - (9;2;27): 9P ∨ 2^e·3^f·H with f ≥ 2, (e, f) ≠ (0, 2), gcd(H, 6) = 1, **H ≤ 2,688** (L′; the table's 16,046);
  - (9;2;54): 9P ∨ as (9;1;54), with **10,560** in both cases (L′; the table's 31,886 for odd W).

  As a literal reading, 9·2^e also lies in other rows' cells. The statements audit's finding 1 explains this; it is
  harmless, because `tab_small` assumes m₆ ≥ 2.
- **`c12_43L0`.** The threshold is `10200000000 ≤ m`, which is Theorem L₀'s "m ≥ 1.02·10¹⁰" (l. 398) and C12.43's
  "from 1.02·10¹⁰".
  - Its hypotheses are `Rel` with g = `gN m x` = gcd(m, x²), gcd(Q, A) = 1, and the class in `ElevenT`. These are L₀'s
    "g = gcd(x², m), gcd(Q, A) = 1", restricted to the eleven classes under `Adm`, which is a weakening.
- **`c12_39`:** i ≥ 58. This is EXPERIMENTS C12.39, "every i ≥ 58".
- **`c12_45`:** i, j ≥ 3 and 10¹⁶ ≤ 2^i·3^j. This is C12.45, "m ≥ 10¹⁶".
- **`c12_55n`:** m ≥ 9·10¹², the window `20·(j − a) < m` (m/20), and 7 ≤ m₆ ≤ 10,560. This is C12.55 ("the g = 9
  collision for 7 ≤ m₆ ≤ 10,560 with R ≥ 7,000·H"), pr76 A input 5 ("every window of length m/20"), and C Leaf 5.
- **`c12_55f`:** `Int.gcd 2 A = 1`, i.e. A odd. This is C12.47's "A odd" and §5.2's "A₀ odd". The bar is ¬`Long`, from
  9·10¹².
- **`c12_55s`:** i ≥ 41, in pair form. Neither run may have 10·length ≥ m together with gcd(m, digit²) = 7. This is
  pr76 A input 7 ("no run of length ≥ m/10 with a g = 7 digit") and C12.49's pair form.

My exact recomputation (`numbers.py` → `numbers.out`):
- 7·2⁴⁰ = 7,696,581,394,432 < 9·10¹² ≤ 7·2⁴¹ = 15,393,162,788,864;
- 9·7,000·10,560² = 7,025,356,800,000 < 9·10¹²;
- the size condition holds up to H = 11,952;
- √(9·10¹²) = 3·10⁶ exactly.

## 4. The assembly as mathematics (task 4)

### The tree against pr76 `CHECK-C.md` §1, leaf by leaf

- **Leaf 0** (5 | m or m ≡ 2 mod 4): `propV_holds`.
- **Reduction to a long digit:** `long_run`, from `c12_0`.
  - u + v = ⌈(m+1)/5⌉, so the longer run has 10·length > m and length ≥ ⌈m/10⌉;
  - its digit is long through `KGe`/`JGe`;
  - `endpoints` gives 1 ≤ x < m.
- **Leaf 1** (units): `c12_62`, applied to the long digit if gcd(x, m) = 1 (**deviation**: C12.54 (a) in the record).
- **Leaf 2** (classification): `c12_63i`, from m ≥ 10⁹ with `Adm` (**deviation**: C12.54 (b)).
- **Leaf 7** (g = 7 and m = 7·2^i): `c12_55s` on the longer run.
  - `seven_range` gives i ≥ 41. The joint is tight and correct: 7·2⁴⁰ < 9·10¹² ≤ 7·2⁴¹.
  - As in pr72 C Leaf 7, the field is applied to the run with 10·length > m, and the class is not needed.
- **Leaf 6** ((4;2;16)): `c12_55f`, with A odd from gcd(A, Q) = 1 at Q = 2 (`Int.gcd_comm`). It applies for every m₆.
- **Leaf 5** (g = 9, 7 ≤ m₆ ≤ 10,560): `c12_55n`, then `Window20` ⇒ `Window`, then `not_long_of_window`. The implication
  holds because 500(j − a) = 25·20(j − a) < 25m ≤ 49m.
- **Otherwise:** `c12_43L0` gives `TabL`.
  - **Leaf 3** (m₆ > 10,560): `tab_big` leaves only G·P, and `gp_closed` closes it.
  - **7 ≤ m₆ ≤ 10,560:** `m6_ge7` holds, because m₆ is prime to 2, 3 and 5 under `Adm`. Then `tab_small` leaves
    three cases:
    - g = 9, which contradicts the Leaf 5 split;
    - (4;2;16), which contradicts the Leaf 6 split;
    - (7;1;49) at 7·2^i, which contradicts the Leaf 7 split.

    This is pr72 C's "Leaves 5–7": G·P is impossible because P = m₆ ≤ 10,560 would give m ≤ 9·10,560 (`gp_m6`), and
    (3;1;9), (4;1;8), (4;1;16) need m₆ ≤ 1 or G·P.
- **Leaf 4** (m₆ = 1, m = 2^i·3^j): `smooth_rows`.

**Nothing else deviates.** Every branch either closes the base or refutes its case from hypotheses it holds. `absurd`
and `.elim` are used only on real contradictions: the ¬`Adm` split, `hF`, `h9`, `hpair`, and m₆ ≤ 1 against m₆ ≥ 2 or
> 10,560.

### The joints

Recomputed in `numbers.out`:
- **9·2^i.** 16·10⁶ < 9·2^i gives i ≥ 21 (`exp_gt`). Then i ≤ 57 uses `c12_40` (21 ≤ i ≤ 57) and i ≥ 58 uses `c12_39`.
  The joint is exact.
- **2^i·3^j with i, j ≥ 3.** Below 10¹⁶ it uses `c12_46` (16·10⁶ < m < 10¹⁶), and from 10¹⁶ `c12_45`. The joint is
  exact, and 10¹⁶ is not of this form.
- **The other rows.** Each is used from 16·10⁶, which is below 9·10¹²:
  - 3^j, j ≥ 16 (`c12_35`);
  - 4·3^j, j ≥ 14 (`c12_38`);
  - 2^i, i ≥ 24 (`c12_37`);
  - 3·2^i, i ≥ 23 (`c12_41`);
  - 2·3^j contradicts `Adm`.

  The least exponents above 1.6·10⁷ are exactly 16, 14, 24 and 23.
- **G·P.** P ≥ ⌈9·10¹²/G⌉ gives:
  - 3P: P ≥ 3·10¹² ≥ 3.7·10⁶ for `c12_16`, with `hypH_of_E` from `c12_15E` (P ≥ 631);
  - 4P: 2.25·10¹² ≥ 4·10⁶ (`c12_32`);
  - 8P: 1.125·10¹² ≥ 2·10⁶ (`c12_34`);
  - 9P: 10¹² ≥ 10⁶ (`c12_13`).

  All fit the recorded ranges.

### Which fields are used

Two independent tests agree.

1. **In Lean** (`audit5.out`). I collected every `F12S`/`Lumen` constant reachable from `c12_55_holds` (292 of them)
   and looked for projections in their values.
   - **`Rows`:** all six are used.
   - **`In59`:** `c12_0`, `c12_41`, `c12_35`, `c12_40`, `c12_38` and `c12_46` are used. `c12_56`, `c12_57` and
     `c12_58` are not, which is correct: the tree needs no C12.56/57/58 above 9·10¹².
   - **`In55`:** all six are used.
   - **`In63`:** nothing (it is not an argument).
   - All five hypotheses occur in the proof term, so `F62` and `F63i` are really used.
2. **Removal** (`removal/removal.sh`, `removal.log`, `removal-errors.out`). This ran in scratch copies on eventeo,
   never in the source of record. The control, with `Defs` unchanged, compiles through `Assembly`. Deleting each one
   of the six `In55` fields breaks the compile with "Invalid field":
   - `c12_39` at `Smooth:99`;
   - `c12_45` at `Smooth:103`;
   - `c12_43L0` at `Assembly:70`;
   - `c12_55f` at `Assembly:60`;
   - `c12_55n` at `Assembly:67`;
   - `c12_55s` at `Assembly:101`.

### No trick

- The conclusion of `c12_55_holds` is Expr-equal to the field.
- `NoTwoRun`, `Long`, `Rel`, `gN`, `ElevenT`, `Adm`, `IsGP`, `IsGPow2` and `IsPow2` are the audited definitions,
  unchanged.
- `m6` is (m / 2^{v₂}) / 3^{v₃(m/2^{v₂})}, which is XII16's m₆.
- No field is used outside its range: each use is at m ≥ 9·10¹² or at a row threshold that I checked above.

## 5. `C55n.lean` (task 5)

**The type.** `c12_55n_holds`'s type is Expr-equal to `In55.c12_55n` (§2). `CheckC55n`'s `example` also fills the
field with it.

**`Hit.lean`.** Its sha256 is `1253ecde2d20970d9f84b09335fb680bd7dc729498013c693042d461dc66f14d` in four places:
- the package copy;
- `Lumen/SHA256SUMS`;
- the working copy `~/projects/niceness-conjectures/contrib/lumen/divisor-ranks/Hit.lean`, at clone HEAD
  `f6eefa85` with a clean tree;
- `git show HEAD:`.

Its only commit is `5614ad5` (2026-12-18 10:47 UTC), before referee A of pr76 (13:01 UTC), so the referees read this
file.

**The statement of `nine` as compiled (`audit5.out`)** is identical, binder by binder, to the one printed in referee A's
`contrib-checks/pr76/A/AxCheck.lean` output:
- `classes m X A e`, e = ±1, X = 27y³;
- m = 9RH, 7 ≤ H, 6z = 1 + Hw, 7000·H ≤ R;
- 2 | R ∨ 3 | R, and 2 | R → ¬2 | X;
- conclusion: ∃ l, a ≤ l < l + 2R, 20(l + 2R − a) < m, and Z(l) = Z(l + 2R).

`Hit.lean` compiled here printed its own axioms: standard for `hit`, `collision` and `nine`.

**The use.** H = m₆ and R = 2^{v₂}·t with 3^{v₃} = 9t (`split55`).
- m = 9·R·H.
- gcd(H, 6) = 1 gives Bézout, i.e. 6u = 1 + H·(−v).
- R > 1 because 7000·H ≤ R and H ≥ 7.
- So 2 | R (if v₂ > 0) or 3 | R (t is a power of 3 that is not 1).
- R even ⇒ m even ⇒ x odd (`odd_X55`, from gcd = 9).
- `classes_of55` maps the five g = 9 triples of `ElevenT`, with τ = ±|τ|, onto the five disjuncts of `classes`, using
  `linear_combination` on X = x³ = 27y³.
- `Zr_eq_lab` turns `RankHit.Z` into `lab`.

**The size condition at the smallest m, for every admissible H.** `size55` is the bound the proof uses. If R < 7000·H,
then m = 9RH ≤ 9·7000·H·H ≤ 9·7000·10,560² = 7,025,356,800,000 < 9·10¹², which contradicts m ≥ 9·10¹².
- It needs only H ≤ 10,560, so it covers **every** admissible H, not only the largest.
- My check (`numbers.out`) found that no admissible H (7 ≤ H ≤ 10,560, gcd(H, 6) = 1) has 9·(7000H − 1)·H ≥ 9·10¹².
- min⌈M/(9H)⌉/(7000H) = 1.2813, as referee A found.

## 6. The integration files (task 6)

**`Lumen/SHA256SUMS`.** It has ten lines, and `sha256sum -c` gives 10 OK. All ten equal the working copy at HEAD
`f6eefa85` (`clone-lumen.sha256`), and the clone is clean:
- `Nine` ← `heavy-nine/`;
- `Wall` ← `two-pair/`;
- `Scaled`, `Short` ← `six-classes/`;
- `Translate`, `Large`, `Combine` ← `nine-translates/`;
- `Integral`, `Small` ← `three-residuals/`;
- `Hit` ← `divisor-ranks/`.

**`build-all.sh`, version of 04:21.** It compiles 56 files.
- These are every `.lean` file of the package then present except the 8 `F12S/C43/` files, which were outside the
  theorem and are named as such in the README.
- Dan's files and Mathlib come from `leanpath.txt`, which is not a recompile. My rebuild compiled Dan's three files as
  well.
- It stops on failure:
  - `break` with a non-zero status on the first non-zero exit (including timeout 124);
  - status 3 on the first "declaration uses 'sorry'";
  - status 4 unless exactly 16 of 16 axiom lines are the standard three. A line "does not depend on any axioms" would
    also count as a failure.
- The current version (`a7970d2e…`) adds C43 and `Remaining6` and expects 18 of 18. That is outside my scope, and I did
  not check it.

**`README.md`, version of 04:21** (`e15429b5…`). Its third sentence says: "it is NOT a Lean proof of conjecture 12. The
28 hypotheses are not proved in Lean here". Sentences that overstate, or that miss the brief's form:

1. **The first sentence does not itself say that this is not a Lean proof.** It says that conj12 "follows from the 28
   hypotheses … one per recorded result". That is true as a conditional; the disclaimer follows in the next sentence.
   The brief asks for it in the first sentence.
2. **"one per recorded result" is loose.** `c12_55f` and `c12_55s` (and `c12_55n` in `Remaining4`) are three re-proofs
   recorded only inside C12.55, with no record IDs of their own. The statements audit proposes C12.55a–c.
3. **The `c12_43L0` row says "written, checked three times".** The statements audit (finding 2) found that L₀ and L′ as
   statements were checked twice, with a third reading that tested them on data. `Defs.lean` was corrected
   accordingly, but the copies in `Remaining4.lean:100` and `Remaining5.lean:98` keep the old doc text, and the README
   copies it from there.
   - This is a doc comment only; the comment-stripped tokens agree.
   - The row is gone from the current README, because the field has since been discharged by another prover.
4. **No overstatement but a missing label.** The discharged-statements table says only that `c12_55_holds` "fills field
   `c12_55`". It does not carry the label of §0 (C12.55's statement by a different route). I suggest adding it.

The rest of that README is accurate:
- the field counts (19, 17, 27, 24, 29, 28);
- the file lists and line counts of the C55 files (113, 227, 105, 90, 156, 266);
- the build description;
- "Not yet audited: … C55 …", which was true at the time.

**The current README** (`690368d1…`) is about `Remaining6`, with 27 fields, and includes the unaudited C43 discharge.
- It keeps the disclaimer in the same place and lists C43 and `Remaining6` as not yet audited.
- Its new section "What a Lean proof … would still need" is labelled as the designer's assessment, not a result.
- I did not audit it beyond reading the diff.

## 7. Remarks (no defect)

1. **Doc comment of `c12_43L0`** in `Remaining4`/`Remaining5`: "checked three times" (§6 item 3).
2. **README** first sentence and "one per recorded result" (§6 items 1–2). The README should carry the plain label of
   `c12_55_holds` (§0).
3. **Unused-variable warnings** (§1): the proved lemmas are slightly stronger than stated.
4. **`c12_55_holds` takes all of `In59`** but uses only six of its nine fields: not `c12_56`, `c12_57` or `c12_58`
   (§4). In `Remaining4.in59` the first two are proved theorems and `c12_58` is a field that `Remaining4` keeps for
   the levels below 9·10¹². This is harmless.

## 8. What I did not check

- The truth of any field still in `Remaining5`.
- `Hit.lean`'s internal proof beyond its compile and statement.
- XII16's proofs; the table was compared as stated.
- The current (post-04:21) `build-all.sh`, `CheckAll.lean` and `README.md`.
- Everything under `F12S/C43/`, `Remaining6.lean`, `CheckC43.lean` and `CheckL0C.lean`.

Nothing of mine is running on eventeo or on ivory (`ps`, 04:49 UTC). The rebuild and the scratch copies stay in
`eventeo:~/research/f12s-audit5/`.
