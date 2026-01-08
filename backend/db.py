import pymysql
import os

def get_db():
    return pymysql.connect(
        host="172.20.60.241",
        user="root",
        password="root",
        database="nads25db",
        cursorclass=pymysql.cursors.DictCursor,
        autocommit=True
    )
