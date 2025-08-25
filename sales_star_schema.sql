CREATE TABLE DimDate (
    Date_Key INT PRIMARY KEY,
    Full_Date DATE NOT NULL,
    Day INT NOT NULL,
    Month INT NOT NULL,
    Quarter INT NOT NULL,
    Year INT NOT NULL,
    Day_Of_Week VARCHAR(20)
);

CREATE TABLE DimCustomer (
    Customer_Key INT PRIMARY KEY,
    Customer_Name VARCHAR(255),
    Mobile_No VARCHAR(20),
    Email_ID VARCHAR(255),
    Special_Benefit_Group VARCHAR(100),
    Gender VARCHAR(10),
    Age_Group VARCHAR(20),
    City VARCHAR(100),
    Region VARCHAR(100),
    Country VARCHAR(100),
    Segment VARCHAR(100),
    Loyalty_Tier VARCHAR(50)
);

CREATE TABLE DimProduct (
    Product_Key INT PRIMARY KEY,
    Product_Name VARCHAR(255),
    Category VARCHAR(100),
    Sub_Category VARCHAR(100),
    Brand VARCHAR(100),
    Model_No VARCHAR(100),
    Launch_Date DATE,
    Active_Status CHAR(1)
);

CREATE TABLE DimChannel (
    Channel_Key INT PRIMARY KEY,
    Channel_Type VARCHAR(100),  
    Channel_Name VARCHAR(100),
    Channel_Ownership VARCHAR(100)
);

CREATE TABLE DimPromotion (
    Promotion_Key INT PRIMARY KEY,
    Promotion_Name VARCHAR(255),
    Promotion_Type VARCHAR(100),
    Start_Date DATE,
    End_Date DATE
);

CREATE TABLE DimStore (
    Store_Key INT PRIMARY KEY,
    Store_Name VARCHAR(255),
    Store_Type VARCHAR(100),    
    Region VARCHAR(100),
    City VARCHAR(100)
);

CREATE TABLE DimSalesPerson (
    Salesperson_Key INT PRIMARY KEY,
    Store_Key INT NOT NULL,
    Salesperson_Name VARCHAR(255),
    Hire_Date DATE,
    Mobile_No VARCHAR(20),
    Email_ID VARCHAR(255),
    FOREIGN KEY (Store_Key) REFERENCES DimStore(Store_Key)
);


CREATE TABLE FactSales (
    Sales_ID BIGINT PRIMARY KEY,
    Date_Key INT NOT NULL,
    Product_Key INT NOT NULL,
    Customer_Key INT NOT NULL,
    Channel_Key INT NOT NULL,
    Promotion_Key INT NOT NULL DEFAULT 0,   -- “No Promo” surrogate
    Salesperson_Key INT NULL,               -- Nullable (E-commerce doesn’t have salesperson)
    Store_Key INT NULL,                     -- Nullable (Online channel has no store)
    
    Sales_Amount DECIMAL(18,2) NOT NULL,
    Quantity_Sold INT NOT NULL,
    Discount_Amount DECIMAL(18,2),
    Net_Sales DECIMAL(18,2),
    Cost_Amount DECIMAL(18,2),
    Profit_Amount DECIMAL(18,2),
    Return_Flag CHAR(1) DEFAULT 'N',
    Return_Amount DECIMAL(18,2),

    FOREIGN KEY (Date_Key) REFERENCES DimDate(Date_Key),
    FOREIGN KEY (Product_Key) REFERENCES DimProduct(Product_Key),
    FOREIGN KEY (Customer_Key) REFERENCES DimCustomer(Customer_Key),
    FOREIGN KEY (Channel_Key) REFERENCES DimChannel(Channel_Key),
    FOREIGN KEY (Promotion_Key) REFERENCES DimPromotion(Promotion_Key),
    FOREIGN KEY (Salesperson_Key) REFERENCES DimSalesPerson(Salesperson_Key),
    FOREIGN KEY (Store_Key) REFERENCES DimStore(Store_Key)
);
