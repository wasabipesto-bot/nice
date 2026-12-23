"""P4T: analysis of runs A (exhaustive, out_A_<b>.txt), B (sampled, out_B_<b>.txt) and the model controls
(out_M_<b>.txt), following PROTOCOL.md.  rho(p) = Pr(E | digit_p in J)/Pr(E); z against rho = 1 (binomial).
Classes: TOP_d^e (top-distance d), BOT_k^e (level k-1), MID (top- and bottom-distance >= 3 for A, >= 10 for B).
Usage: python3 analyze.py <dir>"""
import sys, os, re, math, glob
from collections import defaultdict

def parse(fn):
    J = {}; P = defaultdict(list); H = defaultdict(list); head = None
    for line in open(fn):
        if line.startswith("b="): head = line.strip()
        elif line.startswith("J "):
            m = re.match(r"J (\S+) q=(\d+) labels([\d ]+)\| N=(\d+) NE=(\d+) PrE=(\S+) Pmodel=(\S+) ratio=(\S+)", line)
            J[m.group(1)] = dict(q=int(m.group(2)), N=int(m.group(4)), NE=int(m.group(5)), Pm=float(m.group(7)),
                                 ratio=float(m.group(8)), labels=m.group(3).split())
        elif line.startswith("P "):
            m = re.match(r"P (\S+) e=(\d) t=(\d+) dtop=(\d+) Np=(\d+) NEp=(\d+)", line)
            P[m.group(1)].append(tuple(int(m.group(i)) for i in range(2, 7)))
        elif line.startswith("H ") and "blocks=0" not in line:
            m = re.match(r"H (\S+) e=(\d) t=(\d+) dtop=(\d+) blocks=(\d+) med=(\S+) p05=(\S+) p95=(\S+) min=(\S+) max=(\S+) zmax=(\S+)", line)
            H[m.group(1)].append(dict(e=int(m.group(2)), t=int(m.group(3)), d=int(m.group(4)), n=int(m.group(5)),
                                      med=float(m.group(6)), p95=float(m.group(8)), mx=float(m.group(10)), z=float(m.group(11))))
    return head, J, P, H

def rho(Np, NEp, pE):
    if Np == 0 or NEp == 0 and Np * pE < 5: return None, None
    r = NEp / Np / pE; z = (NEp - Np * pE) / math.sqrt(Np * pE * (1 - pE))
    return r, z

def classes(Pl, pE, big):
    out = {}; mids = []
    dmax = 8 if big else 4; bmax = 4 if big else 2; mcut = 10 if big else 3
    for (e, t, d, Np, NEp) in Pl:
        r, z = rho(Np, NEp, pE)
        if r is None: continue
        if d <= dmax: out[f"TOP{d}^{e}"] = (r, z)
        if t + 1 <= bmax: out[f"BOT{t+1}^{e}"] = (r, z)
        if d >= mcut and t + 1 >= mcut: mids.append((r, z))
    return out, mids

def main(dirn):
    lines = []
    pr = lambda s: lines.append(s)
    verdict_data = defaultdict(dict)   # (run, b) -> J -> data
    for kind in ["A", "B", "M"]:
        files = sorted(glob.glob(os.path.join(dirn, f"out_{kind}_*.txt")), key=lambda f: int(re.findall(r"_(\d+)\.txt", f)[0]))
        for fn in files:
            b = int(re.findall(r"_(\d+)\.txt", fn)[0])
            head, J, P, H = parse(fn)
            if not J: continue
            big = kind in "BM"
            pr(f"\n== run {kind}, {head}")
            for jn in J:
                q = J[jn]["q"]; pE = J[jn]["NE"] / J[jn]["N"]
                if J[jn]["NE"] == 0: continue
                cl, mids = classes(P[jn], pE, big)
                mr = [r for r, z in mids]
                nmin, nmax = (min(mr), max(mr)) if mr else (float("nan"), float("nan"))
                verdict_data[(kind, b)][jn] = dict(q=q, cl=cl, nmin=nmin, nmax=nmax, H=H.get(jn, []), ratio=J[jn]["ratio"])
                tops = " ".join(f"{k}={v[0]:.3f}({v[1]:+.1f})" for k, v in sorted(cl.items()) if k.startswith("TOP"))
                bots = " ".join(f"{k}={v[0]:.3f}({v[1]:+.1f})" for k, v in sorted(cl.items()) if k.startswith("BOT"))
                pr(f"  {jn:7s} q={q} PrE/Pmodel={J[jn]['ratio']:.3f} NE={J[jn]['NE']} MIDnull=[{nmin:.3f},{nmax:.3f}] n={len(mr)}")
                pr(f"     {tops}")
                pr(f"     {bots}")
                for h in H.get(jn, []):
                    pr(f"     block e={h['e']} d={h['d']:2d} blocks={h['n']:4d} med={h['med']:.3f} p95={h['p95']:.3f} max={h['mx']:.3f} zmax={h['z']:+.1f}")
    # verdicts per protocol
    pr("\n== verdict checks (protocol): TOP_d^e with d >= 2")
    refute_cands = defaultdict(list); support_fail = []; mono = defaultdict(list)
    for (kind, b), Jd in verdict_data.items():
        if kind == "M": continue
        for fam in ["small", "rand"]:
            js = sorted([jn for jn in Jd if jn.startswith(fam)], key=lambda x: Jd[x]["q"])
            if not js: continue
            keys = set().union(*[set(k for k in Jd[j]["cl"] if k.startswith("TOP") and int(k[3:k.index('^')]) >= 2) for j in js])
            for k in sorted(keys):
                seq = [Jd[j]["cl"][k][0] for j in js if k in Jd[j]["cl"]]
                if len(seq) >= 3 and all(seq[i + 1] > seq[i] for i in range(len(seq) - 1)): mono[(fam, k)].append(b)
                jl = js[-1]; d = Jd[jl]
                if k in d["cl"]:
                    r, z = d["cl"][k]
                    if r >= 2 * d["nmax"] and z >= 5: refute_cands[(fam, k)].append(b)
                for j in js:
                    d = Jd[j]
                    if k not in d["cl"]: continue
                    r, z = d["cl"][k]
                    ok = (d["nmin"] / 1.25 <= r <= d["nmax"] * 1.25) or abs(z) <= 3
                    if not ok: support_fail.append((kind, b, j, k, round(r, 3), round(z, 1), round(d["nmin"], 3), round(d["nmax"], 3)))
    pr(f"  refutation candidates (rho >= 2*null max, z >= 5 at largest q): {dict(refute_cands)}")
    pr(f"  classes with monotone increase in q (bases): " + str({k: v for k, v in mono.items()}))
    pr(f"  support-rule failures ({len(support_fail)}):")
    for s in support_fail: pr(f"    {s}")
    # block level (run A): p95 of TOP_d (d >= 2) against the mean p95 of the tracked MID positions
    pr("\n== block-level checks (protocol): p95 of rho_H, TOP_d (d>=2) vs MID tracked positions")
    bref = []; bsup = []; worst = (0, None)
    for (kind, b), Jd in verdict_data.items():
        if kind != "A": continue
        for j, d in Jd.items():
            Hs = d["H"]
            mid = [h["p95"] for h in Hs if h["d"] >= 3 and h["t"] + 1 >= 3 and not (h["d"] <= 4)]
            if not mid: continue
            mref = sum(mid) / len(mid)
            for h in Hs:
                if 2 <= h["d"] <= 4 and h["n"] >= 10:
                    r = h["p95"] / mref
                    if r > worst[0]: worst = (r, (b, j, h["e"], h["d"], h["p95"], round(mref, 3)))
                    if r >= 2: bref.append((b, j, h["e"], h["d"], r))
                    if not (1 / 1.25 <= r <= 1.25): bsup.append((b, j, h["e"], h["d"], round(h["p95"], 3), round(mref, 3)))
    pr(f"  block refutation candidates (p95 >= 2x MID): {bref}")
    pr(f"  block support-rule failures ({len(bsup)}): {bsup}")
    pr(f"  largest p95 ratio TOP/MID: {worst}")
    # post hoc (not part of the protocol): the TBA-relevant upper side, rho_mod = Pr(E | digit_p in J)/P_b(m)
    pr("\n== POST HOC (not in the protocol): rho_mod = Pr(E | digit_p in J)/P_b(m) and TOP/MID ratios, d >= 2")
    for (kind, b), Jd in sorted(verdict_data.items()):
        mx = (0, None); mxr = (0, None)
        for j, d in Jd.items():
            mids_med = (d["nmin"] + d["nmax"]) / 2
            for k, (r, z) in d["cl"].items():
                if k.startswith("TOP") and int(k[3:k.index('^')]) >= 2:
                    rm = r * d["ratio"]
                    if rm > mx[0]: mx = (rm, (j, k, round(z, 1)))
                    if r / mids_med > mxr[0]: mxr = (r / mids_med, (j, k, round(r, 3), round(d["nmin"], 3), round(d["nmax"], 3)))
        pr(f"  run {kind} b={b}: max rho_mod over TOP_d>=2 = {mx[0]:.3f} {mx[1]};  max rho/MIDmid = {mxr[0]:.3f} {mxr[1]}")
    # post hoc: monotone increase in q of rho_TOP / (midpoint of the MID null range)
    monor = defaultdict(list)
    for (kind, b), Jd in verdict_data.items():
        if kind == "M": continue
        for fam in ["small", "rand"]:
            js = sorted([jn for jn in Jd if jn.startswith(fam)], key=lambda x: Jd[x]["q"])
            keys = set().union(*[set(k for k in Jd[j]["cl"] if k.startswith("TOP") and int(k[3:k.index('^')]) >= 2) for j in js]) if js else set()
            for k in sorted(keys):
                seq = [Jd[j]["cl"][k][0] / ((Jd[j]["nmin"] + Jd[j]["nmax"]) / 2) for j in js if k in Jd[j]["cl"]]
                if len(seq) >= 3 and all(seq[i + 1] > seq[i] for i in range(len(seq) - 1)): monor[(fam, k)].append(b)
    pr(f"  POST HOC: classes whose rho/MIDmid increases monotonically in q (bases): {dict(monor)}")
    out = "\n".join(lines)
    print(out)

if __name__ == "__main__":
    main(sys.argv[1] if len(sys.argv) > 1 else ".")
