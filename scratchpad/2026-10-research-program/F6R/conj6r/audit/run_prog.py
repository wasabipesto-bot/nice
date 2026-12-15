#!/usr/bin/env python3
"""Auditor's interpreter of the pinned RAM (`NicenessConjectures/Machine.lean` at 7eb2feab) and auditor's own
transcription of `F6A.root` (`F6A/conj6a/F6A/Defs.lean`). Written 2026-12-15 by the conj6r auditor; does not
use the formalisers' Python.

usage: run_prog.py prog.txt k [k ...]
prog.txt: the instruction list printed by Lean from `F6R.prog` (Extract.lean), one per line, ending in END.
"""
import sys, time

# ---------------------------------------------------------------- the machine (Machine.lean, literally)

def bits(v):            # RAM.bits v = Nat.size v
    return v.bit_length()

def load_prog(path):
    prog = []
    for line in open(path):
        w = line.split()
        if not w:
            continue
        if w[0] == 'END':
            return prog
        prog.append((w[0],) + tuple(int(x) for x in w[1:]))
    raise SystemExit('no END line: extraction incomplete')

def run(prog, inp, max_steps=10**9):
    """RunsTo p (initState inp) t c: returns (final memory, total cost c, steps, final pc)."""
    mem = {}
    for i, v in enumerate(inp):           # initState: mem i = inp.getD i 0
        mem[i] = v
    g = mem.get
    pc, cost, steps = 0, 0, 0
    n = len(prog)
    while True:
        if pc >= n:                        # p[pc]? = none: step = none, halted
            break
        ins = prog[pc]
        op = ins[0]
        if op == 'halt':
            break
        steps += 1
        if steps > max_steps:
            raise RuntimeError('step limit')
        if op == 'const':
            _, d, v = ins
            mem[d] = v
            cost += 1 + bits(v)
            pc += 1
        elif op in ('add', 'sub', 'mul', 'div', 'mod'):
            _, d, x, y = ins
            a, b = g(x, 0), g(y, 0)
            if op == 'add':
                r = a + b
            elif op == 'sub':
                r = a - b if a >= b else 0          # truncated
            elif op == 'mul':
                r = a * b
            elif op == 'div':
                r = a // b if b != 0 else 0         # Nat division, x / 0 = 0
            else:
                r = a % b if b != 0 else a          # Nat mod, x % 0 = x
            mem[d] = r
            cost += 1 + bits(a) + bits(b) + bits(r)
            pc += 1
        elif op == 'load':
            _, d, a = ins
            addr = g(a, 0); v = g(addr, 0)
            mem[d] = v
            cost += 1 + bits(addr) + bits(v)
            pc += 1
        elif op == 'store':
            _, a, s = ins
            addr = g(a, 0); v = g(s, 0)
            mem[addr] = v
            cost += 1 + bits(addr) + bits(v)
            pc += 1
        elif op == 'jz':
            _, x, t = ins
            v = g(x, 0)
            cost += 1 + bits(v)
            pc = t if v == 0 else pc + 1
        elif op == 'jmp':
            _, t = ins
            cost += 1
            pc = t
        else:
            raise SystemExit('unknown instruction ' + op)
    return mem, cost, steps, pc

# ---------------------------------------------------------------- F6A.root (Defs.lean, literally)

def nsub(a, b):      # natural subtraction
    return a - b if a >= b else 0

def iroot5(x):       # greatest c with c^5 <= x
    c = int(round(x ** 0.2)) if x < 1 << 1000 else 1 << (x.bit_length() // 5)
    while c ** 5 > x:
        c -= 1
    while (c + 1) ** 5 <= x:
        c += 1
    return c

def third(p, y):
    r = y % p                       # Int.emod, p > 0
    if p % 3 == 0:
        return r // 3
    return (r + (2 * r) % 3 * p) // 3

def params(k):
    P = {}
    b = 2 ** k
    pp = b - 1
    LL = (b + 3) // 5
    mu = 5 if k % 2 == 1 else 15
    gam = 9 if k % 2 == 1 else 3
    jj = nsub(4 * (k // 12), 0 if k % 4 == 3 else (1 if k % 4 == 1 else 2))
    mm = mu * 2 ** jj
    FF = nsub(pp, gam * 2 ** nsub(k, jj)) // 5
    ss = FF // mm
    EE = ss * mm
    VV = FF % mm
    JJ = 1 if (pp + 2 * mm) % 3 == 0 else 2
    DD = nsub(JJ * pp, mm) // 3
    w = nsub(pp + ss + 6 * VV + (6 * VV - 36 if 6 <= VV else 0), 30) + 11
    w //= 12
    v0 = w + (3 - w % 3) % 3 if k % 2 == 0 else w
    v2 = nsub(v0, VV)
    hh = third(pp, v0)
    zz = third(pp, -(v2 + mm))
    kap0 = (3 * hh - v0) // pp       # Int.ediv, pp > 0
    kap2 = (v2 + mm + 3 * zz) // pp
    bet = mm * (mm - 1) // 2
    a0 = (4 * pp + 45) // 90
    aa = a0 + (kap0 - a0) % 3 if k % 2 == 0 else a0
    c0 = (7 * pp + 45) // 90
    cc = c0 + (1 - ss - kap2 - c0) % 3 if k % 2 == 0 else c0
    tnum = 1 if k % 4 == 1 else (3 if k % 4 == 2 else 2)
    cstar = min(b, iroot5(2 ** (k * tnum)))   # Nat.findGreatest (c^5 <= 2^(k t)) (2^k)
    P.update(locals())
    return P

def root(k):
    P = params(k)
    pp, ss, mm, EE, LL = P['pp'], P['ss'], P['mm'], P['EE'], P['LL']
    def TT(i):
        if i == 0:
            return third(pp, P['aa'] - P['kap0'] - 3 * P['hh'] ** 2)
        if i < ss:
            return third(pp, -2 - mm * P['v0'] - P['bet'] - P['JJ'] - 6 * P['hh'] * P['DD']
                         - 3 * (i - 1) * P['DD'] ** 2)
        return third(pp, 1 - ss - P['kap2'] - mm * P['v2'] - P['bet'] - P['cc'] + 3 * P['zz'] ** 2)
    def HH(i):
        return P['hh'] if i == 0 else (P['DD'] if i < ss else P['zz'])
    # Horner over i = 0..s:  sum (H_i + p T_i) * b^(E - i m),  E = s m
    B = 2 ** (k * mm)
    S = 0
    for i in range(ss + 1):
        S = S * B + (HH(i) + pp * TT(i))
    head = P['cstar'] * pp ** 2 * 2 ** (k * nsub(LL, 3))
    return head + (2 ** (k * EE) - 1) // pp + S, P

# ---------------------------------------------------------------- the post-condition (Basic.lean)

def digits_pow2(x, k):
    """Nat.digits (2^k) x: least significant first, [] for 0."""
    out = []
    if x == 0:
        return out
    s = bin(x)[2:]
    n = len(s)
    for end in range(n, 0, -k):
        out.append(int(s[max(0, end - k):end], 2))
    return out

def check_post(n, k):
    b = 2 ** k
    d2 = digits_pow2(n * n, k)
    d3 = digits_pow2(n * n * n, k)
    bound_ok = n < b ** ((b - 2) // 5 + 1)
    in_I = bound_ok and len(d2) + len(d3) == b
    D = len(set(d2) | set(d3))
    return in_I, len(d2), len(d3), D

def main():
    prog = load_prog(sys.argv[1])
    print(f'program: {len(prog)} instructions; kinds:',
          {o: sum(1 for i in prog if i[0] == o) for o in sorted({i[0] for i in prog})})
    addrs = [a for ins in prog if ins[0] not in ('jz', 'jmp', 'const') for a in ins[1:]]
    print('max cell named by an arithmetic instruction:', max(addrs))
    for k in map(int, sys.argv[2:]):
        b = 2 ** k
        t0 = time.time()
        r, P = root(k)
        t1 = time.time()
        mem, cost, steps, pc = run(prog, [b])
        t2 = time.time()
        out = mem.get(0, 0)
        in_I, l2, l3, D = check_post(out, k)
        t3 = time.time()
        bound = 5190 * b ** 3
        print(f'k={k} b=2^{k} admissible={(k >= 3 and k % 4 != 0)} '
              f'j={P["jj"]} m={P["mm"]} s={P["ss"]} cstar={P["cstar"]}')
        print(f'  halted at pc={pc} (len {len(prog)}), steps={steps}, cost={cost}, '
              f'5190*b^3={bound}, cost/b^3={cost / b ** 3:.3f}, cost<=bound: {cost <= bound}')
        print(f'  output == my F6A.root: {out == r}; output bits={out.bit_length()}; '
              f'output mod 1e9+7={out % 1000000007}; root mod 1e9+7={r % 1000000007}')
        print(f'  in I_b: {in_I} (len n^2={l2}, len n^3={l3}, sum={l2 + l3}, b={b}); '
              f'D={D}; 4D>=3b: {4 * D >= 3 * b}; D/b={D / b:.4f}')
        print(f'  time: root {t1 - t0:.1f}s, run {t2 - t1:.1f}s, check {t3 - t2:.1f}s', flush=True)

if __name__ == '__main__':
    main()
