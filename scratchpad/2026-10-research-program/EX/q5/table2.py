# Rows of the second-search table from opt2 output. usage: python3 table2.py run2-*.out
import sys, re
for fn in sys.argv[1:]:
    blocks = open(fn).read().split("\nb=")
    for blk in blocks:
        if not blk.strip() or "Phi" not in blk: continue
        blk = blk if blk.startswith("b=") else "b=" + blk
        h = re.search(r"b=(\d+) k=(\d+) S=(\S+) c=(\S+)", blk)
        phi = float(re.search(r"Phi = prod F = (\S+)", blk).group(1))
        m = re.search(r"best=(\S+) \(a=(\d+)\)  E_F=best/Phi=(\S+)  null gain G=(\S+) sd_G=(\S+)", blk)
        best, a, ef, G, sdG = float(m.group(1)), m.group(2), float(m.group(3)), float(m.group(4)), float(m.group(5))
        st = float(re.search(r"RUN2 a=%s start=(\S+)" % a, blk).group(1))
        c3 = re.search(r"C3 gains: mean=(\S+) sd=(\S+)  \(real gain (\S+)\)", blk)
        c3s = "%+.1e (%.1e)" % (float(c3.group(3)) - float(c3.group(1)), float(c3.group(2))) if c3 else "not run"
        print("| %s | %s | %s; %s | %s | %.5f | %.5f | %.5f | %.3f | %.2e | %.1e | %s |" % (
            h.group(1), h.group(2), h.group(3), h.group(4), a, st, best, phi, ef, G, sdG, c3s))
