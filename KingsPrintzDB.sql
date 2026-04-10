--Database creation

Create database "KingsPrintzDB"

ON Primary
(
	Name = KingsPrintzDB,
	Filename ='C:\Users\Public\Documents\KingsPrintzDB.mdf',
	Size = 5MB,
	MaxSize = 1GB,
	Filegrowth = 10%
),
Filegroup Secondary
(
	Name = KingsPrintzDB2,
	Filename ='C:\Users\Public\Documents\KingsPrintzDB2.ndf',
	Size = 5MB,
	MaxSize = 500MB,
	Filegrowth = 10%
)
LOG ON
(
	Name = KPrintzlog,
	Filename ='C:\Users\Public\Documents\KPrintzlog.ldf',
	Size = 5MB,
	MaxSize = 500MB,
	Filegrowth = 10%
);
GO

--Table Creation

CREATE TABLE Colours
(
	ColourID int NOT NULL,
	Colour char(15) NOT NULL,
	PRIMARY KEY (ColourID)
);

CREATE TABLE Inks
(
	InkID int NOT NULL,
	ColourID int NOT NULL,
	Ink_Type char(30) NOT NULL,
	Supplier_Name char(20) NOT NULL,
	Product_Quantity int DEFAULT(0),
	PRIMARY KEY (InkID)
);

CREATE TABLE Suppliers
(
	SupplierID int NOT NULL,
	Supplier_Name char(20) NOT NULL,
	Supplier_Address char(50) NOT NULL,
	Ink_Type char(30) NOT NULL,
	Supplier_Email char(50) NOT NULL,
	Supplier_Phone char(20) NOT NULL,
	PRIMARY KEY (SupplierID)
);

CREATE TABLE Printers
(
	PrinterID int NOT NULL,
	EquipmentID int NOT NULL,
	Ink_Type char(30) NOT NULL,
	Printer_Model char(30) NOT NULL
	PRIMARY KEY (PrinterID)
);

CREATE TABLE Equipment
(
	EquipmentID int NOT NULL,
	Equipment_Type char(30) NOT NULL,
	PRIMARY KEY (EquipmentID)
);

CREATE TABLE Employees
(
	EmployeeID int NOT NULL,
	Employee_Name char(20) NOT NULL,
	Employee_Surname char(20) NOT NULL,
	Employee_Email char(50) NOT NULL,
	Employee_Phone char(20) NOT NULL
	PRIMARY KEY (EmployeeID)
);

CREATE TABLE Customers
(
	CustomerID int NOT NULL,
	EmployeeID int NOT NULL,
	Customer_Name char(20) NOT NULL,
	Customer_Surname char(20) NOT NULL,
	Customer_Phone char(20) NOT NULL
	PRIMARY KEY (CustomerID)
);

CREATE TABLE Stock
(
	StockID int NOT NULL,
	Stock_Type char(30) NOT NULL,
	Product_Quantity int DEFAULT(0)
	PRIMARY KEY (StockID)
);

CREATE TABLE Products
(
	ProductID int NOT NULL,
	StockID int NOT NULL,
	Product_Name char(25) NOT NULL,
	Product_Price MONEY
	PRIMARY KEY (ProductID)
);

CREATE TABLE Orders 
(
	OrderID int NOT NULL,
	CustomerID int NOT NULL,
	Customer_Name char(20),
	Customer_Surname char(20),
	Product_Name char(30),
	Order_Total MONEY,
	Order_Date DATE
	PRIMARY KEY (OrderID)
);

--Populating the data

INSERT INTO Colours Values
(1, 'Black'),
(2, 'Cyan'),
(3, 'L Cyan'),
(4, 'Magenta'),
(5, 'F Orange'),
(6, 'Violet');

INSERT INTO Inks Values
(1, 1, 'Wide Format Ink','Titan-Jet','1'),
(2, 2, 'Wide Format Ink','Titan-Jet','1'),
(3, 3, 'Wide Format Ink','Titan-Jet','1'),
(4, 4, 'Wide Format Ink','Titan-Jet','1'),
(5, 5, 'Wide Format Ink','Titan-Jet','1'),
(6, 6, 'Wide Format Ink','Titan-Jet','1'),
(7, 1, 'Sublimation','Bulk Ink','1'),
(8, 2, 'Sublimation','Bulk Ink','1'),
(9, 3, 'Sublimation','Bulk Ink','1'),
(10, 4, 'Sublimation','Bulk Ink','1'),
(11, 5, 'Sublimation','Bulk Ink','1'),
(12, 6, 'Sublimation','Bulk Ink','1'),
(13, 1, 'Thermal Ink','Bulk Ink','1'),
(14, 2, 'Thermal Ink','Bulk Ink','1'),
(15, 3, 'Thermal Ink','Bulk Ink','1'),
(16, 4, 'Thermal Ink','Bulk Ink','1'),
(17, 5, 'Thermal Ink','Bulk Ink','1'),
(18, 6, 'Thermal Ink','Bulk Ink','1');

INSERT INTO Suppliers Values
(1, 'Titan-Jet', 'Unit 12 117 Dewar Street Derdepoort Pretoria 0035', 'Wide Format Ink', 'info@mcsqr.co.za', '012 567 7546'),
(2, 'Bulk Ink', 'Riverclub, Sandton, 2191', 'Sublimation Ink', 'bulkinksa@gmail.com', '086 607 0276'),
(3, 'Bulk Ink', 'Riverclub, Sandton, 2191', 'Thermal', 'bulkinksa@gmail.com', '086 607 0276');

INSERT INTO Printers Values
(1, 1, 'Titanjet 1626 Digital Printer', 'Wide Format Ink'),
(2, 2, 'Canon PIXMA G2420 MegaTank', 'Wide Format Ink'),
(3, 3, 'HP Dekjet 2050', 'Wide Format Ink');

INSERT INTO Equipment Values
(1, 'Printer'),
(2, 'Printer'),
(3, 'Printer'),
(4, 'Desktop Computer');

INSERT INTO Employees Values
(1, 'Andries', 'Themba', 'adthema@gmail.com', '063 110 4663'),
(2, 'Dom', 'Nkosi', 'domnk@gmail.com', '078 638 7813'),
(3, 'James', 'Baxter', 'baxterjames@gmail.com', '073 130 8433');

INSERT INTO Customers Values
(1, 1, 'Georgina', 'Buckley', '083 460 2820'),
(2,	1, 'Woody', 'Rivers', '085 886 8197'),
(3, 1, 'Dawud', 'Mayer', '083 474 3996'),
(4, 2, 'Sara', 'Keith', '085 578 3628'), 
(5, 1, 'Eliana', 'Booth', '085 357 6169'),
(6, 1, 'Osman', 'Norton', '083 965 4890'), 
(7, 2, 'Lennon', 'Ferrell', '082 543 7725'),
(8, 1, 'Scarlett', 'Harrington', '083 799 1965'), 
(9, 1, 'Cameron','Morse', '085 357 1057'), 
(10, 1,	'Cian', 'Bolton', '084 439 4402'),
(11, 1, 'Fern',	'Peck',	'084 423 9813'),
(12, 2, 'Raees', 'Guzman', '079 545 9203'),
(13, 2, 'Luna', 'Hudson', '063 234 5465'),
(14, 2, 'Valerie', 'Bruce', '023 232 2323'),
(15, 2, 'Robin', 'Velazquez', '065 233 6767'),
(16, 3, 'Amelia', 'Cole', '078 927 4021'),
(17, 2, 'Kira', 'Horne', '073 884 0912'),
(18, 2, 'Tshiamo', 'Camposv', '063 903 1134'),
(19, 2, 'Stephen', 'Pham', '074 213 0823'),
(20, 3, 'Preston', 'Rocha', '078 232 0834'),
(21, 3, 'Emanuel', 'Wilson', '082 399 0134'),
(22, 2, 'Finnian', 'Bennett', '073 423 0234'),
(23, 2, 'Catrin', 'Hernandez', '062 234 0973'),
(24, 2, 'Kealebonga', 'Moran', '082 033 9027'),
(25, 2, 'Ida', 'Bowers', '063 123 6904'),
(26, 3, 'Charlie', 'Booth', '063 123 9027'),
(27, 3, 'Saif', 'Barry', '082 399 0234'),
(28, 3, 'Sienna', 'Fry', '074 423 0823'),
(29, 2, 'Cecily', 'Cabrera', '078 923 4023'),
(30, 1, 'Siobhan', 'Clay', '074 234 0883'),
(31, 1, 'Brenda', 'Swanson', '012 234 3455'),
(32, 3, 'Ilyas', 'Franklin', '023 907 9593'),
(33, 1, 'Saul', 'Yang', '098 994 0239'),
(34, 2, 'Hamzah', 'Maldonado', '092 992 9834'),
(35, 3, 'Bradley', 'O Ryan', '063 128 3489'),
(36, 1, 'Leila', 'Obrien', '069 354 6854'),
(37, 2, 'Edgar', 'Hunter', '079 654 6462'),
(38, 3, 'Aya', 'Mann', '086 348 3698'),
(39, 3, 'Marion', 'Odonnell', '076 159 1596'),
(40, 2, 'Umar', 'Lozano', '078 103 4898'),
(41, 2, 'Rihanna', 'Christensen', '062 923 6290'),
(42, 3, 'Gordon', 'Martin', '078 393 0294'),
(43, 2, 'Naima', 'Castro', '063 540 9856'),
(44, 3, 'Athena', 'Schwartz', '079 828 9022'),
(45, 1, 'Liana', 'Quinnvv', '062 235 4462'),
(46, 1, 'Keelan', 'Reeves', '079 569 5833'),
(47, 2, 'Freddy', 'Guzman', '023 929 0540'),
(48, 2, 'Rowan', 'Erickson', '077 800 0139'),
(49, 3, 'Tara', 'Curtis', '083 020 8422'),
(50, 3, 'Elena', 'Vaughan', '063 112 3233'),
(51, 2, 'Tiffany', 'Hopkins', '023 768 0285'),
(52, 2, 'Gary', 'Jones', '078 024 8865'),
(53, 3, 'Colby', 'Sweeney', '023 027 8934'),
(54, 2, 'Enya', 'Harris', '089 327 4993'),
(55, 1, 'Celine', 'Cherry', '072 703 3981');

INSERT INTO Stock Values
(1, 'T-Shirts', '10'),
(2, 'Chromadeck', '0'), 
(3, 'A1 Corex Board', '1'),
(4, 'A2 Corex Board', '2'),
(5, 'Stickers', '4'),
(6, 'Plates', '3'),
(7, 'Caps', '7'),
(8, 'Mugs', '5'),
(9, 'Stainless Steel Can', '1'),
(10, 'Pull Up Banner', '2'),
(11, 'A5 Canvas-15x21', '15'),
(12, 'A4 Canvas-20x30', '29'),
(13, 'A3 Canvas-30x40', '12'),
(14, 'A2 Canvas-40x60', '9'),
(15, 'A1 Canvas-60x80)', '4'),
(16, 'A0 Canvas-80x120', '5'),
(17, 'Square Canvas-20x20', '2'),
(18, 'Square Canvas-30x30', '4'),
(19, 'Square Canvas-40x40', '2'),
(20, 'Square Canvas-50x50', '1'),
(21, 'Square Canvas-60x60', '3'),
(22, 'Square Canvas-80x80', '3'),
(23, 'Square Canvas-100x100', '2');

INSERT INTO Products Values
(1, 1, 'T-Shirt', 140),
(2, 2,  'Chromadeck', 750), 
(3, 3,  'A1 Corex Board', 120),
(4, 4,  'A2 Corex Board', 60), 
(5, 5,  'Vinyl Print', 250),	   
(6, 6,  'PVC Print', 1250),
(7, 7,  'Car Door Stickers', 250),
(8, 8,  'Cotton T-Shirt', 200),
(9, 9,  'Dinner Plates', 220),
(10, 10,  'Caps', 180),
(11, 11,  'Sublimated Mug', 75),
(12, 12,  'Travel mug', 150),
(13, 13,  'Stainless Steel Can', 350),
(14, 14,  'Pull Up Banner', 800),
(15, 15,  'A5 Canvas-15x21', 210),
(16, 16,  'A4 Canvas-20x30', 265),
(17, 17,  'A3 Canvas-30x40', 400),
(18, 18,  'A2 Canvas-40x60', 600),
(19, 19, 'A1 Canvas-60x80', 1000),
(20, 20, 'A0 Canvas-80x120', 1600),
(21, 21, 'Square Canvas-20x20', 230),
(22, 22, 'Square Canvas-30x30', 350),
(23, 23, 'Square Canvas-40x40', 500),
(24, 24, 'Square Canvas-50x50', 650),
(25, 25, 'Square Canvas-60x60', 800),
(26, 26, 'Square Canvas-80x80', 1100),
(27, 27, 'Square Canvas-100x100', 1800);


INSERT INTO Orders Values
(1, 1, 'Georgina','Buckley','A4 Canvas-20x30', '265','2021-03-05'),
(2, 2, 'Woody','Rivers','PVC Print', '1250','2020-01-27'),
(3, 3,'Dawud','Mayer','A1 Corex Board', '120','2021-04-15'),
(4, 4, 'Sara','Keith','Sublimated Mug', '75','2020-11-15'),
(5, 5, 'Eliana','Booth','Pull Up Banner', '800','2022-08-19'),
(6, 6, 'Osman','Norton','A2 Corex Board', '60','2020-02-16'),
(7, 7, 'Lennon','Ferrell','Square Canvas-30x30', '350','2019-09-09'),
(8, 8, 'Scarlett','Harrington','Vinyl Print', '250','2018-04-07'),
(9, 9, 'Cameron','Morse','A3 Canvas-30x40', '400','2018-06-06'),
(10, 10, 'Cian','Bolton','Cotton T-Shirt', '200','2017-08-21'),
(11, 11, 'Fern','Peck','A5 Canvas-15x21', '210','2019-09-30'),
(12, 12, 'Raees','Guzman','Travel mug', '150','2020-08-19'),
(13, 13, 'Luna','Hudson','Car Door Stickers', '250','2021-09-27'),
(14, 14, 'Valerie','Bruce','Stainless Steel Can', '350','2022-09-16'),
(15, 15, 'Robin','Velazquez','Caps', '180','2018-01-22'),
(16, 16, 'Amelia','Cole','A2 Canvas-40x60', '600','2019-07-02'),
(17, 17, 'Kira','Horne','Square Canvas-20x20', '230','2022-03-01'),
(18, 18, 'Tshiamo','Camposv','A4 Canvas-20x30', '265','2023-01-08'),
(19, 19, 'Stephen','Pham','Chromadeck', '750','2016-04-06'),
(20, 20, 'Preston','Rocha','A1 Canvas-60x80', '1000','2016-09-15'),
(21, 21, 'Emanuel','Wilson','quare Canvas-50x50', '650','2018-12-04'),
(22, 22, 'Finnian','Bennett','A3 Canvas-30x40', '400','2021-11-05'),
(23, 23, 'Catrin','Hernandez','A0 Canvas-80x120', '1600','2020-10-19'),
(24, 24, 'Kealebonga','Moran','Square Canvas-40x40', '500','2023-03-12'),
(25, 25, 'Ida','Bowers','Dinner Plates', '220','2018-07-22'),
(26, 26, 'Charlie','Booth','Square Canvas-60x60', '800','2016-04-12'),
(27, 27, 'Saif','Barry','T-Shirt', '140','2019-03-18'),
(28, 28, 'Sienna','Fry','A4 Canvas-20x30', '265','2022-09-21'),
(29, 29, 'Cecily','Cabrera','Cotton T-Shirt', '200','2023-04-02'),
(30, 30, 'Siobhan','Clay','Pull Up Banner', '800','2022-08-04'),
(31, 31,  'Brenda','Swanson','Square Canvas-20x20', '230','2020-04-08'),
(32, 32, 'Ilyas','Franklin','A3 Canvas-30x40', '400','2020-11-05'),
(33, 33, 'Saul','Yang','A1 Corex Board', '120','2023-02-20'),
(34, 34, 'Hamzah','Maldonado','Car Door Stickers', '250','2021-08-17'),
(35, 35, 'Bradley','ORyan', 'Chromadeck', '750','2020-06-08'),
(36, 36, 'Leila','Obrien','A2 Corex Board', '60','2021-01-08'),
(37, 37, 'Edgar','Hunter','Sublimated Mug', '75','2018-06-03'),
(38, 38, 'Aya','Mann','Square Canvas-40x40', '500','2017-11-30'),
(39, 39, 'Marion','Odonnell','PVC Print', '1250','2016-05-09'),
(40, 40, 'Umar','Lozano','A5 Canvas-15x21', '210','2018-05-19'),
(41, 41, 'Rihanna','Christensen','Travel mug', '150','2022-04-07');
