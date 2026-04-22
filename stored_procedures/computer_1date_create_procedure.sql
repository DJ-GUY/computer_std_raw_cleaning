---------------------------1.Date
 CREATE PROCEDURE computer_sp_dim_date_data

AS
BEGIN
SELECT * FROM [computer_std_raw].[dbo].[dim_date_data]

 --dropping & inserting 
DROP table [computer_std_raw].[dbo].[dim_date_data]
CREATE TABLE [computer_std_raw].[dbo].[dim_date_data](
	[DateID] INT IDENTITY (1,1) PRIMARY KEY,
	[Purchase_date] [datetime2](7) NOT NULL,
	[Ship_date] [nvarchar](100) NOT NULL,
)

INSERT INTO [computer_std_raw].[dbo].[dim_date_data](Purchase_date, Ship_date )
SELECT DISTINCT Purchase_date, Ship_date
FROM [computer_std_raw].[dbo].[1772542271737_pc_data]
END;