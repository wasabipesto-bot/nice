# REFEREE: BLUEPRINT-F6R (one independent reader, hostile)

Written 2026-12-15 04:50–06:12 UTC by one referee, alone. Read: `BLUEPRINT-F6R.md` (all of it), the pinned
`Machine.lean`, `Statements.lean` (`conj6constructive`), `Basic.lean` (`powTwoFamily`) at `7eb2feab` (the checkout
in `2026-11-external/dan-1130/conjectures` is at that commit and the scratch manifest pins it), `F6A/conj6a/F6A/Defs.lean`,
`F6A/f6a_lib.py`, and every file of `F6R/scratch-6rb-snapshot/F6R/` (`sha256sum -c` against
`scratch-6rb-snapshot.sha256`: 21/21 OK, and that file equals `scratch-6rb-eventeo.sha256`). Nothing of the
blueprint, the Lean files or the notes was edited. Code and outputs: `F6R/referee/` (§d).

## (a) Verdicts

**No statement is WRONG.** Every group is SOUND AS STATED. I found no gap in the paper proofs that a leg would
need to repair; §(b) lists the slips I found, none of which changes a statement.

| group | verdict | basis |
|---|---|---|
| `Machine` (one-step lemmas, `reaches_*`, `compile_sound`, `loopCost`, `SegRuns`) | SOUND AS STATED | read against `RAM.step` line by line (below); my interpreter of his machine equals the segment-level accounting |
| `Width` (`bits_*`, `wd_sound`, `wOps_sound`, `loop_cost`; `kap`, `K0`) | SOUND AS STATED | six rules re-derived by hand; `wAt`, `kap`, `K0`, `progChecks` recomputed from my own transcription |
| value statements (`ops*`, `loop*`, `passes_le`, `facts`, `log_iter`, `cstar_iter`, `horner_iter`) | SOUND AS STATED | every read-before-write cell is in its fact list (by hand, 17 segments); adversarial memories; full runs |
| `Arith` (29) | SOUND AS STATED | each formula checked against `Defs.lean` by hand, all for every k where the statement has no hypothesis; sizes numerically to k = 400 |
| `Blocks` (`third_block`, `pow_iter`, `log_iter`, `cstar_iter`, `horner_iter`) | SOUND AS STATED | by hand; frames equal the written cells; passes checked in the runs |
| `Main` (`powTwoFamilyFrom`, `prog_runs`, `conj6constructive_from36`) | SOUND AS STATED | literal comparison with the pinned sentence |

### The machine, literally (§13.1)

From `Machine.lean` at `7eb2feab`: `const d v` costs `1 + bits v` (the constant is charged by its length; the cell
name is free); `add/sub/mul/div/mod d x y` go through `arith`, cost `1 + bits m[x] + bits m[y] + bits r` with r the
result (the destination address is free); `sub` is ℕ subtraction (truncated), `x / 0 = 0`, `x % 0 = x` (Lean ℕ);
`jz x t` costs `1 + bits m[x]`, `jmp` costs 1; `load`/`store` charge the computed address and the value (unused);
`halt` and `p[pc]? = none` give `step = none`; `RunsTo.done` has cost 0, so halting is free and running off the
end is a halt. `bits = Nat.size`. `initState [b]` is pc 0, cell 0 = b, every other cell 0. `RunsWithin p input T
post` is `∃ t c, RunsTo p (initState input) t c ∧ post t ∧ (c : ℝ) ≤ T`: total cost of the (unique) halting run
against a real bound; the post-condition reads cell 0 only. `Op.cost` is exactly this charge for the six
operations; `step_op`, `step_jz`, `step_jmp`, `step_end` state exactly `RAM.step` (and are proved).

Note (not an error): the file's docstring says "on halting, cell 0 holds the length of the output list"; the
pinned `conj6constructive` does not use `outputList` but `t.mem 0 ∈ I b`, so the root itself in cell 0 is what the
statement asks, and what the program does.

### The compiler and `loopCost` (§13.2)

`Seg.code o (.loop x body)` = `jz x (o + |body| + 2)` at o, the body at o+1 … o+|body|, `jmp o` at o+|body|+1, exit
to o+|body|+2. One pass from pc o with m[x] ≠ 0 costs `(1 + bits m[x]) + costOps body m + 1`, exactly the
summand of `loopCost`; the last test is on a zero cell and costs `1 + bits 0 = 1`, the `+ 1` of `SegRuns.loop`.
`compileFrom` threads the absolute offset, so the `jz` target and the `jmp` are absolute and right. My
instruction-level interpreter reproduces the designer's totals exactly (151,328,880 at k = 14; 649,660,981 at 15;
49,639,952,596 at 18; 210,422,512,246 at 19).

### The width rules (§13.3)

`bits_const_le`: size v = log2 v + 1 for v ≥ 1, and size 0 = 0 ≤ 1. `add`: x + y < 2^(max+1).
`mul`: xy < 2^(sx+sy). `sub`, `div`, `mod`: x ∸ y ≤ x, x / y ≤ x (also y = 0: result 0), x % y ≤ x (also y = 0:
result x), so the first operand's width bounds the result. Absorption: with u ≥ 1,
`1 + a·u + b·u + c·u ≤ (1 + a + b + c)·u`, and for `add`, `max(a u, b u) + 1 ≤ (max(a,b) + 1)·u`; for `const`,
`1 + bits v ≤ (2 + log2 v)·u`. Aliasing (d = x) is harmless: the value and the width are both read before the
update. `loop_cost` follows from `wOps_sound` and `wStable` by induction on n (generalising m): at a head WB w holds
(outside `acc` by `h0`/the previous pass, on `acc` by `hacc i`); after the body, `wOps_sound` gives WB (wOps body w);
outside `acc`, for r < |w| `wStable` gives ≤ w, for r ≥ |w| both maps are 0 and the cell is unwritten
(`destsBelow`) and was 0 by the WB at the head; on `acc`, `hacc (i+1)`. Cost of a pass
`(1 + bits m[x]) + costOps + 1 ≤ (2 + w[x] + wcostOps body w)·u`. The role of cells ≥ R.top is only this: WB forces
them to 0 and no operation writes them. `segOK_loop`'s use is right: `h0` from WB (wAt i) and the fourth conjunct of
`progChecks`; `hacc` from the last clause of `LoopOK` by `bits_le_of_lt` and the third conjunct;
`n·kap·U + 1 ≤ kap·(2ᵏ·U) + 1`.

## (b) Slips a leg would trip over (none changes a statement)

1. **`passes_le` and `segOK_loop` at k ≡ 2 (mod 4)**: c* = ⌊2^(3k/5)⌋ is up to 2^(0.6k) passes of the CSTAR loop.
   Harmless for the bound (≤ 2ᵏ), but any *test* a leg writes that runs `loop7` at k ≥ 38, k ≡ 2 (mod 4) (2²² …
   2²⁵ passes) will not finish; test loop 7 at k ≡ 1, 3 only (my adversarial runs did so).
2. **`cstar_scan` is stated for every k (no hypothesis) and is true for every k**, including k = 0 (b = 1): checked
   at the boundary (flagV c* = 0, flagV (c*−1) ≠ 0) for every k ≤ 400 and over every c < c* for k ≤ 30. The leg
   should not add a hypothesis it does not need. Same for `jj_eq`, `tnum_eq`, `FF_eq` (needs jj ≤ k, true for all k),
   `pp_mod3_le` (true for all k, k = 0 included), `hsum_succ`, `v0_eq`.
3. **`root_eq_hsum` carries `1 ≤ ss k` but is true without it** (for s = 0 both sides have the single term ι = 0);
   harmless. The hypothesis that matters is in `TTlast_eq` (false for s = 0) and through it `ops16`.
4. **`fst_fConsts` is a tautology** (`fConsts.map Prod.fst = fConsts.map Prod.fst`), unlike its four siblings
   (`… = (fBasic 0).map …`). It compiles and is harmless; a leg using it as the `hL` of `holds_frame'` gets the
   same thing as `rfl`.
5. **Blueprint §0 understates where s = 0**: "false at k = 13, 17". `ss k = 0` for every k ≤ 11 and for
   k = 13, 17, 21 (the first k ≡ 1 mod 4 with s ≥ 1 is 25, as §10 says). Irrelevant to k ≥ 36.
6. **The real-valued step in `Main`**: `exact_mod_cast hc` turns `c ≤ K0 * (2^k)^3` (ℕ) into
   `(c : ℝ) ≤ (K0 : ℝ) * ((2^k : ℕ) : ℝ) ^ 3`; the goal after `rintro … rfl` is stated with `b = 2^k` as a natural
   cast to ℝ, which is exactly that. Compiled; I note only that the exponent variable `k` of `∃ C k` and the
   exponent of the base are different bound variables (shadowing in the source, not a defect).
7. **Testing artefacts** (mine, worth knowing): `2 ^ U` with U = k·2ᵏ must never be evaluated (compare bit
   lengths); a float fifth root is not exact above 2^1000 (use an integer search). Neither affects any statement.

## (c) What I could not check

- **No full run at any k ≥ 36, and none at k ≡ 1 (mod 4) beyond 25.** k = 29 (the next with s ≥ 1) needs about
  156,000 Horner passes on a 3.1·10⁹-bit number: about 17 hours in Python on eventeo, over the budget. The admissible
  k ≡ 1 (mod 4) below 25 all have s = 0 (k = 5, 9, 13, 17, 21), where the program's output differs from `root k`
  (two Horner terms where the root has one), as predicted; there the root formula is defined (Lean total function)
  but is not the object of the theorem.
- The Lean side: I did not build anything; that the statements compile and that `prog_checks`, `kap_i`, `K0_eq`
  are kernel-proved is the designer's log (`build10.log`). I recomputed their values in Python from my own
  transcription instead (equal).
- The adversarial tests of segments 11–16 ran only at k ≤ 23 (the fact lists of those stages contain H, Rr, root,
  which have about 10¹¹ bits at k ≥ 36). The value statements there are k-generic algebra; the hand check of the
  read-before-write cells covers them for every k.
- `F6A.conj6_constructive` itself (audited earlier) was taken as given.

## (d) What I ran (code and outputs in `F6R/referee/`; computation on eventeo `~/research/f6r-referee/`, niced, one process at a time)

Code: `prog.py` (transcription of `Prog.lean` registers/blocks/`segs` and of `Seg.code`/`compileFrom`: 273
instructions, 257 operations, 15 `const`, 8 `jz`, 8 `jmp`; segment offsets 0, 17, 22, 46, 50, 149, 153, 162, 174,
176, 180, 182, 186, 188, 192, 220, 242; max destination 65; cell 1 never written), `ram.py` (his machine from
`Machine.lean`, cost included; a *fast* mode replaces a power loop `jz i; mul y y B; sub i i c; jmp` with m[c] = 1
and powers of two in y, B by its closed form (`pow_iter`, proved) with its exact cost summed pass by pass; a product
with a power of two is computed by a shift in both modes), `defs.py` (my transcription of `Defs.lean` and of the
definitions of `Spec.lean`; root built as a bit-string concatenation, not by Horner), `width.py` (transcription of
`Width.lean` and `progChecks`), `run.py` (driver), `adv.py` (adversarial memories), `sizes.py`.

| check | result |
|---|---|
| `defs.py` vs `f6a_lib.py`: 22 parameters for k = 1…200, `cstar` k ≤ 120, `TT`/`HH` for ι ≤ 50, k ≤ 60, `root` for k ≤ 22 | 0 mismatches (printed by `run.py defs 200`, not saved; run twice, before and after the iroot fix) |
| `width.py`: `kap` = 82, 22, 174, 26, 1841, 21, 92, 134, 16, 27, 13, 18, 8, 15, 1427, 242, 1015; sum 5173; K0 = 5190; `progChecks` true; cells widening in one pass of each loop = exactly its `accs` entry | equal to `kap_0 … kap_16`, `K0_eq` |
| literal = fast (all cells, cost, pc, cost and memory at all 18 boundaries), k = 1…19 | 19/19 equal (`out/both_1_17.log`, `out/both_18_19.log`) |
| full runs, output vs my `root k`, all 18 boundaries against `facts k i`, `WB (wAt i) (U k)` at every boundary, each segment cost ≤ `segBound k i` | see table below; facts and WB hold at every boundary for every k ≥ 3 (at k = 2, Bm has 31 > U = 8 bits: the size claim needs large k; irrelevant) |
| inputs outside the family: 0, 1, 2, 3, 5, 6, 7, 10, 12, 100, 255, 1000, 4095, 4097, 6000, 65535, 2¹⁶, 65537, 100000 (literal) | every run halts at pc 273; nothing in the proof plan uses these (`out/odd.log`) |
| adversarial memories (only the facts of stage i pinned; every other cell of 0…79 random junk), then the segment, then: facts of stage i+1, the exact pass count of the statement, accumulator < 2^U at every head | **0 failures**: all 17 segments at k = 14, 15, 18, 19 (300 trials per block, 30 per loop); segments 0–10 at k = 37, 39, 41, 43, 45 (with loop 7) and 38, 42, 46 (without), 200/20 trials; blocks 0, 2, 4, 6, 8 at every admissible k in 37…119, 100 trials; segments 10, 12–16 at k = 22, 23 (`out/adv2-4.log`) |
| `size_facts`, h, z, D, T < p (coef_lt), `passes_le`, the unit claim (m(s−1)+2 ≤ 2ᵏ, k·m, k(L−3), kE, 4k, k·tnum ≤ U), admissible 36 ≤ k ≤ 400; `cstar_scan` at the boundary k ≤ 400, full k ≤ 30 | 0 failures (`out/sizes.log`) |

Full runs (fast mode; costs exact in his model; 5190·b³ holds in every case with a factor > 10⁵ to spare):

| k | k mod 4 | s | output = `root k` | cost | cost / (k·b²) |
|---|---|---|---|---|---|
| 1, 2 | 1, 2 | 0 | yes (coincidence) | 1,160; 2,275 | — |
| 3, 5, 6, 7, 9, 10, 11, 13, 17, 21 | | 0 | no (as predicted: s = 0) | e.g. 3,694,404,193,092 at 21 | 0.040 from k = 11 |
| 12, 16, 20 (4 ∣ k, not members) | 0 | 3, 54, 873 | yes | 8,188,131; 2,758,532,895; 882,378,362,995 | 0.041, 0.040, 0.040 |
| 14, 15, 18, 19 | 2, 3, 2, 3 | 13, 35, 218, 573 | yes | equal to the designer's four numbers | 0.040 |
| 22, 23 | 2, 3 | 3495, 9175 | yes | 15,529,630,552,487; 65,204,269,333,743 | 0.0401, 0.0403 |
| **25** | **1** | **9748** | **yes** (167,772,155 bits) | **1,130,463,324,254,392** | **0.04016** |
| 26 | 2 | 13325 | yes (348,966,088 bits) | 4,697,043,586,785,245 | 0.04011 |
| 27 | 3 | 20234 | yes (724,775,726 bits) | 19,498,008,316,339,555 | 0.04009 |

At k = 25, 26, 27 every one of the 18 boundaries also satisfied its `facts k i` (with `hsum k (s−1)` and the root
computed independently) and its width map, and every segment was within `segBound`
(`out/big_25.json`, `big_26.json`, `big_27.json`; per-segment costs there: at k = 25 the H loop is 1.1259·10¹⁵ of
the 1.1305·10¹⁵). Measured cost 0.040·k·b² confirmed; the bound 5190·k·b² ≤ 5190·b³ is loose by about 1.3·10⁵·b/k.

§13.7 recomputed: 82 + 22 + 174 + 26 + 1841 + 21 + 92 + 134 + 16 + 27 + 13 + 18 + 8 + 15 + 1427 + 242 + 1015 = 5173;
5173 + 17 = 5190; and each `kap i` recomputed from my transcription of the width maps (k-independent; the k-dependence
of the bound is only `passes ≤ 2ᵏ` and U = k·2ᵏ, checked above for 36 ≤ k ≤ 400).

§1 / `Main`: `powTwoFamilyFrom 36 = {b | ∃ k, 36 ≤ k ∧ ¬ 4 ∣ k ∧ b = 2^k}` and the pinned
`powTwoFamily = {b | ∃ k, 3 ≤ k ∧ ¬ 4 ∣ k ∧ b = 2^k}`; the body of `conj6constructive_from36` is character for
character the pinned body of `conj6constructive` with `powTwoFamily` → `powTwoFamilyFrom 36`. `prog_runs` =
`main_run` + `compile_sound` with `progLen segs` the final pc and `step_end` there; the post-condition is
`F6A.conj6_constructive k hk h4` after `rw [hroot]`; the bound is the cast. The reduction is right.

Compute used: about 50 minutes of one core on eventeo (largest call: k = 27, three checkpointed calls, 20 min). A
hold file `~/research/keep-up.f6r-referee` was kept during the runs (the documented convention, so the idle script
would not power eventeo off under them) and removed at 06:11 UTC. Nothing of mine is running on eventeo or ivory.
