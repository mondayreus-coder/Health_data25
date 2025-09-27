from flask import Flask, g, jsonify
import sqlite3

DATABASE = 'hepatitis_b_data.db'

app = Flask(__name__)

def get_db():
    if 'db' not in g:
        g.db = sqlite3.connect(DATABASE)
        g.db.row_factory = sqlite3.Row
    return g.db

@app.teardown_appcontext
def close_db(error):
    db = g.pop('db', None)
    if db is not None:
        db.close()

@app.route('/')
def index():
    return "Welcome to the Health Data App!"

@app.route('/patients')
def patients():
    db = get_db()
    patients = db.execute('SELECT * FROM Patients').fetchall()
    return jsonify([dict(row) for row in patients])

# Add more routes as needed for Studies, TestResults, etc.