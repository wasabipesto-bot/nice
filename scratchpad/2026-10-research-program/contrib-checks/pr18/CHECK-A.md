# PR 18 (`contrib/lumen/c5-interior`) — check by referee A

**STATE OF THIS FILE: IN PROGRESS** (written progressively; started 2026-12-15 03:10 UTC; the verdict line below
is filled in last — until then nothing here is a verdict).

Working files: `contrib-checks/pr18/A/` (`FIRST.md` = the statement and plan of attack, written before reading
the proof).

## Verdict

(pending)

## Progress log

- 03:10 UTC `FIRST.md` written (statement only).
- 03:13 UTC read in full: the contribution (`PROOF.md`, `NOTES.md`, `Interior.lean`, `check.py`,
  `reproduce.sh`; nothing run) and V2 `PROOF.md` (all sections).

## First structural finding (by hand, before any computation)

The new design keeps V2's residue-0 coordinates and only exchanges which vector is uniform on the non-zero
residues:

- old (V2 Def. 5.2): (A_*)_0 = Q/(2(1 − t_1)) = 10Q/17, (A_*)_c = (1 − (A_*)_0)/(p − 1) for c ≠ 0, and A′ :=
  (Ā − (1 − s)A_*)/s with s := z − t_1;
- new: (A_*)_0 = X = 10Q/17 (**the same number**), A′_0 = Y = (Q − (1 − s)X)/s (**the same number** as the old
  A′_0), A′_c := (1 − Y)/(p − 1) for c ≠ 0, and A_* := (Ā − sA′)/(1 − s).

So Q, Ā, X = (A_*)_0, A′_0, ε, w, the offsets, the box, hence **ι = (1 + 3/(A_*)_0)/ε, η, ρ are literally the
same numbers as in V2**; only the p − 1 non-zero coordinates of A_* and of A′ differ.
