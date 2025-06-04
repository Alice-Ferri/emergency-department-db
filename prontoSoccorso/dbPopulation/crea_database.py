import mysql.connector
from mysql.connector import errorcode

DB_NAME = "prontosoccorso"
DB_USER = "django_user"
DB_PASS = "password123"

# Connessione come utente root
config = {
    'user': 'adminscript',
    'password': 'adminpass',
    'host': 'localhost'
}

# Comandi SQL
CREATE_DB = f"CREATE DATABASE IF NOT EXISTS {DB_NAME} CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;"
CREATE_USER = f"CREATE USER IF NOT EXISTS '{DB_USER}'@'localhost' IDENTIFIED BY '{DB_PASS}';"
GRANT_PERMS = f"GRANT ALL PRIVILEGES ON {DB_NAME}.* TO '{DB_USER}'@'localhost';"

try:
    conn = mysql.connector.connect(**config)
    cursor = conn.cursor()

    cursor.execute(CREATE_DB)
    print(f"✔ Database '{DB_NAME}' creato o già esistente.")

    cursor.execute(CREATE_USER)
    print(f"✔ Utente '{DB_USER}' creato o già esistente.")

    cursor.execute(GRANT_PERMS)
    cursor.execute("FLUSH PRIVILEGES;")
    print("✔ Permessi assegnati.")

except mysql.connector.Error as err:
    if err.errno == errorcode.ER_ACCESS_DENIED_ERROR:
        print("Errore: accesso negato (username/password errati?)")
