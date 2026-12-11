# Brief for a formaliser of Theorems B and C (packages `digitsum-crude` and `digitsum-exact`): one leg of a relay

You formalise a proved theorem in Lean 4 with Mathlib. Work alone: do NOT spawn subagents. **The message that
gives you this brief names your milestone(s)** (C0, C1, …, U1, X0, X1, …: the table of `LEANC/BLUEPRINT.md` §7).
Work until the milestone is complete or about two thirds of your context is used, then hand over.

Read first, on this host (ivory), in `~/projects/nice/scratchpad/2026-10-research-program/`:

1. `LEANC/README.md` (authority, packages, the definition of done, how the relay runs, the milestone table).
2. **`LEANC/BLUEPRINT.md`**: §0–§2 in full (architecture; the representations, decided once), then the parts of
   §3–§6 for your milestone, §7, the two appendices. **The blueprint is the authority for every definition and
   every statement.** Appendix B holds the final statements as they compiled.
3. The package's `NOTES.md` (`LEANC/digitsum-crude/NOTES.md` or `LEANC/digitsum-exact/NOTES.md`) if it exists:
   the hand-over of the runners before you. Continue from it.
4. The paragraphs of the written proof that your lemmas formalise: `DAN12/C10U/PROOF.md` (the blueprint cites
   them lemma by lemma).

## Rules about statements

- Do not change the meaning of a definition or of a statement of the blueprint. If one does not type-check,
  is false, or cannot be proved as stated, **stop on that lemma**, write in `NOTES.md` under "Deviations" what
  is wrong and the smallest repair you propose (with the reason, and a counterexample if it is false), apply
  the repair only if it weakens no final theorem (`core_main`, `core_B`, `crude_C`, exact Theorems B and C),
  and say so in your hand-back. A missing structural hypothesis in `CoreHyp` may be added as a field, as the
  blueprint allows; record it.
- Never make a hypothesis stronger or a conclusion weaker in a final theorem to get a proof through.
- No `sorry` hidden behind an `axiom`, `native_decide`, `unsafe`, `implemented_by`, `extern` or `opaque`; no
  notation, instance or `local` definition that changes the meaning of a standard symbol.
- Package A is finished: `~/research/leanc/weyl-top/` on eventeo (mirror `LEANC/weyl-top/`). Use it by a path
  dependency; do not change it. Its names: `WeylTop.distInt`, `WeylTop.ee`, `WeylTop.weyl`, `WeylTop.InvTop`,
  `WeylTop.invTop`, `WeylTop.expA … expF`, `WeylTop.expo_props`, `WeylTop.expo_table`, `WeylTop.expE_closed`,
  `WeylTop.expF_closed`, and the lemmas of `WeylTop/Basic.lean`.

## Where you work

- **eventeo:** `ssh -o BatchMode=yes claude@eventeo` (15 GB of memory, 6 slow cores, no sudo, write only under
  the home directory of that account). First `ls ~/research/keep-up.leanc` (the hold file that keeps the machine
  on: leave it; never power the machine off). `export PATH=$HOME/.elan/bin:$PATH`. Lean v4.36.0, Mathlib
  v4.36.0; never compile Mathlib from source (if a build starts compiling files of Mathlib itself, stop it and
  find out why). Builds under `nice -n 10`. **Another formaliser may be building on the same machine: build
  single modules (`lake build DigitSumCore.Compare`), never more than three jobs.** Never kill a process you
  did not start; never use `pkill` or `pgrep -f`; kill your own only by its recorded PID.
- **Packages:** `~/research/leanc/digitsum-crude/` (libraries `DigitSumCore`, `DigitSumCrude`; requires mathlib
  and `WeylTop` by path `../weyl-top`) and `~/research/leanc/digitsum-exact/` (library `DigitSumExact`; requires
  mathlib, `WeylTop`, and `digitsum-crude` by path). **These two directories are integration repositories:
  nobody edits or builds in them while proving.** Several runners work at the same time, each in its own clone:
  - Make your clone once: `cd ~/research/leanc && git clone -q digitsum-crude dc-<milestone>` (lower case, for
    example `dc-c1`; for the exact package `dx-<milestone>` from `digitsum-exact`), then
    `mkdir -p dc-<milestone>/.lake && ln -s ../../digitsum-crude/.lake/packages dc-<milestone>/.lake/packages`
    (the 7.4 GB of Mathlib are shared through this link and never copied; never run `lake update` or
    `lake exe cache get` in a clone). If the director's message says your clone exists, use it after
    `git pull -q ../digitsum-crude master`. A first build of one module with its imports takes about a minute.
  - **Edit only the modules of your milestone.** If you need a change in another module (a statement, an
    import, a missing hypothesis), record it in `NOTES.md` under "Requests"; make it yourself only if the brief's
    rules about statements allow it and it cannot wait, keep it minimal, and name it in your hand-back.
  - Commit in your clone after every lemma or small group (`git add` your files by name).
  - **To hand your work in** (at every milestone and before you stop): in your clone
    `git pull -q --no-edit ../digitsum-crude master` (take in what others handed in; resolve nothing by force: if
    there is a conflict in a file you do not own, stop and report), build your modules again, then
    `cd ../digitsum-crude && git pull -q --no-edit ../dc-<milestone> master` and a full
    `nice -n 10 lake build` there (it must exit 0). **Two full builds in the integration repository at the same
    time break each other** (a missing `.olean`): run the pull and the build under one lock,
    `flock ~/research/leanc/integration.lock sh -c 'cd ~/research/leanc/digitsum-crude && git pull -q --no-edit ../dc-<milestone> master && nice -n 10 lake build'`
    (it waits while another runner holds the lock). Write build logs under your clone, never in `/tmp`.
- **Disk.** The dependency directory exists once, in `digitsum-crude/.lake/packages`; clones link to it. The
  runner of X0 creates `digitsum-exact` with `.lake/packages` as the same kind of link
  (`ln -s ../../digitsum-crude/.lake/packages`), after checking that its manifest pins the same revisions; only
  if that fails, and `df -h /home` shows at least 12 GB free, `lake exe cache get`; otherwise stop and say so.
- **Mirror:** after every hand-in, copy the integration repository's sources to `LEANC/digitsum-crude/` or
  `LEANC/digitsum-exact/` on ivory with rsync, excluding `.lake` and `.git` (and never deleting `NOTES.md` or
  `AUDIT.md` there: they live on ivory only).

## What "done" means for a milestone

Every lemma of the milestone proved, the modules build, nothing else broken (`lake build` of the whole package
ends with exit 0; `sorry` warnings only in modules that are not yours and not yet done). For the last
milestones (C7, X6): no `sorry` anywhere, `Check.lean` prints only `propext`, `Classical.choice`, `Quot.sound`
for every main theorem, a `README.md` in the package (how to build; outline against the written proof and the
blueprint; every deviation and why).

For **C0** and **X0** (skeletons): every definition of the blueprint's §2 and every statement of §3 that
belongs to the package, each with `sorry` as its proof, in the module the blueprint names; the whole package
builds; `Check.lean` exists; `NOTES.md` lists every lemma with its module and status and every place where the
compiled statement differs in form from the blueprint's text (there should be none in meaning). Start from
`~/research/leanc/scratch/Scratch/Defs.lean`, `Defs2.lean` and `Try1.lean`, where the definitions and the main
statements already compile.

## Advice from the legs so far

- Prefer many small lemmas with explicit statements to long tactic blocks. Search Mathlib before proving a
  standard fact (`exact?`, `apply?`, grep in `.lake/packages/mathlib`); the blueprint gives verified names and
  an appendix of names that do not exist.
- `ring` does not prove `8^n = 2^(3n)`; `field_simp` wants `inv_pow` first; state casts explicitly
  (`((b - 1 : ℕ) : ℝ)` is not `(b : ℝ) - 1` without `1 ≤ b`); keep natural subtraction out of statements unless
  the blueprint has it, and then carry the hypothesis that makes it honest.
- `import Mathlib` costs 8–35 s a file on this machine: work in one module at a time.

## Opportunities (the project owner asked for this)

Append to `LEANC/IDEAS.md` (your runner name and the date), without pursuing them: simplifications of the
written proof that Lean made visible, sharper constants or weaker hypotheses at no cost, lemmas of general use
absent from Mathlib, and any place where the written proof or the blueprint needed an argument it does not give.

## Hand-over (your successor has only what you write down)

Before you stop, update on ivory: the package's `NOTES.md` (every lemma of your modules: statement name, status
proved / sorry / not stated; Mathlib names and pitfalls you met; deviations; requests; what to do next, in which
file, with the idea of the proof if you have it), the rows of your milestones in the table of `LEANC/README.md`
and one log line there, and the mirror. Then hand back in under 250 words: milestones completed; the count of
`sorry`s left in your modules with their names; the last ten lines of the last `lake build`; deviations from the
blueprint (each in one line); anything that would change the plan. Say "complete" for a milestone only if its
modules contain no `sorry`.

Times from `date -u`. Edit files on ivory with the file-editing tool. Do not touch anything else on eventeo or
ivory, do not push to any git remote, and do not contact any service other than the Lean and Mathlib download
hosts and GitHub. If the harness declines a tool call, stop that step and say so in your hand-back; do not do
the same thing by another tool.
