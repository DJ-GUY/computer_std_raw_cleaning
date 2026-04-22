CREATE PROCEDURE computer_sp_dim_payment_data

AS
BEGIN
--------------------------------5.Payment 
SELECT * FROM [computer_std_raw].[dbo].[dim_payment_data]
SELECT DISTINCT  
       [Payment_Method]
  FROM [computer_std_raw].[dbo].[1772542271737_pc_data]
  
  --dropping & inserting
DROP TABLE [pc_sales_raw_std].[dbo].[dim_payment_data] 
CREATE TABLE [pc_sales_raw_std].[dbo].[dim_payment_data](
	[PaymentID] INT IDENTITY (1,1) PRIMARY KEY,  
    [Payment_Method] [nvarchar](50) NULL
)
INSERT INTO [computer_std_raw].[dbo].[dim_payment_data] (
 Payment_Method)
SELECT  Payment_Method
FROM [computer_std_raw].[dbo].[1772542271737_pc_data]

IF (SELECT COUNT(*) FROM [computer_std_raw].[dbo].[1772542271737_pc_data]) >= 10000
BEGIN
    PRINT 'Limit reached';
    RETURN;
END
END;