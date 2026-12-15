# C6-KERNEL2: kernel check of the conjecture 6 witnesses at k = 19, 21, 22, 23

Leg of 2026-12-15, 12:42 to 13:40 UTC. Lean 4.36.0 on eventeo, own package `~/research/leanc/scratch-6k2/`
(packages linked as in `scratch-6k`, local git commit `ace1420`, nothing pushed). Sources, generators, runner
scripts and all logs: `ASSESS/c6kernel2/` (`C6K2/*.lean`, `gen/`, `eventeo/`, `logs/`).

## Verdict

**The kernel checks k = 19, 21, 22 and 23.** The four statements
`∃ n ∈ Niceness.I (2^k), 3 * 2^k ≤ 4 * Niceness.distinctLetters (2^k) n` are theorems (`witness_19`, `witness_21`,
`witness_22`, `witness_23` in `C6K2/Final<k>.lean`). Each uses only propext, Classical.choice and Quot.sound. The
soundness lemma is proved for all inputs. No `sorry`, no `native_decide`, no new axioms. A separate `leanchecker`
replay of all 16 heavy modules (k = 19, 21, 22, 23) exits 0.

k = 23 needs 56 s of kernel checks and at most 6.0 GB peak RSS per process (4.3 GB in the split configuration).
k = 19 now takes 1.7 s of kernel work and 0.58 GB above the process base, against 11.3 s and 4.0 GB before.
The stop criterion was not reached: the first design passed at every k.

## The routine

The witness n is a definition computed by its formula inside Lean (`C6K2.rowRoot`, the contributed block formula;
`c6mRoot` for k = 19). Everything below is in `C6K2/Core2.lean` (core Lean, no Mathlib).

1. `word2 k l2 n`: the digits of n² then n³ as 2^k fields of k bits, spread to fields of k+1 bits (guard bit).
2. `runL k L x`: a list L of conditional-swap stages `(j, m)`. At distance 2^j, field i (bit j of i clear) is
   exchanged with field i + 2^j when the bottom bit of field i of the mask m is set. One stage is 8 operations on the
   whole number: `t := (x ^^^ (x >>> s)) &&& ((m &&& bot k w j) * (2^w − 1))`, then `x ^^^ t ^^^ (t <<< s)`.
3. The masks are an untrusted certificate: a Beneš routing of the stable sorting permutation of the fields,
   2k − 1 stages at distances 2^(k−1), …, 2, 1, 2, …, 2^(k−1) (`gen/benes.c`, GMP, 9 s at k = 23). The bitonic sort
   of the spike needed k(k+1)/2 stages of 12 operations; this is 2k − 1 stages of 8 operations.
4. `fin`: the length checks, the root bound, the order check `sorted2` and the count `changes2` (unchanged).

The check is split into declarations with literal checkpoints:
`word2 k l2 n == c0`, then `runL k L_i c_{i−1} == c_i` for each chunk, then `fin k l2 l3 n c_last`. The kernel
frees its cache between declarations. The literals (checkpoints c_i, masks) are built by elaboration-time commands
(`C6K2/Gen.lean`, `GenS.lean`, `GenP.lean`) that read the certificate file and compute the values with the
interpreter. These commands are not trusted: every literal only appears in an equation that the kernel checks by
`decide +kernel`. The glue in `Final<k>.lean` composes the checked equations with `runL_chunk` and applies the
soundness lemma; it never evaluates the numbers.

Two variants were also checked at k = 23:
- split word (`Split.lean`): `word2 = spread k k (pre k l2 n)`, and `spread` is checked in parts with
  `spreadD k t u` (`spread_split`, `spread_chunk`, `word2_chain`, proved in core). Theorem `witnessS_23`.
- packed masks (`GenP.lean`): up to k+1 stage masks share one literal; stage s takes `P >>> (s mod (k+1))` as its
  mask. The soundness lemma is unchanged (it allows any mask). Mask literals drop from 1.16 GB to 49 MB at k = 23.
  Theorem `witnessP_23`.

`Nat.pow` with a large result is refused by the kernel: 2^(2^24) is evaluated, 2^(2^24+1) is refused
("would exceed the maximum numeral size"; probe T1/T2). The spike's `rep` (with `* 2^(c·2^t)`), its range checks
`(2^k)^e` and `n^2`, `n^3` would all fail at k ≥ 20. Core2 uses shifts and products everywhere instead.
Shifts and products are evaluated up to a general numeral limit. By default this limit lies between 872,415,233 and
1,073,741,824 bits (probes T5, T6). k = 25 numbers (872 M bits) pass. k = 26 and 27 numbers (1.8 G, 3.8 G bits) are
refused. With the environment variable `LEAN_NAT_MAX_SIZE=8589934592`, shift, product, and, xor on 3.76·10⁹-bit
numbers pass (probe T4: 4.8 s, 3.1 GB).

## The soundness lemma

```lean
theorem C6K2.chain_sound (k l2 l3 n : ℕ) (L : List (ℕ × ℕ)) (y : ℕ) (hk : 1 ≤ k)
    (hr : runL k L (word2 k l2 n) = y) (h : fin k l2 l3 n y = true) :
    n ∈ Niceness.I (2 ^ k) ∧ 3 * 2 ^ k ≤ 4 * Niceness.distinctLetters (2 ^ k) n
```

**Proved**, for every list L (every mask, every distance), in `C6K2/Fields2.lean` (the spike's field calculus;
`rep_lt`, `rep_fld` adapted to shifts; new `cstage_fld`, `runL_fld`, `runL_append`, `runL_chunk`) and
`C6K2/Bridge2.lean` (`chain_sound`, `chain_sound'` with the word as a separate equation). The key fact: the mask is
reduced to `(m &&& bot k w j) * (2^w − 1)`, so it is uniform on each field and only set on the lower field of each
pair; each stage is therefore a conditional swap, and every output field is an input field. Axioms:
propext, Classical.choice, Quot.sound.

## Measurements

One Lean process at a time, `nice -n 19`. Core modules ran under `ulimit -v` = available − 3 GB with `-j1 -s 65536`.
Mathlib modules and the `leanchecker` replay ran in a systemd scope with `MemoryMax` = available − 3 GB.
Peak RSS includes the process base of 1.54 GB: the literal modules import `Lean` (the module `B<k>` that only imports
the literals measures this base; it is the same at k = 19 and 23, so the literal oleans are mapped and not read).
Wall is per process and includes about 1.3 s of start-up. "Literals" is the size of the literal oleans; "cert" is
the compact certificate file.

| k | b | layout | word | network chunks | fin | kernel wall (sum) | max peak RSS | literals + cert | result | axioms |
|---|---|---|---|---|---|---|---|---|---|---|
| 19 | 524,288 | 1 chunk (37 stages) | 1.8 s / 1.71 GB | 2.2 s / 2.12 GB | 1.6 s / 1.58 GB | 5.6 s | 2.12 GB | 49 MB + 2.4 MB | **pass** | standard |
| 21 | 2,097,152 | 1 chunk (41) | 5.8 s / 2.53 GB | 4.9 s / 4.38 GB | 3.4 s / 1.85 GB | 14.1 s | 4.38 GB | 236 MB + 10.7 MB | **pass** | standard |
| 22 | 4,194,304 | 2 chunks (22, 21) | 9.7 s / 3.67 GB | 5.7 s / 4.78 GB; 5.6 s / 4.64 GB | 4.3 s / 2.05 GB | 25.3 s | 4.78 GB | 531 MB + 22.5 MB | **pass** | standard |
| 23 | 8,388,608 | 4 chunks (12, 11, 11, 11) | 20.7 s / 6.02 GB | 6.2 / 6.0 / 5.8 / 5.7 s; 5.18 / 5.16 / 5.15 / 4.84 GB | 6.0 s / 2.53 GB | 56.4 s | 6.02 GB | 1,208 MB + 47.2 MB | **pass** | standard |
| 23 | 8,388,608 | split word (pre + 5 parts: 1, 2, 4, 8, 8 steps), 7 chunks (1, 4, 8, 8, 8, 8, 8) | pre 5.6 s / 2.05 GB; parts 3.3–6.0 s / 1.79–3.17 GB | 1.7–4.8 s / 1.89–4.26 GB | 5.7 s / 2.54 GB | 60.6 s | 4.26 GB | 1,408 MB + 47.2 MB | **pass** | standard |
| 23 | 8,388,608 | packed masks (2 literals), 4 chunks, word as in row 4 | 20.7 s / 6.02 GB | 6.4 / 6.3 / 6.3 / 5.8 s; 5.26 / 5.22 / 5.20 / 4.92 GB | 5.9 s / 2.53 GB | 51.4 s | 6.02 GB | 176 MB + 47.2 MB | **pass** | standard |

"standard" = the witness theorem uses propext, Classical.choice, Quot.sound; `#print axioms` on the core `fin` checks shows propext only.
The spike's k = 19 for comparison: 11.3 s, 4.48 GB in one declaration (base 0.46 GB).

Other runs:
- Literal building (elaboration, untrusted): k = 19 11 s, 21 56 s, 22 137 s, 23 307 s (split layout 395 s; packed
  548 s, because that test converts every mask twice). About 6 s per mask at k = 23, linear in the size.
- Mathlib part: `Fields2` 13.7 s / 6.67 GB, `Bridge2` 10.2 s / 6.57 GB, each `Final*` 5.6–6.1 s / 6.78 GB (the same at
  k = 19 and 23: the glue does not touch the numbers).
- `leanchecker` replay, one module per process: all 16 core modules of k = 19, 21, 22, 23 exit 0; the largest is
  K23_0 (word) at 19.2 s / 5.64 GB (`logs/replay.txt`). A first attempt under `ulimit -v` died with a GMP allocation
  failure (address-space reservation, not real use); under `MemoryMax` it passed.

## Growth laws

Let S = (k+1)·2^k/8 bytes, the size of one word: 5.5, 11.5, 24 MiB at k = 21, 22, 23.
- Network stage, per declaration: 12–14 S of kernel memory per stage (k = 21: 12.0 S; 22: 12.2 S; 23: 12.0–14.3 S;
  one-stage declaration 14.3 S), plus the base. Time 0.088, 0.195, 0.40 s per stage at k = 21, 22, 23:
  about 17 ms per MiB of S, linear.
- Word: about 8–10 S per spread step held in one declaration, plus 21 S for `pre` (n², n³). Time 4.5, 8.3, 19.3 s at
  k = 21, 22, 23 (the products by 2^(2^t) − 1 and n·n make it slightly above linear).
- `fin`: 40–55 S, 2.1, 2.9, 4.6 s.
- Literals: one checkpoint per declaration (S each); unpacked masks (2k − 1)·S in all, packed masks 2·S in all.
- The bitonic design grew as k(k+1)²·2^k; this one grows as k·2^k in time and in disk, and the memory per declaration
  is set by the chunk size, not by k.

## Extrapolation to k = 25, 26, 27

Assumptions: the laws above hold (they are linear in S and were stable over k = 21–23); a machine with 15 GiB of RAM
(eventeo: 15 GiB total, about 14.5 GiB available when idle, cap = available − 3 GiB); packed masks; process base
1.5 GiB; every declaration kept below the cap by its chunk size.

| k | S | numeral limit | layout | peak RSS per declaration | kernel time | literal building (untrusted) | disk (oleans) |
|---|---|---|---|---|---|---|---|
| 25 | 104 MiB | default suffices (872 M bits) | 13 chunks of ≤ 4 stages; word in 5 parts of 5 steps; `pre`, `fin` whole | about 7–8 GiB (fin 6.1, pre 3.7) | about 5 min (network 85 s, word 90 s, fin + pre 40 s, start-ups 40 s) | about 25 min | about 2.2 GiB (unpacked masks: about 7 GiB) |
| 26 | 216 MiB | must raise `LEAN_NAT_MAX_SIZE` | 26 chunks of 2 stages; word in about 9 parts; `fin` split in 2–3 (not written) | about 7.5–9 GiB | about 9 min | about 50 min | about 9 GiB |
| 27 | 448 MiB | must raise `LEAN_NAT_MAX_SIZE` | 53 one-stage declarations; word in 27 one-step parts; `pre` and `fin` split (not written) | about 8.5 GiB (one stage: 1.5 + 16 S) | about 20 min (network 400 s, word 430 s, rest about 6 min) | about 1.5–2 h | about 38 GiB (unpacked masks: about 60 GiB) |

- **k = 25 fits on eventeo**: the largest declaration needs about 7–8 GiB, so it runs whenever about 11 GiB are
  available (more than now, with the other work: today's runs saw 12–15 GiB available), and it needs no new code
  (split word, packed masks and chunking exist and were tested at k = 23). Disk: about 2.2 GiB; eventeo has 15 GB free.
- k = 26 fits in eventeo's memory and disk once `fin` is split into 2–3 declarations (a small change: separate
  equations for the range checks, `sorted2` and `changes2`; the glue is the same pattern).
- k = 27 needs about 8.5 GiB per declaration (fits only on an otherwise idle 15 GiB machine) and about 38 GB of
  disk, which eventeo does not have free (15 GB). A 32 GB machine with 50 GB of disk would run it in about 2 hours,
  mostly literal building.
- Unmeasured parts of these numbers: the split `pre` and `fin` at k ≥ 26, the elaboration of literals above 25 MiB,
  and the effect of `LEAN_NAT_MAX_SIZE` beyond the probe.

**Core only.** All heavy declarations (`G*`, `K*`) need only the Lean toolchain (core plus `import Lean` for the
literal builder), no Mathlib. The Mathlib part is small: `Fields2`, `Bridge2` (the soundness lemma) can be checked on
any machine; the glue `Final<k>` imports the heavy modules' oleans, so it runs where those oleans are (they can be
copied), at about 6.8 GiB RSS independent of k (Mathlib mapping), since it never evaluates the numbers.

## What a clean package would contain

- `Core2.lean`, `Split.lean` (definitions and core glue lemmas), `Fields2.lean`, `Bridge2.lean` (the soundness lemma).
- One literal builder (merge `Gen`, `GenS`, `GenP`; convert each mask once; packed masks by default) and one
  generator for the per-k modules (merge `gen/mkfiles.py`, `mksplit.py`, `mkpack.py`, `mkfinal.py`), with the chunk
  sizes chosen from S and the memory cap.
- `gen/benes.c` (certificate) and a pinned certificate file per k with its checksum.
- A lakefile with the heavy modules in a core-only library and the Mathlib glue in a second one; runner scripts that
  cap each process (`run.sh`, `series.sh`, `replay.sh`); `split fin` and `split pre` for k ≥ 26.
- Not needed in a clean package: the probes `T1`–`T6`, the unsplit and unpacked variants.

## Large files on eventeo (not copied)

`~/research/leanc/scratch-6k2/cert/m19.bin` 2,424,832 B, `m21.bin` 10,747,904 B, `m22.bin` 22,544,384 B,
`m23.bin` 47,185,920 B (and `m18.bin` 1,146,880 B, not used). Literal oleans in `build/C6K2/`: `G19_*` 48.5 MB,
`G21_*` 236 MB, `G22_*` 531 MB, `G23_*` 1,208 MB, `GS23_*` 1,408 MB, `GP23_*` 151 MB; `build/` 3.4 GB in all.

## Rules

- eventeo: nothing touched `~/research/xii6prime/`, `keep-up.w51` or `conj6k`/`audit-conj6k`; one Lean process of
  mine at a time (sequential series scripts, PIDs recorded in `logs/*.pid`); every run read available memory and
  capped itself at available − 3 GB and refused to start below 6 GB. No `pkill`, no `pgrep -f/-P`.
- ivory: the small text generators (`gen/mk*.py`, a few lines of Python to write the Lean files) ran with `python3 -I`
  but without the `nice`/`ionice`/`ulimit` wrapper and without a load reading first; each took well under a second.
  Nothing was written under /tmp or /dev/shm by me. One copy command (git commit on eventeo plus `scp` of the logs and
  sources) passed its 120 s timeout and the harness moved it to the background, where it finished normally; the
  harness kept that command's output in its own task file under /tmp.
- No `sorry`, no `native_decide`, no new axioms. Nothing pushed or sent.
