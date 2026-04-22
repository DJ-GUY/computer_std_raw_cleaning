--------------------------2.Customer
CREATE PROCEDURE computer_sp_dim_customer_data

AS
BEGIN
SELECT * FROM [computer_std_raw].[dbo].[dim_customer_data]

SELECT DISTINCT
[Customer_Name]
,[Customer_Surname]
,[Customer_Contact_Number]
,[Customer_Email_Address]
  FROM [computer_std_raw].[dbo].[1772542271737_pc_data]

  --dropping & insterting
  DROP TABLE [computer_std_raw].[dbo].[dim_customer_data]

 CREATE TABLE [computer_std_raw].[dbo].[dim_customer_data](
    [CustomerID] INT IDENTITY (1,1) PRIMARY KEY,
	[Customer_Name] [varchar](50) NOT NULL,
	[Customer_Surname] [varchar](50) NOT NULL,
	[Customer_Contact_Number] [nvarchar](50) NOT NULL,
	[Customer_Email_Address] [nvarchar](50) NOT NULL,
	[Sales_Person_Name] [nvarchar](50) NOT NULL
) 
INSERT INTO [computer_std_raw].[dbo].[dim_customer_data] (
Customer_Name, 
Customer_Surname,
Customer_Contact_Number,
Customer_Email_Address,
Sales_Person_Name)
SELECT DISTINCT Customer_Name,Customer_Surname,Customer_Contact_Number,Customer_Email_Address,Sales_Person_Name
FROM [pc_sales_raw_std].[dbo].[1772542271737_pc_raw_data]
END;