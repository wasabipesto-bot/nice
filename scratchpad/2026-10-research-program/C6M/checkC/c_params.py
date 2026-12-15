# print the k=31 parameters (no n) for c31.c, using the same formulas as c_bigint.build
import sys
k = int(sys.argv[1]); b = 1 << k; p = b-1; caseA = (k % 4 == 1)
L = (b+3)//5; E = L-3; h = -(-7*p//30)+4; d = p//10-4; M = E-3*h+3*d
inv = lambda x: pow(x % p, p-2, p)
A = (-3*h*h*inv(2) + 3*h*inv(2) - inv(8)) % p
B = (-3*d*d*inv(2) - 3*d*inv(2) - inv(8)) % p
C = (6*h*d + 3*h*E + E*(E-1)//2 + (M+1)**2*inv(4)) % p
J = (C+B-2*A-2)*inv(9) % p; T = ((B-A-1)*inv(3) - J) % p
print(p, E, h, d, M, J, T)
