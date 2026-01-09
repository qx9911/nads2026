from flask import Blueprint, request, jsonify
from flask_jwt_extended import jwt_required, get_jwt_identity, get_jwt
from extensions import db
from models.user import User
from utils.audit import log_action

users_bp = Blueprint("users", __name__, url_prefix="/api/users")


def require_admin():
    claims = get_jwt()
    if claims.get("role") != "admin":
        return False
    return True


@users_bp.route("", methods=["GET"])
@jwt_required()
def list_users():
    if not require_admin():
        return jsonify({"error": "forbidden"}), 403

    keyword = request.args.get("keyword", "").strip()
    page = int(request.args.get("page", 1))
    page_size = int(request.args.get("page_size", 10))

    query = User.query

    if keyword:
        like = f"%{keyword}%"
        query = query.filter(
            (User.username.like(like)) |
            (User.name.like(like)) |
            (User.email.like(like))
        )

    total = query.count()
    users = (
        query
        .order_by(User.id.asc())
        .offset((page - 1) * page_size)
        .limit(page_size)
        .all()
    )

    return jsonify({
        "items": [u.to_dict() for u in users],
        "total": total
    })


@users_bp.route("", methods=["POST"])
@jwt_required()
def create_user():
    if not require_admin():
        return jsonify({"error": "forbidden"}), 403

    actor = get_jwt_identity()
    data = request.json

    user = User(
        username=data["username"],
        email=data["email"],
        name=data.get("name"),
        phone=data.get("phone"),
        role=data.get("role", "user"),
        employee_no=data.get("employee_no"),
        line_id=data.get("line_id"),
        is_active=data.get("is_active", True),
    )
    user.set_password(data.get("password", "123456"))

    db.session.add(user)
    db.session.commit()

    log_action(
        actor=actor,
        action="create_user",
        target=user.username,
        detail=str(data),
    )

    return jsonify({"message": "ok"})


@users_bp.route("/<int:uid>", methods=["PUT"])
@jwt_required()
def update_user(uid):
    if not require_admin():
        return jsonify({"error": "forbidden"}), 403

    actor = get_jwt_identity()
    user = User.query.get_or_404(uid)
    data = request.json

    for field in [
        "name", "email", "phone", "role",
        "employee_no", "line_id"
    ]:
        if field in data:
            setattr(user, field, data[field])

    db.session.commit()

    log_action(
        actor=actor,
        action="update_user",
        target=user.username,
        detail=str(data),
    )

    return jsonify({"message": "ok"})


@users_bp.route("/<int:uid>/enable", methods=["POST"])
@jwt_required()
def enable_user(uid):
    if not require_admin():
        return jsonify({"error": "forbidden"}), 403

    actor = get_jwt_identity()
    user = User.query.get_or_404(uid)
    user.is_active = True
    db.session.commit()

    log_action(
        actor=actor,
        action="enable_user",
        target=user.username,
    )

    return jsonify({"message": "ok"})


@users_bp.route("/<int:uid>/disable", methods=["POST"])
@jwt_required()
def disable_user(uid):
    if not require_admin():
        return jsonify({"error": "forbidden"}), 403

    actor = get_jwt_identity()
    user = User.query.get_or_404(uid)
    user.is_active = False
    db.session.commit()

    log_action(
        actor=actor,
        action="disable_user",
        target=user.username,
    )

    return jsonify({"message": "ok"})
