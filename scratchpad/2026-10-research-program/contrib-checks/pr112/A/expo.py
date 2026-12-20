# PR 112 referee A: exponent bookkeeping of PROOF.md (2) (4) (6) and section 4, exact rationals.
# Everything as exponents of b (log_b), with log2 b = Lb a free parameter; claims checked for all Lb >= threshold.
from fractions import Fraction as F
import math

out = []
def say(*a):
    s = " ".join(str(x) for x in a); out.append(s); print(s)

# (4): constants from C10 Prop 4.5 via Q' = Q (b-1)^3.
# cubic: ||a3 - r3|| <= E M^-3 <= 64 b^4 E b^-w3, E = 2^711 T^232
# quadratic: <= 13 b E M^-2 <= 13*16 b^4 E b^-w2 = 208 b^4 E b^-w2
say("(4) 64 <= 2^8:", 64 <= 2**8, " 208 <= 2^8:", 208 <= 2**8, " -> V_T = 2^719 b^4 T^232 ok")
say("(4) (b-1)+3 n1/M < b + 12 b = 13 b using n1 < 4bM: ok symbolically")
say("    Q' = Q (b-1)^3 <= 2^240 T^78 b^3 = Q_T: ok")

# (6): p_T + s_T <= 14 + 388 log_b T.
# p_T = ceil(log_b(2 Q_T^2)) <= 1 + (481)/Lb + 6 + 156 lt ; s_T = ceil(log_b(2V_T+1)) <= 1 + log_b(3 V_T)
#     = 1 + (log2(3)+719)/Lb + 4 + 232 lt   (2V+1 <= 3V since V >= 1)
# sum <= 12 + (1200 + log2 3)/Lb + 388 lt.  need (1200+log2 3)/Lb <= 2
thr6 = (1200 + math.log2(3)) / 2
say("(6) p_T+s_T <= 14+388 log_b T holds once log2 b >=", thr6, "(exact need: log2 b >= 600 + log2(3)/2)")

# G <= b^(1/900): rigorous upper bound G <= 2*(floor(b^d)+1) + 2 b^d (1 + ln(b/2)), d = 1/1000
# (g = 1 for min(a,b-1-a) <= b^d: at most 2(b^d+1) labels; otherwise sum of b^d/j over j > b^d on each side
#  <= b^d * (ln(b/2) - ln(b^d) + 1/b^d) <= b^d (1 + ln(b/2)).)
def Gbound_log(x):  # x = ln b; returns ln of the upper bound (computed in logs, valid for x >= 1000)
    # 2(bd+1) + 2 bd (1 + x - ln 2) <= 2 bd (3 + x)  when bd >= 1
    return math.log(2) + x/1000 + math.log(3 + x)
lo, hi = 1000.0, 1e9
for _ in range(200):
    mid = (lo+hi)/2
    if Gbound_log(mid) <= mid/900: hi = mid
    else: lo = mid
say("G <= b^(1/900) once ln b >=", round(hi, 1), "i.e. log2 b >=", round(hi/math.log(2)), "(asymptotic only)")
# check monotone beyond: sample
ok = all(Gbound_log(x) <= x/900 for x in [hi*(1+i/10) for i in range(1, 200)])
say("   and stays true on a sample beyond:", ok)

# Section 4 choices.
def check(A, k):
    R = math.ceil(10*(A+k+1)); K = 4+78*R; Vs = 5+232*R
    # D = ceil(K log2 b) + 2K + Vs + 2R + 10
    res = {}
    # Q_T <= b^K at T=b^R: 2^240 b^(3+78R) <= b^(4+78R) iff log2 b >= 240
    res['QT'] = 240
    # V_T <= b^Vs: 2^719 b^(4+232R) <= b^(5+232R) iff log2 b >= 719
    res['VT'] = 719
    # p_T <= D: p_T <= 7 + 156 R + ceil-slack: p_T = ceil(log_b(2^481 b^(6+156R))) <= 7+156R if log2 b >= 481
    assert 7+156*R <= 2*K + Vs + 2*R + 10
    # s_T <= D: s_T <= ceil(log_b(3*2^719 b^(4+232R))) <= 5+232R if log2 b >= 721
    assert 5+232*R <= Vs + 2*K + 2*R + 10
    # smooth case: ||b^i alpha|| <= b^i V_T b^-w <= b^(Vs - D - 1) for D <= i <= w-D-1; interior difference
    # <= (#interior <= b) * 4 pi b * b^(Vs-D-1) = 4 pi b^(1+Vs-D); need <= b^(-2R):
    # 1 + Vs - D <= 1 + Vs - (K Lb + 2K + Vs + 2R + 10) = -K Lb - 2K - 2R - 9 ; 4pi <= b^(K Lb + 2K + 9) trivially
    # non-smooth: 1/(2b) - b^(Vs-D-1) >= 1/(3b) iff b^(Vs-D) <= 1/6: Vs - D <= -2K-2R-10-K Lb: fine for b>=2
    # small sums: per group 32 b^k G^(28+776 log_b(2T)) / T with G <= b^(1/900):
    #   <= 32 * 2^(776/900) b^(k + 28/900) T^(-(124/900)); sum over T = b^R 2^l:
    #   total <= 32*2^(776/900)/(1-2^(-124/900)) * b^(k + 28/900 - 124 R/900)
    e_small = F(k) + F(28, 900) - F(124*R, 900)
    # large sums: 32 b^(-2R) G^(28+776R) <= 32 b^(-2R + (28+776R)/900)
    e_large = F(-2*R) + F(28+776*R, 900)
    const_small = 32*2**(776/900)/(1-2**(-124/900))
    return R, K, Vs, e_small, e_large, const_small

worst_small = None; worst_large = None
for A in range(1, 201):
    for k in range(0, 201):
        R, K, Vs, es, el, cs = check(A, k)
        ms = -A - es  # margin: need es < -A
        ml = -A - el
        assert ms > 0 and ml > 0, (A, k)
        if worst_small is None or ms < worst_small[0]: worst_small = (ms, A, k)
        if worst_large is None or ml < worst_large[0]: worst_large = (ml, A, k)
say("Section 4 margins over 1<=A<=200, 0<=k<=200 (exponent of b by which the bound beats b^-A):")
say("  small sums: min margin", worst_small[0], "=", float(worst_small[0]), "at A,k =", worst_small[1:], "(const", round(check(1,0)[5],1), ")")
say("  large sums: min margin", worst_large[0], "=", float(worst_large[0]), "at A,k =", worst_large[1:])
# general A,k (real A>=1): R >= 10(A+k+1):
# small margin = -A - k - 28/900 + 124 R/900 >= -A-k-28/900 + (1240/900)(A+k+1) = (340/900)(A+k) + 1212/900 > 0
# large margin = -A + 2R - (28+776R)/900 = -A + (1024 R - 28)/900 >= -A + (10240(A+k+1) - 28)/900 > 0
say("  symbolic for every real A>=1, k>=0: small margin >= (340/900)(A+k) + 1212/900; large >= (9340A+10240k+10212)/900")
# Section 5 uses A = 3, k = 0
R, K, Vs, es, el, cs = check(3, 0)
say("Section 5 (A=3,k=0): R =", R, " K =", K, " V* =", Vs, " D = ceil(%d log2 b) + %d" % (K, 2*K+Vs+2*R+10),
    " small-sum exponent", es, "=", float(es), " large-sum exponent", el, "=", float(el))
# where does b^-3 total kick in: small: const * b^es <= b^-3 /2 ; large: 32 b^el <= b^-3/2
lb_small = (math.log2(2*cs)) / float(-3 - es)
lb_large = math.log2(64) / float(-3 - el)
say("  sum_y R_y <= b^-3 needs (with G <= b^(1/900)) log2 b >= ", round(lb_small, 2), "(small),", round(lb_large, 2), "(large); binding is the G threshold above")
d_coef = 4*K
say("  edge positions d = 4D ~ %d log2 b; for (1) need d < min m_i >= b^(999/1000)" % d_coef)
# (2): hypothesis min(p,1-p) >= 2 b^-d: partition condition for I (J=1) and complement (J<=2)
say("(2) I: J b/|I| = 1/p <= b^d/2 <= b^d; complement: 2/(1-p) <= b^d: ok")
open("expo_out.txt", "w").write("\n".join(out) + "\n")
