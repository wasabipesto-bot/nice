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
CC = "Lean compile `contrib-checks/compile-2026-12-28b/REPORT.md`; assignment `contrib-checks/ASSIGNMENTS-2026-12-28b.md`"
PTR = {
 "## C4.42 ": f"[{DAY}: the prefix side of a sampler exists on paper on the homogeneous grid (C4.43), not on this entry's translate; the suffix side only with random public data and o(b) window positions (C4.44)]",
 "## C4.41 ": f"[{DAY}: its window identity under the shift (`window`, `step`) is used by C4.44's §8]",
 "## C4.39 ": f"[{DAY}: `common_left` is used by C4.43; `band` and `forced_exact` by C4.44's §9]",
 "## C4.38 ": f"[{DAY}: the transfer estimate (5) of C4.37 and the start of this entry's §2 are used at P as small as 3 and on a translate by C4.43 and C4.44 (their hypotheses re-checked there by four referees; the estimates themselves not re-derived again)]",
 "## C4.37 ": f"[{DAY}: its transfer estimate (5) and the start of C4.38's §2 are used at P as small as 3 and on a translate by C4.43 and C4.44 (their hypotheses re-checked there by four referees; the estimates themselves not re-derived again)]",
 "## C4.36 ": f"[{DAY}: extended in writing to a growing exponent A = O((log log p)^(1/10)) and block length n = O(A³), with tests that carry deadlines, by C4.44's §3: its exponents and thresholds re-derived by both referees of pull request 220, its structure (the projection with deadlines, the drift (4)) derived once more by the third reader R4 (`contrib-checks/pr220/CHECK-C.md`: no failing step; every n-dependent constant exp(O(n)); one more condition log p ≥ 4621·(A + 1)); every piece of that §3 re-derived by at least one reader here; at a growing exponent this entry rests on the mechanisms of R1 and R2 (fixed block sizes) together with R4's account of the dependence on n]",
}
t = get(E); lines = t.split("\n"); done = 0
for k, l in enumerate(lines):
    for key, P in PTR.items():
        if l.startswith(key):
            j = l.index(" (contributed by Lumen;"); lines[k] = l[:j] + " " + P + l[j:]; done += 1
assert done == 6
files[E] = "\n".join(lines)

C44 = (
"## C4.44 Conjecture 4: both low words sampled with RANDOM public data; a joint trial for one fixed pair that controls o(b) window positions; and, for the join whose window test is restricted to o(b) positions, a reduction from Orthogonal Vectors (contributed by Lumen; pull request 220, issue 219; written arguments read twice here, one step a third time; conditional; finite steps in Lean, compiled here unmodified; not Proposition E; nothing about the pinned join or conjecture 4 in either direction) (" + DAY + "; `contrib/lumen/low-sampler/`; checks `contrib-checks/pr220/CHECK-A.md`, `CHECK-B.md`, reading R4 `CHECK-C.md`; " + CC + ")\n"
"\n"
"- **Limits first.** Written, contributed, read twice here: no error, no counterexample, no hypothesis that nothing\n"
"  satisfies. (i) is conditional on §3 of the notes, an extension of the proof of C4.36 to a growing exponent A and block\n"
"  length n with tests that carry deadlines: both referees re-derived its exponents and thresholds; its structure (the\n"
"  projection with deadlines, the drift (4)) is at the level of the third reading R4 (no failing step; every n-dependent\n"
"  constant exp(O(n)); one more condition log p ≥ 4621·(A + 1)). (ii) is conditional on (i), on C4.43, and on §7's changes\n"
"  to C4.43's argument (a random background, θ = p^(−1/20), δ = p^(−1/40), the translate), re-derived by referee A through\n"
"  C4.43's §3 and §5 to §8 (referee B: whether any other step of C4.43 needs its own θ and δ was not checked by it); it uses\n"
"  TRANSFER at an offset outside (1/(b−1))ℤ, its stated form. (iii) is conditional on (ii). Asymptotic; every threshold not\n"
"  effective. **Not claimed:** Proposition E or its suffix sampler; one fixed public seed good for all vectors; anything\n"
"  about the pinned join or conjecture 4, in either direction; an evaluated threshold.\n"
"- **The statements** (referee A's three sentences, with which referee B's agree): at b = pQ, p > 5 prime, p ∤ Q,\n"
"  10 | b, s = b/10, p⁶ ≤ Q ≤ p^A, A ≥ 7 an integer, A = O((log log p)^(1/10)), log_b p → 0; public data drawn at random:\n"
"  a uniform permutation giving d ≤ ⌊b/100⌋ ordered markers, Z of ⌊3b/4⌋ letters, T the rest, and a uniform residue.\n"
"  (i) For every fixed V a polynomial-time trial returns FAIL or y = Q^s·η < B in the residue with both full low words\n"
"  E(y) free of repeats and V ⊆ E(y) ⊆ T ∪ V; success, AVERAGED over the public and private draws together, at least\n"
"  2^(−o(b)), uniformly in V. (ii) Conditional on C4.43: with one more public uniform shift H < p^s and prefixes\n"
"  x = p^s·H + p^(2s)·t in the opposite residue, for every set I of o(b) window positions fixed in advance and every fixed\n"
"  pair (U, V), both trials succeed together with probability at least 2^(−o(b)), with D(x) free of repeats,\n"
"  U ⊆ D(x) ⊆ Z ∪ U, and the window digits at the positions of I in T minus E(y); verified outputs pass the join with its\n"
"  window test restricted to I if and only if U ∩ V = ∅. (iii) If the pinned running-time bound held for that modified\n"
"  join (output and output charge for that predicate), for some polynomial-time rule I(b) with |I(b)| = o(b), the\n"
"  randomised Orthogonal Vectors conjecture would be false.\n"
"- **§9, the reduction** (referee B rebuilt it step by step against Theorem I): an average over public data suffices,\n"
"  since every retained pair is verified on every draw (the error is one-sided) and one witness is fixed before the draws.\n"
"  One gap filled (§8's upper bound needs p ∤ η, which holds for every suffix that survives: p | η gives b | y, so the two\n"
"  lowest digits of y² are 0 and E(y) repeats).\n"
"- **Scope.** (i) needs log_b p → 0. In §9, L = 8 for every d with log₂ log₂ d < 9^10; there log_b p is about 1/8 and the\n"
"  loss written o(b) is about b/(5L). **The limit of the scheme** (the notes' own §8): at full window width this scheme,\n"
"  with an independent shared shift and its public bin check, costs exp(−Θ(b)) per pair (between .03^s and .4^s); a\n"
"  statement about this scheme only.\n"
"- **Against Proposition E and Theorem I.** Nothing of (S1) to (S3) with fixed public data is established (the data are\n"
"  random and the guarantee averaged; the window is controlled at o(b) positions only); the progression\n"
"  x = p^s·H + p^(2s)·t is not a separated family (the third family condition fails at the prime p); Theorem I is not\n"
"  applied: §9 is a separate reduction for a separate predicate. Neither direction transfers between the modified join and\n"
"  the pinned one (the pinned predicate implies the modified one; the outputs differ).\n"
"- **Lean.** `Witness.lean` and `ShiftCount.lean` compile unmodified; 14 public declarations within propext,\n"
"  Classical.choice, Quot.sound (`ceilingInBins` uses two of them). `full`: at full width the modified predicate is the\n"
"  pinned `JoinPasses`, unconditionally; `pair`: the equivalence, given sixteen hypotheses that the trials supply in\n"
"  writing; `shifts`: the number of shifts lies between two products; `cancellation`: an abstract double-sum inequality.\n"
"  Written only: §3 to §7, the bin counts .03p and .4p, the probabilities, everything about time and Orthogonal Vectors.\n"
"- **Programs** (referee B, own code; every mutant rejected, six in all): 144 matches per schedule on seven symbols; at\n"
"  b = 70: 117649 roots, 27346 clean, y = 1216070000000, shift counts 823543 / 0 / 2898 / 0 over all 823543 shifts; the\n"
"  window identity exhaustively at small splits (47160 cases) and against the pinned window at b = 110, 130, 140; referee\n"
"  A: 2,885 random cases at three splits. Small bases show nothing of §3 to §7.\n"
"- **Slips in the text** (R4): a stated margin in §3.1 that gives a constant 3 in front; a ratio written multiplicatively\n"
"  where the bound used is additive; C_n over-stated (exp(O(n)) suffices); none changes a conclusion.\n"
"- **Rule notes of the checks.** Referee A: none (one short capped run on ivory). Referee B: the memory bound refused on the\n"
"  second machine; the first short run without one, the second with a watchdog. R4: none. The compile: as in C4.43.\n"
"\n")
C43 = (
"## C4.43 Conjecture 4, the prefix half of the sampler of Proposition E, with fixed public data, on a separated family (contributed by Lumen; pull request 218, issue 217; a written argument read twice here; conditional on recorded entries; finite steps in Lean, compiled here unmodified; not Proposition E; nothing about conjecture 4) (" + DAY + "; `contrib/lumen/prefix-sampler/`; checks `contrib-checks/pr218/CHECK-A.md`, `CHECK-B.md`; " + CC + ")\n"
"\n"
"- **Limits first.** Written, contributed, read twice here (referee A line by line with every constant in exact\n"
"  arithmetic; referee B from the definitions with its own programs): no error, no counterexample, no unsatisfiable\n"
"  hypothesis. **Conditional on** the transfer estimate (5) of C4.37 (`paired-heads/TRANSFER.md` §3; one of its two referees\n"
"  did not check the implied constants) and on C4.38 §2 with the band change of its §3; neither C4.37's §2.1 nor C4.38's §5\n"
"  is used. Thresholds not effective (the referees count ln b above about 6.6·10^5 for summability, ln b ≥ 1.34·10^6 for\n"
"  all conditions). **Not claimed:** a suffix sampler; Proposition E; the conclusion of Theorem I; anything on Orthogonal\n"
"  Vectors or conjecture 4; an effective threshold or a base at which it holds; a practical construction of Z; anything for\n"
"  log_b P bounded below; the translated bases of C4.42; a bound better than exp(−Θ(b/log b)) at fixed P.\n"
"- **The statement** (referee B's sentence, with referee A's): for every sufficiently large b with 10 | b, s = b/10,\n"
"  b = PQ, gcd(P, Q) = 1, P ≥ 3, log P = o(log b) (P = 3 allowed; explicit bases b = 90·⌈100d′/90⌉ + 30), on the\n"
"  homogeneous grid of multiples of P^(2s) in any residue class mod b − 1 with x/B in [1/2, 199/200): a set Z with\n"
"  |Z/b − 3/4| ≤ ⌈b^(1/16)⌉^(−1) is computed deterministically in time polynomial in b (exponent in the hundreds); for\n"
"  every choice of ⌊b/100⌋ marker letters outside Z, every residue and every subset A of the markers, a randomised trial of\n"
"  polynomial worst-case cost returns FAIL or a grid point x whose pinned common lists D(x) are free of repeats with\n"
"  A ⊆ D(x) ⊆ Z ∪ A; success at least 2^(−o(b)) uniformly (exp(−Θ(b/log b)) at fixed P). Hence (P1) to (P3) and the\n"
"  sampler PRE of Proposition E (`W3/C4-QS.md` §3), with the public data fixed, in a separated family (family G, e = 0,\n"
"  M_x = P^(2s), M_y = Q^s: both referees checked the three family conditions), at b = Θ(d), for d from a non-effective\n"
"  d₀ on.\n"
"- **The point attacked first holds.** TRANSFER (5) has no alphabet and no prime structure of b in it and allows any real N\n"
"  and any offset; P = 3 is inside C4.38's range; N ≥ b^((1−c+6γ)s) holds once log_b P ≤ .1196. Gaps filled in the\n"
"  reports: the restriction in (5) on every background slot from level 1 to i; the convergence of the error sum with\n"
"  markers; (4) needs C_T/p_T bounded below; (6) an upper bound only; Lean's `parent` against the text's cell.\n"
"- **Against Proposition E.** Proposition E as written asks its bound at every d ≥ 2; this holds from d₀ on (harmless for\n"
"  Theorem I, which uses large d). Not given: the suffix sampler SUF with (S1) to (S3), Z_S, the residue pair; a suffix\n"
"  sampler for these data has to place the 2s = b/5 letters of E(y) and the window into the about 0.24·b letters outside\n"
"  Z and the markers.\n"
"- **Lean.** `Proposal.lean` compiles unmodified (Lean 4.36.0, Mathlib `fc4f59e5`); ten public declarations on the three\n"
"  standard axioms: `Chain.exact_mass` (the identity (15) as algebra), `Chain.lower`, `raw` (the moment comparison),\n"
"  `common_markers` (its third conclusion repeats a hypothesis: marker survival is written). Written only: that the trial's\n"
"  law is `law`, the cells, every estimate (3) to (14), the construction of Z, the success bound.\n"
"- **Programs** (referee B, own code): the three base-60 control lines exact; (15) exact in fractions at all 59 residues of\n"
"  base 60 (177 runs) and in 36 runs at b = 90, 110; bound (9) at b = 401, 1009, 4001; seven mutants fail; two do not\n"
"  trigger at b = 60 (D replaced by H, and D computed at xB + B instead of xB + B − 1). Small bases show nothing of (4)\n"
"  to (13) or of the success bound.\n"
"- **Rule notes of the checks.** Referee A: the memory bound refused on the second machine (a sub-second script, run\n"
"  twice). Referee B: one early look at a detached run; the memory bound refused (a manual guard used); two foreground runs\n"
"  after one busy count. The compile: four dependency compiles in one call; the write of its report declined by the harness\n"
"  and recorded by the coordinator.\n"
"\n")
t = get(E); i = t.index("## C4.42 "); files[E] = t[:i] + C44 + C43 + t[i:]
LOG.append({"file": E, "line": t[:i].count("\n") + 1, "old": "", "new": "entries C4.44, C4.43 above C4.42", "times": 1})

PP = "PUBLIC/publish.py"
rep(PP, '                    "contrib-checks/pr218/", "contrib-checks/pr220/", "contrib-checks/compile-2026-12-28b/",\n', "")
rep(PP, '"C4.41", "C4.42", "Z12.9"', '"C4.41", "C4.42", "C4.43", "C4.44", "Z12.9"', log=False)

OP = "PUBLIC/OPEN.md"
t = get(OP); a = t.index("Under check: pull requests 218 and 220"); b = t.index("In work here: nothing.", a)
files[OP] = t[:a] + "Under check: nothing. " + t[b:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": t[a:b], "new": "Under check: nothing. ", "times": 1})
rep(OP, "Pull requests\n  46 to 216 are checked and recorded;", "Pull requests\n  46 to 220 are checked and recorded;")
NB = ("- **The prefix sampler of Proposition E** (contributed by Lumen, pull request 218, checked twice here and compiled:\n"
"  `contrib-checks/pr218/`): on family G (a separated family; P = 3 allowed), a background Z computed deterministically in\n"
"  polynomial time and, for every marker set and every subset A of it, a polynomial trial that returns a grid point x with\n"
"  D(x) free of repeats and A ⊆ D(x) ⊆ Z ∪ A with success 2^(−o(b)): (P1) to (P3) and PRE with fixed public data, for d\n"
"  from a non-effective d₀ on; a written argument, conditional on C4.37's transfer estimate and C4.38 §2; finite steps in\n"
"  Lean; no suffix sampler, not Proposition E (`contrib/lumen/prefix-sampler/`; `EXPERIMENTS.md` C4.43).\n"
"- **Both low words with random public data, and a restricted join** (contributed by Lumen, pull request 220, checked twice\n"
"  here, one step read a third time, and compiled: `contrib-checks/pr220/`): a suffix trial for both low words whose success\n"
"  2^(−o(b)) is averaged over random public data; with C4.43 on a translated progression, a joint trial for one fixed pair\n"
"  that controls o(b) window positions; for the join whose window test is restricted to those positions, a reduction from\n"
"  Orthogonal Vectors; at full window width the scheme costs exp(−Θ(b)); written, conditional, finite steps in Lean; not\n"
"  Proposition E, nothing about the pinned join or conjecture 4 in either direction (`contrib/lumen/low-sampler/`;\n"
"  `EXPERIMENTS.md` C4.44).\n")
rep(OP, "`EXPERIMENTS.md` C4.42).\n\n## 2. Open and unclaimed", "`EXPERIMENTS.md` C4.42).\n" + NB + "\n## 2. Open and unclaimed")
t = get(OP); a = t.index("**A. The constructive half of Proposition E**"); b = t.index("nothing more.\n", a) + len("nothing more.\n")
TA = ("**A. The constructive half of Proposition E: the full window** (conjecture 4, item 1). On paper (contributed, read twice,\n"
"conditional): the prefix sampler with fixed public data on a separated family (C4.43). Missing for Proposition E: the\n"
"suffix sampler with FIXED public data and a guarantee for every vector, its alphabet inside the about 0.24·b letters that\n"
"C4.43's background leaves, and the FULL window. What exists on the suffix side (C4.44): both low words with random public\n"
"data, success averaged; the window at o(b) positions only, through a shared random shift on a translated progression (not\n"
"a separated family); at full width that scheme costs exp(−Θ(b)). So the open step is the full window: a suffix\n"
"construction that uses the shared shift while sampling, or control of the window on a separated family. With Theorem I,\n"
"Proposition E and conjecture 4 together would contradict the Orthogonal Vectors conjecture: this target is a route to a\n"
"CONDITIONAL refutation, nothing more.\n")
files[OP] = t[:a] + TA + t[b:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": t[a:b], "new": TA, "times": 1})
rep(OP, "which needs a sampler as well (Proposition E of C4.5), and the constructive half\n   of Proposition E is target A above.",
        "which needs a sampler as well (Proposition E of C4.5): its prefix half is on paper with fixed public data on a\n"
        "   separated family (C4.43), its suffix half only with random public data and the window at o(b) positions (C4.44), and\n"
        "   the full window is target A above. For the join whose window test is restricted to o(b) positions a reduction from\n"
        "   Orthogonal Vectors is on paper (C4.44 (iii), contributed, conditional); it says nothing about the pinned join in either\n"
        "   direction.")
rep(OP, "Proposition E plus the pinned statement contradict the\n    Orthogonal Vectors conjecture (Theorem I);",
        "Proposition E plus the pinned statement contradict the\n    Orthogonal Vectors conjecture (Theorem I); of its samplers, PRE is on paper with fixed public data on family G (C4.43,\n"
        "    contributed, conditional) and the suffix side only with random public data and o(b) window positions (C4.44; there a\n"
        "    reduction from Orthogonal Vectors for the join with a restricted window test says nothing about the pinned join in\n"
        "    either direction);")
t = get(OP); n2 = re.sub(r"Updated 2026-12-\d\d \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t, count=1); assert n2 != t; files[OP] = n2

RM = "PUBLIC/README.md"
rep(RM, "What a conditional refutation through Orthogonal Vectors still needs is the constructive half of Proposition E (computable data and samplers with success 2^(−o(d)); claimed in part, issue 217), and (Q) by itself contradicts nothing (C4.22).",
        "Of the samplers of Proposition E, the prefix half is on paper with fixed public data on a separated family (C4.43, contributed, read twice, conditional) and the suffix half only with random public data and o(b) window positions (C4.44, same level); the full window is open, and (Q) by itself contradicts nothing (C4.22).")
rep(RM, "and a sampler (the constructive half of Proposition E, open).",
        "and a sampler (Proposition E: its prefix half on paper, C4.43; its suffix half with the full window open, C4.44).")

DE = "PUBLIC/DEAD-ENDS.md"
rep(DE, "they only move the loss between the sides.\n",
        "they only move the loss between the sides.\n  One scheme for the suffix side, an independent shared shift with a public bin check, costs exp(−Θ(b)) at full window\n  width (C4.44, its §8; a statement about that scheme only).\n")

Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: C4.43, C4.44 recorded (pull requests 218, 220, Lumen; each read twice, R4 a third reading, compiled): the prefix sampler of Proposition E with fixed public data on family G; the suffix side only with random public data and o(b) window positions; a reduction for a restricted join, nothing about the pinned join; issues 221 and 222 claimed and open; conjecture 4 open).** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J)
hd = f"## {DAY}: daily cycle 49"
i = t.index(hd); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 165):** C4.43, C4.44 recorded (pull requests 218, 220; reading R4); pointers C4.36 to C4.42; OPEN (1(e), 46 to 220, contributed bullets, target A rewritten, item 1, 2(g)), README (conjecture-4 section, director's judgement), DEAD-ENDS one clause; pr218/pr220/compile-2026-12-28b exclusion removed; plan line 4: pull requests 218 and 220 checked and recorded, issues 221 and 222 claimed and open; not pushed.\n\n") + t[j+1:]
for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r165_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG))
