# Referee B, pull request 272: exact checks written from the recorded text (C4.36 §2, (Y0) of C4-AP §1.1).
# Exact integers and fractions only. Standard library only. Size limits inside.
import sys
from fractions import Fraction
from math import gcd

MAXCLASSES = 400_000      # p^s classes enumerated directly
MAXROOTS = 60_000         # p^(s-1) roots enumerated


def depth(b):
    return ((b + 3) // 5) // 2


def letters_of(y, b, s, swap=False):
    """2s letters: position j reads digit j//2 of y^e, e = 2 for even j, 3 for odd j (swap: the reverse)."""
    sq, cu = y * y, y * y * y
    out = []
    for j in range(2 * s):
        even = (j % 2 == 0)
        if swap:
            even = not even
        z = sq if even else cu
        out.append(z // b ** (j // 2) % b)
    return out


def is_good(L, mode="full"):
    n = len(L)
    for j in range(n):
        if mode == "last_cube_unread" and j == n - 1:
            continue
        if L[j] == 0 and mode != "zero_allowed":
            return False
        for k in range(j):
            if mode == "last_cube_unread" and j == n - 1:
                continue
            if mode == "within_word_only" and (k % 2) != (j % 2):
                continue
            if L[k] == L[j]:
                return False
    return True


def falling(m, k):
    r = 1
    for i in range(k):
        r *= (m - i)
    return r


def weight(L, p, R):
    """C4.36 §2 weight: 0 unless legal; product over bins of p^k/(m_c)_k, 0 if k > floor(p/2)."""
    counts = {}
    for x in L:
        c = x % R
        counts[c] = counts.get(c, 0) + 1
    w = Fraction(1)
    capped = False
    for c, k in counts.items():
        m = p - 1 if c == 0 else p
        if k > p // 2:
            capped = True
            w = Fraction(0)
            continue
        w *= Fraction(p ** k, falling(m, k))
    return w, capped


def first_fail(L):
    for j in range(len(L)):
        if L[j] == 0:
            return j
        for k in range(j):
            if L[k] == L[j]:
                return j
    return None


def has_cross_repeat(L):
    for j in range(len(L)):
        for k in range(j):
            if (k % 2) != (j % 2) and L[k] == L[j]:
                return True
    return False


def run_case(p, R, s, reps=(0, 1, 7)):
    b = p * R
    assert gcd(p, R) == 1 and s >= 1
    assert p ** s <= MAXCLASSES and p ** (s - 1) <= MAXROOTS
    Rs = R ** s
    ps = p ** s
    # G_s by direct division of the two actual powers
    G = set(); units = 0
    mut = {"zero_allowed": set(), "within_word_only": set(), "last_cube_unread": set(),
           "not_coprime": set()}
    for eta in range(ps):
        L = letters_of(Rs * eta, b, s)
        g = is_good(L)
        if gcd(eta, p) == 1:
            units += 1
            if g:
                G.add(eta)
            for md in ("zero_allowed", "within_word_only", "last_cube_unread"):
                if is_good(L, md):
                    mut[md].add(eta)
        if g:
            mut["not_coprime"].add(eta)
    slice_units = {e for e in range(ps) if gcd(e, p) == 1 and (Rs * e - 2) % p == 0}
    v0 = pow(Rs, -1, ps)
    res = {"p": p, "R": R, "s": s, "b": b, "exact_depth": depth(b) == s, "units": units,
           "G": len(G), "roots": p ** (s - 1)}
    for md in mut:
        res["mut_" + md + "_differs"] = (mut[md] != (G if md != "not_coprime" else G))
    images_by_rep = []
    words_by_rep = []
    for rep in reps:
        v = v0 + rep * ps
        assert (Rs * v) % ps == 1
        total = Fraction(0); nclean = 0; nretained = 0; maxw = Fraction(0)
        zero = cross = lastfail = capkill = 0
        image = []; legal_image = set(); allwords = []
        mismatch_actual = 0; swap_mismatch = 0; bad_unit = 0
        for a in range(p ** (s - 1)):
            y = 2 + p * a
            W2 = Rs * ((v * y ** 2) % ps)
            W3 = Rs * ((v * y ** 3) % ps)
            assert 0 <= W2 < b ** s and 0 <= W3 < b ** s
            L = [((W2 if j % 2 == 0 else W3) // b ** (j // 2)) % b for j in range(2 * s)]
            eta = (v * y) % ps
            if gcd(eta, p) != 1:
                bad_unit += 1
            Ld = letters_of(Rs * eta, b, s)
            if Ld != L:
                mismatch_actual += 1
            if letters_of(Rs * eta, b, s, swap=True) != L:
                swap_mismatch += 1
            image.append(eta); allwords.append(tuple(L))
            legal = is_good(L)
            ff = first_fail(L)
            if 0 in L: zero += 1
            if has_cross_repeat(L): cross += 1
            if ff == 2 * s - 1: lastfail += 1
            w = Fraction(0)
            if legal:
                nclean += 1
                legal_image.add(eta)
                w, capped = weight(L, p, R)
                if capped: capkill += 1
                if w > 0: nretained += 1
            if w > maxw: maxw = w
            total += w
        nu = total / p ** (s - 1)
        images_by_rep.append(tuple(image)); words_by_rep.append(tuple(allwords))
        r = {"nu": nu, "clean": nclean, "retained": nretained, "maxw": maxw,
             "w_le_4s": maxw <= 4 ** s, "w_gt_2s": maxw > 2 ** s,
             "inj": len(set(image)) == len(image), "image_eq_slice": set(image) == slice_units,
             "legal_image_eq_G_slice": legal_image == (G & slice_units),
             "mismatch_actual": mismatch_actual, "swap_mismatch": swap_mismatch, "bad_unit": bad_unit,
             "zero": zero, "cross": cross, "lastfail": lastfail, "capkill": capkill}
        # the chain: sum w <= 4^s * #retained <= 4^s * #clean
        r["chain_retained"] = total <= 4 ** s * nretained
        if nu >= Fraction(5, 8):
            r["count_ok"] = 5 * p ** (s - 1) <= 8 * 4 ** s * len(G)
            r["clean_ok"] = 5 * p ** (s - 1) <= 8 * 4 ** s * nclean
            r["y0_real_ok"] = Fraction(p ** (s - 1), 2 * 9 ** s) <= len(G)
            r["mut_den_ps_ok"] = 5 * p ** s <= 8 * 4 ** s * nclean        # denominator p^s mutant
            r["mut_w2s_ok"] = 5 * p ** (s - 1) <= 8 * 2 ** s * nclean      # weight bound 2^s mutant
        res["rep%d" % rep] = r
    res["reps_same_image"] = len(set(images_by_rep)) == 1
    res["reps_same_words"] = len(set(words_by_rep)) == 1
    return res


def main():
    out = []
    # (1) Bins.falling, and the zero bin
    bad = 0; tight = []
    for p in range(1, 301):
        for m in (p - 1, p, p + 5):
            if m < 0: continue
            for k in range(0, p // 2 + 1):
                if not (falling(m, k) > 0 and p ** k <= 2 ** k * falling(m, k)):
                    bad += 1
    out.append("falling: p in 1..300, m in {p-1,p,p+5}, k <= p//2: failures %d" % bad)
    # weight 4^s attained? max single-bin factor p^k/(p-1)_k at k = p//2
    for p in (5, 7, 11, 13):
        k = p // 2
        out.append("zero-bin factor p=%d k=%d: %s (2^k=%d)" % (p, k, Fraction(p ** k, falling(p - 1, k)), 2 ** k))
    # (2) floors
    fl = [b for b in range(8, 10001) if not (depth(b) >= 1 and 8 * depth(b) <= b)]
    out.append("floors 8..10000 failures: %s" % fl)
    out.append("below 8: %s" % [(b, depth(b), 8 * depth(b) <= b) for b in range(1, 8)])
    # (3) the contributed grid and more
    grid = [(p, R, s) for p in (5, 7, 11, 13, 17) for R in (1, 2, 3, 4) for s in (1, 2, 3, 4)]
    extra = []
    for p in (5, 7, 11, 13, 17, 19, 23):
        for R in range(1, 13):
            if gcd(p, R) != 1: continue
            s = depth(p * R)
            if s >= 1 and p ** s <= MAXCLASSES and (p, R, s) not in grid:
                extra.append((p, R, s))
    agg = {}
    def add(k, v): agg[k] = agg.get(k, 0) + v
    lines = []
    for label, cases in (("grid", grid), ("extra", extra)):
        for (p, R, s) in cases:
            r = run_case(p, R, s)
            r0 = r["rep0"]
            pre = label
            add(pre + "_cases", 1); add(pre + "_exact", int(r["exact_depth"]))
            add(pre + "_units", r["units"]); add(pre + "_G", r["G"]); add(pre + "_roots", r["roots"])
            add(pre + "_legal_images", r0["clean"])
            for k in ("zero", "cross", "lastfail", "capkill", "mismatch_actual", "bad_unit"):
                add(pre + "_" + k, r0[k])
            add(pre + "_swap_mismatch_cases", int(r0["swap_mismatch"] > 0))
            for rep in ("rep0", "rep1", "rep7"):
                rr = r[rep]
                for k in ("w_le_4s", "inj", "image_eq_slice", "legal_image_eq_G_slice", "chain_retained"):
                    add(pre + "_fail_" + k, int(not rr[k]))
                add(pre + "_w_gt_2s", int(rr["w_gt_2s"]))
                if "count_ok" in rr:
                    add(pre + "_mass58_" + rep, 1)
                    for k in ("count_ok", "clean_ok", "y0_real_ok"):
                        add(pre + "_fail_" + k, int(not rr[k]))
                    for k in ("mut_den_ps_ok", "mut_w2s_ok"):
                        add(pre + "_" + k + "_fails", int(not rr[k]))
            add(pre + "_fail_reps_image", int(not r["reps_same_image"]))
            add(pre + "_fail_reps_words", int(not r["reps_same_words"]))
            for md in ("zero_allowed", "within_word_only", "last_cube_unread", "not_coprime"):
                add(pre + "_mut_" + md + "_differs", int(r["mut_" + md + "_differs"]))
            lines.append("%s p=%d R=%d s=%d b=%d exact=%s units=%d G=%d roots=%d clean=%d retained=%d nu=%s (%.4f) maxw/4^s=%.4f count=%s" % (
                label, p, R, s, r["b"], r["exact_depth"], r["units"], r["G"], r["roots"], r0["clean"], r0["retained"],
                r0["nu"], float(r0["nu"]), float(r0["maxw"] / 4 ** s), r0.get("count_ok", "-")))
            sys.stdout.flush()
    out.append("")
    for k in sorted(agg):
        out.append("%s = %d" % (k, agg[k]))
    out.append("")
    out.extend(lines)
    print("\n".join(out))


if __name__ == "__main__":
    main()
