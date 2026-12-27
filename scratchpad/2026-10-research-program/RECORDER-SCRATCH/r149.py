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
ENTRY = (
"## Z12.12 At b = 2ℓ (ℓ an odd prime, ℓ ≢ 3 mod 5) the hypothesis \"b is a power of one prime\" enters the Lean existence proof at exactly four places; three are served on paper (Z12.9 to Z12.11), the fourth is the sparse comparison; so, on paper: IF the sparse comparison holds at these bases THEN every sufficiently large one has a nice number (ours; a census by two independent text searches and a reading of the generalised proof; refereed once, repaired; NOT compiled; NOTHING about the existence of nice numbers at b = 2ℓ is proved) (2026-12-26/27; referee 23:53–00:03 UTC, repairs 00:06 UTC; `Z12/N10-ASSEMBLY.md`, files `Z12/n10/`; referee `Z12/N10-REFEREE.md`, files `Z12/n10-ref/`)\n"
"\n"
"- **Limits first** (the referee's sections 1, 5 and 6). (i) The census is by text search and an earlier audit's compiled closure\n"
"  table, by the author and independently by the referee; nothing is compiled with the family replaced. (ii) Gap G1: one\n"
"  declaration (`PairedLayout.Scale.locate`) has the membership in context and runs a general tactic that could in principle take\n"
"  it apart; the referee judges it unused; only a compile settles it. (iii) No restated consumer of Z12.9 to Z12.11 is compiled;\n"
"  each restatement has one author and one referee. (iv) \"Compiled and base-general\" is read off the types of the compiled\n"
"  generalised proof: sound for a compiled term, but the version with the family replaced does not exist. (v) The threshold is at\n"
"  least 2^120000 and not effective. (vi) Read by nobody still: the outside paper's §15 beyond its line 1380 (not needed by the\n"
"  Lean path, a judgement); the bodies of `SceneAG.lower/.upper/.cross`, `cell_*`, `moment`, `combine`, `head_band`, `build_band`,\n"
"  `single_class` beyond their hypotheses; the proofs of TV and N6.3 beyond their recorded verdicts; TL.6 by these two. (vii) The\n"
"  referee did not recount the author's 107/62/44 (different patterns); it reached the same conclusion by its own search and an\n"
"  upward trace of 50 declarations across 14 files.\n"
"- **The conditional statement** (the referee's \"May say\", with the author's §4 as repaired). Let F₂ = {b = 2ℓ : ℓ an odd prime,\n"
"  ℓ ≢ 3 (mod 5)}. IF `BridgeInput p (density p)` holds over F₂ for every p with C₀ = 100000001 and 0 < η ≤ 1/20 (or for all small\n"
"  η), THEN there is a B (at least 2^120000; not effective) such that every b ∈ F₂ with b ≥ B has a nice number: on paper, not\n"
"  compiled, given Proposition N6.0 and Lemma N6.3 (Z12.9), N6.6 and N7.1 to N7.4 (Z12.10), Theorem N8 with Proposition TV\n"
"  (Z12.11), each at its recorded level. In words, the hypothesis says: there is an N such that for every b ∈ F₂ with b ≥ N, every\n"
"  m ∈ A_b and all masks f, g with few masked positions (`FewMasks` at density ρ), the sum over a band of the comparison term of the\n"
"  two masks is at most e^(−101b)·|A_b|, the comparison subtracting the product of the projections onto the proof's spectrum,\n"
"  whose denominators are coprime to b. The proof's own η is existential, so the hypothesis quantifies over every η in the range\n"
"  (the referee's E3).\n"
"- **The census.** Membership in the family is taken apart only by the interface lemmas; b = P^s is opened at exactly four places\n"
"  (`clear_dyadic`, `Low.eventual_exterior`, `Core.band`, `UpperLayout.upper_estimate`); every declaration with a one-prime\n"
"  hypothesis in the closure lies below one of them (the referee: 79 found, 50 traced upward, none escapes); no hidden one-prime\n"
"  hypothesis in the closure (the referee's search); the fixed-prime call sites inside the closure are four (`units_separate`,\n"
"  `affine_injective`, `first_clean`, `pp_mode_block`), all in the low chain that Z12.9 and Z12.11 replace (the referee's E1).\n"
"- **The two pieces nobody had examined.** `high_law` and `decouple_relative` are compiled and base-general (the family only\n"
"  through 2 ≤ b, the residues mod 4 and mod 5, sizes 2^s ≤ b); so the high-digit hypothesis of Z12.11 holds at these bases\n"
"  without the sparse comparison and without a restated row, and it matches Theorem N8's use (same g, depth, inventories: the\n"
"  referee).\n"
"- **The table** (25 steps): 13 compiled and base-general, 10 restated on paper and refereed once, 1 open (the sparse bridge: needs\n"
"  a new argument, Z12.9; not shown false), 1 group false and off the path (the two lemmas bypassed by Z12.11, and the interface\n"
"  whose four sites are restated). Two items earlier referees left unread are closed at the level of reading (`Window.retained`'s\n"
"  use of its scale hypotheses; how the caller of `ScaleAC.box` chooses W). The fields a Lean restatement would change, with the\n"
"  referee's two additions (`BoxAC.powers`, `DataAH.prime`).\n"
"- **Checks.** The referee's four verdicts: the census, the table and the conditional statement confirmed after the repair given;\n"
"  `high_law`/`decouple_relative` confirmed. Its errors E1 (the fixed-prime sites named wrongly; the right four listed above), E2\n"
"  (two fields missing from the list) and E3 (the quantifier of the hypothesis), all repaired, none changing the conclusion; the\n"
"  gap G1. The path meets the sparse bridge only through `BridgeInput`. Thresholds: b ≥ 2^120000, the bridge's N, and the B of\n"
"  the proof's own ∃.\n"
"- **What is not done** (the referee's section 5, as a description only): a machine check that would turn the census into a theorem:\n"
"  the family replaced by F₂ with the three interface facts re-proved, the four sites turned into explicit hypotheses of the final\n"
"  theorem, the tree compiled with no other change. Turning the three paper restatements into Lean would be a separate, larger step.\n"
"- **Slips.** None reported by either.\n"
"\n")
t = get(E); i = t.index("## Z12.11 "); files[E] = t[:i] + ENTRY + t[i:]
LOG.append({"file": E, "line": t[:i].count("\n") + 1, "old": "", "new": "entry Z12.12 at the top", "times": 1})
EXM = f" [{DAY}: examined in Z12.12: both compiled and base-general]"
rep(E, "(supplied in the package by `high_law`, the high side:\n  not examined at b = 2ℓ by anybody) and on `decouple_relative` with its family hypothesis (not examined).",
       "(supplied in the package by `high_law`, the high side:\n  not examined at b = 2ℓ by anybody) and on `decouple_relative` with its family hypothesis (not examined)" + EXM + ".")
rep(E, "(vi) Read by nobody: `high_law` and\n  `decouple_relative` at b = 2ℓ;", "(vi) Read by nobody: `high_law` and\n  `decouple_relative` at b = 2ℓ" + EXM + ";")
rep(E, "  With Z12.9: two obstructions at b = 2ℓ known so far, the sparse bridge and the low transfer.",
       f"  With Z12.9: two obstructions at b = 2ℓ known so far, the sparse bridge and the low transfer [{DAY}: after Z12.11 and Z12.12 the\n  sparse comparison is the one open statement on the path].")
rep(E, "proofs use is that of a prime power\" is replaced by this account, with first targets:",
       f"proofs use is that of a prime power\" is replaced by this account [{DAY}: on paper all other steps are served or need nothing, Z12.12],\n  with first targets:")

PP = "PUBLIC/publish.py"
NAMES = ["closure2-names.out", "closure2.out", "closure2.py", "closure.py", "declat.py", "famlines.py", "fam.out", "fam.py", "famtac.out", "famtac.py", "grep.py", "mod4b.out", "mod4.out", "oldout.out", "oldout.py", "port.py", "up.py", "users.py"]
t = get(PP); a = t.index('("Z12/N8-LOW-TRANSFER.md"'); e = t.index("\n", a) + 1
ent = ", ".join(f'("Z12/n10-ref/{n}", "Z12/n10-ref/{n}")' for n in NAMES)
files[PP] = t[:e] + ("    # Z12.12 (the report, its referee's report, the author's folder, the referee's programs and outputs by name; not the two unused closure2-cut outputs; not BRIEF-N10*.md, not BRIEF-N9.md)\n"
    '    ("Z12/N10-ASSEMBLY.md", "Z12/N10-ASSEMBLY.md"), ("Z12/N10-REFEREE.md", "Z12/N10-REFEREE.md"), ("Z12/n10", "Z12/n10"),\n'
    f"    {ent},\n") + t[e:]
rep(PP, '"Z12.10", "Z12.11", "F12S.23"', '"Z12.10", "Z12.11", "Z12.12", "F12S.23"', log=False)

OP = "PUBLIC/OPEN.md"
rep(OP, "is recorded as Z12.9, Z12.10 and Z12.11.", "is recorded as Z12.9, Z12.10, Z12.11 and Z12.12.")
t = get(OP); a = t.index("The same proof stops at\n   b = 2ℓ at its sparse bridge (Z12.9);"); z = t.index("4. **The middle digits**", a)
files[OP] = t[:a] + ("At b = 2ℓ (ℓ ≢ 3 mod 5) the same proof\n"
    "   uses \"b is a power of one prime\" at four places; three have replacements on paper (Z12.9 to Z12.11) and the high-digit side\n"
    "   needs none (Z12.12); so on paper existence there follows from ONE open statement, the sparse comparison (the conditional\n"
    "   statement is in Z12.12; nothing about existence is proved). Targets, in order: (a) **the sparse comparison at b = 2ℓ**,\n"
    "   written out in Z12.12 and not shown false, by an argument that tolerates clustered off-diagonal pairs (θ, θ + c/2^f), or\n"
    "   one that treats the frequencies near r/q with 2^(a+1) ∣ q as minor arcs (a decay bound for the digit word's Fourier\n"
    "   coefficient there); (b) **a machine check of the reduction**: the generalised proof compiled with the family replaced by\n"
    "   these bases and the four sites as hypotheses (it would also settle the one gap of the census); then the three paper\n"
    "   replacements in Lean; (c) the parts read by nobody (the outside paper's §15 beyond line 1380, `SceneAG.lower/.upper/.cross`,\n"
    "   the bodies of `cell_*`); the per-step form of the transfer stays open and is not needed; (d) bases all of whose prime-power\n"
    "   components exceed e^(3·10^9), which the obstruction does not touch and nothing else has examined.\n") + t[z:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": "item 3 body", "new": "rewritten", "times": 1})
t = get(OP); i0 = t.index("Existence is proved in Lean for b = 2^k\n   elsewhere (Z12.2) and here for every large admissible prime power (Z12.7,")
rep(OP, "(the same proof stops at its sparse bridge at every even base that is not a power of 2: that step needs a new argument, Z12.9;\n  its low-to-high transfer is replaced on paper, Z12.10, Z12.11;",
        "(on paper existence at b = 2ℓ, ℓ ≢ 3 mod 5, follows from one open statement, the sparse comparison, which needs a new argument,\n  Z12.9; every other step is replaced on paper or needs nothing, Z12.10 to Z12.12;")
t = get(OP); new2 = re.sub(r"Updated 2026-12-\d\d \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t, count=1); assert new2 != t; files[OP] = new2

DE = "PUBLIC/DEAD-ENDS.md"
rep(DE, "The dead end that remains is the sparse bridge, and\n  generalising in place. `Z12/N6-NOT-PRIME-POWERS.md`, `Z12/N6-REFEREE.md`, `Z12/N7-CONSUMERS.md`, `Z12/N7-REFEREE.md`,\n  `Z12/N8-LOW-TRANSFER.md`, `Z12/N8-REFEREE.md`.\n",
        "The dead end that remains is the sparse bridge, and\n  generalising in place. What remains closed is the sparse bridge as designed; everything else on the path has a replacement on\n"
        "  paper or needs none (Z12.12). `Z12/N6-NOT-PRIME-POWERS.md`, `Z12/N6-REFEREE.md`, `Z12/N7-CONSUMERS.md`, `Z12/N7-REFEREE.md`,\n"
        "  `Z12/N8-LOW-TRANSFER.md`, `Z12/N8-REFEREE.md`, `Z12/N10-ASSEMBLY.md`, `Z12/N10-REFEREE.md`.\n")
rep(DE, "(Z12.9, Z12.10, Z12.11).**", "(Z12.9 to Z12.12).**")
RM = "PUBLIC/README.md"
rep(RM, "why the same proof stops there: Z12.9, Z12.10; one of the two steps replaced on paper: Z12.11)",
        "why the same proof stops there: Z12.9, Z12.10; on paper existence at b = 2ℓ is reduced to one open statement: Z12.11, Z12.12)")
RS = "PUBLIC/RESULTS.md"
rep(RS, "one step replaced on paper: `Z12/N8-LOW-TRANSFER.md`)", "one step replaced on paper: `Z12/N8-LOW-TRANSFER.md`; reduced on paper to one open statement: `Z12/N10-ASSEMBLY.md`)")
t = get(RS); new3 = re.sub(r"# Results in brief \(state of [^)]*\)", f"# Results in brief (state of {DAY} {ST} UTC)", t, count=1); assert new3 != t; files[RS] = new3

Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: Z12.12 recorded (ours; census and reading; refereed once, repaired; not compiled): at b = 2ℓ (ℓ ≢ 3 mod 5) existence reduces on paper to one open statement, the sparse comparison; nothing about existence proved).** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J); i = t.index("## 2026-12-26:")
files[J] = t[:i] + (f"## {DAY}: recorder round 149\n\n- **Recorder, {DAY} {ST} UTC (round 149):** Z12.12 recorded (N10: the assembly at b = 2ℓ; existence reduced on paper to the sparse comparison); pointers in Z12.11 (two), Z12.10, Z12.9; OPEN, DEAD-ENDS, README, RESULTS current; not pushed.\n\n") + t[i:]
PL = "PLAN-2026-12-23.md"
rep(PL, "## State (newest first)\n\n",
    "## State (newest first)\n\n"
    f"- **{ST} UTC, {DAY} (recorder round 149 done).** Z12.12 recorded; pointers Z12.11, Z12.10, Z12.9; OPEN (1(e), item 3, P13), DEAD-ENDS\n"
    "  §3b, README, RESULTS; COPY Z12.12 (two reports, n10, n10-ref by name); log `RECORDER-SCRATCH/clerk-2026-12-27a.md`; not pushed.\n\n", log=False)
for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r149_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG))
