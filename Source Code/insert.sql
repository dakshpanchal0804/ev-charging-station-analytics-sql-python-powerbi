USE ev_charging_analytics;

-- All the data has been entered using the import method.

-- ALTER TABLE charging_sessions
-- ADD CONSTRAINT fk_station
-- FOREIGN KEY (station_id)
-- REFERENCES charging_stations(station_id)
-- ON DELETE CASCADE
-- ON UPDATE CASCADE;

-- ALTER TABLE charging_sessions
-- ADD CONSTRAINT fk_customers
-- FOREIGN KEY (customer_id)
-- REFERENCES customers(customer_id)
-- ON DELETE CASCADE
-- ON UPDATE CASCADE;

-- ALTER TABLE payments
-- ADD CONSTRAINT fk_session
-- FOREIGN KEY (session_id)
-- REFERENCES charging_sessions(session_id)
-- ON DELETE CASCADE
-- ON UPDATE CASCADE;


SELECT * FROM charging_stations;
SELECT * FROM customers;
SELECT * FROM charging_sessions;
SELECT * FROM payments;	