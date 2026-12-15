import sys, pathlib, re
R = pathlib.Path("/home/claude/projects/nice/scratchpad/2026-10-research-program")
ST = sys.argv[1]
files = {}
def rep(p, old, new):
    t = files.get(p) or (R/p).read_text()
    assert t.count(old) == 1, (p, old[:70], t.count(old))
    files[p] = t.replace(old, new)
def trust(rests):
    return ("- **Trust:** a written proof by an outside contributor, read twice independently here (one referee from the text,\n"
            "  with the contributed Lean file compiled; one from `PUSH24/XII14/PROOF.md` §6), no gap; the contributed scripts were\n"
            "  not run; not formalised (the contributed Lean file proves auxiliary lemmas only); no human has read it. It rests\n"
            f"  on our earlier written results: {rests}. Contributed by Lumen.\n")
E = "EXPERIMENTS.md"
HDR = "interleaved A/B, ≥3 rounds, median and spread per scenario, no scenario −2 %.\n\n"
e31 = """## C12.31 Conjecture 12, b − 1 = 8·P: an end bound for the class τ = ±24 inside 𝒦₈ (P ≥ 400,000): a contributed written proof (Lumen, pull request 38), checked twice here; settles nothing of (O8) by itself (2026-12-15, checks to 10:07 UTC; `contrib/lumen/eight-24/`, `contrib-checks/pr38/`)

- **Theorem** (the referees' statement): for every prime P ≥ 400,000, m = 8P, b = m + 1, every digit 1 ≤ x ≤ m − 1 with
  gcd(x², m) = 4 and x³ ≡ ±24 (mod 4m) (at most six digits) has J(x), K(x) < min(13m/100, m/12 + 12·P^(3/4)); the
  second bound is the smaller exactly for P ≥ 1,067,427.
- **What it is:** an end bound for one class. The class lies inside 𝒦₈, and (O8) concerns digits outside 𝒦₈, so it
  proves no part of (O8); it is not needed for C12.30 (the ±24 digits are handled there by Corollary 8(a)/(b)).
- **Referee A** (`CHECK-A.md`; `Class24.lean` compiled) and **referee B** (`CHECK-B.md`): PROVED; two slips in the
  justification of the overlap estimate (2), corrected in the reports, the margins intact when recomputed exactly.
""" + trust("[C12] and Lemmas 1–2 of `PUSH24/XII5/`") + "\n"
e30 = """## C12.30 Conjecture 12, b − 1 = 8·P: no nice two-run number for every prime P ≥ 200,000,000, unconditionally ((O8) in that range): a contributed written proof (Lumen, pull request 36), checked twice here (2026-12-15, checks to 10:07 UTC; `contrib/lumen/cofactor-eight/`, `contrib-checks/pr36/`)

- **Theorem** (the referees' statement): for every prime P ≥ 200,000,000, m = 8P, b = m + 1: every digit 1 ≤ x ≤ m − 1
  outside 𝒦₈(m) = {x : gcd(x², m) = 4, x³ ≡ ±8 or ±24 (mod 4m)} has J(x), K(x) < 0.5999·P. Since
  0.5999·P ≤ L − P − 1,029 from P ≥ 10,288,000, this is (O8) of `PUSH24/XII14/PROOF.md` §6 for P ≥ 2·10⁸.
- **Consequence:** with Corollary 8(c), no nice two-run number in base 8P + 1 for every prime P ≥ 200,000,000,
  **unconditionally** (both referees): pairs inside 𝒦₈ are excluded by Corollary 8(b), which uses only Proposition E;
  the ±24 class is not on the path.
- **Referee A** (`CHECK-A.md`; `Eight.lean` compiled) and **referee B** (`CHECK-B.md`): PROVED AS STATED, no gap;
  wording slips only.
""" + trust("Lemmas 1–8 of `PUSH24/XII5/` (not Theorem C), Lemma R of `PUSH24/XII7/` §6, and Corollary 8 of `PUSH24/XII14/` (with Proposition E, Theorem 3 of `PUSH24/XII8/`, M2 of `PUSH24/XII2/` and [C12])") + "\n"
e29 = """## C12.29 Conjecture 12, b − 1 = 4·P: no nice two-run number for every prime P ≥ 36,000,000 ((O4)): a contributed written proof (Lumen, pull request 34), checked twice here (2026-12-15, checks to 10:07 UTC; `contrib/lumen/cofactor-four/`, `contrib-checks/pr34/`)

- **Theorem** (the referees' statement): for every prime P ≥ 36,000,000, m = 4P, b = 4P + 1: every digit 1 ≤ x ≤ m − 1
  has J(x), K(x) < P/2 + 140 if x is even and J(x), K(x) < 3P/10 − 150 if x is odd. This is (O4) of
  `PUSH24/XII14/PROOF.md` §6.
- **Consequence:** with Corollary 4 of `PUSH24/XII14/` (a nice two-run number of base 4P + 1 has an odd digit) and [C12],
  no nice two-run number in base 4P + 1 for every prime P ≥ 36,000,000.
- **Referee A** (`CHECK-A.md`; `Four.lean` compiled) and **referee B** (`CHECK-B.md`): PROVED AS STATED, no gap. Slips: two
  inequalities written the wrong way round (§3.2, §3.3); the weighted form of inequality (1) of XII-5 (weights with
  V(0) ≤ 1) is used but not stated there, an immediate extension to be written out; others harmless.
""" + trust("Lemmas 1–8 of `PUSH24/XII5/` (inequality (1) in a weighted form), Lemma R of `PUSH24/XII7/`, Corollary 4 of `PUSH24/XII14/` and [C12]") + "\n"
e28 = """## C12.28 Conjecture 12, b − 1 = 7·P: no nice two-run number for every prime P ≥ 3,603,600 (contains (O7)): a contributed written proof (Lumen, pull request 32), checked twice here (2026-12-15, checks to 10:07 UTC; `contrib/lumen/cofactor-seven/`, `contrib-checks/pr32/`)

- **Theorem** (the referees' statement): for every prime P ≥ 3,603,600 (the smallest is 3,603,619), m = 7P: every digit
  1 ≤ x ≤ m − 1 has J(x), K(x) < m/10; hence no nice two-run number in base 7P + 1, directly by the closing argument
  of Theorem U (`PUSH24/XII14/` §4); Corollary 7 is not needed, and so neither is Theorem C of XII-5. It contains (O7)
  and more (every digit, not only the classes).
- **Referee A** (`CHECK-A.md`; `Seven.lean` compiled) and **referee B** (`CHECK-B.md`): PROVED AS STATED, no gap; wording
  slips only. Thin margins noted: 0.004 at the threshold; |d₀| ≤ 0.639 holds by 2.5·10⁻⁴.
""" + trust("[C12], Lemmas 1–8 of `PUSH24/XII5/` (not Theorem C), Theorem W of `PUSH24/XII9/`, Lemma R of `PUSH24/XII7/` and the closing argument of Theorem U (`PUSH24/XII14/`)") + "\n"
rep(E, HDR, HDR + e31 + e30 + e29 + e28)
SUM = ("for b − 1 = d·P with P prime, conjecture 12 now holds for every cofactor d ≥ 1 once P is at least an explicit\n"
       "  threshold: d = 1: P ≥ 6,880,923 (Theorem P; in Lean from b ≥ 2²⁴); d = 2, 5, 6, 10: no nice number at all;\n"
       "  d = 3: P ≥ 3,700,000; d = 4: P ≥ 36,000,000 (contributed); d = 7: P ≥ 3,603,600 (contributed); d = 8:\n"
       "  P ≥ 200,000,000 (contributed); d = 9: P ≥ 10⁶; d ≥ 11: P ≥ 6216·d·min(d, 168,723)^(7/4) (Theorem U). All in\n"
       "  writing except d = 1; the ranges of P below each threshold are open except where the exact runs reach.")
rep(E, """  on Theorem C of XII-5, **whose case r > 1 has never been tested numerically by anyone** (it is vacuous in all data).
""", """  on Theorem C of XII-5, **whose case r > 1 has never been tested numerically by anyone** (it is vacuous in all data).
- **Addendum** (2026-12-15, C12.28–C12.30, contributed by Lumen, each checked twice): d = 4, 7, 8 are no longer open
  above explicit thresholds. With them, """ + SUM + "\n")
F = "DAN12/FOR-DAN.md"
rep(F, """Open: d = 4, 7, 8 (reductions and the open statements (O4), (O7), (O8) in
the proof's §6), and small P below P₀(d) for every d.""", """Open then: d = 4, 7, 8 (reductions and the open statements (O4), (O7), (O8) in
the proof's §6; since settled above explicit thresholds by contributed proofs, next paragraph), and small P below P₀(d)
for every d.""")
rep(F, """it proved as stated, with exact ends tested on real bases inside the range (classes and samples, not all digits).
No human has read it.

""", """it proved as stated, with exact ends tested on real bases inside the range (classes and samples, not all digits).
No human has read it.

**The cofactors 4, 7 and 8 (contributed by Lumen, pull requests 32, 34, 36, 38; each written proof read twice
independently here, no gap; 2026-12-15).** d = 7 (`contrib/lumen/cofactor-seven/`): for every prime P ≥ 3,603,600 every
digit of base 7P + 1 has J, K < m/10, so no nice two-run number there, by the closing argument of Theorem U, without
Theorem C of XII-5. d = 4 (`contrib/lumen/cofactor-four/`): for every prime P ≥ 36,000,000, even digits have
J, K < P/2 + 140 and odd digits J, K < 3P/10 − 150, which is (O4); with Corollary 4 and [C12], no nice two-run number in
base 4P + 1. d = 8 (`contrib/lumen/cofactor-eight/`): for every prime P ≥ 200,000,000 every digit outside 𝒦₈ has
J, K < 0.5999·P, which is (O8) in that range; with Corollary 8, no nice two-run number in base 8P + 1, unconditionally
(pairs inside 𝒦₈ are excluded by Corollary 8(b), which uses only Proposition E). A fourth contribution
(`contrib/lumen/eight-24/`) bounds the ends of the class x³ ≡ ±24 inside 𝒦₈ by min(13m/100, m/12 + 12·P^(3/4)) for
P ≥ 400,000; it settles nothing of (O8) by itself. **What this adds up to:** """ + SUM.replace("\n  ", "\n") + """
The contributed proofs rest on our earlier written results (`PUSH24/XII5/` Lemmas 1–8, `PUSH24/XII7/` Lemma R,
`PUSH24/XII9/` Theorem W for d = 7, Corollaries 4 and 8 of `PUSH24/XII14/`, [C12]); the contributed scripts were not
run; not formalised; no human has read them.

""")
rep(F, "is closed by Theorem U above (d = 4, 7, 8 and small P open)",
    "is closed by Theorem U above (d = 4, 7, 8 settled above explicit thresholds by contributed proofs; small P open)")
rep(F, "C12.27, C6R.2,", "C12.27, C6R.2, C12.28, C12.29, C12.30, C12.31, C8.2, CUBE.2,")
D = "DAN12/README.md"
rep(D, "d = 2, 5, 6, 10 settled (Proposition V); d = 4, 7, 8 open.**",
    "d = 2, 5, 6, 10 settled (Proposition V); d = 4, 7, 8 open.** **C12.28–C12.30 (2026-12-15, contributed by Lumen, each checked twice): d = 7 from P ≥ 3,603,600, d = 4 from P ≥ 36,000,000, d = 8 from P ≥ 200,000,000 (unconditional); so every cofactor d ≥ 1 is settled once P passes an explicit threshold (in writing except d = 1); the ranges below each threshold open except where the exact runs reach.** C12.31 (contributed, checked twice): an end bound for the ±24 class of 8P; settles nothing of (O8) by itself.")
rep(D, "Log (newest first):\n", f"Log (newest first):\n- 2026-12-15 {ST} UTC: **C12.28–C12.31 recorded** (Lumen, PRs 32, 34, 36, 38; each checked twice): #12 for b − 1 = 7P, 4P, 8P above explicit thresholds; every cofactor now settled above a threshold.\n")
P = "PUBLIC/README.md"
rep(P, "In between, with m = b − 1, none when m is prime and b ≥ 2²⁴ (Lean, audited) or m ≥ 6,880,923 (Theorem P), m = 9·prime with m/9 ≥ 10⁶, m = 3·prime with m/3 ≥ 3,700,000, or m = d·prime with d ≥ 11 and the prime ≥ 6216·d·min(d, 168,723)^(7/4); smaller bases of these families not all run.",
    "In between, for b − 1 = d·P with P prime, none for every cofactor d once P passes an explicit threshold (d = 1: 6,880,923, in Lean from b ≥ 2²⁴; d = 2, 5, 6, 10: none at all; 3: 3,700,000; 4: 36,000,000; 7: 3,603,600; 8: 200,000,000; 9: 10⁶; d ≥ 11: 6216·d·min(d, 168,723)^(7/4); 4, 7, 8 contributed); smaller P not all run.")
rep(P, "(the explicit bounds; 10^72,000 checked three times)", "(the explicit bounds and the cofactors 4, 7, 8; 10^72,000 checked three times)")
rep(P, "[`contrib/lumen/c12-density/`](contrib/lumen/c12-density/), [`contrib-checks/pr12/`](contrib-checks/pr12/) |",
    "[`contrib/lumen/c12-density/`](contrib/lumen/c12-density/), [`contrib-checks/pr12/`](contrib-checks/pr12/), [`contrib/lumen/cofactor-seven/`](contrib/lumen/cofactor-seven/), [`contrib/lumen/cofactor-four/`](contrib/lumen/cofactor-four/), [`contrib/lumen/cofactor-eight/`](contrib/lumen/cofactor-eight/), [`contrib/lumen/eight-24/`](contrib/lumen/eight-24/) |")
rep(P, "(ln b)^(3/4)·b^(−1/4) (`contrib/lumen/clt-rate/`, checked twice here). All fourteen contributed by Lumen.",
    "(ln b)^(3/4)·b^(−1/4) (`contrib/lumen/clt-rate/`, checked twice here); conjecture 12 for b − 1 = 7·prime, 4·prime and 8·prime above explicit thresholds (`contrib/lumen/cofactor-seven/`, `contrib/lumen/cofactor-four/`, `contrib/lumen/cofactor-eight/`, each checked twice here) and an end bound for one class of base 8·prime + 1 (`contrib/lumen/eight-24/`, checked twice here). All eighteen contributed by Lumen.")
O = "PUBLIC/OPEN.md"
rep(O, """- **(d) Conjecture 12, cofactor 7: claimed (issue 31, the contributor Lumen, `contrib/lumen/cofactor-seven`).** The open
  statement (O7) of `PUSH24/XII14/PROOF.md` §6 (item 2(m)).""", """- **(d) Conjecture 12, cofactor 4 below the contributed threshold: claimed (issue 39, the contributor Lumen,
  `contrib/lumen/four-bridge`).** 4,000,000 ≤ P < 36,000,000 for b − 1 = 4P, once the exact run to 16,000,000 returns
  (item 2(m)).""")
rep(O, """  changed; a formaliser should use the revised texts.
""", """  changed; a formaliser should use the revised texts.
- **Conjecture 12, b − 1 = 7·prime** (contributed by Lumen, pull request 32, checked twice here: `contrib-checks/pr32/`):
  no nice two-run number for every prime P ≥ 3,603,600 (`contrib/lumen/cofactor-seven/`; `EXPERIMENTS.md` C12.28).
- **Conjecture 12, b − 1 = 4·prime** (contributed by Lumen, pull request 34, checked twice here: `contrib-checks/pr34/`):
  (O4), and no nice two-run number, for every prime P ≥ 36,000,000 (`contrib/lumen/cofactor-four/`; C12.29).
- **Conjecture 12, b − 1 = 8·prime** (contributed by Lumen, pull request 36, checked twice here: `contrib-checks/pr36/`):
  (O8), and no nice two-run number, for every prime P ≥ 200,000,000, unconditionally (`contrib/lumen/cofactor-eight/`;
  C12.30).
- **Conjecture 12, the class τ = ±24 of b − 1 = 8·prime** (contributed by Lumen, pull request 38, checked twice here:
  `contrib-checks/pr38/`): ends below min(13m/100, m/12 + 12·P^(3/4)) for P ≥ 400,000; an end bound for one class,
  not part of (O8) (`contrib/lumen/eight-24/`; C12.31).
""")
t = files[O]
i = t.index("- **(a) Conjecture 12, b − 1 = 8·prime.**"); j = t.index("- **(b) Conjecture 6, constructive form.**")
files[O] = t[:i] + """- **(a) Conjecture 12, b − 1 = 8·prime below 200,000,000.** Settled for every prime P ≥ 200,000,000 (contributed,
  C12.30). Open: (O8) of `PUSH24/XII14/PROOF.md` §6 for P₀(8) ≈ 1.89·10⁶ ≤ P < 2·10⁸, and the primes below P₀(8) that
  the exact runs do not reach. The end bound for the class τ = ±24 is done (contributed, C12.31); pointers for the
  method: `PUSH24/XII10/PROOF.md` §10, `PUSH24/XII9/PROOF.md` §9, `contrib/lumen/cofactor-eight/`.
""" + t[j:]
rep(O, """- **(m) Conjecture 12, the cofactors d = 4, 7, 8** of b − 1 = d·prime (Theorem U covers every d ≥ 11 from P₀(d)): the open
  statements (O4), (O7), (O8) and the reductions already proved are in `PUSH24/XII14/PROOF.md` §6.""",
"""- **(m) Conjecture 12, the cofactors d = 4, 7, 8 below their thresholds.** (O4), (O7), (O8) of `PUSH24/XII14/PROOF.md` §6
  are done above P ≥ 36,000,000, 3,603,600 and 200,000,000 (contributed, checked twice: C12.29, C12.28, C12.30). Open:
  the gaps below them: d = 4: 4,000,000 ≤ P < 36,000,000 once the run to 16,000,000 returns (claimed, issue 39,
  section 1(d)); d = 7: below 3,603,600 outside the exact runs; d = 8: P₀(8) ≈ 1.89·10⁶ ≤ P < 2·10⁸ (item (a)); and
  Lean for any of them.""")
t = files[O]; t2, n = re.subn(r"Updated 2026-12-15 \d\d:\d\d UTC\.", f"Updated 2026-12-15 {ST} UTC.", t); assert n == 1; files[O] = t2
PP = "PUBLIC/publish.py"
rep(PP, '"C12.25"', '"C12.25", "C12.28", "C12.29", "C12.30", "C12.31"')
PL = "PLAN-2026-12-13.md"
h = "## State (newest first)\n"
rep(PL, h, h + f"- 2026-12-15 {ST} UTC: **C12.28–C12.31 recorded** (recorder; Lumen PRs 32, 34, 36, 38, each checked twice): #12 for 7P (P ≥ 3,603,600), 4P (P ≥ 3.6·10⁷), 8P (P ≥ 2·10⁸, unconditional), ±24 class end bound; every cofactor now settled above a threshold (C12.23 addendum, FINDINGS, both READMEs); OPEN 1(d) = issue 39, 2(a), 2(m), contributed list; eighteen contributed results; Claude doc.\n")
for p, t in files.items(): (R/p).write_text(t)
print("ok", list(files))
