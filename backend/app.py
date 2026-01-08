from flask import Flask, jsonify, request
from flask_cors import CORS


def create_app():
    app = Flask(__name__)
    CORS(app)

    # ==================================================
    # DEV In-Memory Users (之後會換 DB)
    # ==================================================
    USERS = [
        {
            "id": 1,
            "username": "peter",
            "display_name": "Peter",
            "email": "peter@example.com",
            "role": "admin",
            "password": "admin123",
        },
        {
            "id": 2,
            "username": "test",
            "display_name": "Test User",
            "email": "test@example.com",
            "role": "user",
            "password": "test123",
        },
    ]

    # ==================================================
    # Health
    # ==================================================
    @app.route("/health")
    def health():
        return jsonify({"status": "ok"})

    # ==================================================
    # Auth (DEV TOKEN)
    # ==================================================
    @app.route("/api/auth/login", methods=["POST"])
    def login():
        data = request.json or {}
        for u in USERS:
            if (
                u["username"] == data.get("username")
                and u["password"] == data.get("password")
            ):
                return jsonify(
                    {
                        "access_token": "dev-token-123",
                        "user": {
                            "username": u["username"],
                            "display_name": u["display_name"],
                            "email": u["email"],
                            "role": u["role"],
                        },
                    }
                )
        return jsonify({"error": "login failed"}), 401

    # ==================================================
    # Current User (DEV: 固定 peter)
    # ==================================================
    def current_user():
        return USERS[0]

    @app.route("/api/user/me", methods=["GET"])
    def get_me():
        u = current_user()
        return jsonify(
            {
                "username": u["username"],
                "display_name": u["display_name"],
                "email": u["email"],
                "role": u["role"],
            }
        )

    @app.route("/api/user/me", methods=["PUT"])
    def update_me():
        data = request.json or {}
        u = current_user()
        u["display_name"] = data.get("display_name", u["display_name"])
        u["email"] = data.get("email", u["email"])
        return jsonify({"status": "ok"})

    @app.route("/api/user/change-password", methods=["POST"])
    def change_password():
        data = request.json or {}
        u = current_user()

        if data.get("old_password") != u["password"]:
            return jsonify({"error": "old password incorrect"}), 400

        u["password"] = data.get("new_password")
        return jsonify({"status": "ok"})

    # ==================================================
    # User Management CRUD
    # ==================================================
    @app.route("/api/users", methods=["GET"])
    def list_users():
        return jsonify(
            [
                {
                    "id": u["id"],
                    "username": u["username"],
                    "display_name": u["display_name"],
                    "email": u["email"],
                    "role": u["role"],
                }
                for u in USERS
            ]
        )

    @app.route("/api/users", methods=["POST"])
    def create_user():
        data = request.json or {}
        new_id = max(u["id"] for u in USERS) + 1 if USERS else 1

        user = {
            "id": new_id,
            "username": data["username"],
            "display_name": data.get("display_name", ""),
            "email": data.get("email", ""),
            "role": data.get("role", "user"),
            "password": "123456",  # dev default
        }
        USERS.append(user)
        return jsonify(user)

    @app.route("/api/users/<int:user_id>", methods=["PUT"])
    def update_user(user_id):
        data = request.json or {}
        for u in USERS:
            if u["id"] == user_id:
                u["display_name"] = data.get("display_name", u["display_name"])
                u["email"] = data.get("email", u["email"])
                u["role"] = data.get("role", u["role"])
                return jsonify(u)
        return jsonify({"error": "not found"}), 404

    @app.route("/api/users/<int:user_id>", methods=["DELETE"])
    def delete_user(user_id):
        nonlocal USERS
        USERS = [u for u in USERS if u["id"] != user_id]
        return jsonify({"status": "ok"})

    return app


app = create_app()

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
