# BLUEPRINT-F6X notes (designer's log; newest state first)

## Where I am

- 2026-12-15 14:13 UTC (second designer): **the blueprint is written: `F6X/BLUEPRINT-F6X.md`.** State:
  - Scratch package `eventeo:~/research/leanc/scratch-6x/` = `F6X/scratch-6x-snapshot/` (modules `Defs`, `Rows`,
    `Phase`, `Count`, `Cert`, `Main`; `Check.lean`; `probe/`; `run.sh`), logs `F6X/scratch-6x-logs/` (`final.log`:
    every module exit 0; `check.log`: axioms; `replay-cert.log`: leanchecker). 65 statements, 54 proved, 11 `sorry`
    (5 in `Rows`, 6 in `Phase`). The target `F6X.conj6_constructive_29` is proved from them; the six certificates
    `cert_29 … cert_35` are proved by the kernel (no `sorry`, axioms `[propext, Classical.choice, Quot.sound]`).
  - Tests: `f6x_check2.py` E, F, G (ivory), H, I (eventeo; outputs `f6x_check2.*.out`), `f6x_brute.c` (eventeo;
    `brute.out`, `brute2.out`, `brute3.out`; the third run finished and was copied by 14:22 UTC: eleven
    `COUNT OK`, 0 carries in T0 and T00 at every index, k = 22 … 35). `probe/RowsModel.lean` (compiled) has model
    proofs of four of the five `Rows` statements; `probe/PhaseModel.lean` (compiled, in the snapshot by 14:25 UTC)
    has models of `ph_T00` (the riskiest statement) and `lowT1_le`; the skeleton keeps its eleven `sorry`s.
  - 14:22 UTC: final rebuild done after a comment change in `gen_cert.py` (`final.log`, all exit 0; snapshot and
    eventeo sources identical: `scratch-6x-snapshot.sha256` = `scratch-6x-eventeo.sha256`).
  - The first designer's `Probe.lean` is gone from the scratch package (its content is `Cert.lean` now).
  - Left on eventeo (small, mine): `~/research/f6x/` (test scripts, parameter files, three binaries, outputs).
  - 14:26 UTC: checked with `ps` on both machines: nothing of mine is running on ivory or eventeo.
  - To continue from here: nothing is open in the design. Next step is the director's: one proving leg (R ∥ P),
    then assembly and audit (blueprint §10).

- 2026-12-15 13:59 UTC (second designer): **the skeleton compiles and the six certificates are proved by the
  kernel.** Scratch package `eventeo:~/research/leanc/scratch-6x/` = `F6X/scratch-6x-snapshot/` (modules `Defs`,
  `Rows`, `Phase`, `Count`, `Cert`, `Main`; `./run.sh <log> build F6X`, exit 0). The target
  `F6X.conj6_constructive_29` is derived in Lean from 11 statements with `sorry` (5 in `Rows`, 6 in `Phase`);
  `cert_29 … cert_35 : Cert k` have no `sorry` (`decide +kernel`; whole module 21 s wall; heaviest single
  evaluation `3 * 2^31 ≤ 4 * boundX 31` about 3 s). Route A is unchanged; the only change against the 03:24
  note: the count uses F6A's `card_IT1` (loss 3·Lam) instead of the exact |IT1|, so `boundX` is A − 3·Lam where
  the cuts are active (margins still positive at all six: smallest 4·boundX − 3b = 9,599,900 at k = 29).
  Tests so far: `f6x_check2.py` parts E, F, G (ivory, 0 failures), H at k = 18, 19, 22, 23 (eventeo, 0 collisions).
  Running: part I (true digits, k = 18, 19, 22, 23) on eventeo, PID 1107947/1108014, output `~/research/f6x/F6X/I.out`.
  Next: C brute force (`f6x_brute.c`) at k = 22 … 35; then the blueprint text; then the PLAN line.
  If I stop here: everything needed is in `scratch-6x-snapshot/` and `f6x_check2.py`; write BLUEPRINT-F6X.md from
  the statements there (sketches: each `sorry` is a copy of a proved lemma of `F6A/conj6a/F6A/Count.lean` with
  the row class changed; see the comments in `Phase.lean`).


- 2026-12-15 03:24 UTC: **kill tests done** (`F6X/f6x_check.py` -> `F6X/f6x_check.out`). Route chosen: **A** =
  conj6a unchanged + two new digit families on F6A's own rows (`T00`: third 0, rows = 0 mod 4, phase strictly
  between `bT1hi` and `bS0lo`; `T23`: third 2, rows = 3 mod 4, phase strictly between `bS1hi + p` and
  `lowT1 1 + p`) + exact per-k evaluation by the kernel. Exact sizes: 0.75508 b (29), 0.78140 (30), 0.79255 (31),
  0.75604 (33), 0.78132 (34), 0.79501 (35): all six above 3b/4. No new digit theory (F6A's `dig_T0`, `dig_T2`
  hold on every row of `rowsC`). Next: scratch package on eventeo (`~/research/leanc/scratch-6x/`), statements,
  kernel feasibility of the per-k evaluation, then the blueprint.
- Nothing of mine is running anywhere.

## Log

- 03:11 UTC start. Read C6A/PROOF.md, F6A blueprint + conj6a sources, F6R assessment.
- 03:20 UTC kill-test script written; reproduces L(29) = 409,549,527 = 0.762845 b exactly (the written lane
  bound, 523 extent pairs) and the F6A numbers 0.75062 (35), 0.73450 (34), 0.70279 (33).
  `Side k`, `Big k`, `HeadOK k` of F6A hold at all six exponents.
