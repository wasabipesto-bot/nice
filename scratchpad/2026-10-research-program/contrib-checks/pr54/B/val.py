import sys; sys.path.insert(0, sys.argv[2])
from truth46 import J, K
i = int(sys.argv[1]); m = 9 << i; b = m + 1
for x in range(1, m):
    print(x, J(x, b), K(x, b))
