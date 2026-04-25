CREATE DATABASE shop_management;
USE shop_management;

CREATE TABLE customers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(20) UNIQUE,
    address VARCHAR(150),
    customer_type ENUM('Normal','VIP') DEFAULT 'Normal'
);

CREATE TABLE products (
    id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    price DECIMAL(10,2) CHECK(price > 0),
    stock INT CHECK(stock >=0)
);

CREATE TABLE orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATE,
    status ENUM('completed','cancelled') DEFAULT 'completed',

    FOREIGN KEY (customer_id)
    REFERENCES customers(id)
);

CREATE TABLE order_details (
    id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    product_id INT,
    quantity INT CHECK(quantity >0),
    total_price DECIMAL(10,2),

    FOREIGN KEY (order_id)
    REFERENCES orders(id),

    FOREIGN KEY (product_id)
    REFERENCES products(id)
);


INSERT INTO customers(full_name,phone,address,customer_type)
VALUES
('Nguyen Van A','0901111111','Ha Noi','VIP'),
('Tran Thi B','0902222222','Hai Phong','Normal'),
('Le Van C','0903333333','Da Nang','VIP'),
('Pham Thi D','0904444444','HCM','Normal'),
('Hoang Van E','0905555555','Can Tho','Normal'),
('Do Thi F','0906666666','Hue','Normal'),
('Vu Van G','0907777777','Nam Dinh','Normal');


INSERT INTO products(product_name,category,price,stock)
VALUES
('Laptop Dell','Electronics',18000000,10),
('iPhone 14','Electronics',22000000,8),
('Tai nghe Sony','Electronics',2500000,20),

('Ao thun','Fashion',250000,50),
('Giay Sneaker','Fashion',1200000,0),

('Quan Jean','Fashion',600000,30),

('Ban Phim','Accessories',900000,15),
('Chuot Logitech','Accessories',700000,25),
('USB 64GB','Accessories',300000,40),
('Loa Bluetooth','Electronics',1500000,12);


INSERT INTO orders(customer_id,order_date,status)
VALUES
(1,'2025-01-10','completed'),
(2,'2025-01-12','completed'),
(3,'2025-01-14','cancelled'),
(4,'2025-01-18','completed'),
(5,'2025-01-20','completed');


INSERT INTO order_details(order_id,product_id,quantity,total_price)
VALUES

-- Order 1 (3 sản phẩm)
(1,1,1,18000000),
(1,7,2,1800000),
(1,9,3,900000),

-- Order 2 (2 sản phẩm)
(2,2,1,22000000),
(2,4,2,500000),

-- Order 3 (2 sản phẩm - cancelled)
(3,3,1,2500000),
(3,6,2,1200000),

-- Order 4 (3 sản phẩm)
(4,8,1,700000),
(4,10,1,1500000),
(4,4,3,750000),

-- Order 5 (2 sản phẩm)
(5,1,1,18000000),
(5,6,2,1200000);


UPDATE products
SET stock = stock - 5
WHERE id = 1;