# Referee C: negative control for refl.py (hypothesis 7.1 d|t|qD^2 <= m violated by a factor 10-60)
import sys, random
sys.argv = [sys.argv[0], '5']
src = open('refl.py').read().split('# ---- short displacement')[0]
exec(src)
for trial in range(1500):
    j = random.choice((10, 11)); d = random.choice((1, 4, 27)); D = Dof[d]; m = 4*3**j
    q = random.randrange(1, 4)
    tmin = int(m*10/(7.1*d*q*D*D)) + 1
    t = random.randrange(tmin, 6*tmin) * random.choice((1, -1))
    if t % 3 == 0 or abs(t) > m//4: continue
    zh = make_Z(m, d, q, t)
    if zh is None: continue
    Z, H = zh
    ph = Phase(j, d, Z, random.randrange(-999, 999), random.choice((1, -1)), random.randrange(m**3))
    short_test(ph, q, t, H, 3)
print('NEGATIVE CONTROL', {k: stats[k] for k in ('short_centres', 'short_fail', 'checkF', 'checkF_bad')})
