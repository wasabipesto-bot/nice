from fractions import Fraction as F
import math
def cdiv(p,q): return -((-p)//q)
def clog2(d): return (d-1).bit_length()
W={1:(0,0,0,1)}
for d in range(2,8):
    a,e,c,f=W[d-1]
    assert f>=d-1
    ed=4*e+2; ad=2*a+6*e+5+clog2(d)
    fd=max(2*f+4*e+4, d*(4*e+4)-ed, cdiv(d*(2*f+2*e+2),d-1)-ed)
    cd=max(2*a+6*e+3*f+c+11, d*(2*a+6*e+11)-ad, cdiv(d*(a+3*e+c+3*f+6),d-1)-ad)
    entries_f=(2*f+4*e+4, d*(4*e+4)-ed, cdiv(d*(2*f+2*e+2),d-1)-ed)
    entries_c=(2*a+6*e+3*f+c+11, d*(2*a+6*e+11)-ad, cdiv(d*(a+3*e+c+3*f+6),d-1)-ad)
    W[d]=(ad,ed,cd,fd)
    print(d,W[d],'g=',2*ed+fd,'fent',entries_f,'cent',entries_c, 'closed f',(d-1)*ed+2*d, 'e closed',F(2,3)*(4**(d-1)-1))
    # also check 2a+c+4 and f>=e, f>=d
    print('  2a+c+4=',2*ad+cd+4,'f>=e',fd>=ed,'f>=d',fd>=d)
# my own derivation for d=2 from W1 alternative: thresholds
