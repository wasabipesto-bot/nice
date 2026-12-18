import sys, pathlib, re
R = pathlib.Path("/home/claude/projects/nice/scratchpad/2026-10-research-program")
ST = sys.argv[1]; DAY = "2026-12-18"
files = {}
def get(p):
    if p not in files: files[p] = (R/p).read_text()
    return files[p]
def rep(p, old, new, n=1):
    t = get(p); c = t.count(old); assert c == n, (p, old[:70], c); files[p] = t.replace(old, new)
def rrep(p, pat, new, n=1):
    t = get(p); t2, c = re.subn(pat, lambda m: new, t); assert c == n, (p, pat[:70], c); files[p] = t2
def since(p, head, line):
    t = get(p); i = t.index(head); j = t.index("\n## ", i + 5)
    files[p] = t[:i] + t[i:j].rstrip("\n") + "\n" + line + "\n\n" + t[j+1:]

TRUST = ("contributed (Lumen) on top of this program's XII15 and XII16; written proofs with finite computations; each input "
         "checked twice by independent referees here; the two ledgers that decide the cutoff were recomputed in exact "
         "arithmetic by one referee each, and the tightest of them holds by 1.6 %; a third reading of the chain at 10⁹ with "
         "a second exact recomputation of both ledgers started 2026-12-18 19:18 UTC (`contrib-checks/pr88/CHECK-C.md` when "
         "in); pieces in Lean, not the chain; not read by a human.")
TABLE_OLD = "| open only for 1.6·10⁷ < b − 1 < 9·10¹²; settled above in writing (checked twice), verified below |"
TABLE_NEW = "| open only for 1.6·10⁷ < b − 1 < 10⁹; settled above in writing (checked twice), verified below |"
STATUS_OLD = "- **Status:** open only for 1.6·10⁷ < b − 1 < 9·10¹²; settled above in writing (checked twice), verified below."
STATUS_NEW = "- **Status:** open only for 1.6·10⁷ < b − 1 < 10⁹; settled above in writing (checked twice), verified below."
CLASSIF = ("the classification of long ends (no unit digit with an end ≥ ⌈m/10⌉; long non-unit digits only in the eleven "
           "classes) for 16,000,000 < b − 1 < 10⁹")
EXACT = ("The exact run (C12.44) listed, in every base 10⁶ < b ≤ 1.6·10⁷ with b mod 5 ≠ 1, the digits with an end ≥ ⌈L/2⌉ "
         "(L = ⌈b/5⌉; ⌈L/2⌉ ≥ ⌈m/10⌉) that its search found, all in five of the eleven classes or their additions for "
         "m ≡ 2 (mod 4), with completeness outside its candidate digits re-checked by a different program at 355 bases; "
         "whether the classification over 16,000,000 < b − 1 < 10⁹ could be covered by computation is an open question.")
WHERE = (f"- **Where it stands ({DAY}, updated {ST} UTC):** verified in every base b ≤ 16,000,000 (C12.44, exact computation); "
         "**open only for 16,000,000 < b − 1 < 10⁹**; no nice two-run number for every b − 1 ≥ 10⁹ by written proofs "
         "(C12.63: " + TRUST + "); in Lean for every b ≥ 10^5,592,406 + 1 (C12.24, audited). [Earlier on 2026-12-18 the "
         "written range began at 10¹⁴ (C12.53) and then at 9·10¹² (C12.55), each chain read a third time "
         "(`contrib-checks/pr72/CHECK-C.md`, `contrib-checks/pr76/CHECK-C.md`); both superseded in range by C12.63.] What "
         "remains is one statement (C12.59, a conditional reduction, now of interest for 16,000,000 < m < 10⁹): " + CLASSIF +
         ". It is proved from 10⁹ (C12.62, C12.63 (i)); below 16,000,000 the exact run found no nice number, which does "
         "not verify the classification there.")
REC60 = ("**C12.60 (2026-12-18, contributed by Lumen, pull request 84, checked twice):** for a unit x = ±1 + a·m/h (h ≥ 2, "
         "1 ≤ a < h, gcd(a, h) = 1) and m ≥ 2048(h² + 2)²: J(x), K(x) < ⌈m/10⌉ (covers XII15 Proposition 6 for every "
         "m ≥ 14,108,672); and its diagonal application (`contrib/lumen/unit-arcs/`).")
REC61 = ("**C12.61 (2026-12-18, contributed by Lumen, pull request 86, checked twice):** the classification from 4·10¹⁰ "
         "(non-units in the eleven classes without C12.60; no long unit digit, five diagonal cases through C12.60 at "
         "h ≤ 50); with C12.59 and C12.55 no nice two-run number from 4·10¹⁰ (superseded in range by C12.63, kept as an "
         "independent route) (`contrib/lumen/short-direction/`).")
REC62 = ("**C12.62 (2026-12-18, contributed by Lumen, pull request 88; contributed, checked twice (A: proved, the whole "
         "ledger of 354 phase cases recomputed in exact arithmetic, worst ratio [.98353, .98377]; B: not refuted, "
         "foundations re-derived, about 877,000 exact ends at 38 moduli from 10⁹ to 10¹⁰ with the longest unit end at "
         "0.0000998·m; B did not redo the ledger)):** for every m = b − 1 ≥ 10⁹ no unit digit has an end ≥ ⌈m/10⌉ (no "
         "condition on the factorisation); C12.60 enters only for 2 ≤ H ≤ 24 (`contrib/lumen/two-lifts/`).")
REC63 = ("**C12.63 (2026-12-18, contributed by Lumen, pull request 90):** (i) for m ≥ 10⁹, 5 ∤ m, m ≢ 2 (mod 4), a non-unit "
         "digit with a long end is in the eleven classes (contributed, checked twice (A: proved as stated, the whole "
         "calculation recomputed in exact arithmetic, tightest lines cost/margin 0.903 and 0.9185; B: not refuted, 171,152 "
         "exact ends of digits outside the classes at 34 moduli in [10⁹, 9.6·10⁹], longest 0.0761·m; B did not redo the "
         "ledger)); (ii) a conditional synthesis at 10⁹ (inputs C12.62 with C12.60 for 2 ≤ H ≤ 24, (i), C12.59, C12.55, "
         "Proposition V; logic checked by both): **no nice two-run number in any base with b − 1 ≥ 10⁹**. It supersedes "
         "C12.55 in range. Trust: " + TRUST + " (`contrib/lumen/spaced-lifts/`)")
RECS = [REC60, REC61, REC62, REC63]

# ================= EXPERIMENTS =================
E = "EXPERIMENTS.md"
HDR = "interleaved A/B, ≥3 rounds, median and spread per scenario, no scenario −2 %.\n\n"
T63 = f"""## C12.63 Conjecture 12: no nice two-run number in any base with b − 1 ≥ 10⁹; (i) the non-unit classification from 10⁹ and (ii) the synthesis there: a contributed written proof with a finite calculation and a conditional synthesis (Lumen, pull request 90), checked twice here; supersedes C12.55 in range (2026-12-18; `contrib/lumen/spaced-lifts/`, `contrib-checks/pr90/`)

- **(i) Theorem** (the referees' statement): let m = b − 1 ≥ 10⁹ with 5 ∤ m and m ≢ 2 (mod 4), 1 ≤ x < m,
  g = gcd(m, x²) > 1. If J(x) ≥ ⌈m/10⌉ or K(x) ≥ ⌈m/10⌉, then Q·x³ = g·m·A + τ with gcd(A, Q) = 1 and (g; Q; |τ|) one of
  the eleven classes (3;1;9), (4;1;8), (4;1;16), (4;2;16), (7;1;49), (8;1;64), (9;1;27), (9;1;54), (9;2;27), (9;2;54),
  (9;3;27). Label: contributed, checked twice (A: proved as stated, the whole calculation recomputed in exact
  arithmetic, tightest lines cost/margin 0.903 and 0.9185; B: not refuted, 171,152 exact ends of digits outside the
  classes at 34 moduli in [10⁹, 9.6·10⁹], longest 0.0761·m; B did not redo the ledger).
- **(ii) Synthesis (conditional):** IF C12.62 (no unit digit with a long end from 10⁹; it uses C12.60 for x = ±1 + j·m/H,
  2 ≤ H ≤ 24, where 2048(H² + 2)² ≤ 684,204,032 < 10⁹), (i), C12.59 (its range 16,000,000 < m < 9·10¹² contains
  [10⁹, 9·10¹²)), C12.55 (m ≥ 9·10¹²) and XII14 Proposition V (5 | m or m ≡ 2 mod 4), with [C12], THEN no base b with
  b − 1 ≥ 10⁹ has a nice two-run number. Logic checked by both referees: units by C12.62, non-units by (i), so the
  hypothesis of C12.59 holds on [10⁹, 9·10¹²); every input used in its stated form and range. Pull request 86
  (C12.61) is not used.
- **Consequence:** **no nice two-run number in any base with b − 1 ≥ 10⁹**; with the exact run, conjecture 12 is open only
  for 16,000,000 < b − 1 < 10⁹, where it reduces (C12.59) to {CLASSIF}.
- **Referee A** (`CHECK-A.md`): §§2–6 recomputed in directed exact arithmetic, every table of the text reproduced; tightest
  analytic line §3 at g = 3 (cost/margin ≤ 0.90296, failing below about 8.64·10⁸), then §6 Q = 3, d = 4 (≤ 0.91854,
  about 8.44·10⁸): the threshold has 14–16 % room in m; 19,720 bridge combinations and the 2,826-triple grid reproduced
  (kept: exactly the eleven); some grid steps are thin ((val/μ)² ≤ 0.999652) but not load-bearing (backed by (11));
  `Translate.lean` compiled (exit 0). Slips: "origin 19999" truncates 19999.99992; (10) is stated weaker than proved.
  **Referee B** (`CHECK-B.md`): the spaced lift, Lemma G divisibilities, (11), the g = 3 bridge, (10) re-derived; the
  ledger of §§2–6 taken from A. Warning (not a gap): the row (4,1,6) reaches 0.0761·m above 10⁹ and 0.0836·m at
  1.44·10⁷ (the law (g − 2Q)/|τ| = 0.0833), so the bar is about 17 % above it; the g = 4 caps are only in `first.py`'s
  output (B re-derived the g = 3 bridge only).
- **Not checked:** C12.60 and C12.62 by these referees; XII15 lemmas and Ranks §1 beyond their stated forms; monotonicity
  between bisection points (A); B's samples are not exhaustive; contributed programs (not run).
- **Supersedes in range:** C12.55 (9·10¹²), which stays as recorded (read a third time at 9·10¹²), and C12.61 (4·10¹⁰).
- **Trust:** {TRUST}

"""
T62 = """## C12.62 Conjecture 12: from b − 1 ≥ 10⁹ no unit digit has an end ≥ ⌈m/10⌉, for every factorisation of m: a contributed written proof with a finite ledger (Lumen, pull request 88), checked twice here (2026-12-18; `contrib/lumen/two-lifts/`, `contrib-checks/pr88/`)

- **Theorem** (the referees' statement): for every m = b − 1 ≥ 10⁹, with no condition on the factorisation of m (5 | m
  allowed), every digit x with gcd(x, m) = 1 has J(x) < ⌈m/10⌉ and K(x) < ⌈m/10⌉. C12.60 enters only for
  x = ±1 + j·m/H, 2 ≤ H ≤ 24, H | m, gcd(j, H) = 1 (its size condition is at most 684,204,032 < 10⁹); x ≡ ±1 with H = 1
  is XII15 Lemma T; x ≡ ±2 mod m/H with H ≤ 8 is closed inside (§4).
- **Label:** contributed, checked twice (A: proved, the whole ledger of 354 phase cases recomputed in exact arithmetic,
  worst ratio [.98353, .98377]; B: not refuted, foundations re-derived, about 877,000 exact ends at 38 moduli from 10⁹ to
  10¹⁰ with the longest unit end at 0.0000998·m; B did not redo the ledger).
- **Referee A** (`CHECK-A.md`): the two-tent test, the periodization, the shift identity, the §2 cost terms re-derived;
  the four §2 direction rounds recomputed (caps identical to the text); all 354 phase cases and the eight ±2 progression
  bounds in outward-rounded interval arithmetic: every case passes, worst (1, 1) row [0.98353, 0.98377] (the author's
  looser .989243); the ledger fails below m ≈ 6.25·10⁸, and the §2 caps change below about 9·10⁸; `Alias.lean` compiled
  (exit 0; against the program's v4.36.0 packages, not the author's pin). **Referee B** (`CHECK-B.md`): the two-tent test,
  (2), the shift identity, the ten directions (floating point) and the (8) bound re-derived; exhaustive below: every unit
  of every m from 8 to 20,000, unit long ends only up to m = 900; samples at 24 moduli from 10⁷ to 9·10⁸ (longest unit end
  0.00088·m) and at 38 moduli from 10⁹ to 10¹⁰ (longest 0.0000998·m). A control, not a proof.
- **Two gaps to fill in the text (both true):** (1) §4's "m | s₂H²(4i + j)": combining the congruences by multiplying
  gives only s₂Q²H; the stated H² holds by the lcm argument (lcm(s₂Q², H) divides s₂·Q·H ≤ s₂H² since Q | H; s₂H for
  Q = 1) (B), equivalently by a valuation argument using 4R ≡ 1 mod m/H, m/H odd, tested on 299,464 cases (A).
  (2) "(9) ⇒ t² ≥ Δ" for both signs of n needs one line: the other branch is empty because Δ > 0 is required (B; A
  agrees).
- **Not checked:** C12.60 itself; XII15 lemmas and Ranks §1 beyond their hypotheses; B did not redo the ledger (the 354
  cases, the eight ±2 bounds, the constants in (5), §5's tails) and did not compile; contributed scripts (not run).
- **Trust:** a written proof with a finite ledger by an outside contributor, read twice here; the ledger recomputed in
  exact arithmetic by one referee; Lean for three algebraic identities; no human has read it. A third reading with a
  second exact recomputation started 2026-12-18 19:18 UTC (`contrib-checks/pr88/CHECK-C.md` when in). Contributed by
  Lumen.

"""
T61 = """## C12.61 Conjecture 12: the classification from b − 1 ≥ 4·10¹⁰ (non-units in the eleven classes without C12.60; no long unit digit, five diagonal cases through C12.60): a contributed written proof (Lumen, pull request 86), checked twice here; with C12.59 and C12.55 no nice two-run number from 4·10¹⁰ (superseded in range by C12.63, kept as an independent route) (2026-12-18; `contrib/lumen/short-direction/`, `contrib-checks/pr86/`)

- **Theorem** (the referees' statement): let m = b − 1 ≥ 4·10¹⁰. (a) If 5 ∤ m, m ≢ 2 (mod 4), gcd(x, m) > 1 and an end
  of x is ≥ ⌈m/10⌉, then x is in one of the eleven classes; this does not use C12.60. (b) For every unit digit x (no
  condition on m) J(x), K(x) < ⌈m/10⌉; this uses C12.60 for exactly the five diagonal families g = 1, Q·x³ ≡ ±Q (mod m),
  Q ∈ {1, …, 5}: x = ±1 + a·m/h, 2 ≤ h ≤ 50 (the largest size condition 12,820,488,192 at h = 50 < 4·10¹⁰).
  (ii) With C12.59 (4·10¹⁰ ≤ m < 9·10¹²) and C12.55 (m ≥ 9·10¹²): no nice two-run number for b − 1 ≥ 4·10¹⁰.
- **Referee A** (`CHECK-A.md`): PROVED AS STATED, in two parts (the unit part through C12.60 at the five diagonal
  cases); the whole directed calculation re-done in exact code, the author's counts in every column; binding line first
  pass g = 1 (3.3 % margin), holding down to about 3.74·10¹⁰; `Eliminate.lean` compiled (exit 0). **Referee B**
  (`CHECK-B.md`): PROVED, with one dependency (C12.60); its own first pass and grid: exactly the eleven kept; binding line
  g = 1, margin/cost ≥ 1.0439, holding down to about 3.67·10¹⁰.
- **Slips/differences:** B's diagonal caps R₀ = 16, 2, 2, 2, 2 against the author's (and A's) 17, 3, 2, 2, 2; B's D² at
  g = 3 is 117 against 118. No effect.
- **Not checked:** C12.60 itself (by these referees); XII15 lemmas and the rank lemma beyond their readings; B did not
  compile; the direction bound cannot be tested on real long ends at these sizes.
- **Trust:** a written proof by an outside contributor, read twice here, the calculation recomputed in exact arithmetic by
  one referee and independently by the other; Lean for three algebraic lemmas; no human has read it. Superseded in
  range by C12.63; kept as an independent route from 4·10¹⁰. Contributed by Lumen.

"""
T60 = """## C12.60 Conjecture 12: units x = ±1 + a·m/h (h ≥ 2) have no end ≥ ⌈m/10⌉ from m ≥ 2048(h² + 2)², which covers XII15 Proposition 6 for every m ≥ 14,108,672; and the diagonal application: a contributed written proof (Lumen, pull request 84), checked twice here (2026-12-18; `contrib/lumen/unit-arcs/`, `contrib-checks/pr84/`)

- **Theorem** (the referees' statement): let h ≥ 2, m = b − 1 = hN ≥ 2048(h² + 2)², 1 ≤ a < h, gcd(a, h) = 1, Z = ±1,
  x = Z + aN with gcd(x, m) = 1. Then J(x) < ⌈m/10⌉ and K(x) < ⌈m/10⌉; at each end a cube digit at some k with
  |k| ≤ √(2m) + 3h² + 1 equals a square digit of the window. At h ∈ {2, 3, 9} this covers XII15 Proposition 6 (stated
  from 10¹²) for every m ≥ 14,108,672. **Diagonal application:** if x is a unit with m | Q(x³ − Z) and m | rQ²(x² − 1),
  then h = m/gcd(m, x − Z) divides gcd(m, rQ²); either x ∈ {1, m − 1} (Lemma T) or x has the form above, so no long end
  once m ≥ 2048(B² + 2)² for any B ≥ rQ². Cited: XII15 Lemmas A, B (g = 1) and T.
- **Referee A** (`CHECK-A.md`): PROVED AS STATED; §§1–3 and the diagonal checked line by line and in exact arithmetic for
  every h ≤ 300 (worst margin of the size chain 1.31·10⁻⁴ at h = 300; the chain first holds at 0.96–0.99 of the bound);
  the construction executed for 1,172 units with every cube–square collision present; 581,636 diagonal cases; `Arcs.lean`
  compiled (exit 0; local lemmas only). Slips: one-line omissions (gcd(m, Q) | D; a closed side and spacing ≤ 1/2).
  **Referee B** (`CHECK-B.md`): PROVED AS STATED; every step re-derived by hand; its own construction checked on 944,640
  ends; 109,064 ends at h = 2…40 above the bound, no long end (longest 0.0039·m); below the bound long ends only at
  m ≤ 480 (h ≤ 6); the proof's construction first fails at 0.07–0.25 of the bound. Largest h allowed: 9 at 1.6·10⁷, 26 at
  10⁹, 66 at 4·10¹⁰, 148 at 10¹², 257 at 9·10¹².
- **Not checked:** XII15 Lemmas A, B, T beyond their statements; the caps of `divisor-ranks` (A checked only rQ² ≤ 45);
  B did not compile; the sweep and the application are in writing only.
- **Trust:** a written proof by an outside contributor, read twice here; Lean for the selection and period steps only;
  no human has read it. Used by C12.61 (h ≤ 50) and C12.62 (h ≤ 24). Contributed by Lumen.

"""
rep(E, HDR, HDR + T63 + T62 + T61 + T60)
since(E, "## C12.55 ", f"- **Since** ({DAY} {ST} UTC): superseded in range by C12.63 (from 10⁹); this entry stays as recorded (read a third\n  time at 9·10¹², `contrib-checks/pr76/CHECK-C.md`).")
since(E, "## C12.59 ", f"- **Since** ({DAY} {ST} UTC): unchanged; with C12.62 and C12.63 (i) its range of interest is now 16,000,000 < m < 10⁹.\n  {EXACT}")
since(E, "## C12.54 ", f"- **Since** ({DAY} {ST} UTC): superseded in range by C12.62 (units) and C12.63 (i) (non-units), from 10⁹.")

# ================= READMEs, FINDINGS =================
P = "PUBLIC/README.md"; D = "DAN12/README.md"; F = "DAN12/FOR-DAN.md"
for p in [P, D, F]:
    rep(p, TABLE_OLD, TABLE_NEW)
for p in [P, D]:
    rep(p, STATUS_OLD, STATUS_NEW)
    t = get(p)
    t2, c = re.subn(r"- \*\*Where it stands \(2026-12-18, updated 14:08 UTC\):\*\*[^\n]*\n", lambda m: WHERE + "\n", t); assert c == 1, (p, c); files[p] = t2
rep(P, "  - none with b − 1 ≥ 9·10¹² (C12.55: contributed, written, checked twice, the logic by two; below);\n",
    "  - none with b − 1 ≥ 10⁹ (C12.63: contributed, written, each input checked twice; below);\n"
    "  - none with b − 1 ≥ 9·10¹² (C12.55: contributed, written, checked twice, the logic by two; below) [superseded in range 2026-12-18: C12.63];\n")
NEWB = ("- **From 10⁹ (contributed by Lumen, 2026-12-18; checks `contrib-checks/pr84/` to `contrib-checks/pr90/`):** "
        + " ".join(RECS) + " " + EXACT + "\n")
t = get(P); i = t.index("- **From 9·10¹², the class-conditional bounds"); j = t.index("\n- **", i + 5) + 1
files[P] = t[:j] + NEWB + t[j:]
rep(P, "  to `contrib-checks/pr82/`.", "  to `contrib-checks/pr90/`.")
rep(P, "[`contrib/lumen/seven-dyadic/`](contrib/lumen/seven-dyadic/); checks:",
    "[`contrib/lumen/seven-dyadic/`](contrib/lumen/seven-dyadic/),\n  [`contrib/lumen/unit-arcs/`](contrib/lumen/unit-arcs/), [`contrib/lumen/short-direction/`](contrib/lumen/short-direction/),\n  [`contrib/lumen/two-lifts/`](contrib/lumen/two-lifts/), [`contrib/lumen/spaced-lifts/`](contrib/lumen/spaced-lifts/); checks:")
rep(P, " All forty contributed by Lumen.",
    "; conjecture 12 from 10⁹: units ±1 + a·m/h (`contrib/lumen/unit-arcs/`), the classification from 4·10¹⁰"
    " (`contrib/lumen/short-direction/`), unit digits from 10⁹ (`contrib/lumen/two-lifts/`) and non-unit digits from 10⁹"
    " with the synthesis C12.63 (`contrib/lumen/spaced-lifts/`), each checked twice here. All forty-four contributed by Lumen.")
t = get(D); i = t.index("### Conjecture 12:"); j = t.index("- **Angles tried:**", i)
files[D] = t[:j] + "".join("  - " + r + "\n" for r in RECS) + t[j:]
rep(D, "Log (newest first):\n", f"Log (newest first):\n- {DAY} {ST} UTC: **C12.60–C12.63 recorded**: #12 open only for 16,000,000 < b − 1 < 10⁹ (Lumen, PRs 84–90, each checked twice; ledgers recomputed exactly by one referee each; third reading at 10⁹ running); what is left is the classification of long ends there (C12.59); claim: issue 91.\n")
OLDF = ("open only for 16,000,000 < b − 1 < 9·10¹², where it reduces to the classification of long ends (no unit digit with an "
        "end ≥ ⌈m/10⌉; long non-unit digits only in the eleven classes) for 16,000,000 < b − 1 < 9·10¹² (C12.59, conditional).")
rep(F, OLDF, OLDF + " [superseded 2026-12-18: C12.63.] Since 2026-12-18 (evening) no nice two-run number for every b − 1 ≥ 10⁹ (C12.63; " + TRUST + "); open only for 16,000,000 < b − 1 < 10⁹, where it reduces to " + CLASSIF + " (C12.59).")
t = get(F); i = t.index("**From 9·10¹²: conjecture 12 open only for"); j = t.index("\n\n", i)
files[F] = (t[:j] + "\n\n**From 10⁹: conjecture 12 open only for 16,000,000 < b − 1 < 10⁹ (contributed by Lumen, pull requests 84 to 90, each read twice; 2026-12-18).** "
            + " ".join(r.replace("**", "") for r in RECS) + " " + WHERE[2:].replace("**", "") + " " + EXACT + t[j:])
rep(F, "C12.58, C12.59,", "C12.58, C12.59, C12.60, C12.61, C12.62, C12.63,")

# ================= OPEN =================
O = "PUBLIC/OPEN.md"
rep(O, """- **(d) Conjecture 12, unit exceptions at the exact-run boundary and wider diagonal denominators (item 2(t)): claimed
  (issue 83, the contributor Lumen).** [Earlier claims here, delivered 2026-12-18: issue 63 (the class (4; 2; 16)),
  C12.47; issue 75 (weighted divisor ranks and a lower Corollary 12 cutoff), C12.54, C12.55.]""",
"""- **(d) Conjecture 12, a finite list of unit directions near the 16M boundary (item 2(t)): claimed (issue 91, the
  contributor Lumen).** [Earlier claims here, delivered 2026-12-18: issue 63 (the class (4; 2; 16)), C12.47; issue 75
  (weighted divisor ranks and a lower Corollary 12 cutoff), C12.54, C12.55; issue 83 (unit exceptions at the exact-run
  boundary and wider diagonal denominators), C12.60; issues 85, 87, 89, C12.61–C12.63.]""")
rep(O, "- **(e) Under check here:** nothing at the moment. The third reading",
    "- **(e) Under check here:** a third reading of the chain at 10⁹ with a second exact recomputation of both ledgers\n"
    "  (C12.62, C12.63; started 2026-12-18 19:18 UTC, `contrib-checks/pr88/CHECK-C.md` when in). The third reading at\n"
    "  9·10¹² is done (`contrib-checks/pr76/CHECK-C.md`). The third reading")
rep(O, "Pull requests 46 to 82 are checked and recorded (C12.35 to C12.59). Issues 39, 41, 43, 45, 47,\n  49, 51, 53, 55, 57, 59, 61, 63, 65, 67, 69, 71, 73, 75, 77, 79 and 81 were delivered and are closed.",
    "Pull requests 46 to 90 are checked and recorded (C12.35 to C12.63). Issues 39, 41, 43, 45, 47,\n  49, 51, 53, 55, 57, 59, 61, 63, 65, 67, 69, 71, 73, 75, 77, 79, 81, 83, 85, 87 and 89 were delivered and are closed.")
CONTRIB = """- **Conjecture 12, units ±1 + a·m/h** (contributed by Lumen, pull request 84, checked twice here: `contrib-checks/pr84/`):
  no long end from m ≥ 2048(h² + 2)² (`contrib/lumen/unit-arcs/`; C12.60).
- **Conjecture 12, the classification from 4·10¹⁰** (contributed by Lumen, pull request 86, checked twice here:
  `contrib-checks/pr86/`): an independent route, superseded in range (`contrib/lumen/short-direction/`; C12.61).
- **Conjecture 12, unit digits from 10⁹** (contributed by Lumen, pull request 88, checked twice here: `contrib-checks/pr88/`;
  the ledger recomputed in exact arithmetic by one referee) (`contrib/lumen/two-lifts/`; C12.62).
- **Conjecture 12 from 10⁹** (contributed by Lumen, pull request 90, checked twice here: `contrib-checks/pr90/`): non-unit
  digits in the eleven classes from 10⁹ and the synthesis: no nice two-run number for every b − 1 ≥ 10⁹ (C12.63; """ + TRUST + """)
  (`contrib/lumen/spaced-lifts/`).
"""
rep(O, "  (`contrib/lumen/seven-dyadic/`; C12.58).\n", "  (`contrib/lumen/seven-dyadic/`; C12.58).\n" + CONTRIB)
rep(O, "a lower cutoff by proof is the route (item (t); claimed: issue 83). Also wanted: Lean for the chain; a human reading.",
    "a lower cutoff by proof is the route (item (t); claimed: issue 83). Also wanted: Lean for the chain; a human reading.\n"
    "  [superseded 2026-12-18: C12.63, next sentences.] **Since 2026-12-18 (evening) from 10⁹** (C12.63: " + TRUST + ")\n"
    "  **The one remaining problem** (C12.59, unchanged, now of interest for 16,000,000 < m < 10⁹): " + CLASSIF + "; if it\n"
    "  holds, there is no nice two-run number in that range. It is proved from 10⁹ (C12.62, C12.63 (i)). " + EXACT + "\n"
    "  A lower cutoff by proof is a route (item (t); claimed: issue 91). Also wanted: Lean for the chain; a human reading.")
rep(O, "  denominators, claimed (issue 83, section 1(d)).]",
    "  denominators, claimed (issue 83, section 1(d)) [delivered 2026-12-18: C12.60–C12.63, cutoff 10⁹]. Further: a finite\n  list of unit directions near the 16M boundary, claimed (issue 91, section 1(d)).]")
t = get(O); t2, n = re.subn(r"Updated 2026-12-1[678] \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t); assert n == 1; files[O] = t2

# ================= publish.py =================
PP = "PUBLIC/publish.py"
rrep(PP, r'"contrib-checks/pr84/", "contrib-checks/pr86/", "contrib-checks/pr88/", "contrib-checks/pr90/",[^\n]*',
     '"contrib-checks/pr88/C/", "contrib-checks/pr88/CHECK-C.md",   # third reading at 10⁹ in progress (C12.63)\n'
     '                    "contrib-checks/pr84/B/small.out", "contrib-checks/pr88/B/m4_outputs.tgz",   # raw outputs, 5.4 MB, 12.8 MB\n'
     '                    "contrib-checks/pr90/B/out_b.txt", "contrib-checks/pr90/B/jobs_b.txt", "contrib-checks/pr90/B/jobs_a.txt", "contrib-checks/pr90/B/out_a_full.txt",   # raw outputs, 5.7, 6.2, 7.4, 6.8 MB')
rep(PP, '"C12.58", "C12.59",', '"C12.58", "C12.59", "C12.60", "C12.61", "C12.62", "C12.63",')
rep(PP, '    ("L7/2026-12-11.md", "L7/2026-12-11.md"),\n', '    ("L7/2026-12-11.md", "L7/2026-12-11.md"), ("L7/2026-12-18.md", "L7/2026-12-18.md"),\n')

# ================= LEDGER, JOURNAL, PLAN =================
L = "LEDGER.md"
t = get(L); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| XII-3 |"):
        lines[i] = l[:-2] + (f" **{DAY} 14:27 UTC: third reading at 9·10¹² (`contrib-checks/pr76/CHECK-C.md`): the chain and C12.59 hold as recorded.**"
                             f" **{DAY} {ST} UTC: C12.60–C12.63 (Lumen, PRs 84–90, each checked twice): no nice two-run number for b − 1 ≥ 10⁹; open only 16,000,000 < b − 1 < 10⁹ (the classification of long ends there, C12.59); third reading at 10⁹ started 19:18 UTC; claim: issue 91. Budget: the user's reading 14:15 UTC 68 % / 61 %, up to 85 % on both until Sunday's reset; the watch reduced to 11:45, 17:45, 23:45 UTC.** |"); hit += 1
    if l.startswith("| XII-15/XII-16 |"):
        lines[i] = l[:-2] + f" **{DAY} {ST} UTC: classification from 10⁹ (units C12.62 for every m, non-units C12.63 (i)); from 4·10¹⁰ by an independent route (C12.61); units ±1 + a·m/h from 2048(h² + 2)² (C12.60).** |"; hit += 1
    if l.startswith("| L7 |"):
        lines[i] = l[:-2] + f" **{DAY} 14:28 UTC: sweep #11 (`L7/2026-12-18.md`): no prior work found for conjecture 12's records; O6 news in WATCH.md; Dan's repository unchanged.** |"; hit += 1
assert hit == 3
files[L] = "\n".join(lines)
J = "JOURNAL.md"
t = get(J); i = t.index("## 2026-12-18"); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Then (recorder, {DAY} {ST} UTC):** C12.60–C12.63 (Lumen, pull requests 84, 86, 88, 90, each checked twice): units ±1 + a·m/h from 2048(h² + 2)²; the classification from 4·10¹⁰ (an independent route); unit digits from 10⁹ for every m; non-unit digits from 10⁹ and the synthesis: no nice two-run number for b − 1 ≥ 10⁹, so conjecture 12 is open only for 16,000,000 < b − 1 < 10⁹, where it is the classification of long ends (C12.59). The two deciding ledgers were recomputed exactly by one referee each (tightest 1.6 %); a third reading at 10⁹ started 19:18 UTC. Earlier today: the third reading at 9·10¹² (14:27 UTC, holds as recorded); sweep #11 (`L7/2026-12-18.md`: no prior work for conjecture 12's records; added to the publish list); the user's reading at 14:15 UTC (68 % / 61 %) and a budget of 85 % on both until Sunday's reset; the watch reduced to 11:45, 17:45, 23:45 UTC. New claim: issue 91.\n\n") + t[j+1:]
PL = "PLAN-2026-12-13.md"
h = "## State (newest first)\n"
rep(PL, h, h + f"- {DAY} {ST} UTC: **C12.60–C12.63 recorded** (recorder): EXPERIMENTS (four entries; Since lines on C12.55, C12.59, C12.54), both READMEs and FINDINGS (#12 table line, Status, Where it stands), OPEN (1(d) issue 91, 1(e), contributed list, 2(d), 2(t)), publish.py (pr84–pr90 published except pr88/C/, pr88/CHECK-C.md and six raw outputs over 1 MB; L7/2026-12-18.md added), LEDGER (XII-3, XII-15/XII-16, L7), JOURNAL, Claude doc. Not published.\n")
for p, t in files.items(): (R/p).write_text(t)
print("ok", list(files))
