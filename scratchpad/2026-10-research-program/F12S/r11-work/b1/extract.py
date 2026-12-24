import re,sys
src='F12S/r10-work/src/'
def blocks(fn):
    s=open(src+fn).read()
    # split at top-level declarations including preceding docstring / set_option
    parts=re.split(r'\n(?=(?:/--|set_option|lemma |theorem |end F12S))', s)
    return parts
names=sys.argv[1:]
out=[]
for fn in ['R10O3U.lean','R10O3Main.lean','R10O3Sep.lean','R10O3Num.lean','R10O3Fin.lean']:
    ps=blocks(fn)
    i=0
    while i<len(ps):
        p=ps[i]
        m=re.search(r'(?:lemma|theorem) (\S+)',p)
        if p.startswith('/--') or p.startswith('set_option'):
            # attach to following
            j=i; acc=p
            while not re.match(r'(lemma|theorem) ',ps[j]) :
                j+=1; acc+='\n'+ps[j]
            p=acc; i=j
            m=re.search(r'(?:lemma|theorem) (\S+)',p)
        if m and m.group(1) in names:
            out.append(p.rstrip()+'\n')
        i+=1
print('\n'.join(out))
