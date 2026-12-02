#!/usr/bin/env python3
"""A recording HTTP proxy on 127.0.0.1: forwards every request to an upstream
API on 127.0.0.1 and appends (method, path, request body, status, reply body)
as one JSON line per exchange to LOG.

usage: proxy.py LISTEN_PORT UPSTREAM_PORT LOG"""
import json
import sys
import threading
import urllib.error
import urllib.request
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer

LISTEN, UP, LOG = int(sys.argv[1]), int(sys.argv[2]), sys.argv[3]
lock = threading.Lock()
seq = [0]


class H(BaseHTTPRequestHandler):
    protocol_version = "HTTP/1.1"

    def log_message(self, *a):
        pass

    def handle_one(self, method):
        n = int(self.headers.get("Content-Length") or 0)
        body = self.rfile.read(n) if n else b""
        req = urllib.request.Request(f"http://127.0.0.1:{UP}{self.path}", data=body if method == "POST" else None,
                                     method=method)
        if self.headers.get("Content-Type"):
            req.add_header("Content-Type", self.headers["Content-Type"])
        try:
            with urllib.request.urlopen(req, timeout=120) as r:
                status, reply, ctype = r.status, r.read(), r.headers.get("Content-Type")
        except urllib.error.HTTPError as e:
            status, reply, ctype = e.code, e.read(), e.headers.get("Content-Type")
        with lock:
            seq[0] += 1
            with open(LOG, "a") as f:
                f.write(json.dumps({"seq": seq[0], "method": method, "path": self.path,
                                    "request": body.decode(errors="replace"), "status": status,
                                    "reply": reply.decode(errors="replace")}) + "\n")
        self.send_response(status)
        if ctype:
            self.send_header("Content-Type", ctype)
        self.send_header("Content-Length", str(len(reply)))
        self.end_headers()
        self.wfile.write(reply)

    def do_GET(self):
        self.handle_one("GET")

    def do_POST(self):
        self.handle_one("POST")


ThreadingHTTPServer(("127.0.0.1", LISTEN), H).serve_forever()
