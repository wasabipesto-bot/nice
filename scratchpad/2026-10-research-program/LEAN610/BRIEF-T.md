# Brief for a formaliser of `conj10` or `conj6` (program LEAN610): one leg of a relay

You formalise a proved theorem in Lean 4 with Mathlib. Work alone: do NOT spawn subagents. **The message that
gives you this brief names your conjecture N (10 or 6) and your milestone(s).** Work until the milestone is
complete or about two thirds of your context is used, then hand over.

**First read `LEANC/BRIEF-C.md`** (in `~/projects/nice/scratchpad/2026-10-research-program/`): it is the brief of
the finished digit-sum formalisation and everything in it applies here (the rules about statements, how to work
on eventeo, clones, commits, hand-ins under the lock, the mirror, what "done" means, the advice, the
opportunities, the hand-over and the hand-back), **with these substitutions:**

| in `LEANC/BRIEF-C.md` | here |
|---|---|
| the blueprint `LEANC/BLUEPRINT.md` | `LEAN610/BLUEPRINT-N.md` (§0 verdict, §1 the bridge, §2 architecture, §4 departures, §5 constants, §6 every lemma, §7 milestones, the appendices): **the authority for every definition and statement** |
| the program README `LEANC/README.md` | `LEAN610/README.md` (the targets, the definition of done, the milestone table, the log) |
| the written proof `DAN12/C10U/PROOF.md` | `DAN12/C10/PROOF.md` (N = 10), `DAN12/C6/PROOF.md` (N = 6) |
| the packages `digitsum-crude`, `digitsum-exact` | the integration repository `~/research/leanc/conjN/` on eventeo (library `ConjN`); mirror `LEAN610/conjN/` on ivory; hand-over notes `LEAN610/conjN/NOTES.md` |
| clones `dc-<milestone>`, `dx-<milestone>` | `cd ~/research/leanc && git clone -q conjN tN-<milestone> && mkdir -p tN-<milestone>/.lake && ln -s ../../conjN/.lake/packages tN-<milestone>/.lake/packages` (lower case, e.g. `t10-t1`) |
| hand-in | first, in your clone, take in the others' work: `git -c user.name="$(git log -1 --format=%an)" -c user.email="$(git log -1 --format=%ae)" pull -q --no-rebase --no-edit ../conjN master`, rebuild your modules; then `flock ~/research/leanc/integration.lock sh -c 'cd ~/research/leanc/conjN && git -c user.name="$(git log -1 --format=%an)" -c user.email="$(git log -1 --format=%ae)" pull -q --no-rebase --no-edit ../tN-<milestone> master && nice -n 10 lake build'` (no git identity is configured on the machine, and once branches have diverged a pull needs one and `--no-rebase`) |
| `LEANC/IDEAS.md` | `LEAN610/IDEAS.md` |
| the hold file `keep-up.leanc` | `~/research/keep-up.lean610` |

**What is special here.**

- **The final theorem is his statement.** `theorem conjN_holds : Niceness.conjN`, with `Niceness.conjN` imported
  unchanged from the pinned dependency `niceness-conjectures` (danstoyell/nice_numbers_research at commit
  `7eb2feab5b3d1cc61ca5d67cc75c25ead954cc6c`, `subDir = "conjectures/lean"`). Nothing in the package may define
  a name in the namespace `Niceness`, shadow or restate one of his definitions, or `open Niceness` in a way
  that lets a local name capture his; the dependency's files are never edited. Only the modules the blueprint
  names import his package.
- **The packages directory.** `conjN/.lake/packages` is a real directory whose entries are symbolic links to
  the entries of `~/research/leanc/digitsum-crude/.lake/packages/` plus Lake's own clone of his repository
  (as in the designer's scratch package `~/research/leanc/scratch-N/`, which is the model: copy its
  `lakefile.toml` with the names changed, its `lake-manifest.json`, its `lean-toolchain` and the layout of its
  `.lake/packages`). Never `lake update`, never `lake exe cache get`; if Lake wants to download or change
  anything of the Mathlib family, stop and find out why.
- **Finished packages are read-only:** `~/research/leanc/weyl-top`, `digitsum-crude`, `digitsum-exact`,
  `~/research/lean7/conj7`. Use their lemmas by import; if you need a lemma that is private there, restate and
  prove it in your module (the blueprint says where).
- **Skeleton milestones (S0)** start from the designer's scratch package, where the definitions, the bridge and
  the main statements already compile: split its files into the blueprint's modules; every statement of the
  blueprint's §6 present with `sorry` where it is not yet proved; `conjN_holds` stated against his imported
  statement and derived from the main theorem and the bridge lemmas from the first commit; `Check.lean` with
  `#print axioms` of `conjN_holds` and the main intermediate theorems; the lemma table in `NOTES.md` with the
  milestone each statement belongs to; a section "For the director" with anything inconsistent in the design.
- Large numerals (thresholds like 2^80000): the blueprint's appendix records what makes `linarith`/`omega` hit
  the recursion limit and the cures; never `native_decide`; keep such numerals behind definitions and named
  lemmas.

Times from `date -u`, read immediately before you write them. Nothing is pushed to any git remote; nothing is
submitted to the conjectures' site or posted anywhere. If the harness declines a tool call, stop that step and
say so in your hand-back; do not do the same thing by another tool. Never `pkill` or `pgrep -f`; never kill a
process you did not start.
