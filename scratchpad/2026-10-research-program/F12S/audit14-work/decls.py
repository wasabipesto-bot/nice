# scan Lean sources, track namespaces, emit fully qualified declared names with file
import re,sys,glob,os,json
KW=r'(?:@\[[^\]]*\]\s*)*(?:(?:private|protected|noncomputable|partial|unsafe|nonrec)\s+)*(def|theorem|lemma|abbrev|structure|inductive|class|instance|opaque|axiom|example)\s+([^\s:({\[⦃]+)?'
def scan(path):
    t=open(path,errors='replace').read()
    t=re.sub(r'/-.*?-/','',t,flags=re.S); t=re.sub(r'--[^\n]*','',t)
    stack=[];out=[]
    for ln,line in enumerate(t.split('\n'),1):
        s=line.strip()
        m=re.match(r'^namespace\s+(\S+)',s)
        if m: stack.append(m.group(1).split('.')); continue
        m=re.match(r'^(noncomputable\s+)?section\b\s*(\S*)',s)
        if m: stack.append([]); continue
        m=re.match(r'^end\b\s*(\S*)',s)
        if m and stack: stack.pop(); continue
        m=re.match(r'^'+KW,s)
        if m and m.group(2):
            kind,name=m.group(1),m.group(2)
            if name.startswith('_root_.'): fq=name[7:]
            else: fq='.'.join([p for st in stack for p in st]+[name])
            out.append((fq,kind,path,ln,'private' in s.split(kind)[0]))
    return out
files=[]
for d in sys.argv[1:]:
    files+=glob.glob(d+'/**/*.lean',recursive=True)
allx=[]
for f in sorted(set(files)): allx+=scan(f)
json.dump(allx,open('audit14-work/decls.json','w'))
print(len(files),'files',len(allx),'decls')
