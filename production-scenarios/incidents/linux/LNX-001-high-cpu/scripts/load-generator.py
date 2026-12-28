#!/usr/bin/env python3

import sys
import time
import urllib.request
from concurrent.futures import ThreadPoolExecutor

PORT = int(sys.argv[1])
DURATION = int(sys.argv[2])
WORKERS = int(sys.argv[3])

URL = f"http://127.0.0.1:{PORT}/work?iterations=200000"
deadline = time.monotonic() + DURATION


def worker():
    while time.monotonic() < deadline:
        try:
            with urllib.request.urlopen(URL, timeout=5) as response:
                response.read()
        except Exception:
            time.sleep(0.2)


print("Workload generator started", flush=True)

with ThreadPoolExecutor(max_workers=WORKERS) as pool:
    futures = [pool.submit(worker) for _ in range(WORKERS)]
    for future in futures:
        future.result()

print("Workload generator stopped", flush=True)
