# Referee B, PR 72: independent evaluation of the error bound (1) and the tables of PROOF.md at M = 10^14.
# Own code, written from the text of PROOF.md section 1 and XII15 sections 3-9 (not from bounds.py).
# Floating point (IEEE double, math.fsum) with explicit series tails; NOT interval arithmetic. Every margin is
# reported with its ratio so that a comparison closer than 1e-6 relative would be visible.
import math, sys

PI = math.pi
NS = 200000          # partial sums; tails 2/(pi^2 h N), 4/(pi^2 h sqrt N) as in XII15 section 5
M = 10**14

_cache = {}
def coefs(a, h):
    key = (a, h)
    if key not in _cache:
        _cache[key] = [abs(math.sin(PI*a*n)*math.sin(PI*h*n))/(PI*PI*h*n*n) for n in range(1, NS+1)]
    return _cache[key]

def S0(a, h):
    return 2*math.fsum(coefs(a, h)) + 2/(PI*PI*h*NS)
def S12(a, h):
    c = coefs(a, h)
    return 2*math.fsum(math.sqrt(n)*c[n-1] for n in range(1, NS+1)) + 4/(PI*PI*h*math.sqrt(NS))

def err1(w, h, p, c, dp, Qp, f, Mv=M, parts=False):
    u, H1, v, K1 = S0(w, h), S12(w, h), S0(p, c), S12(p, c)
    B0 = (w+u)*(1-p+v)
    B1 = H1*(1-p+v) + (w+u)*K1
    A = (dp*Qp*Qp/Mv)**0.25
    Y = (dp*Qp*Qp/Mv)**(1/3)
    a = 2*p + 4*6/(PI*PI*c*100**2)
    z = 2*math.sqrt(p/PI) + 4*5.66/(PI*PI*c*1000)
    orig = A*B1
    blk = A*A*(H1*(1-p)+K1*w) + 10*Y*u*v + A*(a*H1+z*u)
    tail = math.sqrt(Mv)*B0/(f*Mv-1)
    tot = min(orig, blk) + tail
    if parts:
        return tot, dict(orig=orig, blk=blk, tail=tail, B0=B0, B1=B1, u=u, v=v, H1=H1, K1=K1)
    return tot

def lam_line(w, h, p, c, r=None, weight='gcd', N=NS):
    # sum_{j != 0} |U^(j)| |P^(j)| * sqrt(gcd(j,r)/r)  (weight 'gcd'), or * sqrt(j) (weight 'sqrt'), line (1,-1)
    cu, cp = coefs(w, h), coefs(p, c)
    if weight == 'gcd':
        s = 2*math.fsum(cu[j-1]*cp[j-1]*math.sqrt(math.gcd(j, r)/r) for j in range(1, N+1))
        return s + 2/(PI*PI*N)          # |U^||P^| <= 1/(pi^2 j^2), weight <= 1
    s = 2*math.fsum(cu[j-1]*cp[j-1]*math.sqrt(j) for j in range(1, N+1))
    return s + 4/(PI*PI*math.sqrt(N))

def D2(g, Qm, tm, tp, rho, nu):
    return g*(max(0.0, 1-(0.1-2*rho-9/M)*tm)/(2*Qm) + tp/(2*M) + nu)


out = []
def say(*a):
    s = ' '.join(str(x) for x in a); out.append(s); print(s); sys.stdout.flush()
def least(fn, lo=1e11, hi=1e14):
    if not fn(hi): return None
    for _ in range(40):
        mid = math.sqrt(lo*hi)
        if fn(mid): hi = mid
        else: lo = mid
    return hi
DMAX = {1: 1, 3: 3, 4: 8, 7: 7, 8: 8, 9: 27}
rows = []
# projection rows: (name, margin, (w,h,p,c), d+, Q+, f)
for (Qm,Qp),(tm,tp),(w,h,p,c,rho,nu) in [((16,60),(1,13),(.075,.024,.052,.019,.003,.004)),((8,15),(1,13),(.090,.0099,.070,.009,.001,.003)),((1,60),(14,300),(.080,.019,.035,.020,.006,.014)),((4,4),(4,4),(.094,.0059,.082,.0054,.0005,.0008)),((5,7),(5,7),(.089,.010,.066,.011,.001,.002))]:
    rows.append((f'unit Q{Qm}-{Qp} t{tm}-{tp}', w-p, (w,h,p,c), 1, Qp, min(rho/Qp, nu/tp)))
rows.append(('unit (1,8)', .0899-.117*(.0999+.25), (.0899,.01,.117,.01), 1, 1, .00025))
for g in [3,4,7,8,9]:
    for base,rho,nu,(Qp,tp) in [((.086,.013,.073,.010),.003,.004,(60,13)),((.080,.019,.035,.020),.006,.014,(60,300))]:
        w,h,p,c = [g*x for x in base]
        rows.append((f'nonunit g={g} Q..{Qp} t..{tp}', w-p, (w,h,p,c), DMAX[g], Qp, min(rho/Qp, nu/tp)))
for g,(Qp,tp),(w,h,p,c,rho,nu) in [(3,(7,13),(.26,.039,.215,.03,.001,.002)),(4,(7,13),(.35,.049,.32,.03,.001,.002)),(9,(7,13),(.70,.10,.4,.10,.001,.002))]:
    rows.append((f'nonunit g={g} small box', w-p, (w,h,p,c), DMAX[g], Qp, min(rho/Qp, nu/tp)))
a0=.026; e1=1/(400*.0424); lam68=a0*(1-10*e1**2/6)-(1+10*e1**2/4)/(3*a0*80**2)
for name,(w,h,p,r),q,f,left in [('68 extraction',(.45,.14,.25,.065),1,.0424,'lam'),('68 long',(.78,.024,.736,.024),1,.00004,None),('68 short Q=3',(.56,.03,.52,.026),3,.00004,None),('68 short Q>=4',(.50,.09,.43,.05),80,.00001,None),('68 cross',(.06,.024,.03,.02),8,.00002,None),('68 interior',(.50,.09,.43,.05),1,.00002,None)]:
    rows.append((name, (w-p)*(lam68 if left else 1), (w,h,p,r), 7, q, f))
res = []
for name, marg, (w,h,p,c), dp, Qp, f in rows:
    lm = least(lambda mm: marg > err1(w,h,p,c,dp,Qp,f,Mv=mm))
    res.append((lm or 0, name, marg/err1(w,h,p,c,dp,Qp,f)))
# pass 1 unit (margin depends on m through e1)
w,h,p,c = .083999,.016,.047001,.012
def p1(mm):
    e = mm/(300*(mm/20-3)); Lm = .035-(PI**2/6)*.035*e**2-(1/(3*.035*3600))*(1+(PI**2/4)*e**2)
    return (w-p)*Lm > err1(w,h,p,c,1,1,1/20-2/mm,Mv=mm)
res.append((least(p1), 'pass1 g=1', None))
# zero-mode rows: mu>0 and resultant < m
for g in [3,4,7,8,9]:
    w,h,p,c = .085*g,.014*g,.89,.035
    f = min(.0005/7,.001/13)
    def zm(mm, g=g, w=w, h=h, p=p, c=c, f=f):
        mu = w*(1-p)-err1(w,h,p,c,DMAX[g],7,f,Mv=mm)
        if mu <= 0: return False
        J = .5294/mu
        return J**3*7**3*(13*g)*((13*g)**2+49*g**3) < mm
    res.append((least(zm), f'zero-mode g={g}', None))
def zu(mm):
    w,h,p,c=.088,.011,.5,.04
    mu = w*(1-p)-err1(w,h,p,c,1,7,min(.0005/7,.002/13),Mv=mm)
    return mu > 0 and (.5294/mu)**3*7**3*13*(169+49) < mm and (.5294/mu) < 19
res.append((least(zu), 'unit zero-mode (and J<19, keeps cube denominators <=7 argument)', None))
def z64(mm):
    w,h,p,c=.35,.049,.66,.035
    mu = w*(1-p)-err1(w,h,p,c,8,2,.00025,Mv=mm)
    return mu > 0 and (.5294/mu)**3*8*16*512 < mm
res.append((least(z64), 'PR64 handoff zero-mode', None))
for lm, name, ratio in sorted(res, key=lambda t: -t[0]):
    say(f'{name}: least m {lm:.3e}' + (f'; cost/margin at 1e14 = {ratio:.3f}' if ratio else ''))
open('least_m_b.out','w').write('\n'.join(out)+'\n')
