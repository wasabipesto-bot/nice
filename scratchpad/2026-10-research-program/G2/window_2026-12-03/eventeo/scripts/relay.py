#!/usr/bin/env python3
"""Loopback relay in front of the local nice API, for the e2e run.

  relay.py serve LISTEN_PORT API_PORT LOG [BANK]   forward every request unchanged to 127.0.0.1:API_PORT and log
      one line per request (UTC time, method, path, status, upstream ms, request/response bytes). With BANK (a
      file written by `bank`), GET /claim/midout is answered from the bank's genuine claim replies, in order, until
      it is empty; after that it is forwarded like everything else.
  relay.py bank API_PORT N BANK   ask the API for N claims (GET /claim/midout) and store the replies verbatim.

Listens on 127.0.0.1 only. A failure to reach the API answers 502 (a 5xx: the client retries).
"""
import http.client, http.server, json, sys, threading, time, datetime

def now():
    return datetime.datetime.now(datetime.timezone.utc).strftime("%Y-%m-%dT%H:%M:%S.%f")[:-3]

def bank(api_port, n, path):
    with open(path, "a") as f:
        for _ in range(n):
            t0 = time.perf_counter()
            c = http.client.HTTPConnection("127.0.0.1", api_port, timeout=60)
            c.request("GET", "/claim/midout")
            r = c.getresponse(); body = r.read(); c.close()
            ms = (time.perf_counter() - t0) * 1000
            rec = {"t": now(), "status": r.status, "ctype": r.getheader("Content-Type"), "body": body.decode(), "ms": round(ms, 3)}
            f.write(json.dumps(rec) + "\n"); print(json.dumps(rec), flush=True)
            if r.status != 200:
                break

def serve(port, api_port, log, bank_path=None):
    lock = threading.Lock()
    banked = []
    if bank_path:
        with open(bank_path) as f:
            banked = [json.loads(l) for l in f if l.strip()]
        banked = [b for b in banked if b["status"] == 200]
    logf = open(log, "a", buffering=1)

    class H(http.server.BaseHTTPRequestHandler):
        protocol_version = "HTTP/1.1"
        def log_message(self, *a):
            pass
        def handle_one(self):
            n = int(self.headers.get("Content-Length") or 0)
            body = self.rfile.read(n) if n else None
            t = now()
            src = "api"
            rec = None
            if self.command == "GET" and self.path == "/claim/midout":
                with lock:
                    if banked:
                        rec = banked.pop(0); left = len(banked)
            t0 = time.perf_counter()
            if rec is not None:
                status, ctype, out = rec["status"], rec["ctype"], rec["body"].encode()
                src = f"bank({left} left)"
            else:
                try:
                    c = http.client.HTTPConnection("127.0.0.1", api_port, timeout=120)
                    hdrs = {k: v for k, v in self.headers.items() if k.lower() not in ("host", "connection")}
                    c.request(self.command, self.path, body=body, headers=hdrs)
                    r = c.getresponse(); out = r.read(); status = r.status; ctype = r.getheader("Content-Type"); c.close()
                except Exception as e:
                    status, ctype, out = 502, "text/plain", f"relay: API unreachable: {e}".encode(); src = "relay-502"
            ms = (time.perf_counter() - t0) * 1000
            self.send_response(status)
            if ctype:
                self.send_header("Content-Type", ctype)
            if status not in (204, 304):
                self.send_header("Content-Length", str(len(out)))
            self.end_headers()
            if status not in (204, 304):
                self.wfile.write(out)
            logf.write(f"{t} {self.command} {self.path} {status} {ms:.3f}ms req={len(body) if body else 0}B resp={len(out)}B {src}"
                       + (f" body={out.decode(errors='replace')[:200]}" if self.path.startswith("/claim") or status >= 300 else "")
                       + (f" sub={body.decode(errors='replace')[:160]}" if body and status >= 300 else "") + "\n")
        do_GET = handle_one
        do_POST = handle_one

    srv = http.server.ThreadingHTTPServer(("127.0.0.1", port), H)
    logf.write(f"{now()} relay listening 127.0.0.1:{port} -> 127.0.0.1:{api_port}, {len(banked)} banked claims\n")
    srv.serve_forever()

if __name__ == "__main__":
    if sys.argv[1] == "serve":
        serve(int(sys.argv[2]), int(sys.argv[3]), sys.argv[4], sys.argv[5] if len(sys.argv) > 5 else None)
    elif sys.argv[1] == "bank":
        bank(int(sys.argv[2]), int(sys.argv[3]), sys.argv[4])
