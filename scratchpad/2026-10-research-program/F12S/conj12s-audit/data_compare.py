import re
base='/home/claude/projects/nice/scratchpad/2026-10-research-program/'
src=open(base+'F12S/conj12s/F12S/Probe.lean').read()
blk=src[src.index('def endsSmall'):src.index('def endsMismatch')]
lean=[tuple(map(int,t)) for t in re.findall(r'\((\d+),(\d+),(\d+),(\d+)\)',blk)]
ref=[]
for l in open(base+'contrib-checks/pr104/C/ends_small.out'):
    p=l.split()
    if len(p)>=4 and all(x.isdigit() for x in p[:4]): ref.append(tuple(map(int,p[:4])))
print('lean rows',len(lean),'ref rows',len(ref),'identical',lean==ref, 'set-equal', set(lean)==set(ref))
