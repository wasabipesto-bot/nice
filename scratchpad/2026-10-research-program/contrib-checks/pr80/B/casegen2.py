import sys; sys.path.insert(0,'.')
from digits import is_prime, factor, class_digits, ROWS
L=[]
def nextP(t):
    t=int(t)+1
    while not is_prime(t): t+=1
    return t
def find(shape, build, start, rows, mode, nd, count=1):
    p=int(start); got=0; tries=0
    while got<count:
        tries+=1
        if tries>300: L.append(f'# {shape} rows {rows}: no class digits in 300 tries'); print(L[-1]); break
        p=nextP(p); m=build(p)
        if m%5==0 or m%4==2 or m<=16_000_000: continue
        if all(class_digits(m,*ROWS[r],cap=nd) for r in rows):
            f=factor(m)
            L.append(f"{m} {shape} {','.join(map(str,rows))} {mode} {nd}   # {'*'.join(f'{q}^{e}' if e>1 else str(q) for q,e in sorted(f.items()))}")
            got+=1; print(L[-1],flush=True)
S=16_000_000
find('CTRL_3P',lambda p:3*p,S/3+1000,[0],'full',4)
find('24P',lambda p:24*p,S/24+2000,[0],'full',4)
find('3·7·P',lambda p:21*p,S/21+3000,[0],'full',4)
find('3·11·P',lambda p:33*p,S/33+3000,[0],'full',4)
find('12P',lambda p:12*p,S/12+9000,[0,1,2,3],'full',4)
find('48P',lambda p:48*p,S/48+900,[0,1,2],'full',4)
find('16P',lambda p:16*p,S/16+5000,[1,2],'full',4)
find('3·P·Q_bal',lambda p:3*p*nextP(p+50),2310,[0],'full',4)
find('3·P²',lambda p:3*p*p,2400,[0],'full',4)
find('4·P²',lambda p:4*p*p,2120,[1,2,3],'full',4)
find('8·P²',lambda p:8*p*p,1520,[1,2,5],'full',4)
find('7P',lambda p:7*p,S/7+3000,[4],'full',4)
find('7·4·P',lambda p:28*p,S/28+3000,[4],'full',4)
find('8·3·P',lambda p:24*p,S/24+9000,[1,2,5],'full',4)
find('8P_g8',lambda p:8*p,S/8+9000,[5],'full',4)
find('4·3·P_16',lambda p:12*p,S/12+20000,[3],'full',4)
# moderate (5e7..1e8) small-mode
find('12P',lambda p:12*p,6e7/12,[0,1,2,3],'small',3)
find('3·P²',lambda p:3*p*p,4500,[0],'small',3)
find('3·4·P',lambda p:12*p,9e7/12,[0],'small',3)
find('3·2^10·P',lambda p:3*1024*p,3e7/3072,[0,1,2],'small',3)
find('7·2^10·P',lambda p:7*1024*p,3e7/7168,[4],'small',3)
find('7·2^3·3·P',lambda p:7*24*p,3e7/168,[4],'small',3)
find('3·11·P_g3',lambda p:33*p,5e7/33,[0],'small',3)
find('3·17·P_g3',lambda p:51*p,5e7/51,[0],'small',3)
find('4·3·3·P',lambda p:36*p,5e7/36,[1,2,3],'small',3)
open('cases_supp.txt','w').write("\n".join(L)+"\n")
