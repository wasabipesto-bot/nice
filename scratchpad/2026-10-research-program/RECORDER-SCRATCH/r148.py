import sys, pathlib, json, re
R = pathlib.Path("/home/claude/projects/nice/scratchpad/2026-10-research-program")
ST = sys.argv[1]; DAY = "2026-12-26"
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
"## Z12.11 At b = 2ℓ (ℓ an odd prime, b ≥ 2^8192) the existence proof's low-to-high transfer, two of whose lemmas are false there (Z12.10), is replaced on paper by a weighted bound that is all the proof takes from it: |mixed ν g g − mixed ν g 1152| ≤ 10^(−10)·|A_b| against 0.035·|A_b| needed, under the package's own hypothesis on the high digits; the method of the contributed tail law TL.6, re-derived for tokens (ours; written; refereed once with every lemma re-derived and four exact identity tests; repaired; given Proposition TV and Lemma N6.3; NOT in Lean, nothing compiled; NOTHING about the existence of nice numbers at b = 2ℓ follows) (2026-12-26; repairs 22:59 UTC; `Z12/N8-LOW-TRANSFER.md`, files `Z12/n8/`; referee `Z12/N8-REFEREE.md`, files `Z12/n8-ref/`)\n"
"\n"
"- **Limits first** (the referee's section F). (i) On paper only: the replacement of `high_first` is not written in Lean, nothing\n"
"  compiled. (ii) At b = 2ℓ `exterior` still depends on `HighLaw g 1152 t` (supplied in the package by `high_law`, the high side:\n"
"  not examined at b = 2ℓ by anybody) and on `decouple_relative` with its family hypothesis (not examined). (iii) `block_step`\n"
"  itself (per ν, per step, b^(−3)) stays open at b = 2ℓ; it is not needed on the path of the existence theorem. (iv) The sparse\n"
"  bridge (Z12.9) is untouched. (v) Cited, not re-proved: Proposition TV (recorded, read twice: `W3/TL-2Q-PE-REFEREE.md` §3,\n"
"  `W3/TL-2Q-TV-READER.md`), whose hypotheses the referee checked in this use; Lemma N6.3 of Z12.9 (refereed once), used here at\n"
"  every depth from 974 to 1152 where the Lean proof uses the start estimate only at 1152. (vi) Read by nobody: `high_law` and\n"
"  `decouple_relative` at b = 2ℓ; the proofs of TV and N6.3 beyond their recorded verdicts; the bodies of the LowFourier chain.\n"
"  The referee did not read TL.6 (it re-derived the permutation bound independently). One author (who had been the referee of\n"
"  Z12.10), one referee who took no part before. The threshold 2^8192 is the package's; the proof uses it in three places and\n"
"  holds from about 2^8000 (the author's remark; the referee checked the part about N only).\n"
"- **The statement** (the referee's \"What the record may say\"): for b = 2ℓ, ℓ an odd prime, b ≥ 2^8192, the inventory ν of a target,\n"
"  every g with 1152 ≤ g and 8g ≤ b, under `HighLaw g 1152 t` (a hypothesis of `exterior` in the package) and the start estimate\n"
"  |normalized ν j − 1| ≤ 1/100 at 974 ≤ j ≤ 1152 (the package's `inventory_start` with N6.3 in place of `low_failures`):\n"
"  |mixed ν g g − mixed ν g 1152| ≤ 10^(−10)·|A_b|. Consequence, on paper: step h₁ of `independent_bound` holds at b = 2ℓ without\n"
"  `transfer`, `adjacent`, `block_step`, `block_mix` or the two false lemmas, and these have no other user in the dependency closure\n"
"  of the existence theorem (`inventory_low`, the only other user of `transfer`, is outside the closure: read off an earlier\n"
"  audit's table by the referee).\n"
"- **How** (the report's sections 3 and 4). The proof needs only a weighted drift with budget 0.035·|A_b| (its own arithmetic:\n"
"  0.035 + 0.055 + 0.01 = 0.1). Lemma N8.2 (projection to the classes mod 2^m·ℓ^k: the part of the test that is not constant on\n"
"  them is killed by the prime ℓ, through TV and an ℓ-adic root count; the rest is evaluated exactly as a sampling probability\n"
"  D_n), stated after the repair for every 1 ≤ n ≤ ⌊i/6⌋. Lemma N8.3 (one step costs κ_i·ρ_j with κ_i = 4^n·(3^n/n!)^(1/2), by the\n"
"  permutation bound and the orthogonality v₂(b^a − b^(a′)) = min(a, a′)). The number n of retained top digits grows with the\n"
"  depth (about d/6.4, at most ½·log₂ b), which is why the argument starts at depth 1152. The weighted induction (Theorem N8).\n"
"  Lemma N8.1 (parity forcing at every even base, b = 2^s included) is a remark only, in its repaired form.\n"
"- **Checks** (the referee's). Every lemma and the theorem re-derived [P]; the users of `transfer` by text search and the closure\n"
"  table [L]; TV's hypotheses in this use; sizes recomputed: Σ_(i>1152) κ_i = 1.011·10^(−12); the residue constant is 2 + o(1), the\n"
"  proof's 3 has room: the sums stay small up to a constant between 3.5 and 4 (at 4 the sum is already 0.19, above the 0.033\n"
"  needed); the capped range totals 2^(−1994.0) at N = 4096; four exact tests at small sizes (the sign identity; E|P_u|² = 1/n!;\n"
"  the both-even part equals D_(n−1); Lemma N8.2's exact part computed two ways at b = 6 and 10), no identity failed. Five\n"
"  defects, all repaired, none changing a result: N8.2 stated for n = n(i) only but used at (i − 1, n(i) − 1); the residue\n"
"  count's denominator F − 2n + 1, not F − n + 1; the capped-range size 2^(−1994.0), not ≤ 2^(−2000); the remark \"prime-power bases\n"
"  have no such effect\" false (deleted); an undefined \"exact missing statement\" replaced. The author's two programs\n"
"  (`Z12/n8/kappa.py`, `steps.py`); the referee's (`Z12/n8-ref/exact.py`, `sizes.py`).\n"
"- **Credit.** The method is TL.6's (contributed by Lumen: the projection to residue classes and the permutation bound); the\n"
"  adaptation to tokens, the depth-dependent n and the weighted form are the author's.\n"
"- **Slips.** None reported; the author notes one run stopped on its own assertion (a wrong index, fixed).\n"
"\n")
t = get(E); i = t.index("## Z12.10 "); files[E] = t[:i] + ENTRY + t[i:]
LOG.append({"file": E, "line": t[:i].count("\n") + 1, "old": "", "new": "entry Z12.11 at the top", "times": 1})
rep(E, "is neither proved nor refuted. (iv)", f"is neither proved nor refuted [{DAY}: the weighted form the proof needs is proved on paper, Z12.11; the per-step form\n  stays open]. (iv)")
rep(E, "R14 is a second obstruction]", "R14 is a second obstruction; the transfer replaced on paper by a weighted bound in Z12.11]")
t = get(E); a = t.index("## TL.6 "); z = t.index("- **Limits first.**", a)
files[E] = t[:z] + f"- [{DAY}: its method is reused for tokens at b = 2ℓ in Z12.11.] " + t[z:]
LOG.append({"file": E, "line": t[:z].count("\n") + 1, "old": "", "new": "TL.6 pointer", "times": 1})

PP = "PUBLIC/publish.py"
t = get(PP); a = t.index('("Z12/N7-CONSUMERS.md"'); e = t.index("\n", a) + 1
files[PP] = t[:e] + ('    # Z12.11 (the report, its referee\'s report, both working folders; not BRIEF-N8*.md)\n'
    '    ("Z12/N8-LOW-TRANSFER.md", "Z12/N8-LOW-TRANSFER.md"), ("Z12/N8-REFEREE.md", "Z12/N8-REFEREE.md"), ("Z12/n8", "Z12/n8"), ("Z12/n8-ref", "Z12/n8-ref"),\n') + t[e:]
rep(PP, '"Z12.9", "Z12.10", "F12S.23"', '"Z12.9", "Z12.10", "Z12.11", "F12S.23"', log=False)

OP = "PUBLIC/OPEN.md"
rep(OP, "is recorded as Z12.9 and Z12.10.", "is recorded as Z12.9, Z12.10 and Z12.11.")
t = get(OP); a = t.index("The same proof stops at\n   b = 2ℓ at exactly two places known so far"); z = t.index("4. **The middle digits**", a)
files[OP] = t[:a] + ("The same proof stops at\n"
    "   b = 2ℓ at its sparse bridge (Z12.9); its low-to-high transfer, where two lemmas are false (Z12.10), is replaced on paper by a\n"
    "   weighted bound (Z12.11); seven further steps are restated with the prime ℓ alone, on paper (Z12.10); nothing about existence\n"
    "   follows. Targets, in order: (a) **the sparse comparison at b = 2ℓ**, now the one step with no argument on paper, by an\n"
    "   argument that tolerates clustered off-diagonal pairs (θ, θ + c/2^f) or treats the frequencies near r/q with 2^(a+1) ∣ q as\n"
    "   minor arcs (a decay bound for the digit word's Fourier coefficient there); (b) **the high side at b = 2ℓ**: whether the\n"
    "   package's high-digit law (`HighLaw`, supplied by `high_law`) and `decouple_relative` hold there, which nobody has examined;\n"
    "   (c) a compiled version of the paper steps (Z12.10, Z12.11), and the parts read by nobody (the outside paper's §15 beyond line\n"
    "   1380, `Window.retained`, `SceneAG.lower/.upper/.cross`); the per-step form of the transfer stays open and is not needed;\n"
    "   (d) bases all of whose prime-power components exceed e^(3·10^9), which the obstruction does not touch and nothing else has\n"
    "   examined.\n") + t[z:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": "item 3", "new": "rewritten", "times": 1})
rep(OP, "(the same proof stops at its sparse bridge and at its low-to-high transfer at every even base that is not a power of 2: those\n  steps need new arguments, Z12.9, Z12.10;",
        "(the same proof stops at its sparse bridge at every even base that is not a power of 2: that step needs a new argument, Z12.9;\n  its low-to-high transfer is replaced on paper, Z12.10, Z12.11;")
t = get(OP); new2 = re.sub(r"Updated 2026-12-\d\d \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t, count=1); assert new2 != t; files[OP] = new2

DE = "PUBLIC/DEAD-ENDS.md"
rep(DE, "  The low-to-high transfer stops too: its two uniform lemmas (`low_pair_bound`, `low_grid_mixing`) are false at b = 2ℓ in the\n"
        "  whole range the step needs (one explicit wave), so that step also needs a new argument; its conclusion is open (Z12.10).\n"
        "  `Z12/N6-NOT-PRIME-POWERS.md`, `Z12/N6-REFEREE.md`, `Z12/N7-CONSUMERS.md`, `Z12/N7-REFEREE.md`.\n",
        "  The low-to-high transfer's two uniform lemmas (`low_pair_bound`, `low_grid_mixing`) are false at b = 2ℓ in the whole range the\n"
        "  step needs (one explicit wave, Z12.10), so the proof's route through them is closed; the step they serve is replaced on paper\n"
        "  by a weighted bound (Z12.11), and the per-step statement stays open. The dead end that remains is the sparse bridge, and\n"
        "  generalising in place. `Z12/N6-NOT-PRIME-POWERS.md`, `Z12/N6-REFEREE.md`, `Z12/N7-CONSUMERS.md`, `Z12/N7-REFEREE.md`,\n"
        "  `Z12/N8-LOW-TRANSFER.md`, `Z12/N8-REFEREE.md`.\n")
rep(DE, "- [P] **Generalising the Lean existence proof in place to b = 2ℓ (Z12.9, Z12.10).**", "- [P] **Generalising the Lean existence proof in place to b = 2ℓ (Z12.9, Z12.10, Z12.11).**")

RM = "PUBLIC/README.md"
rep(RM, "why the same proof stops there: Z12.9, Z12.10)", "why the same proof stops there: Z12.9, Z12.10; one of the two steps replaced on paper: Z12.11)")
RS = "PUBLIC/RESULTS.md"
rep(RS, "`Z12/N6-NOT-PRIME-POWERS.md`, `Z12/N7-CONSUMERS.md`)", "`Z12/N6-NOT-PRIME-POWERS.md`, `Z12/N7-CONSUMERS.md`; one step replaced on paper: `Z12/N8-LOW-TRANSFER.md`)")
t = get(RS); new3 = re.sub(r"# Results in brief \(state of [^)]*\)", f"# Results in brief (state of {DAY} {ST} UTC)", t, count=1); assert new3 != t; files[RS] = new3

Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: Z12.11 recorded (ours; written; refereed once, repaired; not in Lean): at b = 2ℓ the low-to-high transfer is replaced on paper by a weighted bound (TL.6's method); the sparse bridge and the high side remain; nothing about existence at b = 2ℓ).** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J); i = t.index("## 2026-12-26:"); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 148):** Z12.11 recorded (N8: the low transfer at b = 2ℓ replaced on paper by a weighted bound); pointers in Z12.10, Z12.9, TL.6; OPEN, DEAD-ENDS, README, RESULTS current; not pushed.\n\n") + t[j+1:]
PL = "PLAN-2026-12-23.md"
rep(PL, "## State (newest first)\n\n",
    "## State (newest first)\n\n"
    f"- **{ST} UTC, {DAY} (recorder round 148 done).** Z12.11 recorded; pointers Z12.10, Z12.9, TL.6; OPEN (1(e), item 3, P13), DEAD-ENDS\n"
    "  §3b, README, RESULTS; COPY Z12.11 four entries; log `RECORDER-SCRATCH/clerk-2026-12-26m.md`; not pushed.\n\n", log=False)
for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r148_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG))
