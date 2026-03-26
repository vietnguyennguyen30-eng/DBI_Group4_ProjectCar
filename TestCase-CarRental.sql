USE CarRentalDB;
GO

/* =====================================================
   TEST 1: XEM DỮ LIỆU (DATA VALIDATION)
   Kiểm tra dữ liệu ban đầu trong hệ thống
===================================================== */
SELECT * FROM Customers;
SELECT * FROM Cars;


/* =====================================================
   TEST 2: FUNCTION - TÍNH SỐ NGÀY THUÊ 
   Kiểm tra function fn_CalcDays hoạt động đúng
===================================================== */
SELECT dbo.fn_CalcDays('2024-01-01','2024-01-03') AS SoNgay;


/* =====================================================
   TEST 3: RENT CAR (CORE FUNCTION)
   *Kiểm tra:
   - Tạo giao dịch thuê xe
   - Tự động tính tiền
===================================================== */
EXEC sp_RentCar 1,1,'2024-02-01','2024-02-03';

SELECT * FROM Rentals ORDER BY RentalID DESC;


/* =====================================================
   TEST 4: TRIGGER - TỰ ĐỘNG CẬP NHẬT TRẠNG THÁI
   Kiểm tra:
   - Sau khi thuê → Status = 'Unavailable'
===================================================== */
SELECT Status FROM Cars WHERE CarID = 1;


/* =====================================================
   TEST 5: RETURN CAR
   Kiểm tra:
   - Trả xe → Status = 'Available'
===================================================== */
EXEC sp_ReturnCar 1;

SELECT Status FROM Cars WHERE CarID = 1;


/* =====================================================
   TEST 6: VIEW (REPORT)
   Kiểm tra:
   - View_CarDetails
   - View_Revenue
   - View_TopCustomers
===================================================== */
SELECT * FROM View_CarDetails;
SELECT * FROM View_Revenue;
SELECT * FROM View_TopCustomers;


/* =====================================================
   TEST 7: VALIDATION - TRÙNG LỊCH 
   Kiểm tra:
   - Không cho thuê nếu trùng thời gian
===================================================== */
EXEC sp_RentCar 1,1,'2024-02-01','2024-02-03';

-- Kiểm tra không có record mới được thêm
SELECT * FROM Rentals WHERE CarID = 1;


/* =====================================================
   TEST 8: KIỂM TRA TÍNH TIỀN 
   Kiểm tra:
   - TotalPrice = PricePerDay * số ngày thuê
===================================================== */
SELECT TOP 1 RentalID, TotalPrice
FROM Rentals
ORDER BY RentalID DESC;


/* =====================================================
   TEST 9: TEST XE KHÁC (MULTI CASE)
  Kiểm tra:
   - Hệ thống hoạt động với nhiều xe khác nhau
===================================================== */
EXEC sp_RentCar 2,2,'2024-03-01','2024-03-05';

SELECT * FROM Rentals WHERE CarID = 2;