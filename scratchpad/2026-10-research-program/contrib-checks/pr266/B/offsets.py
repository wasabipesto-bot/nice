# Referee B, pull request 266: offset pattern of the six letters at j = 3, a0 = 2 (why two table rows have E = total).
from collections import Counter
import importlib.util
spec = importlib.util.spec_from_file_location('refb_enum', 'enum.py')
E = importlib.util.module_from_spec(spec); spec.loader.exec_module(E)
path, mass = E.path, E.mass
for (p, R) in [(13, 4), (23, 3), (11, 3), (17, 4)]:
    j = 3; c = pow(R**j, -1, p**j); live = Counter(); dead = Counter()
    for k in range(p**(j - 1)):
        L = path(p, R, j, c, 2 + p * k)
        key = tuple(x % R for x in L)
        (live if mass(p, R, L) > 0 else dead)[key] += 1
    print('p=%d R=%d offsets (square,cube per position) live %s dead %s' % (p, R, dict(live), dict(dead)))
