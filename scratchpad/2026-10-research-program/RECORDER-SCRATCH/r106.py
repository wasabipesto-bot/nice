import sys, pathlib, json, re
R = pathlib.Path("/home/claude/projects/nice/scratchpad/2026-10-research-program")
ST = sys.argv[1]; DAY = "2026-12-24"
files = {}; LOG = []
def get(p):
    if p not in files: files[p] = (R/p).read_text()
    return files[p]
def rep(p, old, new, n=1, log=True, mech=False):
    t = get(p); c = t.count(old); assert c == n, (p, old[:100], c)
    if log: LOG.append({"file": p, "line": t[:t.index(old)].count("\n") + 1, "old": old, "new": new, "times": n, "mech": mech})
    files[p] = t.replace(old, new)

E = "EXPERIMENTS.md"
TB11 = f"""## TB.11 The product bound of Conjecture T for bases b = 2q at EVERY depth, for every prime q ≥ 47 (ours; a written proof with two computed parts; refereed once, the referee's own rigorous computation included; not in Lean) ({DAY} 03:58–05:27 UTC, referee 05:04–05:20 UTC, repairs 05:27:34 UTC; `W3/P1T-MIDDLE.md`, `W3/pt/`, `W3/REFEREE-P1T-MIDDLE.md`, `W3/pt-ref/` (programs `rt.c`, `acc.py`, `t2.py`, `rta.py`, `misc.py`, `samp.py` and outputs))

- **Theorem 1** (the referee: "proved as stated, the computed part now being rigorous"): T_k(2q) ≤ T_1(2q)·∏_(1≤i<k)(2q − 2i) for every
  prime q ≥ 47 and every k ≥ 1. "First error or gap. In the proofs (§§2-5): none found."
- **What each part rests on** (the referee's table): k ≤ 5, q ≥ 79: the record, written proofs each refereed once (levels 1, 2, 4:
  TB.4; level 3: TB.5); k ≤ 5, 47 ≤ q ≤ 73: the record, proofs for levels 1, 2, 4 and the exact count for level 3 (two independent
  counts in the record); 6 ≤ k ≤ q, the structure (4.1) for every q: proof by hand, re-derived by the referee, tested on exact
  counts; 6 ≤ k ≤ q, q ≥ 1000: proof by hand (§4.3), the constant C = 290.5737… from a convergent sum, enclosed rigorously by the
  referee (C = 290.573708798930871093138663507…, tail below 2.1·10⁻¹¹²); 6 ≤ k ≤ q, 47 ≤ q ≤ 997 (the 154 primes): "exact
  computation of a finite explicit inequality" (4.1), evaluated by the referee in rigorous arithmetic two ways (enclosures of width
  < 10⁻¹¹⁵ and exact α + β·π), the author's floating point a cross-check; least margin 0.031968334683175904… at q = 61, k = 7, next
  0.141189568… at q = 73, k = 6; k > q trivial (T_k = 0). So **two computed parts**: the inequality (4.1) for 47 ≤ q ≤ 997, and
  the record's exact count for level 3 under the depths k = 4, 5 at the seven primes 47, 53, 59, 61, 67, 71, 73. (4.1) fails to close
  at exactly q = 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43.
- **The supporting statements, the referee's verdicts:** (1.1) transitions of the valuation classes, (2.1) and the three bounds for
  ρ, Lemma P (read "1 ≤ i ≤ q"), Lemma P′ (κ and the case of one odd letter), Lemma A (groups of four; the hypothesis i ≥ 5 is
  needed and real), Lemma S (a), (b), (c), Lemma U, the accounting (4.1)–(4.4) (with the line ρ ≥ 1 added), Proposition E,
  §4.3: each **proved as stated**. Theorem 2 (the criterion (5.1) ⇒ level i): proved as stated; its computed ranges for q ≤ 2000
  correct as stated; at the large primes correct after the repair R1; its "[J] for every large q" a judgement, correctly labelled.
- **Theorem 2's computed ranges** (the per-level form, as repaired): (5.1) holds for every prime 251 ≤ q ≤ 2000 at every level
  19 ≤ i ≤ 0.328q; for 500 ≤ q ≤ 2000 at 17 ≤ i ≤ 0.359q; for 1000 ≤ q ≤ 2000 at 17 ≤ i ≤ 0.375q; at q = 24847, 24851, 24859 at
  17 ≤ i ≤ 9679, 9681, 9683; at q = 100003 at 17 ≤ i ≤ 39009; with the record's levels i ≤ 16 for q ≥ 24832 this gives every level
  1 ≤ i ≤ 9679, 9681, 9683 at q = 24847, 24851, 24859 and every level 1 ≤ i ≤ 39009 at q = 100003 [computed]. The judgement for large
  q: the range tends to a₀·q, a₀ = 0.3902… (the root of the report's equation; corrected by the director from 0.3899…).
- **The one defect, repaired:** R1, the computed ranges of Theorem 2 at the large primes were quoted with rounded ratios (0.390,
  0.387) as bounds; the exact last levels are in the referee's table (e.g. q = 24847: 17..9679, 0.38954q; q = 100003: 17..39009,
  0.39008q). It does not touch Theorem 1. Notes N1–N5 applied.
- **Independent exact trees** (the referee's `rt.c`, direct products, no digit formula): b = 10, 14, 22 full; b = 26 to depth 8 with
  T₉(26) = 1,658,857,420 (new); b = 34 to T₆; equal to the author's values and the record; Theorem 1's inequality holds at every k
  counted, and every single level T_{{i+1}} ≤ (b − 2i)T_i as well. The lemmas tested exactly at q = 5, 7, 11, 13, 17 and by sampling
  at q = 47, 61, 73, 1009: 0 failures.
- **Not covered** (the referee's list): "the step from nice numbers to the tree; the proofs of the record's level 3 (for q ≥ 79) and
  of ALL Theorem H (read as statements with their referees' verdicts, not re-refereed); the author's `ptree.c`, `analyze.py`,
  `e2e.py` (not read; my numbers were compared with his outputs as quoted in the text); HIGH and P1C beyond their role as context;
  the judgements and leads of §7 and §8; the '[J] for every large q' of Theorem 2 (no proof exists; I checked the exponent identity
  only); the tree at b = 26 beyond T₉; any exhaustive tree test at a prime q ≥ 47 (not feasible at full depth; the lemmas were tested
  exhaustively at q = 5, 7, 11, 13, 17 and by sampling at q = 47, 61, 73, 1009)."
- **Open:** the product bound at q = 13, 17, 19, 23, 29, 31, 37, 41, 43 for depths 6 to q (q = 5, 7, 11 hold at every depth by exact
  count); the per-level form (Conjecture T itself) above the computed ranges; composite bases other than 2q.
- **How it sits in the record:** it completes the product bound for 2q that TB.4 to TB.8 gave for k ≤ 9 (q ≥ 521) and up to
  k ≈ √(q/96): for q ≥ 47 at every depth. It does not prove the per-level statement: level 5 itself, T₆ ≤ (b − 10)·T₅, rests for
  41 ≤ q ≤ 67 on the counts of TB.10 alone, for 149 ≤ q < 251 on TB.6's referee bound and from 251 on TB.6's proof; 71 ≤ q ≤ 139 stays
  open at level 5. Nothing is claimed about nice numbers. Nothing moves for the twelve conjectures.

"""
t = get(E); a = t.index("## Z12.1 ")
files[E] = t[:a] + TB11 + t[a:]
LOG.append({"file": E, "line": t[:a].count("\n")+1, "old": "(none)", "new": "TB.11 added above Z12.1", "times": 1})

# TB.10 rewrite
t = get(E); a = t.index("## TB.10 "); b_ = t.index("\n## ", a + 5) + 1; old = t[a:b_]
TB10 = f"""## TB.10 Conjecture T for b = 2q at level 5: the gap narrowed by exact counts at q = 41, 43, 47, 53, 59, 61, 67 (ours; COMPUTED by one program, one run per base; no proof; not refereed) (2026-12-23 18:45 to {DAY} 04:50 UTC, collected 02:41 and after 04:50 UTC; `W2/p1t-even/gap/` (`out_<q>.txt`, `progress_A.txt`, `progress_B.txt`, `progress_M.txt`), `W2/p1t-even/RUNNING.md`, drivers `W2/p1t-even/run_gap.sh`, `run_gap_m4.sh`; the program `W2/p1t5-ref/tree5.c`, mode F, K = 6)

- **The program** is the level-5 referee's counter of TB.6 (the one that served there as the independent recount), run once per base:
  q = 41 to 61 on eventeo; q = 67 on the M4 (its first run on eventeo was lost in the power interruption of 02:14 UTC and restarted
  there; it ended 04:50:52 UTC). Nobody has recounted these bases. Level 5 holds at q iff exc5 = (b − 10)·T₅ − T₆ > 0.
- **The seven lines** (as printed, without the family-check tail; each output ends `DONE rc=0`):
  - q = 41 (b = 82): T1=78 T2=6039 T3=442445 T4=30757917 T5=2026276556 T6=126320968039, exc5=19570943993; failclassfam=0 failviol=0
    min(Phi-(q-4E-3))=0.
  - q = 43 (b = 86): T1=82 T2=6638 T3=512855 T4=37687879 T5=2632034462 T6=174449027502, exc5=25585591610; failclassfam=46972
    failviol=0 min(Phi-(q-4E-3))=26.
  - q = 47 (b = 94): T1=90 T2=8007 T3=682258 T4=55568412 T5=4321360188 T6=320516044929, exc5=42478210863; failclassfam=0 failviol=0
    min(Phi-(q-4E-3))=0.
  - q = 53 (b = 106): T1=102 T2=10327 T3=1003907 T4=93761165 T5=8408475327 T6=723446132617, exc5=83767498775; failclassfam=0
    failviol=0 min(Phi-(q-4E-3))=0.
  - q = 59 (b = 118): T1=114 T2=12858 T3=1403787 T4=147896109 T5=15027688799 T6=1471694345111, exc5=151296045181; failclassfam=0
    failviol=0 min(Phi-(q-4E-3))=0.
  - q = 61 (b = 122): T1=118 T2=13840 T3=1566555 T4=171295232 T5=18087078436 T6=1843103823981, exc5=182648960851;
    failclassfam=354894 failviol=0 min(Phi-(q-4E-3))=32.
  - q = 67 (b = 134): T1=130 T2=16786 T3=2101050 T4=254885338 T5=29958567658 T6=3409911718437, exc5=304950671155;
    failclassfam=184342 failviol=0 min(Phi-(q-4E-3))=36.
- **exc5 > 0 at all seven**, so level 5 holds at q = 41, 43, 47, 53, 59, 61, 67 (computed). The other family checks printed (twocapviol,
  s1viol, Lbviol, Nviol, capviol, PhiltF) are 0 at every base.
- **The columns failclassfam, failviol, min(Phi-(q-4E-3))**, in the program's own comment: they concern "the four failing classes of
  Step 6 at i = 5: d = 3, (w,y) in {{(3,1),(4,0),(4,1),(5,0)}}, bad family o = 4 or 6"; failclassfam counts the families in those
  classes, failviol counts those with Φ/2 < q − 4E − 3, and the last column is the least Φ/2 − (q − 4E − 3) among them. At q = 43,
  61 and 67 such families occur (46,972, 354,894 and 184,342) with failviol = 0; elsewhere none occur.
- **Which evidence is which:** the per-level statement T₆ ≤ (b − 10)·T₅ at these seven primes rests on these counts alone. TB.11 (a
  written proof with two computed parts, refereed once) gives for every prime q ≥ 47 the product bound at every depth, which at depth 6
  is T₆ ≤ T₁·∏_(1≤i<6)(b − 2i): a consequence of level 5 with levels 1 to 4, not level 5 itself.
- **OPEN at level 5 after this:** the primes 71 ≤ q ≤ 139 (not started; the estimate in `RUNNING.md`: about 1,200 M4 core-hours).

"""
LOG.append({"file": E, "line": t[:a].count("\n")+1, "old": old, "new": TB10, "times": 1})
files[E] = t[:a] + TB10 + t[b_:]
OLDSUP = " [Superseded 2026-12-24: level 5 holds at q = 41, 43, 47, 53, 59, 61 by exact counts (TB.10, computed); open at q = 67 and 71 ≤ q ≤ 139.]"
NEWSUP = (" [Superseded 2026-12-24: level 5 holds at q = 41, 43, 47, 53, 59, 61, 67 by exact counts (TB.10, computed); open at 71 ≤ q ≤ 139;"
          " the product bound for 2q holds at every depth for every prime q ≥ 47 (TB.11).]")
rep(E, OLDSUP, NEWSUP, n=3)
rep(E, "  constants of order i² and stops near i ≈ √q: the last clause a judgement); level 5 at 41 ≤ q ≤ 139",
       "  constants of order i² and stops near i ≈ √q: the last clause a judgement) [Superseded 2026-12-24 in part by TB.11: the product"
       " bound T_k(2q) ≤ T₁(2q)·∏(2q − 2i) holds at every depth for every prime q ≥ 47; the per-level form above √(q/96) stays open outside"
       " the computed ranges of TB.11's Theorem 2]; level 5 at 41 ≤ q ≤ 139")

# ---------- OPEN P1 ----------
O = "PUBLIC/OPEN.md"
rep(O, "- **(P1) The tree bound: done for primes (in Lean) and prime powers (in writing); every base with an explicit constant (in\n  writing).**",
       "- **(P1) The tree bound: done for primes (in Lean) and prime powers (in writing); every base with an explicit constant (in\n  writing); the exact product for 2q, q ≥ 47 (in writing).**")
rep(O, """  for 7 ≤ q ≤ 37 (exact counts) and, by a referee bound not itself refereed, for q ≥ 149. level 5 also at q = 41, 43, 47, 53, 59, 61
  (exact counts by one program, TB.10). *Open:* level 5 at the primes 67 (a count is running) and 71 ≤ q ≤ 139; the gaps below the thresholds at each level; the levels between about √(q/96) and q − 1, of""",
"""  for 7 ≤ q ≤ 37 (exact counts), at q = 41 to 67 (exact counts by one program, TB.10) and, by a referee bound not itself refereed,
  for q ≥ 149. *The product bound at every depth for 2q (TB.11; written, refereed once with the referee's own rigorous computation,
  not in Lean):* "T_k(2q) ≤ T_1(2q)·∏_(1≤i<k)(2q − 2i) for every prime q ≥ 47 and every k ≥ 1": by hand for q ≥ 1000, and two
  computed parts (the inequality (4.1) evaluated rigorously by the referee for the 154 primes 47 ≤ q ≤ 997, least margin 0.0319683…
  at q = 61, k = 7; the record's exact count at level 3 under the depths 4 and 5 for 47 ≤ q ≤ 73); for q = 5, 7, 11 the bound holds at
  every depth by exact counts. The per-level form is computed by TB.11's Theorem 2 on explicit ranges (every level
  1 ≤ i ≤ 39009 at q = 100003, for example). *Open:* the product bound at q = 13, 17, 19, 23, 29, 31, 37, 41, 43 for depths 6 to q;
  level 5 at the primes 71 ≤ q ≤ 139; the gaps below the thresholds at each level; the levels between about √(q/96) and q − 1
  (outside Theorem 2's computed ranges), of""")
t = get(O); t2, n = re.subn(r"Updated 2026-12-2[1234] \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t); assert n == 1; files[O] = t2

# ---------- README ----------
RM = "PUBLIC/README.md"
rep(RM, "level 5 has a gap at 41 ≤ q ≤ 139;", "level 5 has a gap at 71 ≤ q ≤ 139 (41 to 67 by exact counts of one program, TB.10);")
rep(RM, "while deeper levels and other composite bases remain open\" (TB.6, TB.7, TB.8; each refereed once).",
        "while deeper levels and other composite bases remain open\" (TB.6, TB.7, TB.8; each refereed once); the product bound itself, "
        "T_k(2q) ≤ T₁(2q)·∏_{1≤i<k}(2q − 2i), holds at every depth for every prime q ≥ 47 (TB.11, ours; written with two computed parts, "
        "refereed once, not in Lean) and for q = 5, 7, 11 by exact counts; it is open at q = 13 to 43 for depths 6 to q.")

# ---------- publish.py ----------
PP = "PUBLIC/publish.py"
rep(PP, '"W3/", "Z12/",', '"W3/BRIEF", "W3/c4", "W3/C4-", "W3/H1-", "W3/ha", "W3/hb", "W3/hc", "W3/P4-TBA", "W3/pa", "W3/REFEREE-P4-TBA", "W3/P1T-SMALL-PRIMES", "W3/pt2", "Z12/",', log=False)
rep(PP, '    ("EX/Q-CORNERS.md", "EX/Q-CORNERS.md"),',
    '    ("W3/P1T-MIDDLE.md", "W3/P1T-MIDDLE.md"), ("W3/REFEREE-P1T-MIDDLE.md", "W3/REFEREE-P1T-MIDDLE.md"), ("W3/pt", "W3/pt"), ("W3/pt-ref", "W3/pt-ref"),   # TB.11 (the rest of W3/ is not copied)\n'
    '    ("EX/Q-CORNERS.md", "EX/Q-CORNERS.md"),', log=False)
rep(PP, '"Z12.1",', '"Z12.1", "TB.11",', log=False)

# ---------- LEDGER, JOURNAL, PLAN ----------
Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: TB.11 (the product bound of Conjecture T for 2q at every depth, every prime q ≥ 47; written, two computed "
            "parts, refereed once, not in Lean); TB.10 now q = 41 to 67; P1, README tree sentence updated; nothing moves for the twelve conjectures.** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J); i = t.index("## 2026-12-24:"); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 106):** round 105 published (`09b2028`) and synced. TB.11 recorded (Conjecture T's "
    "product bound for 2q at every depth for every prime q ≥ 47; written with two computed parts, refereed once, not in Lean; open at q = 13 to 43 "
    "for depths 6 to q); TB.10 rewritten for q = 41 to 67 (level 5 open at 71 ≤ q ≤ 139).\n\n") + t[j+1:]
PL = "PLAN-2026-12-23.md"
rep(PL, "## State (newest first)\n\n",
    "## State (newest first)\n\n"
    f"- **{ST} UTC (recorder round 106 done).** TB.11 and the rewritten TB.10 recorded; OPEN.md P1; README tree sentence; superseded notes\n"
    "  in TB.6, TB.7, TB.8; `W3/P1T-MIDDLE.md`, `W3/REFEREE-P1T-MIDDLE.md`, `W3/pt`, `W3/pt-ref` published; log\n"
    "  `RECORDER-SCRATCH/clerk-2026-12-24d.md`; not pushed.\n\n", log=False)

# mechanical
for f in ["W3/P1T-MIDDLE.md", "W3/REFEREE-P1T-MIDDLE.md"]:
    for o, n in [("`justin@mayalaran`", "`<M4>`"), ("justin@mayalaran", "<M4>"), ("/Users/justin/", "~/")]:
        c = get(f).count(o)
        if c: rep(f, o, n, n=c, mech=True)

for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r106_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG))
