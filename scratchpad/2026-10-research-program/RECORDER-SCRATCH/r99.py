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
TB7 = f"""## TB.7 Conjecture T for b = 2q: the even levels 6 and 8 (ours; written proof plus exact LP-duality certificates; refereed once, the certificates independently re-computed; repairs applied; not in Lean) ({DAY} 18:45–18:56, referee 19:09, repairs 19:10 UTC; `W2/P1T-EVEN.md`, `W2/p1t-even/`, `W2/REFEREE-P1T-EVEN.md`, `W2/p1t-even-ref/`)

- **Theorem G:** for b = 2q, q prime: level 6, T₇(2q) ≤ (2q − 12)·T₆(2q) for every prime q ≥ 293; level 8, T₉(2q) ≤ (2q − 16)·T₈(2q)
  for every prime q ≥ 521. With TB.4, TB.5 and TB.6 (Theorem F as repaired): T_k(2q) ≤ T₁(2q)·∏_(1≤i<k)(2q − 2i) for every k ≤ 9 and
  every prime q ≥ 521.
- **Method:** Lemmas 1 to 3 (the pairing at two depths and the grandparent flip) reduce each even level to bounds on families; the
  four-cap linear programs, certified by weak duality with a dual basis affine in q, remove every residue class except 3s ≡ −1. That
  class's negative bound is paid by the surplus of the plain residues through the count lemma (Lemma 4), with payment thresholds
  113 (i = 6) and 204 (i = 8).
- **The referee's check:** the setup re-derived, the count lemma and the payment read line by line; his own exact code
  (`evenref.py`) reproduces every threshold, all 168 + 352 pair polynomials and the payment thresholds 113 and 204, with the affine
  dual checked as inequalities in q; his own count T₇(38) = 6,787,529,486 equals the author's. The counts at small q (q = 7 to 19)
  are tests of the lemmas, NOT of the theorem, which starts at q = 293. His caveat (his §6): "My re-implementation follows the same
  mathematical route: the same LPs, and a dual taken at the same large q₀. It checks the arithmetic and the certificates, not
  alternative formulations. The two codes share the definitions of Lb (L5 Step 2) and E (L3 Step 3); an error in those definitions
  would be common to both."
- **OPEN:** level 5 at the primes 41 ≤ q ≤ 139 (a count for q = 41 to 67 is running on one program; nothing of it is recorded);
  levels 6 and 8 below their thresholds; every even level ≥ 10 (a judgement that the structure continues); every level ≥ 5 for
  b = 2q²; every level of every other composite base that is not a prime power. Conjecture T stays open in general.
- **Not checked by the referee:** the step from nice numbers to the tree; i ≥ 10; the gap batch; the code of `fam6.c` and
  `classcheck.py` beyond comparing outputs; whether a sharper member bound would lower the special threshold.

"""
EX15 = f"""## EX.15 The open comparison behind H1, narrowed: H1 follows from (Δ-H1_K), whose flatness-free core is (CT^B_K); proved obstructions (ours; written; refereed once with independent recomputation, repairs applied; the referee's label EX.Q11) ({DAY} 18:21–18:51, referee 18:59, repairs 19:00 UTC; `EX/Q-CT.md`, `EX/q11/`, `EX/REFEREE-Q11.md`, `EX/q11-ref/`)

- **(CT_K) is NOT proved. Nothing unconditional about existence follows.**
- **Lemma P** (proved, under Lemma R's hypotheses L ≥ 8·10⁴, 8 ≤ D ≤ L/10⁴): the precision e^(−4Kb)/(1024b⁴) suffices for (CT_K); only
  J = I_b is used. **Lemma U** (proved): H1 follows from its unimodular case, at the cost of constants. **Lemma D′** (proved): Theorem D
  and Lemma I hold for partial translates that resample one block of base digits (𝓓♮: only the window digits; 𝓓^B: h base digits at a
  block). **Proposition S′** (proved): (CT^B_K)(h_b) ⇒ (Δ-H1_K) ⇒ H1 (for every K″ ∈ (2.53, K), with H2 and H3), h_b = ⌈50Kb/(c* ln ln b)⌉
  = o(b).
- **(Δ-H1_K)** (the repaired report's §8, quoted): "K > 2.53 fixed (e.g. K = 2.54). There is b₀ such that for every prime power
  b ≥ b₀ with b mod 5 ≠ 1 and b mod 4 ≠ 3, with L = ⌈b/5⌉, D = ⌈(4K+1)b/ln b⌉, μ = L − D − 3, ℓ₃ = 2L + 4D, ℓ₂ = L + 4D,
  M₃ = b^(ℓ₃−μ), M₂ = b^(ℓ₂−μ); R = S₀ = b^D, w_r = 1 − r/R, w_s = 1 − |s|/S₀, Ω = Σ_(1≤r<R, 1≤|s|<S₀) w_r w_s; J = I_b, N₀ = |J|,
  J(r,s) = J ∩ (J − r) ∩ (J − sb^μ) ∩ (J − r − sb^μ); h_b = ⌈50Kb/(c* ln ln b)⌉ with c* = 5·10⁻¹⁸; the following holds for every block B
  of h_b consecutive integers with B ⊂ [1.01L, 1.995L), and for all functions φ_j : [b] → ℂ (μ ≤ j < ℓ₃) and ψ_j : [b] → ℂ (μ ≤ j < ℓ₂)
  with |φ_j(d)| = |ψ_j(d)| = 1 for all d and ∏_(j∈B) sup_(β∈ℝ)|b⁻¹Σ_(d<b) φ_j(d)e(βd)| ≤ e^(−5Kb). With 𝔉(x) = ∏_(0≤i<ℓ₃−μ) φ_(μ+i)(d_i(x))
  and 𝔊(y) = ∏_(0≤i<ℓ₂−μ) ψ_(μ+i)(d_i(y)), |Ω⁻¹ Σ_(1≤r<R, 1≤|s|<S₀) w_r w_s N₀⁻¹ Σ_(n∈J(r,s)) ∏_(c=1..4) 𝔊^(c)(⌊(n+h_c)²/b^μ⌋ mod M₂)
  𝔉^(c)(⌊(n+h_c)³/b^μ⌋ mod M₃)| ≤ e^(−4Kb)/(512 b⁴), where h = (0, r, sb^μ, r + sb^μ), and 𝔉^(c) = 𝔉 for c ∈ {{1, 4}}, 𝔉̄ for c ∈ {{2, 3}}
  (likewise 𝔊)." (Δ-H1_K) is sufficient for H1; that it follows from H1 is not shown; "narrowest in this chain" is a judgement.
- **Route (a):** 𝓑 − 𝓓 splits exactly into a base-point part and a carry part from one bit (Lemma C1); what the measure of the carry
  event gives (Lemma C2: only 2b^(−m₀)); the carry part is not needed. **Route (b)** (hybrids) stops at a single-digit decorrelation
  stronger than (CT^B_K); **route (c)** (the transfer operator) is a restatement; their stopping points are labelled judgements.
- **Obstructions (proved):** N1, N2: (CT) fails for window functions that are not digit products (N2 with random signs and a small
  Fourier sup, with its bounds); N3: for block products with one block of L consecutive window positions (a variant, not (CT_K)
  itself); N4: for an arbitrary unimodular weight in place of the square digits; N5: (CT) with four independent corner functions
  implies an f_J-weighted single-copy bound on intervals of the O1/O2 type of `Q-CUBES.md`. "(SB_dig) ⇒ (CT⁴_K)". That a proof must
  use that the four corners carry the same function, or prove such a single-copy bound, is a JUDGEMENT.
- **Computations:** the author's `dext.c` (Lemma D′ exact at b = 3, 5, 7, L ≤ 7); the referee's brute-force recomputation of both
  partial translates (20 cases, worst ratio 0.0715).
- **Not checked by the referee:** route (b)'s digit-sum paragraph, §4.3, the [J] parts, the author's programs, whether the f_J
  weight can be removed.

"""
t = get(E); a = t.index("## TB.6 ")
files[E] = t[:a] + TB7 + EX15 + t[a:]
LOG.append({"file": E, "line": t[:a].count("\n")+1, "old": "(none)", "new": "TB.7, EX.15 added above TB.6 (text in the file)", "times": 1, "mech": False})

# ---------- OPEN ----------
O = "PUBLIC/OPEN.md"
t = get(O); a = t.index("*Odd levels (TB.6; the\n  referee's sentences):*"); b_ = t.index("Conjecture T is verified by exact counts at i = 1, 2, 3 for\n  every b ≤ 200", a); old = t[a:b_]
new = ("*Odd and even levels for 2q (TB.6, TB.7; written,\n"
       "  refereed once, not in Lean):* Conjecture T is proved at every odd level 3 ≤ i ≤ 17 for all primes q ≥ 12i² − 10i + 1 (a written\n"
       "  proof plus a finite exact computation for each i, with a referee's repair that removes the author's congruence condition) and,\n"
       "  in the second referee's words, \"at the even levels 6 and 8 for every prime q ≥ 293 and q ≥ 521 respectively (written proof plus\n"
       "  exact LP-duality certificates; refereed once, the certificates independently re-computed), so with the earlier levels\n"
       "  T_k(2q) ≤ T₁(2q)·∏_{1≤i<k}(2q − 2i) holds for every k ≤ 9 and every prime q ≥ 521.\" Level 5 also holds for 7 ≤ q ≤ 37 (exact\n"
       "  counts) and, by a sharper referee bound that has not itself been refereed, for every prime q ≥ 149. *Open:* \"Level 5 remains\n"
       "  open at the primes 41 ≤ q ≤ 139 (a count is running); levels 6 and 8 below their thresholds, every even level ≥ 10, every level\n"
       "  ≥ 5 for b = 2q², and every level of every other composite base that is not a prime power remain open.\" ")
LOG.append({"file": O, "line": t[:a].count("\n")+1, "old": old, "new": new, "times": 1, "mech": False})
files[O] = t[:a] + new + t[b_:]
rep(O, "  - *The two-sided question for cubes (EX.14), the referee's sentences:*",
       "  - *Narrowest open statement (EX.15, written, refereed once), the referee's sentences:* \"H1 follows, through two van der Corput\n"
       "    steps and a block version of the common-translate bound, from a statement (Δ-H1) about the twice-differenced average over n in\n"
       "    I_b alone, for unimodular digit functions on the cube window [L − O(b/log b), 2L + O(b/log b)) with one flat block of o(b)\n"
       "    positions, at precision e^(−4Kb)/(512 b⁴); its flatness-free core is that resampling o(b) consecutive digits of the base point\n"
       "    does not change that average. Proved obstructions: the comparison fails for window functions that are not digit products, for\n"
       "    indicators of a block of L consecutive digits, and for an arbitrary bounded weight in place of the square digits; its version\n"
       "    with four independent corner functions, which is what the moment method gives, already implies a weighted single-copy bound\n"
       "    along cubes of the kind still open in `Q-CUBES.md` (O1/O2).\" (Δ-H1) is sufficient for H1; that it follows from H1 is not\n"
       "    shown. Nothing unconditional about existence follows.\n"
       "  - *The two-sided question for cubes (EX.14), the referee's sentences:*")
t = get(O); t2, n = re.subn(r"Updated 2026-12-2[123] \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t); assert n == 1; files[O] = t2

# ---------- README ----------
RD = "PUBLIC/README.md"
rep(RD, "for b = 2q it is also proved at every odd level i ≤ 17 once q ≥ 12i² − 10i + 1, level 5 has a gap at 41 ≤ q ≤ 139, and the even levels ≥ 6 are open (TB.6).",
        "for b = 2q it is also proved at every odd level i ≤ 17 once q ≥ 12i² − 10i + 1 and at the even levels 6 and 8 once q ≥ 293 and q ≥ 521, so T_k(2q) ≤ T₁(2q)·∏_{1≤i<k}(2q − 2i) for every k ≤ 9 and every prime q ≥ 521; level 5 has a gap at 41 ≤ q ≤ 139, and the even levels ≥ 10 are open (TB.6, TB.7; each refereed once).")

# ---------- DEAD-ENDS ----------
D = "PUBLIC/DEAD-ENDS.md"
DP = ("- [P/J] **Attacks on the comparison (CT_K) behind H1 (EX.15; nearest earlier items: EX.14 and the moment route of\n"
      "  `EX/Q-CUBES-TWOSIDED.md`).** Every route stops at (CT_K) or something stronger: (a) the carry route at (CT♮_K), which is (CT_K)\n"
      "  without its carry part (a measure bound on carries gives only 2b^(−m₀)); (b) hybrids at a single-digit decorrelation stronger\n"
      "  than (CT^B_K); (c) the transfer operator at a restatement of (CT♮_K). Route (d) shows that a proof must use, in the report's\n"
      "  judgement, the identity of the four corner functions, which no tool in our record uses (N5 proves only that an\n"
      "  independent-corner proof yields an f_J-weighted single-copy bound), and more about the square weight than |w| ≤ 1 (N4), and it\n"
      "  must use the per-digit factorisation (blocks shorter than L, N3) (`EX/Q-CT.md` §6.6).\n\n")
rep(D, "## 4. Conjecture 10: routes left behind on the way to the proof", DP + "## 4. Conjecture 10: routes left behind on the way to the proof", log=False)
LOG.append({"file": D, "line": 0, "old": "(end of §3b)", "new": "EX.15 paragraph added", "times": 1, "mech": False})

# ---------- publish.py ----------
PP = "PUBLIC/publish.py"
rep(PP, '"EX/BRIEF-3.md", "EX/Q-CT.md", "EX/q11", "EX/Q-CT-ADVERSARY.md", "EX/q12",',
        '"EX/BRIEF-3.md", "EX/Q-CT-ADVERSARY.md", "EX/q12", "EX/Q-CORNERS.md", "EX/q13",', log=False)
rep(PP, '                    "W2/P1T-EVEN.md", "W2/p1t-even",   # running',
        '                    "W2/p1t-even/RUNNING", "W2/p1t-even/run_gap", "W2/p1t-even/gap", "W2/p1t-even/estimate", "W2/p1t-even/tree5",   # the running level-5 gap batch', log=False)
rep(PP, '    ("EX/REFEREE-P16-SECOND.md", "EX/REFEREE-P16-SECOND.md"),',
    '    ("EX/Q-CT.md", "EX/Q-CT.md"), ("EX/REFEREE-Q11.md", "EX/REFEREE-Q11.md"), ("EX/q11", "EX/q11"), ("EX/q11-ref", "EX/q11-ref"),\n'
    '    ("W2/P1T-EVEN.md", "W2/P1T-EVEN.md"), ("W2/REFEREE-P1T-EVEN.md", "W2/REFEREE-P1T-EVEN.md"), ("W2/p1t-even", "W2/p1t-even"), ("W2/p1t-even-ref", "W2/p1t-even-ref"),\n'
    '    ("EX/REFEREE-P16-SECOND.md", "EX/REFEREE-P16-SECOND.md"),', log=False)
rep(PP, '"C1.5", "BX.8", "EX.14", "TB.6",', '"C1.5", "BX.8", "EX.14", "TB.6", "EX.15", "TB.7",', log=False)

# ---------- LEDGER, JOURNAL ----------
Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: EX.15 ((CT_K) not proved; H1 ⇐ (Δ-H1_K) ⇐ (CT^B_K); obstructions N1–N5), TB.7 (Conjecture T for 2q at "
            "levels 6 and 8; product bound for k ≤ 9, q ≥ 521) recorded; P1, P13 updated; no status changes. Subagent tokens: not given to the recorder.** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J); i = t.index("## 2026-12-23"); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 99):** rounds 97 and 98 published and synced (18:32/18:33 and 18:49/18:50 UTC). The Lean "
    "line: round 6, the row checker's soundness built except one bridge lemma (B's bridge from the table facts to the tail lemma), the kernel run of "
    "the 199 rows under way for the pieces proved sound, nothing audited; rounds 7 and 8 in progress. No hypothesis discharged; the package remains "
    "a Lean check of the assembly from 20 hypotheses, not a Lean proof of conjecture 12; nothing of rounds 6 to 8 is published. The level-5 gap batch "
    "for q = 41 to 67 runs on eventeo; a second prover on (CT^B_K) (Q13) started at 19:02 UTC; no outcomes. Recorded: EX.15, TB.7.\n\n") + t[j+1:]

# mechanical
B = "brief 2 of line EX (not published)"
fs = ["EX/Q-CT.md","EX/REFEREE-Q11.md","W2/P1T-EVEN.md","W2/REFEREE-P1T-EVEN.md"]
pairs = [("P = `/home/claude/projects/nice/scratchpad/2026-10-research-program`","P = this program's directory"),("`PUBLIC/OPEN.md`","`OPEN.md`"),("`PUBLIC/DEAD-ENDS.md`","`DEAD-ENDS.md`"),("`PUBLIC/README.md`","`README.md`"),
         ("`TOOLS/IVORY-RULES.md`","the machine rules (not published)"),("`EX/BRIEF-2.md`",B),("`EX/BRIEF-3.md`","brief 3 of line EX (not published)"),("`W2/BRIEF.md`","the wave-2 brief (not published)"),
         ("justin@mayalaran","<M4>"),("-u justin","-u <M4 user>"),("for justin","for the M4 user")]
for f in fs:
    for o, n in pairs:
        c = get(f).count(o)
        if c: rep(f, o, n, n=c, mech=True)

for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r99_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG))
