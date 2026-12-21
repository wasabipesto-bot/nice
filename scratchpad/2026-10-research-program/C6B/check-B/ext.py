import json, sys
for fn in sys.argv[1:]:
  for l in open(fn):
    if l.startswith('{'):
        R=json.loads(l); print(R['k'],R['ell0'],'rss',int(R['maxrss_MB']))
        for n,f in R['families'].items():
            if 'measured_U' in f: print('  ',n,'claimed',[round(x,3) for x in f['arc_U']],'measured',[round(x,3) for x in f['measured_U']],'inside',f['frac_inside'],'copies',f['copies'])
