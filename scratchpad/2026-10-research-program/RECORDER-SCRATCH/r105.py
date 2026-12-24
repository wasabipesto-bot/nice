import sys, pathlib, json, re
R = pathlib.Path("/home/claude/projects/nice/scratchpad/2026-10-research-program")
ST = sys.argv[1]; DAY = "2026-12-24"
files = {}; LOG = []
def get(p):
    if p not in files: files[p] = (R/p).read_text()
    return files[p]
def rep(p, old, new, n=1, log=True):
    t = get(p); c = t.count(old); assert c == n, (p, old[:100], c)
    if log: LOG.append({"file": p, "line": t[:t.index(old)].count("\n") + 1, "old": old, "new": new, "times": n})
    files[p] = t.replace(old, new)

REPO = "`danstoyell/nice_numbers_research` at commit `df752abec56968393ce0c07ad56ade17a4b13774`"
E = "EXPERIMENTS.md"
Z = f"""## Z12.1 Conjectures 1 and 2 settled elsewhere: an outside Lean proof of conjecture 1 and, from it, the refutation of conjecture 2 as posed; accepted by the conjectures' author; NOT YET READ OR AUDITED HERE (outside work; 2026-12-23 submission, accepted by {DAY} about 04:11 UTC; recorded {DAY} {ST} UTC; sources: the conjectures' author's repository {REPO}: `conjectures/README.md`, `conjectures/submissions/1-perfperfperf/README.md`, `conjectures/submissions/1-perfperfperf/corollaries/README.md`)

- **This is not our result.** On 2026-12-23 the user perfperfperf submitted a Lean 4 package claiming conjecture 1:
  `Niceness.conjecture_one : Niceness.conj1`, with no hypotheses, against the author's statement files (494 modules, 39,088 lines
  of Lean in the archive, plus 39 modules regenerated from the outside proof of conjecture 3, `zeolite311/Nice3-proof` at
  `389b0ab`), and an argument against conjecture 2. "The package says it was developed with AI assistance."
- **Accepted by the conjectures' author** (about 04:11 UTC on {DAY}, his commit `df752ab`). By his submission page he built and
  kernel-checked the package: `lake build Audit` succeeds, `Exact.lean` reports only `propext`, `Classical.choice` and
  `Quot.sound`, the submitter's replay accepts all 494 modules, and Lean's standard `leanchecker` accepts each of the 494 modules
  separately. He compiled two files of his own on top (`corollaries/`): `not_conj2 : ¬ Niceness.conj2`, `nice_numbers_unbounded`,
  `exists_other_nice`, `every_large_base` (axioms `propext`, `Classical.choice`, `Quot.sound` only; `leanchecker --fresh`
  accepted).
- **What it proves, in the author's words:** "The proof does not compare Q₀ and Q₁ directly. It compares each with the random-digit
  main term M = |A_b|·(b−1)·b!/b^b. `Joint.finite_bounds` in `FiniteBound.lean` gives 11·M ≤ 25·Q₀, and `Joint.observed_ordinary`
  identifies Q₀ with the number of nice numbers in base b. So it also shows that every sufficiently large base 2^k with k ≥ 3 and
  4 ∤ k has a nice number. That makes 69 not the only nice number, and there are infinitely many. The threshold is not explicit,
  and no second nice number is exhibited." On conjecture 2: the corollaries give "#nice ≥ b^{{2L/3}} in arbitrarily large bases",
  and "Conjecture 2 fails because a program that lists the nice numbers spends at least one step per number
  (`niceList_length_le_cost`), and there are more of them than conj2's cost allows."
- **Our own state:** nothing of it is read or audited here yet. An audit of the Lean package (in the manner of
  `Z3/AUDIT-LEAN.md`), a reading of its mathematics and an account of its consequences for our record are under way (`Z12/`, not
  published); nothing of them is recorded yet.
- **How it meets our record:** its consequences are exactly those our conditional existence theorem (EX.3) drew from its open
  hypothesis H1: existence at the model rate, the lower half of conjecture 1 (C1.3 to C1.5), and the refutation of the pinned
  conjecture 2 by counting (C2.3, where the argument is stated conditionally). Our record had H1 open, its routes closed one by one
  (EX.5 to EX.17), and no unconditional lower bound on the number of nice numbers. **Whether the outside proof proves H1 or goes
  around it is not known here yet.**
- **Existence:** the existence of nice numbers in large bases is thereby established elsewhere (in Lean, for bases 2^k with k ≥ 3
  and 4 ∤ k, no explicit threshold): "69 is not the only nice number" (the author). No second nice number is known explicitly. Our
  searches at reachable bases are unaffected.
- **Among the twelve after this:** open, conjecture 4 only; conjecture 12 as before (settled in writing and by computation on our
  record; its Lean package is a check of the assembly, not a Lean proof).

"""
t = get(E); a = t.index("## BX.10 ")
files[E] = t[:a] + Z + t[a:]
LOG.append({"file": E, "line": t[:a].count("\n")+1, "old": "(none)", "new": "Z12.1 added above BX.10", "times": 1})

# ---------- README ----------
RM = "PUBLIC/README.md"
t = get(RM); a = t.index("Whether a second one exists in any base is open ("); b_ = t.index("nothing is proved about existence)", a) + len("nothing is proved about existence)")
old = t[a:b_]
new = ("A second one exists, proved elsewhere: an outside Lean proof of conjecture 1 (submitted by perfperfperf on 2026-12-23, accepted "
       "by the conjectures' author on 2026-12-24; not yet read or audited here; Z12.1) shows that every sufficiently large base 2^k "
       "with k ≥ 3 and 4 ∤ k has nice numbers, with no explicit threshold; no second nice number is known explicitly, and our "
       "searches at reachable bases are unaffected (our own conditional route to existence: [`OPEN.md`](OPEN.md) P13, `EX/`)")
LOG.append({"file": RM, "line": t[:a].count("\n")+1, "old": old, "new": new, "times": 1})
files[RM] = t[:a] + new + t[b_:]
rep(RM, "| open; no penalty seen at bases 30 and 32 |", "| proved in Lean elsewhere (large b = 2ᵏ, 4 ∤ k); accepted by the conjectures' author; not yet audited here |")
rep(RM, "| open; assessed, parked |", "| disproved as posed, in Lean, elsewhere; accepted by the author; not yet audited here |")
ST1 = ("- **Status (2026-12-24): proved in Lean elsewhere, not yet read or audited here; audit under way.** The user perfperfperf "
       "submitted a Lean 4 package on 2026-12-23 (`Niceness.conjecture_one : Niceness.conj1`, no hypotheses; 494 modules, plus 39 "
       "regenerated from the outside proof of conjecture 3); the conjectures' author built and kernel-checked it and accepted it "
       "(his repository " + REPO + ", `conjectures/submissions/1-perfperfperf/`). In his words: \"`Joint.finite_bounds` in "
       "`FiniteBound.lean` gives 11·M ≤ 25·Q₀\" (M the random-digit main term |A_b|·(b−1)·b!/b^b), \"so it also shows that every "
       "sufficiently large base 2^k with k ≥ 3 and 4 ∤ k has a nice number. … The threshold is not explicit, and no second nice "
       "number is exhibited.\" The package \"was developed with AI assistance\" (his words). This is not our result (Z12.1).\n"
       "- **Our record before the outside proof** (statements of what we have; where they say \"open\", that was the state before "
       "2026-12-24):\n")
rep(RM, "- **Status:** open; no penalty seen at bases 30 and 32.\n", ST1)
rep(RM, "Data at one base; the conjecture (large b = 2ᵏ) is open.", "Data at one base; the conjecture (large b = 2ᵏ) was open then.")
rep(RM, "Nothing about the counts Q₀, Q₁; conjecture 1 is open.", "Nothing about the counts Q₀, Q₁; conjecture 1 was open then.")
rep(RM, "and H1 is open, so conjecture 1 remains open ([`OPEN.md`](OPEN.md) P15, P13).",
        "and H1 is open, so on our record conjecture 1 remained open ([`OPEN.md`](OPEN.md) P15, P13).")
rep(RM, "- **Open:** the conjecture is a statement for large b = 2ᵏ; the counts at bases 30 and 32 (C8.1, C1.1) show no penalty, and a few percent is not excluded.",
        "- **Open before 2026-12-24 (our record):** the conjecture is a statement for large b = 2ᵏ; the counts at bases 30 and 32 (C8.1, C1.1) show no penalty, and a few percent is not excluded.")
ST2 = ("- **Status (2026-12-24): disproved as posed, in Lean, elsewhere; not yet read or audited here; audit under way.** From the outside "
       "proof of conjecture 1 (section 1), the conjectures' author compiled `not_conj2 : ¬ Niceness.conj2` on top of the package "
       "(his repository " + REPO + ", `conjectures/submissions/1-perfperfperf/corollaries/`). In his words: \"Conjecture 2 fails because a "
       "program that lists the nice numbers spends at least one step per number (`niceList_length_le_cost`), and there are more of them "
       "than conj2's cost allows\" (#nice ≥ b^(2L/3) in arbitrarily large bases). This is not our result (Z12.1).\n"
       "- **Our record before the outside proof** (statements of what we have; where they say \"open\", that was the state before "
       "2026-12-24):\n")
rep(RM, "- **Status:** open; assessed 2026-12-20 and parked (C2.1).\n", ST2)
rep(RM, "- **Open:** the meaningful targets are a larger c", "- **Open before 2026-12-24 (our record):** the meaningful targets are a larger c")
rep(RM, "**C2.1 (2026-12-20): an assessment, PARKED AS A JUDGMENT; status open.**", "**C2.1 (2026-12-20): an assessment, PARKED AS A JUDGMENT; status open then.**")
rep(RM, "Nothing unconditional follows: the routes in the record give no lower bound on the number of nice numbers in large bases, not even one",
        "Nothing unconditional followed on our record: its routes give no lower bound on the number of nice numbers in large bases, not even one (an unconditional one is now proved elsewhere, Z12.1)")

# ---------- RESULTS ----------
RS = "PUBLIC/RESULTS.md"
rep(RS, """  his page (2026-12-23, his commit `0fdccc5`) it listed 3, 5, 6 (both forms), 7, 8, 9, 10, 11 as settled (3, 7 and 11
  proved by zeolite311; the Lean proof of 3 was rebuilt and audited here, `Z3/AUDIT-LEAN.md`) and 12 as claimed
  settled by us and open there. 1, 2 and 4 are open.""",
"""  his page (2026-12-24, his commit `df752ab`) it listed 1, 2 (disproved as posed), 3, 5, 6 (both forms), 7, 8, 9, 10, 11
  as settled (1 and 2 by perfperfperf, in Lean, accepted by him and not yet read or audited here, Z12.1; 3, 7 and 11
  proved by zeolite311; the Lean proof of 3 was rebuilt and audited here, `Z3/AUDIT-LEAN.md`) and 12 as claimed
  settled by us and open there. 4 is open.""")

# ---------- OPEN ----------
O = "PUBLIC/OPEN.md"
UPD = ("*Update {DAY}:* obtained elsewhere on 2026-12-23/24 for bases 2^k, 4 ∤ k (Z12.1: an outside Lean proof of conjecture 1 and, from "
       "it, the refutation of conjecture 2 as posed; accepted by the conjectures' author; not yet read or audited here); what remains of "
       "this item is being worked out (`Z12/`).").replace("{DAY}", DAY)
rep(O, "- **(c) Conjecture 1.** The base-32 count", "- **(c) Conjecture 1.** " + UPD + " The base-32 count")
rep(O, "- **(g) Conjectures 1, 2 and 4** are open;", "- **(g) Conjectures 1, 2 and 4.** " + UPD + " Conjecture 4 stays open. Before it: conjectures 1, 2 and 4 were open;")
rep(O, "- **(P13) Existence of a nice number past conjecture 3.** *Target:*", "- **(P13) Existence of a nice number past conjecture 3.** " + UPD + " *Target:*")
rep(O, "- **(P15) The exterior with repeated labels (conjecture 1 beyond H1): done conditionally.** *Proved",
       "- **(P15) The exterior with repeated labels (conjecture 1 beyond H1): done conditionally.** " + UPD + " *Proved")
t = get(O); t2, n = re.subn(r"Updated 2026-12-2[1234] \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t); assert n == 1; files[O] = t2

# ---------- publish.py ----------
PP = "PUBLIC/publish.py"
rep(PP, '"W3/",   # wave 3 (2026-12-24): nothing recorded', '"W3/", "Z12/",   # wave 3 (2026-12-24): nothing recorded; Z12/: the outside proof of conjectures 1 and 2 (clone, brief, reports in progress)', log=False)
rep(PP, '"F12S.15", "SL.3", "TB.10", "BX.10",', '"F12S.15", "SL.3", "TB.10", "BX.10", "Z12.1",', log=False)

# ---------- LEDGER, JOURNAL, PLAN ----------
Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: Z12.1: conjectures 1 and 2 settled ELSEWHERE (outside Lean proof of conjecture 1 by perfperfperf; "
            "¬conj2 from it; accepted by the conjectures' author; not yet read or audited here; audit, reading and consequences under way in Z12/). "
            "Open among the twelve: 4 only; 12 as before. README rows 1, 2, sections, top; OPEN.md dated lines; RESULTS.md.** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J); i = t.index("## 2026-12-24:"); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 105):** rounds 103 and 104 published (`acf0fb2`, 04:14 UTC) and synced (04:15 UTC). "
    "Z12.1 recorded: conjectures 1 and 2 settled elsewhere (an outside Lean proof of conjecture 1, accepted by the conjectures' author about "
    "04:11 UTC; ¬conj2 from it), not yet read or audited here; open among the twelve: 4 only. README, OPEN.md, RESULTS.md brought to that state.\n\n") + t[j+1:]
PL = "PLAN-2026-12-23.md"
rep(PL, "## State (newest first)\n\n",
    "## State (newest first)\n\n"
    f"- **{ST} UTC (recorder round 105 done).** Z12.1 recorded; README rows 1, 2, sections 1, 2 and the top sentence; OPEN.md dated lines in\n"
    "  1(c), (g), P13, P15; RESULTS.md's list of settled conjectures; `Z12/` excluded; log `RECORDER-SCRATCH/clerk-2026-12-24c.md`; not pushed.\n\n", log=False)

for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r105_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG))
