# The loose end of W3/C4-M.md at pinned b = 26 (my own program from the pinned definitions).
b = 26; L = (b + 3) // 5; s = L // 2; e = L - 2 * s; B = b ** s; U = b ** (s + e); BL = b ** L; BLS = b ** (L + s)
def cube(x, y): return ((x * B + y) ** 3) % BLS
def win(x, y): return cube(x, y) // BL
xs = range(U // b, U)
v0, v1 = win(697, 0), win(697, 338)
X = [x for x in xs if win(x, 0) == v0 and win(x, 338) == v1]
clos = [y for y in range(B) if len(set(win(x, y) for x in X)) == 1]
cls = {y: len(set(cube(x, y) for x in X)) for y in clos}
print('b=26 L=%d s=%d e=%d: class of 697 at Y={0,338}: |X| = %d; closure Y = %s; cube classes per column %s; (C) holds in column(s): %s'
      % (L, s, e, len(X), clos, cls, [y for y in clos if all(cube(x, y) == y ** 3 % BLS for x in X)]))
X2 = [3696, 3852, 4710, 4866, 5724, 5880, 6738, 6894, 7752, 7908, 8766, 8922, 9780, 9936, 10794, 10950, 11808, 11964, 12822, 12978, 13836, 13992, 14850, 15006, 15864, 16020]
Y2 = [0, 225, 226]
ok = all(len(set(win(x, y) for x in X2)) == 1 for y in Y2)
cc = {y: len(set(cube(x, y) for x in X2)) for y in Y2}
clos2 = [y for y in range(B) if len(set(win(x, y) for x in X2)) == 1]
full = [x for x in xs if all(win(x, y) == win(X2[0], y) for y in Y2)]
print("author's 26 x 3: (W*) %s; cube classes per column %s (carry iff > 1); closure of Y: %s; all prefixes with these windows: %d" % (ok, cc, clos2, len(full)))
