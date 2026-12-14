CREATE DATABASE auth_db;
CREATE DATABASE wallet_db;
CREATE DATABASE notification_db;
-- Separate databases for integration tests, so tests can truncate freely.

CREATE DATABASE auth_test_db;
CREATE DATABASE wallet_test_db;
CREATE DATABASE notification_test_db;
