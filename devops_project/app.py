from flask import Flask

app = Flask(__name__)

@app.route('/')
def home():
    return """
    <h1>Hello from Thabo's Flask App! 🚀</h1>
    <p>Running in Docker + Kubernetes — Cape Town style 🌍</p>
    <p>Refresh to see this page served from a pod!</p>
    """

@app.route('/health')
def health():
    return {"status": "healthy", "message": "App is running fine"}, 200

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000, debug=True)