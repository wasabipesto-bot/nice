import json, sys
for f in sys.argv[1:]:
    try:
        r = json.load(open(f))
    except Exception as e:
        print(f, "unreadable", e); continue
    print(r["k"], r["variant"], r.get("fixed_d"), r.get("mode"), r.get("candidates"), r.get("evaluated"),
          None if r.get("mean_D_over_b") is None else round(r["mean_D_over_b"], 4),
          None if r.get("max_D_over_b") is None else round(r["max_D_over_b"], 4),
          r.get("max_D"), r.get("witness_d_a_r"), r.get("count_D_ge_3b4"), r.get("cpu_s"), r.get("note", ""))
