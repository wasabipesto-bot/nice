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
"## Z12.7 Existence of a nice number, and at least 11/25 of the main term many, in every sufficiently large prime-power base b = P^a with P ∉ {3, 5}, b mod 4 ≠ 3, b mod 5 ≠ 1, b ≥ 8 (ours; a Lean proof: the outside package of Z12.2 generalised in place from b = 2^k; audited independently here: a fresh build on Mathlib alone, the axioms, the statements against the pinned definitions, a second kernel; the modified sources are not published) (2026-12-26; audit 14:57–17:06 UTC; `Z12/AUDIT-N5.md`, evidence `Z12/audit-n5/`)\n"
"\n"
"- **Limits first** (the audit's reservations, in its words where possible). (1) The threshold is not a number: the proof's B is\n"
"  at least 2^120000, as in the audited package, \"and nothing follows for any base one can compute with\". (2) Which bases: the\n"
"  family `ppFamily` = {P^a : P prime, P ≠ 3, P ≠ 5, a ≥ 1, b mod 4 ≠ 3, b mod 5 ≠ 1, b ≥ 8}; every base that is not a prime\n"
"  power is outside, and so are all powers of 3 and of 5. (3) Among the admissible prime powers b ≥ 8 (b mod 4 ≠ 3,\n"
"  b mod 5 ≠ 1) the ones NOT covered are exactly 3^a with a ≡ 2 (mod 4) (9, 729, 59049, …) and 5^a with a ≥ 2. (4) Existence\n"
"  only: no n is constructed or bounded; the count is a lower bound in terms of the main term, with no explicit value at any\n"
"  base. (5) Two OLD intermediate theorems (`eventual_bounds`, `Joint.finite_bounds`) print word for word as before but now\n"
"  unfold through the changed definition `Joint.fractions` (\"odd\" became \"coprime to b\"); on 2^k the two conditions define\n"
"  the same set (read, not proved in Lean); the headline old theorems `every_large_base`, `many_nice`, `conjecture_one` have\n"
"  type closures with no changed constant. (6) Checked by machine only: the 2,227 added proof lines were not read by anyone;\n"
"  Mathlib's compiled files were taken as built; `leanchecker --fresh` was not run. The modified sources are not published\n"
"  here: they are identified by the commit `46f45a7a12893a9d676eae803bc1b9b8b72ad611` (tree `cabdff51159fcf837bf2a5af514f06a1e628194a`)\n"
"  of a local repository and by the normalised sha256 of the patch against the audited sources of Z12.2,\n"
"  `4aa08940e2015508842605072169a6355dff5df0c273d045dcb228a40265b91c` (115 files, 2,227 lines added, 1,087 removed).\n"
"- **The statements** (the audit's check B): `Niceness.Audit.Corollaries.every_large_base_pp : ∃ B, ∀ b ∈ ppFamily, B ≤ b →\n"
"  ∃ n, Nice b n` and `Niceness.Audit.Corollaries.many_nice_pp : ∃ B, ∀ b ∈ ppFamily, B ≤ b → 11 * Audit.mainTerm b ≤ 25 *\n"
"  ↑(niceList b).length`, with `ppFamily` = `{b | ∃ P a, Nat.Prime P ∧ P ≠ 3 ∧ P ≠ 5 ∧ 1 ≤ a ∧ b = P ^ a ∧ b % 4 ≠ 3 ∧\n"
"  b % 5 ≠ 1 ∧ 8 ≤ b}`. The audit's sentence: \"There is a threshold B such that every base b ≥ B that is a power P^a of a prime\n"
"  P ∉ {3, 5}, with b ≢ 3 (mod 4) and b ≢ 1 (mod 5), has a nice number (an n whose square and cube together use each digit of\n"
"  base b exactly once), and indeed at least 11/25 of the main term M(b) = |A_b|·(b−1)·b!/b^b many of them.\" Its powers of 2 are\n"
"  exactly the old family (2^a, a ≥ 3, 4 ∤ a), so the new content is the odd prime powers: the first existence proof in this\n"
"  record at odd bases other than by exhibition (EX.3 is conditional on H1).\n"
"- **What was checked** (the audit, [verified]). The fresh build: 498 modules, 0 failures, 0 \"declaration uses 'sorry'\", 19\n"
"  linter warnings, 54 minutes, every module compiled there, none taken from another build. Axioms of both theorems:\n"
"  [propext, Classical.choice, Quot.sound]. The closure of the two statements' TYPES: only unchanged definitions of the pinned\n"
"  statement files and `mainTerm`, plus `ppFamily` (new). The pinned statement files' hashes equal those of Z12.2. Membership\n"
"  examples (8, 13, 17, 32, 169 in; 7, 27, 11, 16, 9, 25 out) compile without `native_decide`. The old five theorems print\n"
"  identically. Escape hatches: the one added `set_option exponentiation.threshold 512` (it raises a limit only).\n"
"  Definitions: 29 changed (16 by replacing the family, 3 split by target, 10 other generalisations), 5 added, 0 removed; no\n"
"  class, instance, inductive, notation, macro, syntax, opaque or axiom added, removed or changed. The second kernel (nanoda):\n"
"  \"Checked 60072 declarations with no errors\", permitted axioms exactly the three. The builders' patch equals the audit's\n"
"  own diff after normalisation.\n"
"- **Whose work.** The proof's method and nearly all of its text are the outside author's (the user perfperfperf; Z12.1, Z12.2).\n"
"  Ours: the generalisation, made by AI agents of this program in fourteen legs on 2026-12-26, on the lemmas of our note N2\n"
"  (Z12.5) where the package used b = 2^k or the prime 2 (Z12.6 counted 74 such declarations). The items Z12.5 listed as\n"
"  missing for odd prime powers (M1, M3, M4, M5) are, by the builders' account, supplied inside the Lean proof; the audit\n"
"  checks the theorem, not a mapping to those items, and no separate written proof of them exists.\n"
"- **What changes in our record.** High-value item 3 (a nice number in every large base of a second family) is answered for these\n"
"  prime powers. EX.3 (existence at prime powers conditional on H1) is no longer the route there; it remains the only statement\n"
"  in the record covering powers of 3 and of 5, conditionally. Z12.4's count (the model count up to 1 + O(b^(−1/9))) is for 2^k\n"
"  only and was not ported. No status of any of the twelve conjectures changes.\n"
"\n")
t = get(E); i = t.index("## C4.27 "); files[E] = t[:i] + ENTRY + t[i:]
LOG.append({"file": E, "line": t[:i].count("\n") + 1, "old": "", "new": "entry Z12.7 at the top", "times": 1})
rep(E, "- **The consumers** (the report's §2). 74 declarations",
       f"- [{DAY}: generalised to prime powers in Z12.7.] **The consumers** (the report's §2). 74 declarations")
rep(E, "for every odd admissible prime power b ≥ B) is not\n  proved by anyone.",
       f"for every odd admissible prime power b ≥ B) is not\n  proved by anyone [{DAY}: the existence statement is now proved in Lean for P ∉ {{3, 5}}, Z12.7; the missing items supplied\n  there, by the builders' account].")
rep(E, "- **Theorem (conditional):** under H1, H2 and H3, for every sufficiently large admissible prime power b",
       f"- [{DAY}: unconditionally proved in Lean for prime powers P^a with P ∉ {{3, 5}}, Z12.7; this theorem remains the only\n  statement in the record covering powers of 3 and of 5, conditionally.] **Theorem (conditional):** under H1, H2 and H3, for every sufficiently large admissible prime power b")
rep(E, "- **This is not our result.** The audit accepts the Lean;",
       f"- [{DAY}: generalised to prime powers in Z12.7; the audited package itself is unchanged.] **This is not our result.** The audit accepts the Lean;")

PP = "PUBLIC/publish.py"
rep(PP, '    ("Z12/N3-CLOSURE.md", "Z12/N3-CLOSURE.md"), ("Z12/n3", "Z12/n3"),   # Z12.6 (names and flags only; not BRIEF-N3, not N5)\n',
        '    ("Z12/N3-CLOSURE.md", "Z12/N3-CLOSURE.md"), ("Z12/n3", "Z12/n3"),   # Z12.6 (names and flags only; not BRIEF-N3, not N5)\n'
        '    # Z12.7 (the audit and its evidence: names, hashes, logs, our own check files; not BRIEF-N5*, not N5-PORT-*, not n5/)\n'
        '    ("Z12/AUDIT-N5.md", "Z12/AUDIT-N5.md"), ("Z12/audit-n5", "Z12/audit-n5"),\n', log=False)
rep(PP, '"EX.19", "C4.27", "F12S.23"', '"EX.19", "C4.27", "Z12.7", "F12S.23"', log=False)
LOG.append({"file": PP, "line": 0, "old": "", "new": "COPY Z12/AUDIT-N5.md, Z12/audit-n5 (comment on its own line); ID Z12.7", "times": 1})

OP = "PUBLIC/OPEN.md"
rep(OP, "In work here since 2026-12-26: existence at odd admissible prime powers\n  (P13): a Lean version of the outside existence proof for b = p^a (nothing of it is recorded); recorded so far: the measurement Z12.6.",
        "In work here: nothing. Existence at prime\n  powers is recorded as a result: the outside existence proof generalised in Lean to every large prime-power base P^a with\n  P ∉ {3, 5} (Z12.7; audited).")
rep(OP, "3. **A nice number in every large base of a second family** (P13). Existence is settled only for b = 2^k. Nearest: the odd\n"
        "   admissible prime powers: the argument D10 is not used by the existence theorem (Z12.6); what is missing is M1, M3, M4, M5\n"
        "   of Z12.5, which a Lean version for b = p^a would settle at once; in work here; then b = 2q.",
        "3. **A nice number in every large base beyond the prime powers P^a, P ∉ {3, 5}** (P13). Existence is proved in Lean for\n"
        "   b = 2^k elsewhere (Z12.2) and here for every large prime power P^a with P ∉ {3, 5} and the admissible residues (Z12.7). Next,\n"
        "   in order of cost: (i) the powers of 3 with a ≡ 2 (mod 4) and the powers of 5 (a ≥ 2), which would complete the admissible\n"
        "   prime powers (the same Lean method); (ii) every admissible base that is not a prime power, first b = 2q (new mathematics:\n"
        "   no proof and no recorded route, since the block structure both proofs use is that of a prime power).")
rep(OP, "then H1. H1 carries our conditional existence theorem for odd prime\n"
        "   powers (EX.3) and the sharp constant of P15; exact single-label resolution on the middle digits is the obstruction behind\n"
        "   conjecture 4 and every listing question (2(g)).",
        "then H1. H1 is no longer needed for existence at prime powers with P ∉ {3, 5}\n"
        "   (Z12.7); it still carries EX.3 at the powers of 3 and 5 and the sharp constant of P15, and exact single-label resolution on\n"
        "   the middle digits is the obstruction behind conjecture 4 and every listing question (2(g)): its value is now the listing\n"
        "   side and the sharp constants, not existence at prime powers.")
t = get(OP); a = t.index("- **(P13) Existence of a nice number past conjecture 3:"); z = t.index("What follows is our line as it stood.", a)
newp13 = ("- **(P13) Existence of a nice number past conjecture 3: settled on 2^k and on the prime powers P^a with P ∉ {3, 5}; open\n"
  "  for the powers of 3 and 5 and for every base that is not a prime power.** *Settled elsewhere (Z12.2, Z12.3):* a nice number in\n"
  "  every large base b = 2^k (k ≥ 3, 4 ∤ k), at 0.44 to 1.64 of the model count, in Lean, audited here; and, ours on top of it\n"
  "  (Z12.4; Lean, audited), #nice(b) = (1 + O(b^(−1/9)))·M_b on that family. *Settled here (Z12.7; Lean, audited with a second\n"
  "  kernel):* the outside proof generalised: every sufficiently large prime-power base P^a with P ∉ {3, 5}, b mod 4 ≠ 3,\n"
  "  b mod 5 ≠ 1 has a nice number, and at least 11/25 of the main term many. In both the threshold is not a number (at least\n"
  "  2^120000) and no nice number is exhibited (for 4 | k there is nothing to prove: I_b = ∅). The outside proof proves neither\n"
  "  H1 nor (Δ-H1_K); H1 and the line below are untouched as statements and are no longer the route to existence at these prime\n"
  "  powers. *Open:* (i) the powers of 3 with a ≡ 2 (mod 4) and the powers of 5 (a ≥ 2), which would complete the admissible prime\n"
  "  powers (not done; conditionally on H1 they are in EX.3); (ii) every admissible base that is not a prime power, first b = 2q\n"
  "  (no proof and no recorded route: the block structure both proofs use is that of a prime power; at b = 2q (q prime) the weak\n"
  "  tail law holds at every depth 1 ≤ d ≤ q, saturation included, when ln b ≥ 2,760 (|T_d/M_d − 1| ≤ 14,000,000/b, TL.5,\n"
  "  contributed; earlier ranges TL.2, TL.3; the exact one-step law of the tree: TL.4), and for every sufficiently large 2q by\n"
  "  TL.6; existence at 2q is not touched by a tail law); (iii) an explicit threshold (the proof's is at least 2^120000; also for\n"
  "  Z12.4's rate); (iv) the count at these prime powers (the analogue of Z12.4); an explicit second nice number (none can be\n"
  "  written down in the range the proofs cover). ")
files[OP] = t[:a] + newp13 + t[z:]
LOG.append({"file": OP, "line": t[:a].count("\n") + 1, "old": "P13 head paragraph", "new": "rewritten to the current state", "times": 1})
t = get(OP); new2 = re.sub(r"Updated 2026-12-\d\d \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t, count=1); assert new2 != t; files[OP] = new2

RM = "PUBLIC/README.md"
rep(RM, "(our own conditional route to existence: [`OPEN.md`](OPEN.md) P13, `EX/`)",
        "(ours, in Lean and audited, Z12.7: the outside proof generalised to every sufficiently large prime-power base P^a with\nP ∉ {3, 5}, b mod 4 ≠ 3, b mod 5 ≠ 1, again with no explicit threshold; [`OPEN.md`](OPEN.md) P13)")
rep(RM, "- **Ours, on top of the outside proof (Z12.4;",
        "- **Beyond the conjecture's family, ours (Z12.7; Lean; the outside proof generalised; audited with a fresh build and a second kernel; the modified sources are not published):** a nice number in every sufficiently large prime-power base P^a with P ∉ {3, 5}, b mod 4 ≠ 3, b mod 5 ≠ 1; the threshold is not a number (at least 2^120000), and the powers of 3 and 5 and every base that is not a prime power are not covered.\n"
        "- **Ours, on top of the outside proof (Z12.4;")

RS = "PUBLIC/RESULTS.md"
rep(RS, "# Results in brief (state of 2026-12-23)", "# Results in brief (state of 2026-12-26)")
rep(RS, "| 4 | Digits of n² and n³ together in a large base: number of distinct digits, histograms | no posed problem | **Lean** (law of large numbers); written, AI referees (the rest) |",
        "| 4 | Digits of n² and n³ together in a large base: number of distinct digits, histograms | no posed problem | **Lean** (law of large numbers); written, AI referees (the rest) |\n"
        "| 5 | A nice number in every sufficiently large prime-power base P^a, P ∉ {3, 5} (b mod 4 ≠ 3, b mod 5 ≠ 1) | the outside proof of conjecture 1 (bases 2^k), generalised | **Lean** (audited; the modified sources are not published) |")
rep(RS, "## Part 2: one further result", "## Part 2: further results")
t = get(RS)
files[RS] = t.rstrip("\n") + "\n\n" + (
"### 5. A nice number in every large prime-power base P^a with P ∉ {3, 5}\n"
"\n"
"- **Statement.** There is a threshold B such that every base b ≥ B that is a power P^a of a prime P ∉ {3, 5}, with b ≢ 3 (mod 4)\n"
"  and b ≢ 1 (mod 5), has a nice number, and indeed at least 11/25 of the main term M(b) = |A_b|·(b − 1)·b!/b^b many of them.\n"
"- **Problem.** The outside Lean proof of Stoyell's conjecture 1 (perfperfperf, 2026-12-23) shows existence for b = 2^k (k ≥ 3,\n"
"  4 ∤ k). This is that proof generalised in place to the prime powers above, by AI agents of this program on the lemmas of\n"
"  our note N2 (`Z12/N2-ODD-PRIME-POWERS.md`).\n"
"- **Checked.** Lean: `Niceness.Audit.Corollaries.every_large_base_pp` and `many_nice_pp`, over Stoyell's pinned definitions\n"
"  (`Nice`, `niceList`) and the new `ppFamily`; audited by an AI agent that took no part in the port: a fresh build on Mathlib\n"
"  alone (498 modules, no `sorry`), the three standard axioms, the statements' type closures, and the independent checker\n"
"  nanoda (\"Checked 60072 declarations with no errors\"). The modified sources are not published; they are identified by\n"
"  commit and patch hash in the audit.\n"
"- **Not claimed.** A threshold one can compute with (the proof's is at least 2^120000) or any nice number exhibited; the powers\n"
"  of 3 and of 5; any base that is not a prime power; any reading of the added proof lines by a person.\n"
"- **Start.** [`Z12/AUDIT-N5.md`](Z12/AUDIT-N5.md), \"The theorem in one sentence\" and \"Reservations\" (30 lines).\n")
LOG.append({"file": RS, "line": 0, "old": "", "new": "row 5 and section 5; date; Part 2 title", "times": 1})

Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: Z12.7 recorded (ours; Lean; audited with a fresh build and a second kernel, accepted with reservations): a nice number in every sufficiently large prime-power base P^a with P ∉ {{3, 5}}, b mod 4 ≠ 3, b mod 5 ≠ 1; threshold not a number; modified sources not published; no conjecture changes status).** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J); i = t.index("## 2026-12-26:"); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 143):** Z12.7 recorded (the Lean port of the outside existence proof to prime powers P^a, P ∉ {{3, 5}}; audited, accepted with reservations); "
    "pointers in Z12.6, Z12.5, EX.3, Z12.2; OPEN, README, RESULTS current; the audit and its evidence lifted; not pushed.\n\n") + t[j+1:]
PL = "PLAN-2026-12-23.md"
rep(PL, "## State (newest first)\n\n",
    "## State (newest first)\n\n"
    f"- **{ST} UTC, {DAY} (recorder round 143 done).** Z12.7 recorded; pointers in Z12.6, Z12.5, EX.3, Z12.2; OPEN (1(e), high-value items 3\n"
    "  and 4, P13), README (top paragraph, conjecture-1 bullet), RESULTS (row 5, section 5); COPY `Z12/AUDIT-N5.md`, `Z12/audit-n5/`;\n"
    "  log `RECORDER-SCRATCH/clerk-2026-12-26h.md`; not pushed.\n\n", log=False)
for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r143_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG))
