-- 1.Phân tích:
-- Lỗi xảy ra do thứ tự ưu tiên toán tử trong SQL trong SQL:
-- AND được ưu tiên thực hiện trước OR
-- SQL sẽ hiểu thành:
-- WHERE district = 'Quận 1' OR (district = 'Quận 3' AND rating > 4.0)
-- Điều đó dẫn tới:
-- Tất cả quán ở Quận 1 đều được lấy ra, dù rating thấp.
-- Chỉ riêng Quận 3 mới bị kiểm tra rating > 4.0

-- 2.thực thi :

SELECT *
FROM restaurants
WHERE (district = 'Quận 1' OR district = 'Quận 3')
  AND rating > 4.0;
  