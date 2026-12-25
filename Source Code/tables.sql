CREATE DATABASE ev_charging_analytics;
USE ev_charging_analytics;

CREATE TABLE charging_stations (
	station_id INT PRIMARY KEY AUTO_INCREMENT,
    station_name VARCHAR(100),
    city VARCHAR(50),
    state VARCHAR(50),
    operator VARCHAR(50),
    connector_type VARCHAR(100),
    power_kw INT,
    charger_count INT,
    status VARCHAR(30)
);

CREATE TABLE customers (
	customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100),
    gender VARCHAR(10),
    age INT,
    city VARCHAR(50),
    phone VARCHAR(15),
    email VARCHAR(100)
);

CREATE TABLE charging_sessions (
	session_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    station_id INT,
    vehicle_type VARCHAR(20),
    charging_type VARCHAR(20),
    start_datetime DATETIME,
    battery_level_before DECIMAL(5,2),
    battery_level_after DECIMAL(5,2), 
    end_datetime DATETIME,
    energy_kwh DECIMAL(6,2),
    amount DECIMAL(6,2),
    session_status VARCHAR(20)
);

CREATE TABLE payments (
	payment_id INT PRIMARY KEY AUTO_INCREMENT,
    session_id INT,
    payment_date DATE,
    payment_mode VARCHAR(20),
    payment_status VARCHAR(20),
    transaction_id VARCHAR(30)
);










