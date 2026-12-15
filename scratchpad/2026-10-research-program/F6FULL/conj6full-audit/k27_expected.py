# Auditor's own expected list of the k = 27 kernel statements (written by hand from the glue in Final27 and
# Split3/FinSplit/Split/Core2), compared with the theorem lines of the K27_*.lean modules.
import sys
k, l2, l3 = 27, 53687091, 80530637
W = 53  # network chunks
E = []
E.append(f"theorem C6K2.L27.hq2 : (C6K2.root27 * C6K2.root27 == C6K2.L27.q2) = true := by decide +kernel")
E.append(f"theorem C6K2.L27.hq3 : (C6K2.L27.q2 * C6K2.root27 == C6K2.L27.q3) = true := by decide +kernel")
E.append(f"theorem C6K2.L27.hp : (C6K2.L27.q2 + (C6K2.L27.q3 <<< (27 * {l2})) == C6K2.L27.d0) = true := by decide +kernel")
for i in range(1, 28):
    E.append(f"theorem C6K2.L27.hw{i} : (C6K2.spreadD 27 {27 - i} 1 C6K2.L27.d{i-1} == C6K2.L27.d{i}) = true := by decide +kernel")
for i in range(1, W + 1):
    prev = "C6K2.L27.d27" if i == 1 else f"C6K2.L27.c{i-1}"
    E.append(f"theorem C6K2.L27.hs{i} : (C6K2.runL 27 C6K2.L27.c{i}_L {prev} == C6K2.L27.c{i}) = true := by decide +kernel")
E.append("theorem C6K2.L27.ho : (C6K2.ones 27 (27+1) == C6K2.L27.o) = true := by decide +kernel")
E.append("theorem C6K2.L27.hg : (C6K2.L27.o <<< 27 == C6K2.L27.g) = true := by decide +kernel")
E.append("theorem C6K2.L27.hpv : (C6K2.prev2 27 (27+1) C6K2.L27.c53 == C6K2.L27.pv) = true := by decide +kernel")
E.append(f"theorem C6K2.L27.hfa1 : C6K2.finA1 27 {l2} {l3} C6K2.root27 = true := by decide +kernel")
E.append(f"theorem C6K2.L27.hfa2 : C6K2.finA2 27 {l2} C6K2.root27 = true := by decide +kernel")
E.append(f"theorem C6K2.L27.hfa3 : C6K2.finA3 27 {l3} C6K2.root27 = true := by decide +kernel")
E.append("theorem C6K2.L27.hfs : ((((C6K2.L27.c53 ||| C6K2.L27.g) - C6K2.L27.pv) &&& C6K2.L27.g) == C6K2.L27.g) = true := by decide +kernel")
E.append("theorem C6K2.L27.hfc : 3 * 2^27 ≤ 4 * (((((((C6K2.L27.c53 ^^^ C6K2.L27.pv) ||| C6K2.L27.g) - C6K2.L27.o) &&& C6K2.L27.g) >>> 27) % ((1 <<< (27+1)) - 1))) := by decide +kernel")
got = sorted(open(sys.argv[1], encoding="utf-8").read().splitlines())
exp = sorted(E)
print("expected", len(exp), "got", len(got), "EQUAL" if exp == got else "DIFFERENT")
for x in sorted(set(exp) ^ set(got)):
    print("DIFF", x)
