CREATE DATABASE mini_project_ss08;
USE mini_project_ss08;

-- Xóa bảng nếu đã tồn tại (để chạy lại nhiều lần)
DROP TABLE IF EXISTS bookings;
DROP TABLE IF EXISTS rooms;
DROP TABLE IF EXISTS guests;

-- Bảng khách hàng
CREATE TABLE guests (
    guest_id INT PRIMARY KEY AUTO_INCREMENT,
    guest_name VARCHAR(100),
    phone VARCHAR(20)
);

-- Bảng phòng
CREATE TABLE rooms (
    room_id INT PRIMARY KEY AUTO_INCREMENT,
    room_type VARCHAR(50),
    price_per_day DECIMAL(10,0)
);

-- Bảng đặt phòng
CREATE TABLE bookings (
    booking_id INT PRIMARY KEY AUTO_INCREMENT,
    guest_id INT,
    room_id INT,
    check_in DATE,
    check_out DATE,
    FOREIGN KEY (guest_id) REFERENCES guests(guest_id),
    FOREIGN KEY (room_id) REFERENCES rooms(room_id)
);

INSERT INTO guests (guest_name, phone) VALUES
('Nguyễn Văn An', '0901111111'),
('Trần Thị Bình', '0902222222'),
('Lê Văn Cường', '0903333333'),
('Phạm Thị Dung', '0904444444'),
('Hoàng Văn Em', '0905555555');

INSERT INTO rooms (room_type, price_per_day) VALUES
('Standard', 500000),
('Standard', 500000),
('Deluxe', 800000),
('Deluxe', 800000),
('VIP', 1500000),
('VIP', 2000000);

INSERT INTO bookings (guest_id, room_id, check_in, check_out) VALUES
(1, 1, '2024-01-10', '2024-01-12'), -- 2 ngày
(1, 3, '2024-03-05', '2024-03-10'), -- 5 ngày
(2, 2, '2024-02-01', '2024-02-03'), -- 2 ngày
(2, 5, '2024-04-15', '2024-04-18'), -- 3 ngày
(3, 4, '2023-12-20', '2023-12-25'), -- 5 ngày
(3, 6, '2024-05-01', '2024-05-06'), -- 5 ngày
(4, 1, '2024-06-10', '2024-06-11'); -- 1 ngày

-- Truy vấn dữ liệu cơ bản 

-- Liệt kê tên khách và số điện thoại của tất cả khách hàng
select guest_name , phone from guests;

-- Liệt kê các loại phòng khác nhau trong khách sạn
select distinct room_type from rooms;

-- Hiển thị loại phòng và giá thuê theo ngày, sắp xếp theo giá tăng dần
select distinct room_type ,  price_per_day from rooms
order by price_per_day asc;

-- Hiển thị các phòng có giá thuê lớn hơn 1.000.000
select * from rooms 
where price_per_day > 1000000;

-- Liệt kê các lần đặt phòng diễn ra trong năm 2024
select * from bookings
where year(check_in) =2024;

-- Cho biết số lượng phòng của từng loại phòng
select room_type,count(room_id) as SoLuongPhong from rooms
group by room_type;

-- Phần 2- Truy vấn nâng cao

-- Hãy liệt kê danh sách các lần đặt phòng 
select guests.guest_name,rooms.room_type,bookings.check_in from guests 
inner join bookings on bookings.guest_id=guests.guest_id
inner join rooms on rooms.room_id=bookings.room_id; 

-- Cho biết mỗi khách đã đặt phòng bao nhiêu lần
select guest_name, count(bookings.room_id) as SoLanDat from guests 
inner join bookings on bookings.guest_id=guests.guest_id
group by guests.guest_name;

-- Tính doanh thu của mỗi phòng ,với công thức: “Doanh thu = số ngày ở giá thuê theo ngày”
SELECT 
    rooms.room_id,
    SUM(DATEDIFF(bookings.check_out, bookings.check_in) * rooms.price_per_day) AS DoanhThu
FROM rooms
INNER JOIN bookings ON bookings.room_id = rooms.room_id
GROUP BY rooms.room_id;

-- Hiển thị tổng doanh thu của từng loại phòng
SELECT 
    rooms.room_type,
    SUM(DATEDIFF(bookings.check_out, bookings.check_in) * rooms.price_per_day) AS DoanhThu
FROM rooms
INNER JOIN bookings ON bookings.room_id = rooms.room_id
GROUP BY rooms.room_type;
-- Tìm những khách đã đặt phòng từ 2 lần trở lên
SELECT 
    guests.guest_id,
    guests.guest_name,
    COUNT(bookings.booking_id) AS SoLanDat
FROM guests
INNER JOIN bookings ON bookings.guest_id = guests.guest_id
GROUP BY guests.guest_id, guests.guest_name
HAVING COUNT(bookings.booking_id) >= 2;

-- Tìm loại phòng có số lượt đặt phòng nhiều nhất
SELECT 
    rooms.room_type,
    COUNT(bookings.booking_id) AS SoLuotDat
FROM rooms
INNER JOIN bookings ON bookings.room_id = rooms.room_id
GROUP BY rooms.room_type
ORDER BY SoLuotDat DESC
LIMIT 1;

