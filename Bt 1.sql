-- Phân tích lỗi:
-- Sai logic: do Where không thể dùng để SUM được vì WHERE chỉ lọc dòng nên khả năng không có dữ liệu để cộng, nên ta phải dùng HAVING.

-- Thực thi:
-- Code MySQl:

SELCET city, SUM(total_price) AS revenue
FROM Bookings
WHERE status = 'COMPLETED'
GROUP BY city;
HAVING SUM(total_price) > 0