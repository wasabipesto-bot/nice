# Clerk note 121 (director, 2026-12-24): round 13 of the Lean package is audited as a stand-alone theorem: entry F12S.20

One round, one entry. Sources (the authority; my lines below are a guide, follow the sources where they differ):
`F12S/r13-work/AUDIT-R13.md` (both phases; phase 2 final, section "# Phase 2"), the builders' notes
`F12S/r13-work/NOTES-1.md` … `NOTES-4.md`, the plan entries of today on round 13.

## 1. `EXPERIMENTS.md`: new entry F12S.20 (newest first, in the form of F12S.17 and F12S.18)

- **What is proved in Lean:** the stand-alone theorem `F12S.R13.c12_40_R13 : Field40`: no nice two-run number in
  base 9·2^i + 1 for 21 ≤ i ≤ 57. `Field40` is term-equal to the field `c12_40` of `Remaining11` and of
  `Remaining18` in the integrated tree. Axioms exactly `propext`, `Classical.choice`, `Quot.sound`.
- **Verdict of the independent audit (phase 2): VERIFIED WITH RESERVATIONS.** Rebuild from empty in the auditor's
  own tree; 169 kernel runs, all exit 0 (the report has the times, the longest run and the peak memory: copy them
  from it); the proof modules in two phases, all exit 0; the second kernel on the whole closure, final line
  verbatim "Checked 67990 declarations with no errors" (exit 0; duration and peak from the report). No defect
  found.
- **Reservations, in the auditor's words, shortened:** R1: two checker-soundness statements (`chkT_sound`,
  `chkU_sound`) are definitionally but not syntactically the frozen ones (the power instance in `2 ^ i`: core
  Lean's against the library's); every use is checked by both kernels; **the director's decision: no repair, it
  stands as a reservation.** R2: proof bodies read in full only for the modules the report names; rounds 8, 10,
  11, 12 taken from their audited trees, not rebuilt. Also from the report: of the 40 frozen statements, how many
  are exactly term-equal and the binder-name difference in `nest_sum`.
- **Not covered:** the auditor's own list (copy it).
- **State:** NOT integrated. The package's integrated, audited tree is still INT12: `conj12_of_remaining18`, 13
  hypotheses. **The director's decision:** round 13 is integrated together with the next round, in one
  integration with one integration audit (as rounds 11 and 12 were); until then the published package stays
  pinned at the INT12 snapshot and the count stays 13. After the integration 12 hypotheses will remain.
- Every sentence that names the package says it is a Lean check of the assembly from hypotheses and **not a Lean
  proof of conjecture 12**.
- One sentence, and no more, on what comes next: a design for the first half of `c12_41` (bases 3·2^i + 1,
  23 ≤ i ≤ 57) exists and is not yet audited; nothing of it is claimed. (The audit report's last section
  mentions files of a later round in the shared build folder: that sentence stays as the auditor wrote it.)

## 2. The public copy

- Lift `F12S/r13-work/AUDIT-R13.md` by name, as `AUDIT-R6.md` … `AUDIT-R12.md` were lifted (the guard prefix
  `F12S/r1` keeps the rest of `r13-work/` out: the sources become public only with the integration, inside the
  package). Nothing else of round 13 is copied: not `DESIGN-ROUND13.md`, not `sketch/`, not `audit19-work/`.
  Nothing of round 14 or 15 (`DESIGN-ROUND14.md`, `design14-work/`, `r14-work/`, `audit2*-work/`).
- `PUBLIC/README.md`, row 12 and the section of conjecture 12: the current state in one or two sentences (the
  integrated tree INT12 with 13 hypotheses; six hypotheses proved and one derived inside it; in addition
  `c12_40` proved as a stand-alone audited theorem for 21 ≤ i ≤ 57, not yet integrated). Rewrite so that the
  whole section is true now; no "new:" notes. The table stays 12 lines. `OPEN.md` / the package README of the
  pinned snapshot are NOT changed (the pin does not move).
- Lint the lifted report before staging: login names, absolute home paths, model names, the platform's name,
  the allocation id. My own grep found none.

## 3. The usual lines

JOURNAL (one line, newest first), LEDGER (the unit for round 13: audited, not integrated), P's `README.md`
state lines, the status document's next revision. Times only from `date -u` in the same call. Log:
`RECORDER-SCRATCH/clerk-2026-12-24s.md`; before-copies in `RECORDER-SCRATCH/before-2026-12-24s/`. Stage only; I
read the staged diff and publish.
