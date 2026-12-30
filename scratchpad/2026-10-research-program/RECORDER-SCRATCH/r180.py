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
raw = (R/"RECORDER-SCRATCH/r180_entries.txt").read_text().replace("@DAY@", DAY)
out = []
for para in raw.split("\n\n"):
    para = para.strip("\n")
    if not para: continue
    if para.startswith("## "): out.append(para + "\n\n"); continue
    for b in para.split("\n"): out.append(bwrap(b))
    out.append("\n")
ENT = "".join(out)
assert ENT.count("## C4.") == 2 and "@DAY" not in ENT
import re as _re
def flat(s): return " ".join(s.split())
# ---------- Part I: Z12.20, Z12.19 ----------
t = get(E)
a20 = t.index("## Z12.20 "); a19 = t.index("## Z12.19 "); a18 = t.index("## Z12.18 ")
s20 = t[a20:a19]; s19 = t[a19:a18]
OLDL = "a theorem in Lean, audited once by an agent of this program that took no part in the work, accepted with reservations;"
NEWL = "a theorem in Lean, audited twice, each time by an agent of this program that took no part in the work (the second took no part in the first audit either), accepted with reservations both times;"
OLDT = "(2026-12-27; audit 19:09–20:48 UTC; `Z12/AUDIT-FAM.md`, evidence `Z12/audit-fam/`)"
NEWT = "(2026-12-27; audit 19:09–20:48 UTC; `Z12/AUDIT-FAM.md`, evidence `Z12/audit-fam/`; second audit 2026-12-30 18:16–20:25 UTC, `Z12/AUDIT-FAM2.md`, evidence `Z12/audit-fam2/`)"
for s in (s20, s19):
    assert s.split("\n")[0].count(OLDL) == 1 and s.split("\n")[0].count(OLDT) == 1
s20 = s20.replace(OLDL, NEWL, 1).replace(OLDT, NEWT, 1)
s19 = s19.replace(OLDL, NEWL, 1).replace(OLDT, NEWT, 1)
P2 = f"[{DAY}: audited twice; see the bullet \"{DAY}, second audit\" below]"
assert s20.count("A theorem in Lean, audited once;") == 1
s20 = s20.replace("A theorem in Lean, audited once;", "A theorem in Lean, audited once " + P2 + ";")
m = _re.search(r"no witness can be read off(\s+)\(M = 20·\(N\+1\)·\(K!\)\^K in terms of them\)", s20); assert m
s20 = s20[:m.end()] + f" [{DAY}: that no witness can be read off and this form of M are read from the proofs, not part of the statements (second audit, finding G1)]" + s20[m.end():]
assert s20.count("every multiple of M is ≡ 0 mod 20.") == 1
s20 = s20.replace("every multiple of M is ≡ 0 mod 20.", f"every multiple of M is ≡ 0 mod 20 [{DAY}: read from the proofs, not part of the statements (second audit, finding G1)].")
assert s19.count("one audit; the sources") == 1
s19 = s19.replace("one audit; the sources", "one audit " + P2 + "; the sources")
COMMON = ("(`Z12/AUDIT-FAM2.md`, evidence `Z12/audit-fam2/`; by an agent of this program that took no part in the work or in the "
"first audit and did not open the first audit's check files, scripts or outputs). Verdict as the first: ACCEPTED WITH RESERVATIONS "
"for commit `984c6ba` (tree `ecea8c00`); every result of the first audit reproduced; no difference of substance. **Build**: all "
"522 modules from empty in one pass on Mathlib alone (the first audit built 513 and then the nine of the increment on top), 0 "
"failures, no `sorry`, 228 axiom lines all [propext, Classical.choice, Quot.sound]; the 23 targets on the three standard axioms; "
"`every_large_base_const` and `nice_multiples` print exactly as claimed; the plain types closed over unchanged statement-file "
"definitions and `mainTerm` only; the `assembly` of `cutoff` and `progression` discharged by the proved `eventually_nice_grow`, "
"`eventually_many_grow`; the `_of_sites` closures assume no prime power (55,449 and 55,443 constants, 0 flagged). **Second "
"kernel**: nanoda on one export of all 28 roots, \"Checked 61106 declarations with no errors\" (the first audit's two exports of "
"fewer roots gave 60,951 and 60,904: a larger union, a finding about neither audit). **Checks the first audit did not make**: the "
"order and completeness of the build list (522 distinct lines, 796 project import edges, 0 violations); every added `set_option` "
"with its scope and the declaration it governs (15 lines, all resource limits); `Nice 10 69` and `¬ Nice 10 68` by `decide`. "
"**Membership**: 54 examples of its own, none of the first audit's numbers, and the infinite family 20^k = 2^(2k)·5^k proved in "
"FWide, F16 and F40. **Against the first audit** (its eight differences): (1) the second-kernel count, as above; (2) the first "
"audit's record itemises the 27 added definitions as 6 + 3 + \"14 more of ours\" + 5: there are 13 more of ours, and the total 27 "
"is right; (3) 46 \"warning:\" lines in 19 modules here against 28 warnings in 17 modules plus 5 lines in the increment there: "
"lines counted against warnings, the same modules and kinds; (4) one pass of 522 here against 513 and then nine there, both with 0 "
"failures; (5) the membership numbers differ by design (20^k here, 45^k there), all compile; (6) the public copy at `0cf3b594` "
"now and `8da78a54` then, the twelve contributed files equal; (7) `Nice 10 69` and `¬ Nice 10 68` compiled here and not recorded "
"there: new evidence, no conflict; (8) the first audit's sentences carry the two proof-level facts that the record repeats "
"(finding G1), true of the proofs. **Not covered by this audit**: the proofs not read; Mathlib not rebuilt; `leanchecker --fresh` "
"not run; nanoda's count not itemised; B ≥ 2^120000 not traced; no explicit infinite F3 family; the type closures compared with the "
"outside sources at source level, not by hashing compiled constants of both builds. ")
B20 = bwrap(f"- **{DAY}, second audit** " + COMMON + "**Wording** (its section G): finding G1, the three sentences \"every multiple "
"of M is ≡ 0 mod 20\", \"M = 20·(N+1)·(K!)^K\" and \"no witness can be read off\" are true of the proofs and not contained in the "
"printed statements (marked above); the fine point on b = 2ℓ: it falls under a whole component below K only if K > 2, which the "
"statement neither asserts nor excludes (this entry's \"unless K ≤ 2\" says so). Level from now on: a theorem in Lean, audited "
"twice, each time by an agent of this program that took no part in the work (the second took no part in the first audit "
"either), accepted with reservations both times; proofs read by nobody; K, B and M not numbers.", 124)
B19 = bwrap(f"- **{DAY}, second audit** " + COMMON + "Level from now on: a theorem in Lean, audited twice, each time by an agent "
"of this program that took no part in the work (the second took no part in the first audit either), accepted with reservations "
"both times; proofs read by nobody; B not a number.", 124)
s20 = s20.rstrip("\n") + "\n" + B20 + "\n"
s19 = s19.rstrip("\n") + "\n" + B19 + "\n"
files[E] = t[:a20] + s20 + s19 + t[a18:]
LOG.append({"file": E, "line": t[:a20].count("\n") + 1, "old": "Z12.20, Z12.19 headers/limits", "new": "audited twice; G1 marked; second-audit bullets", "times": 1})
# ---------- Part II: entries and pointers ----------
CL = " (contributed by Lumen;"
PTR = {
 "## C4.77 ": f"[{DAY}: its `mode_off` and `mode_cubic` are summed over one shell of frequencies in C4.78, whose `data_of_short` uses the redundancy among the scale conditions that the second report on C4.77 noted]",
 "## C4.75 ": f"[{DAY}: its `shell_bound` counts the exceptional frequencies of C4.78 (with its R set to the cube root of K), through the equivalence `exception_iff`]",
 "## C4.37 ": f"[{DAY}: of its §2.3 the sum over one shell of frequencies (C4.78) and over the dyadic shells up to an inclusive cutoff (C4.79) are in Lean, so that the left side of its display (2) is bounded by a finite expression under displayed finite hypotheses; the right side of (2) (the derivation of the hypotheses from the record's parameters, the substitution and the exponent arithmetic; its finite part is claimed, issue 289), (1), (5) and the thresholds are not in Lean]",
 "## C4.41 ": f"[{DAY}: of the transfer estimate behind (b) and (Q), the resonance count of C4.37 §2.2 and the estimates of its §2.3 up to the sum over the dyadic shells are in Lean (C4.72 to C4.79); the estimate itself is not]",
}
t = get(E); lines = t.split("\n"); done = 0
for k, l in enumerate(lines):
    for key, P in PTR.items():
        if l.startswith(key):
            assert l.count(CL) == 1, key
            j = l.index(CL); lines[k] = l[:j] + " " + P + l[j:]; done += 1
assert done == 4, done
files[E] = "\n".join(lines)
t = get(E); i = t.index("## C4.77 "); files[E] = t[:i] + ENT + t[i:]
LOG.append({"file": E, "line": t[:i].count("\n") + 1, "old": "", "new": "entries C4.79, C4.78 above C4.77", "times": 1})
# ---------- publish.py ----------
PP = "PUBLIC/publish.py"
rep(PP, '    ("Z12/AUDIT-FAM.md", "Z12/AUDIT-FAM.md"), ("Z12/audit-fam", "Z12/audit-fam"),\n',
        '    ("Z12/AUDIT-FAM.md", "Z12/AUDIT-FAM.md"), ("Z12/audit-fam", "Z12/audit-fam"),\n'
        "    # Z12.19, Z12.20 (the second audit's report and its evidence folder; one list of names is left out for its size)\n"
        '    ("Z12/AUDIT-FAM2.md", "Z12/AUDIT-FAM2.md"), ("Z12/audit-fam2", "Z12/audit-fam2"),\n')
rep(PP, '                    "contrib-checks/pr286/", "contrib-checks/pr288/",\n', "")
rep(PP, '                    # referee work in progress since',
        "                    # the second audit's list of declaration names (925 KB; the report does not cite it)\n"
        '                    "Z12/audit-fam2/eventeo-logs/projnames.tsv",\n'
        '                    # referee work in progress since')
rep(PP, '"C4.76", "C4.77", "Z12.9"', '"C4.76", "C4.77", "C4.78", "C4.79", "Z12.9"', log=False)
# ---------- OPEN ----------
OP = "PUBLIC/OPEN.md"
t = get(OP); a = t.index("Claimed: nothing. Under check, merged and not yet refereed or recorded: pull requests 286"); b = t.index(" Existence at prime powers is", a)
assert "In work here: a second independent audit of the Lean theorems of Z12.19 and Z12.20" in t[a:b]
NEW1E = ("Claimed: issue 289 (the saving that display (2) of C4.37 requires, from the finite bound of C4.79 at rounded partition and "
"frequency scales, under explicit finite inequalities, in Lean; part of step (3) of target B). Under check: nothing. In work here: nothing.")
files[OP] = t[:a] + NEW1E + t[b:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": t[a:b], "new": NEW1E, "times": 1})
rep(OP, "Pull requests\n  46 to 284 are checked and recorded", "Pull requests\n  46 to 288 are checked and recorded")
rep(OP, "at least a constant, theorems in Lean, audited once (Z12.19, Z12.20).", "at least a constant, theorems in Lean, audited twice (Z12.19, Z12.20).")
t = get(OP)
n2, c = _re.subn(r"a theorem in Lean(\s+)audited once \(Z12\.19, Z12\.20\)", r"a theorem in Lean\1audited twice (Z12.19, Z12.20)", t); assert c == 1, c
n2, c = _re.subn(r"\(d2\) \*\*a whole component below K\*\* \(b = 2ℓ first\), \(d3\) \*\*an effective threshold\*\*, \(d4\) \*\*a reading by a person or an(\s+)independent rebuild\*\*\.",
   r"(d2) **a whole component below K** (b = 2ℓ first, unless K ≤ 2, which the statement neither asserts nor excludes), (d3) **an effective threshold**, (d4) **a reading by a person or an\1independent formal check** (the second audit is done).", n2); assert c == 1, c
n2, c = _re.subn(r"large\. Theorems in Lean, audited once, accepted with reservations:", "large. Theorems in Lean, audited twice, each time by an agent of this program that took no part in the work, accepted with reservations both times:", n2); assert c == 1, c
n2, c = _re.subn(r"b = 2ℓ first, and every b with v₂\(b\) = 1\.", "b = 2ℓ first, and every b with v₂(b) = 1 (unless K ≤ 2, which the statement neither asserts nor excludes).", n2); assert c == 1, c
n2, c = _re.subn(r"\(d4\) \*\*a reading by a person or an independent(\s+)rebuild\*\*: the statements and the audit are public, the sources are not\.",
   r"(d4) **a reading by a person or an independent\1formal check**: the second independent audit is done (Z12.19, Z12.20, audited twice); a reading by a person and an independent formal check of the statements against a second formalisation remain; the statements and the audits are public, the sources are not.", n2); assert c == 1, c
n2, c = _re.subn(r"existence is a theorem in Lean, audited once, Z12\.19, Z12\.20", "existence is a theorem in Lean, audited twice, Z12.19, Z12.20", n2); assert c == 1, c
files[OP] = n2
LOG.append({"file": OP, "line": 0, "old": "audited once (Z12.19/Z12.20) x5; (d2) clause x2; (d4) x2", "new": "audited twice; unless K ≤ 2; formal check", "times": 1})
t = get(OP)
n2, c = _re.subn(r"six(\s+)entries(\s+)on(\s+)C4\.37(\s+)§2(\s+)\(C4\.72(\s+)to(\s+)C4\.77\)", r"eight\1entries\2on\3C4.37\4§2\5(C4.72\6to\7C4.79)", t); assert c == 2, c
n2, c2 = _re.subn(r"six(\s+)entries(\s+)on(\s+)C4\.37(\s+)§2,(\s+)C4\.72(\s+)to(\s+)C4\.77", r"eight\1entries\2on\3C4.37\4§2,\5C4.72\6to\7C4.79", n2); assert c2 == 2, c2
files[OP] = n2
LOG.append({"file": OP, "line": 0, "old": "six entries on C4.37 §2 (C4.72 to C4.77) x4", "new": "eight entries ... C4.79", "times": 4})
rep(OP, "not the sum over a shell (delivered in pull request 286, under check), not the transfer", "not the sum over a shell (that is C4.78), not the transfer")
NB = bwrap("- **The mean square of C4.37 §2.3 summed over one frequency shell, in Lean** (contributed by Lumen, pull request 286, "
"statements audited twice here and compiled: `contrib-checks/pr286/`): for integers K, m ≥ 1 and R, N, w > 0 with mw = 1/4, "
"Nw ≥ 2, R ≤ N and 24Kw ≤ 1, for any set of integer pairs with K ≤ max(|u|, |v|) < 2K and any shift, Σ_i P_i Σ_S |S_i|² ≤ "
"(32448 + 194688·H_m)K/(w²R) + 6912K^(8/3)/(wR²) + 61406100π²K/(wR^(2/3)); given C4.75 and C4.77; the sum over one shell under "
"displayed finite hypotheses, no content at a reachable size (below the trivial 12K² only for R above about 4.2·10^13); not the "
"sum over the dyadic shells, not the transfer estimate; proved in Lean, contributed, compiled here unmodified; conjecture 4 is "
"decided by nothing here (`contrib/lumen/shell-energy/`; `EXPERIMENTS.md` C4.78).", 124) + bwrap(
"- **The sum over the dyadic frequency shells of C4.37 §2.3, in Lean** (contributed by Lumen, pull request 288, statements "
"audited twice here and compiled: `contrib-checks/pr288/`): under the same grid conditions and 24Lw ≤ 1, for any set of integer "
"pairs with 0 < max(|u|, |v|) ≤ L the weighted mean square is at most 2L·[(32448 + 194688·H_m)/(w²R) + 6912L^(5/3)/(wR²) + "
"61406100π²/(wR^(2/3))], with H_m ≤ 1 + ⌊log₂ m⌋; with L = 2D this bounds the left side of display (2) of C4.37 by a finite "
"expression; given C4.78; under displayed finite hypotheses, no content at a reachable size; display (2) itself, its saving and "
"the derivation of the hypotheses from the record's parameters are not in Lean (the finite part of the saving is claimed, issue "
"289); not the transfer estimate; proved in Lean, contributed, compiled here unmodified; conjecture 4 is decided by nothing here "
"(`contrib/lumen/dyadic-energy/`; `EXPERIMENTS.md` C4.79).", 124)
rep(OP, "`EXPERIMENTS.md` C4.77).\n\n## 2. Open and unclaimed", "`EXPERIMENTS.md` C4.77).\n" + NB + "\n## 2. Open and unclaimed")
t = get(OP); a = t.index("**B. Raising the level of the chain"); b = t.index("\n\n**C. A second nice number", a) + 1
old = t[a:b]; fl = flat(old)
assert fl.count("and eight entries on C4.37 §2 (C4.72 to C4.79), proved in Lean") == 1
k0 = "(C4.76) and the weighted sum over the intervals at one frequency (C4.77), each under displayed finite hypotheses;"
s0 = fl.index(k0); s1 = fl.index("and its thresholds;", s0) + len("and its thresholds;")
S3 = ("(C4.76), the weighted sum over the intervals at one frequency (C4.77), the sum over one shell of frequencies (C4.78) and the "
"sum over the dyadic shells up to an inclusive cutoff, which bounds the left side of display (2) by a finite expression (C4.79), "
"each under displayed finite hypotheses; claimed: the saving that (2) requires, from that finite bound at rounded scales under "
"explicit finite inequalities (issue 289); open: the passage from the record's real parameters to such inequalities (written in "
"the notes and the reports, not in Lean), (1) and (5) of C4.37 and its thresholds;")
fl2 = fl[:s0] + S3 + fl[s1:]
TB = wrap(fl2, 124)
assert TB.count("\n") <= old.count("\n") + 3, (TB.count("\n"), old.count("\n"))
files[OP] = t[:a] + TB + t[b:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": old, "new": TB, "times": 1})
t = get(OP)
for bad in ["Under check, merged", "under check, not recorded", "six entries on C4.37", "In work here: a second independent audit", "delivered in pull request 286", "audited once (Z12.19", "audited once, Z12.19", "Claimed: nothing."]:
    assert bad not in flat(t), bad
assert "Claimed: issue 289" in t and "claim up to issue 287 was delivered" in t
n2 = _re.sub(r"Updated 2026-12-\d\d \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t, count=1); assert n2 != t; files[OP] = n2
# ---------- README ----------
RM = "PUBLIC/README.md"
rep(RM, "Z12.19, Z12.20; Lean; audited once, with a fresh build and a second kernel; accepted with reservations;", "Z12.19, Z12.20; Lean; audited twice, each time with a fresh build and a second kernel; accepted with reservations both times;")
rep(RM, "and six entries on C4.37 §2, C4.72 to C4.77 (its two estimates of §2.1, the count of resonant vertices of one shell of §2.2 and the estimates of §2.3 at one frequency, under displayed finite hypotheses),",
        "and eight entries on C4.37 §2, C4.72 to C4.79 (its two estimates of §2.1, the count of resonant vertices of one shell of §2.2 and the estimates of §2.3 at one frequency, summed over one shell and over the dyadic shells up to a cutoff, under displayed finite hypotheses),")
rep(RM, "six entries on C4.37 §2, C4.72 to C4.77)", "eight entries on C4.37 §2, C4.72 to C4.79)")
assert "six entries" not in get(RM)
# ---------- RESULTS ----------
RS = "PUBLIC/RESULTS.md"
t = get(RS); a = t.index("- **Beyond prime powers.**"); b = t.index("\n- **Problem.**", a) + 1
fl = flat(t[a:b])
o1 = ("audited once by an AI agent that took no part in the work (a fresh build of 513 modules on Mathlib alone, no `sorry`, the three "
"standard axioms, the type closures, a census of the dependency closures, nanoda \"Checked 60951 declarations with no errors\" and, for "
"the increment, 60904): accepted with reservations.")
n1 = ("audited twice, each time by an AI agent that took no part in the work (the first: a fresh build of 513 modules and then the nine "
"of the increment on Mathlib alone, no `sorry`, the three standard axioms, the type closures, a census of the dependency closures, "
"nanoda \"Checked 60951 declarations with no errors\" and 60904; the second, which took no part in the first: all 522 modules built "
"afresh in one pass, nanoda \"Checked 61106 declarations with no errors\" on one export of all the roots): accepted with reservations "
"both times.")
assert fl.count(o1) == 1; fl = fl.replace(o1, n1)
o2 = "b = 2ℓ and every b with v₂(b) = 1 included."; assert fl.count(o2) == 1
fl = fl.replace(o2, "b = 2ℓ and every b with v₂(b) = 1 included unless K ≤ 2, which the statement neither asserts nor excludes.")
o3 = "[`Z12/AUDIT-FAM.md`](Z12/AUDIT-FAM.md)."; assert fl.count(o3) == 1
fl = fl.replace(o3, "[`Z12/AUDIT-FAM.md`](Z12/AUDIT-FAM.md), [`Z12/AUDIT-FAM2.md`](Z12/AUDIT-FAM2.md).")
NBR = bwrap(fl, 124)
files[RS] = t[:a] + NBR + t[b:]
LOG.append({"file": RS, "line": t[:a].count("\n") + 1, "old": t[a:b], "new": NBR, "times": 1})
t = get(RS); n2, c = _re.subn(r"\(state of 2026-12-\d\d \d\d:\d\d UTC\)", f"(state of {DAY} {ST} UTC)", t, count=1); assert c == 1; files[RS] = n2
# ---------- LEDGER, JOURNAL ----------
Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: Z12.19 and Z12.20 audited twice (second audit `Z12/AUDIT-FAM2.md`: accepted with reservations, every result of the first reproduced, finding G1 marked in Z12.20, the b = 2ℓ clause \"unless K ≤ 2\" added in OPEN and RESULTS); C4.78, C4.79 recorded (pull requests 286, 288, Lumen; proved in Lean, contributed, compiled here unmodified, statements audited twice): the mean square of C4.37 §2.3 summed over one frequency shell (given C4.75 and C4.77) and over the dyadic shells up to an inclusive cutoff (given C4.78), which bounds the left side of display (2) by a finite expression under displayed finite hypotheses; of step (3) of target B the resonance count and the estimates of §2.3 up to the sum over the dyadic shells are in Lean, the right side of (2) is not; issue 289 claimed and open; nothing under check; nothing in work here; conjecture 4 open, decided by nothing here).** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J)
hd = "## 2026-12-30: daily cycle 51"
i = t.index(hd); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 180):** Part I: Z12.19 and Z12.20 audited twice (`Z12/AUDIT-FAM2.md`, evidence `Z12/audit-fam2/`): headers and limits in place, a dated second-audit bullet in each, finding G1 marked in Z12.20; OPEN (1(e), \"audited twice\" in five places, the b = 2ℓ clause in 3(d2) twice, (d4) made true twice), README one clause, RESULTS (the audit sentence, the b = 2ℓ clause, the second link); publish.py two COPY entries and `projnames.tsv` excluded. Part II: C4.78 (pull request 286: the sum over one frequency shell, given C4.75 and C4.77), C4.79 (288: the sum over the dyadic shells up to a cutoff, given C4.78) recorded; pointers C4.37, C4.41, C4.75, C4.77; OPEN (1(e) claimed issue 289, under check nothing, in work here nothing; 46 to 288; two contributed bullets; target B step (3); \"six entries\" now \"eight entries on C4.37 §2 (C4.72 to C4.79)\" in four places), README two clauses; pr286/pr288 exclusion removed; not pushed.\n\n") + t[j+1:]
for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r180_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG), "TB", TB.count("\n"), "old", old.count("\n"))
