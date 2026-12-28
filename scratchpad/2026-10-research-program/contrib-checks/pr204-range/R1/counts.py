# Exact counting checks of O §4 at a cofactor R near p^(15/2) (small p; identities only, not the regime).
# A continuation of length v uniform in a class C mod R^(v+1) inside [0, b^v): words C + k R^(v+1).
# (i) next (lowest) digit: max_e P(digit = e) <= (p^(v-1)/R + 1)/(p^v/R - 1)
# (ii) a fixed top string of t digits: count <= p^v/(R b^t) + 1
import random
random.seed(20261228)

def words(C, R, p, v):
    b = p * R
    step = R ** (v + 1)
    c0 = C % step
    return range(c0, b ** v, step)

worst1 = worst2 = 0.0
cases = 0
for p in (5, 7):
    for R in (174692, 174693, 2178749):  # near 5^7.5 ~ 174693 and 7^7.5 ~ 2178889; keep those prime to p
        if R % p == 0:
            continue
        b = p * R
        for v in (9, 10):
            if p ** v // R < 4:
                continue
            for _ in range(150):
                C = random.randrange(R ** (v + 1))
                W = list(words(C, R, p, v))
                n = len(W)
                if n == 0:
                    continue
                cases += 1
                # (i)
                cnt = {}
                for w in W:
                    cnt[w % b] = cnt.get(w % b, 0) + 1
                lhs = max(cnt.values()) / n
                rhs = (p ** (v - 1) / R + 1) / (p ** v / R - 1)
                worst1 = max(worst1, lhs / rhs)
                # (ii) t = 1 and t = 2 top digits
                for t in (1, 2):
                    top = {}
                    for w in W:
                        k = w // b ** (v - t)
                        top[k] = top.get(k, 0) + 1
                    bound = p ** v / (R * b ** t) + 1
                    worst2 = max(worst2, max(top.values()) / bound)
print('cases', cases, 'max ratio next-digit/bound', round(worst1, 4), 'max ratio top-string/bound', round(worst2, 4))
print('PASS' if worst1 <= 1 and worst2 <= 1 else 'FAIL')
