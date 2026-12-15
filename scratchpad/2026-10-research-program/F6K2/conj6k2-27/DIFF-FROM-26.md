# conj6k2-27 against conj6k2-26 (the k = 26 package): every file that differs

Compared with `diff -rq F6K2/conj6k2-26 F6K2/conj6k2-27` (both mirrors; no `.lake`, no build products, no generated
data). Everything not listed is byte for byte the same, in particular `C6K2/Core2.lean`, `Split.lean`, `Roots.lean`,
`FinSplit.lean`, `Fields2.lean`, `Bridge2.lean`, `gen/pack.c`, `tools/wrap.py`, the lake files, and every
`C6K2/*22*`, `*23*`, `*25*`, `*26*` module (k = 22, 23, 25, 26 are not rebuilt here; `mkk.py check` reproduces their
files byte for byte).

## Trusted or statement-bearing (read these)

- `C6K2/Split3.lean` — NEW (core Lean): `pre_of_parts`, `finA1`/`finA2`/`finA3` (the conjuncts of `finA`, verbatim) and `finA_of_parts`, `sorted2_of_parts`, `changes2_of_parts`; every lemma proved for all inputs.
- `C6K2/Final27.lean` — NEW (generated): `root_spec_27`, `witness_27`; the glue uses `pre_of_parts`, `finA_of_parts`, `sorted2_of_parts`, `changes2_of_parts`, `fin_of_parts`.
- `C6K2/K27_*.lean` (91 files) — NEW (generated): one `decide +kernel` equation each (`hq2`, `hq3`, `hp`, `hw1`–`hw27`, `hs1`–`hs53`, `ho`, `hg`, `hpv`, `hfa1`–`hfa3`, `hfs`, `hfc`).
- `C6K2/Final21.lean` — CHANGED (generated): k = 21 in style 3 (the regression of the new paths): `rw` by `L21.hr` (formula = literal), then the same glue as Final27.
- `C6K2/K21_*.lean` — CHANGED/NEW (generated, 18 files): `K21_r` (`root21 == L21.rootL`), `K21_q2`, `K21_q3`, `K21_p`, `K21_w1`–`w3`, `K21_n1`–`n3`, `K21_o`, `K21_g`, `K21_pv`, `K21_fa1`–`fa3`, `K21_fs`, `K21_fc` (new statements); `K21_fa.lean` DELETED.
- `Check27.lean` — NEW: the k = 21 and 27 statements, explicit-root forms, axioms of every new lemma and kind of kernel check; built and replayed.
- `Check.lean` — CHANGED: adds k = 27 and the new lemmas; the k = 21 lines name the style-3 checks; not built here (needs the 22, 23, 25, 26 Finals).
- `Check26.lean` — CHANGED: one line (`L21.hfa` → `L21.hfa1`, since k = 21 is now style 3); not built here (needs Final26).

## Untrusted (data producers) and build

- `gen/rootgen.c` — NEW: writes a root as little-endian bytes from a spec (sum of terms + repunit).
- `gen/root27.spec`, `gen/root21.spec` — NEW: the specs (copies of `ASSESS/c6mid/specs/c6a27.spec`, `blk21.spec`, sha256 in NOTES.md).
- `gen/rootcheck.py` — NEW: independent construction of the root (k = 27: `F6A.root 27` from the Lean definition, the F6A audit's transcription; k = 21: `rowRoot`), compared with the root file.
- `gen/benes.c` — CHANGED: a third input form `benes out k @rootfile` (n read from the root file).
- `C6K2/Gen.lean` — CHANGED: adds `#c6rootf`, `#c6mul`, `#c6pre3`, `#c6ones`, `#c6shl`, `#c6prev2`; the other commands unchanged.
- `C6K2/G27_*.lean` (88 files) — NEW (generated): literal builder commands for k = 27 (`G27_r` adds `C6K2.root27`).
- `C6K2/G21_*.lean` — CHANGED/NEW (generated, 14 files): the style-3 builder commands for k = 21.
- `gen/mkk.py` — CHANGED: `STYLE2 = {26}`, `STYLE3 = {21, 27}`, `ROWS3`, `files3` (style 3 modules and glue), `write` only rewrites changed files, `benes` prints the root-file form, `style3` query.
- `build.sh` — CHANGED: rootgen + rootcheck steps, benes on the root file, Split3 among the shared modules, `RESUME`, `MAXWAIT`, `PY_VMEM_KB`, data record with the root file.

## Documentation and logs

- `NOTES.md` — CHANGED: the section "k = 27 leg" and updates at the top.
- `DIFF-FROM-26.md` — NEW: this file.
- `logs/21/` — CHANGED: the k = 21 regression of this leg (style 3) replaces the k = 26 leg's.
- `logs/27/` — NEW: the k = 27 run.
- `logs/dev/` — NEW: development probes of this leg (root files, k = 21 modules built by hand).
- `logs/keyword-scan-27.txt` — NEW: keyword scan of this clone.
- `logs/nohup-21.out`, `logs/nohup-27.out`, `logs/nohup-27-resume.out` — CHANGED/NEW: build.sh console output.
- `AUDIT.md` — exists only in `F6K2/conj6k2-26/` (the auditor's file there; not part of this clone).
