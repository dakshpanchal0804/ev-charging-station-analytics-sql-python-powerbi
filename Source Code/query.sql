USE ev_charging_analytics;

-- Total Revenue Generated
SELECT ROUND(SUM(amount),2) AS Total_Revenue
FROM charging_sessions;


-- Top 5 Busiest Charging Stations
SELECT 
	c.station_name,
    COUNT(*) AS total_stations
FROM charging_stations c
JOIN charging_sessions cs
ON c.station_id = cs.station_id
GROUP BY c.station_name
ORDER BY total_stations DESC
LIMIT 5;


-- Revenue by City
SELECT 
	c.city,
    ROUND(SUM(amount),2) AS total_revenue
FROM charging_stations c
JOIN charging_sessions cs
ON c.station_id = cs.station_id
GROUP BY c.city
ORDER BY total_revenue DESC;


-- Vehicle Type Distribution
SELECT
    vehicle_type,
    COUNT(*) AS Total_Sessions
FROM charging_sessions
GROUP BY vehicle_type;


-- Payment Mode Usage
SELECT
    payment_mode,
    COUNT(*) AS Total_Payments
FROM payments
GROUP BY payment_mode
ORDER BY Total_Payments DESC;


-- Payment Status Analysis
 SELECT
    payment_status,
    COUNT(*) AS Total_Transactions
FROM payments
GROUP BY payment_status;


-- Top 5 Customers by Spending
SELECT 
	c.customer_name,
    ROUND(SUM(amount),2) AS total_spent
FROM customers c
JOIN charging_sessions cs
ON c.customer_id = cs.customer_id
GROUP BY c.customer_name
ORDER BY total_spent DESC 
LIMIT 5;


-- Average Charging Duration
SELECT 
ROUND(AVG(TIMESTAMPDIFF(MINUTE, start_datetime, end_datetime)),2)
AS avg_charging_duration
FROM charging_sessions;


-- Total Energy Consumed
SELECT
ROUND(SUM(energy_kwh),2) AS total_energy_consumed
FROM charging_sessions;