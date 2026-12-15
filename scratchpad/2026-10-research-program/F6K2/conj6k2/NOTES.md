# conj6k2: kernel-checked witnesses for conjecture 6 (constructive form) at k = 21, 22, 23 and 25

Line F6K2, 2026-12-15. Package on eventeo: `~/research/leanc/conj6k2/` (library `C6K2`, its own git repository,
local commits only, nothing pushed). Mirror on ivory: `F6K2/conj6k2/` (sources and logs; no `.lake`, no `build/`,
no `cert/`). It turns the C6-KERNEL2 leg (`ASSESS/C6-KERNEL2.md`, `ASSESS/c6kernel2/`, scratch package
`scratch-6k2`, commit `ace1420`) into a reproducible package. No new mathematics: `Core2.lean`, `Split.lean`,
`Fields2.lean`, `Bridge2.lean` are the leg's files byte for byte (sha256 `35ce10e5…`, `06a06a67…`, `e1fbd962…`,
`5e6ebcee…`, equal to `scratch-6k2/C6K2/`), and `gen/benes.c` is the leg's (`ec6672fd…`).

## What is proved

For each k in {21, 22, 23, 25} (`C6K2/Final<k>.lean`):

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
| pack literals `C6K2.L<k>.p_P<q>` | `#c6pack` (`C6K2/Gen.lean`) from the certificate | no (only inside `build/C6K2/G<k>_pk.olean`) | the same: they are masks |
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
| `C6K2/Gen.lean` | 162 | no (`import Lean`) | UNTRUSTED literal builder: `#c6pre`, `#c6spread`, `#c6pack`, `#c6pchunk` |
| `C6K2/Fields2.lean` | 719 | yes | field calculus, `cstage_fld`, `runL_fld`, `runL_append`, `runL_chunk`, `changes2_le`, `spread_fld` (leg, verbatim) |
| `C6K2/Bridge2.lean` | 142 | yes | `word2_fields`, `runL_fields`, `chain_sound`, `chain_sound'` (leg, verbatim) |
| `C6K2/G<k>_*.lean`, `K<k>_*.lean` | 3–5 each | no | generated; literal modules and one kernel equation each (84: 8 for k = 21, 10 for 22, 18 for 23, 48 for 25) |
| `C6K2/Final<k>.lean` | 25, 26, 30, 45 | yes | generated glue: `root_spec_<k>`, `witness_<k>` |
| `Check.lean` | 44 | yes | verbatim statements, `#print axioms` |
| `gen/mkk.py` | 148 | — | module generator and layout table (standard library only) |
| `gen/benes.c` | 140 | — | certificate generator (leg, verbatim; links the system libgmp) |
| `build.sh` | 125 | — | the build; `tools/wrap.py` (5) measures wall and peak RSS |

Keyword scan of all `.lean` files (`logs/keyword-scan.txt`): no `sorry`, `admit`, `axiom` (except `#print axioms`),
`native_decide`, `implemented_by`, `extern`, `opaque`, `unsafe`, `partial`, `noncomputable`, `instance`,
`#eval`, `run_cmd`, `macro`/`syntax`/`notation` (the word `evalConst` occurs once, in a comment of Gen.lean; `elab` occurs only in Gen.lean, its four
commands); no pinned
name is redefined (everything is in namespace `C6K2`, top-level names only in `Check.lean`: `witness_<k>`).
`set_option` only `maxRecDepth 100000` in the `K*` modules (an elaborator limit).

## Building (eventeo)

```
cd ~/research/leanc/conj6k2
nohup ./build.sh 21 22 23 > logs/nohup-21-22-23.out 2>&1 &     # clean: deletes build/ and cert/
KEEP=1 nohup ./build.sh 25 > logs/nohup-25.out 2>&1 &           # on top of it (keeps build/)
```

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
[12, 11, 11, 11]; 25 word [5, 5, 5, 5, 5], chunks [3 × 16, 1].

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

## k = 26: not attempted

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

## Build products kept

Disk was not short (12 GB free on eventeo after run 2), so nothing was deleted: `build/` (3.08 GB: the oleans of
all four exponents, `benes`) and `cert/` (286 MB) are in `~/research/leanc/conj6k2/` and are reproducible by
`build.sh`. An auditor rebuilding in a separate checkout needs ~3.4 GB; they may delete
`~/research/leanc/conj6k2/build/` and `cert/` first if needed (nothing else depends on them). `scratch-6k2/build/`
(3.4 GB, the leg's) was not touched.

## For an auditor: where to look first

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

- Nothing is claimed for k = 24 (no row), for k = 26 or 27, or above. The certificate design grows as k·2^k; k = 27
  needs about 38 GB of disk (leg extrapolation) and is not attempted.
- The proof does not show the network sorts, only that a passing check is sound.
- The build needs about 11 GB of available memory (caps of 8 GB minimum).
