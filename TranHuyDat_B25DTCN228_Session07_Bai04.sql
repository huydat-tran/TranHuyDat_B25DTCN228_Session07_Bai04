-- Vì code hiện tại đang chưa có chặn subquery nếu nó là NULL và IN dính null thì sẽ bị lỗi dữ liệu
-- Có 2 cách: 1 là thêm điều kiện not null 2 là sử dụng exists
-- Cách 1
SELECT * FROM Courses
WHERE id NOT IN (
    SELECT course_id 
    FROM Enrollments
    WHERE course_id IS NOT NULL 
);

-- Cách 2
SELECT * FROM Courses c
WHERE NOT EXISTS (
	SELECT 1
    FROM Enrollments e
    where e.course_id = c.id
);