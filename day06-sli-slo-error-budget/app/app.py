from flask import Flask, request, jsonify
from prometheus_client import Counter, Histogram, make_wsgi_app
from werkzeug.middleware.dispatcher import DispatcherMiddleware
from werkzeug.wrappers import Response
import time

app = Flask(__name__)

REQUESTS = Counter(
    "http_requests_total",
    "Total HTTP requests",
    ["method", "endpoint", "status"]
)

LATENCY = Histogram(
    "http_request_duration_seconds",
    "HTTP request duration",
    ["endpoint"],
    buckets=(0.05, 0.1, 0.2, 0.3, 0.5, 1, 2, 5)
)

@app.before_request
def start_timer():
    request.start_time = time.perf_counter()

@app.after_request
def record_metrics(response):
    duration = time.perf_counter() - request.start_time

    REQUESTS.labels(
        method=request.method,
        endpoint=request.path,
        status=str(response.status_code)
    ).inc()

    LATENCY.labels(endpoint=request.path).observe(duration)
    return response

@app.route("/")
def home():
    return jsonify({
        "message": "Day 06 SRE SLI/SLO application",
        "status": "healthy"
    })

@app.route("/health")
def health():
    return jsonify({"status": "UP"}), 200

@app.route("/simulate")
def simulate():
    delay = min(max(float(request.args.get("delay", 0)), 0), 5)
    fail = request.args.get("fail", "0") == "1"

    time.sleep(delay)

    if fail:
        return jsonify({"status": "ERROR"}), 500

    return jsonify({"status": "SUCCESS"}), 200

app.wsgi_app = DispatcherMiddleware(
    app.wsgi_app,
    {"/metrics": make_wsgi_app()}
)

if __name__ == "__main__":
    from werkzeug.serving import run_simple
    run_simple("0.0.0.0", 8000, app)
