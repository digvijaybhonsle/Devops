import os
from http.server import BaseHTTPRequestHandler, HTTPServer

VERSION = os.getenv("APP_VERSION", "unknown")


class Handler(BaseHTTPRequestHandler):
    def do_GET(self):
        body = f"Application version: {VERSION}\n"

        self.send_response(200)
        self.send_header("Content-Type", "text/plain")
        self.end_headers()
        self.wfile.write(body.encode())


server = HTTPServer(("0.0.0.0", 8000), Handler)

print(f"Starting application {VERSION}", flush=True)

server.serve_forever()
