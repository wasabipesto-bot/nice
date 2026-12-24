# my build log vs MANIFEST-INT12.tsv: every module once, exit 0, same 16-hex source prefix; lanes; times.
import re, sys, pathlib
pkg = pathlib.Path(sys.argv[1]); log = pathlib.Path(sys.argv[2]).read_text().split("\n")
man = {l.split("\t")[0]: l.split("\t") for l in (pkg/"int-tools/MANIFEST-INT12.tsv").read_text().split("\n")[1:] if l.strip()}
seen = {}; lanes = {}; peak = []
for l in log:
    m = re.match(r"=== (\S+) \((\S+), sha256 ([0-9a-f]{16})\) exit (-?\d+) .*peak RSS ([\d.]+) GiB.*lane (\S+)", l)
    if m:
        n = m.group(1); seen[n] = seen.get(n, 0) + 1
        if man[n][2][:16] != m.group(3) or man[n][1] != m.group(2) or m.group(4) != "0": print("BAD", l[:160])
        lanes[m.group(6)] = lanes.get(m.group(6), 0) + 1; peak.append((float(m.group(5)), n))
print("modules in log", len(seen), "duplicates", [k for k, v in seen.items() if v > 1], "missing", sorted(set(man) - set(seen)))
print("lanes", lanes); print("top peaks GiB", sorted(peak, reverse=True)[:6])
