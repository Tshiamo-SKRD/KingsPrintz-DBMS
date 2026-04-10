-- stored procedure for customers in KingPrintzDB--

CREATE PROCEDURE GetCustomerOrders
    @CustomerID INT
AS
BEGIN
    SELECT * 
    FROM Orders 
    WHERE CustomerID = @CustomerID
END
EXEC GetCustomerOrders @CustomerID = 12345

GO

-- stored procedure for Employees in KingPrintzDB--
CREATE PROCEDURE spGetEmployees
AS
BEGIN
    SELECT * FROM Employees;
END

EXEC GetEmployeeInfo @EmployeeID = 12345
GO


-- a stored procedure for managing orders--

CREATE PROCEDURE uspManageOrders
    @Action VARCHAR(10),
    @OrderID INT = NULL,
    @CustomerID INT = NULL,
    @OrderDate DATETIME = NULL,
    @TotalAmount DECIMAL(10, 2) = NULL,
    @Status VARCHAR(20) = NULL
AS
BEGIN
    IF @Action = 'Insert'
    BEGIN
        INSERT INTO Orders (CustomerID, Product_Name, Order_Total, OrderID)
        VALUES (@CustomerID, @OrderDate, @TotalAmount, @Status)
    END
    ELSE IF @Action = 'Update'
    BEGIN
        UPDATE Orders
        SET CustomerID = @CustomerID,
            Order_Total = @OrderID
			WHERE OrderID = @OrderID
    END
    ELSE IF @Action = 'Delete'
    BEGIN
        DELETE FROM Orders
        WHERE OrderID = @OrderID
    END
    ELSE IF @Action = 'GetByID'
    BEGIN
        SELECT * FROM Orders
        WHERE OrderID = @OrderID
    END
    ELSE IF @Action = 'GetByCustomerID'
    BEGIN
        SELECT * FROM Orders
        WHERE CustomerID = @CustomerID
    END
    
END
GO

--stored procedure for managing suppliers--

CREATE PROCEDURE sp_manage_suppliers
    @supplier_id INT = NULL,
    @supplier_name VARCHAR(50),
    @contact_person VARCHAR(50),
    @phone_number VARCHAR(15),
    @email_address VARCHAR(50),
    @action VARCHAR(10)
AS
BEGIN
    SET NOCOUNT ON;

    IF @action = 'INSERT'
    BEGIN
        INSERT INTO Suppliers (Supplier_Name, Supplier_Phone, Supplier_Email)
        VALUES (@supplier_name, @contact_person, @phone_number, @email_address)
    END

    IF @action = 'UPDATE'
    BEGIN
        UPDATE Suppliers
        SET Supplier_Name = @supplier_name,
            Supplier_Phone = @phone_number,
            Supplier_Email = @email_address
        WHERE SupplierID = @supplier_id
    END

    IF @action = 'DELETE'
    BEGIN
        DELETE FROM Suppliers
        WHERE SupplierID = @supplier_id
    END

    IF @action = 'GETALL'
    BEGIN
        SELECT * FROM Suppliers
    END

    IF @action = 'GETBYID'
    BEGIN
        SELECT * FROM Suppliers
        WHERE SupplierID = @supplier_id
    END
END
GO

--a stored procedure for managing printers--

CREATE PROCEDURE sp_PrinterManagement
    @Action varchar(20),
    @PrinterID int = null,
    @PrinterName varchar(50) = null,
    @Manufacturer varchar(50) = null,
    @Model varchar(50) = null,
    @PrintType varchar(50) = null
AS
BEGIN
    SET NOCOUNT ON;
    
    IF @Action = 'Add'
    BEGIN
        INSERT INTO Printers(PrinterID, EquipmentID, Printer_Model, Ink_Type)
        VALUES(@PrinterName, @Manufacturer, @Model, @PrintType);
        
        SELECT SCOPE_IDENTITY() AS PrinterID;
    END
    ELSE IF @Action = 'Update'
    BEGIN
        UPDATE Printers
        SET Ink_Type = ISNULL(@PrinterName, Ink_Type),
            EquipmentID = ISNULL(@Manufacturer, EquipmentID),
            Printer_Model = ISNULL(@Model, Printer_Model)
        WHERE PrinterID = @PrinterID;
        
        SELECT @@ROWCOUNT AS UpdatedRows;
    END
    ELSE IF @Action = 'Delete'
    BEGIN
        DELETE FROM Printers
        WHERE PrinterID = @PrinterID;
        
        SELECT @@ROWCOUNT AS DeletedRows;
    END
    ELSE IF @Action = 'GetByID'
    BEGIN
        SELECT PrinterID, EquipmentID, Ink_Type, Printer_Model
        FROM Printers
        WHERE PrinterID = @PrinterID;
    END
    ELSE IF @Action = 'GetAll'
    BEGIN
        SELECT PrinterID, EquipmentID, Ink_Type, Printer_Model
        FROM Printers;
    END
END
GO

                                         /* triggers*/


  
CREATE TRIGGER trLimitCustomers
on Orders
after insert
as
    declare @tableCount int
    select @tableCount = Count(*)
    from Orders
    if @tableCount > 10
    begin
        rollback
	Print'Customers on the waiting list cannot exceed 10'
    end
GO

/*The following 2 triggers are used to show that a deleted and/or insert have been succesfully created on the employees table*/

CREATE TRIGGER trInsert ON EMPLOYEES
FOR INSERT
AS
BEGIN
SELECT * FROM inserted
print 'Welcome to KingsPrintzDB '
END
GO

CREATE TRIGGER tGInsert ON EMPLOYEES
FOR DELETE
AS
BEGIN
SELECT * FROM deleted
print 'An employee has been dismissed'
END
GO

/*The following trigger shows the data that has been updated. It shows the old and the new details of the employee*/

CREATE TRIGGER trChanges ON EMPLOYEES
FOR UPDATE
AS
BEGIN
     SELECT * FROM deleted
     SELECt * FROM inserted
END
GO
/*The following trigger checks whether a customer exists on the Db before adding them*/


CREATE TRIGGER CheckExistingCustomers
   ON  Customers
   AFTER INSERT
AS 

IF EXISTS (SELECT * FROM Customers C
JOIN inserted i ON C.CustomerID = i.CustomerID
WHERE C.CustomerID = i.CustomerID
)
BEGIN
 PRINT 'CUSTOMER ALREADY EXISTS'
 ROLLBACK
END
ELSE
BEGIN
PRINT 'RECORD INSERTED'
COMMIT
END

GO

 /*Does not allow a customer to be deleted out of the customer table*/

CREATE TRIGGER NoDeletes
ON Customers
FOR DELETE
AS
BEGIN
ROLLBACK
PRINT 'You have not allowed to remove any customer from the table'
END;
GO   


                                     --LOGINS AND PRIVILEGES--

USE [KingsPrintzDB];
GO

/*Starting with the admin and full access priveledges*/

CREATE login Johanna
WITH Password = 'Joha1234';
GO

/*Checking if the user exists already and if so then drop the old one*/

IF NOT EXISTS (Select * 
		FROM sys.database_principals 
		WHERE name = 'Johanna')
Drop login "1";
GO


/*Now the Manager department access*/

CREATE login Manager
WITH Password = 'Man123';
GO

/*Checking if the user exists already and if so then drop the old one*/

IF NOT EXISTS (Select * 
		FROM sys.database_principals 
		WHERE name = 'Manager')
Drop login "1";
GO

CREATE user uManager 
FOR 'Manager'
GO

/*This will allow the HR deparment to have a different database from the main*/
Grant Connect to uManager

/*Now the priviledges of the Manager*/

Grant Select on [Employees] to uManager;
GO

Grant Select on [Address] to uManager;
GO

Grant Insert on [Position] to uManager;
GO

Grant Update on [Employees] to uManager;
GO

Grant Insert on [Employees] to uManager;
GO

Grant Update on [Employees] to uManager;
GO

Grant Delete on [Employees] to uManager;
GO
USE KingsPrintzDB;
CREATE USER Johanna FOR LOGIN Johanna;
ALTER ROLE Manager ADD MEMBER Johanna;

-- Create the regular user and grant them read and write access to the PrintingCompany database
USE KingsPrintzDB;
CREATE USER Employee FOR LOGIN Employee;
ALTER ROLE db_datareader ADD MEMBER Employee;
ALTER ROLE db_datawriter ADD MEMBER Employee;
GO