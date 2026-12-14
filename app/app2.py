from pathlib import Path

import duckdb
import pandas as pd
import streamlit as st


db_path = Path(__file__).resolve().parent.parent / "northwind_dw.duckdb"

st.markdown(
    "<h1>Hello world: This is my frist streamlit app: "
    "<span style='color: hotpink;'>Miss Iarapa Salangam</span></h1>",
    unsafe_allow_html=True,
)

if not db_path.is_file():
    st.error(f"ไม่พบฐานข้อมูล: {db_path}")
    st.stop()

con = duckdb.connect(str(db_path), read_only=True)
try:
    tables = con.execute(
        """
        SELECT
            t.table_schema,
            t.table_name,
            t.table_type,
            COUNT(c.column_name) AS column_count
        FROM information_schema.tables AS t
        LEFT JOIN information_schema.columns AS c
            ON c.table_catalog = t.table_catalog
            AND c.table_schema = t.table_schema
            AND c.table_name = t.table_name
        WHERE t.table_schema IN ('raw', 'staging', 'warehouse')
          AND t.table_name <> 'assert_fact_sales_grain'
        GROUP BY t.table_schema, t.table_name, t.table_type
        ORDER BY
            CASE t.table_schema
                WHEN 'raw' THEN 1
                WHEN 'staging' THEN 2
                ELSE 3
            END,
            t.table_name
        """
    ).fetchall()

    if not tables:
        st.error("ไม่พบตารางใน schema raw, staging หรือ warehouse")
        st.stop()

    st.header("1. ตารางในคลังข้อมูล")
    table_details = []
    for schema, name, table_type, column_count in tables:
        quoted_schema = schema.replace('"', '""')
        quoted_name = name.replace('"', '""')
        row_count = con.execute(
            f'SELECT COUNT(*) FROM "{quoted_schema}"."{quoted_name}"'
        ).fetchone()[0]
        table_details.append(
            {
                "schema": schema,
                "table": name,
                "type": table_type,
                "rows": row_count,
                "columns": column_count,
            }
        )

    schema_counts = {
        schema: sum(table["schema"] == schema for table in table_details)
        for schema in ("raw", "staging", "warehouse")
    }
    schema_metrics = st.columns(3)
    for metric, schema in zip(schema_metrics, schema_counts):
        metric.metric(f"schema {schema}", schema_counts[schema])

    st.table(pd.DataFrame(table_details))
finally:
    con.close()
