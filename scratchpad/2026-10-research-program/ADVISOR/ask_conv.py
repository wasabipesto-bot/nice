#!/usr/bin/env python3
"""ask_conv.py MODEL OUTJSON MAXTOK EFFORT FILE...: a multi-turn chat completion through OpenRouter. FILEs alternate
user, assistant, user, ... (plain text). The key is read from ~/.config/nice-research/openrouter.env and never printed."""
import json, os, sys, time, urllib.request
model, out, maxtok, effort = sys.argv[1], sys.argv[2], int(sys.argv[3]), sys.argv[4]
msgs = [{"role": "user" if i % 2 == 0 else "assistant", "content": open(f).read()} for i, f in enumerate(sys.argv[5:])]
key = [l.split('=', 1)[1].strip() for l in open(os.path.expanduser('~/.config/nice-research/openrouter.env')) if l.startswith('OPENROUTER_API_KEY=')][0]
body = {"model": model, "messages": msgs, "max_tokens": maxtok, "reasoning": {"effort": effort}, "usage": {"include": True}}
req = urllib.request.Request("https://openrouter.ai/api/v1/chat/completions", data=json.dumps(body).encode(),
                             headers={"Authorization": f"Bearer {key}", "Content-Type": "application/json", "X-Title": "research-advisor"})
t = time.time()
try:
    r = json.load(urllib.request.urlopen(req, timeout=1500))
except urllib.error.HTTPError as e:
    print("HTTP", e.code, e.read().decode()[:600]); sys.exit(1)
json.dump(r, open(out, 'w'), indent=1)
u = r.get('usage', {}); ch = (r.get('choices') or [{}])[0]
print(f"model {r.get('model')} finish {ch.get('finish_reason')} {time.time()-t:.0f} s; tokens in {u.get('prompt_tokens')} out {u.get('completion_tokens')} (reasoning {(u.get('completion_tokens_details') or {}).get('reasoning_tokens')}) cost ${u.get('cost')}")
