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
DAY = sys.argv[2]
t = get(E); lines = t.split("\n")
for k, l in enumerate(lines):
    if l.startswith("## C4.38 "):
        j = l.index(" (contributed by Lumen;"); lines[k] = l[:j] + f" [{DAY}: its gap (3) and the selection behind display (2) are a compiled step, C4.39; C4.38 itself is not compiled]" + l[j:]; break
else: raise AssertionError
files[E] = "\n".join(lines)
C39 = (
"## C4.39 Conjecture 4, the selection step of C4.38 in Lean: from per-column counts to a rectangle every pair of which passes the pinned join (contributed by Lumen; pull request 210, issue 209; compiled here unmodified; read twice here, no error, no gap, no unsatisfiable hypothesis; NOT audited in the sense of the Z12 audits; C4.38 is not thereby compiled; nothing about conjecture 4) (" + DAY + "; `contrib/lumen/selected-masks/`; checks `contrib-checks/pr210/CHECK-A.md`, `CHECK-B.md`; assignment `contrib-checks/ASSIGNMENTS-2026-12-27h.md`; Lean compile `contrib-checks/compile-2026-12-27h/REPORT.md`)\n"
"\n"
"- **Limits first.** One step of C4.38 in Lean, nothing more. Compiled here unmodified and read twice, but not audited in the\n"
"  sense of the audits of Z12 (no fresh build of the dependencies, no second kernel); the objects are the pinned definitions as\n"
"  elaborated in a module `Pinned` made by hand from our copies of the pinned files (verbatim text, narrower imports), not the\n"
"  upstream package. **Not claimed:** that C4.38 is compiled (its count (1) and its dependence on C4.37, the fit of X, Y, L to the\n"
"  hypotheses, the grouping of the suffixes by residue and set, the absorption of constants and the necessity direction stay\n"
"  written); any all-pass rectangle at a large base; any bound on V; anything about statement (b) of C4.32 beyond the level of\n"
"  this one step; anything about conjecture 4.\n"
"- **The statement** (theorem `Lumen.Selected.rectangle`, as the compile report gives it in ordinary mathematics): for b = PQ =\n"
"  10s, s > 0, residues r + t ≡ 0 mod b − 1, nonempty finite sets X, Y, a finite set E and L > 0; every x in X with P^(2s) | x,\n"
"  b^s ≤ 2x < 2b^s, x ≡ r, the leading list H(x) without repeats and missing E; every y in Y with Q^s | y, y < b^s, y ≡ t, the\n"
"  low list E(y) without repeats, of set exactly E, missing the window W(y); and for every y in Y at least L rows x of X with\n"
"  H(x) missing W(y). Then there are K, A ⊆ X, B ⊆ Y with L ≤ 2·2^b·|A|, |Y|·L ≤ 2·|X|·|B|, valid `JoinInput` lists, the key (the\n"
"  set of the common leading digits D(x)) equal to K on A, and `JoinPasses` for every pair of A × B. Inside: `forced_exact` (the\n"
"  forced list is E(y) ++ D(x), in that order), `band` (sieve membership on the band [1/2, 1)), `masked` (the pair passes when\n"
"  only the key misses the window), `keys` (at most 2^b keys), `select_key` (the incidence count).\n"
"- **Level.** Lean 4.36.0, Mathlib `fc4f59e5`; compiled with warnings as errors, with `Pinned` made as the contributed script\n"
"  describes (the extraction of C4.38 plus `JoinInput`); nine public declarations on exactly propext, Classical.choice,\n"
"  Quot.sound; the scripts read, not run. Referee A read the Lean and the notes line by line with every inequality in exact\n"
"  integers; referee B worked from the foundations with its own transcription of the pinned definitions.\n"
"- **What it does to C4.38.** Its gap (3) (\"that every pair of the selected rectangle passes is a written step\") and the\n"
"  selection behind its display (2) are now a compiled step. Both referees name the X, Y, E, r, t, L of `full-heads/NOTES.md`\n"
"  §4 that meet the hypotheses; the band of C4.38, [1/2, 199/200), lies inside the theorem's [1/2, 1).\n"
"- **Statement against notes.** The printed statement matches the notes on every hypothesis and conclusion. One sentence of\n"
"  the notes describes the proof, not the theorem: the conclusion does not say that A is the whole fibre of K or that B is the\n"
"  set of columns whose window misses K; nothing the record needs is lost (nonemptiness follows from the bounds). Minor:\n"
"  |X| > 0 is redundant; no coprimality and no bound on P are needed (the theorem is more general than family G); only residues\n"
"  with r + t ≡ 0.\n"
"- **Satisfiable hypotheses** (referee B's programs; referee A found the first instance separately). Instances in which every\n"
"  hypothesis holds as read from the Lean text at b = 60 with (P, Q) = (3, 20), (4, 15), (5, 12) and at b = 90 with (5, 18); none\n"
"  at (30; 3, 10), (90; 2, 45), (90; 9, 10), (120; 8, 15). At (60; 3, 20): |X| = 16 of 744 rows of the class, |Y| = 1, L = 4;\n"
"  seven keys meet both bounds, all seven pairs pass the pinned join and `JoinInput` holds, three of them with H(x) meeting\n"
"  W(y) (the distinction between D and H is real; the contributed control pair is one of the three). Mutants fail as\n"
"  required: the stronger test (all of H misses W) rejects 3 of 7 and 9 of 44 pairs that the pinned join passes; the window\n"
"  taken from the square 359 of 396 pinned failures; the window one position low 5 of 28, one high 7 of 40; y divisible by\n"
"  Q^(s−1) only 358 of 630; square and cube swapped breaks `forced_exact` on every pair. **A limit:** at every small base the\n"
"  largest group of suffixes has one element (|Y| = 1), so the two size bounds are not exercised by real data; `select_key`\n"
"  was tested on 2,336 random synthetic instances, 0 failures. No small base meets the hypotheses of C4.38 itself.\n"
"- **Rule notes of the checks.** Referee A: one Python edit on ivory without the limits, one script run without `-I` to import its\n"
"  own file, its small computations on ivory rather than on the second machine. Referee B: one clock reading and one look at a\n"
"  detached run before its due time (it had finished); the time in its `FIRST.md` from a reading in the previous call; it left\n"
"  its five output files on the second machine, and the coordinator copied them into `contrib-checks/pr210/B/` unchanged (its\n"
"  report's sentence on the outputs predates that). The compile agent: four compiles in one call (each alone under the lock),\n"
"  started while ivory's load was 3.18 (no compute on ivory); the harness declined its write of the report, which the\n"
"  coordinator recorded from the returned text (marked in the file).\n"
"\n")
t = get(E); i = t.index("## C4.38 "); files[E] = t[:i] + C39 + t[i:]
LOG.append({"file": E, "line": t[:i].count("\n") + 1, "old": "", "new": "entry C4.39 above C4.38", "times": 1})

PP = "PUBLIC/publish.py"
rep(PP, '                    "contrib-checks/pr210/", "contrib-checks/compile-2026-12-27h/",\n', "")
rep(PP, '"C4.37", "C4.38", "Z12.9"', '"C4.37", "C4.38", "C4.39", "Z12.9"', log=False)

OP = "PUBLIC/OPEN.md"
t = get(OP); a = t.index("Under check: a Lean proof of the selection step of C4.38"); z = t.index("In work here: nothing.", a)
files[OP] = t[:a] + "Under check: nothing. " + t[z:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": "1(e) under check", "new": "nothing", "times": 1})
rep(OP, "Pull requests\n  46 to 208 are checked and recorded;", "Pull requests\n  46 to 210 are checked and recorded;")
rep(OP, "rectangles at scale b^Ω(s) exist there if and only if the internal suffix count V is of that scale; a written argument,\n  conditional on C4.37; local steps in Lean; no lower bound on V (`contrib/lumen/full-heads/`; `EXPERIMENTS.md` C4.38).\n",
        "rectangles at scale b^Ω(s) exist there if and only if the internal suffix count V is of that scale; a written argument,\n  conditional on C4.37, with the selection step compiled (C4.39); no lower bound on V (`contrib/lumen/full-heads/`;\n  `EXPERIMENTS.md` C4.38).\n"
        "- **The selection step of C4.38 in Lean** (contributed by Lumen, pull request 210, checked twice here and compiled:\n"
        "  `contrib-checks/pr210/`): from per-column counts to a rectangle every pair of which passes the pinned join\n"
        "  (`Lumen.Selected.rectangle`); one step only, C4.38 itself stays written (`contrib/lumen/selected-masks/`; `EXPERIMENTS.md`\n"
        "  C4.39).\n")
rep(OP, "contributed, conditional on C4.37), and **V is the open quantity** (item 9 below);",
        "contributed, conditional on C4.37; its selection step compiled, C4.39), and **V is the open quantity** (item 9 below);")
rep(OP, "9. **A lower bound for V on family G** (item 1 (b); C4.38):", "9. **A lower bound for V on family G** (claimed, issue 211; item 1 (b); C4.38, its selection step compiled in C4.39):")
t = get(OP); n2 = re.sub(r"Updated 2026-12-\d\d \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t, count=1); assert n2 != t; files[OP] = n2

RM = "PUBLIC/README.md"
rep(RM, "One separated family is reduced on paper to an internal suffix count V, conditional on C4.37 (C4.38, contributed, read twice; V itself is open).",
        "One separated family is reduced on paper to an internal suffix count V, conditional on C4.37 (C4.38, contributed, read twice; its selection step compiled, C4.39; V itself is open).")

Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: C4.39 recorded (pull request 210, Lumen; compiled, read twice): the selection step of C4.38 in Lean; C4.38 itself stays written; issue 211 (a bound on V) claimed and open).** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J)
hd = f"## {DAY}:"
if hd in t:
    i = t.index(hd); j = t.index("\n## ", i + 5)
    files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 163):** C4.39 recorded (pull request 210); pointer C4.38; OPEN (1(e), 46 to 210, contributed bullets, item 1 (b), item 9 marked claimed), README one clause; pr210/compile-27h exclusions removed; plan line 4: pull request 210 checked and recorded, issue 211 claimed and open; not pushed.\n\n") + t[j+1:]
else: raise AssertionError("journal heading")
for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r163_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG))
