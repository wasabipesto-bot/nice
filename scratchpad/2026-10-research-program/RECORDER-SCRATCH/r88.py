import sys, pathlib, re, json
R = pathlib.Path("/home/claude/projects/nice/scratchpad/2026-10-research-program")
ST = sys.argv[1]; DAY = "2026-12-23"
files = {}; LOG = []
def get(p):
    if p not in files: files[p] = (R/p).read_text()
    return files[p]
def rep(p, old, new, n=1, log=True):
    t = get(p); c = t.count(old); assert c == n, (p, old[:90], c)
    if log:
        ln = t[:t.index(old)].count("\n") + 1
        LOG.append({"file": p, "line": ln, "old": old, "new": new, "times": n})
    files[p] = t.replace(old, new)
def section(p, head):
    t = get(p); i = t.index(head); j = min([x for x in (t.find("\n### ", i + 5), t.find("\n## ", i + 5), t.find("\nLog (newest first):", i + 5)) if x > 0] + [len(t)])
    return t, i, j

CR = "zeolite311, `github.com/zeolite311/Nice3-proof`, commit `389b0ab`"
AUD = ("audited here: it compiles from the unmodified sources with the standard axioms, its statement is identical to the pinned "
       "text, and a second kernel re-checked it (`Z3/AUDIT-LEAN.md`; reservations: threshold 2^k with k beyond about 10^15; "
       "machine-checked only)")
STATUS3 = ("proved in Lean elsewhere for b = 2ᵏ (" + CR + "; `Niceness.C3.Cost.Mid.conjectureThree : Niceness.conj3`), with ¼ of "
           "the model rate and an ineffective threshold; " + AUD + ". A written proof there (read once here, no gap found) gives "
           "(1 − o(1)) of the model rate b!L^L/(L!b^b) for every admissible prime power. Our assessment of 2026-12-12 had judged "
           "conjecture 3 out of reach of our tools; that judgement was about our routes and is recorded in the dead ends; it was "
           "wrong as a judgement of the conjecture's reach.")
TABLE3 = "proved in Lean elsewhere (b = 2ᵏ; audited here); written for prime powers"
SUP = "superseded for large admissible prime powers by the outside proof (in writing), which gives both clauses jointly at the model rate"
TB7 = ("Asymptotically much stronger for large admissible prime powers (the only prime powers with nice numbers): "
       "#nice ≤ |A_b|·e^(−(0.478+o(1))b), from the outside proof's count of roots with distinct exterior (" + CR + ", paper §8 (1); "
       "written, read once here, not refereed, not in Lean).")

P = "PUBLIC/README.md"; D = "DAN12/README.md"; O = "PUBLIC/OPEN.md"; DE = "PUBLIC/DEAD-ENDS.md"; F = "DAN12/FOR-DAN.md"
E = "EXPERIMENTS.md"; RS = "PUBLIC/RESULTS.md"

# ---- tables
for p in (P, D):
    rep(p, "| 3 | many roots have distinct exterior letters and a disjoint cube middle | open; judged out of reach here |",
        "| 3 | many roots have distinct exterior letters and a disjoint cube middle | " + TABLE3 + " |")
# ---- shared obstruction
OB_P = "- **Shared obstruction** (a judgment, `AGENDA/AGENDA-2026-12-21.md` §0): conjectures 1 to 4 share one obstruction, single-label resolution on the 3L = 0.6·b middle-regime output digits (those that depend on both ends of n); its counting face is (H) and its listing face (O) of [`C2/ASSESSMENT.md`](C2/ASSESSMENT.md) §1.2.\n"
OB_D = OB_P.replace("[`C2/ASSESSMENT.md`](C2/ASSESSMENT.md)", "`DAN12/C2/ASSESSMENT.md`")
def newob(o):
    return o.replace("conjectures 1 to 4 share one obstruction, single-label resolution", "conjectures 1, 2 and 4 share one obstruction, exact single-label resolution").replace(
        "§1.2.\n", "§1.2; conjecture 3, which needs only approximate counts, was proved past it elsewhere (section 3).\n")
for p, ob in ((P, OB_P), (D, OB_D)):
    t, i, j = section(p, "### Conjecture 3:"); s = t[i:j]; assert s.count(ob) == 1
    ln = t[:i + s.index(ob)].count("\n") + 1
    LOG.append({"file": p, "line": ln, "old": ob.strip(), "new": "(deleted under conjecture 3)", "times": 1})
    files[p] = t[:i] + s.replace(ob, "") + t[j:]
    rep(p, ob, newob(ob), n=3)
# ---- conjecture 3 status, C6B.2, in writing, partial results
rep(P, "- **Status:** open; assessed as out of reach of the tools here (a judgement).", "- **Status:** " + STATUS3)
rep(D, "- **Status:** open; judged out of reach here.", "- **Status:** " + STATUS3)
C6B2o = "the first explicit object of the kind the conjecture asks about. It proves nothing about conjecture 3 (one root, o(b) defects)."
C6B2n = ("the only explicit object of this kind known to us; it proves nothing about conjecture 3 (one root, o(b) defects). Roots "
         "meeting both clauses exactly exist in abundance by an outside written proof, non-constructively (see the status line).")
for p in (P, D): rep(p, C6B2o, C6B2n)
rep(P, "- **In writing:** the prescription trees control 12 % of the exponent; the rest is a large-deviation event on 0.6·b\n"
       "  middle digits whose Fourier mass is far beyond the method of conjecture 10.",
    "- **In writing (our routes):** the prescription trees control 12 % of the exponent, and the method of conjecture 10\n"
    "  cannot reach the rest; the outside proof gets it with comparison lemmas, Gowers norms and a rational projection instead.")
rep(P, "positions; neither clause of the conjecture in full.", "positions; neither clause of the conjecture in full; " + SUP + ".")
rep(P, "**Conjecture 3 is open**: exterior distinctness jointly with separation is not shown (only about 2s ≈ 0.4b low letters are distinct);",
    "**By itself it does not give conjecture 3**: exterior distinctness jointly with separation is not shown (only about 2s ≈ 0.4b low letters are distinct);")
rep(P, "this fixed-M route cannot reach the joint statement (model cost 1.300 > 0.85) (`contrib/lumen/full-separation/`).",
    "this fixed-M route cannot reach the joint statement (model cost 1.300 > 0.85); " + SUP + " (`contrib/lumen/full-separation/`).")
rep(P, "- **Read:** [`DEAD-ENDS.md`](DEAD-ENDS.md), `PUSH24/III/`, [`contrib/lumen/middle-alphabet/`](contrib/lumen/middle-alphabet/).",
    "- **Read:** [`Z3/`](Z3/) (the audit, two readings, one referee report), [`DEAD-ENDS.md`](DEAD-ENDS.md), `PUSH24/III/`, [`contrib/lumen/middle-alphabet/`](contrib/lumen/middle-alphabet/).")
# DAN12 conjecture 3 records and angles
t, i, j = section(D, "### Conjecture 3:"); s = t[i:j]
o = "  - open\n"; assert s.count(o) == 1
s = s.replace(o, "  - **proved in Lean elsewhere for b = 2ᵏ (" + CR + "; audited here, Z3.1) and in writing for every admissible prime power at the model rate (read once here, no gap found, Z3.2)**\n")
o = "  - **assessed 2026-12-12 as out of reach** (`PUSH24/III/NOTES.md`):"; assert s.count(o) == 1
s = s.replace(o, "  - **our routes, assessed 2026-12-12 as out of reach of our tools** (`PUSH24/III/NOTES.md`):")
o = "neither clause of #3 in full**"; assert s.count(o) == 1
s = s.replace(o, "neither clause of #3 in full; " + SUP + "**")
files[D] = t[:i] + s + t[j:]
LOG.append({"file": D, "line": 0, "old": "  - open / **assessed 2026-12-12 as out of reach** (PUSH24/III/NOTES.md): / … neither clause of #3 in full**",
            "new": "proved-elsewhere record line / our routes, assessed 2026-12-12 as out of reach of our tools / … ; " + SUP, "times": 1})
rep(D, "**Conjecture 3 is open**: exterior distinctness jointly with separation is not shown",
    "**By itself it does not give conjecture 3**: exterior distinctness jointly with separation is not shown")
rep(D, "this fixed-M route cannot reach the joint statement (model cost 1.300 > 0.85)", "this fixed-M route cannot reach the joint statement (model cost 1.300 > 0.85); " + SUP)
rep(D, "- **Angles not yet tried:** the exterior clause by itself: the two digit trees produce 2L of the 4L exterior letters, and for the other 2L there is no lower bound of any kind (`OPEN.md` 2(g)); a count at small bases cannot calibrate (every admissible b ≤ 32 counted, `DEAD-ENDS.md` §3a)",
    "- **Angles not yet tried:** none needed for the statement: the exterior clause at the model rate, two-sided, is done elsewhere (paper §8 (1)); left here: Lean for odd prime powers and for the constant 1 − o(1)")
# ---- TB bullets
for p in (P, D):
    rep(p, "the exact product bound for other composite bases is open.", "the exact product bound for other composite bases is open. " + TB7)
# ---- conjecture 6
OUT6 = ("**Outside work** (" + CR + ", companion `stronger-results/`; written, not in Lean, read once here, no gap found, conditional "
        "on its main paper): for all sufficiently large prime powers b with b mod 5 ≠ 1 and b mod 4 ≠ 3 (threshold not given, "
        "astronomically large), at least e^(−0.85b)·|A_b| roots have D(n) > 0.949b and at least e^(−0.867b)·|A_b| have D(n) > 0.950b "
        "(and satisfy conjecture 3's two clauses); existence only, no algorithm. For those bases it supersedes the contributed 0.7793 "
        "and exceeds the designed 9/10, which stays the largest explicit constant.")
t, i, j = section(P, "### Conjecture 6:"); s = t[i:j]
o = "  evaluated; checked twice); constructive witnesses at k = 9, 10, 18, 21, 22, 23, 25, 26 (verified here).\n"; assert s.count(o) == 1
s = s.replace(o, o + "- " + OUT6 + "\n")
o = "  Lean for the written constants θ < 0.7793."; assert s.count(o) == 1
s = s.replace(o, "  Lean for the written constants (θ < 0.7793 in every large base b mod 5 ≠ 1; 0.95 in admissible prime powers, outside work).")
files[P] = t[:i] + s + t[j:]
LOG.append({"file": P, "line": 0, "old": "(conjecture 6 section) — / Lean for the written constants θ < 0.7793.", "new": "added bullet: " + OUT6 + " / Lean for the written constants (θ < 0.7793 …; 0.95 in admissible prime powers, outside work).", "times": 1})
t, i, j = section(D, "### Conjecture 6:"); s = t[i:j]
o = "for all sufficiently large b (thresholds not evaluated, very large; Lean's 0.6405 from 2^100 not superseded)**\n"; assert s.count(o) == 1
s = s.replace(o, o + "  - **Z3.3 (2026-12-23, outside work by " + CR + ", read once here, no gap found, conditional on its main paper):** θ = 0.949 at e^(−0.85b)·|A_b| and 0.950 at e^(−0.867b)·|A_b| for large admissible prime powers; existence only; supersedes C6E.2 on those bases, not elsewhere\n")
o = "Lean for the written existence constants θ < 0.7793 (C6E.2)"; assert s.count(o) == 1
s = s.replace(o, "Lean for the written existence constants θ < 0.7793 (C6E.2) or 0.95 (outside work, prime powers)")
files[D] = t[:i] + s + t[j:]
LOG.append({"file": D, "line": 0, "old": "(conjecture 6 record) — / Lean for the written existence constants θ < 0.7793 (C6E.2)", "new": "added Z3.3 record line / … θ < 0.7793 (C6E.2) or 0.95 (outside work, prime powers)", "times": 1})

# ---- OPEN.md
rep(O, "- **(P2) The tail law.** T_k(b) = bᵏ·exp(b·G(2k/b) + o(b)) uniformly in k ≤ (b − 1)/2 for prime b; existence of a\n"
       "  tail-nice residue for every prime b ≥ 5. Data and the handle: line B (ii), (iii) of the agenda. *Done:* a written\n"
       "  proof. *Partial credit:* any exponent at k = L above −0.1195 from below (the greedy bound ∏(b − 4i − 1), valid off the\n"
       "  class r₀ ≡ 2/3) or below −0.0467 from above; tail-nice residues exhibited for every prime up to the largest feasible.\n"
       "  (G(z) = −z − (1 − z)·ln(1 − z); a tail-nice residue is an r mod b^((b−1)/2) whose square and cube end in b − 1\n"
       "  distinct digits.)\n",
    "- **(P2) The tail law: answered for large prime powers.** Section 3 of the outside proof of conjecture 3 (" + CR + "; written,\n"
    "  checked by our referee, not in Lean; `Z3/REFEREE-P2.md`), with a one-line extension of ours (its hypothesis b − 2k ≥ b/10\n"
    "  is used only for a bound that holds for all 2k ≤ b), gives T_k(b) = bᵏ·(b)₂ₖ/b²ᵏ·(1 + O(b^(−1/2))) uniformly in\n"
    "  1 ≤ k ≤ ⌊b/2⌋ for every prime power b ≥ b₀; hence tail-nice residues exist for every prime b ≥ b₀. Open: an explicit b₀\n"
    "  (the constants give ln b₀ in the thousands) and tail-nice residues for every prime 23 ≤ b < b₀ (exact counts show them\n"
    "  for b = 5, 7, 11, 13, 17, 19; the ratios at small primes and prime powers are in `AGENDA/probe_out_tree.txt` and `Z3/c/`).\n"
    "  (A tail-nice residue is an r mod b^((b−1)/2) whose square and cube end in b − 1 distinct digits.)\n")
rep(O, "- **(P3) Both ends.** The same for the leading digits",
    "- **(P3) Both ends: answered asymptotically elsewhere** (read once here, not refereed): leading inventories in every base\n"
    "  (paper §2), both ends and the whole exterior for prime powers (§§4, 8). Open: finite b, the first overlap layers at\n"
    "  finite b. The problem as posed: the same for the leading digits")
rep(O, "- **(g) Conjectures 1–4.** Open; by judgment all four stand behind one obstruction (`AGENDA/AGENDA-2026-12-21.md` §§0–1,\n  the map).",
    "- **(g) Conjectures 1, 2 and 4** are open; by judgment these three stand behind one obstruction, exact single-label\n"
    "  resolution on the middle digits (`AGENDA/AGENDA-2026-12-21.md` §§0–1, the map). Conjecture 3 is proved in Lean elsewhere\n"
    "  for b = 2ᵏ (" + CR + "; audited here) and in writing for admissible prime powers.")
t = get(O); a = t.index("  - 3: the open core is the exterior clause:"); b_ = t.index("  - 4: Hopcroft-hard", a)
old3 = t[a:b_]
new3 = ("  - 3: proved in Lean elsewhere for b = 2ᵏ (" + CR + "; audited here, `Z3/AUDIT-LEAN.md`) and in writing for every\n"
        "    admissible prime power at the model rate; the exterior clause alone holds at the model rate, two-sided (paper §8 (1)).\n"
        "    Left here: Lean for odd prime powers, for the constant 1 − o(1) and for the companion's two theorems; an explicit\n"
        "    threshold; nice numbers themselves (the middle may repeat letters there: P13).\n")
LOG.append({"file": O, "line": t[:a].count("\n") + 1, "old": old3.strip(), "new": new3.strip(), "times": 1})
files[O] = t[:a] + new3 + t[b_:]
rep(O, "- **(h) Conjecture 6, existence form.** Every θ < 0.7793 for all sufficiently large b (contributed, C6E.1, C6E.2); on\n"
       "  b = 2ᵏ designed roots give more: θ → 5/6",
    "- **(h) Conjecture 6, existence form.** Every θ < 0.7793 for all sufficiently large b (contributed, C6E.1, C6E.2); for\n"
    "  admissible prime powers θ = 0.95 at e^(−0.867b)·|A_b| (outside work, written, existence only). Explicit roots on\n"
    "  b = 2ᵏ: θ → 5/6")
rep(O, "existence constants θ < 0.7793 (contributed, `contrib/lumen/long-prefix/`, `contrib/lumen/middle-alphabet/`).",
    "existence constants θ < 0.7793 (contributed, `contrib/lumen/long-prefix/`, `contrib/lumen/middle-alphabet/`) or 0.95 in\n  admissible prime powers (outside work).")
rep(O, "Contributions on items 2(x)–(x5) are checked after those on P1–P12.", "Contributions on items 2(x)–(x5) are checked after those on P1–P14.")
rep(O, "P10 to P12 on 2026-12-22 from round 2 of the agenda (`AGENDA/ROUND2-2026-12-22.md`).",
    "P10 to P12 on 2026-12-22 from round 2 of the agenda (`AGENDA/ROUND2-2026-12-22.md`), P13 and P14 on 2026-12-23 from the\nreadings of the outside proof of conjecture 3 (`Z3/`).")
t = get(O); a = t.index("- **(P12) The moment barrier, its open part.**"); b_ = t.index("\n- **", a + 5) + 1
newP = ("- **(P13) Existence past conjecture 3.** For large admissible prime powers, a lower bound, at any positive rate, for\n"
        "  \"X, Y and the middle word is a bijection onto the unused set D\" (that is: a nice number exists); in the model the\n"
        "  extra factor is about (b − 1)·L!/L^L. The missing piece (`Z3/READING-PAPER.md` §5): the bijection indicator is not a\n"
        "  product of single-digit functions; its exact expansions (inclusion–exclusion, sign formulas) need relative accuracy\n"
        "  e^(−Θ(L)) for functions of constant bias, between the outside proof's two regimes (power saving in N for products of\n"
        "  many centered factors of small Gowers norm; exp(−Ω(log² b)) for the rational projection). *First statement:* a dense\n"
        "  estimate under a constant per-digit bound ‖g‖_(U^s) ≤ 1 − η. *Kill criterion:* the constant-bias dense estimate fails\n"
        "  in a model (if products of L/s₀ digit factors with per-digit Gowers norm 1 − η have U^(s+2) norm only e^(−Θ(L)), not\n"
        "  b^(−Θ(L)), the loss R^(Θ(1)) in the paper's Section 15 (4) swamps it). One reader judges that this first step fails;\n"
        "  an outside consultation on it is in progress.\n"
        "- **(P14) Coverage on the conjecture-3 family up to the model optimum.** For large admissible prime powers, show\n"
        "  Pr(X ∩ Y, D(n) ≥ θb) ≥ e^(−0.85b) for some θ > 0.9492 (the outside companion's 0.949); the uniform model allows every\n"
        "  θ < 0.9687 (0.9748 at rate 0.867). *First statement:* an end comparison (the paper's §10 (2e)) for end windows longer\n"
        "  than L/6. *Kill criterion:* the companion's Appendix A method cannot do it (its diagonal B⁶/N reaches 1 at L/6), so a\n"
        "  different mean-value argument is needed; if none is found, the remaining route is an occupancy large deviation inside\n"
        "  the projected core, which loses b^(σ/6) per singleton mask (`Z3/READING-EXTENSIONS.md` §5).\n")
files[O] = t[:b_] + newP + t[b_:]
LOG.append({"file": O, "line": 0, "old": "(after P12)", "new": "added P13 and P14 (text as in the file)", "times": 1})
t = get(O); t2, n = re.subn(r"Updated 2026-12-2[123] \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t); assert n == 1; files[O] = t2

# ---- DEAD-ENDS
rep(DE, "## 3a. Conjecture 3: assessed, out of reach of these tools\n\n"
        "A contributed partial result exists since 2026-12-15 (C6E.2, `contrib/lumen/middle-alphabet/`, checked twice): a\n"
        "reserved-alphabet construction for all sufficiently large b; it gives neither clause of the conjecture in full.",
    "## 3a. Conjecture 3: our routes, which failed (the conjecture was proved elsewhere)\n\n"
    "Proved in Lean elsewhere for b = 2ᵏ (audited here, `Z3/AUDIT-LEAN.md`), in writing for admissible prime powers (" + CR + ").\n"
    "What follows is why our routes failed. A contributed partial result (C6E.2, `contrib/lumen/middle-alphabet/`, checked twice):\n"
    "a reserved-alphabet construction for all sufficiently large b; it gives neither clause of the conjecture in full.")
rep(DE, "  C(b, L) ≈ e^(−0.5b); and the indicator of \"all exterior letters distinct\" has Fourier mass about b^(0.4b)\n  against a budget of about b^(0.05b).",
    "  C(b, L) ≈ e^(−0.5b); and the indicator of \"all exterior letters distinct\" has Fourier mass about b^(0.4b)\n  against a budget of about b^(0.05b). "
    "The outside proof avoids all three: no Fourier ℓ¹ mass (Gowers norms of 1_D − p and a convex centered expansion), no\n  fixed set (conditioning on the actual unused set with error e^(−100b) per set), and no Fourier expansion of exterior\n  distinctness (recursion over scales and norm-free comparison lemmas).")
rep(DE, "  have all middle-third cube digits in a fixed interval of L labels.",
    "  have all middle-third cube digits in a fixed interval of L labels. These are superseded asymptotically for prime powers\n  by the outside proof; W1 remains the only explicit, every-base statement.")
t = get(DE); a = t.index("For the **existence form** of conjecture 6:"); b_ = t.index("\n", a)
line = t[a:b_]; o = "Contributed written proofs (C6E.1, C6E.2) reach every θ < 0.7793 by other routes, for all sufficiently large b (threshold not evaluated)."
if o in line:
    rep(DE, o, o + " An outside written proof reaches 0.95 for large admissible prime powers by counting roots whose two middle end windows are injective into the leftover alphabet (" + CR + "; existence only).")
else:
    print("DEAD-ENDS existence sentence not found as worded:", line[:300])

# ---- RESULTS.md
rep(RS, "# Results in brief (state of 2026-12-22)", "# Results in brief (state of 2026-12-23)")
rep(RS, "digits of polynomial values in a growing base, was found (searches 2026-12-06, 2026-12-22).",
    "digits of polynomial values in a growing base, was found in the literature (searches 2026-12-06, 2026-12-22). Outside written work since then (" + CR + ", December 2026, not peer-reviewed) treats the digits of n² and n³ jointly in large prime-power bases, including a Poisson law for the middle digits on a conditioned family; it does not concern the laws above.")

# ---- FOR-DAN
rep(F, "2 and 3 are open here (3 is assessed in [`DEAD-ENDS.md`](DEAD-ENDS.md) §3a)",
    "2 is open here; 3 is proved in Lean elsewhere for b = 2ᵏ (" + CR + "; audited here, `Z3/AUDIT-LEAN.md`) and in writing for admissible prime powers (our failed routes are in [`DEAD-ENDS.md`](DEAD-ENDS.md) §3a)")
rep(F, "and the middle avoids the exterior except at o(b) positions. Conjecture 3 stays open. No",
    "and the middle avoids the exterior except at o(b) positions. Conjecture 3 itself is proved elsewhere (" + CR + "; in Lean for b = 2ᵏ, audited here; in writing for admissible prime powers). No")
rep(F, "C12.86, C4.2, AG.2, W.1, W.2, W.3, MB.1,", "C12.86, C4.2, AG.2, W.1, W.2, W.3, MB.1, Z3.1, Z3.2, Z3.3, Z3.4,")

# ---- EXPERIMENTS: AG.2 / AG.1 rewording, TB.1, new entries
rep(E, "## AG.2 Research agenda, round 2: one consultation on the obstruction behind conjectures 1 to 4 (a plan and judgments, not results)",
    "## AG.2 Research agenda, round 2: one consultation on the obstruction behind conjectures 1, 2 and 4 (posed for 1 to 4; a plan and judgments, not results)")
rep(E, "- **The consultation:** three turns with the outside advisor, $2.457. Verdict: nothing on the obstruction is worth a research\n  line of our own agents.",
    "- **The consultation:** three turns with the outside advisor, $2.457. Verdict: nothing on the obstruction behind conjectures\n  1, 2 and 4 is worth a research line of our own agents; for conjecture 3 the judgement was refuted a day later by an outside\n  proof (Z3.1, Z3.2).")
rep(E, "- **One wall (a judgment):** conjectures 1 to 4 are all blocked by single-label resolution",
    "- **One wall (a judgment; for conjecture 3 refuted by the outside proof, Z3.1):** conjectures 1 to 4 are all blocked by single-label resolution")
t = get(E); a = t.index("## TB.1 "); b_ = t.index("\n## ", a + 5)
s = t[a:b_]; o = "- **Data (observation):**"; assert s.count(o) == 1
s = s.replace(o, "- **Prior bound for prime powers, outside:** " + TB7 + "\n" + o)
files[E] = t[:a] + s + t[b_:]
LOG.append({"file": E, "line": 0, "old": "(TB.1 entry) —", "new": "added bullet: " + TB7, "times": 1})
HDR = "interleaved A/B, ≥3 rounds, median and spread per scenario, no scenario −2 %.\n\n"
Z = f"""## Z3.4 The tail law (problem P2) from Section 3 of the outside proof of conjecture 3: refereed, with new exact counts (outside work, refereed once here) ({DAY} 03:54 UTC; `Z3/REFEREE-P2.md`, `Z3/c/`)

- **Claim:** Section 3 of {CR} (`paper/Conjecture_3.md`), with the forbidden list empty, is exactly our T_k: T_k(b) =
  bᵏ·(b)₂ₖ/b²ᵏ·(1 + O(b^(−1/2))) for k ≤ L and every prime power b ≥ b₀ (for prime b even 1 + O(1/b)); its hypothesis
  b − 2k ≥ b/10 is used only for a bound that holds for all 2k ≤ b, so the statement extends to every k ≤ ⌊b/2⌋; hence
  tail-nice residues exist for every prime b ≥ b₀ (not for every prime b ≥ 5).
- **Checked by:** one referee, who went through Section 3 before reading the first reader's report: (a), (b), (c) all hold;
  three slips, none affecting the result.
- **Exact counts (new values):** b = 5, 17 to k = 8, 19 to k = 9, 23 to k = 7, and the prime powers 8, 9, 16, 25, 27; every
  value overlapping `AGENDA/probe_out_tree.txt` agrees. Tail-nice residues exist at b = 5, 7, 11, 13, 17, 19; at 25 = 5² the
  error O(b^(−1/2)) is attained.
- **Open:** an explicit b₀ (ln b₀ in the thousands); tail-nice residues for every prime 23 ≤ b < b₀; Lean.

## Z3.3 The companion of the outside proof of conjecture 3: more than 0.949b distinct digits at e^(−0.85b)·|A_b|, and a Poisson law for the middle on a conditioned family (outside work, read once here) ({DAY} 03:43 UTC; `Z3/READING-EXTENSIONS.md`, `Z3/b2/`)

- **Claims (Theorem A):** for all sufficiently large prime powers b with b mod 5 ≠ 1 and b mod 4 ≠ 3, at least e^(−0.85b)·|A_b|
  roots satisfy both clauses of conjecture 3 and have D(n) > 0.949b; at least e^(−0.867b)·|A_b| have D(n) > 0.950b;
  existence only, threshold not given. **(Theorem B):** on an event ℰ ⊆ X ∩ Y of probability (1 + o(1))·b!·L^L/(L!·b^b), the
  occupancy profile of the middle within the unused set D is asymptotically Poisson(1), so D(n)/b → 1 − 1/(5e) on ℰ; no rate.
- **Checked by:** one reader: both theorems hold given the main paper (Theorem A's new estimate, Appendix A, read line by line;
  the constants recomputed in `Z3/b2/`); the main paper's sections it builds on were read, not refereed; the weakest step is
  named in the report.
- **Against our record:** for admissible prime powers it supersedes C6E.2's 0.7793 and exceeds C6B.1's explicit 9/10 (which
  stays the largest explicit constant); no contradiction found. Not in Lean. Credit: {CR}.

## Z3.2 The written proof of conjecture 3 for every admissible prime power at the full model rate (outside work, read once here) ({DAY} 03:45 UTC; `Z3/READING-PAPER.md`, `Z3/b1/`)

- **Claim:** for every admissible prime power b (b mod 5 ≠ 1, b mod 4 ≠ 3) beyond a threshold, at least (1 − o(1))·b!·L^L/(L!·b^b)·|A_b|
  roots satisfy conjecture 3's two clauses, in any residue class mod b − 1; on the way, a two-sided asymptotic count of roots
  whose whole exterior is distinct (§8 (1)). Credit: {CR}.
- **Method:** precision bought by power savings in N = b^L; the exterior counted by recursion over scales with a random-sign
  trick and norm-free comparison lemmas; the middle given the actual unused set D written as a convex combination of centered
  products, dense terms by Gowers norms lifted through carries, sparse terms by one rational projection.
- **Checked by:** one reader. Read line by line: §§1, 3, 9, 16, 17 and the prime-power lemmas of §§4, 7, 9.1 (several checked
  exhaustively at small prime powers in `Z3/b1/`); read once: §§2, 4–8, 10–15. No gap found; one harmless slip (L = ⌈b/5⌉ =
  ⌊(b + 3)/5⌋ is false for b ≡ 1 (mod 5), which is inadmissible).
- **What transfers (the reader's verdicts):** the tail law (P2, refereed in Z3.4) and both ends (P3); #nice ≤ |A_b|·e^(−(0.478+o(1))b)
  for large admissible prime powers; nothing for conjectures 1, 2 and 4, nothing for a construction, nothing for the search
  at bases 60 to 100; for existence of a nice number nothing is given, and the missing piece is named (P13).

## Z3.1 Conjecture 3 proved in Lean elsewhere for b = 2ᵏ: the Lean audit (outside work, audited here) ({DAY} 03:37–03:53 UTC; eventeo, awake 03:35–03:55 UTC; `Z3/AUDIT-LEAN.md`, `Z3/audit-lean/`)

- **Claim:** `Niceness.C3.Cost.Mid.conjectureThree : Niceness.conj3` ({CR}): for b = 2ᵏ, k ≥ 3, 4 ∤ k, beyond a threshold, at
  least e^(−0.85b)·|A_b| roots have distinct exterior letters and no middle cube digit among them.
- **Audit verdict:** ACCEPTED. It compiles from the unmodified sources with Lean 4.36.0 and Mathlib `fc4f59e5` (43 modules,
  57,034 lines, 03:37–03:50 UTC); axioms exactly [propext, Classical.choice, Quot.sound]; the statement is identical to Dan's
  pinned text (also at his current head `e0974924`); re-checked by a second kernel (nanoda, 28,909 declarations, no error).
- **Reservations:** machine-checked only (no person has read the 57,000 lines); the threshold is b = 2^s with s beyond about
  10^15; nothing beyond b = 2ᵏ, 4 ∤ k is in Lean; A_b ≠ ∅ is not itself in Lean.
- **Checked by:** one auditor with its own build script and statement comparison.

"""
rep(E, HDR, HDR + Z, log=False)

# ---- publish.py
PP = "PUBLIC/publish.py"
rep(PP, '    ("MB", "MB"),', '    ("MB", "MB"),\n'
        '    ("Z3/AUDIT-LEAN.md", "Z3/AUDIT-LEAN.md"), ("Z3/audit-lean", "Z3/audit-lean"), ("Z3/READING-PAPER.md", "Z3/READING-PAPER.md"),\n'
        '    ("Z3/b1", "Z3/b1"), ("Z3/READING-EXTENSIONS.md", "Z3/READING-EXTENSIONS.md"), ("Z3/b2", "Z3/b2"),\n'
        '    ("Z3/REFEREE-P2.md", "Z3/REFEREE-P2.md"), ("Z3/c", "Z3/c"),   # the outside proof of conjecture 3: audit, readings, referee (not BRIEF.md)', log=False)
rep(PP, '                    "MB/PROOF-checked-2026-12-22.md",', '                    "MB/PROOF-checked-2026-12-22.md",\n                    "Z3/c/tk",   # a compiled binary', log=False)
rep(PP, '"AG.2", "W.1", "W.2", "W.3", "MB.1",', '"AG.2", "W.1", "W.2", "W.3", "MB.1", "Z3.1", "Z3.2", "Z3.3", "Z3.4",', log=False)

# ---- mechanical edits in the Z3 reports
for p, o, n in [("Z3/READING-PAPER.md", "agent Z-B1 of `Z3/BRIEF.md`", "agent Z-B1 of the round's brief"),
                ("Z3/READING-PAPER.md", "`../2026-11-external/zeolite-nice3-1223/`", "a local clone of `github.com/zeolite311/Nice3-proof`"),
                ("Z3/READING-EXTENSIONS.md", "agent Z-B2 of `Z3/BRIEF.md`", "agent Z-B2 of the round's brief"),
                ("Z3/READING-EXTENSIONS.md", "`2026-11-external/zeolite-nice3-1223/`", "a local clone of `github.com/zeolite311/Nice3-proof`"),
                ("Z3/READING-EXTENSIONS.md", "the user's answers of 2026-12-21", "the maintainer's answers of 2026-12-21"),
                ("Z3/REFEREE-P2.md", "referee Z-C of `Z3/BRIEF.md`", "referee Z-C of the round's brief"),
                ("Z3/REFEREE-P2.md", "`../2026-11-external/zeolite-nice3-1223/`", "a local clone of `github.com/zeolite311/Nice3-proof`")]:
    t = get(p)
    if t.count(o) != 1: print("MECH miss", p, o, t.count(o)); continue
    rep(p, o, n)

# ---- WATCH
W = "L7/WATCH.md"
rep(W, "`L7/watch_heads.sh` compares the heads of three public repositories", "`L7/watch_heads.sh` compares the heads of four public repositories", log=False)
t = get(W); a = t.index("| `danstoyell/nice_numbers_research` |"); b_ = t.index("\n", a) + 1
files[W] = t[:b_] + ("| `zeolite311/Nice3-proof` | `389b0ab` (2026-12-23; the outside proof of conjecture 3, audited in `Z3/`) | the README "
                     "and the diff of `paper/` and `stronger-results/` | anything on existence of nice numbers, on conjectures 1, 2, 4, "
                     "or a Lean formalisation of the prime-power or companion results |\n") + t[b_:]
WT = "L7/watch_heads.txt"
files[WT] = get(WT).rstrip("\n") + "\nzeolite311/Nice3-proof 389b0abfb62ea62ce336d49cca235f1f6ec87302 2026-12-23\n"

# ---- LEDGER, JOURNAL
Lg = "LEDGER.md"
t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + f" **{DAY} {ST} UTC: conjecture 3 proved in Lean elsewhere ({CR}), audited here (Z3.1, accepted); the written prime-power proof and its companion read once (Z3.2, Z3.3); the tail law P2 refereed (Z3.4); P13, P14 posed; open now: 1, 2, 4.** |"; hit += 1
assert hit == 1
files[Lg] = "\n".join(lines)
J = "JOURNAL.md"
t = get(J); i = t.index("\n## ") + 1; j = t.index("\n## ", i + 5)
files[J] = t[:i] + (f"## {DAY}, {ST} UTC: conjecture 3 proved in Lean elsewhere, audited here\n\n- **Recorder, {DAY} {ST} UTC:** conjecture 3 is proved in Lean elsewhere ({CR}); our audit accepted it "
    "(Z3.1); the written prime-power proof and its companion were read once (Z3.2, Z3.3) and the tail law P2 was refereed (Z3.4); P13 "
    "and P14 posed; status documents brought to the current state (open: 1, 2, 4). Subagent tokens: Z-A 190 k in its second leg, "
    "Z-B1 303 k, Z-B2 245 k, Z-C 143 k; eventeo awake 03:35–03:55 UTC, released.\n\n") + t[i:]
for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r88_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG))
