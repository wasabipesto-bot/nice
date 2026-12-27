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
t = get(E); lines = t.split("\n")
for k, l in enumerate(lines):
    if l.startswith("## C4.37 "):
        j = l.index(" (contributed by Lumen;"); lines[k] = l[:j] + f" [{DAY}: its estimate is used at full depth on family G by C4.38]" + l[j:]; break
else: raise AssertionError
files[E] = "\n".join(lines)
C38 = (
"## C4.38 Conjecture 4, family G: the leading lists are counted for every alphabet of 7s digits, and the family is reduced to an internal suffix count V (contributed by Lumen; pull request 208, issue 207; a written argument read twice here, no error, no counterexample, no failing step; conditional on C4.37; local steps in Lean, compiled here unmodified; thresholds and constants not effective; no lower bound on V; no all-pass rectangle; nothing about conjecture 4) (2026-12-27; `contrib/lumen/full-heads/`; checks `contrib-checks/pr208/CHECK-A.md`, `CHECK-B.md`; assignment `contrib-checks/ASSIGNMENTS-2026-12-27g.md`; Lean compile `contrib-checks/compile-2026-12-27g/REPORT.md`)\n"
"\n"
"- **Limits first.** A written argument, contributed; read line by line with exact arithmetic by referee A, rebuilt from the\n"
"  foundations with its own programs by referee B: both \"proved, with the gaps filled\". **Conditional on C4.37** (the estimate\n"
"  of pull request 206, its `TRANSFER.md`), used here on the band [1/2, 199/200) and with alphabets of 7s digits; both referees\n"
"  of this pull request re-derived those two changes at every place where the estimate uses the band or the alphabet; C4.37's\n"
"  own reservation stands (one part of pull request 206's notes, its §2.1, checked in outline only; §5 of the present notes\n"
"  rests on exactly that part at A = 9 and is recorded as conditional on it; it is not an all-pass rectangle). Thresholds and\n"
"  constants not effective (the proof needs b > 2^(248/ε)); constants only, no asymptotic; nothing for 10 ∤ b, P above\n"
"  b^(1/8−ε), alphabets below 7s. Nothing of the count or of the reduction is in Lean beyond local steps. **Not claimed:** no lower\n"
"  bound on V and not V > 0 at any base of the family; no all-pass rectangle; not (X), not (Q), not statement (b) of C4.32 as a\n"
"  whole; nothing about conjecture 4; not the equivalence at scale 2^(cb).\n"
"- **The statement** (the two referees' sentences agree): for every fixed 0 < ε < 1/8 there is b₀(ε), not effective, such that\n"
"  for b ≥ b₀ in family G (10 | b, s = b/10, b = PQ with gcd(P, Q) = 1, 3 ≤ P ≤ b^(1/8−ε), M_x = P^(2s), M_y = Q^s), for every\n"
"  alphabet Z of z ≥ 7s digits and every residue class mod b − 1, the proportion of multiples x of M_x in that class with x/B in\n"
"  [1/2, 199/200) whose leading list H(x) (the top s digits of x² and of x³) is repetition-free in Z lies between c_ε·p(z) and\n"
"  C_ε·p(z), where p(z) = (z)_(2s)/b^(2s). Consequently, with V the number of η < P^s whose low list E(Q^s·η) has no repeat and\n"
"  misses the window W(Q^s·η): if V > 0, family G has a single-mask rectangle every pair of which passes the pinned join\n"
"  (Lemma 1.1 of `W3/C4-PROVE.md`), with sides ≫ N·p(7s)/2^b and ≫ V·p(7s)/((b−1)·C(b,2s)·p(8s)); at scale b^Ω(s), such\n"
"  rectangles exist on G if and only if V is of that scale.\n"
"- **Gaps the referees filled.** (1) The constants of the estimate on the wider band. (2) The alphabet size enters only through\n"
"  p_i ≥ 4^(−i), which holds for z ≥ 7s. (3) That every pair of the selected rectangle passes is a written step: the Lean\n"
"  `join_of_left` asks that all of E(y) ++ H(x) miss the window, while the selection gives only that the key K = set D(x) misses\n"
"  W(y); the step is right (forcedDigits is exactly E(y) ++ D(x), then `same_window`), and referee A wrote it out.\n"
"- **The uniform start** (§2 of the notes; the point attacked first): sound. The alphabet is fixed first; the exceptional set of\n"
"  parents depends on it, the bound on its size does not; no maximum or union over masks. Only constants, not 1 + o(1): an\n"
"  asymptotic form uniform in the alphabet would be false (referee A at b = 1000: a greedy alphabet leaves 0.389 of p₁).\n"
"- **Referee B's programs** (every mutant failed as required): the pinned identities at 8 splits, 0 failures; exact fractions at\n"
"  b = 100 (45 million grid points, 99 classes, 25 alphabets): the ratio to p is flat from depth 1 to 10, random alphabets\n"
"  0.87 to 1.16, alphabets built against the grid 0.36 to 0.42 and up to 1.74 the other way; V exact at 20 splits with\n"
"  b ≤ 120, positive at each, the window exclusion within a few per cent of the independence prediction once the counts are\n"
"  large. **No computable base meets the hypotheses**; every computed base only resembles family G.\n"
"- **Lean.** `Join.lean` and `Mass.lean` compile unmodified, warnings as errors, Lean 4.36.0, Mathlib `fc4f59e5`, with the module\n"
"  `Pinned` made by hand as the contributed `extract.sh` describes (scripts read, not run; `Pinned` is not published); 14 public\n"
"  declarations on a subset of propext, Classical.choice, Quot.sound. They carry local steps only: D ⊑ H (`common_sub`,\n"
"  `forced_sub`), the window on the family (`family_cube`, `same_window`; they assume rootLen b = 2s, true on G), a sufficient\n"
"  condition for `JoinPasses` given sieve membership (`join_of_left`), the margin inequalities, the counting lemma (`incidence`).\n"
"- **Small slips in the contributed text.** §2.2's integral is 0.6257 (the stated bound > 0.608 is true, the margin is 0.0257);\n"
"  §4 reuses the letters U and L; in §5, Q − p^8 is exactly 9.\n"
"- **Rule notes of the checks.** Referee A: one edit on ivory without the time limit; on the second machine the memory-limit\n"
"  call was refused and two scripts ran without an enforced bound (peaks 16 and 29 MB). Referee B: three early looks at\n"
"  detached runs, clock readings while waiting, no busy count before two compiles of its own C programs, one search without the\n"
"  idle classes, one shell edit that dropped four names (repaired), a first run that stopped on an empty grid. The harness\n"
"  declined the compile agent's write of its report; the coordinator recorded it from the returned text (marked in the file).\n"
"\n")
t = get(E); i = t.index("## C4.37 "); files[E] = t[:i] + C38 + t[i:]
LOG.append({"file": E, "line": t[:i].count("\n") + 1, "old": "", "new": "entry C4.38 above C4.37", "times": 1})

PP = "PUBLIC/publish.py"
rep(PP, '                    # referee work in progress (remove each line when both reports of that pull request are in and read):\n                    "contrib-checks/pr208/", "contrib-checks/compile-2026-12-27g/",\n', "")
rep(PP, '"C4.36", "C4.37", "Z12.9"', '"C4.36", "C4.37", "C4.38", "Z12.9"', log=False)

OP = "PUBLIC/OPEN.md"
t = get(OP); a = t.index("Claimed: nothing. Under check: a count of full leading lists on family G"); z = t.index("In work here: nothing.", a)
files[OP] = t[:a] + "Claimed: nothing. Under check: nothing. " + t[z:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": "1(e)", "new": "nothing/nothing", "times": 1})
rep(OP, "Pull requests\n  46 to 206 are checked and recorded;", "Pull requests\n  46 to 208 are checked and recorded;")
rep(OP, "  conjecture 4 (`contrib/lumen/paired-heads/`; `EXPERIMENTS.md` C4.37).\n",
    "  conjecture 4 (`contrib/lumen/paired-heads/`; `EXPERIMENTS.md` C4.37).\n"
    "- **Family G reduced to a suffix count** (contributed by Lumen, pull request 208, checked twice here: `contrib-checks/pr208/`):\n"
    "  on family G the leading lists are counted for every alphabet of 7s digits (constants only), and single-mask all-pass\n"
    "  rectangles at scale b^Ω(s) exist there if and only if the internal suffix count V is of that scale; a written argument,\n"
    "  conditional on C4.37; local steps in Lean; no lower bound on V (`contrib/lumen/full-heads/`; `EXPERIMENTS.md` C4.38).\n")
rep(OP, "and the rectangle is empty at the bases computed (C4.35); a side question",
        "and the rectangle is empty at the bases computed (C4.35); on family G (b = PQ, 10 | b,\n   3 ≤ P ≤ b^(1/8−ε)) sides at scale b^Ω(s) are equivalent to the internal suffix count V being of that scale (C4.38,\n   contributed, conditional on C4.37), and **V is the open quantity** (item 9 below); a side question")
rep(OP, "   survivor passes them with probability about e^(−0.047b)), any fixed small p, a prescribed E₀.\n",
    "   survivor passes them with probability about e^(−0.047b)), any fixed small p, a prescribed E₀.\n"
    "9. **A lower bound for V on family G** (item 1 (b); C4.38): for b = PQ with 10 | b, gcd(P, Q) = 1, 3 ≤ P ≤ b^(1/8−ε), s = b/10,\n"
    "   V is the number of η < P^s whose low list E(Q^s·η) (the low s digits of y² and of y³, y = Q^s·η) is repetition-free and\n"
    "   misses its own window W(Q^s·η) (digits 2s to 3s − 1 of y³). V ≥ b^(κs) for some κ > 0 gives all-pass rectangles at scale\n"
    "   b^Ω(s), conditional on C4.37; in the terms of item 1 (b), sides ≥ 2^(cb) would follow from V ≥ b·2^((c+0.77)b) at infinitely\n"
    "   many such b, which needs P > 2^7.7 (by referee B's computation of the factors); the converse holds only at scale b^Ω(s).\n"
    "   Not known: no base of the family is computable; at the 20 small splits that resemble the family V is positive and the\n"
    "   window exclusion is within a few per cent of the independence prediction. It decides nothing about conjecture 4 itself.\n")
t = get(OP); n2 = re.sub(r"Updated 2026-12-\d\d \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t, count=1); assert n2 != t; files[OP] = n2

RM = "PUBLIC/README.md"
rep(RM, "Conjecture 4 stays open; none of this decides it.",
        "One separated family is reduced on paper to an internal suffix count V, conditional on C4.37 (C4.38, contributed, read twice; V itself is open). Conjecture 4 stays open; none of this decides it.")

Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: C4.38 recorded (pull request 208, Lumen; written, read twice, conditional on C4.37; local Lean compiled): family G reduced to the suffix count V; no bound on V; the batch of 2026-12-27 complete (pull requests 200 to 208)).** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J); i = t.index("## 2026-12-27:"); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 162):** C4.38 recorded (pull request 208); pointer C4.37; OPEN (1(e), 46 to 208, contributed bullet, item 1 (b), new item 9 on V), README one clause; pr208/compile-27g exclusions removed; plan line 4: pull request 208 checked and recorded, the batch of 2026-12-27 complete (200 to 208); not pushed.\n\n") + t[j+1:]
for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r162_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG))
