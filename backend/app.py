import os
from flask import Flask, jsonify
from flask_cors import CORS

from extensions import db, jwt
from routes.auth import bp as auth_bp
from routes.users import bp as users_bp
from routes.password_reset import bp as password_reset_bp


def create_app():
    app = Flask(__name__)
    CORS(app)

    # ================= JWT =================
    app.config["JWT_SECRET_KEY"] = os.getenv("JWT_SECRET", "dev-secret")

    # ================= DB ==================
    db_user = os.getenv("DB_USER")
    db_password = os.getenv("DB_PASSWORD")
    db_host = os.getenv("DB_HOST")
    db_port = os.getenv("DB_PORT", "3306")
    db_name = os.getenv("DB_NAME")

    if not all([db_user, db_password, db_host, db_name]):
        raise RuntimeError("DB env not set")

    app.config["SQLALCHEMY_DATABASE_URI"] = (
        f"mysql+pymysql://{db_user}:{db_password}"
        f"@{db_host}:{db_port}/{db_name}?charset=utf8mb4"
    )
    app.config["SQLALCHEMY_TRACK_MODIFICATIONS"] = False

    db.init_app(app)
    jwt.init_app(app)

    # =============== routes ===============
    app.register_blueprint(auth_bp)
    app.register_blueprint(users_bp)
    app.register_blueprint(password_reset_bp)

    @app.route("/health")
    def health():
        return jsonify({"status": "ok"})

    return app


app = create_app()

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
