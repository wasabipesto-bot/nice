# F12S: the next level of `c12_55` (no nice two-run number for m ≥ 9·10¹²)

Written 2026-12-20, 03:52–03:58 UTC (times from `date -u`), by one designer, alone. It changes no file of
`F12S/conj12s/`.

**Sources read:**
- `EXPERIMENTS.md` C12.53, C12.54, C12.55 and the entries they cite (C12.39, C12.43, C12.45, C12.47, C12.48, C12.49);
- `contrib-checks/pr72/CHECK-C.md` §1 (the leaf tree at 10¹⁴) and `pr76/CHECK-C.md` §1 (what changed at 9·10¹²);
- `PUSH24/XII16/PROOF.md` §0, §6 (Theorems L, L₀, L⁺, Proposition L′) and §7 (Corollary 12);
- `contrib/lumen/divisor-ranks/PROOF.md` §§4–5 (the synthesis C12.55 itself, with §5.1–§5.3, the three re-proofs).

**The compiled sketch.** `F12S/sketch/C55.lean` (157 lines, sha256 `d71fce89…`) compiled with exit 0 on eventeo in
`~/research/f12s-design/`, under `~/research/pr-lean.lock`, against the package build `~/research/f12s-na/build`.
- It contains the definitions, the six new fields and the assembly lemmas, 8 of them with `sorry`.
- **`c12_55_holds` is proved, with exactly the field's type, from those lemmas.** That includes the whole unit,
  class and 7·2^i dispatch of the top level.
- Also proved there: `seven_range`, `window_of_window20`.

## 0. Findings first

**No misfit in ranges or joints.** I checked every threshold against 9·10¹² in exact integers.

| leaf | input | needed at m ≥ 9·10¹² | recorded | fits |
|---|---|---|---|---|
| 0 | Proposition V | 5 ∣ m or m ≡ 2 (4) | any m | yes (`propV_holds`) |
| 4 | 3^j | j ≥ 28 (3²⁷ = 7.6·10¹²) | C12.35, e ≥ 16 | yes |
| 4 | 4·3^j | j ≥ 26 (4·3²⁵ = 3.4·10¹²) | C12.38, j ≥ 14 | yes |
| 4 | 2^i | i ≥ 44 (2⁴³ = 8.8·10¹²) | C12.37, e ≥ 24 | yes |
| 4 | 3·2^i | i ≥ 42 (3·2⁴¹ = 6.6·10¹²) | C12.41, i ≥ 23 | yes |
| 4 | 9·2^i | i ≥ 40 (9·2³⁹ = 4.9·10¹²) | C12.40, 21 ≤ i ≤ 57; C12.39, i ≥ 58 | yes, joint 57/58 tight |
| 4 | 2^i·3^j, i, j ≥ 3 | m ≥ 9·10¹² | C12.46 (< 10¹⁶), C12.45 (≥ 10¹⁶) | yes, joint 10¹⁶ tight |
| 3 | 3P, 4P, 8P, 9P | P ≥ m/9 ≥ 10¹² | C12.16 (with C12.15 E), C12.32, C12.34, C12.13 | yes |
| 3, 5–7 | Theorem L₀ + L′ | m ≥ 9·10¹² | from 1.02·10¹⁰ | yes |
| 5 | g = 9, 7 ≤ m₆ ≤ 10,560 | R = m/(9H) ≥ 7,000·H | 9·7,000·10,560² = 7,025,356,800,000 < 9·10¹² | yes (holds to H = 11,952) |
| 6 | (4; 2; 16) | N = √m ≥ 3·10⁶ | the re-proof's sweep is checked at N ≥ 3·10⁶ | yes |
| 7 | 7·2^i | i ≥ 41 (7·2⁴⁰ = 7.70·10¹² < 9·10¹² < 7·2⁴¹) | the re-proof, i ≥ 41 | yes, joint tight |

**There are no upper joints.** C12.55 is one argument for every m ≥ 9·10¹².
- The joints at 10¹⁴, 10¹⁶, 2·10¹⁷ and 10^72,000 belong to the superseded syntheses: C12.53 (S1)–(S3), C12.43 and
  C12.26. C12.55 uses none of them.
- Inside C12.55 the only regime changes are the two row joints in the table above.
- **The "extended form" of pull request 68** (C12.49 used at 10¹⁶ in C12.53 (S2), outside its recorded 2·10¹⁷) is
  **not used here**. Its counterpart is the re-proof §5.3 at 9·10¹², which is recorded inside C12.55.

**Three cautions** for transcribing the record (none breaks the chain):

1. **Three of the new fields have no record ID of their own.** These are the re-proofs at 9·10¹²:
   - §5.1, the g = 9 collision with R ≥ 7,000·H;
   - §5.2, (4; 2; 16) at the bar;
   - §5.3, 7·2^i for i ≥ 41.

   They are recorded only as a clause of C12.55 ("Re-proved at 9·10¹²: …"), under C12.55's label: logic checked
   twice, the tight inequalities in exact arithmetic by both referees, third reading pr76 C. Two of them cite
   threshold-free algebra, C12.47 §§1.2–4 and C12.49 §§1–5, which C12.55's entry lists under **"Not checked"**
   ("cited as read there", i.e. in the pr64 and pr68 reports, at 10¹⁶ and 2·10¹⁷). The third reading re-derived the
   size uses at 9·10¹² and parts of the algebra.
   - The fields cite "C12.55 §5.1 / §5.2 / §5.3".
   - If the coordinator wants one record per field, these three should get entries of their own (C12.55a–c).
2. **§5.3 is a pair statement, not a whole-base row.** Its form is C12.49's: in a nice two-run word at
   m = 7·2^i, no run of length ≥ m/10 has a digit with gcd(x², m) = 7. It closes the base only together with:
   - the classification;
   - (4; 2; 16), which is Leaf 6;
   - the L₀ table for the other g = 4 and g = 8 classes.

   The field `c12_55s` is therefore pair-shaped, and the assembly applies it to the longer run, exactly as pr72 C
   Leaf 7 does. A field "no nice two-run number at 7·2^i, i ≥ 41" would be a stronger statement than the record.
3. **(4; 2; 16) needs A odd.** C12.47's statement has "x³ = 2mA + 8ε, A odd". The field `c12_55f` therefore
   carries gcd(2, A) = 1, which the coprime classification supplies (Q = 2).

**One design choice (say if you want the other).** C12.55 as recorded takes units and the classification from
C12.54 (a), (b), from 9·10¹².
- The design instead **reuses the existing fields `c12_62` (units) and `c12_63i` (classification)**. Their range,
  m ≥ 10⁹, contains [9·10¹², ∞).
- They do not depend on C12.55, so there is no circularity.
- Their evidence is no weaker: each was checked twice, with a third reading at 10⁹ (pr88 C).
- This saves two fields. The recorded route would add `c12_54a` and `c12_54b`, with the same statements as
  `c12_62` and `c12_63i` but with 9·10¹² in place of 10⁹.

## 1. Definitions (in `C55.lean`)

- **`m6 m`.** m₆ = m/(2^{v₂(m)}·3^{v₃(m)}), defined through `Nat.factorization`.
- **`Window20`.** C12.55 §5.1's window: equal labels in every m/20 positions. It implies `Window`
  (`window_of_window20`, proved).
- **`Pow3W m B c`.** m = 3^f·W with 3 ∤ W, W ≤ B and a side condition c(f, W).
- **`TabL g Q T m`.** The table of XII16 Theorem L with the constants of Proposition L′, row by row:

| class | shapes (P prime) |
|---|---|
| (3; 1; 9) | 3P; 3·2^e |
| (4; 1; 8) | 4P; 8P; 2^e |
| (4; 1; 16) | 4P |
| (4; 2; 16) | 4P; 8P; 2^e·H, e ≥ 4, H odd ≤ 2,177 (L′) |
| (7; 1; 49) | 7·2^e |
| (8; 1; 64) | none |
| (9; 1; 27), (9; 3; 27) | 9·2^e; 3^f·W, f ≥ 3, 3 ∤ W, W ≤ 2,688 |
| (9; 1; 54) | 3^f·W, 3 ∤ W, (4 ∣ W or (W odd, f ≥ 3)), W ≤ 10,560 (L′) |
| (9; 2; 27) | 9P; 2^e·3^f·H, f ≥ 2, (e, f) ≠ (0, 2), gcd(H, 6) = 1, H ≤ 2,688 (L′) |
| (9; 2; 54) | 9P; as (9; 1; 54) |

**What is left out of the table.** The parenthetical "(and then A is even)" at (4; 1; 8), 2^e is omitted, which
makes the field weaker. So are the classes with g ∈ {2, 5, 6}, because the field is stated under `Adm` for the
eleven classes; L₀ itself is stated for all 15.

**Reused definitions:** `IsGP`, `IsGPow2`, `IsPow2`, `Adm`, `Rel`, `ElevenT`, `gN`, `Long`, `lab`, `Window`,
`NoTwoRun`, `TwoRunNice`.

## 2. The fields

### New (6)

| field | record | statement (short; exact in `C55.lean`) | evidence |
|---|---|---|---|
| `c12_43L0` | C12.43: XII16 Theorem L₀ + Proposition L′ (§6) | m ≥ 1.02·10¹⁰, `Adm`, 1 ≤ x < m, `Rel` with gcd(Q, A) = 1, class in `ElevenT`, `Long` → `TabL g Q \|τ\| m` | written, checked three times |
| `c12_39` | C12.39 (`nine-dyadic/`, pr54) | i ≥ 58 → `NoTwoRun (9·2^i + 1)` | written, checked twice + third check of its finite ingredient |
| `c12_45` | C12.45 (`smooth-interior/`, pr60) | i, j ≥ 3, 2^i·3^j ≥ 10¹⁶ → `NoTwoRun` | written, checked three times |
| `c12_55n` | C12.55 §5.1 (`divisor-ranks/` §5.1, `Hit.lean` `nine`) | m ≥ 9·10¹², g = 9, class in `ElevenT` with g = 9, 7 ≤ m₆ ≤ 10,560 → `Window20 m x³` | recorded inside C12.55; collision step in Lean |
| `c12_55f` | C12.55 §5.2 (with C12.47 §§1.2–4, §4.1 cited) | m ≥ 9·10¹², `Adm`, g = 4, 2x³ = 4mA + τ, \|τ\| = 16, A odd → ¬`Long` | recorded inside C12.55 |
| `c12_55s` | C12.55 §5.3 (with C12.49 §§1–5 cited) | i ≥ 41, a nice two-run word in base 7·2^i + 1: no run with 10·length ≥ m whose digit has gcd(x², m) = 7 | recorded inside C12.55 |

### Reused (no duplicates)

- From `Rows`: `c12_15E`, `c12_16`, `c12_32`, `c12_34`, `c12_13`, `c12_37`.
- From `In59`: `c12_0`, `c12_35`, `c12_38`, `c12_40`, `c12_41`, `c12_46`.
- From `In63`: `c12_62` and `c12_63i`, passed as explicit hypotheses of types `F62` and `F63i`, never as `In63`,
  which contains `c12_55` itself.
- Theorems: `propV_holds`, `g_gt_one`, `not_long_of_window`, `endpoints`.

### The next structure of remaining hypotheses

It **loses `c12_55` and gains the 6 new fields**. `toRemaining` sets
`c12_55 := c12_55_holds (rows R) (in59 R) R.c12_62 R.c12_63i (in55 R)`, with bare projections elsewhere, as for
`Remaining2`.

## 3. The assembly

**The case tree**, implemented by `c12_55_holds` (proved) and the lemmas below:
1. ¬`Adm` → `propV_holds`.
2. m₆ = 1 → `smooth_rows` (Leaf 4).
3. Otherwise take the longer run's digit x (`long_run`, via [C12] and `endpoints`).
   - x a unit → `c12_62`.
   - Otherwise `c12_63i` puts x in a class.
     - If g = 7 and m = 7·2^i → `c12_55s` on that run (`seven_range` gives i ≥ 41).
     - Else `class_digit` (Leaves 3, 5, 6):
       - (4; 2; 16) → `c12_55f`;
       - g = 9 with 7 ≤ m₆ ≤ 10,560 → `c12_55n` → `Window` → `not_long_of_window`;
       - otherwise `c12_43L0` → `TabL`:
         - m₆ > 10,560 → `tab_big` → `gp_closed`;
         - else `m6_ge7`, then `tab_small` leaves only the three cases already handled.

| lemma | content | est. lines |
|---|---|---|
| `long_run` | [C12] (`c12_0`): u + v = L, so the longer run has 10·length > m; its digit is long (∃-form of `JGe`/`KGe`); not 0 or m (`endpoints`) | 50–70 |
| `m6_one`, `m6_ge7`, plus the helper `m6_eq` (m₆(2^e·3^f·H) = H when gcd(H, 6) = 1) | factorization bookkeeping; m₆ ⊥ 30 under `Adm` | 80–140 |
| `smooth_rows` | m = 2^i·3^j: i = 0 (`c12_35`), i = 1 (contradicts `Adm`), i = 2 (`c12_38`), j = 0 (`c12_37`), j = 1 (`c12_41`), j = 2 (`c12_40` / `c12_39` at i ≤ 57 / ≥ 58), i, j ≥ 3 (`c12_46` / `c12_45` at 10¹⁶) | 120–180 |
| `gp_closed` | 3P (`hypH_of_E` + `c12_16`), 4P, 8P, 9P with P ≥ 10¹² | 30–50 |
| `tab_big` | every non-G·P cell has m₆ ≤ 10,560 | 100–160 |
| `tab_small` | for 2 ≤ m₆ ≤ 10,560 and m ≥ 9·10¹²: G·P is impossible (m₆ = P > 10,560), and the H = 1 cells contradict m₆ ≥ 2 | 100–160 |
| `class_digit` | the dispatch above | 80–120 |

**Total:** 8 open lemmas (plus `m6_eq`), about 560–880 lines.

**Where it could get stuck:** `m6` via `Nat.factorization` (`tab_big`, `tab_small`, `m6_one`). The fallback is to
define m₆ by `Nat.ord_compl` twice and prove `m6_eq` once; everything else uses only `m6_eq`.

**Legs** (new files `F12S/C55/*.lean`; nothing audited edited):
- **Leg 0** (skeleton, 15 min): split `C55.lean` into `Defs.lean` (§1, the fields `In55`, `F62`, `F63i`),
  `Smooth.lean` (`m6_*`, `smooth_rows`), `Table.lean` (`tab_big`, `tab_small`, `gp_closed`), `Assembly.lean`
  (`long_run`, `class_digit`, `c12_55_holds`) and `Remaining4.lean`. Compile with `sorry`.
- **Legs 1–3 in parallel:**
  - Leg 1: `Smooth.lean`.
  - Leg 2: `Table.lean`.
  - Leg 3: `long_run` and `class_digit`.

  `m6_eq` goes first in leg 1; legs 2 and 3 import it as `sorry` until leg 1 lands it.
- **Leg 4:** `Remaining4.lean`, the axioms of `conj12_of_remaining4`.
- **Kill criteria.** Each shape case is its own `have` or lemma. A failing case is reported with its numeral; the
  margins are large everywhere: the tightest is 9·10¹² against 7.03·10¹² at the g = 9 size, which is a field
  hypothesis and not proved here. Nothing is assembled with `sorry`.

## 4. Audit focus

1. **`TabL` against XII16 §6**, row by row, with Proposition L′'s three lowered constants (2,177; 2,688; 10,560
   in both cases of the |τ| = 54 rows). Check also that (8; 1; 64) has no shape and that 9·2^e is only in the
   (9; 1; 27) / (9; 3; 27) row.
2. **`c12_43L0` against Theorem L₀:** threshold 1.02·10¹⁰; hypotheses g = gcd(x², m) and gcd(Q, A) = 1; the
   restriction to the eleven classes under `Adm` (a weakening).
3. **The three C12.55 re-proof fields against divisor-ranks §5.1–§5.3:**
   - §5.1's m/20 window and m₆ range;
   - §5.2's A odd and the bar;
   - §5.3's pair form ("no run ≥ m/10 with gcd 7") and i ≥ 41.
4. **The reuse of `c12_62` and `c12_63i` in place of C12.54 (a), (b):** the choice above. Check that the
   assembly never receives `In63` (which holds `c12_55`), only its two projections.
5. **`m6` against XII16's m₆**, and the row ranges of `smooth_rows`: j ≥ 28, j ≥ 26, i ≥ 44, i ≥ 42, i ≥ 40, and
   the 57/58 and 10¹⁶ joints.

## 5. A note for the next discharge

`c12_55n` is dischargeable at once, as `c12_56` was. `divisor-ranks/Hit.lean` (266 lines, sha256 `1253ecde…`,
namespace `Lumen.RankHit`) proves `nine`. Its hypotheses are:
- `classes m X A e` and e = ±1;
- X = 27y³ and m = 9RH;
- 7 ≤ H and 6z = 1 + Hw;
- 7000·H ≤ R, 2 ∣ R ∨ 3 ∣ R, and 2 ∣ R → ¬2 ∣ X.

It gives the m/20 window with `HeavyNine`-style `Z`. With H = m₆ and R = m/(9H) = 2^{v₂}·3^{v₃−2}, every hypothesis
follows as in C56: R > 1 because m > 9H, and the size from m ≥ 63,000H². That is about 100–150 lines, using the
same `split56`-style lemmas.

## Rule log

- Every compile ran on eventeo under the shared lock at `nice -n 15`, one process at a time.
- Nothing ran on ivory beyond reading and writing, apart from one short `python3 -I` integer check of the
  thresholds.
- Nothing was written under `/tmp`; `keep-up.*` was not touched, and nothing of mine is left running.
