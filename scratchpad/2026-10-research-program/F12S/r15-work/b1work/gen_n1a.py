import sys
N=[999941,999526,998406,996245,992721,987540,980433,971166,959540,945399,928627,909155,886961,862066,834540,804499,772100,737540,701055,662911,623406,582859,541608,500001,458393,417142,376595,337090,298946,262461,227901,195502,165461,137935,113040,90846,71374,54602,40461,28835,19568,12461,7280,3756,1595,475,60]
assert len(N)==47
out=[]
for j in range(1,48):
    out.append(f"theorem n1a_w{j} : min 1 (2 * Fmin ((({j} : ℕ) : ℝ) / 24) + 2 / (3 * 2 ^ 58)) ≤ ((w24 {j} : ℚ) : ℝ) :=")
    if j<=24:
        out.append(f"  n1a_up24 {j} {N[j-1]} (by norm_num) (by norm_num) (by rfl) (by decide +kernel)\n")
    else:
        out.append(f"  n1a_lo24 {j} {N[j-1]} (by norm_num) (by norm_num) (by rfl) (by decide +kernel) (by decide +kernel)\n")
open(sys.argv[1],"w").write("\n".join(out))
cases="\n".join(f"  · exact n1a_w{j}" for j in range(1,48))
open(sys.argv[2],"w").write(cases+"\n")
