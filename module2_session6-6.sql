CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(50) NOT NULL, 
    customer_email VARCHAR(50) NOT NULL           
);
CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT, 
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    order_date DATE NOT NULL           
);
CREATE TABLE order_details (
    order_detailss_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,      
    quantity INT NOT NULL,              
	price DOUBLE NOT NULL,                      
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);
-- Thêm 2 khách hàng mới vào bảng customers
INSERT INTO customers (customer_name, customer_email)
VALUES 
('Nguyen Van A', 'nguyenvana@example.com'),
('Tran Thi B', 'tranthib@example.com');

-- Liệt kê những khách hàng đã có ít nhất một đơn hàng
SELECT DISTINCT c.customer_id, c.customer_name, c.customer_email
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id;

-- Tìm những khách hàng chưa từng đặt đơn hàng nào
SELECT c.customer_id, c.customer_name, c.customer_email
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

-- Tính toán tổng doanh thu mà mỗi khách hàng đã mang lại
SELECT c.customer_id, c.customer_name, SUM(od.price * od.quantity) AS total_revenue
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_details od ON o.order_id = od.order_id
GROUP BY c.customer_id, c.customer_name;

-- Xác định khách hàng đã mua sản phẩm có giá cao nhất
SELECT c.customer_id, c.customer_name, od.price
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_details od ON o.order_id = od.order_id
WHERE od.price = (SELECT MAX(price) FROM order_details);