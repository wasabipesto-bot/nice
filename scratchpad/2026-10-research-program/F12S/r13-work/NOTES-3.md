# Round 13, builder 3: notes (newest leg first)

Legs R1, R2, R3, N1, N2, S3a, S4 of `F12S/DESIGN-ROUND13.md`. Part of `F12S/conj12s/`, a Lean check of the
assembly of a written proof from named hypotheses, not a Lean proof of conjecture 12.

Hold file on eventeo: `~/research/keep-up.f12s-r13-b3` (created 17:26 UTC).

## `set_option` lines

None.

## State (17:44 UTC)

All seven legs DONE: R1, R2, R3, N1, N2, S3a, S4. No primed or changed statement; no statement found false.
Every module and check file compiled with exit 0 and an empty log (the check files' logs hold only their
`#print axioms` lines). The 14 sources have equal sha256 on ivory (`r13-work/src/`) and eventeo
(`~/research/f12s-r6/src/`), checked at 17:44 UTC. No module of mine imports `R13Layer`, `R13Final`, `R13Skel` or
`R13DevT`, and none declares anything in `F12S.R13D` (all were written against DONE suppliers from the start).
For builder 4 (F): the modules are `R13R1Int`, `R13R2Three`, `R13R3Two`, `R13N1Rows`, `R13N2Nec`, `R13S3Root`,
`R13S4Loops`; `R13N2Nec` imports `R13R3Two`, which imports `R13R2Three`, which imports `R13R1Int`.

Nothing of mine runs on eventeo or ivory; the hold file `~/research/keep-up.f12s-r13-b3` was removed at
17:44 UTC.

## Slips

- The source files and check files were generated on ivory by short `python3` text-templating scripts (each
  well under a second: string substitution of the frozen statement text), run without the `nice`/`ionice`/
  `ulimit`/`timeout` wrapper of `TOOLS/IVORY-RULES.md` and without a load reading first.
- For the final hash comparison two temporary hash lists were written in `F12S/r13-work/` (not under `/tmp`)
  and removed within the same minute; they were not among the files the brief lets me write.
- Six compiles failed and were repaired (named in each leg below); each compile was one `compile.sh` call in
  its own ssh call, all under 13 s.

## N2 `nec_even`: DONE

- `src/R13N2Nec.lean`, 97 lines (imports `R13R3Two`, `R13Defs`): the body of `R13Skel`'s first example with
  its six scalar conditions proved in place (`omega` with `n2_E` = round 12's `f1_E` and `m ≥ 9·2^21`, resp.
  `9·2^27` for `i ≥ 27`; `nlinarith` for the size of R2). Compile exit 0, 9.1 s (17:43 UTC), first attempt.
- Check file `src/R13CheckN2.lean`: exit 0, 4.4 s; axioms `propext`, `Classical.choice`, `Quot.sound`.
- sha256 `R13N2Nec.lean` `3bafab430735b709`, `R13CheckN2.lean` `700181e10707cf1b`.

## R3 `two_centres`: DONE

- `src/R13R3Two.lean`, 136 lines (imports `R13R2Three`). `d = 9`, `D = 1`, centres `z`, `z + 2P` from
  `r1_centre`; R2's `r2_pair` at both; `r3_core`: the two left remainders differ by less than `|c|`,
  `c = b·18t/m²`; `r3_sec`: `4·b/m·(F(k + J) − F(k)) = bZ(2k + J − 1) + 2Z + 2Z/m`, `J = m/18`. Then `O` odd,
  `H′ = −(O + 2Z)`, `t′ = 2Z + m(O + 2Z) = 4m(u₂ − u₀)`, and `m|t′| = 4m²|u₂ − u₀| < 4m²|c| = 72b|t|`.
  Compile exit 0, 12.9 s (17:41 UTC; the first attempt failed on one `rw [abs_mul]`).
- Check file `src/R13CheckR3.lean`: exit 0, 4.4 s; axioms `propext`, `Classical.choice`, `Quot.sound`.
- sha256 `R13R3Two.lean` `c3cb0bbd0c822893`, `R13CheckR3.lean` `a81c2a4286112f61`.

## R2 `three_centres`: DONE

- `src/R13R2Three.lean`, 182 lines (imports `R13R1Int`). `D = 9`, `m = 36d·2^k` (`r1_pow13`), `k ≥ 2` from
  `i ≥ 21`; centres `z`, `z + P`, `z + 2P` (`P = 2^k`) from `r1_centre`; `r2_pair` (general `d`, `D`): no
  collision of `z ± qD` gives `u + c ∉ [0, 1)` (round 12's `r1_diff`, `r1_keep`); `r2_sec`: the second difference
  times `9b/m` is `9b·dZP²/m = bZ·2^(k−2)`; so `9(u₀ − 2u₁ + u₂)` is the integer
  `W = bZ2^(k−2) − 9(…)`, nonzero because `3 ∤ b`, `3 ∤ Z`, `3 ∤ 2`; `r2_core`: three remainders that each
  leave `[0, 1)` under `c` with `18|c| < 1` (from `hsize`) give `|W| < 1`. Compile exit 0, 10.6 s (17:38 UTC;
  two failed attempts: a lemma name, an elaboration of `r1_pow13`'s implicit `d`).
- Check file `src/R13CheckR2.lean`: exit 0, 4.4 s; axioms `propext`, `Classical.choice`, `Quot.sound`.
- sha256 `R13R2Three.lean` `2600927fd9281bc4`, `R13CheckR2.lean` `4d804b280929b55c`.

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
