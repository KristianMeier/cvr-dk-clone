from flask import Flask, jsonify
from flask_cors import CORS
import os
import json

app = Flask(__name__)
CORS(app)

# Load the data from the JSON file
with open("data.json", "r") as file:
    api_data = json.load(file)


@app.route("/")
def index():
    return jsonify(api_data)


if __name__ == "__main__":
    PORT = int(os.getenv("PORT", 5000))
    app.run(host="0.0.0.0", port=PORT, debug=True)
