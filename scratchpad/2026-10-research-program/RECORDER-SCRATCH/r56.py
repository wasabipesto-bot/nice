import sys, pathlib, re
R = pathlib.Path("/home/claude/projects/nice/scratchpad/2026-10-research-program")
ST = sys.argv[1]
files = {}
def get(p):
    if p not in files: files[p] = (R/p).read_text()
    return files[p]
def rep(p, old, new, n=1):
    t = get(p); c = t.count(old)
    assert c == n, (p, old[:70], c)
    files[p] = t.replace(old, new)
def rrep(p, pat, new, n=1):
    t = get(p); t2, c = re.subn(pat, new, t)
    assert c == n, (p, pat[:70], c); files[p] = t2
# whitespace-flexible pattern from a phrase
def flex(s): return r"\s+".join(re.escape(w) for w in s.split())
OLD47 = "d = 4: P ≥ 36,000,000 (contributed); d = 7: P ≥ 3,603,600 (contributed);"
NEW47 = "d = 4: P ≥ 4,000,000 (contributed); d = 7: 7P ≥ 16,000,000, i.e. P ≥ 2,285,741 (contributed);"
COND = (" Once the exact run to 16,000,000 is complete and merged, it covers the primes below these two\n"
        "thresholds (P ≤ 3,999,999 for d = 4, P ≤ 2,285,714 for d = 7), so d = 4 and d = 7 would then be closed for every\n"
        "prime; until then 250,000 ≤ P < 4,000,000 (d = 4) and 142,857 < P < 2,285,715 (d = 7) are open.")
E = "EXPERIMENTS.md"
HDR = "interleaved A/B, ≥3 rounds, median and spread per scenario, no scenario −2 %.\n\n"
TR = lambda rests, lean: ("- **Trust:** a written proof by an outside contributor, read twice independently here (one referee from the text,\n"
    f"  {lean}; one from the earlier text and its foundations), no gap; the contributed scripts were not run; not\n"
    "  formalised (the contributed Lean file proves auxiliary facts only); no human has read it. It rests on our earlier\n"
    f"  written results: {rests}. Contributed by Lumen.\n")
e33 = """## C12.33 Conjecture 12, b − 1 = 7·P: no nice two-run number for every prime P with 7P ≥ 16,000,000 (P ≥ 2,285,741); lowers C12.28's threshold to the boundary of the exact run: a contributed written proof (Lumen, pull request 42), checked twice here (2026-12-15, checks to 10:24 UTC; `contrib/lumen/seven-bridge/`, `contrib-checks/pr42/`)

- **Theorem** (the referees' statement): for every prime P with 7P ≥ 16,000,000 (P ≥ 2,285,715; the smallest is
  2,285,741), m = 7P, b = 7P + 1: every digit 1 ≤ x ≤ m − 1 has J(x), K(x) < m/10; hence no nice two-run number in base
  7P + 1, by the closing argument of Theorem U (S7 §5; Corollary 7 not needed). It settles (O7) for these P; no class is
  left out.
- **What follows (a conditional):** the exact run to 16,000,000 covers exactly P ≤ 2,285,714 for d = 7; once it is
  complete and merged, cofactor seven is closed for every prime. Until then 142,857 < P < 2,285,715 is open.
- **Binding inequalities:** √m/T < .005001 (.0049999855 at the smallest prime, relative margin 2·10⁻⁴); next the
  Lemma R count, 1.0130 against 1 + 8/√P = 1.0053.
- **Referee A** (`CHECK-A.md`; `Margin.lean` compiled) and **referee B** (`CHECK-B.md`, from S7 at the new size):
  PROVED AS STATED, no gap; two cosmetic slips each.
""" + TR("the inputs of pull request 32 (C12.28): [C12], Lemmas 1–8 of `PUSH24/XII5/`, Theorem W of `PUSH24/XII9/`, Lemma R of `PUSH24/XII7/`; and its text S7 as checked there",
         "with the contributed Lean file (floor facts and the count inequality) compiled") + "\n"
e32 = """## C12.32 Conjecture 12, b − 1 = 4·P: no nice two-run number for every prime P ≥ 4,000,000; lowers C12.29's threshold from 36,000,000: a contributed written proof (Lumen, pull request 40), checked twice here (2026-12-15, checks to 10:25 UTC; `contrib/lumen/four-bridge/`, `contrib-checks/pr40/`)

- **Theorem** (the referees' statement): for every prime P ≥ 4,000,000, m = 4P, b = 4P + 1: every digit 1 ≤ x ≤ m − 1 has
  J(x), K(x) < P/2 + 140 if x is even and J(x), K(x) < 3P/10 − 150 if x is odd. With Corollary 4 of `PUSH24/XII14/` and
  [C12], no nice two-run number in base 4P + 1 for every prime P ≥ 4,000,000; this settles (O4) there. The exact run is
  not a premise.
- **Binding inequality:** 49·35³ + 5³·121² = 3,931,000 < P (the argument closes from 3,931,001; the claim recorded is
  4,000,000). New: a parity saving in the Fourier mass for odd digits, the median step with the W weights kept, and
  sharper Fourier masses.
- **Open for d = 4:** primes 250,000 ≤ P < 4,000,000, until the exact run to 1.6·10⁷ is complete (it covers exactly
  P ≤ 3,999,999).
- **Referee A** (`CHECK-A.md`; `Bridge.lean` compiled) and **referee B** (`CHECK-B.md`, from the text of pull request 34
  and its foundations; Lean not compiled, by assignment): PROVED AS STATED, no gap; expository slips. They count the
  "six intervals" slip differently (A: up to 10 pieces; B: at most 5 runs); harmless either way.
""" + TR("pull request 34's text (C12.29) as checked there, Lemmas 3–8 of `PUSH24/XII5/` and Lemma R of `PUSH24/XII7/` (cited, not re-proved), Corollary 4 of `PUSH24/XII14/` and [C12]",
         "with the contributed Lean file (auxiliary identities) compiled") + "\n"
rep(E, HDR, HDR + e33 + e32)
rep(E, "  slips only. Thin margins noted: 0.004 at the threshold; |d₀| ≤ 0.639 holds by 2.5·10⁻⁴.\n",
    "  slips only. Thin margins noted: 0.004 at the threshold; |d₀| ≤ 0.639 holds by 2.5·10⁻⁴.\n- **Threshold lowered** (2026-12-15): to 7P ≥ 16,000,000 by C12.33.\n")
rep(E, "  V(0) ≤ 1) is used but not stated there, an immediate extension to be written out; others harmless.\n",
    "  V(0) ≤ 1) is used but not stated there, an immediate extension to be written out; others harmless.\n- **Threshold lowered** (2026-12-15): to P ≥ 4,000,000 by C12.32.\n")
rrep(E, flex(OLD47), NEW47)
rep(E, "- **Addendum** (2026-12-15, C12.28–C12.30, contributed by Lumen, each checked twice)",
    f"- **Addendum** (2026-12-15, C12.28–C12.30 and, updated {ST} UTC, C12.32, C12.33; contributed by Lumen, each checked twice)")
rrep(E, flex("writing except d = 1; the ranges of P below each threshold are open except where the exact runs reach.") + r"\n\n## C5\.6",
     "writing except d = 1; the ranges of P below each threshold are open except where the exact runs reach." + COND.replace("\n", "\n  ") + "\n\n## C5.6")
F = "DAN12/FOR-DAN.md"
rrep(F, flex(OLD47), NEW47)
rep(F, """`PUSH24/XII9/` Theorem W for d = 7, Corollaries 4 and 8 of `PUSH24/XII14/`, [C12]); the contributed scripts were not
run; not formalised; no human has read them.""", """`PUSH24/XII9/` Theorem W for d = 7, Corollaries 4 and 8 of `PUSH24/XII14/`, [C12]); the contributed scripts were not
run; not formalised; no human has read them. **Lowered the same day (pull requests 40 and 42, each read twice, no gap):**
d = 4 from P ≥ 4,000,000 (`contrib/lumen/four-bridge/`; the argument closes from 3,931,001) and d = 7 for every prime
with 7P ≥ 16,000,000 (`contrib/lumen/seven-bridge/`), as stated in the summary above.""" + COND)
rep(F, "C12.30, C12.31, C8.2,", "C12.30, C12.31, C12.32, C12.33, C8.2,")
D = "DAN12/README.md"
rep(D, "C12.31 (contributed, checked twice): an end bound for the ±24 class of 8P; settles nothing of (O8) by itself.",
    "C12.31 (contributed, checked twice): an end bound for the ±24 class of 8P; settles nothing of (O8) by itself. **C12.32, C12.33 (2026-12-15, contributed by Lumen, each checked twice): d = 4 lowered to P ≥ 4,000,000 and d = 7 to 7P ≥ 16,000,000; once the exact run to 16,000,000 is complete and merged, d = 4 and d = 7 would be closed for every prime.**")
rep(D, "Log (newest first):\n", f"Log (newest first):\n- 2026-12-15 {ST} UTC: **C12.32, C12.33 recorded** (Lumen, PRs 40, 42; each checked twice): #12 for 4P from P ≥ 4,000,000 and 7P from 7P ≥ 16,000,000, down to the boundary of the exact run.\n")
P = "PUBLIC/README.md"
rep(P, "3: 3,700,000; 4: 36,000,000; 7: 3,603,600; 8: 200,000,000;", "3: 3,700,000; 4: 4,000,000; 7: 2,285,741 (7P ≥ 16,000,000); 8: 200,000,000;")
rep(P, "[`contrib/lumen/eight-24/`](contrib/lumen/eight-24/) |", "[`contrib/lumen/eight-24/`](contrib/lumen/eight-24/), [`contrib/lumen/four-bridge/`](contrib/lumen/four-bridge/), [`contrib/lumen/seven-bridge/`](contrib/lumen/seven-bridge/) |")
rep(P, "and an end bound for one class of base 8·prime + 1 (`contrib/lumen/eight-24/`, checked twice here). All eighteen contributed by Lumen.",
    "and an end bound for one class of base 8·prime + 1 (`contrib/lumen/eight-24/`, checked twice here), the thresholds for 4·prime and 7·prime lowered to the boundary of the exact run (`contrib/lumen/four-bridge/`, `contrib/lumen/seven-bridge/`, each checked twice here). All twenty contributed by Lumen.")
O = "PUBLIC/OPEN.md"
rep(O, """- **(d) Conjecture 12, cofactor 4 below the contributed threshold: claimed (issue 39, the contributor Lumen,
  `contrib/lumen/four-bridge`).** 4,000,000 ≤ P < 36,000,000 for b − 1 = 4P, once the exact run to 16,000,000 returns
  (item 2(m)).""", """- **(d) Conjecture 12, cofactor 8 down to P ≥ 2,000,000 (8P ≥ 16,000,000): claimed (issue 43, the contributor Lumen,
  branch `contrib/lumen/eight-bridge`).** Item 2(m). (Issues 39 and 41, cofactors 4 and 7, were delivered as pull
  requests 40 and 42, checked, and closed.)""")
rep(O, """  not part of (O8) (`contrib/lumen/eight-24/`; C12.31).
""", """  not part of (O8) (`contrib/lumen/eight-24/`; C12.31).
- **Conjecture 12, b − 1 = 4·prime down to 4,000,000** (contributed by Lumen, pull request 40, checked twice here:
  `contrib-checks/pr40/`): (O4), and no nice two-run number, for every prime P ≥ 4,000,000 (`contrib/lumen/four-bridge/`;
  C12.32).
- **Conjecture 12, b − 1 = 7·prime down to 7P ≥ 16,000,000** (contributed by Lumen, pull request 42, checked twice here:
  `contrib-checks/pr42/`): no nice two-run number for every prime P ≥ 2,285,741 (`contrib/lumen/seven-bridge/`; C12.33).
""")
rep(O, """- **(m) Conjecture 12, the cofactors d = 4, 7, 8 below their thresholds.** (O4), (O7), (O8) of `PUSH24/XII14/PROOF.md` §6
  are done above P ≥ 36,000,000, 3,603,600 and 200,000,000 (contributed, checked twice: C12.29, C12.28, C12.30). Open:
  the gaps below them: d = 4: 4,000,000 ≤ P < 36,000,000 once the run to 16,000,000 returns (claimed, issue 39,
  section 1(d)); d = 7: below 3,603,600 outside the exact runs; d = 8: P₀(8) ≈ 1.89·10⁶ ≤ P < 2·10⁸ (item (a)); and
  Lean for any of them.""", """- **(m) Conjecture 12, the cofactors d = 4, 7, 8 below their thresholds.** (O4), (O7), (O8) of `PUSH24/XII14/PROOF.md` §6
  are done for P ≥ 4,000,000 (d = 4), 7P ≥ 16,000,000 (d = 7) and P ≥ 200,000,000 (d = 8) (contributed, checked twice:
  C12.32, C12.33, C12.30). Open: d = 4: 250,000 ≤ P < 4,000,000 and d = 7: 142,857 < P < 2,285,715, both inside the
  exact run to 16,000,000 (section 1(b)), so closed for every prime once that run is complete and merged; d = 8:
  125,000 ≤ P < 200,000,000 (P < 2,000,000 inside that run; 2,000,000 ≤ P < 2·10⁸ claimed, section 1(d); item (a));
  and Lean for any of them. The other cofactors' open ranges: d = 1, 3, 9 in sections 1(a), 1(b); d ≥ 11 below P₀(d).""")
rep(O, "Settled for every prime P ≥ 200,000,000 (contributed,\n  C12.30). Open: (O8) of `PUSH24/XII14/PROOF.md` §6 for P₀(8) ≈ 1.89·10⁶ ≤ P < 2·10⁸, and the primes below P₀(8) that\n  the exact runs do not reach.",
    "Settled for every prime P ≥ 200,000,000 (contributed,\n  C12.30). Open: 125,000 ≤ P < 2·10⁸ ((O8) of `PUSH24/XII14/PROOF.md` §6 for P ≥ P₀(8) ≈ 1.89·10⁶; P < 2,000,000 inside\n  the exact run to 16,000,000; 2,000,000 ≤ P < 2·10⁸ claimed, section 1(d)).")
t = get(O); t2, n = re.subn(r"Updated 2026-12-15 \d\d:\d\d UTC\.", f"Updated 2026-12-15 {ST} UTC.", t); assert n == 1; files[O] = t2
C = "PUBLIC/CONTRIBUTING.md"
rep(C, "The contributor is credited by the name they give.",
    "The contributor is credited by the name they give. Pull requests and claims are processed in two batches a day (about 05:41 and 17:41 UTC), so a submission may wait some hours for its merge and its referees.")
PP = "PUBLIC/publish.py"
rep(PP, """                    "contrib-checks/ASSIGNMENTS-2026-12-15.md", "contrib-checks/ASSIGNMENTS-2026-12-15b.md",
                    "contrib-checks/pr40/", "contrib-checks/pr42/")""", """                    "contrib-checks/ASSIGNMENTS-2026-12-15.md", "contrib-checks/ASSIGNMENTS-2026-12-15b.md")""")
rep(PP, '"C12.31"', '"C12.31", "C12.32", "C12.33"')
L = "LEDGER.md"
rep(L, "open: d = 4, 7, 8 (an outside claim on 7, issue 31), small primes for every d,",
    "d = 4, 7, 8 contributed from explicit thresholds (C12.28–C12.33: 4P from P ≥ 4,000,000, 7P from 7P ≥ 16,000,000, 8P from P ≥ 2·10⁸); open: small primes for every d (4P and 7P inside the run to 1.6·10⁷; 8P down to 2·10⁶ claimed, issue 43),")
t = get(L); lines = t.split("\n")
for i, l in enumerate(lines):
    if l.startswith("| XII-3 |"):
        assert l.endswith("| 2026-12-15 05:44 UTC |"); lines[i] = l[:-len("05:44 UTC |")] + f"{ST} UTC |"
    if l.startswith("| C12 |"):
        assert l.endswith(" |"); lines[i] = l[:-2] + f" {ST} UTC: every cofactor has an explicit threshold (C12.23, C12.28–C12.33). |"
files[L] = "\n".join(lines)
J = "JOURNAL.md"
t = get(J); i = t.index("## 2026-12-15, 05:44 UTC: cycle 36"); j = t.index("\n\n", i)
files[J] = t[:j] + f"\n\n- **Since this entry (recorder, to {ST} UTC):** contributed by Lumen and checked twice each: conjecture 12 for b − 1 = 7P (C12.28, then C12.33: 7P ≥ 16,000,000), 4P (C12.29, then C12.32: P ≥ 4,000,000) and 8P (C12.30: P ≥ 2·10⁸, unconditional), and an end bound for one class of 8P (C12.31). Every cofactor of b − 1 = d·prime now has an explicit threshold; once the exact run to 1.6·10⁷ is complete and merged, d = 4 and d = 7 would be closed for every prime. Also recorded: C6R.2 (`conj6constructive` restricted to k ≥ 36, Lean, audited; design refereed), C12.27 (second conjecture 12 program, 5,309 bases above 10⁵), C8.2 and CUBE.2 (independent recounts of 8 and 9, in part). Open claim: issue 43 (8P down to 2·10⁶)." + t[j:]
PL = "PLAN-2026-12-13.md"
h = "## State (newest first)\n"
rep(PL, h, h + f"- 2026-12-15 {ST} UTC: **C12.32, C12.33 recorded** (recorder; Lumen PRs 40, 42, each checked twice): 4P from P ≥ 4,000,000, 7P from 7P ≥ 16,000,000 (closed for every prime once the 1.6·10⁷ run is merged); cofactor summary, both READMEs, FINDINGS, OPEN (1(d) = issue 43; 2(a), 2(m)), CONTRIBUTING batch sentence, LEDGER, JOURNAL, publish.py (pr40/pr42 published), Claude doc. Not published.\n")
for p, t in files.items(): (R/p).write_text(t)
print("ok", list(files))
