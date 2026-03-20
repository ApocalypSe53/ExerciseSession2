create database SalesDB;

CREATE TABLE sales.Customers
(
    customer_id serial PRIMARY KEY,
    first_name  VARCHAR(50)         NOT NULL,
    last_name   VARCHAR(50)         NOT NULL,
    email       VARCHAR(255) UNIQUE NOT NULL,
    phone       VARCHAR(20)
);

CREATE TABLE sales.Products
(
    product_id     serial PRIMARY KEY,
    product_name   VARCHAR(100)   NOT NULL,
    price          DECIMAL(10, 2) NOT NULL,
    stock_quantity INT            NOT NULL
);

CREATE TABLE sales.Orders
(
    order_id    serial PRIMARY KEY,
    customer_id INT,
    order_date  DATE NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES sales.Customers (customer_id)
);

CREATE TABLE sales.OrderItems
(
    order_item_id serial PRIMARY KEY,
    order_id      INT,
    product_id    INT,
    quantity      INT NOT NULL CHECK (quantity >= 1),
    FOREIGN KEY (order_id) REFERENCES sales.Orders (order_id),
    FOREIGN KEY (product_id) REFERENCES sales.Products (product_id)
);