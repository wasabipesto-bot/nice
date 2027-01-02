#!/usr/bin/env python3
"""Build the public repository `niceness-conjectures` from the research program's working directory.

    python3 PUBLIC/publish.py            # build into the working copy, lint, show what changed; no commit
    python3 PUBLIC/publish.py --push "message"   # the same, then commit and push
    python3 PUBLIC/publish.py --no-fetch # build without contacting the remote (testing only; never with --push)

The working copy is ~/projects/niceness-conjectures (override with NC_OUT). The tree there is generated: every
run rebuilds it from the sources named in COPY, the hand-written files in PUBLIC/, the findings document
(DAN12/FOR-DAN.md) and selected entries of EXPERIMENTS.md. Edit the sources, never the working copy.

A build fails (nothing is committed) if a forbidden pattern survives in any published text file.

Contributions: before generating, the working copy is fast-forwarded to origin/main (the run stops, changing
nothing, if that is impossible). The directory contrib/ of the working copy belongs to contributors: it is never
deleted, overwritten, linted or transformed here (excluded from the rsync); it is created with a short README if
missing. CONTRIBUTING.md and OPEN.md are published at the root from PUBLIC/.
"""
import hashlib
import io
import lzma
import os
import re
import shutil
import subprocess
import sys
import tarfile
import tempfile
from pathlib import Path

SRC = Path(__file__).resolve().parents[1]
OUT = Path(os.environ.get("NC_OUT", str(Path.home() / "projects/niceness-conjectures")))
REMOTE = "git@github.com:wasabipesto-bot/niceness-conjectures.git"

# (source relative to SRC, destination relative to the repository root)
COPY = [
    ("DAN12/C1", "C1"), ("DAN12/C6", "C6"), ("DAN12/C6C", "C6C"), ("DAN12/C7", "C7"), ("DAN12/C8", "C8"),
    ("DAN12/C10", "C10"), ("DAN12/C10J", "C10J"), ("DAN12/C10S", "C10S"), ("DAN12/C10S3", "C10S3"),
    ("DAN12/C10D", "C10D"), ("DAN12/C10U", "C10U"), ("DAN12/C12", "C12"), ("DAN12/C2", "C2"),
    ("CUBE", "CUBE"), ("LEAN7", "LEAN7"), ("LEANC", "LEANC"), ("LEAN610", "LEAN610"), ("PUSH24/XII", "PUSH24/XII"), ("PUSH24/III", "PUSH24/III"),
    ("CX", "CX"), ("N5/REVIEW.md", "N5/REVIEW.md"),
    ("BX/COMMON.md", "BX/COMMON.md"), ("BX/ROUND2.md", "BX/ROUND2.md"), ("BX/ROUND3.md", "BX/ROUND3.md"),
    ("BX/a1-progressions/NOTES.md", "BX/a1-progressions/NOTES.md"),
    ("BX/a2-digitsets/NOTES.md", "BX/a2-digitsets/NOTES.md"),
    ("BX/a3-adversary/NOTES.md", "BX/a3-adversary/NOTES.md"),
    ("L7/2026-12-06.md", "L7/2026-12-06.md"), ("L7/2026-12-09-dmr-problem2.md", "L7/2026-12-09-dmr-problem2.md"),
    ("L7/2026-12-11.md", "L7/2026-12-11.md"), ("L7/2026-12-18.md", "L7/2026-12-18.md"),
    ("L7/PLATFORMS-2026-12-21.md", "L7/PLATFORMS-2026-12-21.md"),
    ("TOOLS/CMP", "TOOLS/CMP"),
    ("WALL", "WALL"),   # the three referee reports with t1/ and nogo/
    ("MB", "MB"),
    ("Z3/AUDIT-LEAN.md", "Z3/AUDIT-LEAN.md"), ("Z3/audit-lean", "Z3/audit-lean"), ("Z3/READING-PAPER.md", "Z3/READING-PAPER.md"),
    ("Z3/b1", "Z3/b1"), ("Z3/READING-EXTENSIONS.md", "Z3/READING-EXTENSIONS.md"), ("Z3/b2", "Z3/b2"),
    ("Z3/REFEREE-P2.md", "Z3/REFEREE-P2.md"), ("Z3/c", "Z3/c"),   # the outside proof of conjecture 3: audit, readings, referee (not BRIEF.md)   # the moment barrier: PROOF.md, CHECK.md, check/, scripts and outputs (not PROOF-checked-2026-12-22.md: EXCLUDE_PREFIXES)
    ("AGENDA/ROUND2-2026-12-22.md", "AGENDA/ROUND2-2026-12-22.md"), ("AGENDA/round2", "AGENDA/round2"),
    ("ADVISOR/2026-12-22-wall-tests", "ADVISOR/2026-12-22-wall-tests"),
    ("ADVISOR/2026-12-23-exist-tests", "ADVISOR/2026-12-23-exist-tests"),
    # Z12.21: the consultation's tests
    ("ADVISOR/2027-01-01-s2l-tests", "ADVISOR/2027-01-01-s2l-tests"),
    ("EX/CONFIGURATION.md", "EX/CONFIGURATION.md"), ("EX/a", "EX/a"), ("EX/LEMMA2-CHECK.md", "EX/LEMMA2-CHECK.md"), ("EX/b", "EX/b"),
    ("EX/CONDITIONAL.md", "EX/CONDITIONAL.md"), ("EX/c", "EX/c"), ("EX/REFEREE-CONDITIONAL.md", "EX/REFEREE-CONDITIONAL.md"), ("EX/d", "EX/d"),
    ("EX/LEMMA2-SECOND.md", "EX/LEMMA2-SECOND.md"), ("EX/e", "EX/e"),
    ("EX/H3-SECTION8.md", "EX/H3-SECTION8.md"), ("EX/h8", "EX/h8"), ("EX/H3-SECTION10.md", "EX/H3-SECTION10.md"), ("EX/h10", "EX/h10"),
    ("EX/Q-LITERATURE.md", "EX/Q-LITERATURE.md"), ("EX/C1-CONDITIONAL.md", "EX/C1-CONDITIONAL.md"), ("EX/REFEREE-C1H.md", "EX/REFEREE-C1H.md"),
    ("EX/c1h", "EX/c1h"), ("EX/c1h-ref", "EX/c1h-ref"),   # line EX (not BRIEF*.md; never EX/q1/ (downloaded papers); binaries qcount, qref skipped)
    ("S23/DESIGN.md", "S23/DESIGN.md"), ("S23/s1", "S23/s1"),   # new ideas for the search (not BRIEF.md)
    ("W2/C24-ASSESSMENT.md", "W2/C24-ASSESSMENT.md"), ("W2/REFEREE-C24.md", "W2/REFEREE-C24.md"), ("W2/c24", "W2/c24"), ("W2/c24-ref", "W2/c24-ref"),   # not W2/BRIEF.md, not other W2 assignments
    ("EX/Q-CUBES.md", "EX/Q-CUBES.md"), ("EX/REFEREE-Q2.md", "EX/REFEREE-Q2.md"), ("EX/q2", "EX/q2"), ("EX/q2-ref", "EX/q2-ref"),   # binaries digits, fw skipped
    ("EX/Q-ROUTES.md", "EX/Q-ROUTES.md"), ("EX/REFEREE-Q4.md", "EX/REFEREE-Q4.md"), ("EX/q4", "EX/q4"), ("EX/q4-ref", "EX/q4-ref"),
    ("EX/Q-SQUARES.md", "EX/Q-SQUARES.md"), ("EX/REFEREE-Q3.md", "EX/REFEREE-Q3.md"), ("EX/q3", "EX/q3"), ("EX/q3-ref", "EX/q3-ref"),   # binaries adv, thmA skipped
    ("EX/H3-CALLED.md", "EX/H3-CALLED.md"), ("EX/h27", "EX/h27"),
    ("W2/P1-COMPOSITE.md", "W2/P1-COMPOSITE.md"), ("W2/REFEREE-P1C.md", "W2/REFEREE-P1C.md"), ("W2/p1c", "W2/p1c"), ("W2/p1c-ref", "W2/p1c-ref"),   # binaries skipped; __pycache__ excluded
    ("W2/P14-COVERAGE.md", "W2/P14-COVERAGE.md"), ("W2/REFEREE-P14.md", "W2/REFEREE-P14.md"), ("W2/p14", "W2/p14"), ("W2/p14-ref", "W2/p14-ref"),
    ("EX/Q-DEGREE-LOWERING.md", "EX/Q-DEGREE-LOWERING.md"), ("EX/REFEREE-Q6.md", "EX/REFEREE-Q6.md"), ("EX/q6", "EX/q6"), ("EX/q6-ref", "EX/q6-ref"),
    ("EX/Q-WEYL.md", "EX/Q-WEYL.md"), ("EX/REFEREE-Q9.md", "EX/REFEREE-Q9.md"), ("EX/q9", "EX/q9"), ("EX/q9-ref", "EX/q9-ref"),   # EX/q9/src, EX/q9/txt excluded (EXCLUDE_PREFIXES)
    ("W2/P11-CEILING.md", "W2/P11-CEILING.md"), ("W2/REFEREE-P11.md", "W2/REFEREE-P11.md"), ("W2/p11", "W2/p11"), ("W2/p11-ref", "W2/p11-ref"),
    ("EX/Q-FOURFOLD.md", "EX/Q-FOURFOLD.md"), ("EX/REFEREE-Q7.md", "EX/REFEREE-Q7.md"), ("EX/q7", "EX/q7"), ("EX/q7-ref", "EX/q7-ref"),
    ("W2/P9-EVEN.md", "W2/P9-EVEN.md"), ("W2/REFEREE-P9.md", "W2/REFEREE-P9.md"), ("W2/p9", "W2/p9"), ("W2/p9-ref", "W2/p9-ref"),
    ("EX/Q-ADVERSARY.md", "EX/Q-ADVERSARY.md"), ("EX/REFEREE-Q5.md", "EX/REFEREE-Q5.md"), ("EX/q5", "EX/q5"), ("EX/q5-ref", "EX/q5-ref"),
    ("EX/Q-CT-ADVERSARY.md", "EX/Q-CT-ADVERSARY.md"), ("EX/REFEREE-Q12.md", "EX/REFEREE-Q12.md"), ("EX/q12", "EX/q12"), ("EX/q12-ref", "EX/q12-ref"),
    ("W2/P1T-HIGH-LEVELS.md", "W2/P1T-HIGH-LEVELS.md"), ("W2/REFEREE-P1T-HIGH.md", "W2/REFEREE-P1T-HIGH.md"), ("W2/p1t-high", "W2/p1t-high"), ("W2/p1t-high-ref", "W2/p1t-high-ref"),
    ("W2/P4-SINGLE-LABELS.md", "W2/P4-SINGLE-LABELS.md"), ("W2/REFEREE-P4.md", "W2/REFEREE-P4.md"), ("W2/p4", "W2/p4"), ("W2/p4-ref", "W2/p4-ref"),
    ("W2/REFEREE-P6B-AB.md", "W2/REFEREE-P6B-AB.md"),   # BX.9, BX.10 (W2/p6b-ref/ab comes with W2/p6b-ref)
    ("W2/P4T-TOP-BAND.md", "W2/P4T-TOP-BAND.md"), ("W2/REFEREE-P4T.md", "W2/REFEREE-P4T.md"), ("W2/p4t", "W2/p4t"), ("W2/p4t-ref", "W2/p4t-ref"),
    ("F12S/r6-work/AUDIT-R6.md", "F12S/r6-work/AUDIT-R6.md"), ("F12S/r7-work/AUDIT-R7.md", "F12S/r7-work/AUDIT-R7.md"), ("F12S/r8-work/AUDIT-R8.md", "F12S/r8-work/AUDIT-R8.md"), ("F12S/r9-work/AUDIT-R9.md", "F12S/r9-work/AUDIT-R9.md"), ("F12S/r10-work/AUDIT-R10.md", "F12S/r10-work/AUDIT-R10.md"), ("F12S/r11-work/AUDIT-R11.md", "F12S/r11-work/AUDIT-R11.md"), ("F12S/r12-work/AUDIT-R12.md", "F12S/r12-work/AUDIT-R12.md"), ("F12S/r13-work/AUDIT-R13.md", "F12S/r13-work/AUDIT-R13.md"), ("F12S/r14-work/AUDIT-R14.md", "F12S/r14-work/AUDIT-R14.md"), ("F12S/r15-work/AUDIT-R15.md", "F12S/r15-work/AUDIT-R15.md"),   # F12S.15: the five audit reports by name (the folders stay excluded)
    ("W2/P4T2-BAND-JOINT.md", "W2/P4T2-BAND-JOINT.md"), ("W2/REFEREE-P4T2.md", "W2/REFEREE-P4T2.md"), ("W2/p4t2", "W2/p4t2"), ("W2/p4t2-ref", "W2/p4t2-ref"),
    ("W3/P1T-MIDDLE.md", "W3/P1T-MIDDLE.md"), ("W3/REFEREE-P1T-MIDDLE.md", "W3/REFEREE-P1T-MIDDLE.md"), ("W3/pt", "W3/pt"), ("W3/pt-ref", "W3/pt-ref"),   # TB.11 (the rest of W3/ is not copied)
    ("W3/P4-TBA.md", "W3/P4-TBA.md"), ("W3/REFEREE-P4-TBA.md", "W3/REFEREE-P4-TBA.md"), ("W3/pa", "W3/pa"), ("W3/pa-ref", "W3/pa-ref"),   # SL.4
    ("W3/P1T-SMALL-PRIMES.md", "W3/P1T-SMALL-PRIMES.md"), ("W3/REFEREE-P1T-SMALL-PRIMES.md", "W3/REFEREE-P1T-SMALL-PRIMES.md"), ("W3/pt2", "W3/pt2"), ("W3/pt2-ref", "W3/pt2-ref"),   # TB.12
    ("Z12/AUDIT-LEAN.md", "Z12/AUDIT-LEAN.md"), ("Z12/audit-lean", "Z12/audit-lean"), ("Z12/READING-MATH.md", "Z12/READING-MATH.md"), ("Z12/CONSEQUENCES.md", "Z12/CONSEQUENCES.md"),
    ("Z12/AUDIT-N4.md", "Z12/AUDIT-N4.md"), ("Z12/audit-n4", "Z12/audit-n4"), ("Z12/N4-EXTERIOR.md", "Z12/N4-EXTERIOR.md"), ("Z12/n4", "Z12/n4"),   # Z12.4 (Z12/n4/: our scripts and outputs, names only)
    ("W3/TL-2Q.md", "W3/TL-2Q.md"), ("W3/TL-2Q-REFEREE.md", "W3/TL-2Q-REFEREE.md"), ("W3/tl2q", "W3/tl2q"), ("W3/tl2q-ref", "W3/tl2q-ref"),   # TL.1
    ("W3/TL-2Q-PE.md", "W3/TL-2Q-PE.md"), ("W3/TL-2Q-PE-REFEREE.md", "W3/TL-2Q-PE-REFEREE.md"), ("W3/tl2q-pe", "W3/tl2q-pe"), ("W3/tl2q-pe-ref", "W3/tl2q-pe-ref"),
    ("W3/TL-2Q-TV-READER.md", "W3/TL-2Q-TV-READER.md"), ("W3/tl2q-tv-reader", "W3/tl2q-tv-reader"),   # TL.2
    ("W3/TL-2Q-BP.md", "W3/TL-2Q-BP.md"), ("W3/TL-2Q-BP-REFEREE.md", "W3/TL-2Q-BP-REFEREE.md"), ("W3/tl2q-bp", "W3/tl2q-bp"), ("W3/tl2q-bp-ref", "W3/tl2q-bp-ref"),
    ("W3/TL-2Q-JC.md", "W3/TL-2Q-JC.md"), ("W3/TL-2Q-JC-REFEREE.md", "W3/TL-2Q-JC-REFEREE.md"), ("W3/tl2q-jc", "W3/tl2q-jc"), ("W3/tl2q-jc-ref", "W3/tl2q-jc-ref"),   # TL.4
    ("Z12/N2-ODD-PRIME-POWERS.md", "Z12/N2-ODD-PRIME-POWERS.md"), ("Z12/N2-REFEREE.md", "Z12/N2-REFEREE.md"), ("Z12/n2-ref", "Z12/n2-ref"),
    ("Z12/n2/check.py", "Z12/n2/check.py"), ("Z12/n2/check.out", "Z12/n2/check.out"), ("Z12/n2/census.py", "Z12/n2/census.py"), ("Z12/n2/imports.py", "Z12/n2/imports.py"),
    ("Z12/N3-CLOSURE.md", "Z12/N3-CLOSURE.md"), ("Z12/n3", "Z12/n3"),   # Z12.6 (names and flags only; not BRIEF-N3, not N5)
    # Z12.7 (the audit and its evidence: names, hashes, logs, our own check files; not BRIEF-N5*, not N5-PORT-*, not n5/)
    ("Z12/AUDIT-N5.md", "Z12/AUDIT-N5.md"), ("Z12/audit-n5", "Z12/audit-n5"),
    # Z12.8 (the second audit and its evidence: names, hashes, logs, our own check files; not BRIEF-N5*, not N5-PORT-*, not n5/)
    ("Z12/AUDIT-N5B.md", "Z12/AUDIT-N5B.md"), ("Z12/audit-n5b", "Z12/audit-n5b"),
    # Z12.9 (the assessment, its referee's report, both working folders; not BRIEF-N6*.md)
    ("Z12/N6-NOT-PRIME-POWERS.md", "Z12/N6-NOT-PRIME-POWERS.md"), ("Z12/N6-REFEREE.md", "Z12/N6-REFEREE.md"), ("Z12/n6", "Z12/n6"), ("Z12/n6-ref", "Z12/n6-ref"),
    # Z12.10 (the assessment, its referee's report, both working folders; not BRIEF-N7*.md, not BRIEF-N8.md)
    ("Z12/N7-CONSUMERS.md", "Z12/N7-CONSUMERS.md"), ("Z12/N7-REFEREE.md", "Z12/N7-REFEREE.md"), ("Z12/n7", "Z12/n7"), ("Z12/n7-ref", "Z12/n7-ref"),
    # Z12.11 (the report, its referee's report, both working folders; not BRIEF-N8*.md)
    ("Z12/N8-LOW-TRANSFER.md", "Z12/N8-LOW-TRANSFER.md"), ("Z12/N8-REFEREE.md", "Z12/N8-REFEREE.md"), ("Z12/n8", "Z12/n8"), ("Z12/n8-ref", "Z12/n8-ref"),
    # Z12.12 (the report, its referee's report, the author's folder, the referee's programs and outputs by name; not the two unused closure2-cut outputs; not BRIEF-N10*.md, not BRIEF-N9.md)
    ("Z12/N10-ASSEMBLY.md", "Z12/N10-ASSEMBLY.md"), ("Z12/N10-REFEREE.md", "Z12/N10-REFEREE.md"), ("Z12/n10", "Z12/n10"),
    ("Z12/n10-ref/closure2-names.out", "Z12/n10-ref/closure2-names.out"), ("Z12/n10-ref/closure2.out", "Z12/n10-ref/closure2.out"), ("Z12/n10-ref/closure2.py", "Z12/n10-ref/closure2.py"), ("Z12/n10-ref/closure.py", "Z12/n10-ref/closure.py"), ("Z12/n10-ref/declat.py", "Z12/n10-ref/declat.py"), ("Z12/n10-ref/famlines.py", "Z12/n10-ref/famlines.py"), ("Z12/n10-ref/fam.out", "Z12/n10-ref/fam.out"), ("Z12/n10-ref/fam.py", "Z12/n10-ref/fam.py"), ("Z12/n10-ref/famtac.out", "Z12/n10-ref/famtac.out"), ("Z12/n10-ref/famtac.py", "Z12/n10-ref/famtac.py"), ("Z12/n10-ref/grep.py", "Z12/n10-ref/grep.py"), ("Z12/n10-ref/mod4b.out", "Z12/n10-ref/mod4b.out"), ("Z12/n10-ref/mod4.out", "Z12/n10-ref/mod4.out"), ("Z12/n10-ref/oldout.out", "Z12/n10-ref/oldout.out"), ("Z12/n10-ref/oldout.py", "Z12/n10-ref/oldout.py"), ("Z12/n10-ref/port.py", "Z12/n10-ref/port.py"), ("Z12/n10-ref/up.py", "Z12/n10-ref/up.py"), ("Z12/n10-ref/users.py", "Z12/n10-ref/users.py"),
    # Z12.13 (the report, its referee's report, the author's folder, the referee's programs and outputs by name; not toyA.out, a failed run's message; not BRIEF-N9*.md)
    ("Z12/N9-SPARSE-COMPARISON.md", "Z12/N9-SPARSE-COMPARISON.md"), ("Z12/N9-REFEREE.md", "Z12/N9-REFEREE.md"), ("Z12/n9", "Z12/n9"),
    ("Z12/n9-ref/toy.py", "Z12/n9-ref/toy.py"), ("Z12/n9-ref/toyA1.out", "Z12/n9-ref/toyA1.out"), ("Z12/n9-ref/toyA2.out", "Z12/n9-ref/toyA2.out"), ("Z12/n9-ref/toyA3.out", "Z12/n9-ref/toyA3.out"), ("Z12/n9-ref/kill.py", "Z12/n9-ref/kill.py"), ("Z12/n9-ref/kill_10_3.out", "Z12/n9-ref/kill_10_3.out"), ("Z12/n9-ref/kill_10_4.out", "Z12/n9-ref/kill_10_4.out"), ("Z12/n9-ref/kill_14_3.out", "Z12/n9-ref/kill_14_3.out"), ("Z12/n9-ref/kill_6_4.out", "Z12/n9-ref/kill_6_4.out"),
    # Z12.14 (the report, its referee's report, the author's folder, the referee's programs and outputs by name; not BRIEF-N11*.md; nothing of N12)
    ("Z12/N11-ODD-FAMILY.md", "Z12/N11-ODD-FAMILY.md"), ("Z12/N11-REFEREE.md", "Z12/N11-REFEREE.md"), ("Z12/n11", "Z12/n11"),
    ("Z12/n11-ref/check.py", "Z12/n11-ref/check.py"), ("Z12/n11-ref/cond_3_5.out", "Z12/n11-ref/cond_3_5.out"), ("Z12/n11-ref/cond_4_5.out", "Z12/n11-ref/cond_4_5.out"), ("Z12/n11-ref/cond_4_6.out", "Z12/n11-ref/cond_4_6.out"), ("Z12/n11-ref/condiag_3_8.out", "Z12/n11-ref/condiag_3_8.out"), ("Z12/n11-ref/condiag_4_8.out", "Z12/n11-ref/condiag_4_8.out"), ("Z12/n11-ref/lemma_3_7.out", "Z12/n11-ref/lemma_3_7.out"), ("Z12/n11-ref/lemma_8_8.out", "Z12/n11-ref/lemma_8_8.out"), ("Z12/n11-ref/sample_10.out", "Z12/n11-ref/sample_10.out"), ("Z12/n11-ref/sample_12.out", "Z12/n11-ref/sample_12.out"), ("Z12/n11-ref/witness_20.out", "Z12/n11-ref/witness_20.out"),
    # Z12.15 (the report, both referees' reports, the author's folder, referee B's folder; of referee A's folder grep.py, toyp.py, toyp.out by name: not port.py; not BRIEF-N12*.md)
    ("Z12/N12-LARGE-COMPONENTS.md", "Z12/N12-LARGE-COMPONENTS.md"), ("Z12/N12-REFEREE-A.md", "Z12/N12-REFEREE-A.md"), ("Z12/N12-REFEREE-B.md", "Z12/N12-REFEREE-B.md"),
    ("Z12/n12", "Z12/n12"), ("Z12/n12-refB", "Z12/n12-refB"), ("Z12/n12-refA/grep.py", "Z12/n12-refA/grep.py"), ("Z12/n12-refA/toyp.py", "Z12/n12-refA/toyp.py"), ("Z12/n12-refA/toyp.out", "Z12/n12-refA/toyp.out"),
    # C4.32 (the report, its referee's report, both folders whole; not BRIEF-C4WQR*.md); Z12.15's second readings (both reports, referee A's cross files by name: not Z12/n12-refA whole, port.py stays out; referee B's cross/ comes with Z12/n12-refB)
    ("W3/C4-WQR.md", "W3/C4-WQR.md"), ("W3/C4-WQR-REFEREE.md", "W3/C4-WQR-REFEREE.md"), ("W3/c4wqr", "W3/c4wqr"), ("W3/c4wqr-ref", "W3/c4wqr-ref"),
    # C4.35 (the report, its referee's report, both folders whole; not BRIEF-C4AP*.md)
    ("W3/C4-AP.md", "W3/C4-AP.md"), ("W3/C4-AP-REFEREE.md", "W3/C4-AP-REFEREE.md"), ("W3/c4ap", "W3/c4ap"), ("W3/c4ap-ref", "W3/c4ap-ref"),
    # C4.55
    ("W3/C4-FW.md", "W3/C4-FW.md"), ("W3/C4-FW-REFEREE-A.md", "W3/C4-FW-REFEREE-A.md"), ("W3/C4-FW-REFEREE-B.md", "W3/C4-FW-REFEREE-B.md"), ("W3/C4-FW-REFEREE-C.md", "W3/C4-FW-REFEREE-C.md"), ("W3/c4fw", "W3/c4fw"),
    # C4.69 (the report, its two referee reports, its folder whole with refA/ and refB/; not BRIEF-C4A2*.md)
    ("W3/C4-A2.md", "W3/C4-A2.md"), ("W3/C4-A2-REFEREE-A.md", "W3/C4-A2-REFEREE-A.md"), ("W3/C4-A2-REFEREE-B.md", "W3/C4-A2-REFEREE-B.md"), ("W3/c4a2", "W3/c4a2"),
    # Z12.19, Z12.20 (the audit's report and its evidence folder, both redacted by the coordinator)
    ("Z12/AUDIT-FAM.md", "Z12/AUDIT-FAM.md"), ("Z12/audit-fam", "Z12/audit-fam"),
    # Z12.19, Z12.20 (the second audit's report and its evidence folder; one list of names is left out for its size)
    ("Z12/AUDIT-FAM2.md", "Z12/AUDIT-FAM2.md"), ("Z12/audit-fam2", "Z12/audit-fam2"),
    # Z12.21 (the reading of the consumer, the two reports, the three referee reports, the authors' and the referees' folders; not the before-repairs copies, not BRIEF-S2L-*.md, not S2L-C1-CHAIN.md)
    ("Z12/S2L-R1-CONSUMER.md", "Z12/S2L-R1-CONSUMER.md"),
    ("Z12/S2L-A1-MAJOR.md", "Z12/S2L-A1-MAJOR.md"),
    ("Z12/s2l-a1", "Z12/s2l-a1"),
    ("Z12/S2L-A1-REFEREE.md", "Z12/S2L-A1-REFEREE.md"),
    ("Z12/s2l-a1-ref", "Z12/s2l-a1-ref"),
    ("Z12/S2L-A2-MINOR.md", "Z12/S2L-A2-MINOR.md"),
    ("Z12/s2l-a2", "Z12/s2l-a2"),
    ("Z12/S2L-A2-REFEREE-A.md", "Z12/S2L-A2-REFEREE-A.md"),
    ("Z12/s2l-a2-refA", "Z12/s2l-a2-refA"),
    ("Z12/S2L-A2-REFEREE-B.md", "Z12/S2L-A2-REFEREE-B.md"),
    ("Z12/s2l-a2-refB", "Z12/s2l-a2-refB"),
    # Z12.22 (the existence report and its referee, the second referees of Z12.11 and of the major arcs, the audit of the Lean increment, their folders; not the before-repairs copy, not BRIEF-*.md, not S2L-C1-CHAIN.md, not E2L-LEAN-LOG.md, not Z12/e2l)
    ("Z12/S2L-E1-EXISTENCE.md", "Z12/S2L-E1-EXISTENCE.md"),
    ("Z12/s2l-e1", "Z12/s2l-e1"),
    ("Z12/S2L-E1-REFEREE.md", "Z12/S2L-E1-REFEREE.md"),
    ("Z12/s2l-e1-ref", "Z12/s2l-e1-ref"),
    ("Z12/N8-REFEREE-2.md", "Z12/N8-REFEREE-2.md"),
    ("Z12/n8-ref2", "Z12/n8-ref2"),
    ("Z12/S2L-A1-REFEREE-2.md", "Z12/S2L-A1-REFEREE-2.md"),
    ("Z12/s2l-a1-ref2", "Z12/s2l-a1-ref2"),
    ("Z12/AUDIT-E2L.md", "Z12/AUDIT-E2L.md"),
    ("Z12/audit-e2l", "Z12/audit-e2l"),
    ("Z12/N12-CROSS-A.md", "Z12/N12-CROSS-A.md"), ("Z12/N12-CROSS-B.md", "Z12/N12-CROSS-B.md"), ("Z12/n12-refA/cross/n122x.py", "Z12/n12-refA/cross/n122x.py"), ("Z12/n12-refA/cross/n122x.out", "Z12/n12-refA/cross/n122x.out"),
    ("Z12/n2/interface.py", "Z12/n2/interface.py"), ("Z12/n2/reach.py", "Z12/n2/reach.py"), ("Z12/n2/uses.py", "Z12/n2/uses.py"),   # Z12.5 (the outputs that list the outside source stay out)   # TL.3 (the before-repairs copy excluded)
    ("Z12/n4-lean/MANIFEST.txt", "Z12/n4-lean/MANIFEST.txt"), ("Z12/n4-lean/compile.sh", "Z12/n4-lean/compile.sh"), ("Z12/n4-lean/N4", "Z12/n4-lean/N4"),   # the nine N4 files (the statements and the eight proof files; published since round 116, the user's decision)
    ("W3/C4-PROVE.md", "W3/C4-PROVE.md"), ("W3/REFEREE-C4-PROVE.md", "W3/REFEREE-C4-PROVE.md"), ("W3/c4a", "W3/c4a"), ("W3/c4a-ref", "W3/c4a-ref"),   # C4.3
    ("W3/C4-Q.md", "W3/C4-Q.md"), ("W3/C4-Q-REFEREE.md", "W3/C4-Q-REFEREE.md"), ("W3/C4-QS.md", "W3/C4-QS.md"), ("W3/C4-QS-REFEREE.md", "W3/C4-QS-REFEREE.md"), ("W3/C4-QC.md", "W3/C4-QC.md"), ("W3/C4-QC-REFEREE.md", "W3/C4-QC-REFEREE.md"), ("W3/C4-QE.md", "W3/C4-QE.md"), ("W3/C4-QE-REFEREE.md", "W3/C4-QE-REFEREE.md"), ("W3/c4q", "W3/c4q"), ("W3/c4q-ref", "W3/c4q-ref"), ("W3/c4qs", "W3/c4qs"), ("W3/c4qs-ref", "W3/c4qs-ref"), ("W3/c4qc", "W3/c4qc"), ("W3/c4qc-ref", "W3/c4qc-ref"), ("W3/c4qe", "W3/c4qe"), ("W3/c4qe-ref", "W3/c4qe-ref"), ("W3/C4-QCE-REFEREE-2.md", "W3/C4-QCE-REFEREE-2.md"), ("W3/c4qce-ref2", "W3/c4qce-ref2"), ("W3/C4-QT.md", "W3/C4-QT.md"), ("W3/C4-QT-REFEREE.md", "W3/C4-QT-REFEREE.md"), ("W3/c4qt", "W3/c4qt"), ("W3/c4qt-ref", "W3/c4qt-ref"), ("W3/C4-QW.md", "W3/C4-QW.md"), ("W3/C4-QW-REFEREE.md", "W3/C4-QW-REFEREE.md"), ("W3/c4qw", "W3/c4qw"), ("W3/c4qw-ref", "W3/c4qw-ref"), ("W3/C4-QX.md", "W3/C4-QX.md"), ("W3/C4-QX-REFEREE.md", "W3/C4-QX-REFEREE.md"), ("W3/c4qx", "W3/c4qx"), ("W3/c4qx-ref", "W3/c4qx-ref"), ("W3/C4-M.md", "W3/C4-M.md"), ("W3/C4-M-REFEREE.md", "W3/C4-M-REFEREE.md"), ("W3/c4m", "W3/c4m"), ("W3/c4m-ref", "W3/c4m-ref"), ("W3/C4-M2.md", "W3/C4-M2.md"), ("W3/C4-M2-REFEREE.md", "W3/C4-M2-REFEREE.md"), ("W3/c4m2", "W3/c4m2"), ("W3/c4m2-ref", "W3/c4m2-ref"), ("W3/C4-M3.md", "W3/C4-M3.md"), ("W3/C4-M3-REFEREE.md", "W3/C4-M3-REFEREE.md"), ("W3/c4m3", "W3/c4m3"), ("W3/c4m3-ref", "W3/c4m3-ref"), ("W3/C4-M4.md", "W3/C4-M4.md"), ("W3/C4-M4-REFEREE.md", "W3/C4-M4-REFEREE.md"), ("W3/c4m4", "W3/c4m4"), ("W3/c4m4-ref", "W3/c4m4-ref"), ("W3/C4-M5.md", "W3/C4-M5.md"), ("W3/C4-M5-REFEREE.md", "W3/C4-M5-REFEREE.md"), ("W3/c4m5", "W3/c4m5"), ("W3/c4m5-ref", "W3/c4m5-ref"), ("W3/C4-M6.md", "W3/C4-M6.md"), ("W3/C4-M6-REFEREE.md", "W3/C4-M6-REFEREE.md"), ("W3/c4m6", "W3/c4m6"), ("W3/c4m6-ref", "W3/c4m6-ref"), ("W3/C4-M7.md", "W3/C4-M7.md"), ("W3/C4-M7-REFEREE.md", "W3/C4-M7-REFEREE.md"), ("W3/C4-M7-AUDIT.md", "W3/C4-M7-AUDIT.md"), ("W3/c4m7", "W3/c4m7"), ("W3/c4m7-ref", "W3/c4m7-ref"), ("W3/c4m7-aud", "W3/c4m7-aud"), ("W3/C4-M8.md", "W3/C4-M8.md"), ("W3/C4-M8-REFEREE.md", "W3/C4-M8-REFEREE.md"), ("W3/c4m8", "W3/c4m8"), ("W3/c4m8-ref", "W3/c4m8-ref"), ("W3/C4-M9.md", "W3/C4-M9.md"), ("W3/C4-M9-REFEREE.md", "W3/C4-M9-REFEREE.md"), ("W3/c4m9", "W3/c4m9"), ("W3/c4m9-ref", "W3/c4m9-ref"), ("W3/C4-M10.md", "W3/C4-M10.md"), ("W3/C4-M10-REFEREE.md", "W3/C4-M10-REFEREE.md"), ("W3/c4m10", "W3/c4m10"), ("W3/c4m10-ref", "W3/c4m10-ref"), ("W3/C4-M11.md", "W3/C4-M11.md"), ("W3/C4-M11-REFEREE.md", "W3/C4-M11-REFEREE.md"), ("W3/C4-M11-AUDIT.md", "W3/C4-M11-AUDIT.md"), ("W3/c4m11", "W3/c4m11"), ("W3/c4m11-ref", "W3/c4m11-ref"), ("W3/c4m11-aud", "W3/c4m11-aud"), ("W3/C4-M12.md", "W3/C4-M12.md"), ("W3/C4-M12-REFEREE.md", "W3/C4-M12-REFEREE.md"), ("W3/c4m12", "W3/c4m12"), ("W3/c4m12-ref", "W3/c4m12-ref"), ("W3/C4-M13.md", "W3/C4-M13.md"), ("W3/C4-M13-REFEREE.md", "W3/C4-M13-REFEREE.md"), ("W3/c4m13", "W3/c4m13"), ("W3/c4m13-ref", "W3/c4m13-ref"), ("W3/C4-M14.md", "W3/C4-M14.md"), ("W3/C4-M14-REFEREE.md", "W3/C4-M14-REFEREE.md"), ("W3/c4m14", "W3/c4m14"), ("W3/c4m14-ref", "W3/c4m14-ref"), ("W3/C4-M15.md", "W3/C4-M15.md"), ("W3/C4-M15-REFEREE.md", "W3/C4-M15-REFEREE.md"), ("W3/C4-M15-AUDIT.md", "W3/C4-M15-AUDIT.md"), ("W3/c4m15", "W3/c4m15"), ("W3/c4m15-ref", "W3/c4m15-ref"), ("W3/c4m15-aud", "W3/c4m15-aud"), ("W3/C4-M16.md", "W3/C4-M16.md"), ("W3/C4-M16-REFEREE.md", "W3/C4-M16-REFEREE.md"), ("W3/C4-M16-AUDIT.md", "W3/C4-M16-AUDIT.md"), ("W3/c4m16", "W3/c4m16"), ("W3/c4m16-ref", "W3/c4m16-ref"), ("W3/c4m16-aud", "W3/c4m16-aud"), ("W3/C4-M17.md", "W3/C4-M17.md"), ("W3/C4-M17-REFEREE.md", "W3/C4-M17-REFEREE.md"), ("W3/C4-M17-AUDIT.md", "W3/C4-M17-AUDIT.md"), ("W3/c4m17", "W3/c4m17"), ("W3/c4m17-ref", "W3/c4m17-ref"), ("W3/c4m17-aud", "W3/c4m17-aud"), ("W3/C4-QD.md", "W3/C4-QD.md"), ("W3/C4-QD-REFEREE.md", "W3/C4-QD-REFEREE.md"), ("W3/c4qd", "W3/c4qd"), ("W3/c4qd-ref", "W3/c4qd-ref"),   # C4.5 (the two before-repairs copies excluded by name; briefs by W3/BRIEF)
    ("W3/C4-REFUTE.md", "W3/C4-REFUTE.md"), ("W3/C4-REFUTE-REFEREE.md", "W3/C4-REFUTE-REFEREE.md"), ("W3/c4b", "W3/c4b"), ("W3/c4b-ref", "W3/c4b-ref"),   # C4.4   # Z12.2, Z12.3: an allow-list; Z12/ is never copied as a folder, so everything else under Z12/ stays out; gen39/ (third-party modules) excluded below
    ("EX/Q-CORNERS.md", "EX/Q-CORNERS.md"), ("EX/REFEREE-Q13.md", "EX/REFEREE-Q13.md"), ("EX/q13", "EX/q13"), ("EX/q13-ref", "EX/q13-ref"),
    ("W2/P1T-ALL-LEVELS.md", "W2/P1T-ALL-LEVELS.md"), ("W2/REFEREE-P1T-ALL.md", "W2/REFEREE-P1T-ALL.md"), ("W2/p1t-all", "W2/p1t-all"), ("W2/p1t-all-ref", "W2/p1t-all-ref"),
    ("EX/Q-CT.md", "EX/Q-CT.md"), ("EX/REFEREE-Q11.md", "EX/REFEREE-Q11.md"), ("EX/q11", "EX/q11"), ("EX/q11-ref", "EX/q11-ref"),
    ("W2/P1T-EVEN.md", "W2/P1T-EVEN.md"), ("W2/REFEREE-P1T-EVEN.md", "W2/REFEREE-P1T-EVEN.md"), ("W2/p1t-even", "W2/p1t-even"), ("W2/p1t-even-ref", "W2/p1t-even-ref"),
    ("EX/REFEREE-P16-SECOND.md", "EX/REFEREE-P16-SECOND.md"), ("EX/p16-ref2", "EX/p16-ref2"),
    ("W2/P1T-LEVEL5.md", "W2/P1T-LEVEL5.md"), ("W2/REFEREE-P1T5.md", "W2/REFEREE-P1T5.md"), ("W2/p1t5-ref", "W2/p1t5-ref"),   # W2/p1t/level5 comes with W2/p1t
    ("EX/P16-EXT.md", "EX/P16-EXT.md"), ("EX/REFEREE-P16.md", "EX/REFEREE-P16.md"), ("EX/p16", "EX/p16"), ("EX/p16-ref", "EX/p16-ref"),
    ("EX/Q-CUBES-TWOSIDED.md", "EX/Q-CUBES-TWOSIDED.md"), ("EX/REFEREE-Q10.md", "EX/REFEREE-Q10.md"), ("EX/q10", "EX/q10"), ("EX/q10-ref", "EX/q10-ref"),   # not the pre-repair draft
    ("W2/REFEREE-P6B-CERT.md", "W2/REFEREE-P6B-CERT.md"),   # W2/p6b-ref/cert and the 3,202-7,021 certificates come with W2/p6b-ref and W2/p6b
    ("EX/P15-EXTERIOR.md", "EX/P15-EXTERIOR.md"), ("EX/REFEREE-P15.md", "EX/REFEREE-P15.md"), ("EX/p15", "EX/p15"), ("EX/p15-ref", "EX/p15-ref"),
    ("TL/EFFECTIVE.md", "TL/EFFECTIVE.md"), ("TL/REFEREE-TL.md", "TL/REFEREE-TL.md"), ("TL/e", "TL/e"), ("TL/e-ref", "TL/e-ref"),   # never TL/BRIEF.md
    ("W2/P6-TEMPLATES.md", "W2/P6-TEMPLATES.md"), ("W2/REFEREE-P6B.md", "W2/REFEREE-P6B.md"), ("W2/p6b", "W2/p6b"), ("W2/p6b-ref", "W2/p6b-ref"),   # cert_ files excluded until verified
    ("W2/P1T-LEVEL3.md", "W2/P1T-LEVEL3.md"), ("W2/REFEREE-P1T3.md", "W2/REFEREE-P1T3.md"), ("W2/REFEREE-P1T3-R4.md", "W2/REFEREE-P1T3-R4.md"), ("W2/p1t3-ref", "W2/p1t3-ref"),   # W2/p1t/level3 comes with W2/p1t
    ("W2/P12-MOMENT.md", "W2/P12-MOMENT.md"), ("W2/REFEREE-P12.md", "W2/REFEREE-P12.md"), ("W2/p12", "W2/p12"), ("W2/p12-ref", "W2/p12-ref"),
    ("EX/REFEREE-Q5-RERUN.md", "EX/REFEREE-Q5-RERUN.md"),   # its folder EX/q5-ref/rerun comes with EX/q5-ref
    ("W2/P1-CONJECTURE-T.md", "W2/P1-CONJECTURE-T.md"), ("W2/REFEREE-P1T.md", "W2/REFEREE-P1T.md"), ("W2/p1t", "W2/p1t"), ("W2/p1t-ref", "W2/p1t-ref"),   # binaries skipped
    ("ADVISOR/2026-12-23-cubes-tests", "ADVISOR/2026-12-23-cubes-tests"),
    ("W2/P6-CONGRUENCE.md", "W2/P6-CONGRUENCE.md"), ("W2/REFEREE-P6.md", "W2/REFEREE-P6.md"), ("W2/p6", "W2/p6"), ("W2/p6-ref", "W2/p6-ref"),   # mpart_12_2200.txt (19.6 MB) over the size limit
    ("AGENDA/AGENDA-2026-12-21.md", "AGENDA/AGENDA-2026-12-21.md"), ("AGENDA/CHECK-B.md", "AGENDA/CHECK-B.md"),
    ("AGENDA/check-B", "AGENDA/check-B"), ("AGENDA/lanepack.c", "AGENDA/lanepack.c"), ("AGENDA/treecount.py", "AGENDA/treecount.py"),
    ("AGENDA/probe_out_tree.txt", "AGENDA/probe_out_tree.txt"), ("AGENDA/probe_out_lcm36.txt", "AGENDA/probe_out_lcm36.txt"),
    ("AGENDA/probe_out_ext24.txt", "AGENDA/probe_out_ext24.txt"), ("AGENDA/probe_out_q12_firstrun.txt", "AGENDA/probe_out_q12_firstrun.txt"),
    ("AGENDA/probe_out_12_12.txt", "AGENDA/probe_out_12_12.txt"),
    ("AGENDA/LINE-A-STEP1.md", "AGENDA/LINE-A-STEP1.md"),
    ("AGENDA/br.py", "AGENDA/br.py"),
    ("AGENDA/brset.c", "AGENDA/brset.c"),
    ("AGENDA/calc_check.py", "AGENDA/calc_check.py"),
    ("AGENDA/skeletons.py", "AGENDA/skeletons.py"),
    ("AGENDA/step1_out_calc_check.txt", "AGENDA/step1_out_calc_check.txt"),
    ("AGENDA/step1_out_conditions.txt", "AGENDA/step1_out_conditions.txt"),
    ("AGENDA/step1_out_k25.txt", "AGENDA/step1_out_k25.txt"),
    ("AGENDA/step1_out_k27_g6.txt", "AGENDA/step1_out_k27_g6.txt"),
    ("AGENDA/step1_out_k29_exact.txt", "AGENDA/step1_out_k29_exact.txt"),
    ("AGENDA/step1_out_k29_g6.txt", "AGENDA/step1_out_k29_g6.txt"),
    ("AGENDA/step1_out_k29_local.txt", "AGENDA/step1_out_k29_local.txt"),
    ("AGENDA/step1_out_k31_exact.txt", "AGENDA/step1_out_k31_exact.txt"),
    ("AGENDA/step1_out_k33_exact.txt", "AGENDA/step1_out_k33_exact.txt"),
    ("AGENDA/step1_out_opp.txt", "AGENDA/step1_out_opp.txt"),
    ("AGENDA/step1_out_opp2.txt", "AGENDA/step1_out_opp2.txt"),
    ("AGENDA/step1_out_same_13_48.txt", "AGENDA/step1_out_same_13_48.txt"),
    ("AGENDA/step1_out_skeletons.txt", "AGENDA/step1_out_skeletons.txt"),
    ("AGENDA/step1_out_small_k21.txt", "AGENDA/step1_out_small_k21.txt"),
    ("AGENDA/step1_out_small_k23.txt", "AGENDA/step1_out_small_k23.txt"),
    ("AGENDA/step1_out_small_q3.txt", "AGENDA/step1_out_small_q3.txt"),
    ("AGENDA/step1_out_validation_c6a.txt", "AGENDA/step1_out_validation_c6a.txt"),   # the agenda and its check; LINE-A-* and newer files stay out   # the second-kernel replay: report and helper scripts (exports stay on eventeo)   # the report only; its raw web copies are not published
    ("L7/BRIEF-2026-12-06.md", "L7/BRIEF-2026-12-06.md"),
    ("L7/BRIEF-2026-12-09-problem2.md", "L7/BRIEF-2026-12-09-problem2.md"),
    ("L7/BRIEF-2026-12-11.md", "L7/BRIEF-2026-12-11.md"),
    ("L8/RESULTS.md", "L8/RESULTS.md"), ("L8/models.py", "L8/models.py"),
    ("BX/round2/sample.py", "BX/round2/sample.py"), ("BX/round2/window.py", "BX/round2/window.py"),
    ("REP/BRIEF-COUNT.md", "REP/BRIEF-COUNT.md"), ("REP/BRIEF-MODEL.md", "REP/BRIEF-MODEL.md"),
    ("REP/compare.py", "REP/compare.py"), ("REP/compare.out", "REP/compare.out"),
    ("REP/exposure.py", "REP/exposure.py"), ("REP/two_sum.py", "REP/two_sum.py"),
    ("REP/two_sum_large.txt", "REP/two_sum_large.txt"),
    ("ADVISOR/check_hopcroft_reduction.py", "ADVISOR/check_hopcroft_reduction.py"),
    ("PUSH24/L", "PUSH24/L"), ("PUSH24/T", "PUSH24/T"), ("PUSH24/X/BRIEF.md", "PUSH24/X/BRIEF.md"),
    ("PUSH24/X/X1", "PUSH24/X/X1"), ("PUSH24/X/X2", "PUSH24/X/X2"), ("PUSH24/X/X3", "PUSH24/X/X3"),
    ("PUSH24/X/X4", "PUSH24/X/X4"), ("PUSH24/X/X5", "PUSH24/X/X5"), ("PUSH24/X/X6", "PUSH24/X/X6"),
    ("ADVISOR/2026-12-12-subexp-tests", "ADVISOR/2026-12-12-subexp-tests"),
    ("PUSH24/E/edge", "PUSH24/E/edge"), ("PUSH24/E/check2", "PUSH24/E/check2"),
    ("PUSH24/XII2", "PUSH24/XII2"), ("PUSH24/CLT", "PUSH24/CLT"), ("PUSH24/TH", "PUSH24/TH"),
    ("ADVISOR/2026-12-12-c12-tests", "ADVISOR/2026-12-12-c12-tests"),
    ("ADVISOR/2026-12-12-c12-round2-tests", "ADVISOR/2026-12-12-c12-round2-tests"),
    ("PUSH24/V2", "PUSH24/V2"),
    ("F5/conj5", "F5/conj5"),
    ("F12/conj12p", "F12/conj12p"),
    ("F12/BLUEPRINT-F12.md", "F12/BLUEPRINT-F12.md"), ("F12/BLUEPRINT-F12-NOTES.md", "F12/BLUEPRINT-F12-NOTES.md"),
    ("F12/blueprint_check.py", "F12/blueprint_check.py"), ("F12/blueprint_check.out", "F12/blueprint_check.out"),
    ("F12/extract_statements.py", "F12/extract_statements.py"),   # not scratch-12-snapshot/, eg-work/, BRIEF-LEG.md
    ("F5/BLUEPRINT-F5.md", "F5/BLUEPRINT-F5.md"), ("F5/BLUEPRINT-F5-NOTES.md", "F5/BLUEPRINT-F5-NOTES.md"),
    ("F5/blueprintF5_check.py", "F5/blueprintF5_check.py"), ("F5/blueprintF5_check_out.txt", "F5/blueprintF5_check_out.txt"),
    ("F5/ERRATA.md", "F5/ERRATA.md"),   # __pycache__ and files over 5 MB are skipped by copy_tree
    ("ADVISOR/2026-12-12-conj5min-tests", "ADVISOR/2026-12-12-conj5min-tests"),   # hist_b7_L7.txt, hist_b8_L7.txt: over 5 MB, skipped
    ("PUSH24/V", "PUSH24/V"),   # without scratch-v-snapshot and BRIEF-LEG.md: EXCLUDE_PREFIXES
    ("PUSH24/XII5", "PUSH24/XII5"),   # __pycache__ skipped
    ("contrib-checks", "contrib-checks"),   # referee reports on pull requests and the referees' own code and outputs
    ("PUSH24/XII14", "PUSH24/XII14"),   # Theorem U: proof, notes, checks, checkA/, checkB/, kt data (all small); binaries and __pycache__ skipped
    ("PUSH24/XII13", "PUSH24/XII13"),   # incl. CHECK-B.md and checkB/ (its binary endsB skipped); rangeA merged S lines (gz, 15 + 8 MB) excluded: EXCLUDE_PREFIXES; __pycache__ and binaries skipped
    ("PUSH24/XII12", "PUSH24/XII12"),   # incl. CHECK-B.md and checkB/; witness files (1.5 GB) are not in this directory; regenerated by run.sh
    ("ADVISOR/2026-12-14-c12sharp-tests", "ADVISOR/2026-12-14-c12sharp-tests"),
    ("PUSH24/XII11", "PUSH24/XII11"),   # binary cover skipped
    ("ADVISOR/2026-12-14-c12smooth-tests", "ADVISOR/2026-12-14-c12smooth-tests"),   # ev/ raw outputs excluded
    ("ADVISOR/2026-12-14-c12smooth2-tests", "ADVISOR/2026-12-14-c12smooth2-tests"),   # ev/ raw outputs excluded
    ("L7/2026-12-14-arxiv-2601.11376.md", "L7/2026-12-14-arxiv-2601.11376.md"),
    ("C6A", "C6A"),
    ("C6B", "C6B"), ("AGENDA/line-a-test", "AGENDA/line-a-test"),   # __pycache__ and binaries skipped
    ("F6A", "F6A"),   # without scratch-6a-snapshot, BRIEF-LEG.md, ar-work, ct-work: EXCLUDE_PREFIXES
    ("C6T", "C6T"), ("C6S", "C6S"),   # conjecture 6 witnesses at k = 11, 14, 15 (C6W.4) and the earlier search; all small
    ("F5B", "F5B"),   # conj5b with AUDIT.md and audit/
    ("F5C", "F5C"),   # conj5c (b ≥ 20, C5.8) with NOTES.md, AUDIT.md and audit/
    ("REVERIFY/2026-12-15-conj6-witnesses.md", "REVERIFY/2026-12-15-conj6-witnesses.md"), ("REVERIFY/c6w", "REVERIFY/c6w"),
    ("REVERIFY/2026-12-15-c12-second-implementation.md", "REVERIFY/2026-12-15-c12-second-implementation.md"),
    ("REVERIFY/c12-second", "REVERIFY/c12-second"),
    ("REVERIFY/2026-12-15-conj8-9-recount.md", "REVERIFY/2026-12-15-conj8-9-recount.md"), ("REVERIFY/c89", "REVERIFY/c89"),
    ("F6W2", "F6W2"),   # conj6w2 (AUDIT.md, audit/) and work/; the k = 15 file is one long line, never transformed
    ("F6W", "F6W"),   # conj6w (with AUDIT.md, audit/) and work/
    ("F6K", "F6K"),   # conj6k (k = 17, 18, 19; C6W.6) with AUDIT.md and audit/
    ("PUSH24/XII16", "PUSH24/XII16"),   # walls, Law B′, Theorems L and P, Corollary 12 (C12.43), readings, tests, readA/, readB/, rev1216/; binaries skipped
    ("PUSH24/XII15", "PUSH24/XII15"),   # Theorem S (C12.42), readings, tests, readA/, readB/, rev1216/, exp1/, exp2/; .gz and binaries skipped
    ("F6FULL", "F6FULL"),   # conj6full (C6R.4) with AUDIT.md, conj6full-audit/, the mirror list and unified-22-23-25-26/
    ("F6K2", "F6K2"),   # conj6k2 (k = 21, 22, 23, 25; C6W.7) and conj6k2-26 (k = 26; C6W.8), each with AUDIT.md and its audit evidence; without conj6k2-27/ (in progress): EXCLUDE_PREFIXES
    ("F6X", "F6X"),   # conj6x (k ≥ 29; C6A.3), its design and notes, the audit evidence conj6x-audit/; without the scratch: EXCLUDE_PREFIXES
    ("F6P", "F6P"),   # conj6p (conditional, C6R.3) with AUDIT.md and conj6p-audit/; without scratch/ and NOTES.md: EXCLUDE_PREFIXES
    ("F6R", "F6R"),   # the assessment, its scratch Lean package (Restricted.lean with sorry, probes), the design and conj6r (C6R.2)
    ("F12C", "F12C"),
    ("F12S", "F12S"),   # the assembly of conjecture 12 in Lean (F12S.1–F12S.3); without BRIEF-DESIGN.md, BRIEF-LEG.md, sketch/, DESIGN-NEXT.md: EXCLUDE_PREFIXES   # Lean from 10^5,592,406 + 1 (C12.24); without scratch-12c-snapshot, BRIEF-LEG.md, ASSESSMENT.md (internal planning): EXCLUDE_PREFIXES
    ("F12B", "F12B"),   # finished and audited (C12.22); incl. REFEREE.md, referee/, conj12b/AUDIT.md and audit/; without scratch-12b-snapshot, BRIEF-LEG.md: EXCLUDE_PREFIXES
    ("ADVISOR/2026-12-14-c6c2-tests", "ADVISOR/2026-12-14-c6c2-tests"),
    ("C6M", "C6M"),   # __pycache__ and binaries skipped; every file under 0.1 MB
    ("ADVISOR/2026-12-14-conj2alias-tests", "ADVISOR/2026-12-14-conj2alias-tests"),
    ("VIC2", "VIC2"),   # __pycache__ skipped; every file under 0.2 MB
    ("PUSH24/XII10", "PUSH24/XII10"),   # raw outputs excluded: EXCLUDE_PREFIXES; binaries skipped
    ("PUSH24/XII9", "PUSH24/XII9"),   # raw dumps excluded: EXCLUDE_PREFIXES
    ("PUSH24/XII8", "PUSH24/XII8"),   # raw per-base and per-pair outputs excluded: EXCLUDE_PREFIXES
    ("PUSH24/XII7", "PUSH24/XII7"),   # __pycache__ and the binary check2/bridge skipped
    ("PUSH24/XII6", "PUSH24/XII6"),   # binaries and files over 5 MB skipped; the 10^6 run: EXCLUDE_PREFIXES
    ("ADVISOR/2026-12-12-c12-round3-tests", "ADVISOR/2026-12-12-c12-round3-tests"),
    ("ADVISOR/2026-12-14-c6c-tests", "ADVISOR/2026-12-14-c6c-tests"),   # __pycache__ skipped
] + [(f"PUSH24/E/{n}", f"PUSH24/E/{n}") for n in [   # not scratch-e-snapshot/, not BRIEF-LEG.md
    "BLUEPRINT-E.md", "BLUEPRINT-E-NOTES.md", "blueprintE_check.py", "blueprintE_check_out.txt", "PROOF.md",
    "CHECK.md", "check.py", "check_out.txt", "SKETCH.md", "LOG.md", "probe.py", "probe_out.txt", "probe_occ.py",
    "probe_occ_out.txt",
]] + [(f"PUSH24/X/X6b/{n}", f"PUSH24/X/X6b/{n}") for n in [   # not src/: code of the search program
    "NOTES.md", "SKETCH.md", "out_check.txt", "out_first.txt", "out_main.txt", "out_small.txt", "out_small2.txt",
    "pips_main.txt", "rss_main.log", "table.py", "table_main.md",
]] + [(f"ADVISOR/{n}", f"ADVISOR/{n}") for n in [
    "2026-12-01-c7-referee.md", "2026-12-01-middle-join.md", "2026-12-02-c6-referee.md", "2026-12-03-c10-llt.md",
    "2026-12-03-c10-referee.md", "2026-12-06-c10j-referee.md", "2026-12-07-c10s-referee.md",
    "2026-12-08-c10s3-referee.md", "2026-12-09-c10f-referee.md", "2026-12-10-c10d-referee.md",
    "2026-12-11-c10u-referee.md",
    "2026-12-12-subexp.md", "2026-12-12-subexp.prompt.txt", "2026-12-12-subexp.reply-2.txt",
    "2026-12-12-subexp.astra63-1.txt", "2026-12-12-subexp.astra63-2.txt",
    "2026-12-12-c12.md", "2026-12-12-c12.prompt.txt", "2026-12-12-c12.reply2.txt", "2026-12-12-c12.reply3.txt",
    "2026-12-12-c12.astra63-1.txt", "2026-12-12-c12.astra63-2.txt", "2026-12-12-c12.astra63-3.txt",
    "2026-12-12-c12-round2.md", "2026-12-12-c12-round2.prompt.txt", "2026-12-12-c12-round2.reply2.txt",
    "2026-12-12-c12-round2.reply3.txt", "2026-12-12-c12-round2.astra63-1.txt", "2026-12-12-c12-round2.astra63-1.sent.txt",
    "2026-12-12-c12-round2.astra63-2.txt", "2026-12-12-c12-round2.astra63-3.txt",
    "2026-12-12-conj5min.md", "2026-12-12-conj5min.prompt.txt", "2026-12-12-conj5min.reply-2.txt",
    "2026-12-12-conj5min.astra63-1.txt", "2026-12-12-conj5min.astra63-2.txt",
    "2026-12-14-c6c.md", "2026-12-14-c6c.prompt.txt", "2026-12-14-c6c.reply-2.txt", "2026-12-14-c6c.reply-3.txt",
    "2026-12-14-c6c.astra63-1.txt", "2026-12-14-c6c.astra63-1.sent.txt", "2026-12-14-c6c.astra63-2.txt",
    "2026-12-14-c6c.astra63-3.txt",
    "2026-12-14-conj2alias.md", "2026-12-14-conj2alias.prompt.txt", "2026-12-14-conj2alias.astra63-1.txt",
    "2026-12-14-c6c2.md", "2026-12-14-c6c2.prompt.txt", "2026-12-14-c6c2.reply-2.txt", "2026-12-14-c6c2.reply-3.txt",
    "2026-12-14-c6c2.astra63-1.txt", "2026-12-14-c6c2.astra63-1.sent.txt", "2026-12-14-c6c2.astra63-2.txt",
    "2026-12-14-c6c2.astra63-3.txt",
    "2026-12-14-c12sharp.md", "2026-12-14-c12sharp.prompt.txt", "2026-12-14-c12sharp.reply2.txt",
    "2026-12-14-c12sharp.reply3.txt", "2026-12-14-c12sharp.astra63-1.txt", "2026-12-14-c12sharp.astra63-2.txt",
    "2026-12-14-c12sharp.astra63-2.sent.txt", "2026-12-14-c12sharp.astra63-3.txt",
    "2026-12-14-c12smooth.md", "2026-12-14-c12smooth.prompt.txt", "2026-12-14-c12smooth.reply2.txt",
    "2026-12-14-c12smooth.reply3.txt", "2026-12-14-c12smooth.astra63-1.txt", "2026-12-14-c12smooth.astra63-2.txt",
    "2026-12-14-c12smooth.astra63-3.txt",
    "2026-12-14-c12smooth2.md", "2026-12-14-c12smooth2.prompt.txt", "2026-12-14-c12smooth2.reply2.txt",
    "2026-12-14-c12smooth2.reply3.txt", "2026-12-14-c12smooth2.astra63-1.txt", "2026-12-14-c12smooth2.astra63-2.txt",
    "2026-12-14-c12smooth2.astra63-2.sent.txt", "2026-12-14-c12smooth2.astra63-3.txt",
    "2026-12-22-wall.md", "2026-12-22-wall.prompt.txt", "2026-12-22-wall.reply2.txt", "2026-12-22-wall.reply3.txt",
    "2026-12-22-wall.astra63-1.txt", "2026-12-22-wall.astra63-2.txt", "2026-12-22-wall.astra63-2.sent.txt",
    "2026-12-22-wall.astra63-3.txt",
    "2026-12-23-exist.md", "2026-12-23-exist.prompt.txt", "2026-12-23-exist.reply2.txt", "2026-12-23-exist.reply3.txt",
    "2026-12-23-exist.astra63-1.txt", "2026-12-23-exist.astra63-2.txt", "2026-12-23-exist.astra63-3.txt",
    "2026-12-23-cubes.md", "2026-12-23-cubes.prompt.txt", "2026-12-23-cubes.reply2.txt", "2026-12-23-cubes.reply3.txt",
    "2026-12-23-cubes.astra63-1.txt", "2026-12-23-cubes.astra63-2.txt", "2026-12-23-cubes.astra63-3.txt",
    "2026-12-12-c12-round3.md", "2026-12-12-c12-round3.prompt.txt", "2026-12-12-c12-round3.reply2.txt",
    "2026-12-12-c12-round3.astra63-1.txt", "2026-12-12-c12-round3.astra63-2.txt",
    # Z12.21: the consultation (not the hidden .reply-*.json files)
    "2027-01-01-s2l.md", "2027-01-01-s2l.prompt.txt", "2027-01-01-s2l.reply2.txt", "2027-01-01-s2l.astra63-1.txt",
    "2027-01-01-s2l.astra63-2.txt",
    ".reply-1201-1.txt", ".reply-1201-2.txt", ".reply-1201-c7.txt", ".reply-1202-c6.txt", ".reply-1203-c10.txt",
    ".reply-1203-c10ref-astra.txt", ".reply-1206-c10jref-astra.txt", ".reply-1207-c10sref-astra.txt",
    ".reply-1208-c10s3ref-astra.txt", ".reply-1209-c10fref-astra.txt", ".reply-1210-c10dref-astra.txt",
    ".reply-1211-c10uref-astra.txt",
]]

# Entries of EXPERIMENTS.md that are published (by identifier), in the order of the source file.
EXPERIMENT_IDS = {
    "LEANC.A", "C10U.1", "C10B.1", "L7.10", "C1.0", "C10D.1", "C10F.1", "C10S3.1", "C10S.1", "C10J.1", "C6C.0",
    "C12.1", "C12.0", "C10.1", "C10.0", "C6.1", "LEAN7.1", "C8.1", "C7.1", "C8.0", "CUBE.1", "CUBE.0",
    "REP.2", "REP.1", "REP.0", "CX.2", "CX.0", "BX.4", "BX.3", "BX.2", "BX.2a", "BX.1", "N5.1", "L8.1", "LADDER.1", "LOW.1", "EDGE.1", "C12.2", "CLT.1", "C5.1", "LOW.2", "C12.3", "LOW.3", "C5.2", "C12.4", "C5.3", "C5.4", "C12.5", "C12.6", "C12.7", "C12.8", "C12.9", "C6C.1", "C12.10", "C12.11", "C12.12", "C6C.2", "C6M.1", "BX.5", "C12.13", "C12.14", "C12.15", "C6A.1", "C12.16", "C12.17", "C6W.1", "C12.18", "C6A.2", "C6C.3", "C6W.2", "C6R.1", "C6R.2", "F12B.0", "C12.19", "C12.20", "C12.21", "C12.22", "C6W.3", "C5.5", "C5.6", "C12.23", "C12.24", "C6W.4", "C6W.5", "C6W.6", "C6A.3", "C12.34", "C6R.3", "C12.35", "C12.36", "C6W.7", "C12.37", "C6W.8", "C12.38", "C12.39", "C12.40", "C6W.9", "C6R.4", "C12.41", "C12.42", "XII15.E1", "XII15.E2", "C12.43", "C12.45", "C12.46", "CUBE.3", "C12.47", "C12.48", "C12.49", "C12.50", "C12.51", "C12.52", "C12.53", "C12.54", "C12.55", "C12.56", "C12.57", "C12.58", "C12.59", "C12.60", "C12.61", "C12.62", "C12.63", "C12.64", "C12.65", "C12.66", "C12.67", "C12.68", "C12.69", "C12.70", "C12.71", "C12.72", "C12.73", "C3.1", "C10.2", "C10.3", "C10.4", "C10.5", "C10.6", "C10.7", "C12.74", "C12.75", "C12.76", "C12.77", "F12S.9", "F12S.10", "F12S.11", "F12S.12", "F12S.13", "F12S.14", "CMP.1", "TB.1", "AG.1", "C6B.1", "C6B.2", "TB.2", "AG.2", "W.1", "W.2", "W.3", "MB.1", "Z3.1", "Z3.2", "Z3.3", "Z3.4", "AG.3", "EX.1", "EX.2", "EX.3", "EX.4", "EX.5", "C1.3", "S23.1", "C2.3", "EX.6", "EX.7", "EX.8", "TB.3", "EX.9", "Z3.5", "EX.10", "EX.11", "C6B.3", "EX.12", "EX.13", "C6B.4", "BX.6", "MB.2", "TB.4", "C1.4", "Z3.6", "BX.7", "TB.5", "C1.5", "BX.8", "EX.14", "TB.6", "EX.15", "TB.7", "EX.16", "TB.8", "EX.17", "TB.9", "SL.1", "BX.9", "SL.2", "F12S.15", "SL.3", "TB.10", "BX.10", "Z12.1", "TB.11", "SL.4", "TB.12", "Z12.2", "Z12.3", "Z12.4", "C4.3", "C4.4", "F12S.16", "F12S.17", "TL.1", "TL.2", "F12S.18", "TL.3", "Z12.5", "TL.4", "F12S.19", "C4.5", "C4.6", "C4.7", "C4.8", "C4.9", "C4.10", "C4.11", "C4.12", "C4.13", "C4.14", "C4.15", "C4.16", "C4.17", "C4.18", "C4.19", "C4.20", "TL.5", "TL.6", "TB.13", "C4.21", "C4.22", "Z12.6", "C4.23", "C4.24", "C4.25", "C4.26", "EX.18", "EX.19", "C4.27", "Z12.7", "EX.20", "EX.21", "Z12.8", "C4.28", "C4.29", "C4.30", "C4.31", "C4.32", "C4.33", "C4.34", "C4.35", "C4.36", "C4.37", "C4.38", "C4.39", "C4.40", "C4.41", "C4.42", "C4.43", "C4.44", "C4.45", "C4.46", "C4.47", "C4.48", "C4.49", "C4.50", "C4.51", "C4.52", "C4.53", "C4.54", "C4.55", "C4.56", "C4.57", "C4.58", "C4.59", "C4.60", "C4.61", "C4.62", "C4.63", "C4.64", "C4.65", "C4.66", "C4.67", "C4.68", "C4.69", "C4.70", "C4.71", "C4.72", "C4.73", "C4.74", "C4.75", "C4.76", "C4.77", "C4.78", "C4.79", "C4.80", "C4.81", "C4.82", "C4.83", "C4.84", "C4.85", "C4.86", "C4.87", "C4.88", "C4.89", "C4.90", "C4.91", "C4.92", "C4.93", "C4.94", "C4.95", "C4.96", "C4.97", "C4.98", "C4.99", "C4.100", "C4.101", "C4.102", "C4.103", "C4.104", "C4.105", "C4.106", "C4.107", "C4.108", "C4.109", "C4.110", "C4.111", "C4.112", "C4.113", "C4.114", "C4.115", "C4.116", "C4.117", "C4.118", "C4.119", "C4.120", "Z12.9", "Z12.10", "Z12.11", "Z12.12", "Z12.13", "Z12.14", "Z12.15", "Z12.16", "Z12.17", "Z12.18", "Z12.19", "Z12.20", "Z12.21", "Z12.22", "F12S.23", "F12S.22", "F12S.21", "F12S.20", "F12S.1", "F12S.2", "F12S.3", "F12S.4", "F12S.5", "F12S.6", "F12S.7", "F12S.8", "C12.55a", "C12.55b", "C12.55c", "C12.25", "C12.28", "C12.29", "C12.30", "C12.31", "C12.32", "C12.33", "C6E.1", "C6E.2", "C12.26", "C5.7", "CLT.2",
}
# Any other entry whose identifier starts with one of these is published too (future work on the same lines).
EXPERIMENT_PREFIXES = ("LEANC.", "C1.", "C2.", "C3.", "C4.", "C5.", "C6.", "C6C.", "C7.", "C8.", "C9.", "C10", "C11.",
                       "C12.", "CUBE.", "LEAN7.", "LEAN610.", "LADDER.", "LOW.", "EDGE.")

SKIP_DIRS = {"__pycache__", "target", ".lake", ".git", "chunks", "audit-checkout"}
SKIP_SUFFIX = (".pyc", ".so", ".pid", ".o")
SKIP_NAMES = {"FOR-DAN.md", "FOR-DAN-JOIN.md"}
# Paths (published form) never copied: work in progress inside a copied directory.
EXCLUDE_PREFIXES = (
    # second batch of 2027-01-02 (pull requests 374, 376, 378): referee and compile files stay out until both reports of each are in
    "contrib-checks/pr374/", "contrib-checks/pr376/", "contrib-checks/pr378/",
    "contrib-checks/compile-2027-01-02b/",
    # Z12.22: the before-repairs copy of the existence report is not published
    "Z12/s2l-e1/S2L-E1-EXISTENCE.before-repairs",
    # Z12.21: the before-repairs copies of the two reports are not published
    "Z12/s2l-a1/S2L-A1-MAJOR.before-repairs", "Z12/s2l-a2/S2L-A2-MINOR.before-repairs",
    # EX.21: referee B's raw per-sum outputs of pull request 184 (2.6 MB; B/sums.c regenerates them, B/summary.txt holds the figures)
    "contrib-checks/pr184/B/out_m2_b10.csv", "contrib-checks/pr184/B/out_m2_b30.csv", "contrib-checks/pr184/B/out_m3_b10.csv", "contrib-checks/pr184/B/out_m3_b30.csv",
    "contrib-checks/pr184/B/out_m4_b10.csv", "contrib-checks/pr184/B/out_m4_b30.csv", "contrib-checks/pr184/B/out_m5_b10.csv", "contrib-checks/pr184/B/out_m5_b30.csv",
    "PUSH24/V/scratch-v-snapshot", "PUSH24/V/BRIEF-LEG.md",
                    # the run 100,001-1,000,000 (C12.9): only its summary files are published, not the
                    # 360 raw per-base outputs (91 MB; RUN-1E6.md regenerates them) nor the progress log
                    "PUSH24/XII6/run1e6/b_", "PUSH24/XII6/run1e6/progress.txt",
                    # XII8: raw outputs (mid.*.out.gz, per-base bridge outputs, the checker's per-prime tables) are not published
                    "PUSH24/XII8/mid.", "PUSH24/XII8/check2/ck_3", "PUSH24/XII8/check2/ck_4", "PUSH24/XII8/check2/ck_8",
                    "PUSH24/XII8/check2/ck_9", "PUSH24/XII8/check2/rt_",
                    "PUSH24/XII8/gapG3.0.out", "PUSH24/XII8/gapG3.1.out", "PUSH24/XII8/fresh89.out",
                    "PUSH24/XII8/check2/bridge_ck.out",
                    # XII9: per-digit kill-test dumps, the variant-cut run rd65/, the checker's JSON copies of the author's run
                    "PUSH24/XII9/kt_low.", "PUSH24/XII9/rd65/", "PUSH24/XII9/check2/author_rd",
                    # XII10: raw per-prime and per-digit outputs (the inputs/outputs of Computation X and the bridge, the checker's raw dumps)
                    "PUSH24/XII10/exc_digits.in", "PUSH24/XII10/exc.out", "PUSH24/XII10/exc_probe.S.out",
                    "PUSH24/XII10/check2/out/br_c41", "PUSH24/XII10/check2/out/C1.out", "PUSH24/XII10/check2/out/C2.out",
                    "PUSH24/XII10/check2/out/ends.out", "PUSH24/XII10/check2/out/fac.out", "PUSH24/XII10/check2/out/myexc_digits",
                    "PUSH24/XII10/check2/out/near.",
                    "ADVISOR/2026-12-14-c12smooth-tests/ev/", "ADVISOR/2026-12-14-c12smooth2-tests/ev/",
                    "PUSH24/XII13/rangeA/merged.t",
                    "F6A/scratch-6a-snapshot/", "F6A/BRIEF-LEG.md", "F6A/ar-work/", "F6A/ct-work/",
                    "F12B/scratch-12b-snapshot/", "F12B/BRIEF-LEG.md",
                    "F12C/scratch-12c-snapshot/", "F12C/BRIEF-LEG.md", "F12C/ASSESSMENT.md",
                    # process listings of the second machine with a login name: never public
                    "contrib-checks/pr204/B/run2.out",
                    # an empty output file of a run that hit its timeout
                    "contrib-checks/pr202/A/out.txt",
                    "contrib-checks/BRIEF-RECOMP.md",
                    # it rebuilds the outside package's modified tree from a patch that is not public (same rule as Z12/n12-refA/port.py)
                    "contrib-checks/pr200/A/port.py",
                    "F12S/BRIEF-DESIGN.md", "F12S/BRIEF-LEG.md", "F12S/BRIEF-C43.md", "F12S/sketch/",   # design briefs, sketches with sorry
                    "F12S/l0c-work/", "F12S/l0d-work/", "F12S/l0e-work/", "F12S/c43-l0b-work/", "F12S/c57e-work/",   # provers' work directories
                    "F12S/audit7-work/", "F12S/audit8-work/", "F12S/audit9-work/", "F12S/audit10-work/",   # the INT7–INT10 auditors' evidence
                    "F12S/design6-work/", "F12S/e0-work/", "F12S/DESIGN-ROUND6.md", "F12S/r6-work/", "F12S/BRIEF-LEG6.md", "F12S/design7-work/", "F12S/DESIGN-ROUND7.md", "F12S/BRIEF-LEG7.md", "F12S/r7-work/",   # the Lean line of 2026-12-23, still running
                    "EX/q10/Q-CUBES-TWOSIDED.pre-repair.md",   # (P6 parts A and B lifted with BX.9 and BX.10)
                    "EX/BRIEF-3.md",
                    "F12S/DESIGN-ROUND8.md", "F12S/design8-work/", "F12S/BRIEF-LEG8.md", "F12S/r8-work/", "TL/BRIEF.md",   # running or unrefereed
                    "F12S/audit11-work/", "F12S/audit12-work/", "F12S/audit13-work/", "F12S/audit14-work/", "F12S/audit15-work/", "F12S/BRIEF-INT11.md", "F12S/BRIEF-LEG10.md", "F12S/DESIGN-ROUND10.md", "F12S/design10-work/", "F12S/r10-work/",
                    "F12S/BRIEF-DESIGN11.md", "F12S/design11-work/", "F12S/design12-work/", "F12S/DESIGN-ROUND11.md", "F12S/DESIGN-ROUND12.md", "F12S/DESIGN-ROUND13", "F12S/design13", "F12S/BRIEF-DESIGN13", "F12S/DESIGN-ROUND14", "F12S/design14", "F12S/BRIEF-DESIGN14", "F12S/DESIGN-ROUND15", "F12S/design15", "F12S/BRIEF-DESIGN15", "F12S/BRIEF-INT13", "F12S/audit2", "W3/BRIEF", "F12S/int13-doc-work", "F12S/P·√P", "W3/c4q/C4-Q.before-repairs.md", "W3/c4qs/C4-QS.before-repairs.md", "W3/tl2q-bp/TL-2Q-BP.before-repairs.md", "W3/H1-", "W3/ha", "W3/hb", "W3/hc", "Z12/audit-lean/gen39/", "F12S/BRIEF-LEG1", "F12S/audit1", "F12S/r1", "F12S/conj12s-audit8", "F12S/conj12s-audit9", "F12S/conj12s-audit1",   # later package audits (audit8 to audit19; audit to audit7 are public)   # wave 3 (2026-12-24): nothing recorded; Z12/: the outside proof of conjectures 1 and 2 (clone, brief, reports in progress)
                    "F12S/DESIGN-ROUND9.md", "F12S/design9-work/", "F12S/BRIEF-LEG9.md", "F12S/r9-work/",   # Lean rounds 6-9, audits (sketch/ and r6/r7/r8-work already excluded)
                    "W2/p1t-even/estimate", "W2/p1t-even/tree5",   # the level-5 gap batch (gap/, RUNNING.md, run_gap*.sh lifted with TB.10)
                    "EX/q9/src", "EX/q9/txt",   # downloaded papers and their text: never published
                    "contrib-checks/pr132/B/elines_hits.txt",
                    "contrib-checks/pr157/B/keys_rows_bits.txt",
                    "MB/PROOF-checked-2026-12-22.md",   # the pre-revision copy of MB/PROOF.md   # raw output, 1.4 MB
                    "PUSH24/XII6/run2/sample1pct/run1_lines.txt.gz",   # the first run's extracted lines (raw)
                    "contrib-checks/pr138/B/certify591.out", "contrib-checks/pr138/B/upper.out",   # raw outputs, 1.9 MB, 2.1 MB
                    "contrib-checks/pr144/B/out/e20k.out", "contrib-checks/pr144/B/out/keyw.txt",   # raw outputs, 1.8 MB, 2.9 MB
                    "contrib-checks/pr144/B/out/r20k.out", "contrib-checks/pr144/B/out/cov_all2.txt",   # raw outputs, 1.8 MB, 1.1 MB   # 3.8 MB raw hit list (referee B, pull request 132)
                      # the INT7 auditor's evidence (not published, by the practice for this round)
                    # run 2 (C12.81): published except raw outputs and mutant sources
                    "PUSH24/XII6/run2/out/", "PUSH24/XII6/run2/v2/mut/", "PUSH24/XII6/run2/v3/mut/",
                    "PUSH24/XII6/run2/v2/pred1.out", "PUSH24/XII6/run2/v2/plain_run_101_3000.out",
                                        "contrib-checks/BRIEF-CHECK.md",
                    # readings and designs in progress since 2026-12-15 02:50 (remove each when its report is in and read):
                    
                    
                    
                    
                    
                    "PUSH24/BRIEF-READING.md", "F6R/scratch-6rb-snapshot/", "F6R/scratch-6rb-logs/",
                    "F6X/scratch-6x-snapshot/", "F6X/scratch-6x-logs/",
                    "F6P/scratch/", "F6P/conj6p/NOTES.md", 
                    "contrib-checks/pr54/B/c_14.txt", "contrib-checks/pr54/B/c_15.txt", "contrib-checks/pr54/B/c_16.txt", "contrib-checks/pr54/B/c_17.txt",
                    "contrib-checks/pr58/B/e23.out", "contrib-checks/pr58/B/e24.out",
                    "contrib-checks/pr64/B/sweep_25000.out.gz",   # raw output, 2.6 MB
                    "contrib-checks/pr84/B/small.out", "contrib-checks/pr88/B/m4_outputs.tgz",   # raw outputs, 5.4 MB, 12.8 MB
                    "contrib-checks/pr90/B/out_b.txt", "contrib-checks/pr90/B/jobs_b.txt", "contrib-checks/pr90/B/jobs_a.txt", "contrib-checks/pr90/B/out_a_full.txt",   # raw outputs, 5.7, 6.2, 7.4, 6.8 MB
                    "contrib-checks/pr94/B/m4_outputs.tgz", "contrib-checks/pr96/B/classify_elines.txt",   # raw outputs, 1.4 MB, 2.9 MB
                    "contrib-checks/pr100/B/m4-results.tar.gz", "contrib-checks/pr100/B/m4/g_zero.txt",   # raw outputs, 1.3 MB, 1.2 MB
                      # 3.0, 3.1 MB raw outputs (C12.41)   # 2.1–18.4 MB raw outputs (C12.39)
                      # NOTES: placeholders and an internal plan
                    "F6R/BRIEF-LEG.md",
                    # the empty output of a run the referee stopped unfinished (C4.42)
                    "contrib-checks/pr216/B/t3_b60prog40.out",
                    # the second audit's list of declaration names (925 KB; the report does not cite it)
                    "Z12/audit-fam2/eventeo-logs/projnames.tsv",
                    # referee work in progress since 2026-12-15 04:58 (remove each pair when both reports are in and read):
                    "F12S/conj12s/",   # pinned to the audited INT11 copy below
                    )

# Round 131 (2026-12-25): the pin moved to the tree audited in INT13 (F12S.23), snapshotted by the recorder at 17:34 UTC to
# RECORDER-SCRATCH/conj12s-int13/ (1,810 files; every row of int-tools/MANIFEST-INT13.tsv and of the auditor's pinned list matches).
# The INT12 and INT11 snapshots stay on disk.
# Round 115 (2026-12-24): the pin moved to the tree audited in INT12 (F12S.19), snapshotted by the recorder at 17:29 UTC to
# RECORDER-SCRATCH/conj12s-int12/ (1,319 files; every row of int-tools/MANIFEST-INT12.tsv matches). The INT11 snapshot stays on disk.
# Round 110 (2026-12-24): the published package F12S/conj12s/ was the tree audited in INT11 (F12S.16), snapshotted by the
# director at 08:57 UTC to RECORDER-SCRATCH/conj12s-int11/ (1,135 files; the final AUDIT-INT11.md copied over it at round 110).
# The working tree will change with round 11's integration, which is not audited; the public copy stays the audited one.
# Files are copied one by one (file entries are not subject to EXCLUDE_PREFIXES). To move: replace the snapshot and the path.
_PIN = SRC / "RECORDER-SCRATCH/conj12s-int13"
COPY += [(str(_p.relative_to(SRC)), "F12S/conj12s/" + str(_p.relative_to(_PIN))) for _p in sorted(_PIN.rglob("*")) if _p.is_file()]
TRANSFORM_SUFFIX = (".md", ".py", ".sh")          # documentation and scripts: paths and names are rewritten
NEVER_TRANSFORM_DIRS = ("F12S/conj12s/Lumen/", "F12S/conj12s/WeylTop", "F12S/conj12s/F12/", "LEAN7/pkg/", "LEANC/weyl-top/WeylTop", "LEANC/digitsum", "LEAN610/conj10/Conj10", "LEAN610/conj6/Conj6",
                         "PUSH24/L/ladder/Ladder", "PUSH24/T/digitsum-low/WeylLow",
                         "PUSH24/T/digitsum-low/DigitSumLow", "PUSH24/E/edge/Edge",
                         "PUSH24/V/knice/KNice5",
                         "F5/conj5/Conj5", "F5/conj5/Check.lean", "F5/conj5/lakefile.toml",
                         "F5/conj5/lake-manifest.json", "F5/conj5/lean-toolchain",
                         "F12/conj12p/F12", "F12/conj12p/Check.lean", "F12/conj12p/lakefile.toml",
                         "F12/conj12p/lake-manifest.json", "F12/conj12p/lean-toolchain", "F12/conj12p/audit/Audit.lean",
                         "F6A/conj6a/F6A/", "F6A/conj6a/F6A.lean", "F6A/conj6a/Check.lean", "F6A/conj6a/lakefile.toml",
                         "F6A/conj6a/lake-manifest.json", "F6A/conj6a/lean-toolchain", "F6A/conj6a/audit/Audit.lean",
                         "F6A/conj6a/audit/Audit2.lean",
                         "F6K/conj6k/C6K/", "F6K/conj6k/Check.lean", "F6K/conj6k/lakefile.toml", "F6K/conj6k/lake-manifest.json",
                         "F6K/conj6k/lean-toolchain", "F6K/conj6k/audit/Audit.lean", "F6K/conj6k/audit/EvalTests.lean",
                         "F6X/conj6x/F6X/", "F6X/conj6x/F6X.lean", "F6X/conj6x/Check.lean", "F6X/conj6x/lakefile.toml",
                         "F6X/conj6x/lake-manifest.json", "F6X/conj6x/lean-toolchain", "F6X/conj6x-audit/Audit.lean",
                         "F6X/conj6x-audit/Diag-elaborator-limit.lean",
                         "F6P/conj6p/F6P/", "F6P/conj6p/F6P.lean", "F6P/conj6p/Check.lean", "F6P/conj6p/lakefile.toml",
                         "F6P/conj6p/lake-manifest.json", "F6P/conj6p/lean-toolchain", "F6P/conj6p-audit/Audit.lean",
                         "F6K2/conj6k2/C6K2/", "F6K2/conj6k2/Check.lean", "F6K2/conj6k2/lakefile.toml",
                         "F6K2/conj6k2/lake-manifest.json", "F6K2/conj6k2/lean-toolchain", "F6K2/conj6k2-audit/Audit.lean",
                         "F6K2/conj6k2-audit/EvalTests.lean",
                         "F6K2/conj6k2-26/C6K2/", "F6K2/conj6k2-26/Check.lean", "F6K2/conj6k2-26/Check26.lean",
                         "F6K2/conj6k2-26/lakefile.toml", "F6K2/conj6k2-26/lake-manifest.json", "F6K2/conj6k2-26/lean-toolchain",
                         "F6K2/conj6k2-26-audit/Audit26.lean", "F6K2/conj6k2-26-audit/EvalTests21.lean",
                         "F6K2/conj6k2-26-audit/EvalTests26.lean",
                         "F6K2/conj6k2-27/C6K2/", "F6K2/conj6k2-27/Check.lean", "F6K2/conj6k2-27/Check26.lean", "F6K2/conj6k2-27/Check27.lean",
                         "F6K2/conj6k2-27/lakefile.toml", "F6K2/conj6k2-27/lake-manifest.json", "F6K2/conj6k2-27/lean-toolchain",
                         "F6FULL/conj6full/Conj6Full/", "F6FULL/conj6full/Check.lean", "F6FULL/conj6full/lean-toolchain",
                         "F6FULL/conj6full-audit/AuditFull.lean", "F6FULL/conj6full-audit/Audit27.lean",
                         "F6FULL/conj6full-audit/AuditRoot27.lean", "F6FULL/conj6full-audit/EvalTests21.lean",
                         "F6FULL/conj6full-audit/upstream-2c578d2/",
                         "F6R/lean/", "F6R/s0-work/", "F6R/conj6r/F6R/", "F6R/conj6r/F6R.lean", "F6R/conj6r/Check.lean",
                         "F6R/conj6r/lakefile.toml", "F6R/conj6r/lake-manifest.json", "F6R/conj6r/lean-toolchain",
                         "F6R/conj6r/audit/Audit.lean", "F6R/conj6r/audit/Extract.lean",
                         "F12B/conj12b/F12B/", "F12B/conj12b/F12B.lean", "F12B/conj12b/Check.lean", "F12B/conj12b/lakefile.toml",
                         "F12B/conj12b/lake-manifest.json", "F12B/conj12b/lean-toolchain",
                         "F12B/conj12b/audit/Audit.lean",
                         "F6W/conj6w/src/", "F6W/conj6w/Check.lean", "F6W/conj6w/lakefile.toml", "F6W/conj6w/lake-manifest.json",
                         "F6W/conj6w/lean-toolchain", "F6W/conj6w/audit/Audit.lean",
                         "F6W2/conj6w2/src/", "F6W2/conj6w2/Check.lean", "F6W2/conj6w2/lakefile.toml", "F6W2/conj6w2/lake-manifest.json",
                         "F6W2/conj6w2/lean-toolchain", "F6W2/conj6w2/audit/Audit.lean",
                         "F5C/conj5c/F5C/", "F5C/conj5c/F5C.lean", "F5C/conj5c/Check.lean", "F5C/conj5c/lakefile.toml",
                         "F5C/conj5c/lake-manifest.json", "F5C/conj5c/lean-toolchain", "F5C/conj5c/audit/Audit.lean",
                         "F5B/conj5b/F5B/", "F5B/conj5b/F5B.lean", "F5B/conj5b/Check.lean", "F5B/conj5b/lakefile.toml",
                         "F5B/conj5b/lake-manifest.json", "F5B/conj5b/lean-toolchain", "F5B/conj5b/audit/Audit.lean",
                         "F12C/conj12c/F12C/", "F12C/conj12c/F12C.lean", "F12C/conj12c/Check.lean", "F12C/conj12c/lakefile.toml",
                         "F12C/conj12c/lake-manifest.json", "F12C/conj12c/lean-toolchain", "F12C/conj12c/audit/Audit.lean")   # Lean sources stay byte-identical


def is_binary(path: Path) -> bool:
    with open(path, "rb") as f:
        head = f.read(4096)
    return head.startswith(b"\x7fELF") or head[:4] in (b"\xcf\xfa\xed\xfe", b"\xca\xfe\xba\xbe") or b"\0" in head


MODEL = r"(?:Opus|Sonnet|Haiku|Fable)"


def _article(m):
    art, word = m.group(1), m.group(2)
    vowel = word[0].lower() in "aeiou"
    base = "an" if vowel else "a"
    return (base.capitalize() if art[0].isupper() else base) + " " + word


RULES = [
    # layout
    (re.compile(r"DAN12/FOR-DAN\.md|FOR-DAN\.md"), "FINDINGS.md"),
    (re.compile(r"DAN12/README\.md"), "README.md"),
    (re.compile(r"DAN12/"), ""),
    (re.compile(r"\(DAN12\)"), "(the niceness conjectures)"),
    (re.compile(r" of DAN12\b"), ""),
    (re.compile(r"\bDAN12\b"), "the niceness conjectures"),
    (re.compile(r"PUBLIC/DEAD-ENDS\.md"), "DEAD-ENDS.md"),
    # an internal review outside this repository (CUBE/README.md)
    (re.compile(r"\(see the\s+review, `\.\./2026-11-external/dan-1130-REVIEW\.md`\)"),
     '(see FINDINGS.md, "Conjecture 4 cannot deliver the payoff its text claims")'),
    (re.compile(r"`~/claude/runs/cube-1130/`"), "a run directory on the M4"),
    # accounts and home directories
    (re.compile(r"justin@mayalaran"), "m4"),
    (re.compile(r'\$3=="justin"'), '$3==USER'),   # the M4 login in an awk filter (ASSIGNMENTS-2026-12-26.md)
    (re.compile(r"claude@eventeo"), "eventeo"),
    (re.compile(r"/home/claude/"), "~/"),
    (re.compile(r"/home/claude\b"), "the home directory"),
    (re.compile(r"/Users/justin/"), "~/"),
    # people
    (re.compile(r"\bthe user's\b"), "the project owner's"),
    (re.compile(r"\bThe user's\b"), "The project owner's"),
    # "the user <outside account name>" names an outside submitter, not the project owner: left as written
    (re.compile(r"\bthe user\b(?! (?:perfperfperf|zeolite311)\b)"), "the project owner"),
    (re.compile(r"\bThe user\b(?! (?:perfperfperf|zeolite311)\b)"), "The project owner"),
    (re.compile(r"\bthe document for (?:Dan|him)\b"), "the findings document"),
    (re.compile(r"\bThe document for (?:Dan|him)\b"), "The findings document"),
    # the private copy of the findings document
    (re.compile(r",? and the Claude doc(?: \(rev \d+\))?"), ""),
    (re.compile(r"; the Claude doc(?: \(rev \d+\))?[^.;\n]*"), ""),
    (re.compile(r", the Claude doc(?: \(rev \d+\))?"), ""),
    (re.compile(r"`FINDINGS\.md` and a Claude doc of the same content"), "`FINDINGS.md`"),
    # which model ran which agent is not recorded here
    (re.compile(r"\bChecker: " + MODEL + r", "), "Checker: an agent, "),
    (re.compile(r"\b(a|an|A|An) " + MODEL + r" (\w+)"), _article),
    (re.compile(r" ?\(" + MODEL + r"\)"), ""),
    (re.compile(r" ?\(Claude " + MODEL + r"(?: \d+(?:\.\d+)?)?\)"), ""),
    (re.compile(r"\(" + MODEL + r" \d+(?:\.\d+)?, "), "("),
    (re.compile(r"\(" + MODEL + r", "), "("),
    (re.compile(r"\(" + MODEL + r"; "), "("),
    (re.compile(r"`ASSESS/conj5all/Conj5All\.lean`"), "a target statement file (not published)"),
    (re.compile(r"`ASSESS/CONJ5-ALL\.md`"), "an internal assessment (not published)"),
    (re.compile(r"`?ADVISOR/2026-12-16-c12uniform[A-Za-z0-9_.\-]*`?"), "an outside consultation (not published)"),
    (re.compile(r"\(`ASSESS/[A-Za-z0-9_./-]+`(?:, `ASSESS/[A-Za-z0-9_./-]+`)*\)"), "(an internal note, not published)"),
    (re.compile(r"`?ASSESS/[A-Za-z0-9_./-]*[A-Za-z0-9_/-]`?"), "an internal note (not published)"),
    (re.compile(r"`scratch-6k2/?`"), "another scratch directory"),
    (re.compile(r"\b" + MODEL + r" (agent|agents|engineer|formaliser|formalisers|auditor|checker|reviewer|prover|runner|runners)\b"), r"\1"),
    (re.compile(r"(?<=\w) " + MODEL + r"\b(?! \d)"), ""),
]
# Applied to every published text file except Lean sources (outputs and logs keep everything else).
HOME_RULES = [
    (re.compile(r"ASSESS/[A-Za-z0-9_./-]*[A-Za-z0-9_/-]"), "an internal note (not published)"),
    (re.compile(r"/home/claude/projects/nice/scratchpad/2026-10-research-program/DAN12/"), ""),
    (re.compile(r"/home/claude/projects/nice/scratchpad/2026-10-research-program/"), ""),
    (re.compile(r"justin@mayalaran"), "m4"),
    (re.compile(r'\$3=="justin"'), '$3==USER'),   # the M4 login in an awk filter (ASSIGNMENTS-2026-12-26.md)
    (re.compile(r"/home/claude/"), "~/"),
    (re.compile(r"/Users/justin/"), "~/"),
]
LINE_DROPS = [
    re.compile(r"^- \*\*Models:\*\*"),
]

# A published text file may not contain any of these (after the rewriting above).
FORBIDDEN = [
    r"\bjustin", r"pesto\.email", r"sk-or-", r"gh[opsu]_[A-Za-z0-9]{20}", r"ntfy\.sh", r"\btrig_0", r"\bsession_0",
    r"/home/claude", r"/Users/", r"\b(?:Opus|Sonnet|Haiku|Fable)\b", r"[Mm]anifold\.markets", r"\bManifold\b",
    r"\b100\.(?:6[4-9]|[7-9]\d|1[01]\d|12[0-7])\.\d+\.\d+\b", r"OPENROUTER_API_KEY", r"BEGIN [A-Z ]*PRIVATE KEY",
]
FORBIDDEN_RE = re.compile("|".join(f"(?:{p})" for p in FORBIDDEN))
# Reported for a human look, not fatal.
WATCH_RE = re.compile(r"Claude doc|\bfor Dan\b|\bto Dan\b|\byour\b|\bhis agent\b")


def transform(text: str) -> str:
    out = []
    for line in text.split("\n"):
        if any(r.search(line) for r in LINE_DROPS):
            continue
        out.append(line)
    text = "\n".join(out)
    for rx, repl in RULES:
        text = rx.sub(repl, text)
    return text


def never_transform(rel: str) -> bool:
    return any(rel.startswith(d) for d in NEVER_TRANSFORM_DIRS) or (rel.startswith("contrib-checks/") and rel.endswith(".lean"))


def wants_transform(rel: str) -> bool:
    if never_transform(rel):
        return False
    return rel.endswith(TRANSFORM_SUFFIX) or rel == "EXPERIMENTS.md"


def copy_file(src: Path, dst: Path, rel: str):
    dst.parent.mkdir(parents=True, exist_ok=True)
    if wants_transform(rel):
        try:
            text = src.read_text(encoding="utf-8")
        except UnicodeDecodeError:
            shutil.copy2(src, dst)
            return
        dst.write_text(transform(text), encoding="utf-8")
        shutil.copymode(src, dst)
    elif not never_transform(rel) and src.stat().st_size < 2_000_000:
        try:
            text = src.read_text(encoding="utf-8")
        except UnicodeDecodeError:
            shutil.copy2(src, dst)
            return
        new = text
        for rx, repl in HOME_RULES:
            new = rx.sub(repl, new)
        if new == text:
            shutil.copy2(src, dst)
        else:
            dst.write_text(new, encoding="utf-8")
            shutil.copymode(src, dst)
    else:
        shutil.copy2(src, dst)


def copy_tree(stage: Path):
    skipped = []
    for s, d in COPY:
        sp = SRC / s
        if not sp.exists():
            sys.exit(f"missing source: {s}")
        if sp.is_file():
            copy_file(sp, stage / d, d)
            continue
        for root, dirs, files in os.walk(sp):
            dirs[:] = sorted(x for x in dirs if x not in SKIP_DIRS)
            for name in sorted(files):
                p = Path(root) / name
                rel = d + "/" + str(p.relative_to(sp))
                if rel.startswith(EXCLUDE_PREFIXES):
                    continue
                if p.is_symlink() or name in SKIP_NAMES or name.endswith(SKIP_SUFFIX):
                    skipped.append(rel)
                    continue
                if p.stat().st_size > 5_000_000:
                    skipped.append(rel + " (over 5 MB)")
                    continue
                if not name.endswith((".md", ".py", ".sh", ".c", ".lean", ".toml", ".json", ".txt", ".out", ".log",
                                      ".err", ".sums")) and is_binary(p):
                    skipped.append(rel + " (binary)")
                    continue
                copy_file(p, stage / rel, rel)
    return skipped


def chunks_archive(stage: Path):
    """C12's per-base output: 100 text files of 0.4 MB, published as one xz archive (kept when unchanged)."""
    src = SRC / "DAN12/C12/chunks"
    files = sorted(p for p in src.iterdir() if p.is_file())
    h = hashlib.sha256()
    for p in files:
        h.update(p.name.encode()); h.update(b"\0"); h.update(p.read_bytes())
    digest = h.hexdigest()
    dst, tag = stage / "C12/chunks.tar.xz", stage / "C12/chunks.tar.xz.source-sha256"
    old, oldtag = OUT / "C12/chunks.tar.xz", OUT / "C12/chunks.tar.xz.source-sha256"
    if old.exists() and oldtag.exists() and oldtag.read_text().split()[0] == digest:
        shutil.copy2(old, dst)
    else:
        buf = io.BytesIO()
        with tarfile.open(fileobj=buf, mode="w") as tar:
            for p in files:
                ti = tarfile.TarInfo("chunks/" + p.name)
                data = p.read_bytes()
                ti.size, ti.mtime, ti.mode = len(data), 0, 0o644
                tar.addfile(ti, io.BytesIO(data))
        dst.write_bytes(lzma.compress(buf.getvalue(), preset=6))
    tag.write_text(f"{digest}  sha256 over name and content of the {len(files)} files of chunks/, in name order\n")


def experiments(stage: Path):
    text = (SRC / "EXPERIMENTS.md").read_text(encoding="utf-8")
    parts = re.split(r"(?m)^(?=## )", text)
    kept, ids = [], []
    for part in parts[1:]:
        m = re.match(r"## ([A-Z0-9]+\.[0-9A-Za-z]+) ", part)
        if not m:
            continue
        ident = m.group(1)
        if ident in EXPERIMENT_IDS or ident.startswith(EXPERIMENT_PREFIXES):
            kept.append(part.rstrip("\n") + "\n")
            ids.append(ident)
    head = (
        "# Experiment records\n\n"
        "The laboratory record of each experiment behind this repository, newest first: what was asked, the\n"
        "commands, the numbers, the verdict. These are entries of the research program's notebook, published as\n"
        "written apart from mechanical edits; entries on other subjects are left out. Identifiers (for example\n"
        "`C10D.1`) are the ones the other files cite. See the README for the vocabulary.\n\n"
    )
    (stage / "EXPERIMENTS.md").write_text(transform(head + "\n".join(kept)), encoding="utf-8")
    return ids


def findings(stage: Path):
    text = (SRC / "DAN12/FOR-DAN.md").read_text(encoding="utf-8")
    cut = text.index("## What is closed")
    head = (SRC / "PUBLIC/FINDINGS-HEAD.md").read_text(encoding="utf-8")
    (stage / "FINDINGS.md").write_text(transform(head.rstrip("\n") + "\n\n" + text[cut:]), encoding="utf-8")


def handwritten(stage: Path, date: str):
    readme = (SRC / "PUBLIC/README.md").read_text(encoding="utf-8").replace("@DATE@", date)
    (stage / "README.md").write_text(readme, encoding="utf-8")
    shutil.copy2(SRC / "PUBLIC/DEAD-ENDS.md", stage / "DEAD-ENDS.md")
    shutil.copy2(SRC / "PUBLIC/CONTRIBUTING.md", stage / "CONTRIBUTING.md")
    shutil.copy2(SRC / "PUBLIC/OPEN.md", stage / "OPEN.md")
    shutil.copy2(SRC / "PUBLIC/RESULTS.md", stage / "RESULTS.md")   # RESULTS-CHECK.md, RESULTS-SOURCES.md, results-check/ stay unpublished
    shutil.copy2(SRC / "PUBLIC/LICENSE", stage / "LICENSE")
    (stage / ".gitignore").write_text(".lake/\n__pycache__/\ntarget/\n*.pyc\n", encoding="utf-8")


def text_files(root: Path):
    for p in sorted(root.rglob("*")):
        if p.is_file() and ".git" not in p.relative_to(root).parts and p.suffix != ".xz":
            try:
                yield p, p.read_text(encoding="utf-8")
            except UnicodeDecodeError:
                continue


def lint(stage: Path):
    bad, watch = [], []
    for p, text in text_files(stage):
        rel = str(p.relative_to(stage))
        for i, line in enumerate(text.split("\n"), 1):
            m = FORBIDDEN_RE.search(line)
            if m:
                bad.append(f"{rel}:{i}: [{m.group(0)}] {line.strip()[:150]}")
            if rel in ("README.md", "FINDINGS.md", "DEAD-ENDS.md") or rel == "EXPERIMENTS.md":
                w = WATCH_RE.search(line)
                if w:
                    watch.append(f"{rel}:{i}: [{w.group(0)}] {line.strip()[:150]}")
    return bad, watch


PATH_RE = re.compile(r"`((?:\.\./)?[A-Za-z0-9_.\-]+(?:/[A-Za-z0-9_.\-*<>]+)*\.(?:md|py|c|sh|txt|out|lean|json|toml))`")


def dangling(stage: Path):
    """Backticked file paths in the top-level documents that do not exist in the published tree."""
    miss = {}
    for name in ("README.md", "FINDINGS.md", "DEAD-ENDS.md", "EXPERIMENTS.md", "OPEN.md", "CONTRIBUTING.md"):
        text = (stage / name).read_text(encoding="utf-8")
        for m in PATH_RE.finditer(text):
            ref = m.group(1)
            if "*" in ref or "<" in ref or "/" not in ref or ref.startswith("conjectures/"):
                continue
            if not (stage / ref).exists():
                miss.setdefault(ref, set()).add(name)
    return miss


def run(cmd, **kw):
    return subprocess.run(cmd, check=True, text=True, capture_output=True, **kw).stdout


CONTRIB_README = """# Contributions

Pull requests add files only under `contrib/<name>/<topic>/`; this directory is never overwritten by the generator.
Rules, standards and what happens to a contribution: see `CONTRIBUTING.md`; open items: `OPEN.md`.
"""


def sync_remote():
    """Fast-forward the working copy to origin/main; stop (changing nothing) when that is impossible."""
    r = subprocess.run(["git", "-C", str(OUT), "fetch", "-q", "origin", "main"], text=True, capture_output=True)
    if r.returncode != 0:
        sys.exit(f"publish: git fetch origin main failed; nothing changed\n{r.stderr.strip()}")
    remote = run(["git", "-C", str(OUT), "rev-parse", "FETCH_HEAD"]).strip()
    r = subprocess.run(["git", "-C", str(OUT), "rev-parse", "--verify", "-q", "HEAD"], text=True, capture_output=True)
    head = r.stdout.strip()
    if not head or head == remote:
        return
    def ancestor(a, b):
        return subprocess.run(["git", "-C", str(OUT), "merge-base", "--is-ancestor", a, b]).returncode == 0
    if ancestor(remote, head):
        return                                   # local commits not yet pushed: nothing to bring in
    if not ancestor(head, remote):
        sys.exit("publish: the working copy and origin/main have diverged; a fast-forward is impossible; nothing "
                 "changed. Resolve by hand (the remote holds merged contributions: do not force-push).")
    if run(["git", "-C", str(OUT), "status", "--porcelain"]).strip():
        sys.exit(f"publish: origin/main is ahead and {OUT} has uncommitted changes (from an earlier dry run?); "
                 f"nothing changed. Discard them with `git -C {OUT} checkout -- . && git -C {OUT} clean -fd -e contrib/` "
                 "(the generator rebuilds them) and rerun.")
    run(["git", "-C", str(OUT), "merge", "-q", "--ff-only", remote])
    print("publish: fast-forwarded the working copy to origin/main", remote[:7])


def ensure_contrib():
    readme = OUT / "contrib" / "README.md"
    if not readme.exists():
        readme.parent.mkdir(parents=True, exist_ok=True)
        readme.write_text(CONTRIB_README, encoding="utf-8")


def main():
    args = sys.argv[1:]
    fetch = "--no-fetch" not in args
    args = [a for a in args if a != "--no-fetch"]
    push_msg = None
    if args and args[0] == "--push":
        push_msg = args[1] if len(args) > 1 else "update"
        if not fetch:
            sys.exit("publish: --push needs the fetch; do not combine it with --no-fetch")
    if not (OUT / ".git").is_dir():
        sys.exit(f"{OUT} is not a git working copy; create it first (git init, remote origin {REMOTE})")
    url = run(["git", "-C", str(OUT), "remote", "get-url", "origin"]).strip()
    if "niceness-conjectures" not in url:
        sys.exit(f"refusing to write into {OUT}: its origin is {url}")
    if fetch:
        sync_remote()
    else:
        print("publish: --no-fetch: the working copy was not compared with origin/main")
    date = run(["date", "-u", "+%Y-%m-%d"]).strip()
    with tempfile.TemporaryDirectory(prefix="nc-stage-", dir=os.path.expanduser("~/.cache/nc-stage")) as tmp:  # on disk: /tmp is RAM-backed and shared
        stage = Path(tmp)
        skipped = copy_tree(stage)
        chunks_archive(stage)
        ids = experiments(stage)
        findings(stage)
        handwritten(stage, date)
        bad, watch = lint(stage)
        miss = dangling(stage)
        nfiles = sum(1 for p in stage.rglob("*") if p.is_file())
        size = sum(p.stat().st_size for p in stage.rglob("*") if p.is_file())
        print(f"staged {nfiles} files, {size/1e6:.1f} MB; {len(skipped)} skipped; {len(ids)} experiment entries")
        if os.environ.get("NC_VERBOSE"):
            for s in skipped:
                print("  skipped", s)
        if watch:
            print(f"watch list ({len(watch)}):")
            for w in watch[:60]:
                print("  ", w)
        if miss:
            print(f"paths cited in the top-level documents that are not published ({len(miss)}):")
            for ref in sorted(miss):
                print("  ", ref, "<-", ", ".join(sorted(miss[ref])))
        if bad:
            print(f"FORBIDDEN patterns ({len(bad)}); nothing written:")
            for b in bad[:200]:
                print("  ", b)
            sys.exit(1)
        subprocess.run(["rsync", "-a", "--delete", "--exclude", ".git", "--exclude", "/contrib/", f"{stage}/", f"{OUT}/"],
                       check=True)  # contrib/ is excluded: rsync neither deletes nor overwrites it
    ensure_contrib()
    status = run(["git", "-C", str(OUT), "status", "--short"])
    print(f"working copy: {len(status.splitlines())} paths changed")
    if push_msg is None:
        print("built; not committed (use --push \"message\")")
        return
    if not status.strip():
        print("publish: no changes")
        return
    subprocess.run(["git", "-C", str(OUT), "add", "-A"], check=True)
    msg = push_msg + "\n\nCo-Authored-By: Claude Fable 5.2 <noreply@anthropic.com>\n"
    subprocess.run(["git", "-C", str(OUT), "commit", "-q", "-m", msg], check=True)
    for i in range(5):
        r = subprocess.run(["git", "-C", str(OUT), "push", "-q", "-u", "origin", "main"])
        if r.returncode == 0:
            print("publish: pushed", run(["git", "-C", str(OUT), "rev-parse", "--short", "HEAD"]).strip())
            return
        subprocess.run(["sleep", str(2 ** (i + 1))])
    sys.exit("publish: push failed after retries")


if __name__ == "__main__":
    main()
