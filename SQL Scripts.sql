USE PowerBI_Project;

-- DIMENSION TABLE 1: Date
CREATE TABLE DimDate (
    DateKey INT PRIMARY KEY,
    FullDate DATE,
    Year INT,
    Month INT,
    MonthName VARCHAR(20),
    Quarter INT,
    WeekDay VARCHAR(20)
);

-- DIMENSION TABLE 2: Customer
CREATE TABLE DimCustomer (
    CustomerKey INT PRIMARY KEY,
    CustomerName VARCHAR(100),
    Gender VARCHAR(10),
    Age INT,
    City VARCHAR(50),
    State VARCHAR(50),
    Country VARCHAR(50),
    Segment VARCHAR(30)
);

-- DIMENSION TABLE 3: Product
CREATE TABLE DimProduct (
    ProductKey INT PRIMARY KEY,
    ProductName VARCHAR(100),
    Category VARCHAR(50),
    SubCategory VARCHAR(50),
    Brand VARCHAR(50),
    UnitCost DECIMAL(10,2)
);

-- DIMENSION TABLE 4: Region
CREATE TABLE DimRegion (
    RegionKey INT PRIMARY KEY,
    RegionName VARCHAR(50),
    Country VARCHAR(50),
    Zone VARCHAR(30)
);

-- FACT TABLE: Sales
CREATE TABLE FactSales (
    SalesKey INT PRIMARY KEY IDENTITY(1,1),
    DateKey INT FOREIGN KEY REFERENCES DimDate(DateKey),
    CustomerKey INT FOREIGN KEY REFERENCES DimCustomer(CustomerKey),
    ProductKey INT FOREIGN KEY REFERENCES DimProduct(ProductKey),
    RegionKey INT FOREIGN KEY REFERENCES DimRegion(RegionKey),
    Quantity INT,
    UnitPrice DECIMAL(10,2),
    Discount DECIMAL(5,2),
    SalesAmount DECIMAL(10,2),
    Profit DECIMAL(10,2)
);

SELECT TABLE_NAME FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE';


USE PowerBI_Project;

-- INSERT DimDate
USE PowerBI_Project;

-- INSERT DimDate
INSERT INTO DimDate VALUES (20240101, '2024-01-01', 2024, 1, 'January', 1, 'Monday');
INSERT INTO DimDate VALUES (20240201, '2024-02-01', 2024, 2, 'February', 1, 'Thursday');
INSERT INTO DimDate VALUES (20240301, '2024-03-01', 2024, 3, 'March', 1, 'Friday');
INSERT INTO DimDate VALUES (20240401, '2024-04-01', 2024, 4, 'April', 2, 'Monday');
INSERT INTO DimDate VALUES (20240501, '2024-05-01', 2024, 5, 'May', 2, 'Wednesday');
INSERT INTO DimDate VALUES (20240601, '2024-06-01', 2024, 6, 'June', 2, 'Saturday');
INSERT INTO DimDate VALUES (20240701, '2024-07-01', 2024, 7, 'July', 3, 'Monday');
INSERT INTO DimDate VALUES (20240801, '2024-08-01', 2024, 8, 'August', 3, 'Thursday');
INSERT INTO DimDate VALUES (20240901, '2024-09-01', 2024, 9, 'September', 3, 'Sunday');
INSERT INTO DimDate VALUES (20241001, '2024-10-01', 2024, 10, 'October', 4, 'Tuesday');
INSERT INTO DimDate VALUES (20241101, '2024-11-01', 2024, 11, 'November', 4, 'Friday');
INSERT INTO DimDate VALUES (20241201, '2024-12-01', 2024, 12, 'December', 4, 'Sunday');

-- INSERT DimCustomer
INSERT INTO DimCustomer VALUES (1, 'Amit Sharma', 'Male', 32, 'Mumbai', 'Maharashtra', 'India', 'Corporate');
INSERT INTO DimCustomer VALUES (2, 'Priya Patel', 'Female', 28, 'Ahmedabad', 'Gujarat', 'India', 'Consumer');
INSERT INTO DimCustomer VALUES (3, 'Rahul Verma', 'Male', 45, 'Delhi', 'Delhi', 'India', 'Corporate');
INSERT INTO DimCustomer VALUES (4, 'Sneha Reddy', 'Female', 35, 'Hyderabad', 'Telangana', 'India', 'Consumer');
INSERT INTO DimCustomer VALUES (5, 'Karan Singh', 'Male', 29, 'Bangalore', 'Karnataka', 'India', 'SME');
INSERT INTO DimCustomer VALUES (6, 'Divya Nair', 'Female', 41, 'Chennai', 'Tamil Nadu', 'India', 'Corporate');
INSERT INTO DimCustomer VALUES (7, 'Vijay Kumar', 'Male', 38, 'Pune', 'Maharashtra', 'India', 'Consumer');
INSERT INTO DimCustomer VALUES (8, 'Ananya Das', 'Female', 26, 'Kolkata', 'West Bengal', 'India', 'SME');

-- INSERT DimProduct
INSERT INTO DimProduct VALUES (1, 'Laptop Pro 15', 'Electronics', 'Computers', 'Dell', 45000.00);
INSERT INTO DimProduct VALUES (2, 'Wireless Mouse', 'Electronics', 'Accessories', 'Logitech', 800.00);
INSERT INTO DimProduct VALUES (3, 'Office Chair', 'Furniture', 'Seating', 'Godrej', 8500.00);
INSERT INTO DimProduct VALUES (4, 'Desk Organizer', 'Stationery', 'Office Supplies', 'Classmate', 350.00);
INSERT INTO DimProduct VALUES (5, 'Samsung Monitor', 'Electronics', 'Displays', 'Samsung', 18000.00);
INSERT INTO DimProduct VALUES (6, 'Notebook Set', 'Stationery', 'Writing', 'Navneet', 120.00);
INSERT INTO DimProduct VALUES (7, 'Standing Desk', 'Furniture', 'Desks', 'Durian', 22000.00);
INSERT INTO DimProduct VALUES (8, 'Mechanical Keyboard', 'Electronics', 'Accessories', 'Corsair', 5500.00);

-- INSERT DimRegion
INSERT INTO DimRegion VALUES (1, 'West', 'India', 'West Zone');
INSERT INTO DimRegion VALUES (2, 'North', 'India', 'North Zone');
INSERT INTO DimRegion VALUES (3, 'South', 'India', 'South Zone');
INSERT INTO DimRegion VALUES (4, 'East', 'India', 'East Zone');

-- INSERT FactSales
INSERT INTO FactSales (DateKey, CustomerKey, ProductKey, RegionKey, Quantity, UnitPrice, Discount, SalesAmount, Profit) VALUES (20240101, 1, 1, 1, 2, 55000.00, 0.05, 104500.00, 18500.00);
INSERT INTO FactSales (DateKey, CustomerKey, ProductKey, RegionKey, Quantity, UnitPrice, Discount, SalesAmount, Profit) VALUES (20240201, 2, 3, 1, 4, 9500.00, 0.10, 34200.00, 4600.00);
INSERT INTO FactSales (DateKey, CustomerKey, ProductKey, RegionKey, Quantity, UnitPrice, Discount, SalesAmount, Profit) VALUES (20240301, 3, 5, 2, 3, 20000.00, 0.00, 60000.00, 6000.00);
INSERT INTO FactSales (DateKey, CustomerKey, ProductKey, RegionKey, Quantity, UnitPrice, Discount, SalesAmount, Profit) VALUES (20240401, 4, 2, 3, 10, 950.00, 0.05, 9025.00, 1525.00);
INSERT INTO FactSales (DateKey, CustomerKey, ProductKey, RegionKey, Quantity, UnitPrice, Discount, SalesAmount, Profit) VALUES (20240501, 5, 8, 3, 5, 6000.00, 0.10, 27000.00, 4500.00);
INSERT INTO FactSales (DateKey, CustomerKey, ProductKey, RegionKey, Quantity, UnitPrice, Discount, SalesAmount, Profit) VALUES (20240601, 6, 7, 3, 1, 25000.00, 0.00, 25000.00, 3000.00);
INSERT INTO FactSales (DateKey, CustomerKey, ProductKey, RegionKey, Quantity, UnitPrice, Discount, SalesAmount, Profit) VALUES (20240701, 7, 4, 1, 20, 380.00, 0.05, 7220.00, 1820.00);
INSERT INTO FactSales (DateKey, CustomerKey, ProductKey, RegionKey, Quantity, UnitPrice, Discount, SalesAmount, Profit) VALUES (20240801, 8, 6, 4, 50, 130.00, 0.00, 6500.00, 2500.00);
INSERT INTO FactSales (DateKey, CustomerKey, ProductKey, RegionKey, Quantity, UnitPrice, Discount, SalesAmount, Profit) VALUES (20240901, 1, 2, 1, 8, 950.00, 0.10, 6840.00, 840.00);
INSERT INTO FactSales (DateKey, CustomerKey, ProductKey, RegionKey, Quantity, UnitPrice, Discount, SalesAmount, Profit) VALUES (20241001, 3, 1, 2, 1, 55000.00, 0.05, 52250.00, 7250.00);
INSERT INTO FactSales (DateKey, CustomerKey, ProductKey, RegionKey, Quantity, UnitPrice, Discount, SalesAmount, Profit) VALUES (20241101, 5, 5, 3, 2, 20000.00, 0.00, 40000.00, 4000.00);
INSERT INTO FactSales (DateKey, CustomerKey, ProductKey, RegionKey, Quantity, UnitPrice, Discount, SalesAmount, Profit) VALUES (20241201, 6, 3, 3, 3, 9500.00, 0.10, 25650.00, 3150.00);
INSERT INTO FactSales (DateKey, CustomerKey, ProductKey, RegionKey, Quantity, UnitPrice, Discount, SalesAmount, Profit) VALUES (20240101, 2, 8, 1, 2, 6000.00, 0.00, 12000.00, 2000.00);
INSERT INTO FactSales (DateKey, CustomerKey, ProductKey, RegionKey, Quantity, UnitPrice, Discount, SalesAmount, Profit) VALUES (20240301, 7, 7, 1, 2, 25000.00, 0.05, 47500.00, 6500.00);
INSERT INTO FactSales (DateKey, CustomerKey, ProductKey, RegionKey, Quantity, UnitPrice, Discount, SalesAmount, Profit) VALUES (20240601, 4, 1, 3, 1, 55000.00, 0.10, 49500.00, 4500.00);
INSERT INTO FactSales (DateKey, CustomerKey, ProductKey, RegionKey, Quantity, UnitPrice, Discount, SalesAmount, Profit) VALUES (20240901, 8, 5, 4, 1, 20000.00, 0.05, 19000.00, 1000.00);

SELECT *   FROM FactSales;
SELECT *  FROM DimCustomer;
SELECT *  FROM DimProduct;