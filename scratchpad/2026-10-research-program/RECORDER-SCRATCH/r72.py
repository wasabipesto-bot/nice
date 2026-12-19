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

OPEN_SENT = ("Conjecture 12 is still open only for 16,000,000 < b − 1 < 10⁹, and there only for digits that share a factor "
             "with b − 1: by C12.59 it remains to show that a non-unit digit with a long end lies in the eleven classes, "
             "which by C12.66 means (1) reducing branch (i) to the eleven classes and (2) excluding branch (ii) (claimed by "
             "Lumen, issue 97).")
UNITS = ("for every m = b − 1 ≥ 16,000,000, of any factorisation, no unit digit has a long end (C12.64 with C12.65; written "
         "proof with a computed ledger and an exact certificate, each part checked twice, the ledger of pull request 92 "
         "recomputed by one referee, the certificate run by the contributor and by one referee; not in Lean; not read by a "
         "person; no third reading yet: the chain at 16,000,000 will be read as one argument when the non-unit half is in)")
REC64 = ("**C12.64 (2026-12-19, contributed by Lumen, pull request 92, checked twice; a necessary condition):** for m = b − 1 ≥ "
         "16,000,000 (any factorisation) and a unit digit x with a long end, t₀ = m‖x³/m‖, H_Z = m/gcd(m, x − Z): if t₀ ≤ 20, "
         "x³ ≡ Z³ (mod m) for a Z ∈ {±1, ±2} and H_Z ≤ 231 (|Z| = 1) or ≤ 159 (|Z| = 2); if t₀ ≥ 21, x² ≡ ±N (mod m) with "
         "N ≤ 5, or H_Z ≤ 100 for a Z = ±1, or H_Z ≤ 64 for a Z = ±2 (`contrib/lumen/unit-list/`).")
REC65 = ("**C12.65 (2026-12-19, contributed by Lumen, pull request 94, checked twice):** (a) small squares and (b) rational "
         "shifts close every alternative of C12.64 (with XII15 Lemma T, C12.60 for 2 ≤ h ≤ 9 at |Z| = 1, an exact "
         "certificate for 16,000,000 ≤ m < 10⁹ run by the contributor and independently by one referee, C12.62 from 10⁹); "
         "(c) with C12.64: " + UNITS + " (`contrib/lumen/unit-residuals/`).")
REC66 = ("**C12.66 (2026-12-19, contributed by Lumen, pull request 96, checked twice; a PARTIAL result, it closes nothing by "
         "itself):** for m = b − 1 ≥ 16,000,000, 5 ∤ m, m ≢ 2 (mod 4), a non-unit digit with a long end has (g, d) in one of "
         "seven rows and either (i) Q·x³ = g·m·A + τ, gcd(Q, A) = 1, Q ≤ 64, 1 ≤ |τ|/g ≤ 300, or (ii) one of an explicit list "
         "of directions (l ≤ 7, |n| ≤ 8, r ≤ 340, per-row caps); the eleven classes lie in (i) (`contrib/lumen/nonunit-box/`).")
RECS = [REC64, REC65, REC66]

# ================= EXPERIMENTS =================
E = "EXPERIMENTS.md"
HDR = "interleaved A/B, ≥3 rounds, median and spread per scenario, no scenario −2 %.\n\n"
T66 = f"""## C12.66 Conjecture 12, non-unit digits from b − 1 ≥ 16,000,000 (5 ∤ m, m ≢ 2 mod 4): a long digit is in branch (i) (Q ≤ 64, |τ|/g ≤ 300) or branch (ii) (an explicit list of directions): a contributed written proof (Lumen, pull request 96), checked twice here; a PARTIAL result that closes nothing by itself (2026-12-19; `contrib/lumen/nonunit-box/`, `contrib-checks/pr96/`)

- **Statement** (the referees'): let m = b − 1 ≥ 16,000,000 with 5 ∤ m and m ≢ 2 (mod 4), 1 ≤ x < m, X = x³,
  g = gcd(m, x²) > 1, d = gcd(m, X), Z = m/d. Then (g, d) is one of (3,3), (4,4), (4,8), (7,7), (8,8), (9,9), (9,27). If
  J(x) or K(x) ≥ ⌈m/10⌉, then (i) Q·X = g·m·A + τ with gcd(Q, A) = 1, 1 ≤ Q ≤ 64, 1 ≤ |τ|/g ≤ 300, or (ii) for a listed
  coprime (l, |n|) with l ≤ 7, |n| ≤ 8 and either sign of n, r = Z/gcd(Z, l + nR) is at most the row's cap (all caps
  ≤ 340). The eleven classes lie in branch (i) (Q ≤ 3, |τ|/g ≤ 8).
- **Referee A** (`CHECK-A.md`): PROVED AS STATED (a partial result). The seven margins μ in fixed-point interval
  arithmetic (millionths): (3,3) [4787.3, 4876.6], (4,4) [4558.1, 4635.4], (4,8) [2897.1, 3002.9], (7,7) [5001.6, 5069.1],
  (8,8) [5010.2, 5075.9], (9,9) [5931.8, 5994.0], (9,27) [2019.9, 2108.9]; the smallest, row (9,27), is ≥ 0.0020199
  (the contributor's printed 0.002009); with these parameters the rows fail only near 5.6–10.9·10⁶. A's own caps
  (with its lower bound on μ) are the same as or tighter than the stated ones; with the contributor's printed μ the
  largest r per row is 222, 256, 336, 210, 198, 142, 276 against the stated 222, 260, 340, 210, 198, 142, 276, so the
  stated caps hold as upper caps. `Charge.lean` compiled (exit 0, the contributor's pin; auxiliary steps only: the
  determinant divisibility, the interchange of sums, the positive-part excess). Slip: "B = 32 or 64" (128 and 256 also
  listed in `price.py`, inadmissible, no effect).
- **Referee B** (`CHECK-B.md`): PROVED, WITH THE GAPS FILLED (three, none changes the statement: the reduction keeps
  |τ|/g ≤ 300; α(kP) = √gcd(k, r)·α(P) needs gcd(Z/G, (L + nR)/G) = 1; the exceptional box charge is at the clip),
  conditional on the directed arithmetic of §5 and `cap.py` (A's part). Adversarial test of (3): largest ratio 0.436.
  Controls: all 46,319 distinct non-unit digits with a long end below 10⁶ and all 932,898 E lines of the exact run (by its
  class table) are in branch (i). Above 16,000,000, at six moduli (its table; one sentence of the report says five),
  exact ends of every digit in the (ii) envelope and not in (i), 1,360,586 digits: no long end, longest 0.00067·m.
- **Planning measurements (referees' estimates, not results):** A: roughly 10³–10⁴ candidates per row and base, about
  10¹²–10¹³ candidate digits over the gap; checking each exactly "does not look within reach". B: about 3·10⁵ core-hours
  for branch (ii) alone at 1.0–1.7 ms per digit (M4), with the per-base counts of its table; "not within reach as a direct
  computation over every base".
- **Not checked:** the directed arithmetic of §5 and `cap.py` by B; SL (6)–(7) and XII15 Lemma B(d) (as cited in C12.63);
  `cap.py`'s full dictionaries (A did not run it); B did not compile.
- **What is open now:** {OPEN_SENT}
- **Trust:** a written proof by an outside contributor, read twice here, the margins in interval arithmetic by one
  referee; Lean for auxiliary steps; not read by a person. Contributed by Lumen.

"""
T65 = f"""## C12.65 Conjecture 12: with C12.64, no unit digit has a long end for every b − 1 ≥ 16,000,000, of any factorisation: (a) small squares, (b) rational shifts with an exact certificate, (c) the assembly: a contributed proof (Lumen, pull request 94), each part checked twice here (2026-12-19; `contrib/lumen/unit-residuals/`, `contrib-checks/pr94/`)

- **(a) Small squares** (statement of both referees): for m ≥ 16,000,000, a unit x with x² ≡ d (mod m), 1 ≤ |d| ≤ 5, and
  m‖x³/m‖ ≥ 21 has J(x), K(x) < ⌈m/10⌉. A and B: PROVED AS STATED. Margin at m = 16,000,000: ≥ 0.0019589 (A, exact
  rationals; first failure near 8.72·10⁶), +0.001929 at t₀ = 21 (B); at that m, t₀ ≥ 16 would already suffice (both).
- **(b) Rational shifts:** for m ≥ 16,000,000, a unit x, Z ∈ {{±1, ±2}}, h = m/gcd(m, x − Z): both ends are short if
  |Z| = 1 and h ≤ 100; |Z| = 1, h ≤ 231 and x³ ≡ Z³; |Z| = 2 and h ≤ 64; or |Z| = 2, h ≤ 159 and x³ ≡ Z³. A: PROVED, WITH
  ONE-LINE GAPS FILLED (six, none changes the statement). B: NOT REFUTED (coordinates, grouping and tests re-derived;
  the certificate's logic read; not re-run). Closed by (A's report): |Z| = 1, h = 1 (x = ±1) by XII15 Lemma T; |Z| = 1,
  2 ≤ h ≤ 9 by C12.60 (size condition at most 14,108,672); every other row for 16,000,000 ≤ m < 10⁹, including x = 2 and
  x = m − 2, by the exact certificate; rows with h > 1 and h | u by (a); m ≥ 10⁹ by C12.62.
- **The certificate, run twice:** referee A implemented it again with its own C program (exact 128-bit interval
  arithmetic) and ran all rows: rows 68,027,880, rows sent to (a) 1,092,528, shift bits 4,657,183,832, unresolved 0 — the
  same as the contributor's run. The refinement counts differ, as they may (other k lists, integer bisection, exact
  member tests): bits needing refinement 146,391 (contributor) against 141,734 (A); interval nodes 3,365,551 against
  4,753,186.
- **(c) Assembly:** IF C12.64 holds THEN no unit digit has a long end for any m ≥ 16,000,000: correct as a conditional
  (A and B, case by case).
- **Recorded consequence of C12.64 + C12.65:** {UNITS}.
- **Controls:** A: 119 real (m, x) against the definitions, 0 failures. B: 64,598 digits at 27 moduli from 16·10⁶ to
  10⁹, exact ends: no long end, longest 6.41·10⁻⁴·m in the claim's rows.
- **Lean:** `Coordinates.lean` compiled by A against this program's packages (not the author's pin), exit 0; seven local
  identities only (`lift`, `cell`, `address`, `shift`, `stable`, `binomial`, `locate`).
- **Not checked:** C12.64, C12.60, C12.62 and XII15 Lemmas A–C, T beyond their stated forms; B did not re-run the
  certificate or compile; the contributed programs (not run).
- **Trust:** written proof with a computed ledger and an exact certificate, each part checked twice; not in Lean; not
  read by a person. Contributed by Lumen.

"""
T64 = """## C12.64 Conjecture 12, unit digits from b − 1 ≥ 16,000,000: a necessary condition for a long end (a short list of shapes): a contributed written proof with a computed ledger (Lumen, pull request 92), checked twice here (2026-12-19; `contrib/lumen/unit-list/`, `contrib-checks/pr92/`)

- **Statement** (the referees'): for m = b − 1 ≥ 16,000,000 (any factorisation) and a unit x with J(x) or K(x) ≥ ⌈m/10⌉,
  with t₀ = m‖x³/m‖ and H_Z = m/gcd(m, x − Z): if t₀ ≤ 20, x³ ≡ Z³ (mod m) for a Z ∈ {±1, ±2} and H_Z ≤ 231 (|Z| = 1) or
  ≤ 159 (|Z| = 2); if t₀ ≥ 21, x² ≡ ±N (mod m) for some 1 ≤ N ≤ 5, or H_Z ≤ 100 for a Z = ±1, or H_Z ≤ 64 for a Z = ±2.
  A necessary condition only.
- **Referee A** (`CHECK-A.md`): PROVED AS STATED; the whole ledger recomputed in interval arithmetic (865 phase cases,
  same caps and D sequence): worst ratio [0.975012, 0.975013] (line (1,6), r = 1, u₀ = 0; claimed ≤ .975107). With the caps
  allowed to move, the argument closes at 14,200,000 and first fails at about 14,100,000. Sharpenings: t₀ ∈ {1, 8} in the
  first case, and gcd(H_Z, 10) = 1; the 100 and 64 are upper caps: the same ledger proves the second case with 36 and 15
  (thin at 36). **Referee B** (`CHECK-B.md`): NOT REFUTED; every structural step re-derived (spacing lemma, row
  maximisation, §3 tails, §4 surcharge, r = H_Z, gcd(r, 10) = 1, §§5–7 coherence and exhaustiveness); caps 231, 159 and
  the §5 caps reproduced; the numerical ledger not redone. Controls: the row DP against exhaustive subsets (4,024
  instances) and real gcd rows (18,138 pairs), 0 mismatches; below 16,000,000 unit long ends stop at m = 900 (all-digit
  run m ≤ 4,000); above, 26,592 digits at 15 moduli: no long end, longest unit end 0.000736·m.
- **Lean:** `Spacing.lean` compiled by A (exit 0); it proves the pair and triple gap bounds only.
- **Planning (B; moot since C12.65):** the unit list has about 130–280 digits per open base, ≈ 6·10⁴–1.3·10⁵ core-hours
  for an exact check over the gap.
- **Not checked:** the author's brute-force controls (A); the ledger by B; TL §3 (8)–(10) as used in §6 by B; B did not
  compile.
- **Trust:** a written proof with a computed ledger by an outside contributor, read twice here, the ledger recomputed by
  one referee; not in Lean beyond the gap bounds; not read by a person. Closed with C12.65. Contributed by Lumen.

"""
rep(E, HDR, HDR + T66 + T65 + T64)
since(E, "## C12.59 ", f"- **Since** ({DAY} {ST} UTC): the unit half of its hypothesis holds for every m ≥ 16,000,000 (C12.64 with C12.65);\n  what remains is the non-unit half, reduced by C12.66 to its branches (i) and (ii).")
since(E, "## C12.62 ", f"- **Since** ({DAY} {ST} UTC): extended down to 16,000,000 by C12.64 with C12.65.")

# ================= READMEs, FINDINGS =================
P = "PUBLIC/README.md"; D = "DAN12/README.md"; F = "DAN12/FOR-DAN.md"
OLDW = ("It is proved from 10⁹ (C12.62, C12.63 (i)); below 16,000,000 the exact run found no nice number, which does "
        "not verify the classification there.")
for p in [P, D]:
    rep(p, "- **Where it stands (2026-12-18, updated 19:19 UTC):**", f"- **Where it stands ({DAY}, updated {ST} UTC):**")
    rep(p, OLDW, OLDW + f" [{DAY}: the unit half is done: " + UNITS + ".] " + OPEN_SENT)
NEWB = ("- **Units from 16,000,000 and the non-unit box (contributed by Lumen, 2026-12-19; checks `contrib-checks/pr92/` to "
        "`contrib-checks/pr96/`):** " + " ".join(RECS) + " " + OPEN_SENT + "\n")
t = get(P); i = t.index("- **From 10⁹ (contributed by Lumen"); j = t.index("\n- **", i + 5) + 1
files[P] = t[:j] + NEWB + t[j:]
rep(P, "  to `contrib-checks/pr90/`.", "  to `contrib-checks/pr96/`.")
rep(P, "[`contrib/lumen/spaced-lifts/`](contrib/lumen/spaced-lifts/); checks:",
    "[`contrib/lumen/spaced-lifts/`](contrib/lumen/spaced-lifts/),\n  [`contrib/lumen/unit-list/`](contrib/lumen/unit-list/), [`contrib/lumen/unit-residuals/`](contrib/lumen/unit-residuals/),\n  [`contrib/lumen/nonunit-box/`](contrib/lumen/nonunit-box/); checks:")
rep(P, " All forty-four contributed by Lumen.",
    "; conjecture 12, unit digits from 16,000,000 (`contrib/lumen/unit-list/` and `contrib/lumen/unit-residuals/`, each"
    " checked twice here) and the non-unit box from 16,000,000 (`contrib/lumen/nonunit-box/`, checked twice here, a partial"
    " result). All forty-seven contributed by Lumen.")
t = get(D); i = t.index("### Conjecture 12:"); j = t.index("- **Angles tried:**", i)
files[D] = t[:j] + "".join("  - " + r + "\n" for r in RECS) + t[j:]
rep(D, "Log (newest first):\n", f"Log (newest first):\n- {DAY} {ST} UTC: **C12.64–C12.66 recorded**: #12, no unit digit with a long end from b − 1 ≥ 16,000,000 (Lumen, PRs 92, 94, each part checked twice); the non-unit box (PR 96, partial). Open only for 16,000,000 < b − 1 < 10⁹ and only for non-unit digits; claim: issue 97.\n")
OLDF = ("where it reduces to the classification of long ends (no unit digit with an end ≥ ⌈m/10⌉; long non-unit digits only "
        "in the eleven classes) for 16,000,000 < b − 1 < 10⁹ (C12.59).")
rep(F, OLDF, OLDF + f" Since {DAY}: " + UNITS + ". " + OPEN_SENT)
t = get(F); i = t.index("**From 10⁹: conjecture 12 open only for"); j = t.index("\n\n", i)
files[F] = (t[:j] + "\n\n**Units from 16,000,000, and the non-unit box (contributed by Lumen, pull requests 92, 94, 96, each read twice; 2026-12-19).** "
            + " ".join(r.replace("**", "") for r in RECS) + " " + OPEN_SENT + t[j:])
rep(F, "C12.62, C12.63,", "C12.62, C12.63, C12.64, C12.65, C12.66,")

# ================= OPEN =================
O = "PUBLIC/OPEN.md"
rep(O, """- **(d) Conjecture 12, a finite list of unit directions near the 16M boundary (item 2(t)): claimed (issue 91, the
  contributor Lumen).** [Earlier claims here""",
"""- **(d) Conjecture 12, excluding branch (ii) of C12.66 (item 2(d)): claimed (issue 97, the contributor Lumen,
  acknowledged).** Also Lumen's and still open: issue 95, the box for the cube alone (not delivered; C12.66 is the
  partial result). [Delivered 2026-12-19: issue 91 (a finite list of unit directions near the 16M boundary), C12.64;
  issue 93, C12.65.] [Earlier claims here""")
rep(O, "- **(e) Under check here:** nothing at the moment.",
    "- **(e) Under check here:** nothing at the moment. The chain at 16,000,000 (C12.64, C12.65 and the non-unit half) will\n  be read as one argument when the non-unit half is in.")
rep(O, "Pull requests 46 to 90 are checked and recorded (C12.35 to C12.63).", "Pull requests 46 to 96 are checked and recorded (C12.35 to C12.66).")
rep(O, "81, 83, 85, 87 and 89 were delivered and are closed.", "81, 83, 85, 87, 89, 91 and 93 were delivered and are closed; issue 95 stays open.")
CONTRIB = """- **Conjecture 12, unit digits from 16,000,000** (contributed by Lumen, pull requests 92 and 94, each part checked twice
  here: `contrib-checks/pr92/`, `contrib-checks/pr94/`): a necessary condition (C12.64) and the residual cases with an
  exact certificate (C12.65): """ + UNITS + """ (`contrib/lumen/unit-list/`, `contrib/lumen/unit-residuals/`).
- **Conjecture 12, the non-unit box from 16,000,000** (contributed by Lumen, pull request 96, checked twice here:
  `contrib-checks/pr96/`): a long non-unit digit is in branch (i) or (ii); a partial result that closes nothing by itself
  (`contrib/lumen/nonunit-box/`; C12.66).
"""
t = get(O); i = t.index("(`contrib/lumen/spaced-lifts/`)."); j = t.index("\n", i) + 1
files[O] = t[:j] + CONTRIB + t[j:]
rep(O, "A lower cutoff by proof is a route (item (t); claimed: issue 91). Also wanted: Lean for the chain; a human reading.",
    "A lower cutoff by proof is a route (item (t); claimed: issue 91). Also wanted: Lean for the chain; a human reading.\n"
    f"  [{DAY}: the unit half is done: " + UNITS + ".] **What is open now:** " + OPEN_SENT + "\n"
    "  Referees' planning estimates (not results): a direct exact computation over what remains is not within reach as it\n"
    "  stands (`contrib-checks/pr96/CHECK-A.md`, `CHECK-B.md`).")
rep(O, "  list of unit directions near the 16M boundary, claimed (issue 91, section 1(d)).]",
    "  list of unit directions near the 16M boundary, claimed (issue 91, section 1(d)) [delivered 2026-12-19: C12.64, C12.65:\n  no long unit digit from 16,000,000].]")
t = get(O); t2, n = re.subn(r"Updated 2026-12-1[6789] \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t); assert n == 1; files[O] = t2

# ================= publish.py =================
PP = "PUBLIC/publish.py"
rep(PP, '                    "contrib-checks/pr92/", "contrib-checks/pr94/", "contrib-checks/pr96/",   # in progress since 2026-12-18 23:47 UTC: remove when both reports of each are in\n',
    '                    "contrib-checks/pr94/B/m4_outputs.tgz", "contrib-checks/pr96/B/classify_elines.txt",   # raw outputs, 1.4 MB, 2.9 MB\n')
rep(PP, '"C12.62", "C12.63",', '"C12.62", "C12.63", "C12.64", "C12.65", "C12.66",')

# ================= LEDGER, JOURNAL =================
L = "LEDGER.md"
t = get(L); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| XII-3 |"):
        lines[i] = l[:-2] + f" **{DAY} {ST} UTC: C12.64–C12.66 (Lumen, PRs 92, 94, 96; six referees): no unit digit with a long end from b − 1 ≥ 16,000,000 (C12.64 + C12.65); the non-unit box (C12.66, partial). Open only for 16,000,000 < b − 1 < 10⁹ and only for non-unit digits: branch (i) to the eleven classes and branch (ii) excluded (claim: issue 97). eventeo on 23:48–01:52 UTC, then off; the M4 for the B referees.** |"; hit += 1
    if l.startswith("| XII-15/XII-16 |"):
        lines[i] = l[:-2] + f" **{DAY} {ST} UTC: units classified from 16,000,000 (C12.64 + C12.65); non-units from 16,000,000 in branch (i) (Q ≤ 64, |τ|/g ≤ 300) or (ii) (C12.66).** |"; hit += 1
assert hit == 2
files[L] = "\n".join(lines)
J = "JOURNAL.md"
t = get(J); i = t.index("## 2026-12-18"); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Then (recorder, {DAY} {ST} UTC):** C12.64–C12.66 (Lumen, pull requests 92, 94, 96; six referees, none negative; findings posted 00:30, 00:33, 01:52 UTC): with C12.64 + C12.65 no unit digit has a long end for every b − 1 ≥ 16,000,000; C12.66 puts a long non-unit digit in branch (i) or (ii) (partial). Open: 16,000,000 < b − 1 < 10⁹, non-unit digits only (claim: issue 97; issue 95 stays open). Planning (referees' estimates, not results): A of 96, about 10¹²–10¹³ candidate digits over the gap; B of 96, about 3·10⁵ core-hours for branch (ii) alone at 1–1.7 ms per digit; B of 92's unit-list count (moot). Machines: eventeo on 23:48–01:52 UTC for the three compiles and the certificate, then off; the M4 for the B referees. Rule breaches as reported: B of 92, one script 120 s on ivory before it went to the M4; B of 96, harness status files under /tmp from three background wait loops (and one sub-second compile on ivory); A of 92 compiled without `flock`; A of 94 restarted its certificate three times, stopping by PID. Usage at 01:52 UTC: 74 % / 65 % (estimates).\n\n") + t[j+1:]
for p, t in files.items(): (R/p).write_text(t)
print("ok", list(files))
