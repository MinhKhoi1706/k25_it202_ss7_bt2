-- Derived Table là bảng tạm được tạo ra từ một câu truy vấn con trong mệnh đề FROM
-- MySQL xem Derived Table như một bảng thật để tiếp tục xử lý dữ liệu bên ngoài
-- Trong SQL, mọi bảng xuất hiện trong FROM đều phải có tên
-- Vì vậy Derived Table bắt buộc phải đặt alias
-- Nếu không đặt alias, MySQL sẽ không thể tham chiếu và quản lý bảng tạm đó
-- => gây lỗi:
-- "Every derived table must have its own alias"

-- câu lệnh bị lỗi

SELECT SUM(total_spent)
FROM (
    SELECT student_id, SUM(amount) AS total_spent
    FROM Payments
    GROUP BY student_id
    HAVING SUM(amount) > 10000000
);

-- sửa lại cho đúng
-- thêm alias

SELECT SUM(total_spent)
FROM (
    SELECT student_id, SUM(amount) AS total_spent
    FROM Payments
    GROUP BY student_id
    HAVING SUM(amount) > 10000000
) AS vip_students;