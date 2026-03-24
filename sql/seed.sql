-- Customers
INSERT INTO customers VALUES
(1, 'Adi', 'Tel Aviv', '2024-01-01', 1),
(2, 'Noa', 'Tel Aviv', '2024-02-01', 0),
(3, 'Yossi', 'Haifa', '2024-03-01', 1),
(4, 'Dana', 'Jerusalem', '2024-01-15', 0),
(5, 'Eyal', 'Tel Aviv', '2024-02-20', 1);

-- Restaurants
INSERT INTO restaurants VALUES
(1, 'Burger House', 'Tel Aviv', 'American', 20, 4.5, 1),
(2, 'Pizza King', 'Tel Aviv', 'Italian', 25, 4.2, 1),
(3, 'Sushi Bar', 'Haifa', 'Japanese', 30, 4.7, 1),
(4, 'Falafel City', 'Jerusalem', 'Israeli', 15, 4.3, 1),
(5, 'Vegan Spot', 'Tel Aviv', 'Vegan', 20, 4.6, 1);

-- Couriers
INSERT INTO couriers VALUES
(1, 'Ron', 'Tel Aviv', 'Bike', 'Day', 'Active'),
(2, 'Amit', 'Tel Aviv', 'Scooter', 'Night', 'Active'),
(3, 'Shay', 'Haifa', 'Car', 'Day', 'Active'),
(4, 'Lior', 'Jerusalem', 'Bike', 'Night', 'Active'),
(5, 'Tal', 'Tel Aviv', 'Scooter', 'Day', 'Active');

-- Orders
INSERT INTO orders VALUES
(1, 1, 1, 1, '2024-03-01 12:00', '2024-03-01 12:01', '2024-03-01 12:02', '2024-03-01 12:20', '2024-03-01 12:25', '2024-03-01 12:40', 30, 40, 80, 10, 0, 'Delivered', NULL, 'Tel Aviv', 'Center'),
(2, 2, 2, 2, '2024-03-01 13:00', '2024-03-01 13:02', '2024-03-01 13:05', '2024-03-01 13:35', '2024-03-01 13:40', '2024-03-01 14:10', 30, 70, 60, 10, 5, 'Delivered', NULL, 'Tel Aviv', 'North'),
(3, 3, 3, 3, '2024-03-01 14:00', '2024-03-01 14:02', '2024-03-01 14:05', '2024-03-01 14:50', '2024-03-01 14:55', '2024-03-01 15:30', 40, 90, 120, 15, 0, 'Delivered', NULL, 'Haifa', 'Downtown'),
(4, 4, 4, 4, '2024-03-01 15:00', '2024-03-01 15:01', '2024-03-01 15:03', '2024-03-01 15:20', '2024-03-01 15:25', '2024-03-01 15:50', 25, 50, 50, 8, 0, 'Delivered', NULL, 'Jerusalem', 'Center'),
(5, 5, 5, 5, '2024-03-01 16:00', '2024-03-01 16:02', '2024-03-01 16:05', '2024-03-01 16:30', '2024-03-01 16:35', '2024-03-01 17:20', 30, 80, 90, 12, 10, 'Cancelled', 'Late delivery', 'Tel Aviv', 'South');