# **Command Lines**

create python env eith the name: .venv

```bash
# Create the Python environment
python -m venv .venv

# Activate it (Codespaces/Linux/macOS)
source .venv/bin/activate

# Install dependencies
pip install -r requirements.txt

# Run the script
python scripts/data_extract.py
```

## กิจกรรมที่ 7: คำตอบทางธุรกิจ

Q2 ลูกค้า 5 อันดับแรกตามยอดขาย:

| บริษัท | เมือง | จำนวนคำสั่งซื้อ | ยอดขาย |
|---|---|---:|---:|
| Company T | New York | 43 | 91,075.00 |
| Company E | Minneapolis | 60 | 84,192.60 |
| Company M | Memphis | 35 | 69,362.20 |
| Company G | Boise | 35 | 54,204.70 |
| Company J | Chicago | 42 | 46,029.10 |

Q3 พนักงานที่มียอดขายสูงสุดในแต่ละปี: ปี 2003 Nancy Freehafer (30,667.00), ปี 2004 Mariya Sergienko (84,939.90), ปี 2005 Nancy Freehafer (38,882.30), ปี 2006 Nancy Freehafer (22,255.20) รายละเอียดทุกคนดูได้จาก `queries/q3_employee_revenue_by_year.sql`

test