import sys; sys.path.insert(0, ".")
from rig import *
half = D("0.5")
def ok(tau, M):
    r, c, n = certU3(M, AL, 24, PROF_V); return (r + c * DbarU(tau, M, AL) + n).hi < half
for tau, Mc in ((11, 40292185), (13, 27908346), (14, 23825265), (16, 18214206), (17, 16286252), (19, 13562574), (20, 12610727), (22, 11272682)):
    pts = (Mc + 1, Mc + 1000, 2 * Mc, 44184955, 10 ** 8, 10 ** 9, 10 ** 11)
    print("B tau=%d later points:" % tau, " ".join("%d:%s" % (M, "ok" if M < Mc or ok(tau, M) else "FAIL") for M in pts), flush=True)
for M in (10819337, 10820336, 15000000, 25000000, 44184955, 10 ** 9):
    r, c, n = certU3(M, AL, 24, PROF_V)
    bad = [t for t in range(23, 401) if not (r + c * DbarU(t, M, AL) + n).hi < half]
    v400 = I.q((1 / ((AL - F(6, 3 * 5333334)) * 400)) ** 2)
    print("B(a) at M=%d: uncertified tau in 23..400: %s; v400 ok: %s" % (M, bad, (r + c * v400 + n).hi < half), flush=True)
