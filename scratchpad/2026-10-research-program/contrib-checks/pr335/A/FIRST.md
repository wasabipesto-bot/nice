# pr335, referee A: first notes (written before verdicts; 2027-01-01, after reading the four contributed files once)

## What the recipe must do to be faithful

Claim 334 is a build recipe, no mathematics. It is faithful if and only if:

1. Every staged module is byte-identical to the working-copy file of the recorded topic, except
   (i) `continuous-response/CRRecord.lean` staged under the module name `LumenContinuousResponseRecord`
   (bytes unchanged), and (ii) `integral-six/ISSpace.lean` with exactly one line changed,
   `import CRRecord` -> `import LumenContinuousResponseRecord`.
2. Every other module name of the closure of `JointTransferCheck` resolves to the SAME file as in the
   recorded standalone builds of C4.95/C4.97 (sep264) and C4.100/C4.101 (sep330): no other duplicated name
   inside the closure, and the 31-topic list picks the recorded file for each name.
3. The rename changes no declaration name, statement or axiom set of the nine printed results.
4. The scripts do nothing beyond copying, checking, compiling and printing.

## What would refute it

- A second module name duplicated inside the closure (then one of the two builds resolves differently).
- A file of the closure staged from a topic other than the one the recorded build used.
- A private / auxiliary / instance declaration of the renamed module whose NAME enters a printed type or
  is referenced by name from another file (then the rename could change what elaborates).
- Two closures declaring one fully qualified name (the joint import would then fail, not silently differ).
- Notations or unexpanders of one closure that change the PRINTED text of a statement of the other
  (a printing difference only; the statement would be the same term).
- Script side effects: writes outside its output folder, network, removal of anything not its own.

## Expected weak points

- `stage.py`'s verification reads back the file it just wrote: it checks the write, not the recipe.
  Whether it sees a one-byte difference depends on where the difference enters.
- `replace(old, new, 1)` acts on a substring; the count check acts on whole lines.
- The script's duplicate check is over all files of the 31 topics, not over the closure.
- `reproduce.sh` uses `mktemp -d` (outside any given folder), `trap rm -rf` of it, and
  `lake exe cache get` (network) under `GET_CACHE=1`; it compiles the reversed root but does not compare
  its output with the forward one.
- The negative control's count `grep -c 'error'` counts lines containing the string anywhere.
- Pins: Lean 4.36.0 and the Mathlib commit; inventory commit `48acfc85` vs the batch head `7e057388`.

## Own checks planned (over file names and import lines only; nothing contributed is run)

- closure of `JointTransferCheck` from import lines of the working copy, with the rename applied;
  its size (notes: 173); its topics against the 31; duplicated stems inside it and across the tree.
- which files import each `CRRecord`; the cost of renaming the clean-redraw one instead.
- mutants on paper: a second changed import line, the other copy renamed, a third duplicate, a one-byte
  difference.
