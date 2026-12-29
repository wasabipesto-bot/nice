"""Referee A, PR 236: exact integer checks of the spare-count inequalities behind start_room, retained,
room_of_mass, third/at_most_three, their sharpness, and the thresholds on p at the recorded n."""
PMAX = 4000  # bound on p
LMAX = 60


def spare_worst_last(p, h):
    """Least spare count before the last letter of a block of 2h letters from a legal history under the cap:
    bin 0 (p - 1 letters) at count floor(p/2), all 2h - 1 earlier block letters in bin 0."""
    return (p - 1) - (p // 2) - (2 * h - 1)


def main():
    bad = []
    for p in range(2, PMAX + 1):
        half = p // 2
        for h in range(0, LMAX + 1):
            # start_room with budget a: u <= half for all bins implies u + a <= avail (p-1 in bin 0)
            for a in (h, 2 * h):
                cond = half + a + 1 <= p
                ok = (half + a <= p - 1) and (half + a <= p)  # worst u = half; bin 0 (p - 1 letters) binds
                if cond and not ok:
                    bad.append(('start_room', p, a))
                if ok and not cond:
                    bad.append(('start_room not sharp', p, a))
            # retained: half+2h+1 <= p iff the worst last letter still has a spare (h >= 1)
            if h >= 1:
                if (half + 2 * h + 1 <= p) != (spare_worst_last(p, h) >= 1):
                    bad.append(('retained sharpness', p, h))
            # third: given 3(half+2l) <= 2p, every legal history n with j <= n < j+2l from under at j has
            # p <= 3*spare in each bin; worst case bin 0, count half + (2l-1)
            l = h
            if l >= 1 and 3 * (half + 2 * l) <= 2 * p:
                worst = (p - 1) - (half + 2 * l - 1)
                if not p <= 3 * worst:
                    bad.append(('third', p, l))
                if not all(p <= 3 * (p - half - t) for t in range(0, 2 * l)):  # other bins
                    bad.append(('third other', p, l))
            # 'p >= 12h suffices' claim
            if h >= 1 and p >= 12 * h and not 3 * (half + 2 * h) <= 2 * p:
                bad.append(('12h', p, h))
    print('violations:', bad[:10], 'count', len(bad))

    def least_p(pred):
        for p in range(2, 10**6):
            if pred(p) and all(pred(q) for q in range(p, p + 4)):
                return p
    for n in (800, 1129):
        hp = least_p(lambda p: p // 2 + 2 * (n + 1) + 1 <= p)
        three_block = least_p(lambda p: 3 * (p // 2 + 2 * (n + 1)) <= 2 * p)
        three_n = least_p(lambda p: 3 * (p // 2 + 2 * n) <= 2 * p)
        print(f'n={n}: across/old_value hp (h=n+1) holds for all p >= {hp}; '
              f'at_most_three with l=n+1 for all p >= {three_block}; with l=n for all p >= {three_n}')
    # growing range of C4.44 3.1: k0=A+1, t0=(A+1)k0+A+2, n=(A+1)t0+A+10
    for A in (1, 2, 5, 9, 20):
        k0 = A + 1; t0 = (A + 1) * k0 + A + 2; n = (A + 1) * t0 + A + 10
        print(f'A={A}: n={n}, hp needs p >= {4*n+6} (even) / {4*n+5} (odd); 3-bound with l=n+1 needs p >= {12*(n+1)}')


if __name__ == '__main__':
    main()
