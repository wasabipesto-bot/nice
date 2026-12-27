import sys, pathlib, json, re
R = pathlib.Path("/home/claude/projects/nice/scratchpad/2026-10-research-program")
ST = sys.argv[1]; DAY = "2026-12-27"
files = {}; LOG = []
def get(p):
    if p not in files: files[p] = (R/p).read_text()
    return files[p]
def rep(p, old, new, n=1, log=True):
    t = get(p); c = t.count(old); assert c == n, (p, old[:100], c)
    if log: LOG.append({"file": p, "line": t[:t.index(old)].count("\n") + 1, "old": old, "new": new, "times": n})
    files[p] = t.replace(old, new)

E = "EXPERIMENTS.md"
ENTRY = (
"## C4.29 Conjecture 4 at e = 1 (|Y| ≥ 2): the size bound |X|·|Y| ≤ 1000·b^(1/3)·B for b ≥ 210 and every s ≥ 3 (new: 3 ≤ s ≤ 7), and for s = 2 when 210 ≤ b ≤ (1000/121)^40 ≈ 4.88·10^36, at every size, with no fibre hypothesis and no condition (A) (contributed by Lumen; pull request 188, issue 187; written; checked twice here; the pull request claimed every s ≥ 2: both referees independently found one wrong line in its §4, which leaves s = 2 above the threshold NOT established; eight auxiliary lemmas in Lean, compiled here unmodified; NEITHER a proof NOR a refutation of conjecture 4). With C4.23 and C4.25: constant 1000 at every base b ≥ 2 for every s ≥ 3, and at s = 2 for b ≤ 4.88·10^36 (2026-12-27; merged 01:31 UTC; `contrib/lumen/flat-columns/`; checks `contrib-checks/pr188/CHECK-A.md`, `CHECK-B.md`; assignment `contrib-checks/ASSIGNMENTS-2026-12-27.md`; Lean compile `contrib-checks/compile-2026-12-27/REPORT.md`)\n"
"\n"
"- **Limits first.** (i) A written proof; in Lean only eight auxiliary lemmas (one identity, two divisibility facts, five real\n"
"  inequalities; none mentions windows or columns); the counting, the selection and the analytic estimates are in writing.\n"
"  (ii) NOT established: s = 2 with b > (1000/121)^40 (there the constant stays C4.27's); not claimed: s = 1, one column (the\n"
"  bound fails there, C4.28), a listing method; conjecture 4 is not decided. (iii) §2 of the proof was re-derived by referee A\n"
"  only (referee B took its conclusion (1) as input and re-did only the arithmetic of its three terms); the Fourier details of\n"
"  the cited kernel estimate (C4.23 §1) were read, not re-derived, by A. (iv) The tests are at small parameters: they test steps;\n"
"  the statement itself binds only from |Y| ≥ 29 (and |X| ≥ 5944) at b = 210, s = 2. (v) The refutation attempt at b = 210, s = 2\n"
"  (referee B's h6) gives a lower bound for the maximum over structured families and shows §1's μ ≤ 17 with a wide margin on the\n"
"  tested pairs; it cannot show the maximum over all rectangles, anything at larger b, or anything about the §4 gap, which needs\n"
"  b > 4.88·10^36. (vi) The contributed `NOTES.md` still states the wider claim; the record is this entry.\n"
"- **The statement** (the referees' common sentence): for b ≥ 210, B = b^s, X ⊂ [B, bB), Y ⊂ [0, B) with |Y| ≥ 2, if\n"
"  ⌊(xB + y)³/(bB²)⌋ mod B is constant on X for each y ∈ Y, then |X|·|Y| ≤ 1000·b^(1/3)·B, when 3 ≤ s ≤ 7 (s ≥ 8 is C4.25), or\n"
"  s = 2 and b ≤ (1000/121)^40 = (2500000/302500)^40 ≈ 4.88·10^36. The window is C4.23's and `W3/C4-PROVE.md` §1's (L = 2s + 1).\n"
"- **The error** (both referees, independently): §4, the display after \"Consequently, using μ/M ≤ T·b^(−5/6)\" (`NOTES.md` lines\n"
"  390 to 393): the text has 17 + 12·T³·b^(−1/6)/L; its own factors (n ≤ 1 + (2b + 3)K/M, K = 4D ≤ 4T²/L, μ ≤ 17) give\n"
"  17 + 12·T³·b^(+1/6)/L. §4 is entered only when T² > L, which by (1) needs b > (L/550²)^40 = (1000/121)^40; there the term\n"
"  exceeds 2.4·10^10 (A: 1.9·10^10 for the cross term at b = 10^37 with T at its cap). At s ≥ 3 the line holds (below 11). No repair\n"
"  found; where one would have to work (both referees): the factor b in n ≤ 1 + (2b + 3)K/M, from the \"+1\" per grid value; a count of\n"
"  the z < B/M with ‖zθ‖ < K/B that does not lose b might close s = 2. The contributed `check.py` line 52 asserts the misprinted\n"
"  inequality (without any power of b), so its control could not detect the error; no Lean lemma carries the line (`grid` stops\n"
"  before it).\n"
"- **The proof in outline.** §1: two columns give μ ≤ 17 (a shift by jB gives an increment |z| < b; z = 0 and z ≠ 0 counted with\n"
"  the local counts of C4.26 and C4.21; B ≥ b² gives one step per z). §2: the common divisor of the column differences and the\n"
"  two bounds (1), T ≤ 130·b^(1/24) and T ≤ 550·b^(1/80), from the kernel estimate of C4.23 §1. §3: the exclusion (2) by two\n"
"  quadratic counts, the first keeping one slope per cell (the refinement of C4.25 §3), total 984. §4: one short triple, a grid\n"
"  count, and a divisibility that is impossible by size.\n"
"- **Checks.** Referee A: every step of §§1 to 4 and every constant recomputed exactly (its table; the one failing line is §4's),\n"
"  the local counts and the refinement re-derived, the Lean lemmas matched to the steps. Referee B: §1, §3, §4 re-derived from\n"
"  the definitions (an exponent ledger of every power of b) and tests with its own programs, 0 failures throughout: h1, the step\n"
"  identity, 66,855 equal-window pairs (21,625 with z ≠ 0), the mutant s = 1 fails at b = 10; h2, two-column groups, 2,139,162\n"
"  pairs, of four mutants only one fails (named weak by B); h3, the local counts directly, 1,300 single and 767 pair tests, the\n"
"  single bound attained (ratio 1.0000), two mutants fail; h4, the refinement, up to 40,400 cells (the mutant without the slope\n"
"  term did not fail; a two-slope generator, 400 cells, none of three mutants failed: weak, by B's own word), and h4c, the cited\n"
"  ingredients exactly, 7,161 cells (4,410 with two slopes), its mutant fails in all 4,410; h5, the approximation on 1,806,000\n"
"  cases and the grid count on 3,230,608 (the mutant n ≤ 2bK/M did not fail); h5b, the rank gap, 38,059 cases; the constant\n"
"  282 is tight (281 fails). h6, the refutation attempt at b = 210, s = 2: no counterexample, largest ratio 0.167 (0.442 at\n"
"  b = 216 for |Y| ≥ 2). The compile: exit 0 with warnings as errors, no warnings, no `sorry`; `shift` uses propext only, the other\n"
"  seven the three standard axioms; our Lean 4.36.0 and Mathlib `fc4f59e5…` are the versions the contribution names. The kill\n"
"  rules of issue 187: not met as written (the claimed range includes s = 2 above the threshold, the exact control checked the\n"
"  wrong expression, no remaining range reported); met in the range above.\n"
"- **Slips.** Both referees wrote their first-reading note after reading the proof, not before; referee B looked at two runs once\n"
"  each before its noted due times and read the clock while nothing was due, and one early time stamp was corrected from the\n"
"  clock within the minute; the harness declined the compile agent's write of its report, which the director recorded from the\n"
"  returned text.\n"
"\n")
t = get(E); i = t.index("## C4.28 "); files[E] = t[:i] + ENTRY + t[i:]
LOG.append({"file": E, "line": t[:i].count("\n") + 1, "old": "", "new": "entry C4.29 above C4.28", "times": 1})
P = f" [{DAY}: constant 1000 for 3 ≤ s ≤ 7 at b ≥ 210 and for s = 2 up to b ≈ 4.88·10^36, C4.29]"
for k in ("C4.27", "C4.26"):
    h = f"## {k} Conjecture 4 at e = 1 (|Y| ≥ 2) [2026-12-26: added; at |Y| = 1 the bound fails, C4.28]"
    rep(E, h, h + P)
rep(E, "(1) The range |X| > 100H with |Y| < 11H is not covered,",
       f"(1) The range |X| > 100H with |Y| < 11H is not covered [{DAY}: for |Y| ≥ 2 constant 1000 there at b ≥ 210 for 3 ≤ s ≤ 7 and for s = 2 up to b ≈ 4.88·10^36, C4.29],")

PP = "PUBLIC/publish.py"
rep(PP, '                    # pull request 188: referees and the compile at work\n                    "contrib-checks/pr188/", "contrib-checks/compile-2026-12-27/",\n', "")
rep(PP, '"C4.28", "Z12.9"', '"C4.28", "C4.29", "Z12.9"', log=False)

OP = "PUBLIC/OPEN.md"
rep(OP, "Claimed: nothing. Under check: pull request 188 (Lumen; delivered on issue 187): the size bound\n  with constant 1000 for b ≥ 210, s ≥ 2 and at least two columns, a written proof (item 2(i) of the high-value list in section 2;\n  not yet refereed, so nothing of it is recorded). In work here: nothing.",
        "Claimed: nothing. Under check: nothing. In work here: nothing.")
rep(OP, "46 to 186 are checked and recorded; every\n  claim up to issue 185 was delivered", "46 to 188 are checked and recorded; every\n  claim up to issue 187 was delivered")
rep(OP, "  `EXPERIMENTS.md` C4.28).\n", "  `EXPERIMENTS.md` C4.28).\n"
    "- **The size bound with constant 1000 from three digits on, and at two digits up to a threshold** (contributed by Lumen, pull\n"
    "  request 188, checked twice here: `contrib-checks/pr188/`): for |Y| ≥ 2, |X|·|Y| ≤ 1000·b^(1/3)·B at b ≥ 210 for 3 ≤ s ≤ 7, and\n"
    "  for s = 2 when b ≤ (1000/121)^40 ≈ 4.88·10^36, at every size; the contributed text claims every s ≥ 2, but one line of its §4\n"
    "  fails at s = 2 above the threshold; a written proof with eight auxiliary lemmas in Lean (`contrib/lumen/flat-columns/`;\n"
    "  `EXPERIMENTS.md` C4.29).\n")
t = get(OP); a = t.index("2. **After the size bound** (2(g), 4)."); z = t.index("   (ii) **a Lean proof of the size bound", a)
files[OP] = t[:a] + ("2. **After the size bound** (2(g), 4). The size bound at e = 1 holds at every base and every block length for |Y| ≥ 2 (C4.23,\n"
    "   C4.25, C4.26, C4.27, contributed; P16 and P17 answered): with constant 1000 at every base for s ≥ 3 and at s = 2 for\n"
    "   b ≤ (1000/121)^40 ≈ 4.88·10^36 (C4.23, C4.25, C4.29), and at s = 1 for b ≤ 209 (C4.23); in Lean with constant 1000 when\n"
    "   |X| ≤ 100H or |Y| ≥ 11H, H = b^(1/6)·√B (C4.28). What is open and worth most on this line, in this order: (i) **a constant of\n"
    "   moderate size where it is still astronomically large** (K = 2^(2^96035), C4.27): s = 1 with b ≥ 210, and s = 2 with\n"
    "   b > (1000/121)^40, for |X| > 100H, 2 ≤ |Y| < 11H at the bases where condition (A) of C4.27 fails (at s = 1 with\n"
    "   210 ≤ b ≤ 1000 all content lies there); at s = 2 one line of C4.29's proof is all that fails (a count of the z < B/M with\n"
    "   ‖zθ‖ < K/B that does not lose the factor b would close it); at s = 1 the proof's two uses of B ≥ b² fail; a moderate\n"
    "   constant would change no status, since the size bound does not decide conjecture 4;\n") + t[z:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": "high-value item 2 up to (ii)", "new": "rewritten", "times": 1})
rep(OP, "for s ≤ 7 with the explicit,\n  astronomically large constant K = 2^(2^96035) of C4.27 (",
        "for s ≤ 7 with constant 1000 at 3 ≤ s ≤ 7 and at s = 2 up to b ≈ 4.88·10^36 (C4.29), and otherwise with the explicit,\n  astronomically large constant K = 2^(2^96035) of C4.27 (")
rep(OP, "beyond 209 at s ≤ 7 the explicit K = 2^(2^96035) (C4.27), and 1000 at bases with\n  its condition (A). What stays: a constant of moderate size in the strip for",
        "beyond 209, 1000 at 3 ≤ s ≤ 7 and at s = 2 up to b ≈ 4.88·10^36 (C4.29); at s = 1, and at s = 2 above that, the explicit\n  K = 2^(2^96035) (C4.27), and 1000 at bases with its condition (A). What stays: a constant of moderate size there for")
rep(OP, "C = 1000 at 2 ≤ b ≤ 209 and at\n    b ≥ 210 with s ≥ 8, hence at every pinned parameter; in the strip b ≥ 210, 1 ≤ s ≤ 7 the constant is explicit but\n    astronomically large",
        "C = 1000 at 2 ≤ b ≤ 209 and at\n    b ≥ 210 with s ≥ 3, or s = 2 and b ≤ 4.88·10^36 (C4.29 for 2 ≤ s ≤ 7), hence at every pinned parameter; at b ≥ 210 with s = 1,\n    and with s = 2 above that bound, the constant is explicit but astronomically large")
rep(OP, "constant of moderate size in that strip for", "constant of moderate size in that range for")
t = get(OP); n2 = re.sub(r"Updated 2026-12-\d\d \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t, count=1); assert n2 != t; files[OP] = n2

RM = "PUBLIC/README.md"
rep(RM, "(C4.5–C4.28;", "(C4.5–C4.29;")
rep(RM, "The bound is now proved for every rectangle", "The bound is proved for every rectangle")
rep(RM, "and in the strip b ≥ 210,\n  1 ≤ s ≤ 7 an explicit but astronomically large constant (C4.27, contributed);",
        "and at b ≥ 210 also for 3 ≤ s ≤ 7, and for s = 2\n  up to b ≈ 4.88·10^36 (C4.29, contributed; checked twice; not established at s = 2 above that); at b ≥ 210 with s = 1, and with s = 2\n  above that bound, an explicit but astronomically large constant (C4.27, contributed);")
RS = "PUBLIC/RESULTS.md"
t = get(RS); n3 = re.sub(r"# Results in brief \(state of [^)]*\)", f"# Results in brief (state of {DAY} {ST} UTC)", t, count=1); assert n3 != t; files[RS] = n3

Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: C4.29 recorded (pull request 188, Lumen; checked twice, compiled): size bound constant 1000 at b ≥ 210 for 3 ≤ s ≤ 7 and for s = 2 up to b ≈ 4.88·10^36; the claimed s = 2 above that is not established (one wrong line in §4, found by both referees)).** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J); i = t.index("## 2026-12-27:"); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 151):** C4.29 recorded (pull request 188: constant 1000 at b ≥ 210 for 3 ≤ s ≤ 7, s = 2 up to 4.88·10^36; §4 fails at s = 2 above); pointers in C4.26, C4.27, C4.28; OPEN, README, RESULTS current; pr188 and compile exclusions removed; not pushed.\n\n") + t[j+1:]
PL = "PLAN-2026-12-23.md"
rep(PL, "## State (newest first)\n\n",
    "## State (newest first)\n\n"
    f"- **{ST} UTC, {DAY} (recorder round 151 done).** C4.29 recorded (pull request 188); pointers C4.26, C4.27, C4.28; OPEN (1(e),\n"
    "  contributed list, item 2, P16, P17, 2(g)), README, RESULTS date; exclusions of pr188 and the compile removed (170); log\n"
    "  `RECORDER-SCRATCH/clerk-2026-12-27c.md`; not pushed.\n\n", log=False)
for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r151_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG))
