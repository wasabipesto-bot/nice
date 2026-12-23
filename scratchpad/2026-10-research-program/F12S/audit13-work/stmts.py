import re,sys,difflib
def hdr(path,name):
    t=open(path).read()
    i=re.search(r'theorem '+re.escape(name)+r'\s',t).start()
    j=t.index(':=',i)
    s=t[i:j]
    s=re.sub(r'\s+',' ',s).strip()
    return s
def tok(s): return re.findall(r'\(|\)|\{|\}|[^\s(){}]+',s)
pairs=[('sketch/round8/R8S.lean','cross_runs','r8-work/src/R8SCross.lean','cross_runs'),
       ('sketch/round8/R8S.lean','middle_runs','r8-work/src/R8SMiddle.lean','middle_runs'),
       ('sketch/round8/R8S.lean','test_sep','r8-work/src/R8STest.lean',"test_sep'"),
       ('sketch/round8/R8S.lean','test_sep','r8-work/src/R8SRanks.lean',"test_sep_full"),
       ('sketch/round8/R8S.lean','test_extract','r8-work/src/R8SExtract.lean',"test_extract'"),
       ('sketch/round8/R8S.lean','stage_extract','r8-work/src/R8SPass.lean',"stage_extract_H"),
       ('sketch/round8/R8S.lean','stage_pass2','r8-work/src/R8SPass.lean',"stage_pass2_H"),
       ('sketch/round8/R8S.lean','stage_pass2','r8-work/src/R8SM3H.lean',"stage_pass2_closed"),
       ('sketch/round8/R8S.lean','stage_cross','r8-work/src/R8SCrossStage.lean',"stage_cross_H"),
       ('sketch/round8/R8S.lean','stage_pair','r8-work/src/R8SPair.lean',"stage_pair_H"),
       ('sketch/round8/R8S.lean','c12_55s_of_ledger','r8-work/src/R8SFinal.lean',"c12_55s_of_ledger"),
]
for a,n,b,m in pairs:
    x=tok(hdr(a,n)); y=tok(hdr(b,m))
    print('=====',n,'->',m)
    for op,i1,i2,j1,j2 in difflib.SequenceMatcher(None,x,y,autojunk=False).get_opcodes():
        if op!='equal': print(' ',op,'SKETCH:',' '.join(x[i1:i2])[:300],'| BUILT:',' '.join(y[j1:j2])[:600])
