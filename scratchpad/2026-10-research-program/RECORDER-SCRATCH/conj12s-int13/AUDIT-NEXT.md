# F12S `conj12s`: audit of the next level (`Remaining2`, `c12_59_holds`, `c12_63_holds`) and of `c12_56_holds`

Written 2026-12-20, 03:44–04:01 UTC (times from `date -u`), by an independent auditor working alone. I wrote none of
the audited files. In `F12S/conj12s/` I edited nothing except this report. My evidence is in `F12S/conj12s-audit3/`,
and the rebuild is in `eventeo:~/research/f12s-audit3/`. I did not redo the two earlier audits (`AUDIT.md`,
`AUDIT-DISCHARGE.md`) or the statements audit (`F12S/AUDIT-STATEMENTS-NEXT.md`). I checked the statements audit where
the brief asked me to, and I say below where I rely on it.

## 0. Verdict

**CLEAN.** `F12S.conj12_of_remaining2 : F12S.Remaining2 → Niceness.conj12` depends on exactly `propext`,
`Classical.choice` and `Quot.sound`. The proof is not circular: `Remaining2` has no field `c12_59` or `c12_63`. The type
of `c12_56_holds` is Expr-equal to the field `In59.c12_56`. All twelve new fields, and all six fields of `Rows`, are
used. I found no defect. The remarks in §7 are about scope and cosmetics.

Printed types (`audit3.out`):

```
F12S.Next.c12_59_holds : F12S.Next.Rows → F12S.Next.In59 → ∀ (m : ℕ), 16000000 < m → m < 9 * 10 ^ 12 →
  F12S.Adm m → (∀ x ≤ m, F12S.Long (m + 1) x → F12S.InClasses m x) → F12S.NoTwoRun (m + 1)
F12S.Next.c12_63_holds : F12S.Next.Rows → F12S.Next.In59 → F12S.Next.In63 → ∀ (m : ℕ), 10 ^ 9 ≤ m →
  F12S.NoTwoRun (m + 1)
F12S.Next.C56.c12_56_holds : ∀ (m x Q : ℕ) (A T : ℤ), 16000000 < m → ¬5 ∣ m → F12S.Next.Cond56 m → 1 ≤ x → x < m →
  F12S.gN m x = 9 → (Q, T.natAbs) ∈ F12S.Next.NineCls → ↑Q * ↑x ^ 3 = 9 * ↑m * A + T →
  F12S.Next.Window12 (↑m) (↑x ^ 3)
F12S.Remaining2.toRemaining : F12S.Remaining2 → F12S.Remaining
F12S.conj12_of_remaining2 : F12S.Remaining2 → Niceness.conj12
```

(The line breaks are joined differently from the output.)

## 1. Rebuild, axioms and scan

**Directory.** I made `eventeo:~/research/f12s-audit3/` new, in the same way as `f12s-audit2`:
- the same `.lake/packages` links and the same `leanpath.txt`;
- `lean-toolchain` v4.36.0;
- Dan's files copied from `f12s-audit2/dan` (`Statements` `4cea6a1a…`, `Basic` `eca15a04…`, the hashes recorded in
  `AUDIT.md`), and compiled by me;
- no `lake update`, no cache get, no Mathlib build. I did not touch `keep-up.*`.

**Sources.** The package came from the ivory source of record by rsync into `src/`. All 42 `.lean`/`.sh`/`SHA256SUMS`/
lakefile files hash identically on both sides (`ivory-source.sha256` = `eventeo-checkout.sha256`). At 03:59 UTC I
re-hashed the source of record. None of the files I audited had changed. Other provers had added files since:
`C0.lean` (changed), `C57/*`, `Remaining3.lean`, `Lumen/Short.lean`, `CheckC0`/`CheckC57`, `build-c57.sh`. None of
these is in my scope.

**Build.** I used `audit3-build.sh` (log `build.log`), compiling one file at a time with
`flock ~/research/pr-lean.lock nice -n 10 timeout 900 lean -o …`, from 03:45 to 03:50 UTC. All 33 files exited 0:
- Dan ×3;
- Lumen ×8, including `Large` and `Combine`;
- the 13 files of the audited base;
- `Next/Defs`, `Fields`, `Shapes59`, `Assembly59`, `Assembly63`, `Remaining2`, `Next/C56`;
- `CheckNext`, `CheckC56`.

There are 0 occurrences of "declaration uses 'sorry'". There are two warnings, both for unused variables:
- `hA` in `exc57_closed`. It is part of the frozen statement and is `clear`ed.
- `hm` in `window_of_window12`. This one is harmless: i < j and a ≤ i give 12 ≤ 12(j − a) < m.

**autoImplicit off.** `check.log` re-elaborates nine files with `-DautoImplicit=false`; all exit 0:
- `Next/Defs`, `Fields`, `Shapes59`, `Assembly59`, `Assembly63`;
- `Remaining2`, `Next/C56`;
- `Lumen/Large`, `Lumen/Combine`.

**Axioms** (my `Audit3.lean`, output in `audit3.out`). Each of the following has exactly
`[propext, Classical.choice, Quot.sound]`:
- `c12_59_holds`, `c12_63_holds`, `c12_56_holds`;
- `Remaining2.toRemaining`, `conj12_of_remaining2`, `Remaining2.rows`/`in59`/`in63`;
- `nine_three_empty`, `smooth23`, `exc57_closed`, `exc56_closed`, `class_digit_short`, `long_digit`;
- `nine_translates`.

**Scan** (`scan.out`) of every new file: `Next/*` (C0 excepted), `Remaining2`, `Lumen/Large`, `Lumen/Combine`,
`CheckNext`, `CheckC56`, `build-next.sh`. I searched for `sorry`, `admit`, `axiom`, `native_decide`, `opaque`,
`implemented_by`, `unsafe`, `extern`, `elab`, `macro`, `syntax`, `run_cmd`, `initialize`, `instance`, `notation`,
`attribute`, `local`, `partial` and `private`. None occurs as code. The hits are all harmless:
- the word "partial" inside a doc comment (`Remaining2.lean:24`);
- `set_option maxHeartbeats 2000000` in `Large.lean`;
- `#print axioms` in `Combine.lean`;
- kernel `decide` on small closed facts: `Odd 3`, primality of p < 7, membership in an 11-element list, and
  `2 ≤ 2`-style side conditions.

## 2. No circularity (audit focus 3)

**By script** (`struct_compare.py`, `struct_compare.out`; comments stripped, then compared token for token):
- `Remaining2` has 27 fields and no `c12_59` or `c12_63`.
- Its 15 kept fields are identical to `Remaining`'s, and its 12 new fields are identical to `In59`/`In63`.
- The 6 fields of `Rows` are identical to `Remaining`'s.
- `rows`, `in59` and `in63` assign only `R.<f>`.
- `toRemaining` assigns `R.<f>` to all 15 kept fields. It assigns exactly `c12_59_holds R.rows R.in59` and
  `c12_63_holds R.rows R.in59 R.in63` to the two discharged fields.

**In Lean** (the `#eval` in `Audit3.lean`, using `==` on elaborated `Expr`s):
- `Remaining2`'s field list is kept ++ In59 ++ In63, in order.
- Each of its 27 field types is Expr-equal to its source.
- Each `Rows` field is Expr-equal to `Remaining`'s field of the same name.
- The type of `c12_59_holds`, after its binders `Rows` and `In59`, is Expr-equal to `Remaining.c12_59`.
- The type of `c12_63_holds`, after `Rows`, `In59` and `In63`, is Expr-equal to `Remaining.c12_63`.
- The type of `c12_56_holds` is Expr-equal to `In59.c12_56`.
- The output ends `ALL-EXPR-EQUAL: true`.
- `#print` of `toRemaining`, `rows`, `in59` and `in63` shows bare projections. `conj12_of_remaining2` is
  `conj12_of_remaining (toRemaining R)`.

## 3. `Defs.lean` and `Fields.lean` against the audited sketch; the numerals

**Against the sketch.** `F12S/sketch/Next.lean` has sha256 `5346c11c…`, as recorded. By script, every definition and
structure is token-identical to it after stripping comments: `IsGPow2`, `Six`, `NineCls`, `Exc57`, `Cond56`,
`Window12`, `In59`, `In63` and `Rows`. The statements of all eleven assembly lemmas are also token-identical to the
sketch.

**The fields that carry ranges.** I checked each numeral myself against the `EXPERIMENTS.md` entry and against the
referees' recordable statement:

| field | Lean | record | verdict |
|---|---|---|---|
| `c12_58` | 22 ≤ i ≤ 43 | C12.58 title and Theorem: "7·2^i, 22 ≤ i ≤ 43" | same |
| `c12_40` | 21 ≤ i ≤ 57 | C12.40 title: "21 ≤ i ≤ 57" | same |
| `c12_46` | i, j ≥ 3, 16000000 < 2^i3^j < 10^16, both strict | C12.46 title: "16,000,000 < b − 1 < 10¹⁶" | same |
| `c12_55` | 9·10^12 ≤ m | C12.55: "b − 1 ≥ 9·10¹²" | same |
| `c12_62` | 10^9 ≤ m, 1 ≤ x < m, coprime | C12.62: "m ≥ 10⁹ … gcd(x, m) = 1" | same (1 ≤ x < m is forced) |
| `c12_63i` | 10^9 ≤ m, `Adm`, 1 ≤ x < m, g > 1, `Long` ⇒ class with gcd(A, Q) = 1 | C12.63 (i), the referees' statement | same; `ElevenT` (printed) is the record's list |
| `c12_57` | `Exc57` | C12.57 table and `pr80/CHECK-A.md` table | row by row identical (below) |
| `c12_56` | `Cond56`, ¬5 ∣ m, gN = 9, `NineCls`, `Window12` | C12.56 and `pr78/CHECK-A.md` | same, but four of the five classes (WEAKER, harmless, §4) |

`Exc57`, printed, has one disjunct per row of the record's table:
- (3,1,9): 3P or 3·2^i;
- (4,1,8) and (4,2,16): 4P, 8P, 2^i or 3·2^i;
- (4,1,16): 4P;
- (7,1,49): 7·2^i;
- (8,1,64): no disjunct, matching "none".

`c12_57`'s other hypotheses match the recordable statement:
- m > 16·10⁶, strict;
- 5 ∤ m and m ≢ 2 (mod 4), which together are `Adm`;
- 1 ≤ x < m;
- g = gcd(x², m);
- the six classes of `Six`;
- no gcd condition;
- the window 500(j − a) < 49m.

**`Cond56`** reads "9 | m ∧ m/9 not prime ∧ some prime p ≠ 2, 3 divides m/9". A prime factor p ∉ {2, 3} forces
m/9 > 1, so "not prime" is "composite" here. The complement within 9 | m is "m/9 prime or m/9 = 2^i3^j", which is
exactly the record's "Excluded: m = 9P and m/9 = 2^i·3^j".

**The other fields** are `c12_0`, `c12_41`, `c12_35` and `c12_38`. I checked the numerals of the last three against
the entry titles C12.41 (i ≥ 23), C12.35 (e ≥ 16) and C12.38 (j ≥ 14). For `c12_0` I accept the statements audit
(§2 there): it is [C12] with the first level's audited definitions `Lw`, `JGe`, `KGe` and `Nice`, and that audit
argues the a = m case and the absence of a b mod 5 condition explicitly. I did not re-derive [C12].

## 4. The assembly as mathematics

**It follows the record.** The case tree of `c12_59_holds` and `class_digit_short` is the reduction of
`pr76/CHECK-C.md` §2 and `pr80/CHECK-B.md` ("the derived sentence"), step by step:
1. [C12] gives u + v = ⌈b/5⌉, so max(u, v) ≥ ⌈m/10⌉. This is `long_digit`; omega proves it from
   `Lw`/`bar`/`cdiv`, and the ∃-forms of `JGe`/`KGe` move the end down to the bar.
2. The digits 0 and m are excluded by `endpoints`, which was audited earlier.
3. The hypothesis puts the long digit in the eleven classes. `eleven_split`, by `decide`, splits them into `Six`, 9 ×
   `NineCls` and (9,3,27).
4. Six classes: an exception shape goes to its row (`exc57_closed`); otherwise C12.57's window, through
   `not_long_of_window` (XII16 (E), audited earlier), makes the digit not long.
5. g = 9 forces 9 | m (gcd divides m):
   - under `Cond56`: the C12.56 window, then `window_of_window12`, then `not_long_of_window`;
   - otherwise `exc56_closed`: 9P goes to C12.13, and m/9 = 2^i3^j goes through `smooth23` to i = 0 (C12.35),
     i = 1 (not `Adm`), i = 2 (C12.38), k = 2 (C12.40) or i, k ≥ 3 (C12.46).

`c12_63_holds` is the synthesis at 10⁹ of `pr88/CHECK-C.md` §2 and C12.63 (ii):
- m ≥ 9·10¹²: `c12_55`.
- not `Adm`: Proposition V (`propV_holds`, discharged earlier).
- otherwise `c12_59_holds`, whose hypothesis is supplied as follows:
  - units: `c12_62`;
  - non-units: `g_gt_one`, then `c12_63i`, then `InClasses` (Q ≥ 1 read off `ElevenT`, gcd symmetry).

**The twelve shapes.** Each lemma's forced range lies inside its row's recorded range. I recomputed all of them in
exact integers (`shapes_hand.py`, `shapes_hand.out`):

| shape | forced range | recorded row |
|---|---|---|
| 3P | P ≥ 5,333,334 | C12.16 ≥ 3.7·10⁶; also ≥ 631 for `c12_15E` |
| 4P | P ≥ 4,000,001 | C12.32 ≥ 4·10⁶ |
| 8P | P ≥ 2,000,001 | C12.34 ≥ 2·10⁶ |
| 2^i | 24..43 | C12.37 ≥ 24 |
| 3·2^i | 23..41 | C12.41 ≥ 23 |
| 7·2^i | 22..40 | C12.58 22..43 |
| 9P | P ≥ 1,777,778 | C12.13 ≥ 10⁶ |
| 3^e | 16..27 | C12.35 ≥ 16 |
| 2·3^k | — | ≡ 2 mod 4, not `Adm` |
| 4·3^k | 14..25 | C12.38 ≥ 14 |
| 9·2^i | 21..39 | C12.40 21..57 |
| 2^i3^j, i, j ≥ 3 | 325 bases, the largest 8,916,100,448,256 | C12.46, below 10¹⁶ |

Two of them by hand:
- **7·2^i.** 7·2²¹ = 14,680,064 < 16·10⁶ < 7·2²² = 29,360,128, so i ≥ 22. 7·2⁴⁰ = 7,696,581,394,432 < 9·10¹² <
  7·2⁴¹, so i ≤ 40 ≤ 43. The Lean proof uses the same numerals: `exp_gt` with 7·2²¹ ≤ 16·10⁶, and `exp_le` with
  9·10¹² ≤ 7·2⁴¹.
- **9·2^i.** 9·2²⁰ = 9,437,184 < 16·10⁶ < 9·2²¹ = 18,874,368, so i ≥ 21. 9·2³⁹ = 4.95·10¹² < 9·10¹² ≤ 9·2⁴⁰ =
  9.90·10¹², so i ≤ 39 ≤ 57.

**Every field is used.** I tested this in two ways:
- **By removal.** `rmtest.sh` worked in scratch copies under `~/research/f12s-audit3/rm/<field>/` and never touched
  `src/`. For each of the 12 new fields and the 6 `Rows` fields, it deleted that one field from `Fields.lean` and
  recompiled `Fields`, `Shapes59`, `Assembly59` and `Assembly63`. `Fields` always compiled. In each of the 18 copies a
  later file then failed with `Invalid field <that field>` (`rmtest.log`, `rmtest-detail.out`):
  - `Assembly59`: `c12_0`, `c12_56`, `c12_57`;
  - `Shapes59`: `c12_41`, `c12_58`, `c12_35`, `c12_40`, `c12_38`, `c12_46` and all six `Rows` fields;
  - `Assembly63`: `c12_62`, `c12_63i`, `c12_55`.
- **In the proof term.** In the term of `conj12_of_remaining2`, followed transitively through `F12S.*` constants, all
  18 projections occur. All 27 projections of `Remaining2` are reachable as well.

**No trick.**
- **(9;3;27).** `nine_three_empty` takes the hypothesis `gN m x = 9`. From it, 3 | x; writing x = 3y and m = 9k gives
  τ = 81(y³ − kA), which cannot have |τ| = 27. The proof is correct and its hypotheses are honest.
  - It is used only in the (9,3,27) branch, where 9 | m is derived from g = 9. That is exactly the record: C12.56
    and `pr76/CHECK-C.md` §2 say "(3,27) is empty here, mod 81", with 9 | m.
  - The class is genuinely empty there. No non-empty recorded class is replaced by an empty one.
- **`c12_56`'s four classes.** The field drops (3,27), so it is WEAKER than the record and harmless.
- **No hypothesis is contradictory.** `c12_59_holds` takes `Rows` and `In59`, and the lemmas take only consistent
  numerical ranges. Every row lemma receives a base inside its range, and no lemma is closed by `absurd` except the
  two genuine impossibilities: `nine_three_empty`, and 2·3^k against `Adm`.

## 5. `C56.lean`

- **The type.** `c12_56_holds`'s type is Expr-equal to `In59.c12_56` (§2). `CheckC56`'s `{ I with c12_56 :=
  c12_56_holds }` also compiles.
- **The copies** (`copies.out`):
  - `Lumen/Large.lean` is `1d9fdcf7…` and `Lumen/Combine.lean` is `6e63989f…`. Both are identical to the working copy
    `~/projects/niceness-conjectures/contrib/lumen/nine-translates/` (HEAD `f6eefa85`, nothing modified there).
  - They are identical to `NOTES-C56.md`.
  - They are identical to the files referee A of PR 78 compiled (`eventeo:~/research/contrib-check-pr78-a/lean/src/`).
  - `Translate.lean` (`670c8902…`) also agrees.
- **The statement of `nine_translates`.** My printed type is text-identical to referee A's
  `pr78/A/lean/log_AxCheck.txt`, and it matches the signature described in `pr78/CHECK-A.md`. Its axioms are the
  standard three.
- **The divisor split against "Written application"** (`nine-translates/NOTES.md`). Put U = m/9 ≥ 1,777,778 and write
  U = 2^a3^b·H with 2, 3 ∤ H (`Nat.exists_eq_pow_mul_and_not_dvd` twice). Every case is proved; none is assumed:
  - **2^a3^b ≥ 2, so the {2,3}-part is > 1.** This covers U = 2^i3^j·U′ with U′ > 1, U′ prime or composite. Take
    D = 2^a3^b and H = U′.
    - H ≥ 7: the `Cond56` prime p ∤ 6 is coprime to D, so it divides H, and p ≠ 5 because 5 ∤ m.
    - `Coprime 6 H` holds by construction.
    - The certificate "2 | D or 3 | D" follows from a > 0 or b > 0.
    - `Coprime H D` holds because H is prime to 2 and 3.
    - Bézout gives both witnesses.
  - **2^a3^b = 1, so the {2,3}-part is 1.** Take D = minFac U and H = U/D.
    - H ≠ 1 because U is not prime. This is the only place where "composite" is used, as `pr78/CHECK-A.md` says.
    - D ≤ minFac H ≤ H, so D·H ≤ H². Since 1333² = 1,776,889 < U, this gives H ≥ 1334, and the H ≤ 1333 clause is
      discharged by `absurd`.
    - `Coprime 6 H` holds because H | U and U is prime to 6.
  - **U itself a power 2^i3^j, or U prime.** Both are outside `Cond56`, so they cannot reach `c12_56_holds`. In the
    assembly they go to `exc56_closed`.
- **The other premises of `nine_translates` are proved:**
  - `classes_of56`: x = 3y from gcd(m, x²) = 9, and e = ±1 from |T| ∈ {27, 54}. The four classes of `NineCls` are the
    first four disjuncts of `HeavyNine.classes`, printed.
  - `odd_X`: 2 | D gives 2 | m, and then 2 | x would give 2 | gcd = 9.
  - m = 9DH and m > 16·10⁶.
  - The labels are converted by `Z_eq_lab`, which was audited in the C70 bridge.
- The hypotheses 1 ≤ x < m are not used, so the proved theorem is stronger than the field.

## 6. What I did not check

- The truth of any recorded result. In particular I did not re-derive [C12] (`c12_0`); I accept the statements audit
  §2 for it.
- The mathematics inside the Lean proofs of `Large`, `Combine` and `Translate`. The compile carries them.
- `Next/C0.lean`, `C57/*`, `Remaining3.lean`, `Lumen/Short.lean`. These belong to other provers and arrived during my
  audit.

## 7. Remarks (no defect)

1. **Scope.** `c12_56_holds` is proved but is not yet wired into a hypothesis set: `Remaining2` still takes `c12_56` as
   a field. The theorem fills that field exactly, so a `Remaining3` without it would close by `{… c12_56 :=
   c12_56_holds}`.
2. **`Lumen/SHA256SUMS`** has no lines for `Large.lean` and `Combine.lean`. `NOTES-C56.md` says so too. The fix is
   cosmetic.
3. **Two unused-variable warnings** occur in fixed statements (§1).
4. **Clocks.** Timestamps in the eventeo logs are eventeo's `date -u`, which agreed with ivory's to within seconds.

Nothing of mine is running on eventeo or on ivory (checked with `ps` at 03:59 UTC). The scratch copies stay in
`~/research/f12s-audit3/rm/`.
