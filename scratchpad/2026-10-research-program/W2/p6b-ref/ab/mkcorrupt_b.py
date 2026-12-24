# Build test inputs for verify_b.py from the author's files (read only): good.txt (first 5 CERT lines + the CERTP fix
# line) and bad.txt with one deliberate corruption per class. usage: python3 -I mkcorrupt_b.py CERTFILE FIXFILE OUTDIR
import sys, os
cert, fix, out = sys.argv[1:4]
L = [l.rstrip("\n") for l in open(cert) if l.startswith("CERT ")][:5]
F = [l.rstrip("\n") for l in open(fix) if l.startswith("CERTP ")][0]
open(os.path.join(out, "good.txt"), "w").write("\n".join(L + [F]) + "\n")
bad = []
h, e, d = L[0].split("|"); ds = d.split(); ds[0] = str(int(ds[0]) + 1)
bad.append(h + "|" + e + "| " + " ".join(ds))                       # 1: one determinant off by one
t = L[1].split(" "); t[2] = str(int(t[2]) + 1); bad.append(" ".join(t))  # 2: r changed (not a root, or another class)
h, e, d = L[2].split("|"); ex = e.split(";"); ex[0] = " " + " ".join(ex[0].split()[1:]) + " "
bad.append(h + "|" + ";".join(ex) + "|" + d)                         # 3: one row too many in subset 1
bad.append(L[3]); bad.append(L[3])                                   # 4: duplicate line
bad.append(L[4])                                                     # 5: good
hp = F.split("|"); hp[3] = " 2:1:363"; bad.append("|".join(hp))       # 6: CERTP with a false prime list
open(os.path.join(out, "bad.txt"), "w").write("\n".join(bad) + "\n")
print("classes:", [" ".join(l.split()[1:3]) for l in L], "fix:", " ".join(F.split()[1:3]))
