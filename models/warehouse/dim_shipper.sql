-- มิติบริษัทขนส่ง: 1 แถว = บริษัทขนส่ง 1 ราย + แถว Unknown 1 แถว

select
    row_number() over (order by shipper_id) as shipper_key,
    shipper_id,
    shipper_company,
    current_timestamp as insertion_timestamp
from {{ ref('stg_shippers') }}

union all

select
    0 as shipper_key,
    cast(null as integer) as shipper_id,
    'Unknown' as shipper_company,
    current_timestamp as insertion_timestamp