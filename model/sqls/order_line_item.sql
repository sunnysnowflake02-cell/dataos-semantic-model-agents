SELECT
  "order_line_id" AS order_line_id,
  "order_id" AS order_id,
  "sku" AS sku,
  "quantity" AS quantity,
  "unit_price" AS unit_price,
  "line_discount" AS line_discount,
  "tax_amount" AS tax_amount,
  "line_total" AS line_total,
  "currency" AS currency
FROM icebase.customer_360.order_line_item
