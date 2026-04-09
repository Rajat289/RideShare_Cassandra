-- data_insertion.cql
-- Execute this file second to populate the tables.

USE rideshare;

-- Insert a User (UUID: 5b6962dd-3f90-4c93-8f61-eabfa4a803e2)
INSERT INTO users (user_id, name, email, phone, rating, created_at) 
VALUES (5b6962dd-3f90-4c93-8f61-eabfa4a803e2, 'Rahul Sharma', 'rahul@email.com', '9876543210', 4.8, toTimestamp(now()));

-- Insert Driver 1 (UUID: 1a2b3c4d-5e6f-7a8b-9c0d-1e2f3a4b5c6d)
INSERT INTO drivers (driver_id, name, vehicle_model, license_plate, rating)
VALUES (1a2b3c4d-5e6f-7a8b-9c0d-1e2f3a4b5c6d, 'Amit Patel', 'Maruti Dzire', 'MH-31-AB-1234', 4.9);

-- Insert Driver 2 (UUID: 9f8e7d6c-5b4a-3f2e-1d0c-9b8a7f6e5d4c)
INSERT INTO drivers (driver_id, name, vehicle_model, license_plate, rating)
VALUES (9f8e7d6c-5b4a-3f2e-1d0c-9b8a7f6e5d4c, 'Suresh Kumar', 'Hyundai Aura', 'MH-31-XY-9876', 4.5);

-- Insert Active Drivers Location Data
INSERT INTO active_drivers_by_city (city, status, driver_id, current_lat, current_lon, last_updated) 
VALUES ('Nagpur', 'AVAILABLE', 1a2b3c4d-5e6f-7a8b-9c0d-1e2f3a4b5c6d, 21.1458, 79.0882, toTimestamp(now()));

INSERT INTO active_drivers_by_city (city, status, driver_id, current_lat, current_lon, last_updated) 
VALUES ('Nagpur', 'ON_TRIP', 9f8e7d6c-5b4a-3f2e-1d0c-9b8a7f6e5d4c, 21.1234, 79.0567, toTimestamp(now()));

-- Insert Trip History for the User
INSERT INTO trips_by_user (user_id, start_time, trip_id, driver_id, pickup_location, dropoff_location, fare, status) 
VALUES (5b6962dd-3f90-4c93-8f61-eabfa4a803e2, '2026-04-06 10:30:00', uuid(), 1a2b3c4d-5e6f-7a8b-9c0d-1e2f3a4b5c6d, 'Sitabuldi Fort', 'VNIT Campus', 150.50, 'COMPLETED');

INSERT INTO trips_by_user (user_id, start_time, trip_id, driver_id, pickup_location, dropoff_location, fare, status) 
VALUES (5b6962dd-3f90-4c93-8f61-eabfa4a803e2, '2026-04-05 18:15:00', uuid(), 9f8e7d6c-5b4a-3f2e-1d0c-9b8a7f6e5d4c, 'Dharampeth', 'Airport', 320.00, 'COMPLETED');