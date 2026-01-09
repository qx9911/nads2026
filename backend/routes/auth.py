from flask import Blueprint, request, jsonify
from flask_jwt_extended import create_access_token
from models.user import User

bp = Blueprint("auth", __name__, url_prefix="/api/auth")

@bp.route("/login", methods=["POST"])
def login():
    data = request.json or {}

    user = User.query.filter_by(
        username=data.get("username"),
        is_active=True
    ).first()

    if not user or not user.check_password(data.get("password")):
        return jsonify({"error": "login failed"}), 401

    token = create_access_token(
        identity=user.username,
        additional_claims={
            "uid": user.id,
            "role": user.role
        }
    )

    return jsonify({
        "access_token": token,
        "user": user.to_dict()
    })
