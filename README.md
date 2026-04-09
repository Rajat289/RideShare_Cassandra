# Cassandra-Based Ride Sharing Data Management System

This project is a Big Data Analysis lab implementation demonstrating a highly scalable, distributed database architecture for a ride-sharing application (similar to Uber or Ola) using Apache Cassandra. 

## 📖 Table of Contents
- [Problem Statement](#problem-statement)
- [Project Objectives](#objectives)
- [Why Apache Cassandra?](#why-apache-cassandra)
- [System Architecture & Data Modeling](#system-architecture--data-modeling)
- [Prerequisites](#prerequisites)
- [Project Structure](#project-structure)


---

## 🎯 Problem Statement
Ride-sharing platforms generate massive volumes of high-velocity data every second, primarily from continuous GPS driver pings and real-time ride matching requests. Traditional Relational Database Management Systems (RDBMS) struggle with this scale, often bottlenecking during high write throughput and requiring complex sharding to scale. 

This project designs a distributed NoSQL database system capable of handling thousands of concurrent driver location updates while simultaneously serving low-latency read queries for passenger ride history and active driver searches, ensuring no single point of failure.

---

## 🚀 Objectives
1. **High Availability:** Design a fault-tolerant database architecture that survives node failures.
2. **High Write Throughput:** Implement a system capable of absorbing real-time telemetry (GPS data).
3. **Optimized Reads:** Structure data specifically for fast retrieval of ride history and driver locations.
4. **Query-Driven Modeling:** Demonstrate Cassandra-specific data modeling techniques (denormalization).
5. **Data Partitioning:** Implement partition and clustering keys to prevent data hotspots and optimize physical disk storage.

---

## ⚡ Why Apache Cassandra?
* **Masterless Architecture:** Every node is identical. If a node goes down, the system remains 100% operational.
* **Log-Structured Merge (LSM) Tree:** Allows Cassandra to absorb millions of writes per second without slowing down, perfect for IoT and GPS data.
* **Linear Scalability:** To handle more traffic, you simply add more nodes without downtime.
* **Flexible Schema:** A Wide-Column Store allows for highly optimized localized reads through clustering columns.

---

## 🏗️ System Architecture & Data Modeling

In Cassandra, data modeling is **Query-Driven**. We do not design entities and join them; we design tables based on the exact queries the application will run.

### Keyspace Design
* **Strategy:** `SimpleStrategy` (Single Datacenter for lab testing).
* **Replication Factor:** `1` (One copy of the data. In production, this would be 3+).

### Core Tables
1. `users`: Partitioned by `user_id`. Stores passenger profiles.
2. `drivers`: Partitioned by `driver_id`. Stores driver profiles and vehicle details.
3. `active_drivers_by_city`: Partitioned by `city`, Clustered by `status` and `driver_id`. Optimized to answer: *"Find all available drivers in Nagpur."*
4. `trips_by_user`: Partitioned by `user_id`, Clustered by `start_time DESC`. Optimized to answer: *"Fetch Rahul's most recent ride history."*

---

## ⚙️ Prerequisites
To run this project locally, you need:
* **Docker Engine** (Docker Desktop for Mac/Windows) installed and running.
* A code editor like **Visual Studio Code**.

---

## 📁 Project Structure
```text
RideShare_Cassandra_Lab/
├── README.md               # Project documentation and theory
├── schema.cql              # Keyspace and Table creation scripts
├── data_insertion.cql      # Mock dataset for users, drivers, and trips
├── application_queries.cql # Test queries simulating backend application requests
└── spark_extension/        # (Optional) PySpark integration for real-time analytics
    └── stream_analytics.py
