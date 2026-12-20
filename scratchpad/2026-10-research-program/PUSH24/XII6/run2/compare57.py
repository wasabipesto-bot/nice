"""run2: at the 57 sampled bases, bridge E..J lines vs c12x J lines (comparison mode), and nice/bad counts."""
import glob, re, os, sys
d = sys.argv[1]
nb = same = 0; diff = []; ej = 0; nice_b = nice_x = nice_l = 0; bad = 0
for f in sorted(glob.glob(os.path.join(d, "sb_*.out"))):
    b = re.search(r"sb_(\d+)\.out", f).group(1)
    br = open(f).read().split("\n"); xs = open(os.path.join(d, "sx_%s.out" % b)).read().split("\n")
    xl = open(os.path.join(d, "sl_%s.out" % b)).read().split("\n")
    E = sorted("J %s %s %s" % tuple(l.split()[1:3] + l.split()[4:5]) for l in br if l.startswith("E ") and l.split()[3] == "J")
    J = sorted(l for l in xs if l.startswith("J "))
    nb += 1; ej += len(E)
    if E == J: same += 1
    else: diff.append(b)
    for l in br:
        if l.startswith("S "):
            nice_b += int(re.search(r"nice=(\d+)", l).group(1)); bad += int(re.search(r"bad=(\d+)", l).group(1))
    for l in xs:
        if l.startswith("S "): nice_x += int(re.search(r"nice=(\d+)", l).group(1))
    for l in xl:
        if l.startswith("S "): nice_l += int(re.search(r"nice=(\d+)", l).group(1))
print("bases %d; J lines identical at %d (%d E..J lines); differing: %s" % (nb, same, ej, diff or "none"))
print("nice: bridge %d, c12x cmp %d, c12x lean %d; bridge bad %d" % (nice_b, nice_x, nice_l, bad))
