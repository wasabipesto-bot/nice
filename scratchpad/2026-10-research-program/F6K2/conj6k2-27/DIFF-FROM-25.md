# conj6k2-26 against conj6k2 (the k = 25 package): every file that differs

Compared with `diff -rq F6K2/conj6k2 F6K2/conj6k2-26` (both mirrors; no `.lake`, no build products, no generated
data). Everything not listed is byte for byte the same, in particular `C6K2/Core2.lean`, `Split.lean`,
`Roots.lean`, `Fields2.lean`, `Bridge2.lean`, `gen/benes.c`, `tools/wrap.py`, the lake files, and every
`C6K2/*22*`, `*23*`, `*25*` module. `AUDIT.md` exists only in `F6K2/conj6k2/` (the auditor's report on the k = 25
package, written after this clone was made; not part of this clone).

## Trusted or statement-bearing (read these)

- `C6K2/FinSplit.lean` — NEW: `finA` (the first six conjuncts of `Core2.fin`, verbatim) and the glue lemma `fin_of_parts` (three checked parts give `fin … = true`), core Lean, proved for all inputs.
- `C6K2/Final26.lean` — NEW (generated): `root_spec_26`, `witness_26`; uses `fin_of_parts L26.hfa L26.hfs L26.hfc`.
- `C6K2/Final21.lean` — CHANGED (generated): imports FinSplit and `K21_fa/fs/fc`, passes `fin_of_parts L21.hfa L21.hfs L21.hfc` instead of `L21.hf`; prints the axioms of `fin_of_parts`.
- `C6K2/K26_*.lean` (39 files) — NEW (generated): one `decide +kernel` equation each (`hp`, `hw1`–`hw9`, `hs1`–`hs26`, `hfa`, `hfs`, `hfc`).
- `C6K2/K21_fa.lean`, `K21_fs.lean`, `K21_fc.lean` — NEW (generated): the split final check for k = 21.
- `C6K2/K21_f.lean` — DELETED (replaced by the three above).
- `C6K2/K21_p.lean`, `K21_w1.lean`, `K21_n1.lean` — CHANGED (generated): header comment only (adds "; masks packed by gen/pack.c, fin split in three"); the equations are identical.
- `Check.lean` — CHANGED: adds k = 26 (statement, explicit-root example, axioms) and prints `fin_of_parts`, `L21.hfa/hfs/hfc`, `L26.hfa/hfs/hfc` instead of `L21.hf`; not built in this clone (needs the 22, 23, 25 Finals).
- `Check26.lean` — NEW: the k = 21 and 26 part of Check.lean plus axioms of `fin_of_parts`, `finA`, the split checks; built and replayed.

## Untrusted (data producers) and build

- `gen/pack.c` — NEW: writes the pack literals (masks in field layout) from the certificate.
- `C6K2/Gen.lean` — CHANGED: adds `#c6packf` (reads a pack file) and `natOfBytes8` (faster byte reader); the other commands unchanged.
- `C6K2/G26_*.lean` (37 files) — NEW (generated): literal-builder commands for k = 26 (`G26_pk` uses `#c6packf`).
- `C6K2/G21_pk.lean` — CHANGED (generated): `#c6packf … "cert/p21_<q>.bin"` instead of `#c6pack … "cert/m21.bin"`.
- `C6K2/G21_p.lean`, `G21_w1.lean`, `G21_n1.lean` — CHANGED (generated): header comment only.
- `gen/mkk.py` — CHANGED: row for k = 26 and its layout; `STYLE2 = {21, 26}` selects `#c6packf` and the split fin; generates `K<k>_fa/fs/fc` and the new glue.
- `build.sh` — CHANGED: pack step, FinSplit in the shared modules, every `Check*.lean`, `LEAN_NAT_MAX_SIZE` in each step's log header, `CORE_SCOPE=1` (cgroup cap for core steps), summary header with `core_scope`/`mincap_gb`.

## Documentation and logs

- `NOTES.md` — CHANGED: the section "k = 26 leg" (changes, soundness, where `LEAN_NAT_MAX_SIZE` is set, runs, measured against extrapolated) and updates throughout.
- `DIFF-FROM-25.md` — NEW: this file.
- `logs/21/` — NEW: the k = 21 regression (clean build with the new code paths), passed.
- `logs/26/` — NEW: the passing k = 26 run (attempt 2).
- `logs/trial/21-before-natOfBytes8/` — NEW: an earlier k = 21 regression with the slower byte reader, passed.
- `logs/trial/26-attempt1/` — NEW: k = 26 attempt 1, died at K26_w7 under `ulimit -v` (resource cap).
- `logs/keyword-scan-26.txt` — NEW: keyword scan of the clone.
- `logs/nohup-21.out`, `logs/nohup-26.out` — NEW: build.sh console output.
