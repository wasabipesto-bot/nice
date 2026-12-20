# F12S, the next round: `c12_59` and `c12_63` from their own inputs (Part 1); further discharges ranked (Part 2)

Written 2026-12-20, 03:25–03:33 UTC (times from `date -u`), by one designer, alone. No file of `F12S/conj12s/`
is changed by this document.

**What it rests on.** I read:
- the entries C12.35, C12.38, C12.40, C12.41, C12.46, C12.54–C12.63 in `EXPERIMENTS.md`;
- `pr80/CHECK-A.md` (recordable statement and "What remains") and `pr80/CHECK-B.md` (the derived sentence, the
  exception table, the vacuous cells);
- `pr76/CHECK-C.md` §2 (the reduction C12.59, its coverage tables);
- `nine-translates/NOTES.md` and `six-classes/NOTES.md` (the written divisor choices);
- C12.0 (the [C12] reduction).

**Compiled test files** (all exit 0 on eventeo in `~/research/f12s-design/`, under `~/research/pr-lean.lock`,
against the built package in `~/research/f12s-c70a/build`):
- `F12S/sketch/Next.lean` (185 lines, sha256 `5346c11c…`). It holds every new definition, every new field, and
  the assembly lemmas, 8 of them with `sorry`. Proved there:
  - **`c12_59_holds` and `c12_63_holds`, each from the sorried lemmas, with exactly the types of the fields**;
  - `eleven_split`, `window_of_window12`, `rows`;
  - `conj12_of_remaining2`, which closes against the package's `conj12_of_remaining`.
- `F12S/sketch/C56.lean` (36 lines, `42bbabaf…`), the skeleton of Part 2's top item. It is compiled against the
  unmodified `Large.lean` and `Combine.lean` (hashes in §P2.1).

# Part 1

## 1.0 Misfits: none

I followed every shape of C12.59's own case analysis to a recorded row, inside the range 16·10⁶ < m < 9·10¹². No
row stops short, no class is bounded at one end only, no shape is uncovered.

**Both ends.** Both class-conditional results give a window of equal labels: m/12 for C12.56, 49m/500 for C12.57.
The package's proved bridge `not_long_of_window` turns a window into J and K both short, so neither result is a
one-end bound. The m/12 window is stronger than the 49m/500 one, proved in `window_of_window12`.

**The rows.** I worked out each forced range from the shape and the bounds 16·10⁶ < m < 9·10¹². The column
"recorded" is the row's own range.

| shape | from | row (recorded) | forced in range | fits |
|---|---|---|---|---|
| 3P | C12.57 (3;1;9) | C12.16, P ≥ 3.7·10⁶ (with C12.15 E → (H)) | P ≥ 5,333,334 | yes |
| 3·2^i | (3;1;9), (4;1;8), (4;2;16) | C12.41, i ≥ 23 | 3·2²² = 12,582,912 < 16·10⁶, so i ≥ 23 | yes |
| 4P | (4;1;8), (4;2;16), (4;1;16) | C12.32, P ≥ 4·10⁶ | P > 4·10⁶ | yes |
| 8P | (4;1;8), (4;2;16) | C12.34, P ≥ 2·10⁶ | P > 2·10⁶ | yes |
| 2^i | (4;1;8), (4;2;16) | C12.37, i ≥ 24 | 2²³ < 16·10⁶, so i ≥ 24 | yes |
| 7·2^i | (7;1;49) | C12.58, 22 ≤ i ≤ 43 | 7·2²¹ = 14,680,064, so i ≥ 22; 7·2⁴⁰ = 7.70·10¹² < 9·10¹² < 7·2⁴¹, so i ≤ 40 | yes |
| 9P | C12.56 excluded | C12.13, P ≥ 10⁶ | P ≥ 1,777,778 | yes |
| 3^e (m/9 = 3^j) | C12.56 excluded | C12.35, e ≥ 16 | 3¹⁵ = 14,348,907, so e ≥ 16 | yes |
| 2·3^e | C12.56 excluded | Proposition V (m ≡ 2 mod 4) | — | `Adm` |
| 4·3^e | C12.56 excluded | C12.38, j ≥ 14 | 4·3¹³ = 6,377,292, so j ≥ 14 | yes |
| 9·2^i | C12.56 excluded | C12.40, 21 ≤ i ≤ 57 | 9·2²⁰ = 9,437,184, so i ≥ 21; 9·2⁴⁰ > 9·10¹², so i ≤ 39 | yes (C12.39 not needed) |
| 2^i·3^j, i, j ≥ 3 | C12.56 excluded | C12.46, 16·10⁶ < m < 10¹⁶ | m < 9·10¹² | yes (C12.45 not needed) |

**Classes.**
- The eleven split exactly as the six of C12.57, the four g = 9 classes of C12.56, and (9;3;27). This is
  `eleven_split`, proved by `decide`.
- **(9;3;27) is not covered by C12.56's recorded statement.** That statement says the class "is empty here". The
  emptiness is the elementary fact of pr76 C §2: with g = 9, x = 3y gives 9y³ = mA ± 3, which is impossible since
  9 | m. In the design this is a lemma (`nine_three_empty`), not a field.
- No class has a one-sided bound.

**Two remarks, neither a misfit.**
1. **C12.57's table lists the exceptions per class, and the design keeps it that way** (`Exc57`, row by row),
   then closes every listed shape by a row. The contributor's NOTES add 6P as a shape with long ends. 6P has
   m ≡ 2 (mod 4), so `Adm` removes it.
2. **[C12] (C12.0) becomes a field for the first time.** The package never needed it, since the old `c12_59`
   field contained it. It is elementary: Part 2 ranks its proof second.

## 1.1 New definitions (in `Next.lean`)

```lean
def IsGPow2 (G m : ℕ) : Prop := ∃ i, m = G * 2 ^ i
def Six : List (ℕ × ℕ × ℕ) := [(3,1,9), (4,1,8), (4,2,16), (4,1,16), (7,1,49), (8,1,64)]   -- (g; Q; T), C12.57
def NineCls : List (ℕ × ℕ) := [(1,27), (1,54), (2,27), (2,54)]                              -- (Q, T), g = 9, C12.56
def Exc57 (g Q T m : ℕ) : Prop :=                                                            -- C12.57's table
  ((g, Q, T) = (3,1,9) ∧ (IsGP 3 m ∨ IsGPow2 3 m)) ∨
  (((g, Q, T) = (4,1,8) ∨ (g, Q, T) = (4,2,16)) ∧ (IsGP 4 m ∨ IsGP 8 m ∨ IsPow2 m ∨ IsGPow2 3 m)) ∨
  ((g, Q, T) = (4,1,16) ∧ IsGP 4 m) ∨
  ((g, Q, T) = (7,1,49) ∧ IsGPow2 7 m)
def Cond56 (m : ℕ) : Prop :=      -- 9 ∣ m, m/9 composite with a prime factor other than 2 and 3
  9 ∣ m ∧ ¬ (m / 9).Prime ∧ ∃ p, p.Prime ∧ p ∣ m / 9 ∧ p ≠ 2 ∧ p ≠ 3
def Window12 (m X : ℤ) : Prop :=  -- C12.56's window, m/12
  ∀ a : ℤ, ∃ i j : ℤ, a ≤ i ∧ i < j ∧ 12 * (j - a) < m ∧ lab m X i = lab m X j
```

**Reused from the package:** `lab`, `Window`, `not_long_of_window` (C70 Bridge), `IsGP`, `IsPow2`, `Adm`, `gN`,
`Rel`, `ElevenT`, `InClasses`, `Long`, `JGe`, `KGe`, `Lw`, `NoTwoRun`, `endpoints`, `hypH_of_E`, `g_gt_one`,
`propV_holds`.

`Cond56`'s "composite" is read as "not prime and having a prime factor other than 2 and 3". That rules out
m/9 = 1, since 1 has no prime factor, and it is the exact complement of the excluded shapes {9P, m/9 = 2^i·3^j}.

## 1.2 The new fields (12): IDs, sources, evidence (doc comments as in `Next.lean`)

| field | record | statement (Lean in `Next.lean`) | evidence |
|---|---|---|---|
| `c12_0` | C12.0 / [C12] (XII2 §0; `DAN12/C12/SKETCH.md`) | b ≥ 3, the antecedent of conj12, `Nice b n` → `u + v = Lw b ∧ JGe b c v ∧ KGe b a u` | written, read many times |
| `c12_56` | C12.56 (`nine-translates/`, pr78) | m > 16·10⁶, 5 ∤ m, `Cond56 m`, 1 ≤ x < m, g = 9, (Q, \|T\|) ∈ `NineCls`, Q·x³ = 9mA + T → `Window12 m x³` | class-conditional; collision step in Lean; checked twice |
| `c12_57` | C12.57 (`six-classes/`, pr80) | m > 16·10⁶, `Adm m`, 1 ≤ x < m, (g, Q, \|T\|) ∈ `Six`, Q·x³ = g·m·A + T, ¬`Exc57` → `Window m x³` | class-conditional; wall step and `small_four` in Lean; checked twice |
| `c12_41` | C12.41 (`three-dyadic/`, pr58) | i ≥ 23 → `NoTwoRun (3·2^i + 1)` | contributed proof, checked twice |
| `c12_58` | C12.58 (`seven-dyadic/`, pr82) | 22 ≤ i ≤ 43 → `NoTwoRun (7·2^i + 1)` | proof + computation re-run, checked twice |
| `c12_35` | C12.35 (`ternary-ends/`, pr48) | e ≥ 16 → `NoTwoRun (3^e + 1)` | e ≥ 19 written, 16–18 computed; three checks |
| `c12_40` | C12.40 (`nine-bridge/`, pr56) | 21 ≤ i ≤ 57 → `NoTwoRun (9·2^i + 1)` | necessary list + computation, checked twice |
| `c12_38` | C12.38 (`mixed-bridge/`, pr52) | j ≥ 14 → `NoTwoRun (4·3^j + 1)` | written + enumeration j = 14–18, checked twice |
| `c12_46` | C12.46 (`smooth-bridge/`, pr62) | i, j ≥ 3, 16·10⁶ < 2^i·3^j < 10¹⁶ → `NoTwoRun` | proof + computation re-run, checked twice |
| `c12_62` | C12.62 (`two-lifts/`, pr88) | m ≥ 10⁹, 1 ≤ x < m, `Coprime x m` → ¬`Long (m+1) x` | written + ledger, checked twice, third reading |
| `c12_63i` | C12.63 (i) (`spaced-lifts/`, pr90) | m ≥ 10⁹, `Adm`, 1 ≤ x < m, g > 1, `Long` → ∃ Q A τ, `Rel` ∧ gcd(A, Q) = 1 ∧ (g, Q, \|τ\|) ∈ `ElevenT` | written + calculation, checked twice |
| `c12_55` | C12.55 (`divisor-ranks/`, pr76) | m ≥ 9·10¹² → `NoTwoRun (m+1)` | conditional synthesis, logic checked twice, third reading; **one field at this level** |

**Deliberate differences from the records** (all make a field weaker, never stronger):
- C12.62 says "every digit with gcd(x, m) = 1"; the field adds 1 ≤ x < m, which coprimality forces for m ≥ 2.
- C12.57's ±T is written with T : ℤ and |T| from the table.
- C12.56's field lists the four non-empty classes, not the fifth (3, 27).

**Fields the assembly needs that are already fields** (kept as bare projections, collected in `structure Rows` so
that `c12_59_holds` can never see `c12_59` or `c12_63`): `c12_15E`, `c12_16`, `c12_32`, `c12_34`, `c12_13`,
`c12_37`.

**Where `c12_55` stops.** Its own next level is XII16 Theorem L₀ with its table, Proposition L′ from 1.02·10¹⁰, the
cofactor theorems [C3], [C4], [C8], [C9], the re-proofs at 9·10¹² (the g = 9 collision, (4;2;16) at the bar, the
row 7·2^i from i ≥ 41) and C12.54. I judge it **too large to design soundly this round**. It stays one field; it is
the one deep input left in `c12_63`.

## 1.3 The assembly (lemma list; exact statements in `Next.lean`)

| lemma | content | status | est. lines |
|---|---|---|---|
| `long_digit` | `c12_0`: u + v = L ⇒ max(u, v) ≥ ⌈L/2⌉ ≥ ⌈m/10⌉; `JGe`/`KGe` at a larger length ⇒ at the bar (∃-form, no monotonicity); a, c ≤ m | sorry | 40–60 |
| `long_digit_range` | x = 0 and x = m are not long (`endpoints`) | sorry | 10–15 |
| `nine_three_empty` | g = 9 ⇒ 3 ∣ x, X = 27y³, 81y³ = 9mA ± 27 ⇒ 9y³ = mA ± 3 with 9 ∣ m: impossible mod 9 | sorry | 25–40 |
| `eleven_split` | the eleven = six ∪ four ∪ {(9;3;27)} | **proved** (`decide`) | — |
| `window_of_window12` | m/12 window ⇒ 49m/500 window | **proved** | — |
| `smooth23` | n > 0 with prime factors in {2, 3} ⇒ n = 2^i·3^j (`Nat.factorization` or the repeated `Nat.exists_eq_pow_mul_and_not_dvd`) | sorry | 40–70 |
| `exc57_closed` | every `Exc57` shape in range ⇒ the row: 3P (`hypH_of_E` + `c12_16`), 3·2^i (i ≥ 23), 4P, 8P, 2^i (i ≥ 24), 7·2^i (22 ≤ i ≤ 40) | sorry | 90–140 |
| `exc56_closed` | 9 ∣ m, ¬`Cond56`: m/9 prime ⇒ `c12_13`; else `smooth23` ⇒ m = 2^i·3^k, k ≥ 2: i = 0 `c12_35`, i = 1 contradicts `Adm`, i = 2 `c12_38`, k = 2 `c12_40`, i, k ≥ 3 `c12_46` | sorry | 120–180 |
| `class_digit_short` | `InClasses` ⇒ split; six: `Exc57` ⇒ row, else `c12_57` ⇒ window ⇒ ¬Long; nine: `Cond56` ⇒ `c12_56` ⇒ window, else `exc56_closed`; (9;3;27) ⇒ False | sorry | 70–110 |
| `c12_59_holds` | the field's type | **proved from the above** | — |
| `c12_63_holds` | m ≥ 9·10¹²: `c12_55`; ¬`Adm`: `propV_holds`; else `c12_59_holds` with units by `c12_62`, non-units by `c12_63i` (one `sorry`: Q ≥ 1 from the list and gcd symmetry into `InClasses`) | proved but for one 15-line step | 15–25 |
| `conj12_of_remaining2` | `conj12_of_remaining { base with c12_59 := …, c12_63 := … }` | **proved** | — |

**Size.** 8 open lemmas, about 430–650 lines.

**The numerals.** They are small powers; `norm_num` evaluates them, and `omega` takes `2 ^ i` as an atom after a
`Nat.pow_le_pow_right` bound, as in `pow_range`:
- 3¹⁵ = 14,348,907;
- 2²² = 4,194,304, 2²³ = 8,388,608, 2⁴⁰ and 2⁴¹;
- 4·3¹³ = 6,377,292 and 9·2²⁰ = 9,437,184.

**Where it could get stuck.**
- `smooth23` and `exc56_closed`'s case split on (i, k).
- The `IsGP` versus `IsGPow2` overlaps (8P with P = 2 is 2⁴), which are harmless but need a case order.

**The new `Remaining`** (package file `F12S/Remaining2.lean`, new, nothing audited edited):
- `structure Remaining2 : Prop` with **27 fields**: the 15 kept fields of `Remaining`, copied verbatim, plus the
  12 new ones.
- `Remaining2.toRemaining`, in which every kept field is a bare projection, `c12_59 := c12_59_holds (rows R) (in59 R)`
  and `c12_63 := c12_63_holds …`.
- `conj12_of_remaining2 : Remaining2 → Niceness.conj12`.

The sketch nests `Remaining` inside for brevity. The package version flattens it, generated by script from
`Remaining.lean` as last time, and builds `Rows`, `In59` and `In63` from bare projections.

## 1.4 Legs and audit

**Leg 0: skeleton** (about 15 minutes).
- New files `F12S/Next/Defs.lean` (§1.1), `Fields.lean` (`In59`, `In63`, `Rows`), `Assembly59.lean`,
  `Assembly63.lean` and `F12S/Remaining2.lean`.
- Contents from `Next.lean`, split there; compiled with `sorry`.

**Leg A** (`Assembly59.lean`): `long_digit`, `long_digit_range`, `nine_three_empty`, `class_digit_short`.

**Leg B** (`Shapes59.lean`, imported by `Assembly59`): `smooth23`, `exc57_closed`, `exc56_closed`.

Legs A and B run in parallel from the skeleton, since their files are disjoint.

**Leg C** (short): the step left open in `c12_63_holds`, then `Remaining2.lean` and the axiom prints. It can run
in parallel with A and B; it closes when they do.

**Kill criteria.**
- Each shape is its own `have` inside `exc57_closed` and `exc56_closed`, or better its own lemma: a failed shape
  is reported with its numeral.
- If `smooth23` resists, state it as a lemma with `Nat.factorization` and report it. It is pure Mathlib and cannot
  be false.
- Nothing is assembled with `sorry`. A partial result is the list of proved lemmas.

**Audit focus.**
1. **Each new field against its record.** The record is the `EXPERIMENTS` entry plus the referees' recordable
   statement: pr78 A for C12.56, pr80 A for C12.57, pr88 for C12.62, pr90 for C12.63 (i), pr76 for C12.55.
   Above all:
   - `Exc57` against C12.57's table, row by row;
   - `Cond56` against "m/9 composite with a prime factor other than 2 and 3";
   - C12.56's window m/12 and the omission of (9, 3, 27);
   - C12.58's upper bound 43 and C12.40's 57;
   - C12.46's strict 16·10⁶ < m < 10¹⁶.
2. **`c12_0` against XII2 §0.** The conclusion u + v = L must not be read as needing b mod 5 ≠ 1: a nice number
   forces it.
3. **`Rows`, `In59`, `In63` are built only from bare projections**, never from `c12_59` or `c12_63` (the risk of
   a circular proof).
4. **The axioms of `conj12_of_remaining2`.**

# Part 2: further discharges, ranked

Each item could be finished in a few hours by two to four provers, judged from the measured leg rates. "Kernel"
means `decide`, or a proved checker run by `decide` on a certificate; never `native_decide`.

1. **`c12_56` (C12.56): best by far.**
   - **What exists in Lean.** `Lumen.NineTranslates.nine_translates` (Combine.lean, with `Large.lean`,
     `Translate.lean`, `Nine.lean`, `Wall.lean`) is the whole collision theorem. Its type was printed on eventeo:
     given `classes m X A e`, X = 27y³, m = 9DH, 2 ≤ D, 7 ≤ H, 6z = 1 + Hw, `2 ∣ D → ¬2 ∣ X`, m > 16·10⁶ and
     `H ≤ 1333 → (2 ∣ D ∨ 3 ∣ D) ∧ ∃ u v, H·u = 1 + D·v`, it gives the m/12 window for every a.
   - **What is in writing.** One paragraph of `nine-translates/NOTES.md` ("Written application"), the divisor
     split:
     - D = the {2,3}-part of m/9 and H the rest; then H ≥ 7, because H has a prime factor ≠ 2, 3, 5;
     - or, when that part is 1, D = the least prime of m/9 and H = m/9/D; then H² ≥ m/9 > 1333², so H ≥ 1334 and
       the second certificate is vacuous.
   - **The hard lemma.** The split itself: `Nat.factorization` or a 2,3-part via `Nat.exists_eq_pow_mul_and_not_dvd`
     twice.
   - **Kernel:** no computation.
   - **Size.** About 150–250 lines plus the two copied files (237 lines; sha256 `Large.lean` `1d9fdcf7…`,
     `Combine.lean` `6e63989f…`, compiled unmodified with exit 0).
   - **Blueprint.** It is the skeleton `F12S/sketch/C56.lean`, compiled:
     - `split56`: the split, with `Nat.Coprime 6 H` and the certificate;
     - `classes_of56`: from (Q, |T|) ∈ `NineCls` and Q·x³ = 9mA + T to `HeavyNine.classes`, with y = x/3 and
       e = sign T;
     - `odd_X`: 2 ∣ D ⇒ m even ⇒ x odd, since gcd(x², m) = 9;
     - `c12_56_holds`, with the field's exact type: Bézout from `Nat.Coprime`, then `nine_translates … a`, then
       `Z_eq_lab`.
   - **Legs.** One prover, or two (split and classes ∥ final). Audit: the split against NOTES, the hashes.
2. **`c12_0` ([C12], C12.0).**
   - **What it needs.** n = a·R_u·b^v + c·R_v (R_s = (b^s − 1)/m).
     - Low end: n ≡ c·R_v ≡ −c/m (mod b^v), so the low v digits of n² and n³ are the residues y, z of `LowOK`.
       This is in reach with role Y's `yLow_spec`/`zLow_spec`, which prove the residues for n = x·rep, exactly
       this n.
     - Then nice ⇒ these 2v digits are distinct ⇒ `JGe`.
     - u + v = L is `PropV`'s `nice_len` length count, with b ≢ 1 (mod 5) forced.
   - **The hard lemma.** The high end: the forced digits z₂+1 … u−3 of n² and z₃+1 … u−4 of n³ are those of (a/m)²
     and (a/m)³. It is a carry bound, showing that the error term c·R_v·… and the "−a·R_u" correction stay below
     one unit at position u − 3. This is elementary but fiddly, about 200–400 lines.
   - **Kernel:** no computation.
   - **Size.** About 400–700 lines, 2–3 provers. With it, `Remaining2` loses its most "foundational" field.
3. **`c12_57` (C12.57).**
   - **What exists in Lean.**
     - `Scaled.lean`'s `scaled` (the wall for H ∤ a₀) and `Short.lean`'s `small_four` (4·2^e·H, 7 ≤ H ≤ 255).
     - The H | a₀ "zero-residue chain" is in writing in `six-classes/NOTES.md`. But `Integral.lean`'s `placed`
       (already in the package) proves the zero case inside its two-case argument, for integral centres.
   - **What is in writing.** The placement section: integral and half-integral centres, and the splits for
     g = 3, 7 (m/g = R·U, least prime p ≤ 2000 or not), g = 8 and g = 4 (R = 1, 2 against R ≥ 4, H ≤ 255 against
     ≥ 256). It is like c12_70's §4, about twice the size.
   - **The hard lemma.** The half-integral centres, which `placed` does not provide. Expect one new engine lemma
     (about 150–300 lines), adapted from `scaled` + `placed`.
   - **Kernel:** no computation.
   - **Size.** About 900–1,500 lines, 3–4 provers.
4. **`c12_69` (C12.69), its certificate only.**
   - **The size.** 6,416 cases (72, 512 and 5,832 for h = 3, 4, 9) of exact integer interval tests. Integers are
     about m ≤ 10⁹ squared, so up to about 10¹⁸–10²⁷. A proved checker run by `decide` on a 6,416-entry list is
     plausible: kernel GMP arithmetic, perhaps 10⁵–10⁶ reductions.
   - **Why it ranks low.** The certificate discharges nothing alone. The field also rests on the 199 margins of
     its ledger (Fejér/sinc constants, interval arithmetic with transcendental functions) and on SL §5 and XII15
     lemmas.
   - Worth it only as a stepping stone: 2 provers for the checker, then unknown.
5. **`c12_68` (C12.68), the table computation.**
   - **The size.** 43,456 inputs. Each is an inequality involving the origin cost O of (2), which contains sinc²
     and π, plus NB's constants and caps.
   - **Kernel.** It needs rational bounds for sin and π, possible in Mathlib (`Real.pi_gt_d6`, Taylor bounds), but
     43,456 rows of them by `decide` is not realistic without a verified interval library. Not a few-hours job.
6. **`c12_65a` (C12.65 (a)).**
   - **What it needs.** Square labels (XII5 Lemma 1(a), (b), with the k = 1 carry), XII15 Lemmas A and B(b), (d)
     (the collision address test), and a Fejér tent-sum positivity with margin 0.0019589 at 16·10⁶: real analysis
     with explicit constants.
   - Stage 2 gives only the cube half. Not a few-hours job; 4–8 legs, unknown.

**Not listed, and why.**
- The computed whole-base rows (C12.58, C12.40, C12.35's e = 16–18, C12.46, C12.37's e = 24–29, C12.1, C12.9,
  C12.44) are each 10⁵–10⁹ digit-ends: beyond the kernel.
- The Fourier-analytic rows (C12.32, C12.34) are written but long, and unknown.

# Rule log

- Every compile ran on eventeo under the shared lock at `nice -n 15`, one process at a time.
- Nothing ran on ivory beyond reading and writing; nothing was written under `/tmp`.
- `keep-up.*` was not touched, and nothing of mine is left running.
