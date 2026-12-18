from http.server import BaseHTTPRequestHandler, HTTPServer
from urllib.parse import urlsplit
import json
from datetime import datetime, timezone


class HealthHandler(BaseHTTPRequestHandler):

    def do_GET(self):

        path = urlsplit(self.path).path

        if path == "/health":
            response = {
                "status": "healthy",
                "service": "day07-demo-app",
                "timestamp": datetime.now(timezone.utc).isoformat()
            }

            self.send_response(200)
            self.send_header("Content-Type", "application/json")
            self.end_headers()
            self.wfile.write(json.dumps(response).encode())

        elif path == "/":
            self.send_response(200)
            self.send_header("Content-Type", "text/plain")
            self.end_headers()
            self.wfile.write(
                b"Day 07 Synthetic Monitoring Application"
            )

        else:
            self.send_response(404)
            self.end_headers()
            self.wfile.write(b"Not Found")


server = HTTPServer(("0.0.0.0", 8080), HealthHandler)

print("Application running on port 8080", flush=True)

server.serve_forever()
