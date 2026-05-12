


INSERT INTO category_new(category_name)
VALUES 
('Tiểu thuyết'),
('Khoa học'),
('Lập trình'),
('Kinh tế');

-- =========================
-- INSERT BOOK
-- =========================

INSERT INTO book_new(book_name, price, pulish_date, category_id)
VALUES
('Doraemon', 25000, '2024-01-10', 1),
('Clean Code', 150000, '2023-05-12', 3),
('Atomic Habits', 180000, '2022-08-20', 4),
('Vũ trụ trong vỏ hạt dẻ', 200000, '2021-11-15', 2);

-- =========================
-- INSERT READER
-- =========================

INSERT INTO reader_new(reader_name, gender, phone)
VALUES
('Nguyen Van A', 1, '0901234567'),
('Tran Thi B', 0, '0912345678'),
('Le Van C', 1, '0923456789');library_dblibrary_dblibrary_db


SELECT * FROM book;
