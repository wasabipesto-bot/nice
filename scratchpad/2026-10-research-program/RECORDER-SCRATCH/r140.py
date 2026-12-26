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
"## Z12.6 The outside existence proof's dependency closure, read off the compiled environment: the block argument with q⁶ ∣ b (D10) and the statements D7 to D9 are outside it; 74 declarations in it consume the family b = 2^k or the prime 2, every one of a kind for which Z12.5 has a written odd replacement; the existence statement for odd prime-power bases is still NOT proved (ours; a MEASUREMENT by one agent with its own compiled Lean file; not checked by a second reader; nothing of the outside package modified or rebuilt) (2026-12-26 06:30–06:42:40 UTC; `Z12/N3-CLOSURE.md`, files `Z12/n3/`)\n"
"\n"
"- **Limits first.** One agent, one program, no second reader. The closure itself is exact; the classification of consumers\n"
"  is by a walk of proof terms that sees a hypothesis only by its type at a binder: a use through a structure field is seen\n"
"  only where the field is bound to a variable, and a fact about 2 inside `decide` or `norm_num` with no binder (a literal\n"
"  `24 ≤ 2^5`) is not seen. Consumers were matched to Z12.5's tables by name and module, eleven of them only by module or by\n"
"  count, not by re-reading every proof. Three consumers are in the conjectures' author's corollary files, which Z12.5 did not\n"
"  read; their kinds (A10 and A14) are ones Z12.5's Lemmas 2.3 and 2.4 and its A12 treatment replace. The port estimate is an\n"
"  estimate [J], not a measurement of work done. Nothing is proved at any odd base; no Lean version for b = p^a exists.\n"
"- **The measurement [C]** (`Z12/n3/N3Closure.lean`, ours, proves nothing; compiled against the audit's build on eventeo, read\n"
"  only, nothing rebuilt). Closures (type and value constants, transitively, the audit's method): `every_large_base` (a nice\n"
"  number in every large 2^k) 58,831 constants, of them 7,666 of the package's 17,462 declarations (44 %) in 466 modules, 40,502\n"
"  source lines in its 4,601 named declarations; `many_nice` 7,626; `eventual_bounds` 7,581; `finite_bounds` 210 in 11 modules;\n"
"  `conjecture_one` 7,696 in 469 modules. The two big counts equal the audit's (7,666 and 7,696).\n"
"- **The consumers** (the report's §2). 74 declarations of the existence closure consume the family (membership, `Even`/`Odd`\n"
"  of a variable, `Dyadic`, or an equation x = 2^y), 1,873 source lines: 71 listed in Z12.5's tables (11 of them only by module\n"
"  or count), 3 not listed (`A_pos` and `digitSum_of_dvd` of the author's SievePos, kind A10; `many_nice` of the author's\n"
"  Corollaries, kind A14), 0 of an unlisted kind. Excluded as not about b (read): 21 declarations with `Even` of a term and four\n"
"  equations `2^_` not about b. Also 2-adic without such a binder: `dyadic_split` and nine LowFourier statements (D3 and Lemma\n"
"  2.8, 218 lines).\n"
"- **D7 to D10 are out of every closure** (the report's §3). D7 (`AuxParameters`): 0 declarations. D8 (`guard_bounds`,\n"
"  `power_phase`, `phase_decay`, `combined`): out. D9 (`separated`, `cancel_two` of AuxSquare): out. D10: `AuxInclusion` 0 of 239\n"
"  declarations; `divisor_rate`, `loss_dichotomy` and the modules `AuxAvoidance`, `AuxComparison`, `AuxReserved`, `AuxUntwisted`\n"
"  in no closure. So the block argument with q⁶ ∣ b is not needed, and the question of a q with q⁶ ∣ b at b = p^a, a ≤ 5, does not\n"
"  arise. The only sub-digit scales consumed are q³ ∣ b in LowStart and LowArithmetic (A6 to A8, D1), which Z12.5's Lemma 2.7\n"
"  replaces.\n"
"- **Correction to Z12.5.** The trio `hist_swap`, `inventory_sum`, `inventory_weight` (row A12, which Z12.5's report marks \"not\n"
"  needed\") IS in the closure of `every_large_base`, and `hist_swap` and `inventory_sum` are in the 210-declaration closure of\n"
"  `finite_bounds`, whose statement takes `Even b`. Mathematically Z12.5 may be right that the pandigital target needs no\n"
"  parity, but a port cannot drop them: `finite_bounds` and the three must be restated for the pandigital target (or split by\n"
"  target). A restatement, not a new argument [J].\n"
"- **The port estimate** [J on measured counts]: 216 named declarations of the closure carry the family, a power-of-2 equation,\n"
"  `Even` or `Odd` in their type (63 consumers; 153 only pass the hypothesis on), plus 11 statements about divisibility by powers\n"
"  of 2 (218 lines) and three definitions; the 74 consumers' proofs touched; about 290 declarations restated, 74 to 85 of them\n"
"  with new or adapted proofs, about 2,100 lines of proof and 300 of signatures, about 6 % of the closure's 40,502 lines. The\n"
"  first three leaves in port order: the denominators A1 to A4 (Lemma 2.5); the low initialisation A6 to A8 with D1 (Lemma 2.7,\n"
"  the only leaf with a new argument); the bands and sieve A9, A10 with the author's `A_pos` (Lemmas 2.2 to 2.4; p ≠ 5 first).\n"
"- **What it changes.** Of Z12.5's list of what is missing, M2 (which of D7 to D10 are needed) is settled: none is, and the\n"
"  missing odd replacement for D10 is no longer an obstacle. M1, M3, M4 and M5 stand (M6, the refereeing of the ten lemmas, was\n"
"  done in Z12.5). The route named in Z12.5's report §4.2, the generalisation in Lean, is the next step and is in work here\n"
"  (a design; nothing of it is recorded). No nice number is proved at any odd base.\n"
"- **Slips.** One failed compile (39 s under the lock); the first run's flagging counted nested quantifier ranges as\n"
"  consumers, corrected in a second run, both outputs kept (`n3-decls.tsv`, `n3-direct.tsv`).\n"
"\n")
t = get(E); i = t.index("## C4.21 "); files[E] = t[:i] + ENTRY + t[i:]
LOG.append({"file": E, "line": t[:i].count("\n") + 1, "old": "", "new": "entry Z12.6 inserted at the top", "times": 1})
P1 = f" [{DAY}: D7 to D10 are outside the closure of the existence theorem, Z12.6]"
rep(E, "M2, which further statements of that layer\n  are needed (D7 to D10), undetermined by text;",
       "M2, which further statements of that layer\n  are needed (D7 to D10), undetermined by text" + P1 + ";")
rep(E, "which for b = p or p² has no analogue and no\n  replacement yet;", "which for b = p or p² has no analogue and no\n  replacement yet" + P1 + ";")

OP = "PUBLIC/OPEN.md"
rep(OP, "In work here since 2026-12-26: the odd admissible prime powers of P13 (a measurement of\n  what the outside existence proof uses; nothing recorded).",
        "In work here since 2026-12-26: existence at odd admissible prime powers\n  (P13): the design of a Lean version of the outside existence proof for b = p^a; recorded so far: the measurement Z12.6.")
rep(OP, "Nearest: the odd\n   admissible prime powers (the lemmas M1 to M5 and an odd replacement for the argument D10); then b = 2q.",
        "Nearest: the odd\n   admissible prime powers: the argument D10 is not used by the existence theorem (Z12.6); what is missing is M1, M3, M4, M5\n"
        "   of Z12.5, which a Lean version for b = p^a would settle at once; in work here; then b = 2q.")
rep(OP, "missing: M1 to M5 of\n  `Z12/N2-ODD-PRIME-POWERS.md` §4.2 and the argument D10 with q⁶ | b, which has no odd replacement);",
        "missing: M1, M3, M4, M5 of\n  `Z12/N2-ODD-PRIME-POWERS.md` §4.2 (M2 settled by the measurement Z12.6: the argument D10 with q⁶ | b and D7 to D9 are not in\n"
        "  the closure of the existence theorem; the swap labels of row A12 are, and need a restatement); a Lean version for b = p^a is in\n  design here);")
t = get(OP); new2 = re.sub(r"Updated 2026-12-\d\d \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t, count=1); assert new2 != t; files[OP] = new2

PP = "PUBLIC/publish.py"
rep(PP, '("Z12/n2/interface.py", "Z12/n2/interface.py"),', '("Z12/N3-CLOSURE.md", "Z12/N3-CLOSURE.md"), ("Z12/n3", "Z12/n3"),   # Z12.6 (names and flags only; not BRIEF-N3, not N5)\n    ("Z12/n2/interface.py", "Z12/n2/interface.py"),', log=False)
rep(PP, '"C4.21", "C4.22", "F12S.23"', '"C4.21", "C4.22", "Z12.6", "F12S.23"', log=False)
LOG.append({"file": PP, "line": 0, "old": "", "new": "COPY Z12/N3-CLOSURE.md, Z12/n3; ID Z12.6", "times": 1})

Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: Z12.6 recorded (the outside existence proof's dependency closure, computed by one program, not refereed: D7 to D10 outside it, 74 consumers of b = 2^k all of kinds Z12.5 replaces, a correction to Z12.5's row A12; existence at odd prime powers NOT proved).** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J); i = t.index("## 2026-12-26:"); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 140):** Z12.6 recorded (the measurement N3: D7 to D10 outside the closure, 74 consumers of known kinds, the A12 correction; computed, one program); "
    "pointers in Z12.5; OPEN 1(e), block item 3, P13; its files lifted; not pushed.\n\n") + t[j+1:]
PL = "PLAN-2026-12-23.md"
rep(PL, "## State (newest first)\n\n",
    "## State (newest first)\n\n"
    f"- **{ST} UTC, {DAY} (recorder round 140 done).** Z12.6 recorded; two dated pointers in Z12.5; OPEN (1(e), block item 3, P13);\n"
    "  COPY `Z12/N3-CLOSURE.md`, `Z12/n3/`; log `RECORDER-SCRATCH/clerk-2026-12-26e.md`; not pushed.\n\n", log=False)
for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r140_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG))
