"""C4QC: exact minimum over kappa of #{(sig, tau) in Z x Z : 3 sig - 2 tau = kappa (mod b)} for Z = [0, l),
b prime to 6 (the director's sharper lead, item 2), against 4*s + 1 with s = floor(floor((b+3)/5)/2)."""
import sys
for b in map(int, sys.argv[1:]):
    s = ((b + 3) // 5) // 2
    out = []
    for frac in (0.60, 0.64, 0.70, 0.75, 0.80, 0.85, 0.90):
        l = int(frac * b)
        cnt = [0] * b
        for sg in range(l):
            for ta in range(l):
                cnt[(3 * sg - 2 * ta) % b] += 1
        out.append(f"l={l} ({frac:.2f}b): min {min(cnt)} mean {l * l / b:.1f}")
    print(f"b={b} s={s} need > 4s+1 = {4 * s + 1}: " + "; ".join(out))
