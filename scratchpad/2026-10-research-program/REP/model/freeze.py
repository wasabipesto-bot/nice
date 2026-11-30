import csv
rows = list(csv.DictReader(open("model_all.csv")))
out = []
for r in rows:
    b, T = int(r["base"]), int(r["T"])
    if T == b or int(r["K"]) > T: continue
    el, en = float(r["E_lead"]), float(r["E_nolead"])
    if el != el or en != en or max(el, en) < 0.01: continue
    out.append([b, T, int(r["K"]), int(r["u"]), int(r["v"]), int(r["N"]), f"{el:.8g}", f"{en:.8g}"])
out.sort(key=lambda x: (x[1] - x[0], x[0], -x[2]))
with open("predictions.csv", "w", newline="") as fh:
    w = csv.writer(fh); w.writerow(["base", "T", "K", "u", "v", "N", "E_lead", "E_nolead"]); w.writerows(out)
print(len(out), "rows")
