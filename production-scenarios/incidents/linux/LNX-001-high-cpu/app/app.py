#!/usr/bin/env python3

import os
import json
import time
import hashlib
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from urllib.parse import urlparse, parse_qs

PORT = int(os.environ.get("APP_PORT", "8080"))


class Handler(BaseHTTPRequestHandler):

    def send_json(self, status, data):
        body = json.dumps(data).encode()
        self.send_response(status)
        self.send_header("Content-Type", "application/json")
        self.send_header("Content-Length", str(len(body)))
        self.end_headers()
        self.wfile.write(body)

    def do_GET(self):
        path = urlparse(self.path)

        if path.path == "/":
            self.send_json(200, {
                "application": "Enterprise Web Application",
                "status": "running"
            })

        elif path.path == "/health":
            self.send_json(200, {
                "status": "healthy"
            })

        elif path.path == "/work":
            params = parse_qs(path.query)
            iterations = int(params.get("iterations", ["50000"])[0])

            if iterations < 1 or iterations > 200000:
                self.send_json(400, {"error": "Invalid iterations"})
                return

            start = time.perf_counter()
            result = b"enterprise"

            for _ in range(iterations):
                result = hashlib.sha256(result).digest()

            elapsed = time.perf_counter() - start

            self.send_json(200, {
                "status": "completed",
                "processing_time_seconds": round(
                    time.perf_counter() - start, 4
                ),
                "iterations": iterations
            })

        else:
            self.send_json(404, {"error": "Not Found"})

    def log_message(self, format, *args):
        print("[APP] " + format % args, flush=True)


if __name__ == "__main__":
    server = ThreadingHTTPServer(("0.0.0.0", PORT), Handler)

    print("Enterprise Web Application starting...", flush=True)
    print(f"Listening on port {PORT}", flush=True)

    try:
        server.serve_forever()
    finally:
        server.server_close()
