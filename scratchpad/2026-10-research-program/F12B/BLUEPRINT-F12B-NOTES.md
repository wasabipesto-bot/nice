# BLUEPRINT-F12B: designer's notes (2026-12-14, 21:43–23:03 UTC)

What was tried, in order; the blueprint is `BLUEPRINT-F12B.md`.

1. Read: the contribution (`PROOF.md`, `NOTES.md`, `Chain.lean`, `Lift.lean`), CHECK-A/B/C, `LEAN610/BRIEF-BLUEPRINT.md`,
   `F12/BLUEPRINT-F12.md` (all sections and Appendix C), `F5/ERRATA.md`, the sources and notes of `F12/conj12p`.
   `F6A/BLUEPRINT-F6A.md` was not opened (the F12 model was enough for the form).
2. Re-derived the whole argument with own constants before writing any Lean (zero phase ⇒ m | X; Frequency lemma with
   thresholds A², A³; linear estimate by two bin coefficients; scale T = Λ⁴; ledger). Nothing of the written proof
   failed in the process.
3. Scratch package `eventeo:~/research/leanc/scratch-12b` (path dependency on `../conj12p`; packages linked as in
   `conj5f`). Builds b01–b08, one Lean process at a time, each module 20–27 s. Two failures, both instructive:
   - b03/b05: `Main` failed in the kernel on `10 ^ (10 ^ 9)` (`omega` evaluated the power; `Nat.one_le_pow` applied to
     the literal). Fixed by `Big b` and lemmas for a variable exponent (blueprint §3, Appendix A.1).
   - a ledger slip of mine (|C| ≤ T^2009 written where the script computes T^2010): the Lean statement
     `long_common` now has the safe exponent 4550.
4. `blueprint_check.py` on eventeo (30 s): 45 groups, 0 failures, first run. Output `blueprint_check.out`.
5. Compositions proved in Lean to check interfaces: `Main` (bridge, case split), `force_relation` (from `forcing`
   and `freq_lemma`; compiled at the first attempt), `tworun_len`, `big_of_numeral`. Not attempted: `lift_fine`,
   `lift_coarse` from `freq_lemma` (their exponent arithmetic is in the ledger test instead).
6. The contributor's revised text (PR 9) arrived at 22:55 and was compared with the original and the reports
   (blueprint §0.4): no disagreement.

Harness note: one foreground build exceeded the tool's two-minute limit and was moved to the background by the
harness, which wrote its output under the session's task directory in `/tmp`; later builds were run with a
ten-minute limit and stayed in the foreground. Nothing was written under `/tmp` or `/dev/shm` by any command of
mine.
