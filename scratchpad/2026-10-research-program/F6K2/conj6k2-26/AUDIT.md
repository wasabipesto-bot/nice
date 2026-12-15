# AUDIT of `conj6k2-26` (library `C6K2`, adds k = 26 to the audited conj6k2): audit of the difference plus a full rebuild of k = 21 and 26

Auditor: one agent, alone, 2026-12-15 (about 17:43–18:48 UTC). Brief: `LEANC/BRIEF-AUDIT.md` with the director's
substitutions for `conj6k2-26`; form as in `F6K2/conj6k2/AUDIT.md` (PASSED today), which is the model: everything that
audit established for files that are byte-identical here stands and is not repeated. I did not write this package and
changed nothing in it. Evidence: `F6K2/conj6k2-26-audit/`. `NOTES.md` was read last, after everything below was
established.

## Verdict

**PASSED.** This is an audit of the difference from `F6K2/conj6k2/` (verified file by file below) plus a full rebuild
of k = 21 and 26 from an empty build directory on a separate checkout with the package's own `build.sh`:
`./build.sh 21` (41 steps) and then `LEAN_NAT_MAX_SIZE=8589934592 CORE_SCOPE=1 MINCAP_GB=9 KEEP=1 ./build.sh 26`
(160 steps, 78 of them `leanchecker` replays, one module per process); every step exit 0, no `sorry` and no error
line in any log. `C6K2.witness_26`, `C6K2.root_spec_26`, `C6K2.witness_21`, `C6K2.root_spec_21`, `chain_sound`,
`chain_sound'` and the `Check26.lean` restatements depend on exactly `[propext, Classical.choice, Quot.sound]`;
`C6K2.fin_of_parts` on `[propext]`; `C6K2.finA`, `L26.hfa`, `L21.hfa`, `L26.hp`, `L21.hp` on no axiom; every other
k = 26 kernel equation on `[propext]`. Read through the pinned definitions, `witness_26` says: *at base b = 2^26
there is n < b^(⌊(b−2)/5⌋+1) with ℓ_b(n²) + ℓ_b(n³) = b whose square and cube together use at least 3b/4 distinct
digit values* — word for word the shape of `witness_21/22/23/25`. My own exact computation (own C program on GMP)
of the root from the contributed row gives membership in I_b, bit length 348,966,088, residue mod 2⁶¹−1
545502469861943457 and **D − 3b/4 = +2,446,058** (D = 52,777,706), and the kernel confirms that `C6K2.root26` has
that bit length and four residues. The new glue `fin_of_parts` is a definitional unfolding proved for all inputs;
the three kernel statements are exactly the three parts of `fin` at the arguments `Final26` uses. The package proves
an existence statement at one more base; it does **not** prove `Niceness.conj6constructive`.

## Part 1: what differs, and the rebuild

**Sources** (`checkout-before.sha256`, `checkout-after.sha256`). The mirror `F6K2/conj6k2-26/` matches all 818 lines of
`F6K2/conj6k2-26.MIRROR.sha256` (header: eventeo HEAD `8bd5e3d0…`, clean) and has no file outside the list. My
checkout `eventeo:~/research/leanc/audit-conj6k2-26/` was made by rsync from the mirror without `NOTES.md` and
`logs/`; its 186 source files hash equal to the mirror list before the builds and are unchanged after all runs
("CHECKOUT-UNCHANGED"). I never read or touched `~/research/leanc/conj6k2-26/` or `conj6k2/`.

**The difference, verified** (`diff -rq F6K2/conj6k2 F6K2/conj6k2-26`). It is exactly the list in `DIFF-FROM-25.md`:
changed `build.sh`, `Check.lean`, `NOTES.md`, `gen/mkk.py`, `C6K2/Gen.lean`, `Final21.lean`, `G21_n1/pk/p/w1`,
`K21_n1/p/w1`; new `FinSplit.lean`, `Final26.lean`, `K21_fa/fs/fc`, 39 `K26_*`, 37 `G26_*`, `Check26.lean`,
`gen/pack.c`, `DIFF-FROM-25.md`, logs; deleted `K21_f.lean`; `AUDIT.md` only in the old mirror. I read every
changed or new source in full (the 76 generated k = 26 modules by pattern, below). The diffs of `G21_n1/p/w1` and
`K21_n1/p/w1` are one header comment line each; `G21_pk` switches `#c6pack … m21.bin` to `#c6packf … p21_<q>.bin`;
`Final21` imports FinSplit and the three new K21 modules and passes `fin_of_parts L21.hfa L21.hfs L21.hfc` for
`L21.hf`. **Byte-identical to the audited package, relied on from its audit:** `Core2.lean`, `Split.lean`,
`Roots.lean` (it already defined `root26`), `Fields2.lean`, `Bridge2.lean`, `gen/benes.c`, `tools/wrap.py`,
`lakefile.toml`, `lake-manifest.json`, `lean-toolchain`, and every `*22*`, `*23*`, `*25*` module.

**Dependencies** (`deps.txt`). Nothing downloaded; no `lake update`, no `cache get`. `.lake/packages` are ten absolute
links with the targets of the conj6k2 audit checkout (`leanc/digitsum-crude/.lake/packages/*`, `niceness-conjectures`
→ `leanc/conj10/.lake/packages/`); every clone is at its `lake-manifest.json` revision with a clean tree (mathlib
`fc4f59e5…`, …, `niceness-conjectures` `7eb2feab…`); the manifest is byte-identical to the conj6k2 one. (`NOTES.md`
says the builder's links point into `leanc/conj5f/`; same revisions, so immaterial.)

**What the changed `build.sh` does** (read before running). As audited, plus: step 1 compiles `gen/pack.c` and runs
`pack cert/m<k>.bin k cert/p<k>` for every k whose `G<k>_pk` uses `#c6packf`, recording size and sha256 of each pack
file; `FinSplit` joins the shared core modules; step 5 builds every `Check*.lean` whose imported Finals exist;
`LEAN_NAT_MAX_SIZE` goes into each step's log header; `CORE_SCOPE=1` runs core steps in a systemd user scope
(`MemoryMax` = available − 3 GB, `MemorySwapMax=0`) instead of under `ulimit -v`. **It waits for memory before every
step**: `getcap` polls `free` every 15 s for up to 10 min until available − 3 GB ≥ `MINCAP_GB` (9 GB for the k = 26
run, i.e. 12 GB available) and otherwise stops the build (exit 3) without starting the step; it never starts a step
below the cap. A step can only fail under a cap, not pass differently. It writes only inside the package directory.

**`gen/pack.c`** (untrusted, read): reads the (2k−1)·2^k/8-byte certificate (size checked exactly), and for each pack q
writes (k+1)·2^k/8 bytes with bit (k+1)·i + r = bit i of the mask of stage q(k+1)+r. **`Gen.lean` changes** (read):
`natOfBytes8` (structural recursion on fuel, 8-byte blocks by `ByteArray.toUInt64LE!`) and `#c6packf`, which reads a
file, checks its size, and calls the unchanged `addLit` (`addDecl` of a `Declaration.defnDecl` with
`safety := .safe`, type `Nat`, value a raw literal). **`gen/mkk.py` changes** (read): the k = 26 row and layout,
`STYLE2 = {21, 26}` selecting `#c6packf` and the three `K<k>_fa/fs/fc` modules and the `fin_of_parts` glue.
`mkk.py check` reproduced all generated modules byte for byte in both runs (`gen-check.log`).

**Build** (`logs/21/`, `logs/26/`: `summary.txt`, `<step>.log`, `data-<k>.txt`; eventeo load 5–6.3 from other jobs;
11–15 GB available at step starts; disk 120 GB free before, 110 GB after).

- Run 1, `./build.sh 21` (clean), 17:46:31–17:51:01 UTC (4 min 30 s): 41 steps, all exit 0 (Check and Check26 SKIPPED
  as designed: their Finals are not all built); 18 replays. `LEAN_NAT_MAX_SIZE=unset`, `core_scope=0`.
- Run 2, `LEAN_NAT_MAX_SIZE=8589934592 CORE_SCOPE=1 MINCAP_GB=9 KEEP=1 ./build.sh 26`, 17:52:56–18:42:14 UTC
  (49 min 18 s): 160 steps, all exit 0, including `Final26` and `Check26` (Check.lean SKIPPED: needs the 22, 23, 25
  Finals); 78 replays (37 `G26_*`, 39 `K26_*`, `Final26`, `Check26`). The variable is in every step's log header.

| step | k = 21 | k = 26 |
|---|---|---|
| benes (untrusted) | 1.7 s / 60 MiB | 99.2 s / 1,948 MiB |
| pack.c (untrusted) | 0.3 s / 17 MiB | 13.4 s / 625 MiB |
| G* literal modules (untrusted): count, sum of wall, max RSS | 4, 16.6 s, 1,854 MiB | 37, 730.7 s (G26_pk 232.8 s), 4,132 MiB |
| K* kernel modules: count, sum of wall, max RSS | 6, 19.2 s, 4,405 MiB | 39, 672.5 s, **8,565 MiB** (K26_n14) |
| split fin: fa / fs / fc | 3.3 s / 1,733; 1.4 s / 1,633; 1.5 s / 1,658 | 54.1 s / 7,075; 5.1 s / 5,110; 6.2 s / 5,758 |
| Final<k> (Mathlib) | 9.8 s / 6,771 MiB | 24.7 s / 6,953 MiB |
| leanchecker replays (one per process) | 18, sum 183.3 s, ≤ 6,272 MiB | 78, sum 1,328.1 s, ≤ 8,372 MiB; Final26 32.0 s, Check26 11.9 s |

Shared (run 1): Core2 0.7 s, Split 0.4 s, Roots 0.4 s, FinSplit 0.4 s / 471 MiB, Gen 3.2 s / 1,576 MiB, Fields2 19.1 s /
6,652 MiB, Bridge2 10.9 s / 6,561 MiB; Check26 (run 2) 20.9 s / 6,942 MiB. Disk at the end: `build/` 8,630,458,360
bytes, `cert/` 903,086,080 bytes (same as the builder's to the byte). Peak RSS is `ru_maxrss` (Mathlib steps include
~6 GB of mapped Mathlib oleans). Mine: `EvalTests21.lean` 93.7 s / 4,462 MiB exit 0; `Audit26.lean` 24.9 s /
6,982 MiB exit 0; `EvalTests26.lean` 161.5 s / 4,786 MiB exit 0. Warnings: linter/deprecation only, as in the
conj6k2 audit; none mentions `sorry`.

**Axioms** (`logs/Audit26.log`; also `logs/26/summary.txt` from `Final26.log`, `Check26.log`):
`[propext, Classical.choice, Quot.sound]` for `C6K2.witness_26`, `C6K2.root_spec_26`, `C6K2.witness_21`,
`C6K2.root_spec_21`, `C6K2.chain_sound`, `C6K2.chain_sound'`, `witness_21`, `witness_26` (Check26);
`[propext]` for `C6K2.fin_of_parts`, `L21.hw1`, `L21.hs1`, `L21.hfs`, `L21.hfc`, `L26.hw1–hw9`, `L26.hs1–hs26`,
`L26.hfs`, `L26.hfc`; **no axioms** for `C6K2.finA`, `L21.hp`, `L21.hfa`, `L26.hp`, `L26.hfa`.

**Keyword scan** (`keyword-counts.txt`, `keyword-hits.txt`; whole-word grep over all 176 `.lean` files: 174 `C6K2/*`,
`Check.lean`, `Check26.lean`; the same word list as the conj6k2 audit plus `debug`, `skipKernelTC`): no `sorry`,
`admit`, `axiom`, `native_decide`, `unsafe`, `implemented_by`, `extern`, `opaque`, `partial`, `instance`,
`notation`, `macro`, `syntax`, `local`, `scoped`, `attribute`, `@[`, `#eval`, `run_cmd`, `initialize`,
`ofReduceBool`, `Classical`, `_root_`, `export`, `noncomputable`, `private`, `sorryAx`, `debug`, `skipKernelTC`.
`elab` 5 and `IO` 6, `addDecl` 1, `evalConst` 1 (comment): all in `Gen.lean` (the five `#c6*` commands; harmless,
as audited, and `#c6packf` is of the same kind). `set_option` 83, all `maxRecDepth 100000`, one per `K*` module
(elaborator limit). `decide` 91: 83 × `:= by decide +kernel` as the only proof of each `K*` module, 3 in
`FinSplit.lean` (comment, `decide_eq_true`, the `show`), 4 in `Fields2.lean` (unchanged), 1 comment.
Module shapes (pattern check over every file): every `K*` module is only imports (`G…`, and `FinSplit` for `_fa`),
the header comment, the `set_option`, and one `theorem C6K2.L<k>.h… : … := by decide +kernel`; every `G*` module only
imports, the comment and `#c6*` commands. The 39 k = 26 statements are `hp: (pre 26 26843546 root26 == d0) = true`,
`hw_i: (spreadD 26 t u d_{i−1} == d_i) = true` (t = 23, 20, …, 2, 0), `hs_i: (runL 26 c_i_L c_{i−1} == c_i) = true`
(c₀ = d9), and the three below.

**Reachability** (`Audit26.lean`): from type and proof of `C6K2.witness_26`, 7,852 constants are reachable, 347
`C6K2.*`; the `Niceness.*` among them are exactly `I, distinctLetters, len, lengthRoots, rootBound, word,
word.eq_1`; **no `C6K2.Gen.*` constant is reachable**; `fin_of_parts` is. The statements retyped against the pinned
names as `example`s are closed by the package's theorems; 2^26 ∈ `Niceness.powTwoFamily` (26 ≥ 3, 4 ∤ 26).

## Part 2: statement audit

```
C6K2.witness_26   : ∃ n ∈ Niceness.I (2 ^ 26), 3 * 2 ^ 26 ≤ 4 * Niceness.distinctLetters (2 ^ 26) n
C6K2.root_spec_26 : C6K2.root26 ∈ Niceness.I (2 ^ 26) ∧ 3 * 2 ^ 26 ≤ 4 * Niceness.distinctLetters (2 ^ 26) C6K2.root26
C6K2.fin_of_parts : ∀ {k l2 l3 n y : ℕ}, C6K2.finA k l2 l3 n = true → C6K2.sorted2 k (k + 1) y = true →
                      3 * 2 ^ k ≤ 4 * C6K2.changes2 k (k + 1) y → C6K2.fin k l2 l3 n y = true
```

The pinned definitions are read exactly as in the conj6k2 audit (unchanged): **n ∈ I_b ⇔ n < b^(⌊(b−2)/5⌋+1) and
ℓ_b(n²) + ℓ_b(n³) = b**, `distinctLetters b n` = the number of distinct values among the base-b digits of n² and n³.
At b = 2^26 = 67,108,864: ⌊(b−2)/5⌋ + 1 = 13,421,773. So `witness_26` says: **at b = 2^26 there is n < b^13,421,773
with ℓ_b(n²) + ℓ_b(n³) = b whose square and cube together show at least 3b/4 = 50,331,648 distinct digit values.**
Not vacuous: witnessed by the specific root `root26 := rowRoot 26 138 95145 49667 35860159681736 241817504427739
1501057828696815 1501199831050923 11784940825355` (the nine numbers of the contributed k = 26 row in
`contrib/lumen/c6-witnesses/Replay.lean`, line 22, and of `mkk.py`; `root26 = rowRoot …` by `rfl` in `Audit26.lean`);
4D ≥ 3b is a real constraint (D ≤ b). `chain_sound`/`chain_sound'` and their proof are unchanged and audited.

### Extra check 1: `FinSplit.lean`

- **`finA` against `fin`, token by token.** `Core2.lean` line 67–72 and `FinSplit.lean` line 12–16 have the same six
  conjuncts, character for character: `l2 + l3 == 2^k && n < 1 <<< (k * ((2^k - 2) / 5 + 1)) && 1 <<< (k * (l2 - 1))
  ≤ n * n && n * n < 1 <<< (k * l2) && 1 <<< (k * (l3 - 1)) ≤ n * n * n && n * n * n < 1 <<< (k * l3)`; `fin` then has
  `&& sorted2 k (k+1) y && 3 * 2^k ≤ 4 * changes2 k (k+1) y`. `&&` is left-associative, so
  `fin … = ((finA … && sorted2 …) && decide (…))`; the `#print`s of both (`Audit26.log`) show the identical elaborated
  terms (same `Decidable.decide` coercions). My `example (k l2 l3 n y) : fin k l2 l3 n y = ((finA k l2 l3 n &&
  sorted2 k (k+1) y) && decide (3 * 2^k ≤ 4 * changes2 k (k+1) y)) := rfl` type-checks for **all** inputs (in
  `Audit26.lean` and `EvalTests21.lean`).
- **`fin_of_parts`** is proved for all k, l2, l3, n, y: `decide_eq_true hc`, then `show` (the definitional unfolding
  above), `rw [ha, hs, hc']`, `rfl` on `(true && true) && true = true`. Nothing is evaluated (no literal occurs);
  axioms `[propext]`.
- **The three kernel statements match the glue.** `K26_fa: finA 26 26843546 40265318 root26 = true`;
  `K26_fs: sorted2 26 (26+1) L26.c26 = true`; `K26_fc: 3 * 2^26 ≤ 4 * changes2 26 (26+1) L26.c26`. `Final26` applies
  `chain_sound' 26 26843546 40265318 root26 (c1_L ++ … ++ c26_L) L26.d9 L26.c26 …` and passes
  `fin_of_parts L26.hfa L26.hfs L26.hfc` as its `fin 26 26843546 40265318 root26 L26.c26 = true`: the same k, l2, l3
  (= the exact lengths in my computation below), n = `root26`, y = `L26.c26` (the last network checkpoint, the same
  constant as the `y` of `chain_sound'` and the output of `hs26`). The implicit arguments of `fin_of_parts` are fixed
  by the three hypotheses and must unify with the expected type; a mismatch of any literal would be a type error, and
  `Final26` elaborates and replays. Same at k = 21 (`838861 1258291 root21 L21.c1`).

### Extra check 2: `LEAN_NAT_MAX_SIZE` is a resource limit

- **Evidence by run** (`logs/probe-nomax-K26_fs.log`, `logs/probe-withmax-K26_fs.log`). `lean` on `C6K2/K26_fs.lean`
  (the cheap one: `sorted2` on `c26`) with `env -u LEAN_NAT_MAX_SIZE`, otherwise as in the build: **exit 1**, error
  "Tactic `decide` failed. The elaborator is able to reduce the `Decidable` instance, but the kernel fails with:
  (kernel) the kernel refused a `Nat` numeral because its size exceeds the maximum; increase the LEAN_NAT_MAX_SIZE
  environment variable to allow it" (8.6 s). The same command with `LEAN_NAT_MAX_SIZE=8589934592`: exit 0 (8.1 s).
  So without the variable the kernel refuses (an error, the declaration is not added); it does not return a
  different truth value.
- **Where the toolchain defines it.** The Lean v4.36.0 toolchain on eventeo ships no kernel C++ sources (`src/lean/`
  holds only `.lean` files); the variable name and its two messages are in `lib/lean/libleanshared.so`: "the kernel
  refused a `Nat` numeral because its size exceeds the maximum; increase the LEAN_NAT_MAX_SIZE environment variable
  to allow it" and "the kernel refused to evaluate `Nat.pow` because the result would exceed the maximum numeral
  size; …". Both are refusals: the variable bounds which GMP computations the kernel attempts. I found no
  documentation page in the installed toolchain.
- It was set for every step of the k = 26 run (each log header) and for my replays and tests below; also not set for
  the k = 21 run (not needed there).

### Extra check 3: the new packing path produces untrusted data only

- `gen/pack.c` writes files; `#c6packf` turns a file into `C6K2.L<k>.p_P<q> : Nat := <literal>` by the same `addLit`
  as before (a safe definition the kernel type-checks). `natOfBytes8` is a plain `def` with structural recursion on
  fuel and a `for` over a finite range. Neither the command nor `natOfBytes8` adds an axiom, theorem, opaque,
  attribute or compiled implementation; no `unsafe`, `partial`, `implemented_by`, `native_decide` anywhere (scan).
- **Every use of a pack literal** (`#packUses` in `Audit26.lean`, over the whole environment): the only constants whose
  type or value mentions a `C6K2.L21.p_P*` or `C6K2.L26.p_P*` are the stage lists `C6K2.L21.c1_L` and
  `C6K2.L26.c1_L … c26_L` (value only: `(j, p_P<q> >>> r)` pairs). Those lists occur only as the list argument of
  `runL` in the `hs_i` equations (kernel-evaluated) and as `L` in `Final<k>` (`chain_sound'`, which holds for every
  list, and `runL_chunk`). So the masks are only mask arguments; wrong masks can only make a kernel check fail.
- Consistency (untrusted evidence, `logs/EvalTests21.log`): at k = 21 the `#c6packf` literals equal what the old
  `#c6pack` computes from `cert/m21.bin`, and `natOfBytes8 = natOfBytes` on both pack files.

### Extra check 4: the root, recomputed (`root26.c`, `k21.out`, `k25.out`, `k26.out`)

My own C program (GMP through hand-declared prototypes, the system `libgmp.so.10`; it does not use the package's
code), on eventeo, nice 19, `ulimit -v` 4 GB, one process. It builds n from the row by the contribution's display
(`contrib/lumen/c6-witnesses/NOTES.md`, "Short certificate"; public working copy at `72e73b2`, read-only):
n = f p² b^(L−3) + (b^E − 1)/p + A b^E + Σ_{i=1}^{s−1}((B + (i−1)Δ) mod M) b^(E − im) + C, b = 2^k, p = b − 1,
L = ⌊(b+3)/5⌋, E = sm; (b^E − 1)/p by exact division (remainder checked 0); the interior values (< M < 2^63 ≤ b^m)
placed into disjoint bit ranges; digits by cutting n² and n³ into k-bit blocks; D by a 2^k-entry table. Controls:
k = 21 gives +49,684 and k = 25 gives +1,965,500, the conj6k2 audit's values.

| k | bits(n) | n mod 2⁶¹−1 | n < b^13,421,773 | ℓ(n²), ℓ(n³) (sum = b) | D | D − 3b/4 | 0 a digit | time |
|---|---:|---:|---|---|---:|---:|---|---:|
| 26 | **348,966,088** | **545502469861943457** | yes | 26,843,546, 40,265,318 | 52,777,706 | **+2,446,058** | yes | 14.7 s |

Bit length and residue equal the builder's `[root]` line in `logs/26/data-26.txt`; n mod 10⁹+7 = 249190355 equals
the benes line; the lengths equal the l2, l3 of `K26_fa` and `Final26`. **In the kernel** (`EvalTests26.lean`,
`logs/EvalTests26.log`, exit 0, with the size setting): `root26 >>> 348966087 = 1`, `root26 % (2⁶¹−1) =
545502469861943457`, `root26 % (10⁹+7) = 249190355`, `root26 % (10⁹+9) = 422786128`. Since 0 is a digit, the
kernel-checked count is D − 1 = 52,777,705 (benes line), margin 2,446,057.

### Extra check 5: regenerated certificate and pack files

My `logs/26/data-26.txt` and `logs/21/data-21.txt` against the builder's: **identical** except the benes timing
field (`time=99s` vs `95s`; `2s` vs `1s`): `cert/m26.bin` 427,819,008 B `f8bbffda…`, `cert/p26_0.bin`
226,492,416 B `4cb0b9ec…`, `cert/p26_1.bin` `96f3521a…`; `cert/m21.bin` `e2c4f672…` (= the conj6k2 audit's),
`p21_0.bin` `13ddd039…`, `p21_1.bin` `f696b69f…`; every `[lit]`/`[root]` line, and even the sha256 of every literal
`.olean`, identical.

### Extra check 6: non-triviality at the new code path, k = 21 (`EvalTests21.lean`, `logs/EvalTests21.log`)

Kernel-checked (`decide +kernel`, exit 0), each part can be false: `finA 21 838862 1258290 root21 = false`,
`finA 21 838860 1258292 root21 = false`, `finA 21 838861 1258291 (root21 <<< 21) = false` (corrupted lengths /
root); `sorted2 21 22 L21.d1 = false` (the unsorted input word); `sorted2 21 22 (runL 21 (L21.c1_L.dropLast ++ [(20,
0)]) L21.d1) = false` (last stage mask zeroed); `¬ 3·2^21 ≤ 4·changes2 21 22 0` and `¬ 3·2^21 ≤ 4·changes2 21 22
(L21.c1 >>> 22·2^20)` (count fails); also `changes2 21 22 L21.c1 = 1622547` and a corrupted checkpoint
(`c1 ^^^ 2^22`) rejected. Untrusted `#eval` agrees and shows why the order check matters: with the last mask zeroed
the count is 1,860,089 (≥ 3b/4, would pass) but `sorted2` is false.

### Extra check 7: `leanchecker`

One module per process, every one exit 0: in run 2 with `LEAN_NAT_MAX_SIZE=8589934592` all 37 `G26_*`, 39 `K26_*`,
`Final26`, `Check26` (12.7–66.9 s for `K26_*`, ≤ 8,372 MiB); the changed shared modules `FinSplit` and `Gen`
replayed in run 1 (without the variable) and again by me with it (`logs/replay-withmax-C6K2.*.log`: 8.9 s, 9.2 s);
in run 1 also `Final21`, `K21_fa/fs/fc`, `G21_pk` and the other k = 21 and shared modules (18).

## What the theorems do NOT prove

- Existence at the single base 2^26 (and, rebuilt, 2^21). Not `Niceness.conj6constructive`: no program, no running
  time, no uniformity. `Check.lean` (all five exponents) was not built (needs the k = 22, 23, 25 Finals, not in
  this clone); its k = 26 lines are the same text as `Check26.lean`'s.
- Only 4D ≥ 3b (the kernel certifies a count D − 1 ≤ D), not the exact D, not niceness. The root's provenance is
  outside the Lean and nothing in the proofs depends on it.

## What I could not check / notes

- The kernel's GMP-accelerated `Nat` operations are trusted (standard Lean 4 base); here up to 1,811,939,328-bit
  words with the raised limit. The field calculus (`Fields2`, unchanged) is trusted to the kernel as in the conj6k2
  audit.
- k = 22, 23, 25 were not rebuilt (byte-identical; audited today).
- `NOTES.md` (read last) agrees with all of the above; it says no step was tried without the variable — the probe
  above now shows one k = 26 step refuses without it.
- Rule notes: on ivory I ran `sha256sum -c` over the 818-file mirror, `diff -rq`, `grep` scans and one `python3`
  string substitution on my own test file (instead of the Edit tool), all seconds long; one attempted write to
  `/dev/shm` (a scratch sort) was declined by the harness and did not happen. The harness's own background-task output file
  for one polling call was written under `/tmp` on ivory (a few lines). No `pkill`/`pgrep -f/-P`; I recorded and
  polled the PIDs of my two `build.sh` runs (1244707 under 1244702; 1249836), both ended on their own. Nothing of
  mine is left running on eventeo or ivory (a `build.sh 27` running on eventeo at the end is another agent's).
  My checkout `eventeo:~/research/leanc/audit-conj6k2-26/` (`build/` 8.6 GB, `cert/` 0.9 GB) and
  `eventeo:~/research/leanc/audit-conj6k2-26-root/` are left in place and can be deleted when space is needed.
