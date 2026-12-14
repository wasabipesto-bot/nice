import sys,re
# usage: splice.py proofs_file ; proofs file has blocks "### name\n<body lines>" ; replaces "  sorry\n" after theorem name
e=open('Endgame.lean').read()
blocks=open(sys.argv[1]).read().split('### ')[1:]
for b in blocks:
    name,body=b.split('\n',1)
    name=name.strip()
    pre=''
    if '@@AUX\n' in body:
        pre,body=body.split('@@AUX\n',1)[1].split('@@END\n',1) if False else (None,None)
    i=e.index('theorem '+name+' ')
    j=e.index('  sorry\n',i)
    # ensure no other theorem between
    assert e.find('\ntheorem ',i+1) > j or e.find('\ntheorem ',i+1)==-1, name
    e=e[:j]+body.rstrip('\n')+'\n'+e[j+len('  sorry\n'):]
open('Endgame.lean','w').write(e)
