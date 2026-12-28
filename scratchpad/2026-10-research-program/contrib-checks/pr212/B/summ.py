# summarise run outputs (text parsing only)
import re, sys, math
cur = None
for line in open(sys.argv[1]):
    m = re.match(r"COUNTS p=(\d+) Q=(\d+) b=(\d+) s=(\d+) N=(\d+) (\w+)", line)
    if m: cur = m.groups(); continue
    m = re.match(r"\s+w=(\S+) \|I\|=(\d+).*NL=(\d+) P\(L\)=(\S+) model=(\S+)", line)
    if m and cur:
        w, nI, NL, PL, model = m.groups(); NL = int(NL); rows = []; tvs = None; joints = []; continue
    if cur and "j0:P(W)" in line:
        rs = [float(x) for x in re.findall(r"r=([0-9.na]+)", line) if x != 'nan']
        pw = [float(x) for x in re.findall(r"P\(W\)=([0-9.]+)", line)]
    if cur and line.strip().startswith("TV("):
        tvs = [float(x) for x in re.findall(r"\b0\.\d+", line.split(":")[1].split("(")[0])]
    m = re.match(r"\s+Jp=\s*(\d+) joint=(\d+) prod=(\S+) allW=(\S+) M2=(\d+)", line)
    if m and cur:
        joints.append(tuple(m.groups()))
    m = re.search(r"violations of E∩W\[:k\]=∅: (\d+)", line)
    if m and cur:
        p, Q, b, s, N, kind = cur; s = int(s)
        if NL < 20: continue
        dev = max(abs(r - 1) for r in rs[:-1]) if len(rs) > 1 else float('nan')
        exp_tv = 0.4 * math.sqrt(int(b) / NL)
        # joint at Jp = s-1 (deepest position only) and at the deepest Jp with expected >= 20
        sel = [j for j in joints if float(j[3]) >= 20]
        jj = sel[-1] if sel else joints[1]
        print(f"({p},{Q}) s={s} {kind[:4]} w={w} |I|={nI} NL={NL} P(L)/model={float(PL)/float(model):.3f} "
              f"P(W_top)={pw[-1]:.3f} vs |I|/b={int(nI)/int(b):.3f}; max|r_j-1| (j<s-1)={dev:.3f}; "
              f"maxTV={max(tvs):.3f} vs indep~{exp_tv:.3f}; joint Jp={jj[0]}: {jj[1]} vs {float(jj[3]):.1f} (M2 {jj[4]}); M3 viol={m.group(1)}")
