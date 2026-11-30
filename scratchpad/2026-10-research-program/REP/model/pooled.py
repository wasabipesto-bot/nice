import csv, collections
rows = list(csv.DictReader(open("model_all.csv")))
acc = collections.defaultdict(lambda: [0.0]*4)
for r in rows:
    b, T = int(r["base"]), int(r["T"])
    if int(r["K"]) > T: continue
    key = (T - b, int(r["u"]), int(r["v"]))
    a = acc[key]; a[0] += float(r["E_lead"]); a[1] += float(r["E_nolead"]); a[2] += float(r["E_M0"]); a[3] += 1
for k in sorted(acc):
    if k[1] <= 6:
        a = acc[k]; print(f"T=b{k[0]:+d} (u,v)=({k[1]},{k[2]}): E_lead {a[0]:12.2f}  E_nolead {a[1]:12.2f}  iid {a[2]:12.2f}  lead/iid {a[0]/a[2]:.4f} bases {a[3]:.0f}")
