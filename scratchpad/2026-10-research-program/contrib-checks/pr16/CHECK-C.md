# CHECK-C — pull request 16, `contrib/lumen/run-growth/` (third, independent reading: the structure on scales)

Referee C. Started 2026-12-15 03:13 UTC. **DRAFT IN PROGRESS (written progressively; this line is removed when the
report is complete).** State at 03:24 UTC: sections 1–6 of `PROOF.md` read line by line and every inequality
recomputed by hand (notes: `C/WORK.md`); structure test run (`C/t_struct.py`, passed); projection and bin tests,
the Lean scan, and the comparison with reports A and B still to do. `CHECK-A.md`, `CHECK-B.md`, `A/`, `B/` not read.

## Verdict (provisional)

**PROVED, WITH THE GAPS FILLED BELOW.** I found no step that fails. The pigeonhole on scales is exact, the
dependence on k is carried at every place where the two-run proof used an absolute number of blocks, and the
projection claim (13)–(14) is a correct exact identity plus triangle inequalities.

(sections below are filled in as the work proceeds)
