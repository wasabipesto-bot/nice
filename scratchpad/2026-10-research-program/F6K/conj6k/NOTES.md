# conj6k: kernel-checked witnesses for conjecture 6 (constructive form) at k = 17, 18, 19

Line F6K, 2026-12-15. Package on eventeo: `~/research/leanc/conj6k/` (library `C6K`, its own git repository, local
commits only). This directory is its mirror (sources and logs; no `.lake`, no `build/`). It turns the C6-KERNEL
spike (`ASSESS/C6-KERNEL.md`, `ASSESS/c6kernel/`) into a reproducible package. No new mathematics: `Core.lean`,
`Fields.lean`, `Bridge.lean` are the spike's files byte for byte (sha256 `1163d8d8…`, `61587a0f…`, `30cfbc69…`, as
in `ASSESS/c6kernel/eventeo/C6K.sha256`).

## What is proved

`Check.lean` states, verbatim, in the shape of the F6W/F6W2 witness theorems (an existential; the root is in the
proof, not in the statement):

```lean
theorem witness_17 : ∃ n ∈ Niceness.I (2^17), 3 * 2^17 ≤ 4 * Niceness.distinctLetters (2^17) n
theorem witness_18 : ∃ n ∈ Niceness.I (2^18), 3 * 2^18 ≤ 4 * Niceness.distinctLetters (2^18) n
theorem witness_19 : ∃ n ∈ Niceness.I (2^19), 3 * 2^19 ≤ 4 * Niceness.distinctLetters (2^19) n
```

each ascribed to `C6K.witness_<k>` (`C6K/Witness.lean`), which is `⟨C6K.n<k>, C6K.ok2_sound k _ _ _ _ C6K.ok<k>⟩`.
Pinned definitions: `niceness-conjectures` at `7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c` (clean;
`NicenessConjectures/Basic.lean` sha256 `eca15a04…`, the same as F6W/F6W2). Mathlib `fc4f59e5…` (tag v4.36.0),
Lean v4.36.0.

`#print axioms` (logs/Check.log):

```
'witness_17' depends on axioms: [propext, Classical.choice, Quot.sound]
'witness_18' depends on axioms: [propext, Classical.choice, Quot.sound]
'witness_19' depends on axioms: [propext, Classical.choice, Quot.sound]
'C6K.witness_17' / 'C6K.witness_18' / 'C6K.witness_19': [propext, Classical.choice, Quot.sound]
'C6K.ok2_sound' depends on axioms: [propext, Classical.choice, Quot.sound]
'C6K.ok17' / 'C6K.ok18' / 'C6K.ok19' depends on axioms: [propext]
```

Like F6W/F6W2 this proves three existence statements at three bases; it does **not** prove
`Niceness.conj6constructive`, and nothing is claimed for any k other than 17, 18, 19.

### The roots

| k | b | root `C6K.n<k>` (a formula in the Lean file) | where from | len n², n³ | D | 0 a digit | kernel count | 3b/4 |
|---|---:|---|---|---|---:|---|---:|---:|
| 17 | 131,072 | `185286452602 * (2^17)^26212 + ((2^17)^26212 - 1) / (2^17 - 1) + 10179642318` | n₁₇ of `C6M/PROOF.md` §1: H·b^E + (b^E−1)/p + τ, E = L−3, H, τ from `params(17)` of `C6M/c6m_lib.py` | 52,429, 78,643 | 98,670 | no | 98,670 | 98,304 |
| 18 | 262,144 | block formula with `lsum` (see `C6K/D18.lean`) | the contributed PR 6 row (k, m, s, f, A, B, Δ, M, C) = (18, 126, 396, 1782, 20878918117, 21860454252, 22443897231, 22906317483, 1589445764), `contrib-checks/pr6/rows.txt` line 1, confirmed in `contrib-checks/pr6/CHECK.md` | 104,858, 157,286 | 197,699 | yes | 197,698 | 196,608 |
| 19 | 524,288 | `53548052343051 * (2^19)^104855 + ((2^19)^104855 - 1) / (2^19 - 1) + 184264388583` | n₁₉ of `C6M/PROOF.md` §1, `params(19)` | 209,715, 314,573 | 394,647 | no | 394,647 | 393,216 |

The k = 18 formula is n = f p² b^(L−3) + (b^E − 1)/p + A b^E + Σ_{i=1}^{s−1} ((B + (i−1)Δ) mod M) b^(E − i m) + C
with p = b − 1, L = ⌊(b+3)/5⌋, E = s m. "Kernel count" is what `changes2` returns, predicted by the generator as
D minus 1 when 0 is a digit (the count starts against a virtual field y₋₁ = 0). (The spike's write-up gives D − 1 for
k = 17 and 19 as well; the generator finds no digit 0 there, so the count is D. Either way the check passes, and the
kernel, not this table, decides.)

**Large literals.** None in the final modules: each root is a short formula that the kernel evaluates itself
(`decide +kernel` unfolds `n<k>`); the numbers in it are the C6M parameters H, τ and the PR 6 row. The only large
literals in the package are the regression roots `C6K.Regression.n14`, `n15` (hexadecimal, 11,469 and 24,576 digits,
copied from `C6T/witness_k14.txt`, `witness_k15.txt` into `gen/roots/`); they are roots, not certificates. There is
no certificate or checkpoint data anywhere: the check recomputes n², n³, the word, the sort and the count.

### Regression (not results of this package)

`C6K/Regression.lean` proves `C6K.Regression.witness_13`, `_14`, `_15` (same statement shape, axioms
`[propext, Classical.choice, Quot.sound]`) from `C6K/R13.lean`–`R15.lean`. They are **duplicates** of the audited
witnesses (k = 13: `F6W/conj6w`, same root n₁₃ of C6M; k = 14, 15: `F6W2/conj6w2`, same hexadecimal roots), kept
only to exercise the routine on known cases. `Check.lean` does not import them.

## The routine in plain words (`C6K/Core.lean`, `ok2`)

Base b = 2^k, so a base-b digit is a k-bit block of the binary expansion.

1. **Fields.** Number x is read as consecutive fields of w bits: field i = ⌊x / 2^(w·i)⌋ mod 2^w (`fld w x i`).
   W = n² + n³·2^(k·l₂) has as its 2^k fields of k bits exactly the l₂ digits of n² followed by the l₃ digits of n³
   (l₂ + l₃ = b). `spread` widens them to fields of k + 1 bits in k word-parallel steps (each step moves the upper
   half of every group of 2^(t+1) fields up by 2^t bits). The extra top bit of each field is the **guard bit**, clear
   on input; it absorbs the borrow of a field-wise subtraction so that fields never interfere.
2. **The network.** `sortB` is a bitonic sorting network on the 2^k fields: k merges, merge p having stages at
   distances 2^p, …, 2^0. Each stage is a fixed handful of operations on the whole number: mask the lower partners (a)
   and the upper partners shifted down (bb); set the guard bits of a and subtract bb, so the guard bit of each field
   says a ≥ bb; xor with the direction mask; multiply the resulting 0/1 flag per field by 2^w − 1 to get a full-field
   swap mask; swap by xor. No operation is per digit.
3. **Order check.** `sorted2` compares the word with itself shifted by one field (y₋₁ = 0): with all guard bits set,
   (y | G) − prev keeps every guard bit iff y₀ ≤ y₁ ≤ … .
4. **Count.** `changes2` counts the i with yᵢ ≠ yᵢ₋₁: e = y xor prev is non-zero in exactly those fields; (e | G) − ones
   keeps the guard bit exactly there; shifting the guard bits down gives one 0/1 flag per field, and the flags are
   summed by taking the number mod 2^(k+1) − 1 (casting out, as the sum < 2^(k+1) − 1).
5. `ok2` also checks l₂ + l₃ = b, n < b^((b−2)/5+1) and b^(l−1) ≤ n^e < b^l for e = 2, 3 (so l₂, l₃ are the digit
   lengths), and 3b ≤ 4·count.

**Why the count is a lower bound on `distinctLetters`, and why soundness does not need the network to sort.**
`C6K.ok2_sound` (for all k ≥ 1, l₂, l₃, n) uses three facts, each proved for all inputs:
- `word2_fields` (via `spread_fld`): every field of the spread word is a digit of n² or of n³, i.e. its set of field
  values is a subset of `(Niceness.word (2^k) 2 3 n).toFinset`;
- `sortB_fld` (via `stage_fld`, `merge_fld`): every stage only replaces field i by the field i ± 2^j (the swap mask is
  uniform on each field because it is flag·(2^(k+1) − 1)), so every output field equals some input field. Nothing
  says the output is sorted;
- `changes2_le`: **if `sorted2` passes**, the number of i with yᵢ ≠ yᵢ₋₁ is at most the number of distinct field values
  (in a non-decreasing sequence each change is a new value).
So count ≤ |output values| ≤ |input values| ≤ distinctLetters. Whether the network sorts is irrelevant: if it did not,
`sorted2` would fail and the kernel check would be false. Only "lower bound", not equality, is proved.

### Proved for all inputs vs checked per k

- **For all inputs (Mathlib, `C6K/Fields.lean`, `C6K/Bridge.lean`):** the field calculus, `spread_fld`, `stage_fld`,
  `merge_fld`, `sortB_fld`, `changes2_le`, `word2_fields`, `digits_length_of_bounds`, and `ok2_sound`.
- **Per k, by the kernel (core Lean only, `C6K/D17.lean`–`D19.lean`):** `ok2 k l₂ l₃ n<k> = true` by
  `decide +kernel`: the kernel evaluates n, n², n³, the bounds, the spread, the k(k+1)/2 network stages, `sorted2` and
  `changes2` on numbers of (k+1)·2^k bits (GMP-accelerated `Nat` operations). The only option is
  `set_option maxRecDepth 100000` (an elaborator recursion limit; it does not change what the kernel checks).

## Modules (line counts)

| file | lines | Mathlib | content |
|---|---:|---|---|
| `C6K/Core.lean` | 116 | no | `rep`, `bot`, `ones`, `stage`, `merge`, `sortB`, `prev2`, `sorted2`, `changes2`, `sprMask`, `spread`, `word2`, `ok2`. Also the spike's unused design-1 definitions (`recs`, `pack`, `word`, `lower`, `ok`), kept so the file stays byte-identical to the spike; no final theorem uses them. (`C6K.word` is not `Niceness.word`; `Bridge` always writes `Niceness.word`.) |
| `C6K/Fields.lean` | 735 | yes | field calculus and the three structural lemmas |
| `C6K/Bridge.lean` | 125 | yes | `word2_fields`, `sortB_fields`, `ok2_sound` against the pinned definitions |
| `C6K/D17.lean`, `D19.lean` | 12 each | no | generated: root formula, `ok17`/`ok19` |
| `C6K/D18.lean` | 19 | no | generated: `lsum`, root formula, `ok18` |
| `C6K/Witness.lean` | 24 | yes | `C6K.witness_17`, `_18`, `_19` (the final theorems) |
| `C6K/R13.lean`, `R14.lean`, `R15.lean` | 12 each | no | generated, REGRESSION: roots and `ok13`–`ok15` in `C6K.Regression` |
| `C6K/Regression.lean` | 23 | yes | REGRESSION: `C6K.Regression.witness_13`–`_15` |
| `Check.lean` | 22 | yes | the three statements verbatim, `#print axioms` |
| `gen/gen.py` | 204 | — | the generator (standard library only) |
| `gen/c6m_lib.py` | 135 | — | verbatim copy of `C6M/c6m_lib.py` (sha256 `a042988d…`), for `params` |
| `gen/roots/witness_k14.txt`, `_k15.txt` | — | — | copies of `C6T/` (sha256 `b45ec7ff…`, `0559b479…`) |
| `build.sh` | 94 | — | the clean build; `tools/wrap.py` (5) measures wall time and peak RSS |

Keyword scan of all `.lean` files: no `sorry`, `admit`, `axiom` (except `#print axioms`), `native_decide`,
`implemented_by`, `extern`, `opaque`, `unsafe`, `partial`, `ofReduceBool`, `#eval`, `run_cmd`, `instance`,
`macro`/`elab`/`syntax`/`notation`, `noncomputable`; `set_option` only `maxRecDepth 100000` in the six generated files.

## Generating (eventeo)

The six root modules `C6K/D17,D18,D19,R13,R14,R15.lean` are generated and committed:

```
cd ~/research/leanc/conj6k && nice -n 19 bash -c 'ulimit -v 2000000; timeout 300 python3 -I gen/gen.py'
```

(about 6 s). It recomputes each root in Python, asserts that the Lean text denotes it (the formula string evaluated
as Python; for k = 18 the contributed form and a transcription of `lsum` agree; for the hex roots the literal is
re-read from the generated text), computes len n², len n³, D and whether 0 is a digit, asserts membership in I_b and
4·(D − [0 is a digit]) ≥ 3b, and writes the files. `python3 -I gen/gen.py --check` writes nothing and exits 1 unless
the committed files are reproduced byte for byte; `build.sh` runs it as its first step (logs/gen-check.log: all six
REPRODUCED).

## Building (eventeo)

`lakefile.toml`, `lake-manifest.json`, `lean-toolchain` are the spike's (= `conj6w2`'s) with the package name changed
to `conj6k` (lakefile `name`, manifest root `name`; nothing else). `.lake/packages` is a directory of ten absolute
links with the same targets as `conj6w2`'s (`leanc/digitsum-crude/.lake/packages/*`; `niceness-conjectures` →
`leanc/conj10/.lake/packages/niceness-conjectures`). Never `lake update`, never cache downloads.

```
cd ~/research/leanc/conj6k && ./build.sh        # ~3.5 min; logs/build-summary.txt, logs/<step>.log
```

`build.sh` deletes `build/`, then runs, one process at a time, nice 19, `timeout 540` each: the generator check; the
core-only modules `Core, D17, D18, D19, R13, R14, R15` under `ulimit -v` = available − 3 GB with Lean options
`-j1 -s 65536`; the Mathlib modules `Fields, Bridge, Witness, Regression, Check` in a systemd user scope with
`MemoryMax` = available − 3 GB, `MemorySwapMax=0`; then `leanchecker` (Lean v4.36.0's kernel replay checker) on every
module of the package, **one module per process**. A step does not start while its cap is below 8 GB.

**Memory caps, and why.** (From the spike.) With default options Lean reserves ~7.6 GB of address space beyond its RSS,
so under `ulimit -v` D19 died at the cap with only 2–4 GB in use; `-j1 -s 65536` cuts the reservation to ~2.5 GB.
`ulimit -v` cannot hold the ~6.5 GB of mmapped Mathlib oleans, so Mathlib steps are capped by real memory (cgroup).

**leanchecker, one module per process.** The first build (logs/diag/attempt1/) ran `leanchecker` on D17–19 together
(exit 0) and then on the nine other modules in one process, which died with SIGSEGV (exit 139) after 73 s (cgroup
memory peak 4.6 GB, so not the memory cap). Each of the nine alone passed (logs/diag/permod.out). The cause was not
investigated; `build.sh` was changed to one module per process (commit `459b87f`).

### Build table (clean rebuild, 2026-12-15 12:50:10–12:53:42 UTC, eventeo at load ≈ 6 from other jobs)

Source commit built: `459b87f4e2e047a16c9e68fd257cd537238ec53b` (clean tree). All exit codes 0; no log has `sorry` or
`error`. Warnings: 14 linter/deprecation warnings in `Fields`, 2 deprecation warnings in `Bridge` (`if_pos`,
`if_neg`), as in the spike; left as they are so the proof files stay byte-identical to the spike's.

| step | exit | wall (s) | peak RSS (MiB) | cap |
|---|---|---:|---:|---|
| gen-check | 0 | 5.6 | 78 | ulimit -v 2 GB |
| Core | 0 | 0.9 | 479 | ulimit -v ≈ 11.5 GB, `-j1 -s 65536` |
| D17 | 0 | 2.1 | 1,208 | same |
| D18 | 0 | 4.8 | 2,280 | same |
| D19 | 0 | 11.2 | 4,486 | same |
| R13 | 0 | 0.5 | 499 | same |
| R14 | 0 | 0.7 | 535 | same |
| R15 | 0 | 1.3 | 601 | same |
| Fields | 0 | 14.6 | 6,666 | MemoryMax ≈ 11.2 GB |
| Bridge | 0 | 10.8 | 6,566 | same |
| Witness | 0 | 6.5 | 6,533 | same |
| Regression | 0 | 6.5 | 6,533 | same |
| Check | 0 | 7.0 | 6,525 | same |
| leanchecker C6K.Core | 0 | 8.3 | 828 | same |
| leanchecker C6K.D17 | 0 | 9.9 | 1,186 | same |
| leanchecker C6K.D18 | 0 | 12.6 | 2,260 | same |
| leanchecker C6K.D19 | 0 | 19.2 | 4,467 | same |
| leanchecker C6K.R13, R14, R15 | 0 | 8.6, 8.5, 8.6 | 827, 827, 829 | same |
| leanchecker C6K.Fields | 0 | 14.6 | 6,086 | same |
| leanchecker C6K.Bridge | 0 | 11.9 | 6,088 | same |
| leanchecker C6K.Witness, Regression, Check | 0 | 11.5, 11.8, 11.7 | 6,082 each | same |

Peak RSS for Mathlib steps includes the mapped Mathlib oleans (~6.0–6.5 GB); the kernel check itself is the
difference. The core-only numbers match the spike's within 0.2 s and 15 MiB.

## Git

Repository `~/research/leanc/conj6k/.git`, local only (no remote). `901e185` sources, generator, generated modules;
`459b87f` build.sh replays one module per process (the commit built above); the next commit adds only `NOTES.md` and
`logs/` (check with `git diff --stat 459b87f HEAD`). The final head is given in the hand-back and in
`../MIRROR.sha256`'s header.

## Known limits

- **Memory grows with k.** Kernel-check peak RSS 1.2, 2.3, 4.5 GB at k = 17, 18, 19 (×2.2–2.5 per step; model
  k(k+1)²·2^k). Extrapolated: k = 21 ≈ 21 GB, k = 22 ≈ 49 GB, beyond eventeo (15 GB). The spike's untried remedy
  (one merge per declaration with literal checkpoints; shifts instead of `2^(w·2^k)` above 2²⁴) is not attempted
  here. **Nothing is claimed above k = 19**, nor for k = 16 (not in this package).
- The proof does not show the network sorts, only that a passing check is sound; a wrong network would make the
  check fail, not lie.
- The build needs about 11 GB of free memory (caps of 8 GB minimum; `leanchecker` D19 and the Mathlib steps peak at
  4.5–6.7 GB RSS).
