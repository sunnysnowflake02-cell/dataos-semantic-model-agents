# Generated lens: customer-360-nokpis

## Description
customer-360-nokpis

This Customer 360 data product integrates customer demographics, purchase history, brand preferences, and channel engagement, segmented by enterprise and retail customers. PII fields are marked for governance policies to ensure masking for non-privileged users.

**Join graph (approved tables):**
- `icebase.customer_360.customer`.`customer_id` → `icebase.customer_360.churn_prediction`.`customer_id` (one_to_one). Connecting customer details with churn prediction metrics.
- `icebase.customer_360.orders`.`customer_id` → `icebase.customer_360.order_line_item`.`order_id` (one_to_many). Join orders to order line items using customer_id to analyze detailed purchase behavior.
- `icebase.customer_360.orders`.`customer_id` → `icebase.customer_360.loyalty_memberships`.`customer_id` (one_to_one). Join orders to loyalty memberships to analyze the relationship between order history and loyalty program participation.
- `icebase.customer_360.orders`.`customer_id` → `icebase.customer_360.nps_responses`.`customer_id` (one_to_many). Join orders to NPS responses to correlate purchase behavior with customer satisfaction.

This Lens integrates customer demographics, purchase history, brand preferences, and channel engagement, segmented by enterprise and retail customers. PII fields such as email, phone, and names are included with governance policies to ensure masking for non-privileged users.

**Join graph (approved tables):**
- `icebase.customer_360.customer`.`customer_id` → `icebase.customer_360.churn_prediction`.`customer_id` (one_to_one). Connecting customer details with churn prediction metrics.
- `icebase.customer_360.orders`.`customer_id` → `icebase.customer_360.order_line_item`.`order_id` (one_to_many). Join orders to order line items using customer_id to analyze detailed purchase behavior.
- `icebase.customer_360.orders`.`customer_id` → `icebase.customer_360.loyalty_memberships`.`customer_id` (one_to_one). Join orders to loyalty memberships to analyze the relationship between order history and loyalty program participation.
- `icebase.customer_360.orders`.`customer_id` → `icebase.customer_360.nps_responses`.`customer_id` (one_to_many). Join orders to NPS responses to correlate purchase behavior with customer satisfaction.

## Source references

- `icebase.customer_360.churn_prediction`: https://known-racer.mydataos.com/workbench
- `icebase.customer_360.customer`: https://known-racer.mydataos.com/workbench
- `icebase.customer_360.loyalty_memberships`: https://known-racer.mydataos.com/workbench
- `icebase.customer_360.nps_responses`: https://known-racer.mydataos.com/workbench
- `icebase.customer_360.order_line_item`: https://known-racer.mydataos.com/workbench
- `icebase.customer_360.orders`: https://known-racer.mydataos.com/workbench

## Layout
- `deployment.yaml` — edit `repo.url` and `lensBaseDir` before applying.
- `model/tables/*.yaml` — Lens table definitions.
- `model/sqls/*.sql` — physical SQL; verify `FROM` for your engine.
- `model/user_groups.yaml` — masking group for `meta.secure` dimensions.
- `data-products/*-cadp.yaml` — consumer-aligned data product (v1beta, inputs + ports).
- `data-products/*-cadp-scanner.yaml` — Metis scanner workflow (filter includes CADP name).
- `DATAOS_VALIDATION.md` — LLM cross-check of joins, SQL/YAML, and DP manifest (if OpenAI configured).
