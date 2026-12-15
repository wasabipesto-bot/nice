import sys
sys.path.insert(0, ".")
import ends
j = int(sys.argv[1])
Jl, Kh = ends.ends(j)
with open(f"p{j}.all", "w") as f:
    for x in sorted(Jl): f.write(f"ALL {x} {Jl[x]} {Kh[x]}\n")
