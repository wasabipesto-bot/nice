"""Generate the alphabets for permphase.c (deterministic seed). Output: label b M d_0 .. d_{M-1}."""
import random

rng = random.Random(20261223)
lines = []


def emit(label, b, D):
    assert len(set(D)) == len(D) and all(0 <= d < b for d in D)
    lines.append(f"{label} {b} {len(D)} " + " ".join(map(str, sorted(D))))


for b in (31, 37, 41, 43, 47):
    for M in (7, 8, 9):
        for s in range(3):
            emit(f"rand{s}", b, rng.sample(range(b), M))
        lo = (b - M) // 2
        emit("interval", b, list(range(lo, lo + M)))
        emit("ap3", b, [(1 + 3 * i) % b for i in range(M)])
        S = rng.sample(range(1, (b - 1) // 2 + 1), M // 2)
        emit("sym", b, S + [b - s for s in S] + ([0] if M % 2 else []))
# fixed-density series endpoint: M = 10 at b = 47 (density 0.213)
for s in range(3):
    emit(f"rand{s}", 47, rng.sample(range(47), 10))
S = rng.sample(range(1, 24), 5)
emit("sym", 47, S + [47 - s for s in S])
print("\n".join(lines))
# EX-B second run: fixed-density growth series up to M = 13
extra = []
rng2 = random.Random(2026122302)
for b, M in ((31, 7), (37, 8), (41, 9), (47, 10), (53, 12), (59, 13)):
    for s in range(4):
        D = sorted(rng2.sample(range(b), M))
        extra.append(f"fd{s} {b} {M} " + " ".join(map(str, D)))
with open("configs2.txt", "w") as fh:
    fh.write("\n".join(extra) + "\n")
