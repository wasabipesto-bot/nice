# Lemma C (boundary counts): #{x mod p^K : x^e mod p^K in [-E0, E0] (centred)} <= 12E0 + 7p^(2K/3) (e=3), 16E0 + 9p^(K/2) (e=2)
worst = {2: 0.0, 3: 0.0}
for p in (2, 3, 5, 7):
    for K in range(1, 13):
        q = p**K
        if q > 200000: break
        vals = [pow(x, 3, q) for x in range(q)], [pow(x, 2, q) for x in range(q)]
        for E0 in sorted(set([0, 1, 2, q // 100, q // 10, q // 3])):
            for e, v in ((3, vals[0]), (2, vals[1])):
                c = sum(1 for y in v if min(y, q - y) <= E0)
                bd = 12 * E0 + 7 * p**(2 * K / 3) if e == 3 else 16 * E0 + 9 * p**(K / 2)
                worst[e] = max(worst[e], c / bd)
print("Lemma C, p in {2,3,5,7}, p^K <= 2e5, six E0 each: worst count/bound: cubes %.3f, squares %.3f" % (worst[3], worst[2]))
