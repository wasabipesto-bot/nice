import sys, pathlib, re
R = pathlib.Path("/home/claude/projects/nice/scratchpad/2026-10-research-program")
ST = sys.argv[1]
files = {}
def get(p):
    if p not in files: files[p] = (R/p).read_text()
    return files[p]
def rep(p, old, new, n=1):
    t = get(p); c = t.count(old); assert c == n, (p, old[:70], c); files[p] = t.replace(old, new)
ROWS = ("2^e: every e. 3^e: e ≥ 16 (e ≤ 15 inside the exact run to 16,000,000; e ≤ 12 already covered by the\n"
        "  verification to 10⁶). 4·3^j: j ≥ 14 (j ≤ 13 inside the exact run). 9·2^i: i ≥ 21 (i ≤ 20 inside the exact run).\n"
        "  Claimed by the contributor: 3·2^i (issue 57). Open: every other mixed row 2^i·3^j and smooth bases in general.")
E = "EXPERIMENTS.md"
HDR = "interleaved A/B, ≥3 rounds, median and spread per scenario, no scenario −2 %.\n\n"
TR = ("- **Trust:** a written proof by an outside contributor, read {n} independently here, no gap{extra}; the contributed\n"
      "  scripts were not run; not formalised; no human has read it. It rests on our earlier written results it cites\n"
      "  ({cites}). Contributed by Lumen.\n")
C1240 = """## C12.40 Conjecture 12, b − 1 = 9·2^i: no nice two-run number for 21 ≤ i ≤ 57 (a necessary list plus a finite computation re-run here at all 37 exponents); with C12.39 the row 9·2^i is settled for every i ≥ 21: a contributed proof (Lumen, pull request 56), checked twice here (2026-12-15; `contrib/lumen/nine-bridge/`, `contrib-checks/pr56/`)

- **Theorem** (the referees' statement): for b = 9·2^i + 1 with 21 ≤ i ≤ 57 and E = ⌈.0888m⌉, every digit
  1 ≤ x ≤ m − 1 other than m − 3 has J(x) < E and K(x) < E, while J(m − 3), K(m − 3) ≤ m/9 + 4 (square periodicity);
  hence base b has no nice two-run number. The necessary list (§§1–3) is proved for every i ≥ 21; the exclusion of its
  members is a finite computation.
- **The computation, re-run here at all 37 exponents** (`contrib-checks/pr56/RUNS-ALL-EXPONENTS.md`, written by the
  coordinator from the outputs): referee A's program at i = 21, 26, 27, 30, 44, 57, the coordinator with the same
  program at the other 31; referee B's own, independent generator and certifier at i = 21, 30, 44, 57 with the same
  counts. 2,717,574 digits disposed of, the contribution's number. Ten ends at i = 24, 25, 26 for which this search
  stopped early have exact lengths under 0.0002·m (computed with referee B's exact-ends program).
- **With C12.39:** the row b − 1 = 9·2^i is settled for every i ≥ 21; i ≤ 20 lies inside the exact run
  (9·2^20 = 9,437,184), so once that run is complete and merged the row would be closed for every i (a conditional).
- **Referee A** (`CHECK-A.md`) and **referee B** (`CHECK-B.md`): PROVED AS STATED (necessary list and computation), no
  gap; slips only.
""" + TR.format(n="twice", extra=", with the finite computation re-run here at every exponent", cites="[C12], XII5 Lemmas, XII2 §0, and the methods of the earlier rows") + "\n"
C1239 = """## C12.39 Conjecture 12, b − 1 = 9·2^i: no nice two-run number for every i ≥ 58: a contributed written proof (Lumen, pull request 54), checked twice here and a third check of its finite ingredient (2026-12-15; `contrib/lumen/nine-dyadic/`, `contrib-checks/pr54/`)

- **Theorem** (the referees' statement): for b = 9·2^i + 1 with i ≥ 58 and E = ⌈.0888m⌉: no digit x with gcd(x, 6) = 1,
  or with x ≡ 2 (mod 4) and 3 ∤ x, has an end ≥ E; every digit with an end ≥ E is an odd multiple of three, with end
  ≤ m/9 + 4; consequently base b has no nice two-run number (the argument also excludes the one-run case).
- **The threshold is a margin:** referee B finds that none of the analytic inequalities is binding at 58 (nothing fails
  at i = 57); referee A's table has the §3 integer test (d = 8) at 0.2997 of its bound at i = 58 and failing at i = 60
  in its own scale, and the §5 hitting condition failing at i = 55 (see `CHECK-A.md` for the exact table).
- **Readings:** referees A and B: PROVED AS STATED (A: with §5 not reproduced; B: three parts checked by their
  conclusions on exact data). **Referee C** (`CHECK-C.md`) recomputed the one finite ingredient the two had only
  tested by its conclusion, the 1,296 interval certificates of §5 and the period-6 argument: PROVED AS STATED; every
  recorded statistic matches; the period-6 argument checked directly at every exponent up to 300.
- **Not published:** referee B's raw files `contrib-checks/pr54/B/c_14.txt` … `c_17.txt` (2.1, 4.3, 8.8 and 18.4 MB), over
  the size limit; the scripts that regenerate them are published beside them.
""" + TR.format(n="twice (and its §5 a third time)", extra="", cites="[C12], XII5 Lemmas, XII2 §0, and §5.3 of the contribution for b − 1 = 2^e, checked under C12.37") + "\n"
C1238 = """## C12.38 Conjecture 12, b − 1 = 4·3^j: no nice two-run number for every j ≥ 14 (supersedes C12.36's j ≥ 29): a contributed proof (Lumen, pull request 52), checked twice here (2026-12-15; `contrib/lumen/mixed-bridge/`, `contrib-checks/pr52/`)

- **Theorem** (the referees' statement): for every j ≥ 14 and b = 4·3^j + 1 there is no nice two-run number. j ≥ 19 by
  the written proof with a finite local table (110 pairs (q, |t|), 176 residues mod 6561; recomputed twice, equal to the
  Lean bit set); j = 14 … 18 by end enumeration (every digit with gcd(x², m) ∈ {1, 4} at both ends, odd x with 3 ‖ x at
  its high end; square periods for the rest), re-run here in full with our own program
  (`contrib-checks/pr52/RUNS-J14-J18.md`, written by the coordinator from the outputs: two windows at j = 18 needed a
  larger table and were re-run with it, both certified) and at j = 14 also by referee B's independent all-digit
  computation (max J + max K = 2,629,687 < L = 3,826,376). It uses neither the exact run nor pull request 50, and is
  independent of C12.36.
- **Binding inequality at j = 19** (referee B): the short test on the grid relation for d = 27,
  7.1·27·2699·430·16 = 3.5597·10⁹ ≤ 4·3^19 (ratio 0.7657); at j = 18 several written conditions fail.
- **What follows (a conditional):** j ≤ 13 lies inside the exact run to 16,000,000; once that run is complete and merged,
  the row 4·3^j would be closed for every j.
- **Referee A** (`CHECK-A.md`) and **referee B** (`CHECK-B.md`): PROVED AS STATED (written and computed parts), no gap.
""" + TR.format(n="twice", extra=", with the computation for 14 ≤ j ≤ 18 re-run here in full", cites="[C12] of XII2 §0, XII5 Lemmas 1–9, XII8 Lemmas 1–3, and an adaptation of XII14 §2 re-derived in the text") + "\n"
rep(E, HDR, HDR + C1240 + C1239 + C1238)
t = get(E); i = t.index("## C12.36 "); j = t.index("\n## ", i + 5)
files[E] = t[:i] + t[i:j].rstrip("\n") + "\n- **Superseded in range** (2026-12-15): by C12.38 (j ≥ 14), an independent proof.\n\n" + t[j+1:]
F = "DAN12/FOR-DAN.md"
rep(F, "except the rows b − 1 = 2^e (e ≥ 24), 3^e (e ≥ 16) and 4·3^j (j ≥ 29), contributed (below)",
    "except the rows b − 1 = 2^e (every e), 3^e (e ≥ 16), 4·3^j (j ≥ 14) and 9·2^i (i ≥ 21), contributed (below)")
rep(F, "the contributed written proof. (An earlier version of this paragraph covered the digits with 4 | x at\ne = 23 by an inference from the contribution's §1; the run replaced it.)",
    """the contributed written proof. (An earlier version of this paragraph covered the digits with 4 | x at
e = 23 by an inference from the contribution's §1; the run replaced it.)

**Two more rows: b − 1 = 4·3^j from j = 14 and b − 1 = 9·2^i from i = 21 (contributed by Lumen, pull requests 52, 54,
56; 2026-12-15).** 4·3^j (`contrib/lumen/mixed-bridge/`, read twice, no gap): no nice two-run number for every j ≥ 14;
j ≥ 19 by the written proof with a finite local table, j = 14 … 18 by end enumeration re-run here in full (and at j = 14
by a second, independent all-digit computation); it supersedes the earlier j ≥ 29 and is independent of it.
9·2^i (`contrib/lumen/nine-dyadic/`, read twice, its finite §5 table recomputed by a third check): none for every
i ≥ 58 (the threshold is a margin: nothing fails at i = 57); and (`contrib/lumen/nine-bridge/`, read twice) none for
21 ≤ i ≤ 57, where every digit except m − 3 has both ends below ⌈.0888m⌉ and m − 3 has ends at most m/9 + 4, by a
necessary list and a finite computation re-run here at all 37 exponents. **The rows without a large prime factor now
stand as follows:** """ + ROWS.replace("\n  ", "\n") + """ Once the exact run to 16,000,000 is complete and merged,
3^e, 4·3^j and 9·2^i would be closed for every exponent (a conditional). Not formalised; no human has read them.""")
rep(F, "C6W.7, C12.37, C6W.8, C8.2,", "C6W.7, C12.37, C6W.8, C12.38, C12.39, C12.40, C8.2,")
O = "PUBLIC/OPEN.md"
rep(O, """- **(e) Conjecture 12, the row b − 1 = 4·3^j below j = 29: claimed (issue 51, the contributor Lumen).**
- **(f) Nothing is under check here now.** Pull requests 46, 48 and 50 (the rows 2^e, 3^e and 4·3^j) are checked and
  recorded: C12.37, C12.35, C12.36. Issues 39, 41, 43, 45, 47 and 49 were delivered and are closed.""",
"""- **(e) Conjecture 12, the row b − 1 = 3·2^i: claimed (issue 57, the contributor Lumen).**
- **(f) Nothing is under check here now.** Pull requests 46 to 56 are checked and recorded (C12.35 to C12.40). Issues
  39, 41, 43, 45, 47, 49, 51, 53 and 55 were delivered and are closed.""")
rep(O, """  `EXPERIMENTS.md` C12.14). Settled for three rows (contributed, checked three times): b − 1 = 2^e for every e ≥ 24
  (C12.37, `contrib/lumen/smooth-ends/`), 3^e for every e ≥ 16 (C12.35, `contrib/lumen/ternary-ends/`) and 4·3^j for every
  j ≥ 29 (C12.36, `contrib/lumen/mixed-ends/`). The row 2^e is closed for every e: e ≤ 19 by the verification to 10⁶,
  20 ≤ e ≤ 23 by all-digit exhaustive runs of the end bound (e = 20–22 referee B; e = 23 the same program run by the
  coordinator, `contrib-checks/pr46/RUN-E23-ALL.md`), e ≥ 24 by the contribution. Open: 3^e for e ≤ 15 and 4·3^j for
  j ≤ 13 (inside the exact run to 16,000,000), 4·3^j for 14 ≤ j ≤ 28 (claimed, section 1(e)), and the other mixed rows
  2^i·3^j.""", """  `EXPERIMENTS.md` C12.14). Four rows settled (contributed, checked here): 2^e for every e (C12.37 for e ≥ 24,
  `contrib/lumen/smooth-ends/`; e ≤ 19 by the verification to 10⁶; 20 ≤ e ≤ 23 by all-digit exhaustive runs, e = 20–22
  referee B, e = 23 the same program run by the coordinator, `contrib-checks/pr46/RUN-E23-ALL.md`); 3^e for e ≥ 16
  (C12.35, `contrib/lumen/ternary-ends/`; e ≤ 15 inside the exact run to 16,000,000, e ≤ 12 already covered by the
  verification to 10⁶); 4·3^j for j ≥ 14 (C12.38, `contrib/lumen/mixed-bridge/`; j ≤ 13 inside the exact run); 9·2^i for
  i ≥ 21 (C12.39, C12.40, `contrib/lumen/nine-dyadic/`, `contrib/lumen/nine-bridge/`; i ≤ 20 inside the exact run).
  Claimed: 3·2^i (section 1(e)). Open: every other mixed row 2^i·3^j and smooth bases in general.""")
rep(O, "For b − 1 without a large prime factor: three rows are settled by\n  contributed proofs (item (c));",
    "For b − 1 without a large prime factor: four rows are settled by\n  contributed proofs (item (c));")
rep(O, """  e ≥ 24 (`contrib/lumen/smooth-ends/`; C12.37).
""", """  e ≥ 24 (`contrib/lumen/smooth-ends/`; C12.37).
- **Conjecture 12, b − 1 = 4·3^j from j = 14** (contributed by Lumen, pull request 52, checked twice here:
  `contrib-checks/pr52/`, with j = 14 … 18 re-run here): no nice two-run number for every j ≥ 14
  (`contrib/lumen/mixed-bridge/`; C12.38).
- **Conjecture 12, b − 1 = 9·2^i** (contributed by Lumen, pull requests 54 and 56, checked here: `contrib-checks/pr54/`
  twice plus a third check of its §5, `contrib-checks/pr56/` twice with the computation re-run at all 37 exponents): no
  nice two-run number for every i ≥ 21 (`contrib/lumen/nine-dyadic/` for i ≥ 58, C12.39; `contrib/lumen/nine-bridge/` for
  21 ≤ i ≤ 57, C12.40).
""")
t = get(O); t2, n = re.subn(r"Updated 2026-12-15 \d\d:\d\d UTC\.", f"Updated 2026-12-15 {ST} UTC.", t); assert n == 1; files[O] = t2
DE = "PUBLIC/DEAD-ENDS.md"
rep(DE, "since 2026-12-15 three rows of such bases (b − 1 = 2^e, e ≥ 24; 3^e, e ≥ 16; 4·3^j, j ≥ 29) are settled by other,\ncontributed arguments (C12.37, C12.35, C12.36).",
    "since 2026-12-15 four rows of such bases (b − 1 = 2^e, every e; 3^e, e ≥ 16; 4·3^j, j ≥ 14; 9·2^i, i ≥ 21) are settled by\nother, contributed arguments (C12.37, C12.35, C12.38, C12.39, C12.40).")
PP = "PUBLIC/publish.py"
rep(PP, '"F6K2/conj6k2-27/", "contrib-checks/ASSIGNMENTS-2026-12-15d.md", "contrib-checks/pr52/", "contrib-checks/pr54/", "contrib-checks/pr56/",',
    '"F6K2/conj6k2-27/", "F6FULL/",\n                    "contrib-checks/pr54/B/c_14.txt", "contrib-checks/pr54/B/c_15.txt", "contrib-checks/pr54/B/c_16.txt", "contrib-checks/pr54/B/c_17.txt",   # 2.1–18.4 MB raw outputs (C12.39)\n                   ')
rep(PP, '"C6W.8",', '"C6W.8", "C12.38", "C12.39", "C12.40",')
L = "LEDGER.md"
rep(L, "(except the rows 2^e, every e, 3^e, e ≥ 16, and 4·3^j, j ≥ 29, contributed: C12.37, C12.35, C12.36)",
    "(except the rows 2^e, every e, 3^e, e ≥ 16, 4·3^j, j ≥ 14, and 9·2^i, i ≥ 21, contributed: C12.37, C12.35, C12.38, C12.39, C12.40)")
J = "JOURNAL.md"
t = get(J); i = t.rindex("- **Then (recorder,", 0, t.index("## 2026-12-14, 05:45 UTC")); j = t.index("\n", i)
files[J] = t[:j] + f"\n- **Then (recorder, {ST} UTC):** C12.38 (4·3^j from j = 14), C12.39 (9·2^i from i = 58), C12.40 (9·2^i for 21 ≤ i ≤ 57), Lumen, PRs 52, 54, 56, each checked twice (54's §5 a third time), computations re-run here. Rows without a large prime factor: 2^e every e; 3^e from 16; 4·3^j from 14; 9·2^i from 21 (the rest inside the exact run). The README and DAN12 status sections restructured into a compact table plus one section per conjecture (the user's request)." + t[j:]
for p, t in files.items(): (R/p).write_text(t)
print("ok", list(files))
