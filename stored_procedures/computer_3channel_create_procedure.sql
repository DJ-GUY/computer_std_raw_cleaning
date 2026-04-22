CREATE PROCEDURE computer_sp_dim_channel_data

AS
BEGIN

SELECT * FROM [computer_std_raw].[dbo].[dim_channel_data]
SELECT DISTINCT 
    [Channel]
FROM [computer_std_raw].[dbo].[1772542271737_pc_data]

--dropping & inserting
DROP table [computer_std_raw].[dbo].[dim_channel_data]
CREATE TABLE [computer_std_raw].[dbo].[dim_channel_data](
    [ChannelID] INT IDENTITY (1,1) PRIMARY KEY,
	[Channel] [nvarchar](100) NOT NULL
)
INSERT INTO [computer_std_raw].[dbo].[dim_channel_data] (Channel )
SELECT Channel
FROM [computer_std_raw].[dbo].[1772542271737_pc_data]
END;