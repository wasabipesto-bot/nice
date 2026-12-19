# Exact/directed check of the final inequality of PROOF.md section 1 (PR 94), referee B.
from fractions import Fraction as Fr
from math import isqrt
PI_LO, PI_HI = Fr(314159265358,10**11), Fr(314159265359,10**11)
def sin_lo(x):  # x in [0,pi/2], x Fraction; Taylor lower bound x - x^3/6 + x^5/120 - x^7/5040
    return x - x**3/6 + x**5/120 - x**7/5040
def sqrt_up(q, prec=10**12):  # upper bound of sqrt(q)
    n = q.numerator*prec*prec//q.denominator
    r = isqrt(n)+1
    return Fr(r, prec)
def sqrt_lo(q, prec=10**12):
    n = q.numerator*prec*prec//q.denominator
    return Fr(isqrt(n), prec)
M = 16_000_000
w = Fr(24,1000); a = Fr(499,1000)
E = -(-M//10); T = (E-5)//2
print("E",E,"T",T, "T>=M/20-3", T >= Fr(M,20)-3)
S = sqrt_up(Fr(M))/T  # sqrt(M)=4000 exactly
assert isqrt(M)**2 == M
S = Fr(4000, T)
print("S", float(S), S == Fr(4000,799997))
# side conditions
print("a+5w<1:", a+5*w < 1, " 1/w+5/a<53:", 1/w+5/a < 53, float(1/w+5/a))
print("image length 5*.1<=.5; piece length (.1-20/M)/2 >= 2w:", (Fr(1,10)-Fr(20,M))/2 >= 2*w)
# tail constant (5): (2/3)*sum <= 53/(4B) -> sum <= 159/(8B); need 1-1/pi > 2/3
print("1-1/pi>2/3:", 1-1/PI_LO > Fr(2,3), " 159/8 <=20:", Fr(159,8) <= 20)
# n != 0 cost: for |n|<=324: sqrt(|n|/M) + 1/(4 sqrt T) <= S
extra = 1/(4*sqrt_lo(Fr(T)))
print("|n|=324:", float(sqrt_up(Fr(324,M)) + extra), "<= S", sqrt_up(Fr(324,M)) + extra <= S)
cost_n = S + (Fr(18*20,324) + Fr(20,18))/4000
print("cost n!=0 =", float(cost_n), "< .00556", cost_n < Fr(556,100000))
# n=0 row
H1_lo = a * (sin_lo(a*PI_LO))**2 / (a*PI_HI)**2   # sin(a pi) increasing on [0,pi/2], a<1/2
print("H(1) >=", float(H1_lo), "> .20", H1_lo > Fr(1,5))
def run(t0, m=M, verbose=False):
    E = -(-m//10); T = (E-5)//2
    c1 = (Fr(m, 2*t0*T))**2     # Fejer bound at xi=+-1: 1/(4 T^2 ||X/m||^2)
    S = Fr(isqrt(m)+1, T)
    rest = w*(1 - a - 2*(1-min(c1,1))*H1_lo)
    main = w*a
    costn = S + (Fr(18*20,324)+Fr(20,18))/4000
    margin = main - rest - costn
    return c1, margin
c1, mg = run(21)
print("t0=21 at M: c1 =", float(c1), "(<.23:", c1 < Fr(23,100), ") margin =", float(mg))
print("paper's line: w(2a-1+.308) =", float(w*(2*a-1+Fr(308,1000))))
for t0 in range(10,22):
    print("t0",t0,"margin",float(run(t0)[1]))
