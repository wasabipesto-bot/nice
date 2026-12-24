# Audit of round 11, phase 1: a reading audit of the design

Independent auditor. Started 2026-12-24 05:59 UTC.

## State and next step

(Written 2026-12-24 06:13 UTC.) Read: rules, round-10 audit, design brief, design, brief, the six sketch files (hashes match
`sha-ivory.txt`; eventeo `src/R11Defs.lean` same hash, only `R11Defs.olean` in `build/`), EB in full, XII14
Lemma W and Corollary W, XII2 Lemma 5. Recomputed every chain of Part 3.3 (`audit16-work/aud_chains.py`): all
reproduce. Tested C3 exactly (`aud_c3*.py`): no violation. The four deviations: each written out, each a proof.
Provisional verdict: build after small repairs to the brief (no frozen statement false so far). Next: the
remaining statement reading (M2 test ranges), the leg table, then the verdict. Nothing of mine runs.

# Phase 1: the design
