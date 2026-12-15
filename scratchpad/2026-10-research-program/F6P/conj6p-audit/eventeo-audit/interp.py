#!/usr/bin/env python3
"""F6P auditor's own interpreter of the pinned RAM (`NicenessConjectures/Machine.lean` at 7eb2feab) and the
auditor's own transcription of the dispatch table of `F6P.progP` (written from `F6P/Dispatch.lean`'s docstring
and definitions `cmpOps`, `unit`, `clearOps`, `disp`, `keys`; not copied from Lean output).

Stored roots are dummies of the maximal admissible bit length k * rootBound(2^k) (n in I(2^k) means
n < b^rootBound, rootBound = (b-2)//5 + 1).  For k <= REAL_K a real Python int (2^B - 1) is used; above that a
symbolic value `Big(B)` carrying only its bit length: `const` may load it (cost 1 + bits), any arithmetic on it
raises, which also checks that the table never computes with a stored root.

usage: interp.py table            (all 25 small members, two large members, non-members)
       interp.py full F6R_prog.txt b ...   (table + F6R's program relocated at 203, run on [b])
"""
import sys

REAL_K = 23

class Big:
    def __init__(self, nbits): self.nbits = nbits
    def __repr__(self): return f"Big({self.nbits} bits)"

def bits(v):                         # RAM.bits = Nat.size
    return v.nbits if isinstance(v, Big) else v.bit_length()

def num(v):
    if isinstance(v, Big):
        raise RuntimeError("arithmetic on a stored root")
    return v

def run(prog, inp, stop_pc=None, max_steps=10**8):
    """Machine.lean literally. Returns (pc, mem dict, cost, steps, how)."""
    mem = {i: v for i, v in enumerate(inp)}
    g = lambda a: mem.get(a, 0)
    pc = cost = steps = 0
    while True:
        if stop_pc is not None and pc == stop_pc:
            return pc, mem, cost, steps, "reached stop_pc"
        if pc >= len(prog):
            return pc, mem, cost, steps, "ran off the end"      # p[pc]? = none -> step = none
        ins = prog[pc]
        op = ins[0]
        if op == "halt":
            return pc, mem, cost, steps, "halt"                  # step = none, cost 0
        steps += 1
        if steps > max_steps:
            return pc, mem, cost, steps, "step limit"
        if op == "const":
            _, d, v = ins
            mem[d] = v; cost += 1 + bits(v); pc += 1
        elif op in ("add", "sub", "mul", "div", "mod"):
            _, d, x, y = ins
            a, b = num(g(x)), num(g(y))
            if op == "add": r = a + b
            elif op == "sub": r = a - b if a >= b else 0         # truncated
            elif op == "mul": r = a * b
            elif op == "div": r = a // b if b else 0             # x / 0 = 0
            else: r = a % b if b else a                          # x % 0 = x
            mem[d] = r; cost += 1 + bits(a) + bits(b) + bits(r); pc += 1
        elif op == "load":
            _, d, a = ins
            addr = num(g(a)); v = g(addr)
            mem[d] = v; cost += 1 + bits(addr) + bits(v); pc += 1
        elif op == "store":
            _, a, s = ins
            addr = num(g(a)); v = g(s)
            mem[addr] = v; cost += 1 + bits(addr) + bits(v); pc += 1
        elif op == "jz":
            _, x, t = ins
            v = g(x)
            cost += 1 + bits(v)
            pc = t if (not isinstance(v, Big) and v == 0) else pc + 1
        elif op == "jmp":
            _, t = ins
            cost += 1; pc = t
        else:
            raise ValueError(ins)

# ---------------------------------------------------------------- my transcription of the table
KEYS = [k for k in range(3, 36) if k % 4 != 0]

def rootbound(b): return (b - 2) // 5 + 1 if b >= 2 else 1

def dummy_root(k):
    nb = k * rootbound(2 ** k)
    return ((1 << nb) - 1) if k <= REAL_K else Big(nb), nb

def table(roots):
    prog = []
    for k in KEYS:
        o = len(prog)
        prog += [("const", 101, 2 ** k), ("sub", 102, 0, 101), ("sub", 103, 101, 0), ("add", 102, 102, 103),
                 ("jz", 102, o + 6), ("jmp", o + 8), ("const", 0, roots[k]), ("halt",)]
    prog += [("const", 101, 0), ("const", 102, 0), ("const", 103, 0)]
    return prog

def load_f6r(path):
    out = []
    for line in open(path):
        w = line.split()
        if not w: continue
        if w[0] == "END": return out
        out.append((w[0],) + tuple(int(x) for x in w[1:]))
    raise SystemExit("no END")

def relocate(prog, off):
    r = []
    for ins in prog:
        if ins[0] == "jz": r.append(("jz", ins[1], ins[2] + off))
        elif ins[0] == "jmp": r.append(("jmp", ins[1] + off))
        else: r.append(ins)
    return r

def main():
    roots, nbits = {}, {}
    for k in KEYS:
        roots[k], nbits[k] = dummy_root(k)
    tab = table(roots)
    assert len(tab) == 203, len(tab)
    if sys.argv[1] == "table":
        print(f"keys ({len(KEYS)}): {KEYS}")
        print("k  halted_by  pc  cell0==stored  cost  table_part(=cost-1-bits n)  bound_table=8475+225k  "
              "bits_n  k*2^k  pkg_bound=8475+225k+bits_n  5191*8^k_ok")
        allok = True
        for k in KEYS:
            pc, mem, cost, steps, how = run(tab, [2 ** k])
            stored_ok = mem.get(0) is roots[k]
            tab_part = cost - 1 - nbits[k]
            bt = 8475 + 225 * k
            ok = (how == "halt" and stored_ok and tab_part <= bt and nbits[k] <= k * 2 ** k
                  and cost <= bt + nbits[k] and cost <= 5191 * 8 ** k
                  and all(v == 0 for a, v in mem.items() if a not in (0, 101, 102, 103)))
            allok &= ok
            print(k, how, pc, stored_ok, cost, tab_part, bt, nbits[k], k * 2 ** k, bt + nbits[k], cost <= 5191 * 8 ** k,
                  "OK" if ok else "FAIL")
        print("ALL SMALL OK" if allok else "SMALL FAILURE")
        # large members: must reach 203 with memory = initial memory
        for k in (36 + 1, 38, 39, 41, 50, 100, 1000):
            b = 2 ** k
            pc, mem, cost, steps, how = run(tab, [b], stop_pc=203)
            nz = {a: v for a, v in mem.items() if v != 0}
            bound = 25 * (6 + 9 * (k + 1 + 36)) + 3
            print(f"large k={k} 4|k={k%4==0}: {how} pc={pc} nonzero cells={sorted(nz)} cell0==b {mem.get(0)==b} "
                  f"cost={cost} pkg table+clear bound 25*unitB+3={bound} ok={cost<=bound}")
        # non-members: where does the table send them?
        for b in [0, 1, 2, 4, 12, 16, 2 ** 4, 2 ** 8, 2 ** 12, 2 ** 32, 2 ** 36, 2 ** 40, 3 * 2 ** 10]:
            pc, mem, cost, steps, how = run(tab, [b], stop_pc=203)
            nz = {a: v for a, v in mem.items() if v != 0}
            print(f"non-member b={b}: {how} pc={pc} nonzero cells={sorted(nz)} cost={cost}")
    elif sys.argv[1] == "full":
        f6r = load_f6r(sys.argv[2])
        prog = tab + relocate(f6r, 203)
        print("full program length", len(prog))
        for b in map(int, sys.argv[3:]):
            pc, mem, cost, steps, how = run(prog, [b], max_steps=2 * 10 ** 6)
            c0 = mem.get(0)
            print(f"b={b}: {how} pc={pc} steps={steps} cost={cost} cell0={c0 if bits(c0) < 80 else repr(bits(c0))+' bits'}")

if __name__ == "__main__":
    main()
