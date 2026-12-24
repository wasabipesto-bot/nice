# ends/interiors of R12Local against ±t/q mod 512 (ND §6), and the obstruction's two finite facts
ends = {1, 3, 9, 145, 219, 293, 367, 503, 509, 511}
inter = {1, 3, 9, 103, 145, 203, 219, 293, 309, 367, 409, 503, 509, 511}
S = {(s * t * pow(q, -1, 512)) % 512 for t in (3, 9) for q in (1, 3, 7) for s in (1, -1)}
I = S | {(s * t * pow(5, -1, 512)) % 512 for t in (3, 9) for s in (1, -1)}
print('ends == S:', ends == S, ' interiors == I:', inter == I)
roots = [a for a in range(512) if (3 * a ** 3) % 512 in ends]
mid = lambda a, c: 3 * a * a * (3 * c - 2 * a)
pairs = [(a, c) for a in roots for c in roots if mid(a, c) % 512 in inter and mid(c, a) % 512 in inter]
print('roots', len(roots), 'pairs passing both interior tests', len(pairs), 'all diagonal', all(a == c for a, c in pairs))
print('last:', all((3 * a * k) ** 2 * (3 * a * k + 5) % 512 != 0 for a in roots for k in (1, 2, 3, 4)))
# Tab 9 minus q=5 gives S; Tab 9 gives I
