import sys; sys.path.insert(0, "/home/claude/projects/nice/scratchpad/2026-10-research-program/RECORDER-SCRATCH")
from cs_lib import Doc
d = Doc("DAN12/FOR-DAN.md")
def R(o, n, note): d.rep(o, n, True, note=note)
R("**From 10¹⁶ and 10¹⁴: conjecture 12 open only for 16,000,000 < b − 1 < 10¹⁴ (contributed by Lumen,",
  "**From 10¹⁶ and 10¹⁴: no nice two-run number for b − 1 ≥ 10¹⁴ (contributed by Lumen,", "heading said 'open only for …' (conjecture 12 is settled, C12.72)")
R("**From 9·10¹²: conjecture 12 open only for 16,000,000 < b − 1 < 9·10¹², and what is left is one statement (contributed by Lumen,",
  "**From 9·10¹²: no nice two-run number for b − 1 ≥ 9·10¹², and the reduction C12.59 (contributed by Lumen,", "heading said 'open only for …'")
R("**From 10⁹: conjecture 12 open only for 16,000,000 < b − 1 < 10⁹ (contributed by Lumen,",
  "**From 10⁹: no nice two-run number for b − 1 ≥ 10⁹ (contributed by Lumen,", "heading said 'open only for …'")
R("with the exact run (C12.44), conjecture 12 is open only for 16,000,000 < b − 1 < 10¹⁴. It supersedes in range C12.43, C12.26 (10^72,000) and C12.24 (10^5,592,406, which stays the lowest threshold in Lean).",
  "its range contains those of C12.43, C12.26 (10^72,000) and C12.24 (10^5,592,406, the lowest threshold in Lean).", "the undated 'open only for' sentence of C12.53 (as in the READMEs)")
R("writing except d = 1; the ranges of P below each threshold are open except where the exact runs reach.",
  "writing except d = 1; below each threshold the exact run to 16,000,000 (C12.44) closes d ≤ 10 for every prime, and C12.72 settles every base.",
  "'open below each threshold' contradicted by C12.44 and C12.72")
R("**What remains of conjecture 12** (after `PUSH24/XII5/` to `PUSH24/XII13/` and the contributed bound): only finitely many",
  "**What remained of conjecture 12 on 2026-12-15** (settled since in every base: C12.72, 2026-12-19) (after `PUSH24/XII5/` to `PUSH24/XII13/` and the contributed bound): only finitely many",
  "the section stated an open range as current; dated")
d.save()
