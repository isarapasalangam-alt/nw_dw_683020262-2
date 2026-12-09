-- Q3: ยอดขายของพนักงานแต่ละคน รายปี
select
    concat_ws(' ', e.first_name, e.last_name) as employee,
    d.year,
    round(sum(f.net_amount), 2) as revenue
from warehouse.fact_sales f
join warehouse.dim_employee e using (employee_key)
join warehouse.dim_date d on d.date_key = f.order_date_key
group by 1, 2
order by 1, 2
