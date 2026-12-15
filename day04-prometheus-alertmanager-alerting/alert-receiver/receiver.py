from http.server import BaseHTTPRequestHandler, HTTPServer
import json
from datetime import datetime, timezone


class AlertHandler(BaseHTTPRequestHandler):

    def do_GET(self):
        if self.path == "/health":
            self.send_response(200)
            self.end_headers()
            self.wfile.write(b"Alert receiver is healthy")
        else:
            self.send_response(404)
            self.end_headers()

    def do_POST(self):
        if self.path != "/alerts":
            self.send_response(404)
            self.end_headers()
            return

        length = int(self.headers.get("Content-Length", 0))
        body = self.rfile.read(length)

        try:
            payload = json.loads(body)
            print("\n========== ALERT NOTIFICATION ==========", flush=True)
            print("Received:", datetime.now(timezone.utc).isoformat(), flush=True)
            print("Status:", payload.get("status"), flush=True)

            for alert in payload.get("alerts", []):
                print("Alert:", alert.get("labels", {}).get("alertname"), flush=True)
                print("Severity:", alert.get("labels", {}).get("severity"), flush=True)
                print("Summary:", alert.get("annotations", {}).get("summary"), flush=True)
                print("Description:", alert.get("annotations", {}).get("description"), flush=True)
                print("----------------------------------------", flush=True)

            self.send_response(200)
            self.end_headers()
            self.wfile.write(b"Alert received")

        except (json.JSONDecodeError, ValueError) as error:
            print("Invalid alert payload:", error, flush=True)
            self.send_response(400)
            self.end_headers()


server = HTTPServer(("0.0.0.0", 5001), AlertHandler)
print("Alert receiver listening on port 5001", flush=True)
server.serve_forever()
