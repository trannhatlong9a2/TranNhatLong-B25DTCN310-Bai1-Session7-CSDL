SELECT title, price
FROM Courses
WHERE price = (SELECT price FROM Courses WHERE instructor_id = 5);
-- Lỗi:Dùng toán tử = chỉ so sánh được 1 giá trị 
-- Cách sửa:
SELECT title, price
FROM Courses
WHERE price in (SELECT price FROM Courses WHERE instructor_id = 5);