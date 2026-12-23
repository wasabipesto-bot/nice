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
BX9 = f"""## BX.9 No further congruence for every admissible base from 810 to 3,201: certificates for all root classes, verified by an independent program (ours; computation alone for 810 to 1,321; the proved template part (Proposition 5(a′), refereed) plus a computed check for 1,322 to 3,201; the certificates checked by the referee's own verifier; not in Lean) ({DAY} runs 18:14–18:36 UTC, verification 21:05–21:52 UTC; the report `W2/P6-TEMPLATES.md` §7b; the referee `W2/REFEREE-P6B-AB.md`, section "Part A: verification" (not published: the file also holds a section on Part B, whose runs are not finished; the section is quoted here); certificates `W2/p6b/cert_810_3201_a.txt` (1,179,376 bytes, sha256 48bf805cb67667b8d3bda8827f4c67dac2a250478e7c020c83630e7461263d12) and `cert_810_3201_b.txt` (6,285,512 bytes, over the 5 MB limit of the public copy and not published, sha256 50f4726b77c223ababc9b12bdd1c59457c133791abd13efc2b536791bdba4f20), their `.summary` files, the program `W2/p6b/parta.py`; the referee's verifier `W2/p6b-ref/ab/verify_a.py` with `common.py`, logs `W2/p6b-ref/ab/verA_a.log`, `verA_b.log`)

- **The referee's verdict:** "Every root class of every admissible base 810 ≤ b ≤ 3,201 is certified, and P6(b, C) holds there":
  1,435 bases and 9,452 classes, counted by the referee's own enumeration (the r ∈ [0, m) with r²(r + 1) ≡ b(b − 1)/2 (mod m), by
  brute force; the totals agree with his earlier independent count of the admissible bases and with `count_classes.txt`); every
  class verified by his own program, 0 failures, 0 missing, 0 extra, 0 duplicates.
- **810 ≤ b ≤ 1,321** (307 bases, 1,863 classes; `verA_a.log`): a computation only. Every τ check was rebuilt and passed (τ rebuilt
  1,863): for each t ∈ {{4, 6, 7, 9, …, m}}, two members in C, with the stored or default H, whose difference has Σ = 0, Σd·v = 0,
  ψ = 0, top label t and coefficient 1 (by the argument of the referee's §2 this gives T* ⊆ Λ_C); Φ(Λ_C) = M by the Φ check; so
  P6(b, C) "by computation alone, given §2's proof that the checks suffice". Wall time 1,443 s.
- **1,322 ≤ b ≤ 3,201** (1,128 bases, 7,589 classes; K ≥ 264; `verA_b.log`): T* ⊆ Λ_C for every root class by Proposition 5(a′)
  (proved, refereed); Φ(Λ_C) = M verified by computation (the stored members lie in I_b and in C, and the Φ-images of their
  differences have Hermite index 3); so Λ_C = Λ_triv by Implication*, i.e. P6(b, C). τ rebuilt 0 (every line is `tau=proved`,
  7,589 by count). Wall time 2,289 s.
- **The author's counts** (`W2/P6-TEMPLATES.md` §7b, the `.summary` files): 307 bases, 1,863 classes, 1,863 certified (all
  `tau=checked`, 690 of them with an alternative H) and 1,128 bases, 7,589 classes, 7,589 certified (all `tau=proved`); 0 not
  certified.
- **Independent and shared:** the two programs share no routine. The referee's own: the digit expansion (self-tested against plain
  division), I_b by bisection on the digit count, membership and class checks, histograms, the Φ map and the Hermite index in Z⁵,
  the τ rebuild and test, the class enumeration. Shared by necessity: the certificate format and the member rule A·b^K + Y; the
  τ-pair layout (the eight small pairs as data from `parta.py`, the families and the default H values from §7b's text); the
  alternative H values, read from the certificate lines; the definitions of class, admissible and ψ/Φ from the record.
- **The files:** the referee verified the copies on the machine that ran them; the copies here have the same sizes and the sha256
  above. He did not hash the copies on that machine.
- **Not checked by the referee:** for b ≥ 1,322 the τ part per class (it rests on Proposition 5(a′); the direct check at 1,322,
  1,324, 1,325, 1,328 and 2,334 supports it); the author's run logs and seeds; the hash of the copies on the machine that ran them.
- **State of item P6 after this** (the referee's list): P6 fails for every admissible b < 12 with A_b ≠ ∅ (classes too small);
  12 ≤ b ≤ 100 verified (BX.6); **101 ≤ b ≤ 809 (425 bases, 2,145 classes) OPEN: Part B is still running and is not collected;
  nothing of it is recorded**; 810 ≤ b ≤ 3,201 here; 3,202 ≤ b ≤ 7,021 by the certificates of BX.8; b ≥ 7,022 by Theorem P6*
  (BX.7; written proof, refereed once, not in Lean). "So once Part B is verified, P6 holds for every admissible b ≥ 12 and every
  root class."

"""
SL2 = f"""## SL.2 Single labels: the two-sided bound up to about (ln b)² labels prescribed once, and the upper bound for |J| ≤ b^(1/3−δ) reduced to one averaged open statement (ours; written; refereed once with independent recomputation, repairs 1 to 5 applied; not in Lean; problem P4) ({DAY} 22:24–22:34, referee 22:40, repairs 22:41 UTC; `W2/P4T-TOP-BAND.md`, `W2/p4t/` (protocol `W2/p4t/PROTOCOL.md`, fixed 22:08 UTC before any run), `W2/REFEREE-P4T.md`, `W2/p4t-ref/`)

- **Conditional on line E's E1, M1 and Lemma 1.2, each checked once** (and on the lemmas of SL.1's report, refereed). Setting as in
  SL.1: n uniform on I_b, all b digits of n² and n³, E = E(J, m), the model P_b(m).
- **Theorem U2 and its corollary** (proved as stated; b₃ is not computed, existence only): for ε ∈ (0, 1/8] and
  c₀ < 1/(2 ln 2·ln 3) = 0.6566…, there is b₃(ε, c₀) such that for every b ≥ b₃ with b mod 5 ≠ 1 and every J with
  q = |J| ≤ c₀(ln b)², every label prescribed once (m ≡ 1): 1 − 2ε ≤ #E(J, m)/(#I_b·P_b(m)) ≤ 1 + 3ε. No top-band hypothesis is used:
  the top bands are handled by a chain over a ladder of top blocks and **Lemma JT** (joint hits of top digits at separated scales;
  proved as stated). Lemmas T′, TOP′ and BAND are proved as stated (BAND is used by no theorem).
- **Where the range comes from** (the referee): the tripling ladder has R = log₃ b − O(log ln b) steps; the last term costs
  2^q·3^(−R²/2), so the comparison (R(R − 1)/2)ln 3 against q ln 2 gives exactly c₀ < 1/(2 ln 2·ln 3) (ln 2 from the 2^q sub-vectors,
  ln 3 from the tripling ladder); b mod 5 ≠ 1 only makes I_b non-empty; "prescribed once" is used. U2 contains U1 (a) of SL.1 for
  large b.
- **Figures [computed]:** the largest q on a grid for which the explicit bounds give the ratio in [1 − 2ε, 1 + 3ε] (ε = 1/8, prime b):
  1,436 at b = 2^100, 8,318 at 2^200, 39,634 at 2^400, 279,029 at 2^1000, reproduced exactly by the referee's own program. The
  "7.9" at 2^100 is ε·log₃ b, the asymptotic range of U1 (a), not an explicit evaluation of Theorem U there (which gives a q of the
  same order).
- **Theorem S** (proved as stated): the averaged top-band statement (TBA) gives the upper bound #E ≤ (1 + 7b^(−δ/2))·#I_b·P_b(m) for
  m ≡ 1, q ≤ b^(1/3−δ), b ≥ b_S(δ), b mod 5 ≠ 1. **Proposition 5.2** (proved as stated, C_A = 2C): the fibre statement (TB*) implies
  (TBA). In the repaired wording: "(TB*) suffices for m ≡ 1 (Proposition 5.2 and Theorem S); (TB*) strengthens the report's (TB) in
  three ways (§5.3); **whether the report's (TB) itself suffices is not shown.**" For multiplicities ≥ 2 a second open input
  remains, the edge moment bound (BM). (TBA) and (TB*) are well posed and OPEN.
- **Tests [computed]:** the protocol fixed before the programs and runs; run A exhaustive at 12 bases 17 ≤ b ≤ 30 (the referee
  recounted b = 23: all 46 per-position counts match); run B with 3·10⁸ samples at b = 102, 128, 199, 200, with the two declared
  deviations from the protocol (3·10⁸ samples; model controls at 10⁸). By the rules fixed before the runs the verdict is **"no
  evidence either way"**: no refutation criterion is met anywhere, and the support rule fails. No support is claimed.
- **Judgements (labelled so):** §5.3 item 1's "does not visibly imply" and Remark 6.1's construction (sketches).
- **Not checked by the referee:** b₃, b_S beyond the grid evaluation; the composite-base absorption; §5.3 item 3; §6 (a); the C10.1
  comparison; Lemma BAND's use in §1; run B's sampled data, the block-level analysis and `analyze.py`; `jt_check.py`; line E itself.
- **Conjectures 1, 2 and 4: nothing moves** (the theorems control events of probability e^(−O(|J|)); the three conjectures concern all
  b labels at probability e^(−Θ(b))). Nothing is claimed about the existence of nice numbers.

"""
t = get(E); a = t.index("## SL.1 ")
files[E] = t[:a] + BX9 + SL2 + t[a:]
LOG.append({"file": E, "line": t[:a].count("\n")+1, "old": "(none)", "new": "BX.9, SL.2 added above SL.1 (text in the file)", "times": 1, "mech": False})

# ---------- OPEN ----------
O = "PUBLIC/OPEN.md"
t = get(O); a = t.index("- **(P4) Single labels"); b_ = t.index("\n- **(P5)", a); old = t[a:b_]
newP4 = ("- **(P4) Single labels: lower bound for up to b^(1/3−δ) labels, two-sided for about (ln b)² labels prescribed once.** For a set J\n"
         "  of labels and prescribed multiplicities, the number of roots in which each label of J occurs as prescribed, against the\n"
         "  multinomial model. *State (SL.1, SL.2), in the referees' sentences:* \"over all b digits of n², n³ on I_b,\n"
         "  #E(J, m) ≥ (1 − 7b^(−δ/2))·#I_b·P_b(m) for every J, m with M ≤ b^(1/3−δ), b ≥ b₁(δ), b ≢ 1 mod 5\" (SL.1); \"when each of q labels\n"
         "  is prescribed exactly once, the number of roots is (1 + O(ε)) times the model value for q ≤ c₀(ln b)² with any c₀ < 0.656 and b\n"
         "  large, and the averaged top-band statement (TBA), which follows from a fibre statement (TB*), would extend this to q ≤ b^(1/3−δ)\"\n"
         "  (SL.2); for bounded multiplicities ≥ 2 the ratio lies in [1 − 2ε, 1 + 5ε] for M ≤ ε·log₃ b (SL.1). Written proofs, conditional on\n"
         "  line E's E1, M1 (and, for SL.2, Lemma 1.2), each checked once. *Open:* \"(TBA) for c₀(ln b)² ≤ q ≤ b^(1/3−δ), and for\n"
         "  multiplicities ≥ 2 also the edge moment bound (BM); the tests at b ≤ 200 give no evidence either way.\" (TBA), as stated in\n"
         "  `W2/P4T-TOP-BAND.md` §7: there are an absolute C_A and, for each δ ∈ (0, 1/3), a b_A(δ), such that for every b ≥ b_A(δ) with\n"
         "  b mod 5 ≠ 1, every label set J with c₀(ln b)² ≤ |J| ≤ b^(1/3−δ) (c₀ < 0.6566 fixed), every position p of the band Θ₁ (top-distance\n"
         "  between κ + 4 and 4κ + 3D_T + 22, κ ≈ 655|J|) and every w ∈ J: #{n ∈ I_b : digit_p(n) = w and every label of J occurs exactly\n"
         "  once among the b digits of n², n³} ≤ C_A·#{n ∈ I_b : digit_p(n) = w}·P_b(1_J) + b^(−3)#I_b·P_b(1_J). The fibre statement (TB*)\n"
         "  implies it; whether the report's own (TB) does is not shown. Nothing moves for conjectures 1, 2, 4. Files:\n"
         "  `W2/P4-SINGLE-LABELS.md`, `W2/P4T-TOP-BAND.md`.")
LOG.append({"file": O, "line": t[:a].count("\n")+1, "old": old, "new": newP4, "times": 1, "mech": False})
files[O] = t[:a] + newP4 + t[b_:]
t = get(O); a = t.index("  *State:* verified by computation for every admissible 12 ≤ b ≤ 100 (BX.6"); b_ = t.index("\n- **(P7)", a); old = t[a:b_]
newP6 = ("  *State:* fails below 12 (the classes are too small); verified by computation for every admissible 12 ≤ b ≤ 100 (BX.6);\n"
         "  *open* for the admissible bases 101 ≤ b ≤ 809 (425 bases, 2,145 classes), a finite computation, which is running (no outcome\n"
         "  recorded); certified for every admissible 810 ≤ b ≤ 3,201 (BX.9; 1,435 bases, 9,452 root classes, verified by a second,\n"
         "  independent program: by computation alone up to 1,321, and from 1,322 with the written, refereed Proposition 5(a′)); certified\n"
         "  for every admissible 3,202 ≤ b ≤ 7,021 (BX.8; 2,292 bases, 17,691 root classes, stored certificates checked by a second,\n"
         "  independent program, with the written proof); proved for every admissible b ≥ 7,022 (BX.7; a written proof by explicit\n"
         "  polynomial templates, refereed once with independent exact recomputation, not in Lean). The referee: \"once Part B is\n"
         "  verified, P6 holds for every admissible b ≥ 12 and every root class.\"")
LOG.append({"file": O, "line": t[:a].count("\n")+1, "old": old, "new": newP6, "times": 1, "mech": False})
files[O] = t[:a] + newP6 + t[b_:]
t = get(O); t2, n = re.subn(r"Updated 2026-12-2[123] \d\d:\d\d UTC\.", f"Updated {DAY} {ST} UTC.", t); assert n == 1; files[O] = t2

# ---------- DEAD-ENDS ----------
D = "PUBLIC/DEAD-ENDS.md"
DP = ("- [P/J] **Upper bounds for single labels beyond about (ln b)² labels (SL.2; nearest earlier item: SL.1's top band).** Three routes\n"
      "  stop (`W2/P4T-TOP-BAND.md` §6). (a) Line E's E1 and M1 need every counted position to be good (t + κ + 2 ≤ e·m); band digits are\n"
      "  genuinely non-uniform on a fibre, so no unconditional E1 with band positions can hold, and only a conditional count could serve.\n"
      "  (c) [P] Any bound in which the event enters only through its probability or a norm (Hölder, second moment, large sieve over the\n"
      "  positions) loses a factor P_b(m)^(−1/r′) = e^(q/r′): useful only for q ≲ ln b. (d) Nothing in the record implies (TB) or (TBA):\n"
      "  line E's E3 conditions only on events measurable in (H, n mod b^s), and E3.3 handles the leading digits by one ladder step.\n"
      "  Route (b), the ladder of top blocks, is carried to Theorem U2 and stops at about (ln b)²/(2 ln 2·ln 3) labels.\n\n")
rep(D, "## 4. Conjecture 10: routes left behind on the way to the proof", DP + "## 4. Conjecture 10: routes left behind on the way to the proof", log=False)
LOG.append({"file": D, "line": 0, "old": "(end of §3b)", "new": "SL.2 paragraph added", "times": 1, "mech": False})

# ---------- publish.py ----------
PP = "PUBLIC/publish.py"
rep(PP, '"W2/p6b/parta", "W2/p6b/partb", "W2/p6b/detmod", "W2/p6b/runA", "W2/p6b/runB", "W2/p6b/RUNNING", "W2/p6b/cert_810", "W2/p6b/cert_101", "W2/p6b/ref_failing", "W2/p6b/nocert", "W2/p6b/estimate_partb",   # P6 gap, parts A and B, running',
        '"W2/p6b/partb", "W2/p6b/detmod", "W2/p6b/runB", "W2/p6b/RUNNING", "W2/p6b/cert_101", "W2/p6b/nocert", "W2/p6b/estimate_partb",   # P6 gap, part B, running (part A lifted with BX.9)', log=False)
rep(PP, '"F12S/audit11-work/", "F12S/audit12-work/", "F12S/audit13-work/",',
        '"F12S/audit11-work/", "F12S/audit12-work/", "F12S/audit13-work/", "F12S/audit14-work/",', log=False)
rep(PP, '    ("EX/Q-CORNERS.md", "EX/Q-CORNERS.md"),',
    '    ("W2/p6b-ref/ab/verA_a.log", "W2/p6b-ref/ab/verA_a.log"), ("W2/p6b-ref/ab/verA_b.log", "W2/p6b-ref/ab/verA_b.log"), ("W2/p6b-ref/ab/verify_a.py", "W2/p6b-ref/ab/verify_a.py"), ("W2/p6b-ref/ab/common.py", "W2/p6b-ref/ab/common.py"),   # BX.9: the Part A verifier and logs by name (the folder holds Part B work: EXCLUDE_PREFIXES); W2/REFEREE-P6B-AB.md stays excluded (Part B section)\n'
    '    ("W2/P4T-TOP-BAND.md", "W2/P4T-TOP-BAND.md"), ("W2/REFEREE-P4T.md", "W2/REFEREE-P4T.md"), ("W2/p4t", "W2/p4t"), ("W2/p4t-ref", "W2/p4t-ref"),\n'
    '    ("EX/Q-CORNERS.md", "EX/Q-CORNERS.md"),', log=False)
rep(PP, '"EX.17", "TB.9", "SL.1",', '"EX.17", "TB.9", "SL.1", "BX.9", "SL.2",', log=False)

# ---------- LEDGER, JOURNAL, PLAN ----------
Lg = "LEDGER.md"; t = get(Lg); lines = t.split("\n"); hit = 0
for i, l in enumerate(lines):
    if l.startswith("| DAN12 |"):
        lines[i] = l[:-2] + (f" **{DAY} {ST} UTC: BX.9 (P6 certified for every admissible 810 ≤ b ≤ 3,201, verified by a second program; 101–809 open, "
            "Part B running), SL.2 (P4: two-sided up to about (ln b)² labels prescribed once; the upper bound to b^(1/3−δ) reduced to the open (TBA); "
            "conditional on line E) recorded; P4, P6 updated; nothing moves for conjectures 1, 2, 4. Subagent tokens: not given to the recorder.** |"); hit += 1
assert hit == 1; files[Lg] = "\n".join(lines)
J = "JOURNAL.md"; t = get(J); i = t.index("## 2026-12-23"); j = t.index("\n## ", i + 5)
files[J] = t[:j].rstrip("\n") + (f"\n- **Recorder, {DAY} {ST} UTC (round 102):** round 101 published and synced at 20:59 and 21:00 UTC. The Lean line: "
    "round 6's final file `R6M3` failed to compile once at 22:18 UTC (maximum recursion depth in one `simp only`) and was being repaired; "
    "the rebuild audit of round 8 runs; round 9 has its legs compiled except the case collection (L6) and C6 (L11), and phase 1 of its "
    "audit (a reading) found no path to a wrong theorem in the legs in scope; the narrowing of `c12_65o` to m < 10⁹ is a proposal (a "
    "hypothesis narrowed, not discharged). No hypothesis is discharged in the package, which remains a Lean check of the assembly from "
    "20 hypotheses, not a Lean proof of conjecture 12; nothing of rounds 6 to 9 is published. Recorded: BX.9, SL.2.\n\n") + t[j+1:]
PL = "PLAN-2026-12-23.md"
rep(PL, "## State (newest first)\n\n",
    "## State (newest first)\n\n"
    f"- **{ST} UTC (recorder round 102 done).** BX.9 (P6, 810 to 3,201), SL.2 (P4, the top band) recorded; OPEN.md P4, P6; DEAD-ENDS one\n"
    "  paragraph; `W2/REFEREE-P6B-AB.md` kept excluded (its Part B section is unfinished), its Part A section quoted in BX.9; log\n"
    "  `RECORDER-SCRATCH/clerk-2026-12-23o.md`; dry run of `publish.py` (see the log); not pushed.\n\n", log=False)

# mechanical
B = "brief 2 of line EX (not published)"
fs = ["W2/P4T-TOP-BAND.md","W2/REFEREE-P4T.md","W2/p4t/PROTOCOL.md","W2/p4t/RUNNING.md","W2/p6b/parta_test_522_crashed.txt"]
pairs = [("P = `/home/claude/projects/nice/scratchpad/2026-10-research-program`","P = this program's directory"),("`PUBLIC/OPEN.md`","`OPEN.md`"),("`PUBLIC/DEAD-ENDS.md`","`DEAD-ENDS.md`"),("`PUBLIC/README.md`","`README.md`"),
         ("`TOOLS/IVORY-RULES.md`","the machine rules (not published)"),("`EX/BRIEF-2.md`",B),("`EX/BRIEF-3.md`","brief 3 of line EX (not published)"),("`W2/BRIEF.md`","the wave-2 brief (not published)"),
         ("/Users/justin/claude/","~/claude/"),("justin@mayalaran","<M4>"),("-u justin","-u <M4 user>"),("for justin","for the M4 user")]
for f in fs:
    for o, n in pairs:
        c = get(f).count(o)
        if c: rep(f, o, n, n=c, mech=True)

for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r102_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG))
