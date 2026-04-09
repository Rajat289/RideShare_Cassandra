-- schema.cql
-- Execute this file first to build the database structure.

-- Create Keyspace
CREATE KEYSPACE IF NOT EXISTS rideshare
WITH replication = {'class': 'SimpleStrategy', 'replication_factor': 1};

USE rideshare;

-- 1. Users Table
CREATE TABLE IF NOT EXISTS users (
    user_id UUID PRIMARY KEY,
    name TEXT,
    email TEXT,
    phone TEXT,
    rating FLOAT,
    created_at TIMESTAMP
);

-- 2. Drivers Table
CREATE TABLE IF NOT EXISTS drivers (
    driver_id UUID PRIMARY KEY,
    name TEXT,
    vehicle_model TEXT,
    license_plate TEXT,
    rating FLOAT
);

-- 3. Active Drivers by City Table
CREATE TABLE IF NOT EXISTS active_drivers_by_city (
    city TEXT,
    status TEXT,
    driver_id UUID,
    current_lat DOUBLE,
    current_lon DOUBLE,
    last_updated TIMESTAMP,
    PRIMARY KEY (city, status, driver_id)
);

-- 4. Trips by User Table
CREATE TABLE IF NOT EXISTS trips_by_user (
    user_id UUID,
    start_time TIMESTAMP,
    trip_id UUID,
    driver_id UUID,
    pickup_location TEXT,
    dropoff_location TEXT,
    fare DECIMAL,
    status TEXT,
    PRIMARY KEY (user_id, start_time)
) WITH CLUSTERING ORDER BY (start_time DESC);