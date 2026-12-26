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
LN = "not in Lean (the Lean file holds identities and small auxiliary lemmas; compiled here unmodified, exit 0, no warnings, the three standard axioms)"
ENTRY = (
f"## EX.21 The joint law of a cube word ending at 2L, a square word around L and the low digits of n is within N^(−η) of uniform in total variation, for widths with a + c + z + κ < min(2/3, 1 − c, (6 − 4a)/7); the cube word alone for any a < 6/11; H1's conclusion when the flat positions lie inside the cube word (contributed by Lumen; pull request 184, issue 183; written; read twice here; {LN}; asymptotic, nothing at any computable base) (2026-12-26; `contrib/lumen/dual-band/`; checks `contrib-checks/pr184/CHECK-A.md`, `CHECK-B.md`; assignment `contrib-checks/ASSIGNMENTS-2026-12-26f.md`; Lean compile `contrib-checks/compile-2026-12-26f/REPORT.md`)\n"
"\n"
"- **Limits first.** No η, no threshold, nothing at a computable base (the contributor's own small-base total variations are 0.78,\n"
"  0.08, 0.15 at b = 12, 20, 22). The cube word must END at 2L: a word ending lower multiplies the real frequencies by a power of\n"
"  b, so width alone gives no other location. No factor outside the three words. Not full (O2), not H1, not Lemma Q in full;\n"
"  no improvement of the cubic Weyl exponent at reduced denominators (EX.11 untouched); nothing on existence or conjecture 4.\n"
"  Unconditional except for one cited elementary fact, the root measure of a class (EX.18's §1, covered by its readings)\n"
"  (referee A's wording; referee B calls it unconditional).\n"
"- **The statement** (both referees, PROVED AS STATED; the H1 consequence only in its localised form): for fixed a, c, z, κ ≥ 0 with\n"
"  V = a + c + z + κ < min(2/3, 1 − c, (6 − 4a)/7) there is η > 0 such that for every sufficiently large admissible b, on every\n"
"  class of I_b mod b − 1 and on A_b, the joint law of the ⌊aL⌋ cube digits at [2L − ⌊aL⌋, 2L), the square digits at\n"
"  [L − ⌊cL⌋, L + ⌊zL⌋) and the ⌊κL⌋ low digits of n is within N^(−η) of the uniform product law in total variation. Corollary:\n"
"  the cube word alone for any fixed a < 6/11. Consequence, LOCALISED: with single-digit factors of mean at most (log b)^(−1/4)\n"
"  at τL positions inside the cube word and any bounded joint function of the other positions of the three words, the average\n"
"  is below e^(−Kb) eventually for every fixed K.\n"
"- **Standing.** Both referees re-derived (2), (3), the transformation (5), (6) and (4) from classical statements (the\n"
"  second-derivative estimate, the transformation to the dual sum, two differencings with the fourth derivative: the exponent\n"
"  pair (2/7, 4/7)); nothing is claimed beyond them. Every N^(o(1)) loss depends on b alone.\n"
"- **Checks.** Referee A: line by line, every endpoint and truncation error of §3 written out, the §5 ledger and the three terms\n"
"  of the minimum and 6/11 derived. Referee B, its content and possible failures written before the proof: 23,076 sums at N from\n"
"  10^5 to 10^7 (phases exact, sums in double precision), no violation of (2), (3), (4), (6); the transformation's residual at\n"
"  most 0.75·√(bN/v); mutants caught (j·t dropped, the Fresnel constant conjugated, the hypothesis of (5) dropped, a non-positive\n"
"  exponent, N^0.45, each secondary term dropped); NOT caught, as predicted: the exponent 2/7 replaced by 1/7, and the hypothesis\n"
"  |r| ≤ |v|/b² dropped for (4). At these sizes the sums are near square-root size, so the data cannot tell the claimed bound\n"
"  from a stronger one; the verdicts rest on the derivations. B's eight raw per-sum outputs (`contrib-checks/pr184/B/out_m2_b10.csv`\n"
"  to `out_m5_b30.csv`, 2.6 MB) are not published: `contrib-checks/pr184/B/sums.c` regenerates them and\n"
"  `contrib-checks/pr184/B/summary.txt` holds the figures.\n"
"- **Slips.** Of the text, constants only: referee A lists four, referee B three (among them a derivative bound and an interval\n"
"  end stated loosely, the class intervals' placement said only later, and two terms of the exponent calculation missing from\n"
"  `Dual.lean`, trivially true). The kill rules of issue 183: all met (A's list). `Dual.lean`: a ring identity, a rational identity,\n"
"  four derivative formulas, linear arithmetic on exponents. Referees: A wrote its first note after reading the proof and put\n"
"  one `sleep 1` in a launch command; B looked at its run three times before it was due.\n"
"\n"
f"## EX.20 A matched-digit lemma for cubes: a fixed fraction f of free cube digits in the band [L + δL, 2L), with an arbitrary joint test and an exterior weight (contributed by Lumen; pull request 182, issue 181; written; read twice here; {LN}; conditional on elementary tools of EX.18; asymptotic, nothing at any computable base) (2026-12-26; `contrib/lumen/matched-digits/`; checks `contrib-checks/pr182/CHECK-A.md`, `CHECK-B.md`; assignment `contrib-checks/ASSIGNMENTS-2026-12-26f.md`; Lean compile `contrib-checks/compile-2026-12-26f/REPORT.md`)\n"
"\n"
"- **Limits first.** No η, no threshold, empty at every computable base (g, ⌊κL⌋ and τL are at most 2 there). Free factors only\n"
"  on cube digits in the band [L + δL, 2L), a fraction f below δ (exactly κ + f < σ ≤ δ), none on n², none outside the band.\n"
"  Conditional on elementary tools of EX.18's §§1 to 3: EX.19's seven tools without EX.18's (3) (the root measure of a class;\n"
"  the Weyl calculation and its Fejér majorant, here at the NEW modulus N·b^a, re-derived by both referees; the Fejér facts; the\n"
"  digit Fourier estimate; carries and Fourier centres; (9); the linear conclusion of (11)); not on EX.18's theorem, its\n"
"  four-corner count or its §4, nor on EX.19's theorem. Part of (O2); not full (O2), not Lemma Q with free factors in general,\n"
"  not H1; nothing on existence or conjecture 4.\n"
"- **The statement** (both referees, PROVED AS STATED): for fixed 0 < δ < 1, f ≥ 0, κ ≥ 0, κ + f < σ ≤ δ, τ > 0 there is η > 0 such\n"
"  that for every sufficiently large admissible b, every class of I_b mod b − 1 and A_b, every set J of at most fL indices in the\n"
"  band [⌈δL⌉, L) (cube positions L + j), all integers c_j with at least τL units mod b outside J, every |B| ≤ 1 of the exterior\n"
"  data E(n) = (n mod b^⌊κL⌋, ⌊n/N^σ⌋, ⌊n²/N^(1+σ)⌋, ⌊n³/N^(2+σ)⌋) and the cube digits at L + J, and every real cubic P, the\n"
"  average of B·e(P(n) + (1/b)·Σ c_j d_(L+j)(n³)²) is at most N^(−η).\n"
"- **New against EX.19.** The number of free positions is a fraction f fixed BEFORE η (EX.19: at most ηL/2, η undetermined), and B\n"
"  is an arbitrary joint function (a lookup table) of the free word and the exterior data, not a product of single-digit factors.\n"
"- **Checks.** Both referees: no gap, no counterexample. Referee A: every exponent recomputed (its table); 469,291 exact checks;\n"
"  four of five mutants failed as required, the fifth (a bound without the factor b) too weak to fail at the sizes tested.\n"
"  Referee B, the statement's content written before the proof was opened: ten test families, about 5.8 million cases, 0\n"
"  failures, 18 of 18 mutants caught, two families (T4, T6) in floating point. The decisive points: b^g paid once and every later\n"
"  loss relative to π = (2/b)^g; the second translation's relative error; one frequency function fixed before the shifts; the\n"
"  zero frequency at (2/b)^(τL), even bases included. Every N^(o(1)) loss depends on b alone. The kill rules of issue 181: met\n"
"  except, in form, \"entropy in both varying blocks\" (the method replaces the blocks by the shift average; nothing needs it).\n"
"  Not checked: EX.18's (9) and (11) at asymptotic sizes (read; re-derived by the earlier readings of 176 and 178); anything\n"
"  asymptotic by data. Referee A did not compare with EX.6's weight budget (one read-only call declined to it); referee B did\n"
"  (EX.6's conditions are sufficient conditions, not limits). `Match.lean`: a carry-equation fact, three ring identities, the\n"
"  gcd-sum inequality; nothing tied to digits or the theorem.\n"
"- **Slips.** Of the text, none changing a step: referee A lists four (constant factors in an exclusion radius, a two-sided use of\n"
"  an estimate, a loose size bound, a parameter example that fits only with the floors as written), referee B five (a slope\n"
"  range stated loosely, a hit-density sentence too weak alone, a negligible extra term, EX.18's (2) cited outside its stated\n"
"  moduli, the exact form f < σ ≤ δ). Referee B did not note the run's due time before its one look.\n"
"\n")
t = get(E); i = t.index("## Z12.7 "); files[E] = t[:i] + ENTRY + t[i:]
LOG.append({"file": E, "line": t[:i].count("\n") + 1, "old": "", "new": "entries EX.21, EX.20 at the top", "times": 1})
rep(E, "- **Limits first.** Conditional on seven elementary tools of EX.18's §§1 to 3",
       f"- [{DAY}: a fraction of free positions fixed before η, with a joint test, in EX.20.] **Limits first.** Conditional on seven elementary tools of EX.18's §§1 to 3")
rep(E, "(O2) stays, now with a first step (EX.19)", f"(O2) stays, now with a first step (EX.19) [{DAY}: and further steps EX.20, EX.21]")

PP = "PUBLIC/publish.py"
rep(PP, '    # batch 2026-12-26f (pull requests 182, 184): excluded until both reports of each are in\n'
        '    "contrib-checks/pr182", "contrib-checks/pr184", "contrib-checks/compile-2026-12-26f", "contrib-checks/ASSIGNMENTS-2026-12-26f.md",\n',
        '    # EX.21: referee B\'s raw per-sum outputs of pull request 184 (2.6 MB; B/sums.c regenerates them, B/summary.txt holds the figures)\n'
        '    "contrib-checks/pr184/B/out_m2_b10.csv", "contrib-checks/pr184/B/out_m2_b30.csv", "contrib-checks/pr184/B/out_m3_b10.csv", "contrib-checks/pr184/B/out_m3_b30.csv",\n'
        '    "contrib-checks/pr184/B/out_m4_b10.csv", "contrib-checks/pr184/B/out_m4_b30.csv", "contrib-checks/pr184/B/out_m5_b10.csv", "contrib-checks/pr184/B/out_m5_b30.csv",\n', log=False)
rep(PP, '"C4.27", "Z12.7", "F12S.23"', '"C4.27", "Z12.7", "EX.20", "EX.21", "F12S.23"', log=False)
LOG.append({"file": PP, "line": 0, "old": "", "new": "batch f exclusion removed; eight CSVs excluded; IDs EX.20, EX.21", "times": 1})

OP = "PUBLIC/OPEN.md"
rep(OP, "Pull requests 46 to 180 are\n  checked and recorded; every\n  claim up to issue 179 was delivered and is closed,",
        "Pull requests 46 to 184 are\n  checked and recorded; every\n  claim up to issue 183 was delivered and is closed,")
rep(OP, "  at any computable base (`contrib/lumen/twisted-slopes/`; `EXPERIMENTS.md` EX.19).\n",
        "  at any computable base (`contrib/lumen/twisted-slopes/`; `EXPERIMENTS.md` EX.19).\n"
        "- **A fixed fraction of free cube digits with a joint test** (contributed by Lumen, pull request 182, read twice here:\n"
        "  `contrib-checks/pr182/`): free cube digits at a fraction f < δ of the band [L + δL, 2L), an arbitrary joint test and an\n"
        "  exterior weight; conditional on elementary tools of EX.18; a part of (O2), nothing at any computable base\n"
        "  (`contrib/lumen/matched-digits/`; `EXPERIMENTS.md` EX.20).\n"
        "- **The cube word ending at 2L is uniform in total variation** (contributed by Lumen, pull request 184, read twice here:\n"
        "  `contrib-checks/pr184/`): jointly with a square word around L and the low digits of n, for any cube width a < 6/11 alone;\n"
        "  H1's conclusion only when the flat positions lie in that word; nothing at any computable base (`contrib/lumen/dual-band/`;\n"
        "  `EXPERIMENTS.md` EX.21).\n")
rep(OP, "the target is (O2) in full (arbitrary factors at Θ(L) band positions; a first step with at most ηL/2 free\n   positions, EX.19), then H1.",
        "the target is (O2) in full (arbitrary factors at Θ(L) band positions), then H1. First steps toward (O2): at\n"
        "   most ηL/2 free positions (EX.19); a fixed fraction f < δ of free cube digits in the band [L + δL, 2L) with an arbitrary joint\n"
        "   test (EX.20); the cube word ending at 2L, of width a < 6/11, uniform in total variation (EX.21); all contributed.")
rep(OP, "version with arbitrary single-digit factors at at most ηL/2 further positions, η undetermined. *(EX.6; ours; written,",
        "version with arbitrary single-digit factors at at most ηL/2 further positions, η undetermined. *(EX.20; contributed; written,\n"
        "    read twice; conditional as EX.19):* a fixed fraction f < δ of free cube digits in the band [L + δL, 2L), with an arbitrary\n"
        "    joint test of the free word and an exterior weight. *(EX.21; contributed; written, read twice):* total variation N^(−η) for\n"
        "    the cube word at [2L − aL, 2L), a < 6/11, jointly with a square word around L and the low digits of n; H1's conclusion when\n"
        "    the flat positions lie inside that word. *(EX.6; ours; written,")
rep(OP, "  - *Open, exactly:* (O2) arbitrary factors at Θ(L) band positions, or at a positive proportion of all positions fixed in\n"
        "    advance (a first step: at most ηL/2 free positions with an undetermined η, EX.19, contributed); H1 itself; explicit η and\n"
        "    thresholds for EX.18 and EX.19; either of them in Lean.",
        "  - *Open, exactly:* (O2) is open. What is still missing after EX.19, EX.20 and EX.21: free factors on the digits of n²; free\n"
        "    positions below δL, or more than a fraction δ of them in the band; a wide cube word that does not end at 2L; and factors at\n"
        "    all other positions at once (H1 itself). Also: explicit η and thresholds for EX.18 to EX.21; any of them in Lean.")
t = get(OP); new2 = re.sub(r"Updated 2026-12-\d\d \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t, count=1); assert new2 != t; files[OP] = new2

Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: EX.20 (pull request 182) and EX.21 (pull request 184) recorded (contributed by Lumen; written; read twice each; not in Lean; asymptotic): a fixed fraction of free cube digits with a joint test (conditional on EX.18's tools), and the cube word ending at 2L uniform in total variation; parts of (O2), not H1).** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J); i = t.index("## 2026-12-26:"); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 144):** EX.20 (182) and EX.21 (184) recorded; pointers in EX.19, EX.18; OPEN current; batch f published, 184-B's raw CSVs excluded; not pushed.\n\n") + t[j+1:]
PL = "PLAN-2026-12-23.md"
rep(PL, "## State (newest first)\n\n",
    "## State (newest first)\n\n"
    f"- **{ST} UTC, {DAY} (recorder round 144 done).** EX.20, EX.21 recorded; pointers in EX.19, EX.18; OPEN (1(e), two contributed\n"
    "  lines, item 4, P13); batch f exclusion removed, eight CSVs excluded; log `RECORDER-SCRATCH/clerk-2026-12-26i.md`; not pushed.\n\n", log=False)
for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r144_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG))
