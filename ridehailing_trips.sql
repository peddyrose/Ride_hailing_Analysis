
-- 100.	Create and populate a trips table
CREATE TABLE trips (
    trip_id VARCHAR(20) PRIMARY KEY,
    driver_id VARCHAR(20),
    rider_id VARCHAR(20),
    pickup_zone VARCHAR(100),
    dropoff_zone VARCHAR(100),
    trip_date DATE,
    trip_hour INT,
    trip_day_of_week VARCHAR(15),
    car_type VARCHAR(50),
    distance_km DECIMAL(10,2),
    duration_minutes INT,
    fare_ngn DECIMAL(12,2),
    surge_multiplier DECIMAL(4,2),
    payment_method VARCHAR(30),
    driver_rating DECIMAL(3,2),
    trip_status VARCHAR(20),
    cancellation_reason VARCHAR(100)
); 
-- 101.	Total trips, total revenue, avg fare per car type 
SELECT
    car_type,
    COUNT(*) AS total_trips,
    SUM(fare_ngn) AS total_revenue,
    AVG(fare_ngn) AS avg_fare
FROM ridehailing_trips
WHERE trip_status = 'Completed'
GROUP BY car_type
ORDER BY total_revenue DESC;

-- 102.	Cancellation rate per zone (pickup_zone) 
SELECT
    pickup_zone,
    COUNT(*) AS total_trips,
    SUM(CASE WHEN trip_status = 'Cancelled' THEN 1 ELSE 0 END) AS cancelled_trips,
    ROUND(
        100.0 * SUM(CASE WHEN trip_status = 'Cancelled' THEN 1 ELSE 0 END)
        / COUNT(*), 2
    ) AS cancellation_rate
FROM ridehailing_trips
GROUP BY pickup_zone
ORDER BY cancellation_rate DESC;

-- 103.	Busiest hours: trips grouped by hour, sorted descending 
SELECT
    trip_hour,
    COUNT(*) AS total_trips
FROM ridehailing_trips
GROUP BY trip_hour
ORDER BY total_trips DESC;

-- 104.	Driver performance table: trips completed, avg rating, total revenue per driver 
SELECT
    driver_id,
    COUNT(*) AS completed_trips,
    ROUND(AVG(driver_rating),2) AS average_rating,
    SUM(fare_ngn) AS total_revenue
FROM ridehailing_trips
WHERE trip_status = 'Completed'
GROUP BY driver_id
ORDER BY total_revenue DESC;
-- 105.	Top 10 drivers by total revenue this year 
SELECT
     year(trip_date) as year,
    driver_id,
    SUM(fare_ngn) AS total_revenue
FROM ridehailing_trips
WHERE trip_status = 'Completed'
  AND YEAR(trip_date) = (
      SELECT MAX(YEAR(trip_date))
      FROM ridehailing_trips
  )
GROUP BY driver_id, year
ORDER BY total_revenue DESC
LIMIT 10;

-- 106.	Zone-pair analysis: most popular pickup-dropoff combinations 
SELECT
    pickup_zone,
    dropoff_zone,
    COUNT(*) AS trip_count
FROM ridehailing_trips
GROUP BY pickup_zone, dropoff_zone
ORDER BY trip_count DESC
LIMIT 10;
-- 107.	Surge pricing impact: avg fare with surge vs without
SELECT
    CASE
        WHEN surge_multiplier > 1 THEN 'With Surge'
        ELSE 'No Surge'
    END AS surge_status,
    COUNT(*) AS trips,
    ROUND(AVG(fare_ngn),2) AS avg_fare
FROM ridehailing_trips
GROUP BY surge_status;
-- 108.	Weekly revenue trend using DATE_TRUNC or STRFTIME 

SELECT
    DATE_FORMAT(DATE_SUB(trip_date, INTERVAL WEEKDAY(trip_date) DAY), '%Y-%m-%d') AS week_start,
    COUNT(trip_id) AS total_trips,
    SUM(fare_ngn) AS total_revenue_ngn,
    ROUND(AVG(fare_ngn), 2)  AS average_fare_ngn

FROM   ridehailing_trips
WHERE  trip_status = 'completed'          
GROUP  BY week_start
ORDER  BY week_start;

-- 109.	Riders with 10+ completed trips (loyal riders) 
SELECT
    rider_id,
    COUNT(*) AS completed_trips
FROM ridehailing_trips
WHERE trip_status = 'Completed'
GROUP BY rider_id
HAVING COUNT(*) >= 10
ORDER BY completed_trips DESC;

-- 110.	Rolling 7-day average trip count using window functions 
SELECT
    trip_date,
    trip_count,
    ROUND(
        AVG(trip_count) OVER (
            ORDER BY trip_date
            ROWS BETWEEN 6 PRECEDING AND CURRENT ROW
        ), 1
    ) AS rolling_7_days_average

FROM (
    SELECT
        trip_date,
        COUNT(trip_id) AS trip_count
    FROM ridehailing_trips
    WHERE trip_status = 'completed'
    GROUP BY trip_date
) AS daily_trips

ORDER BY trip_date;
