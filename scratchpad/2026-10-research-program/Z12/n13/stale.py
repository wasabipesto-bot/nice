#!/usr/bin/env python3
"""N5 (ours): import graph of the port fork and the set STALE.txt.

Usage: python3 -I stale.py PORT AUDIT [--graph out.tsv | --check MOD | --order FILE]
  PORT  = ~/research/nice1-port   (fork: tree/ sources, build/ oleans, done/<m>.rec records)
  AUDIT = ~/research/nice1-audit  (read only: tree/ sources, build/ oleans)

A module's effective .olean is the fork's if build/<m>.olean exists there, else the audit's
(LEAN_PATH lists the fork's build first). A module is VALID when
  - its effective olean is the audit's: its fork source equals the audit's source byte for byte
    and every project import is valid with the audit's olean too ("audit-valid");
  - its effective olean is the fork's: done/<m>.rec records the sha256 of the current fork source,
    and every project import is valid and its effective olean is not newer than this one.
STALE.txt = every module of order.txt that is not valid, in import order. A module is safe to
compile only if none of its transitive imports is stale (port.sh checks this before each compile).
"""
import hashlib, os, re, sys

def sha(path):
    with open(path, 'rb') as f:
        return hashlib.sha256(f.read()).hexdigest()

def rel(m):
    return m.replace('.', '/')

def imports(path, mods):
    # N13: a head comment of several lines (/- ... -/) is skipped as a whole; the N5 version stopped at its
    # second line and so returned no imports for a file that begins with one (four modules of the tree).
    out, depth = [], 0
    with open(path, encoding='utf-8') as f:
        for line in f:
            s = line.strip()
            if depth or s.startswith('/-'):
                depth = max(0, depth + s.count('/-') - s.count('-/'))
                continue
            if s.startswith('import '):
                for name in s[len('import '):].split():
                    if name in mods:
                        out.append(name)
            elif s and not s.startswith('--') and not s.startswith('prelude'):
                break
    return out

def main():
    port, audit = sys.argv[1], sys.argv[2]
    order = [l.strip() for l in open(os.path.join(port, 'order.txt')) if l.strip()]
    mods = set(order)
    imp = {m: imports(os.path.join(port, 'tree', rel(m) + '.lean'), mods) for m in order}
    audit_valid, valid, eff_time = {}, {}, {}
    for m in order:  # order.txt is a topological order (the audit compiled in it)
        src_p = os.path.join(port, 'tree', rel(m) + '.lean')
        src_a = os.path.join(audit, 'tree', rel(m) + '.lean')
        same = os.path.exists(src_a) and sha(src_p) == sha(src_a)
        audit_valid[m] = same and all(audit_valid[i] for i in imp[m])
        po = os.path.join(port, 'build', rel(m) + '.olean')
        rec = os.path.join(port, 'done', m + '.rec')
        if os.path.exists(po):
            t = os.path.getmtime(po)
            ok = os.path.exists(rec) and open(rec).read().split()[0] == sha(src_p)
            ok = ok and all(valid[i] and eff_time[i] <= t for i in imp[m])
            valid[m], eff_time[m] = ok, t
        else:
            valid[m], eff_time[m] = audit_valid[m], 0.0
    stale = [m for m in order if not valid[m]]
    if '--check' in sys.argv:  # exit 3 if a transitive import of MOD is stale (MOD itself may be)
        mod = sys.argv[sys.argv.index('--check') + 1]
        up, todo = set(), list(imp[mod])
        while todo:
            x = todo.pop()
            if x not in up:
                up.add(x); todo.extend(imp[x])
        bad = [m for m in order if m in up and not valid[m]]
        if bad:
            print('STALE IMPORTS of ' + mod + ': ' + ' '.join(bad))
            sys.exit(3)
        print('ok ' + mod)
        return
    if '--order' in sys.argv:  # print the given modules (file) in import order
        want = set(l.strip() for l in open(sys.argv[sys.argv.index('--order') + 1]) if l.strip())
        unknown = want - set(order)
        if unknown:
            print('UNKNOWN ' + ' '.join(sorted(unknown))); sys.exit(4)
        print('\n'.join(m for m in order if m in want))
        return
    with open(os.path.join(port, 'STALE.txt'), 'w') as f:
        f.write(''.join(m + '\n' for m in stale))
    if '--graph' in sys.argv:
        with open(sys.argv[sys.argv.index('--graph') + 1], 'w') as f:
            for m in order:
                f.write(m + '\t' + ' '.join(imp[m]) + '\n')
    print(f'modules {len(order)} stale {len(stale)}')

if __name__ == '__main__':
    main()
