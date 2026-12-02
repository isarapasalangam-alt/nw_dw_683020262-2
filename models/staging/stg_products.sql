select
    id as product_id,
    product_code,
    product_name,
    description,
    supplier_ids,
    cast(nullif(split_part(supplier_ids, ';', 1), '') as bigint) as supplier_id,
    standard_cost,
    list_price,
    reorder_level,
    target_level,
    quantity_per_unit,
    cast(discontinued as boolean) as discontinued,
    minimum_reorder_quantity,
    replace(category, '`dl_northwind`.`products`', 'Dairy products') as category,
    attachments
from {{ source('raw', 'products') }}