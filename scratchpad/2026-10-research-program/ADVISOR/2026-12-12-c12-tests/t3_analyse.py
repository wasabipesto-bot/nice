"""Analyse t3_phase_*.out against the advisor's claims: nonresonant (R > 16) long ends need g >= 3 (2Q + a|tau| <= H <= g),
g = 3 => tau = +-9 and 3|P; g = 4 => tau in {+-8, +-16(, +-24)} and 4|P; >= 95% have E_phase >= 0.75; N/m <= T_phase + 0.03.
Resonant (R <= 16) long ends: tau/Q should be a rational cube (x = lambda m + C/D)."""
import sys, ast, glob
from collections import Counter
rows = [ast.literal_eval(l) for f in sys.argv[1:] for l in open(f) if l.startswith('{')]
for r in rows: r["Rrel"] = r["R"] / ((r["b"]-1)//r["g"])
print("long ends (N >= 0.085 m):", len(rows), "bases", len({r['b'] for r in rows}))
def cube_ok(t, q):
    if t is None: return False
    for D in range(1, 40):
        for C in range(-200, 201):
            if q * C**3 == t * D**3: return True
    return False
for lab, sel in (("nonresonant Rrel>=1/64", lambda r: r['Rrel'] >= 1/64), ("resonant R<=3", lambda r: r['R'] <= 3)):
    S = [r for r in rows if sel(r)]
    print(f"\n== {lab}: {len(S)}")
    print(" g distribution:", sorted(Counter(r['g'] for r in S).items()))
    print(" (g, Q, tauQ) top:", Counter((r['g'], r['Q'], r['tauQ']) for r in S).most_common(15))
    for g in (3, 4):
        T = [r for r in S if r['g'] == g]
        if T:
            print(f" g={g}: n={len(T)}; tau values {sorted(Counter(r['tau'] for r in T).items())[:12]}; g|P share {sum(r['gP'] for r in T)/len(T):.2f}")
    if lab.startswith("non"):
        print(" g<=2 cases (claim: impossible asymptotically):", sum(r['g'] <= 2 for r in S))
        A = [r for r in S if r['Q'] == 1 and r['gP'] and r['g'] >= 3]
        print(" arithmetic-condition subset (Q=1, g|P, g>=3):", len(A))
        if A:
            print("  share E_phase >= 0.75:", sum(r['Ep'] >= 0.75 for r in A) / len(A))
            over = [r for r in A if r['Tp'] is not None and r['Nm'] > r['Tp'] + 0.03]
            print("  N/m > T_phase + 0.03:", len(over), "of", len(A))
            for r in over[:8]: print("   ", r)
        print(" sample of g<=2 nonresonant long ends:")
        for r in [r for r in S if r['g'] <= 2][:6]: print("   ", r)
    else:
        print(" tau/Q rational cube share:", sum(cube_ok(r['tauQ'], r['Q']) for r in S) / max(1, len(S)))
        bad = [r for r in S if not cube_ok(r['tauQ'], r['Q'])]
        for r in bad[:6]: print("   not-cube:", r)
