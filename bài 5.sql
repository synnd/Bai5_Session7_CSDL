use session_07;
-- đặt subquery trong select để nó trả về 1 giá trị duy nhất, độc lập cho từng dòng
-- giá trị này được gán và mỗi dòng của kết quả 
-- ==> bảng ngoài vẫn hiển thị từng khóa học, và tính được giá trịu trung bình của toàn bộ hệ thống
-- câu lệnh hoàn chỉnh
SELECT 
    title,
    price,
    price - (SELECT AVG(price) FROM Courses) AS Price_Difference
FROM Courses;