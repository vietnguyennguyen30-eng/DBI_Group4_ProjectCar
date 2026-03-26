USE CarRentalDB;
GO

/* =====================================================
   FUNCTION 1: TÍNH SỐ NGÀY THUÊ 
   -Tự động tính số ngày thuê xe
===================================================== */
CREATE FUNCTION fn_CalcDays(@start DATE, @end DATE)
RETURNS INT
AS
BEGIN
    RETURN DATEDIFF(DAY,@start,@end) + 1;
END;
GO


/* =====================================================
   FUNCTION 2: THUÊ XE 
   - Kiểm tra trùng lịch thuê
   - Tính số ngày thuê
   - Tính tổng tiền
   - Tạo giao dịch thuê
===================================================== */
CREATE PROCEDURE sp_RentCar
    @CustomerID INT,
    @CarID INT,
    @RentalDate DATE,
    @ReturnDate DATE
AS
BEGIN
    -- VALIDATION: kiểm tra trùng lịch
    IF EXISTS (
        SELECT 1 FROM Rentals
        WHERE CarID = @CarID
        AND (
            @RentalDate BETWEEN RentalDate AND ReturnDate
            OR @ReturnDate BETWEEN RentalDate AND ReturnDate
        )
    )
    BEGIN
        PRINT N'Xe đã được đặt!';
        RETURN;
    END

    DECLARE @Price DECIMAL(10,2)
    DECLARE @Days INT

    -- Lấy giá xe
    SELECT @Price = PricePerDay FROM Cars WHERE CarID = @CarID

    -- Gọi function tính số ngày
    SET @Days = dbo.fn_CalcDays(@RentalDate,@ReturnDate)

    -- Tạo rental
    INSERT INTO Rentals
    VALUES (
        (SELECT ISNULL(MAX(RentalID),0)+1 FROM Rentals),
        @CustomerID,
        @CarID,
        @RentalDate,
        @ReturnDate,
        @Price * @Days
    )
END;
GO


/* =====================================================
   FUNCTION 3: TRẢ XE
   Business Rule:
   - Cập nhật trạng thái xe về Available
===================================================== */
CREATE PROCEDURE sp_ReturnCar
    @CarID INT
AS
BEGIN
    UPDATE Cars
    SET Status = 'Available'
    WHERE CarID = @CarID
END;
GO


/* =====================================================
   FUNCTION 4: TRIGGER TỰ ĐỘNG
   - Khi có rental mới → xe chuyển sang Unavailable
===================================================== */
CREATE TRIGGER trg_UpdateCarStatus
ON Rentals
AFTER INSERT
AS
BEGIN
    UPDATE Cars
    SET Status = 'Unavailable'
    WHERE CarID IN (SELECT CarID FROM inserted)
END;
GO


/* =====================================================
   FUNCTION 5: XEM THÔNG TIN XE (REPORT)
===================================================== */
CREATE VIEW View_CarDetails AS
SELECT 
    c.CarID,
    m.ManufacturerName,
    md.ModelName,
    c.PricePerDay,
    c.Status
FROM Cars c
JOIN Manufacturers m ON c.ManufacturerID = m.ManufacturerID
JOIN Models md ON c.ModelID = md.ModelID;
GO


/* =====================================================
   FUNCTION 6: TÍNH DOANH THU (REPORT)
===================================================== */
CREATE VIEW View_Revenue AS
SELECT SUM(TotalPrice) AS TotalRevenue
FROM Rentals;
GO


/* =====================================================
   FUNCTION 7: TOP KHÁCH HÀNG (REPORT)
===================================================== */
CREATE VIEW View_TopCustomers AS
SELECT CustomerID, COUNT(*) AS TotalRentals
FROM Rentals
GROUP BY CustomerID;
GO