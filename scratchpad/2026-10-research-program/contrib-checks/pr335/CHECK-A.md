# Check of pull request 335 (`contrib/lumen/joint-imports/`, claim 334), referee A

Method A: the four contributed files read line by line (`NOTES.md` 56 lines, `JointTransferCheck.lean` 24,
`stage.py` 80, `reproduce.sh` 46: the counts of the assignment), each sentence of the notes set beside the
scripts' text and beside the recorded sources in the working copy (HEAD 542265c9; 7e057388 and 48acfc85 are
ancestors). **Neither contributed script was run, in whole or in part.** Lean not compiled by me. My own program
over file names and import lines: `pr335/A/closure.py`, output `pr335/A/closure.out` (one run on ivory, niced,
under `timeout 20`, a fraction of a second, load read before it). First notes: `pr335/A/FIRST.md`.

## Verdict

**FAITHFUL AS A RECIPE, with the remarks below; nothing new is proved, and nothing is claimed to be.**
No error, no gap that changes a declaration, a statement or an axiom set. `stage.py` copies, checks and prints
and does nothing else; `reproduce.sh` stages, compiles, runs the two controls and, on request, fetches the Mathlib
cache. The closure of `JointTransferCheck` is exactly the 31 listed topics and 173 modules (172 plus the root);
`CRRecord` is the only module name that occurs twice inside it. The renaming cannot change any of the nine printed
statements or their axioms (point (b)). Nothing looks suspicious or out of place: no instruction addressed to a
reader or an agent, no path or address that does not belong, no code beyond copy, check, compile and print.
Conjecture 4 is OPEN and nothing here bears on it.

## (a) `stage.py` as written

- **Reads**: `ROOT = Path(__file__).resolve().parent.parent` (= `contrib/lumen/` of the tree the script sits in);
  `ROOT/<topic>/*.lean` for the 31 topics (non-recursive glob; no topic of the tree has nested Lean files, so
  nothing is missed) and `joint-imports/JointTransferCheck.lean`. **Writes**: only inside the folder given as
  argument, created by `out.mkdir()` (fails if it exists or if its parent does not: a fresh folder is forced).
  No network, no subprocess, no removal, no environment variable; output is the build order on stdout.
- **Duplicate check (line 34)**: requires the duplicated stems among ALL Lean files of the 31 topics to be exactly
  `{"CRRecord": ["clean-redraw/CRRecord.lean", "continuous-response/CRRecord.lean"]}`. This is stricter than
  "inside the closure" (a duplicate among the 178 files of the 31 topics but outside the closure would also stop
  it). Mine: among those 178 files the only duplicate is `CRRecord` (closure.out).
- **Staging (lines 41 to 56)**: every one of the 178 files + the root is written as `<stem>.lean`, except that
  `continuous-response/CRRecord.lean` is written as `LumenContinuousResponseRecord.lean` with its bytes unchanged,
  and `integral-six/ISSpace.lean` has `b"import CRRecord\n"` replaced once by `b"import LumenContinuousResponseRecord\n"`
  after a check that exactly one LINE equals `import CRRecord\n`. 179 files are staged; 173 are built (the six of
  the 31 topics outside the closure: `KLEquality`, `Bridge`, `Deadlines`, `Mixture`, `Timed`, `EPUniform`, are
  staged but not ordered).
- **"verifies that undoing this substitution recovers the original bytes"**: true as written, but the check reads
  back the file it has just written and compares it with the source after reversing the one substitution. It
  verifies the write and that nothing but the one substitution was made; it does not compare the working copy
  with any recorded hash or with the commit the notes name (48acfc85 is a prose pin only; neither script checks
  the repository commit). By my comparison: from 730e7fea (HEAD when the last compile found all sources equal to
  the working copy) to HEAD no file under `contrib/lumen/` is modified or deleted, only the five new topics are
  added; the sha256 prefixes of the five continuous-response modules, the three integral-six modules and the
  clean-redraw `CRRecord` equal those of `compile-2027-01-01b/REPORT.md` (f83b7030…, 4ff3709b…, 20566bd2…, etc.).
- **Client checks (lines 64, 65)**: `CSClean` still imports `CRRecord`, `ISSpace` imports the new name and no
  longer `CRRecord`. Line 65 also catches the one weakness of the substitution: `replace` acts on a substring,
  the count on whole lines, so a line ending in `…import CRRecord` placed earlier would be hit first; line 65
  would then stop the script. No such line exists in `ISSpace.lean` (its line 3 is the only occurrence).
- **Closure (lines 67 to 75)**: from `JointTransferCheck` over non-Mathlib import lines; a module not among the
  staged files stops it (`missing`). Import parsing takes lines starting `import ` with one module each; no file of
  the tree uses another import form (`public import`, `module`, `prelude`, several modules on one line: none).
- **The list of 31 topics against the closure** (closure.out): my closure resolves every import over the whole
  tree (170 topic folders, 559 Lean files, 36 duplicated stems across the tree: the coordinator's count is right).
  Closure: **173 files including the root, 172 without**; its topics are **exactly the 31** (none missing, none
  extra). Stems of the closure duplicated elsewhere in the tree: `CRRecord` (both copies inside), `Offsets`
  (`bin-signs`, `c12-continuity`) and `Transfer` (`bin-signs`, `clt-rate`, `dyadic-tail`, `linear-guard`). For
  the last two only the `bin-signs` copy is in the 31 topics, and it is the one the recorded builds used (the
  six bin-signs modules in the common folder, `compile-2027-01-01b/REPORT.md` line 21; C4.96 imports `Offsets` of
  bin-signs). So the list resolves them as recorded; the script's line 34 cannot see them (they collide with
  topics outside the list), which is correct for staging but means the choice of the list, not a check, decides.
- The PR body's "152 unchanged prerequisites, 21 rebuilt": the modules downstream of either `CRRecord` (inclusive)
  are 17 (clean-redraw side: `CRRecord`, seven `CS*`, eight `UT*`, root) and 5 (continuous-response side:
  `CRRecord`, `ISSpace`, `ISEnergy`, `ISRecord`, root), union 21; 173 − 21 = 152. Consistent.

## `reproduce.sh` as written

Line 5 to 11: `mkdir "$KEEP_BUILD"` or `mktemp -d` (under `$TMPDIR`, else `/tmp`; not a folder given by the
user), with `trap 'rm -rf -- "$out"' EXIT`: the only removal, of its own temporary folder. Line 12: `stage.py`
into `$out/src`, order to `$out/order`. Lines 13 to 16: `cd` to the Mathlib checkout given as argument, require
`git rev-parse HEAD` = fc4f59e5…, `lean --version` containing `version 4.36.0,`. Lines 18 to 23: **under
`GET_CACHE=1` only, `lake exe cache get` for the Mathlib imports of the staged files (network; writes in the
Mathlib checkout)**. Line 24 `lake env printenv LEAN_PATH` (and `lean --version` through elan) may also reach the
network if that checkout lacks its packages or toolchain: a remark, not a defect; the notes presuppose a full
checkout. Lines 25 to 30: `LEAN_PATH="$out:<Mathlib path>"`, each of the 173 modules compiled in order with
`-DwarningAsError=true -o "$out/$name.olean"` (flat; one olean per name). Lines 32 to 43: the negative control
(below). Lines 45 to 46: the reversed root, compiled; only its exit code is required, its output is not compared
with the forward one (the notes say the contributor compared them, not the script: no contradiction). No
file outside `$out` and the Mathlib checkout is written. **`NOTES.md` does not mention the temporary folder, its
removal, or that `GET_CACHE` downloads**; the last is plain from the command shown (slip, minor).

## (b) Does the renaming change anything but the file name?

- `continuous-response/CRRecord.lean` (49 lines): two theorems, `Lumen.ContinuousResponse.radius_gap` and `.high`;
  no `def`, `private`, `instance`, `attribute`, `@[…]`, `macro`, `syntax`, `initialize`; no occurrence of the
  token `CRRecord` except as a file name. `ISSpace`, `ISEnergy`, `ISRecord`: definitions `space`, `energy`,
  `upper` and seven theorems in `Lumen.IntegralSix`; likewise no private declaration, instance or attribute.
  No Lean file of the 31 topics declares anything `private` (my grep).
- In Lean 4 the module name enters a declaration name only through `private` (`_private.<Module>.0.…`) and through
  auxiliary lemmas made by `mkAuxLemma` (`<Module>._auxLemma.n`, used by some tactics). There are no private
  declarations. Auxiliary lemmas, if a tactic of `radius_gap` or `high` produced any, are referenced only inside
  those two proofs; their names occur in no statement, and `#print axioms` follows constants to their axioms,
  which does not depend on the name of an intermediate theorem. Auxiliary names derived from declarations
  (`_proof_n`, `match_n`, `eq_1`, `eq_def`) carry the declaration name, not the module name.
- Hence **no declaration of the nine changes its name, no printed type can change, no axiom set can change**. The
  type of each of the nine is elaborated from its own signature in its own module, whose import environment in the
  staged build equals the recorded one up to the one module name (ISSpace's closure holds only the
  continuous-response `CRRecord` as before; UTRecord's only the clean-redraw one, as before).
- What the joint environment can do that the separate ones could not: (i) fail, if the two closures declared one
  fully qualified name twice (an import error, not a silent change; the compile's exit code decides); (ii) print a
  statement differently if a notation or unexpander of one closure overrode the other's (a printing difference of
  the same term). Neither is a change of statement.

## (c) The one changed line

In the whole tree exactly two files have an `import CRRecord` line: `clean-step/CSClean.lean` (the clean-redraw
module, C4.96 → C4.97) and `integral-six/ISSpace.lean` (the continuous-response one, C4.101). So ISSpace is the
only importer of the continuous-response `CRRecord`, inside the closure and in the tree. The other choice
(renaming the clean-redraw module) also changes exactly one import line (CSClean's), but puts 16 modules of
C4.96/C4.97 and the root downstream of the rename against 4 (the notes' choice); and C4.97's `UTRecord` is
imported by this batch's 338 and 340, the continuous-response module by nothing else. On paper (mutant): if the
clean-redraw copy were staged under the new name with `stage.py` otherwise unchanged, lines 64 and 65 (which name
CSClean and ISSpace) would stop it; edited consistently, the build would be the mirror image, with the negative
control inverted.

## (d) The negative control and the second root

In the staged folder there is one `CRRecord.olean`, the clean-redraw one, and no Mathlib-side module of that
name; `CollisionProbe.lean` (`import CRRecord`, `#check Lumen.Redraw.paired`, `#check
Lumen.ContinuousResponse.high`) must exit non-zero, print ``Unknown identifier `Lumen.ContinuousResponse.high` ``
and have exactly one line containing `error` (so `paired` did resolve: a second failure would make two). What it
shows: in the staged build the old name denotes the clean-redraw module and the continuous-response declarations
are reachable only through the new name. It does not reproduce the original collision (two files of one name on
one path); that is shown by line 34 of `stage.py`. The notes' account ("resolves `paired` and fails at `high`;
requires that specific failure and rejects unexpected errors") matches the text; "rejects unexpected errors" means
"counts lines containing `error`" (a statement text containing that word would also count: none does). The
message matches what Lean 4.36.0 prints: this batch's `logs/JointControl.log` has
``error(lean.unknownIdentifier): Unknown identifier `Lumen.ContinuousResponse.high` `` (the grep string is a
substring of it; one line contains `error`).
Order: in the staged build each name has one olean, first on the path, so nothing depends on the order of the
search path. Import order changes only the order of environment entries; a `#check` of a fully qualified constant
prints its type and `#print axioms` depends on the term: neither can change with the order (up to printing, as in
(b)(ii)). The second root tests exactly that, by exit code. Claim 334's kill rule on search order is met.

## (e) The pins

Lean 4.36.0: our folders are 4.36.0 (611c117b) (`compile-2027-01-01b/REPORT.md` line 7). Mathlib
`fc4f59e577feb1a4956671bc04ac18aaaf8cd842`: the same full hash appears 21 times in our compile reports. Whether
that commit is Mathlib's tag v4.36.0 I did not check (no fetch). Inventory commit 48acfc85: present in the working
copy, the commit that recorded C4.97 to C4.101; no file of the 31 topics changed after it.

## (f) What the record may say

"A build recipe (Lumen, pull request 335, claim 334) that stages the recorded sources of the 31 topics of the
closure of `UTRecord` and `ISRecord` unmodified, except that `continuous-response/CRRecord.lean` is copied byte for
byte under the module name `LumenContinuousResponseRecord` and the one line `import CRRecord` of `ISSpace.lean`
is changed accordingly; under it the recorded statements of C4.95, C4.97, C4.100 and C4.101 (nine printed) are in
one Lean environment, no statement or proof edited; nothing new proved" (given a clean compile and identical
printouts). Nothing in the notes claims more ("No mathematical assertion, threshold or proof is changed"; "No
claim is made about other combinations"). Remark, not a demand: renaming `continuous-response/CRRecord.lean` in
the tree would be the simpler permanent repair: one file name and one import line in recorded files (the hashes
of that module's file name and of `ISSpace.lean` would change; C4.100/C4.101 would need a recompile, nothing of
C4.95 to C4.97 or of this batch's 336/338/340/342 would).

## (g) The rules of claim 334, one by one

1. "Stop if either set of declarations goes missing": both closures are in the staged set; the nine `#check`s
   name both; the compile decides. Met on paper.
2. "any proof or theorem statement needs editing": none is; the one change is an import line. Met.
3. "Lean needs a new axiom": no `axiom` in the check file (rule-5 scan of `JointTransferCheck.lean`: no hit; only
   `#check` and `#print axioms`); the axioms are the compile's to print. Met on paper.
4. "the combined build depends on picking the winning module by search order": it does not (one olean per name,
   first on the path). Met. (`Offsets` and `Transfer` are decided by the topic list, as recorded, see (a).)
5. "Test a clean combined path, verify staged inputs, require a negative control": fresh folder, yes; staged
   inputs verified against the working copy (not against a commit or recorded hashes); negative control present,
   of the kind described in (d). Met, with those limits.

## Mutants on paper (nothing contributed run)

- Import line changed in a second file (e.g. CSClean's too): the read-back verification fails for that file
  (only ISSpace's substitution is reversed), and line 64 fails. Caught by the text.
- The clean-redraw copy renamed instead: see (c); lines 64 and 65 stop the unedited script.
- A third duplicated name inside the 31 topics: line 34 requires the duplicate map to equal the single
  `CRRecord` entry, so the script raises `ValueError` and stops. A duplicate with a topic OUTSIDE the list (as
  `Offsets`, `Transfer`) is not seen and need not be: the staged file is the listed one.
- A staged file differing by one byte: for every file except ISSpace the read-back must equal the source exactly,
  so a difference anywhere is seen; for ISSpace any difference outside the one substitution is seen. Not seen by
  the verification: a misspelled replacement name (it reverses with the same constant), which the compile would
  catch (unknown module); and a working copy that differs from the recorded sources (no hash is checked).

## The nine questions

1. Proved as stated: not applicable (no theorem offered); the recipe is faithful as above.
2. The record's objects: the nine names are the recorded declarations (`Lumen.Redraw.redraw`, `.paired` in
   clean-redraw `CRRecord`; `Lumen.ContinuousResponse.radius_gap`, `.high` in continuous-response `CRRecord`;
   `Lumen.UniformTransfer.bound` in `UTBound`, `.uniform` in `UTRecord`; `Lumen.IntegralSix.six` in `ISSpace`,
   `.prepared`, `.test` in `ISRecord`), fully qualified, so no namespace ambiguity (`bound` also exists as
   `Lumen.ContinuousResponse.bound`, `high`/`paired` elsewhere: irrelevant to qualified names).
3. Hypotheses: not applicable (nothing stated).
4. Constants: not applicable; the counts 173, 31, 152 + 21 re-derived (above).
5. Rules of the claim: (g).
6. Controls: there is no `check.py`; the two controls of `reproduce.sh` are read in (d), not run.
7. Differences from the recorded text: none in any statement; the staged build differs from the recorded builds
   by one module file name and one import line (marked "build only").
8. May state: (f). Must not state: that anything is proved by this pull request, or anything about conjecture 4.
9. Nothing should stop the recording, given a clean compile with identical printouts.

## The compile of this batch, compared (read after the verdicts above were written)

At 18:11 UTC (`date -u`) `compile-2027-01-01c/REPORT.md` did not exist; its logs did. Read then:
- `logs/LumenContinuousResponseRecord.log`: source sha256 f83b7030795d0764… (= the working copy's
  `continuous-response/CRRecord.lean`: a byte copy), exit 0; `logs/ISSpace.log`: staged hash e04e7261… (differs
  from the recorded 4ff3709b…, as the one-line change requires), exit 0.
- `logs/JointTransferCheck.log` (the contributed file): exit 0, nine statements, nine axiom lines each exactly
  `[propext, Classical.choice, Quot.sound]`. `logs/JointReverse.log`: exit 0; its body (after the three header
  lines) is identical to the forward log (my `diff`). So import order changed nothing, as argued in (d).
- `logs/JointControl.log`: `CRRecord resolved from: sep264/build/CRRecord.olean`; `paired` printed; one error,
  unknown identifier `Lumen.ContinuousResponse.high`; exit 1. As in (d).
- `logs/JointCompare.log` (the compile's @-form printouts): I compared each of the nine statements with its
  axiom line, text for text, against `compile-2027-01-01/logs/Check320.log` (redraw, paired) and
  `compile-2027-01-01b/logs/Check324.log`, `Check330.log`, `Check332.log`: **identical for all nine**. The same log
  reports `declarations whose name contains LumenContinuousResponseRecord: 0`: no private or auxiliary name
  carries the module name, which agrees with (b); `LumenContinuousResponseRecord` resolved from the joint folder,
  `CRRecord` and `UTRecord` from `sep264/build`.
My reading and the compile's logs agree at every point I could compare; the report's count of the closure (its
item (7)) I could not compare, it not being written yet.

## Slips

- Notes: the temporary folder, its removal, and the download under `GET_CACHE` unmentioned (minor); "verifies
  that undoing this substitution recovers the original bytes" is a read-back of its own write, not a check against
  the named commit (wording, not an error).
- Assignment: "the 31 topics" and "173 modules" are right, if 173 counts the root; the coordinator's "36
  duplicated names" is right; `Lumen.UniformTransfer.bound` lives in `UTBound`, not `UTRecord` (imported through
  it; no consequence).
