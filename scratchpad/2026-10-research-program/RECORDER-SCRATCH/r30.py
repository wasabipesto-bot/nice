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
STATE=('the constructive form holds for every k ≥ 27 with 4 ∤ k (C6A.1), for k = 13, 17, 19 (C6M.1), and by explicit '
 'witnesses for k = 3, 5, 6, 7 and (contributed by Lumen) k = 18, 21, 22, 23, 25, 26; not settled: k ∈ {9, 10, 11, 14, 15} '
 '(claimed by the contributor, issue 7)')
PARA=('**Six contributed witnesses, verified here (contributed by Lumen, pull request 6; `contrib/lumen/c6-witnesses/`; '
 'verification `contrib-checks/pr6/CHECK.md`; 2026-12-14).** Each witness is given by a certificate row (k, m, s, f, '
 'A, B, Δ, M, C) and the formula n = f·p²·b^(L−3) + (b^E − 1)/p + A·b^E + Σ_{i=1}^{s−1} ((B + (i−1)Δ) mod M)·b^(E−i·m) + C, '
 'with p = b − 1, L = ⌊(b + 3)/5⌋, E = s·m. For k = 18, 21, 22, 23, 25, 26 the root lies in I_b (n < b^(⌊(b−2)/5⌋+1), '
 'and the lengths of the square and the cube add up to b) and has D = 197,699; 1,622,548; 3,285,910; 6,656,976; '
 '27,131,324; 52,777,706 distinct digit values (surplus over 3b/4: 1,091; 49,684; 140,182; 365,520; 1,965,500; '
 '2,446,058). Verified here without running any contributed code: n rebuilt from the rows, n² and n³ computed exactly '
 'by two separate GMP programs on all six (one checking the products by its own residues outside the library\'s '
 'multiplication) and by Python integers for k ≤ 23 (k = 25, 26 rest on the two GMP programs, which share the '
 'library). Not checked: how they were found; nothing about a uniform algorithm or running time. With them, '+STATE+'.')
F='DAN12/FOR-DAN.md'
s=open(F,encoding='utf-8').read()
a=s.index('**The constructive form for every k ≥ 27: a theorem'); b=s.index('\n\n',a)
s=s[:b]+'\n\n'+wrap(PARA)+s[b:]
open(F,'w',encoding='utf-8').write(s)
edit(F,[
 ('(written proofs, checked twice; `C6A/`, `C6M/`), eleven smaller k not\nsettled;','(written proofs, checked twice; `C6A/`, `C6M/`), with witnesses at\nk = 3, 5, 6, 7 and (contributed) 18, 21, 22, 23, 25, 26, not settled at k = 9, 10, 11, 14, 15;'),
 ('with witnesses at k = 3, 5, 6, 7; it is not settled at eleven smaller k.','with witnesses at k = 3, 5, 6, 7 and (contributed, verified here) k = 18, 21, 22, 23, 25, 26; it is not settled at k = 9, 10, 11, 14, 15.'),
 ('with witnesses at k = 3, 5, 6, 7, and not settled at k ∈ {9, 10, 11, 14, 15, 18, 21, 22, 23, 25, 26} |','with witnesses at k = 3, 5, 6, 7 and (contributed, verified here) 18, 21, 22, 23, 25, 26, and not settled at k ∈ {9, 10, 11, 14, 15} |'),
 ('∈ {9, 10, 11, 14, 15, 18, 21, 22, 23, 25, 26}. No human has read it.','∈ {9, 10, 11, 14, 15, 18, 21, 22, 23, 25, 26} (six of which, 18–26, now have contributed witnesses; next paragraph). No\nhuman has read it.'),
 ('and not settled at eleven smaller k.','with witnesses at k = 3, 5, 6, 7, 18, 21, 22, 23, 25, 26, and not settled at\n  k = 9, 10, 11, 14, 15.'),
 ('C6C.0, C6C.1, C6C.2, C6M.1, C6A.1,','C6C.0, C6C.1, C6C.2, C6M.1, C6A.1, C6W.1,'),
])
o="interleaved A/B, ≥3 rounds, median and spread per scenario, no scenario −2 %.\n\n"
rows=open('contrib-checks/pr6/rows.txt').read().strip().split('\n')
tab='| k | m | s | f | A | B | Δ | M | C | D |\n|---|---|---|---|---|---|---|---|---|---|\n'+'\n'.join('| '+' | '.join(r.split())+' |' for r in rows)
edit('EXPERIMENTS.md',[(o,o+"""## C6W.1 Conjecture 6, constructive form: six contributed witnesses (k = 18, 21, 22, 23, 25, 26), verified here (2026-12-14 19:20–19:29 UTC; eventeo; `contrib/lumen/c6-witnesses/`, `contrib-checks/pr6/`)

- **The witnesses** (contributed by Lumen, pull request 6, issue 5): six certificate rows (k, m, s, f, A, B, Δ, M, C)
  and n = f·p²·b^(L−3) + (b^E − 1)/p + A·b^E + Σ_{i=1}^{s−1} ((B + (i−1)Δ) mod M)·b^(E−i·m) + C, with p = b − 1,
  L = ⌊(b+3)/5⌋, E = s·m (`contrib-checks/pr6/rows.txt`; the last column is the claimed D):

"""+tab+"""

- **Result:** for each row n ∈ I_b (n < b^(⌊(b−2)/5⌋+1), len(n²) + len(n³) = b) and D = 197,699; 1,622,548;
  3,285,910; 6,656,976; 27,131,324; 52,777,706 distinct digit values (surplus over 3b/4: 1,091; 49,684; 140,182;
  365,520; 1,965,500; 2,446,058).
- **Verification** (`CHECK.md`; no contributed code run, compiled or imported; definitions read from the pinned
  conjectures repository): n rebuilt from the rows; n² and n³ exact by two separate GMP programs on all six (`chkA.c`;
  `chkB.c`, which checks both products by its own residues mod 2⁶¹ − 1 and 10⁹ + 7 outside GMP's multiplication) and
  by Python big integers for k ≤ 23 (`chkpy.py`); k = 25, 26 rest on the two GMP programs, which share the library.
  All lengths, D and the n residues agree across programs (`outA.txt`, `outB.txt`, `outP.txt`).
- **Not checked:** how the witnesses were found; nothing about a uniform algorithm or running time.
- **State:** """+STATE+""".
- **Trust:** contributed witnesses, computed; verified here. Contributed by Lumen.

""")])
R='PUBLIC/README.md'
edit(R,[
("**Constructive form:** proved for every k ≥ 27 with 4 ∤ k (one explicit root) and for k = 13, 17, 19; not settled at eleven smaller k |",
 "**Constructive form:** proved for every k ≥ 27 with 4 ∤ k and for k = 13, 17, 19; witnesses at k = 3, 5, 6, 7 and (contributed) 18, 21, 22, 23, 25, 26; not settled at k = 9, 10, 11, 14, 15 |"),
("| Lean (existence); written proofs, checked twice (constructive) |","| Lean (existence); written proofs, checked twice (constructive); contributed witnesses, verified here |"),
("[`C6M/`](C6M/), [`C6A/`](C6A/) |","[`C6M/`](C6M/), [`C6A/`](C6A/), [`contrib/lumen/c6-witnesses/`](contrib/lumen/c6-witnesses/), [`contrib-checks/pr6/`](contrib-checks/pr6/) |"),
("(`contrib/lumen/c12-effective/`, checked twice here), contributed by Lumen.","(`contrib/lumen/c12-effective/`, checked twice here); conjecture 6, constructive form, witnesses at k = 18, 21, 22, 23, 25, 26\n(`contrib/lumen/c6-witnesses/`, verified here). Both contributed by Lumen."),
],flex=False)
s=open('PUBLIC/OPEN.md',encoding='utf-8').read()
a=s.index('- **(g) Contributed, under verification here: witnesses for conjecture 6'); b=s.index('### Contributed results')
s=s[:a]+s[b:]
a=s.index('## 2. Open and unclaimed')
s=s[:a].rstrip('\n')+('\n- **Conjecture 6, constructive form, six witnesses** (contributed by Lumen, pull request 6, verified here:\n'
 '  `contrib-checks/pr6/`): explicit roots at k = 18, 21, 22, 23, 25, 26 (`contrib/lumen/c6-witnesses/`; `EXPERIMENTS.md`\n  C6W.1).\n\n')+s[a:]
a=s.index('- **(b) Conjecture 6, constructive form, eleven small k.**'); b=s.index('- **(c) Conjecture 12, b − 1 = 2^i·3^j.**')
s=s[:a]+('- **(b) Conjecture 6, constructive form, five small k: claimed (issue 7, `contrib/lumen/c6-perturb`).** Proved for\n'
 '  every k ≥ 27 (`C6A/`) and for k = 13, 17, 19 (`C6M/`); witnesses at k = 3, 5 (Lean, in the conjectures repository),\n'
 '  6, 7 (`C6C/winners.out`) and 18, 21, 22, 23, 25, 26 (contributed, verified). Not settled: k ∈ {9, 10, 11, 14, 15}.\n'
 '  Best known D/b (measured): 9: 0.719; 10: 0.706; 11: 0.699; 14: 0.683; 15: 0.677 (sources: `C6C/`, `VIC2/`,\n'
 '  `EXPERIMENTS.md` C6C.2). A witness for each of these five k would complete the constructive form for the whole family.\n')+s[b:]
s=re.sub(r'Updated 2026-12-14 \d\d:\d\d UTC\.','Updated 2026-12-14 '+T+' UTC.',s)
open('PUBLIC/OPEN.md','w',encoding='utf-8').write(s)
edit('DAN12/README.md',[
("with C6M and the witnesses at k = 3, 5, 6, 7, not settled only at k ∈ {9, 10, 11, 14, 15, 18, 21, 22, 23, 25, 26} |","with C6M and the witnesses at k = 3, 5, 6, 7, not settled only at k ∈ {9, 10, 11, 14, 15, 18, 21, 22, 23, 25, 26}; C6W.1 (contributed by Lumen, verified here): witnesses at k = 18, 21, 22, 23, 25, 26, so not settled only at k ∈ {9, 10, 11, 14, 15} |"),
("Log (newest first):\n","Log (newest first):\n- 2026-12-14 "+T+" UTC: **C6W.1 recorded**: six contributed witnesses (Lumen, PR 6), verified here; #6 constructive form not settled only at k = 9, 10, 11, 14, 15.\n"),
],flex=False)
edit('PLAN-2026-12-13.md',[("## State (newest first)\n\n","## State (newest first)\n\n- 2026-12-14 "+T+" UTC: **Recorder: C6W.1 recorded** (EXPERIMENTS; `DAN12/FOR-DAN.md` witnesses paragraph and sentences on the small k; `PUBLIC/README.md` row 6 and credit line; `PUBLIC/OPEN.md`; `DAN12/README.md`; `publish.py`: C6W.1). Nothing pushed.\n\n")],flex=False)
edit('PUBLIC/publish.py',[('"C12.16", "C12.17",','"C12.16", "C12.17", "C6W.1",')],flex=False)
