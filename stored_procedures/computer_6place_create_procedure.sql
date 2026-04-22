CREATE PROCEDURE computer_sp_dim_place_data

AS
BEGIN
---------------------------------6.Place
SELECT * FROM [computer_std_raw].[dbo].[dim_place_data]
SELECT  DISTINCT
       [Continent]
      ,[Country_or_State]
      ,[Province_or_city]
  FROM [computer_std_raw].[dbo].[1772542271737_pc_data]

--dropping & inserting
DROP TABLE [computer_std_raw].[dbo].[dim_place_data]
CREATE TABLE [computer_std_raw].[dbo].[dim_place_data] (
	[PlaceID] INT IDENTITY  (1,1) PRIMARY KEY, 
    [Continent] [nvarchar](50) NOT NULL,
	[Country_or_State] [nvarchar](50) NOT NULL,
	[Province_or_city] [nvarchar](100) NOT NULL
)
INSERT INTO [computer_std_raw].[dbo].[dim_place_data]  (
Continent,
Country_or_State,
Province_or_city)
SELECT Continent, Country_or_State,Province_or_city
FROM [computer_std_raw].[dbo].[1772542271737_pc_data];
END;