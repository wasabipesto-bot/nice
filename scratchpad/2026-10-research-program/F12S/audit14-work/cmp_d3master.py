import re
def strip(t):
    t=re.sub(r'/-.*?-/','',t,flags=re.S); return re.sub(r'--[^\n]*','',t)
def block(t,kw,name,full=False):
    m=re.search(r'(?m)^\s*'+kw+r'\s+'+re.escape(name)+r'\b',t)
    i=m.start()
    nxt=re.search(r'(?m)^\s*(theorem|lemma|def|end|/--|set_option)\b',t[m.end():])
    j=m.end()+(nxt.start() if nxt else len(t)-m.end())
    b=t[i:j]
    if not full: b=b[:b.find(':=')] if ':=' in b else b
    return ' '.join(b.split())
o6=strip(open('r6-work/src/R6LayerDefs.lean').read()); m6=strip(open('r6-work/src/R6Master.lean').read()); l6=strip(open('r6-work/src/R6Line.lean').read())
n=strip(open('r9-work/src/R9D3Master.lean').read())
pairs=[(o6,'def','SideOK','def','l10_SideOK9',True),(m6,'lemma','lift_bound','lemma','l10_lift_bound',False),(m6,'lemma','window_trim','lemma','l10_window_trim',False),(l6,'theorem','master_gen','theorem','l10_master_gen9',False)]
import difflib
for src,k1,a,k2,b,full in pairs:
    A=block(src,k1,a,full).replace(a,'NAME'); B=block(n,k2,b,full).replace(b,'NAME')
    print('==',a,'vs',b, 'IDENTICAL' if A==B else 'DIFF')
    if A!=B:
        for d in difflib.ndiff(A.split(' '),B.split(' ')):
            if d[0] in '+-': print('  ',d)
