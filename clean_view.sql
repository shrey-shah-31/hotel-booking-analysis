-- PostgreSQL. First create table hotel_bookings from the CSV (in pgAdmin or psql),
-- loading the text value 'NULL' as NULL. Mirrors the notebook's cleaning rules.
CREATE VIEW clean_bookings AS
SELECT *, stays_in_weekend_nights + stays_in_week_nights AS total_nights
FROM (SELECT DISTINCT * FROM hotel_bookings) AS d
WHERE adults + COALESCE(children, 0) + babies > 0
  AND stays_in_weekend_nights + stays_in_week_nights > 0
  AND adr >= 0 AND adr < 1000;
