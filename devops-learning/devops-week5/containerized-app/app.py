from http.server import BaseHTTPRequestHandler, HTTPServer
import json
import os
import redis

redis_client = redis.Redis.from_url(
    os.getenv("REDIS_URL", "redis://redis:6379/0"),
    decode_responses=True,
    socket_connect_timeout=2
)

class Handler(BaseHTTPRequestHandler):
    def respond(self, status, data):
        self.send_response(status)
        self.send_header("Content-Type", "application/json")
        self.end_headers()
        self.wfile.write(json.dumps(data).encode())

    def do_GET(self):
        try:
            if self.path == "/health":
                redis_client.ping()
                self.respond(200, {"status": "healthy", "redis": "connected"})

            elif self.path == "/":
                count = redis_client.incr("request_count")
                self.respond(200, {
                    "message": "Containerized API is running",
                    "request_count": count,
                    "environment": os.getenv("APP_ENV", "development")
                })

            else:
                self.respond(404, {"error": "Not found"})

        except redis.RedisError as exc:
            self.respond(503, {
                "status": "unavailable",
                "error": str(exc)
            })

server = HTTPServer(("0.0.0.0", 8000), Handler)
print("API listening on port 8000", flush=True)
server.serve_forever()
