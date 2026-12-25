import sys, pathlib, json, re
R = pathlib.Path("/home/claude/projects/nice/scratchpad/2026-10-research-program")
ST = sys.argv[1]; DAY = "2026-12-25"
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
"## C4.16 Conjecture 4 at e = 1: second differences of the window give two identities at every base and every block length, with no hypothesis on fibres or primality; three prefixes confine their common columns and three columns confine the prefixes (Lemmas Y3, X3); a bound of the wanted shape, |X||Y| ≤ C·b^(s+1/3), for prime-base rectangles whose prefixes contain a tight cluster; no exponent below s + 4/3 in general (ours; written; one author, one referee with its own programs; NEITHER a proof NOR a refutation of conjecture 4; not in Lean) (2026-12-25; author 19:26:57–19:39:46 and 19:51:06–19:53:20 UTC; referee 19:44:00–19:50:01 and 20:23:39–20:25:02 UTC; `W3/C4-M13.md`, files `W3/c4m13/`; referee `W3/C4-M13-REFEREE.md`, files `W3/c4m13-ref/`)\n"
"\n"
"- **Limits first.** Conjecture 4 is open in both directions. (MF) is not proved: the best exponent proved for |X||Y| in general at\n"
"  prime bases is still s + 4/3 (Proposition U of C4.14). Corollary Y3\\* covers only rectangles whose prefix set has 2⌈b^(1/3)⌉ + 1\n"
"  prefixes within C₀·b^(1/3); Theorem S2 leaves an average gap of at least (b − 1)/30 between prefixes, so such a cluster is not\n"
"  forced. At composite bases the lemmas hold but give no bound on the size of a rectangle (Theorem S2 is proved at prime bases\n"
"  only), except the bound for three columns in arithmetic progression below (a class only). The director's sketch of a general\n"
"  bound b^(s+1/2) (and b^(s+7/15)) was NOT proved and stays [J]; the report says where it breaks and the referee agrees. Lemmas Y3\n"
"  and X3 say nothing when their clusters overlap, and their counts exceed the trivial bound much earlier (below). Refereed once,\n"
"  not audited. Not in Lean.\n"
"- **Where it comes from.** The director proposed second differences (the two identities in unreduced form, checked by hand) and a\n"
"  sketch of a trade-off; the author proved the identities in a stronger, reduced form, proved the two lemmas and two\n"
"  corollaries, and showed where the sketch fails.\n"
"- **The statements** (`W3/C4-M13.md` §1–§2, §4–§5), each with the referee's verdict. Setting: e = 1, any b ≥ 2, any s ≥ 1,\n"
"  T(x, y) = n³/N, window ⌊T⌋ mod B. **Lemma 1** (proved): (a) a common column y of x, x′ gives T(x′, y) − T(x, y) ∈ Bℤ + (−1, 1); (b)\n"
"  on a (W\\*) rectangle, T(x, y′) − T(x, y) ∈ c + Bℤ + (−1, 1) with c depending on y, y′ only. **The weights** (β, −P, α) for gaps\n"
"  mα, mβ, gcd(α, β) = 1, P = α + β (right; the reduced forms are stronger than the unreduced). **Identity 1** (proved, every base,\n"
"  every s): two prefixes x′ = x + d with three common columns of gaps kα, kβ satisfy 3d·k²αβP ∈ bB²ℤ + (−2P·bB, 2P·bB).\n"
"  **Identity 2** (proved, every base, every s): three prefixes of a (W\\*) rectangle with gaps hα, hβ and two of its columns with\n"
"  δ = y′ − y satisfy 3δ·h²αβP ∈ bBℤ + (−2P·b, 2P·b). **Lemma Y3** (proved): for three prefixes with gaps g₁, g₂, h = gcd,\n"
"  Q = g₁g₂(g₁ + g₂)/h, Λ = bB/(3Q), w = 2b/(3g₁g₂), every difference δ of two columns on which they have equal windows satisfies\n"
"  |δ − jΛ| < w for some integer j ≥ 0, and |Y′| ≤ (⌊(B − 1 + w)/Λ⌋ + 1)·⌈2w⌉ ≤ (3Q/b + 1 + 2(g₁ + g₂)/(hB))·(4b/(3g₁g₂) + 1).\n"
"  **Lemma X3** (proved): for three columns with gaps h₁, h₂, k = gcd, Q′ = h₁h₂(h₁ + h₂)/k, Λ′ = bB²/(3Q′), w′ = 2bB/(3h₁h₂), every\n"
"  difference d of two prefixes with equal windows at the three satisfies |d − jΛ′| < w′, and |X′| ≤ (⌊((b − 1)B − 1 + w′)/Λ′⌋ +\n"
"  1)·⌈2w′⌉ ≤ (3Q′(b − 1)/(bB) + 1 + 2(h₁ + h₂)/(kB))·(4bB/(3h₁h₂) + 1). In the referee's corrected wording: each lemma says nothing\n"
"  when (not \"exactly when\") the clusters overlap (g₁ + g₂ ≥ hB/4, resp. h₁ + h₂ ≥ kB/4); the counts exceed the trivial bound\n"
"  already when 3Q ≥ bB (resp. 3Q′ > bB²); and the lattice condition can still bind there (at b = 21 only δ ≡ 0, ±6 mod 49).\n"
"  **Corollary X3\\*** (proved, every base): if h₁, h₂ ∈ [B^(1/3), 2B^(1/3)] and B ≥ 64, |X′| ≤ (350/3)·b^(1+s/3). **Corollary Y3\\***\n"
"  (proved): at a prime base with s ≥ 2, a (W\\*) rectangle with |Y| ≥ 2 whose X contains 2⌈b^(1/3)⌉ + 1 prefixes in an interval of\n"
"  length ℓ ≤ C₀·b^(1/3), ℓ ≤ B/2, has |Y| ≤ ((3/4)C₀³ + 2)·(7/3)·b^(1/3) and |X||Y| ≤ 70·((3/4)C₀³ + 2)·b^(s+1/3) (3500·b^(s+1/3)\n"
"  at C₀ = 4), whatever the fibres; the bound on |Y| holds at every base, and primality, s ≥ 2 and |Y| ≥ 2 enter only through\n"
"  Theorem S2; every constant is absolute, so Corollary Y3\\* is a statement of the form (MF) for its class, also at the pinned\n"
"  parameters (s about b/10). **Third differences** (right): mixed differences of order two in both variables vanish identically,\n"
"  so they add nothing.\n"
"- **Two statements of the referee, checked by the author as a second reader** ([P], two readers, the referee and the author in\n"
"  exchanged roles; not separately refereed). *Gap law:* for three columns with common windows on X′, every difference d of two\n"
"  prefixes of X′ satisfies d < w′ or d > Λ′ − w′ (both strict); nothing when Λ′ ≤ 2w′. *Three columns in arithmetic progression:*\n"
"  y, y + k, y + 2k with B/4 ≤ k² ≤ 4B give |X′| ≤ 24·(16b/3 + 1) = 128b + 24 ≤ 140·b at every base b ≥ 2 and every s ≥ 1 (empty\n"
"  for B ≤ 3); so a rectangle whose Y contains such a progression has |X||Y| ≤ 140·b^(s+1): exponent s + 1 for that class only, at\n"
"  every base, a first bound below the trivial one at composite bases for that class (the referee's first constant 165·b is\n"
"  superseded). Lemma X3's bound is always above 8(b − 1) − 8/B, so Lemma X3 alone cannot reach (MF) when Y is dense. The\n"
"  author's run `ap13.c` (every such column triple at 14 sets with B ≤ 169): 0 failures, largest true |X′| = 11 at (12, 2).\n"
"- **[computed].** The author's tests (`id13.c`, 15 sets, b = 2 to 30, s = 1, 2, 3, 6): 0 failures of the four statements, largest\n"
"  true/bound 0.25, the mutants fail (Lemma X3 not run by the author where B > 125). The referee's own programs from the pinned\n"
"  definition (`id3.c`, `fam13.c`): 20 sets, prime and composite bases, s = 1 to 8, seven of them with B > 125 (up to B = 625): 0\n"
"  failures of Identities 1 and 2, Lemma Y3, Lemma X3 over every triple of columns (up to 40,495,000 triples in a set), Corollary\n"
"  Y3\\*'s bound on |Y| (6,729 cases) and Corollary X3\\* (166,759 cases). Sharpness: Lemma Y3 largest true/bound 0.231 at (7, 1);\n"
"  Lemma X3 0.500 at (12, 2), (6, 3), (21, 2), (24, 2), each at columns 0, B/k, 2B/k (a progression through the column 0, a class\n"
"  inside one fibre), so the author's \"at most 0.25\" holds for the author's sets (B ≤ 125) only; the two corollaries are far from\n"
"  sharp (at most 0.026 and 0.002). The family checks by program: b = 21, s = 2: the triple 442, 460, 505 has exactly the common\n"
"  columns 147, 294 (Lemma Y3's bound 809); b = 24, s = 2: the largest class with equal windows at 64, 192, 320 has 82 prefixes\n"
"  (Lemma X3's bound 328). Mutants: Identity 1 with half the interval fails in every set, Identity 2 in 15 of 20; the referee's\n"
"  own mutants of Lemmas Y3 and X3 (w halved) fail nowhere and are reported by it as non-failing, while the author's one-cluster\n"
"  mutants fail in the author's runs. The leg-12 record triples make Lemma Y3 vacuous (their gaps are too large).\n"
"- **Where the sketch breaks** (the report's §3, the referee: \"fair\"): on the X side a good triple needs a cluster (Corollary\n"
"  Y3\\*'s case), and consecutive triples with gaps of order b give a useless bound; on the Y side the pigeonhole controls the span\n"
"  and the smallest gap but not the product h₁h₂, and the author's optimisation gives only 5s/3 + 1/2 [J]; X in an interval of\n"
"  length C·B is not proved, since Identity 1 still wraps.\n"
"- **What is left at prime bases, s ≥ 2** (the referee's exact form, which the author's note accepts; the author's own list is\n"
"  sufficient, not complete): |Y| > C·b^(1/3), |X| > C·b^(s+1/3)/|Y|, every triple of X has Lemma Y3's count at least |Y|, and every\n"
"  triple of Y has Lemma X3's count at least |X|.\n"
"- **Opinions of the referee, labelled as opinions:** dense Y does not reach (MF) by these lemmas (Lemma X3 never gives less than\n"
"  about 8(b − 1)); the hard region includes dense Y with |X| between b^(1/3) and 8b; leg 14 should aim at |X| ≤ C·b^(s+1/3)/|Y| for\n"
"  two-fibre rectangles by a two-dimensional exponential sum, or at the pure third difference in y for the number of runs of a pair.\n"
"- **What is open, exactly:** (MF) at prime bases outside the class of Corollary Y3\\*; any bound below the trivial one at composite\n"
"  bases beyond the class of three columns in arithmetic progression; from C4.15: (NF′) (in doubt), the trade-off statement (an\n"
"  aim), the pair count; from C4.14: (MFp), (F0), composite bases and s = 1 at e = 1, the second family, (MC′), a bound uniform in t\n"
"  for columns in (B/t)ℤ.\n"
"- **Who checked what; slips.** The referee read the report whole and neither the director's lead nor the author's files, and\n"
"  read the author's five dated notes afterwards (right). Slips: the author's first run used the unreduced forms (outputs kept in\n"
"  `W3/c4m13/unreduced/`, that version of the source overwritten); the referee's Y3 and X3 mutants do not fail (it names this).\n"
"\n")
t = get(E); i = t.index("## C4.15 "); files[E] = t[:i] + ENTRY + t[i:]
LOG.append({"file": E, "line": t[:i].count("\n") + 1, "old": "", "new": "entry C4.16 inserted above C4.15", "times": 1})
t = get(E); i = t.index("## C4.15 "); j = t.index("\n## ", i + 5); seg = t[i:j]
old = "the trade-off statement above (not proved, an aim)"
assert seg.count(old) == 1
seg = seg.replace(old, old + f" [{DAY}: for rectangles whose prefixes contain a tight cluster the bound b^(s+1/3) is proved, see C4.16; in general\n  the exponent s + 4/3 stands]")
files[E] = t[:i] + seg + t[j:]
LOG.append({"file": E, "line": t[:i].count("\n"), "old": old, "new": "pointer added", "times": 1})

RM = "PUBLIC/README.md"
rep(RM, "- **Separated families (C4.5–C4.15;", "- **Separated families (C4.5–C4.16;")
rep(RM, "its weaker form (at most c·b^(1/3)) is in doubt, and a bound trading prefixes against columns is\n  what is missing (C4.15). No",
        "its weaker form (at most c·b^(1/3)) is in doubt (C4.15). Second differences of the window give identities and\n"
        "  confinement lemmas at every base, and for prime-base rectangles whose prefixes contain a tight cluster the bound of the\n"
        "  wanted shape is proved; in general the exponent s + 4/3 stands, and a bound trading prefixes against columns is still what\n"
        "  is missing (C4.16). No")

OP = "PUBLIC/OPEN.md"
rep(OP, "An aim, not proved: a bound |X| ≤ C·b^(s+1/3)/|Y| for rectangles\n    meeting two fibres.",
        "An aim, not proved: a bound |X| ≤ C·b^(s+1/3)/|Y| for rectangles\n    meeting two fibres; it is proved only when the prefixes contain a tight cluster (C4.16), and what is left there is the\n"
        "    rectangles in which every triple of prefixes and every triple of columns has a confinement count above the target.")
rep(OP, "`W3/C4-M11.md`, `W3/C4-M12.md`.)", "`W3/C4-M11.md`, `W3/C4-M12.md`, `W3/C4-M13.md`.)")
t = get(OP); new2 = re.sub(r"Updated 2026-12-\d\d \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t, count=1); assert new2 != t; files[OP] = new2

DE = "PUBLIC/DEAD-ENDS.md"
t = get(DE); anchor = "- [C] **(NF) with a small absolute constant as the route to (MF) at prime bases (C4.15).**"
assert t.count(anchor) == 1
files[DE] = t.replace(anchor,
    "- [J] **A general bound b^(s+1/2) from one well-chosen triple on each side (C4.16).** Lemmas Y3 and X3 bound a rectangle once X\n"
    "  has a triple of prefixes with gaps near b^(1/3), or Y a triple of columns with a large gap product; neither triple need exist\n"
    "  (Theorem S2 leaves an average gap of order b between prefixes, and a pigeonhole on columns does not control the gap product),\n"
    "  so this route gives no exponent below s + 4/3 in general. The bound itself is not shown false. `W3/C4-M13.md` §3.\n" + anchor)
LOG.append({"file": DE, "line": 0, "old": "", "new": "one item (C4.16)", "times": 1})

PP = "PUBLIC/publish.py"
C = ["W3/C4-M13.md", "W3/C4-M13-REFEREE.md", "W3/c4m13", "W3/c4m13-ref"]
rep(PP, '("W3/c4m12-ref", "W3/c4m12-ref"),', '("W3/c4m12-ref", "W3/c4m12-ref"), ' + ", ".join(f'("{p}", "{p}")' for p in C) + ",", log=False)
rep(PP, '"C4.15", "F12S.23"', '"C4.15", "C4.16", "F12S.23"', log=False)
LOG.append({"file": PP, "line": 0, "old": "", "new": "4 COPY entries (C4.16); ID C4.16", "times": 1})

Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: C4.16 recorded (conjecture 4 at e = 1: Identities 1 and 2 and Lemmas Y3, X3 at every base; Corollary Y3* gives the wanted bound for prime-base rectangles with a tight prefix cluster; in general s + 4/3 stands; written, refereed once, not audited, not in Lean; conjecture 4 open both ways).** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J); i = t.index("## 2026-12-25:"); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 133):** C4.16 recorded (one report at e = 1, refereed once: Identities 1 and 2, Lemmas Y3 and "
    "X3, Corollaries X3* and Y3*; the bound of the wanted shape for clustered prefixes only; the 3-AP bound 140·b by two readers; s + 4/3 stands in "
    "general); pointer in C4.15; README, OPEN, DEAD-ENDS; its files lifted; not pushed.\n\n") + t[j+1:]
PL = "PLAN-2026-12-23.md"
rep(PL, "## State (newest first)\n\n",
    "## State (newest first)\n\n"
    f"- **{DAY} {ST} UTC (recorder round 133 done).** C4.16 recorded; one dated pointer in C4.15; README clause, OPEN, one DEAD-ENDS\n"
    "  item; 4 COPY entries; log `RECORDER-SCRATCH/clerk-2026-12-25l.md`; not pushed.\n\n", log=False)
for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r133_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG))
