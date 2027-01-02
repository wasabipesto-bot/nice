"""Referee B, pull request 362. The chain clean units -> intervals -> volume on the model units of units.py.
For an omitted set D (#D = floor(3B/10)): #clean (units whose square and cube labels avoid D) against the
360 bound #pool - 2#D and against 0.015B; every clean interval inside E (labels = floors, checked in
units.py); sum of clean interval lengths >= #clean/(4B); and vol(E) for the same D from the exact cells.
Adversaries: (a) unit-killing: letters that are labels of two units (one square, one cube) first;
(b) the measure greedy of large.py (top letters by w(a)).
Usage: python3 chain.py B
"""
import os
import sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from decimal import Decimal
from units import model
from cells import cells


def main(B):
    Bd = Decimal(B)
    units, _ = model(B)
    k = (3 * B) // 10
    labs = [(int(s[0]), int(c[0]), (s[0] / Bd).sqrt(), (s[1] / Bd).sqrt()) for (_, _, s, c) in units]
    cs = cells(B)
    w = {}
    for (l, r, x, y) in cs:
        w[x] = w.get(x, 0) + (r - l)
        w[y] = w.get(y, 0) + (r - l)
    cnt = {}
    for (x, y, _, _) in labs:
        cnt[x] = cnt.get(x, 0) + 1
        cnt[y] = cnt.get(y, 0) + 1
    advs = {
        "unit-killing": sorted(cnt, key=lambda a: (-cnt[a], a))[:k],
        "measure-greedy": sorted(w, key=lambda a: -w[a])[:k],
    }
    for name, Dl in advs.items():
        D = set(Dl)
        clean = [u for u in labs if u[0] not in D and u[1] not in D]
        mass = sum(u[3] - u[2] for u in clean)
        vol = sum(r - l for (l, r, x, y) in cs if x != y and x not in D and y not in D)
        print(f"B={B} adversary={name} #D={len(D)} #pool={len(labs)} #clean={len(clean)} "
              f"(#pool-2#D={len(labs) - 2 * len(D)}, 0.015B={0.015 * B}) "
              f"clean mass={mass:.6f} >= #clean/(4B)={Decimal(len(clean)) / (4 * Bd):.6f}: "
              f"{mass >= Decimal(len(clean)) / (4 * Bd)}; vol(E)={vol:.6f} >= clean mass: {vol >= mass}",
              flush=True)


if __name__ == "__main__":
    main(int(sys.argv[1]))
