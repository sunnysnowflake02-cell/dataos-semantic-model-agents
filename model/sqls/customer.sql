SELECT
  "customer_id" AS customer_id,
  "external_customer_ref" AS external_customer_ref,
  "first_name" AS first_name,
  "last_name" AS last_name,
  "email" AS email,
  "phone_e164" AS phone_e164,
  "birth_date" AS birth_date,
  "gender" AS gender,
  "country_code" AS country_code,
  "signup_channel" AS signup_channel,
  "signup_at" AS signup_at,
  "is_active" AS is_active,
  "created_at" AS created_at,
  "updated_at" AS updated_at
FROM icebase.customer_360.customer
