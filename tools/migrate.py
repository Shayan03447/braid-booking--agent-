import os 
from pathlib import Path
import psycopg
from dotenv import load_dotenv

ROOT = Path(__file__).resolve().parent.parent
MIGRATIONS_DIR = ROOT / "sql" / "migrations"

load_dotenv(ROOT / ".env")
url = os.environ["DATABASE_URL"]

BOOTSTRAP = """
CREATE TABLE IF NOT EXISTS schema_migrations (
    version TEXT PRIMARY KEY,
    filename TEXT NOT NULL,
    applied_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
"""

files = sorted(MIGRATIONS_DIR.glob("*.sql"))

with psycopg.connect(url, autocommit=True) as conn:
    conn.execute(BOOTSTRAP)
    applied = {row[0] for row in conn.execute("SELECT version FROM schema_migrations")}

    for path in files:
        version = path.name[:4]
        if version in applied:
            print(f"Skip   {path.name}")
            continue

        print(f"applying {path.name}...")
        body = path.read_text(encoding = "utf-8")
        with conn.transaction():
            conn.execute(body)
            conn.execute(
                "INSERT INTO schema_migrations (version, filename) VALUES (%s, %s)",
                (version, path.name)

            )
        print("ok")