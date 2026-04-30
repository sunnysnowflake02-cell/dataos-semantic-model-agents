SELECT
  "customer_id" AS customer_id,
  "program_code" AS program_code,
  "tier" AS tier,
  "points_balance" AS points_balance,
  "member_since" AS member_since,
  "status" AS status,
  "valid_from" AS valid_from,
  "valid_to" AS valid_to,
  "created_at" AS created_at
FROM icebase.customer_360.loyalty_memberships
