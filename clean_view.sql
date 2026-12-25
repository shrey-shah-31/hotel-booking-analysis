-- PostgreSQL. Cleans the raw table hotel_bookings; mirrors the notebook's rules.
CREATE OR REPLACE VIEW clean_bookings AS
SELECT *, stays_in_weekend_nights + stays_in_week_nights AS total_nights
FROM (SELECT DISTINCT * FROM hotel_bookings) AS d
WHERE adults + COALESCE(NULLIF(children, 'NA')::INTEGER, 0) + babies > 0
  AND stays_in_weekend_nights + stays_in_week_nights > 0
  AND adr >= 0 AND adr < 1000;
