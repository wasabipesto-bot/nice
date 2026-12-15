# Referee interpreter of Niceness.RAM (Machine.lean at 7eb2feab), written from the Lean text:
#   const d v      : m[d] := v,                    cost 1 + bits v
#   add/sub/mul/div/mod d x y : m[d] := m[x] op m[y]  (sub truncated, x/0 = 0, x%0 = x),
#                    cost 1 + bits m[x] + bits m[y] + bits result
#   jz x t         : pc := t if m[x] = 0 else pc+1, cost 1 + bits m[x]
#   jmp t          : pc := t, cost 1
#   pc >= len(prog) (or halt): no step; RunsTo.done, cost 0.   bits = Nat.size = int.bit_length.
#
# Two modes.  literal: every instruction is executed.  fast: a loop whose code is exactly
#   jz i (o+4); mul y y B; sub i i c; jmp o     with m[c] = 1 and m[y], m[B] powers of two
# is replaced by its closed form (F6R.pow_iter, proved in Lean) with its EXACT cost summed pass by pass
# (validated against literal mode on every k where both run).  Multiplication by a power of two is done by a shift
# (an exact implementation of the same product) in both modes.
import time, pickle, os

def bits(v): return v.bit_length()

def is_pow2(v): return v > 0 and (v & (v - 1)) == 0

def exact_mul(a, b):
    # same value as a * b; shift when one factor is a power of two (only tested on the smaller one first)
    if a.bit_length() > b.bit_length():
        a, b = b, a
    if is_pow2(a):
        return b << (a.bit_length() - 1)
    if b.bit_length() < 4096 or not is_pow2(b):
        return a * b
    return a << (b.bit_length() - 1)

def arith(op, x, y):
    if op == 'add': return x + y
    if op == 'sub': return x - y if x >= y else 0
    if op == 'mul': return exact_mul(x, y)
    if op == 'div': return x // y if y != 0 else 0
    if op == 'mod': return x % y if y != 0 else x
    raise ValueError(op)

class Run:
    def __init__(self, prog, inp, offsets=None):
        self.prog = prog
        self.mem = {}
        for i, v in enumerate(inp):
            self.mem[i] = v
        self.pc = 0
        self.cost = 0
        self.steps = 0
        self.offsets = offsets or []
        self.seen = {}          # segment index -> (cost at first arrival, snapshot of mem)
        self.fast_used = 0

    def g(self, r): return self.mem.get(r, 0)

    def record(self):
        if self.pc in self.offsets_set and self.offsets_idx[self.pc] not in self.seen:
            self.seen[self.offsets_idx[self.pc]] = (self.cost, dict(self.mem))

    def try_fast(self):
        p, pc = self.prog, self.pc
        if pc + 3 >= len(p): return False
        a, b, c, d = p[pc], p[pc + 1], p[pc + 2], p[pc + 3]
        if not (a[0] == 'jz' and a[2] == pc + 4 and b[0] == 'mul' and b[1] == b[2] and c[0] == 'sub'
                and c[1] == c[2] == a[1] and d == ('jmp', pc)):
            return False
        i, y, B, c1 = a[1], b[1], b[3], c[3]
        if len({i, y, B, c1}) < 4: return False
        n, y0, Bv = self.g(i), self.g(y), self.g(B)
        if self.g(c1) != 1 or not is_pow2(y0) or not is_pow2(Bv):
            return False
        ey, eB = y0.bit_length() - 1, Bv.bit_length() - 1
        bB = eB + 1
        total = 0
        for j in range(n):
            ij = n - j
            bi = ij.bit_length()
            byj = ey + j * eB + 1
            total += (1 + bi) + (1 + byj + bB + (byj + eB)) + (1 + bi + 1 + (ij - 1).bit_length()) + 1
        total += 1  # the last test, on i = 0
        self.cost += total
        self.steps += 4 * n + 1
        self.mem[y] = 1 << (ey + n * eB)
        self.mem[i] = 0
        self.pc = pc + 4
        self.fast_used += 1
        return True

    def run(self, fast=False, budget=None, maxsteps=None):
        self.offsets_set = set(self.offsets)
        self.offsets_idx = {o: i for i, o in enumerate(self.offsets)}
        p = self.prog
        t0 = time.time()
        while self.pc < len(p):
            self.record()
            if fast and p[self.pc][0] == 'jz' and self.try_fast():
                continue
            ins = p[self.pc]
            op = ins[0]
            if op == 'const':
                self.mem[ins[1]] = ins[2]
                self.cost += 1 + bits(ins[2])
                self.pc += 1
            elif op == 'jz':
                v = self.g(ins[1])
                self.cost += 1 + bits(v)
                self.pc = ins[2] if v == 0 else self.pc + 1
            elif op == 'jmp':
                self.cost += 1
                self.pc = ins[1]
            elif op == 'halt':
                break
            else:
                x, y = self.g(ins[2]), self.g(ins[3])
                r = arith(op, x, y)
                self.cost += 1 + bits(x) + bits(y) + bits(r)
                self.mem[ins[1]] = r
                self.pc += 1
            self.steps += 1
            if maxsteps is not None and self.steps >= maxsteps:
                return False
            if budget is not None and (self.steps & 1023) == 0 and time.time() - t0 > budget:
                return False
        self.record()
        self.seen.setdefault(len(self.offsets), (self.cost, dict(self.mem)))
        return True

    def save(self, path):
        tmp = path + '.tmp'
        with open(tmp, 'wb') as f:
            pickle.dump({'mem': self.mem, 'pc': self.pc, 'cost': self.cost, 'steps': self.steps,
                         'seen': {i: (c, None) for i, (c, _) in self.seen.items()},
                         'fast_used': self.fast_used}, f, protocol=5)
        os.replace(tmp, path)

    @staticmethod
    def load(prog, path, offsets):
        with open(path, 'rb') as f:
            d = pickle.load(f)
        r = Run(prog, [], offsets)
        r.mem, r.pc, r.cost, r.steps, r.seen, r.fast_used = d['mem'], d['pc'], d['cost'], d['steps'], d['seen'], d['fast_used']
        return r
