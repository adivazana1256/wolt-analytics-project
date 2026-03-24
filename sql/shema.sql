CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    customer_name TEXT,
    city TEXT,
    signup_date DATE,
    is_premium BOOLEAN
);

CREATE TABLE restaurants (
    restaurant_id INTEGER PRIMARY KEY,
    restaurant_name TEXT,
    city TEXT,
    cuisine_type TEXT,
    avg_prep_time_expected INTEGER,
    rating REAL,
    is_active BOOLEAN
);

CREATE TABLE couriers (
    courier_id INTEGER PRIMARY KEY,
    courier_name TEXT,
    city TEXT,
    vehicle_type TEXT,
    shift_type TEXT,
    status TEXT
);

CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER,
    restaurant_id INTEGER,
    courier_id INTEGER,
    order_time TIMESTAMP,
    accepted_time TIMESTAMP,
    prep_start_time TIMESTAMP,
    ready_time TIMESTAMP,
    pickup_time TIMESTAMP,
    delivered_time TIMESTAMP,
    promised_eta_minutes INTEGER,
    actual_delivery_minutes INTEGER,
    order_amount REAL,
    delivery_fee REAL,
    discount_amount REAL,
    order_status TEXT,
    cancel_reason TEXT,
    city TEXT,
    zone TEXT,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (restaurant_id) REFERENCES restaurants(restaurant_id),
    FOREIGN KEY (courier_id) REFERENCES couriers(courier_id)
);

CREATE TABLE support_tickets (
    ticket_id INTEGER PRIMARY KEY,
    order_id INTEGER,
    created_time TIMESTAMP,
    issue_type TEXT,
    resolution_time_minutes INTEGER,
    compensation_amount REAL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);