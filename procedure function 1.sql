CREATE PROCEDURE AddNewClient
    @p_FirstName VARCHAR(50),
    @p_LastName VARCHAR(50),
    @p_Email VARCHAR(100),
    @p_Phone VARCHAR(15)
AS
BEGIN
    INSERT INTO Client (FirstName, LastName, Email, Phone)
    VALUES (@p_FirstName, @p_LastName, @p_Email, @p_Phone);
END;
GO

-- Calling the procedure
EXEC AddNewClient 'Ali', 'own', 'ali.own@example.com', '123-456-7890';

select * from Client


CREATE PROCEDURE AddTransaction
    @p_ClientID INT,
    @p_PropertyID INT,
    @p_AgentID INT,
    @p_TransactionDate DATE,
    @p_Amount DECIMAL(15, 2),
    @p_PaymentStatus VARCHAR(50)
AS
BEGIN
    INSERT INTO [Transaction] (ClientID, PropertyID, AgentID, TransactionDate, Amount, PaymentStatus)
    VALUES (@p_ClientID, @p_PropertyID, @p_AgentID, @p_TransactionDate, @p_Amount, @p_PaymentStatus);
END;
GO

-- Calling the procedure
EXEC AddTransaction 101, 201, 301, '2024-01-15', 250000.00, 'Completed';


CREATE PROCEDURE UpdateProperty
    @p_PropertyID INT,
    @p_Address VARCHAR(255),
    @p_City VARCHAR(100),
    @p_State VARCHAR(50),
    @p_ZipCode VARCHAR(10)
AS
BEGIN
    UPDATE Property
    SET Address = @p_Address,
        City = @p_City,
        State = @p_State,
        ZipCode = @p_ZipCode
    WHERE PropertyID = @p_PropertyID;
END;
GO

-- Calling the procedure
EXEC UpdateProperty 201, '123 New St', 'New York', 'NY212', '10001';


CREATE FUNCTION CalculateTotalRent (@p_ClientID INT)
RETURNS DECIMAL(15, 2)
AS
BEGIN
    DECLARE @total_rent DECIMAL(15, 2);
    SELECT @total_rent = SUM(MonthlyRent)
    FROM LeaseAgreement
    WHERE ClientID = @p_ClientID;
    RETURN @total_rent;
END;
GO

-- Calling the function
SELECT dbo.CalculateTotalRent(101);


CREATE PROCEDURE ViewMaintenanceRequestsByStatus
    @p_Status VARCHAR(50)
AS
BEGIN
    SELECT * 
    FROM MaintenanceRequest
    WHERE Status = @p_Status;
END;
GO

-- Calling the procedure
EXEC ViewMaintenanceRequestsByStatus 'Pending';


