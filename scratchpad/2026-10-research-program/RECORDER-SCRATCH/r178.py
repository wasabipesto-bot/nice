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
import textwrap
DAY = sys.argv[2]
def wrap(s, w=120): return "\n".join(textwrap.wrap(s, w, break_on_hyphens=False, break_long_words=False)) + "\n"
def bwrap(s, w=120, ind="  "): return "\n".join(textwrap.wrap(s, w, subsequent_indent=ind, break_on_hyphens=False, break_long_words=False)) + "\n"
raw = (R/"RECORDER-SCRATCH/r178_entries.txt").read_text().replace("@DAY@", DAY)
out = []
for para in raw.split("\n\n"):
    para = para.strip("\n")
    if not para: continue
    if para.startswith("## "): out.append(para + "\n\n"); continue
    for b in para.split("\n"): out.append(bwrap(b))
    out.append("\n")
ENT = "".join(out)
assert ENT.count("## C4.") == 4 and "@DAY" not in ENT
CL = " (contributed by Lumen;"
PTR = {
 "## C4.68 ": f"[{DAY}: the starting mass its end statements compare with is bounded below at the root class 2 (C4.70): with it ν_s1 ≥ 5/8 and ν_s1 ≥ 1 − 12·p^(−1/5) at every 1 ≤ s ≤ pR/8, from the same thresholds]",
 "## C4.67 ": f"[{DAY}: the starting mass its end statements compare with is bounded below at the root class 2 (C4.70): with it ν_s1 ≥ 5/8 and ν_s1 ≥ 1 − 12·p^(−1/5) at every 1 ≤ s ≤ pR/8, from the same thresholds]",
 "## C4.66 ": f"[{DAY}: its records are used, through C4.67 and C4.68, in the mass bound of C4.70 and the count of C4.71]",
 "## C4.36 ": f"[{DAY}: its starting estimate of §2 and the sentence of §7 \"ν_s1 ≥ 1 − o(1)\" are in Lean at the root class 2 (C4.70), and the count of §1 with (Y0) on an unbounded family of bases (C4.71), from log p ≥ 100·coeff, beyond any computation; §8 (the three-part base, Lemma TZ, the sizes) is written and not in Lean]",
 "## C4.37 ": f"[{DAY}: the two estimates of its §2.1 and the single-piece bound at the start of its §2.3 are in Lean (C4.72, C4.73); its §2.2 is claimed (issue 277); the partition, the near-vertex argument, the sum over pieces, (1), (2), (5) and the thresholds are not]",
 "## C4.41 ": f"[{DAY}: of the chain behind (b) and (Q), step (2) of target B (C4.36's sections 2 to 7 for the indexed family, and the count with (Y0) on an unbounded family of bases) is in Lean from thresholds beyond any computation (C4.45 to C4.71, C4.69 apart); the transfer estimate is begun (C4.72, C4.73)]",
}
t = get(E); lines = t.split("\n"); done = 0
for k, l in enumerate(lines):
    for key, P in PTR.items():
        if l.startswith(key):
            assert l.count(CL) == 1, key
            j = l.index(CL); lines[k] = l[:j] + " " + P + l[j:]; done += 1
assert done == 6, done
files[E] = "\n".join(lines)
t = get(E); i = t.index("## C4.69 "); files[E] = t[:i] + ENT + t[i:]
LOG.append({"file": E, "line": t[:i].count("\n") + 1, "old": "", "new": "entries C4.73, C4.72, C4.71, C4.70 above C4.69", "times": 1})

PP = "PUBLIC/publish.py"
rep(PP, '                    "contrib-checks/pr270/", "contrib-checks/pr272/", "contrib-checks/pr274/", "contrib-checks/pr276/",\n', "")
rep(PP, '"C4.68", "C4.69", "Z12.9"', '"C4.68", "C4.69", "C4.70", "C4.71", "C4.72", "C4.73", "Z12.9"', log=False)

OP = "PUBLIC/OPEN.md"
t = get(OP); a = t.index("Under check, merged and not yet refereed or recorded: pull requests 270"); b = t.index("In work here: nothing.", a)
files[OP] = t[:a] + "Under check: nothing. " + t[b:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": t[a:b], "new": "Under check: nothing. ", "times": 1})
rep(OP, "Pull requests\n  46 to 268 are checked and recorded; every\n  claim up to issue 267 was delivered", "Pull requests\n  46 to 276 are checked and recorded; every\n  claim up to issue 275 was delivered")
rep(OP, "on the starting mass (claim 269),", "on the starting mass (supplied at the root class 2 by C4.70),")
rep(OP, "written proof read twice, four Lean files of local lemmas; nothing about (X) or conjecture 4", "written proof read twice, four Lean files of local lemmas (in Lean on an unbounded family of bases from thresholds beyond any computation: C4.71); nothing about (X) or conjecture 4")
rep(OP, "its suffix half (Y0) proved on paper (C4.36)", "its suffix half (Y0) proved on paper (C4.36) and in Lean on an unbounded family of bases from thresholds beyond any computation (C4.71)")
rep(OP, "With (Y0), proved on paper at those bases\n   (C4.36),", "With (Y0), proved on paper at those bases\n   (C4.36) and in Lean on that unbounded family of bases from thresholds beyond any computation (C4.71: its `y0` takes every R prime to p with R² ≤ p^15, which covers these bases),")
rep(OP, "### High-value targets (2026-12-29; a judgement, highest first)", "### High-value targets (2026-12-30; a judgement, highest first)")
NB = bwrap("- **The lower bound on the starting mass of C4.36 §2, and the mass bound of §7, in Lean, at the root class 2** (contributed by "
"Lumen, pull request 270, statements audited twice here and compiled: `contrib-checks/pr270/`): at most (i − 1)(2i + 3)/p of the "
"roots fail by depth i, 1 − 3i²/p ≤ ν_i1 ≤ 1 + 8e·i²/p through depth ⌈p^(2/5)⌉, and with C4.66 to C4.68 ν_s1 ≥ 5/8 and ν_s1 ≥ "
"1 − 12·p^(−1/5) at every 1 ≤ s ≤ pR/8, for the indexed family, from log p of about 10^777 at n = 800, beyond any computation; "
"proved in Lean, contributed, compiled here unmodified; conjecture 4 is decided by nothing here (`contrib/lumen/initial-mass/`; "
"`EXPERIMENTS.md` C4.70).", 124) + bwrap(
"- **A count of unit classes and (Y0) on an unbounded family of bases, in Lean** (contributed by Lumen, pull request 272, "
"statements audited twice here and compiled: `contrib-checks/pr272/`): 5·p^(s−1) ≤ 8·4^s·|G_s| at every 1 ≤ s ≤ pR/8, and for "
"every B a prime p > B and R = p^6 + 1 with a good η at the depth of (Y0) (P < b^(1/6)), from log p of about 10^777, beyond any "
"computation; not Theorem TZ, (X), (b), (Q) or the transfer estimate; proved in Lean, contributed, compiled here unmodified; "
"conjecture 4 is decided by nothing here (`contrib/lumen/unit-count/`; `EXPERIMENTS.md` C4.71).", 124) + bwrap(
"- **The first estimate of C4.37 §2.1 in Lean, with a sharp constant** (contributed by Lumen, pull request 274, statements "
"audited twice here and compiled: `contrib-checks/pr274/`): |Σ e(f_j)| ≤ cot(πδ/2) ≤ 2/(πδ) when the differences are monotone "
"in one strip [a + δ, a + 1 − δ], in the discrete form, the derivative form and on the shifted grid that §2.3 uses; an estimate "
"of C4.37 §2.1, not the transfer estimate; proved in Lean, contributed, compiled here unmodified; conjecture 4 is decided by "
"nothing here (`contrib/lumen/first-derivative/`; `EXPERIMENTS.md` C4.72).", 124) + bwrap(
"- **The second estimate of C4.37 §2.1 and the single-piece bound of its §2.3, in Lean** (contributed by Lumen, pull request "
"276, statements audited twice here and compiled: `contrib-checks/pr276/`): |Σ e(f_j)| ≤ 4CM√μ + 9/√μ when μ ≤ |f″| ≤ Cμ, and "
"|Σ| ≤ 13N/√(RB) on the shifted grid under three finite inequalities; estimates of C4.37 §2.1 and §2.3, not the transfer "
"estimate; proved in Lean, contributed, compiled here unmodified; conjecture 4 is decided by nothing here "
"(`contrib/lumen/second-derivative/`; `EXPERIMENTS.md` C4.73).", 124)
rep(OP, "`EXPERIMENTS.md` C4.68).\n\n## 2. Open and unclaimed", "`EXPERIMENTS.md` C4.68).\n" + NB + "\n## 2. Open and unclaimed")
TB = wrap("**B. Raising the level of the chain behind (b), (Q) and C4.42** (item 1). What exists in Lean: the finite steps (C4.39, "
"`from_counts` C4.41, `realize` and `pair` C4.42), twenty-two steps of C4.36's sections 2 to 7 and the count of §1 (C4.45 to "
"C4.54, C4.56, C4.57, C4.61 to C4.68, C4.70, C4.71) and two estimates of C4.37 §2 (C4.72, C4.73), proved in Lean, "
"contributed, compiled here unmodified, statements audited twice against the recorded text: (1) and its passage through the "
"weights (C4.45, C4.46), (2) in its killed form with its summed error (C4.47, C4.48), the killed draws at adjacent depths with "
"one mass step (C4.49), the reference-law inputs as finite counts (C4.50), the continued draw with the comparison per lower root "
"(C4.51), the centre move with (6) reduced to a signed term T (C4.52), bounded for the indexed family (C4.65) with the parts of "
"that bound (C4.53, C4.54, C4.56, C4.57, C4.61 to C4.64), the steps after (6) (C4.66 to C4.68), the lower bound on the starting "
"mass (C4.70) and the count with (Y0) (C4.71). Left, in order: (1) the bound on T is in Lean, for the indexed family of C4.63, "
"whose word tests have the ordinary centre λ_j^n; (2) complete in Lean for the indexed family at the root class 2: one step of "
"(6) (C4.65), (7), (8) and the delayed bound (C4.66), the exceptional mass and the sum of the depth steps of §7 (C4.67), the "
"starting potential (C4.68) and the lower bound on the starting mass (C4.70), so that the mass at every depth 1 ≤ s ≤ pR/8 is at "
"least 5/8 and at least 1 − 12·p^(−1/5), and the passage to a count of classes with (Y0) on an unbounded family of bases "
"(C4.71), all from log p of about 10^777 at n = 800, beyond any computation; (3) the transfer estimate of C4.37: in Lean its two "
"estimates of §2.1 and the single-piece bound of §2.3 (C4.72, C4.73); claimed its §2.2 (issue 277); open: the partition into "
"pieces and the near-vertex argument, the sum over pieces, (1), (2) and (5) of C4.37 and its thresholds; then the assembly "
"(C4.36 §8 and C4.41 are written, not Lean), effective thresholds and a reading by a person. Every constant so far is exp(O(n)) "
"(about 10^486 at n = 800 for (5), about 10^771 for the drift, about 10^775 for the coefficient of (6)), and the threshold for "
"(8) and what follows it is log p of about 10^777. Conjecture 4 is decided by nothing here.", 124)
TC = wrap("**C. A second nice number found without enumeration** (the goal of the search itself; items 4 and 7). No second nice "
"number is known explicitly; the one known is 69 in base 10. On the search's count model (the admissible n of a base times the "
"chance that square and cube together use every digit once, with the residue factor) the expected number of nice numbers is "
"8.5·10^−4 in base 64 and 3.2·10^−4 in base 65, 0.012 over bases 58 to 80, 0.14 over 58 to 100, 0.35 over 58 to 110, and the "
"running total passes 1 at base 120 (1.43 over 58 to 120). Enumeration stops long before: at one femtosecond per admissible n, "
"about the measured rate of one current graphics card, base 64 takes 56 days, base 80 about 6·10^8 days, and base 120 has about "
"2·10^48 admissible n. So on this model a second nice number most likely sits in a base between about 110 and 200 (10^43 to "
"10^90 admissible n), out of reach of any listing. Wanted: a method that produces a nice number in such a base, or decides one "
"such base, at a cost far below the size of its range: a construction; a search on the digit conditions from both ends that "
"meets in the middle; a method on carries or lattices; a proof that confines the candidates to a set small enough to list. A "
"number found is verified by one squaring and one cubing and is recorded at once, whatever the method. What is on record does "
"not do it: the existence results (conjecture 1 at b = 2^k; Z12.7, Z12.8, Z12.19, Z12.20) are counts with thresholds beyond any "
"computation and construct nothing; the listing methods save nothing at a computable base (C4.2, item 7); exact resolution of "
"the middle digits is the obstruction (item 4). No method is known. A negative result with a reason (why a family of methods "
"cannot reach base 110) is recorded too.", 124)
t = get(OP); a = t.index("**B. Raising the level of the chain"); b = t.index("Conjecture 4 is decided by nothing here.\n", a) + len("Conjecture 4 is decided by nothing here.\n")
old_b = t[a:b].count("\n"); assert TB.count("\n") <= old_b + 4, (TB.count("\n"), old_b)
assert t[b:].startswith("\nNext, existence of nice numbers beyond prime powers")
files[OP] = t[:a] + TB + "\n" + TC + t[b:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": t[a:b], "new": TB + "\n" + TC, "times": 1})
t = get(OP); n2, c = re.subn(r"twenty(\s+)steps of C4\.36's sections 3 to 7, C4\.45 to C4\.54, C4\.56, C4\.57, C4\.61 to C4\.68", r"twenty-two\1steps of C4.36's sections 2 to 7 and the count of §1, C4.45 to C4.54, C4.56, C4.57, C4.61 to C4.68, C4.70, C4.71, and two estimates of C4.37 §2, C4.72, C4.73", t); assert c == 2, c
n2, c2 = re.subn(r"twenty steps of C4\.36's sections 3 to 7 \(C4\.45 to C4\.54, C4\.56, C4\.57, C4\.61 to C4\.68\)", r"twenty-two steps of C4.36's sections 2 to 7 and the count of §1 (C4.45 to C4.54, C4.56, C4.57, C4.61 to C4.68, C4.70, C4.71) and two estimates of C4.37 §2 (C4.72, C4.73)", n2); assert c2 == 1, c2
files[OP] = n2
LOG.append({"file": OP, "line": 0, "old": "twenty steps ... (3 places)", "new": "twenty-two steps ... C4.70, C4.71 and two estimates of C4.37 §2", "times": 3})
t = get(OP); assert "twenty steps" not in t and "twenty\n" not in t and "under check, not recorded" not in t and "not \"ν_s1 ≥ 1 − o(1)\"" not in t
assert "Under check, merged" not in t and "pull requests 270 (" not in t
n2 = re.sub(r"Updated 2026-12-\d\d \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t, count=1); assert n2 != t; files[OP] = n2

RM = "PUBLIC/README.md"
rep(RM, "twenty steps of C4.36's sections 3 to 7, C4.45 to C4.54, C4.56, C4.57, C4.61 to C4.68 (with (6), (7), (8) and the sum of §7 as a comparison of masses, with no lower bound on the starting mass, for the indexed family, from thresholds beyond any computation),",
        "twenty-two steps of C4.36's sections 2 to 7 and the count of §1, C4.45 to C4.54, C4.56, C4.57, C4.61 to C4.68, C4.70, C4.71 (with (6), (7), (8), the mass bound of §7 at the root class 2 and (Y0) on an unbounded family of bases, for the indexed family, from thresholds beyond any computation), and two estimates of C4.37 §2, C4.72, C4.73,")
rep(RM, "with parts of C4.36 in Lean (C4.45 to C4.54, C4.56, C4.57, C4.61 to C4.68)", "with parts of C4.36 in Lean (C4.45 to C4.54, C4.56, C4.57, C4.61 to C4.68, C4.70, C4.71; two estimates of C4.37 §2, C4.72, C4.73)")

Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: C4.70 to C4.73 recorded (pull requests 270, 272, 274, 276, Lumen; proved in Lean, contributed, compiled here unmodified, statements audited twice): the lower bound on the starting mass and ν_s1 ≥ 5/8 at the root class 2, the count of classes with (Y0) on an unbounded family of bases, both from log p of about 10^777, beyond any computation, and the two estimates of C4.37 §2.1 with the single-piece bound of §2.3; step (2) of target B complete in Lean; target C (a second nice number without enumeration) opened; nothing under check; issue 277 claimed and open; nothing in work here; conjecture 4 open, decided by nothing here).** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J)
hd = "## 2026-12-30: daily cycle 51"
i = t.index(hd); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 178):** C4.70 (pull request 270: the starting mass, ν_s1 ≥ 5/8 at the root class 2), C4.71 (272: the count of classes, (Y0) on an unbounded family of bases), C4.72, C4.73 (274, 276: the estimates of C4.37 §2.1 and the single-piece bound of §2.3) recorded; pointers C4.36, C4.37, C4.41, C4.66, C4.67, C4.68; OPEN (1(e) under check nothing, 46 to 276, issue 275; four contributed bullets; target B rewritten, step (2) complete; new target C; items 1 and 8 and the C4.36 and C4.68 bullets; \"twenty steps\" now \"twenty-two steps … and two estimates of C4.37 §2\" in three places), README two clauses; pr270/272/274/276 exclusion removed; plan line 4: nothing under check, issue 277 claimed and open; not pushed.\n\n") + t[j+1:]
for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r178_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG), "TB", TB.count("\n"), "TC", TC.count("\n"))
