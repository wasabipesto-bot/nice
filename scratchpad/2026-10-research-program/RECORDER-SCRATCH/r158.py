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
PY = f"[{DAY}: (Y0) proved on paper, read twice, for large primes p with b = p·R, R ≤ p⁷, C4.36; (X) open]"
rep(E, "neither a construction nor a bound would decide it) (2026-12-27; author 14:24", "neither a construction nor a bound would decide it) " + PY + " (2026-12-27; author 14:24")
rep(E, "- **(Y0)** (the referee's wording): let b = P·R", "- **(Y0)** " + PY + " (the referee's wording): let b = P·R")

C36 = (
"## C4.36 Conjecture 4, the suffix half of the three-part construction: (Y0) for every sufficiently large prime p with b = p·R, p⁶ ≤ R ≤ p⁷ (contributed by Lumen; pull request 204, issue 203; a written proof read twice here, no failing step, no counterexample, gaps of statement and constants filled; four Lean files of local lemmas, compiled here unmodified; threshold not effective; (X) open; decides nothing about conjecture 4) (2026-12-27; `contrib/lumen/offset-words/`; checks `contrib-checks/pr204/CHECK-A.md`, `CHECK-B.md`; assignment `contrib-checks/ASSIGNMENTS-2026-12-27e.md`; Lean compile `contrib-checks/compile-2026-12-27e/REPORT.md`)\n"
"\n"
"- **Limits first.** A theorem on paper, read twice (referee A line by line with the exponents and constants recomputed;\n"
"  referee B rebuilt from Lemma D and the definitions, with an exact recursion of its own and mutants): not in Lean beyond\n"
"  local lemmas, not machine-checked. The threshold on p is finite and NOT effective, astronomically large on the text's own\n"
"  constants (which depend on the block length n = 800): the referees' estimates are at least exp(e^229/5) (A) and about\n"
"  exp(0.4·e^1800) (B); they are estimates, not a threshold. The bound is below 1 at every size a computer reaches, so no\n"
"  computation tests the theorem itself. Referee B did not check every constant of the §4 narrow-class estimate (referee A\n"
"  re-derived §4); neither referee read the Lean proofs beyond their statements or the cited notes of TL.6. Nothing here\n"
"  decides conjecture 4: (Y0) is one half of a sufficient condition for all-pass rectangles in one family (C4.35), the other\n"
"  half (X) is open, and an all-pass rectangle contradicts nothing (C4.22). One output file of referee B (`B/run2.out`) is not\n"
"  published.\n"
"- **The statement** (referee A's recordable wording): for every sufficiently large prime p and every integer R prime to p\n"
"  with p⁶ ≤ R ≤ p⁷, b = pR, L = ⌊(b+3)/5⌋, s = ⌊L/2⌋: at least p^(s−1)/(2·9^s) classes η mod p^s, p ∤ η, have the s low base-b\n"
"  digits of y² and of y³ (y = R^s·η) 2s pairwise distinct nonzero digits. Hence (Y0) of `W3/C4-AP.md` §1.1 holds at\n"
"  infinitely many bases b = p·2^α·5^γ of the family TZ3 (P₁ = p < b^(1/6); the size exponents of both sides positive, with\n"
"  coefficients s/30 and s/60).\n"
"- **The method** (as both referees confirm it). The tree of lifts: each lift of η fixes one new digit of each word inside an\n"
"  offset class fixed by what is below; the lifts are weighted by the reciprocal of the fraction still available in each\n"
"  class, and the weights are passed through a projection under the actual conditioning. Availability is tracked on a\n"
"  polynomial family of short patterns, with the next offset prescribed, and controlled by an exponential potential with a\n"
"  delayed charge. The point both referees attacked first: no error of size O(1/p) is summed over the s levels; a level\n"
"  changes a test only when a new letter hits its tuple, a drift O((D + 1/p)/b) per level, with s ≤ b/10.\n"
"- **Referee A.** Every explicit inequality recomputed (exactly where finite, by hand with the exponents written out where\n"
"  asymptotic); the contributed counts 7,825, 3,072 and 9,529 recomputed; its own `check_a.py` (the CRT digits, 5,596 cases;\n"
"  the root uniqueness on 32,640 primitive pairs; the line shift on 17,988 cases with a failing mutant; the class and offset\n"
"  checks).\n"
"- **Referee B.** `FIRST.md` written before reading; its own linear-time recursion for the tree, against direct arithmetic:\n"
"  0 mismatches in 600 paths (the offset-sign mutant fails on all 150); mutants fail where they apply (two of them did not\n"
"  trigger, as its report says); exact trees at the true pinned depth for b ≤ 90, at 1.10 to 1.36 times the model count; the\n"
"  weighted mass against the projected mass within 2 % at toy depth; paths to the pinned depth up to p = 1009, with offset\n"
"  loads following the random-digit law. In its own words, these runs cannot test an asymptotic claim.\n"
"- **Gaps filled and observations.** The threshold (above); bound (1) needs i ≥ 160,600, covered by i ≥ d for large p; a\n"
"  dropped constant in §3.2 (the TV-versus-L¹ factor; immaterial); the weight at level 0 is p²/((p−1)(p−2)), not 1 (covered).\n"
"  Observations of both referees, not part of the statement: R ≥ p⁶ is never used (only R ≤ p⁷ and gcd(p, R) = 1), and the\n"
"  9^s could be 4^s (not proved here).\n"
"- **Compile.** The four files (`Lifts`, `Lines`, `Potential`, `Budget`, namespace `Lumen.Offset`) compile unmodified against\n"
"  Lean 4.36.0 and Mathlib `fc4f59e5`, warnings as errors; the 11 public declarations (10 theorems and the definition `bank`)\n"
"  depend on subsets of propext, Classical.choice and Quot.sound. `unique`: among the units mod p^k the congruence\n"
"  2u + 3vX ≡ 0 has at most one solution. `lines`: when x moves by p^r·z, the square and cube lifts without their lowest r\n"
"  base-pR digits shift by linear terms. `charge`: the potential inequality (7). `delayed`: a Grönwall-type bound with lag h,\n"
"  the delayed summation of §6.2.\n"
"- **What must not be said** (both verdicts): anything on (X), an all-pass rectangle, (Q), statement (b), P = 3, an explicit\n"
"  base or threshold, conjecture 4; that the theorem is formalised.\n"
"- **Slips of the referees.** A: `FIRST.md` written after a read call had returned the notes whole. B: looks at detached runs\n"
"  before they were due, one edit on the first machine without the time limit, one run stopped by its recorded PID, one run\n"
"  still going at hand-back (its copy here is partial).\n"
"\n")
t = get(E); i = t.index("## C4.35 "); files[E] = t[:i] + C36 + t[i:]
LOG.append({"file": E, "line": t[:i].count("\n") + 1, "old": "", "new": "entry C4.36 above C4.35", "times": 1})

PP = "PUBLIC/publish.py"
rep(PP, '                    "contrib-checks/pr204/", "contrib-checks/compile-2026-12-27e/",\n',
        "                    # process listings of the second machine with a login name: never public\n"
        '                    "contrib-checks/pr204/B/run2.out",\n')
rep(PP, '"C4.34", "C4.35", "Z12.9"', '"C4.34", "C4.35", "C4.36", "Z12.9"', log=False)

OP = "PUBLIC/OPEN.md"
t = get(OP); a = t.index("Claimed: nothing open. Under check: the contribution `contrib/lumen/offset-words/`"); z = t.index("In work here: a machine check", a)
files[OP] = t[:a] + "Claimed: nothing. Under check: nothing. " + t[z:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": "1(e)", "new": "nothing/nothing", "times": 1})
rep(OP, "Pull requests\n  46 to 202 are checked and recorded; every\n  claim up to issue 201 was delivered", "Pull requests\n  46 to 204 are checked and recorded; every\n  claim up to issue 203 was delivered")
rep(OP, "the record (`contrib/lumen/linear-guard/`; `EXPERIMENTS.md` Z12.18).\n",
    "the record (`contrib/lumen/linear-guard/`; `EXPERIMENTS.md` Z12.18).\n"
    "- **(Y0) for large primes** (contributed by Lumen, pull request 204, checked twice here: `contrib-checks/pr204/`): for every\n"
    "  sufficiently large prime p (threshold not effective) and R prime to p with p⁶ ≤ R ≤ p⁷, b = pR, many η give 2s pairwise\n"
    "  distinct nonzero low digits of y², y³ (y = R^s·η): the suffix half of C4.35's construction at infinitely many bases; a\n"
    "  written proof read twice, four Lean files of local lemmas; nothing about (X) or conjecture 4 (`contrib/lumen/offset-words/`;\n"
    "  `EXPERIMENTS.md` C4.36).\n")
rep(OP, "in one three-part family a construction is\n   reduced to two exact open statements, (Y0) and (X) (`W3/C4-AP.md` §1.1; items 8 and 9 below), and its rectangle is empty\n   at the bases computed (C4.35);",
        "in one three-part family a construction\n   lacks on paper only the prefix count (X) (item 8 below; `W3/C4-AP.md` §1.1): the suffix half (Y0) is proved on paper at\n   infinitely many of its bases (C4.36, contributed; threshold not effective), and the rectangle is empty at the bases\n   computed (C4.35); a side question of low value: (Y0) at a small fixed P such as P = 3, proved only for b = 2P and b = 15;")
t = get(OP); a = t.index("8. **(Y0) at P = 3** (item 1 (b);"); z = t.index("9. **(X)** (item 1 (b);", a)
files[OP] = t[:a] + t[z:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": "item 8 (Y0) at P = 3", "new": "removed", "times": 1})
rep(OP, "9. **(X)** (item 1 (b); stated exactly in `W3/C4-AP.md` §1.1): for b = P₁P₂Q",
        "8. **(X)** (item 1 (b); stated exactly in `W3/C4-AP.md` §1.1; the one missing half of C4.35's construction, at bases\n   b = p·2^α·5^γ compatible with C4.36): for b = P₁P₂Q")
rep(OP, "With (Y0) it gives all-pass rectangles\n   (C4.35, Theorem TZ); it decides nothing about conjecture 4 itself.",
        "With (Y0), proved on paper at those bases\n   (C4.36), it gives all-pass rectangles (C4.35, Theorem TZ); it decides nothing about conjecture 4 itself.")
t = get(OP); n2 = re.sub(r"Updated 2026-12-\d\d \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t, count=1); assert n2 != t; files[OP] = n2

RM = "PUBLIC/README.md"
rep(RM, "In one three-part family of valid lists a construction of all-pass rectangles reduces to two exact open statements, (Y0) and (X), and the rectangle is empty at the bases computed; no bound below C4.34's was found (C4.35; ours, written, refereed once; neither outcome would decide conjecture 4).",
        "In one three-part family of valid lists a construction of all-pass rectangles reduces to two exact open statements, (Y0) and (X), and the rectangle is empty at the bases computed; no bound below C4.34's was found (C4.35; ours, written, refereed once; neither outcome would decide conjecture 4); (Y0) is proved on paper at infinitely many of its bases, for large primes with a threshold that is not effective (C4.36, contributed, read twice), so the construction lacks only (X).")
DE = "PUBLIC/DEAD-ENDS.md"
rep(DE, "reduces (Q) and statement (b) of C4.32 to (Y0), proved only for\n  b = 2P and b = 15 and found at every base where the search finished, and a prefix count (X) that no counting method in the\n  record reaches",
        "reduces (Q) and statement (b) of C4.32 to (Y0), proved for\n  b = 2P and b = 15 and on paper also for large primes p with b = p·R, R ≤ p⁷ (C4.36), and a prefix count (X) that no counting\n  method in the record reaches")

Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: C4.36 recorded (pull request 204, Lumen; a written proof read twice, compiled local lemmas): (Y0) for large primes p, b = p·R, R ≤ p⁷; threshold not effective; (X) open; nothing on conjecture 4).** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J); i = t.index("## 2026-12-27:"); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 158):** C4.36 recorded (note 159); pointers at C4.35 (title, (Y0)); OPEN (1(e), contributed list, item 1 (b), item 8 (Y0) removed, (X) now item 8), README, DEAD-ENDS; publish.py (pr204/B/run2.out excluded); not pushed.\n\n") + t[j+1:]
PL = "PLAN-2026-12-23.md"
rep(PL, "## State (newest first)\n\n",
    "## State (newest first)\n\n"
    f"- **{ST} UTC, {DAY} (recorder round 158 done).** C4.36 recorded; OPEN, README, DEAD-ENDS; publish.py; log\n"
    "  `RECORDER-SCRATCH/clerk-2026-12-27j.md`; not pushed.\n\n", log=False)
for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r158_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG))
