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
PTR = {
 "## C4.54 ": f"[{DAY}: the reference-side count that its `transfer` at t = 2(n + 1) would be compared with is proved in Lean (C4.56, a reference count); the identification of the two is not]",
 "## C4.50 ": f"[{DAY}: its `product_loss`, `narrow_tests` and `ordinary_tests` are used with the constants 4 and 1 by the full-word reference count of C4.56]",
 "## C4.36 ": f"[{DAY}: a reference count on full words behind (5) of its §5.1 is proved in Lean (C4.56); (5) is not]",
}
t = get(E); lines = t.split("\n"); done = 0
for k, l in enumerate(lines):
    for key, P in PTR.items():
        if l.startswith(key):
            j = l.index(" (contributed by Lumen;"); lines[k] = l[:j] + " " + P + l[j:]; done += 1
assert done == 3
files[E] = "\n".join(lines)
C56 = (
"## C4.56 Conjecture 4, a two-sided reference count in Lean of the pairs of full reference words with one prescribed final letter and earlier avoidance: an exact bijection with clean prefix pairs and their admissible completions, and bounds from a bin interval and C4.50's product loss (contributed by Lumen; pull request 244, issue 243; proved in Lean, contributed, compiled here unmodified; statements audited twice against the recorded text; a reference count, not (5); nothing about conjecture 4) (" + DAY + "; `contrib/lumen/legal-completions/`, merged `0ea531ee`; checks `contrib-checks/pr244/CHECK-A.md`, `CHECK-B.md`; Lean compile `contrib-checks/compile-2026-12-29f/REPORT.md`; assignment `contrib-checks/ASSIGNMENTS-2026-12-29f.md`)\n"
"\n"
"- **Limits first.** Proved in Lean, contributed; compiled here unmodified (19 public theorems, namespace `Lumen.Completions`,\n"
"  18 on the three standard axioms and `thin` on two of them; no `sorry`); built on C4.50 (definitions imported, not\n"
"  copied), importing neither C4.53 nor C4.54; statements audited twice against the recorded text. Both referees: no error\n"
"  and no gap found; proved as stated, as a reference count. It is a count under the reference law on FULL words: it changes\n"
"  no statement of the record and delivers no estimate of the record as such. Conjecture 4 is decided by nothing here.\n"
"  **Must not be read as:** (5); the identification with the path event or with C4.54's Q(I·f); a normalised probability;\n"
"  the density; the double hit; (4); the bound on T; (6); the chain; conjecture 4; that the equal-offset step is removed.\n"
"- **The statement** (section (j) of both reports and the compile report's table): for positive p, R, b = pR, two classes\n"
"  of ordinary words of length n + 1 (residues A, B modulo R^(n+1)), an alphabet S, a finite set F and a letter z < b in\n"
"  S ∩ F, let H count the ordered pairs of full words whose first word ends in z, whose 2(n + 1) letters are distinct and in\n"
"  S, and whose two length-n prefixes avoid F (the second last letter may lie in F). With X the narrow prefix class that z\n"
"  prescribes, Y the ordinary prefix class of the second word, G the number of pairs of internally distinct prefixes in S\n"
"  that share no letter and avoid F: H is the sum over those G pairs of the number of admissible second last letters\n"
"  (`count_pairs`, an exact bijection `forward`, `backward`; no coprimality, no width condition); for coprime p, R and bin\n"
"  bounds L ≤ #{d ∈ S : d < b, d ≡ s (mod R)} ≤ U for every s < R (`Bins`): G·L ≤ H + G·(2n + 1) and H ≤ G·U (`sandwich`);\n"
"  under C4.50's `Windows p R n k t` as well, with a the product of the numbers of internally distinct words in S in X and in\n"
"  Y: a·L ≤ H + (n² + 5n|F| + 2n + 1)·|X|·|Y| and H ≤ a·U (`full_hit`); the same count with the two words exchanged\n"
"  (`other_slot`).\n"
"- **What it replaces.** Nothing of the record word for word. It is the reference-side count for a derivation of (5) of\n"
"  C4.36 §5.1 that passes through a density over all 2(n + 1) letters, the last pair included (the shape of C4.54's\n"
"  `transfer` at t = 2(n + 1)); the record's own two-stage argument uses only the prefix count G, which C4.50's\n"
"  `product_loss` already bounds, and takes the last letter under the draw.\n"
"- **Points for the record.** (i) **Which event**: `event` pins the whole first last letter and asks the second last letter\n"
"  to be legal; the identification of the legal path event of the continued draw with it, and of C4.54's proposal average\n"
"  on legal endpoints with these word pairs, is not made (claim 245); the contributor's remark that counting full pairs\n"
"  removes the record's marginal step at equal last offsets holds for the reference count only: in the draw that step\n"
"  moves into the density of the last pair. (ii) **The scale of the loss**: it is on the scale p·|X|·|Y|; against H (about\n"
"  λ^(2n+1) times that scale; a heuristic size, not a theorem) it is (n² + 5n|F| + 2n + 1)·λ^(−2n−1)/p: at n = 800,\n"
"  |F| ≤ n, λ = 3/4 the lower bound has content only for p above about 4·10^206 and a relative loss below 1/10 for p above\n"
"  about 4·10^207 (5.5·10^161 at λ = 4/5, 3.8·10^6 at λ = 1): the recorded O(1/p) at fixed n with a constant exp(O(n)).\n"
"  (iii) z ∈ S and z ∈ F are both needed (a counterexample with z ∈ S ∖ F at p = 5, R = 1, n = 1); the normalisation is\n"
"  p^(2n+2), with |X| = p^n/R up to rounding (C4.50's `counts`). (iv) `Bins.cap` (L ≤ p) is redundant and U ≥ L is forced.\n"
"  (v) Measured, exact, own programs: the bijection set by set in 4,344 cases (referee B: 4,000 coprime, 39 at `Windows`\n"
"  sizes, the 5 rows of the notes' table and 300 with gcd(p, R) > 1), 34 cases with every statement and mutant (referee A),\n"
"  all five rows of the notes' table reproduced by both; under `Windows` with R > 1 only R = 2 can be enumerated and there\n"
"  the lower bound of `full_hit` holds trivially: the narrow-class route is tested by enumeration only where the bound says\n"
"  nothing; two mutants cannot fail under `Windows` (the loss without 2n + 1: room 11p − 6 at R = 1, n = 1; U replaced by L\n"
"  fails only at the level of `sandwich`); the fixed-bin mutant is caught only by the exact identity. (vi) The contributed\n"
"  `check.py` has no mutants and no case outside the hypotheses; its lower-bound check is vacuous at (9, 2, 3).\n"
"\n")
t = get(E); i = t.index("## C4.55 "); files[E] = t[:i] + C56 + t[i:]
LOG.append({"file": E, "line": t[:i].count("\n") + 1, "old": "", "new": "entry C4.56 above C4.55", "times": 1})

PP = "PUBLIC/publish.py"
rep(PP, '                    "contrib-checks/pr244/", "contrib-checks/compile-2026-12-29f/",\n', "")
rep(PP, '"C4.54", "C4.55", "Z12.9"', '"C4.54", "C4.55", "C4.56", "Z12.9"', log=False)

OP = "PUBLIC/OPEN.md"
t = get(OP); a = t.index("Under check: pull request 244 ("); b = t.index("In work here:", a)
files[OP] = t[:a] + "Under check: nothing. " + t[b:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": t[a:b], "new": "Under check: nothing. ", "times": 1})
rep(OP, "Pull requests\n  46 to 242 are checked and recorded;", "Pull requests\n  46 to 244 are checked and recorded;")
NB = ("- **A reference count on full words with one prescribed final letter, in Lean** (contributed by Lumen, pull request 244,\n"
"  statements audited twice here and compiled: `contrib-checks/pr244/`): the pairs of full reference words with one\n"
"  prescribed final letter and earlier avoidance counted exactly through the clean prefix pairs and their admissible\n"
"  completions, with two-sided bounds from a bin interval and C4.50's product loss; a reference count, not (5) and not the\n"
"  path event of the draw; proved in Lean, contributed, compiled here unmodified; conjecture 4 is decided by nothing here\n"
"  (`contrib/lumen/legal-completions/`; `EXPERIMENTS.md` C4.56).\n")
rep(OP, "`EXPERIMENTS.md` C4.54).\n\n## 2. Open and unclaimed", "`EXPERIMENTS.md` C4.54).\n" + NB + "\n## 2. Open and unclaimed")
TB = wrap("**B. Raising the level of the chain behind (b), (Q) and C4.42** (item 1). What exists in Lean: the finite steps (C4.39, "
"`from_counts` C4.41, `realize` and `pair` C4.42) and eleven steps of C4.36's sections 3 to 7 (C4.45 to C4.54 and C4.56), proved "
"in Lean, contributed, compiled here unmodified, statements audited twice against the recorded text: (1) and its passage through "
"the weights (C4.45, C4.46), (2) in its killed form with its summed error (C4.47, C4.48), the killed draws at adjacent depths "
"with one mass step, E_j left open (C4.49), the reference-law inputs as finite counts (C4.50), the continued draw with the "
"comparison per lower root (C4.51), the centre move with (6) reduced to a signed term T, which is not bounded (C4.52), and "
"three parts of the bound on T listed in step (1) (C4.53, C4.54, C4.56). Left, in order: (1) the bound on T: in Lean the coarse hits (C4.53), the two-sided "
"density relative to the proposal on legal endpoints under `Balanced` (C4.54) and the reference count on full words (C4.56); "
"claimed the assembly of (5) (issue 245); then: the proposal on legal endpoints identified with the two reference words, "
"`Balanced` derived from an indexed test family, §5.2, the Taylor step, the bound on T itself under λ_j ≥ 3/4 and with every "
"ordinary-centred test's deadlines beyond the step; every constant so far is exp(O(n)) (about 10^282 at n = 800); (2) (6) to "
"(8) and §6.2 with explicit constants, which bound E_j, then the sum of the depth steps of §7 with the starting mass of §2; (3) "
"the transfer estimate of C4.37; then effective thresholds and a reading by a person. Conjecture 4 is decided by nothing here.", 124)
assert TB.count("\n") <= 14, TB.count("\n")
t = get(OP); a = t.index("**B. Raising the level of the chain"); b = t.index("Conjecture 4 is decided by nothing here.\n", a) + len("Conjecture 4 is decided by nothing here.\n")
files[OP] = t[:a] + TB + t[b:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": t[a:b], "new": TB, "times": 1})
t = get(OP); n2, c = re.subn(r"ten(\s+)steps of C4\.36's sections 3 to 7, C4\.45 to C4\.54", r"eleven\1steps of C4.36's sections 3 to 7, C4.45 to C4.54 and C4.56", t); assert c == 2, c
n2, c2 = re.subn(r"ten steps of C4\.36's sections 3 to 7 \(C4\.45 to C4\.54\)", r"eleven steps of C4.36's sections 3 to 7 (C4.45 to C4.54 and C4.56)", n2); assert c2 == 1, c2
files[OP] = n2
LOG.append({"file": OP, "line": 0, "old": "ten steps ... C4.45 to C4.54 (3 places)", "new": "eleven steps ... C4.45 to C4.54 and C4.56", "times": 3})
t = get(OP); assert "ten steps" not in t
n2 = re.sub(r"Updated 2026-12-\d\d \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t, count=1); assert n2 != t; files[OP] = n2

RM = "PUBLIC/README.md"
rep(RM, "ten steps of C4.36's sections 3 to 7, C4.45 to C4.54, which decide nothing about conjecture 4;",
        "eleven steps of C4.36's sections 3 to 7, C4.45 to C4.54 and C4.56, which decide nothing about conjecture 4;")
rep(RM, "with parts of C4.36 in Lean (C4.45 to C4.54)", "with parts of C4.36 in Lean (C4.45 to C4.54 and C4.56)")

Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: C4.56 recorded (pull request 244, Lumen; proved in Lean, contributed, compiled here unmodified, statements audited twice): a reference count on full words with one prescribed final letter, not (5); nothing under check; issue 245 claimed and open; nothing in work here; conjecture 4 open, decided by nothing here).** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J)
hd = "## 2026-12-29: daily cycle 50"
i = t.index(hd); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 172):** C4.56 recorded (pull request 244: a reference count on full words, not (5)); pointers C4.36, C4.50, C4.54; OPEN (1(e): under check nothing, 46 to 244, one contributed bullet, target B rewritten, \"ten steps\" now \"eleven steps (C4.45 to C4.54 and C4.56)\" in three places), README two clauses; pr244/compile-2026-12-29f exclusion removed; plan line 4: pull request 244 checked and recorded, nothing under check, issue 245 claimed and open; not pushed.\n\n") + t[j+1:]
for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r172_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG), "TB", TB.count("\n"))
