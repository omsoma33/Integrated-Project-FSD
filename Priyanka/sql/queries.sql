-- queries.sql : demo queries (MySQL)
USE lost_and_found;

-- Q1. Lost vs Found reports: How many reports of each type exist (including reports whose type is missing)?
SELECT COALESCE(report_type, 'Unknown') AS report_type, COUNT(*) AS total_reports
FROM report
GROUP BY COALESCE(report_type, 'Unknown')
ORDER BY total_reports DESC;

-- Q2. Top 5 most reported items: Which named items are reported most often?
SELECT i.item_name, c.category_name, COUNT(*) AS total_reports
FROM report r
JOIN item i ON r.item_id = i.item_id
JOIN category c ON i.category_id = c.category_id
WHERE i.is_specified = 1
GROUP BY i.item_id, i.item_name, c.category_name
ORDER BY total_reports DESC, i.item_name
LIMIT 5;

-- Q3. Lost and found counts per category: For every category, how many lost and how many found reports are there?
SELECT c.category_name,
       SUM(CASE WHEN r.report_type = 'Lost'  THEN 1 ELSE 0 END) AS lost,
       SUM(CASE WHEN r.report_type = 'Found' THEN 1 ELSE 0 END) AS found,
       COUNT(*) AS total
FROM report r
JOIN item i ON r.item_id = i.item_id
JOIN category c ON i.category_id = c.category_id
GROUP BY c.category_id, c.category_name
ORDER BY total DESC;

-- Q4. Top 5 hot-spot locations: Where are items reported most often?
SELECT l.location_name, COUNT(*) AS total_reports
FROM report r
JOIN location l ON r.location_id = l.location_id
GROUP BY l.location_id, l.location_name
ORDER BY total_reports DESC, l.location_name
LIMIT 5;

-- Q5. Monthly report trend: How many reports were filed in each month?
SELECT DATE_FORMAT(date_reported, '%Y-%m') AS report_month, COUNT(*) AS total_reports
FROM report
WHERE date_reported IS NOT NULL
GROUP BY DATE_FORMAT(date_reported, '%Y-%m')
ORDER BY report_month;

-- Q6. Possible matches (the 'matcher'): Pair each Lost report with a Found report of the same item at the same location, found on or after the lost date. Show the first 10 pairs and the total.
SELECT l.record_id AS lost_id, f.record_id AS found_id, i.item_name,
       loc.location_name, l.date_reported AS lost_on, f.date_reported AS found_on
FROM report l
JOIN report f   ON f.item_id = l.item_id AND f.location_id = l.location_id
               AND f.report_type = 'Found' AND f.date_reported >= l.date_reported
JOIN item i     ON i.item_id = l.item_id
JOIN location loc ON loc.location_id = l.location_id
WHERE l.report_type = 'Lost' AND i.is_specified = 1
ORDER BY l.record_id, f.record_id
LIMIT 10;

-- Q7. Data-quality check: missing values: How many reports have a missing type, item, location or date?
SELECT SUM(report_type   IS NULL) AS missing_type,
       SUM(item_id       IS NULL) AS missing_item_and_category,
       SUM(location_id   IS NULL) AS missing_location,
       SUM(date_reported IS NULL) AS missing_date
FROM report;

