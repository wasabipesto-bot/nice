# conj6k2: kernel-checked witnesses for conjecture 6 (constructive form) at k = 21, 22, 23, 25, 26 and 27

**k = 27 leg (2026-12-15, 17:45–21:10 UTC; k = 27 PASSED, `C6K2.witness_27`, `C6K2.root_spec_27`): this copy is
the clone `~/research/leanc/conj6k2-27/` on eventeo (cloned from `conj6k2-26` at `8bd5e3d`), mirrored to
`F6K2/conj6k2-27/`. It adds k = 27 (root a LITERAL, `C6K2.root27`; finer splits with new glue lemmas in
`C6K2/Split3.lean`) and moves k = 21 to the new code paths as the regression; k = 22, 23, 25, 26 are unchanged and
were not rebuilt. Read the section "k = 27 leg" first; `DIFF-FROM-26.md` lists every file that differs from
`F6K2/conj6k2-26/`. Statements and axioms for k = 27 (`logs/27/Check27.log`):**

```
'witness_27' / 'C6K2.witness_27' / 'C6K2.root_spec_27' depends on axioms: [propext, Classical.choice, Quot.sound]
'C6K2.pre_of_parts' does not depend on any axioms
'C6K2.finA_of_parts' / 'C6K2.sorted2_of_parts' / 'C6K2.changes2_of_parts' / 'C6K2.fin_of_parts' depends on axioms: [propext]
```

**k = 26 leg (2026-12-15, 15:41–17:50 UTC; k = 26 PASSED, `C6K2.witness_26`, `C6K2.root_spec_26`): this copy is the clone `~/research/leanc/conj6k2-26/` on eventeo,
mirrored to `F6K2/conj6k2-26/`. It adds k = 26 and the three code changes that k = 26 needs; everything about
k = 22, 23, 25 below is unchanged from `F6K2/conj6k2/` (their files are byte for byte the same and were not rebuilt
here). Read the section "k = 26 leg" first; `DIFF-FROM-25.md` lists every file that differs from `F6K2/conj6k2/`.**

Line F6K2, 2026-12-15. Package on eventeo: `~/research/leanc/conj6k2/` (library `C6K2`, its own git repository,
local commits only, nothing pushed). Mirror on ivory: `F6K2/conj6k2/` (sources and logs; no `.lake`, no `build/`,
no `cert/`). It turns the C6-KERNEL2 leg (`ASSESS/C6-KERNEL2.md`, `ASSESS/c6kernel2/`, scratch package
`scratch-6k2`, commit `ace1420`) into a reproducible package. No new mathematics: `Core2.lean`, `Split.lean`,
`Fields2.lean`, `Bridge2.lean` are the leg's files byte for byte (sha256 `35ce10e5…`, `06a06a67…`, `e1fbd962…`,
`5e6ebcee…`, equal to `scratch-6k2/C6K2/`), and `gen/benes.c` is the leg's (`ec6672fd…`).

## What is proved

For each k in {21, 22, 23, 25, 26} (`C6K2/Final<k>.lean`; k = 26 built in this clone, k = 22, 23, 25 in
`F6K2/conj6k2/`, k = 21 in both):

```lean
def C6K2.root<k> : Nat := C6K2.rowRoot k m s f A B Δ M C          -- C6K2/Roots.lean, the PR 6 row
theorem C6K2.root_spec_<k> : C6K2.root<k> ∈ Niceness.I (2^k) ∧
    3 * 2^k ≤ 4 * Niceness.distinctLetters (2^k) C6K2.root<k>
theorem C6K2.witness_<k> : ∃ n ∈ Niceness.I (2^k), 3 * 2^k ≤ 4 * Niceness.distinctLetters (2^k) n
  -- := ⟨root<k>, root_spec_<k>⟩
```

`Check.lean` restates `witness_<k>` verbatim at top level (the shape of `C6K.witness_17` in conj6k), ascribed to
`C6K2.witness_<k>`, checks the `root_spec_<k>` statements by `example`, and prints the axioms:

```
'witness_21' / 'witness_22' / 'witness_23' / 'witness_25' depends on axioms: [propext, Classical.choice, Quot.sound]
'C6K2.witness_21' … 'C6K2.witness_25' depends on axioms: [propext, Classical.choice, Quot.sound]
'C6K2.root_spec_21' … 'C6K2.root_spec_25' depends on axioms: [propext, Classical.choice, Quot.sound]
'C6K2.chain_sound' depends on axioms: [propext, Classical.choice, Quot.sound]
'C6K2.chain_sound'' depends on axioms: [propext, Classical.choice, Quot.sound]
'C6K2.L21.hf' / 'C6K2.L22.hf' / 'C6K2.L23.hf' / 'C6K2.L25.hf' depends on axioms: [propext]
```

(each line printed separately in `logs/25/Check.log`, the Check.lean of commit `7622cbe` built in the k = 25 run on
top of the k = 21–23 build; the k = 21–23 lines alone also in `logs/21-22-23/Check.log`, from the earlier
Check.lean without k = 25.)

(`C6K2.L<k>.hf` is the kernel check of `fin`; the other kernel checks `hp`, `hw*`, `hs*` print the same.)

k = 26 leg, `logs/26/Check26.log` (Check26.lean: k = 21 and 26, built in this clone) and `logs/26/Final26.log`:

```
'witness_21' / 'witness_26' depends on axioms: [propext, Classical.choice, Quot.sound]
'C6K2.witness_21' / 'C6K2.witness_26' depends on axioms: [propext, Classical.choice, Quot.sound]
'C6K2.root_spec_21' / 'C6K2.root_spec_26' depends on axioms: [propext, Classical.choice, Quot.sound]
'C6K2.chain_sound' / 'C6K2.chain_sound'' depends on axioms: [propext, Classical.choice, Quot.sound]
'C6K2.fin_of_parts' depends on axioms: [propext]
'C6K2.finA' does not depend on any axioms
'C6K2.L21.hfa' / 'C6K2.L26.hfa' does not depend on any axioms
'C6K2.L21.hfs' / 'C6K2.L21.hfc' / 'C6K2.L26.hfs' / 'C6K2.L26.hfc' depends on axioms: [propext]
```

`Check.lean` (all five exponents; for k = 21 it now prints `hfa`, `hfs`, `hfc` instead of `hf`) needs the Finals
of 22, 23, 25, which this clone does not build: `build.sh` skipped it ("Check SKIPPED" in `logs/26/summary.txt`).
It builds only where all five Finals exist (the later assembly).
Pinned definitions: `niceness-conjectures` at `7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c` (the same clone as
conj6k: `.lake/packages` are the ten links of `scratch-6k2`, → `leanc/conj5f/.lake/packages/*`). Mathlib v4.36.0,
Lean v4.36.0. Like conj6k this proves existence statements at single bases; it does **not** prove
`Niceness.conj6constructive`, and nothing is claimed for any other k.

### The roots

`C6K2.rowRoot k m s f A B Δ M C` (Core2.lean) is n = f p² b^(L−3) + (b^E − 1)/p + A b^E +
Σ_{i=1}^{s−1} ((B + (i−1)Δ) mod M) b^(E − i m) + C with b = 2^k, p = b − 1, L = ⌊(b+3)/5⌋, E = s m (powers of b as
shifts; the interior sum by a balanced tree). The rows are lines 2–5 of `contrib-checks/pr6/rows.txt`, confirmed in
`contrib-checks/pr6/CHECK.md`. The kernel evaluates the formula itself; no root literal appears anywhere.

| k | b | (m, s, f, A, B, Δ, M, C) | l₂, l₃ | D (PR 6) | kernel-checked count = D − 1 (0 is a digit) | 3b/4 | root bits, root mod 2^61−1 |
|---|---:|---|---|---:|---:|---:|---|
| 21 | 2,097,152 | (86, 4820, 18, 3467995752563, 884997022921, 486947976445, 4398042316801, 50955817537) | 838,861, 1,258,291 | 1,622,548 | 1,622,547 | 1,572,864 | 8,808,035; 2107916885277560703 |
| 22 | 4,194,304 | (168, 4904, 9410, 591019352364, 1905578108520, 5850905884395, 5864059218603, 4444741919241) | 1,677,722, 2,516,582 | 3,285,910 | 3,285,909 | 3,145,728 | 18,454,934; 2229074539778921179 |
| 23 | 8,388,608 | (235, 6835, 588, 62659206565529, 37468663874215, 54679758997952, 70368727400449, 39067297021047) | 3,355,443, 5,033,165 | 6,656,976 | 6,656,975 | 6,291,456 | 38,587,593; 1657360924303176410 |
| 25 | 33,554,432 | (310, 20950, 32, 395437125706551, 1038077503117858, 875341588590803, 1125899839733761, 300155747196908) | 13,421,773, 20,132,659 | 27,131,324 | 27,131,323 | 25,165,824 | 167,772,155; 1004389745159426752 |
| 26 | 67,108,864 | (138, 95145, 49667, 35860159681736, 241817504427739, 1501057828696815, 1501199831050923, 11784940825355) | 26,843,546, 40,265,318 | 52,777,706 | 52,777,705 | 50,331,648 | 348,966,088; 545502469861943457 |

The count and l₂, l₃ come from `benes` (logs/<run>/data-<k>.txt) and the kernel check `fin` re-derives them.

## The routine in plain words

Base b = 2^k, so a base-b digit is a k-bit block of the binary expansion. All functions are in `C6K2/Core2.lean`
and `C6K2/Split.lean` (core Lean, no Mathlib); every large power of two is a shift (the kernel refuses `Nat.pow`
with a result above 2^24 bits).

1. **Fields and guard bits.** A number x is read as consecutive fields of w bits (field i = ⌊x/2^(w i)⌋ mod 2^w).
   `pre k l2 n = n·n + (n·n·n <<< k·l2)` has as its 2^k fields of k bits the l₂ digits of n² followed by the l₃ digits
   of n³ (l₂ + l₃ = b). `spread` widens them to fields of w = k+1 bits in k word-parallel steps; `word2 = spread k k
   ∘ pre`. The top bit of each field, the **guard bit**, is clear on input; it absorbs the borrow of a field-wise
   subtraction so that fields never interfere.
2. **The network: conditional swaps driven by untrusted masks.** `runL k L x` applies a list L of stages (j, m):
   at distance 2^j, field i (bit j of i clear) is exchanged with field i + 2^j when the bottom bit of field i of the
   mask m is set: `t := (x ^^^ (x >>> s)) &&& ((m &&& bot k w j) * (2^w − 1))`, `x ^^^ t ^^^ (t <<< s)`, s = w 2^j.
   Because the mask is first cut to `bot k w j` (one bit at the bottom of each lower field) and then multiplied by
   2^w − 1, it is all-ones or all-zeros on each field and only set on the lower field of each pair, so **whatever m
   is**, a stage only exchanges whole fields. The masks are a certificate: a Beneš routing (2k − 1 stages at
   distances 2^(k−1), …, 2, 1, 2, …, 2^(k−1)) of the stable sorting permutation of the fields, computed outside
   by `gen/benes.c` (GMP). They are packed: k + 1 stage masks share one literal `p_P<q>` (mask of stage s at bit
   s mod (k+1) of every field), and stage s uses `p_P<s/(k+1)> >>> (s mod (k+1))`.
3. **Checkpoints.** The computation is cut into declarations, each one equation checked by the kernel with
   `decide +kernel` against a literal: `pre k l2 root = d0`; `spreadD k t u d_{i−1} = d_i` for each word part;
   `runL k c_i_L c_{i−1} = c_i` for each network chunk (c0 = the last d); `fin k l2 l3 root c_last = true`. The
   kernel frees its cache between declarations, so memory is set by the size of a part or chunk, not by k.
4. **Order check and count (`fin`).** `fin` checks l₂ + l₃ = b, n < b^((b−2)/5+1), b^(l−1) ≤ n^e < b^l for
   e = 2, 3, then `sorted2` (y₀ ≤ y₁ ≤ … with y₋₁ = 0, by one guarded subtraction of the word shifted by one field)
   and 3b ≤ 4·`changes2` (the number of i with yᵢ ≠ yᵢ₋₁, flags summed by casting out 2^w − 1).

**Why "true" implies the conclusion whatever the masks are.** `C6K2.chain_sound` (Bridge2.lean), proved for every
k ≥ 1, l₂, l₃, n and **every list L**: if `runL k L (word2 k l2 n) = y` and `fin k l2 l3 n y = true`, then
n ∈ I(2^k) and 3·2^k ≤ 4·distinctLetters(2^k) n. Its parts (Fields2.lean, Bridge2.lean): every field of `word2`
is a digit of n² or n³ (`spread_fld`, `word2_fields`); every stage maps each output field to some input field
(`cstage_fld`, `runL_fld`, for any mask); if `sorted2` passes, the count is at most the number of distinct field
values (`changes2_le`); the length bounds give the digit lengths (`digits_length_of_bounds`). So count ≤ |output
values| ≤ |input values| ≤ distinctLetters. Nothing says the masks sort: wrong masks make `sorted2` false and the
check fail, never lie. `runL_chunk` (runL of L ++ M), `spread_chunk`, `word2_chain` (Split.lean, core) compose
the checked equations; the glue in `Final<k>.lean` never evaluates the numbers.

## Generated data and why the kernel does not trust it

| data | made by | committed? | why the kernel need not trust it |
|---|---|---|---|
| `C6K2/G<k>_*.lean`, `K<k>_*.lean`, `Final<k>.lean` (text) | `gen/mkk.py write` | yes (small); `build.sh` step 0 runs `mkk.py check` (byte-for-byte reproduction) | they are ordinary Lean sources; everything in them is elaborated and kernel-checked; the theorem statements are in `Final<k>`/`Check.lean` for the reader to read |
| certificate `cert/m<k>.bin` (masks, (2k−1)·2^k/8 bytes) | `gen/benes.c` from the PR 6 row | no (`.gitignore`); sizes and sha256 in `logs/<run>/data-<k>.txt` | the masks only enter `runL`, and `chain_sound` holds for every list of masks |
| pack literals `C6K2.L<k>.p_P<q>` | `#c6pack` (`C6K2/Gen.lean`) from the certificate (k = 22, 23, 25); for k = 21, 26: `gen/pack.c` writes `cert/p<k>_<q>.bin`, `#c6packf` reads it | no (only inside `build/C6K2/G<k>_pk.olean`; pack files' size and sha256 in `data-<k>.txt`) | the same: they are masks |
| checkpoint literals `d0`, `d<i>`, `c<i>` | `#c6pre`, `#c6spread`, `#c6pchunk` (interpreter, GMP) | no (only inside `build/C6K2/G<k>_*.olean`); bit length and residue mod 2^61−1 of every literal in `data-<k>.txt` | each literal appears only in equations that the kernel checks by evaluation (`decide +kernel`); a wrong literal makes a `K*` module fail |
| stage lists `c<i>_L` | `#c6pchunk` | no | any list is allowed by `chain_sound` |

`C6K2/Gen.lean` (the builder) is elaboration-time code; no theorem refers to it. It has no `partial`, `unsafe`,
`evalConst`, `implemented_by` (the leg's builder had `partial def natOfBytes` and `unsafe evalConst`; replaced by
structural recursion with fuel and a table of the roots, commit `ec9c90c`). The `[lit]` residues are a convenience
for comparing independent regenerations; olean bytes are not guaranteed identical across rebuilds.

## Modules (line counts)

| file | lines | Mathlib | content |
|---|---:|---|---|
| `C6K2/Core2.lean` | 91 | no | `rep`, `bot`, `ones`, `cstage`, `runL`, `prev2`, `sorted2`, `changes2`, `sprMask`, `spread`, `word2`, `fin`, `itree`, `rowRoot`, `c6mRoot` (leg, verbatim) |
| `C6K2/Split.lean` | 30 | no | `pre`, `spreadD`, `spread_split`, `spread_chunk`, `spread_zero`, `word2_chain` (leg, verbatim) |
| `C6K2/Roots.lean` | 16 | no | `root21`, `root22`, `root23`, `root25`, `root26` (formulas) |
| `C6K2/FinSplit.lean` | 26 | no | k = 26 leg: `finA`, `fin_of_parts` (the split of `fin` and its glue lemma) |
| `C6K2/Gen.lean` | 191 | no (`import Lean`) | UNTRUSTED literal builder: `#c6pre`, `#c6spread`, `#c6pack`, `#c6packf` (k = 26 leg, with `natOfBytes8`), `#c6pchunk` |
| `C6K2/Fields2.lean` | 719 | yes | field calculus, `cstage_fld`, `runL_fld`, `runL_append`, `runL_chunk`, `changes2_le`, `spread_fld` (leg, verbatim) |
| `C6K2/Bridge2.lean` | 142 | yes | `word2_fields`, `runL_fields`, `chain_sound`, `chain_sound'` (leg, verbatim) |
| `C6K2/G<k>_*.lean`, `K<k>_*.lean` | 3–6 each | no | generated; literal modules and one kernel equation each (162: 10 for k = 21 (split fin), 10 for 22, 18 for 23, 48 for 25, 76 for 26) |
| `C6K2/Final<k>.lean` | 29, 26, 30, 45, 62 | yes | generated glue: `root_spec_<k>`, `witness_<k>` (k = 21, 26 also import FinSplit and use `fin_of_parts`) |
| `Check.lean` | 60 | yes | verbatim statements, `#print axioms` (all five exponents; builds only where all Finals exist) |
| `Check26.lean` | 34 | yes | k = 26 leg: the k = 21 and 26 part of Check.lean, plus `fin_of_parts`, `finA`, `hfa`/`hfs`/`hfc` axioms |
| `gen/mkk.py` | 177 | — | module generator and layout table (standard library only); `STYLE2 = {21, 26}` |
| `gen/benes.c` | 140 | — | certificate generator (leg, verbatim; links the system libgmp) |
| `gen/pack.c` | 52 | — | k = 26 leg: UNTRUSTED mask packer (certificate → pack literals in field layout) |
| `build.sh` | 151 | — | the build; `tools/wrap.py` (5) measures wall and peak RSS |

Keyword scan of all `.lean` files (`logs/keyword-scan.txt`): no `sorry`, `admit`, `axiom` (except `#print axioms`),
`native_decide`, `implemented_by`, `extern`, `opaque`, `unsafe`, `partial`, `noncomputable`, `instance`,
`#eval`, `run_cmd`, `macro`/`syntax`/`notation` (the word `evalConst` occurs once, in a comment of Gen.lean; `elab` occurs only in Gen.lean, its four
commands); no pinned
name is redefined (everything is in namespace `C6K2`, top-level names only in `Check.lean`: `witness_<k>`).
`set_option` only `maxRecDepth 100000` in the `K*` modules (an elaborator limit).
k = 26 leg: the same scan of the clone, `logs/keyword-scan-26.txt` (commit `ed69df2`): the same result (`evalConst`
only in the comment of Gen.lean; `elab` only in Gen.lean, now five commands; 83 `K*` modules with the one
`set_option`; top-level names only `witness_<k>` in `Check.lean`/`Check26.lean`, which are never imported together).

## Building (eventeo)

```
cd ~/research/leanc/conj6k2
nohup ./build.sh 21 22 23 > logs/nohup-21-22-23.out 2>&1 &     # clean: deletes build/ and cert/
KEEP=1 nohup ./build.sh 25 > logs/nohup-25.out 2>&1 &           # on top of it (keeps build/)
# k = 26 leg (clone ~/research/leanc/conj6k2-26):
setsid nohup ./build.sh 21 > logs/nohup-21.out 2>&1 < /dev/null &                # clean
LEAN_NAT_MAX_SIZE=8589934592 CORE_SCOPE=1 MINCAP_GB=9 KEEP=1 \
  setsid nohup ./build.sh 26 > logs/nohup-26.out 2>&1 < /dev/null &              # on top of it
```

k = 26 leg changes to `build.sh`: step 1 also compiles and runs `gen/pack.c` for every k whose `G<k>_pk` uses
`#c6packf`, recording the pack files' size and sha256; step 2 also builds `FinSplit`; step 5 builds every
`Check*.lean` whose Finals are built; each step's log header records `LEAN_NAT_MAX_SIZE`, the summary's first line
`CORE_SCOPE` and `MINCAP_GB`; `CORE_SCOPE=1` caps core steps by systemd scope instead of `ulimit -v`.

`build.sh` runs, one process at a time, nice 19, per-step timeout 3000 s: (0) `mkk.py check`; (1) compile and run
`benes` for each k (its summary line must show the PR 6 row's l₂, l₃, D and `sorted=1`), record size and sha256;
(2) core modules `Core2, Split, Roots, Gen`; (3) Mathlib modules `Fields2, Bridge2`; (4) per k in `mkk.py modules k`
order: `G<k>_p, K<k>_p, G<k>_w*, K<k>_w*, G<k>_pk, G<k>_n*, K<k>_n*, K<k>_f` (core), `Final<k>` (Mathlib), and the
data record; (5) `Check.lean` if every `Final` it imports is built; (6) `leanchecker <module>` for every module built
in this run, **one module per process** (conj6k's audit finding). Core steps: `ulimit -v` = available − 3 GB,
`lean -j1 -s 65536`; Mathlib steps and leanchecker: systemd user scope, `MemoryMax` = available − 3 GB,
`MemorySwapMax=0`. A step waits up to 10 min for a cap ≥ 8 GB (`MINCAP_GB`). It stops at the first non-zero exit or
log line with `sorry`/`error`.

Layouts (`gen/mkk.py`): k = 21 word [21], chunks [41]; 22 word [22], chunks [22, 21]; 23 word [8, 8, 7], chunks
[12, 11, 11, 11]; 25 word [5, 5, 5, 5, 5], chunks [3 × 16, 1]; 26 word [3 × 8, 2], chunks [2 × 25, 1], fin in three.

### Build table

Two runs, eventeo (15 GiB, shared; load 6–8 from other jobs; 13–15 GB available at every step start, caps
10–12 GB). Per-step lines with exit code, wall, peak RSS and cap: `logs/21-22-23/summary.txt`,
`logs/25/summary.txt`; Lean output per step: `logs/<run>/<step>.log`; data records: `logs/<run>/data-<k>.txt`.
**Every step exit 0, no `sorry`/`error` line in any log.**

- Run 1, `./build.sh 21 22 23` (clean: `build/` and `cert/` deleted), source commit `85bb0e1` (sources clean; the
  only modified tracked file was a log of an aborted earlier run, `logs/trial/25-aborted/G25_w1.log`),
  14:10:31–14:30:11 UTC (19 min 40 s), 97 steps.
- Run 2, `KEEP=1 ./build.sh 25` (on top of run 1's `build/`), commit `7622cbe` (clean; adds k = 25 to
  Check.lean), 14:30:34–15:25:07 UTC (54 min 33 s), 103 steps.

| step | k = 21 | k = 22 | k = 23 | k = 25 |
|---|---|---|---|---|
| benes (certificate, untrusted) | 1.7 s / 60 MiB | 3.7 s / 121 MiB | 8.3 s / 242 MiB | 42.9 s / 992 MiB |
| literal modules G* (untrusted builder), sum of wall | 58 s (pack 48 s) | 132 s (pack 114 s) | 307 s (pack 264 s) | 2,026 s (pack 1,796 s) |
| G* max peak RSS | 1,858 MiB | 1,943 MiB | 2,223 MiB | 2,846 MiB |
| K*_p (pre: n², n³) | 3.2 s / 1,745 MiB | 3.6 s / 1,833 | 5.2 s / 2,055 | 16.7 s / 3,421 |
| K*_w* (word parts) | 3.8 s / 2,376 | 7.2 s / 3,359 | 10.9, 4.3, 3.0 s / ≤ 3,128 | 36.6, 24.8, 11.7, 7.5, 7.0 s / ≤ 5,653 |
| K*_n* (network chunks) | 5.2 s / 4,409 (41 stages) | 5.7, 5.5 s / ≤ 4,814 | 6.8, 6.7, 7.0, 5.9 s / ≤ 5,261 | 17 chunks: 3.0–9.4 s, sum 140.0 s / ≤ 6,226 |
| K*_f (fin) | 3.4 s / 1,851 | 4.0 s / 2,055 | 5.8 s / 2,530 | 20.6 s / 5,566 |
| kernel wall, sum of K* (incl. ~1.3 s start-up each) | 15.6 s | 26.0 s | 55.6 s | 264.9 s |
| max peak RSS of a kernel check | 4.31 GiB | 4.70 GiB | 5.14 GiB | 6.08 GiB |
| Final<k> (Mathlib glue) | 6.7 s / 6,786 | 7.2 s / 6,789 | 7.2 s / 6,836 | 11.3 s / 6,778 |
| leanchecker, K* modules | 11.7–13.0 s / ≤ 4,216 | 11.2–14.8 s / ≤ 4,613 | 10.5–18.3 s / ≤ 5,053 | 11.3–49.6 s / ≤ 6,034 |
| leanchecker, G* and Final modules | 8.8–12.4 s / ≤ 6,282 (Final) | same | same | G*: 9.0–17.3 s / 1,346; Final 17.6 s / 6,276; Check 17.4 s / 6,327 |
| oleans of k (G*, K*, Final) | 28.6 MB | 71.9 MB | 250.7 MB | 2,722 MB |
| certificate `cert/m<k>.bin` | 10.7 MB | 22.5 MB | 47.2 MB | 205.5 MB |

Shared steps (run 1): Core2 0.7 s / 475 MiB, Split 0.5 s, Roots 0.4 s, Gen 2.1 s / 1,582 MiB, Fields2 14.7 s /
6,676 MiB, Bridge2 10.7 s / 6,579 MiB, Check 7.6 s / 6,831 MiB (run 2: 7.4 s / 6,835 MiB); leanchecker on these
8.3–14.5 s, ≤ 6,096 MiB. Peak RSS of core steps includes the ~1.35 GB process base of `import Lean` (the literal
modules import the builder); of Mathlib steps the ~6 GB of mapped Mathlib oleans. The literal oleans are mapped,
not read: a K* module's RSS is set by its own declaration. Disk at the end: `build/` 3.08 GB, `cert/` 286 MB;
eventeo `/` 12 GB free.

**Expected time, peak memory and disk per step** (for `build.sh`'s header and an auditor's planning): as in the
table; a full `./build.sh 21 22 23` takes ~20 min, `KEEP=1 ./build.sh 25` ~55 min, of which ~30 min is the
single untrusted step `G25_pk` (converting 49 masks from bits to fields in the interpreter; see "k = 26").

### k = 25 against the leg's extrapolation (ASSESS/C6-KERNEL2.md)

| quantity | extrapolated | measured |
|---|---|---|
| layout | 13 chunks of ≤ 4 stages; word in 5 parts of 5 steps; `pre`, `fin` whole | 17 chunks (16 × 3, 1); word 5 × 5; `pre`, `fin` whole |
| peak RSS per declaration | about 7–8 GiB (fin 6.1, pre 3.7) | 6.08 GiB max (network chunk of 3 stages); fin 5.44 GiB; pre 3.34 GiB; word part ≤ 5.52 GiB |
| kernel time | about 5 min (network 85 s, word 90 s, fin + pre 40 s, start-ups 40 s) | 4.4 min (network 140 s with 17 start-ups, word 87.6 s, fin + pre 37.3 s) |
| literal building | about 25 min | 33.8 min (mask packing 29.9 min, the rest 3.8 min) |
| disk (oleans) | about 2.2 GiB | 2.54 GiB (2,722 MB) + 196 MiB certificate |
| numeral limit | default suffices | default suffices (`LEAN_NAT_MAX_SIZE` unset) |
| memory needed to run | about 11 GiB available | every step started with 13–15 GB available; a cap of 8 GB suffices (max 6.1 GiB) |

## Kernel limits and settings

The kernel's GMP-accelerated `Nat` operations refuse `Nat.pow` results above 2^24 bits (leg probes T1/T2: hence
shifts everywhere) and shifts/products above a general numeral limit that lies between 872,415,233 and
1,073,741,824 bits by default (probes T5/T6), raised by the environment variable `LEAN_NAT_MAX_SIZE`.
**No setting was used for k ≤ 25**: the k = 25 word has (k+1)·2^k = 872,415,232 bits, and the k = 25 run passed
with `LEAN_NAT_MAX_SIZE` unset (measured, not derived: the exact default limit is not known, only the bracket
above). The only Lean option is `maxRecDepth 100000` (an elaborator recursion limit).
**k = 26 used `LEAN_NAT_MAX_SIZE=8589934592`** for every process of its run (where it is needed and why it is a
resource limit only: "k = 26 leg", item 3); k = 21 in this clone was built without it.

## k = 27 leg

### What changed and why it is sound

At k = 27 one word is (k+1)·2^k = 3,758,096,384 bits (S = 448 MiB, about 470 MB), twice k = 26. Every declaration
that took more than about 4 GiB at k = 26 had to be cut further, and k = 27 has no contributed row, so the root is a
literal. All changes are new code paths (style 3 in `gen/mkk.py`, `STYLE3 = {21, 27}`), used by k = 27 and, as the
regression, by k = 21; the k = 22, 23, 25, 26 modules are generated exactly as before (`mkk.py check` reproduces
them byte for byte) and were not rebuilt. New glue lemmas are in `C6K2/Split3.lean` (core Lean, 59 lines), each
proved for ALL inputs; none evaluates a number (they unfold a definition and substitute the checked equations):

1. **The root is a literal: `C6K2.root27`** (module `G27_r`, `#c6rootf` reads `cert/root27.bin`, 90,596,966
   bytes). The literal is the witness and needs no trust: `witness_27` is an existential statement and
   `root_spec_27` is about the number `C6K2.root27`, whatever its origin; the kernel checks its property. It is the
   block-reset root n_27 of `C6A/PROOF.md` (= `F6A.root 27`), written by `gen/rootgen.c` from `gen/root27.spec`
   (a copy of `ASSESS/c6mid/specs/c6a27.spec`, made by `ASSESS/c6mid/mkspec.py` from C6A's library; sha256
   `358446f3…`), and cross-checked outside the kernel (below). Computing it from its definition inside the kernel
   would need hundreds of 90 MB intermediates in one declaration.
2. **`pre` in three equations** (`pre_of_parts`): `K27_q2` proves `root27 * root27 == q2`, `K27_q3` proves
   `q2 * root27 == q3`, `K27_p` proves `q2 + (q3 <<< (27 * 53687091)) == d0`. In plain words: `pre k l2 n` is by
   definition `n*n + ((n*n*n) <<< (k*l2))`, and `n*n*n` is `(n*n)*n`; substituting q2 for n*n and q3 for q2*n gives
   exactly the third equation. The proof is two substitutions and the definition.
3. **`finA` in three** (`finA_of_parts`): `finA1` (l₂ + l₃ = b and the root bound), `finA2` (the two length bounds
   of n²), `finA3` (those of n³) are the six conjuncts of `finA` copied verbatim in three groups; `K27_fa1/fa2/fa3`
   prove each `= true`. In plain words: a Boolean "and" of six terms is true when each term is; the proof splits
   each part into its two conjuncts (`Bool.and_eq_true`), rewrites the six conjuncts of `finA` to `true` and closes
   `true && … && true = true` by `rfl`.
4. **`sorted2` and `changes2` against three checkpoints** (`sorted2_of_parts`, `changes2_of_parts`): `K27_o`
   proves `ones 27 (27+1) == o`, `K27_g` proves `o <<< 27 == g`, `K27_pv` proves `prev2 27 (27+1) c53 == pv`;
   `K27_fs` proves `((((c53 ||| g) - pv) &&& g) == g) = true` and `K27_fc` proves
   `3 * 2^27 ≤ 4 * (((((((c53 ^^^ pv) ||| g) - o) &&& g) >>> 27) % ((1 <<< (27+1)) - 1)))`. In plain words:
   `sorted2 k w y` and `changes2 k w y` are by definition these expressions with `g := ones k w <<< k`,
   `pv := prev2 k w y` and `o := ones k w` (`let`s in Core2.lean); the lemmas substitute the three checked values
   and close by the definition. `fin_of_parts` (k = 26 leg) then puts `finA`, `sorted2` and the count together.
5. **Finer layout**: word in 27 one-step parts (`K27_w1`–`w27`), network in 53 one-stage declarations
   (`K27_n1`–`n53`). No new lemma: `spread_chunk`, `runL_chunk` as before.
6. **k = 21 in style 3** (the regression of every new path): its literal is `C6K2.L21.rootL` (from
   `cert/root21.bin`, written by rootgen from `gen/root21.spec` = `ASSESS/c6mid/specs/blk21.spec`, the PR 6 row),
   and one more kernel equation `K21_r` proves `root21 == L21.rootL`, so `Final21` keeps its statement about the
   formula `root21` (`rw` by it, then the same glue as k = 27); layout word [1, 1, 19], chunks [1, 1, 39], so the
   one-step and one-stage declarations are exercised too.
7. **Untrusted generators**: `gen/rootgen.c` (spec → root bytes), `gen/benes.c` gains the input form
   `benes out k @rootfile`, `Gen.lean` gains `#c6rootf`, `#c6mul`, `#c6pre3`, `#c6ones`, `#c6shl`, `#c6prev2`.
   None needs trust: the root is the witness, every other literal appears only in an equation the kernel checks.
8. **build.sh**: rootgen and rootcheck steps, `RESUME=1`, `MAXWAIT`, `PY_VMEM_KB` (k = 27's benes needs more than
   4 GB of address space). `LEAN_NAT_MAX_SIZE=8589934592` and `CORE_SCOPE=1` as for k = 26, set for every process
   of the k = 27 run (the largest k = 27 number is 3.76·10⁹ bits, below the setting).

### The root n_27 and its cross-checks (outside the kernel; not needed by the proof)

| check | result |
|---|---|
| `gen/rootgen.c` from `gen/root27.spec` (20,236 terms, E = 25,899,520, m = 1,280) | `cert/root27.bin` 90,596,966 bytes, sha256 `059f6f0c10f6b9d5866c1cb395c541820aa6fce0d372761c73e2d52f9952af11`; 724,775,726 bits; n mod 2^61−1 = 2238697619046053000; n mod 10⁹+7 = 146634533 |
| root bound of I_b | 724,775,726 ≤ 27·((b−2)/5+1) = 724,775,742 bits, i.e. n < b^((b−2)/5+1) (also kernel-checked: `K27_fa1`) |
| second, independent construction: `gen/rootcheck.py` = `F6A.root 27` evaluated from its Lean definition (the F6A audit's transcription of F6A/Defs.lean, m = 1280, s = 20234, c* = 1782) | **equal to the file as integers**; same bit length; residues mod 2^61−1, 10⁹+7, 998244353 (689073428), 2^31−1 (1067226247) printed and equal |
| exact distinct-digit count (benes: all 2^27 digits of n² and n³, counting sort) | l₂ = 53,687,091, l₃ = 80,530,637 (sum b), **D = 101,716,160** (= `ASSESS/c6mid/out2_c6a27.txt`, an independent count), 3b/4 = 100,663,296, margin D − 1 − 3b/4 = 1,052,863 (the kernel counts value changes, 0 being the first value) |
| the kernel | `K27_fa1–fa3` check the length bounds and root bound, `K27_fs`, `K27_fc` the sorting and 3b ≤ 4·changes on the network output |

Certificate `cert/m27.bin` 889,192,448 bytes (sha256 `381c13ca…`), pack files `cert/p27_0.bin`, `p27_1.bin`
469,762,048 bytes each (sha256 `3115ee07…`, `22af2014…`); full hashes and every literal's bit length and residue in
`logs/27/data-27.txt`.

### Runs (eventeo)

- Regression `./build.sh 21` (clean), commit `4149d93`, 17:59:25–18:10:58 UTC, while the auditor's k = 26 run was
  going (core k = 21 steps ≤ 4.1 GiB): **every step exit 0**, no `sorry`/`error` line; shared modules (Core2, Split,
  Roots, FinSplit, Split3, Gen, Fields2, Bridge2) and every k = 21 module rebuilt and replayed with `leanchecker`,
  one module per process; `logs/21/summary.txt`. Every k = 21 literal it shares with the earlier layout (root,
  d0 = pre, the packs, the final word d3 = old d1, the network output c3 = old c1) has the same bit length and
  residue mod 2^61−1 as in `F6K2/conj6k2-26/logs/21/data-21.txt` (root 8,808,035 bits, 2107916885277560703). The summary header says `dirty=44`: the 44 tracked files of the old `logs/21/` that I
  deleted before the run (no source file was modified).
- k = 27, run 1: `LEAN_NAT_MAX_SIZE=8589934592 CORE_SCOPE=1 MINCAP_GB=10 MAXWAIT=1800 PY_VMEM_KB=9000000 KEEP=1
  ./build.sh 27`, commit `e8f9675`, started 18:42:21 UTC (after the auditor's run ended, 18:42:14; 111 GB free).
  Every build step exit 0 up to and including Final27 and Check27 (19:43:27); the replays then ran until 19:59:25,
  when another job on eventeo (1.5 GB) kept the available memory at 13.1 GB, i.e. the cap just below the 10 GiB
  minimum, and the run waited. I stopped it at 20:12 (kill of its recorded `build.sh` PID while it was sleeping in
  the wait; no Lean process was running) and resumed (run 2). `logs/27/summary-run1-stopped.txt`.
- k = 27, run 2: the same with `MINCAP_GB=9 RESUME=1`, started 20:12:59: every step that passed in run 1 is listed
  as RESUMED (olean newer than source, nothing rebuilt), Check27 rebuilt (exit 0), the remaining replays run.
  Ended 20:57:35 UTC: **`=== conj6k2 build OK`; every step exit 0, no `sorry`/`error` line in any log**;
  `logs/27/summary.txt` (run 2), `logs/27/<step>.log`, `logs/27/data-27.txt`. Across both runs every module of
  k = 27 was built once (run 1) and replayed once with `leanchecker`, one module per process, with
  `LEAN_NAT_MAX_SIZE=8589934592` in every log header: 181 replays (88 G27, 91 K27, Final27, Check27), all exit 0
  (run 1: replays up to K27_w18; run 2: the rest, and Check27 rebuilt and replayed). Wall of the whole leg's k = 27
  build: 18:42:21–20:57:35 including 13.5 min of waiting for memory.

| step (k = 27) | measured (run 1; wall / peak RSS) |
|---|---|
| rootgen / rootcheck (untrusted) | 1.4 s / 258 MiB; 4.0 s / 405 MiB |
| benes (certificate, untrusted) | 223.2 s / 3,844 MiB |
| pack (untrusted) | 27.9 s / 1,297 MiB |
| literal modules G* (untrusted builder), 88 | sum 1,701 s (28.4 min): root 49.5 s, pre 40.7 s, word 513 s, packs 480 s, network 604 s, o/g/pv 14.3 s; max 5,187 MiB |
| K27_q2, q3, p (pre in three) | 14.0 s / 2,346; 21.6 s / 3,035; 2.7 s / 3,700 MiB |
| K27_w1–w27 (one spread step each) | 6.3–45.1 s, sum 538.9 s; ≤ 6,133 MiB |
| K27_n1–n53 (one network stage each) | 8.0–16.8 s, sum 700.2 s; 5,076–**9,271 MiB** (plateau 9.05 GiB from n23 on; caps 11.3–11.4 GiB) |
| K27_o, g, pv | 3.8 s / 4,345; 2.2 s / 3,338; 4.0 s / 4,682 MiB |
| K27_fa1, fa2, fa3 | 3.5 s / 1,892; 14.6 s / 2,526; 34.9 s / 3,318 MiB |
| K27_fs, fc | 3.8 s / 5,130; 5.9 s / 6,922 MiB |
| kernel wall, sum of K* (91 modules, incl. ~1.3 s start-up each) | 1,350 s (22.5 min) |
| Final27 (Mathlib glue) | 44.7 s / 9,825 MiB |
| Check27 | 25.9 s / 9,855 MiB |
| leanchecker replays (one module per process) | 181, all exit 0, sum 3,315 s (55 min): G27_* 8.8–17.8 s, ≤ 1,336 MiB; K27_w* 18.8–55.5 s, ≤ 5,924 MiB; K27_n* 20.6–29.6 s, ≤ 9,064 MiB; other K27_* 10.3–44.1 s; Final27 49.2 s / 9,267 MiB; Check27 33.3 s / 9,190 MiB |
| oleans of k = 27 (G*, K*, Final27) | 40,910,807,512 bytes (38.1 GiB) |
| disk | `build/` 40,990,802,240 bytes, `cert/` 1,942,696,755 bytes (all of `cert/`, incl. k = 21's) |

### k = 27 against the extrapolation (ASSESS/C6-KERNEL2.md)

| quantity | extrapolated | measured |
|---|---|---|
| layout | 53 one-stage declarations; word in 27 one-step parts; `pre` and `fin` split | the same; `pre` in 3, `finA` in 3, `sorted2`/`changes2` on 3 checkpoints (o, g, pv) |
| peak RSS per declaration | about 8.5 GiB (one stage: 1.5 + 16 S) | 9.05 GiB (one stage; 1.35 + 17.6 S); word ≤ 5.99 GiB; everything else ≤ 6.8 GiB |
| kernel time | about 20 min (network 400 s, word 430 s, rest about 6 min) | 22.5 min (network 700 s, word 539 s, rest 111 s) |
| literal building | about 1.5–2 h | 28.4 min (packing outside the interpreter, root a literal) |
| disk (oleans) | about 38 GiB | 38.1 GiB + 1.8 GiB certificate, packs and root |
| numeral limit | must raise `LEAN_NAT_MAX_SIZE` | 8589934592 for every process (not tried without) |
| memory to run | fits only on an otherwise idle 15 GiB machine | caps 11.3–11.4 GiB at the network steps (one other light job running); a cap of ~9.5 GiB is needed |
| unforeseen | — | the Mathlib glue modules (Final27, Check27) need 9.8 GiB (k = 26: 6.9): importing 179 literal oleans of 38 GiB; the full `Check.lean` (all exponents) will need at least this |

### Why each glue lemma is sound (summary for an auditor)

`pre_of_parts`, `finA_of_parts`, `sorted2_of_parts`, `changes2_of_parts` (Split3.lean) and `fin_of_parts`
(FinSplit.lean) are ordinary theorems over arbitrary natural numbers (no hypotheses about sizes, no evaluation):
each says "if these equations hold, the defined function has this value", and is proved by substituting the
equations into the definition (`subst`/`rw`) and closing by the definition itself (`exact`/`rfl`). `#print axioms`:
`pre_of_parts` none; the others propext (from `Bool.and_eq_true` and `decide_eq_true`). The only trusted
statements are the K-module equations, each checked by the kernel's evaluation (`decide +kernel`), and
`chain_sound'` (unchanged).

### Build products kept (eventeo, `~/research/leanc/conj6k2-27/`)

Everything, for the final assembly: `build/` (40,990,802,240 bytes: shared modules, k = 21, k = 27 oleans,
Check27, `benes`, `pack`, `rootgen`) and `cert/` (1,942,696,755 bytes: m21, p21_*, root21, m27, p27_*, root27).
eventeo had 74,214,628 kB (71 GiB) free after the run. `cert/` is reproducible by rootgen, benes, pack (sha256 in
`logs/27/data-27.txt`).

### For an auditor of the k = 27 leg: where to look first

(a) `C6K2/Split3.lean` (59 lines): that `finA1/2/3` are the conjuncts of `FinSplit.finA` verbatim and that the four
lemmas are proved; (b) `C6K2/Final27.lean`: the statement, that it imports all 91 `K27_*` modules, and the glue
term; (c) the `K27_*` statements, especially `K27_p`, `K27_fs`, `K27_fc` against the definitions of `pre`,
`sorted2`, `changes2` in Core2.lean; (d) `logs/27/Check27.log` and the replays in `logs/27/summary.txt`;
(e) the `[root]` line of `logs/27/data-27.txt` (or `G27_r.log`) against an independent computation of n_27
(e.g. `gen/rootcheck.py`, or `F6A.root 27`); (f) the k = 21 regression (`Final21`: `rw` by `L21.hr`).
Replays of `K27_*` need `LEAN_NAT_MAX_SIZE=8589934592` and a cgroup cap of about 9.5 GiB; Final27/Check27 about
10 GiB.

## k = 26 leg

### What changed and why it is sound

The k = 26 numbers are twice the k = 25 ones (word (k+1)·2^k = 1,811,939,328 bits, S = 216 MiB), and three things
of the k = 25 package do not scale (the measured reasons are in the old section, kept below as "What k = 26 needed").
The changes, all confined to new code paths that k = 21 and k = 26 use (`STYLE2 = {21, 26}` in `gen/mkk.py`); the
k = 22, 23, 25 modules are generated exactly as before (`mkk.py check` reproduces them byte for byte):

1. **`fin` split in three (`C6K2/FinSplit.lean`, new, core Lean).** `finA k l2 l3 n` is the first six conjuncts of
   `fin` copied verbatim (l₂ + l₃ = b, the root bound, the four length bounds of n² and n³; it does not involve the
   network output). The final check is now three kernel equations instead of one: `K<k>_fa` proves
   `finA k l2 l3 root<k> = true`, `K<k>_fs` proves `sorted2 k (k+1) c_last = true`, `K<k>_fc` proves
   `3 * 2^k ≤ 4 * changes2 k (k+1) c_last`, each by `decide +kernel` in its own declaration (so the kernel frees its
   cache between them). The glue lemma `C6K2.fin_of_parts` (proved for all k, l₂, l₃, n, y; axioms: propext only)
   says: if the three hold then `fin k l2 l3 n y = true`. In plain words: `fin` is by definition the Boolean "and"
   of these three pieces in this order (`&&` associates to the left, so the first six conjuncts of `fin` are exactly
   `finA`), the proof rewrites each piece to `true` and `true && true && true` is `true`; nothing is evaluated.
   `Final<k>` passes `fin_of_parts L<k>.hfa L<k>.hfs L<k>.hfc` where it used to pass `L<k>.hf`; `chain_sound'`
   and everything it rests on are unchanged.
2. **Mask packing outside the interpreter (`gen/pack.c`, new; `#c6packf` and `natOfBytes8` in `C6K2/Gen.lean`).**
   `pack` reads the certificate written by `benes` and writes the pack literals in field layout
   (`cert/p<k>_<q>.bin`: bit (k+1)·i + r of pack q = bit i of the mask of stage q(k+1)+r), the same value the old
   `#c6pack` computes in the interpreter; `#c6packf` reads such a file as a number (little-endian bytes; size must
   be (k+1)·2^k/8). Soundness is untouched: the masks are untrusted data and `chain_sound` holds for every list of
   stages, whoever packs them. Checked equal to the old path: at k = 21 `p_P0`, `p_P1` have the same bit length and
   residue mod 2^61−1 as in `F6K2/conj6k2/logs/21-22-23/data-21.txt` (and every other k = 21 literal too).
   `natOfBytes8` is `natOfBytes` with 8-byte blocks read by the compiled `ByteArray.toUInt64LE!` (equal values on
   the k = 21 pack files and on all sizes 0–199, 3.5× faster; probe in `~/research/leanc/c6k2-26-probe/`, deleted
   at the end). G26_pk: 229 s for two packs of 226 MB (the k = 25 `#c6pack` took 1,796 s).
3. **`LEAN_NAT_MAX_SIZE=8589934592` for the k = 26 run.** It is a **resource limit** (the largest GMP number, in
   bits, that Lean's `Nat` operations will build), not a logical setting: it changes which computations are
   attempted, never what a computation returns or what the kernel accepts as a proof. The k = 26 run sets it in the
   environment of `build.sh`, which passes it unchanged to **every** process of the run (each step's log header
   records it): the `lean` processes of `G26_*` (interpreter), `K26_*` (kernel evaluation), `Final26`, `Check26`,
   and every `leanchecker` replay of them. Where it is **needed**: wherever a k = 26 number above the default limit
   (~0.87–1.07·10⁹ bits) is evaluated, i.e. the `lean` process of every `K26_*` module and of every `G26_*` module
   (the interpreter computes the same numbers), and the `leanchecker` replay of every `K26_*` module (the replay
   re-evaluates). `Final26`, `Check26` and the replays of `G26_*`, `Final26`, `Check26` evaluate nothing large;
   they got it anyway. Not measured: whether any single k = 26 step fails without it (not tried). An auditor must
   set it in the same places: `LEAN_NAT_MAX_SIZE=8589934592` for the `lean` and `leanchecker` processes of
   k = 26.
4. **`CORE_SCOPE=1` (build.sh, found by the first attempt).** Core steps were capped by `ulimit -v`, which counts
   address space, and a k = 26 module maps every literal olean of its import chain (~226 MB each): attempt 1 died
   at `K26_w7` with `GNU MP: Cannot allocate memory (size=226492416)` at 6.6 GiB RSS under a 11.0 GiB `ulimit -v`
   (`logs/trial/26-attempt1/`). With `CORE_SCOPE=1` the core steps run under the same systemd-scope `MemoryMax`
   (available − 3 GB, no swap) as the Mathlib steps. A resource cap only; not used for k = 21 (the regression ran
   with `ulimit -v` as before).

Unchanged: `Core2.lean`, `Split.lean`, `Roots.lean` (root26 was already there), `Fields2.lean`, `Bridge2.lean`,
`gen/benes.c`, `tools/wrap.py`, `lakefile.toml`, `lake-manifest.json`, `lean-toolchain`.

### Runs (eventeo)

- Regression `./build.sh 21` (clean: deletes `build/`, `cert/`), commit `704aa8d`, 16:05:15–16:10:13 UTC: every
  step exit 0, no `sorry`/`error` line; shared modules rebuilt (Core2, Split, Roots, FinSplit, Gen, Fields2,
  Bridge2) and replayed with `leanchecker` one module per process together with every k = 21 module (18 replays);
  `logs/21/` (41 steps). Every k = 21 literal identical (bit length and residue) to `F6K2/conj6k2`'s. An earlier identical
  regression with `natOfBytes` instead of `natOfBytes8` (commit `3de1ca5`, passed) is in
  `logs/trial/21-before-natOfBytes8/`.
- Attempt 1 `LEAN_NAT_MAX_SIZE=8589934592 MINCAP_GB=9 KEEP=1 ./build.sh 26`, commit `7673b3c`, 16:41:43–16:51:10:
  died at `K26_w7` (the `ulimit -v` cap, item 4); every step before passed. `logs/trial/26-attempt1/`.
- Attempt 2 `LEAN_NAT_MAX_SIZE=8589934592 CORE_SCOPE=1 MINCAP_GB=9 KEEP=1 ./build.sh 26` (on top of the k = 21
  build; all k = 26 steps redone), commit `ed69df2`, 16:52:00–17:41:22 UTC (49 min 22 s), 160 steps (78 of them replays): **every step exit 0, no
  `sorry`/`error` line**; `logs/26/summary.txt` (per-step exit, wall, peak RSS, cap), `logs/26/<step>.log`,
  `logs/26/data-26.txt` (certificate and pack files: size and sha256; literal oleans: size and sha256; every
  literal's bit length and residue mod 2^61−1).

| step (k = 26) | measured |
|---|---|
| benes (certificate, untrusted) | 95.4 s / 1,998 MiB; `cert/m26.bin` 427,819,008 bytes, sha256 `f8bbffda…`; margin 2,446,057 (= D − 1 − 3b/4) |
| pack (untrusted) | 13.5 s / 625 MiB; `cert/p26_0.bin`, `p26_1.bin` 226,492,416 bytes each, sha256 `4cb0b9ec…`, `96f3521a…` |
| literal modules G* (untrusted builder), sum of wall | 741.5 s (pack 229.3 s, word 218.3 s, network 272 s, pre 21.6 s); max 4,131 MiB |
| K26_p (pre) | 54.1 s / 6,765 MiB |
| K26_w1–w9 (word, 3,3,3,3,3,3,3,3,2 steps) | 55.6, 43.2, 35.4, 26.4, 16.5, 11.6, 10.3, 9.8, 6.0 s; sum 214.8 s; ≤ 6,875 MiB |
| K26_n1–n26 (network, 25 chunks of 2 stages + 1) | 4.9–14.7 s, sum 311.6 s; ≤ 8,564 MiB (K26_n14) |
| K26_fa / fs / fc (split fin) | 55.0 s / 7,074 MiB; 5.3 s / 5,109 MiB; 6.3 s / 5,757 MiB |
| kernel wall, sum of K* (39 modules, incl. ~1.3 s start-up each) | 647.1 s (10.8 min) |
| Final26 (Mathlib glue) | 36.3 s / 6,910 MiB |
| Check26 | 15.4 s / 6,976 MiB |
| leanchecker replay, K26_* (one module per process, `LEAN_NAT_MAX_SIZE` in every log header) | 39 modules, all exit 0; 12.8–69.4 s, sum 953.0 s; ≤ 8,372 MiB |
| leanchecker replay, G26_*, Final26, Check26 | G26_*: 37 modules, 8.9–9.9 s, ≤ 1,562 MiB; Final26 36.0 s / 6,355 MiB; Check26 11.9 s / 6,461 MiB |
| oleans of k = 26 (G*, K*, Final26) | 8,597,659,960 bytes (8.0 GiB) |
| whole run | 49 min 22 s (replays 22.3 min of it); disk at the end: `build/` 8,630,458,360 bytes, `cert/` 903,086,080 bytes, 5,929,708 kB free |

### k = 26 against the extrapolations (ASSESS/C6-KERNEL2.md, and this file's k = 26 section before the leg)

| quantity | extrapolated | measured |
|---|---|---|
| layout | 26 chunks of 2 stages; word in ~9 parts; `fin` in 2–3 | 25 × 2 + 1; word 8 × 3 + 2; `fin` in 3; `pre` whole |
| peak RSS per declaration | 7.5–9 GiB | 8.36 GiB max (K26_n14, 8,564 MiB); word ≤ 6.71 GiB; pre 6.61 GiB; fin parts ≤ 6.91 GiB |
| kernel time | about 9 min | 10.8 min (network 5.2, word 3.6, fin 1.1, pre 0.9) |
| literal building | about 50 min (70 min with the k = 25 packing) | 12.4 min (packing moved out: 3.8 min) |
| disk (oleans) | about 9 GiB | 8.0 GiB + 0.42 GB certificate + 0.45 GB pack files |
| numeral limit | must raise `LEAN_NAT_MAX_SIZE` | raised to 8589934592 for every step (not tried without) |
| memory to run | caps ≥ 8–9 GiB | `MINCAP_GB=9`; caps (available − 3 GB) between 11,419,796 and 12,041,524 kB at the K/G/Final/Check step starts |
| unforeseen | — | `ulimit -v` counts mapped literal oleans (item 4) |

### What k = 26 needed (written before the leg, kept for reference)

Not run, for lack of time in this leg (the k = 25 run alone took 55 min, ~30 of them in mask packing), so no
measurement exists against the leg's extrapolation (k = 26: 26 chunks of 2 stages, word in ~9 parts, `fin` split in
2–3, 7.5–9 GiB per declaration, ~9 min of kernel time, ~50 min of literal building, ~9 GiB of oleans). `root26` is
defined in Roots.lean (the PR 6 row) but no module uses it, and nothing is claimed for k = 26. What a k = 26 run
needs, from this package's numbers:
1. **`LEAN_NAT_MAX_SIZE`** (k = 26 words have 1,811,939,328 bits, above the default limit; the leg's probe T4
   passed 3.76·10⁹-bit operations with `LEAN_NAT_MAX_SIZE=8589934592`). It is read from the environment by every
   process that evaluates `Nat` operations: it must be set for the `lean` processes of the `K26_*` modules (the
   kernel evaluates there), for the `G26_*` modules (the interpreter computes the same numbers; whether the limit
   applies to it was not measured), and for the **`leanchecker` replay** of every `K26_*` module (the replay
   re-evaluates). `build.sh` passes the variable through to all of them (`LEAN_NAT_MAX_SIZE=8589934592 KEEP=1
   ./build.sh 26`; `systemd-run --scope` and `lake env` keep the caller's environment) and records it in the
   summary's first line. An auditor must set it in the same places.
2. **`fin` split**: at k = 23 and 25 `fin` took 2,530 and 5,566 MiB, i.e. 49 S and 41 S above the ~1.35 GB process
   base (S = (k+1)·2^k/8 bytes); at k = 26 (S = 216 MiB) a whole `fin` would need about 10–12 GiB, more than the
   cap eventeo gives (11–12 GB at best). It must be split into separate kernel equations (range checks,
   `sorted2`, `changes2 ≥ 3b/4`) with a glue lemma `fin k l2 l3 n y = true` from the parts; that lemma is a
   definitional unfolding of `&&`, to be proved, not assumed. Not written.
3. **Mask packing**: `G25_pk` took 1,796 s for 49 masks; at k = 26 (51 masks, S × 2.07, k² factor) about 70 min,
   above the per-step timeout (3,000 s). Remedy: one pack per module, or let `benes.c` write the masks already in
   field layout (untrusted either way).
4. **Disk**: about 9 GiB of oleans plus a 0.42 GB certificate; eventeo has 12 GB free with this package's k = 25
   products (2.7 GB, deletable) and `scratch-6k2/build/` (3.4 GB, deletable) still present.

## Git

Repository `~/research/leanc/conj6k2/.git`, local only (no remote). Commits: `d129d10` sources, generator,
generated modules; `0f97485` logs of a trial build (k = 21) and a first 21–23 build with the leg's builder;
`ec9c90c` builder without `partial`/`unsafe`/`evalConst` (only `C6K2/Gen.lean` changed); `85bb0e1` those logs
moved to `logs/trial/` (**run 1 built this commit**); `359300e` run 1 logs; `7622cbe` Check.lean with k = 25
(**run 2 built this commit**); the last commit adds NOTES.md, `logs/25/`, `logs/keyword-scan.txt` and nothing else
(check with `git diff --stat 7622cbe HEAD`). The final head is in `../MIRROR.sha256`'s header.

`logs/trial/` (not results): `21/` a trial `./build.sh 21` with the leg's builder (passed); `21-22-23-old-builder/` a full 21–23 build
with the leg's builder (passed); `25-aborted/` a k = 25 run stopped by me (kill of its recorded `build.sh` PID)
after K25_p, to replace the builder; its last child (G25_w1) finished on its own before run 1 started.

**k = 26 leg** (clone `~/research/leanc/conj6k2-26/.git`, cloned from `conj6k2` at `8661582`; local only, nothing
pushed; the original repository and its mirror were not touched): `3de1ca5` the code paths (pack.c, `#c6packf`,
FinSplit, STYLE2, generated k = 26 modules, Check26, Check.lean with 26, build.sh); `f3dbd85` first k = 21
regression logs; `704aa8d` `natOfBytes8` (only Gen.lean; first regression moved to
`logs/trial/21-before-natOfBytes8/`) (**the k = 21 regression built this commit**); `7673b3c` its logs (**attempt 1
of k = 26 built this commit**); `ed69df2` `CORE_SCOPE` in build.sh, attempt 1 logs to `logs/trial/26-attempt1/`
(**attempt 2, the passing k = 26 run, built this commit**); after it only logs, `logs/keyword-scan-26.txt`,
NOTES.md and DIFF-FROM-25.md (check with `git diff --stat ed69df2 HEAD`). The final head is in
`../conj6k2-26.MIRROR.sha256`'s header.

**k = 27 leg** (clone `~/research/leanc/conj6k2-27/.git`, cloned from `conj6k2-26` at `8bd5e3d`; local only,
nothing pushed; `conj6k2`, `conj6k2-26` and their mirrors not touched): `4149d93` the style-3 code paths (Split3,
Gen commands, rootgen, rootcheck, benes `@file`, mkk style 3, generated k = 21 and 27 modules, Check27, Check.lean,
build.sh) (**the k = 21 regression built this commit**); `e8f9675` its logs and `logs/dev/` (**both k = 27 runs
built this commit**; it changes only logs); after it only logs, `logs/keyword-scan-27.txt`, NOTES.md and
DIFF-FROM-26.md (check with `git diff --stat e8f9675 HEAD`). The final head is in `../conj6k2-27.MIRROR.sha256`'s
header.

## Build products kept

Disk was not short (12 GB free on eventeo after run 2), so nothing was deleted: `build/` (3.08 GB: the oleans of
all four exponents, `benes`) and `cert/` (286 MB) are in `~/research/leanc/conj6k2/` and are reproducible by
`build.sh`. An auditor rebuilding in a separate checkout needs ~3.4 GB; they may delete
`~/research/leanc/conj6k2/build/` and `cert/` first if needed (nothing else depends on them). `scratch-6k2/build/`
(3.4 GB, the leg's) was not touched.

k = 26 leg: everything kept in `~/research/leanc/conj6k2-26/` for the later assembly: `build/` (the oleans of the
shared modules, k = 21 and k = 26 (8.60 GB), Check26, `benes`, `pack`) and `cert/` (m21, p21_*, m26 (428 MB),
p26_* (2 × 226 MB)); sizes in `logs/26/summary.txt`'s disk line. Disk on eventeo after the run: 5.9 GB free
(df 5,929,708 kB); disk was not short, nothing was deleted. Free space at the start of the passing run was
12,567,040 kB (gen-check log header; the first attempt started at 11,902,776 kB = 12.19·10⁹ bytes = 11.35 GiB,
right after the auditor's build, which I read as meeting the brief's "12 GB" in decimal units; the auditor's
directory later shrank and the second attempt started with more). If space is needed later, `cert/` (0.9 GB) is reproducible by `benes` and `pack` (sha256 in
`logs/26/data-26.txt`).

## For an auditor: where to look first

**k = 26 leg, first:** (a) `C6K2/FinSplit.lean` — that `finA` is the first six conjuncts of `Core2.fin` verbatim
and that `fin_of_parts` is proved (26 lines); (b) `C6K2/Final26.lean` (and `Final21.lean`) — that it passes
`fin_of_parts L26.hfa L26.hfs L26.hfc` and imports `K26_fa`, `K26_fs`, `K26_fc`; (c) `C6K2/K26_fa/fs/fc.lean` —
the three statements (`finA` with l₂ = 26843546, l₃ = 40265318; `sorted2 26 (26+1) c26`; `3 * 2^26 ≤ 4 *
changes2 26 (26+1) c26`); (d) `logs/26/Check26.log` and the replays in `logs/26/summary.txt`; (e) the `[root]`
line of `logs/26/data-26.txt` against an independent computation of the k = 26 row. `gen/pack.c` and the new
`#c6packf`/`natOfBytes8` in Gen.lean need not be trusted (masks). Replays of `K26_*` must set
`LEAN_NAT_MAX_SIZE=8589934592`; core steps at k = 26 need a cgroup cap, not `ulimit -v` (item 4).

1. `C6K2/Bridge2.lean` `chain_sound` and `C6K2/Fields2.lean` `cstage_fld` (the claim that any mask gives a
   conditional swap of whole fields) and `changes2_le`; these carry the soundness. They are the leg's files byte
   for byte.
2. `C6K2/Core2.lean` `fin`, `cstage`, `rowRoot`, and `C6K2/Roots.lean` against the PR 6 rows: the roots are what
   `root_spec_<k>` is about; check `[root]` bit lengths and residues in `logs/*/data-<k>.txt` against an
   independent computation from the rows.
3. `C6K2/Final<k>.lean` and `Check.lean`: the statements, and that every `K*` module is imported by its Final.
4. `gen/mkk.py` only as a convenience: its output is ordinary Lean, read `C6K2/K<k>_*.lean` directly (each is one
   `decide +kernel` equation). `C6K2/Gen.lean` and `gen/benes.c` need not be trusted.

## Limits

- Nothing is claimed for k = 24 (no row) or above 27 (k = 26: proved in the k = 26 leg; k = 27: proved in the
  k = 27 leg, about the literal `C6K2.root27`). k = 28 would need about 18 GiB per one-stage declaration (or a
  split of each network stage) and about 80 GB of disk; not attempted.
- k = 27 leg: the full `Check.lean` (all six exponents) has not been built (this clone lacks the k = 22, 23, 25, 26
  oleans) and will need about 10 GiB for its Mathlib glue; `Check26.lean` likewise (needs Final26). The k = 21
  statement is unchanged, but its proof now goes through the style-3 checks (so `Check26.lean` was edited by one
  `#print axioms` line). The certificate
  design grows as k·2^k; k = 27 needs about 38 GB of disk (leg extrapolation) and is not attempted.
- The proof does not show the network sorts, only that a passing check is sound.
- The build needs about 11 GB of available memory (caps of 8 GB minimum); k = 26 about 12 GB (caps of 9 GB; peak
  8.4 GiB) and about 9.5 GB of disk.
- `Check.lean` with all five exponents has not been built (this clone lacks the k = 22, 23, 25 oleans); the k = 26
  statements are checked by `Check26.lean` and `Final26.lean`.
