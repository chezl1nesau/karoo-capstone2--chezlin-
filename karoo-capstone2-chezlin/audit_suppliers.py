import psycopg2

DB_CONFIG = {
    "host": "localhost",
    "dbname": "karoo_db",
    "user": "karoo_user",
    "password": "securepassword"
}

RISK_QUERY = """
SELECT supplier_id
FROM v_supplier_health
WHERE
    cert_status IN ('Expired', 'Expiring Soon')
    OR orders_90d = 0
    OR (
        latest_yield IS NOT NULL
        AND rolling_avg_yield IS NOT NULL
        AND latest_yield < rolling_avg_yield * 0.8
    );
"""

UPDATE_SQL = """
UPDATE suppliers
SET status = %s,
    last_audit = CURRENT_DATE
WHERE supplier_id = %s;
"""

def audit_suppliers():
    conn = None
    try:
        conn = psycopg2.connect(**DB_CONFIG)
        cur = conn.cursor()

        cur.execute(RISK_QUERY)
        rows = cur.fetchall()
        supplier_ids = [r[0] for r in rows]

        if not supplier_ids:
            print("No suppliers require review.")
            conn.commit()
            return

        cur.executemany(
            UPDATE_SQL,
            [('Review', sid) for sid in supplier_ids]
        )

        conn.commit()
        print(f"{len(supplier_ids)} suppliers require review.")

    except Exception as e:
        if conn:
            conn.rollback()
        print("Error during audit:", e)

    finally:
        if conn:
            conn.close()

if __name__ == "__main__":
    audit_suppliers()
