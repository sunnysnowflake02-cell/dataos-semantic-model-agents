SELECT
  "order_id" AS order_id,
  "order_number" AS order_number,
  "customer_id" AS customer_id,
  "order_status" AS order_status,
  "order_channel" AS order_channel,
  "order_currency" AS order_currency,
  "order_placed_at" AS order_placed_at,
  "subtotal_amount" AS subtotal_amount,
  "discount_amount" AS discount_amount,
  "tax_amount" AS tax_amount,
  "shipping_amount" AS shipping_amount,
  "total_amount" AS total_amount,
  "created_at" AS created_at
FROM icebase.customer_360.orders
