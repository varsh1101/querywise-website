"""Serve this folder at http://localhost:8000 with the right file types.

    python serve.py          (or: python serve.py 8080)

Python's plain `http.server` reads file types from the Windows registry, which
often labels .js files as text/plain; browsers then refuse to run them and the
database can't start. This script sets the types explicitly.
"""
import functools
import http.server
import mimetypes
import os
import sys
import webbrowser

for ext, kind in {".js": "text/javascript", ".mjs": "text/javascript", ".wasm": "application/wasm",
                  ".html": "text/html", ".css": "text/css", ".json": "application/json", ".svg": "image/svg+xml"}.items():
    mimetypes.add_type(kind, ext)


class Handler(http.server.SimpleHTTPRequestHandler):
    extensions_map = {**http.server.SimpleHTTPRequestHandler.extensions_map,
                      ".js": "text/javascript", ".mjs": "text/javascript", ".wasm": "application/wasm"}

    def end_headers(self):
        self.send_header("Cache-Control", "no-store")   # always serve the newest files while testing
        super().end_headers()


port = int(sys.argv[1]) if len(sys.argv) > 1 else 8000
here = os.path.dirname(os.path.abspath(__file__))
server = http.server.ThreadingHTTPServer(("127.0.0.1", port), functools.partial(Handler, directory=here))
url = f"http://localhost:{port}"
print(f"QueryWise is running at {url}  (press Ctrl+C to stop)")
webbrowser.open(url)
try:
    server.serve_forever()
except KeyboardInterrupt:
    print("\nStopped.")
