# Check (3): boundX and its pieces, and every closed fact of `Cert k`, recomputed from the auditor's transcription.
import sys
from fractions import Fraction
sys.path.insert(0, sys.argv[1] if len(sys.argv) > 1 else '.')
from aud_defs import K

for k in [25, 26, 27, 29, 30, 31, 33, 34, 35, 37, 38]:
    P = K(k)
    bp = P.boundX_parts()
    ratio = Fraction(bp['boundX'], P.b)
    ok = 3 * P.b <= 4 * bp['boundX']
    sd, bg, hd = P.side(), P.big(), P.head()
    t1 = 0 <= P.bT1hi
    print(f"k={k} b={P.b} jj={P.jj} mm={P.mm} ss={P.ss} VV={P.VV} v0={P.v0} v2={P.v2} aa={P.aa} cc={P.cc} cstar={P.cstar}")
    print(f"   |rowsS|={bp['nS']} |rowsC,r%4 in 1,2|={bp['n12']} |rowsC,r>=1|={bp['n1']} Lam={P.Lam} "
          f"old=ss*(...)-3Lam={bp['old']} T00={bp['t00']} T23={bp['t23']} boundX={bp['boundX']}")
    print(f"   boundX/b={float(ratio):.5f} old/b={bp['old']/P.b:.5f}  cnt 3b<=4boundX: {ok}  t1 0<=bT1hi: {t1} (bT1hi={P.bT1hi})")
    print(f"   Side all={all(sd.values())} fails={[x for x, v in sd.items() if not v]}  "
          f"Big all={all(bg.values())} fails={[x for x, v in bg.items() if not v]}  "
          f"HeadOK all={all(hd.values())} fails={[x for x, v in hd.items() if not v]}")
    print(f"   Cert(k) all fields true: {all(sd.values()) and all(bg.values()) and all(hd.values()) and t1 and ok}")
