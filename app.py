from flask import Flask
import os, redis

r = redis.Redis(
    host=os.getenv('REDIS_HOST', 'redis'),
    port=int(os.getenv('REDIS_PORT', '6379')),
    db=0,
    decode_responses=True
)

app = Flask(__name__)

@app.route("/")
def index():
    count = r.incr("hits")
    return f"Hello! This page has been visited {count} times.\n"

@app.route("/set/<key>/<value>")
def set_kv(key, value):
    r.set(key, value)
    return "OK\n"

@app.route("/get/<key>")
def get_kv(key):
    v = r.get(key)
    return (v if v else "NULL") + "\n"

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=int(os.getenv("PORT", "5000")))
