import sys
PATH='IMPLEMENTATION.md'; s=open(PATH).read()
assert s.startswith('# c12x version 2: frozen'), 'already edited'
s=s.replace('# c12x version 2: frozen source for packaging (2026-12-20)','# (history) c12x version 2 (2026-12-20)',1)
s=s.replace('**Frozen source: `c12x.c`, sha256 `118da1fa','**Version 2 source, now `c12x_v2.c`, sha256 `118da1fa',1)
desc=dict(l.rstrip('\n').split('\t') for l in open('v3/MUTATIONS3.txt'))
rows=[]
for l in open('v3/mtest3_final.txt'):
    q=l.split(); t=q[0]; f=dict(x.split('=',1) for x in q[1:])
    if f['prod_run_exit']!='0' or f['prod_word_exit']!='0':
        rt='exit %s (%s)'%(f['prod_run_exit'] if f['prod_run_exit']!='0' else f['prod_word_exit'], f['msg'].replace('SELFCHECK_word_','').replace('_b','').replace('_',' '))
    else: rt='no'
    rows.append('| %s | %s | %s | %s |'%(t, desc[t], rt, 'exit %s'%f['selftest_exit'] if f['selftest_exit']!='0' else 'pass'))
new=open('v3/doc_head.md').read().replace('MUTROWS','\n'.join(rows))
open(PATH,'w').write(new+s)
