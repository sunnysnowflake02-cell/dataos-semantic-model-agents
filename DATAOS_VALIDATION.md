## CADP YAML validation / repair

### Round 1 — validate
**Valid:** True
**Notes:** —


**Stopped:** validation passed.


---

# DataOS artifact validation (LLM)

**Overall:** NEEDS REVIEW

## Join graph
The join plan has a critical error where `icebase.customer_360.orders`.`customer_id` is incorrectly joined to `icebase.customer_360.order_line_item`.`order_id`. This should be a join on `order_id` instead. Other joins appear valid and connect approved tables with appropriate keys.

## SQL / Lens YAML
The dimension types in the semantic tables include valid types (string, number, time, boolean). However, ensure that all dimensions strictly adhere to these types. The SQL references in the YAML are correctly formatted with `load_sql(logical_name);` and follow Trino syntax.

## Consumer data product YAML
The consumer data product YAML references the lens name `customer-360-nokpis` consistently and lists approved source FQNs sensibly, but the join graph description is unnecessarily repeated.

## Issues
- Join plan includes a join from `icebase.customer_360.orders`.`customer_id` to `icebase.customer_360.order_line_item`.`order_id`, which is incorrect as `order_line_item` should be joined on `order_id` not `customer_id`. This violates the join plan rule.

## Warnings
- Consider consolidating the join graph descriptions in the consumer data product YAML to avoid redundancy.
