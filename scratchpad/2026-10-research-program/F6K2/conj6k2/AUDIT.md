# AUDIT of `conj6k2` (library `C6K2`, k = 21, 22, 23, 25): independent rebuild and statement audit

Auditor: one agent, alone, 2026-12-15 (about 15:28–16:47 UTC). Brief: `LEANC/BRIEF-AUDIT.md` with the director's
substitutions for `conj6k2`; form and depth as in `F6K/conj6k/AUDIT.md`. I did not write this package and changed
nothing in it. Evidence: `F6K2/conj6k2-audit/`. `NOTES.md` was read last, after everything below was established.

## Verdict

**PASSED.** The mirror rebuilds from an empty build directory on a separate checkout with the package's own
`build.sh` (and its memory caps): `./build.sh 21 22 23` (95 steps) and then `KEEP=1 ./build.sh 25` (103 steps), every
step exit 0, no `sorry` and no error line in any log; `leanchecker` (Lean v4.36.0's kernel replay) passes on every one
of the 95 modules (94 `C6K2.*` and `Check`), one module per process. `C6K2.witness_21/22/23/25`,
`C6K2.root_spec_21/22/23/25`, `C6K2.chain_sound`, `C6K2.chain_sound'` and the four top-level `Check.lean` restatements
each depend on exactly `[propext, Classical.choice, Quot.sound]`; the 42 kernel-evaluated equations (`C6K2.L<k>.hp`,
`hw*`, `hs*`, `hf`) on `[propext]` or on no axiom. Read through the pinned definitions, each witness theorem says:
*at base b = 2^k (k = 21, 22, 23, 25) there is n < b^(⌊(b−2)/5⌋+1) with ℓ_b(n²) + ℓ_b(n³) = b whose square and cube
together use at least 3b/4 distinct digit values*, word for word the shape of `C6K.witness_17`. My own exact
computation (Python with GMP for the two products), building each root from the contributed row by the block formula
as the contribution states it, gives membership in I_b and D − 3b/4 = **+49,684, +140,182, +365,520, +1,965,500**, and
the Lean definitions `C6K2.root21/22/23/25` are the same integers (bit length and residues modulo six moduli by
`#eval`, and bit length and three residues each **checked by the kernel**). The package proves four existence
statements at four bases; it does **not** prove `Niceness.conj6constructive`, and nothing at k = 26 (`root26` is
defined, reachable from no theorem).

## Part 1: rebuild

**Sources** (`checkout-before.sha256`, `checkout-after.sha256`). The mirror `F6K2/conj6k2/` matches every one of the
460 lines of `F6K2/MIRROR.sha256` (header: eventeo HEAD `8661582…`, clean). My checkout
`eventeo:~/research/leanc/audit-conj6k2/` was made by rsync from the mirror without `NOTES.md` and `logs/`; its 103
source files hash equal to the mirror list before the builds, and unchanged after both runs ("CHECKOUT-UNCHANGED").
I never read or touched `~/research/leanc/conj6k2/` or `scratch-6k2/` (nor `conj6k2-26/`, which a process not mine
was using during my run).

**Dependencies** (`deps.txt`). Nothing downloaded; no `lake update`, no `cache get`. `.lake/packages` is ten absolute
links, each the `readlink -f` of the matching link of `~/research/leanc/conj6k/.lake/packages` (→
`leanc/digitsum-crude/.lake/packages/*`; `niceness-conjectures` → `leanc/conj10/.lake/packages/`), the same targets
as the conj6k audit. Every clone is at its `lake-manifest.json` revision with a clean tree (mathlib `fc4f59e5…`,
batteries `b4b25a38…`, aesop `66ff77cf…`, Qq `ff055a2f…`, plausible `054b228c…`, LeanSearchClient `4fb58e74…`,
importGraph `8370c640…`, proofwidgets `2f0f3520…`, Cli `50810f72…`); the manifest differs from conj6k's only in the
package name. `niceness-conjectures` is at `7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c`, clean, and its
`conjectures/lean/` is sha256-identical, file for file (ten files incl. `lakefile.toml`, `lean-toolchain`), to the
reference copy `scratchpad/2026-11-external/dan-1130/conjectures/lean/` (`Basic.lean eca15a04…`,
`Statements.lean 4cea6a1a…`). `lakefile.toml` sets no Lean options.

**What `build.sh` does** (read before running). Without `KEEP=1` it deletes `build/` and `cert/`. Then, sequentially,
one process at a time, each step `nice -n 19` under `timeout` (3000 s; 600 s for Python steps), each step first
waiting (≤ 10 min, else stop) until available memory − 3 GB ≥ 8 GB: (0) `gen/mkk.py check` (byte-for-byte
reproduction of all 88 generated modules; Python, `ulimit -v 4 GB`); (1) `cc -O2 gen/benes.c` against the system
libgmp, then for each k `benes cert/m<k>.bin k <PR 6 row>`; the build stops unless its summary line shows the row's
l₂, l₃, D and `sorted=1 4*changes>=3b=1`; size and sha256 of each certificate go to `data-<k>.txt`; (2) core modules
`Core2, Split, Roots, Gen` with `lean -j1 -s 65536 -o build/C6K2/<m>.olean` under `ulimit -v` = available − 3 GB,
`LEAN_PATH=build`; (3) Mathlib modules `Fields2, Bridge2` via `lake env lean` in a systemd user scope with
`MemoryMax` = available − 3 GB, `MemorySwapMax=0`; (4) per k, the generated modules in `mkk.py modules k` order (G
literal modules and K kernel modules core, `Final<k>` Mathlib), then the `[lit]`/`[root]` lines into `data-<k>.txt`;
(5) `Check.lean` only if every `Final` it imports is built (so it is skipped in run 1 and built in run 2); (6)
`leanchecker <module>` for every module built in this run, one per process, same scope. It stops at the first
non-zero exit or log line matching `sorry`/`error`. Each step is wrapped by `tools/wrap.py` (5 lines: run, print
wall, `ru_maxrss` of children, exit code). It writes only inside the package directory. I ran it unchanged in my
checkout, detached with nohup (PIDs recorded in `build1.pid`, `build2.pid`), and polled.

**Generators** (read before running). `gen/mkk.py` (standard library only) writes the text of `G<k>_*`, `K<k>_*`,
`Final<k>` from a table of the four PR 6 rows, lengths, D and a layout (word parts, network chunks); `check` mode
compares. `gen/benes.c` (untrusted): builds n from the row with GMP (prototypes declared by hand; struct layout =
GMP's `__mpz_struct`), the 2^k base-b digits of n² then n³, a stable counting sort, a Beneš routing of the sorting
permutation into 2k − 1 stage masks (stage s at distance 2^(k−1−s) for s < k, 2^(s−k+1) after), replays the masks,
checks sortedness and writes the masks, (2k−1)·2^k/8 bytes. `C6K2/Gen.lean` (`import Lean`, untrusted): four
elaboration commands that compute, in the interpreter, `#c6pre` d0 := pre k l2 root (the root taken from the compiled
`Roots` definitions by a fixed name table `rootOf`), `#c6spread` dᵢ := spreadD …, `#c6pack` (reads `cert/m<k>.bin`,
checks its size, packs k+1 stage masks into one literal `p_P<q>` in field layout), `#c6pchunk` (cᵢ_L := the list of
(j_s, p_P<s/(k+1)> >>> (s mod (k+1))) as an `Expr`, cᵢ := runL of it on the previous checkpoint); each result is added
by `addDecl (Declaration.defnDecl …)` with `safety := .safe`, i.e. an ordinary definition whose value (a raw `Nat`
literal or that list) the kernel type-checks. It adds no axiom, theorem, opaque or attribute.

**Build** (`logs/21-22-23/`, `logs/25/`: `summary.txt`, `<step>.log`, `data-<k>.txt`; eventeo load 6–12 from other
jobs; 13.7–15 GB available at each step start, caps 9.8–12.0 GB).

- Run 1, `./build.sh 21 22 23`, 15:29:43–15:50:26 UTC (20 min 43 s): 95 steps, all exit 0 (Check SKIPPED as designed,
  since `Check.lean` imports `Final25`); 45 replays.
- Run 2, `KEEP=1 ./build.sh 25`, 15:54:14–16:41:27 UTC (47 min 13 s): 103 steps, all exit 0, including `Check`;
  50 replays (the 49 k = 25 modules and `Check`). `LEAN_NAT_MAX_SIZE=unset` in both summaries' first line.

| step | k = 21 | k = 22 | k = 23 | k = 25 |
|---|---|---|---|---|
| benes (untrusted) | 1.8 s / 60 MiB | 3.9 s / 121 | 8.7 s / 242 | 42.2 s / 984 |
| G* literal modules (untrusted), sum of wall (pack) / max RSS | 61.8 s (51.1) / 1,855 | 148.7 s (127.3) / 1,940 | 315.5 s (271.1) / 2,198 | 1,832.0 s (1,611.7) / 2,843 |
| K* kernel modules: count, sum of wall, max RSS | 4, 19.2 s, 4,406 | 5, 30.1 s, 4,812 | 9, 59.0 s, 5,259 | 24, 246.2 s, 6,223 |
| Final<k> (Mathlib) | 12.1 s / 6,776 | 9.0 s / 6,779 | 7.4 s / 6,827 | 11.0 s / 6,771 |
| leanchecker on the k modules (one per process) | 9 × 9.0–12.8 s, ≤ 6,276 | 11 × 8.9–16.0 s, ≤ 6,277 | 19 × 9.0–21.0 s, ≤ 6,325 | 49 × 8.8–44.3 s, ≤ 6,261 |

Shared: Core2 0.9 s / 475 MiB, Split 0.5 s, Roots 0.5 s, Gen 2.8 s / 1,578 MiB, Fields2 23.2 s / 6,669 MiB, Bridge2
11.8 s / 6,569 MiB, Check 7.1 s / 6,823 MiB; their replays 8.4–14.7 s, ≤ 6,089 MiB; replay of Check 11.9 s / 6,317
MiB. Mine: `Audit.lean` (Mathlib scope) 11.1 s / 6,832 MiB exit 0; `EvalTests.lean` (core, `ulimit -v` cap) 80.2 s /
4,485 MiB exit 0. Peak RSS is `ru_maxrss` (Mathlib steps include ~6 GB of mapped Mathlib oleans). Times agree with
`NOTES.md`'s table within seconds (mask packing at k = 25: 1,612 s vs the builder's 1,796 s). Disk at the end:
`build/` 3.08 GB, `cert/` 286 MB.

Warnings (`Fields2`, `Bridge2`, `Gen` logs): linter and deprecation warnings only (unused simp arguments, unused
variable `hm`, unreachable tactic, `simp` closes the goal, deprecated `if_pos/if_neg/if_true/if_false`,
`Set.mem_setOf_eq`, `Lean.levelZero`); none mentions `sorry`; none affects what is proved.

**Axioms** (`logs/Audit.log`, and the build's `Final*.log`, `Check.log`): `[propext, Classical.choice, Quot.sound]`
for `C6K2.witness_21/22/23/25`, `C6K2.root_spec_21/22/23/25`, `C6K2.chain_sound`, `C6K2.chain_sound'`,
`witness_21/22/23/25` (Check); `[propext]` for every `hw*`, `hs*`, `hf` of k = 21, 22, 23, 25 (38 theorems); **no
axioms** for `C6K2.L21.hp`, `L22.hp`, `L23.hp`, `L25.hp`. (`NOTES.md` says the `hp` print the same as `hf`; they
print fewer. Harmless.)

**Keyword scan** (`keyword-counts.txt`, `keyword-hits.txt`; whole-word grep over the 94 `C6K2/*.lean` files and
`Check.lean` for `sorry admit axiom native_decide unsafe implemented_by extern opaque partial instance notation
macro syntax elab set_option local scoped attribute @[ #eval run_cmd initialize IO ofReduceBool Classical _root_
export decide noncomputable private sorryAx Lean. evalConst addDecl Environment ofNat`):
- none of `sorry`, `admit`, `axiom` (only `#print axioms`), `native_decide`, `unsafe`, `implemented_by`, `extern`,
  `opaque`, `partial`, `instance`, `notation`, `macro`, `syntax`, `local`, `scoped`, `attribute`, `@[`, `#eval`,
  `run_cmd`, `initialize`, `ofReduceBool`, `Classical`, `_root_`, `export`, `noncomputable`, `private`, `sorryAx`.
- `elab` (4) and `IO` (5), `addDecl` (1), `import Lean`: all in `Gen.lean` — the four `#c6*` commands, timestamps,
  `IO.println` of `[lit]` lines, reading the certificate file, and `addDefn`. **Harmless**: elaboration-time code
  whose only effect on the environment is safe definitions checked by the kernel (above); no theorem refers to any
  `C6K2.Gen.*` constant (checked: not reachable from any main theorem, below).
- `evalConst` (1): in a comment of `Gen.lean` ("no `evalConst`"). Recursion in `Gen.lean` is structural with fuel
  (`natOfBytes`, `repI`, `spreadDI`, `runLI`); loops are `for` over finite ranges. **No `partial`, `unsafe`,
  `implemented_by`, `native_decide` anywhere.**
- `set_option maxRecDepth 100000` (42 times, once in each `K*` module). **Harmless**: an elaborator recursion limit.
- `decide` (47): 42 × `by decide +kernel`, one per `K*` module, the module's only theorem; 4 inside proofs or
  statements of `Fields2.lean` (`decide (q < w)` as a Bool term); 1 in a comment. `decide +kernel` has the kernel
  reduce the `Decidable` instance itself (GMP-accelerated `Nat` operations); it adds no axiom (unlike `native_decide`
  / `ofReduceBool`, absent from every printout) and is replayed by `leanchecker`.
- Module shapes (checked by pattern over all files): every `K*` module consists only of one `import C6K2.G…`, a
  comment, `set_option maxRecDepth 100000` and one theorem of one of the four forms
  `(C6K2.pre k l2 C6K2.root<k> == C6K2.L<k>.d0) = true`, `(C6K2.spreadD k t u d_{i−1} == d_i) = true`,
  `(C6K2.runL k c_i_L c_{i−1} == c_i) = true`, `C6K2.fin k l2 l3 C6K2.root<k> c_last = true`; every `G*` module only
  of imports, a comment and `#c6*` commands. `mkk.py check` reproduced all 88 generated files byte for byte (both
  runs' `gen-check.log`).

**Name check.** With `pp.fullNames`, the type of `C6K2.witness_25` mentions exactly `Niceness.I`,
`Niceness.distinctLetters` and core/Mathlib arithmetic (`Exists`, `And`, `Membership.mem` via `Finset.instSetLike`,
`HPow` via `Monoid.toNPow`/`Nat.instMonoid`, `LE`, `HMul`, `OfNat`); `root_spec_25` adds only `C6K2.root25`;
`chain_sound` adds `C6K2.runL`, `C6K2.word2`, `C6K2.fin` (`logs/Audit.log`). Transitively from type and proof of each
`C6K2.witness_k`, 7,717–7,799 constants are reachable, of which 212–293 are `C6K2.*`; the `Niceness.*` among them are
exactly `I, distinctLetters, len, lengthRoots, rootBound, word, word.eq_1`; **`C6K2.root26` is not reachable from any
of them, nor is any `C6K2.Gen.*` constant**. My `Audit.lean` retypes the four statements against the pinned names as
`example`s closed by the package's theorems, and shows 2^21, 2^22, 2^23, 2^25 ∈ `Niceness.powTwoFamily`; all
type-check.

## Part 2: statement audit

### The statements, as printed by Lean (`logs/Audit.log`)

```
C6K2.witness_k    : ∃ n ∈ Niceness.I (2 ^ k), 3 * 2 ^ k ≤ 4 * Niceness.distinctLetters (2 ^ k) n        (k = 21, 22, 23, 25)
C6K2.root_spec_k  : C6K2.root<k> ∈ Niceness.I (2 ^ k) ∧ 3 * 2 ^ k ≤ 4 * Niceness.distinctLetters (2 ^ k) C6K2.root<k>
C6K2.chain_sound  : ∀ (k l2 l3 n : ℕ) (L : List (ℕ × ℕ)) (y : ℕ), 1 ≤ k → C6K2.runL k L (C6K2.word2 k l2 n) = y →
                      C6K2.fin k l2 l3 n y = true → n ∈ Niceness.I (2 ^ k) ∧ 3 * 2 ^ k ≤ 4 * Niceness.distinctLetters (2 ^ k) n
C6K2.chain_sound' : the same with the word given by an equation: word2 k l2 n = x0 → runL k L x0 = y → fin … = true → …
```

`Check.lean`'s `witness_21/22/23/25` are the same four statements verbatim, ascribed to the `C6K2` theorems.
**Extra check 6:** the statement shape is identical to `C6K.witness_17` as printed in `F6K/conj6k/AUDIT.md`
(`∃ n ∈ Niceness.I (2 ^ 17), 3 * 2 ^ 17 ≤ 4 * Niceness.distinctLetters (2 ^ 17) n`). The explicit-root forms name a
closed term, `C6K2.root<k> := C6K2.rowRoot k m s f A B Δ M C` with the PR 6 row's nine numbers (`Roots.lean`, core
only), and state for it exactly the output condition of `conj6constructive` (`t.mem 0 ∈ I b ∧ 3 * b ≤ 4 *
distinctLetters b (t.mem 0)` at b = 2^k): what an assembly needs that shows a program outputs `C6K2.root<k>` (it
would need that equality as its own lemma; `rowRoot` is a plain computable definition, so it can be unfolded or
evaluated).

### The pinned definitions, literally

- `I b = lengthRoots b 2 3 = {n ∈ range (b ^ rootBound b 2 3) | len b (n^2) + len b (n^3) = b}`,
  `rootBound b 2 3 = (b − 2)/(2+3) + 1` (ℕ: truncated subtraction, floor division; not degenerate at b ≥ 2^21),
  `len b x = (Nat.digits b x).length` (number of base-b digits, no leading zeros, 0 for x = 0).
  So **n ∈ I_b ⇔ n < b^(⌊(b−2)/5⌋+1) and ℓ_b(n²) + ℓ_b(n³) = b**; n = 0 is excluded by the length condition.
- `distinctLetters b n = (Nat.digits b (n^2) ++ Nat.digits b (n^3)).toFinset.card`: **the number of distinct digit
  values among the base-b digits of n² and n³** (internal zeros count, leading zeros do not exist).
- So `witness_k` says: **at b = 2^k there is n < b^(⌊(b−2)/5⌋+1) with ℓ_b(n²) + ℓ_b(n³) = b whose square and cube
  together show at least 3b/4 distinct digit values.** 21, 22, 23, 25 are in `powTwoFamily` (= {2^k : k ≥ 3, 4 ∤ k}).
- Non-vacuity: the existential is witnessed by a specific large root (below), not a degenerate value; 4D ≥ 3b is a
  real constraint (D ≤ b; the non-witness b^(L−1) has D = 2 and fails, extra check 3).

### `fin`, `runL`, `word2` and what they call, in ordinary words (extra check 2)

Write b = 2^k, w = k + 1; a natural number is read as consecutive w-bit **fields**. (`Core2.lean`, `Split.lean`;
core Lean.)
- `word2 k l2 n = spread k k (n·n + (n·n·n <<< k·l2))`: the inner number W has as its consecutive k-bit blocks the
  base-b digits of n² and, from block l2 on, those of n³; `spread` (k steps, each adding a masked part times
  2^(2^t) − 1) moves block i to field i of width k + 1, leaving the top bit (guard) of each field clear.
  `pre`/`spreadD` (Split) are the same computation cut into parts; `spread_split`/`spread_chunk`/`word2_chain` are
  proved, by definitional unfolding, to compose.
- `runL k L x` applies the stages (j, m) of L in order; `cstage k w j m x` with j < k: c := (m AND bot k w j)·(2^w − 1),
  where `bot` has a 1 only at the bottom bit of each field i < 2^k with bit j of i clear; t := (x XOR (x >> s)) AND c,
  s = w·2^j; result x XOR t XOR (t << s). Whatever m is, c is all-ones on some lower fields of the pairs
  (i, i + 2^j) and zero elsewhere, so the stage exchanges whole fields i and i + 2^j where selected and changes
  nothing else; j ≥ k is the identity.
- `fin k l2 l3 n y` is true iff all of: l2 + l3 = 2^k; n < 1 <<< (k·((2^k − 2)/5 + 1)) (= the `rootBound` bound);
  2^(k(l2−1)) ≤ n·n < 2^(k·l2) and 2^(k(l3−1)) ≤ n·n·n < 2^(k·l3) (l2, l3 are the exact base-b lengths of n², n³;
  l = 0 is excluded inside the proof since it forces n = 0, which then fails the other lower bound); `sorted2 k w y`
  (with prev = y shifted up one field, truncated to 2^k fields, and G = the guard bits: ((y OR G) − prev) AND G = G,
  i.e. y₀ ≤ y₁ ≤ … ≤ y_{2^k−1} with y₋₁ = 0); and 3·2^k ≤ 4·`changes2 k w y` (= #{i < 2^k : yᵢ ≠ yᵢ₋₁}, flags at the
  guard bits shifted down and summed by reduction mod 2^w − 1, exact since the sum ≤ 2^k < 2^w − 1).

**Why "true" implies the conclusion, whatever the masks and checkpoint literals are.** `chain_sound` is proved for
every k ≥ 1, l2, l3, n, **every list L** and every y. Lengths and bound in `fin` give n ∈ I_b directly
(`digits_length_of_bounds`; length sum l2 + l3 = b; the same bound expression). For the count: (a) `word2_fields`:
each of the 2^k fields of `word2` is a genuine element of `Nat.digits b (n²)` or `Nat.digits b (n³)` (field i < l2 is
digit i of n², field i ≥ l2 is digit i − l2 < l3 of n³; no padding zero can be counted, because l2 and l3 are the exact
lengths); (b) `cstage_fld`/`runL_fld`/`runL_fields`: every output field of every stage equals some input field, for
any mask (the network is not proved to sort and need not be); (c) `changes2_le`: if `sorted2` holds, the number of
changes is at most the number of distinct field values. Hence 3b ≤ 4·changes ≤ 4·|values of y| ≤ 4·|values of the
word| ≤ 4·distinctLetters. Wrong masks give an unsorted y and `fin` false; they cannot make it pass.
The **checkpoint literals** (d0, dᵢ, cᵢ) and the **packed masks** (`p_P<q>`) are untrusted: each literal occurs only
(i) on the right of an `==` in a `K*` theorem whose left side is the defined function applied to the previous literal
(or to `root<k>` for d0), which the kernel evaluates, and (ii) in `Final<k>` as an argument of `chain_sound'` (x0 = the
last d, y = the last c) and of the glue lemmas `word2_chain`, `spread_chunk`, `runL_chunk` that turn the checked
equations into `word2 k l2 root = x0` and `runL k (c1_L ++ … ++ cC_L) x0 = y`. The masks occur only inside the lists
cᵢ_L, i.e. as L, which `chain_sound` quantifies over. `fin` is kernel-evaluated on `root<k>` itself (the formula, not
a literal). So the chain is: kernel-evaluated `pre k l2 root = d0`, `spreadD … = dᵢ`, `runL cᵢ_L c_{i−1} = cᵢ`,
`fin … root c_last = true`, composed by proved lemmas into the hypotheses of `chain_sound'`; nothing in it can be
supplied by the generator except values that the kernel then re-derives. I read `chain_sound`, `chain_sound'`,
`word2_fields`, `runL_fields`, `digits_length_of_bounds`, `runL_fld`, `runL_append`, `runL_chunk` and the statements
of `cstage_fld`, `changes2_le`, `spread_fld` (all proved, Mathlib-only axioms); the 719-line field calculus in
`Fields2.lean` is trusted to the kernel, not re-proved by hand.

**`Gen.lean` cannot introduce an axiom or bypass the kernel** (from the source): it calls `addDecl` with
`Declaration.defnDecl` only (`safety := .safe`, type `Nat` or `List (Nat × Nat)`), which the kernel checks like any
definition; it registers no attribute, compiler implementation, extern or axiom; its computed values enter proofs only
through the kernel-checked equations above; the four `#print axioms` families show no extra axiom; and
`leanchecker`, which replays the environment from the `.olean` files independently of the elaborator, passes on every
`G*`, `K*` and `Final` module. (A side effect of `addDecl` without compilation: the literal constants have no compiled
code, so `#eval` cannot use them by name; my tests read them with `C6K2.Gen.litOf`.)

### The roots, recomputed (extra check 1; `roots.py`, `roots-18-21-22.out`, `roots-23-25.out`)

My own script (Python integers for the construction, libgmp via ctypes only for n·n and n²·n; it does not import or
read the package's code), on eventeo, nice 19, one process, `ulimit -v 4 GB`. It reads the rows from the
contribution's `Replay.lean` (public working copy, `contrib/lumen/c6-witnesses/`, commit `9603f755`), identical to
`contrib-checks/pr6/rows.txt` and to the nine numbers in each `Roots.lean` definition, and builds
n = f p² b^(L−3) + (b^E − 1)/p + A b^E + Σ_{i=1}^{s−1}((B + (i−1)Δ) mod M) b^(E − im) + C (b = 2^k, p = b − 1,
L = ⌊(b+3)/5⌋, E = sm; the contribution's `NOTES.md` lines 24–28; (b^E − 1)/p computed by exact division, remainder
checked 0; M < b^m checked so the interior terms do not overlap). Digits by cutting n² and n³ separately into k-bit
blocks. As a control, k = 18 gives the conj6k audit's D = 197,699 (+1,091).

| k | b | bits(n) | n < bound | ℓ(n²), ℓ(n³) (sum = b) | D (= contributed) | D − 3b/4 | 0 a digit | time |
|---|---:|---:|---|---|---:|---:|---|---:|
| 21 | 2,097,152 | 8,808,035 | yes | 838,861, 1,258,291 | 1,622,548 | **+49,684** | yes | 1.7 s |
| 22 | 4,194,304 | 18,454,934 | yes | 1,677,722, 2,516,582 | 3,285,910 | **+140,182** | yes | 3.1 s |
| 23 | 8,388,608 | 38,587,593 | yes | 3,355,443, 5,033,165 | 6,656,976 | **+365,520** | yes | 9.7 s |
| 25 | 33,554,432 | 167,772,155 | yes | 13,421,773, 20,132,659 | 27,131,324 | **+1,965,500** | yes | 38.4 s |

All four match the expected surpluses and the contribution's D; the lengths equal the l2, l3 in `K<k>_f` and
`Final<k>`. Since 0 is a digit at every k, the kernel-checked count is D − 1 (1,622,547 at k = 21 by my `#eval`; the
package's benes lines give D − 1 at every k), still ≥ 3b/4 (margins 49,683 … 1,965,499).
**Same integers in Lean:** `#eval` of `C6K2.root21/22/23/25` (`logs/EvalTests.log`) gives the same bit lengths and the
same residues modulo 10⁹+7, 10⁹+9, 998244353, 2⁶¹−1, 2⁸⁹−1, 2¹²⁷−1 as my Python (all 24 agree); and **by the kernel**
(`decide +kernel` examples in `EvalTests.lean`, exit 0): `root<k> >>> (bits − 1) = 1` (so the bit length is exact) and
`root<k> mod (2⁶¹−1)`, `mod (2¹²⁷−1)`, `mod (10⁹+7)` equal my values, for each of the four k. The package's own
`data-<k>.txt` `[root]` lines (bits, residue mod 2⁶¹−1) agree with both.

### Non-triviality (extra check 3; `EvalTests.lean`, `logs/EvalTests.log`)

`#eval` (untrusted evidence) at k = 21: `fin` is **true** on (root21, c1) and the stages rebuilt from the pack
literals take d1 to c1; it is **false** on the unsorted word d1 (`sorted2 d1` false), on y = 0, with (l2, l3) shifted
by (+1, −1) and (−1, +1); the checkpoint equations are **false** for c1 XOR 1, for d1 XOR 1 as input, for
`pre (root21 + 1) == d0`, for `spreadD (d0 XOR 1) == d1`; for the non-witness n = b^(L−1) (in I_b, D = 2) `fin` is
false both on its sorted word (0, …, 0, 1, 1: changes2 = 1) and on its word run through root21's stages; at b = 32,
n = 32⁶ (in I_32, D = 2) `fin` is false after all-masks-set stages, after no stages, and on 0. **Kernel-checked**
(`decide +kernel`, exit 0): `fin 21 … root21 L21.d1 = false`, `fin 21 … root21 0 = false`,
`(runL 21 L21.c1_L L21.d1 == (L21.c1 ^^^ 1)) = false`, `fin 21 838861 1258291 (b^(L−1)) (its sorted word) = false`,
`fin 5 13 19 (32^6) (runL 5 [] (word2 5 13 (32^6))) = false`.

### Certificates regenerated deterministically (extra check 4)

`cert/m<k>.bin` sha256 in my `data-<k>.txt` vs the package's `logs/<run>/data-<k>.txt`: **identical** at all four k
(m21 10,747,904 B `e2c4f672…`; m22 22,544,384 B `9e76b0f9…`; m23 47,185,920 B `7ab7d6bf…`; m25 205,520,896 B
`47e0ff77…`). The benes summary lines (l2, l3, D, changes, sorted, margin, n mod 10⁹+7) are identical, all 50 `[lit]`
and `[root]` lines (bit length and residue mod 2⁶¹−1 of every literal) are identical, and even the sha256 of every
literal `.olean` listed in `data-<k>.txt` is identical to the builder's. (Not needed for soundness: the masks are
untrusted.)

### Kernel settings (extra check 5)

`LEAN_NAT_MAX_SIZE` is unset in both runs (first line of each `summary.txt`) and in my own Lean runs (same shell). The
Lean options: `-j1 -s 65536` (one worker thread, thread stack size) for core steps; none for Mathlib steps and
`leanchecker`; `set_option maxRecDepth 100000` in `K*` modules (elaborator limit); `lakefile.toml` sets no options; no
`debug.skipKernelTC` or similar anywhere. None of these weakens checking: they are resource limits; the kernel either
completes an evaluation or the step fails (a raised `LEAN_NAT_MAX_SIZE`, were it set, would only let GMP-accelerated
evaluation handle larger numbers). The memory caps (`ulimit -v`, `MemoryMax`) likewise can only make a step fail.

## What the theorems do NOT prove

- **Existence at four fixed bases** (2^21, 2^22, 2^23, 2^25). Nothing about other members of `powTwoFamily`; nothing
  at k = 26 or 27 (`root26` is defined in `Roots.lean` and named in `Gen.rootOf`, but no module applies `#c6pre` to it
  and no theorem reaches it).
- **Not** `Niceness.conj6constructive`: no RAM program, no running-time bound, no uniformity in b.
- Only the lower bound 4D ≥ 3b; the exact D values are not proved in Lean (the kernel certifies a count ≤ D, here
  D − 1). No niceness (D = b). The provenance of the roots (the contribution) is outside the Lean; nothing in the
  proofs depends on it.

## What I could not check / notes

- I did not inspect the kernel's GMP-accelerated `Nat` operations (standard trusted base of Lean 4); the proofs rest
  on them for the 42 large evaluations (up to 872,415,232-bit words at k = 25).
- The field calculus of `Fields2.lean` and `spread_fld` are trusted to the kernel (they build, replay, use no extra
  axiom), not re-proved by hand; I read the statements and the structure of the soundness chain.
- I did not run `leanchecker` on several modules in one process (the conj6k audit's crash mode; `build.sh` replays one
  per process, as prescribed).
- `NOTES.md` (read last) agrees with everything above (statements, axioms, roots, D − 1 counts, layouts, the generator
  changes, `root26` unused, `LEAN_NAT_MAX_SIZE` unset); minor: it says `hp` prints like `hf` (it prints no axiom) and
  its run 1 has 97 steps (the builder's run 1 still had a `Check.lean` without k = 25; the mirror's skips it). The
  builder's runs built commits `85bb0e1` and `7622cbe`; my rebuild is of the mirror (HEAD `8661582`), so the
  results above are for the recorded sources.
- Process hygiene: I recorded and polled the PIDs of my two `build.sh` runs (1169806 under shell 1169800; 1190665);
  both ended on their own. In a first `EvalTests` attempt the twelve `#eval` lines that named literal constants failed to compile (the literal constants
  have no compiled code, see above); I rewrote them and reran the whole file (exit 0). No `pkill`/`pgrep -f/-P` used.
  Nothing of mine is left running on eventeo or ivory. My checkout `eventeo:~/research/leanc/audit-conj6k2/` (with its
  `build/` 2.9 GB and `cert/` 273 MB) and Python directory `eventeo:~/research/leanc/audit-conj6k2-py/` are left in
  place; eventeo `/` had 11 GB free at the end (another session was building `conj6k2-26` meanwhile), so they can be
  deleted if space is needed.
