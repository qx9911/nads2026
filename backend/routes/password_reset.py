from flask import Blueprint, request
from datetime import datetime, timedelta
import secrets
import os

from models.user import User
from extensions import db
from utils.mailer import send_mail

bp = Blueprint("password_reset", __name__, url_prefix="/api/auth")


@bp.route("/forgot-password", methods=["POST"])
def forgot_password():
    data = request.json or {}
    username = data.get("username")

    if not username:
        return {"status": "ok"}

    user = User.query.filter_by(username=username, is_active=True).first()
    if not user:
        return {"status": "ok"}

    token = secrets.token_urlsafe(32)
    expire = datetime.utcnow() + timedelta(minutes=30)

    user.reset_token = token
    user.reset_token_expire = expire
    db.session.commit()

    frontend = os.getenv("FRONTEND_BASE_URL", "http://localhost:20011")
    reset_link = f"{frontend}/#/reset-password?token={token}"

    html = f"""
    <p>您好 {user.name or user.username}：</p>
    <p>請於 30 分鐘內點擊以下連結重設密碼：</p>
    <p><a href="{reset_link}">{reset_link}</a></p>
    <p>若非本人操作請忽略。</p>
    """

    send_mail(
        user.email,
        "【NADS25】重設密碼",
        html
    )

    return {"status": "ok"}


@bp.route("/reset-password", methods=["POST"])
def reset_password():
    data = request.json or {}
    token = data.get("token")
    password = data.get("password")

    if not token or not password:
        return {"error": "invalid request"}, 400

    user = User.query.filter_by(reset_token=token).first()
    if not user:
        return {"error": "invalid token"}, 400

    if not user.reset_token_expire or user.reset_token_expire < datetime.utcnow():
        return {"error": "token expired"}, 400

    user.set_password(password)
    user.reset_token = None
    user.reset_token_expire = None
    db.session.commit()

    return {"status": "password reset ok"}
