import sys, pathlib, json, re
R = pathlib.Path("/home/claude/projects/nice/scratchpad/2026-10-research-program")
ST = sys.argv[1]; DAY = "2026-12-23"
files = {}; LOG = json.loads((R/"RECORDER-SCRATCH/r94_log.json").read_text())
def get(p):
    if p not in files: files[p] = (R/p).read_text()
    return files[p]
def rep(p, old, new, n=1, log=True, mech=False):
    t = get(p); c = t.count(old); assert c == n, (p, old[:100], c)
    if log: LOG.append({"file": p, "line": t[:t.index(old)].count("\n") + 1, "old": old, "new": new, "times": n, "mech": mech})
    files[p] = t.replace(old, new)

E = "EXPERIMENTS.md"
BX6 = f"""## BX.6 No further congruence (problem P6): exact verification to base 100 and the digit-sum part for every base (ours; written and computed; refereed once with independent recomputation, repairs applied) ({DAY} 16:10, referee 16:18–16:25, repairs 16:26 UTC; `W2/P6-CONGRUENCE.md`, `W2/p6/`, `W2/REFEREE-P6.md`, `W2/p6-ref/`)

- **The exact statement P6(b, C)** on a root class C = {{n ∈ I_b : n ≡ r (mod b − 1)}}, r²(r + 1) ≡ b(b − 1)/2: for every integer
  weighting w of the labels and every M ≥ 1, if Σ over the digits of n², n³ of w(d) is constant mod M on C, then
  w(d) ≡ α + β·d (mod M) with (b − 1)β ≡ 0 (mod M). The record had not defined "class"; the referee: the reading is faithful and
  stronger than the item's wording (root classes imply A_b).
- **Reduction (Lemmas 1–3, proved):** P6(b, C) ⇔ Λ_C = Λ_triv, Λ_C the lattice of histogram differences of members of C,
  Λ_triv = {{v : Σv = 0, Σ d·v_d ≡ 0 (mod b − 1)}}; a list of members whose difference matrix has Smith form
  diag(1, …, 1, b − 1) certifies one class.
- **Verified** for every admissible 12 ≤ b ≤ 100 and every root class (54 bases, 191 classes); recomputed by the referee with his
  own code (191 of 191; 158 of 158 stored certificates at 33–100 re-checked). Also on all finer classes mod (b − 1)·b (673
  classes, b = 17–32) and mod (b − 1)·b² (15,504 classes, b = 22–32), and for the split histogram (29 classes, b = 14–32).
  **Fails** on root classes for every admissible b < 12 with A_b ≠ ∅ (b = 2 included), because the classes have too few members.
- **Theorem D** (proved + verified): for every admissible b ≥ 12 and every root class, the digit sum carries no congruence
  beyond mod b − 1: Λ_C + Λ_0 = Λ_triv (Λ_0 = {{v : Σv = 0, Σ d·v_d = 0}}), hence P6 ⇔ Λ_0 ⊆ Λ_C. By an explicit four-root
  construction for b ≥ 2082, 2083, 2084, 2085 when b ≡ 2, 3, 4, 0 (mod 5), and by computation for 12 ≤ b ≤ 2200 (the author's
  1,314 bases and 7,658 classes; the referee's independent sample of 479 classes at 77 bases).
- **Open: the balanced part Λ_0 ⊆ Λ_C for every large base,** as the referee's two well-posed sub-statements (quoted from the
  repaired report): **TC′.** For every B ≥ B₀, the template vectors of polynomials with coefficients in {{0, 1, 2}}, degree
  ≤ B/600, all square and cube coefficients ≤ B, together with Λ_0 ∩ Z^[0,8], span Λ_0 ∩ Z^[0,B]. **S8.** For every admissible
  b ≥ b₁ and every root class C, Λ_0 ∩ Z^[0,8] ⊆ Λ_C. The referee proved that TC′ and S8 imply P6(b, C) for every root class of
  every admissible b ≥ max(b₀, b₁, 7,961).
- **Obstructions (§5):** [P] Proposition O1: separated carry-free roots never show a prime label ≥ 5, so carries are needed;
  [P] O3: 0/1 templates never produce a label ≡ 2 (mod 3); [P for the symmetry, V for the rank] the two-scale digit family is
  permutation-symmetric and spans about half the rank (0.50–0.53 of b − 1 at every admissible b in 82–160); [V] templates with
  coefficients up to 2 cover labels 9–63, 9–81, 9–147 at degree 7, 8, 9; [J] middle labels need templates with about √b nonzero
  coefficients (the referee proved the piece: k nonzero coefficients give cube coefficients ≤ 8k²).
- **Not checked by the referee:** the author's own programs, the degree-9 template run, the ranks of §5.2, the full 7,658-class
  computation beyond his sample.

"""
t = get(E); a = t.index("## C6B.4 ")
files[E] = t[:a] + BX6 + t[a:]
LOG.append({"file": E, "line": t[:a].count("\n")+1, "old": "(none)", "new": "BX.6 added above C6B.4", "times": 1, "mech": False})

O = "PUBLIC/OPEN.md"
t = get(O); a = t.index("- **(P6) "); b_ = t.index("\n- **(P7)", a); old = t[a:b_]
newP6 = ("- **(P6) No further congruence.** For every admissible b ≥ b₀ and every root class C of A_b (n ≡ r mod b − 1): an integer\n"
         "  weighting w of the labels for which Σ_{digits of n², n³} w(d) is constant modulo some M on C is of the form α + β·d with\n"
         "  (b − 1)β ≡ 0. *Verified (BX.6; refereed once, recomputed independently):* every admissible 12 ≤ b ≤ 100 and every root class\n"
         "  (54 bases, 191 classes); false below 12 (the classes are too small). *Proved (Theorem D):* for every admissible b ≥ 12 the digit\n"
         "  sum carries no congruence beyond mod b − 1, so P6 is equivalent to the balanced part Λ_0 ⊆ Λ_C. *Open:* the balanced part for\n"
         "  every large base; it follows from two statements (the referee's implication, for b ≥ max(b₀, b₁, 7,961)): **TC′** for every\n"
         "  B ≥ B₀, the template vectors of polynomials with coefficients in {0, 1, 2}, degree ≤ B/600, all square and cube coefficients\n"
         "  ≤ B, together with Λ_0 ∩ Z^[0,8], span Λ_0 ∩ Z^[0,B]; and **S8** for every admissible b ≥ b₁ and every root class C,\n"
         "  Λ_0 ∩ Z^[0,8] ⊆ Λ_C (`W2/P6-CONGRUENCE.md` §5).")
LOG.append({"file": O, "line": t[:a].count("\n")+1, "old": old, "new": newP6, "times": 1, "mech": False})
files[O] = t[:a] + newP6 + t[b_:]

D = "PUBLIC/DEAD-ENDS.md"
P6P = ("- [P/V] **Explicit roots with digits at separated scales for P6's balanced part (BX.6).** If every digit of n², n³ is a single\n"
       "  monomial coefficient (separated, carry-free), the labels are a_s², 2a_s a_t, a_s³, 3a_s² a_t or 6a_s a_t a_u, never a prime ≥ 5,\n"
       "  so such roots span no vector touching a prime label [P]; families with free digits at separated scales are\n"
       "  permutation-symmetric and span about half the rank (measured at every admissible b in 82–160) [V]; 0/1 templates never show\n"
       "  a label ≡ 2 (mod 3) [P]. What survives: templates with coefficients up to 2 (labels 9–81 covered by degree 8) and the open\n"
       "  statements TC′ and S8 (`OPEN.md` P6; `W2/P6-CONGRUENCE.md` §5).\n\n")
rep(D, "## 2. Building a nice or nearly nice root instead of searching", P6P + "## 2. Building a nice or nearly nice root instead of searching", log=False)
LOG.append({"file": D, "line": 0, "old": "(end of §1)", "new": "BX.6 obstruction paragraph added", "times": 1, "mech": False})

PP = "PUBLIC/publish.py"
rep(PP, '    ("EX/Q-ADVERSARY.md", "EX/Q-ADVERSARY.md"), ("EX/REFEREE-Q5.md", "EX/REFEREE-Q5.md"), ("EX/q5", "EX/q5"), ("EX/q5-ref", "EX/q5-ref"),',
    '    ("EX/Q-ADVERSARY.md", "EX/Q-ADVERSARY.md"), ("EX/REFEREE-Q5.md", "EX/REFEREE-Q5.md"), ("EX/q5", "EX/q5"), ("EX/q5-ref", "EX/q5-ref"),\n'
    '    ("W2/P6-CONGRUENCE.md", "W2/P6-CONGRUENCE.md"), ("W2/REFEREE-P6.md", "W2/REFEREE-P6.md"), ("W2/p6", "W2/p6"), ("W2/p6-ref", "W2/p6-ref"),   # mpart_12_2200.txt (19.6 MB) over the size limit', log=False)
rep(PP, '"C6B.3", "EX.12", "EX.13", "C6B.4",', '"C6B.3", "EX.12", "EX.13", "C6B.4", "BX.6",', log=False)

Lg = "LEDGER.md"; t = get(Lg)
rep(Lg, "C6B.4 (even k: C6B members do not exist; nothing positive proved) recorded;", "C6B.4 (even k: C6B members do not exist; nothing positive proved), BX.6 (P6 verified to base 100; digit-sum part for every base; balanced part open as TC′ and S8) recorded;", log=False)
rep(Lg, "rewritten; dated correction note in AGENDA", "rewritten, P6 too; dated correction note in AGENDA", log=False)
J = "JOURNAL.md"
rep(J, "Recorded: EX.10, EX.11, C6B.3, EX.12, EX.13 (rerun not refereed), C6B.4.", "Recorded: EX.10, EX.11, C6B.3, EX.12, EX.13 (rerun not refereed), C6B.4, BX.6.", log=False)

# mechanical edits across the seven reports
B = "brief 2 of line EX (not published)"
mech = [
 ("W2/P6-CONGRUENCE.md", "P = `/home/claude/projects/nice/scratchpad/2026-10-research-program`", "P = this program's directory"),
 ("W2/REFEREE-P6.md", "P = `/home/claude/projects/nice/scratchpad/2026-10-research-program`", "P = this program's directory"),
]
for f in ["W2/P6-CONGRUENCE.md","W2/REFEREE-P6.md","EX/Q-DEGREE-LOWERING.md","EX/REFEREE-Q6.md","EX/Q-WEYL.md","EX/REFEREE-Q9.md","W2/P11-CEILING.md","W2/REFEREE-P11.md","EX/Q-FOURFOLD.md","EX/REFEREE-Q7.md","EX/Q-ADVERSARY.md","EX/REFEREE-Q5.md","W2/P9-EVEN.md","W2/REFEREE-P9.md"]:
    t = get(f)
    for o, n in [("`PUBLIC/OPEN.md`", "`OPEN.md`"), ("`PUBLIC/RESULTS.md`", "`RESULTS.md`"), ("`PUBLIC/DEAD-ENDS.md`", "`DEAD-ENDS.md`"), ("`PUBLIC/README.md`", "`README.md`"),
                 ("`TOOLS/IVORY-RULES.md`", "the machine rules (not published)"), ("`EX/BRIEF-2.md`", B), ("`W2/BRIEF.md`", "the wave-2 brief (not published)"),
                 ("EX/BRIEF-2.md", "brief 2 of line EX")]:
        if o in get(f): mech.append((f, o, n))
mech.append(("EX/Q-DEGREE-LOWERING.md", '$3=="justin"', '$3=="<user>"'))
for f, o, n in mech:
    c = get(f).count(o)
    if c: rep(f, o, n, n=c, mech=True)
for p, t in files.items(): (R/p).write_text(t)
(R/"RECORDER-SCRATCH/r94_log.json").write_text(json.dumps(LOG, ensure_ascii=False, indent=1))
print("ok", list(files), len(LOG))
