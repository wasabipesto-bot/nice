import sys, pathlib, json, re
R = pathlib.Path("/home/claude/projects/nice/scratchpad/2026-10-research-program")
ST = sys.argv[1]; DAY = "2026-12-23"
files = {}; LOG = []
def get(p):
    if p not in files: files[p] = (R/p).read_text()
    return files[p]
def rep(p, old, new, n=1, log=True, mech=False):
    t = get(p); c = t.count(old); assert c == n, (p, old[:100], c)
    if log: LOG.append({"file": p, "line": t[:t.index(old)].count("\n") + 1, "old": old, "new": new, "times": n, "mech": mech})
    files[p] = t.replace(old, new)

E = "EXPERIMENTS.md"
EX14 = f"""## EX.14 The two-sided question for cubes: what is proved, and the open comparison (CT) (ours, from an outside model's lead; written; refereed once with independent recomputation, repairs applied; the referee's label EX.Q10) ({DAY} 18:19 referee, repairs 18:23 UTC; `EX/Q-CUBES-TWOSIDED.md`, `EX/q10/`, `EX/REFEREE-Q10.md`, `EX/q10-ref/`; the lead `ADVISOR/2026-12-23-cubes.md`)

- **Nothing unconditional about existence follows.** (CT_K) and (SB_dig) are open.
- **The exploration identity and Proposition W** (proved): on A_b, H1 ⇒ W3 ⇒ S3; W3 can replace H1 in step 3 of the
  conditional theorem as written there (`EX/CONDITIONAL.md` not edited). Whether K > 2.3322 carries over to W3 was NOT checked.
- **Lemma R and Theorem D** (proved as stated; the referee re-derived every carry, edge and constant): after two van der Corput
  steps on the cube box, the average 𝓓 over a uniform common translate satisfies |𝓓| ≤ 4(2 + ln H)·Γ^(1/2)·max|Â₁|, Â₁ the
  Fourier transform of the function of one block of h digits (H = b^h) of one corner, every other factor (all four corner words
  outside that block, and any bounded weight of n, the square factors) arbitrary. **Lemma I** (proved): Γ ≤ (13π²/4)³·Σ|Ξ|²
  (33,004 ≤ 3.4·10⁴; 4·√33,004 = 727 ≤ 740), for H ≥ 156; Γ → 1 for blocks in the interior of the window.
- **Proposition S** (proved): (CT_K) with K > 2.53 implies H1 with that K, for every c* and flatness threshold η_b → 0.
- **Theorem L** (proved, AS RESTATED after the referee): fix K > 0, ε ∈ (0, 1/16), D := ⌈(4K+1)b/ln b⌉; for every large prime
  power b and n on an interval J ⊂ [b^(L−1), b^L) with |J| ≥ b^(L−1)/2 or a class mod b − 1 inside it (including I_b, A_b): if the
  cube digit functions in the window [L − D − 3, 2L + 4D) have ∏W ≤ b^((1/16−ε)L) and some block of at most L/250 consecutive cube
  positions in [1.01L, 1.995L) has ∏F ≤ e^(−5Kb), then |E ∏| ≤ e^(−Kb), with arbitrary factors at every square digit and every
  cube digit outside the window. The first version allowed any D ≤ L/10⁴ and fails for ε below about 3.2·10⁻⁴. Coverage: dense
  terms with |I| ≲ 0.105L and leaves with few unexplored positions, NOT the bulk |I| ≈ L/2; two-sided only outside the window
  (inside it at most about L/8 heavy factors).
- **(SB_dig) ⇒ (CT_K)** (proved, with two repairs: block lengths in [δL, 2δL], "for every J"); (SB_dig) is at least as strong
  as (CT_K), not weaker.
- **The lower bound (61)** (proved) excludes only arguments that see the window functions through ‖G‖₂ alone. **The
  Rudin–Shapiro block version** (Proposition RS, proved): a base-2 comparison for four-corner block products implies the
  Rudin–Shapiro sequence along cubes; (CT_K) is not shown to imply it.
- **(CT) for window functions that are not digit products is false:** the referee's judgement with a sketch, turned by the
  author into a proof (the indicator of the attained window values: 𝓑 ≈ 1, 𝓓 ≤ b^(−5D−3)) after the referee's pass, NOT
  re-checked. So a proof of (CT_K) must use the product structure.
- **Numerical search** for a counterexample to (CT_K) at b = 3, 5, 7 (the referee's): worst |Δ| 0.37, 0.19, 0.10, 0.058 at b = 3,
  L = 5 to 8; 0.20, 0.057 at b = 5, L = 4, 5; 0.065 at b = 7, L = 4, decaying with L like sampling noise: not refuted, and no
  evidence of truth at large b.
- **Correction:** the report's correction of the lead's (46) was wrong and is withdrawn: (46) holds; no proved claim is affected.
- **Not checked by the referee:** the report's §5.4, the papers, Theorem D's Steps 2 and 4 numerically, whether K > 2.3322
  carries over to W3.

"""
BX8 = f"""## BX.8 No further congruence for every admissible base from 3,202 to 7,021, by certificates verified with a second program (ours; computation + the written proof of BX.7; the certificates checked by the referee's own verifier) ({DAY} 17:51–18:02 UTC; `W2/REFEREE-P6B-CERT.md`, `W2/p6b-ref/cert/`; the report `W2/P6-TEMPLATES.md` §7a; certificates `W2/p6b/cert_3202_7021.txt` (sha256 17a45bcdc79406c4c701a9bbd11288adb452ea652917005a15327f2e17a7351b), `cert_retry_3202_7021.txt` (sha256 90f04cd6d1766828d38881c392fa878f4ada4225bbc93ea899e507f1aabe1679), `cert_3202_7021_SUMMARY.txt`, `cert_sha256.txt`)

- **A certificate** is a list of explicit members of one root class whose images under Φ = (v_2, v_5, φ_1, φ_2, σ) span the
  index-3 lattice M. **Why the checks suffice** (the referee, proved): for K ≥ 640, Proposition 5(a) puts every template vector in
  Λ_C; every image lies in M; a rank-5 span of index 3 inside M is M itself; with Implication* this gives Λ_C = Λ_triv. His added
  checks: completeness of the classes, derived by himself (no class can be empty for K ≥ 640); K on each line; images in M; at
  least two members; no duplicates.
- **Counts:** 2,292 admissible bases; 17,691 classes expected (derived independently), present and verified; 0 failures, 0
  missing, 0 extra; the 724 classes of the author's declared second pass each have their certificate; wall time 596 s on one M4
  core; a tampered copy was caught three ways.
- **For the record (the referee's sentence):** "For every admissible base 3,202 ≤ b ≤ 7,021 (2,292 bases, 17,691 root classes),
  P6 holds: stored certificates (explicit roots per class), checked by a second, independent program, combined with the written
  proof that every template vector lies in the class lattice for these bases (refereed once, not in Lean)."
- **State of item P6:** verified for every admissible 12 ≤ b ≤ 100 (BX.6); proved for b ≥ 7,022 (BX.7); certified for
  3,202 ≤ b ≤ 7,021 (here); OPEN for the admissible bases 101 ≤ b ≤ 3,201 (1,860 bases, 11,597 classes), where two computations
  are running; no outcome is recorded.

"""
C15 = f"""## C1.5 Conjecture 1 on its family reduced to the open estimate H1 and statements of the outside paper: the exterior estimate EXT′ proved by the paper's transfer argument with a state (ours; written; refereed once with independent recomputation, repairs applied; not in Lean; problem P15) ({DAY} 17:26–17:43, referee 18:00, repairs 18:00 UTC; `EX/P16-EXT.md`, `EX/p16/`, `EX/REFEREE-P16.md`, `EX/p16-ref/`)

- **Conjecture 1 is NOT proved: H1 is open.** What follows is a conditional theorem.
- **Theorem E** (proved, conditional on H3^int′): uniformly in r ≤ 2, R and W, Pr(X^R ∩ {{W ⊆ D}}) = (1 + o(1))·ν(R, W) for |W| = O(1)
  and ≤ e^(O(b/log b))·ν(R, W) for |W| ≤ b/20 + 2; hence EXT-a⁺ with C_X = 1 and EXT′ with C₁ = C₂ = 1.
- **Theorem P16** (the referee's statement as it stands): assume H1 (any fixed K > 1 + 2.2 ln 2): **open**; H2: a lemma of this
  program, checked once; H3⁺ = H3 + §4 (1)–(2) + §10 (1), (1t): statements of the paper, each read line by line by one reader;
  H3^int′ = the paper's lines 117, 71–75, 164 (with the Cauchy step of 170–172), (4) at 216, (5) at 236–240 (family size as a
  parameter), 244, §5 (1) with 266 and 307, §6 (1), §7 (1), each for lists of size ≤ b/20 + 4: statements of the paper used within
  their stated scope, each read line by line by one reader (§7 (1) by three); nothing new assumed. (The repaired report adds the
  collision part of line 182 to that list: the author's addition, after the referee's pass.) Then for all sufficiently large b in
  {{2^k : k ≥ 3, 4 ∤ k}}, Q₁(b) ≤ (b/2)(b/2 − 1)·Q₀(b); more precisely Q₁ ≤ (676/625 + o(1))·M₁ and Q₀ ≥ (1 − o(1))·M₀; the threshold
  is ineffective.
- **Proved outright:** Proposition S (the sign identity for prescribed labels), Lemmas T, F, Θ. **A step-by-step correspondence to
  the paper's proof, checked once:** Theorem J^R (the pattern version of §4 (1)–(2)) and the §8 chain.
- **The referee's finding on the hypothesis as first written (in his words):** "H3^int is NOT the paper as written": of its 18
  displays 8 are used within their stated scope, one ((5)) with a larger family than stated, its proof generic, and 8 are specific
  to the paper's distinctness setting and were replaced by the report's own proved arguments; and "line 182 is false as written for
  a forbidden label": for b = 2^k and the forbidden label 0 the units digit of n³ is 0 with probability at least b^(−1/3)/2, not
  O(b^(−1/2)) (Pr·√b = 1.41, 2.0, 2.83, 4.0, 5.66, 8.0 at k = 3 to 18). The paper's own results are unaffected (line 254 uses the low
  failure only for A = ∅). In the report this part is replaced by Lemma Θ.
- **Negative results:** route (c) shows, over the class of all probability laws on exterior words, that no bound of the doubled
  mass by distinctness-and-avoidance probabilities on supersets of one fixed set holds (narrowed by the referee; ratio
  ≈ n_T³/(3n_e²)); route (b)'s figure 6.25 is a heuristic.
- **Recomputations (the referee's):** Proposition S by his own checker (9,165 configurations, a mutated kernel caught); b = 32 by his
  own counter: counts 4,717 and 3,038 identical, S₁ = 0.7531, S₂ = 0.7784, 10S₁ + 8S₂ = 13.76 (allowed 75); small bases cannot
  test the asymptotic claim.
- **Not checked by the referee:** the paper's displays in H3^int′ themselves (H8's and H27's re-derivations used); H1, H2, C1.3's
  Theorem C beyond the places changed; the report's `verify16.py` and `lowpat.c`; the outside Lean development.

"""
t = get(E); a = t.index("## TB.5 ")
files[E] = t[:a] + EX14 + BX8 + C15 + t[a:]
LOG.append({"file": E, "line": t[:a].count("\n")+1, "old": "(none)", "new": "EX.14, BX.8, C1.5 added above TB.5 (text in the file)", "times": 1, "mech": False})
rep(E, "- **Conditional on H1 (open), and EXT′ is open:** conjecture 1 stays OPEN; no status change.",
       "- **Conditional on H1 (open), and EXT′ is open:** conjecture 1 stays OPEN; no status change. [Superseded 2026-12-23: EXT′ is proved under the paper's statements, see the update.]\n"
       f"- **Update ({DAY} 18:00 UTC, C1.5):** EXT′ is no longer open under the paper's statements: it follows, with C₁ = C₂ = 1, from\n"
       "  statements of the outside paper used within their stated scope (Theorem E of C1.5); conjecture 1 on its family then rests on\n"
       "  H1, which is open. Conjecture 1 stays OPEN.")
t = get(E); a = t.index("## BX.7 "); b_ = t.index("\n## ", a + 5)
upd = (f"- **Update ({DAY} 18:03 UTC, BX.8):** the range 3,202 ≤ b ≤ 7,021 is no longer open: certified, the certificates checked by\n"
       "  a second program. Open now: the admissible bases 101 ≤ b ≤ 3,201 (1,860 bases, 11,597 classes).")
files[E] = t[:b_].rstrip("\n") + "\n" + upd + "\n" + t[b_:]
LOG.append({"file": E, "line": t[:a].count("\n")+1, "old": "(BX.7)", "new": upd, "times": 1, "mech": False})

# ---------- OPEN ----------
O = "PUBLIC/OPEN.md"
t = get(O); a = t.index("- **(P15) "); b_ = t.index("\n- **(a) Conjecture 12", a); old = t[a:b_]
newP15 = ("- **(P15) The exterior with repeated labels (conjecture 1 beyond H1): done conditionally.** *Proved (C1.4, C1.5; written,\n"
          "  each refereed once, not in Lean), the referee's sentences:* \"Assuming the open estimate H1, a lemma H2 of this program, and\n"
          "  statements of the outside paper's Sections 2–8 and 10 as written (each read line by line once by this program, not\n"
          "  machine-checked), the paper's own transfer argument, run with the counts of one or two prescribed doubled labels carried as a\n"
          "  state, gives the model count (1 + o(1))·ν for exteriors with one or two repeated labels, and with Theorem P15 this gives\n"
          "  conjecture 1 for all sufficiently large b in its family {2^k : k ≥ 3, 4 ∤ k}, with an ineffective threshold. This pattern\n"
          "  argument has been checked once, step by step against the paper's proof, and H1 is open, so conjecture 1 is not proved.\"\n"
          "  *What remains:* H1, which is P13. An independent second reading of the pattern argument (Theorem J^R and the §8 chain of\n"
          "  `EX/P16-EXT.md`), or a Lean formalisation of it, would raise its standing from \"checked once\"; neither changes the\n"
          "  dependence on H1. Files: `EX/P15-EXTERIOR.md`, `EX/P16-EXT.md` and their referee reports.")
LOG.append({"file": O, "line": t[:a].count("\n")+1, "old": old, "new": newP15, "times": 1, "mech": False})
files[O] = t[:a] + newP15 + t[b_:]
t = get(O); a = t.index("- **(P6) "); b_ = t.index("\n- **(P7)", a); old = t[a:b_]
newP6 = ("- **(P6) No further congruence.** For every admissible b and every root class C of A_b (n ≡ r mod b − 1): an integer weighting\n"
         "  w of the labels for which Σ_{digits of n², n³} w(d) is constant modulo some M on C is of the form α + β·d with (b − 1)β ≡ 0.\n"
         "  *State:* verified by computation for every admissible 12 ≤ b ≤ 100 (BX.6; false below 12, the classes are too small); proved\n"
         "  for every admissible b ≥ 7,022 (BX.7; a written proof by explicit polynomial templates, refereed once with independent exact\n"
         "  recomputation, not in Lean); certified for every admissible 3,202 ≤ b ≤ 7,021 (BX.8; 2,292 bases, 17,691 root classes, stored\n"
         "  certificates checked by a second, independent program, with the written proof); *open* for the admissible bases\n"
         "  101 ≤ b ≤ 3,201 (1,860 bases, 11,597 classes), a finite computation.")
LOG.append({"file": O, "line": t[:a].count("\n")+1, "old": old, "new": newP6, "times": 1, "mech": False})
files[O] = t[:a] + newP6 + t[b_:]
rep(O, "  - *Route 3 for cubes (EX.10; written, refereed once):*",
       "  - *The two-sided question for cubes (EX.14), the referee's sentences:* \"after two van der Corput steps the average of the cube\n"
       "    box over a common translate is bounded by the Fourier sup of one block of one corner, with every other factor arbitrary, so\n"
       "    H1 follows from a comparison (CT) between the box and its common translate that involves no flatness; (CT) is open, and it\n"
       "    is false for window functions that are not digit products. Proved on the way: products with at most about L/8 heavy\n"
       "    factors in the cube window [L − O(b/log b), 2L + O(b/log b)) and one block of flat factors have average at most e^(−Kb),\n"
       "    with arbitrary factors at all square positions and all other cube positions; this covers some terms of the conditional\n"
       "    existence theorem but not most of them, so nothing unconditional about existence follows.\" (The non-product statement is\n"
       "    proved by the author after the referee's pass, not re-checked.)\n"
       "  - *Route 3 for cubes (EX.10; written, refereed once):*")
t = get(O); t2, n = re.subn(r"Updated 2026-12-2[123] \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t); assert n == 1; files[O] = t2

# ---------- README ----------
RD = "PUBLIC/README.md"
old = get(RD)[get(RD).index("**C1.4** (ours; written, refereed once):"):get(RD).index(" Exact counts by two programs: b = 8 has Q₀ = 0")]
rep(RD, old, "**C1.4, C1.5** (ours; written, each refereed once, not in Lean): assuming the open estimate H1, a lemma H2 of this program, and statements of the outside paper's Sections 2–8 and 10 as written (each read line by line once here, not machine-checked), the paper's own transfer argument, run with the counts of one or two prescribed doubled labels carried as a state, gives the model count for exteriors with one or two repeated labels, and with it conjecture 1 for all sufficiently large b in its family {2^k : k ≥ 3, 4 ∤ k}, with an ineffective threshold. This pattern argument has been checked once, and H1 is open, so conjecture 1 is not proved ([`OPEN.md`](OPEN.md) P15, P13).")

# ---------- DEAD-ENDS ----------
D = "PUBLIC/DEAD-ENDS.md"
rep(D, "The route stops at one estimate, EXT′, an aggregated upper\n  count for exteriors with one or two prescribed coincidences (C1.4; H4 and the comparison part EXT-b are proved); with it,\n  conjecture 1 follows on the family (`OPEN.md` P15).",
       "That gap is closed by running the paper's transfer argument\n  with the counts of the prescribed coincidences as a state (C1.5, conditional on statements of the paper as written); what\n  remains open for conjecture 1 on the family is H1 (`OPEN.md` P15, P13).")

# ---------- publish.py ----------
PP = "PUBLIC/publish.py"
rep(PP, '                    "W2/p6b/cert_", "W2/p6b/parta", "W2/p6b/RUNNING", "W2/p6b-ref/cert",   # P6 certificates and the running gap work, until verified\n'
        '                    "EX/p16", "EX/P16-EXT.md", "EX/REFEREE-P16.md", "EX/q10", "EX/Q-CUBES-TWOSIDED.md", "TL/BRIEF.md",   # running or unrefereed',
        '                    "W2/p6b/parta", "W2/p6b/partb", "W2/p6b/detmod", "W2/p6b/runA", "W2/p6b/runB", "W2/p6b/RUNNING", "W2/p6b/cert_810", "W2/p6b/cert_101", "W2/p6b/ref_failing",   # P6 gap, parts A and B, running\n'
        '                    "W2/p6b-ref/ab", "W2/REFEREE-P6B-AB.md", "EX/q10/Q-CUBES-TWOSIDED.pre-repair.md",\n'
        '                    "EX/BRIEF-3.md", "EX/Q-CT.md", "EX/q11", "EX/Q-CT-ADVERSARY.md", "EX/q12", "W2/P1T-LEVEL5.md", "W2/p1t/level5",\n'
        '                    "F12S/DESIGN-ROUND8.md", "F12S/design8-work/", "TL/BRIEF.md",   # running or unrefereed', log=False)
rep(PP, '    ("EX/P15-EXTERIOR.md", "EX/P15-EXTERIOR.md"),',
    '    ("EX/P16-EXT.md", "EX/P16-EXT.md"), ("EX/REFEREE-P16.md", "EX/REFEREE-P16.md"), ("EX/p16", "EX/p16"), ("EX/p16-ref", "EX/p16-ref"),\n'
    '    ("EX/Q-CUBES-TWOSIDED.md", "EX/Q-CUBES-TWOSIDED.md"), ("EX/REFEREE-Q10.md", "EX/REFEREE-Q10.md"), ("EX/q10", "EX/q10"), ("EX/q10-ref", "EX/q10-ref"),   # not the pre-repair draft\n'
    '    ("W2/REFEREE-P6B-CERT.md", "W2/REFEREE-P6B-CERT.md"),   # W2/p6b-ref/cert and the 3,202-7,021 certificates come with W2/p6b-ref and W2/p6b\n'
    '    ("EX/P15-EXTERIOR.md", "EX/P15-EXTERIOR.md"),', log=False)
rep(PP, '"C1.4", "Z3.6", "BX.7", "TB.5",', '"C1.4", "Z3.6", "BX.7", "TB.5", "C1.5", "BX.8", "EX.14",', log=False)

# ---------- LEDGER, JOURNAL ----------
Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: C1.5 (conjecture 1 on its family from H1, H2 and the paper's statements; H1 open, conjecture 1 not proved), "
            "BX.8 (P6 certified for 3,202–7,021; open now 101–3,201), EX.14 (cubes: H1 ⇐ the flatness-free comparison (CT), open; Theorem L restated) "
            "recorded; P6, P13, P15 rewritten; no status changes. Subagent tokens: not given to the recorder.** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J); i = t.index("## 2026-12-23"); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 97):** round 96 published and synced at 17:59 UTC. The Lean line: round 6's leaves "
    "coverage by kernel (`cover69 : Cover leaves69`, 11,273 leaves in 32 blocks, about 7.8 minutes, 18:18 UTC) and `leaf_sound` proved; the row "
    "checker's soundness is incomplete (N4, N5) and split between three builders; round 6's M3 waits for legs 12 and 15. Round 7 reached its milestone "
    "M2 at about 18:21 UTC: `c12_63i_of_ledger'`, a theorem with the ledger as a hypothesis (assumptions `Field67`, `Field68` and `Ledger63'` only, "
    "standard axioms); the six retests at 10⁹ pass by kernel; six pieces of the ledger still open as hypotheses. A designer for round 8 started at "
    "18:04 UTC. No hypothesis discharged; the package remains a Lean check of the assembly from 20 hypotheses, not a Lean proof of conjecture 12; "
    "nothing of rounds 6 to 8 is published. The P6 gap: Part A (810 to 3,201) and Part B (101 to 809) run on the M4; no result. The third round of "
    "line EX (two assignments on (CT_K)) started at 18:21 UTC. Recorded: C1.5, BX.8, EX.14.\n\n") + t[j+1:]

# mechanical edits on the new reports
B = "brief 2 of line EX (not published)"
fs = ["EX/P16-EXT.md","EX/REFEREE-P16.md","EX/Q-CUBES-TWOSIDED.md","EX/REFEREE-Q10.md","W2/REFEREE-P6B-CERT.md","W2/P6-TEMPLATES.md"]
pairs = [("P = `/home/claude/projects/nice/scratchpad/2026-10-research-program`","P = this program's directory"),("`PUBLIC/OPEN.md`","`OPEN.md`"),("`PUBLIC/RESULTS.md`","`RESULTS.md`"),("`PUBLIC/DEAD-ENDS.md`","`DEAD-ENDS.md`"),("`PUBLIC/README.md`","`README.md`"),
         ("`TOOLS/IVORY-RULES.md`","the machine rules (not published)"),("`EX/BRIEF-2.md`",B),("`EX/BRIEF-3.md`","brief 3 of line EX (not published)"),("`W2/BRIEF.md`","the wave-2 brief (not published)"),
         ("the read-only clone\n`2026-11-external/zeolite-nice3-1223/paper/Conjecture_3.md`","the read-only clone,\n`paper/Conjecture_3.md` of a local clone of `github.com/zeolite311/Nice3-proof`"),
         ("the read-only clone `2026-11-external/zeolite-nice3-1223/paper/Conjecture_3.md`","the read-only clone, `paper/Conjecture_3.md` of a local clone of `github.com/zeolite311/Nice3-proof`"),
         ("justin@mayalaran","<M4>"),("-u justin","-u <M4 user>"),("for justin","for the M4 user")]
for f in fs:
    for o, n in pairs:
        c = get(f).count(o)
        if c: rep(f, o, n, n=c, mech=True)

for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r97_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG))
