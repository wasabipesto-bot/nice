# Referee A, PR 210: the base-60 control redone from my own transcription of the pinned definitions.
import resource
resource.setrlimit(resource.RLIMIT_AS, (500 * 2**20, 500 * 2**20))


def digits(b, x):  # Nat.digits: least significant first, [] for 0
    out = []
    while x:
        out.append(x % b)
        x //= b
    return out


def ln(b, x): return len(digits(b, x))
def dig(b, x, i): return x // b**i % b
def low_digits(b, x, k): return [dig(b, x, i) for i in range(k)]
def root_len(b): return (b + 3) // 5
def root_bound(b, e1, e2): return (b - 2) // (e1 + e2) + 1


def common_top(b, u, v, k):
    if ln(b, u) != ln(b, v):
        return []
    out = []
    for p, q in zip(digits(b, u)[::-1], digits(b, v)[::-1]):
        if p != q:
            break
        out.append(p)
    return out[:k]


def forced(b, x, y):
    s = root_len(b) // 2
    B = b**s
    n = x * B + y
    return (low_digits(b, n**2, s) + low_digits(b, n**3, s)
            + common_top(b, (x*B)**2, (x*B + B - 1)**2, s)
            + common_top(b, (x*B)**3, (x*B + B - 1)**3, s))


def window(b, x, y):
    s = root_len(b) // 2
    n = x * b**s + y
    return [dig(b, n**3, root_len(b) + i) for i in range(s)]


def in_A(b, n):
    if not n < b**root_bound(b, 2, 3):
        return False
    if ln(b, n**2) + ln(b, n**3) != b:
        return False
    return (n**2 + n**3 - b*(b - 1)//2) % (b - 1) == 0


def passes(b, x, y):
    f = forced(b, x, y)
    s = root_len(b) // 2
    return in_A(b, x * b**s + y) and len(set(f)) == len(f) and not set(f) & set(window(b, x, y))


def join_input(b, X, Y):
    s = root_len(b) // 2
    L = root_len(b)
    return (len(set(X)) == len(X) and len(set(Y)) == len(Y)
            and all(b**(L - s - 1) <= x < b**(L - s) for x in X) and all(y < b**s for y in Y))


P, Q, s = 3, 20, 6
b = P * Q
B = b**s
x, y = 31733404992, 8 * Q**s
print("b", b, "rootLen", root_len(b), "s", root_len(b)//2, "x%P^2s", x % P**(2*s), "y%Q^s", y % Q**s)
print("x+y mod b-1", (x + y) % (b - 1), "B<=2x", B <= 2*x, "x<B", x < B, "200x<199B", 200*x < 199*B, "y<B", y < B)
H = digits(b, (x*B)**2)[::-1][:s] + digits(b, (x*B)**3)[::-1][:s]
D = common_top(b, (x*B)**2, (x*B + B - 1)**2, s) + common_top(b, (x*B)**3, (x*B + B - 1)**3, s)
E = low_digits(b, y**2, s) + low_digits(b, y**3, s)
W0, Wx = window(b, 0, y), window(b, x, y)
print("H", H)
print("D", D, "len", len(D))
print("E", E)
print("W(0,y)", W0, "W(x,y)==W(0,y)", Wx == W0)
print("forced == E ++ D", forced(b, x, y) == E + D)
print("E++H nodup", len(set(E + H)) == len(E + H) == 4*s)
print("H & W", sorted(set(H) & set(W0)), "D & W", sorted(set(D) & set(W0)), "E & W", sorted(set(E) & set(W0)))
print("joinInput", join_input(b, [x], [y]), "passes", passes(b, x, y))
# mutants: cube/square swapped in D; window at a wrong position
Dswap = common_top(b, (x*B)**3, (x*B + B - 1)**3, s) + common_top(b, (x*B)**2, (x*B + B - 1)**2, s)
print("swap D order changes list", Dswap != D, "same set", set(Dswap) == set(D))
Wshift = [dig(b, (x*B + y)**3, root_len(b) + 1 + i) for i in range(s)]
print("window shifted by one: E++D misses it", not set(E + D) & set(Wshift))
