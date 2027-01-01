# PR 335, referee B: FIRST (written 18:05 UTC on 2027-01-01, before reading NOTES.md, stage.py, reproduce.sh)

Inputs: the working copy `contrib/lumen/` at `542265c9` (its `contrib/lumen` identical to `7e057388`: `git diff
--stat` is empty there), the claim (issue 334), and the assignment. Nothing contributed has been read or run yet.

## The claim in my words
A build recipe, no theorem: put the recorded declarations of the C4.97 chain (`UTRecord`) and the C4.100/C4.101
chain (`ISRecord`) into one Lean environment. Kill rules of issue 334: stop if either set of declarations is
missing; if any proof or statement needs editing; if Lean needs a new axiom; if the joint build depends on which
of two same-named modules wins by search order. Required: a clean combined path, verified staged inputs, a
negative control for the original collision.

## My program
`closure.py` (standard library, reads `.lean` file names and their header `import` lines only). Model: each topic
folder is built by itself, so `import X` in topic T means `T/X.lean` if it exists, otherwise the unique topic that
has `X.lean`; with two or more candidates it is AMBIGUOUS. Mathlib/Std/Lean names are external.
Outputs: `closure-followall.txt` (every candidate of an ambiguous import followed), `closure-intended.txt` (the
three ambiguous imports fixed as the record's entries name them), `combos.txt` (all eight choices).

## Results
- Tree: 559 Lean files in 165 topic folders; **36 module names occur in more than one folder** (list in
  `closure-followall.txt`; agrees with the coordinator's 36).
- A root importing `UTRecord` and `ISRecord` meets exactly **three ambiguous import lines**:
  `clean-step/CSClean.lean` line 1 `import CRRecord` (clean-redraw or continuous-response), the same file line 2
  `import Offsets` (**bin-signs or c12-continuity**), and `integral-six/ISSpace.lean` line 3 `import CRRecord`.
- Resolved as the record has them (CSClean: `CRRecord` of clean-redraw (C4.96 on C4.95), `Offsets` of bin-signs
  (C4.46); ISSpace: `CRRecord` of continuous-response (C4.101 on C4.100)): **closure = 172 modules in 31 topics**,
  15 distinct external imports, cycle-free (a topological order exists for all 172). Topics: bin-signs,
  boundary-strips, clean-redraw, clean-step, continuous-response, continuous-time, digit-centering, dyadic-energy,
  far-intervals, fejer, finite-saving, finite-smoothing, first-derivative, high-lags, integral-mean, integral-six,
  near-vertex, paired-replacement, parent-cancellation, polynomial-tests, product-smoothing, sample-shift,
  sampled-diagonal, second-derivative, shell-energy, smoother-spectrum, stable-endpoint, translated-test,
  translation-square, uniform-transfer, vertex-shell.
- So I expect the notes' 173 to be 172 plus one (the root file itself, or a counting convention): to be checked.
  The 31 topics hold **178** Lean files in all (bin-signs 10 of which 6 in the closure, first-derivative 7/6,
  stable-endpoint 6/5); a recipe that copies "every Lean file of 31 topics" copies 6 files outside the closure.
- **Names twice inside the closure: one, `CRRecord`** (clean-redraw, continuous-response). Among all 178 files
  of the 31 topics also only `CRRecord`. If all candidates are followed, `Offsets` appears twice as well (and
  c12-continuity becomes a 32nd topic, 173 modules): `Offsets` is a second ambiguous name on the path, harmless
  only because a per-topic or staged build never sees `c12-continuity/Offsets.lean` (it imports Mathlib only).
  `Transfer` (4 folders) enters only as `bin-signs/Transfer` (local to bin-signs/Offsets): once.
- Importers of a `CRRecord` in the whole tree: exactly two files, `clean-step/CSClean.lean` (means clean-redraw)
  and `integral-six/ISSpace.lean` (means continuous-response). Both in the closure.
- Other choices (`combos.txt`): ISSpace on clean-redraw gives 167 modules (continuous-response absent: the C4.100
  chain would be missing, a kill rule); CSClean on continuous-response gives 158 or 172 modules with the wrong
  C4.96 chain. Only the intended choice gives both sets.

## Smallest faithful repair (my expectation)
Rename one of the two `CRRecord` files and change the one import line that means it. Either choice is ONE line:
renaming continuous-response's file changes `ISSpace.lean` line 3; renaming clean-redraw's file changes
`CSClean.lean` line 1. Renaming the continuous-response one touches only the C4.100/C4.101 chain (integral-six is
its sole importer); renaming the clean-redraw one would touch the chain under C4.96/C4.97 and every later closure
built on it (`sep264/` in the compiles). So the contributed choice (rename continuous-response's) is the one I
would make. Faithfulness requires: the renamed file byte-identical, no `private`/auxiliary name that embeds the
module name reaching a printed statement, and ISSpace differing in that one line only.

## Where I expect a recipe like this to be weakest
The count (172 vs 173); an unchecked second ambiguous name (`Offsets`) if the recipe stages by search path rather
than by explicit list; whether its "only duplicate" check runs over the closure or over all files of the 31
topics; whether the reversibility check compares bytes of the whole file; whether the negative control depends on
search order (it must, in the unstaged tree, and that is its point).
