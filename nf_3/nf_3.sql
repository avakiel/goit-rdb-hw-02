CREATE TABLE clients (
    client_id INT PRIMARY KEY,
    client_name VARCHAR(100) NOT NULL,
    client_address VARCHAR(255) NOT NULL
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    order_date DATE NOT NULL,
    client_id INT NOT NULL,
    FOREIGN KEY (client_id) REFERENCES clients(client_id)
);

CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO clients (
    client_id,
    client_name,
    client_address
) VALUES
(1, 'Мельник', 'Хрещатик 1'),
(2, 'Шевченко', 'Басейна 2'),
(3, 'Коваленко', 'Комп’ютерна 3');

INSERT INTO products (
    product_id,
    product_name
) VALUES
(1, 'Лептоп'),
(2, 'Мишка'),
(3, 'Принтер');

INSERT INTO orders (
    order_id,
    order_date,
    client_id
) VALUES
(101, '2023-03-15', 1),
(102, '2023-03-16', 2),
(103, '2023-03-17', 3);

INSERT INTO order_items (
    order_item_id,
    order_id,
    product_id,
    quantity
) VALUES
(1, 101, 1, 3),
(2, 101, 2, 2),
(3, 102, 3, 1),
(4, 103, 2, 4);