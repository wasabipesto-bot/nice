import json, glob, os
LIM = {}
names = {"A": "fixed d, sieve n ∈ A_b", "B": "fixed d, no sieve", "C": "every sweet d, sieve",
         "D": "every sweet d, no sieve (requested)", "E": "every interval d, sieve", "F": "every interval d, no sieve"}
ks = sorted({json.load(open(f))["k"] for f in glob.glob("out/k*_*.json")})
for k in ks:
    rows = []
    for v in "ABCDEF":
        f = f"out/k{k}_{v}.json"
        if not os.path.exists(f):
            rows.append(f"| {v} | {names[v]} | not run | | | | | |")
            continue
        r = json.load(open(f))
        if "note" in r:
            rows.append(f"| {v} | {names[v]} | no sweet d | 0 | | | | |")
            continue
        if v in "AB":
            ds = f"{r['fixed_d']}" + ("" if r["fixed_d_is_sweet"] else " (not sweet)")
        elif v in "CD":
            ds = ",".join(map(str, r["sweet_d"]))
        else:
            lo, hi, n = r["interval_d"]
            ds = f"{n} d in [{lo}, {hi}]"
        mode = "all" if r["mode"] == "exhaustive" else f"{r['evaluated']:,} sampled"
        w = r["witness_d_a_r"]
        rows.append(f"| {v} | {names[v]} | {ds} | {r['candidates']:,} | {mode} | {r['mean_D_over_b']:.4f} | "
                    f"{r['max_D_over_b']:.4f} ({r['max_D']}) | d={w[0]}, a={w[1]}, r={w[2]} | {r['count_D_ge_3b4']} |")
    m = next((json.load(open(f))["m"] for f in glob.glob(f"out/k{k}_*.json") if "m" in json.load(open(f))), None)
    print(f"### k = {k} (b = {2**k}, 3b/4 = {3*2**k//4}{'' if m is None else f', m = {m}'})\n")
    print("| | variant | d | candidates | evaluated | mean D/b | max D/b (D) | witness of the max | evaluated with D ≥ 3b/4 |")
    print("|---|---|---|---:|---|---:|---:|---|---:|")
    print("\n".join(rows))
    print()
