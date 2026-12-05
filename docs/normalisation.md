# Normalisation: Lost & Found Matcher

## Starting point

Universal relation R(record_id, report_type, item_name, category, location, date_reported) — 1000 rows.

- Functional dependency 1: record_id → report_type, item_name, category, location, date_reported (record_id is unique in all 1000 rows).
- Functional dependency 2: item_name → category (checked on the data: each of the 29 distinct item names maps to exactly one category, 0 violations).
- Candidate key: {record_id} only. No other attribute set determines every column.
- Before normalising, item names were cleaned (e.g. 'backpack' and 'Backpack' were the same item written two ways; 50 spellings collapse to 29 items). Missing values are kept as NULL, not guessed.

## 1NF

Rule: every attribute is atomic, there are no repeating groups, and a primary key exists.

- All six columns hold a single value per cell (no lists, no multi-valued fields), so R is already in 1NF.
- Primary key chosen: record_id.

## 2NF

Rule: 1NF and no partial dependency of a non-key attribute on part of the key.

- The only candidate key, record_id, is a single attribute, so a partial dependency is impossible. R is already in 2NF.

## 3NF

Rule: 2NF and no transitive dependency of a non-key attribute on the key.

- Transitive dependency found: record_id → item_name → category. Category depends on the item, not directly on the report.
- Fix: split into REPORT(record_id, report_type, item_name, location, date_reported) and ITEM(item_name, category). Now every non-key attribute in each table depends on that table's key only.
- Design step beyond the strict 3NF rule: category and location are moved to their own lookup tables with integer keys (CATEGORY, LOCATION). Each value is repeated dozens of times in the data (e.g. 21 location names across 897 reports), so one table per value stops spelling variants and makes it easy to add details later.
- Final schema: CATEGORY(category_id, category_name), ITEM(item_id, item_name, category_id), LOCATION(location_id, location_name), REPORT(record_id, report_type, item_id, location_id, date_reported, status).

## BCNF

Rule: for every functional dependency X → Y, X must be a superkey.

- REPORT: only determinant is record_id (the key). ITEM: item_id and item_name are both candidate keys, and item_name → category_id has a key on the left. CATEGORY and LOCATION: each has two candidate keys (id and name). Every determinant is a superkey, so the schema is in BCNF.

## Handling missing data

The 77 reports with a missing item name but a known category cannot point to a real item.

- Rather than throw the category away, each category has one placeholder item 'Unspecified <category>' (is_specified = 0). 9 reports with both item and category missing keep item_id = NULL.
- This is why report_type, item_id, location_id and date_reported allow NULL: the source data genuinely lacks them.
