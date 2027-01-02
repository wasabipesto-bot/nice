# Compile 2027-01-02b (pull requests 374, 376, 378)

Recorded by the research coordinator at 2027-01-02 14:55 UTC from the compile agent's returned text (the agent's own write of this file was declined by its harness); the report's text is unchanged. Checked against the files beside it before recording: 16 logs (13 modules, 3 check files), every one ending in `rc 0`, none with a warning or `sorry`; the 13 hashes of `logs/local-sha.txt` equal those of `logs/remote-sha.txt`; the 44 axiom lines of the three check logs name only `propext`, `Classical.choice` and `Quot.sound` (one of them only two of the three); every declaration this report gives in full stands in the check logs word for word.

## Summary
- **Result:** all 13 contributed modules and the 3 check files exit 0 with 0 warnings, under warnings as errors.
- **Theorem counts:** 13, 18 and 13, as in the assignment. Definitions and structures: 13, 16 and 4.
- **Axioms:** all 44 theorems use only axioms among the three standard ones. The only exception in form is `Lumen.ParentCount.radix`, which uses [propext, Quot.sound] (a subset).
- **The two points left by the referees:** `FDTree` uses `induction … using Nat.twoStepInduction` with case names `zero`, `one` and `more k _ ih`, and it compiles. `FDQuota` uses `div_le_div_of_nonneg_left (by positivity) (by positivity) …` in that argument order, and it compiles.
- **Versions:** Lean 4.36.0 and Mathlib fc4f59e5 (the folder's toolchain).
- **Working copy:** at 9895e56b. The assignment's commit 39288354 is an ancestor. The three topic folders show no diff between the two.
- **Load:** every compile call ran `uptime`; the load average stayed at or below 0.28.
- **Last round's builds intact:** before this batch the counts were unchanged (common 126/143, `sep264/` 284/333, `sep330/` 8/10, `sep338/` 28/33, `joint335/` 8/11). `sep264/build/LPRecord.olean` is present and its source sha is 72c277e432a557b1, as in my last report. `FVGrid` in `sep338/` is also intact (f1f8a180ea0907eb).

### Pre-checks
- **Rule-5 scan of the 13 files:** no hits. There are no string literals and no comments apart from the contributor line.
- **Contributed scripts:** the three `reproduce.sh` were read, not run. Each offers `lake exe cache get` behind a variable and a `git fetch` of pull-request heads from the project repository. Neither was done. None of the three regenerates the extracted statement file.
- **`check.py`:** standard library only.
- **Nothing suspicious.**
- **Example file:** no NOTES ends with a Lean block, so there is none.
- **Mathlib imports:** no module imports Mathlib by name.
- **Build order:** the imports form a straight chain, SGStrip (imports LPRecord) → … → FDQuota. The given order needed no correction.
- **Name collisions:** none of the 16 new names exists in any folder on the path, including the 2026-12-28 folder.
- **Source hashes:** 13 local and 13 remote, all matching. The imported `LPRecord` matches the working copy; its closure was checked in the last batch.

### Build location and module counts
- **Built in:** `sep264/`, with search path `sep264/build` : common : Mathlib.
- **Counts:** `sep264/` went from 284/333 to 297/349 (13 modules plus 3 check oleans). The common folder (126/143), `sep330/` (8/10), `sep338/` (28/33) and `joint335/` (8/11) are unchanged.

### Cited declarations
- **374:** `Lumen.FirstClean.clean_count`, `Lumen.FirstClean.unique_labels`, `Lumen.FirstClean.digits`, `Lumen.LongPortions.from_inside` and `Lumen.LongPortions.branching`.
- **376:** `Lumen.ChildMatch.injective` and `Lumen.LongPortions.branching`.
- All are printed in the logs and are identical to earlier batches.

### What is only in the logs, and file format
- The full printouts of all declarations given below in ordinary mathematics, and of the cited declarations, are only in the logs.
- Per file below: exit / warnings / seconds / first 16 hex digits of the sha256.

## 374 (`Lumen.SplitGap`)
**Per file:**
- SGStrip 0/0/14.9/d21ef871418f6e1d; SGCount 0/0/3.8/2cad385ce6b0503a; SGGuard 0/0/2.6/99d36a0f95ff760f
- SGStart 0/0/2.3/05da655baec16521; Check374 (ours) 0/0/2.1/89bc0bcfe9a830db

**In full (as Lean prints them):**
- `def Lumen.SplitGap.leftEdge : ℝ := (2 / 3 - 1 / 1000) ^ 2`
- `def Lumen.SplitGap.rightEdge : ℝ := (2 / 3 + 1 / 1000) ^ 3`
- `def Lumen.SplitGap.strip : ℝ → ℝ → Finset ℕ := fun x y => Finset.Icc ⌊x⌋₊ ⌊y⌋₊`
- `def Lumen.SplitGap.seeds : ℝ → Finset ℕ → Finset (ℕ ⊕ ℕ) := fun B D => {e ∈ Lumen.FirstClean.clean B D | B / 8 ≤ ↑(Lumen.FirstClean.cubeDigit B e) ∧ Sum.elim (fun x => ↑(Lumen.FirstClean.squareDigit B e) + 1 ≤ B * Lumen.SplitGap.leftEdge) (fun x => B * Lumen.SplitGap.rightEdge ≤ ↑(Lumen.FirstClean.cubeDigit B e)) e}`
- `structure Lumen.SplitGap.InRange (B : ℝ) (P : ℕ) : Prop`, fields: `low : B / 8 ≤ ↑P`, `high : ↑P + 1 ≤ B`
- `structure Lumen.SplitGap.Guard (q B : ℝ) (P Q : ℕ) : Prop`, fields: `fast : Lumen.SplitGap.InRange B P`, `slow : Lumen.SplitGap.InRange B Q`, `side : q = 3 / 2 ∧ ↑P + 1 ≤ B * Lumen.SplitGap.leftEdge ∨ q = 2 / 3 ∧ B * Lumen.SplitGap.rightEdge ≤ ↑P`
- `Lumen.SplitGap.cost : ∀ {B : ℝ}, 10000 ≤ B → ∀ (D : Finset ℕ), ↑(Lumen.FirstClean.clean B D).card ≤ ↑(Lumen.SplitGap.seeds B D).card + B / 200`
- `Lumen.SplitGap.count_seeds : ∀ {B : ℝ} {D : Finset ℕ}, Lumen.FirstMass.threshold ≤ B → ↑D.card ≤ 3 / 10 * B → B / 100 ≤ ↑(Lumen.SplitGap.seeds B D).card`
- `Lumen.SplitGap.start_seeds : ∀ {D : Finset ℕ} {b : ℕ} {e : ℕ ⊕ ℕ}, 10000 ≤ ↑b → e ∈ Lumen.SplitGap.seeds (↑b) D → Lumen.SplitGap.Guard (Lumen.SplitGap.exponent e) (↑b) (Lumen.SplitGap.fastIndex (↑b) e) (Lumen.SplitGap.slowIndex (↑b) e) ∧ Lumen.LongPortions.Portion (Lumen.SplitGap.exponent e) (↑b) (Lumen.SplitGap.fastIndex (↑b) e) (Lumen.SplitGap.slowIndex (↑b) e) (Lumen.SplitGap.spanAt (↑b) e) ∧ Lumen.SplitGap.fastIndex (↑b) e ≠ Lumen.SplitGap.slowIndex (↑b) e ∧ Lumen.SplitGap.fastIndex (↑b) e ∉ D ∧ Lumen.SplitGap.slowIndex (↑b) e ∉ D`
- `Lumen.SplitGap.propagate : ∀ {B q : ℝ} {D H : Finset ℕ} {i b P Q : ℕ} {w : Lumen.FirstClean.Span}, Lumen.SplitGap.Guard q B P Q → Lumen.LongPortions.Descendant q B b P Q w D H i → Lumen.SplitGap.Guard q (↑b * B) (b * P + i) (b * Q + Lumen.ChildMatch.label q B b P Q i)`
- `Lumen.SplitGap.guard_slope : ∀ {B x q : ℝ} {P Q : ℕ}, Lumen.SplitGap.Guard q B P Q → 0 < B → ↑P ≤ x → x ≤ ↑P + 1 → Lumen.CurvedUnits.slope q (x / B) ≤ 2000 / 2003`
- `Lumen.SplitGap.gap1000 : ∀ {B q : ℝ} {P Q : ℕ} {w : Lumen.FirstClean.Span}, Lumen.SplitGap.Guard q B P Q → 100000 ≤ B → Lumen.LongPortions.Portion q B P Q w → 1000 * (Lumen.LongPortions.localSlope q B w + 16 / B) ≤ 1000 - 1`

**Other definitions:**
- `nearSquare B` = strip(B·leftEdge − 1, B(2/3)²).
- `nearCube B` = strip(B(2/3)³ − 1, B·rightEdge).
- `bottom B` = strip(B/8 − 1, B/8).
- `exponent`: 3/2 on left tags, 2/3 on right tags.
- `fastIndex` and `slowIndex`: the square digit or cube digit, according to the side.
- `spanAt`: `sq` or `cb`, according to the side.

**Other theorems:**
- `in_strip`: x ≤ i ≤ y implies i ∈ `Lumen.SplitGap.strip` x y.
- `strip_bound`: #strip ≤ y − x + 2, for 0 ≤ x ≤ y.
- `cube_lower`: cubeDigit ≥ B/8 − 1.
- `covering`: clean ⊆ seeds ∪ (tags with square label in nearSquare) ∪ (tags with cube label in nearCube ∪ bottom).
- `in_child`: InRange passes to the child bP + i, for i < b.
- `initial_portion` and `start_pool`: every tag's span is a `Portion` at the original labels.

**Notes:** no differences. The loss b/200 (for b ≥ 10000), at least b/100 seeds at the threshold with #D ≤ 0.3b, the slope bound 2000/2003, and 1000(a + 16/B) ≤ 999 for B ≥ 100000 all match.

## 376 (`Lumen.ParentCount`)
**Per file:**
- PCLevel 0/0/2.4/48d0d8091e5d3bc0; PCRows 0/0/2.5/1a69a7127445b4ab; PCPullback 0/0/2.3/750e12919d20a6f8
- PCPairs 0/0/2.2/291734fa913831da; PCAdvance 0/0/2.2/2b7a1cd96eb9ad77; PCSeeds 0/0/2.4/014d56529d0dcfd2; Check376 (ours) 0/0/2.1/3084b3b9c01bd9a4

**In full (as Lean prints them):**
- `structure Lumen.ParentCount.Node : Type`, fields: `P : ℕ`, `Q : ℕ`, `w : Lumen.FirstClean.Span`, `H : Finset ℕ`
- `structure Lumen.ParentCount.Live (q : ℝ) (B j : ℕ) (x : Lumen.ParentCount.Node) : Prop`, fields: `guard : Lumen.SplitGap.Guard q (↑B) x.P x.Q`, `shape : Lumen.LongPortions.Portion q (↑B) x.P x.Q x.w`, `size : x.H.card = 2 * j`
- `structure Lumen.ParentCount.Family (q : ℝ) (B j : ℕ) (X : Finset Lumen.ParentCount.Node) : Prop`, fields: `live : ∀ x ∈ X, Lumen.ParentCount.Live q B j x`, `fast : Set.InjOn Lumen.ParentCount.Node.P ↑X`, `slow : Set.InjOn Lumen.ParentCount.Node.Q ↑X`
- `def Lumen.ParentCount.sons : ℝ → ℕ → ℕ → Finset ℕ → Lumen.ParentCount.Node → Finset ℕ := fun q B b D x => Lumen.LongPortions.children q (↑B) b x.P x.Q x.w D x.H`
- `def Lumen.ParentCount.nextNode : ℝ → ℕ → ℕ → Lumen.ParentCount.Node → ℕ → Lumen.ParentCount.Node := fun q B b x i => have s := Lumen.ChildMatch.label q (↑B) b x.P x.Q i; { P := b * x.P + i, Q := b * x.Q + s, w := Lumen.ChildMatch.fast q (↑B) b x.P i, H := insert i (insert s x.H) }`
- `def Lumen.ParentCount.Edge : ℝ → ℕ → ℕ → Finset ℕ → Lumen.ParentCount.Node → ℕ → Prop := fun q B b D x i => Lumen.LongPortions.Descendant q (↑B) b x.P x.Q x.w D x.H i`
- `structure Lumen.ParentCount.Ready (q : ℝ) (B b : ℕ) (D : Finset ℕ) (x : Lumen.ParentCount.Node) : Prop`, fields: `count : ↑b / 200 ≤ ↑(Lumen.ParentCount.sons q B b D x).card`, `actual : ∀ i ∈ Lumen.ParentCount.sons q B b D x, Lumen.ParentCount.Edge q B b D x i`
- `def Lumen.ParentCount.originRow : ℕ → ℕ := fun B => (B + 7) / 8`
- `structure Lumen.ParentCount.Budget (T b B j : ℕ) (D : Finset ℕ) : Prop`, fields: `param : 60000 ≤ T`, `growth : (32 * T ^ 4) ^ 5 ≤ b`, `scale : b ≤ B`, `mask : ↑D.card ≤ 3 / 10 * ↑b`, `history : 1000 * (1000 + 4 * j) ≤ b`
- `def Lumen.ParentCount.selected : ℝ → ℕ → ℕ → Finset ℕ → Finset Lumen.ParentCount.Node → Finset Lumen.ParentCount.Node := fun q B b D X => Finset.filter (Lumen.ParentCount.Ready q B b D) X`
- `def Lumen.ParentCount.pairs : ℝ → ℕ → ℕ → Finset ℕ → Finset Lumen.ParentCount.Node → Finset ((_ : Lumen.ParentCount.Node) × ℕ) := fun q B b D X => (Lumen.ParentCount.selected q B b D X).sigma fun x => Lumen.ParentCount.sons q B b D x`
- `def Lumen.ParentCount.update : ℝ → ℕ → ℕ → (_ : Lumen.ParentCount.Node) × ℕ → Lumen.ParentCount.Node := fun q B b z => Lumen.ParentCount.nextNode q B b z.fst z.snd`
- `def Lumen.ParentCount.advance : ℝ → ℕ → ℕ → Finset ℕ → Finset Lumen.ParentCount.Node → Finset Lumen.ParentCount.Node := fun q B b D X => Finset.image (Lumen.ParentCount.update q B b) (Lumen.ParentCount.pairs q B b D X)`
- `def Lumen.ParentCount.tags : ℝ → ℕ → Finset ℕ → Finset (ℕ ⊕ ℕ) := fun q b D => {e ∈ Lumen.SplitGap.seeds (↑b) D | Lumen.SplitGap.exponent e = q}`
- `def Lumen.ParentCount.root : ℕ → ℕ ⊕ ℕ → Lumen.ParentCount.Node := fun b e => { P := Lumen.SplitGap.fastIndex (↑b) e, Q := Lumen.SplitGap.slowIndex (↑b) e, w := Lumen.SplitGap.spanAt (↑b) e, H := {Lumen.SplitGap.fastIndex (↑b) e, Lumen.SplitGap.slowIndex (↑b) e} }`
- `def Lumen.ParentCount.roots : ℝ → ℕ → Finset ℕ → Finset Lumen.ParentCount.Node := fun q b D => Finset.image (Lumen.ParentCount.root b) (Lumen.ParentCount.tags q b D)`
- `Lumen.ParentCount.exceptions : ∀ {q : ℝ} {b B j T : ℕ} {D : Finset ℕ}, Lumen.CurvedUnits.power q → Lumen.ParentCount.Budget T b B j D → ∃ E F, 2 * ↑T ^ 2 * (↑E.card + ↑F.card) ≤ ↑B ∧ ∀ (x : Lumen.ParentCount.Node), Lumen.ParentCount.Live q B j x → x.P ∉ E → x.Q ∉ F → Lumen.ParentCount.Ready q B b D x`
- `Lumen.ParentCount.pullback : ∀ {q : ℝ} {b B j T : ℕ} {D : Finset ℕ} {X : Finset Lumen.ParentCount.Node}, Lumen.CurvedUnits.power q → Lumen.ParentCount.Budget T b B j D → Lumen.ParentCount.Family q B j X → 2 * ↑T ^ 2 * (↑X.card - ↑(Lumen.ParentCount.selected q B b D X).card) ≤ ↑B`
- `Lumen.ParentCount.next_family : ∀ {q : ℝ} {b B j T : ℕ} {D : Finset ℕ} {X : Finset Lumen.ParentCount.Node}, Lumen.CurvedUnits.power q → Lumen.ParentCount.Budget T b B j D → Lumen.ParentCount.Family q B j X → Lumen.ParentCount.Family q (b * B) (j + 1) (Lumen.ParentCount.advance q B b D X)`
- `Lumen.ParentCount.next_count : ∀ {q : ℝ} {b B j : ℕ} {D : Finset ℕ} {X : Finset Lumen.ParentCount.Node}, Lumen.ParentCount.Family q B j X → ↑(Lumen.ParentCount.selected q B b D X).card * (↑b / 200) ≤ ↑(Lumen.ParentCount.advance q B b D X).card`
- `Lumen.ParentCount.grow : ∀ {q : ℝ} {b B j T : ℕ} {D : Finset ℕ} {X : Finset Lumen.ParentCount.Node}, Lumen.CurvedUnits.power q → Lumen.ParentCount.Budget T b B j D → Lumen.ParentCount.Family q B j X → Lumen.ParentCount.Family q (b * B) (j + 1) (Lumen.ParentCount.advance q B b D X) ∧ (↑X.card - ↑B / (2 * ↑T ^ 2)) * (↑b / 200) ≤ ↑(Lumen.ParentCount.advance q B b D X).card`
- `Lumen.ParentCount.start_family : ∀ {q : ℝ} {b : ℕ} {D : Finset ℕ}, 10000 ≤ ↑b → Lumen.ParentCount.Family q b 1 (Lumen.ParentCount.roots q b D)`
- `Lumen.ParentCount.start_count : ∀ {b : ℕ} {D : Finset ℕ}, Lumen.FirstMass.threshold ≤ ↑b → ↑D.card ≤ 3 / 10 * ↑b → ∃ q, Lumen.CurvedUnits.power q ∧ Lumen.ParentCount.Family q b 1 (Lumen.ParentCount.roots q b D) ∧ ↑b / 200 ≤ ↑(Lumen.ParentCount.roots q b D).card`

**Other theorems:**
- `row_bounds`: for B ≥ 10, B/8 ≤ originRow and originRow + 1 ≤ B.
- `row_offset`: an index i in range is originRow + (i − originRow), with the offset in range(B − originRow). Both subtractions are natural.
- `radix`: for r, s < b, bP + r = bQ + s implies P = Q and r = s.
- `next_live`: an Edge carries Live at (B, j) to Live at (bB, j + 1).
- `Lumen.ParentCount.member`: membership of pairs unpacks into x ∈ X, i ∈ sons, and an Edge.
- `same_slow`: equal slow labels among the sons force equal indices.
- `fst_inj` and `snd_inj`: update is injective in P and in Q on pairs.
- `in_advance`: every node of advance has a predecessor with an Edge.
- `root_live`: every root is Live at (b, 1).
- `tag_inj`: roots with equal P or equal Q come from the same tag.

**Notes:** no differences. The bounds 2T²(#X − #Y) ≤ B and #X′ ≥ (b/200)(#X − B/(2T²)) match, as do the Budget conditions and the start with b/200 roots in one orientation.

## 378 (`Lumen.FixedDepth`)
**Per file:**
- FDScale 0/0/2.2/1b76d25927b8ccbe; FDTree 0/0/2.1/e6ce349373878092; FDQuota 0/0/2.1/0b024c4de1eecbb4; Check378 (ours) 0/0/2.0/fcd95fff2e761ccc

**In full (as Lean prints them):**
- `def Lumen.FixedDepth.param : ℕ → ℕ := fun n => max 60000 (20 ^ (n - 1))`
- `def Lumen.FixedDepth.minBase : ℕ → ℕ := fun n => max ((700 * (10000 ^ 2) ^ 4) ^ 2) (max ((32 * Lumen.FixedDepth.param n ^ 4) ^ 5) (1000 * (1000 + 4 * n)))`
- `def Lumen.FixedDepth.level : ℝ → ℕ → Finset ℕ → ℕ → Finset Lumen.ParentCount.Node := fun q b D x => Nat.brecOn x (Lumen.FixedDepth.level._f q b D)`. This is the compiled recursion. The source equations are level 0 = ∅, level 1 = `Lumen.ParentCount.roots` q b D, and level (j+2) = advance q (b^(j+1)) b D (level (j+1)). Lean confirms them as `level_one` and `level_step`.
- `def Lumen.FixedDepth.quota : ℕ → ℕ → ℝ := fun b j => ↑b ^ j / (2 * 200 ^ j) + ↑b ^ j / 400 ^ j`
- `Lumen.FixedDepth.accounting : ∀ {b j n : ℕ} {m : ℝ}, j < n → Lumen.FixedDepth.quota b j ≤ m → Lumen.FixedDepth.quota b (j + 1) ≤ (m - ↑(b ^ j) / (2 * ↑(Lumen.FixedDepth.param n) ^ 2)) * (↑b / 200)`
- `Lumen.FixedDepth.population : ∀ {b n : ℕ} {D : Finset ℕ}, Lumen.FixedDepth.minBase n ≤ b → ↑D.card ≤ 3 / 10 * ↑b → ∃ q, Lumen.CurvedUnits.power q ∧ ∀ (j : ℕ), 1 ≤ j → j ≤ n → Lumen.ParentCount.Family q (b ^ j) j (Lumen.FixedDepth.level q b D j) ∧ Lumen.FixedDepth.quota b j ≤ ↑(Lumen.FixedDepth.level q b D j).card`
- `Lumen.FixedDepth.previous : ∀ {q : ℝ} {b j : ℕ} {D : Finset ℕ} {x : Lumen.ParentCount.Node}, 1 ≤ j → x ∈ Lumen.FixedDepth.level q b D (j + 1) → ∃ y ∈ Lumen.FixedDepth.level q b D j, ∃ i, Lumen.ParentCount.Edge q (b ^ j) b D y i ∧ Lumen.ParentCount.nextNode q (b ^ j) b y i = x`
- `Lumen.FixedDepth.original : ∀ {q : ℝ} {b : ℕ} {D : Finset ℕ} {x : Lumen.ParentCount.Node}, x ∈ Lumen.FixedDepth.level q b D 1 → ∃ e ∈ Lumen.ParentCount.tags q b D, Lumen.ParentCount.root b e = x`
- `Lumen.FixedDepth.all_nodes : ∀ {q : ℝ} {b j : ℕ} {D : Finset ℕ} {x : Lumen.ParentCount.Node} {R : ℕ → Lumen.ParentCount.Node → Prop}, (∀ e ∈ Lumen.ParentCount.tags q b D, R 1 (Lumen.ParentCount.root b e)) → (∀ (k : ℕ), 1 ≤ k → ∀ y ∈ Lumen.FixedDepth.level q b D k, R k y → ∀ (i : ℕ), Lumen.ParentCount.Edge q (b ^ k) b D y i → R (k + 1) (Lumen.ParentCount.nextNode q (b ^ k) b y i)) → x ∈ Lumen.FixedDepth.level q b D j → R j x`

**Other theorems:**
- `first_bound`: minBase n ≤ b implies threshold ≤ b.
- `at_least`: minBase n ≤ b implies 10000 ≤ b.
- `enough`: for j < n, 400^j ≤ param(n)².
- `step_budget`: for 1 ≤ j < n, Budget(param n, b, b^j, j, D) holds.
- `level_one` and `level_step`: the two recursion equations above.
- `initial`: quota b 1 = b/200.
- `balance`: (quota b j − b^j/(2·400^j))·(b/200) = quota b (j + 1).

**Notes:** no differences. T = max(60000, 20^(n−1)), b₀, one orientation for all 1 ≤ j ≤ n, and #X_j ≥ b^j/(2·200^j) + b^j/400^j all match.

## End state
- **Hold file:** `~/research/keep-up.compile-2027-01-02b` was removed at 14:52:44 UTC. The off script was not run; the coordinator shuts the machine down.
- **Folders and scripts:** no new folder and no new script. `onew264w.sh` was used as it is.
- **Never done:** lake update, cache get, a Mathlib build, git fetch, git changes, contributed scripts run, Lean on ivory, use of /tmp or /dev/shm, pkill or pgrep.
- **Rule slips:** none.
