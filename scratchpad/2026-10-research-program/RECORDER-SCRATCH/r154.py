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
C31 = (
"## C4.31 Conjecture 4 at e = 1, s = 1 (|Y| ≥ 2): a partial size bound with constant 10000: |X|·|Y| ≤ 10000·b^(4/3) for every b ≥ 210 when |Y| ≤ 160 (1000 at |Y| = 2), or |Y| ≥ 10·b^(1/3), or |X|²·T ≤ 10⁶·b³ (T the least common multiple of the b/gcd(b, y)); hence with no further condition at every 210 ≤ b < 2,162,160, and with C4.23 at every 2 ≤ b < 2,162,160; a stated open range remains above (contributed by Lumen; pull request 192, issue 191; written, with a finite exact computation recomputed twice here; checked twice, no error, no gap; four auxiliary inequalities in Lean, compiled here unmodified; NEITHER a proof NOR a refutation of conjecture 4) (2026-12-27; merged 03:23 UTC; `contrib/lumen/one-digit/`; checks `contrib-checks/pr192/CHECK-A.md`, `CHECK-B.md`; assignment `contrib-checks/ASSIGNMENTS-2026-12-27b.md`; Lean compile `contrib-checks/compile-2026-12-27b/REPORT.md`)\n"
"\n"
"- **Limits first.** Partial. A constant of moderate size at s = 1 for every b is NOT established: outside condition (A) the\n"
"  general constant there stays K = 2^(2^96035) (C4.27). The bound says something only from b = 252 (|X|·|Y| < b³ always),\n"
"  and the constant 1000 at |Y| = 2 only from b = 11182. Nothing can be searched in the open range, which is empty below\n"
"  2,162,160. In Lean only four real inequalities: `terminal` and `finish` carry the first case of (5) only; the second case,\n"
"  the counting and the analytic input are in writing. The three facts of C4.25 §3 behind step (8) are taken as checked\n"
"  earlier, with their hypotheses matched at each use. The constants of (1) and (3) cannot be tested on data (the bounds are\n"
"  far from tight there; referee B's wrong variants of those constants never failed). Nothing for one column, nothing on listing.\n"
"- **The statement.** For b ≥ 210, X ⊂ [b, b²), Y ⊂ [0, b), m = |X|, n = |Y| ≥ 2, with the digit ⌊(xb + y)³/b³⌋ mod b\n"
"  constant on X for each y ((W\\*) at s = e = 1, free block length); t_y = b/gcd(b, y), T = lcm of the t_y; H multiplicative\n"
"  with H(p^a) = 1 + 2a at p = 3 and 1 + a(1 − 1/p) otherwise. Then mn ≤ 10000·b^(4/3) if any one holds: 2 ≤ n ≤ 160\n"
"  (1000 at n = 2); n ≥ 10·b^(1/3); m²T ≤ 10⁶·b³, in particular m ≤ 1000b, or every t_y ≤ √b, or some t_y > √b with\n"
"  4 + 4H(t_y) ≤ 1000·√(b/T). H(b) ≤ 249 suffices (H is monotone under divisibility), and it holds for every 210 ≤ b < 2,162,160.\n"
"- **The open range, as the record states it** (the contributor's display, sharpened by what is proved): b ≥ 2,162,160 failing\n"
"  condition (A) of C4.27; 161 ≤ n < 10·b^(1/3) (indeed n > 89·b^(1/12)); T > √b, some t_y > √b, and every t_y > √b has\n"
"  4 + 4H(t_y) > 1000·√(b/T), so H(t_y) > 249 and t_y ≥ 2,162,160; 1000·b·√(b/T) < m ≤ b·min over t_y > √b of (4 + 4H(t_y));\n"
"  mn > 10000·b^(4/3). The clause \"H(b) > 249\" of the notes is implied by the rest.\n"
"- **Where the route stops** (the contributor's own account, confirmed as an account, not as a theorem): the factor\n"
"  (1 + H(t_y))^(2/3) when T = b, unbounded along prime powers with growing exponent.\n"
"- **The exact computation** (both referees, own programs): the six products of §3: L ≤ 6.768, F ≤ 409.25 (against the 410\n"
"  used), τ ≤ 3.527 times b^(1/3); L ≤ 32.27, F ≤ 234118 (against 235000), τ ≤ 8.447 times b^(1/4); the sieve of H: the first\n"
"  b with H(b) > 249 is 2,162,160 with H = 2835/11, the largest value below it 229.75 at 1,995,840; the n ≤ 160 maximum 8962.76\n"
"  and the n = 2 value 983.25 (referee A). Referee B's report displays 8987.4 for the n ≤ 160 maximum, a slip of that display\n"
"  (the formula it states gives 8962.76); both are under 10000.\n"
"- **The checks.** Referee A (follows the text): every section re-derived, every constant and displayed inequality recomputed,\n"
"  including every case of the local claim and the CRT step. Referee B (from the foundations, its own programs on the M4): §1\n"
"  to §5 rebuilt; (1), (2) and the shift facts of §1 on real floors exhaustively at every base 6 to 300 (45,135 columns,\n"
"  166,949 pairs of columns, 643 million pairs of prefixes in one fibre), and (3)'s pre-sum bound on 363 pairs at ten larger\n"
"  bases: 0 failures; the local profile sum exactly at small prime powers (17,938 instances with p ∤ Q, 40,501 with p ∣ Q): 0\n"
"  failures, the bound attained at k = 1 for p ≡ 1 mod 3, so F cannot be lowered there; the gap choice (6) on 18,000 lists;\n"
"  step (8) only weakly (38 steps with three or more selected points); the refutation search at bases 256 to 1260: largest\n"
"  mn/b^(4/3) 0.3765 at b = 504, Y = {0, 252}, m = 755. The compile: `One.lean` unmodified, exit 0 with warnings as errors.\n"
"- **The Lean part.** `One.lean`, four theorems over the reals (propext, Classical.choice, Quot.sound): `smallT` (m³ ≤ 500³b⁴\n"
"  and mT² ≤ 4b² give m²T ≤ 1000²b³), `dyadic` (the summation of a recursive bound over the scales), `terminal` (from\n"
"  m²T ≤ 1000²b³, 10000³b⁴ < (mn)³ and Dn² ≤ 6400T²: (Dn)³ ≤ 640³b⁵ and D³n² ≤ 640³b⁵), `finish` (from Z³m = bT,\n"
"  m²T ≤ 1000²b³ and n ≤ n/5 + 0.40n + 39Z: (mn)³ ≤ 10000³b⁴). None mentions digits, windows or bases.\n"
"- **Small points** (none changes a result): the display (3) holds once Q² ≤ b/16, in general it reads max(49b, …), and §3\n"
"  uses it correctly; δ has two meanings (§2 and §4); 4 + 12τ(b) in (2) can be 4 + 8τ(b); R ≤ √(b/3) is written R ≤ √b; the\n"
"  notes say that `terminal` carries the first case of (5), and `finish` does too.\n"
"- **Slips.** Referee B revised the due time of its first run in `B/RUNS.md` and looked at it then, earlier than first noted\n"
"  (its first note was a loose guess); the display slip above.\n"
"\n")
C30 = (
"## C4.30 Conjecture 4 at e = 1 (|Y| ≥ 2): the size bound |X|·|Y| ≤ 1000·b^(1/3)·B at s = 2 for every b > (1000/121)^40 (the argument needs only b ≥ 130^8), at every size, with no fibre hypothesis and no condition (A): the case C4.29 left not established; with C4.23, C4.25 and C4.29 the constant 1000 for every s ≥ 2 at every base b ≥ 2 (contributed by Lumen; pull request 190, issue 189; written; checked twice here, no error, no gap; the last step in Lean from explicit hypotheses, compiled here unmodified; NEITHER a proof NOR a refutation of conjecture 4) (2026-12-27; merged 03:23 UTC; `contrib/lumen/grid-repair/`; checks `contrib-checks/pr190/CHECK-A.md`, `CHECK-B.md`; assignment `contrib-checks/ASSIGNMENTS-2026-12-27b.md`; Lean compile `contrib-checks/compile-2026-12-27b/REPORT.md`)\n"
"\n"
"- **Limits first.** Not in Lean as a whole: `Lumen.Grid.columns` takes eleven hypotheses (listed in the compile report's\n"
"  section on `columns`: b ≥ 130^8; the ranges of X and Y; equal windows; the handoff inequality; 0 < ΔG < b³; K > 0;\n"
"  625000·K·b³·M ≤ |X|²; |X|^24 ≤ 130^24·b^37·M^12; |X|³ ≤ 17³·b⁷), and their delivery from the windows (C4.29 §§1 to 3 and\n"
"  the start of its §4, and the handoff of the notes) is in writing; both referees set each hypothesis beside the place that\n"
"  delivers it. No test can exhibit a violating rectangle, since none exists to test; the tests check the steps on real\n"
"  floors and on integer cases, and three deliberately wrong variants never failed in them (n ≤ (2K + 1)² in the line block,\n"
"  18pδ ≤ W in the rank selection, the swapped weights in the handoff), so those steps rest on the two derivations alone.\n"
"  Nothing at s = 1, nothing for one column, nothing on listing.\n"
"- **What is used of C4.29 and what is not.** Its §§1 to 3 and the start of §4 up to the short triple (referee A: the notes'\n"
"  lines 351 to 372 and 397 to 400 only); nothing at or after the wrong line of its §4 (not U, the grid product or q ∣ Δ).\n"
"  C4.29 §2 (both bounds on T) is now re-derived by two referees: referee B here from its sources, with the two prime products\n"
"  in exact arithmetic (Γ^24/b ≤ 0.1357·12^24 with 12 primes kept, Γ^80/b ≤ 0.5635·90^80 with 46); both bounds carry weight.\n"
"- **The new argument.** The handoff: from the short triple, weights (c, −a − c, a)/g with K = 4D and Δ = ac(a + c)/g give,\n"
"  for every suffix, |3Δ(y − y₀) − b³E_y| ≤ bK with integers E_y, and 0 < ΔG < b³. Two independent points give an injection\n"
"  into a box (M ≤ 2K and |Y| ≤ (4K + 1)²); otherwise all suffixes lie on one progression y₀ + Vw. The rank choices\n"
"  (k = 1 + ⌊8000b³/(n²V²)⌋, p = ⌊(n − 1)/54⌋) then make a second use of the windows through C4.28's `pair`, `pointExists` and\n"
"  `Point.exclude` contradict a violation (hypotheses matched one by one by both referees).\n"
"- **The Lean part.** Five new files (`GridLine`, `GridSizes`, `GridPack`, `GridRepair`, `GridColumns`), ten public theorems of\n"
"  `Lumen.Grid` (`gridLine`, `box`, `scales`, `curve`, `cube`, `progression`, `repair`, `fromT`, `twoDigits`, `columns`); they\n"
"  import five files of C4.28, byte-identical to those compiled for pull request 186. Compiled unmodified against Lean 4.36.0\n"
"  and Mathlib `fc4f59e5`, warnings as errors: exit 0, 0 warnings, no `sorry`; axioms propext, Classical.choice, Quot.sound.\n"
"- **The checks.** Referee A (the referee of pull request 188; follows the text, recomputes every constant exactly):\n"
"  sections (a) to (f) re-derived, the cited sentences of C4.29 identified line by line. Referee B (new; from the foundations,\n"
"  its own programs on the M4, exit 0): (1) re-derived; five test blocks, no failure of a true claim: the line and independence\n"
"  step on 23,626 integer cases (1,610 with M ∤ b², 8,090 at the closed endpoint), the rank selection on 4,875 lists, the change\n"
"  of variables on 90,664 pairs of equal windows on real floors, the handoff on 17,583 triples on real floors, the scales on\n"
"  576 parameter sets at the first integer above the old threshold, 10^60 and 10^240; the other mutants failed as they must.\n"
"- **Small points** (none changes the result): in the handoff the factor 2 of \"(2.1h)²·2D·3M\" is slack; the docstring of\n"
"  `columns` names \"§§1–2 and the short triple\", but the triple also needs the exclusion of §3, as the notes say; \"n ≥ 55\n"
"  since 54·17 < 1000\" gives n ≥ 59, and 55 is what is used; the sentence on the pinned root length is unclear (what is proved\n"
"  is the window at e = 1, s = 2 as a family over b).\n"
"- **Slips.** Referee A ran one `git fetch -q` in the public working copy (remote-tracking refs only, nothing changed); the\n"
"  compile agent ran one version check from the home directory, which failed and was rerun in place, and wrote a hash listing\n"
"  briefly into `contrib-checks/` on ivory, removed in the same call; the harness declined the compile agent's write of its\n"
"  report, which the coordinator recorded from the returned text.\n"
"\n")
t = get(E); i = t.index("## C4.29 "); files[E] = t[:i] + C31 + C30 + t[i:]
LOG.append({"file": E, "line": t[:i].count("\n") + 1, "old": "", "new": "entries C4.31, C4.30 above C4.29", "times": 1})
P29 = f" [{DAY}: s = 2 above the threshold is established by a repaired argument, C4.30; a partial bound at s = 1 with constant 10000, C4.31]"
rep(E, "at every size, with no fibre hypothesis and no condition (A) (contributed by Lumen; pull request 188,", "at every size, with no fibre hypothesis and no condition (A)" + P29 + " (contributed by Lumen; pull request 188,")
rep(E, "(ii) NOT established: s = 2 with b > (1000/121)^40 (there the constant stays C4.27's);", f"(ii) NOT established: s = 2 with b > (1000/121)^40 (there the constant stays C4.27's) [{DAY}: established by a repaired argument, C4.30];")
old = "[2026-12-27: constant 1000 for 3 ≤ s ≤ 7 at b ≥ 210 and for s = 2 up to b ≈ 4.88·10^36, C4.29]"
new = "[2026-12-27: constant 1000 for every s ≥ 2 at every base, C4.29, C4.30; at s = 1 constant 10000 for 210 ≤ b < 2,162,160, C4.31; K = 2^(2^96035) of C4.27 is needed only at s = 1, inside the open range of C4.31]"
rep(E, old, new, n=2)

PP = "PUBLIC/publish.py"
rep(PP, '                    "contrib-checks/pr190/", "contrib-checks/pr192/", "contrib-checks/compile-2026-12-27b/",\n', "")
rep(PP, '"C4.28", "C4.29", "Z12.9"', '"C4.28", "C4.29", "C4.30", "C4.31", "Z12.9"', log=False)

OP = "PUBLIC/OPEN.md"
rep(OP, "Claimed: nothing. Under check: pull request 190 (Lumen; the correction of C4.29 at s = 2 for\n  b > (1000/121)^40, constant 1000) and pull request 192 (Lumen; a partial bound at s = 1, constant 10000, with a stated open\n  range), both merged on 2026-12-27 at 03:23 UTC, two referees each and a separate compile of their Lean files; nothing is\n  recorded before both reports of a pull request are in. In work here: nothing.",
    "Claimed: nothing. Under check: nothing. In work here: nothing.")
rep(OP, "46 to 188 are checked and recorded;", "46 to 192 are checked and recorded;")
rep(OP, "fails at s = 2 above the threshold; a written proof with eight auxiliary lemmas in Lean (`contrib/lumen/flat-columns/`;\n  `EXPERIMENTS.md` C4.29).\n",
    "fails at s = 2 above the threshold (that range: C4.30); a written proof with eight auxiliary lemmas in Lean\n  (`contrib/lumen/flat-columns/`; `EXPERIMENTS.md` C4.29).\n"
    "- **The size bound at two digits above the threshold** (contributed by Lumen, pull request 190, checked twice here and compiled:\n"
    "  `contrib-checks/pr190/`): for |Y| ≥ 2, |X|·|Y| ≤ 1000·b^(1/3)·B at s = 2 for every b > (1000/121)^40, at every size; with C4.23,\n"
    "  C4.25 and C4.29 the constant 1000 for every s ≥ 2 at every base; written, the last step in Lean from explicit hypotheses\n"
    "  (`contrib/lumen/grid-repair/`; `EXPERIMENTS.md` C4.30).\n"
    "- **A partial size bound at one digit** (contributed by Lumen, pull request 192, checked twice here: `contrib-checks/pr192/`): for\n"
    "  |Y| ≥ 2 at s = 1, |X|·|Y| ≤ 10000·b^(4/3) for every b ≥ 210 under any one of several conditions, hence at every\n"
    "  210 ≤ b < 2,162,160 (with C4.23 at every 2 ≤ b < 2,162,160); a stated open range remains above; written, with a finite exact\n"
    "  computation and four auxiliary inequalities in Lean (`contrib/lumen/one-digit/`; `EXPERIMENTS.md` C4.31).\n")
t = get(OP); a = t.index("2. **After the size bound** (2(g), 4)."); z = t.index("(iii) on the proving side, **a query statement that C4.24 leaves open**", a)
files[OP] = t[:a] + ("2. **After the size bound** (2(g), 4). The size bound at e = 1 holds at every base and every block length for |Y| ≥ 2 (C4.23,\n"
    "   C4.25, C4.26, C4.27, contributed; P16 and P17 answered): with constant 1000 at every base for every s ≥ 2 (C4.23, C4.25,\n"
    "   C4.29, C4.30); at s = 1 with constant 1000 for b ≤ 209 (C4.23), 10000 for 210 ≤ b < 2,162,160 (C4.31), and 1000 at the bases\n"
    "   with condition (A) of C4.27; in Lean with constant 1000 when |X| ≤ 100H or |Y| ≥ 11H, H = b^(1/6)·√B (C4.28), and at s = 2\n"
    "   the last step from explicit hypotheses (C4.30). What is open and worth most on this line, in this order: (i) **a constant of\n"
    "   moderate size at s = 1 in the one range where it is still astronomically large** (K = 2^(2^96035), C4.27), unclaimed: the\n"
    "   open range of C4.31, b ≥ 2,162,160 failing condition (A) of C4.27, 161 ≤ |Y| < 10·b^(1/3) (indeed |Y| > 89·b^(1/12)), T > √b\n"
    "   and every t_y > √b with 4 + 4H(t_y) > 1000·√(b/T) (so t_y ≥ 2,162,160), 1000·b·√(b/T) < |X| ≤ b·min over t_y > √b of\n"
    "   (4 + 4H(t_y)), and |X|·|Y| > 10000·b^(4/3) (notation of C4.31: t_y = b/gcd(b, y), T their lcm, H multiplicative); the\n"
    "   contributed route stops at a factor (1 + H(t_y))^(2/3) when T = b, unbounded along prime powers with growing exponent; a\n"
    "   moderate constant would change no status, since the size bound does not decide conjecture 4;\n"
    "   (ii) **a Lean proof of the size bound for |X| > 100H, 2 ≤ |Y| < 11H** (the rest is in Lean, C4.28; at s = 2 the last step is\n"
    "   in Lean from explicit hypotheses, C4.30, the delivery of the hypotheses is not); ") + t[z:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": "item 2 up to (iii)", "new": "rewritten", "times": 1})
rep(OP, "for s ≤ 7 with constant 1000 at 3 ≤ s ≤ 7 and at s = 2 up to b ≈ 4.88·10^36 (C4.29), and otherwise with the explicit,\n  astronomically large constant K = 2^(2^96035) of C4.27 (",
        "for s ≤ 7 with constant 1000 at 2 ≤ s ≤ 7 (C4.29, C4.30), at s = 1 with 10000 for b < 2,162,160 (C4.31), and otherwise with the explicit,\n  astronomically large constant K = 2^(2^96035) of C4.27 (")
rep(OP, "beyond 209, 1000 at 3 ≤ s ≤ 7 and at s = 2 up to b ≈ 4.88·10^36 (C4.29); at s = 1, and at s = 2 above that, the explicit\n  K = 2^(2^96035) (C4.27), and 1000 at bases with its condition (A). What stays: a constant of moderate size there for |X| > 100H, 2 ≤ |Y| < 11H at the bases where (A)\n  fails (high-value item 2; the other sizes have 1000 in Lean, C4.28).",
        "beyond 209, 1000 at 2 ≤ s ≤ 7 (C4.29, C4.30); at s = 1, 10000 for b < 2,162,160 (C4.31), and beyond that the explicit\n  K = 2^(2^96035) (C4.27), and 1000 at bases with its condition (A). What stays: a constant of moderate size at s = 1 in the open range\n  of C4.31 (high-value item 2).")
rep(OP, "b ≥ 210 with s ≥ 3, or s = 2 and b ≤ 4.88·10^36 (C4.29 for 2 ≤ s ≤ 7), hence at every pinned parameter; at b ≥ 210 with s = 1,\n    and with s = 2 above that bound, the constant is explicit but astronomically large",
        "b ≥ 210 with s ≥ 2 (C4.29, C4.30 for 2 ≤ s ≤ 7), hence at every pinned parameter; at b ≥ 210 with s = 1 it is 10000 for\n    b < 2,162,160 (C4.31) and beyond that explicit but astronomically large")
rep(OP, "constant of moderate size in that range for |X| > 100H, 2 ≤ |Y| < 11H at the bases where (A) fails (all computable ones);",
        "constant of moderate size at s = 1 in the open range of C4.31 (b ≥ 2,162,160 failing (A), 161 ≤ |Y| < 10·b^(1/3));")
t = get(OP); n2 = re.sub(r"Updated 2026-12-\d\d \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t, count=1); assert n2 != t; files[OP] = n2

DE = "PUBLIC/DEAD-ENDS.md"
rep(DE, "too weak for the chain. `W3/C4-M17.md` §4.\n",
    "too weak for the chain. `W3/C4-M17.md` §4.\n"
    "- [J] **The one-digit route of C4.31 beyond its range (the contributor's account).** At s = 1 its shift count still costs a factor\n"
    "  (1 + H(t_y))^(2/3) when T = b, unbounded along prime powers with growing exponent, so it stops at the open range of C4.31\n"
    "  (b ≥ 2,162,160 failing condition (A) of C4.27); confirmed as an account, not as a theorem. `contrib/lumen/one-digit/NOTES.md`.\n")

RM = "PUBLIC/README.md"
rep(RM, "(C4.5–C4.29;", "(C4.5–C4.31;")
t = get(RM); a = t.index("constant 1000 at 2 ≤ b ≤ 209 and at b ≥ 210 with s ≥ 8, so at every pinned parameter, and at b ≥ 210 also for 3 ≤ s ≤ 7,"); z = t.index("about conjecture 4. No\n", a)
files[RM] = t[:a] + ("constant 1000 at every base for every s ≥ 2 (C4.23, C4.25, C4.29, C4.30), so at every pinned parameter; at s = 1, 1000 for\n"
    "  b ≤ 209 and under condition (A) of C4.27, 10000 for 210 ≤ b < 2,162,160 (C4.31, contributed), and beyond that an explicit but\n"
    "  astronomically large constant (C4.27), with a stated open range (C4.31); at b ≥ 210 data test only steps and small bases, and it decides nothing\n") + t[z:]
LOG.append({"file": RM, "line": t[:a].count("\n") + 1, "old": "size-bound constants", "new": "rewritten", "times": 1})

RS = "PUBLIC/RESULTS.md"
t = get(RS); n3 = re.sub(r"# Results in brief \(state of [^)]*\)", f"# Results in brief (state of {DAY} {ST} UTC)", t, count=1); assert n3 != t; files[RS] = n3

Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: C4.30 and C4.31 recorded (pull requests 190, 192, Lumen; each checked twice, compiled): size bound constant 1000 for every s ≥ 2 at every base; at s = 1 constant 10000 for 210 ≤ b < 2,162,160, an open range above).** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J); i = t.index("## 2026-12-27:"); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 154):** C4.30, C4.31 recorded (pull requests 190, 192); pointers in C4.29 (two), C4.27, C4.26; OPEN (1(e), contributed list, item 2, P16, P17, 2(g)), README, DEAD-ENDS §1 one item, RESULTS date; exclusions removed; not pushed.\n\n") + t[j+1:]
PL = "PLAN-2026-12-23.md"
rep(PL, "## State (newest first)\n\n",
    "## State (newest first)\n\n"
    f"- **{ST} UTC, {DAY} (recorder round 154 done).** C4.30, C4.31 recorded; pointers C4.29, C4.27, C4.26; OPEN, README, DEAD-ENDS,\n"
    "  RESULTS date; pr190/pr192/compile-27b exclusions removed; log `RECORDER-SCRATCH/clerk-2026-12-27f.md`; not pushed.\n\n", log=False)
for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r154_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG))
