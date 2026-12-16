import sys, pathlib, re
R = pathlib.Path("/home/claude/projects/nice/scratchpad/2026-10-research-program")
ST = sys.argv[1]; DAY = "2026-12-16"
files = {}
def get(p):
    if p not in files: files[p] = (R/p).read_text()
    return files[p]
def rep(p, old, new, n=1):
    t = get(p); c = t.count(old); assert c == n, (p, old[:70], c); files[p] = t.replace(old, new)
REC = ("**C1.1 (2026-12-16; measured: exact count, one program validated beforehand, one machine; roots re-verified by "
       "separate code; no second full count):** the base-32 count for (n, n²) is finished: 338,267,855,850,524 candidates "
       "(equal to the exact count), 15,151,068 pair-balanced roots, Q₀ = 1,640, Q₁ = 96,384; R(32) = m(m − 1)·Q₀/(4·Q₁) = "
       "1.0209 ± 0.0254, inside [½, 2]. Last step against the model frozen before the count: 1,640 against 1,594.03 "
       "(1.0288 ± 0.0247); pooled with base 30, 2,506 against 2,520.89 (0.9941 ± 0.0200). Verdict by the rule fixed "
       "beforehand: no deficit at the level measured. Data at one base; the conjecture (large b = 2ᵏ) stays open.")
E = "EXPERIMENTS.md"
HDR = "interleaved A/B, ≥3 rounds, median and spread per scenario, no scenario −2 %.\n\n"
C11 = """## C1.1 Conjecture 1 at base 32: the count is finished; R(32) = 1.0209 ± 0.0254, inside [½, 2]; the last step shows no deficit at the level measured (verdict by the rule fixed beforehand) (2010-12-10 → 2026-12-16 17:31 UTC; the M4, collected on eventeo and ivory; `DAN12/C1/`, `DAN12/C1/runs/`)

- **The count** (`runs/sum_b32.txt`): 720 pieces, all ended rc = 0; 315,360 chunks; candidates 338,267,855,850,524,
  **equal to the exact count**; error files clean; every copied file equal by sha256; all 98,024 listed level-0/1 roots
  re-verified with Python integers (`runs/roots_b32.txt`). It ran on the M4 from 2026-12-10 to 2026-12-16 17:31 UTC
  (about 6.5 days at low priority; no cost recorded).
- **Levels against the model frozen before the count** (`runs/compare_b32.out`; v3, the primary model):

  | level j | counted Q_j | v3 prediction | ratio | z |
  |---|---|---|---|---|
  | 0 | 1,640 | 1,594.0 | 1.0288 | +1.15 |
  | 1 | 96,384 | 96,475.4 | 0.9991 | −0.29 |
  | 2 | 1,107,415 | 1,107,102.5 | 1.0003 | +0.30 |
  | 3 | 4,102,348 | 4,095,791.1 | 1.0016 | +3.24 |
  | 4 | 5,819,959 | 5,812,261.0 | 1.0013 | +3.19 |
  | 5 | 3,289,234 | 3,285,128.8 | 1.0012 | +2.26 |
  | 6 | 690,631 | 690,897.9 | 0.9996 | −0.32 |
  | 7 | 43,145 | 42,710.5 | 1.0102 | +2.10 |
  | 8 | 312 | 337.0 | 0.9258 | −1.36 |
  | total | 15,151,068 | 15,132,298 | 1.0012 | +4.83 |

- **R(32)** = m(m − 1)·Q₀/(4·Q₁) = 1.0209 ± 0.0254 (1 σ), m = 16: inside the band [½, 2], about four times the quarter
  of the conjecture's inequality; the frozen model says 0.9914.
- **Last step** (level 0 hits against v3): base 32 alone H = 1,640, E = 1,594.03, ratio 1.0288, σ 0.0247; base 30 was
  866 against 926.86 (0.9343, σ 0.0340); pooled H = 2,506, E = 2,520.89, ratio 0.9941, σ 0.0200, 2 σ interval
  [0.9541, 1.0340]. **Verdict by rule 3 of `C1/SKETCH.md`: no deficit at the level measured.** Base 30's shortfall
  is not reproduced at base 32 (1.15 σ high).
- **The frozen model is not exact at the 0.1 % level:** levels 3, 4, 5 are 0.12–0.16 % above v3 (z = +3.24, +3.19,
  +2.26), the total is z = +4.83 above v3; level 8 has 312 against 337.0 (z = −1.36). The step ratios counted/fair for
  j = 2 … 6 are 0.990–0.992; the model's are 0.991.
- **What it establishes and what not:** data at one base, the first power of two with enough hits; the conjecture is
  a statement for large b = 2ᵏ and stays open. A penalty of "a few percent" at the last step is now bounded by the
  pooled interval (not below 0.954 at 2 σ under the frozen model); a fourfold penalty is excluded at base 32 as it was
  at base 30.
- **Collection** (`runs/COLLECT-2026-12-16.md`): the collection script stopped at its time limit during the file copy,
  and the same steps were done by hand with a compressed copy (every file equal by sha256) and the summaries computed
  on eventeo with the frozen-prediction checksums checked. The 1,440 raw log and error files are kept in one archive,
  which is not published.
- **Trust:** measured (exact count, one program validated beforehand as in C1.0, one machine; roots re-verified by
  separate code; no second full count).

"""
rep(E, HDR, HDR + C11)
t = get(E); t = t.replace("(2010-12-10 → 2026-12-16 17:31 UTC;", "(2026-12-10 → 2026-12-16 17:31 UTC;"); files[E] = t
NEWT = "| open; no penalty seen at bases 30 and 32 |"
for p in ["PUBLIC/README.md", "DAN12/README.md", "DAN12/FOR-DAN.md"]:
    rep(p, "| open; base-32 count running |", NEWT)
P = "PUBLIC/README.md"
rep(P, "  rate (Q₀ ≥ Q₁/(m(m−1)), large b = 2ᵏ).\n- **Status:** open.\n", "  rate (Q₀ ≥ Q₁/(m(m−1)), large b = 2ᵏ).\n- **Status:** open; no penalty seen at bases 30 and 32.\n")
rep(P, """- **Open:** base 32 (3.4 × 10¹⁴ candidates, about 1,600 expected exact hits, prediction frozen before the count) is
  being counted.""", """- **Base 32:** """ + REC + """
- **Open:** base 32 (3.4 × 10¹⁴ candidates, about 1,600 expected exact hits, prediction frozen before the count) is
  being counted [done 2026-12-16: C1.1, above]. The conjecture is a statement for large b = 2ᵏ and stays open.""")
D = "DAN12/README.md"
rep(D, "- **Status:** open; base-32 count running.", "- **Status:** open; no penalty seen at bases 30 and 32.")
t = get(D); i = t.index("### Conjecture 1:"); j = t.index("- **Angles tried:**", i)
files[D] = t[:j] + "  - " + REC + "\n" + t[j:]
rep(D, "- **Angles tried:** the cube analogue and the (n, n²) analogue, by count against a model frozen beforehand\n",
    "- **Angles tried:** the cube analogue and the (n, n²) analogue, by count against a model frozen beforehand; base 32 for (n, n²) (C1.1, 2026-12-16)\n")
rep(D, "- **Angles not yet tried:** base 32 for (n, n²) being counted (C1.0; about 1,600 exact hits expected by the frozen prediction);",
    "- **Angles not yet tried:** base 32 for (n, n²) being counted (C1.0; about 1,600 exact hits expected by the frozen prediction) [moved to tried 2026-12-16: C1.1];")
rep(D, "Log (newest first):\n", f"Log (newest first):\n- {DAY} {ST} UTC: **C1.1 recorded**: #1 base-32 count finished; R(32) = 1.0209 ± 0.0254; pooled last step 0.9941 ± 0.0200 against the frozen model: no deficit at the level measured (rule 3).\n")
F = "DAN12/FOR-DAN.md"
t = get(F); a = "is being counted since 2026-12-10 (`C1/`, `EXPERIMENTS.md` C1.0)"
assert t.count(a) == 1
i = t.index(a); j = t.index("\n\n", i)
files[F] = t[:j] + " [finished 2026-12-16: C1.1, next paragraph]\n\n**The base-32 count (2026-12-16; `C1/runs/`).** " + REC.replace("**C1.1 (2026-12-16; ", "(").replace("):** the base-32", "). The base-32") + " The frozen model is not exact at the 0.1 % level (levels 3, 4, 5 are 0.12–0.16 % above it, the total z = +4.83; level 8 is 312 against 337.0); the step ratios counted/fair for j = 2 … 6 are 0.990–0.992, the model's 0.991. A penalty of a few percent at the last step is now bounded by the pooled interval (not below 0.954 at 2 σ under the frozen model); a fourfold penalty is excluded at base 32 as at base 30." + t[j:]
t = get(F); a2 = "- **Conjecture 1 (recover the last two labels).** Status: open;"
assert t.count(a2) == 1
i = t.index(a2); j = t.index("\n", i)
files[F] = t[:j] + " Since 2026-12-16 base 32 is counted (C1.1): R(32) = 1.0209 ± 0.0254; pooled last step 0.9941 ± 0.0200 against the frozen model, no deficit at the level measured." + t[j:]
rep(F, "C12.43, C12.44, C8.2,", "C12.43, C12.44, C1.1, C8.2,")
O = "PUBLIC/OPEN.md"
rep(O, "- **(c) Conjecture 1.** The base-32 count (running; prediction frozen in `C1/`).",
    "- **(c) Conjecture 1.** The base-32 count: done 2026-12-16 (C1.1: R(32) = 1.0209 ± 0.0254; pooled last step no deficit at\n  the level measured under the frozen model). The conjecture itself (large b = 2ᵏ) stays open.")
t = get(O); t2, n = re.subn(r"Updated 2026-12-16 \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t); assert n == 1; files[O] = t2
L = "LEDGER.md"
t = get(L); lines = t.split("\n")
for i, l in enumerate(lines):
    if l.startswith("| C1 |"):
        lines[i] = l[:-2] + f" **{DAY} {ST} UTC: C1.1, the count is finished (M4, about 6.5 days at low priority, no cost recorded): R(32) = 1.0209 ± 0.0254; pooled last step 0.9941 ± 0.0200, no deficit at the level measured (rule 3); conjecture open.** |"
files[L] = "\n".join(lines)
J = "JOURNAL.md"
t = get(J); i = t.index("## 2026-12-16"); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + f"\n- **Then (recorder, {ST} UTC): C1.1:** the base-32 count is finished (M4, 2026-12-10 → 17:31 UTC, about 6.5 days at low priority; collected by the coordinator): R(32) = 1.0209 ± 0.0254; pooled last step 0.9941 ± 0.0200 against the frozen model: no deficit at the level measured. Conjecture 1 stays open.\n\n" + t[j+1:]
PL = "PLAN-2026-12-13.md"
h = "## State (newest first)\n"
rep(PL, h, h + f"- {DAY} {ST} UTC: **C1.1 recorded** (recorder): EXPERIMENTS, FINDINGS, both READMEs (#1 table line, Status, Record bullet, angles moved), OPEN 1(c), LEDGER, JOURNAL, Claude doc. Not published.\n")
for p, t in files.items(): (R/p).write_text(t)
print("ok", list(files))
