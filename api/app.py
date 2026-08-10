from flask import Flask, jsonify
import psycopg2

app = Flask(__name__)

def get_db_connection():
    return psycopg2.connect(
        host='localhost',
        database='minicorp',
        user='appuser',
        password='SecurePass123!'
    )

@app.route('/')
def home():
    return jsonify({
        "service": "MiniCorp API",
        "status": "running",
        "version": "1.0"
    })

@app.route('/employees')
def get_employees():
    conn = get_db_connection()
    cur = conn.cursor()
    cur.execute('SELECT id, name, department, salary, joined_date FROM employees;')
    rows = cur.fetchall()
    cur.close()
    conn.close()
    
    employees = []
    for row in rows:
        employees.append({
            "id": row[0],
            "name": row[1],
            "department": row[2],
            "salary": float(row[3]),
            "joined_date": str(row[4])
        })
    
    return jsonify({"employees": employees})

@app.route('/health')
def health():
    return jsonify({"status": "healthy"})

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000)
