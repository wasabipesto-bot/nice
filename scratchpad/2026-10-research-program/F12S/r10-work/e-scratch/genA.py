chain=[]
ks=list(range(35))
lines=[]
ind="  "
for k in ks:
    a=f"({15+k} / 100 : ℝ)"; b=f"({16+k} / 100 : ℝ)"
    if k<34:
        lines.append(f"{ind}rcases le_or_gt t {b} with h{k} | h{k}")
        lines.append(f"{ind}· exact o2_piece {a} {b} t (by norm_num) (by linarith) h{k} (by norm_num) (by norm_num [o2_sUB, o2_Eub])")
    else:
        lines.append(f"{ind}exact o2_piece {a} {b} t (by norm_num) (by linarith) (by linarith) (by norm_num) (by norm_num [o2_sUB, o2_Eub])")
open('e-scratch/chain.lean','w').write("\n".join(lines)+"\n")
