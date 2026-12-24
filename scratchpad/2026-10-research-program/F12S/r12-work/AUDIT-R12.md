# Audit of round 12, phase 1: a reading audit of the design

Independent auditor. Reading from 06:20 UTC on 2026-12-24. Nothing compiled. Evidence in `F12S/audit17-work/`.
`F12S/conj12s/` is a Lean check of the ASSEMBLY of the written proof of conjecture 12 from named hypotheses; it
is not a Lean proof of conjecture 12, and nothing below says otherwise.

## State and next step

(Written 2026-12-24 06:28 UTC.) Phase 1 in progress. Read: design, brief, sketch (all 8 files), ND in full. Found so
far (to be written up): an import cycle F5 → F2 → `R12CheckM3` → F5 (F2, V4 and `tab_split` are owned only by the
last leg, but F5 imports F2 and milestone M2 lists V4); DONE not defined as the frozen statement verbatim (brief
admits a primed statement as DONE). Sketch hashes equal on ivory, eventeo and the designer's record; the two copies
are byte-identical to the contributed files. Next: my own computations (Tab completeness, `w72`, chains, the arc
table), then the round-11 dependence. Nothing of mine runs.

# Phase 1: the design

(to be written)
