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
"## Z12.15 Bases b = p·q with both primes large (p < q primes, q < p⁹, pq ≡ 1 mod 4, pq ≢ 1 mod 5): each of the four places where the Lean existence proof for prime-power bases uses that b is a power of one prime is replaced on paper by statements proved for these b; candidate, on paper, read as text, not compiled: every sufficiently large such b has a nice number (ours; written; two referees, each on its half (N12.4 and N12.5 by both); the rest of the proof read as text, not recompiled; NOT a theorem of the record) (2026-12-27; author 03:00–03:09 UTC, referees 03:11–03:16 UTC, repairs 03:23 UTC; `Z12/N12-LARGE-COMPONENTS.md`, files `Z12/n12/`; referees `Z12/N12-REFEREE-A.md`, files `Z12/n12-refA/`, and `Z12/N12-REFEREE-B.md`, files `Z12/n12-refB/`)\n"
"\n"
"- **Limits first.** Nothing compiled; no Lean written. \"The rest of the proof is general in the base\" is a census by text (the\n"
"  statements of the generalised proof of Z12.7 and Z12.8 as read; two readings), with one known gap, G1\n"
"  (`PairedLayout.Scale.locate`, which runs `tauto` with the membership in context), that only a compile closes. Each restated\n"
"  step was checked by one referee: N12.1 by A; N12.2 (after its repair) and N12.3 by B; N12.4 and N12.5 by both, independently;\n"
"  the substitutions in N7.3/N7.4 by B. Unread by the referees: the consumers of N7.3/N7.4 beyond what N7 and its referee read\n"
"  (`SceneAG`, `moment`, `combine`, `Retained.factor`); the proof of Proposition TV (used as recorded, its proof read twice\n"
"  earlier, by neither referee here); N8.2 (e) beyond the case n = 1; the bodies of `Rows.summed`, `response_saves`, `boundAL`;\n"
"  G1. The bound B is at least 2^120000 and not effective. The modified sources of the generalised proof are not published.\n"
"  Computations are of toy size and cannot reach the proof's regime: the author's T1 shows the survival count of N12.3 is sharp\n"
"  (r ≤ 13, e ≤ 3), not the part that needs TV; T2 checks the clearing criterion at b = 35, 65, 77 (1,631 cases, 0 mismatches);\n"
"  referee B's checks N12.2's bound at b ≤ 247, k ≤ 2 (40 cases) and the survival bound per prime; referee A's toy tests the\n"
"  bridge's mechanism at b ≤ 77 (see below). Nothing about any computable base.\n"
"- **The family** (referee A §2): F₃ = {b = p·q : p < q primes, q < p⁹, pq ≡ 1 mod 4, pq ≢ 1 mod 5}. q < p⁹ (every component\n"
"  above b^(1/10)) comes from Lemma N12.5; clearing alone needs p⁴⁰ ≥ b, the low transfer components above 2^200. pq ≡ 1 mod 4\n"
"  and pq ≢ 1 mod 5 are the proof's own conditions at odd b. Infinite: p, q ≡ 13 mod 20 with p < q < 2p.\n"
"- **The four places.** (1) The clearing of small frequencies: Lemma N12.1 [P]: for b ≥ 2, a ≥ 1, H ≥ 1 with H⁴⁰ ≤ b^a and\n"
"  every prime power p^e ∥ b with p^(40e) ≥ b, every r·b^a/q with 0 < q ≤ H is ≡ j/d mod 1 with gcd(d, b) = 1 and d ≤ H; the\n"
"  hypothesis H⁴⁰ ≤ b^a is one the proof already holds at that point (`make_rows`, `bridge_at`). (2) The low side: Lemma N12.2\n"
"  (the start, scale ⌊p/4⌋ in place of 2^⌊s/3⌋) and Lemma N12.3 (the transfer per step, given Proposition TV; the total of\n"
"  the step errors is below 2^(−4800)); Z12.11 is not needed here. (3), (4) The middle and upper divisibility rows: N7.2\n"
"  verbatim, N7.3 and N7.4 with the larger prime q > √b in place of ℓ, Lemma N12.4 (in place of N7.1; holds for every b ≥ 6)\n"
"  and Lemma N12.5 (in place of N6.6; needs every component above b^(1/10)).\n"
"- **The sparse comparison holds here, on paper** (in contrast with b = 2ℓ, Z12.13): no prime of b is small against b, so every\n"
"  small frequency is cleared and `BridgeInput` holds mask by mask by the compiled proof with N12.1; the analogue of\n"
"  Z12.13's witness with p in place of 2 does not arise. Referee A's kill attempt: the witness at b = 33, 65, 77 (gaps 0.19 to\n"
"  0.025, projection onto the coprime spectrum at most 1.5·10^(−3)) shows that the spectrum never absorbs a p-adic frequency\n"
"  and that the bridge holds by size (p^(a+1) > height); it cannot show the compiled bounds in the real regime.\n"
"- **The census** (the report's §3.1): 13 steps base-general as compiled statements read by type, 11 on paper for this\n"
"  family, none found open, one group false and off the path (the package's uniform low lemma, false at p·q in its stated\n"
"  form: referee B §2).\n"
"- **Errors found by the referees and repaired.** B: the induction constant of N12.2 (3·startCost, not 2·startCost; the\n"
"  conclusion unchanged). A: E1 the exponent in the witness dichotomy is F − w, not F; E2 the band average is a Gauss sum only\n"
"  at F − w = a + 1; E3 the level of \"no open statement remains\" (now: none found by the author or by either referee); E4 a\n"
"  third reader of the family (`full_sieve` through `apply_rows`). All accepted by the author.\n"
"- **Not covered:** three or more prime factors (the retained-scale step R17 needs a joint argument); q ≥ p^10 (where N12.5's\n"
"  argument stops: not a proven boundary); two prime-power components in general, even bases included (judgement only; N12.2\n"
"  uses b odd and prime to 3). A compile of the generalised proof with this family in place of the prime-power family would\n"
"  settle the census and G1; none has been made.\n"
"- **Origin and checks.** Target 3(d) of the open list, set by the research coordinator after Z12.13 and Z12.14 (the cause of\n"
"  the failure at b = 2ℓ is a prime that is small against b); the author is the author of Z12.12's assembly; referee A is its\n"
"  referee, referee B the author of Z12.9 and Z12.10. Two lines of the report's reading record were corrected by the\n"
"  coordinator from referee B's report (dated in the file).\n"
"- **Slips.** The author's first T1 run hit its own 20-second cap and was rerun smaller; neither referee reports a slip.\n"
"\n")
t = get(E); i = t.index("## Z12.14 "); files[E] = t[:i] + ENTRY + t[i:]
LOG.append({"file": E, "line": t[:i].count("\n") + 1, "old": "", "new": "entry Z12.15 at the top", "times": 1})
P14 = "re-based on it [2026-12-27: the open lemma is a worst-case digit statement; the route is blocked, not refuted: Z12.14]"
rep(E, P14, P14 + f" [{DAY}: at bases b = p·q with both primes large the obstruction is absent, on paper: Z12.15]")

PP = "PUBLIC/publish.py"
t = get(PP); a = t.index('    ("Z12/N11-ODD-FAMILY.md"'); e = t.index("\n", t.index("witness_20.out", a)) + 1
ra = ", ".join(f'("Z12/n12-refA/{n}", "Z12/n12-refA/{n}")' for n in ["grep.py", "toyp.py", "toyp.out"])
files[PP] = t[:e] + ("    # Z12.15 (the report, both referees' reports, the author's folder, referee B's folder; of referee A's folder grep.py, toyp.py, toyp.out by name: not port.py; not BRIEF-N12*.md)\n"
    '    ("Z12/N12-LARGE-COMPONENTS.md", "Z12/N12-LARGE-COMPONENTS.md"), ("Z12/N12-REFEREE-A.md", "Z12/N12-REFEREE-A.md"), ("Z12/N12-REFEREE-B.md", "Z12/N12-REFEREE-B.md"),\n'
    f'    ("Z12/n12", "Z12/n12"), ("Z12/n12-refB", "Z12/n12-refB"), {ra},\n') + t[e:]
rep(PP, '"Z12.13", "Z12.14", "F12S.23"', '"Z12.13", "Z12.14", "Z12.15", "F12S.23"', log=False)

OP = "PUBLIC/OPEN.md"
rep(OP, "Claimed: issue 189 (Lumen): the correction of C4.29 at s = 2 for b > (1000/121)^40, constant 1000\n  (part of item 2(i) of the high-value list in section 2; s = 1 is not claimed). Under check: nothing. In work here: item 3(d) of the high-value list in section 2 (bases whose prime-power components are all large): a census on paper, under check, nothing recorded.",
    "Claimed: nothing. Under check: pull request 190 (Lumen; the correction of C4.29 at s = 2 for\n  b > (1000/121)^40, constant 1000) and pull request 192 (Lumen; a partial bound at s = 1, constant 10000, with a stated open\n  range), both merged on 2026-12-27 at 03:23 UTC, two referees each and a separate compile of their Lean files; nothing is\n  recorded before both reports of a pull request are in. In work here: nothing.")
rep(OP, "is recorded as Z12.9 to Z12.14.", "is recorded as Z12.9 to Z12.14; at bases b = p·q with both primes large a candidate on paper, not compiled, Z12.15.")
rep(OP, "every\n  claim up to issue 187 was delivered", "every\n  claim up to issue 191 was delivered")
rep(OP, "s = 1 with b ≥ 210 (unclaimed), and s = 2 with\n   b > (1000/121)^40 (claimed, issue 189),",
        "s = 1 with b ≥ 210 (a partial result under check: pull request 192;\n   unclaimed beyond it), and s = 2 with b > (1000/121)^40 (under check: pull request 190),")
rep(OP, "(d) bases all of whose prime-power components\n   exceed e^(3·10^9), which the obstruction does not touch and nothing else has examined (in work here).\n",
    "(d) bases all of whose prime-power components are\n"
    "   large: for b = p·q with p < q primes, q < p⁹, pq ≡ 1 mod 4, pq ≢ 1 mod 5, each of the four places is replaced on paper by\n"
    "   statements proved for these b, each checked by one referee (two for two of them); a candidate on paper, read as text, not\n"
    "   compiled, not a theorem of the record (Z12.15; a compile would settle its census and its one known gap). Open on it: (d1)\n"
    "   three or more large prime-power components (the retained-scale step, R17 of the report, needs a joint argument over the\n"
    "   primes; Lemma N12.5 allows up to nine components); (d2) two primes with q ≥ p^10, down to the clearing threshold p⁴⁰ ≥ b\n"
    "   (Lemma N12.5 is where the argument stops); (d3) two prime-power components in general, even bases with a large power of 2\n"
    "   included (the low start N12.2 uses b odd and prime to 3); (d4) an independent reading of Lemmas N12.1 to N12.5 and of the\n"
    "   substitutions (each has one referee so far).\n")
rep(OP, "Z12.14); every other step is replaced on paper or needs nothing, Z12.9 to Z12.12;",
        "Z12.14); every other step is replaced on paper or needs nothing, Z12.9 to Z12.12; at b = p·q with both primes large\n  (q < p⁹) every place is replaced on paper, a candidate not compiled, Z12.15;")
t = get(OP); n2 = re.sub(r"Updated 2026-12-\d\d \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t, count=1); assert n2 != t; files[OP] = n2

DE = "PUBLIC/DEAD-ENDS.md"
rep(DE, "are false at b = 2ℓ in\n  the whole range the step needs (one explicit wave, Z12.10), so the route through them is closed;",
        "are false at b = 2ℓ in\n  the whole range the step needs (one explicit wave, Z12.10), and the uniform low lemma is false in its stated form at\n  b = p·q as well (off the path there once Lemma N12.3 replaces it, Z12.15), so the route through them is closed;")

RM = "PUBLIC/README.md"
rep(RM, "the one route found to that statement is blocked by a worst-case digit statement: Z12.14).",
        "the one route found to that statement is blocked by a worst-case digit statement: Z12.14). For b = p·q with p < q primes, q < p⁹, pq ≡ 1 (mod 4), pq ≢ 1 (mod 5) a candidate on paper: each of the proof's four uses of a prime-power base replaced by statements proved for these b; read as text, not compiled, not a theorem of the record (Z12.15).")
RS = "PUBLIC/RESULTS.md"
rep(RS, "the one route found to it blocked by a worst-case digit statement: `Z12/N11-ODD-FAMILY.md`)",
        "the one route found to it blocked by a worst-case digit statement: `Z12/N11-ODD-FAMILY.md`; for b = p·q with both primes large (q < p⁹, pq ≡ 1 mod 4, pq ≢ 1 mod 5) a candidate on paper, read as text, not compiled, not a result: `Z12/N12-LARGE-COMPONENTS.md`)")
t = get(RS); n3 = re.sub(r"# Results in brief \(state of [^)]*\)", f"# Results in brief (state of {DAY} {ST} UTC)", t, count=1); assert n3 != t; files[RS] = n3

Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: Z12.15 recorded (ours; written; two referees, each on its half; candidate on paper, not compiled, NOT a theorem): at b = p·q, q < p⁹, pq ≡ 1 mod 4, pq ≢ 1 mod 5, the four prime-power places replaced on paper; census by text, gap G1).** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J); i = t.index("## 2026-12-27:"); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 153):** Z12.15 recorded (N12: b = p·q with both primes large, candidate on paper, not compiled); pointer in Z12.13; OPEN (1(e) with pull requests 190 and 192 under check, 2(i), 3(d), P13), DEAD-ENDS §3b one sentence, README, RESULTS; not pushed.\n\n") + t[j+1:]
PL = "PLAN-2026-12-23.md"
rep(PL, "## State (newest first)\n\n",
    "## State (newest first)\n\n"
    f"- **{ST} UTC, {DAY} (recorder round 153 done).** Z12.15 recorded; pointer Z12.13; OPEN (1(e), 2(i), 3(d), P13), DEAD-ENDS §3b,\n"
    "  README, RESULTS; COPY Z12.15 (three reports, n12, n12-refB, n12-refA grep.py/toyp.py/toyp.out; not port.py); log\n"
    "  `RECORDER-SCRATCH/clerk-2026-12-27e.md`; not pushed.\n\n", log=False)
for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r153_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG))
