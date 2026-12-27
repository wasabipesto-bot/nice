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
t = get(E); lines = t.split("\n")
def ptr(idx_prefix, anchor, text):
    for k, l in enumerate(lines):
        if l.startswith(idx_prefix):
            assert l.count(anchor) >= 1, idx_prefix
            j = l.index(anchor); lines[k] = l[:j] + " " + text + l[j:]; return
    raise AssertionError(idx_prefix)
ptr("## Z12.15 ", " (ours;", f"[{DAY}: now a theorem in Lean, with its census and the gap G1 settled by machine, Z12.19]")
ptr("## Z12.16 ", " (contributed by Lumen;", f"[{DAY}: now a theorem in Lean, Z12.19]")
ptr("## Z12.17 ", " (contributed by Lumen;", f"[{DAY}: now a theorem in Lean in the forms of Z12.20]")
ptr("## Z12.18 ", " (contributed by Lumen;", f"[{DAY}: now a theorem in Lean in the forms of Z12.20; its conditions discharged by the build]")
files[E] = "\n".join(lines)
LOG.append({"file": E, "line": 0, "old": "", "new": "pointers Z12.15-Z12.18", "times": 4})

Z20 = (
"## Z12.20 Conjecture 1 beyond prime powers, in Lean: every large admissible base all of whose whole prime-power components are at least a constant K has a nice number, and every positive multiple of a fixed M does (ours, on contributed Lean; a theorem in Lean, audited once by an agent of this program that took no part in the work, accepted with reservations; proofs read by nobody; K, B and M not explicit; not covered: every base with a whole component below K, b = 2ℓ included; the sources are not published) (2026-12-27; audit 19:09–20:48 UTC; `Z12/AUDIT-FAM.md`, evidence `Z12/audit-fam/`)\n"
"\n"
"- **Limits first** (the audit's reservations and ours). A theorem in Lean, audited once; the proofs were read by nobody (checked\n"
"  by machine only). K, B and M are not numbers: `cutoff` argues by contradiction and no witness can be read off\n"
"  (M = 20·(N+1)·(K!)^K in terms of them); the paper estimate K ≥ e^(8·10⁹) of Z12.18 is NOT compiled and not claimed.\n"
"  Existence only. Not covered: every base with a whole component below K (b = 2ℓ, every b with v₂(b) = 1 unless K ≤ 2, a\n"
"  small prime to a small power), b ≡ 3 (mod 4), b ≡ 1 (mod 5), b < B; every multiple of M is ≡ 0 mod 20. The sources are\n"
"  not published, so nobody outside can rebuild it today.\n"
"- **Statements, as Lean prints them** (audit, \"Increment\", item 3): `every_large_base_const : ∃ K B, ∀ (b : ℕ), B ≤ b →\n"
"  b % 4 ≠ 3 → b % 5 ≠ 1 → (∀ t ∈ b.primeFactors, K ≤ t ^ b.factorization t) → ∃ n, Nice b n`; `many_nice_const` (the same, the\n"
"  count); `nice_multiples : ∃ M, 0 < M ∧ ∀ (b : ℕ), 0 < b → M ∣ b → ∃ n, Nice b n`; `every_large_base_comp40`,\n"
"  `many_nice_comp40` (hypothesis `b ≤ (t ^ b.factorization t) ^ 40`, ∃ B only: the range of Z12.17; they contain the\n"
"  tenth-root forms of Z12.19).\n"
"- **In words.** There are constants K and B such that every base b ≥ B with b ≢ 3 (mod 4), b ≢ 1 (mod 5), all of whose whole\n"
"  prime-power components are at least K, has a nice number (and at least 11/25 of the main term's count); there is an M > 0\n"
"  every positive multiple of which has a nice number. That the bases with a nice number have positive lower density (at least\n"
"  1/M) follows in words and is not a compiled statement.\n"
"- **How.** The contributed argument of Z12.18 as two wirings into the build of Z12.19: the clearing at components of constant\n"
"  size (the contributed `Clearing`, `Family`: `cutoff`, `progression`), and the transfer by the contributed weighted sum\n"
"  (`weighted`) fed by the proof's own per-step bound at a rate that depends on the depth (every component at least 2^1024\n"
"  there; the contributed one-step estimate, Proposition TV of the notes, is not used). The hypothesis `assembly` of `cutoff` and\n"
"  `progression` (\"every growing admissible family is eventually good\") is discharged by the proved `eventually_nice_grow`,\n"
"  `eventually_many_grow`, as the audit shows in the proof terms.\n"
"- **Level.** Commit `984c6ba`: nine new leaf modules, no existing file changed (the five contributed files of\n"
"  `contrib/lumen/linear-guard/` byte for byte as published), compiled on the audit's own fresh build of Z12.19 with 0\n"
"  failures; axioms propext, Classical.choice, Quot.sound; no `set_option` in the nine; the five plain types closed over\n"
"  unchanged statement-file definitions and `mainTerm` only; second kernel (nanoda): \"Checked 60904 declarations with no\n"
"  errors\". Verdict: ACCEPTED WITH RESERVATIONS.\n"
"- **Earlier entries.** Z12.17 (q ≤ p³⁹) and Z12.18 (components above a constant; conditional, on paper) are now theorems in\n"
"  Lean in the forms above; the conditions of Z12.18 (the census, the uncompiled wirings, `BridgeInput`, the cut window read\n"
"  from a cross-reading) are all discharged by the build; its two open points stay open: nothing effective, and every base with\n"
"  a component below K.\n"
"\n")
Z19 = (
"## Z12.19 Conjecture 1 beyond prime powers, in Lean: every large admissible base all of whose whole prime-power components are at least b^(1/10) has a nice number (ours, on contributed Lean; a theorem in Lean, audited once by an agent of this program that took no part in the work, accepted with reservations; proofs read by nobody; the threshold not a number; not covered: every base with a whole component below b^(1/10), b = 2ℓ included; the sources are not published) (2026-12-27; audit 19:09–20:48 UTC; `Z12/AUDIT-FAM.md`, evidence `Z12/audit-fam/`)\n"
"\n"
"- **Limits first** (the audit's five reservations, shortened, and ours). B is not a number (≥ 2^120000); existence only. Not\n"
"  covered: every base with a whole component below b^(1/10) (b = 2ℓ for every prime ℓ > 512, every b ≡ 2 mod 4 above 1024, a\n"
"  small prime to a small power such as 2·3^7), b ≡ 3 (mod 4), b ≡ 1 (mod 5), b < B. 15 `set_option` lines were added since the\n"
"  second audit's commit, all of them limits (3 in contributed files; of the other 12, 11 repeat the option of the declaration\n"
"  they copy, one opens a new section with the file's standing option). One helper changed form (definitionally equal). Ours:\n"
"  the proofs were read by nobody (checked by machine only); one audit; the sources are not published, so nobody outside can\n"
"  rebuild it today.\n"
"- **What was built** (audit, sections B and F). The generalised existence proof of Z12.7 and Z12.8 was given its family of\n"
"  bases as a parameter (`BaseFamily`), and the four places where it used \"b is a power of one prime\" became the fields of a\n"
"  structure `Sites Φ` (`bridge`, `exterior`, `band`, `upper`). Two general theorems are proved from `Sites Φ` alone\n"
"  (`every_large_base_of_sites`, `many_nice_of_sites`); the audit's census by full dependency closure finds no declaration in\n"
"  their closures that assumes a prime power (55,449 and 55,443 constants, 0 flagged): the machine check of the census of Z12.15,\n"
"  closing its one known gap G1. Two fields hold for EVERY family, with no condition on the base: the band (through the\n"
"  contributed `band_separate` of Z12.17) and the upper estimate (through the contributed joint retention rule of Z12.16; two\n"
"  definitions inside proofs, `Retained` and `Plenty`, were changed for it, neither reachable from a target's type); the clearing\n"
"  and the exterior (low start and transfer) hold under the conditions on the whole components. The seven contributed Lean files\n"
"  of Z12.16 and Z12.17 are in the build byte for byte as published.\n"
"- **Statements, as Lean prints them** (audit, section B): `every_large_base_comp : ∃ B, ∀ (b : ℕ), B ≤ b → b % 4 ≠ 3 →\n"
"  b % 5 ≠ 1 → (∀ t ∈ b.primeFactors, b ≤ (t ^ b.factorization t) ^ 10) → ∃ n, Nice b n`; `many_nice_comp`, the same hypotheses,\n"
"  conclusion `11 * mainTerm b ≤ 25 * ↑(niceList b).length`; `every_large_base_two_primes` (primes p < q ≤ p⁹, B ≤ p·q, the two\n"
"  residue conditions) and its count form; the families `FWide`, `F3`, `F16` with their `Sites`.\n"
"- **In words** (the audit's): every base b ≥ B with b ≢ 3 mod 4, b ≢ 1 mod 5 in which every whole prime-power component t^v ∥ b\n"
"  is at least b^(1/10) has a nice number, and at least 11/25 of the main term's count. It contains every admissible prime power\n"
"  (Z12.7, Z12.8), b = p·q with q ≤ p⁹, and bases with two to ten prime factors balanced to within a tenth power, even bases\n"
"  with a large 2-component included.\n"
"- **Level.** Lean 4.36.0 with Mathlib `fc4f59e5`; axioms propext, Classical.choice, Quot.sound; audited once: commit `924fbbb`,\n"
"  a fresh build of 513 modules on Mathlib alone, 0 failures, no `sorry`; the plain forms' types closed over unchanged\n"
"  statement-file definitions and `mainTerm` only; the prime-power statements of the second audit print word for word; second\n"
"  kernel (nanoda): \"Checked 60951 declarations with no errors\". Verdict: ACCEPTED WITH RESERVATIONS.\n"
"- **Earlier entries.** Z12.15 (the candidate on paper for b = p·q, q < p⁹) and Z12.16 (two to nine components above\n"
"  b^(1/10)) are now theorems in Lean, by this entry. Not every paper lemma was formalised as written: Lemma N12.5 was replaced\n"
"  by the contributed `band_separate`, and the band and upper places turned out to need no condition on the base at all. The\n"
"  census of Z12.15 and its gap G1: settled by machine.\n"
"\n")
t = get(E); i = t.index("## Z12.18 "); files[E] = t[:i] + Z20 + Z19 + t[i:]
LOG.append({"file": E, "line": t[:i].count("\n") + 1, "old": "", "new": "entries Z12.20, Z12.19 above Z12.18", "times": 1})

PP = "PUBLIC/publish.py"
t = get(PP); a = t.index('    ("W3/C4-AP.md"'); e = t.index("\n", a) + 1
files[PP] = t[:e] + ("    # Z12.19, Z12.20 (the audit and its evidence folder)\n"
    '    ("Z12/AUDIT-FAM.md", "Z12/AUDIT-FAM.md"), ("Z12/audit-fam", "Z12/audit-fam"),\n') + t[e:]
rep(PP, '                    "contrib-checks/pr206/",\n',
        '                    "contrib-checks/pr206/",\n'
        "                    # held back for the coordinator: they name the briefs, legs and patch files of the build\n"
        '                    "Z12/AUDIT-FAM.md", "Z12/audit-fam/setup.txt",\n')
rep(PP, '"Z12.17", "Z12.18", "F12S.23"', '"Z12.17", "Z12.18", "Z12.19", "Z12.20", "F12S.23"', log=False)

OP = "PUBLIC/OPEN.md"
t = get(OP); a = t.index("In work here: a machine check of the candidate for bases with large\n  prime-power components (Z12.15 to Z12.18; high-value items 3(b) and 3(d)). ")
o = "In work here: a machine check of the candidate for bases with large\n  prime-power components (Z12.15 to Z12.18; high-value items 3(b) and 3(d)). "
rep(OP, o, "In work here: nothing. ")
rep(OP, "at bases all of whose prime-power components are large a candidate on paper, not compiled, Z12.15 to Z12.18.",
        "at large admissible bases all of whose whole prime-power components are at least b^(1/10), resp. at least a constant, theorems in Lean, audited once (Z12.19, Z12.20).")
for k in ("here: `contrib-checks/pr198/`): local lemmas in Lean and a written low start and transfer; they extend the candidate Z12.15 on",):
    pass
t = get(OP); a = t.index("First, what would turn the candidates on paper"); z = t.index("1. **Conjecture 4, the only one", a)
files[OP] = t[:a] + ("First, existence of nice numbers beyond prime powers: every large admissible base all of whose whole prime-power components\n"
    "are at least a constant K has a nice number, a theorem in Lean audited once (Z12.19, Z12.20). What stays open there is item\n"
    "3(d): (d2) **a whole component below K** (b = 2ℓ first), (d3) **an effective threshold**, (d4) **a reading by a person or an\n"
    "independent rebuild**.\n\n") + t[z:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": "lead paragraph", "new": "rewritten", "times": 1})
rep(OP, "Existence is proved in Lean for b = 2^k\n   elsewhere (Z12.2) and here for every large admissible prime power (Z12.7, Z12.8).",
        "Existence is proved in Lean for b = 2^k\n   elsewhere (Z12.2) and here for every large admissible prime power (Z12.7, Z12.8) and every large admissible base all of\n   whose whole prime-power components are at least a constant (Z12.19, Z12.20).")
t = get(OP); a = t.index("(b) **a machine check\n   of the reduction** (in work here, as the first stage of the check of (d)):"); z = t.index("(c) the parts read by nobody", a)
files[OP] = t[:a] + ("(b) **a machine check\n"
    "   of the reduction**: done as far as the four hypotheses go (Z12.19): the generalised proof takes its family as a parameter\n"
    "   and the four places as the fields of one structure; at b = 2ℓ the band and the upper estimate now hold by machine (they hold\n"
    "   for every family), and the clearing and the exterior are the two that stop there; ") + t[z:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": "3(b)", "new": "rewritten", "times": 1})
t = get(OP); a = t.index("(d) bases all of whose prime-power components are\n   large."); z = t.index("4. **The middle digits**", a)
files[OP] = t[:a] + ("(d) bases all of whose prime-power components are\n"
    "   large. Theorems in Lean, audited once, accepted with reservations: every large admissible base all of whose whole\n"
    "   prime-power components are at least b^(1/10) (Z12.19), resp. at least a constant K (Z12.20), has a nice number, and every\n"
    "   positive multiple of a fixed M does (Z12.20); proofs read by nobody, K, B and M not explicit, the sources not published.\n"
    "   (d1) compiled (Z12.19, Z12.20). Open: (d2) **a whole component below the constant K**, now the single open case for\n"
    "   existence at large admissible bases: b = 2ℓ first, and every b with v₂(b) = 1. In the proof's terms what is missing there\n"
    "   is the clearing (the bridge hypothesis at small η) and the transfer and low start (they use every component at least\n"
    "   2^1024 and one large odd component), while the band and the upper estimate are free; (d3) **an effective threshold**: K, B\n"
    "   and M are not numbers; a first step is to make the choice of η explicit (it is existential inside the proof of the\n"
    "   permutation estimate), which would give K ≥ max(2^1024, e^(4C₀/η₀)); (d4) **a reading by a person or an independent\n"
    "   rebuild**: the statements and the audit are public, the sources are not.\n") + t[z:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": "3(d)", "new": "rewritten", "times": 1})
rep(OP, "at bases all of whose prime-power components\n  are large (b = p·q with q ≤ p³⁹, or two to nine components above b^(1/10)) every place is replaced on paper, a candidate not\n  compiled, Z12.15 to Z12.17, and on paper also when every whole component is above a constant, Z12.18;",
        "at large admissible bases all of whose whole\n  prime-power components are at least a constant, existence is a theorem in Lean, audited once, Z12.19, Z12.20 (a whole\n  component below the constant, b = 2ℓ first, stays open);")
t = get(OP); n2 = re.sub(r"Updated 2026-12-\d\d \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t, count=1); assert n2 != t; files[OP] = n2

RM = "PUBLIC/README.md"
rep(RM, "| 1 | a near miss is completed at no less than a quarter of the fair rate | proved in Lean elsewhere (large b = 2ᵏ, 4 ∤ k); accepted by the conjectures' author; audited here (Z12.2) |",
        "| 1 | a near miss is completed at no less than a quarter of the fair rate | proved in Lean elsewhere (large b = 2ᵏ, 4 ∤ k); accepted by the conjectures' author; audited here (Z12.2); existence carried to every large admissible base with all whole components above a constant (Z12.19, Z12.20; audited) |")
t = get(RM); a = t.index("For b = p·q with p < q primes, q < p⁹, pq ≡ 1 (mod 4), pq ≢ 1 (mod 5) a candidate on paper:"); z = t.index("\n", a)
files[RM] = t[:a] + ("Further, ours on contributed Lean (Z12.19, Z12.20; Lean; audited once, with a fresh build and a second kernel; accepted with reservations; proofs read by nobody; the sources are not published): a nice number in every sufficiently large admissible base all of whose whole prime-power components are at least b^(1/10), and in every one all of whose whole components are at least a constant K; every positive multiple of a fixed M has one. K, the thresholds and M are not numbers; not covered: every base with a whole component below K, b = 2ℓ and every b with v₂(b) = 1 included.") + t[z:]
LOG.append({"file": RM, "line": t[:a].count("\n") + 1, "old": "candidate sentences", "new": "Z12.19, Z12.20", "times": 1})
rep(RM, "a nice number in every sufficiently large prime-power base with b mod 4 ≠ 3 and b mod 5 ≠ 1; existence only, the threshold is not a number (at least 2^120000), and every base that is not a prime power is not covered (why the same proof stops there:",
        "a nice number in every sufficiently large prime-power base with b mod 4 ≠ 3 and b mod 5 ≠ 1; existence only, the threshold is not a number (at least 2^120000) (why the same proof stops at b = 2ℓ:")

RS = "PUBLIC/RESULTS.md"
rep(RS, "| 5 | A nice number in every sufficiently large prime-power base with b mod 4 ≠ 3, b mod 5 ≠ 1 |",
        "| 5 | A nice number in every sufficiently large base with b mod 4 ≠ 3, b mod 5 ≠ 1 whose whole prime-power components are all at least a constant (prime powers included) |")
rep(RS, "### 5. A nice number in every large admissible prime-power base", "### 5. A nice number in every large admissible base with large prime-power components")
t = get(RS); a = t.index("- **Problem.** The outside Lean proof of Stoyell's conjecture 1 (perfperfperf, 2026-12-23)")
files[RS] = t[:a] + ("- **Beyond prime powers.** There are constants K and B such that every base b ≥ B with b ≢ 3 (mod 4), b ≢ 1 (mod 5) all of\n"
    "  whose whole prime-power components are at least K has a nice number (and at least 11/25 of M(b)); the same with b^(1/10)\n"
    "  in place of K; every positive multiple of a fixed M has one. Lean: `Niceness.Fam.every_large_base_comp`,\n"
    "  `every_large_base_const`, `nice_multiples` and their count forms; audited once by an AI agent that took no part in the work\n"
    "  (a fresh build of 513 modules on Mathlib alone, no `sorry`, the three standard axioms, the type closures, a census of the\n"
    "  dependency closures, nanoda \"Checked 60951 declarations with no errors\" and, for the increment, 60904): accepted with\n"
    "  reservations. Proofs read by nobody; K, B and M are not numbers; not covered: every base with a whole component below K,\n"
    "  b = 2ℓ and every b with v₂(b) = 1 included. Built on contributed Lean by Lumen (`contrib/lumen/band-ratio/`,\n"
    "  `joint-retention/`, `linear-guard/`). [`Z12/AUDIT-FAM.md`](Z12/AUDIT-FAM.md).\n") + t[a:]
LOG.append({"file": RS, "line": t[:a].count("\n") + 1, "old": "", "new": "Beyond prime powers bullet", "times": 1})
t = get(RS); a = t.index("- **Not claimed.** A threshold one can compute with (the proof's is at least 2^120000) or any nice number exhibited; any base\n  that is not a prime power"); z = t.index("\n- **Start.**", a)
files[RS] = t[:a] + ("- **Not claimed.** A threshold one can compute with (the proof's is at least 2^120000; K, B, M not numbers) or any nice number\n"
    "  exhibited; any base with a whole prime-power component below K, b = 2ℓ first (why the same proof stops there:\n"
    "  `Z12/N6-NOT-PRIME-POWERS.md`, `Z12/N7-CONSUMERS.md`; reduced on paper to one open statement: `Z12/N10-ASSEMBLY.md`, with the\n"
    "  hypothesis corrected in `Z12/N9-SPARSE-COMPARISON.md`; the one route found to it blocked: `Z12/N11-ODD-FAMILY.md`); anything at\n"
    "  b ≡ 3 (mod 4) or b ≡ 1 (mod 5); any reading of the added proof lines by a person.") + t[z:]
LOG.append({"file": RS, "line": t[:a].count("\n") + 1, "old": "Not claimed", "new": "rewritten", "times": 1})
t = get(RS); n3 = re.sub(r"# Results in brief \(state of [^)]*\)", f"# Results in brief (state of {DAY} {ST} UTC)", t, count=1); assert n3 != t; files[RS] = n3

Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: Z12.19, Z12.20 recorded (Lean, audited once, accepted with reservations): a nice number in every large admissible base with all whole components ≥ b^(1/10), resp. ≥ a constant K, and in every multiple of a fixed M; K, B, M not numbers; open: a component below K (b = 2ℓ), an effective K.** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J); i = t.index("## 2026-12-27:"); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 160):** Z12.19, Z12.20 recorded from the family audit (the plan's line N13: R1, R2, R4, R5 compiled and audited; legs D1, D2, G1 to G3 fell away; open: b = 2ℓ, an effective K); pointers Z12.15 to Z12.18; OPEN, README, RESULTS current; AUDIT-FAM.md and audit-fam/setup.txt held back (they name briefs, legs, patch files); not pushed.\n\n") + t[j+1:]
for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r160_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG))
