from flask import Blueprint, jsonify
from flask_jwt_extended import jwt_required
from models.user import User

bp = Blueprint("users", __name__)

@bp.route("/api/users", methods=["GET"])
@jwt_required()
def list_users():
    return jsonify([
        {
            "username": u.username,
            "role": u.role,
            "active": u.active
        }
        for u in User.query.order_by(User.id).all()
    ])
