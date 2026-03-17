-- Exercise 1
SELECT COUNT(*) AS trip_count
FROM `bigquery-public-data.new_york_taxi_trips.tlc_yellow_trips_2023`
WHERE data_file_month = 1;


-- Exercise 2
SELECT SUM(fare_amount + tip_amount + tolls_amount + mta_tax + imp_surcharge + extra) AS total_revenue
FROM `bigquery-public-data.new_york_taxi_trips.tlc_yellow_trips_2023`;

-- Exercise 3
SELECT pickup_location_id, COUNT(*) AS trip_count
FROM `bigquery-public-data.new_york_taxi_trips.tlc_yellow_trips_2023`
GROUP BY pickup_location_id
ORDER BY trip_count DESC
LIMIT 1;

-- Exercise 4
SELECT EXTRACT(HOUR FROM pickup_datetime) AS hour, COUNT(*) AS trip_count
FROM `bigquery-public-data.new_york_taxi_trips.tlc_yellow_trips_2023`
GROUP BY hour
ORDER BY hour;

-- Exercise 5
SELECT ROUND(AVG(trip_distance), 2) AS avg_distance
FROM `bigquery-public-data.new_york_taxi_trips.tlc_yellow_trips_2023`;

-- Exercise 6
SELECT *
FROM `bigquery-public-data.new_york_taxi_trips.tlc_yellow_trips_2023`
ORDER BY trip_distance DESC
LIMIT 1;