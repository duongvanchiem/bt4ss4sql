CREATE TABLE orders (
	order_id INT PRIMARY KEY (1,1),
    customer_name VARCHAR (100) NOT NULL,
    order_date DATETIME,
    total_amount DECIMAL (18,2)
);
INSERT INTO orders (customer_name, order_date, total_amount, status) 
VALUES
    ('Nguyễn Văn A', '2023-01-10', 500000, 'Completed'),
    ('Khách hàng vãng lai', '2023-02-15', 1200000, 'Canceled'), 
    ('Trần Thị B', '2023-05-20', 300000, 'Canceled'),
    ('Lê Văn C', '2024-01-05', 850000, 'Completed');

INSERT INTO orders (customer_name, order_date, total_amount, status)
SELECT order_id, customer_name, order_date, total_amount, status
FROM orders
WHERE status = 'Canceled';