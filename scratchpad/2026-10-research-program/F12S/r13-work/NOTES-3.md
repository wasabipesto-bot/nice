# Round 13, builder 3: notes (newest leg first)

Legs R1, R2, R3, N1, N2, S3a, S4 of `F12S/DESIGN-ROUND13.md`. Part of `F12S/conj12s/`, a Lean check of the
assembly of a written proof from named hypotheses, not a Lean proof of conjecture 12.

Hold file on eventeo: `~/research/keep-up.f12s-r13-b3` (created 17:26 UTC).

## `set_option` lines

None.

## S4 `chkT_sound`, `chkJ_sound`, `chkU_sound`: DONE

- `src/R13S4Loops.lean`, 61 lines (imports `R13S0Eq`, builder 4's S0, DONE in `NOTES-4.md` at 17:28, sha256
  `01cc47e64d3eacbf` on both machines; and `Mathlib.Data.Nat.Notation` for `ℕ`). Induction on the fuel with
  `s0_chkT_succ`, `s0_chkJ_succ`, `s0_chkU_succ`; `s4_cond` turns `cond (Nat.beq h 3)` into `if h = 3`.
  Compile exit 0, 0.8 s (17:31 UTC; the first attempt failed: `ℕ` needs the notation import).
- Check file `src/R13CheckS4.lean`: exit 0, 0.7 s; axioms `propext`, `Quot.sound` for all three.
- sha256 equal on ivory and eventeo: `R13S4Loops.lean` `c260814dcdd1d7c2`, `R13CheckS4.lean` `888dffdd90f5354a`.

## N1 `end_rows13`, `end_tested13`: DONE

- `src/R13N1Rows.lean`, 114 lines (imports `R12F1Rows`, `R13Defs`): round 12's proofs with `n1_mbig`
  (`9·2^21 ≤ m`) in the place of `f1_mbig`; the new field `gx` is `n1_gx` (gcd computed in the three rows).
  Compile exit 0, 5.7 s (17:30 UTC; the first attempt failed on two lemma names).
- Check file `src/R13CheckN1.lean`: exit 0, 4.5 s; axioms `propext`, `Classical.choice`, `Quot.sound` for both.
- sha256 equal on ivory and eventeo: `R13N1Rows.lean` `9214e9fceda5d7ad`, `R13CheckN1.lean` `2c959e81cc7b4029`.

## S3a `cube_root_unique`: DONE

- `src/R13S3Root.lean`, 37 lines (imports `Mathlib.Data.Nat.ModEq`, `Mathlib.RingTheory.Coprime.Lemmas`,
  `Mathlib.Tactic.Ring`); compile exit 0, 1.7 s (17:28 UTC; the first attempt failed on a missing import).
- Check file `src/R13CheckS3a.lean` (frozen type in an `example`): exit 0, 1.4 s; axioms `propext`,
  `Classical.choice`, `Quot.sound`.
- sha256 equal on ivory and eventeo: `R13S3Root.lean` `a09ff6f1d4bc9f1f`, `R13CheckS3a.lean` `58182aeb86158c78`.

## R1 `refl_int13`: DONE

- `src/R13R1Int.lean`, 153 lines (imports `R12R1Int`): round 12's proof of `refl_int` copied, with `r1_pow13`
  (`m = 4·d·D·2^k` under `5 ≤ i`) in the place of `r1_pow`. Compile exit 0, 11.6 s (17:27 UTC).
- Check file `src/R13CheckR1.lean`: exit 0, 4.5 s; axioms `propext`, `Classical.choice`, `Quot.sound`.
- sha256 equal on ivory and eventeo: `R13R1Int.lean` `65b3b832a82c9eac`, `R13CheckR1.lean` `01d32deed0be1e3c`.
