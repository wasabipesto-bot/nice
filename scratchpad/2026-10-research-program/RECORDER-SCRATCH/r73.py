import sys, pathlib, re
R = pathlib.Path("/home/claude/projects/nice/scratchpad/2026-10-research-program")
ST = sys.argv[1]; DAY = "2026-12-19"
files = {}
def get(p):
    if p not in files: files[p] = (R/p).read_text()
    return files[p]
def rep(p, old, new, n=1):
    t = get(p); c = t.count(old); assert c == n, (p, old[:70], c); files[p] = t.replace(old, new)
def since(p, head, line):
    t = get(p); i = t.index(head); j = t.index("\n## ", i + 5)
    files[p] = t[:i] + t[i:j].rstrip("\n") + "\n" + line + "\n\n" + t[j+1:]

OLD72 = ("Conjecture 12 is still open only for 16,000,000 < b − 1 < 10⁹, and there only for digits that share a factor "
         "with b − 1: by C12.59 it remains to show that a non-unit digit with a long end lies in the eleven classes, "
         "which by C12.66 means (1) reducing branch (i) to the eleven classes and (2) excluding branch (ii) (claimed by "
         "Lumen, issue 97).")
MARK = f" [superseded {DAY}: C12.67–C12.69]"
OPEN_SENT = ("Conjecture 12 is open only for 16,000,000 < b − 1 < 10⁹, and there only through three residual families of "
             "digits, (g, Q, t) = (3, 1, 6), (4, 1, 6), (9, 4, 3) (in (g; Q; |τ|) form (3; 1; 18), (4; 1; 24), (9; 4; 27)): "
             "either they are shown to have no long end in that range, or the reduction C12.59 is extended to them "
             "(claimed by Lumen, issue 103). Evidence, not proof: the referees' exact computations found no long end at "
             "those triples in the range (5,982 digits at 1,831 moduli).")
CHAIN = ("for every m = b − 1 with 16,000,000 ≤ m < 10⁹, 5 ∤ m, m ≢ 2 (mod 4), a non-unit digit with a long end lies in the "
         "eleven classes or in the three residual triples (C12.66–C12.69; written proofs with computed ledgers and an exact "
         "certificate, each checked twice, not in Lean, not read by a person; no third reading yet: the whole chain at "
         "16,000,000 gets one when the residual triples are settled). This does not yet give the hypothesis of C12.59")
REC67 = ("**C12.67 (2026-12-19, contributed by Lumen, pull request 98, checked twice):** for m = b − 1 ≥ 16,000,000, 5 ∤ m, "
         "m ≢ 2 (mod 4), a non-unit digit with a long end satisfies Q·x³ = g·m·A + τ with gcd(A, Q) = 1, 1 ≤ Q ≤ 64, "
         "1 ≤ |τ|/g ≤ 300; no upper bound on m; branch (ii) of C12.66 is no longer needed (`contrib/lumen/phase-box/`).")
REC68 = ("**C12.68 (2026-12-19, contributed by Lumen, pull request 100, checked twice; partial):** under that relation, "
         "written Q·X/g = m·A + u, t = |u| ≤ 300, (g, d, Q, t) lies in an explicit table: 175 triples (g, Q, t) of 27,456, "
         "the eleven classes among them, with the extra pair (Q, t) = (6, 12) at g = 4 (`contrib/lumen/box-descent/`).")
REC69 = ("**C12.69 (2026-12-19, contributed by Lumen, pull request 102, checked twice):** for 16,000,000 ≤ m < 10⁹ and "
         "(g, d, Q, t) in that table, (g, Q, t) is one of the eleven classes or one of the three residual triples "
         "(3, 1, 6), (4, 1, 6), (9, 4, 3) (`contrib/lumen/progression-grid/`). With C12.66–C12.68: " + CHAIN + ".")
RECS = [REC67, REC68, REC69]

# ================= EXPERIMENTS =================
E = "EXPERIMENTS.md"
HDR = "interleaved A/B, ≥3 rounds, median and spread per scenario, no scenario −2 %.\n\n"
T69 = f"""## C12.69 Conjecture 12, 16,000,000 ≤ b − 1 < 10⁹: a non-unit digit in the table of C12.68 is in the eleven classes or in three residual triples (3, 1, 6), (4, 1, 6), (9, 4, 3): a contributed written proof with a computed ledger and an exact certificate (Lumen, pull request 102), checked twice here; with C12.66–C12.68 the chain sentence below (2026-12-19; `contrib/lumen/progression-grid/`, `contrib-checks/pr102/`)

- **Statement** (the referees'): let 16,000,000 ≤ m = b − 1 < 10⁹, 5 ∤ m, m ≢ 2 (mod 4), 1 ≤ x < m, g = gcd(m, x²) > 1,
  X = x³, d = gcd(m, X), with a long end; suppose Q·X/g = m·A + u, gcd(Q, A) = 1, t = |u| > 0 and (g, d, Q, t) in the
  table of C12.68 (a hypothesis here). Then (g, Q, t) is one of the eleven classes or one of (3, 1, 6), (4, 1, 6),
  (9, 4, 3); in (g; Q; |τ|) form (τ = g·u) the three residuals are (3; 1; 18), (4; 1; 24), (9; 4; 27). The certificate
  covers m ≤ 10⁹ (closed).
- **Referee A** (`CHECK-A.md`): PROVED AS STATED (a conditional, partial result). Completeness: 267 quadruples, 175
  triples; without the eleven, the three residuals and 44 quadruples failing gcd(g, Q·step) | t, exactly the 199 rows of
  `choices.txt`. All 199 rows in exact arithmetic: least margin the second test at (4,4,3,6), r = 3, in
  [0.0026696, 0.0038613]; with the parameters kept, that line fails between 14·10⁶ and 15·10⁶ (about 7 % room in m).
  The §5 certificate implemented a second time (own C program): 6,416 cases (72, 512, 5,832 for h = 3, 4, 9), none
  unresolved; leaf counts differ from the contributor's (11,273 against 15,070; another split strategy), as they may.
  `Grid.lean` compiled (exit 0; auxiliary algebra only).
- **Referee B** (`CHECK-B.md`): NOT REFUTED; §1, the §2 arithmetic, the transfer of the joint bound, (5), the parity step
  and the §5 identities re-derived; the 199 margins and the certificate not redone. Controls: no long end at any excluded
  quadruple (16,296 real in-table digits; all 126 quadruples that have a digit). **The three residual triples (evidence,
  not proof):** no long end among 5,982 digits at 1,831 moduli in 16,000,000 ≤ m < 10⁹; longest ends .05555·m (3,1,6),
  .08352·m (4,1,6), .03727·m (9,4,3), near 1/18, 1/12, 1/27 of m (the end-length law). Below 16,000,000 four long ends at
  those triples, all at m < 2,000: b = 1,294, 1,757, 1,865, 1,965; none for 2,000 < b ≤ 10⁶; none in the exact run's
  class table to 1.6·10⁷.
- **Chain sentence (A, every hypothesis now checked twice):** {CHAIN}.
- **Not checked:** XII15 Lemmas A, B, C, G, H, Corollary A, SL §5 and (9) beyond their stated forms; the rank-three lemma;
  parameter searches for the residual triples (A); B did not redo the margins or the certificate, or compile.
- **Trust:** written proof with a computed ledger and an exact certificate by an outside contributor, read twice here,
  the ledger and the certificate recomputed by one referee; not in Lean beyond auxiliary algebra; not read by a person.
  Contributed by Lumen.

"""
T68 = """## C12.68 Conjecture 12, non-unit digits from b − 1 ≥ 16,000,000 under the relation of C12.67: (g, d, Q, t) lies in an explicit table of 175 triples (g, Q, t) out of 27,456: a contributed written proof with a computed ledger (Lumen, pull request 100), checked twice here; partial (2026-12-19; `contrib/lumen/box-descent/`, `contrib-checks/pr100/`)

- **Statement** (the referees'): let m = b − 1 ≥ 16,000,000, 5 ∤ m, m ≢ 2 (mod 4), x with g = gcd(m, x²) > 1, X = x³,
  d = gcd(m, X), and a long end. If Q·X/g = m·A + u with gcd(Q, A) = 1, 1 ≤ Q ≤ 64, 1 ≤ t = |u| ≤ 300, then (g, d, Q, t)
  lies in the table at the head of `PROOF.md`: seven (g, d) rows, t a positive multiple of the step up to the listed
  bound for that Q, plus (Q, t) = (6, 12) at g = 4 for both d; 175 triples (g, Q, t) after forgetting d, the eleven
  classes among them. No claim that every triple occurs.
- **Referee A** (`CHECK-A.md`): PROVED AS STATED (a partial result). Its own run of all 43,456 inputs (27,456 after
  forgetting d) gives a table identical to the contributor's in every row. Tightest origin margin (9,27) ≥ 15.6 ppm at
  (Q, t) = (2, 39). The largest group-test left side is 14,617,908 = 27·108·(57² + 9·14²) at (9,27), group 5, line
  (1,1,108). Below 16,000,000 the argument holds at 15,000,000 (the table grows by 17 pairs), fails at 14,500,000
  (at that line) and holds again at 14,000,000: failure is not monotone in M. `Descent.lean` compiled (exit 0;
  auxiliary). Slip: "the first (q₀, t₀)" in §4 (wording only).
- **Referee B** (`CHECK-B.md`): NOT REFUTED; the structural steps re-derived; the finite calculation not recomputed.
  Controls: every non-unit long end in the data below 10⁶ (with m ≢ 2 mod 4) has its quadruple in the table, including
  four non-class long ends at m < 2,000 (m = 1,293, 1,756, 1,964, 1,864; residual triples of C12.69); above 16,000,000,
  62,685 constructed digits: 30,014 outside the table at 6,556 bases (no long end, longest .02351·m) and 32,671 inside,
  non-class, at 11,731 bases (no long end, longest .08316·m at (4,4,1,6)).
- **Not checked:** NB's constants and caps (cited from the pull request 96 reports); B did not redo the computation or
  compile; why (7, 14), (8, 16), … at g = 4 fall out (B).
- **Trust:** a written proof with a computed ledger by an outside contributor, read twice here, the computation redone
  by one referee; Lean for auxiliary steps; not read by a person. Contributed by Lumen.

"""
T67 = """## C12.67 Conjecture 12, non-unit digits from b − 1 ≥ 16,000,000: a long digit satisfies Q·x³ = g·m·A + τ, gcd(A, Q) = 1, Q ≤ 64, |τ|/g ≤ 300 (branch (ii) of C12.66 no longer needed): a contributed written proof with a computed ledger (Lumen, pull request 98), checked twice here (2026-12-19; `contrib/lumen/phase-box/`, `contrib-checks/pr98/`)

- **Statement** (the referees'): for m = b − 1 ≥ 16,000,000 with 5 ∤ m and m ≢ 2 (mod 4) and a digit x with
  g = gcd(m, x²) > 1 and J(x) or K(x) ≥ ⌈m/10⌉: Q·x³ = g·m·A + τ with gcd(A, Q) = 1, 1 ≤ Q ≤ 64, 1 ≤ |τ|/g ≤ 300 (g | τ).
  No upper bound on m. It uses C12.66, its statement and parts of its proof.
- **Referee A** (`CHECK-A.md`): PROVED, WITH THE GAPS FILLED (one slip in §6, repaired: the stated reason
  "3(1/w′ + 1/a′)/8 < 6" is false, 6.1086; the bound ≤ 6/B holds by another line, and even with 6.1086 the §6 margin
  stays above .005). The finite calculation of §5 over all 2,666 triples in its own code (interval arithmetic): minimum
  margin at (4,8),(1,1,4) in [0.00085167, 0.00095752]; with the same triples the ledger first fails between 12.4·10⁶
  and 12.5·10⁶. Completeness: the 2,666 triples are a superset of everything C12.66 allows. §6 (the diagonal
  (3,3),(1,1,1)): margin .0052187, holding down to about 3.84·10⁶. `Pair.lean` compiled (exit 0; the separation lemma
  only). A reused the interval code of the pull request 96 referee A for one function.
- **Referee B** (`CHECK-B.md`): PROVED, WITH THE GAPS FILLED, conditional on A's certification of §5 (the §6 slip
  repaired, one typo, unwritten steps of §2 written out). Numerical attack: eight moduli ≥ 16,000,000, 1,278,323 exact
  ends of digits in branch (ii) but not (i): none long, longest .00076·m; true alias sums at most .995 of the §4
  allowance; no block ever held two aliases with δ < λ (the block statement is true in that sense).
- **Not checked:** SL (6)–(7) and XII15 Lemma C (as cited); the §5 ledger at (3,3),(1,1,1) (A); B did not certify §5
  or compile.
- **Trust:** a written proof with a computed ledger by an outside contributor, read twice here, the ledger recomputed
  in interval arithmetic by one referee; Lean for the separation lemma only; not read by a person. Contributed by Lumen.

"""
rep(E, HDR, HDR + T69 + T68 + T67)
rep(E, OLD72, OLD72 + MARK)
since(E, "## C12.66 ", f"- **Since** ({DAY} {ST} UTC): branch (ii) is no longer needed (C12.67); branch (i) is reduced by C12.68 and\n  C12.69 to the eleven classes and three residual triples for 16,000,000 ≤ m < 10⁹.")
since(E, "## C12.59 ", f"- **Since** ({DAY} {ST} UTC): " + CHAIN + "; what is open is the three residual triples (issue 103).")

# ================= READMEs, FINDINGS =================
P = "PUBLIC/README.md"; D = "DAN12/README.md"; F = "DAN12/FOR-DAN.md"
for p in [P, D]:
    rep(p, "- **Where it stands (2026-12-19, updated 01:55 UTC):**", f"- **Where it stands ({DAY}, updated {ST} UTC):**")
    t = get(p); i = t.index("- **Where it stands"); j = t.index("\n", i)
    line = t[i:j]; assert line.count(OLD72) == 1
    line = line.replace(OLD72, f"[{DAY}, earlier: " + OLD72 + "] Since then (C12.67–C12.69): " + CHAIN + ". " + OPEN_SENT)
    files[p] = t[:i] + line + t[j:]
t = get(P); k = t.index("- **Units from 16,000,000 and the non-unit box"); k2 = t.index(OLD72, k); files[P] = t[:k2] + OLD72 + MARK + t[k2 + len(OLD72):]
NEWB = ("- **The non-unit half from 16,000,000 (contributed by Lumen, 2026-12-19; checks `contrib-checks/pr98/` to "
        "`contrib-checks/pr102/`):** " + " ".join(RECS) + " " + OPEN_SENT + "\n")
t = get(P); i = t.index("- **Units from 16,000,000 and the non-unit box"); j = t.index("\n- **", i + 5) + 1
files[P] = t[:j] + NEWB + t[j:]
rep(P, "  to `contrib-checks/pr96/`.", "  to `contrib-checks/pr102/`.")
rep(P, "[`contrib/lumen/nonunit-box/`](contrib/lumen/nonunit-box/); checks:",
    "[`contrib/lumen/nonunit-box/`](contrib/lumen/nonunit-box/),\n  [`contrib/lumen/phase-box/`](contrib/lumen/phase-box/), [`contrib/lumen/box-descent/`](contrib/lumen/box-descent/),\n  [`contrib/lumen/progression-grid/`](contrib/lumen/progression-grid/); checks:")
rep(P, " All forty-seven contributed by Lumen.",
    "; conjecture 12, the non-unit half from 16,000,000: the relation with Q ≤ 64, |τ|/g ≤ 300 (`contrib/lumen/phase-box/`),"
    " the table of 175 triples (`contrib/lumen/box-descent/`) and the eleven classes plus three residual triples below 10⁹"
    " (`contrib/lumen/progression-grid/`), each checked twice here. All fifty contributed by Lumen.")
t = get(D); i = t.index("### Conjecture 12:"); j = t.index("- **Angles tried:**", i)
files[D] = t[:j] + "".join("  - " + r + "\n" for r in RECS) + t[j:]
rep(D, "Log (newest first):\n", f"Log (newest first):\n- {DAY} {ST} UTC: **C12.67–C12.69 recorded**: #12, non-unit digits from 16,000,000 to 10⁹ reduced to the eleven classes and three residual triples (Lumen, PRs 98, 100, 102, each checked twice); open only through (3, 1, 6), (4, 1, 6), (9, 4, 3); claim: issue 103.\n")
t = get(F); n = t.count(OLD72); assert n == 2
i1 = t.index(OLD72); i2 = t.index(OLD72, i1 + 10)
# first occurrence: status bullet (append marker and new sentence); second: paragraph (marker only)
t = t[:i2] + OLD72 + MARK + t[i2 + len(OLD72):]
t = t[:i1] + OLD72 + MARK + f" Since {DAY} (later): " + CHAIN + ". " + OPEN_SENT + t[i1 + len(OLD72):]
files[F] = t
t = get(F); i = t.index("**Units from 16,000,000, and the non-unit box"); j = t.index("\n\n", i)
files[F] = (t[:j] + "\n\n**The non-unit half from 16,000,000 (contributed by Lumen, pull requests 98, 100, 102, each read twice; 2026-12-19).** "
            + " ".join(r.replace("**", "") for r in RECS) + " " + OPEN_SENT + t[j:])
rep(F, "C12.65, C12.66,", "C12.65, C12.66, C12.67, C12.68, C12.69,")

# ================= OPEN =================
O = "PUBLIC/OPEN.md"
rep(O, """- **(d) Conjecture 12, excluding branch (ii) of C12.66 (item 2(d)): claimed (issue 97, the contributor Lumen,
  acknowledged).** Also Lumen's and still open: issue 95, the box for the cube alone (not delivered; C12.66 is the
  partial result).""",
"""- **(d) Conjecture 12, the three residual triples (3, 1, 6), (4, 1, 6), (9, 4, 3) for 16,000,000 < b − 1 < 10⁹ (item
  2(d)): claimed (issue 103, the contributor Lumen, acknowledged).** Also Lumen's and still open: issue 99 (partly
  delivered, C12.68). [Delivered 2026-12-19: issues 95 and 97, C12.67; issue 101, C12.69.]""")
rep(O, "Pull requests 46 to 96 are checked and recorded (C12.35 to C12.66).", "Pull requests 46 to 102 are checked and recorded (C12.35 to C12.69).")
rep(O, "89, 91 and 93 were delivered and are closed; issue 95 stays open.", "89, 91, 93, 95, 97 and 101 were delivered and are closed; issue 99 stays open (partly delivered).")
rep(O, "The chain at 16,000,000 (C12.64, C12.65 and the non-unit half) will\n  be read as one argument when the non-unit half is in.",
    "The chain at 16,000,000 (C12.64–C12.69) will be read as one argument\n  when the residual triples are settled.")
CONTRIB = """- **Conjecture 12, the non-unit half from 16,000,000** (contributed by Lumen, pull requests 98, 100, 102, each checked
  twice here: `contrib-checks/pr98/`, `contrib-checks/pr100/`, `contrib-checks/pr102/`): the relation with Q ≤ 64,
  |τ|/g ≤ 300 (C12.67), the table of 175 triples (C12.68, partial), and below 10⁹ the eleven classes or three residual
  triples (C12.69) (`contrib/lumen/phase-box/`, `contrib/lumen/box-descent/`, `contrib/lumen/progression-grid/`).
"""
t = get(O); i = t.index("(`contrib/lumen/nonunit-box/`; C12.66)."); j = t.index("\n", i) + 1
files[O] = t[:j] + CONTRIB + t[j:]
rep(O, "**What is open now:** " + OLD72, "**What is open now:** " + OLD72 + MARK + f"\n  [{DAY}, later] With C12.66–C12.69: " + CHAIN + ". **What is open now:** " + OPEN_SENT)
rep(O, "  no long unit digit from 16,000,000].]",
    "  no long unit digit from 16,000,000].] [2026-12-19: non-unit digits from 16,000,000 to 10⁹ reduced to the eleven classes and\n  three residual triples (C12.67–C12.69); the residual triples claimed (issue 103, section 1(d)).]")
t = get(O); t2, n = re.subn(r"Updated 2026-12-1[6789] \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t); assert n == 1; files[O] = t2

# ================= publish.py =================
PP = "PUBLIC/publish.py"
t = get(PP); t2, n = re.subn(r'\n[ ]*"contrib-checks/pr98/", "contrib-checks/pr100/", "contrib-checks/pr102/",[^\n]*', "", t); assert n == 1; files[PP] = t2
rep(PP, '"contrib-checks/pr94/B/m4_outputs.tgz", "contrib-checks/pr96/B/classify_elines.txt",   # raw outputs, 1.4 MB, 2.9 MB\n',
    '"contrib-checks/pr94/B/m4_outputs.tgz", "contrib-checks/pr96/B/classify_elines.txt",   # raw outputs, 1.4 MB, 2.9 MB\n'
    '                    "contrib-checks/pr100/B/m4-results.tar.gz", "contrib-checks/pr100/B/m4/g_zero.txt",   # raw outputs, 1.3 MB, 1.2 MB\n')
rep(PP, '"C12.65", "C12.66",', '"C12.65", "C12.66", "C12.67", "C12.68", "C12.69",')

# ================= LEDGER, JOURNAL =================
L = "LEDGER.md"
t = get(L); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| XII-3 |"):
        lines[i] = l[:-2] + f" **{DAY} {ST} UTC: C12.67–C12.69 (Lumen, PRs 98, 100, 102; six referees): non-unit digits with a long end for 16,000,000 ≤ b − 1 < 10⁹ lie in the eleven classes or three residual triples (3, 1, 6), (4, 1, 6), (9, 4, 3); open only through those (claim: issue 103). eventeo on 05:42–06:12 UTC, then off; the M4 for the B referees.** |"; hit += 1
    if l.startswith("| XII-15/XII-16 |"):
        lines[i] = l[:-2] + f" **{DAY} {ST} UTC: non-units from 16,000,000: Q ≤ 64, |τ|/g ≤ 300 (C12.67); a table of 175 triples (C12.68); below 10⁹ the eleven classes plus three residual triples (C12.69).** |"; hit += 1
assert hit == 2
files[L] = "\n".join(lines)
J = "JOURNAL.md"
t = get(J); i = t.index("## 2026-12-19"); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Then (recorder, {DAY} {ST} UTC):** C12.67–C12.69 (Lumen, pull requests 98, 100, 102; six referees, none negative; findings posted 06:23, 06:27, 06:31 UTC): the non-unit half for 16,000,000 ≤ b − 1 < 10⁹ is reduced to the eleven classes and three residual triples (3, 1, 6), (4, 1, 6), (9, 4, 3); open only through those (claim: issue 103; issues 95, 97, 101 closed, 99 open). Evidence only: no long end at the residual triples in the referees' samples in the range. Machines: eventeo on 05:42–06:12 UTC for the three compiles, two own-code runs and one certificate, then off; the M4 for the B referees. Deviations as reported: B of 102 wrote FIRST.md after reading the proof (statement and proof are one file), had an idle shell wrapper beside its two processes on the M4, and ran four short scripts on ivory; A of 98 reused the interval code of referee A of 96 for one function. Usage at 06:31 UTC: 76 % / 67 % (estimates).\n\n") + t[j+1:]
for p, t in files.items(): (R/p).write_text(t)
print("ok", list(files))
