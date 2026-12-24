import re,sys
t=open(sys.argv[1]).read()
name=sys.argv[2]
blocks=re.split(r"(?=^src/%s.lean:\d+:\d+: )"%name,t,flags=re.M)
seen=set()
for b in blocks:
    if ": error" not in b[:150]: continue
    lines=b.split("\n")
    head=lines[0][:300]
    if head in seen: continue
    seen.add(head)
    print(head)
    out=[]
    for i,l in enumerate(lines):
        if l.startswith("⊢") or "error:" in l[:60] and i>0:
            out.extend(lines[i:i+4])
    if not out: out=lines[1:8]
    print("\n".join(x[:400] for x in out[:10])); print("-----")
