import smtplib
import os
from email.mime.text import MIMEText
from email.mime.multipart import MIMEMultipart

def send_mail(to, subject, html):
    host = os.getenv("MAIL_HOST")
    port = int(os.getenv("MAIL_PORT", 587))
    user = os.getenv("MAIL_USER")
    password = os.getenv("MAIL_PASSWORD")
    mail_from = os.getenv("MAIL_FROM", user)

    msg = MIMEMultipart()
    msg["From"] = mail_from
    msg["To"] = to
    msg["Subject"] = subject
    msg.attach(MIMEText(html, "html"))

    with smtplib.SMTP(host, port) as server:
        server.starttls()
        server.login(user, password)
        server.send_message(msg)
