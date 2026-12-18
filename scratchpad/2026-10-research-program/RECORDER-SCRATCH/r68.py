import sys, pathlib, re
R = pathlib.Path("/home/claude/projects/nice/scratchpad/2026-10-research-program")
ST = sys.argv[1]; DAY = "2026-12-18"
files = {}
def get(p):
    if p not in files: files[p] = (R/p).read_text()
    return files[p]
def rep(p, old, new, n=1):
    t = get(p); c = t.count(old); assert c == n, (p, old[:70], c); files[p] = t.replace(old, new)
LEFT = ("the heavy-smooth members above 2·10¹⁷ whose cofactor prime to 6 is greater than 1: m of the forms (α′) 2^e·H′,\n"
        "  (β′) 3^f·W, (γ′) 2^e·3^f·H of C12.43 (Corollary 12, Proposition L′) with m₆ = m/(2^{v₂(m)}·3^{v₃(m)}) between 2 and\n"
        "  10,560")
COMB = ("**Combined:** with C12.45, C12.46, the exact run (C12.44), the rows (C12.35 3^e, C12.37 2^e, C12.38 4·3^j, C12.39/C12.40\n"
        "  9·2^i, C12.41 3·2^i) and the case b − 1 ≡ 2 (mod 4) (Proposition V, for 2·3^j), conjecture 12 holds for every base\n"
        "  with b − 1 = 2^i·3^j (only base 10 has a nice two-run number). Each part keeps its own label; the combined statement\n"
        "  is in writing and by computation, each part checked at least twice; nothing in Lean. What is left of the\n"
        "  heavy-smooth family above 2·10¹⁷: " + LEFT + ". Bases with 16,000,000 < b − 1 < 2·10¹⁷ outside the settled\n"
        "  families remain open")
REC45 = ("**C12.45 (2026-12-18, contributed by Lumen, pull request 60, checked twice; a third reading of its analytic inputs is "
         "running):** for b − 1 = m = 2^i·3^j with i, j ≥ 3 and m ≥ 10¹⁶, a digit with an end ≥ ⌈.0888·m⌉ is x = 3y, y a unit, "
         "y³ ≡ ±1 (mod m/6); no nice two-run number in these bases (`contrib/lumen/smooth-interior/`).")
REC46 = ("**C12.46 (2026-12-18, contributed by Lumen, pull request 62, checked twice, the computation re-run in full here):** "
         "for the 591 bases b − 1 = 2^i·3^j, i, j ≥ 3, 16,000,000 < b − 1 < 10¹⁶, every digit has both ends < ⌈.0888·m⌉; no "
         "nice two-run number there (`contrib/lumen/smooth-bridge/`).")
E = "EXPERIMENTS.md"
HDR = "interleaved A/B, ≥3 rounds, median and spread per scenario, no scenario −2 %.\n\n"
CUBE3 = f"""## CUBE.3 Conjecture 9: the full independent recount; every chunk of the cube counts at bases 27, 28, 30 recounted by separate code, all equal (2026-12-16 18:44 → 2026-12-17 about 16:15 UTC; the M4, collected and compared on eventeo 2026-12-18; `REVERIFY/RC9-LAUNCH.md`, `REVERIFY/c89/rc9/collected/`)

- **What:** every one of the 19,779 chunks of the published conjecture 9 count (183 at base 27, 6,696 at 28, 12,900 at
  30) recounted on the M4 by the verifier's own code (`REVERIFY/c89/cube.c`, not the program behind the published
  counts), six low-priority processes for about 21 hours.
- **Validation before the launch:** 31 chunks eventeo had recounted (identical apart from the CPU field), 30 published
  chunks with the full build (levels and hit lists equal), and 16 diagnostic windows (all lines identical).
- **Result** (`collected/compare_rc9.out`, last line EQUAL): chunks 183 / 6,696 / 12,900 all present; candidates
  195,528,140,641 / 7,181,322,244,728 / 13,808,714,635,451 equal to the published totals; exact hits 97 / 1,743 / 509
  equal; every chunk's level counts equal; disagreements 0. Collected by the coordinator on 2026-12-18 (sha256 of
  19,878 files equal; the comparison run on eventeo). Raw outputs: one archive `collected/rc9-1216.tar.gz` (1.4 MB,
  sha256 beside it).
- **So** the item "not checked: a full independent recount" of CUBE.2 is done: conjecture 9's count is recounted in full
  by separate code. Conjecture 8 at base 30 stays at its 1 % sample (C8.2).
- **Trust:** measured: exact count by this program's code, recounted in full by separate code on another machine; equal.

"""
T45 = """## C12.45 Conjecture 12, b − 1 = 2^i·3^j with i, j ≥ 3 and b − 1 ≥ 10¹⁶: no nice two-run number: a contributed written proof (Lumen, pull request 60), checked twice here; a third reading of its analytic inputs is running (2026-12-18; `contrib/lumen/smooth-interior/`, `contrib-checks/pr60/`)

- **Theorem** (the referees' statement): for b − 1 = m = 2^i·3^j with i, j ≥ 3 and m ≥ 10¹⁶, E = ⌈.0888·m⌉: a digit with an
  end ≥ E is x = 3y with y a unit and y³ ≡ ±1 (mod m/6) (at most 12 digits per base); base b has no nice two-run number.
  It uses neither the exact run nor pull request 58.
- **Referee A** (`CHECK-A.md`): PROVED, WITH THE GAPS FILLED (three small slips: a monotonicity claim in §2.1 replaced by
  a direct bound; Q ≤ 243 rather than 248; an unexplained "q ≤ 1280"; plus the cited mixed-square period re-derived);
  all 26 ledger lines recomputed (binding: pass 2, g = 4, margin 13 %; with these parameters the ledger fails below about
  7·10¹⁵); all 6,564 interval certificates recomputed exactly; brute force on all 62 members ≤ 2·10⁶; direct tests at 41
  real members ≥ 10¹⁶; `Local.lean` compiled (auxiliary lemmas only). **Referee B** (`CHECK-B.md`): PROVED AS STATED
  (two cosmetic slips); its own ledger; brute force on all 72 members 216 ≤ m ≤ 2,985,984; the §4 conclusion tested at
  41 members ≥ 10¹⁶.
- **What neither checked:** the cited lemmas of XII5, XII15 and XII16 themselves (used as their readings state them);
  the XII15 propositions at the bar .0888 (taken from §13.2 and its readings); the ledger is in floating point (double
  precision with a safety factor), not interval arithmetic. A third reading of exactly these analytic inputs was
  started at 05:25 UTC (`contrib-checks/pr60/CHECK-C.md` when in).
- **Trust:** a written proof by an outside contributor, read twice independently here, no gap that changes the
  statement; not formalised (the Lean file proves auxiliary lemmas only); no human has read it. Contributed by Lumen.

"""
T46 = f"""## C12.46 Conjecture 12, the 591 bases b − 1 = 2^i·3^j with i, j ≥ 3 and 16,000,000 < b − 1 < 10¹⁶: no nice two-run number: a contributed proof with a finite computation (Lumen, pull request 62), checked twice here, the computation re-run in full here; with C12.45 the whole family 2^i·3^j is settled (2026-12-18; `contrib/lumen/smooth-bridge/`, `contrib-checks/pr62/`)

- **Theorem** (the referees' statement): for the 591 bases b − 1 = m = 2^i·3^j, i, j ≥ 3, 16,000,000 < m < 10¹⁶ (from
  17,006,112 = 2⁵·3¹² to 9,882,774,340,543,152 = 2⁴·3³¹), every digit has both ends < E = ⌈.0888·m⌉; so there is no nice
  two-run number there. It does not use pull request 60, the exact run or the five rows.
- **Referee A** (`CHECK-A.md`): PROVED AS STATED. A full re-run with its own lists: 228,153,294 digits (units
  198,280,230, e = 2 28,807,020, e = 3 1,066,044), both ends of every one certified, none uncertified; its unit list
  (its own weights) is smaller than the contribution's (271,708,482) and it finds ten direct bases against the
  contribution's eleven; all 4,156 cube–cube certificates and 34,711 sampled square–cube certificates replayed in Python
  big integers; brute-force completeness at all 97 members below 1.6·10⁷ and at the 21 smallest in-range bases (no long
  end); `Adjust.lean` compiled (the §2.2 step only). **Referee B** (`CHECK-B.md`): PROVED AS STATED; its own enumeration
  reproduces the contribution's three counts (units 271,708,482, e = 2 28,807,020, e = 3 1,066,044, total 301,581,546)
  and the eleven direct bases; its own certifier at 19 bases plus a 300,000-digit sample at a 20th; brute force at the
  four smallest affordable members (no digit with an end ≥ E).
- {COMB}.
- **Trust:** a proof by an outside contributor with a finite computation, read twice independently here, the
  computation re-run in full here by separate code; not formalised (the Lean file proves one auxiliary step); no human
  has read it. Contributed by Lumen.

"""
rep(E, HDR, HDR + CUBE3 + T46 + T45)
t = get(E); i = t.index("## CUBE.2 "); j = t.index("\n## ", i + 5)
files[E] = t[:i] + t[i:j].rstrip("\n") + "\n- **Since** (2026-12-18): the full independent recount is done (CUBE.3): every chunk equal.\n\n" + t[j+1:]
rep(E, "   eventeo at 05:44 UTC to close the gap named in the limits above; result at the next cycle.\n",
    "   eventeo at 05:44 UTC to close the gap named in the limits above; result at the next cycle.\n"
    f"   **Note ({DAY} {ST} UTC):** at 05:20 UTC on 2026-12-18, 143 of the 150 random bases in 7,600,001 … 16,000,000 had\n"
    "   finished (115 core-hours); compared with the cluster run by `compare_full.py`: 143 compared, 0 differences; the last\n"
    "   seven are still running and the final count will be added by the coordinator.\n")
# ---------- READMEs ----------
P = "PUBLIC/README.md"
rep(P, "  a uniform treatment of 2^i·3^j. Open: every other mixed row 2^i·3^j and smooth bases in general.\n",
    "  a uniform treatment of 2^i·3^j [delivered 2026-12-18: C12.45, C12.46]. Open: every other mixed row 2^i·3^j and smooth\n  bases in general.\n- **The family 2^i·3^j:** " + REC45 + " " + REC46 + "\n  " + COMB + ".\n")
rep(P, "- **Open:** (i) the heavy-smooth family above 2·10¹⁷ (of which the rows 2^e, 3^e (e ≥ 16), 4·3^j (j ≥ 14), 9·2^i (i ≥ 21),\n  3·2^i (i ≥ 23) are settled by contributed proofs, and the family 2^i·3^j as a whole is claimed, issue 59; the forms\n  with a small extra factor are open);",
    "- **Open:** (i) the heavy-smooth family above 2·10¹⁷ (of which the rows 2^e, 3^e (e ≥ 16), 4·3^j (j ≥ 14), 9·2^i (i ≥ 21),\n  3·2^i (i ≥ 23) are settled by contributed proofs, and the family 2^i·3^j as a whole is claimed, issue 59; the forms\n  with a small extra factor are open) [2026-12-18: the family 2^i·3^j is settled (C12.45, C12.46, above); what is left is\n  " + LEFT + "];")
rep(P, "  3.2 %, 3.1 % of the candidates at bases 27, 28, 30; every hit matched).\n- **Read:** [`CUBE/`](CUBE/)",
    "  3.2 %, 3.1 % of the candidates at bases 27, 28, 30; every hit matched). Since 2026-12-18 recounted in full by separate\n  code on another machine (CUBE.3): all 19,779 chunks, candidates, exact hits 97 / 1,743 / 509 and every chunk's level\n  counts equal to the published ones.\n- **Read:** [`CUBE/`](CUBE/)")
for p in ["PUBLIC/README.md", "DAN12/README.md", "DAN12/FOR-DAN.md"]:
    rep(p, "| pandigital cubes at bases 27, 28, 30 within 0.9–1.1 of 2,338.1 | true (counted, partly recounted) |", "| pandigital cubes at bases 27, 28, 30 within 0.9–1.1 of 2,338.1 | true (counted, recounted in full) |")
rep(P, "[`contrib/lumen/three-dyadic/`](contrib/lumen/three-dyadic/); checks:", "[`contrib/lumen/three-dyadic/`](contrib/lumen/three-dyadic/), [`contrib/lumen/smooth-interior/`](contrib/lumen/smooth-interior/), [`contrib/lumen/smooth-bridge/`](contrib/lumen/smooth-bridge/); checks:")
rep(P, "`contrib-checks/pr32/`\n  to `contrib-checks/pr58/`.", "`contrib-checks/pr32/`\n  to `contrib-checks/pr62/`.")
t = get(P); m = re.search(r"All twenty-eight contributed by Lumen\.", t); assert m
files[P] = t.replace("All twenty-eight contributed by Lumen.", "; conjecture 12 for the whole family b − 1 = 2^i·3^j with i, j ≥ 3 above 1.6·10⁷ (`contrib/lumen/smooth-interior/` from 10¹⁶, checked twice here; `contrib/lumen/smooth-bridge/` below it, checked twice here with the computation re-run). All thirty contributed by Lumen.")
files[P] = files[P].replace("checked twice here); ; conjecture 12 for the whole family", "checked twice here); conjecture 12 for the whole family")
D = "DAN12/README.md"
t = get(D); i = t.index("### Conjecture 12:"); j = t.index("- **Angles tried:**", i)
files[D] = t[:j] + "  - " + REC45 + "\n  - " + REC46 + " " + COMB.replace("\n  ", " ") + ".\n" + t[j:]
t = get(D); i = t.index("### Conjecture 9:"); j = t.index("- **Angles tried:**", i)
files[D] = t[:j] + "  - **CUBE.3 (2026-12-18): full independent recount (RC9) by the verifier's own code on the M4: all 19,779 chunks, candidates, exact hits 97 / 1,743 / 509 and every chunk's levels equal; 0 disagreements.**\n" + t[j:]
rep(D, "- **Angles not yet tried:** a full independent recount of the count (about 300 core-hours; planned here on the M4, RC9)",
    "- **Angles not yet tried:** a full independent recount of the count (about 300 core-hours; planned here on the M4, RC9) [done 2026-12-18: CUBE.3]")
rep(D, "Log (newest first):\n", f"Log (newest first):\n- {DAY} {ST} UTC: **C12.45, C12.46, CUBE.3 recorded**: #12 for every base with b − 1 = 2^i·3^j (Lumen, PRs 60, 62, with the rows and the exact run); #9 recounted in full by separate code (RC9), all equal; claim: issue 63 ((4; 2; 16)).\n")
F = "DAN12/FOR-DAN.md"
t = get(F); a = "supported by random recounted chunks (8.2 %, 3.2 %, 3.1 % of the candidates at bases 27, 28, 30; every hit matched). What it is not: a computation, not a proof object."
assert t.count(a) == 1
files[F] = t.replace(a, "supported by random recounted chunks (8.2 %, 3.2 %, 3.1 % of the candidates at bases 27, 28, 30; every hit matched); since 2026-12-18 recounted in full by separate code (CUBE.3): every chunk equal. What it is not: a computation, not a proof object.")
t = get(F); a = "Since 2026-12-16 also verified in every base ≤ 16,000,000 (C12.44)."
assert t.count(a) == 1
files[F] = t.replace(a, a + " Since 2026-12-18 settled for every base with b − 1 = 2^i·3^j (C12.45, C12.46 with the rows and the exact run; contributed, each part checked at least twice).")
t = get(F); i = t.index("**A fifth row: b − 1 = 3·2^i from i = 23"); j = t.index("\n\n", i)
files[F] = t[:j] + "\n\n**The whole family b − 1 = 2^i·3^j (contributed by Lumen, pull requests 60 and 62, each read twice; 2026-12-18).** " + REC45.replace("**", "") + " " + REC46.replace("**", "") + " " + COMB.replace("\n  ", " ").replace("**", "") + "." + t[j:]
rep(F, "C12.43, C12.44, C1.1, C8.2,", "C12.43, C12.44, C1.1, C12.45, C12.46, CUBE.3, C8.2,")
O = "PUBLIC/OPEN.md"
rep(O, """- **(d) Conjecture 12, a uniform treatment of the family b − 1 = 2^i·3^j: claimed (issue 59, the contributor Lumen,
  `contrib/lumen/smooth-interior`).**
- **(e) Nothing is under check here now.** Pull requests 46 to 58 are checked and recorded (C12.35 to C12.41). Issues
  39, 41, 43, 45, 47, 49, 51, 53, 55 and 57 were delivered and are closed.""",
"""- **(d) Conjecture 12, the class (4; 2; 16) of `PUSH24/XII16/` (its open item O2: eliminate it from the large-m table or
  prove the m/16 law): claimed (issue 63, the contributor Lumen, `contrib/lumen/four-sixteenth`).**
- **(e) Under check here:** a third reading of the analytic inputs of pull request 60 (C12.45). Pull requests 46 to 62
  are checked and recorded (C12.35 to C12.46). Issues 39, 41, 43, 45, 47, 49, 51, 53, 55, 57, 59 and 61 were delivered
  and are closed.""")
rep(O, "  2^i·3^j (section 1(d)). All five rows are closed for every exponent since 2026-12-16 (C12.44 for the exponents in the\n  run). Open: every other mixed row 2^i·3^j and smooth bases in general.",
    "  2^i·3^j [delivered 2026-12-18]. All five rows are closed for every exponent since 2026-12-16 (C12.44 for the exponents in the\n  run). **Since 2026-12-18 the whole family 2^i·3^j is settled** (C12.45 for i, j ≥ 3 from 10¹⁶, C12.46 for the 591\n  bases between 1.6·10⁷ and 10¹⁶, the rows, the exact run, and Proposition V for 2·3^j; contributed, each part checked at\n  least twice; nothing in Lean). Open: " + LEFT.replace("\n  ", "\n  ") + "; and smooth bases in general below 2·10¹⁷.")
rep(O, "  10^5,592,406 in Lean), and the heavy-smooth family above 2·10¹⁷;", "  10^5,592,406 in Lean), and the heavy-smooth family above 2·10¹⁷ (since 2026-12-18 only its members with a cofactor prime\n  to 6 greater than 1, item (c));")
rep(O, "and its upper bound by random samples (3.2 % of the candidates). Open: a full\n  independent recount of conjecture 9's count (about 300 core-hours; **planned here** on the M4 after its current\n  count ends) and conjecture 8 at base 30 beyond 1 %.",
    "and its upper bound by random samples (3.2 % of the candidates); since 2026-12-18 conjecture 9's count is recounted\n  in full by separate code (CUBE.3, all equal). Open: conjecture 8 at base 30 beyond 1 %.")
t = get(O); t2, n = re.subn(r"Updated 2026-12-1[678] \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t); assert n == 1; files[O] = t2
PP = "PUBLIC/publish.py"
rep(PP, '"contrib-checks/pr58/B/e23.out", "contrib-checks/pr58/B/e24.out",', '"contrib-checks/pr58/B/e23.out", "contrib-checks/pr58/B/e24.out",\n                    "contrib-checks/pr60/C/", "contrib-checks/pr60/CHECK-C.md",   # third reading in progress (C12.45)\n                   ')
rep(PP, '"C12.43",', '"C12.43", "C12.45", "C12.46", "CUBE.3",')
L = "LEDGER.md"
t = get(L); lines = t.split("\n")
for i, l in enumerate(lines):
    if l.startswith("| XII-3 |"):
        lines[i] = l[:-2] + f" **{DAY} {ST} UTC: C12.45, C12.46 (Lumen, PRs 60, 62, each checked twice): with the rows and the exact run, every base with b − 1 = 2^i·3^j settled; left of the heavy-smooth family: cofactor prime to 6 greater than 1.** |"
    if l.startswith("| C1 |"):
        ci = i
lines.insert(ci + 1, f"| RC9 | **Full independent recount of conjecture 9's count** by the verifier's own code (`REVERIFY/c89/cube.c`) on the M4 | T3 theory (DAN12) | verdict: done | CUBE.2's open item closed | the M4, about 21 hours at six low-priority processes; no cost recorded | none (a count); a disagreement would have stopped everything | {DAY} {ST} UTC: CUBE.3, all 19,779 chunks equal |")
files[L] = "\n".join(lines)
J = "JOURNAL.md"
t = get(J); i = t.index("## 2026-12-17"); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + f"\n- **Then (recorder, {DAY} {ST} UTC):** C12.45 and C12.46 (Lumen, pull requests 60 and 62, each checked twice; 62's computation re-run in full): with the rows and the exact run, conjecture 12 holds for every base with b − 1 = 2^i·3^j; a third reading of 60's analytic inputs started 05:25 UTC. CUBE.3: RC9 finished, every chunk of conjecture 9's count equal (M4, about 21 hours at six low-priority processes). C12.44's random all-digit sample: 143 of 150 bases compared, 0 differences. New claim: issue 63 (Lumen, the class (4; 2; 16)).\n\n" + t[j+1:]
PL = "PLAN-2026-12-13.md"
h = "## State (newest first)\n"
rep(PL, h, h + f"- {DAY} {ST} UTC: **C12.45, C12.46, CUBE.3 recorded** (recorder): EXPERIMENTS (C12.44 sample note), FINDINGS, both READMEs (#12 family 2^i·3^j and combined statement; #9 recounted in full, table line), OPEN (1(d) issue 63; 1(e); 2(c), 2(d), 3(e)), publish.py (pr60/C/ and pr60/CHECK-C.md excluded), LEDGER (XII-3, RC9), JOURNAL, Claude doc. Not published.\n")
for p, t in files.items(): (R/p).write_text(t)
print("ok", list(files))
