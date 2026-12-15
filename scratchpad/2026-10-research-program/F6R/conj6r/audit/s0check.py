# auditor: at s = 0 the program evaluates head + (b^E-1)/p + (h + p T_0) b^m + (z + p T_last), not root
import sys
sys.argv = ["x"]
src = open("run_prog.py").read().replace("if __name__ == \x27__main__\x27:", "if False:")
exec(src)
prog = load_prog("prog.txt")
for k in (3, 5, 6, 7, 9, 10, 11, 13, 17):
    r, P = root(k)
    pp, mm = P["pp"], P["mm"]
    T0 = third(pp, P["aa"] - P["kap0"] - 3 * P["hh"] ** 2)
    TL = third(pp, 1 - P["ss"] - P["kap2"] - mm * P["v2"] - P["bet"] - P["cc"] + 3 * P["zz"] ** 2)
    pred = P["cstar"] * pp ** 2 * 2 ** (k * nsub(P["LL"], 3)) + (2 ** (k * P["EE"]) - 1) // pp \
        + (P["hh"] + pp * T0) * 2 ** (k * mm) + (P["zz"] + pp * TL)
    out = run(prog, [2 ** k])[0][0]
    print(k, "s =", P["ss"], "output == predicted two-term Horner:", out == pred, " == root:", out == r)
