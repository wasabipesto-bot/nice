# F12S `conj12s`: audit of `c12_0_holds`, `c12_57_holds` and `Remaining3`

Written 2026-12-20, 04:03–04:18 UTC (times from `date -u`), by an independent auditor working alone. I wrote none of
the audited files. In `F12S/conj12s/` I edited nothing except this report. My evidence is in `F12S/conj12s-audit4/`,
and the rebuild is in `eventeo:~/research/f12s-audit4/`. I did not redo the earlier audits (`AUDIT.md`,
`AUDIT-DISCHARGE.md`, `AUDIT-NEXT.md`) or the statements audit (`F12S/AUDIT-STATEMENTS-NEXT.md`).

## 0. Verdict

**CLEAN WITH REMARKS.** The remarks are about scope and the probes; none is a defect.

- `F12S.conj12_of_remaining3 : F12S.Remaining3 → Niceness.conj12` depends on exactly `propext`, `Classical.choice`
  and `Quot.sound`.
- Each of the three discharged theorems has a type that is Expr-equal to its field in `In59` and to its field in
  `Remaining2`: `c12_0_holds`, `C56.c12_56_holds` and `c12_57_holds`.
- `Remaining3` has 24 fields. In order, they are `Remaining2`'s fields minus `c12_0`, `c12_56` and `c12_57`. Each
  field is Expr-equal to `Remaining2`'s field of the same name.

The 24 fields:
- c12_1, c12_9, c12_44, c12_15E, c12_16;
- c12_32, c12_34, c12_13, c12_37;
- c12_64, c12_65a, c12_65b, c12_67, c12_68, c12_69;
- c12_41, c12_58, c12_35, c12_40, c12_38, c12_46;
- c12_62, c12_63i, c12_55.

Printed types (`audit4.out`; the line breaks are joined differently from the output):

```
F12S.Next.c12_0_holds : ∀ (b n u v a c : ℕ), 3 ≤ b → 1 ≤ u → 1 ≤ v → a ≠ c → a ≠ 0 → a < b → c < b →
  b.digits n = List.replicate v c ++ List.replicate u a → Niceness.Nice b n →
  u + v = F12S.Lw b ∧ F12S.JGe b c v ∧ F12S.KGe b a u
F12S.C57.c12_57_holds : ∀ (m x Q : ℕ) (A T : ℤ), 16000000 < m → F12S.Adm m → 1 ≤ x → x < m →
  (F12S.gN m x, Q, T.natAbs) ∈ F12S.Next.Six → ↑Q * ↑x ^ 3 = ↑(F12S.gN m x) * ↑m * A + T →
  ¬F12S.Next.Exc57 (F12S.gN m x) Q T.natAbs m → F12S.C70.Window (↑m) (↑x ^ 3)
F12S.C57.placed_half : ∀ (m X D g H B t z w c a : ℤ), m = g * D * H → 0 < D → D % 2 = 1 → 0 < g → 0 < m →
  X = m * B + g * t → g ∣ B → t * z = 1 + H * w → 5 ≤ c → c % 2 = 1 → 2 * (c + 2) ^ 2 ≤ H →
  2 * |t| * (m + 1) ≤ c * m → 500 * (H + 3 * c * D + 1) < 49 * m →
  ∃ i j, a ≤ i ∧ i < j ∧ 500 * (j - a) < 49 * m ∧ Lumen.Wall.digit m X i = Lumen.Wall.digit m X j
F12S.C57.placed_both : ∀ (m X g H B t z w a : ℤ), m = g * H → H % 2 = 1 → 0 < g → 0 < m → X = m * B + g * t →
  g ∣ B → t * z = 1 + H * w → 2 ≤ |t| → 2 * (4 * |t| + 3) ^ 2 ≤ H → 4 * |t| * (m + 1) ≤ (4 * |t| + 1) * m →
  1000 * (6 * (4 * |t| + 1) + 1) + 500 * H < 98 * m →
  ∃ i j, a ≤ i ∧ i < j ∧ 500 * (j - a) < 49 * m ∧ Lumen.Wall.digit m X i = Lumen.Wall.digit m X j
F12S.Remaining3.toRemaining2 : F12S.Remaining3 → F12S.Remaining2
F12S.conj12_of_remaining3 : F12S.Remaining3 → Niceness.conj12
  := fun R => F12S.conj12_of_remaining2 (F12S.Remaining3.toRemaining2 R)
```

## 1. Rebuild, axioms and scan

**Directory.** I made `eventeo:~/research/f12s-audit4/` new, in the same way as `f12s-audit3`:
- the same `.lake/packages` links (copied with `cp -a`), the same `leanpath.txt`, and `lean-toolchain` v4.36.0;
- Dan's files copied from `f12s-audit3/dan` (`Statements` `4cea6a1a…`, `Basic` `eca15a04…`, the hashes recorded in
  `AUDIT.md`), and compiled by me;
- no `lake update`, no cache get, no Mathlib build. I did not touch `keep-up.*`.

**Sources.** The package came from the ivory source of record by rsync into `src/`. All 63 `.lean`/`.sh`/`SHA256SUMS`/
lakefile files hash identically on both sides (`ivory-source.sha256` = `eventeo-checkout.sha256`). At 04:15 UTC I
re-hashed the source of record (`ivory-source-end.sha256`). **None of the files I audited had changed.** Other provers
had changed files under `C55/`, `Remaining4.lean`, `CheckC55.lean`, `build-c55.sh` and `Lumen/SHA256SUMS`, and had
added `Remaining5.lean`, `CheckAll.lean` and `build-all.sh`. None of these is in my scope.

**Build.** I used `audit4-build.sh` (log `build.log`), compiling one file at a time with
`flock ~/research/pr-lean.lock nice -n 10 timeout 900 lean -o …`, from 04:04 to 04:12 UTC. The order follows
`build.sh`, `build-c70.sh`, `build-next.sh`, then `build-c57.sh`. All 46 files exited 0:
- Dan ×3;
- Lumen ×9: `Nine`, `Wall`, `Scaled`, `Translate`, `Integral`, `Small`, `Large`, `Combine`, `Short`;
- the base, C70 and Next files, with `Check`, `CheckC70`, `CheckNext`, `CheckC56`;
- `Next/C0`, `C57/Engines`, `Cases37`, `Cases48`, `Final`, `ProbeC57`, `Remaining3`, `CheckC0`, `CheckC57`.

There are 0 occurrences of "declaration uses 'sorry'".

**Warnings in the new files.** They are only unused-variable warnings, and they are harmless: an unused hypothesis
makes the proved statement stronger.
- `Cases37.lean`: `hA` in `small_p`; `h1` and `hx` in `row3` and in `row7`.
- `Cases48.lean`: `hj` in `g4_R4_small`; `h1` and `hx` in `row4`.

**autoImplicit off.** `check.log` re-elaborates eight files with `-DautoImplicit=false`; all exit 0:
- `Next/C0`, `Lumen/Short`;
- `C57/Engines`, `Cases37`, `Cases48`, `Final`, `ProbeC57`;
- `Remaining3`.

**Axioms** (my own `Audit4.lean`, output in `audit4.out`). Each of the following has exactly
`[propext, Classical.choice, Quot.sound]`:
- `c12_0_holds`, `c12_57_holds`, `placed_half`, `placed_both`;
- `Remaining3.toRemaining2`, `Remaining3.in59`, `conj12_of_remaining3`;
- `zero_half`, `window_of_small_four`, `row3`, `row4`, `row7`, `g8`;
- `c12_56_holds`, `Lumen.SixClasses.small_four`.

**Scan** (`scan.out`) of every new file: `C0`, `C57/*`, `Lumen/Short`, `Remaining3`, `CheckC0` and `CheckC57`. I
searched for `sorry`, `admit`, `axiom`, `native_decide`, `opaque`, `implemented_by`, `unsafe`, `extern`, `elab`,
`macro`, `syntax`, `run_cmd`, `initialize`, `instance`, `notation`, `attribute`, `local`, `partial`, `private`,
`set_option` and `autoImplicit`. All hits are harmless:
- **`run_cmd`** in `CheckC0.lean:7`. It is a check file and not part of the proof: a MetaM test that the type of
  `c12_0_holds` is Expr-equal to the field. It is read-only and adds no declaration. My own check repeats it.
- **`set_option maxHeartbeats 1000000`** in `Short.lean`. This is fine.
- **The words "local" and "partial"** appear only inside doc comments (`Cases37.lean:5`, `Remaining3.lean:27`).
- **Kernel `decide`** is used only on small closed facts: parities, `0 < 2`, `1 ≤ 1`, `e² = 1` for e = ±1, and
  `2 ≠ 4`.
- **`decide`/`#guard`** in `ProbeC57`: elaborator-evaluated tests, which add nothing to the trusted base.

## 2. `Remaining3` (task 2)

**By script** (`struct_compare3.py`, `struct_compare3.out`; comments stripped, then compared token for token):
- `Remaining3` has 24 fields and none named `c12_0`, `c12_56` or `c12_57`. Its field order is `Remaining2`'s order
  without those three.
- All 24 field types are token-identical to `Remaining2`'s.
- `toRemaining2` makes 27 assignments: 24 are `R.<f>`, and the other three are exactly `F12S.Next.c12_0_holds`,
  `F12S.Next.C56.c12_56_holds` and `F12S.C57.c12_57_holds`.
- `in59` makes 9 assignments: 6 are `R.<f>`, and the other three are the same three theorems.
- There are no extras and no duplicates.

**In Lean** (`Audit4.lean`'s `#eval`, using `==` on elaborated `Expr`s; it ends `ALL-EXPR-EQUAL: true`):
- The field list is `Remaining2` minus the three.
- Each field type is Expr-equal to `Remaining2`'s. This matters because `Remaining3.lean` opens more namespaces than
  `Remaining2.lean`, so token identity alone would not settle name resolution.
- For each of the three theorems, the type is Expr-equal to the `In59` field and to the `Remaining2` field.
- The terms of `toRemaining2` and `in59` are `Remaining2.mk`/`In59.mk` applied to exactly `Remaining3.<same name> R`
  or the named theorem, argument by argument.
- `conj12_of_remaining3` is `conj12_of_remaining2 (toRemaining2 R)`.

## 3. `C0.lean` as mathematics (task 3)

**The statement.** It is token-identical to the field `In59.c12_0` (`field_tokens.out`) and Expr-equal to it (§2). The
definitions involved, read literally from the printed definitions:
- n has v copies of c (low) under u copies of a (high), with u, v ≥ 1, a ≠ 0, a ≠ c, a, c < b and b ≥ 3.
- The conclusion has three parts:
  - L := u + v = ⌈b/5⌉;
  - `JGe b c v`: some v′ with v ≤ v′ ≤ L − 1 has `LowOK b c v′`;
  - `KGe b a u`: either u ≤ 7, or some u′ with u ≤ u′ ≤ L − 1 has `HighOK b a u′`.
- `LowOK b c v`: there are y, z < b^v with b^v | y·m² − c² and b^v | z·m³ + c³, and their 2v low digits are
  distinct. Since m is a b-adic unit, y and z are c²/m² and −c³/m³ mod b^v: this is XII2 §0's J.
- `HighOK b a u`: the digits j ∈ [lead0 + 1, u − 3] of (a/m)² and j ∈ [lead0 + 1, u − 4] of (a/m)³ are distinct.
  This is XII2 §0's K, with z₂ and z₃ capped at 2.

**The proof against XII2 §0 [C12].** Every step is correct; I re-derived each.

- **Identity.** `two_run_eq`: m·n = aB − D, with B = b^L, V = b^v and D = (a − c)V + c. It comes from `ofDigits` of
  the two replicates, and (b − 1)·R_k = b^k − 1.

- **Length.** `lw_eq`:
  - the audited PropV lemmas give 2L − 1 ≤ len n² ≤ 2L and 3L − 2 ≤ len n³ ≤ 3L;
  - `nice_len` gives len n² + len n³ = b;
  - so 5L − 3 ≤ b ≤ 5L, hence L = ⌈b/5⌉ (b/5 ∈ (L − 1, L]).

  **No condition b mod 5 ≠ 1 is used.** The case b = 5L − 4 is simply excluded by these bounds. The witnesses
  v′ = v and u′ = u satisfy ≤ L − 1 because u, v ≥ 1.

- **Low end.** `low_end`:
  - m·n + c = V·(a·b^u − (a − c)), so m·n ≡ −c (mod V);
  - hence y := n² mod V satisfies V | y·m² − c², and z := n³ mod V satisfies V | z·m³ + c³;
  - the low v digits of y and z are the low v digits of n² and n³ (`dig_mod`);
  - those positions are real digits, since v ≤ 2L − 1 ≤ len n² and v ≤ len n³;
  - so they are distinct by `word_inj`: Nice gives `Nodup (digits n² ++ digits n³)`.

  XII5 Lemma 1's explicit digit forms are not needed. The Lean definition characterises y and z by the congruence
  itself, which is the definition of "the b-adic digits of c²/m², −c³/m³".

- **The floor lemma** (`floor_key`).
  - **Statement:** Q > 0, Q·N = P·W − E, |E| < W and Q ∤ P imply N / W = P / Q (natural division).
  - **Proof.** Write P = Qq + r with 1 ≤ r ≤ Q − 1. Then Q·N = Q·q·W + (rW − E), with
    0 ≤ (r − 1)W < rW − E < (r + 1)W ≤ QW. So qW < N < (q + 1)W.
  - The statement is correct and is exactly the carry bound.

- **The error bounds** are what the two-run form gives.
  - **Square.** m²n² = (aB − D)² = a²B² − E, with E = 2aBD − D².
    - Using |D| ≤ mV (`D_bound`) and V ≤ B: |E| ≤ 2m·B·mV + m²V² ≤ 3m²BV.
    - Since 3m² < b³, this is < b³BV.
    - With W = b^(2L−j) and P = b^j·a², we have P·W = a²B². Also b³BV ≤ W ⇔ 3 + L + v ≤ 2L − j ⇔ **j ≤ u − 3**.
  - **Cube.** E = 3a²B²D − 3aBD² + D³ (the Lean term).
    - |E| ≤ 3m³B²V + 3m³BV² + m³V³ ≤ 7m³B²V.
    - Since 7m³ < b⁴ for b ≥ 3 (56 < 81 at b = 3), this is < b⁴B²V.
    - With W = b^(3L−j): ≤ W ⇔ **j ≤ u − 4**.
  - **These are exactly the positions of `HighOK`**: `List.Ico (lead0 + 1) (u − 2)` gives j ≤ u − 3 for squares,
    and `Ico … (u − 3)` gives j ≤ u − 4 for cubes. The bounds are tight there, with no slack lost or assumed.
  - Q ∤ P is `not_dvd_top`: gcd(m, b) = 1, and m ∤ a for 0 < a < m.
  - The positions 2L − j and 3L − j are real digits of n² and n³, because n²/b^(2L−j) = ⌊b^j a²/m²⌋ ≥ 1 once
    j ≥ lead0 + 1. Here `lead0_le` is used, together with m^e ≤ b³·a^e when `lead0` is capped at 2.
  - Distinct j give distinct positions, so `word_inj` gives `HighOK`.

- **The case a = m.** It is closed for the field as stated, with no hidden assumption.
  - If u ≤ 7, `KGe` holds by its own first disjunct.
  - If u ≥ 8, `high_end` derives False from Nice:
    - With a = m: m²n² = m²·b^(2L) − E, where E = D(2mB − D) and D = (m − c)V + c ≥ 1. Here c ≠ a = m forces
      c ≤ m − 1. Also D ≤ mV < 2mB, so 0 < E < W (by `sq_err`, for j ≤ u − 3).
    - `floor_key0` then gives ⌊n²/b^(2L−j)⌋ = b^j − 1 for j = 1, 2. This needs u ≥ 5, which u ≥ 8 supplies.
    - So digits 2L − 1 and 2L − 2 of n² both equal m, and they are real positions, contradicting Nice.
  - The statements audit is right that XII2's sentence "these forced digits are digits of n², n³" fails at a = m.
    The Lean proof does not use that sentence there. Every other branch uses a < m explicitly (`ha : a < b − 1`).

- **Hypotheses used.** b ≥ 3 enters through m ≥ 2, 3m² < b³, 7m³ < b⁴ and `word_inj` (b ≥ 2). Nothing else from
  outside the field enters: the only imports are the audited `PropV` and Dan's definitions.

## 4. The C57 files as mathematics (task 4)

### `Short.lean`

The sha256 is `fc60fbe6457d427ea85c653df19a8e9ccb9820c2adcbc565b4fe40b4f991a449` in three places:
- the package copy;
- the working copy `~/projects/niceness-conjectures/contrib/lumen/six-classes/Short.lean`, at clone HEAD `f6eefa85`
  with a clean tree;
- `git show HEAD:` and the blueprint's commit `1157ebdb`, which is an ancestor of HEAD.

This is the blueprint's hash. `Lumen/SHA256SUMS` now carries the same line; another prover added it during my audit.

### Statements against the sketch

`sketch_compare.py` (`sketch_compare.out`) checks `F12S/sketch/C57.lean`, sha256 `2755efe5…` as recorded. All 24 of
its declarations are present, and each statement is token-identical to the package's:
- `short_Z_eq_lab`, `zero_half`, `center_half`, `placed_half`, `placed_both`, `window_of_small_four`, `split2`;
- the valuations, the eight cases, `six_rows`, `row3`, `row4`, `row7`;
- `c12_57_holds`.

The only new declarations are helpers: `half_bound`, `small_drift`, `both_bound`, `c37_*` and `c48_*`. **No
statement changed.**

### The engines

**The conclusion.** Both engines conclude
∃ i j, a ≤ i < j, 500(j − a) < 49m, digit i = digit j.
`lab` is an `abbrev` for `Lumen.Wall.digit`, so this is `Window m X` at the given a: the full 49m/500 window, not
something weaker. The same conclusion as `ThreeResiduals.placed`.

**`placed_half`** is the half-integral twin of `placed`, which has 2t in the Bézout pair, 4|t| in `ht` and 6cqD in the
width. Its hypotheses are what the written placement (six-classes NOTES, f = 1) supplies:
- D odd, m = gDH, X = mB + gt, g | B;
- t·z = 1 + Hw, i.e. gcd(t, H) = 1;
- c ≥ 5 odd, 2(c + 2)² ≤ H, 2|t|(m + 1) ≤ cm.

The proof goes as follows:
1. `center_half` picks k in [a + (3cD − 1)/2, … + H), with t·k + C ≡ 0 (mod H), and takes the odd centre
   s = 2k + 1 with an even v.
2. If H ∤ tD, it uses `scaled` (f = 1).
3. Otherwise it uses `zero_half`. Its 2|drift| < scale follows from 2|t|(m + 1) ≤ cm and c < H (`small_drift`).
4. Every position (s ∓ uD)/2 with odd u ≤ 3c lies in [a, a + H + 3cD). This is `half_bound`, and I checked the
   arithmetic by hand. The width 500(H + 3cD + 1) < 49m is therefore more than enough.

**`zero_half` against NOTES' H | a₀ paragraph.**
- From tD = Hu, the centre s + 2D satisfies the wall equation with v + 2u, and it is still half-integral with an even v.
- The positions are left(s + 2D, 1) = right(s, 1) and right(s + 2D, 1) = right(s, 3).
- `pair_raw` at both centres gives two successive changes by the same drift. With 2|drift| < scale, `adjacent` gives
  an equal pair.

This matches the written argument, and the Lean proof checks it.

**`placed_both`** (D = 1, H odd) uses c = 4|t| + 1 for both centre types.
- **The c is enough at an odd centre.** `scaled` at f = 1 needs only 2|t|(m + 1) ≤ cm, which follows from
  4|t|(m + 1) ≤ cm. Its r ≤ c gives positions u ≤ 3c ≤ 6c, which `both_bound` allows.
- **The zero branches are void.** `nonzero` needs H ∤ 4·t·q·D = 4t, and `scaled` needs H ∤ t. Both follow:
  - |4t| = 4|t| ≥ 8 > 0;
  - H ≥ 2(4|t| + 3)² > 4|t|;
  - an integer n with 0 < |n| < H is not divisible by H (`Int.eq_zero_of_abs_lt_dvd`).

  The prover's reasoning ("D = 1 and 4|t| < H") is right.
- **The odd-centre v is even:** H·v = t(s − 1) + 2C with s odd, and H odd.
- **The positions:** s ∈ [2a + 6c, 2a + 6c + H) and u ≤ 6c with s + u even give positions in [a, a + 6c + H/2).
  Then 1000(6c + 1) + 500H < 98m gives the window.

### The cases against `Exc57` (audit focus 3)

**Unpacking.** `six_rows` turns membership in `Six` and Q·x³ = g·m·A + T, with T = ±|T|, into X = m·B + g·t. For
(4,2,16) it divides by 2. I checked all six rows by hand.

**The rows.** Each `rowN` takes as its exception hypothesis exactly the negation of that row's `Exc57` disjunct.
`c12_57_holds` builds each one from `¬Exc57` by the row's (g, Q, T). For each row, the hypotheses together are exactly
the complement of the row's shapes.
- **Row 3: `¬(3P ∨ 3·2^i)`.** Write m/3 = 2^j·U with U odd.
  - U = 1: the shape 3·2^j (exception).
  - minFac U ≤ 2000: `small_p`, for every j and every U ≠ 1. This includes U prime with j ≥ 1, which is not an
    exception.
  - minFac U > 2000 and j = 0: U prime is 3P (exception); U composite goes to `g3_large_p_odd`.
  - minFac U > 2000 and j ≥ 1: `large_p_even`, where j = 1 is refuted from `Adm`.
- **Row 7: `¬7·2^i`.**
  - m odd: `g7_odd`, which covers every odd m, 7P included.
  - m even and U = 1: the exception.
  - m even otherwise: `small_p` or `large_p_even`, with j ≥ 1 derived.
- **Row 4, |t| = 2, for (4,1,8) and (4,2,16): `¬(4P ∨ 8P ∨ 2^i ∨ 3·2^i)`.** Write m/4 = 2^j·U.
  - R = 1: U prime is 4P (exception); otherwise `g4_R12`.
  - R = 2: U prime is 8P (exception); otherwise `g4_R12`.
  - R ≥ 4:
    - U = 1 is 2^(j+2) (exception) and U = 3 is 3·2^(j+2) (exception);
    - U = 5 contradicts 5 ∤ m;
    - 7 ≤ U ≤ 255 goes to `g4_R4_small`, and U ≥ 256 to `g4_R4_big`.
  - U = 1 at R ≤ 2 contradicts m > 16·10⁶.
- **Row 4, |t| = 4, for (4,1,16): `¬4P`.**
  - `four16_odd` derives 8 ∤ m; it is proved, not assumed: v₂(x) = 1 would make v₂(x³) = 3 against v₂(4mA ± 16) ≥ 4.
  - So R = 2 and R ≥ 4 are refuted.
  - At R = 1, U prime is 4P (exception) and U composite goes to `g4_R12`.
- **(8,1,64).** `g8` needs no exception and no `Adm`. `val8` gives v₂(m) = 3, so H = m/8 is odd.

**Derived facts are proved, not assumed:**
- the valuations `val3`, `val7`, `val8` and `four16_odd`;
- g | m, H odd, and p ≠ G;
- G ∤ H, from G² ∤ m;
- p ≤ H, from `minFac_sq_le_self`;
- H ≥ 2,001, 1,415, 2,667 or 1,143, from m > 16·10⁶;
- 4 | 2A′, from A′ = 4A or 2A;
- the Bézout pairs.

**Nothing is lost between a shape and its neighbours.** Every branch either returns a window or refutes its case from
the hypotheses. No branch is closed by `absurd` except:
- the four `Exc57` shapes;
- the impossible R = 2 and U = 5 cases;
- U = 1 at small m;
- the |t| = 4 cases with 8 | m.

### The tight lines, recomputed in exact integers (`lines_and_probe.py`, `lines_and_probe.out`)

- **g = 3, `large_p_even`, R = 4, U = 2,001:** 500(U + 78R) = 1,156,500 < 147RU = 1,176,588. The margin is 1.71 %,
  and in the design's form 125 + 39,000/2,001 = 144.49 < 147.
  - The Lean inequality is exactly this polynomial at the case's least values.
    - R ≥ 4 comes from `Adm`.
    - U ≥ 2,001 comes from minFac U > 2000.
  - It is proved by `nlinarith` with the hint (R − 4)(U − 2001) ≥ 0. This is the corner, not a rounded figure.
- **g = 4, `g4_R12`, R = 1, p = 3, H = 2,001, c = 17:** 500(H + 102D) = 1,153,500 < 196DH = 1,176,588. The margin is
  1.96 %; in the design's form, 166.67 + 25.49 = 192.15 < 196.
  - H ≥ 2,001 is the least value allowed: H² ≥ pH = U > 4·10⁶, and 2,000² = 4·10⁶.
  - The hint is (p − 3)(H − 2001) ≥ 0.
  - Both lines also hold on a grid beyond their corners.
- **One more line at the smallest admissible m.**
  - **g = 8 at m = 16,000,008, H = 2,000,001:**
    - 2·35² = 2,450 ≤ H;
    - 32(m + 1) ≤ 33m;
    - 199,000 + 500H < 784H.
  - **g = 7, m odd, at H = 2,285,715:** 1,922 ≤ H, and 175,000 + 500H < 686H.
  - **`small_p` corners:**
    - g = 3: H ≥ 2,667; at p = 7 (and at p = 5, the bound the prover used; 5 is excluded by `Adm`),
      500(H + 21p + 1) < 147pH;
    - g = 7: H ≥ 1,143 and p = 3.
  - **`g4_R12` at R = 2:** D = 6, H = 1,415.
  - **`g4_R4_big`:** D = 8, U = 256 holds, and D = 4 forces U > 10⁶.

  All are true.

### `c12_57_holds`'s type

It is Expr-equal to the field (§2). Against the record (`EXPERIMENTS.md` C12.57, the referees' statement):
- m > 16·10⁶, 5 ∤ m and m ≢ 2 (mod 4) are `Adm`;
- g = gcd(x², m) is `gN`;
- Q·x³ = g·m·A ± T over the six classes is `Six`, with T signed;
- "every window [a, a + 49m/500) contains two equal labels" is `Window`, with a ≤ i < j and 500(j − a) < 49m;
- the exception table, row by row, is `Exc57`.

I did not redo the row-by-row comparison of `Exc57` with the record; `AUDIT-NEXT.md` §3 did it, and I agree with it.
The theorem does not use 1 ≤ x < m (unused-variable warnings), so it is slightly stronger than the field.

## 5. The probes (task 5)

`ProbeC57` compiles with exit 0, so every `#guard` passes. My Python twin reproduces them:
- all 30 samples are genuine class digits outside `Exc57`, with `Adm`;
- 180 of 180 windows repeat a label.

What each group establishes:
1. **`short_Z_eq_lab` on data.** This is redundant, since it is proved.
2. **The window guards at m ≈ 2,000 establish almost nothing.** A window has 197 labels among 2,002 values, so a
   random sequence repeats with probability about 1 − 6.5·10⁻⁵. My control used random x at the same m and the same
   starts: 888 of 900 windows repeat. The guard would pass for nearly any digit. It tests that the window statement
   is well formed, not that the class carries content.
3. **The `pair_raw` instances, the position identities and `zero_half`'s conclusion at g = 3, D = H = 101.** These are
   real algebraic sanity checks of the new engine's ingredients, now superseded by its proof.

The probes are not part of the trusted argument.

## 6. What I did not check

- The truth of any field still in `Remaining3`.
- The mathematics inside the contributed Lean of `Scaled`, `Integral`, `Wall` and `Short`. The compile carries them;
  I read their statements only.
- Whether XII2's definitions of J and K match the Lean `LowOK`/`HighOK` beyond what I said in §3. That is the
  statements audit's subject.
- The files of other provers: `C55/`, `Remaining4`, `Remaining5`, `CheckAll`, `build-all.sh`, `Lumen/Hit.lean`.

## 7. Remarks (no defect)

1. **The probes' windows** have no discriminating power at m ≈ 2,000 (§5). Harmless, because nothing rests on them.
2. **Six unused-variable warnings** (§1). The proved lemmas are stronger than stated.
3. **`small_p` uses p ≥ 5 for g = 3, where `Adm` gives p ≥ 7.** It is a weaker bound that still suffices.
4. **`Short.lean` provenance.** The blueprint names HEAD `1157ebdb` and `NOTES-C57.md` names `f6eefa85`. The file is
   identical at both.

Nothing of mine is running on eventeo or on ivory (checked with `ps` at 04:15 UTC). The rebuild stays in
`eventeo:~/research/f12s-audit4/`.
