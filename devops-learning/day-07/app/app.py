from http.server import BaseHTTPRequestHandler, HTTPServer

class Handler(BaseHTTPRequestHandler):
    def do_GET(self):
        self.send_response(200)
        self.send_header("Content-Type", "text/plain")
        self.end_headers()
        self.wfile.write(b"Application is healthy")

server = HTTPServer(("127.0.0.1", 8081), Handler)

print("Application listening on port 8081")

server.serve_forever()
