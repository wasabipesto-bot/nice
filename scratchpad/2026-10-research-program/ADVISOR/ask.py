#!/usr/bin/env python3
"""ask.py MODEL PROMPTFILE OUTJSON [MAXTOK] [EFFORT]: one chat completion through OpenRouter for the research program's
outside advisors (README "Outside models as advisors"). The key is read from ~/.config/nice-research/openrouter.env and is
never printed or written anywhere. Prints the cost and token counts; the raw response goes to OUTJSON."""
import json, os, sys, time, urllib.request
model, pf, out = sys.argv[1], sys.argv[2], sys.argv[3]
maxtok = int(sys.argv[4]) if len(sys.argv) > 4 else 30000
effort = sys.argv[5] if len(sys.argv) > 5 else "high"
key = [l.split('=', 1)[1].strip() for l in open(os.path.expanduser('~/.config/nice-research/openrouter.env')) if l.startswith('OPENROUTER_API_KEY=')][0]
body = {"model": model, "messages": [{"role": "user", "content": open(pf).read()}], "max_tokens": maxtok,
        "reasoning": {"effort": effort}, "usage": {"include": True}}
req = urllib.request.Request("https://openrouter.ai/api/v1/chat/completions", data=json.dumps(body).encode(),
                             headers={"Authorization": f"Bearer {key}", "Content-Type": "application/json", "X-Title": "research-advisor"})
t = time.time()
try:
    r = json.load(urllib.request.urlopen(req, timeout=1500))
except urllib.error.HTTPError as e:
    print("HTTP", e.code, e.read().decode()[:600]); sys.exit(1)
json.dump(r, open(out, 'w'), indent=1)
u = r.get('usage', {}); ch = (r.get('choices') or [{}])[0]
print(f"model {r.get('model')} provider {r.get('provider')} finish {ch.get('finish_reason')} {time.time()-t:.0f} s")
print(f"tokens in {u.get('prompt_tokens')} out {u.get('completion_tokens')} (reasoning {(u.get('completion_tokens_details') or {}).get('reasoning_tokens')}) cost ${u.get('cost')}")
print("answer chars", len((ch.get('message') or {}).get('content') or ''))
