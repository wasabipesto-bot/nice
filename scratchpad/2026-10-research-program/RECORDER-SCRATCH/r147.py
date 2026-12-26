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
"## Z12.10 At b = 2ℓ the Lean existence proof (Z12.2, Z12.7, Z12.8) stops at a second place besides the sparse bridge (Z12.9): in the low-to-high transfer two of its lemmas are false (one explicit wave), and the conclusion of that step is open; the seven other statements that Z12.9 found false at b = 2ℓ are replaced by statements about the prime ℓ alone that serve their consumers (ours; an assessment with proofs on paper and readings of the Lean text; refereed once and repaired; NOTHING about the existence of nice numbers at b = 2ℓ is proved or excluded; no Lean, nothing compiled) (2026-12-26; author 22:05–22:13 UTC, repairs 22:32 UTC; referee 22:18–22:26 UTC; `Z12/N7-CONSUMERS.md`, files `Z12/n7/`; referee `Z12/N7-REFEREE.md`, files `Z12/n7-ref/`)\n"
"\n"
"- **Limits first.** Nothing about existence at b = 2ℓ. Every \"survives\" is a replaced step proved on paper [P] plus the consumer\n"
"  read as text [L]: a restated consumer is not a compiled consumer. R16 only for ℓ > 2^(701/29) (about 1.9·10^7); R22 only as\n"
"  the Lean step (the outside paper's text beyond its line 1380 was read by nobody). Read by nobody (the referee's list): the\n"
"  paper's §15 beyond l. 1380; `Window.retained` and `Blocks.dyadic_average`'s use of `Dyadic`; `SceneAG.lower/.upper/.cross`;\n"
"  whether TL.6 covers `normalized ν`; the bodies of `cell_*`, `moment`, `combine`; how the caller of `ScaleAC.box` would choose\n"
"  W at b = 2ℓ. Closure membership is read from an earlier audit's tables. The exact data are tiny sizes (b = 6, 10, 14; k ≤ 2),\n"
"  one test family, not the signed tests of the step itself. One author, one referee.\n"
"- **The low transfer (row R14).** (i) Proposition N7.0 (proved by the author, proved and computed again by the referee): the\n"
"  modes p = (ℓ^(k+1)w₁, ℓ^(k+1)w), w odd, are not killed and at w₁ = 0 have N_p/B = 2^(−⌈(k+1)/2⌉), so one saving X valid for every\n"
"  non-killed mode has X ≤ 2^(⌈(k+1)/2⌉+1), while the step needs 111·20^(4d)·b⁶ ≤ X = b^u (k + 1 = 16u, d ≥ 96u). (ii) The referee's\n"
"  single wave (re-checked by the author against the sources): at b = 2ℓ the lemmas `low_pair_bound` and `low_grid_mixing`, in\n"
"  the form the proof uses (one saving; arbitrary bounded weights; arbitrary fibre-centred test), are FALSE once\n"
"  X > 111·2^(k+2), which covers the whole range the step needs. (iii) The conclusion of the step, the port's `Low.block_step`\n"
"  with b = 2ℓ in place of b = p^A (b = 2ℓ, ℓ an odd prime, s ≥ 8192, 2^s ≤ b; every ν : Fin b → ℕ with D ν ≤ 4 and room\n"
"  b + 4(r + k + 1) ≤ 2·size ν; 12 ≤ u, 80u ≤ r, r + 16u ≤ 192u, k + 1 = 16u: |normalized ν (r+k+1) − normalized ν (r+k)| ≤ b^(−3)),\n"
"  is neither proved nor refuted. (iv) A lead, not a result: in the referee's exact data the actual centred test carries about\n"
"  0.06/ℓ^(2k) of its energy on those modes, and the quantity the step needs tracks b^(−(k+1)/2) as at the prime-power control;\n"
"  weights that are functions of the low word cancel the wave for x of small 2-adic valuation (proved for that case only). So\n"
"  a bound specific to the tests, or to weights of that kind, is not excluded.\n"
"- **The seven rows that survive** (the report's table): R18, R19 (Lemma N7.1: W ∤ a′m by the ℓ-adic valuation, under the bounds\n"
"  c ≤ R^17, J ≤ R^5, which must be carried into three consumers, the referee's point; the consumer needs only the\n"
"  non-divisibility and sizes); R15b, R21 (Lemma N7.2; `bandAI` the only band constructor on the path, confirmed by the referee);\n"
"  R17 (Lemmas N7.3, N7.4; the constant C ≤ 7 derived by the referee from `Selection.pool`; `small_rate` holds with a wide\n"
"  margin); R16, R22 (N6.6 of Z12.9, with its restriction on ℓ).\n"
"- **Counts.** Of the eight rows examined: seven survive at the level stated, one (R14) is open with two of its lemmas false.\n"
"  With Z12.9: two obstructions at b = 2ℓ known so far, the sparse bridge and the low transfer.\n"
"- **Checks.** The referee's six verdicts: R14 and Proposition N7.0 confirmed after the repair given (the lemmas false, the step\n"
"  open), the other claims confirmed at the level \"replaced step proved on paper plus consumer read\"; its two programs\n"
"  (`Z12/n7-ref/energy.py`, `n70.py` and their outputs); the author's `Z12/n7/parity.py` (decay at tiny sizes, nothing at the\n"
"  needed precision: both agree). All eight of the referee's points were accepted by the author, none disputed.\n"
"- **Slips.** None reported by either.\n"
"\n")
t = get(E); i = t.index("## Z12.9 "); files[E] = t[:i] + ENTRY + t[i:]
LOG.append({"file": E, "line": t[:i].count("\n") + 1, "old": "", "new": "entry Z12.10 at the top", "times": 1})
rep(E, "The consumers of the scale rows (R15b to R21), of R14 and\n  of R22 were not read:",
       f"The consumers of the scale rows (R15b to R21), of R14 and\n  of R22 were not read [{DAY}: read in Z12.10: seven survive with ℓ alone, R14 is a second obstruction]:")

PP = "PUBLIC/publish.py"
t = get(PP); a = t.index('("Z12/N6-NOT-PRIME-POWERS.md"'); e = t.index("\n", a) + 1
files[PP] = t[:e] + ('    # Z12.10 (the assessment, its referee\'s report, both working folders; not BRIEF-N7*.md, not BRIEF-N8.md)\n'
    '    ("Z12/N7-CONSUMERS.md", "Z12/N7-CONSUMERS.md"), ("Z12/N7-REFEREE.md", "Z12/N7-REFEREE.md"), ("Z12/n7", "Z12/n7"), ("Z12/n7-ref", "Z12/n7-ref"),\n') + t[e:]
rep(PP, '"C4.28", "Z12.9", "F12S.23"', '"C4.28", "Z12.9", "Z12.10", "F12S.23"', log=False)
LOG.append({"file": PP, "line": 0, "old": "", "new": "COPY Z12.10 four entries; ID Z12.10", "times": 1})

OP = "PUBLIC/OPEN.md"
rep(OP, "why the same proof stops at bases that are not prime powers is recorded as Z12.9.",
        "why the same proof stops at bases that are not prime powers is recorded as Z12.9 and Z12.10.")
rep(OP, "The same proof does not extend as it\n"
        "   stands: at every even base that is not a power of 2 its sparse bridge needs a new argument, not a restated lemma (Z12.9;\n"
        "   nothing about existence follows). First targets, in order: (a) **the sparse comparison at b = 2ℓ** by an argument that tolerates clustered\n"
        "   off-diagonal pairs (θ, θ + c/2^f) or treats the frequencies near r/q with 2^(a+1) ∣ q as minor arcs (a decay bound for the\n"
        "   digit word's Fourier coefficient there); (b) whether the low-to-high transfer survives the modes that keep only the 2-adic\n"
        "   saving (row R14; TL.6 does this for the low tail law alone); (c) whether the middle and upper estimates can run with scales\n"
        "   that are powers of ℓ alone or of b with size slack (rows R15b to R22); (d) bases all of whose prime-power components exceed\n"
        "   e^(3·10^9), which the obstruction does not touch and nothing else has examined.",
        "The same proof stops at\n"
        "   b = 2ℓ at exactly two places known so far (Z12.9, Z12.10; nothing about existence follows). Targets, in order: (a) **the\n"
        "   sparse comparison at b = 2ℓ** by an argument that tolerates clustered off-diagonal pairs (θ, θ + c/2^f) or treats the\n"
        "   frequencies near r/q with 2^(a+1) ∣ q as minor arcs (a decay bound for the digit word's Fourier coefficient there);\n"
        "   (b) **the low-to-high transfer at b = 2ℓ**: prove the conclusion of that step for the actual signed tests (the exact\n"
        "   statement is in Z12.10), where the two uniform lemmas are false; leads: a bound for the tests' own energy on the modes that\n"
        "   keep only the 2-adic saving (exact data at tiny sizes point that way), the conditioning of TL.6 (which does this for the\n"
        "   plain low tail law); (c) the middle and upper estimates: seven steps restated with the prime ℓ alone, proved on paper and\n"
        "   read against the Lean text (Z12.10); open: a compiled version, and the parts read by nobody (the outside paper's §15 beyond\n"
        "   line 1380, `Window.retained`, `SceneAG.lower/.upper/.cross`); (d) bases all of whose prime-power components exceed\n"
        "   e^(3·10^9), which the obstruction does not touch and nothing else has examined.")
rep(OP, "(the same proof stops at its sparse bridge at every even base that is not a power of 2: that step needs a new argument, Z12.9;",
        "(the same proof stops at its sparse bridge and at its low-to-high transfer at every even base that is not a power of 2: those\n  steps need new arguments, Z12.9, Z12.10;")
t = get(OP); new2 = re.sub(r"Updated 2026-12-\d\d \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t, count=1); assert new2 != t; files[OP] = new2

DE = "PUBLIC/DEAD-ENDS.md"
rep(DE, "- [P] **Generalising the Lean existence proof in place to b = 2ℓ (Z12.9).**", "- [P] **Generalising the Lean existence proof in place to b = 2ℓ (Z12.9, Z12.10).**")
rep(DE, "  `Z12/N6-NOT-PRIME-POWERS.md`, `Z12/N6-REFEREE.md`.\n",
        "  The low-to-high transfer stops too: its two uniform lemmas (`low_pair_bound`, `low_grid_mixing`) are false at b = 2ℓ in the\n"
        "  whole range the step needs (one explicit wave), so that step also needs a new argument; its conclusion is open (Z12.10).\n"
        "  `Z12/N6-NOT-PRIME-POWERS.md`, `Z12/N6-REFEREE.md`, `Z12/N7-CONSUMERS.md`, `Z12/N7-REFEREE.md`.\n")

RM = "PUBLIC/README.md"
rep(RM, "why the same proof stops there: Z12.9)", "why the same proof stops there: Z12.9, Z12.10)")
RS = "PUBLIC/RESULTS.md"
rep(RS, "(why the same proof stops there: `Z12/N6-NOT-PRIME-POWERS.md`)", "(why the same proof stops there: `Z12/N6-NOT-PRIME-POWERS.md`, `Z12/N7-CONSUMERS.md`)")
t = get(RS); new3 = re.sub(r"# Results in brief \(state of [^)]*\)", f"# Results in brief (state of {DAY} {ST} UTC)", t, count=1); assert new3 != t; files[RS] = new3

Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: Z12.10 recorded (ours; assessment with proofs on paper; refereed once, repaired; no Lean): at b = 2ℓ the low transfer's two uniform lemmas are false and the step is open (a second obstruction besides Z12.9); seven other one-prime steps survive with ℓ alone; nothing about existence at b = 2ℓ).** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J); i = t.index("## 2026-12-26:"); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 147):** Z12.10 recorded (N7: a second obstruction at b = 2ℓ, the low transfer; seven steps survive with ℓ alone); pointer in Z12.9; OPEN, DEAD-ENDS, README, RESULTS current; not pushed.\n\n") + t[j+1:]
PL = "PLAN-2026-12-23.md"
rep(PL, "## State (newest first)\n\n",
    "## State (newest first)\n\n"
    f"- **{ST} UTC, {DAY} (recorder round 147 done).** Z12.10 recorded; pointer in Z12.9; OPEN (1(e), item 3, P13), DEAD-ENDS §3b, README,\n"
    "  RESULTS; COPY Z12.10 four entries; log `RECORDER-SCRATCH/clerk-2026-12-26l.md`; not pushed.\n\n", log=False)
for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r147_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG))
