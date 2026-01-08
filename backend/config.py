import os

class Config:
    SECRET_KEY = os.getenv("SECRET_KEY", "nads25-secret")
    JWT_SECRET_KEY = os.getenv("JWT_SECRET_KEY", "nads25-jwt-secret")
    SQLALCHEMY_DATABASE_URI = os.getenv(
        "DATABASE_URL",
        "mysql+pymysql://nads25:nads25@db/nads25"
    )
    SQLALCHEMY_TRACK_MODIFICATIONS = False
