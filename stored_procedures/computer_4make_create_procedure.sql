CREATE PROCEDURE computer_sp_dim_make_data

AS
BEGIN
SELECT * FROM [computer_std_raw].[dbo].[dim_make_data]
 SELECT DISTINCT 
       [PC_Make]
      ,[PC_Model]
      ,[Storage_type]
      ,[RAM]
      ,[Storage_Capacity]
      ,[Low]
      
  FROM [computer_std_raw].[dbo].[1772542271737_pc_data]

--dropping & inserting
DROP table [computer_std_raw].[dbo].[dim_make_data]
CREATE TABLE [computer_std_raw].[dbo].[dim_make_data](
	[PcID] INT IDENTITY (1,1) PRIMARY KEY, 
	[PC_Make] [nvarchar](50) NOT NULL,
	[PC_Model] [nvarchar](50) NOT NULL,
	[Storage_type] [nvarchar](50) NOT NULL,
	[RAM] [nvarchar](50) NULL,
	[Storage_Capacity] [nvarchar](50) NOT NULL,
	[Low] [nvarchar](50) NOT NULL
)
INSERT INTO [computer_std_raw].[dbo].[dim_make_data] (
PC_Make,PC_Model,
Storage_type,
RAM,
Storage_Capacity,
Low )
SELECT PC_Make,PC_Model,Storage_type, RAM, Storage_Capacity, Low
FROM [computer_std_raw].[dbo].[1772542271737_pc_data]
END;