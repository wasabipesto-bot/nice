#!/usr/bin/env python3
"""Round 9, leg L6 (builder K): the kernel stream of the generated case files, OUTSIDE the lock.

One process, sequential: for k in [first, last], compiles ~/research/f12s-r6/src/R9F_Case_<k>.lean to build/ with
`nice -n 19`, `timeout 300`, and appends one line per file to ~/research/r9-l6/out/stream.log:
name, exit code, wall seconds, peak RSS (MB, from wait4), UTC end time. Skips a file whose .olean is newer than its
source (so a restart resumes). Usage: python3 -I stream62.py FIRST LAST
"""
import os, sys, time, subprocess, datetime

BASE = os.path.expanduser('~/research/f12s-r6')
OUT = os.path.expanduser('~/research/r9-l6/out')


def main():
    first, last = int(sys.argv[1]), int(sys.argv[2])
    env = dict(os.environ)
    env['PATH'] = os.path.expanduser('~/.elan/bin') + ':' + env.get('PATH', '')
    env['LEAN_PATH'] = open(os.path.join(BASE, 'leanpath.txt')).read().strip() + ':build'
    log = open(os.path.join(OUT, 'stream.log'), 'a')
    log.write('START %d %d pid %d %s\n' % (first, last, os.getpid(), datetime.datetime.now(datetime.UTC).isoformat()))
    log.flush()
    for k in range(first, last + 1):
        name = 'R9F_Case_%03d' % k
        src = os.path.join(BASE, 'src', name + '.lean')
        ole = os.path.join(BASE, 'build', name + '.olean')
        if os.path.exists(ole) and os.path.getmtime(ole) > os.path.getmtime(src):
            log.write('%s skip (built)\n' % name); log.flush()
            continue
        t = time.time()
        with open(os.path.join(OUT, name + '.log'), 'w') as f:
            p = subprocess.Popen(['nice', '-n', '19', 'timeout', '300', 'lean', '-o', 'build/' + name + '.olean',
                                  'src/' + name + '.lean'], cwd=BASE, env=env, stdout=f, stderr=subprocess.STDOUT)
            _, status, ru = os.wait4(p.pid, 0)
        rc = os.waitstatus_to_exitcode(status)
        log.write('%s exit %d wall %.1f peakMB %d %s\n' % (name, rc, time.time() - t, ru.ru_maxrss // 1024,
                                                         datetime.datetime.now(datetime.UTC).strftime('%H:%M:%S')))
        log.flush()
    log.write('DONE %d %d %s\n' % (first, last, datetime.datetime.now(datetime.UTC).isoformat()))
    log.flush()


if __name__ == '__main__':
    main()
