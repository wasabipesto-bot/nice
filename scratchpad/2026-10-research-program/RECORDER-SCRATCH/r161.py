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
P = f"[{DAY}: a count of prefixes for a shortened test (the first d < 4s/9 digits of each head) at bases of this family with large p, C4.37; not (X)]"
rep(E, "## C4.36 Conjecture 4, the suffix half of the three-part construction: (Y0) for every sufficiently large prime p with b = p·R, p⁶ ≤ R ≤ p⁷ (contributed",
       "## C4.36 Conjecture 4, the suffix half of the three-part construction: (Y0) for every sufficiently large prime p with b = p·R, p⁶ ≤ R ≤ p⁷ " + P + " (contributed")
rep(E, "## C4.35 Conjecture 4, all-pass rectangles on valid lists: neither a bound that excludes large ones nor a construction; the two exact open statements (Y0) and (X) (ours;",
       "## C4.35 Conjecture 4, all-pass rectangles on valid lists: neither a bound that excludes large ones nor a construction; the two exact open statements (Y0) and (X) " + P + " (ours;")
C37 = (
"## C4.37 Conjecture 4, the prefix side of the three-part construction for a SHORTENED test: at bases b = p·2^α·5^γ with p a large prime, the multiples x of M_x whose first d = ⌊θs⌋ digits of each common head are clean, θ < 4/9, have the random-model proportion (contributed by Lumen; pull request 206, issue 205; a written argument read twice here, no failing step, no counterexample; one part checked in outline only; nothing in Lean; thresholds not effective; NOT (X); decides nothing about conjecture 4) (2026-12-27; `contrib/lumen/paired-heads/`; checks `contrib-checks/pr206/CHECK-A.md`, `CHECK-B.md`; assignment `contrib-checks/ASSIGNMENTS-2026-12-27f.md`)\n"
"\n"
"- **What it is not.** Not (X) for the full head list D at any depth, not (Q), not an all-pass rectangle for the pinned join,\n"
"  nothing on conjecture 4; no prescribed E₀, no fixed small p, no explicit base, not θ ≥ 4/9. The digits from d to s of each\n"
"  head stay open: in the random model a depth-d survivor passes them with probability about e^(−0.047·b) (referee B at\n"
"  θ = 4/9; referee A gives e^(−0.047b) to e^(−0.062b) over θ), and the contributor reports that at base 2640 all 17 sampled\n"
"  survivors at depth 12 failed the full test. C4.36 as recorded does not cover these bases (it was checked for R ≤ p⁷; here\n"
"  R ≥ p^10).\n"
"- **Limits first.** A written argument, contributed; read by two referees of this program, one line by line in exact\n"
"  arithmetic, one from the definitions with its own programs: both \"proved, with the gaps filled\". Nothing in Lean. **Checked\n"
"  in outline only by both:** `NOTES.md` §2.1 re-runs the proof of C4.36 with new constants for R up to p^(3k−4); every changed\n"
"  exponent was recomputed and holds, but §4 to §6 of that proof were not re-derived at the new constants. No third reading.\n"
"  Thresholds not effective: in the θ = 2/5 example the prime must exceed about exp(e^(8·10⁵)) (referee A).\n"
"- **The statement** (as both referees allow it): for every fixed 0 < θ < 4/9 and every sufficiently large prime p, at the bases\n"
"  b = p·2^α·5^γ of the contribution's §4 (bases of the family TZ3, 20 | b, e = 0, s = b/10), with d = ⌊θs⌋: there are at least\n"
"  p^(s−1)/(2·9^s) classes η giving (Y0), and for one such class with low set E₀, in every residue class modulo b − 1, the\n"
"  proportion of multiples x of M_x with x/B ∈ [1/2, 3/4) that pass the shortened test D_d (the cap s replaced by d in each of\n"
"  the two common heads; both strings of length d, repetition-free, nonzero, disjoint from E₀) is (1 + o(1))·(b−1−2s)_(2d)/b^(2d).\n"
"  Hence rectangles with one low list and one set of high letters, both sides of size b^Ω(s), every pair passing the conditions of\n"
"  Lemma 1.1 of `W3/C4-PROVE.md` with D_d in place of D.\n"
"- **What the referees found.** Two cosmetic slips (A: the margin in `NOTES.md` §2.1, repaired by the text's own threshold; an\n"
"  omitted harmless term in `TRANSFER.md` §2.3). The per-step error is 4^i·b^(−γi/2), decaying geometrically in the depth, not\n"
"  O(1/b) per step. 4/9 is where the proof stops (B: not where the truth need stop). The start uses one low class chosen by a\n"
"  second moment over the classes, not a union bound over the letters.\n"
"- **Referee B's programs** (they test the mechanism, not the theorem): exact counts at b = 300 over all 299 classes, the ratio\n"
"  to the main term flat at 1.152 to 1.162 for d = 1 to 10 (the start factor of that E₀; the continuum control agrees); at\n"
"  b = 11000 on 20 classes, 0.967 to 1.000 for d = 1 to 8, with fewer grid points than cells from depth 1 on; the mean square\n"
"  at most 0.053 of the claimed shell bound for K ≤ 64; mutants fail as they must (E₀ packed into the first letters' range:\n"
"  0.44; zero allowed in the main term: a drift; a terminating grid; β = 1).\n"
"- **Referee A's own runs**: step ratios at b = 200 within 0.0013 of 1 for depths 2 to 6; the random-model figures above; the\n"
"  script's counts recomputed.\n"
"- **Slips of the referees.** A: one self-test on ivory without ionice. B: a first run stopped on its own assertion, its\n"
"  traceback overwritten and not in its folder; one compile in the same call as its first runs.\n"
"\n")
t = get(E); i = t.index("## C4.36 "); files[E] = t[:i] + C37 + t[i:]
LOG.append({"file": E, "line": t[:i].count("\n") + 1, "old": "", "new": "entry C4.37 above C4.36", "times": 1})

PP = "PUBLIC/publish.py"
rep(PP, '                    "contrib-checks/pr206/",\n', "")
rep(PP, '"C4.35", "C4.36", "Z12.9"', '"C4.35", "C4.36", "C4.37", "Z12.9"', log=False)

OP = "PUBLIC/OPEN.md"
rep(OP, "Under check: a count of prefixes for a shortened test on the three-part family (pull request 206, `contrib/lumen/paired-heads/`, written, no Lean; item 8).", "Under check: nothing.")
rep(OP, "Pull requests\n  46 to 204 are checked and recorded;", "Pull requests\n  46 to 206 are checked and recorded;")
rep(OP, "  `EXPERIMENTS.md` C4.36).\n",
    "  `EXPERIMENTS.md` C4.36).\n"
    "- **A count of prefixes for a shortened test** (contributed by Lumen, pull request 206, checked twice here:\n"
    "  `contrib-checks/pr206/`): at bases b = p·2^α·5^γ with p a large prime, the multiples x of M_x whose first d = ⌊θs⌋ digits of\n"
    "  each common head are repetition-free, nonzero and outside E₀ (θ < 4/9) have the random-model proportion; a written\n"
    "  argument, one part (the re-run of C4.36 at larger R) checked in outline only; nothing in Lean; not (X), nothing on\n"
    "  conjecture 4 (`contrib/lumen/paired-heads/`; `EXPERIMENTS.md` C4.37).\n")
rep(OP, "and the rectangle is empty at the bases\n   computed (C4.35);",
        "for (X) the first d < 4s/9 digits of each head are counted on paper\n   (C4.37, contributed; a shortened test, not (X)), and the rectangle is empty at the bases computed (C4.35);")
rep(OP, "With (Y0), proved on paper at those bases\n   (C4.36), it gives all-pass rectangles (C4.35, Theorem TZ); it decides nothing about conjecture 4 itself.",
        "With (Y0), proved on paper at those bases\n   (C4.36), it gives all-pass rectangles (C4.35, Theorem TZ); it decides nothing about conjecture 4 itself. Current state:\n"
        "   the first d < 4s/9 digits of each head are counted on paper at infinitely many bases with large p (C4.37: the shortened\n"
        "   test D_d has the random-model proportion); open: the remaining digits up to s in each head (in the random model a\n"
        "   survivor passes them with probability about e^(−0.047b)), any fixed small p, a prescribed E₀.")
t = get(OP); n2 = re.sub(r"Updated 2026-12-\d\d \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t, count=1); assert n2 != t; files[OP] = n2

RM = "PUBLIC/README.md"
rep(RM, "so the construction lacks only (X).",
        "so the construction lacks only (X); of (X), a shortened form that tests only the first d < 4s/9 digits of each head is counted on paper (C4.37, contributed, read twice, one part in outline only). Conjecture 4 stays open; none of this decides it.")
DE = "PUBLIC/DEAD-ENDS.md"
rep(DE, "and a prefix count (X) that no counting\n  method in the record reaches",
        "and a prefix count (X) that no counting\n  method in the record reaches in full (a shortened form, the first d < 4s/9 digits of each head, is counted on paper, C4.37)")

Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: C4.37 recorded (pull request 206, Lumen; written, read twice, one part in outline only; no Lean): the shortened test D_d, d < 4s/9, has the random-model proportion on the three-part family with large p; not (X); nothing on conjecture 4).** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J); i = t.index("## 2026-12-27:"); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 161):** C4.37 recorded (pull request 206); pointers C4.36, C4.35; OPEN (1(e), 46 to 206, contributed bullet, item 1 (b), item 8), README, DEAD-ENDS one clause; pr206 exclusion removed; not pushed.\n\n") + t[j+1:]
for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r161_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG))
