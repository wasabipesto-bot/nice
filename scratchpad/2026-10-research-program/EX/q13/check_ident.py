# Check the exact identities (SOS1), (SOS2)/(Schatten) and the diagonal relation of EX/Q-CORNERS.md §1
# on random unimodular complex families, several (b, L, D).
import sys, random
sys.path.insert(0, __file__.rsplit('/', 1)[0])
from corners import *

cases = [(3, 5, 1), (3, 6, 1), (5, 5, 1), (3, 7, 2)]
rng = random.Random(13)
for (b, L, D) in cases:
    P = setup(b, L, D)
    for trial in range(2):
        phi, psi = randfam(P, rng, 'cx')
        arr = farray(P, phi, psi)
        aB = avgB(P, arr)
        Qs = Qsym(P, arr)
        Qc, th = Qschatten(P, arr, want_theta=True)
        Q1 = Qsos1(P, arr)
        wr, ws = weights(P)
        Jr = sum(float(wr[r]) * (P['N0'] - r) for r in range(1, P['R']))
        dg = diag(P); Om = omega(P); N0 = P['N0']
        e1 = abs(Qs - Qc) / Qs
        e2 = abs(Qs - (dg + 2*Om*N0*aB.real)) / Qs
        e3 = abs(Om*N0*aB - (Q1 - Jr)) / Qs
        # Schatten sandwich: N0^-1 sum theta^2 <= Q/(RS N0) <= E^pi theta   (interior m: hs = RS)
        RS = P['R']*P['S']
        Qn = Qc / (RS * N0)
        lo = sum(t*t for hs, t in th) / N0   # sigma1^4 = theta^2 (RS)^2 <= ||G_m||_S4^4
        up = sum(hs * t for hs, t in th) / (RS * N0)
        print(f"b={b} L={L} D={D} trial={trial}: avgB={aB.real:+.6f} (imag {aB.imag:+.1e}) "
              f"|Qsym-Qschatten|/Q={e1:.1e} |Qsym-(Diag+2 Om N0 avgB)|/Q={e2:.1e} |SOS1|/Q={e3:.1e} "
              f"sandwich {lo:.5f} <= {Qn:.5f} <= {up:.5f}  lowerbound avgB >= {-dg/(2*Om*N0):+.4f}")
