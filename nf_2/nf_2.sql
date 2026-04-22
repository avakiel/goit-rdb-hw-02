CREATE TABLE orders_2nf (
    order_id INT PRIMARY KEY,
    client_address VARCHAR(255),
    order_date DATE,
    client_name VARCHAR(100)
);

CREATE TABLE order_items_2nf (
    order_id INT,
    product_name VARCHAR(100),
    quantity INT
);

INSERT INTO orders_2nf (
    order_id,
    client_address,
    order_date,
    client_name
) VALUES
(101, 'Хрещатик 1', '2023-03-15', 'Мельник'),
(102, 'Басейна 2', '2023-03-16', 'Шевченко'),
(103, 'Комп’ютерна 3', '2023-03-17', 'Коваленко');

INSERT INTO order_items_2nf (
    order_id,
    product_name,
    quantity
) VALUES
(101, 'Лептоп', 3),
(101, 'Мишка', 2),
(102, 'Принтер', 1),
(103, 'Мишка', 4);