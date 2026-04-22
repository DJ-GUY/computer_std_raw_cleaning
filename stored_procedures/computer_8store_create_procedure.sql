CREATE PROCEDURE computer_sp_dim_tore_data

AS
BEGIN
------------------------------8.Store
  SELECT * FROM [pc_sales_raw_std].[dbo].[dim_store_data]
  SELECT DISTINCT 
       [Shop_Name]
      ,[Shop_Age]
  FROM [pc_sales_raw_std].[dbo].[dim_store_data]

--dropping & inserting
DROP TABLE [pc_sales_raw_std].[dbo].[dim_store_data]
CREATE TABLE [pc_sales_raw_std].[dbo].[dim_store_data](
    [StoreID] INT IDENTITY (1,1) PRIMARY KEY,
	[Shop_Name] [varchar] (100) NOT NULL,
	[Shop_Age] [nvarchar] (100) NOT NULL
)
  INSERT INTO [pc_sales_raw_std].[dbo].[dim_store_data] (Shop_Name,Shop_Age)
SELECT Shop_Name,Shop_Age
FROM [computer_std_raw].[dbo].[1772542271737_pc_data];
END;