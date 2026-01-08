from flask import Blueprint, request, jsonify
from flask_jwt_extended import create_access_token
from models.user import User

bp = Blueprint("auth", __name__)

@bp.route("/api/auth/login", methods=["POST"])
def login():
    data = request.get_json()
    user = User.query.filter_by(username=data.get("username")).first()

    if not user or not user.active or not user.check_password(data.get("password")):
        return jsonify({"msg": "Bad credentials"}), 401

    token = create_access_token(
        identity=user.username,
        additional_claims={"role": user.role}
    )
    return jsonify({"access_token": token})
