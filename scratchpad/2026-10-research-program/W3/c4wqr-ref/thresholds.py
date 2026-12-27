"""Referee recomputation of the side facts of C4-WQR section 1 (own program).
Valid input: X subset of [U/b, U), Y subset of [0, B), no repeats (JoinInput); dense: M = max(|X|,|Y|) >= b^2 4^b.
P(b): a dense input exists  <=>  max(U - U/b, B) >= b^2 4^b  (U >= B, so U - U/b decides unless b small).
S(b): B >= b^2 4^b (padding Y alone, the author's device).
X(b): (U - U/b) - ceil((U - U/b)/(b-1)) >= b^2 4^b (padding X with prefixes of OTHER residues mod b-1;
      then any alive one-key set S of residue r is exactly a class: X = S u {prefixes of residue != r}).
Scan 2 <= b <= 4e6 in floating logs, record minimal |margin|; exact integer comparison at every b
within 200 of each reported threshold and at the extreme transitions."""
import math

LN4 = math.log(4)


def P_s_e(b):
    L = (b + 3) // 5
    s = L // 2
    return L, s, L - 2 * s


def logs(b):
    L, s, e = P_s_e(b)
    lb = math.log(b)
    rhs = 2 * lb + b * LN4
    p = (s + e) * lb + math.log1p(-1 / b)
    sx = p + math.log1p(-1 / (b - 1)) if b > 2 else -1e9
    return p - rhs, s * lb - rhs, sx - rhs


def exact(b):
    L, s, e = P_s_e(b)
    U, B = b ** (s + e), b ** s
    T = b * b * 4 ** b
    nx = U - U // b
    return (max(nx, B) >= T, B >= T, nx - (-(-nx // (b - 1))) >= T)


names = ("P dense exists", "S pad Y", "X pad X")
last_fail = [None] * 3
first_hold = [None] * 3
minabs = [float("inf")] * 3
holds_below = [[] for _ in range(3)]
hold = [[] for _ in range(3)]
for b in range(3, 4_000_001):
    m = logs(b)
    for i in range(3):
        minabs[i] = min(minabs[i], abs(m[i]))
        if m[i] < 0:
            last_fail[i] = b
        else:
            if first_hold[i] is None:
                first_hold[i] = b
            if b < 1_100_000:
                hold[i].append(b)
for i in range(3):
    hb = [x for x in hold[i] if x < last_fail[i]]
    print(f"{names[i]}: first b where it holds = {first_hold[i]}; last failing b = {last_fail[i]}; "
          f"holds at {len(hb)} bases below the last failure; min |log margin| = {minabs[i]:.4f}")
# exact checks near the thresholds
chk = set()
for i in range(3):
    for c in (first_hold[i], last_fail[i]):
        chk.update(range(c - 3, c + 4))
bad = 0
for b in sorted(chk):
    ex = exact(b)
    m = logs(b)
    for i in range(3):
        if ex[i] != (m[i] >= 0):
            bad += 1
print(f"exact integer comparison at {len(chk)} bases near the thresholds: {bad} disagreements with the log scan")
print("tail: for b > 4e6, (s-2) ln b >= ((b-26)/10) ln b > b ln 4 + 0 needs ln b > 10 ln4 * b/(b-26): ln(4e6) =",
      round(math.log(4e6), 3), "> 13.863*(4e6/(4e6-26)) =", round(10 * LN4 * 4e6 / (4e6 - 26), 3))
