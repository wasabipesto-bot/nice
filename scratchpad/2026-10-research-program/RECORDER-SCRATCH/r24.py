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
B8=('**Second independent check (2026-12-14, `PUSH24/XII8/CHECK-B.md`, 16:57–17:29 UTC; written before the first report '
 'was read):** no error; the same theorem as the first check. One harmless gap: the resonance table and the grid bound '
 'are computed in double precision without certified error bounds (smallest margins about 10⁻⁶ and 3·10⁻⁵, against '
 'rounding of about 10⁻¹⁵); slips S1–S5 (wording and hypotheses left implicit). Its own tests (`checkB/`): exact digit '
 'routines against big integers (18,425 digits, 0 mismatches), the resonance table recomputed on 52 primes (largest '
 'deviation 4.8·10⁻¹⁴), the grid bound re-implemented (0.49957, 0.49562, 0.49970 < ½), and the conclusion on fresh '
 'bases: about 175,700 (word, split) instances, including every admissible split at three edge primes, each with a '
 'witness confirmed by an exact digit routine and Φ < ½. Not checked: Theorem M2, the exact runs, three bases cut by a '
 'time limit, the table over its full range. Against the first check: no disagreement of substance.')
# EXPERIMENTS: append to C12.10 entry
s=open('EXPERIMENTS.md',encoding='utf-8').read()
a=s.index('## C12.10 '); b=s.index('\n\n## ',a)
s=s[:b]+'\n- '+textwrap.fill(B8,116,subsequent_indent='  ',break_long_words=False,break_on_hyphens=False)+s[b:]
s=s.replace('## C12.10 Conjecture 12: Theorem 3, the middle theorem for m = G·M (G ∈ {3, 8, 9}, M prime), written and checked once;','## C12.10 Conjecture 12: Theorem 3, the middle theorem for m = G·M (G ∈ {3, 8, 9}, M prime), written and checked once (twice since 2026-12-14 17:29 UTC);',1)
open('EXPERIMENTS.md','w',encoding='utf-8').write(s)
G2old='One gap closed by hand: the 11 window inequalities of Lemma 7.2 (per case) written out with their slopes, valid for every q ≥ 24 (the script had tested them only up to q = 10¹², while every Mersenne k ≥ 61 has q > 7·10¹⁶); the Weil citation marked as the one input it could not check offline;'
G2new='Two minor gaps: the 11 window inequalities of Lemma 7.2 (per case), which the report closes by writing them out by hand with their slopes, valid for every q ≥ 24 (the script had tested them only up to q = 10¹², while every Mersenne k ≥ 61 has q > 7·10¹⁶); and the Weil citation, whose bibliography it could not check offline;'
for p in ['EXPERIMENTS.md','DAN12/FOR-DAN.md']:
    edit(p,[(G2old,G2new)])
F='DAN12/FOR-DAN.md'
edit(F,[('**Theorem 3, the middle theorem (written proof, checked once, 2026-12-14;','**Theorem 3, the middle theorem (written proof, checked twice, 2026-12-14;')])
s=open(F,encoding='utf-8').read()
a=s.index('**Theorem 3, the middle theorem'); b=s.index('\n\n',a)
s=s[:b]+'\n\n'+wrap(B8.replace('**Second independent check','**A second independent check'))+s[b:]
open(F,'w',encoding='utf-8').write(s)
edit('PUBLIC/README.md',[("written proofs, checked twice (9·prime) or once (the others; Theorem P with an exact computation)","written proofs, checked twice (9·prime, the middle theorem) or once (the others; Theorem P with an exact computation)")])
edit('DAN12/README.md',[("C12.10 (checked once)","C12.10 (checked twice)"),
 ("Log (newest first):\n","Log (newest first):\n- 2026-12-14 "+T+" UTC: **C12.10 second check recorded** (XII8 middle theorem now checked twice; no error, one harmless floating-point gap).\n")],flex=False)
edit('PLAN-2026-12-13.md',[("## State (newest first)\n\n","## State (newest first)\n\n- 2026-12-14 "+T+" UTC: **Recorder: round 24** (C12.10 second check recorded, label \"checked twice\"; C6M.1 \"two minor gaps\"). Nothing pushed.\n\n")],flex=False)
