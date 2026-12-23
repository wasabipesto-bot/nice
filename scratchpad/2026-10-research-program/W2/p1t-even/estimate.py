# estimate.py: nodes and core-hours for the level-5 gap 41 <= q <= 139 from the measured M4 rate at q = 37
# (tree5 mode F, b = 74: T5 = 1128434658, 206 s wall, one process) -> seconds per (depth-5 node x b).
T5_74, sec_74 = 1128434658, 206.0
rate = sec_74 / (T5_74 * 74)
def T5est(b): return (b-4)*(b-5)*(b-9)*(b-13)*(b-17)
print(f"model check b=74: {T5est(74)} vs {T5_74}; s per node-child {rate:.3e}")
ps = [p for p in range(41, 140) if all(p % d for d in range(2, int(p**.5)+1))]
cum = 0
for q in ps:
    b = 2*q; h = T5est(b) * b * rate / 3600 * T5_74 / T5est(74)
    cum += h
    print(f"q={q} b={b} T5~{T5est(b)*T5_74/T5est(74):.3e} M4-core-hours~{h:.2f} cumulative {cum:.1f}")
