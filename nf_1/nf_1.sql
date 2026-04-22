CREATE TABLE orders_1nf (
    order_id INT,
    product_name VARCHAR(100),
    quantity INT,
    client_address VARCHAR(255),
    order_date DATE,
    client_name VARCHAR(100)
);

INSERT INTO orders_1nf (
    order_id,
    product_name,
    quantity,
    client_address,
    order_date,
    client_name
) VALUES
(101, 'Лептоп', 3, 'Хрещатик 1', '2023-03-15', 'Мельник'),
(101, 'Мишка', 2, 'Хрещатик 1', '2023-03-15', 'Мельник'),
(102, 'Принтер', 1, 'Басейна 2', '2023-03-16', 'Шевченко'),
(103, 'Мишка', 4, 'Комп’ютерна 3', '2023-03-17', 'Коваленко');