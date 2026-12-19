# Referee B, PR 100: summary of all constructed digits (m >= 16e6), split by quadruple inside/outside the table.
import sys
sys.argv=['x']
src=open('gen.py').read().split("if __name__")[0]; exec(src)
stats={True:[0,0,(0,None),set(),set()],False:[0,0,(0,None),set(),set()]}
for nm in ('out','in','in2','zero','focus'):
    info={}
    for l in open('m4/g_%s.txt'%nm):
        f=l.split(); info[(int(f[0]),int(f[1]))]=(int(f[2]),int(f[3]),int(f[4]),int(f[5]))
    for l in open('m4/e_%s.txt'%nm):
        m,x,J,K=map(int,l.split()); g,d,Q,u=info[(m,x)]
        ins=in_table(g,d,Q,abs(u)); s=stats[ins]
        s[0]+=1; s[3].add(m); s[4].add((g,d,Q,abs(u)))
        if max(J,K)>=-(-m//10): s[1]+=1
        r=max(J,K)/m
        if r>s[2][0]: s[2]=(r,(m,x,g,d,Q,u,J,K))
for k,s in stats.items():
    print('inside' if k else 'outside','digits',s[0],'bases',len(s[3]),'quadruples',len(s[4]),'long ends',s[1],'longest',round(s[2][0],5),s[2][1])
