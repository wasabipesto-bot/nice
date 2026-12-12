# What was done with `CONSISTENCY.md` (recorder, 2026-12-12 08:28 UTC)

Line numbers are those of the sources after the edits (`PUBLIC/README.md` = README, `DAN12/FOR-DAN.md` = FOR-DAN,
`PUBLIC/DEAD-ENDS.md` = DEAD-ENDS, `EXPERIMENTS.md` = EXP). `python3 PUBLIC/publish.py` (no `--push`): lint clean.

## WRONG
- W1: applied with a different wording (FOR-DAN:50). Checked against EXP C8.1 and CUBE.1: the auditor's "cubes complete the last repeat at 0.975 of the fair rate (model 0.995)" misreads CUBE.1 (0.975 is hits per one-repeat near miss, against the model's 0.995), so the cell now says that; base 30 is stated as "0.895 ± 0.031 of the fair-label rate, 2.1σ below the edge model's 0.960".
- W2: applied (FOR-DAN:54), with a link to `DEAD-ENDS.md`.
- W3: applied with a different wording (README:104): "no power of two below these is reached by stage 3 at any k; the stage's limits as k → ∞ are 2^27.045, 2^165.366, 2^847.079 (not attained), bases between a limit and the next power of two are covered by the per-stage theorems with a suitable k but no threshold there is discharged in Lean, and bases below the limits need a different argument" (the director's instruction: "no power of two below").
- W4: applied (README:66; FOR-DAN:516, 517).
- W5: applied with a different wording (README:45; DEAD-ENDS:129): added "every b ≥ 16" from `PUSH24/III/NOTES.md` W1, and the label "proved in the notes, not independently checked"; README row 3 label now "open; judged (out of reach); the weaker statement proved in the notes only".

## STALE
- S1: applied (DEAD-ENDS:97).
- S2: applied with a different wording (DEAD-ENDS:172): "that route reaches no power of two below these at any k (its limits are 2^27.045, 2^165.366, 2^847.079)", for the same reason as W3.
- S3: applied (DEAD-ENDS:67).
- S4: applied (README:95).
- S5: applied (FOR-DAN:935).
- S6: applied (FOR-DAN:580, 627).
- S7: applied (FOR-DAN:608).
- S8: applied (README:128 new `PUSH24/XII2/` row; README:131 `PUSH24/TH/` appended to the `PUSH24/T/` row together with `AUDIT-HEADLINE.md`; README:136 round-2 consultation).
- S9: applied, all six (EXP:182, 219, 245, 471, 319, 116); the LOW.2 one is worded "(closed by LOW.3: …)" inside the sentence.

## MISSING QUALIFIER
- M1: applied (README:54 label; FOR-DAN:51 last cell), merged with the new label (I4).
- M2: applied (README:62; FOR-DAN:573).
- M3: applied (README:48).
- M4: applied (FOR-DAN:120; README:48, 52). Not applied in the Claude doc's conj6 paragraph, whose wording differs.
- M5: applied (README:47).

## INCONSISTENT
- I1: applied (FOR-DAN:905; README:46). Checked: `CUBE/conj4_accounting.txt` at b = 100 gives min over t of max(lists, survivors) = 10^28.9 (t = 5) against Z = 10^32.3; the table's ideal column 10^30.9 against Z per solution 10^33.5; the "today's join" column exceeds Z. The auditor is right.
- I2: applied (FOR-DAN:120 2,756; FOR-DAN:269 2,671; FOR-DAN:521 about 5,060 = `wc -l` 5,059). The conj10 audit's "2,670" is left (audit file).
- I3: applied (FOR-DAN:735); checked `C1/model/pred_v3_b32.txt` (1594.03). `C1/SKETCH.md` not edited (working file).
- I4: applied: new label row "written proof, checked once" (README:25), used in README:47 (row 5), 54 (row 12), 70 (CLT; the paper proof behind `edge`); FOR-DAN:24–26 (head), 51–52 (rows 12, 5), 238, 779, 806 (CLT, Theorem M, Theorem M2), 836 (conjecture 5). Not applied to the step to every base of the digit-sum theorem (FINDINGS:582): that theorem is now in Lean, and the sentence already says "read by one independent agent".
- I5: applied: labels "measured" and "judged" added (README:26, 27); row labels changed (README:43, 46, 48, 53); side-results sentence (README:58).

## REFERENCE
- R1: applied: the 2026-11-17 entry renamed BX.2a (EXP:3705; DEAD-ENDS:22; `publish.py` EXPERIMENT_IDS).
- R2: applied (FOR-DAN:971).
- R3: applied (README:164, 166).
- R4: applied (README:133 `REP/`, `L8/`; README:125 `check6/`).
- R5: applied as a `publish.py` rule (the working file `CUBE/README.md` is not edited): the parenthesis becomes `(see FINDINGS.md, "Conjecture 4 …")`. The older dangling path in EXP CUBE.0 is left, as instructed.

## STYLE
- H1: not changed (the director's decision: the machine names of the glossary stay).
- H2: applied in part: EXP:685 ("in a run directory there"); `CUBE/README.md` by a `publish.py` rule ("a run directory on the M4"). The audits' `eventeo:~/research/leanc/…` paths are left: audit files are not edited, and the glossary names the machine.
- H3: applied (EXP:440, 503, 583, 649, 677, 679, 5588, 436, 464).
- H4: not changed (the director's decision: the line naming the AI system stays; the outside model's product name is left as it stands throughout, so no partial change).
- H5: applied (DEAD-ENDS:41).
- H6: applied (FOR-DAN:40).
- H7: applied (EXP:418).
- H8: applied (FOR-DAN:273).

Counts: 35 findings acted on (W1, W3, W5, S2 with a different wording; H2 in part), 2 not changed (H1, H4).
