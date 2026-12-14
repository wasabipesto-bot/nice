import sys
P="/home/claude/projects/nice/scratchpad/2026-10-research-program/"
def rep(f, old, new, count=1):
    p=P+f; s=open(p,encoding="utf-8").read()
    n=s.count(old)
    if n!=count: sys.exit(f"{f}: {n} occurrences of {old[:70]!r}")
    s=s.replace(old,new); open(p,"w",encoding="utf-8").write(s)

RA=("**Addendum 2026-12-14 (range A, run 19:04–20:17 UTC; `PUSH24/XII13/rangeA/`): 3,700,000 ≤ M < 10,819,336 computed "
"and verified.** The class-restricted prober of Theorem R(a) (the author's programs unmodified, parameters only; "
"sha256 in `sha256.programs`) covered every prime 3,700,000 ≤ M < 10,819,336 (451,955 primes): 146,408,090 digits of "
"the 158 classes with 3 ∤ x listed by Proposition A at 3,700,000, and 3,221,664 digits of the six classes with 3 | x "
"on the 268,525 primes M < 7,875,024; every digit-end decided by an exhibited collision inside E = ⌈7m/100⌉, none "
"undecided (`merged.summary`). Verification by separate code (`ver.c`, sharing no code with the prober): the same "
"prime counts by its own sieve; its own digit lists on 3,020 primes, no mismatch; exact ends on 1,513 primes including "
"both ends of the range, none reaching ⌈7m/100⌉ (largest 0.00097·m); 74,912 sampled witnesses re-checked, none "
"wrong. Per the run's README, the proof of Theorem R in this range uses (H), Proposition A at 3,700,000, Theorem A3 at "
"7/100 only above 7,875,024, (S1) and Theorem D, and nothing else. **So under (H), and with Theorem E of C12.15 "
"giving (H), the family b − 1 = 3·prime is closed for every prime M ≥ 3,700,000.** Not covered: 333,334 ≤ M < "
"3,700,000 (234,732 primes, all digits), inside the exact run to 16,000,000 in progress, which reaches M = 5,333,333. "
"Not checked by a second reader: the run README's §1 reasoning (it restates Theorem R as checked in `CHECK.md`).")

# EXPERIMENTS.md
f="EXPERIMENTS.md"
rep(f,"## C12.16 Conjecture 12 for b = 3M + 1, M prime ≥ 10,819,336: Theorems R, D and C, written and checked once, with computations; 333,334 ≤ M < 10,819,336 not yet computed (2026-12-14 17:05–19:05 UTC;",
      "## C12.16 Conjecture 12 for b = 3M + 1, M prime ≥ 3,700,000: Theorems R, D and C, written and checked once, with computations (range A to 10,819,336 added 20:17 UTC); 333,334 ≤ M < 3,700,000 not yet computed (2026-12-14 17:05–20:17 UTC;")
old_state=("- **State:** for b − 1 = 3·prime the conjecture is closed for M ≥ 10,819,336 (Theorem C with the bridge, resting on Theorem E of `PUSH24/XII12` and Theorem 3 of `PUSH24/XII8`) and for M ≤ 333,333 (the exact run to 10⁶); not covered: 333,334 ≤ M < 10,819,336 (two computations: a class-restricted prober for 3,700,000 ≤ M < 10,819,336, being run now; all digits below 3,700,000, which the exact run to 16,000,000 in progress will cover up to M = 5,333,333), so")
new_state=("- "+RA+"\n- **State** (updated 20:17 UTC): for b − 1 = 3·prime the conjecture is closed for M ≥ 3,700,000 (Theorem C with the bridge from 10,819,336, range A below it; resting on Theorem E of `PUSH24/XII12` and Theorem 3 of `PUSH24/XII8`) and for M ≤ 333,333 (the exact run to 10⁶); not covered: 333,334 ≤ M < 3,700,000 (all digits; the exact run to 16,000,000 in progress will cover up to M = 5,333,333), so")
rep(f,old_state,new_state)
rep(f,"9·prime from 10⁶; 3·prime from 10,819,336). Conjecture 12 itself stays open: the rang",
      "9·prime from 10⁶; 3·prime from 3,700,000). Conjecture 12 itself stays open: the rang")
rep(f,"  repository's `Niceness.conj12`; B did not check the Lean files or run the scripts; neither needed pull request 2.\n",
      "  repository's `Niceness.conj12`; B did not check the Lean files or run the scripts; neither needed pull request 2.\n"
      "- **Referee C** (`CHECK-C.md`, 19:29–20:09 UTC, code `C/`; a third reading of §3.1–§3.2 and their use in §4, written\n"
      "  before the two reports were opened): no ERROR; nine GAPs of the terse kind, each supplied in one or two lines; six\n"
      "  SLIPs; its experiments on 70 real two-run words (b ≈ 30–46, 10³, 10⁴, 10⁵) and forced cube blocks at b ≈ 2·10⁷ and\n"
      "  2·10⁸ found no violation. It does not cover §5, the label count of §2, the mean of f, or the Lean files as compiled\n"
      "  objects, so the label stays \"checked twice\".\n")

# FOR-DAN.md
f="DAN12/FOR-DAN.md"
rep(f,"**The bases b = 3M + 1, M prime ≥ 10,819,336: conjecture 12 holds (written proofs, each checked once, with",
      "**The bases b = 3M + 1, M prime ≥ 3,700,000: conjecture 12 holds (written proofs, each checked once, with")
old=("sample, the ranges below 10,819,336. The state: for b − 1 = 3·prime the conjecture is closed for M ≥ 10,819,336\n"
"(Theorem C with the bridge, resting on Theorem E of `PUSH24/XII12` and Theorem 3 of `PUSH24/XII8`) and for M ≤ 333,333\n"
"(the exact run to 10⁶); not covered: 333,334 ≤ M < 10,819,336 (two computations: a class-restricted prober for\n"
"3,700,000 ≤ M < 10,819,336, being run now; all digits below 3,700,000, which the exact run to 16,000,000 in progress\n"
"will cover up to M = 5,333,333), so")
assert open(P+f,encoding="utf-8").read().count(old)==1, "fordan state"
new=("sample, the ranges below 10,819,336. "+RA.replace("**Addendum 2026-12-14 (range A","**Added 2026-12-14 (range A")+
" The state: for b − 1 = 3·prime the conjecture is closed for M ≥ 3,700,000\n"
"(Theorem C with the bridge from 10,819,336, range A below it; resting on Theorem E of `PUSH24/XII12` and Theorem 3 of\n"
"`PUSH24/XII8`) and for M ≤ 333,333 (the exact run to 10⁶); not covered: 333,334 ≤ M < 3,700,000 (all digits; the\n"
"exact run to 16,000,000 in progress will cover up to M = 5,333,333), so")
rep(f,old,new)
rep(f,"3M for every prime M ≥ 10,819,336 (Theorems E, R, D, C and computations, checked once; M ≤ 333,333 by the run to 10⁶; 333,334 ≤ M < 10,819,336 not yet computed)",
      "3M for every prime M ≥ 3,700,000 (Theorems E, R, D, C and computations, checked once; M ≤ 333,333 by the run to 10⁶; 333,334 ≤ M < 3,700,000 not yet computed)")
rep(f,"for b − 1 = 3·prime proved (written, checked once) when (b − 1)/3 ≥ 10,819,336, with 333,334 ≤ (b − 1)/3 < 10,819,336 not run",
      "for b − 1 = 3·prime proved (written, checked once) when (b − 1)/3 ≥ 3,700,000, with 333,334 ≤ (b − 1)/3 < 3,700,000 not run")
rep(f,"for every base b = 3M + 1 with M prime ≥ 10,819,336 (written proofs checked once, with\ncomputations; `PUSH24/XII12/`, `PUSH24/XII13/`), the bases with 333,334 ≤ M < 10,819,336 not yet computed",
      "for every base b = 3M + 1 with M prime ≥ 3,700,000 (written proofs checked once, with\ncomputations; `PUSH24/XII12/`, `PUSH24/XII13/`), the bases with 333,334 ≤ M < 3,700,000 not yet computed")
rep(f,"9·prime from 10⁶; 3·prime from\n10,819,336). Conjecture 12 itself stays open",
      "9·prime from 10⁶; 3·prime from\n3,700,000). Conjecture 12 itself stays open")
rep(f,"with the conjectures repository's Lean statement. Conjecture 12 is thereby reduced",
      "with the conjectures repository's Lean statement. A third reading of §3.1–§3.2 and their use in §4\n"
      "(`contrib-checks/pr4/CHECK-C.md`, by a reader who had not seen the two reports) found no error, supplied nine one-line\n"
      "steps and saw no violation in its own experiments on 70 real two-run words; it does not cover the rest, so the label\n"
      "stays \"checked twice\". Conjecture 12 is thereby reduced")

# DAN12/README.md
f="DAN12/README.md"
rep(f,"C12.16 (checked once, with computations): no nice two-run root for b = 3M + 1, M prime ≥ 10,819,336** (Theorems R, D, C + bridge; under Theorem E); 333,334 ≤ M < 10,819,336 not yet computed.",
      "C12.16 (checked once, with computations): no nice two-run root for b = 3M + 1, M prime ≥ 3,700,000** (Theorems R, D, C + bridge + range A, verified by separate code; under Theorem E); 333,334 ≤ M < 3,700,000 not yet computed.")
rep(f,"Log (newest first):\n","Log (newest first):\n- 2026-12-14 20:21 UTC: **C12.16 extended**: range A run, 3,700,000 ≤ M < 10,819,336, no digit-end undecided, verified by separate code; #12 for 3·prime now from M ≥ 3,700,000; 333,334 ≤ M < 3,700,000 not yet computed. C12.17: third reading of §3–§4 (CHECK-C), no error; label stays checked twice.\n")

# PUBLIC/README.md
rep("PUBLIC/README.md","3·prime with m/3 ≥ 10,819,336","3·prime with m/3 ≥ 3,700,000")

# OPEN.md
f="PUBLIC/OPEN.md"
rep(f,"- **(b) Conjecture 12, b − 1 = 3·prime.** Proved for m/3 ≥ 10,819,336 (`PUSH24/XII12/`, `PUSH24/XII13/`); the\n  finite range below is being computed here.",
      "- **(b) Conjecture 12, b − 1 = 3·prime.** Proved for m/3 ≥ 3,700,000 (`PUSH24/XII12/`, `PUSH24/XII13/`); the bases\n  below (333,334 ≤ m/3 < 3,700,000, all digits) are inside the exact run to 16,000,000 in progress.")
rep(f,"Updated 2026-12-14 19:38 UTC.","Updated 2026-12-14 20:21 UTC.")

# publish.py
f="PUBLIC/publish.py"
rep(f,'("PUSH24/XII13", "PUSH24/XII13"),   # every file under 0.2 MB; __pycache__ and binaries skipped',
      '("PUSH24/XII13", "PUSH24/XII13"),   # rangeA merged S lines (gz, 15 + 8 MB) excluded: EXCLUDE_PREFIXES; __pycache__ and binaries skipped')
rep(f,'"ADVISOR/2026-12-14-c12smooth-tests/ev/", "ADVISOR/2026-12-14-c12smooth2-tests/ev/")',
      '"ADVISOR/2026-12-14-c12smooth-tests/ev/", "ADVISOR/2026-12-14-c12smooth2-tests/ev/",\n                    "PUSH24/XII13/rangeA/merged.t")')
print("ok")
