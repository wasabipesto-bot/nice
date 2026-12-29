from fractions import Fraction as F

def Kn(n):
    T = 2*(n+1)
    br = (F(3,2)**T - 1)
    inner = 8*br*T + 4 + 6*n*n + 2*n + 1
    return inner * (F(4,3)**(2*n+1))

def Cn(n):
    K = Kn(n)
    return 3*n*(K+1) + 4*n*n*(9**(n+1) + n + 1)

def floorlog10(x):
    # x positive Fraction -> floor(log10(x)) exactly
    num, den = x.numerator, x.denominator
    e = 0
    # bring to >=1
    while num < den:
        num *= 10; e -= 1
    while num >= 10*den:
        den *= 10; e += 1
    return e

for n in (1,2,800,1129):
    K = Kn(n); C = Cn(n)
    print(f"n={n}: floorlog10 K={floorlog10(K)}  floorlog10 C={floorlog10(C)}")

# explicit bracket checks at n=800
K = Kn(800); C = Cn(800)
print("K800 in (1e486,1e487)?", (10**486 <= K < 10**487))
print("C800 in (1e770,1e771)?", (10**770 <= C < 10**771))
# which term dominates C_n at 800
K = Kn(800)
termK = 3*800*(K+1)
termD = 4*800*800*(9**801 + 801)
print("floorlog10 termK(3n(K+1))=", floorlog10(F(termK)))
print("floorlog10 termD(4n^2 9^{n+1})=", floorlog10(F(termD)))
print("floorlog10 9^801=", floorlog10(F(9**801)))
# compare K800 to 9^801
print("floorlog10 K1129=", floorlog10(Kn(1129)), " floorlog10 C1129=", floorlog10(Cn(1129)))
