# Brief for the integration audit of round INT13 (`Remaining19`, `Remaining20`; final theorem `conj12_of_remaining20`)

Written by the director, 2026-12-25. Program directory P = `~/projects/nice/scratchpad/2026-10-research-program`.
You audited INT11 and INT12 (`F12S/conj12s/AUDIT-INT11.md`, `AUDIT-INT12.md`; evidence `F12S/audit18-work/`). This is
the same task one round on, with one thing that is new in kind: **the integrated tree is no longer byte-identical
to what the round audits accepted** (18 files of round 14, see §2). The package is a Lean check of the assembly of
conjecture 12 from named hypotheses; it is **not a Lean proof of conjecture 12**, and your report says so.

**Your report: `F12S/conj12s/AUDIT-INT13.md`** (the only file you create in the tree; head section "State and next
step", then "0. Verdict", as in `AUDIT-INT12.md`). **Your evidence: `F12S/audit22-work/`. Your build:
`eventeo:~/research/f12s-int13-audit/`. Your hold file: `~/research/keep-up.f12s-int13-audit`.** You wrote none of
the audited files and you change none.

## What is audited

The tree `F12S/conj12s/` on ivory as the builder left it (1,809 files, 1,510 modules in `build-all.sh`; the builder's
account: `NOTES-INT13.md`, read whole, §9 to §11 slowly; its list `int-tools/ivory-src13c.sha256`, 1,575 files).
Claimed: `F12S.conj12_of_remaining20 : F12S.Remaining20 → Niceness.conj12`, 11 hypotheses `c12_1 c12_9 c12_44 c12_15E
c12_16 c12_13 c12_64 c12_65o c12_67 c12_68 c12_35`; stage 19 removes `c12_40` by `F12S.R13.c12_40_R13`, stage 20
removes `c12_41` by `F12S.R14.c12_41_R15`. The builder's three runs were incremental and none is a run of record;
run 2 failed. **The run of record is yours.**

## What you do

1. **Byte identity.**
   - Everything INT12 audited: unchanged against your own INT12 list (or the snapshot
     `RECORDER-SCRATCH/conj12s-int12/`, 1,319 files), except the files the round had to change. List every changed
     and every new file outside `R13/`, `R14/`, `R15/`, and say for each what changed (`build-all.sh`, `CheckAll.lean`,
     the README, `int-tools/`: read the diffs, not the notes).
   - Round 13 against `F12S/audit19-work/p2/` (`ivory-src.sha256`, `gen.sha256`, `runs-sources.sha256`,
     `extra-src.sha256`); round 14 against `F12S/audit20-work/p2/integration-src.sha256`; round 15 against
     `F12S/audit21-work/p2/integration-src.sha256` (36).
2. **The deviation in round 14 (the main new risk).** Rounds 13 and 14 both declared 296 theorem names at the root
   namespace (`r6_23_0` … `r6_23_147`, `r6_24_0` … `r6_24_147`), with different statements. The builder's
   `int-tools/ns14.py` wraps round 14's 16 run files `R14Run6_{23,24}_k` in `namespace R14Runs6` … `end R14Runs6` and
   adds `open R14Runs6` to `R14Glue_23`, `R14Glue_24`. My own look found 94 of 112 Lean files equal to the round-14
   auditor's list and 18 different; check it yourself:
   - Diff the 18 files against the AUDITED originals (`F12S/r14-work/src/` as the round-14 auditor's list fixes them;
     confirm that `int-tools/ns14-pristine/` equals them by hash). The diff must be exactly the namespace lines
     (two per run file) and the one `open` line per glue file: every other byte equal. Read `ns14.py`.
   - **Does the change alter a statement?** Inside `namespace R14Runs6` a name is first looked up as
     `R14Runs6.name`: show that no identifier inside the 16 run files resolves differently than before (which
     `R14Runs6.*` names exist; what the run theorems refer to). Show that the types of the 296 round-14 run theorems
     are the ones the round-14 audit accepted, up to the new name.
   - **Can a use resolve to the wrong round?** For each module that uses `r6_23_k` or `r6_24_k` unqualified: which
     constant does the compiled term refer to (round 13's root constant or `R14Runs6.…`), and is it the one whose
     statement the proof needs? Is any R13 module in the import closure of `R14Glue_23`, `R14Glue_24`? Check at term
     level (the compiled environment or the export), not by reading alone.
   - The result that matters: the types of `F12S.R14.c12_41a_R14`, `c12_41b_R15`, `c12_41_R15`, of `Half41a`,
     `Half41b`, `Field41` and of `F12S.R13.c12_40_R13`, `Field40` in the integrated tree are those the round audits
     accepted, and `Field40`, `Field41` are term-equal to the fields they fill.
3. **Declaration names over the whole tree.** The builder's scan (`int-tools/declscan_all.py`) reads sources and is
   blind to generated names. Make your own check on compiled environments: no constant name is defined in two
   modules of the import closure of `F12S.Remaining20` or `CheckAll`. One case is known: **`F12S.R6.C69.lenN_eq`**
   is declared in `R6/R6Check69SoundC.lean` l. 15 and in `R6/R6Check69SoundN4a.lean` l. 127 (same statement; in
   the tree since INT11). Establish the exact fact: is it in both compiled modules, does any module import both,
   why does the toolchain (`leanprover/lean4:v4.36.0`) accept it, what does the second kernel see, and is there any
   consequence for what the package states. Say plainly whether INT11's and INT12's audits should have reported it.
4. **Rebuild from empty**, in your own directory on eventeo, with the tree's `build-all.sh`. Before you use it, read
   the driver code that is new since INT12 (`int-tools/build11.py`: the second lane-B worker `B11_LANESB` and the
   limit `B11_BMEM`; the table entries for `R13/` to `R15/` in `toposort.py`, `lanes11.py`, `gen_build_all11.py`) and
   say which settings your run used and why. Wanted: 1,510 of 1,510 modules exit 0, no error, no `sorry`, sources
   unchanged after the run, every axiom check OK.
5. **The final theorem and the hypotheses, at term level** (as in INT12's §§ on Expr identity): the type of
   `conj12_of_remaining20`, closed, one binder; `Remaining20` has exactly 11 fields, each Expr-identical to the
   field of the same name in `Remaining18` (and so in `Remaining11`); the two discharges; the earlier stages as
   INT12 audited them.
6. **Axioms:** every `#print axioms` line of `CheckAll` (181 claimed: 173 exactly the three, 5 a proper subset,
   3 none; `F12S.R13.chkT_sound`, `chkU_sound` new among the subsets) and the three other check files.
7. **Second kernel** over the closure of `conj12_of_remaining20`, exported from your build of record, as in INT12
   (74,264 declarations then): the count and the axioms it admitted.
8. **The README** (`int-tools/gen_readme13.py`): every sentence that is new since INT12 (headline, the state
   paragraph, the paragraph on the 18 files, the paragraphs of rounds 13 to 15 with the reservations in their
   auditors' words) against the facts. List every sentence that is wrong or says more than is checked. It must
   not call the INT13 integration audited; it is regenerated after your verdict.

**Verdict:** VERIFIED, VERIFIED WITH RESERVATIONS, or NOT VERIFIED, each reservation numbered, and the one sentence
the public record may state. A defect in the tree is reported, not repaired.

## Order of work

Phase 1: items 1, 2 (the reading and the diffs), the reading for item 4, then start the build detached and hand
back with its PIDs, its marker file and the time you expect it to end (estimate from the logs: INT11's from-empty
build took 2 h 34 min for 905 modules; INT13's run 1 took 2 h 18 min for 376). Phase 2, when I resume you: items
2 (term level), 3, 5, 6, 7, 8 and the verdict.

## Rules (read `TOOLS/IVORY-RULES.md` whole again; it binds you)

- **ivory:** no computation beyond a few seconds; nothing under `/tmp` or `/dev/shm`, drafts included; every tool
  call under ten minutes with an explicit timeout; no foreground sleep, no background wait loop (also not inside
  ssh); no status polling; no cargo, lake, npm or lean.
- **eventeo** (`ssh claude@eventeo`; only `/home/claude`; clock US Eastern, so every time comes from `date -u`
  in the same call): create your hold file first and remove it at the very end; never run the off script (I do);
  never `lake update`, never `lake exe cache get`, never `lake build` of Mathlib; Mathlib-importing files compile
  under the lock as `build-all.sh` does it; the build is started detached with a marker file, and you look at it
  once when it is due. Check `df -h ~` before the build; your own `~/research/f12s-int11-audit/` (1.7 GB) may be
  removed if space is short (say so); keep INT12's export. The builder's `~/research/f12s-int13/` is read only.
- Record the PID of every process you start, at the start, children included; stop only your own, by recorded PID;
  never `pkill`, never `pgrep -f`. Nothing is pushed to any git remote from eventeo.
- No model names, login names or home paths in the report. An action the harness declines is not done by
  another route: tell me.

## Hand back

The verdict (or, after phase 1, what is found so far and what runs); the counts; a coverage statement (which
files you read whole, which in part, which not at all); what of yours runs, with PIDs and the expected end; slips.
