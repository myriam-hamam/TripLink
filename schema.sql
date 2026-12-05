-- TripLink database schema (MySQL 8 / MariaDB 10.4+)
-- Usage: mysql -u root -p < schema.sql

CREATE DATABASE IF NOT EXISTS booking_app_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE booking_app_db;

CREATE TABLE IF NOT EXISTS users (
    id         INT AUTO_INCREMENT PRIMARY KEY,
    full_name  VARCHAR(100) NOT NULL,
    email      VARCHAR(255) NOT NULL UNIQUE,
    password   VARCHAR(255) NOT NULL,          -- password_hash() output, never plain text
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS flights (
    id             INT AUTO_INCREMENT PRIMARY KEY,
    flight_number  VARCHAR(20)  NOT NULL,
    departure_city VARCHAR(100) NOT NULL,
    arrival_city   VARCHAR(100) NOT NULL,
    departure_date DATE         NOT NULL,
    return_date    DATE         NULL,
    price          DECIMAL(10, 2) NOT NULL,
    airline        VARCHAR(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS hotels (
    id              INT AUTO_INCREMENT PRIMARY KEY,
    hotel_name      VARCHAR(150) NOT NULL,
    city            VARCHAR(100) NOT NULL,
    check_in        DATE         NOT NULL,
    check_out       DATE         NOT NULL,
    price_per_night DECIMAL(10, 2) NOT NULL,
    rating          TINYINT      NOT NULL CHECK (rating BETWEEN 1 AND 5)
);
