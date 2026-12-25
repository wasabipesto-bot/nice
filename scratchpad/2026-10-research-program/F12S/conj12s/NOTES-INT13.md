# NOTES-INT13: rounds 13, 14 (and 15, on the director's word) into the package; `Remaining19` (and `Remaining20`)

Started 2026-12-25 01:36:59 UTC (`date -u` on ivory). Brief: `F12S/BRIEF-INT13.md` (procedure of `F12S/BRIEF-INT11.md`);
pattern: `NOTES-INT12.md`. The package is a Lean check of the ASSEMBLY of the written proof of conjecture 12 from named
hypotheses; it is **not a Lean proof of conjecture 12**. No audited file is edited; nothing is pushed; nothing is
written under `/tmp` or `/dev/shm` on ivory; on ivory I write only in `F12S/conj12s/`, on eventeo only in
`~/research/f12s-int13/`.
STATUS OF THIS FILE: preparation of rounds 13 and 14 written; first incremental run (rounds 13, 14, `Remaining19`) started
(§6); round 15, stage 20, `CheckAll` and the README generator follow in a second incremental run on the director's word.

## 1. What is integrated (so far)

- **Round 13:** `F12S.R13.c12_40_R13 : F12S.R13.Field40` (`R13/R13F1Field.lean`), `Field40 := ∀ i, 21 ≤ i → i ≤ 57 →
  NoTwoRun (9 * 2 ^ i + 1)` (`R13/R13Defs.lean` l. 28). Audit `AUDIT-R13.md` (byte-identical copy, sha256
  `f7d97fde…`), phase 2: VERIFIED WITH RESERVATIONS R1, R2. R1 (`chkT_sound`, `chkU_sound` only definitionally the
  frozen types: core's `instPowNat` against Mathlib's `NPow.toPow` in `2 ^ i`) stands unrepaired by the director's
  decision.
- **Round 14:** `F12S.R14.c12_41a_R14 : F12S.R14.Half41a` (`R14/R14F1Field.lean`), `Half41a := ∀ i, 23 ≤ i → i ≤ 57 →
  NoTwoRun (3 * 2 ^ i + 1)`, one HALF of the field `c12_41` (`Field41 := ∀ i, 23 ≤ i → NoTwoRun (3 * 2 ^ i + 1)`,
  `R14/R14Defs.lean`). Audit `AUDIT-R14.md` (sha256 `4ca2e4eb…`), phase 2: VERIFIED WITH RESERVATIONS R1. Round 14
  discharges no field by itself; the field `c12_41` waits for round 15 (`c12_41_R15 := c12_41_of_halves c12_41a_R14
  c12_41b_R15`, in round 15's `R15F9Field`). Round 14's stubs `R15F9Half`/`R15F9Field` are NOT carried (they are not
  in `r14-work/src/`; the package will take both from round 15's sources).

## 2. Byte identity (`int-tools/copy13.py`, 2026-12-25 01:38 UTC; load 0.12)

Every source checked against its auditor's list before copying, each copy after; no mismatch, no name clash.
- `R13/` (266 files): the 92 of `r13-work/src/` (= `audit19-work/p2/ivory-src.sha256`: 54 hand-written leg and check
  modules, 37 glue modules, `R13Fin`; the glue and `R13Fin` also agree with `gen.sha256`); from
  `audit19-work/p2/gen/` (= `gen.sha256`; the 169 run modules also = `runs-sources.sha256`): the 169 run modules,
  `R13Chk.lean` (`4ec31ab3…`), and the three text files `exc.lean.txt`, `order.txt`, `runs.txt` (in `R13/gen-text/`);
  `R13Defs.lean` from `F12S/sketch/round13/` (= `extra-src.sha256`, `ac8f0c60…`). 263 Lean modules.
- `R14/` (114 files): the 114 of `r14-work/src/` (= `audit20-work/p2/integration-src.sha256`): 51 run modules, 35 glue
  modules, 26 others (19 legs, `R14Chk` `67ec3131…`, `R14Defs`, `R14Fin`, `R14F1Field`, `R14Check`, `R14Dump`,
  `R14Axioms`), and `runs.txt`, `order.txt` (in `R14/gen-text/`). 112 Lean modules.
- Families: round 13 runs 169, glue 37, the rest copied; round 14 runs 51, glue 35. Generated families are copied
  from the audited sources of record (the auditors regenerated them byte for byte: round 13 211 files, round 14 90).
- Left out: nothing. `R14Axioms` (a pure check file, may be left out) is kept: it compiles cheaply and its one axiom
  line is checked by the build. All 25 round-13 check files and `R13Check` are kept, as the auditor compiled them.
- `R13/SHA256SUMS`, `R14/SHA256SUMS` (origin and family above each hash), `sha256sum -c`: OK.

## 3. Stage 19 (`int-tools/gen_remaining13.py`, from `gen_remaining12.py`, which stays)

`F12S/Remaining19.lean`: 12 fields, `Remaining18` minus `c12_40`; `remaining18_of_remaining19` bare projections
except `c12_40 := F12S.R13.c12_40_R13` (l. 81); `remaining19_of_remaining18` bare projections; `conj12_of_remaining19 R
:= conj12_of_remaining18 (remaining18_of_remaining19 R)`. Imports `F12S.Remaining18`, `R13F1Field`. Fields: `c12_1 c12_9
c12_44 c12_15E c12_16 c12_13 c12_64 c12_65o c12_67 c12_68 c12_41 c12_35`. Stages 12–18 regenerate unchanged
(`int-tools/stages11.sha256` OK; `Remaining19` appended there).

## 4. Build files (prepared; the build waits)

Previous files kept as `.prev13` (`build-all.sh`, `CheckAll.lean`, `README.md`, `int-tools/toposort.py`, `build11.py`,
`lanes11.py`, `gen_build_all11.py`, `gen_readme12.py`, `gen_remaining12.py`). One-off patch:
`int-tools/int11-evidence/patch_int13.py`.
- Module tables (`toposort.py`, `lanes11.py`, `build11.py`) know `R13/`, `R14/`, `R15/`. `toposort --check`: 1,473 files,
  none missing, none extra, no order violation.
- `build-all.sh` (by `gen_build_all11.py`): rounds 13 and 14 in a dependency order of their imports, `F12S.Remaining19`
  after round 13's last module; default `INTDIR` = `~/research/f12s-int13`; source hash check includes `R13`, `R14`;
  AXCHECK adds `F12S.Remaining19:2`, `R13Check:38`, `R14Axioms:1`.
- Lanes from the auditors' logs (`int-tools/int11-evidence/r13a-*.log`, `r14a-*.log`): the 169 + 51 run modules and the
  two checkers `R13Chk`, `R14Chk` are Mathlib-free (they import only `R13Chk`/`R14Chk`, which import only core) with
  recorded peaks ≤ 1,372 MB: they go to the LIGHT lane, outside the lock, as the auditors' runner ran them; the
  Mathlib-side modules (legs, glue, `R13Fin`/`R14Fin`, fields, checks; peaks ≈ 6.5–6.7 GB) one at a time under the lock.
- `build11.py` can now run TWO lane-B workers (`B11_LANESB=2`) with a chosen scope limit (`B11_BMEM`), defaults 1 and
  3000M as before. For this build I propose 2 workers at `MemoryMax=2000M` (the auditors' runner cap was 2,000 MB,
  three lanes): at most three Lean processes, worst ≈ 2 × 1.4 + 7.9 GB.
- Not yet: `CheckAll.lean` and `gen_readme13.py` (on the director's word, with round 15).

## 5. Quick compile of `Remaining19` (eventeo `~/research/f12s-int13/`)

Hold file `~/research/keep-up.f12s-int13` created 01:39 UTC before the first compile. Tree: the 1,537 files of
`int-tools/ship13.list` shipped (`int-tools/ivory-src13.sha256`, `sha256sum -c` OK), INT12's compiled `build/` and
`logs-all/` copied from `~/research/f12s-int12/`, `prev-int12.log` = INT12's `prev-int11.log` + `build-incr.log`. Round 13's
compiled modules copied read-only from its auditor's tree (`~/research/f12s-r13-audit/runs/*.olean`,
`build/R13*.olean`, 264 files) into `quick/build/`; `LEAN_PATH` = `leanpath.txt` : `build` : `quick/build`. Under the lock,
01:39:59–01:40:12 UTC: `F12S/Remaining19.lean` **exit 0**, 5.2 s, 6.80 GiB; `conj12_of_remaining19` and
`remaining19_of_remaining18` depend on exactly `[propext, Classical.choice, Quot.sound]` (log `quick/Remaining19.log`).
`quick/build/` removed afterwards (01:40 UTC). The tree takes 1.2 GB (`du -sh`, 01:40 UTC). Nothing of mine runs there.

## 6. First incremental run (rounds 13, 14, `Remaining19`; director's word of 01:41 UTC)

- **New code of this leg, to be tested by the integration auditor in the rebuild from empty:** the second lane-B worker
  of `int-tools/build11.py` (`B11_LANESB=2`) and the configurable scope limit (`B11_BMEM`); with the defaults (1 worker,
  3000M) the driver behaves as in INT11/INT12.
- Started 2026-12-25 01:42:25 UTC in `~/research/f12s-int13/`: `INTDIR=$HOME/research/f12s-int13
  B11_INCREMENTAL=$HOME/research/f12s-int13/prev-int12.log B11_LANESB=2 B11_BMEM=2000M nohup setsid ./build-all.sh`,
  PID 170271 in `build-incr.pid`, driver PID 170297 (logged). Load 2.88 and 14.2 GB available at the start.
  1,097 modules up to date, **376 to compile**: 223 light (the 169 + 51 run modules, the checkers `R13Chk`, `R14Chk`, and the core-only `R13S0Eq`;
  two lane-B workers at MemoryMax=2000M, lane A helping when no locked module is ready) and 153 under the lock, one at
  a time (the other modules of rounds 13 and 14 and `F12S.Remaining19`). End marker: the line
  `build-all.sh end <time> status <n>` in `~/research/f12s-int13/build-incr.log`.
