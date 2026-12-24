import os
from flask import Flask, render_template

app = Flask(__name__)
VERSION = os.environ.get("APP_VERSION", "v1")
BROKEN = os.environ.get("BROKEN", "0") == "1"

PRODUCTS = [
    {"name": "Apex Carbon Helmet", "price": 289},
    {"name": "Apex Riding Jacket", "price": 199},
    {"name": "Apex Gloves", "price": 59},
    {"name": "Apex Boots", "price": 149},
]


@app.route("/")
def home():
    if BROKEN:
        return "Internal error", 500
    return render_template("home.html", products=PRODUCTS, version=VERSION)


@app.route("/health")
def health():
    return {"status": "ok", "version": VERSION}


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
