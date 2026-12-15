# C6-PROGRAM: what the program part of a Lean proof of the pinned `conj6constructive` still needs

Assessment, one agent, alone, read-only, 2026-12-15, started 13:38 UTC, written by 13:48 UTC. No Lean was run, nothing was computed by
machine, eventeo was not used. The numbers in §1.3 are hand arithmetic from `F6A/conj6a/F6A/Defs.lean`; where they
overlap the design referee's table (`F6R/REFEREE.md` lines 126–135) they agree.

## Recommendation

Do not extend F6R below 36 and do not build a verified executor. Use the pinned `const` instruction. For every
admissible k < 36, the program jumps to a two-instruction block `const 0 n_k; halt`, where `n_k` is the root term
of the package that proves its property (`F6W.n13`, `C6K.n18`, `C6K2.k23n`, `F6A.root 35`, …). The program is a
Lean term, so the constant is a term, not a literal in a source file, and no proof ever evaluates it. His cost
model charges `1 + bits n_k` for the load. That is at most `1 + k·((b−2)/5 + 1)`, which follows from `n_k ∈ I b`.
This is far below b³. The run of each block is two `RAM.step`s, proved once, generically. Before the blocks, a
dispatch compares b with the 25 constants 2^k′ (`sub`, `sub`, `add`, `jz`). It falls through for k ≥ 36,
clears its three scratch cells, and enters F6R's audited segments, compiled at an offset. F6R is reused unchanged
through `main_run` and `reaches_prog`. The exponent stays 3, and C becomes 5191 (5190 plus the dispatch).
The program part is then **2 proving legs plus 1 audit leg, with no design document**: an addendum §14 to
`F6R/BLUEPRINT-F6R.md` is enough, and the first leg can write it. It can be proved now, conditionally on the
missing root properties (k = 25, 26, 27, 29–35), and closed with one short integration step when they arrive.
The real risks are not mathematical. (1) A tactic could make the kernel or the elaborator evaluate a huge
constant. (2) The final build imports every heavy kernel-check module, which means about 50 GB of `.olean` files on
one machine once k = 27 exists. (3) The packages are not yet Lake libraries, and their module names collide.

## 1. Where k ≥ 36 enters F6R, and what is needed for k ≥ 29 and for 27

### 1.1 Every use

The hypothesis `(hk : 36 ≤ k) (h4 : ¬ 4 ∣ k)` sits on 40 theorems. Only three of them use it for something
other than `1 ≤ k` or `3 ≤ k`, and all three go through `F6A.side_of_ge` (`F6A/conj6a/F6A/Params.lean:591`),
which gives the structure `F6A.Side k` (`Defs.lean:184`: `k12, h4, Fpos, s2, Vv, vm, oE, cs`).

| place (`F6R/conj6r/F6R/…`) | uses | for |
|---|---|---|
| `Arith.lean:266` `coef_lt` | `side_of_ge`, `coef_range` (hh, D*, T_ι < p) | cost: the Horner accumulator stays below 2^U |
| `Arith.lean:282` `hsum_lt` | `side_of_ge`, `m_dvd` (40 ≤ m), `coef_lt` | cost (loop 15) |
| `Arith.lean:309` `size_facts` | `Side.vm`, `.oE`, `.s2`, `coef_range`, `m_dvd` | m, L < 2^k; E + 3 ≤ L; 2 ≤ s; 2 ≤ m; N1 + s·3D² < 2^(4k) |
| `Run.lean:16` `passes_le` | `size_facts` | cost: every loop makes ≤ 2^k passes |
| `Run.lean:537` `loop7`, `:576` `loop9`, `:616` `loop11`, `:660` `loop13`, `:775`/`:791` `loop15` | `size_facts`, `passes_le`, `hsum_lt` | cost: accumulators below 2^U, U = k·2^k |
| **`Run.lean:808` `ops16`** | `1 ≤ ss k` from `size_facts` | **correctness**: `TTlast_eq` (`Arith.lean:225`) needs `1 ≤ s`; for s = 0 the program adds a second Horner term that the root lacks |
| all `opsN`/`loopN`/`segN` (`Run.lean:32–919`), `horner_iter` (`Blocks.lean:244`), `main_run` (`Run.lean:1016`), `prog_runs` (`Main.lean:22`) | `by omega` from `hk` | `1 ≤ k` (unit positive, `pp_pos`, `hh_eq`, `zz_eq`, `aa_eq`, `cc_eq`, `TT*_eq`) and `3 ≤ k` (8 ≤ 2^k in `loop5`, `loop15`) |
| `Main.lean:39` | `F6A.conj6_constructive k hk h4` | the root's **property**, not the program |

The fact lists themselves (`Spec.lean:72`, `facts`) and the cost bound `cost_sum` (`Run.lean:969`, needs only
`1 ≤ k`) do not depend on 36. So the program's output equals `F6A.root k` exactly when `1 ≤ s`. The cost bound
needs the size facts, and these follow from `Side k`. This matches the referee's interpreter: output = root at
k = 14, 15, 18, 19, 22, 23, 25, 26, 27 (s ≥ 1), and output ≠ root where s = 0 (k ≤ 11 and 13, 17, 21).

### 1.2 What would have to be re-proved (only if the generic program is wanted below 36)

Replace `(hk : 36 ≤ k) (h4 : ¬ 4 ∣ k)` by `(hS : F6A.Side k)` in `coef_lt`, `hsum_lt`, `size_facts` (the three
already start with `have hS := F6A.side_of_ge hk h4`). Make the same change in `passes_le`, the 17 `opsN`/`loopN`
statements, `horner_iter`, `seg0…seg16`, `main_run`, `prog_runs`. Every `by omega` for `1 ≤ k` becomes
`hS.k12`-based. This is a mechanical refactor of about 60 signatures. The statements change, so it needs a re-audit.
- **k ≥ 29:** in addition, prove `Side k` for k = 29, 30, 31, 33, 34, 35. Five of the eight fields are inequalities on
  numbers below 2^36, so `decide` or `norm_num` after unfolding works. The `cs` field contains
  `cstar k = Nat.findGreatest … (2^k)`, which must not be evaluated. Prove it as `side_of_ge` does
  (`Params.lean:619–627`: `cstar < 2^(k−1)` from `tnum ≤ 3`, valid for every k ≥ 3), with `ss + 1 ≤ 2^(k−1)` from
  `ss ≤ FF ≤ pp/5`. The F6X notes (`F6X/BLUEPRINT-F6X-NOTES.md`, 03:24) say `Side k` holds at all six. F6X will need
  these lemmas for its own digit lemmas anyway. The property then comes from `F6X.conj6_constructive_29`.
- **k = 27:** the same refactor, plus `Side 27` (my arithmetic: s = 20,234, m = 1,280, so every field holds). The
  property must then be about `F6A.root 27` itself. The S3 kernel check would have to check that number, or a
  shift-form term with a proved equation to `F6A.root 27`. That equation can only be proved symbolically: the kernel
  refuses `Nat.pow` above 2^24 result bits (`ASSESS/C6-KERNEL2.md`), and `cstar 27` is a `findGreatest` over 2^27.
  `F6A.root k` is the PR 6 block formula with M = p², f = c*, A = c₀, C = c_s, B = D* + p·B′, Δ = p·Δ′ (since
  `third` is affine mod p). So the equation is a generic lemma `F6A.root k = C6K2.rowRoot k (mm k) (ss k) …`. It
  needs `itree` = the Σ, shifts = powers, and `third` = affine mod p²: about 300–600 lines.

**Under the recommendation none of §1.2 is needed.** k = 27–35 are table entries like the others, and F6R is not
touched.

### 1.3 s(k) and sizes for 27 ≤ k ≤ 35 (hand arithmetic from `Defs.lean`)

| k | jj | m | γ·2^(k−j) | FF | s | E = s·m | L = ⌊(b+3)/5⌋ | root bits ≈ k·L |
|---|---|---|---|---|---|---|---|---|
| 27 | 8 | 1,280 | 4,718,592 | 25,899,827 | 20,234 | 25,899,520 | 26,843,546 | 7.25·10⁸ (referee: 724,775,726) |
| 29 | 7 | 640 | 37,748,736 | 99,824,435 | 155,975 | 99,824,000 | 107,374,183 | 3.11·10⁹ |
| 30 | 6 | 960 | 50,331,648 | 204,682,035 | 213,210 | 204,681,600 | 214,748,365 | 6.44·10⁹ |
| 31 | 8 | 1,280 | 75,497,472 | 414,397,235 | 323,747 | 414,396,160 | 429,496,730 | 1.33·10¹⁰ |
| 33 | 7 | 640 | 603,979,776 | 1,597,190,963 | 2,495,610 | 1,597,190,400 | 1,717,986,919 | 5.67·10¹⁰ |
| 34 | 6 | 960 | 805,306,368 | 3,274,912,563 | 3,411,367 | 3,274,912,320 | 3,435,973,837 | 1.17·10¹¹ |
| 35 | 8 | 1,280 | 1,207,959,552 | 6,630,355,763 | 5,179,965 | 6,630,355,200 | 6,871,947,674 | 2.41·10¹¹ (≈ 30 GB) |

All have s ≥ 2, m ≥ 40, E + 3 ≤ L, m < 2^k, L < 2^k. To recheck by machine: `F6A/f6a_lib.py` or
`F6R/referee/defs.py` + `sizes.py` (the referee's `size_facts` check ran only for 36 ≤ k ≤ 400).

## 2. The small exponents: dispatch and one block per exponent

### 2.1 The pinned machine, read literally

`const d v` costs `1 + bits v` (`Machine.lean:79` of the pin); `bits = Nat.size`. `add/sub/mul/div/mod` cost
`1 + bits x + bits y + bits r`, linear even for `mul`. There is no power instruction: b^E is a loop of E
multiplications (or ⌈log E⌉ squarings). `halt`, or running off the end of the list, makes `step` return `none`.
Then `RunsTo.done` applies at cost 0. So:
- **Loading a root costs 1 + bits n.** From `n ∈ I b = (range (b ^ rootBound b 2 3)).filter …`
  (`Basic.lean:66,82`) we get n < 2^(k·((b−2)/5+1)), so `bits n ≤ k·((b−2)/5 + 1) ≤ b²`. At k = 26 this is
  3.5·10⁸; at k = 35 it is 2.4·10¹¹. Both are negligible against b³.
- **Building a root by a formula** (C6M: `H·b^E + (b^E−1)/p + τ`; the block formula with the `lsum`/`itree`
  middle; F6R's PARAMS/POW/Horner) costs ≈ 0.04·k·b² in practice (referee, `REFEREE.md:126–140`). It needs loops
  of up to L ≈ b/5 multiplications on numbers of up to k·b/5 bits.

### 2.2 How each would be proved

- **(i) Verified executor.** It is infeasible for every formula block above k ≈ 15. At k = 26 the run is about
  4.7·10¹⁵ cost units (F6R's program, referee). The b^(L−3) loop alone is 1.3·10⁷ multiplications on numbers of up to
  3.5·10⁸ bits, and the kernel's whnf cache keeps every intermediate. Even at k = 17 that loop is 26,212
  multiplications on numbers of up to 2.2·10⁶ bits, so the cache would hold several GB. The measured kernel limits
  (`F6R/ASSESSMENT.md` §2(a); `ASSESS/C6-KERNEL2.md`) put this far out of reach. For k ≤ 15 an executor would work,
  but it is pointless there: a `const` is one step.
- **(ii) Symbolic, reusing F6R.** A parameterised "row program" for the block formula would use F6R's segment
  language and its width calculus. The power loops are F6R's `bPowBody`; the middle sum is a new Horner body with
  `mod M`. That is about 3–5 legs, with a new design. It is not needed.
- **(iii) Recommended: `const` + `halt`, proved symbolically once.** The lemma: if `p[o]? = some (.const 0 v)` and
  `p[o+1]? = some .halt`, then `RunsTo p ⟨o, m⟩ ⟨o+1, update m 0 v⟩ (1 + bits v)`. It is `step_op`
  (`F6R/Machine.lean:95`) followed by `RunsTo.done`. No kernel work on any number. Kernel effort per exponent is
  zero beyond what the property packages already did.

### 2.3 The table (one row per admissible k < 36)

"export now" means the theorem in the package. "needed" is the explicit-root corollary the assembly consumes. It
is always a one-liner over terms the packages already export, so it can live in the assembly package and no
audited package is edited.

| k | root term (block: `const 0 ⟨term⟩; halt`) | package, export now | needed corollary (shape §3) |
|---|---|---|---|
| 3, 5, 6, 7, 13 | `F6W.n3`, `n5`, `n6`, `n7`, `n13` | F6W `src/F6W<k>.lean`: `F6W.witness_k` (∃ only); `F6W.diverse<k>` + `Lumen.Small.atPin` give it at the numeral base 8, 32, 64, 128, 8192 | `rw [show (2:ℕ)^k = … by norm_num]; exact atPin F6W.diverse<k>` |
| 9, 10 | `Lumen.Small.n9`, `n10` | `AtPin.lean` (in F6W, F6W2, `contrib-checks/pr11`): `output512`, `output1024`, explicit at base 512, 1024 | same rewrite |
| 11, 14, 15 | `F6W.n11`, `n14`, `n15` (hex literals of ≤ 98 k bits, already in the sources) | F6W2 `src/F6W<k>.lean`: ∃ only; `F6W.diverse<k>` | as for F6W |
| 17, 18, 19 | `C6K.n17`, `C6K.n18`, `C6K.n19` | F6K `C6K/Witness.lean:13–18`: ∃ only, built from `C6K.ok2_sound k _ _ _ (by norm_num) C6K.ok<k>`, which is explicit at base `2^k` | `C6K.ok2_sound k _ _ _ (by norm_num) C6K.ok<k>` |
| 21, 22, 23 | `k21n`, `k22n`, `k23n` (= `C6K2.rowRoot …`; top-level names today) | `ASSESS/c6kernel2/C6K2/Final<k>.lean`: ∃ only, built from `C6K2.chain_sound' …`, explicit; being packaged as F6K2 "with explicit-root theorems" | the second component of the existing term |
| 25, 26 | `C6K2.rowRoot` rows (F6K2 runs) | not yet | same shape |
| 27 | whatever S3 checks (a PR 6 / C6A row as `rowRoot`, or the interval certificate's root) | not yet | same shape; **no equation to `F6A.root 27` is needed on this route** |
| 29, 30, 31, 33, 34, 35 | `F6A.root k` | F6X target `F6X.conj6_constructive_29` | instantiate at each k |

### 2.4 Dispatch

The code `DISP` has one block per key k′ in the table, in increasing order:
`const c 2^k′; sub t b c; sub u c b; add t t u; jz t (pc of block k′)`.
After the last key: `const t 0; const u 0; const c 0`, then fall through into `compileFrom o segs`. This needs no
LOG, because it compares b itself. Scratch cells (for example 100–102) lie above F6R's 66 cells. Clearing them
restores `(RAM.initState [2^k]).mem` exactly (funext). That memory is what `main_run`'s `init_facts` and `init_wb`
need, since `WB (wAt 0)` forces every cell except 0 to be 0.

Two lemmas, by induction over the key list:
- **miss:** if b ∉ {2^k′}, the chain reaches the end with memory restored, at cost
  ≤ Σ (37 + 3·(1 + 2(k+2)) + (k+3)) ≤ 25·(10k + 61) + 3 ≤ 250k + 1600;
- **hit:** if b = 2^(key i), it jumps to block i at cost ≤ 250k + 1600. Earlier keys miss because
  `Nat.pow_right_injective`.

### 2.5 Program layout and the constants

`progFull := DISP ++ BLOCKS ++ compileFrom o segs`, with `o = |DISP| + |BLOCKS|`. F6R's code goes last, so it
still halts by running off the end (`step_end`, `F6R/Machine.lean:107`). Its jump targets are absolute and
`compileFrom` already threads the offset. `reaches_prog` (`F6R/Machine.lean:278`) is stated for any offset `o`
with `CodeAt p o (compileFrom o P)`. `CodeAt` follows from `List.getElem?_append_right`. `F6R.prog`
(`Prog.lean:237`, offset 0) and `prog_runs` are not reused; `main_run` is.

**C and the exponent.** For k ≥ 36: dispatch ≤ 250k + 1600 ≤ b³, plus `main_run`'s `K0·b³ = 5190·b³`
(`Run.lean:946`). For k < 36: dispatch ≤ 250·35 + 1600 = 10,350, plus `1 + bits n_k ≤ 1 + b²`. That is at most
5191·b³ already at k = 3 (b³ = 512, and 10,350 + 65 ≤ 5191·512). So **C = 5191, exponent 3**. (5190 would also
survive: `cost_sum` has a slack of 17·(b³ − 1). Using it would reopen `cost_sum`, which is not worth it.)

## 3. Assembly

```lean
theorem conj6constructive_holds : Niceness.conj6constructive := by
  refine ⟨progFull, 5191, 3, ?_⟩
  rintro b ⟨k, hk3, h4, rfl⟩
  by_cases hk : 36 ≤ k
  · -- disp_miss (2^k ∉ keys) ; reaches_prog at o with F6R.main_run k hk h4 ; step_end ;
    -- property F6A.conj6_constructive k hk h4 ; cost (250k+1600) + 5190·b³ ≤ 5191·b³
  · -- k ∈ keys (decide on keys only) ; disp_hit ; const_halt_run ; tab_ok entry ;
    -- cost ≤ 10,350 + 1 + bits n_k ≤ 5191·b³ (bits from n_k ∈ I)
```

The table is `tab : List (ℕ × ℕ) := [(3, F6W.n3), (5, F6W.n5), …, (35, F6A.root 35)]`. Completeness is stated on
the keys only, `tab.map Prod.fst = [3, 5, 6, 7, 9, 10, 11, 13, 14, 15, 17, 18, 19, 21, 22, 23, 25, 26, 27, 29,
30, 31, 33, 34, 35]` by `rfl`, and then `decide` over k < 36. Never `decide` a statement about pairs: `DecidableEq`
would evaluate the roots. `tab_ok : ∀ e ∈ tab, e.2 ∈ I (2^e.1) ∧ 3·2^e.1 ≤ 4·distinctLetters (2^e.1) e.2` is built
by `List.forall_mem_cons` with the 25 corollaries as explicit terms. No `simp` and no `decide` touch the roots.

**Interfaces, exact shapes consumed.**
- For each small k (literal k in the statement, root a named definition):
  `theorem root<k>_ok : N ∈ Niceness.I (2 ^ k) ∧ 3 * 2 ^ k ≤ 4 * Niceness.distinctLetters (2 ^ k) N`.
  Sources: `F6W.diverse<k>` with `Lumen.Small.atPin` (k = 3, 5, 6, 7, 11, 13, 14, 15); `Lumen.Small.output512`,
  `output1024` (9, 10); `C6K.ok2_sound`, `C6K.ok<k>` (17, 18, 19); `C6K2.chain_sound'` with the per-k checkpoint
  equations (21, 22, 23, then 25, 26, 27).
- 29–35: `F6X.conj6_constructive_29 : ∀ k : ℕ, 29 ≤ k → ¬ 4 ∣ k → F6A.root k ∈ Niceness.I (2 ^ k) ∧
  3 * 2 ^ k ≤ 4 * Niceness.distinctLetters (2 ^ k) (F6A.root k)`. This is the shape of `F6A.conj6_constructive`
  (`F6A/conj6a/F6A/Main.lean:89`). A version for 29 ≤ k ≤ 35 only also works.
- k ≥ 36: `F6A.conj6_constructive` and `F6R.main_run : ∀ k, 36 ≤ k → ¬4∣k → ∃ m' c, ProgRuns segs
  (initState [2^k]).mem m' c ∧ m' 0 = F6A.root k ∧ c ≤ K0 * (2^k)^3`, plus `K0_eq`, `reaches_prog`,
  `runsTo_of_reaches`, `step_op`, `step_jz`, `step_end`, `compileFrom_length`. All exist; nothing in F6R changes.

**Mismatches seen now.**
1. Every package exports the ∃ form only. The explicit form is a one-liner in each case (table above).
2. The base is a numeral (8 … 32768, 512, 1024) in F6W, F6W2 and pr11, but `2 ^ k` in the pin, F6K and C6K2.
   The fix is a `rw [show (2:ℕ)^k = … by norm_num]`, as `witness_k` already does.
3. Some roots are defined twice, by equal values through different terms. k = 13: `F6W.n13` (`8192^1636 …`) and
   `C6K.n13` (`(2^13)^1636 …`, regression file `C6K/R13.lean`). k = 14, 15: `F6W.n14/n15` and `C6K.n14/n15`
   (literals). k = 19: `C6K.n19` (`Nat.pow`) and `C6K2.k19n` (`c6mRoot`, shifts). k = 18: `C6K.lsum` (linear) and
   `C6K2.itree` (balanced tree) are two forms of the PR 6 middle sum. Pick one package per k (table above). No
   equality is needed. If one were wanted, it would need a symbolic proof, never `decide`.
4. Name clash: `F6W.n11` is the k = 11 root, and `Lumen.Small.n11` is the 1,500-letter non-root. With both
   namespaces open, `n11` is ambiguous. Always qualify the name.
5. C6K2 defines `k19n … k23n` and `witness_19 … 23` at top level. The `Check.lean` files of F6W, F6W2 and F6K
   define top-level `witness_k`. Namespace them in F6K2; never import the `Check` files.
6. F6W and F6W2 both have top-level modules `Witness` and `AtPin` (byte-identical, checked with `cmp`). Neither
   they nor F6K have a `[[lean_lib]]`: they are built module by module with `lean -o` (`build.sh`). The assembly
   needs one library holding a single copy of `Witness` and `AtPin`. All packages use the same toolchain (Lean
   v4.36.0, Mathlib `fc4f59e5`, pin `7eb2feab`), so the merge is mechanical.
7. F6A's root and the kernel-checked row at 27 are different terms. On this route that does not matter (§1.2).

## 4. Estimate (measured units: a proving leg = one agent, 15–40 min, 300–900 lines)

| leg | content | lines | depends on |
|---|---|---|---|
| **P1** | addendum §14 to `BLUEPRINT-F6R.md` (layout, table, statement shapes as in §3); lemmas `const_halt_run`, `bits_le_of_mem_I`, `disp_miss`, `disp_hit` (induction over the key list, cost ≤ 250k + 1600, memory restored), `CodeAt` for `DISP ++ BLOCKS ++ compileFrom o segs` | 500–800 | F6R only |
| **P2** | `progFull`, `tab`, the keys lemma, the 25 corollaries `root<k>_ok`, the two cases, the real inequality; **first as a conditional theorem** (hypotheses `h25 … h35` for the missing properties), then instantiated | 300–600 | P1; packages present |
| P2′ | integration when F6K2 (25, 26), S3 (27) and F6X (29–35) land: remove the hypotheses | < 50 | those packages |
| A | independent audit: rebuild, `#print axioms`, `leanchecker` replay of the assembly module | 1 leg + machine time | P2′ |

**Total: 2 proving legs + 1 audit, about 3 legs (range 2.5–4).** No new design document; the §14 addendum is
enough. Order: P1, then P2 (they can be one leg of about 900–1,300 lines if it goes well). Both can run now, in
parallel with the F6K2 packaging, the S3 run at 27 and the F6X design, because P2 is proved conditionally.
Human/hardware dependencies: P2′ and A run on a machine holding every heavy `.olean` (about 2 GB for 25, 9 GB for
26 and about 38 GB for 27 by the C6-KERNEL2 extrapolation), so not eventeo for 27. Everything else is light: no
heavy kernel work, Mathlib-sized memory (about 7 GB).

The rejected alternatives: extend F6R to `Side k` for 27–35 (§1.2: +1 leg, plus re-audit, plus the `rowRoot`
equation for 27: +1 leg); a row program for 17–26 proved symbolically (+3–5 legs, new design); a verified executor
(infeasible above k ≈ 15).

**Three riskiest points.**
1. **Accidental evaluation of a constant.** A `decide`, `simp` with `decide := true`, `Nat.reduce…` simprocs on an
   unfolded root, `DecidableEq` on instructions or pairs, or code generation for `progFull` could force the kernel
   or the interpreter to build `F6A.root 35` (2.4·10¹¹ bits). Mitigation: `noncomputable def progFull`; roots behind
   `irreducible_def` wrappers or named constants that are never unfolded; `CodeAt` by `List.getElem?_append_*` and
   `rfl` on the list spine only; keys-only `decide`.
2. **Build logistics.** The final module imports every heavy check module, so all their oleans must sit on one
   machine (≈ 50 GB with 27). `ulimit -v` breaks the olean mmap (seen in C6-KERNEL2; use `MemoryMax`). There are
   module-name collisions and no Lake libraries yet (§3, items 5–6). A full replay audit costs the sum of every
   package's kernel time.
3. **Gating outside the program.** The unconditional theorem waits for the 25, 26, 27 properties (27 needs a
   32 GB / 50 GB-disk machine) and for F6X (29–35). The program part cannot fail on these, but it cannot finish
   without them.

**Kill criterion.** P1 starts with a five-line probe: `def p := [.const 0 (F6A.root 35), .halt]` and the
run lemma at `[2^35]`. If its elaboration with `lake env lean` takes more than 5 minutes or 4 GB, the route is
wrong: stop and re-plan (fall back to §1.2 for 27–35, and decide 17–26 separately). Also stop if P1 + P2 have
used three legs and the conditional theorem does not compile.

## 5. What could not be determined without running Lean

- That no step of the planned proofs evaluates a root. I expect that kernel defeq of `p[pc]?` walks the list spine
  and compares the `const` argument with itself by syntax, but this was not tested.
- That a module importing all property packages (mmapped oleans, tens of GB) elaborates in ordinary memory. The
  C6-KERNEL2 glue measured 6.8 GiB at 23, independent of k, which suggests yes.
- `Side 27` and the §1.3 sizes were computed by hand (they agree with the referee's s at 27), not by machine.
- Whether the 25-way case split (`interval_cases` or the keys lemma) elaborates quickly. It should, since it only
  touches keys.
