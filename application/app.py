
from flask import Flask, jsonify
import os

app = Flask(__name__)

APP_VERSION = "1.0.0"

@app.route("/")
def home():
    return jsonify({
        "message": "Welcome to the Production-Ready GCP DevOps Platform!",
        "status": "running",
        "version": APP_VERSION
    })

@app.route("/health")
def health():
    return jsonify({
        "status": "healthy"
    }), 200

@app.route("/version")
def version():
    return jsonify({
        "version": APP_VERSION
    })

if __name__ == "__main__":
    port = int(os.environ.get("PORT", 8080))
    app.run(host="0.0.0.0", port=port, debug=False)
