-- application_queries.cql
-- Run these to test the read performance and data retrieval.

USE rideshare;

-- 1. Find all currently available drivers in a specific city for matching
SELECT driver_id, current_lat, current_lon, last_updated 
FROM active_drivers_by_city 
WHERE city = 'Nagpur' AND status = 'AVAILABLE';

-- 2. Fetch the ride history for a specific user (Automatically sorted by most recent)
SELECT start_time, pickup_location, dropoff_location, fare, status 
FROM trips_by_user 
WHERE user_id = 5b6962dd-3f90-4c93-8f61-eabfa4a803e2;

-- 3. Check a specific driver's profile details
SELECT name, vehicle_model, rating 
FROM drivers 
WHERE driver_id = 1a2b3c4d-5e6f-7a8b-9c0d-1e2f3a4b5c6d;