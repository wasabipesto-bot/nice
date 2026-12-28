# Referee B, PR 216: my own transcription of the pinned definitions (Basic.lean, Statements.lean).
# Standard library only. Nothing imported from the record or the contribution.
import resource
MEM = 2_500_000_000
for lim in ("RLIMIT_AS", "RLIMIT_DATA"):
    try:
        resource.setrlimit(getattr(resource, lim), (MEM, MEM))
    except Exception:
        pass


def digits(b, x):            # Nat.digits: least significant first, [] for 0
    out = []
    while x:
        out.append(x % b)
        x //= b
    return out


def ln(b, x):                # Niceness.len
    return len(digits(b, x))


def dig(b, x, i):
    return x // b ** i % b


def lowDigits(b, x, k):
    return [dig(b, x, i) for i in range(k)]


def rootLen(b):
    return (b + 3) // 5


def rootBound(b, e1=2, e2=3):
    return (b - 2) // (e1 + e2) + 1


def inA(b, n):               # n in A b = sieveRoots b 2 3
    if not n < b ** rootBound(b):
        return False
    if ln(b, n * n) + ln(b, n ** 3) != b:
        return False
    return (n * n + n ** 3) % (b - 1) == (b * (b - 1) // 2) % (b - 1)


def commonTop(b, u, v, k):
    if ln(b, u) != ln(b, v):
        return []
    du, dv = digits(b, u)[::-1], digits(b, v)[::-1]
    out = []
    for p, q in zip(du, dv):
        if p != q:
            break
        out.append(p)
    return out[:k]


def parts(b, x, y):
    """(E list, D list, window list, n) exactly as forcedDigits / joinWindow split them."""
    L = rootLen(b)
    s = L // 2
    B = b ** s
    n = x * B + y
    E = lowDigits(b, n * n, s) + lowDigits(b, n ** 3, s)
    D = commonTop(b, (x * B) ** 2, (x * B + B - 1) ** 2, s) + commonTop(b, (x * B) ** 3, (x * B + B - 1) ** 3, s)
    W = [dig(b, n ** 3, L + i) for i in range(s)]
    return E, D, W, n


def forcedDigits(b, x, y):
    E, D, W, n = parts(b, x, y)
    return E + D


def joinWindow(b, x, y):
    return parts(b, x, y)[2]


def nodup(l):
    return len(set(l)) == len(l)


def clauses(b, x, y):
    E, D, W, n = parts(b, x, y)
    F = E + D
    return {"A": inA(b, n), "nodup": nodup(F), "win": all(d not in W for d in F),
            "E": E, "D": D, "W": W, "Enodup": nodup(E), "Dnodup": nodup(D),
            "shared": sorted(set(E) & set(D))}


def JoinPasses(b, x, y):
    c = clauses(b, x, y)
    return c["A"] and c["nodup"] and c["win"]


def JoinInput(b, X, Y):
    L = rootLen(b)
    s = L // 2
    return (nodup(X) and nodup(Y) and all(b ** (L - s - 1) <= x < b ** (L - s) for x in X)
            and all(y < b ** s for y in Y))
