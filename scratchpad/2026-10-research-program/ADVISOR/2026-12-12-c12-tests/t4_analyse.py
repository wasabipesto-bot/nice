"""Per (g, Q, |tau|): count, max N/m, the advisor's limiting bound (g-2Q)/|tau| (0 or negative = 'impossible');
split by resonance class: res (R <= 3), mid, nonres (Rrel >= 1/64, i.e. R at least (m/g)/64)."""
import sys, ast
from collections import defaultdict
rows=[ast.literal_eval(l) for f in sys.argv[1:] for l in open(f) if l.startswith('{')]
print("rows",len(rows),"bases",len({r['b'] for r in rows}))
def cls(r):
    if r['R']<=3: return 'res'
    if r['Rrel']>=1/64: return 'nonres'
    return 'mid'
T=defaultdict(list)
for r in rows: T[(cls(r),r['g'],r['Q'],abs(r['tauQ']) if r['tauQ'] else None)].append(r)
print(f"{'class':7} {'g':>3} {'Q':>2} {'|tau|':>5} {'n':>5} {'maxN/m':>7} {'bound':>7}  worst (b,x,end)")
for k in sorted(T,key=lambda k:(k[0],k[1],k[2] or 0,k[3] or 0)):
    S=T[k]; w=max(S,key=lambda r:r['Nm']); bd=S[0].get('bound')
    flag=' EXCEEDS' if bd is not None and w['Nm']>bd+0.005 else ''
    print(f"{k[0]:7} {k[1]:>3} {str(k[2]):>2} {str(k[3]):>5} {len(S):>5} {w['Nm']:7.4f} {str(bd):>7}  {(w['b'],w['x'],w['end'],w['R'],w['Rrel'])}{flag}")
