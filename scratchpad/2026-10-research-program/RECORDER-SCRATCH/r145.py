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
"## Z12.8 Existence of a nice number, and at least 11/25 of the main term many, in every sufficiently large prime-power base b = P^a (any prime P, a ≥ 1) with b mod 4 ≠ 3, b mod 5 ≠ 1, b ≥ 8: Z12.7 without its exclusion of the primes 3 and 5 (ours; a Lean proof: the outside package of Z12.2 generalised in place; audited independently here a second time: a fresh build on Mathlib alone, the axioms, the statements against the pinned definitions and against the first audit's record, a second kernel; the modified sources are not published) (2026-12-26; audit 19:21–20:39 UTC; `Z12/AUDIT-N5B.md`, evidence `Z12/audit-n5b/`)\n"
"\n"
"- **Limits first** (the audit's reservations, in its words where possible). (1) The threshold is not a number: the proof's B is at\n"
"  least 2^120000, the same witness as in Z12.7 (the three legs did not change it): \"nothing follows for any base one can compute\n"
"  with\". (2) Prime powers only: every base that is not a prime power is outside (10, 12, 14, 18, 20, …), and so is every\n"
"  b ≡ 3 (mod 4) or ≡ 1 (mod 5) and b < 8. Within the two residue conditions no prime power ≥ 8 is left out; proved in Lean by\n"
"  the audit: 3^a is in the family exactly when a ≡ 2 (mod 4), 5^a exactly when a ≥ 2. Whether a prime power outside the two\n"
"  residue conditions can have a nice number is not a question of the audit: the theorem says nothing there. (3) Existence\n"
"  only: no n constructed or bounded, no explicit value of the main term at any base. (4) Inherited: `eventual_bounds` and\n"
"  `Joint.finite_bounds` unfold through the changed `Joint.fractions`, as in Z12.7; one `set_option exponentiation.threshold 512`\n"
"  remains, a limit only. (5) Checked by machine only: the 384 lines the three legs add were not read as proofs; Mathlib's\n"
"  compiled files taken as built; `leanchecker --fresh` not run. The modified sources are not published here: they are\n"
"  identified by the commit `4b7358e74c02eb6d06b12800fa6f22d7ef7c9dba` (tree `8c27e8edaacf1130f2b9fe9db382b3bde7634f20`) of a\n"
"  local repository and by the normalised sha256 of the patch against the audited sources of Z12.2,\n"
"  `5145890c7f0ed5f8f3b13fa3b338a859f6133db0f736f0077bc2deee1a339d32` (115 files, 2,411 lines added, 1,094 removed; the three legs\n"
"  alone: 52 files, 384 added, 207 removed).\n"
"- **The statements** (check B): `Niceness.Audit.Corollaries.every_large_base_primePow : ∃ B, ∀ b ∈ primePowFamily, B ≤ b → ∃ n,\n"
"  Nice b n` and `Niceness.Audit.Corollaries.many_nice_primePow : ∃ B, ∀ b ∈ primePowFamily, B ≤ b → 11 * Audit.mainTerm b ≤ 25 *\n"
"  ↑(niceList b).length`, with `primePowFamily` = `{b | ∃ P a, Nat.Prime P ∧ 1 ≤ a ∧ b = P ^ a ∧ b % 4 ≠ 3 ∧ b % 5 ≠ 1 ∧ 8 ≤ b}`.\n"
"  The audit's sentence: \"There is a threshold B such that every base b ≥ B that is a prime power P^a (any prime P, a ≥ 1) with\n"
"  b ≢ 3 (mod 4) and b ≢ 1 (mod 5) has a nice number (an n whose square and cube together use each digit of base b exactly\n"
"  once), and indeed at least 11/25 of the main term M(b) = |A_b|·(b−1)·b!/b^b many of them.\" Z12.7's two theorems and the old\n"
"  five print word for word as accepted in Z12.7 and are now corollaries (by `pp_mem_primePow` and `powTwo_mem_pp`).\n"
"- **What was checked** (the audit, [verified]). The fresh build: 498 modules, 0 failures, 0 \"declaration uses 'sorry'\", 19\n"
"  linter warnings, 54 minutes, every module compiled there. Axioms [propext, Classical.choice, Quot.sound]. The closure of the\n"
"  two statements' TYPES: only unchanged definitions of the pinned statement files, `mainTerm`, and `primePowFamily` (new). The\n"
"  pinned files' hashes equal those of Z12.2. Membership examples without `native_decide` (8, 9, 13, 25, 32, 125, 169, 729 in;\n"
"  7, 11, 12, 16, 27, 81, 243 out). Since the commit of Z12.7: 1 definition added (`primePowFamily`), 18 changed by the family\n"
"  name only (none in the type closure of a new or Z12.7 theorem; confirmed at kernel level), no `set_option`, axiom, `sorry` or\n"
"  `native_decide` added, 6 theorems added, none removed; cumulative against the outside sources 29 definitions changed, 6 added,\n"
"  0 removed. The second kernel (nanoda): \"Checked 60093 declarations with no errors\", permitted axioms exactly the three; its\n"
"  print of the older theorems identical to the first audit's. The builders' patch equals the audit's own diff after\n"
"  normalisation. The audit corrects a count of the first audit: its heading \"family replaced (16)\" lists 15 names and \"other\n"
"  generalisations (10)\" lists 11 (29 either way).\n"
"- **Whose work.** As Z12.7: the method and nearly all the text are the outside author's (the user perfperfperf); ours: the\n"
"  generalisation, by AI agents of this program, three further legs on 2026-12-26, on the lemmas of our note N2 (Z12.5) for the\n"
"  prime 5 (the fourth band) and the prime 3 (the branch p = 3), by the builders' account; the audit checks the theorems, not a\n"
"  mapping to N2.\n"
"- **What changes in our record.** Z12.7's reservation on the powers of 3 and 5 is removed by this entry. EX.3 (existence at\n"
"  prime powers conditional on H1) is superseded for every admissible prime power: it no longer covers any base that this entry\n"
"  does not. Z12.4's count remains for 2^k only. No status of any of the twelve conjectures changes.\n"
"- **The audit's own slips.** One failed compile of a check file (a membership example's last tactic; fixed and recompiled); the\n"
"  second-kernel run was looked at twice before its due time.\n"
"\n")
t = get(E); i = t.index("## EX.21 "); files[E] = t[:i] + ENTRY + t[i:]
LOG.append({"file": E, "line": t[:i].count("\n") + 1, "old": "", "new": "entry Z12.8 at the top", "times": 1})
rep(E, "b mod 5 ≠ 1) the ones NOT covered are exactly 3^a with a ≡ 2 (mod 4) (9, 729, 59049, …) and 5^a with a ≥ 2.",
       f"b mod 5 ≠ 1) the ones NOT covered are exactly 3^a with a ≡ 2 (mod 4) (9, 729, 59049, …) and 5^a with a ≥ 2 [{DAY}: covered\n  in Z12.8, every admissible prime power].")
rep(E, "Definitions: 29 changed (16 by replacing the family, 3 split by target, 10 other generalisations)",
       f"Definitions: 29 changed (16 by replacing the family, 3 split by target, 10 other generalisations) [{DAY}: the second audit,\n  Z12.8: the first heading lists 15 names and the third 11; 29 either way]")
rep(E, "in the record covering powers of 3 and of 5, conditionally. Z12.4's count",
       f"in the record covering powers of 3 and of 5, conditionally [{DAY}: no longer: Z12.8 covers them]. Z12.4's count")
rep(E, "statement in the record covering powers of 3 and of 5, conditionally.] **",
       f"statement in the record covering powers of 3 and of 5, conditionally.] [{DAY}: superseded for every admissible prime power by\n  Z12.8.] **")
rep(E, "there, by the builders' account].", f"there, by the builders' account] [{DAY}: for every admissible prime power, Z12.8].")

PP = "PUBLIC/publish.py"
rep(PP, '    ("Z12/AUDIT-N5.md", "Z12/AUDIT-N5.md"), ("Z12/audit-n5", "Z12/audit-n5"),\n',
        '    ("Z12/AUDIT-N5.md", "Z12/AUDIT-N5.md"), ("Z12/audit-n5", "Z12/audit-n5"),\n'
        '    # Z12.8 (the second audit and its evidence: names, hashes, logs, our own check files; not BRIEF-N5*, not N5-PORT-*, not n5/)\n'
        '    ("Z12/AUDIT-N5B.md", "Z12/AUDIT-N5B.md"), ("Z12/audit-n5b", "Z12/audit-n5b"),\n', log=False)
rep(PP, '"EX.20", "EX.21", "F12S.23"', '"EX.20", "EX.21", "Z12.8", "F12S.23"', log=False)
LOG.append({"file": PP, "line": 0, "old": "", "new": "COPY Z12/AUDIT-N5B.md, Z12/audit-n5b; ID Z12.8", "times": 1})

OP = "PUBLIC/OPEN.md"
rep(OP, "In work here: the powers of 3 and of 5 by the same\n  Lean method (nothing of it is recorded). Existence at prime powers is recorded as a result: the outside existence proof\n  generalised in Lean to every large prime-power base P^a with P ∉ {3, 5} (Z12.7; audited).",
        "In work here: nothing. Existence at prime powers is\n  recorded as a result: the outside existence proof generalised in Lean to every large admissible prime-power base (Z12.7,\n  Z12.8; audited twice).")
rep(OP, "3. **A nice number in every large base beyond the prime powers P^a, P ∉ {3, 5}** (P13). Existence is proved in Lean for\n"
        "   b = 2^k elsewhere (Z12.2) and here for every large prime power P^a with P ∉ {3, 5} and the admissible residues (Z12.7). Next,\n"
        "   in order of cost: (i) the powers of 3 with a ≡ 2 (mod 4) and the powers of 5 (a ≥ 2), which would complete the admissible\n"
        "   prime powers (the same Lean method; in work here, nothing recorded); (ii) every admissible base that is not a prime power,\n"
        "   first b = 2q (new mathematics:\n"
        "   no proof and no recorded route, since the block structure both proofs use is that of a prime power).",
        "3. **A nice number in every large base that is not a prime power, first b = 2q** (P13). Existence is proved in Lean for\n"
        "   b = 2^k elsewhere (Z12.2) and here for every large admissible prime power (Z12.7, Z12.8). What is left needs new mathematics:\n"
        "   no proof and no recorded route, since the block structure both proofs use is that of a prime power (at b = 2q the weak tail\n"
        "   law is proved at every depth for large b, TL.5, TL.6; existence is not touched by a tail law).")
rep(OP, "H1 is no longer needed for existence at prime powers with P ∉ {3, 5}\n"
        "   (Z12.7); it still carries EX.3 at the powers of 3 and 5 and the sharp constant of P15, and exact single-label resolution on\n"
        "   the middle digits",
        "H1 is no longer needed for existence at prime powers\n"
        "   (Z12.7, Z12.8); it still carries the sharp constant of P15, and exact single-label resolution on\n"
        "   the middle digits")
rep(OP, "- **(P13) Existence of a nice number past conjecture 3: settled on 2^k and on the prime powers P^a with P ∉ {3, 5}; open\n"
        "  for the powers of 3 and 5 and for every base that is not a prime power.**",
        "- **(P13) Existence of a nice number past conjecture 3: settled on 2^k and on every admissible prime power; open for every\n"
        "  base that is not a prime power.**")
rep(OP, "*Settled here (Z12.7; Lean, audited with a second\n"
        "  kernel):* the outside proof generalised: every sufficiently large prime-power base P^a with P ∉ {3, 5}, b mod 4 ≠ 3,\n"
        "  b mod 5 ≠ 1 has a nice number, and at least 11/25 of the main term many.",
        "*Settled here (Z12.7, Z12.8; Lean, audited twice, each time with a\n"
        "  second kernel):* the outside proof generalised: every sufficiently large prime-power base b = P^a (any prime P) with\n"
        "  b mod 4 ≠ 3, b mod 5 ≠ 1 has a nice number, and at least 11/25 of the main term many.")
rep(OP, "*Open:* (i) the powers of 3 with a ≡ 2 (mod 4) and the powers of 5 (a ≥ 2), which would complete the admissible prime\n"
        "  powers (in work here, not done; conditionally on H1 they are in EX.3); (ii) every admissible base that is not a prime power, first b = 2q",
        "*Open:* (i) every admissible base that is not a prime power, first b = 2q")
rep(OP, "Z12.4's rate); (iv) the count at these prime powers", "Z12.4's rate); (iii) the count at these prime powers")
rep(OP, "TL.6; existence at 2q is not touched by a tail law); (iii) an explicit threshold",
        "TL.6; existence at 2q is not touched by a tail law); (ii) an explicit threshold")
rep(OP, "settled elsewhere for the family and here for every large prime power P^a with P ∉ {3, 5} (Z12.7; P13).",
        "settled elsewhere for the family and here for every large admissible prime power (Z12.7, Z12.8; P13).")
t = get(OP); new2 = re.sub(r"Updated 2026-12-\d\d \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t, count=1); assert new2 != t; files[OP] = new2

RM = "PUBLIC/README.md"
rep(RM, "(ours, in Lean and audited, Z12.7: the outside proof generalised to every sufficiently large prime-power base P^a with\nP ∉ {3, 5}, b mod 4 ≠ 3, b mod 5 ≠ 1, again with no explicit threshold;",
        "(ours, in Lean and audited twice, Z12.7, Z12.8: the outside proof generalised to every sufficiently large prime-power base\nwith b mod 4 ≠ 3 and b mod 5 ≠ 1, again existence only and with no explicit threshold;")
rep(RM, "- **Beyond the conjecture's family, ours (Z12.7; Lean; the outside proof generalised; audited with a fresh build and a second kernel; the modified sources are not published):** a nice number in every sufficiently large prime-power base P^a with P ∉ {3, 5}, b mod 4 ≠ 3, b mod 5 ≠ 1; the threshold is not a number (at least 2^120000), and the powers of 3 and 5 and every base that is not a prime power are not covered.",
        "- **Beyond the conjecture's family, ours (Z12.7, Z12.8; Lean; the outside proof generalised; audited twice, each with a fresh build and a second kernel; checked by machine only; the modified sources are not published):** a nice number in every sufficiently large prime-power base with b mod 4 ≠ 3 and b mod 5 ≠ 1; existence only, the threshold is not a number (at least 2^120000), and every base that is not a prime power is not covered.")

RS = "PUBLIC/RESULTS.md"
rep(RS, "| 5 | A nice number in every sufficiently large prime-power base P^a, P ∉ {3, 5} (b mod 4 ≠ 3, b mod 5 ≠ 1) |",
        "| 5 | A nice number in every sufficiently large prime-power base with b mod 4 ≠ 3, b mod 5 ≠ 1 |")
t = get(RS); a = t.index("### 5. A nice number in every large prime-power base P^a with P ∉ {3, 5}")
files[RS] = t[:a] + (
"### 5. A nice number in every large admissible prime-power base\n"
"\n"
"- **Statement.** There is a threshold B such that every base b ≥ B that is a prime power P^a (any prime P, a ≥ 1) with\n"
"  b ≢ 3 (mod 4) and b ≢ 1 (mod 5) has a nice number, and indeed at least 11/25 of the main term M(b) = |A_b|·(b − 1)·b!/b^b\n"
"  many of them.\n"
"- **Problem.** The outside Lean proof of Stoyell's conjecture 1 (perfperfperf, 2026-12-23) shows existence for b = 2^k (k ≥ 3,\n"
"  4 ∤ k). This is that proof generalised in place to every admissible prime power, by AI agents of this program on the lemmas\n"
"  of our note N2 (`Z12/N2-ODD-PRIME-POWERS.md`).\n"
"- **Checked.** Lean: `Niceness.Audit.Corollaries.every_large_base_primePow` and `many_nice_primePow`, over Stoyell's pinned\n"
"  definitions (`Nice`, `niceList`) and the new `primePowFamily`; audited twice, each time by an AI agent that took no part in\n"
"  the port: a fresh build on Mathlib alone (498 modules, no `sorry`), the three standard axioms, the statements' type closures,\n"
"  and the independent checker nanoda (\"Checked 60093 declarations with no errors\" in the second audit). Checked by machine\n"
"  only. The modified sources are not published; they are identified by commit and patch hash in the audits.\n"
"- **Not claimed.** A threshold one can compute with (the proof's is at least 2^120000) or any nice number exhibited; any base\n"
"  that is not a prime power; anything at b ≡ 3 (mod 4) or b ≡ 1 (mod 5); any reading of the added proof lines by a person.\n"
"- **Start.** [`Z12/AUDIT-N5B.md`](Z12/AUDIT-N5B.md), \"The theorem in one sentence\" and \"Reservations\" (32 lines).\n")
LOG.append({"file": RS, "line": t[:a].count("\n") + 1, "old": "section 5", "new": "section 5 rewritten", "times": 1})
t = get(RS); new3 = re.sub(r"# Results in brief \(state of [^)]*\)", f"# Results in brief (state of {DAY} {ST} UTC)", t, count=1); assert new3 != t; files[RS] = new3

Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: Z12.8 recorded (ours; Lean; second independent audit with a fresh build and a second kernel, accepted with reservations): a nice number in every sufficiently large admissible prime-power base (powers of 3 and 5 included); threshold not a number; modified sources not published; no conjecture changes status).** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J); i = t.index("## 2026-12-26:"); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 145):** Z12.8 recorded (the port extended to every admissible prime power; second audit accepted with reservations); pointers in Z12.7 (three), Z12.5, EX.3; OPEN, README, RESULTS current; the audit lifted; not pushed. "
    "Noted for the user (plan entry of 19:24 UTC): leg 17's agent, after the harness declined one command (a heredoc write over ssh), wrote the same check file locally and copied it with scp, the same end by another route against the standing rule; the file lies outside the tree and the commit and the audit does not use it.\n\n") + t[j+1:]
PL = "PLAN-2026-12-23.md"
rep(PL, "## State (newest first)\n\n",
    "## State (newest first)\n\n"
    f"- **{ST} UTC, {DAY} (recorder round 145 done).** Z12.8 recorded; pointers in Z12.7, Z12.5, EX.3; OPEN (1(e), items 3, 4, P13, 2(a)),\n"
    "  README (two places), RESULTS (row 5, section 5, date); COPY `Z12/AUDIT-N5B.md`, `Z12/audit-n5b/`; log\n"
    "  `RECORDER-SCRATCH/clerk-2026-12-26j.md`; not pushed.\n\n", log=False)
for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r145_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG))
