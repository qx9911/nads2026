from datetime import datetime
from extensions import db

class AuditLog(db.Model):
    __tablename__ = "audit_logs"

    id = db.Column(db.BigInteger, primary_key=True)
    actor = db.Column(db.String(100), nullable=False)
    action = db.Column(db.String(100), nullable=False)
    target = db.Column(db.String(100))
    detail = db.Column(db.Text)
    created_at = db.Column(db.DateTime, default=datetime.utcnow)


def log_action(actor, action, target=None, detail=None):
    log = AuditLog(
        actor=actor,
        action=action,
        target=target,
        detail=detail,
    )
    db.session.add(log)
    db.session.commit()
