-- Bus Booking System Database Schema
-- Requested entities: Buses, Routes, Bookings

-- Buses table
CREATE TABLE buses (
    bus_id INT PRIMARY KEY AUTO_INCREMENT,
    plate_number VARCHAR(20) UNIQUE NOT NULL,
    capacity INT NOT NULL
);

-- Routes table  
CREATE TABLE routes (
    route_id INT PRIMARY KEY AUTO_INCREMENT,
    from_location VARCHAR(100) NOT NULL,
    to_location VARCHAR(100) NOT NULL,
    price DECIMAL(8,2) NOT NULL
);

-- Bookings table
CREATE TABLE bookings (
    booking_id INT PRIMARY KEY AUTO_INCREMENT,
    user VARCHAR(100) NOT NULL,
    bus_id INT NOT NULL,
    route_id INT NOT NULL,
    date DATE NOT NULL,
    seat_number INT NOT NULL,
    
    FOREIGN KEY (bus_id) REFERENCES buses(bus_id),
    FOREIGN KEY (route_id) REFERENCES routes(route_id)
);