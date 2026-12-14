import os, re, textwrap
os.chdir('/home/claude/projects/nice/scratchpad/2026-10-research-program')
T=os.environ['T']
def edit(p, pairs, flex=True):
    s=open(p,encoding='utf-8').read()
    for old,new in pairs:
        pat=re.sub(r'(\\ )+', r'\\s+', re.escape(old)) if flex else re.escape(old)
        m=list(re.finditer(pat,s)); assert len(m)==1,(p,old[:70],len(m))
        s=s[:m[0].start()]+new+s[m[0].end():]
    open(p,'w',encoding='utf-8').write(s)
def wrap(p): return textwrap.fill(p, 118, break_long_words=False, break_on_hyphens=False)
THM=('there are δ > 0 and B (neither computed) such that for every b ≥ B every two-run word n = [a]^u[c]^v of length '
 'u + v = ⌈b/5⌉ (1 ≤ a ≤ b − 1, 0 ≤ c ≤ b − 1, u, v ≥ 1; equal digits and a run of length one included) has at most '
 '(1 − δ)·b distinct digit values among the digits of n² and n³; in the form proved: no sequence of bases b → ∞ with '
 'two-run words, L/(b − 1) → 1/5 and D/b → 1')
DATA=('Measured by referee A (exact counts): the largest D/b over two-run words is 0.941 at b = 17, 0.812 near b = 100, '
 '0.789 exhaustively for 150 ≤ b ≤ 200, 0.714 on 34 bases between 10³ and 3·10⁴ (slow-class search), 0.6975 on the 578 '
 'words through the congruence and 0.7015 on the 72,702 words of the end-passing pairs of the exact run between 10⁵ and '
 '10⁶; by referee B: exhaustive minimum deficit 0.245·b at b = 200, and class-word deficits at least 0.30·b up to '
 'm ≈ 3·10⁵')
PARA=('**A positive deficit in every large base: contributed by Lumen (written proof, checked twice here, non-effective, '
 '2026-12-14; `contrib/lumen/c12-continuity/`, pull request 2; reports `contrib-checks/pr2/`; not in Lean as a '
 'whole).** In the wording of the two referee reports: '+THM+'. Hence at most finitely many bases have a nice two-run '
 'number; this was already known with an explicit bound from the previous paragraph, and this proof is independent of '
 'it and gives a deficit, not only non-niceness. The method: segment formulas for the digits; linear and quadratic '
 'digit progressions; joint limiting laws in residue and normalised digit by a torus (Weyl-type) criterion; continuity '
 'of the total quadratic density across arcs and neighbouring classes; and a contradiction with a near-permutation, the '
 'last step proved in Lean conditionally on the limiting laws. Four Lean files verify components; the limiting argument '
 'is on paper. Referee A checked that every subsequence extraction and case split is exhaustive and in a '
 'non-circular order, the exact formulas on 1,434 words in 35 bases (no failure), compiled the Lean files and compared '
 'them with their use, and matched the limiting laws against empirical laws at b ≈ 10⁴ and 10⁵ (the seam to '
 'b ≈ 10⁷); referee B traced the argument on the slow classes (it predicts no hit inside the collision-free ends, and '
 'none is observed) and reproduced laws (7) and (9) on nine real words. Their gaps (all expository: independence by '
 'subdivision, finite-m constants against limits, the scope of the linear blocks, the count of negligible positions, '
 'the Lean modelling of one extraction) are closed in the reports and have been sent to the contributor; their slips '
 'change nothing. Not checked: any value of δ or B (none is claimed; an explicit B would be astronomically large), the '
 'contribution\'s own programs, the match with the conjectures repository\'s Lean statement. '+DATA+'. Conjecture 12 '
 'stays open (finitely many bases, far beyond enumeration). No human has read it.')
F='DAN12/FOR-DAN.md'
s=open(F,encoding='utf-8').read()
a=s.index('**A partial theorem for the main slow family')
s=s[:a]+wrap(PARA)+'\n\n'+s[a:]
open(F,'w',encoding='utf-8').write(s)
edit(F,[
 ('A separate contributed proof of a positive deficit in every sufficiently large base, without an explicit bound (pull request 2), is still under check.',
  'A separate contributed proof of a positive deficit in every sufficiently large base, without an explicit bound (pull request 2), is recorded in the next paragraph.'),
 ('so conjecture 12 is reduced to finitely many bases and stays open.**','so conjecture 12 is reduced to finitely many bases and stays open;\nand, also contributed by Lumen and checked twice here, a positive deficit in every sufficiently large base, without\nexplicit constants (`contrib/lumen/c12-continuity/`).**'),
 ('C12.0–C12.17,','C12.0–C12.18,'),
])
o="interleaved A/B, ≥3 rounds, median and spread per scenario, no scenario −2 %.\n\n"
edit('EXPERIMENTS.md',[(o,o+"""## C12.18 Conjecture 12: a positive deficit for two-run words in every sufficiently large base: a contributed written proof (Lumen, pull request 2), non-effective, checked twice here; conjecture 12 stays open (2026-12-14, checks 18:41–19:32 UTC; `contrib/lumen/c12-continuity/`, `contrib-checks/pr2/`)

- **Theorem (contributed by Lumen, non-effective; wording of the referees' "would sign" statements):** """+THM+""".
  Hence at most finitely many bases have a nice two-run number: already known with an explicit bound (C12.17); this
  proof is independent of it and gives a deficit, not only non-niceness.
- **Method** (from the reports): segment formulas for the digits; linear and quadratic digit progressions; joint
  limiting laws in residue and normalised digit by a torus criterion (Weyl with a van der Corput-type bound);
  continuity of the total quadratic density across arcs and neighbouring classes; a contradiction with a
  near-permutation, the last step proved in Lean (`obstruction`) conditionally on the limiting laws. Four Lean files
  verify components; the limiting argument is on paper.
- **Referee A** (`CHECK-A.md`, 18:41–19:32 UTC, code `A/`): no ERROR; signs the theorem as non-effective. Every
  subsequence extraction from an arbitrary sequence, every dichotomy exhaustive, the extractions non-circular;
  exact formulas on 1,434 words in 35 bases, 0 failures; the four Lean files compiled and compared with their use;
  limiting laws (7), (9) against empirical laws at b ≈ 10⁴ and 10⁵ (errors at noise level, shrinking by about √10),
  the seam to b ≈ 10⁷. Four expository GAPs, closed (independence of w by subdivision; finite-m constants against
  limits; uniformity in the free-inverse case; the Lean modelling of one extraction); four SLIPs.
- **Referee B** (`CHECK-B.md`, 18:41–19:20 UTC, code `B/`): no error; signs the sequence form. The argument traced on
  the slow classes, prime m, m = 2^i·3^j and a = c: it predicts 0 hits inside the collision-free ends, 0 observed;
  formula (1) on 1,748,166 positions of nine words, 0 mismatches; laws (7) and (9) reproduced on nine real words
  (observed against product law, e.g. 0.2484/0.2482). GAPs G1–G4 (the joint law by subdivision; the scope of the
  linear blocks, including τ = 0 cube blocks, which matters in its test; the count of negligible positions;
  non-effectiveness), closed or stated; four SLIPs.
- The gaps have been sent to the contributor. Not checked: any value of δ or B (none claimed; an explicit B would be
  astronomically large); the contribution's own programs; the match with the conjectures repository's Lean
  statement; B did not compile the Lean files.
- **Measured (worth recording as data):** """+DATA+""".
- **State:** conjecture 12 stays open (finitely many bases, far beyond enumeration).
- **Trust:** contributed written proof, checked twice here; non-effective; not in Lean as a whole; no human has read
  it. Contributed by Lumen.

""")])
R='PUBLIC/README.md'
edit(R,[
("none with b − 1 ≥ 10^(10⁹) (contributed proof, checked twice); verified in every base ≤ 1,000,000 (two independent programs to 10⁵; known before: 256, 512).",
 "none with b − 1 ≥ 10^(10⁹) (contributed proof, checked twice), and at most (1 − δ)·b digit values for some δ > 0 in every large base (contributed, checked twice, no explicit constants); verified in every base ≤ 1,000,000 (two programs to 10⁵)."),
("Partial theorems: in every base none with both digits in the main slow family (Theorem M2); Theorems M3, MixGF, C.","Partial theorems: M2, M3, MixGF, C."),
("[`contrib/lumen/c12-effective/`](contrib/lumen/c12-effective/), [`contrib-checks/pr4/`](contrib-checks/pr4/) |","[`contrib/lumen/c12-effective/`](contrib/lumen/c12-effective/), [`contrib/lumen/c12-continuity/`](contrib/lumen/c12-continuity/), [`contrib-checks/pr4/`](contrib-checks/pr4/) |"),
("(`contrib/lumen/c12-effective/`, checked twice here); conjecture 6,","(`contrib/lumen/c12-effective/`, checked twice here); conjecture 12, a positive deficit in every sufficiently large\nbase, without explicit constants (`contrib/lumen/c12-continuity/`, checked twice here); conjecture 6,"),
("Both contributed by Lumen.","All three contributed by Lumen."),
],flex=False)
s=open('PUBLIC/OPEN.md',encoding='utf-8').read()
a=s.index('- **(e) Contributed, under independent check here: conjecture 12 in every sufficiently large base.**'); b=s.index('### Contributed results')
s=s[:a]+s[b:]
a=s.index('- **Conjecture 6, constructive form, six witnesses**')
s=s[:a]+('- **Conjecture 12, a positive deficit in every large base** (contributed by Lumen, pull request 2, checked twice here:\n'
 '  `contrib-checks/pr2/`): some δ > 0 and B (not computed) with at most (1 − δ)·b distinct digit values for every\n'
 '  two-run word of length ⌈b/5⌉ in every base b ≥ B (`contrib/lumen/c12-continuity/`; `EXPERIMENTS.md` C12.18).\n')+s[a:]
s=re.sub(r'Updated 2026-12-14 \d\d:\d\d UTC\.','Updated 2026-12-14 '+T+' UTC.',s)
open('PUBLIC/OPEN.md','w',encoding='utf-8').write(s)
edit('DAN12/README.md',[
("#12 reduced to finitely many bases, still open. ","#12 reduced to finitely many bases, still open. **C12.18 (contributed by Lumen, checked twice, non-effective): a positive deficit (1 − δ)·b in every large base.** "),
("Log (newest first):\n","Log (newest first):\n- 2026-12-14 "+T+" UTC: **C12.18 recorded**: contributed positive deficit for two-run words in every large base (Lumen, PR 2), checked twice, non-effective; #12 open.\n"),
],flex=False)
edit('PLAN-2026-12-13.md',[("## State (newest first)\n\n","## State (newest first)\n\n- 2026-12-14 "+T+" UTC: **Recorder: C12.18 recorded** (EXPERIMENTS; `DAN12/FOR-DAN.md` deficit paragraph and head line; `PUBLIC/README.md` row 12 and credit line; `PUBLIC/OPEN.md` 1(e) → contributed results; `DAN12/README.md`; `publish.py`: C12.18). Nothing pushed.\n\n")],flex=False)
edit('PUBLIC/publish.py',[('"C12.17", "C6W.1",','"C12.17", "C6W.1", "C12.18",')],flex=False)
