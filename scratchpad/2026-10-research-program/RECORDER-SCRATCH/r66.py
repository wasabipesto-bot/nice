import sys, pathlib, re
R = pathlib.Path("/home/claude/projects/nice/scratchpad/2026-10-research-program")
ST = sys.argv[1]; DAY = "2026-12-16"
files = {}
def get(p):
    if p not in files: files[p] = (R/p).read_text()
    return files[p]
def rep(p, old, new, n=1):
    t = get(p); c = t.count(old); assert c == n, (p, old[:70], c); files[p] = t.replace(old, new)
def flex(s): return r"\s+".join(re.escape(w) for w in s.split())
def rrep(p, phrase, new, n=1):
    t = get(p); t2, c = re.subn(flex(phrase), lambda m: new, t); assert c == n, (p, phrase[:60], c); files[p] = t2
MARK = " [done 2026-12-16: C12.44]"
REC = ("**C12.44 (2026-12-16; measured: exact computation by one program; merge and checksums verified here; a different "
       "program re-ran 205 bases with all digits and checked 600 bases on every reported value; no difference):** every base "
       "1,000,001 … 16,000,000 with b mod 5 ≠ 1 (12,000,000 bases) run on a cluster with our package `PUSH24/XII6/anvil/`, "
       "0 nice two-run words. So conjecture 12 is verified in every base b ≤ 16,000,000; with the theorems above, b − 1 = P, "
       "3P, 4P, 7P, 8P, 9P are closed for every prime P and the rows 2^e, 3^e, 4·3^j, 9·2^i, 3·2^i for every exponent. "
       "Details: `EXPERIMENTS.md` C12.44, `PUSH24/XII6/anvil/RESULT.md`.")
# ---------------- EXPERIMENTS ----------------
E = "EXPERIMENTS.md"
HDR = "interleaved A/B, ≥3 rounds, median and spread per scenario, no scenario −2 %.\n\n"
C1244 = """## C12.44 Conjecture 12 verified in every base b ≤ 16,000,000: the exact run over 1,000,001 … 16,000,000 on a cluster, merged and verified here; with the recorded theorems, b − 1 = P, 3P, 4P, 7P, 8P, 9P closed for every prime and the five power rows for every exponent (2026-12-16, merge and sample 12:28–14:58 UTC; a cluster and eventeo; `PUSH24/XII6/anvil/`, `PUSH24/XII6/anvil/RESULT.md`, `PUSH24/XII6/anvil/result/`)

- **What:** the exact run of the compiled search (`PUSH24/XII6/bridge.c`, the program of C12.7 and C12.9) for every base
  1,000,001 … 16,000,000 with b mod 5 ≠ 1 (12,000,000 bases, 20,400 blocks), run by the user on a cluster with our
  package `PUSH24/XII6/anvil/`, merged and verified by our `merge.py` on eventeo: **VERIFIED**, every block complete,
  every base present exactly once and in order, every per-base checksum recomputing, 0 errors. Totals: pass-2 bases
  432,019; lines for a digit with an end ≥ ⌈L/2⌉ 932,898; end-passing pairs 320,829; words with u + v = L enumerated
  50,266,556,499; words through the digit-sum congruence 7,522; **nice two-run words: 0**. Every job reported its
  built program's self-test (15 reference bases byte-identical).
- **Trust:** measured: exact computation by one program; merge and checksums verified here; a different program
  (`PUSH24/XII15/exp1/c12pairs.c` with three additions) re-ran 205 bases with all digits, checked 600 bases (300 random
  over the whole range) on every reported value and on the slow-coset candidates, and checked all 208 pairs at the
  sampled bases split by split; no difference. **Limits** (RESULT.md §6): completeness on digits outside the slow-coset
  candidates was checked by a different program only at the 205 bases, and the random bases among them only up to
  7.6·10⁶; the 7,522 congruence words were not re-derived; the hash of the built program is not in the logs (the job
  script stops on a mismatch, and every job went on); no proof was re-read.
- **Consequences**, each resting on this computation together with the named theorem under its own existing label:
  1. Conjecture 12 is verified in every base b ≤ 16,000,000 (with C12.1, C12.9, and the fact that b ≡ 1 (mod 5) has no
     nice number at all).
  2. b − 1 = P: closed for every prime (Theorem P, C12.8, written, checked twice, with an exact computation, from
     m ≥ 6,880,923; in Lean from b ≥ 2²⁴, C12.11): every prime m ≤ 15,999,999 is in the run; what rests on the written
     Theorem P alone is now 16,000,000 ≤ m ≤ 16,777,214.
  3. b − 1 = 3P: closed for every prime (C12.16, written, checked three times, from P ≥ 3,700,000; largest prime below
     3,699,961, base 11,099,884).
  4. b − 1 = 4P: closed for every prime (C12.32, contributed, checked twice, from P ≥ 4,000,000; the run reaches exactly
     P ≤ 3,999,999).
  5. b − 1 = 7P: closed for every prime (C12.33, contributed, checked twice, from 7P ≥ 16,000,000; the run reaches
     exactly P ≤ 2,285,714; no prime in 2,285,712 … 2,285,740).
  6. b − 1 = 8P: closed for every prime (C12.34, contributed, checked twice, from P ≥ 2,000,000, pairs only; the run
     reaches exactly P ≤ 1,999,999); (O8) itself is no longer needed for conjecture 12.
  7. b − 1 = 9P: closed for every prime (C12.13, written, checked three times, from P ≥ 10⁶; the 67,954 bases with
     111,119 ≤ P ≤ 999,983 are in the run).
  With Proposition V (d = 2, 5, 6, 10: no nice number at all), every cofactor d ≤ 10 is now closed for every prime;
  d ≥ 11 stays as in C12.23 (Theorem U from P ≥ P₀(d); small P below P₀(d) open).
  8. The five power rows are closed for every exponent: 2^e (e = 20 … 23 in the run; e ≥ 24 C12.37), 3^e (e = 13, 14, 15
     in the run; e ≥ 16 C12.35), 4·3^j (j = 12, 13 in the run; j ≥ 14 C12.38), 9·2^i (i = 17 … 20 in the run; i ≥ 21
     C12.39, C12.40), 3·2^i (i = 19 … 22 in the run; i ≥ 23 C12.41); none of the 17 members in the run has b ≡ 1
     (mod 5), and all 17 were also checked with all digits by the independent program.
- **Statistics (data only):** all 320,829 end-passing pairs occur at m = G·P with G ∈ {3, 4, 6, 8, 9} and P the largest
  prime factor, 0 exceptions (extends XII15.E1 from 10⁶ to 1.6·10⁷): G = 4: 274,189 pairs at 144,468 bases; G = 8:
  44,118 at 37,119; G = 9: 1,247 at 1,123; G = 3: 1,108 at 985; G = 6: 167 at 161. By class: both digits g = 4 with
  |τ| ∈ {8, 16, 24}: 318,307 (no |τ| = 32); both g = 3, |τ| = 9: 1,275; both g = 9 with 2x³ ≡ ±27: 1,247; no pair mixes
  classes. The 932,898 long ends lie in five classes, (4; 1; 8) 874,739, (3; 1; 9) 24,074, (4; 1; 16) 21,786, (9; 2; 27)
  12,279, (9; 1; 27) 20, all inside Theorem L's table (with L⁺'s additions); a consistency check only, since the table
  is stated for m ≥ 2·10¹⁷.
- **What stays open for conjecture 12:** (i) bases with 16,000,000 < b − 1 < 2·10¹⁷ outside the settled families and
  rows; (ii) the heavy-smooth family above 2·10¹⁷ outside the settled rows (the family 2^i·3^j as a whole claimed,
  issue 59). The prime-m run on eventeo (`xii6prime`) is now a cross-machine check only.
- **Cost:** cluster core-hours not recorded here; eventeo about 6.2 CPU-hours for the all-digit sample plus the merge.

"""
rep(E, HDR, HDR + C1244)
# ---------------- READMEs table and status ----------------
NEWL = "| open; verified to 1.6·10⁷; settled above 2·10¹⁷ outside a thin family |"
for p in ["PUBLIC/README.md", "DAN12/README.md", "DAN12/FOR-DAN.md"]:
    rep(p, "| open; settled above 2·10¹⁷ outside a thin family |", NEWL)
P = "PUBLIC/README.md"
rep(P, "- **Status:** open; settled for every base with b − 1 ≥ 2·10¹⁷ outside a thin heavy-smooth family; many families of\n  smaller bases settled.",
    "- **Status:** open; verified in every base ≤ 16,000,000; settled for every base with b − 1 ≥ 2·10¹⁷ outside a thin\n  heavy-smooth family; many families of smaller bases settled.")
rrep(P, "smaller P not all run (the primes below each threshold are open except where the exact runs reach).",
     "smaller P not all run (the primes below each threshold are open except where the exact runs reach). [2026-12-16: for\n  d = 1, 3, 4, 7, 8, 9 every prime below the threshold is inside the exact run to 1.6·10⁷ (C12.44), so these cofactors are\n  closed for every prime; with d = 2, 5, 6, 10 every d ≤ 10 is closed; d ≥ 11 as stated.]")
t = get(P)
for ph in ["inside the exact run to\n  16,000,000", "inside the exact run)"]:
    pass
t = t.replace("(e ≤ 15 inside the exact run to\n  16,000,000;", "(e ≤ 15 inside the exact run to\n  16,000,000" + MARK + ";")
t = t.replace("(j ≤ 13 inside the exact run)", "(j ≤ 13 inside the exact run" + MARK + ")")
t = t.replace("(i ≤ 20 inside the exact run)", "(i ≤ 20 inside the exact run" + MARK + ")")
t = t.replace("(i ≤ 22 inside the exact run)", "(i ≤ 22 inside the exact run" + MARK + ")")
files[P] = t
assert files[P].count(MARK) == 4, files[P].count(MARK)
rep(P, "  base 100,000–105,999, the 419 bases ≤ 10⁶ with b − 1 11-smooth and prime to 5, and 100 random bases).\n",
    "  base 100,000–105,999, the 419 bases ≤ 10⁶ with b − 1 11-smooth and prime to 5, and 100 random bases). Since 2026-12-16\n  every base ≤ 16,000,000 (next bullet).\n- **Exact run to 1.6·10⁷:** " + REC + "\n")
rrep(P, "(iii) the range up to 1.6·10⁷ once the exact run is merged.", "(iii) the range up to 1.6·10⁷ once the exact run is merged" + MARK + ".")
# ---------------- DAN12 README ----------------
D = "DAN12/README.md"
rep(D, "- **Status:** open; settled above 2·10¹⁷ outside a thin family.", "- **Status:** open; verified to 1.6·10⁷; settled above 2·10¹⁷ outside a thin family.")
rep(D, "the computation to 1.6·10⁷ (running, `OPEN.md` 1(b))", "the computation to 1.6·10⁷ (running, `OPEN.md` 1(b))" + MARK)
rep(D, "once the exact run to 16,000,000 is complete and merged, d = 4 and d = 7 would be closed for every prime.**",
    "once the exact run to 16,000,000 is complete and merged, d = 4 and d = 7 would be closed for every prime" + MARK + ".**")
t = get(D); i = t.index("### Conjecture 12:"); j = t.index("- **Angles tried:**", i)
files[D] = t[:j] + "  - " + REC + "\n" + t[j:]
rep(D, "(written, checked twice); XII15.E2 corrected.", "(written, checked twice; three times since 09:10 UTC); XII15.E2 corrected.")
rep(D, "Log (newest first):\n", f"Log (newest first):\n- {DAY} {ST} UTC: **C12.44 recorded**: #12 verified in every base ≤ 16,000,000 (cluster run merged and verified here); b − 1 = P, 3P, 4P, 7P, 8P, 9P closed for every prime and the five power rows for every exponent.\n")
# ---------------- FOR-DAN ----------------
F = "DAN12/FOR-DAN.md"
t = get(F); n0 = t.count(MARK)
subs = [("(e ≤ 15 inside the exact run to 16,000,000;", "(e ≤ 15 inside the exact run to 16,000,000" + MARK + ";"),
        ("(j ≤ 13 inside the exact run)", "(j ≤ 13 inside the exact run" + MARK + ")"),
        ("(i ≤ 20 inside the exact run)", "(i ≤ 20 inside the exact run" + MARK + ")"),
        ("(i ≤ 22 inside the exact run)", "(i ≤ 22 inside the exact run" + MARK + ")"),
        ("j ≤ 13 inside the exact run)", "j ≤ 13 inside the exact run" + MARK + ")"),
        ("i ≤ 22 lies inside the exact run (a conditional)", "i ≤ 22 lies inside the exact run (a conditional)" + MARK),
        ("the range up to 1.6·10⁷ once the exact run is merged.", "the range up to 1.6·10⁷ once the exact run is merged" + MARK + "."),
        ("exact run to 16,000,000 in progress will cover up to M = 5,333,333)", "exact run to 16,000,000 in progress will cover up to M = 5,333,333" + MARK + ")")]
for a, b in subs:
    t = t.replace(a, b)
t2, c = re.subn(flex("so d = 4, 7 and 8 would then be closed for every prime; until then") + r"([^.]*)\.", lambda m: m.group(0)[:-1] + MARK + ".", t)
t = t2
files[F] = t
print("FOR-DAN marks added", t.count(MARK) - n0, "conditional", c)
t = get(F); i = t.index("**The computation to base 1,000,000 (measured: exact computation, 2026-12-13"); j = t.index("\n\n", i)
files[F] = t[:j] + "\n\n**The computation to base 16,000,000 (2026-12-16).** " + REC.replace("**C12.44 (2026-12-16; ", "(").replace("):** every", "). Every") + t[j:]
t = get(F); a = "Since 2026-12-16 (written, checked twice): no nice two-run number for every b − 1 ≥ 2·10¹⁷ that is not heavy-smooth (C12.43)."
if a in t:
    files[F] = t.replace(a, a.replace("checked twice", "checked three times") + " Since 2026-12-16 also verified in every base ≤ 16,000,000 (C12.44).")
else:
    print("FOR-DAN detail bullet phrase not found")
rep(F, "XII15.E1, C12.42, XII15.E2, C12.43, C8.2,", "XII15.E1, C12.42, XII15.E2, C12.43, C12.44, C8.2,")
# ---------------- OPEN ----------------
O = "PUBLIC/OPEN.md"
rep(O, "the bases\n  below (333,334 ≤ m/3 < 3,700,000, all digits) are inside the exact run to 16,000,000 in progress.",
    "the bases\n  below (333,334 ≤ m/3 < 3,700,000, all digits) are inside the exact run to 16,000,000, merged and verified on\n  2026-12-16 (C12.44): closed for every prime.")
rep(O, """- **(b) Conjecture 12, exact computations.** Every base up to 16,000,000 (running on a cluster) and the primes
  10⁶ < b − 1 < 6,880,923 (running); their merges; the statements that follow ("every base with b − 1 prime", "every
  base with b − 1 = 9·prime"). Program: `PUSH24/XII6/bridge.c`.""", """- **(b) Conjecture 12, exact computations: done to 16,000,000** (2026-12-16, C12.44: every base ≤ 16,000,000 merged and
  verified, none nice; with the recorded theorems every base with b − 1 = P, 3P, 4P, 7P, 8P, 9P and the five power rows
  are closed). The prime run 10⁶ < b − 1 < 6,880,923 on a second machine is now a cross-machine check only. Program:
  `PUSH24/XII6/bridge.c`.""")
rep(O, """  (contributed: C12.30 from 2·10⁸ with (O8), C12.34 from 2·10⁶, pairs only); the primes P < 2,000,000 are inside the
  exact run to 16,000,000 (section 1(b)). Open: the individual-digit bound (O8) of `PUSH24/XII14/PROOF.md` §6 for
  P₀(8) ≈ 1.89·10⁶ ≤ P < 2·10⁸ (no longer needed for conjecture 12 once that run is merged).""",
"""  (contributed: C12.30 from 2·10⁸ with (O8), C12.34 from 2·10⁶, pairs only); the primes P < 2,000,000 are inside the
  exact run to 16,000,000, merged on 2026-12-16 (C12.44): b − 1 = 8P is closed for every prime. Open: the
  individual-digit bound (O8) of `PUSH24/XII14/PROOF.md` §6 for P₀(8) ≈ 1.89·10⁶ ≤ P < 2·10⁸, no longer needed for
  conjecture 12.""")
t = get(O)
for a in ["e ≤ 15 inside the exact run to 16,000,000", "j ≤ 13 inside the exact run", "i ≤ 20 inside the exact run", "i ≤ 22 inside the exact run"]:
    assert t.count(a) == 1, a
    t = t.replace(a, a + MARK)
files[O] = t
rep(O, "  2^i·3^j (section 1(d)). Open: every other mixed row 2^i·3^j and smooth bases in general.",
    "  2^i·3^j (section 1(d)). All five rows are closed for every exponent since 2026-12-16 (C12.44 for the exponents in the\n  run). Open: every other mixed row 2^i·3^j and smooth bases in general.")
rep(O, "(C12.43, written, checked twice). Open: the\n  gap between about 1.6·10⁷, where the exact computation in progress will end, and 2·10¹⁷ (outside the settled families;",
    "(C12.43, written, checked three times), and every base ≤ 16,000,000 by computation (C12.44). Open: the\n  gap 16,000,000 < b − 1 < 2·10¹⁷ (outside the settled families and rows;")
rep(O, """  C12.32, C12.33, C12.30); for d = 8 the pairs are settled from P ≥ 2,000,000 (C12.34). Open: d = 4: 250,000 ≤ P < 4,000,000 and d = 7: 142,857 < P < 2,285,715, both inside the
  exact run to 16,000,000 (section 1(b)), so closed for every prime once that run is complete and merged; d = 8:
  125,000 ≤ P < 2,000,000, likewise inside that run (pairs settled from 2,000,000 by C12.34; (O8) itself open below
  2·10⁸, item (a));
  and Lean for any of them. The other cofactors' open ranges: d = 1, 3, 9 in sections 1(a), 1(b); d ≥ 11 below P₀(d).""",
"""  C12.32, C12.33, C12.30); for d = 8 the pairs are settled from P ≥ 2,000,000 (C12.34). The ranges below them
  (d = 4: 250,000 ≤ P < 4,000,000; d = 7: 142,857 < P < 2,285,715; d = 8: 125,000 ≤ P < 2,000,000) are inside the exact
  run to 16,000,000, merged and verified on 2026-12-16 (C12.44): d = 4, 7, 8 are closed for every prime, and so are
  d = 1, 3, 9. Open: (O8) itself below 2·10⁸ (item (a), not needed for conjecture 12); Lean for any of them; d ≥ 11
  below P₀(d).""")
t = get(O); t2, n = re.subn(r"Updated 2026-12-16 \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t); assert n == 1; files[O] = t2
# ---------------- LEDGER / JOURNAL ----------------
L = "LEDGER.md"
rep(L, "(written, checked twice; a third reading running)**", "(written, checked three times: third reading 09:08 UTC)**")
t = get(L); lines = t.split("\n")
for i, l in enumerate(lines):
    if l.startswith("| XII-3 |"):
        lines[i] = l[:-2] + f" **{DAY} {ST} UTC: C12.44, every base ≤ 16,000,000 verified (cluster run, merged and verified here); b − 1 = P, 3P, 4P, 7P, 8P, 9P and the five power rows closed.** |"
files[L] = "\n".join(lines)
J = "JOURNAL.md"
rep(J, "written, checked twice, a third reading running)", "written, checked twice, a third reading running; checked three times since 09:10 UTC)")
t = get(J); i = t.index("- **In flight:** `PUSH24/XII16/` (the layer above Theorem S);")
files[J] = t[:i] + f"- **Then ({ST} UTC): C12.44:** the cluster run to 16,000,000 merged and verified on eventeo (12,000,000 bases, VERIFIED, 0 nice); an independent program re-checked 205 bases with all digits and 600 on every reported value. Conjecture 12 is verified in every base ≤ 16,000,000; b − 1 = P, 3P, 4P, 7P, 8P, 9P closed for every prime; the five power rows closed. Eventeo: about 6.2 CPU-hours (sample and merge); cluster core-hours not recorded here. The prime run on eventeo is now a cross-check only.\n" + t[i:]
PL = "PLAN-2026-12-13.md"
h = "## State (newest first)\n"
rep(PL, h, h + f"- {DAY} {ST} UTC: **C12.44 recorded** (recorder): EXPERIMENTS, FINDINGS, both READMEs (#12 table line, status, record bullet, dated done-markers), OPEN (1(a), 1(b), 2(a), 2(c), 2(d), 2(m)), LEDGER, JOURNAL; C12.43 label fixed to three times in LEDGER, JOURNAL, OPEN 2(d), the README log and the doc. Not published.\n")
for p, t in files.items(): (R/p).write_text(t)
print("ok", list(files))
