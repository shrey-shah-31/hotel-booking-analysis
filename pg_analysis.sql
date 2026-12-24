-- 1. Cancellation rate by hotel
SELECT hotel, COUNT(*) AS bookings, ROUND(100.0 * AVG(is_canceled), 1) AS cancel_pct
FROM clean_bookings GROUP BY hotel ORDER BY hotel;

-- 2. Cancellation rate by lead time
SELECT CASE WHEN lead_time <= 7 THEN '1: 0-7'
            WHEN lead_time <= 30 THEN '2: 8-30'
            WHEN lead_time <= 90 THEN '3: 31-90'
            WHEN lead_time <= 180 THEN '4: 91-180'
            WHEN lead_time <= 365 THEN '5: 181-365'
            ELSE '6: 365+' END AS lead_days,
       COUNT(*) AS bookings, ROUND(100.0 * AVG(is_canceled), 1) AS cancel_pct
FROM clean_bookings GROUP BY 1 ORDER BY 1;

-- 3. Channel performance
SELECT market_segment, COUNT(*) AS bookings,
       ROUND(100.0 * AVG(is_canceled), 1) AS cancel_pct,
       ROUND(AVG(adr)::numeric, 1) AS avg_adr
FROM clean_bookings GROUP BY market_segment HAVING COUNT(*) > 100
ORDER BY cancel_pct DESC;

-- 4. Monthly demand and rate (stays that happened)
SELECT hotel, arrival_date_month, COUNT(*) AS stays, ROUND(AVG(adr)::numeric, 1) AS avg_adr
FROM clean_bookings WHERE is_canceled = 0
GROUP BY hotel, arrival_date_month ORDER BY hotel, MIN(arrival_date_week_number);

-- 5. Share of booked revenue lost to cancellations
SELECT ROUND((100.0 * SUM(adr * total_nights * is_canceled) / SUM(adr * total_nights))::numeric, 1) AS lost_pct
FROM clean_bookings;
