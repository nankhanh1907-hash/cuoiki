-- HN_NGUYEN AN KHANH_QTKD2_DE6

-- PHẦN I: THIẾT KẾ VÀ KHỞI TẠO CSDL
-- Câu 1: Tạo CSDL và các bảng (10 điểm)

CREATE DATABASE CarRentalDB;
USE CarRentalDB;

CREATE TABLE Customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    address VARCHAR(255)
);

CREATE TABLE Cars (
    car_id INT AUTO_INCREMENT PRIMARY KEY,
    model VARCHAR(100),
    brand VARCHAR(50),
    daily_rate DECIMAL(10, 2),
    status VARCHAR(20)
);

CREATE TABLE Rentals (
    rental_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    car_id INT,
    rental_date DATE,
    return_date DATE,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (car_id) REFERENCES Cars(car_id)
);

-- Câu 2: Thêm dữ liệu (10 điểm)

INSERT INTO Customers (customer_name, email, phone, address) VALUES
('Nguyen Van An', 'an.nguyen@email.com', '0901111111', 'Ha Noi'),
('Tran Thi Binh', 'binh.tran@email.com', '0902222222', 'TP HCM'),
('Le Van Cuong', 'cuong.le@email.com', '0903333333', 'Da Nang'),
('Pham Thi Dung', 'dung.pham@email.com', '0904444444', 'Ha Noi'),
('Hoang Van Em', 'em.hoang@email.com', '0905555555', 'Can Tho'),
('Do Thi Hoa', 'hoa.do@email.com', '0906666666', 'Hai Phong'),
('Vu Van Giang', 'giang.vu@email.com', '0907777777', 'Quang Ninh'),
('Bui Thi Hang', 'hang.bui@email.com', '0908888888', 'Ha Noi'),
('Ngo Van Hung', 'hung.ngo@email.com', '0909999999', 'Nghe An'),
('Trinh Thi Khoi', 'khoi.trinh@email.com', '0910000000', 'TP HCM');

INSERT INTO Cars (model, brand, daily_rate, status) VALUES
('Toyota Vios', 'Toyota', 800000, 'Rented'),
('Honda City', 'Honda', 850000, 'Rented'),
('Mazda 3', 'Mazda', 900000, 'Rented'),
('Hyundai Accent', 'Hyundai', 750000, 'Rented'),
('Kia Cerato', 'Kia', 800000, 'Rented'),
('VinFast Lux A', 'VinFast', 1200000, 'Rented'),
('Toyota Camry', 'Toyota', 1500000, 'Rented'),
('Mercedes C300', 'Mercedes', 2500000, 'Rented'),
('Ford Ranger', 'Ford', 1000000, 'Rented'),
('Kia Morning', 'Kia', 500000, 'Maintenance');

-- 2.3. Thêm dữ liệu vào bảng Rentals

INSERT INTO Rentals (customer_id, car_id, rental_date, return_date) VALUES
(1, 1, '2024-01-10', '2024-01-12'),
(2, 2, '2024-01-11', '2024-01-13'),
(3, 3, '2024-01-12', '2024-01-15'),
(4, 4, '2024-01-13', '2024-01-16'),
(5, 5, '2024-01-14', '2024-01-18'),
(6, 6, '2024-01-15', '2024-01-20'),
(7, 7, '2024-01-16', '2024-01-22'),
(8, 8, '2024-01-17', '2024-01-25'),
(9, 9, '2024-01-18', '2024-01-28'),
(10, 10, '2023-12-01', '2023-12-05'); 
-- PHẦN 2: THAO TÁC DỮ LIỆU (DML) - (15 điểm)
-- Câu 3: Cập nhật dữ liệu 
UPDATE Cars
SET daily_rate = 1600000
WHERE model = 'Toyota Camry';

UPDATE Rentals
SET return_date = '2024-01-15'
WHERE rental_id = 1;

-- Câu 4: Xóa dữ liệu (5 điểm)


DELETE FROM Rentals
WHERE rental_date < '2024-01-01';
DELETE FROM Cars
WHERE model = 'Kia Morning';

-- PHẦN 3: TRUY VẤN DỮ LIỆU
-- Câu 5: Truy vấn cơ bản 

SELECT *
FROM Cars
WHERE brand = 'Toyota';


SELECT *
FROM Customers
WHERE address LIKE '%Noi%';

SELECT *
FROM Cars
WHERE daily_rate > 1000000;

SELECT *
FROM Cars
ORDER BY daily_rate DESC;

SELECT *
FROM Rentals
ORDER BY rental_date DESC
LIMIT 5;

-- Câu 6: Truy vấn nhiều bảng (20 điểm)

SELECT
    C.customer_name,
    Car.model,
    Car.daily_rate,
    R.rental_date
FROM Rentals R
JOIN Customers C ON R.customer_id = C.customer_id
JOIN Cars Car ON R.car_id = Car.car_id;

SELECT DISTINCT
    Car.model,
    Car.brand
FROM Rentals R
JOIN Customers C ON R.customer_id = C.customer_id
JOIN Cars Car ON R.car_id = Car.car_id
WHERE C.customer_name = 'Nguyen Van An';


SELECT
    C.customer_name,
    Car.model
FROM Rentals R
JOIN Customers C ON R.customer_id = C.customer_id
JOIN Cars Car ON R.car_id = Car.car_id
WHERE R.return_date > '2024-01-20';

SELECT
    Car.model AS Ten_Xe,
    C.customer_name AS Ten_Khach_Hang
FROM Cars Car
JOIN Rentals R ON Car.car_id = R.car_id
JOIN Customers C ON R.customer_id = C.customer_id
WHERE Car.brand = 'Kia';