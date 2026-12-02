-- วันที่ในไฟล์ต้นทางเป็นข้อความรูป เดือน/วัน/ปี เช่น 3/24/2006 0:00:00
-- strptime แปลงข้อความเป็นวันเวลาตามรูปแบบที่ระบุ แล้ว cast เป็น date

select
    'current' as source_system,
    id as order_id,
    employee_id,
    customer_id,
    cast(strptime(order_date, '%m/%d/%Y %H:%M:%S') as date) as order_date,
    cast(strptime(shipped_date, '%m/%d/%Y %H:%M:%S') as date) as shipped_date,
    shipper_id,
    ship_name,
    ship_address,
    ship_city,
    ship_state_province,
    ship_zip_postal_code,
    ship_country_region,
    shipping_fee,
    taxes,
    payment_type,
    cast(strptime(paid_date, '%m/%d/%Y %H:%M:%S') as date) as paid_date,
    notes,
    tax_rate,
    tax_status_id,
    status_id as order_status_id
from {{ source('raw', 'orders') }}