# Lemma T steps 3-5 with integer counts: worst |I| = ceil(0.29M), d = 2D, N = min # of AP points (spacing H/2) among
# the |I| - d integers available for k_i; contradiction needs n^2/D >= 2w, n = floor((N-1)/2), w = (4M+1)/(HM).
import math
bad = []; tested = 0; minratio = 9
for D in range(23, 3001, 2):
    for H in range(32, 601, 2):
        if math.gcd(D, H) != 1 or D*H < 1000: continue
        M = D*H; I = math.ceil(0.29*M); s = H//2
        N = (I - 2*D) // s          # integers A..A+I-1-d: I-d of them; min AP count floor((I-d)/s)
        n = (N - 1)//2
        w = Fr = (4*M + 1)/(H*M)
        tested += 1
        r = n*n/D / (2*w); minratio = min(minratio, r)
        if r <= 1: bad.append((D, H, N, n))
print('tested', tested, 'bad', len(bad), bad[:5], 'min ratio n^2/D / 2w', minratio)
