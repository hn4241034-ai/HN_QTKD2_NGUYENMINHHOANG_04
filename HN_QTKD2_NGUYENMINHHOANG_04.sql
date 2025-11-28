-- Tạo CSDL mới và sử dụng nó

CREATE DATABASE LibraryDB;
USE LibraryDB;

-- Bảng bạn đọc

CREATE TABLE Readers (
  reader_id INT AUTO_INCREMENT PRIMARY KEY,
  reader_name VARCHAR(100) NOT NULL,
  phone_number VARCHAR(15),
  email VARCHAR(100) UNIQUE,
  address VARCHAR(255)
);

-- Bảng sách

CREATE TABLE  Books (
  book_id INT AUTO_INCREMENT PRIMARY KEY,
  book_title VARCHAR(100) NOT NULL,
  author VARCHAR(100),
  category VARCHAR(50),
  price DECIMAL(10, 2)  -- đơn vị: VND
);

-- Bảng phiếu mượn

CREATE TABLE  BorrowRecords (
  borrow_id INT AUTO_INCREMENT PRIMARY KEY,
  reader_id INT NOT NULL,
  book_id INT NOT NULL,
  borrow_date DATE NOT NULL,
  return_date DATE,
  CONSTRAINT fk_borrow_reader
    FOREIGN KEY (reader_id) REFERENCES Readers(reader_id)
    ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT fk_borrow_book
    FOREIGN KEY (book_id) REFERENCES Books(book_id)
    ON UPDATE CASCADE ON DELETE RESTRICT
);

-- Readers: 10 bản ghi

INSERT INTO Readers (reader_name, phone_number, email, address) VALUES
('Nguyen Van An','0901111111', 'an.nguyen@email.com','Ha Noi'),
('Tran Thi Binh','0902222222', 'binh.tran@email.com','Hai Phong'),
('Le Van Cuong','0903333333', 'cuong.le@email.com','Da Nang'),
('Pham Thi Dung','0904444444', 'dung.pham@email.com','Ha Noi'),
('Hoang Van Em','0905555555', 'em.hoang@email.com','Can Tho'),
('Do Thi Hoa','0906666666', 'hoa.do@email.com','TP HCM'),
('Vu Van Giang','0907777777', 'giang.vu@email.com','Ha Noi'),
('Bui Thi Hang','0908888888', 'hang.bui@email.com','Nghe An'),
('Ngo Van Hung','0909999999', 'hung.ngo@email.com','Thanh Hoa'),
('Trinh Thi Khoi','0910000000', 'khoi.trinh@email.com','TP HCM');

-- Books: 10 bản ghi

INSERT INTO Books (book_title, author, category, price) VALUES
('Nha Gia Kim','Paulo Coelho','Van Hoc',150000.00),
('Dac Nhan Tam','Dale Carnegie','Ky Nang',120000.00),
('Tuoi Tre Dang Gia Bao Nhieu','Rosie Nguyen','Ky Nang',100000.00),
('Harry Potter','J.K. Rowling','Van Hoc',250000.00),
('Cha Giau Cha Ngheo','Robert Kiyosaki','Kinh Te',180000.00),
('Code Dao Ky Su','Pham Huy Hoang','Cong Nghe', 130000.00),
('Toi Thay Hoa Vang Tren Co Xanh','Nguyen Nhat Anh','Van Hoc',   110000.00),
('Clean Code','Robert C. Martin','Cong Nghe', 300000.00),
('Giai Thich Ngu Phap','Mai Lan Huong','Giao Duc',  90000.00),
('Mat Biec','Nguyen Nhat Anh','Van Hoc',100000.00);

-- BorrowRecords: giả định book_id = borrow_id (1–10)

INSERT INTO BorrowRecords (borrow_id, reader_id, book_id, borrow_date, return_date) VALUES
(1, 1, 1,'2024-01-05','2024-01-12'),
(2,2,2,'2024-01-10','2024-01-17'),
(3,3,3,'2024-02-01','2024-02-08'),
(4,4,4,'2024-02-15','2024-02-22'),
(5, 5, 5,'2024-03-01','2024-03-08'),
(6,6,6,'2024-03-10','2024-03-17'),
(7,7,7,'2024-04-01','2024-04-08'),
(8,8,8,'2024-04-15','2024-04-22'),
(9,9,9,'2024-05-01','2024-05-08'),
(10,10,10,'2023-12-01','2023-12-08');

-- Cập nhật giá "Nha Gia Kim" thành 170000

UPDATE Books
SET price = 170000.00
WHERE book_title = 'Nha Gia Kim';

-- Cập nhật return_date của phiếu mượn borrow_id = 1

UPDATE BorrowRecords
SET return_date = '2024-01-20'
WHERE borrow_id = 1;

-- Xóa các phiếu mượn có năm mượn là 2023

DELETE FROM BorrowRecords
WHERE YEAR(borrow_date) = 2023;

-- Xóa sách "Mat Biec" khỏi bảng Books

DELETE FROM Books
WHERE book_title = 'Mat Biec';

-- Bạn đọc sống tại "Ha Noi"

SELECT reader_id, reader_name, phone_number, email, address
FROM Readers
WHERE address = 'Ha Noi';

-- Các sách thuộc thể loại "Van Hoc"

SELECT book_id, book_title, author, category, price
FROM Books
WHERE category = 'Van Hoc';

-- Sách có giá từ 100000 đến 200000 (bao gồm hai đầu)

SELECT book_id, book_title, author, category, price
FROM Books
WHERE price BETWEEN 100000.00 AND 200000.00;

-- Sách có tên chứa "Code" (không phân biệt hoa thường theo collation)
SELECT book_id, book_title, author, category, price
FROM Books
WHERE book_title LIKE '%Code%';

-- 3 bạn đọc đăng ký sớm nhất (dựa trên reader_id tăng dần)

SELECT reader_id, reader_name, phone_number, email, address
FROM Readers
ORDER BY reader_id ASC
LIMIT 3;

-- Danh sách: Tên bạn đọc, Tên sách, Ngày mượn

SELECT r.reader_name, b.book_title, br.borrow_date
FROM BorrowRecords br
JOIN Readers r ON r.reader_id = br.reader_id
JOIN Books b   ON b.book_id = br.book_id
ORDER BY br.borrow_date;

-- Tên sách và tác giả mà "Nguyen Van An" đã mượn

SELECT b.book_title, b.author
FROM BorrowRecords br
JOIN Readers r ON r.reader_id = br.reader_id
JOIN Books b   ON b.book_id = br.book_id
WHERE r.reader_name = 'Nguyen Van An';

-- Tên bạn đọc và tên sách của các phiếu mượn sau '2024-03-01'

SELECT r.reader_name, b.book_title, br.borrow_date
FROM BorrowRecords br
JOIN Readers r ON r.reader_id = br.reader_id
JOIN Books b   ON b.book_id = br.book_id
WHERE br.borrow_date > '2024-03-01'
ORDER BY br.borrow_date;

-- Các sách thể loại "Cong Nghe" và tên bạn đọc đang mượn chúng

SELECT r.reader_name, b.book_title, br.borrow_date, br.return_date
FROM BorrowRecords br
JOIN Books b   ON b.book_id = br.book_id
JOIN Readers r ON r.reader_id = br.reader_id
WHERE b.category = 'Cong Nghe';
-- Thống kê số lượng bạn đọc theo từng địa chỉ

SELECT address, COUNT(*) AS total_readers
FROM Readers
GROUP BY address
ORDER BY total_readers DESC;

-- Thống kê số lượng sách trong mỗi thể loại

SELECT category, COUNT(*) AS total_books
FROM Books
GROUP BY category
ORDER BY total_books DESC;

-- Những thể loại có số lượng sách >= 2

SELECT category, COUNT(*) AS total_books
FROM Books
GROUP BY category
HAVING COUNT(*) >= 2
ORDER BY total_books DESC;

-- Sách có giá cao nhất: trả về title và price (có thể nhiều sách cùng giá max)

SELECT book_title, price
FROM Books
WHERE price = (SELECT MAX(price) FROM Books);	

-- Bạn đọc mượn nhiều sách nhất: trả về danh sách (có thể đồng hạng)

SELECT r.reader_id, r.reader_name, COUNT(*) AS total_borrowed
FROM BorrowRecords br
JOIN Readers r ON r.reader_id = br.reader_id
GROUP BY r.reader_id, r.reader_name
HAVING COUNT(*) = (
  SELECT MAX(cnt) FROM (
    SELECT COUNT(*) AS cnt
    FROM BorrowRecords
    GROUP BY reader_id
  ) AS t
)
ORDER BY total_borrowed DESC;
