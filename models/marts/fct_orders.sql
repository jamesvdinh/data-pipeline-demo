select
    orders.*,
    ord_summary.gross_item_sales_amount,
    ord_summary.item_discounted_amount
from
    {{ ref('stg_tpch_orders') }} as orders
join
    {{ ref('int_order_items_summary')}} as ord_summary
        on orders.order_key = ord_summary.order_key
order by order_date